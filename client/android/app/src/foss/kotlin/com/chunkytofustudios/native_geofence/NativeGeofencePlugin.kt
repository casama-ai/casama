// SPDX-License-Identifier: AGPL-3.0-only
package com.chunkytofustudios.native_geofence

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** No-op foss flavor stand-in for native_geofence (Play Services Location). */
class NativeGeofencePlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
