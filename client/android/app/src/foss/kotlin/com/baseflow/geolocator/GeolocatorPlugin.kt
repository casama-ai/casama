// SPDX-License-Identifier: AGPL-3.0-only
package com.baseflow.geolocator

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** No-op foss flavor stand-in for geolocator_android (Play Services Location). */
class GeolocatorPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
