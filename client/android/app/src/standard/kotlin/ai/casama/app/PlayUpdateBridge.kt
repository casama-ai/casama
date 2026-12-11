package ai.casama.app

import android.app.Activity
import com.google.android.play.core.appupdate.AppUpdateManager
import com.google.android.play.core.appupdate.AppUpdateManagerFactory
import com.google.android.play.core.appupdate.AppUpdateOptions
import com.google.android.play.core.install.InstallStateUpdatedListener
import com.google.android.play.core.install.model.ActivityResult
import com.google.android.play.core.install.model.AppUpdateType
import com.google.android.play.core.install.model.InstallStatus
import com.google.android.play.core.install.model.UpdateAvailability
import io.flutter.plugin.common.MethodChannel

/**
 * Google Play's in-app updates (docs/UPDATE-PROMPTS-PLAN.md D7) on `casama/play_update`:
 *
 * - `check` → `{available, versionCode, stalenessDays, flexible, immediate, downloaded, inProgress}`
 *   (`inProgress`: a full-screen update was started and left; Play's advice is to start it again)
 * - `startFlexible` / `startImmediate` → `"ok"`, `"canceled"`, `"unavailable"` or `"failed"`
 * - `complete` → restarts into a downloaded flexible update
 *
 * When a flexible update finishes downloading, Dart hears `downloaded` on the same channel.
 * Only Play installs answer with anything; every other install reads `available: false`.
 */
object PlayUpdateBridge {
    private var channel: MethodChannel? = null
    private var manager: AppUpdateManager? = null
    private var listener: InstallStateUpdatedListener? = null

    fun attach(channel: MethodChannel, activity: Activity) {
        // A second engine setup without cleanup must not leave the first listener registered.
        detach()
        this.channel = channel
        val m = AppUpdateManagerFactory.create(activity.applicationContext)
        manager = m
        val l = InstallStateUpdatedListener { state ->
            if (state.installStatus() == InstallStatus.DOWNLOADED) {
                activity.runOnUiThread { this.channel?.invokeMethod("downloaded", null) }
            }
        }
        listener = l
        try {
            m.registerListener(l)
        } catch (_: Throwable) {}
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "check" -> m.appUpdateInfo
                    .addOnSuccessListener { info ->
                        result.success(
                            mapOf(
                                "available" to (info.updateAvailability() == UpdateAvailability.UPDATE_AVAILABLE ||
                                    info.updateAvailability() == UpdateAvailability.DEVELOPER_TRIGGERED_UPDATE_IN_PROGRESS),
                                "versionCode" to info.availableVersionCode(),
                                "stalenessDays" to info.clientVersionStalenessDays(),
                                "flexible" to info.isUpdateTypeAllowed(AppUpdateType.FLEXIBLE),
                                "immediate" to info.isUpdateTypeAllowed(AppUpdateType.IMMEDIATE),
                                "downloaded" to (info.installStatus() == InstallStatus.DOWNLOADED),
                                "inProgress" to (info.updateAvailability() == UpdateAvailability.DEVELOPER_TRIGGERED_UPDATE_IN_PROGRESS),
                            ),
                        )
                    }
                    .addOnFailureListener { e -> result.success(mapOf("available" to false, "error" to (e.message ?: "failed"))) }
                "startFlexible", "startImmediate" -> {
                    val type = if (call.method == "startImmediate") AppUpdateType.IMMEDIATE else AppUpdateType.FLEXIBLE
                    m.appUpdateInfo
                        .addOnSuccessListener { info ->
                            val ready = info.updateAvailability() == UpdateAvailability.UPDATE_AVAILABLE ||
                                info.updateAvailability() == UpdateAvailability.DEVELOPER_TRIGGERED_UPDATE_IN_PROGRESS
                            if (!ready || !info.isUpdateTypeAllowed(type)) {
                                result.success("unavailable")
                                return@addOnSuccessListener
                            }
                            try {
                                m.startUpdateFlow(info, activity, AppUpdateOptions.newBuilder(type).build())
                                    .addOnSuccessListener { code ->
                                        result.success(
                                            when (code) {
                                                Activity.RESULT_OK -> "ok"
                                                ActivityResult.RESULT_IN_APP_UPDATE_FAILED -> "failed"
                                                else -> "canceled"
                                            },
                                        )
                                    }
                                    .addOnFailureListener { result.success("failed") }
                            } catch (_: Throwable) {
                                result.success("failed")
                            }
                        }
                        .addOnFailureListener { result.success("failed") }
                }
                "complete" -> {
                    m.completeUpdate()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    fun detach() {
        listener?.let { l -> try { manager?.unregisterListener(l) } catch (_: Throwable) {} }
        channel?.setMethodCallHandler(null)
        channel = null
        manager = null
        listener = null
    }
}
