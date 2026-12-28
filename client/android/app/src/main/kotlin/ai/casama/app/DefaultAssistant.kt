package ai.casama.app

import android.app.Activity
import android.app.role.RoleManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.RemoteException
import android.provider.Settings
import android.service.voice.VoiceInteractionService
import android.service.voice.VoiceInteractionSession
import android.service.voice.VoiceInteractionSessionService
import android.speech.RecognitionService
import android.speech.SpeechRecognizer
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Registers Casama as a selectable Default Digital Assistant app on Android
 * (Settings -> Apps -> Default apps -> Digital assistant app, RoleManager.ROLE_ASSISTANT).
 *
 * When invoked via long-press power button, bottom-corner swipe, or Home long-press,
 * [CasamaVoiceInteractionSession] (or [AssistActivity] for ACTION_ASSIST launchers) opens
 * Casama's Quick Ask screen directly.
 */
class CasamaVoiceInteractionService : VoiceInteractionService()

class CasamaVoiceInteractionSessionService : VoiceInteractionSessionService() {
    override fun onNewSession(args: Bundle?): VoiceInteractionSession =
        CasamaVoiceInteractionSession(this)
}

class CasamaVoiceInteractionSession(context: Context) : VoiceInteractionSession(context) {
    override fun onPrepareShow(args: Bundle?, showFlags: Int) {
        super.onPrepareShow(args, showFlags)
        // We hand straight off to MainActivity, so suppress the empty overlay window.
        setUiEnabled(false)
    }

    override fun onShow(args: Bundle?, showFlags: Int) {
        super.onShow(args, showFlags)
        val intent = DefaultAssistantBridge.quickAskIntent(context, entry = "voice_interaction")
        try {
            startAssistantActivity(intent)
        } catch (_: Exception) {
            context.startActivity(intent)
        }
        hide()
        finish()
    }
}

/**
 * Minimal RecognitionService stub referenced by @xml/voice_interaction_service.
 * Android 8-11's VoiceInteractionServiceInfo requires a non-empty recognitionService attribute
 * to list the app as a valid digital assistant. Casama uses its own voice/dictation pipeline.
 */
class CasamaRecognitionService : RecognitionService() {
    override fun onStartListening(recognizerIntent: Intent?, listener: Callback?) {
        try {
            listener?.error(SpeechRecognizer.ERROR_CLIENT)
        } catch (_: RemoteException) {
            // Caller disconnected.
        }
    }

    override fun onCancel(listener: Callback?) = Unit

    override fun onStopListening(listener: Callback?) = Unit
}

/**
 * Handles android.intent.action.ASSIST and android.intent.action.VOICE_ASSIST for launchers,
 * hardware shortcuts, and older Android versions that invoke the default assistant via intent.
 */
class AssistActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        startActivity(DefaultAssistantBridge.quickAskIntent(this, entry = "assist_intent"))
        finish()
    }
}

/**
 * Flutter MethodChannel bridge ("casama/default_assistant") for checking whether Casama is the
 * active Android default digital assistant and opening the system picker / role dialog.
 */
object DefaultAssistantBridge {
    private const val CHANNEL = "casama/default_assistant"
    private const val REQUEST_CODE_ROLE = 4109

    private var pendingResult: MethodChannel.Result? = null
    private var attachedActivity: Activity? = null

    fun quickAskIntent(context: Context, entry: String): Intent =
        Intent(
            Intent.ACTION_VIEW,
            Uri.parse(AssistantModel.defaultAssistantLink(entry)),
            context,
            MainActivity::class.java,
        ).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)

    fun isDefault(context: Context): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val rm = context.getSystemService(RoleManager::class.java)
            if (rm != null && rm.isRoleAvailable(RoleManager.ROLE_ASSISTANT)) {
                return rm.isRoleHeld(RoleManager.ROLE_ASSISTANT)
            }
        }
        val current = Settings.Secure.getString(context.contentResolver, "assistant") ?: ""
        return current.startsWith("${context.packageName}/")
    }

    fun attach(flutterEngine: FlutterEngine, activity: Activity) {
        attachedActivity = activity
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                val act = attachedActivity
                when (call.method) {
                    "isDefault" -> result.success(isDefault(act ?: activity.applicationContext))
                    "openSettings" -> {
                        if (act == null) {
                            result.success(mapOf("opened" to "none", "isDefault" to false))
                        } else {
                            openSettings(act, result)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    fun detach() {
        pendingResult?.success(mapOf("opened" to "cancelled", "isDefault" to false))
        pendingResult = null
        attachedActivity = null
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST_CODE_ROLE) return false
        val act = attachedActivity
        val nowDefault = if (act != null) isDefault(act) else (resultCode == Activity.RESULT_OK)
        pendingResult?.success(mapOf("opened" to "role_dialog", "isDefault" to nowDefault))
        pendingResult = null
        return true
    }

    private fun openSettings(activity: Activity, result: MethodChannel.Result) {
        val alreadyDefault = isDefault(activity)
        // On Android 10+, when Casama isn't already the default, show the native role picker dialog.
        if (!alreadyDefault && Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val rm = activity.getSystemService(RoleManager::class.java)
            if (rm != null && rm.isRoleAvailable(RoleManager.ROLE_ASSISTANT)) {
                try {
                    pendingResult?.success(mapOf("opened" to "superseded", "isDefault" to false))
                    pendingResult = result
                    @Suppress("DEPRECATION")
                    activity.startActivityForResult(
                        rm.createRequestRoleIntent(RoleManager.ROLE_ASSISTANT),
                        REQUEST_CODE_ROLE,
                    )
                    return
                } catch (_: Exception) {
                    pendingResult = null
                    // Fall through to system settings screen.
                }
            }
        }
        val opened = launchAssistantSettings(activity)
        result.success(mapOf("opened" to if (opened) "settings" else "none", "isDefault" to isDefault(activity)))
    }

    private fun launchAssistantSettings(activity: Activity): Boolean {
        val candidates = listOf(
            Intent(Settings.ACTION_VOICE_INPUT_SETTINGS),
            Intent(Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS),
            Intent(Settings.ACTION_SETTINGS),
        )
        for (intent in candidates) {
            try {
                activity.startActivity(intent)
                return true
            } catch (_: Exception) {
                // Try next fallback screen.
            }
        }
        return false
    }
}
