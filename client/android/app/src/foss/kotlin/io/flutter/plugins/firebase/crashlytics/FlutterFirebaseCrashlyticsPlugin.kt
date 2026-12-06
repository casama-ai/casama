// SPDX-License-Identifier: AGPL-3.0-only
package io.flutter.plugins.firebase.crashlytics

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** No-op foss flavor stand-in for firebase_crashlytics. */
class FlutterFirebaseCrashlyticsPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
