package ai.casama.wear.assistant

import ai.casama.wear.ui.Routes
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.os.RemoteException
import android.service.voice.VoiceInteractionService
import android.service.voice.VoiceInteractionSession
import android.service.voice.VoiceInteractionSessionService
import android.speech.RecognitionService
import android.speech.SpeechRecognizer

/**
 * Registers Casama on Wear OS as a selectable Default Digital Assistant app
 * (Settings -> Apps & notifications -> Default apps -> Digital assistant app).
 *
 * When invoked via long-pressing the watch side button or an ASSIST intent, opens Casama's
 * Ask screen immediately listening on the microphone.
 */
class WearVoiceInteractionService : VoiceInteractionService()

class WearVoiceInteractionSessionService : VoiceInteractionSessionService() {
    override fun onNewSession(args: Bundle?): VoiceInteractionSession =
        WearVoiceInteractionSession(this)
}

class WearVoiceInteractionSession(context: Context) : VoiceInteractionSession(context) {
    override fun onPrepareShow(args: Bundle?, showFlags: Int) {
        super.onPrepareShow(args, showFlags)
        // Hand straight off to MainActivity so no blank session overlay flashes on the watch.
        setUiEnabled(false)
    }

    override fun onShow(args: Bundle?, showFlags: Int) {
        super.onShow(args, showFlags)
        val intent = WearAssistantIntent.askListening(context)
        try {
            startAssistantActivity(intent)
        } catch (_: Exception) {
            context.startActivity(intent)
        }
        hide()
        finish()
    }
}

/**
 * Minimal RecognitionService stub referenced by @xml/voice_interaction_service.
 * Required by VoiceInteractionServiceInfo on older Wear OS versions; Casama uses its own
 * watch recorder and speech pipeline.
 */
class WearRecognitionService : RecognitionService() {
    override fun onStartListening(recognizerIntent: Intent?, listener: Callback?) {
        try {
            listener?.error(SpeechRecognizer.ERROR_CLIENT)
        } catch (_: RemoteException) {
            // Caller disconnected.
        }
    }

    override fun onCancel(listener: Callback?) = Unit

    override fun onStopListening(listener: Callback?) = Unit
}

/**
 * Handles android.intent.action.ASSIST and android.intent.action.VOICE_ASSIST on Wear OS
 * (hardware side-button long-press and system assistant shortcuts).
 */
class WearAssistActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        startActivity(WearAssistantIntent.askListening(this))
        finish()
    }
}

internal object WearAssistantIntent {
    fun askListening(context: Context): Intent =
        Routes.intent(
            context = context,
            route = Routes.ask(botId = null, listen = true),
            surface = "control",
        )
}
