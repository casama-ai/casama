// SPDX-License-Identifier: AGPL-3.0-only
package io.flutter.plugins.googlesignin

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** No-op foss flavor stand-in for google_sign_in_android. */
class GoogleSignInPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
