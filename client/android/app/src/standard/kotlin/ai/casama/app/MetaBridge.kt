package ai.casama.app

/** Configures Meta's SDK on standard Android builds (no-op in the foss flavor). */
object MetaBridge {
    fun configure(appId: String, token: String) {
        com.facebook.FacebookSdk.setApplicationId(appId)
        com.facebook.FacebookSdk.setClientToken(token)
    }
}
