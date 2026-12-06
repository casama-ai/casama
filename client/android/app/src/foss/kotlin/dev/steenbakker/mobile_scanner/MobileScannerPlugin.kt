// SPDX-License-Identifier: AGPL-3.0-only
package dev.steenbakker.mobile_scanner

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** No-op foss flavor stand-in for mobile_scanner (Google ML Kit). */
class MobileScannerPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
