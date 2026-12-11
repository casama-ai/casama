package ai.casama.app

import android.app.Activity
import io.flutter.plugin.common.MethodChannel

/** No-op Play in-app updates for the foss flavor (no Google Play libraries): nothing is ever available. */
object PlayUpdateBridge {
    private var channel: MethodChannel? = null

    fun attach(channel: MethodChannel, activity: Activity) {
        this.channel = channel
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "check" -> result.success(mapOf("available" to false))
                "startFlexible", "startImmediate" -> result.success("unavailable")
                else -> result.success(null)
            }
        }
    }

    fun detach() {
        channel?.setMethodCallHandler(null)
        channel = null
    }
}
