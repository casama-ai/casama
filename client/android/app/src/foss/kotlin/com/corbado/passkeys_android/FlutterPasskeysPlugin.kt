// SPDX-License-Identifier: AGPL-3.0-only
package com.corbado.passkeys_android

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** No-op foss flavor stand-in for passkeys_android (Play Services FIDO). */
class FlutterPasskeysPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
