package ai.casama.app

import android.app.Activity
import android.content.Intent
import io.flutter.embedding.engine.FlutterEngine

/**
 * The browser inside the phone app (docs/PHONE-BROWSER-PLAN.md) is not in this build: the real
 * bridge lives in src/appBrowser and is compiled only with the build switch (app/build.gradle.kts).
 */
object AppBrowserBridge {
    fun attach(engine: FlutterEngine, activity: Activity) {}
    fun onActivityPause() {}
    fun onActivityResume() {}
    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean = false
    fun onNotificationOpen(link: String?, source: String?) {}
}
