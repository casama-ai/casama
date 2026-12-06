package ai.casama.app

import android.content.Context
import io.flutter.plugin.common.MethodChannel

/** No-op Wear OS bridge for the foss flavor (no Google Play Services Wearable SDK). */
object WearBridge {
    @Volatile
    var channel: MethodChannel? = null

    fun attach(channel: MethodChannel, context: Context) {
        this.channel = channel
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "pending", "watches" -> result.success(emptyList<Map<String, Any>>())
                "available" -> result.success(false)
                else -> result.success(null)
            }
        }
    }

    fun detach() {
        channel?.setMethodCallHandler(null)
        channel = null
    }
}
