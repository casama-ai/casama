// SPDX-License-Identifier: AGPL-3.0-only
package com.revenuecat.purchases_flutter

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** No-op foss flavor stand-in for purchases_flutter (Play Billing / RevenueCat). */
class PurchasesFlutterPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {}

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
