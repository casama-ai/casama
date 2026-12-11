package ai.casama.app

import android.annotation.SuppressLint
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Canvas
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.util.Base64
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputConnection
import android.view.inputmethod.InputMethodManager
import android.webkit.JsPromptResult
import android.webkit.JsResult
import android.webkit.MimeTypeMap
import android.webkit.RenderProcessGoneDetail
import android.webkit.ValueCallback
import android.webkit.WebChromeClient
import android.webkit.WebResourceRequest
import android.webkit.WebSettings
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.FrameLayout
import androidx.webkit.JavaScriptReplyProxy
import androidx.webkit.ProfileStore
import androidx.webkit.WebMessageCompat
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.io.File

/**
 * The browser inside the phone app (docs/PHONE-BROWSER-PLAN.md): one WebView a bot can drive while
 * the person watches. The contract with Dart is client/lib/features/app_browser/PROTOCOL.md §3.
 *
 * - Its own profile ("casama-bots"), so its cookies and storage are apart from everything else.
 * - The page script (assets/app_browser/page_agent.js) runs in an isolated script world, in every
 *   frame, from document start. Commands and answers travel as messages on the world's
 *   `casamaNative` object, never as evaluated strings.
 * - Dart decides every main-frame navigation before it loads, and again where it lands.
 * - A phone whose WebView lacks profiles or isolated worlds reports "not supported"; there is no
 *   fallback into the page's own world.
 */
object AppBrowserBridge {
    private const val CHANNEL = "casama/app_browser"
    private const val VIEW_TYPE = "casama/app_browser_view"
    private const val PROFILE = "casama-bots"
    private const val WORLD = "casama"
    private const val DESKTOP_UA = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
    private const val JS_OBJECT = "casamaNative"
    private const val FILE_CHOOSER_REQUEST_CODE = 17217
    private val ALL = setOf("*")

    private val main = Handler(Looper.getMainLooper())
    private var channel: MethodChannel? = null
    private var activity: Activity? = null

    /** An Android string resource in the phone's language (the generated strings.xml). */
    private fun str(id: Int): String = activity?.applicationContext?.getString(id) ?: ""
    private var web: BotWebView? = null
    /**
     * The frames that can show the page, oldest first; the newest has it. When it closes, the page
     * goes back to the one under it (the side panel under the full view on a tablet,
     * APP-BROWSER-PANEL-PLAN §3), else it waits behind the app.
     */
    private val holders = ArrayList<FrameLayout>()
    private val holder: FrameLayout? get() = holders.lastOrNull()

    /** The top frame's side of the page script, once it has said hello on this page. */
    private var top: JavaScriptReplyProxy? = null
    private val pending = HashMap<String, MethodChannel.Result>()
    private var seq = 0

    /** Addresses Dart already allowed, each good for one load. */
    private val approved = HashSet<String>()
    private var dialog: JsResult? = null
    private var fileChooserCallback: ValueCallback<Array<Uri>>? = null
    private var fileChooserOpenNotified = false
    private var scale = 1f

    /**
     * Whether the page may open the soft keyboard. Shut while a bot drives the page (its taps and a
     * page's autofocus would otherwise pop it up); Dart opens it on Take Over and "Your turn", and a
     * real finger on the page opens it at once. PROTOCOL.md §3 `keyboard`.
     */
    private var keyboard = false

    // Background keep-going state (docs/PHONE-BROWSER-BACKGROUND-PLAN.md §5–§7).
    private var bgTaskActive = false
    private var bgKeepGoing = true
    private var bgHidden = false
    private var bgState: AppBrowserKeepAlive.State? = null
    private var lastReminderTag: String? = null

    fun attach(engine: FlutterEngine, activity: Activity) {
        this.activity = activity
        channel = MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL).also {
            it.setMethodCallHandler { call, result -> handle(call, result) }
        }
        engine.platformViewsController.registry.registerViewFactory(VIEW_TYPE, Factory)
    }

    /**
     * Called from MainActivity.onPause while leaving a user-visible state (Android 12+ FGS rule,
     * PHONE-BROWSER-BACKGROUND-PLAN §5). Starts the foreground service immediately if a task is
     * active and the user's setting is on.
     */
    fun onActivityPause() {
        if (fileChooserCallback != null) return
        bgHidden = true
        val ctx = activity?.applicationContext ?: return
        val s = bgState
        if (bgTaskActive && bgKeepGoing && s != null) {
            setWebHiddenMode(true)
            val err = AppBrowserKeepAlive.start(ctx, s)
            val battery = AppBrowserKeepAlive.batteryLevel(ctx)
            if (err == null) {
                val notifOn = AppBrowserKeepAlive.notificationsEnabled(ctx)
                main.post {
                    channel?.invokeMethod(
                        "backgroundStarted",
                        mapOf("battery" to battery, "notifications_enabled" to notifOn),
                    )
                }
            } else {
                setWebHiddenMode(false)
                main.post {
                    channel?.invokeMethod(
                        "backgroundStopped",
                        mapOf("reason" to err, "battery" to battery),
                    )
                }
            }
        }
    }

    fun onActivityResume() {
        bgHidden = false
        val ctx = activity?.applicationContext ?: return
        setWebHiddenMode(false)
        if (AppBrowserKeepAlive.running || AppBrowserKeepAlive.state != null) {
            AppBrowserKeepAlive.stop(ctx)
        }
        AppBrowserKeepAlive.cancelLocalReminder(ctx, lastReminderTag)
    }

    private fun notifyFileChooser(open: Boolean) {
        if (fileChooserOpenNotified == open) return
        fileChooserOpenNotified = open
        val send = { channel?.invokeMethod("fileChooserState", mapOf("open" to open)) }
        if (Looper.myLooper() == Looper.getMainLooper()) send() else main.post { send() }
    }

    private fun isSafePickerUri(ctx: Context, uri: Uri): Boolean {
        val scheme = uri.scheme?.lowercase() ?: return false
        if (scheme == "file") {
            val rawPath = uri.path ?: return false
            val dataDir = ctx.applicationInfo.dataDir ?: return false
            return try {
                val target = File(rawPath).canonicalPath
                val appData = File(dataDir).canonicalPath
                target != appData && !target.startsWith("$appData/")
            } catch (_: Throwable) {
                false
            }
        }
        if (scheme == "content") {
            val authority = uri.authority?.lowercase() ?: return false
            val pkg = ctx.packageName.lowercase()
            return authority != pkg && !authority.startsWith("$pkg.")
        }
        return false
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != FILE_CHOOSER_REQUEST_CODE) return false
        val cb = fileChooserCallback
        fileChooserCallback = null
        notifyFileChooser(false)
        if (cb == null) return true
        val raw: Array<Uri>? = if (resultCode == Activity.RESULT_OK && data != null) {
            val clip = data.clipData
            when {
                clip != null && clip.itemCount > 0 ->
                    (0 until clip.itemCount).mapNotNull { i -> clip.getItemAt(i).uri }.toTypedArray()
                data.data != null -> arrayOf(data.data!!)
                else -> WebChromeClient.FileChooserParams.parseResult(resultCode, data)
            }
        } else {
            null
        }
        val ctx = activity?.applicationContext
        val uris = if (raw != null && ctx != null) {
            raw.filter { isSafePickerUri(ctx, it) }.toTypedArray().takeIf { it.isNotEmpty() }
        } else {
            raw
        }
        cb.onReceiveValue(uris)
        return true
    }

    private fun cancelFileChooser() {
        val cb = fileChooserCallback
        fileChooserCallback = null
        notifyFileChooser(false)
        cb?.onReceiveValue(null)
    }

    private fun buildFileChooserIntent(params: WebChromeClient.FileChooserParams): Intent {
        val intent = Intent(Intent.ACTION_GET_CONTENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
        }
        val mimeMap = MimeTypeMap.getSingleton()
        val rawTypes = params.acceptTypes.orEmpty()
            .flatMap { it?.split(",").orEmpty() }
            .map { it.trim() }
            .filter { it.isNotEmpty() }
        val resolved = LinkedHashSet<String>()
        var allowAll = false
        for (entry in rawTypes) {
            when {
                entry == "*/*" || entry == "*" -> allowAll = true
                entry.startsWith(".") -> {
                    val ext = entry.substring(1).lowercase()
                    val mime = mimeMap.getMimeTypeFromExtension(ext)
                    if (mime != null) resolved.add(mime) else allowAll = true
                }
                entry.contains("/") -> resolved.add(entry)
                else -> allowAll = true
            }
        }
        when {
            allowAll || resolved.isEmpty() -> intent.type = "*/*"
            resolved.size == 1 -> intent.type = resolved.first()
            else -> {
                intent.type = "*/*"
                intent.putExtra(Intent.EXTRA_MIME_TYPES, resolved.toTypedArray())
            }
        }
        if (params.mode == WebChromeClient.FileChooserParams.MODE_OPEN_MULTIPLE) {
            intent.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
        }
        return intent
    }

    fun onNotificationOpen(link: String?, source: String?) {
        if (link.isNullOrBlank()) return
        main.post {
            channel?.invokeMethod(
                "reminderOpened",
                mapOf("source" to (source ?: "notification"), "link" to link),
            )
        }
    }

    fun notifyBackgroundStopped(reason: String) {
        setWebHiddenMode(false)
        val battery = activity?.applicationContext?.let { AppBrowserKeepAlive.batteryLevel(it) } ?: -1
        main.post {
            channel?.invokeMethod(
                "backgroundStopped",
                mapOf("reason" to reason, "battery" to battery),
            )
        }
    }

    private fun setWebHiddenMode(hidden: Boolean) {
        val w = web ?: return
        try {
            if (WebViewFeature.isFeatureSupported(WebViewFeature.MUTE_AUDIO)) {
                WebViewCompat.setAudioMuted(w, hidden)
            }
        } catch (_: Throwable) {}
    }

    private fun setRendererPriority(important: Boolean) {
        val w = web ?: return
        try {
            if (important) {
                w.setRendererPriorityPolicy(WebView.RENDERER_PRIORITY_IMPORTANT, false)
            } else {
                w.setRendererPriorityPolicy(WebView.RENDERER_PRIORITY_BOUND, true)
            }
        } catch (_: Throwable) {}
    }

    private fun unsupported(): String? = when {
        !WebViewFeature.isFeatureSupported(WebViewFeature.MULTI_PROFILE) -> "no_profiles"
        !WebViewFeature.isFeatureSupported(WebViewFeature.WEB_MESSAGE_LISTENER) -> "no_messages"
        !WebViewFeature.isFeatureSupported(WebViewFeature.JS_INJECTION_IN_FRAME_AND_WORLD) -> "no_isolated_world"
        else -> null
    }

    private fun handle(call: MethodCall, result: MethodChannel.Result) {
        try {
            when (call.method) {
                "supported" -> {
                    val why = unsupported()
                    result.success(mapOf("supported" to (why == null), "reason" to why, "realTaps" to true))
                }
                "load" -> {
                    val url = call.argument<String>("url") ?: return result.error("bad_args", "url", null)
                    val w = view() ?: return result.error("unsupported", unsupported(), null)
                    approved.add(url)
                    w.loadUrl(url)
                    result.success(null)
                }
                "command" -> command(call.argument<String>("json") ?: "{}", call.argument<Int>("timeout_ms") ?: 30_000, result)
                "tap" -> {
                    val w = web ?: return result.error("no_page", "No page is open", null)
                    val x = (call.argument<Number>("x") ?: 0).toFloat() * scale
                    val y = (call.argument<Number>("y") ?: 0).toFloat() * scale
                    w.tap(x, y) { result.success(null) }
                }
                "screenshot" -> {
                    val w = web ?: return result.error("no_page", "No page is open", null)
                    val requested = call.argument<Int>("quality") ?: 70
                    // Reduced screenshot quality while hidden to save battery (PHONE-BROWSER-BACKGROUND-PLAN §6).
                    val quality = if (bgHidden) minOf(requested, 50) else requested
                    result.success(mapOf("data" to w.picture(quality)))
                }
                "url" -> {
                    val w = web
                    result.success(
                        mapOf(
                            "url" to (w?.url ?: "about:blank"),
                            "title" to (w?.title ?: ""),
                            "loading" to ((w?.progress ?: 100) < 100),
                            "canGoBack" to (w?.canGoBack() ?: false),
                            "canGoForward" to (w?.canGoForward() ?: false),
                        ),
                    )
                }
                "back" -> { web?.goBack(); result.success(null) }
                "forward" -> { web?.goForward(); result.success(null) }
                "reload" -> { web?.reload(); result.success(null) }
                "stop" -> { web?.stopLoading(); result.success(null) }
                "answerDialog" -> {
                    val accept = call.argument<Boolean>("accept") ?: false
                    val d = dialog
                    dialog = null
                    if (d is JsPromptResult && accept) d.confirm(call.argument<String>("text") ?: "")
                    else if (accept) d?.confirm() else d?.cancel()
                    result.success(null)
                }
                "findInPage" -> {
                    val query = call.argument<String>("query") ?: ""
                    val backwards = call.argument<Boolean>("backwards") ?: false
                    val w = web
                    if (w == null || query.isEmpty()) {
                        w?.clearMatches()
                        result.success(mapOf("found" to false))
                    } else {
                        w.findAllAsync(query)
                        w.findNext(!backwards)
                        result.success(mapOf("found" to true))
                    }
                }
                "setConfig" -> {
                    @Suppress("UNCHECKED_CAST")
                    applyConfig(call.arguments as? Map<String, Any?> ?: emptyMap())
                    result.success(null)
                }
                "clearData" -> {
                    @Suppress("UNCHECKED_CAST")
                    clearData(call.argument<String>("host"), call.argument<List<String>>("scopes"))
                    result.success(null)
                }
                "dispose" -> { dispose(); result.success(null) }
                "keyboard" -> { setKeyboard(call.argument<Boolean>("allowed") ?: false); result.success(null) }
                "backgroundConfig" -> {
                    val active = call.argument<Boolean>("active") ?: false
                    val keepGoing = call.argument<Boolean>("keepGoing") ?: true
                    bgTaskActive = active
                    bgKeepGoing = keepGoing
                    setRendererPriority(active)
                    if (active) {
                        bgState = AppBrowserKeepAlive.State(
                            runId = call.argument<String>("runId") ?: "",
                            bot = call.argument<String>("bot") ?: "Casama",
                            site = call.argument<String>("site") ?: "",
                            step = call.argument<String>("step") ?: "",
                            link = call.argument<String>("link") ?: "/",
                            openLabel = call.argument<String>("openLabel") ?: str(R.string.notif_open),
                            stopLabel = call.argument<String>("stopLabel") ?: str(R.string.notif_live_stop),
                            channelLabel = call.argument<String>("channelLabel") ?: str(R.string.notif_browser_channel),
                            pausedBatteryTitle = call.argument<String>("pausedBatteryTitle") ?: str(R.string.notif_browser_paused_battery),
                            pausedBatteryBody = call.argument<String>("pausedBatteryBody") ?: str(R.string.notif_browser_carry_on),
                            pausedCapTitle = call.argument<String>("pausedCapTitle") ?: str(R.string.notif_browser_paused),
                            pausedCapBody = call.argument<String>("pausedCapBody") ?: str(R.string.notif_browser_carry_on),
                        )
                    } else {
                        bgState = null
                        setWebHiddenMode(false)
                    }
                    result.success(null)
                }
                "backgroundUpdate" -> {
                    val ctx = activity?.applicationContext
                    val step = call.argument<String>("step") ?: ""
                    val site = call.argument<String>("site")
                    bgState?.let {
                        bgState = it.copy(
                            step = step,
                            site = if (!site.isNullOrBlank()) site else it.site,
                        )
                    }
                    if (ctx != null) AppBrowserKeepAlive.updateStep(ctx, step, site)
                    result.success(null)
                }
                "backgroundStop" -> {
                    val ctx = activity?.applicationContext
                    bgTaskActive = false
                    bgState = null
                    setRendererPriority(false)
                    setWebHiddenMode(false)
                    if (ctx != null) {
                        AppBrowserKeepAlive.stop(ctx)
                        val title = call.argument<String>("title")
                        val body = call.argument<String>("body")
                        val link = call.argument<String>("link") ?: "/"
                        val tag = call.argument<String>("tag") ?: "browser-done"
                        if (!title.isNullOrBlank() && !body.isNullOrBlank()) {
                            AppBrowserKeepAlive.showStatusNotification(
                                ctx,
                                title = title,
                                body = body,
                                link = link,
                                tag = tag,
                                highPriority = false,
                            )
                        }
                    }
                    result.success(null)
                }
                "backgroundNeedsYou" -> {
                    val ctx = activity?.applicationContext
                    val title = call.argument<String>("title") ?: ""
                    val body = call.argument<String>("body") ?: ""
                    val link = call.argument<String>("link") ?: "/"
                    val tag = call.argument<String>("tag") ?: "browser-wait"
                    if (ctx != null && title.isNotBlank()) {
                        AppBrowserKeepAlive.showStatusNotification(
                            ctx,
                            title = title,
                            body = body,
                            link = link,
                            tag = tag,
                            highPriority = true,
                            source = "notification",
                        )
                    }
                    result.success(null)
                }
                "scheduleReminder" -> {
                    val ctx = activity?.applicationContext
                    val delayMs = (call.argument<Number>("delayMs") ?: 3000).toLong()
                    val title = call.argument<String>("title") ?: ""
                    val body = call.argument<String>("body") ?: ""
                    val link = call.argument<String>("link") ?: "/"
                    val tag = call.argument<String>("tag") ?: "browser-wait"
                    lastReminderTag = tag
                    if (ctx != null && title.isNotBlank()) {
                        AppBrowserKeepAlive.scheduleLocalReminder(ctx, delayMs, title, body, link, tag)
                    }
                    result.success(null)
                }
                "cancelReminder" -> {
                    val ctx = activity?.applicationContext
                    val tag = call.argument<String>("tag") ?: lastReminderTag
                    if (ctx != null) AppBrowserKeepAlive.cancelLocalReminder(ctx, tag)
                    result.success(null)
                }
                "batteryLevel" -> {
                    val ctx = activity?.applicationContext
                    val pct = if (ctx != null) AppBrowserKeepAlive.batteryLevel(ctx) else -1
                    val notif = if (ctx != null) AppBrowserKeepAlive.notificationsEnabled(ctx) else true
                    result.success(mapOf("battery" to pct, "notifications_enabled" to notif))
                }
                else -> result.notImplemented()
            }
        } catch (e: Throwable) {
            result.error("failed", e.message, null)
        }
    }

    /** The one web view, made on first use. Null when this phone's WebView can't do it safely. */
    @SuppressLint("SetJavaScriptEnabled")
    private fun view(): BotWebView? {
        web?.let { return it }
        if (unsupported() != null) return null
        val ctx = activity ?: return null
        val w = BotWebView(ctx)
        // The profile first: it must be set before anything else is done with the view.
        WebViewCompat.setProfile(w, PROFILE)
        w.settings.apply {
            javaScriptEnabled = true
            domStorageEnabled = true
            allowFileAccess = false
            allowContentAccess = false
            mixedContentMode = WebSettings.MIXED_CONTENT_NEVER_ALLOW
            setSupportMultipleWindows(false)
            javaScriptCanOpenWindowsAutomatically = false
            mediaPlaybackRequiresUserGesture = true
        }
        scale = ctx.resources.displayMetrics.density
        val world = WebViewCompat.getExecutionWorld(w, WORLD)
        WebViewCompat.addWebMessageListener(w, JS_OBJECT, ALL, world, Listener)
        WebViewCompat.addJavaScriptOnEvent(w, pageScript(ctx), WebViewCompat.INJECTION_EVENT_DOCUMENT_START, ALL, world)
        w.webViewClient = Client
        w.webChromeClient = Chrome
        val h = holder
        if (h != null) put(w, h) else park(w)
        web = w
        return w
    }

    /**
     * With no screen showing it, the page waits behind the app's own view at full size. A web view
     * that isn't in a window has no size: pages lay out at 0 x 0, nothing can be tapped or read as
     * visible, and there is no picture for the chat card.
     */
    private fun park(w: View) {
        val root = activity?.findViewById<ViewGroup>(android.R.id.content) ?: return
        (w.parent as? ViewGroup)?.removeView(w)
        w.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        root.addView(w, 0, FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT))
    }

    private fun pageScript(ctx: Context): String {
        val key = FlutterInjector.instance().flutterLoader().getLookupKeyForAsset("assets/app_browser/page_agent.js")
        val source = ctx.assets.open(key).bufferedReader().use { it.readText() }
        // A secret the frames of one page share, so only our script (never the page's) can connect
        // a frame's part of the script to the top one. New for every web view.
        val secret = java.util.UUID.randomUUID().toString()
        return "globalThis.__casamaPageAgentConfig={secret:\"$secret\"};\n$source"
    }

    private fun put(w: View, into: FrameLayout) {
        (w.parent as? ViewGroup)?.removeView(w)
        w.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_AUTO
        into.addView(w, FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT))
    }

    // --- Page script -------------------------------------------------------------------------

    private fun command(json: String, timeoutMs: Int, result: MethodChannel.Result) {
        val proxy = top ?: return result.success("""{"ok":false,"code":"error","message":"The page isn't ready yet"}""")
        val id = "n${++seq}"
        val cmd = try { JSONObject(json).put("id", id) } catch (e: Throwable) { return result.error("bad_args", "json", null) }
        pending[id] = result
        main.postDelayed({
            pending.remove(id)?.success("""{"ok":false,"code":"error","message":"The page didn't answer in time"}""")
        }, timeoutMs.toLong())
        proxy.postMessage(cmd.toString())
    }

    private object Listener : WebViewCompat.WebMessageListener {
        override fun onPostMessage(view: WebView, message: WebMessageCompat, sourceOrigin: Uri, isMainFrame: Boolean, replyProxy: JavaScriptReplyProxy) {
            val data = message.data ?: return
            val m = try { JSONObject(data) } catch (e: Throwable) { return }
            if (m.optBoolean("hello")) {
                // Only the top frame takes commands; child frames talk to it inside the page.
                if (isMainFrame) top = replyProxy
                return
            }
            if (!isMainFrame) return
            val id = m.optString("id")
            pending.remove(id)?.success(m.toString())
        }
    }

    // --- Navigation --------------------------------------------------------------------------

    private fun ask(method: String, args: Map<String, Any?>, done: (Boolean) -> Unit) {
        val ch = channel ?: return done(false)
        ch.invokeMethod(method, args, object : MethodChannel.Result {
            override fun success(result: Any?) = done(result == true)
            override fun error(errorCode: String, errorMessage: String?, errorDetails: Any?) = done(false)
            override fun notImplemented() = done(false)
        })
    }

    private object Client : WebViewClient() {
        override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest): Boolean {
            if (!request.isForMainFrame) return false
            val url = request.url.toString()
            if (url == "about:blank" || approved.remove(url)) return false
            // Held until Dart says yes; then it loads once as an approved address.
            ask("navigate", mapOf("url" to url, "redirect" to request.isRedirect, "user" to request.hasGesture())) { ok ->
                if (ok) {
                    approved.add(url)
                    view.loadUrl(url)
                }
            }
            return true
        }

        override fun onPageStarted(view: WebView, url: String, favicon: Bitmap?) {
            top = null
            dialog = null
            channel?.invokeMethod("pageStarted", mapOf("url" to url))
            if (url == "about:blank") return
            // Where the page really landed (a form post or a redirect never asked first).
            ask("landed", mapOf("url" to url)) { ok ->
                if (!ok) {
                    view.stopLoading()
                    view.loadUrl("about:blank")
                }
            }
        }

        override fun onPageFinished(view: WebView, url: String) {
            channel?.invokeMethod("pageFinished", mapOf("url" to url, "title" to (view.title ?: "")))
        }

        // The address changed without a page load (a site that changes it in place, or a
        // #fragment): Dart's address bar and the bots' page facts follow it.
        override fun doUpdateVisitedHistory(view: WebView, url: String?, isReload: Boolean) {
            if (url.isNullOrEmpty() || url == "about:blank") return
            channel?.invokeMethod("urlChanged", mapOf("url" to url, "title" to (view.title ?: "")))
        }

        override fun onScaleChanged(view: WebView, oldScale: Float, newScale: Float) {
            scale = newScale
        }

        override fun onRenderProcessGone(view: WebView, detail: RenderProcessGoneDetail): Boolean {
            dispose()
            channel?.invokeMethod("gone", mapOf("reason" to if (detail.didCrash()) "crashed" else "killed"))
            return true
        }
    }

    private object Chrome : WebChromeClient() {
        private fun hold(kind: String, message: String?, result: JsResult): Boolean {
            dialog?.cancel()
            dialog = result
            channel?.invokeMethod("dialog", mapOf("kind" to kind, "message" to (message ?: "")))
            // Dart answers, or dismisses it after 30 seconds; this is the backstop.
            main.postDelayed({ if (dialog === result) { dialog = null; result.cancel() } }, 60_000)
            return true
        }

        override fun onJsAlert(view: WebView, url: String?, message: String?, result: JsResult) = hold("alert", message, result)
        override fun onJsConfirm(view: WebView, url: String?, message: String?, result: JsResult) = hold("confirm", message, result)
        override fun onJsPrompt(view: WebView, url: String?, message: String?, defaultValue: String?, result: JsPromptResult) =
            hold("prompt", message, result)

        override fun onShowFileChooser(
            webView: WebView,
            filePathCallback: ValueCallback<Array<Uri>>,
            fileChooserParams: FileChooserParams,
        ): Boolean {
            // A parked page or a bot's synthetic tap never pops up the system picker.
            val act = activity
            if (act == null || holder == null || web?.recentBotTap() == true) {
                filePathCallback.onReceiveValue(null)
                return true
            }
            cancelFileChooser()
            fileChooserCallback = filePathCallback
            val intent = buildFileChooserIntent(fileChooserParams)
            val title = fileChooserParams.title?.takeIf { it.isNotBlank() }
            notifyFileChooser(true)
            return try {
                @Suppress("DEPRECATION")
                act.startActivityForResult(
                    Intent.createChooser(intent, title),
                    FILE_CHOOSER_REQUEST_CODE,
                )
                true
            } catch (_: Throwable) {
                cancelFileChooser()
                true
            }
        }
    }

    // --- Config & Data -----------------------------------------------------------------------

    private var cfgDesktopMode = false
    private var cfgUserAgent: String? = null
    private var cfgPageZoom = 1.0
    private var cfgBlockExternalApps = true
    private var cfgBlockPopups = false
    private var cfgAutoplay = "requireTap"
    private var cfgJavascriptEnabled = true
    private var cfgBlockThirdPartyCookies = true
    private var defaultUserAgent: String? = null

    private fun applyConfig(args: Map<String, Any?>) {
        (args["desktopMode"] as? Boolean)?.let { cfgDesktopMode = it }
        if (args.containsKey("userAgent")) {
            val ua = args["userAgent"] as? String
            cfgUserAgent = if (ua.isNullOrBlank()) null else ua
        }
        (args["pageZoom"] as? Number)?.toDouble()?.let { cfgPageZoom = it.coerceIn(0.5, 2.0) }
        (args["blockExternalApps"] as? Boolean)?.let { cfgBlockExternalApps = it }
        (args["popupPolicy"] as? String)?.let { cfgBlockPopups = (it == "block") }
        (args["autoplay"] as? String)?.let { cfgAutoplay = it }
        (args["javascriptEnabled"] as? Boolean)?.let { cfgJavascriptEnabled = it }
        (args["blockThirdPartyCookies"] as? Boolean)?.let { cfgBlockThirdPartyCookies = it }
        val w = web ?: return
        applyConfigToWebView(w)
    }

    private fun applyConfigToWebView(w: WebView) {
        val s = w.settings
        // WebView's own agent carries "; wv" and "Version/4.0", which Google reads as an embedded
        // app and refuses sign-in ("This browser or app may not be secure"). Send Chrome's agent.
        if (defaultUserAgent == null) {
            defaultUserAgent = s.userAgentString.replace("; wv)", ")").replace(" Version/4.0 ", " ")
        }
        val desktopUa = DESKTOP_UA
        s.userAgentString = cfgUserAgent ?: if (cfgDesktopMode) desktopUa else defaultUserAgent
        s.useWideViewPort = cfgDesktopMode || s.useWideViewPort
        s.loadWithOverviewMode = cfgDesktopMode
        s.textZoom = (cfgPageZoom * 100).toInt().coerceIn(50, 200)
        s.javaScriptEnabled = cfgJavascriptEnabled
        s.mediaPlaybackRequiresUserGesture = (cfgAutoplay == "requireTap")
        val profile = ProfileStore.getInstance().getOrCreateProfile(PROFILE)
        profile.cookieManager.setAcceptThirdPartyCookies(w, !cfgBlockThirdPartyCookies)
    }

    private fun clearData(host: String?, scopes: List<String>? = null) {
        val profile = ProfileStore.getInstance().getOrCreateProfile(PROFILE)
        val cookies = profile.cookieManager
        val all = scopes.isNullOrEmpty()
        val clearCache = all || scopes!!.contains("cache")
        val clearCookies = all || scopes!!.contains("cookies")
        val clearStorage = all || scopes!!.contains("storage")
        if (host == null) {
            if (clearCookies) cookies.removeAllCookies(null)
            if (clearStorage) profile.webStorage.deleteAllData()
            if (clearCache) web?.clearCache(true)
            if (all) web?.clearHistory()
        } else {
            for (origin in listOf("https://$host", "https://www.$host", "http://$host")) {
                if (clearCookies) {
                    cookies.getCookie(origin)?.split(";")?.forEach { pair ->
                        val name = pair.substringBefore("=").trim()
                        if (name.isNotEmpty()) {
                            cookies.setCookie(origin, "$name=; Max-Age=0; Path=/")
                            cookies.setCookie(origin, "$name=; Max-Age=0; Path=/; Domain=.$host")
                        }
                    }
                }
                if (clearStorage) profile.webStorage.deleteOrigin(origin)
            }
            if (clearCache) web?.clearCache(true)
        }
        if (clearCookies) cookies.flush()
    }

    private fun setKeyboard(allowed: Boolean) {
        if (keyboard == allowed) return
        keyboard = allowed
        val w = web ?: return
        if (!allowed && w.hasFocus()) hideKeyboard(w)
        // Rebuilds the page's tie to the keyboard, now made or refused by onCreateInputConnection.
        imm(w)?.restartInput(w)
    }

    private fun imm(v: View) = v.context.getSystemService(Context.INPUT_METHOD_SERVICE) as? InputMethodManager

    private fun hideKeyboard(v: View) {
        imm(v)?.hideSoftInputFromWindow(v.windowToken, 0)
    }

    private fun dispose() {
        for (r in pending.values) r.success("""{"ok":false,"code":"error","message":"The page was closed"}""")
        pending.clear()
        top = null
        cancelFileChooser()
        dialog?.cancel()
        dialog = null
        approved.clear()
        web?.let {
            (it.parent as? ViewGroup)?.removeView(it)
            it.stopLoading()
            it.destroy()
        }
        web = null
    }

    // --- The view ----------------------------------------------------------------------------

    private object Factory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
        override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
            val frame = FrameLayout(context)
            holders.add(frame)
            view()?.let { put(it, frame) }
            return object : PlatformView {
                override fun getView(): View = frame
                override fun dispose() {
                    // The page outlives the screen that showed it: keep the web view, drop the frame.
                    holders.remove(frame)
                    web?.let { w ->
                        if (w.parent === frame) holder?.let { put(w, it) } ?: park(w)
                    }
                }
            }
        }
    }

    /** A WebView that says when a real finger touches it, and can tap for a bot. */
    private class BotWebView(context: Context) : WebView(context) {
        private var injecting = false
        private var lastBotTapAt = 0L

        /** True during a bot's injected tap and briefly after, since WebView fires
         *  onShowFileChooser asynchronously after ACTION_UP finishes. */
        fun recentBotTap(): Boolean =
            injecting || (lastBotTapAt != 0L && SystemClock.uptimeMillis() - lastBotTapAt < 1000L)

        override fun dispatchTouchEvent(ev: MotionEvent): Boolean {
            if (!injecting && ev.actionMasked == MotionEvent.ACTION_DOWN) {
                lastBotTapAt = 0L
                // A real finger is the person taking over: the keyboard may open for what they tap.
                if (!keyboard) setKeyboard(true)
                channel?.invokeMethod("userTouched", null)
            }
            return super.dispatchTouchEvent(ev)
        }

        // While the keyboard is shut the page gets no input connection, so focusing a field (a
        // bot's tap, a page's autofocus) can't bring the keyboard up. The bot types through the
        // page script, which doesn't need one.
        override fun onCreateInputConnection(outAttrs: EditorInfo): InputConnection? =
            if (keyboard) super.onCreateInputConnection(outAttrs) else null

        override fun onCheckIsTextEditor(): Boolean = keyboard && super.onCheckIsTextEditor()

        private fun touch(action: Int, down: Long, at: Long, x: Float, y: Float) {
            val e = MotionEvent.obtain(down, at, action, x, y, 0)
            e.source = android.view.InputDevice.SOURCE_TOUCHSCREEN
            lastBotTapAt = SystemClock.uptimeMillis()
            injecting = true
            try { super.dispatchTouchEvent(e) } finally { injecting = false }
            e.recycle()
        }

        /** A tap through the view's own input path, so the page sees it as a real one. */
        fun tap(x: Float, y: Float, done: () -> Unit) {
            val down = SystemClock.uptimeMillis()
            touch(MotionEvent.ACTION_DOWN, down, down, x, y)
            main.postDelayed({
                touch(MotionEvent.ACTION_UP, down, SystemClock.uptimeMillis(), x, y)
                if (!keyboard) hideKeyboard(this)
                main.postDelayed(done, 60)
            }, 60)
        }

        fun picture(quality: Int): String {
            val w = width.coerceAtLeast(1)
            val h = height.coerceAtLeast(1)
            // Half size is plenty for a model and for the small card.
            val bmp = Bitmap.createBitmap(w / 2 + 1, h / 2 + 1, Bitmap.Config.RGB_565)
            val canvas = Canvas(bmp)
            canvas.scale(0.5f, 0.5f)
            draw(canvas)
            val out = ByteArrayOutputStream()
            bmp.compress(Bitmap.CompressFormat.JPEG, quality.coerceIn(30, 95), out)
            bmp.recycle()
            return Base64.encodeToString(out.toByteArray(), Base64.NO_WRAP)
        }
    }
}
