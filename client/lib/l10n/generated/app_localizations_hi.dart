// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Casama';

  @override
  String tabTitle(String page, String app) {
    return '$page · $app';
  }

  @override
  String tabTitleBotPage(String page, String bot) {
    return '$page · $bot';
  }

  @override
  String get tabTitleChat => 'चैट';

  @override
  String get tabTitleCall => 'कॉल';

  @override
  String get tabTitleProject => 'प्रोजेक्ट';

  @override
  String get tabTitleGroupChat => 'ग्रुप चैट';

  @override
  String get loading => 'लोड हो रहा है…';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get keepGoing => 'जारी रखें';

  @override
  String get keepGoingMessage => 'जहाँ रुके थे, वहीं से आगे बढ़ाएँ।';

  @override
  String get startOver => 'शुरू से चलाएँ';

  @override
  String get continueRunHint =>
      'अनुरोध को फिर से शुरू करने के बजाय, नए बजट के साथ वहीं से आगे बढ़ाता है जहाँ यह रुका था।';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get edit => 'बदलें';

  @override
  String get close => 'बंद करें';

  @override
  String get create => 'बनाएँ';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get somethingWentWrong => 'कुछ गड़बड़ हो गई';

  @override
  String get errorViewHint => 'ऐप को रीस्टार्ट करने से यह ठीक हो जाना चाहिए।';

  @override
  String get signInTitle => 'Casama में साइन इन करें';

  @override
  String get signUpTitle => 'अपना खाता बनाएँ';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get signUp => 'खाता बनाएँ';

  @override
  String get haveAccount => 'पहले से खाता है? साइन इन करें';

  @override
  String get needAccount => 'यहाँ नए हैं? खाता बनाएँ';

  @override
  String get magicLink => 'मुझे ईमेल से साइन-इन लिंक भेजें';

  @override
  String get magicLinkSent => 'साइन-इन लिंक के लिए अपना ईमेल देखें।';

  @override
  String get continueWithGoogle => 'Google से जारी रखें';

  @override
  String get continueWithApple => 'Apple से जारी रखें';

  @override
  String get continueWithEmail => 'ईमेल से जारी रखें';

  @override
  String get moreSignInOptions => 'अन्य विकल्प';

  @override
  String get usePasswordInstead => 'इसके बजाय पासवर्ड इस्तेमाल करें';

  @override
  String get checkInboxTitle => 'अपना इनबॉक्स देखें';

  @override
  String checkInboxBody(String email) {
    return 'हमने $email पर साइन-इन लिंक और 6 अंकों का कोड भेजा है। लिंक पर टैप करें, या यहाँ कोड डालें।';
  }

  @override
  String get emailCodeLabel => '6 अंकों का कोड';

  @override
  String get resendLink => 'फिर से भेजें';

  @override
  String resendLinkIn(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString सेकंड में फिर से भेजें';
  }

  @override
  String get useDifferentEmail => 'दूसरा ईमेल इस्तेमाल करें';

  @override
  String get authWrongPassword =>
      'यह ईमेल और पासवर्ड मेल नहीं खाते। फिर से कोशिश करें, या इसके बजाय ईमेल लिंक से साइन इन करें।';

  @override
  String get authEmailNotConfirmed =>
      'पहले अपने ईमेल की पुष्टि करें: हमने जो लिंक भेजा है उसे खोलें।';

  @override
  String get authCodeInvalid =>
      'यह कोड गलत है या इसकी समय-सीमा समाप्त हो गई है। नवीनतम ईमेल देखें, या नया कोड भेजें।';

  @override
  String get authTooManyTries =>
      'बहुत बार कोशिश हो चुकी है। एक मिनट रुकें और फिर से कोशिश करें।';

  @override
  String get authEmailCheckFailed =>
      'हम अभी वह ईमेल नहीं भेज सके। अगर Casama का अपडेट उपलब्ध है तो उसे अपडेट करें, फिर दोबारा कोशिश करें।';

  @override
  String tooManyRequestsWait(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds सेकंड',
      one: '$seconds सेकंड',
    );
    return 'एक साथ बहुत ज़्यादा अनुरोध हो गए। $_temp0 में फिर से कोशिश करें।';
  }

  @override
  String get tooManyRequestsReady => 'अब फिर से कोशिश की जा सकती है।';

  @override
  String computerInUseBy(String name) {
    return 'यह कंप्यूटर $name के उपयोग में है';
  }

  @override
  String get authAccountExists =>
      'इस ईमेल से पहले से एक खाता बना है। इसके बजाय साइन इन करें।';

  @override
  String get authSignupDisabled => 'यह सर्वर अभी नए साइन-अप नहीं ले रहा है।';

  @override
  String get useMagicLinkInstead => 'इसके बजाय मुझे ईमेल पर लिंक भेजें';

  @override
  String get invalidEmail => 'सही ईमेल पता डालें';

  @override
  String get passwordTooShort => 'कम से कम 6 अक्षर इस्तेमाल करें';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get onboardingTitle => 'अपना वर्कस्पेस सेट अप करें';

  @override
  String get createWorkspace => 'वर्कस्पेस बनाएँ';

  @override
  String get workspaceName => 'वर्कस्पेस का नाम';

  @override
  String get joinWorkspace => 'इनवाइट कोड से जुड़ें';

  @override
  String get inviteCode => 'इनवाइट कोड';

  @override
  String get join => 'जुड़ें';

  @override
  String get addModelKeyTitle => 'मॉडल कुंजी जोड़ें';

  @override
  String get addModelKeyBody =>
      'बॉट आपकी अपनी मॉडल प्रदाता कुंजी का उपयोग करते हैं। यह एन्क्रिप्टेड रूप में सहेजी जाती है और फिर कभी नहीं दिखाई जाती।';

  @override
  String get provider => 'प्रदाता';

  @override
  String get label => 'लेबल';

  @override
  String get apiKey => 'API कुंजी';

  @override
  String get baseUrl => 'बेस URL';

  @override
  String get testKey => 'कुंजी जाँचें';

  @override
  String keyOk(String model, int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'कुंजी काम कर रही है ($model, $msString ms)';
  }

  @override
  String keyFailed(String error) {
    return 'कुंजी की जाँच विफल रही: $error';
  }

  @override
  String get createFirstBot => 'अपना पहला बॉट बनाएँ';

  @override
  String get botName => 'बॉट का नाम';

  @override
  String get model => 'मॉडल';

  @override
  String get persona => 'निर्देश';

  @override
  String get personaHint =>
      'यह बॉट क्या करता है और इसे कैसे काम करना चाहिए। पर्सोना इसे भर देता है; इसे अपनी मर्ज़ी से बदला जा सकता है।';

  @override
  String get modelKey => 'मॉडल कुंजी';

  @override
  String get navComputer => 'कंप्यूटर';

  @override
  String get navChats => 'चैट';

  @override
  String get navTasks => 'टास्क';

  @override
  String get settingsConnectionsSection => 'कनेक्शन';

  @override
  String get advanced => 'उन्नत';

  @override
  String get settingsAdvancedSummary => 'सीक्रेट्स, कंप्यूटर, डिवाइस';

  @override
  String get bots => 'बॉट';

  @override
  String get newBot => 'नया बॉट';

  @override
  String get noBots => 'अभी कोई बॉट नहीं है';

  @override
  String get botStatusIdle => 'निष्क्रिय';

  @override
  String get botStatusWorking => 'काम कर रहा है';

  @override
  String get botStatusWaiting => 'आपका इंतज़ार कर रहा है';

  @override
  String sidebarMoreWorking(int count) {
    return '$count और काम कर रहे हैं';
  }

  @override
  String get botStatusDisabled => 'बंद है';

  @override
  String costToday(String cost) {
    return 'आज $cost';
  }

  @override
  String get newChat => 'नई चैट';

  @override
  String get conversations => 'बातचीत';

  @override
  String messageHint(String bot) {
    return '$bot को संदेश भेजें';
  }

  @override
  String messageHintWithApps(String bot) {
    return '$bot को संदेश भेजें · किसी ऐप को मेंशन करने के लिए @ टाइप करें';
  }

  @override
  String get mentionSectionBots => 'बॉट';

  @override
  String get mentionSectionApps => 'ऐप्स';

  @override
  String get mentionSectionAddToBot => 'इस बॉट में जोड़ें';

  @override
  String get mentionSectionConnect => 'कनेक्ट करें';

  @override
  String get mentionSectionStartGroup => 'ग्रुप चैट शुरू करें';

  @override
  String get mentionBadgeBot => 'बॉट';

  @override
  String get mentionBadgeApp => 'ऐप';

  @override
  String get mentionAddAction => 'जोड़ें';

  @override
  String get mentionConnectAction => 'कनेक्ट करें';

  @override
  String get mentionMaxApps =>
      'हर संदेश में अधिकतम 3 ऐप्स मेंशन किए जा सकते हैं।';

  @override
  String get mentionRemovedApp => 'हटाया गया ऐप';

  @override
  String get send => 'भेजें';

  @override
  String get stop => 'रोकें';

  @override
  String get thinking => 'सोच रहा है…';

  @override
  String get chatTakingLonger => 'सामान्य से ज़्यादा समय लग रहा है…';

  @override
  String get chatDelayed =>
      'चैट में देरी हो रही है। स्टेटस देखने के लिए टैप करें';

  @override
  String get checkingItsWork => 'अपना काम जाँच रहा है…';

  @override
  String get mapFullScreen => 'फ़ुल स्क्रीन';

  @override
  String get mapTitle => 'नक्शा';

  @override
  String runFailed(String message) {
    return '$message';
  }

  @override
  String get runCancelled => 'रोका गया';

  @override
  String emptyChat(String bot) {
    return '$bot को नमस्ते कहें।';
  }

  @override
  String get toolRunning => 'चल रहा है';

  @override
  String get toolFailedLabel => 'विफल';

  @override
  String get toolOutput => 'आउटपुट';

  @override
  String get remembered => 'कुछ याद किया';

  @override
  String skillLoaded(String name) {
    return 'स्किल $name लोड किया गया';
  }

  @override
  String checkpointSaved(String label) {
    return 'रीस्टोर पॉइंट सहेजा गया: $label';
  }

  @override
  String computerState(String state) {
    return 'कंप्यूटर $state';
  }

  @override
  String get activity => 'गतिविधि';

  @override
  String get timelineTitle => 'रन टाइमलाइन';

  @override
  String get allEvents => 'सभी';

  @override
  String get filterTools => 'टूल';

  @override
  String get filterMessages => 'संदेश';

  @override
  String get filterSystem => 'सिस्टम';

  @override
  String get restore => 'रीस्टोर करें';

  @override
  String get restoreConfirm =>
      'क्या इस रीस्टोर पॉइंट पर वापस जाएँ? तब से बदली गई फ़ाइलें बदल दी जाएँगी।';

  @override
  String get restored => 'रीस्टोर पॉइंट रीस्टोर हो गया।';

  @override
  String get noRuns => 'अभी तक कोई रन नहीं।';

  @override
  String get computerTitle => 'कंप्यूटर';

  @override
  String get computerStart => 'शुरू करें';

  @override
  String get computerSleep => 'स्लीप मोड में डालें';

  @override
  String get screen => 'स्क्रीन';

  @override
  String get terminal => 'टर्मिनल';

  @override
  String get files => 'फ़ाइलें';

  @override
  String get noScreen =>
      'अभी स्क्रीन पर कुछ नहीं है। बॉट का ब्राउज़र पेज यहाँ दिखाई देता है।';

  @override
  String get refresh => 'रीफ़्रेश करें';

  @override
  String get upload => 'अपलोड करें';

  @override
  String get download => 'डाउनलोड करें';

  @override
  String get emptyFolder => 'यह फ़ोल्डर खाली है';

  @override
  String get noCheckpoints =>
      'जोखिम भरे बदलावों से पहले ये अपने आप सहेजे जाते हैं, ताकि आप उन्हें पहले जैसा कर सकें।';

  @override
  String get computerAsleep =>
      'कंप्यूटर स्लीप मोड में है। इसकी फ़ाइलें सहेजी गई हैं और ज़रूरत पड़ने पर यह जाग जाता है।';

  @override
  String get connectTerminal => 'कनेक्ट करें';

  @override
  String get terminalDisconnected => 'डिस्कनेक्ट हुआ';

  @override
  String get terminalReconnecting =>
      'सर्वर रीस्टार्ट हो रहा है, फिर से कनेक्ट किया जा रहा है…';

  @override
  String get memory => 'मेमोरी';

  @override
  String get noMemories => 'अभी तक कुछ याद नहीं किया गया है।';

  @override
  String get noMemoriesMatch => 'कोई मेमोरी मेल नहीं खाती।';

  @override
  String get clearSearch => 'साफ़ करें';

  @override
  String get addMemory => 'मेमोरी जोड़ें';

  @override
  String get addMemoryHelp =>
      'ऐसी कोई बात जो बॉट को आपके या आपके काम के बारे में हमेशा पता होनी चाहिए।';

  @override
  String get addMemoryFactHint =>
      'उदाहरण के लिए: हमारा वित्त वर्ष अप्रैल में शुरू होता है।';

  @override
  String get addMemoryPreferenceHint =>
      'उदाहरण के लिए: सारांश पांच बुलेट पॉइंट से कम में रखें।';

  @override
  String get memoryAdded => 'मेमोरी जोड़ी गई';

  @override
  String get pin => 'पिन करें';

  @override
  String get unpin => 'अनपिन करें';

  @override
  String get deleteMemoryConfirm =>
      'क्या इसे भुला दें? इसे वापस नहीं लाया जा सकता।';

  @override
  String get skills => 'स्किल्स';

  @override
  String get noSkills =>
      'अभी कोई स्किल नहीं है। स्किल्स वे निर्देश हैं जिन्हें बॉट ज़रूरत पड़ने पर लोड करते हैं।';

  @override
  String get newSkill => 'नया स्किल';

  @override
  String get skillName => 'नाम (छोटे अक्षर, डैश)';

  @override
  String get skillDescription => 'एक पंक्ति का विवरण';

  @override
  String get skillBody => 'निर्देश (Markdown)';

  @override
  String get enabled => 'चालू';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get workspace => 'वर्कस्पेस';

  @override
  String get switchWorkspace => 'वर्कस्पेस बदलें';

  @override
  String get modelKeys => 'मॉडल कुंजियाँ';

  @override
  String get moreProviders => 'अन्य प्रदाता';

  @override
  String get integrationsAdvancedSummary => 'Composio, Pipedream, कस्टम सर्वर';

  @override
  String get toolPermissions => 'टूल अनुमतियाँ';

  @override
  String get devicesAdvancedSummary =>
      'कितने समय तक रखा जाए, निजी मॉडल, एक्सेस वाले बॉट';

  @override
  String get companionAdvancedSummary => 'कमांड, लोकल टूल (MCP), कोडिंग एजेंट';

  @override
  String get noKeys => 'अभी कोई मॉडल कुंजी नहीं है।';

  @override
  String get addKey => 'कुंजी जोड़ें';

  @override
  String get usage => 'उपयोग';

  @override
  String get language => 'भाषा';

  @override
  String inviteSent(String email) {
    return '$email पर इनवाइट भेजा गया।';
  }

  @override
  String get botProfile => 'बॉट प्रोफ़ाइल';

  @override
  String get groupMembers => 'इस चैट में बॉट';

  @override
  String get groupMembersHelp =>
      'हर बॉट अपनी अलग मेमोरी और सेटिंग्स रखता है। प्रोफ़ाइल खोलने के लिए किसी एक पर टैप करें।';

  @override
  String get botAdvancedSummary =>
      'चैट ऐप्स, लिंक, नियम, निगरानी, प्लगइन, गतिविधि';

  @override
  String get botActivityRow => 'हर रन, कदम-दर-कदम';

  @override
  String get createBotAdvancedSummary => 'मॉडल कुंजी और मॉडल';

  @override
  String get botProfileSection => 'प्रोफ़ाइल';

  @override
  String get botBrain => 'दिमाग';

  @override
  String get botAbilities => 'क्षमताएँ';

  @override
  String get botSchedule => 'शेड्यूल';

  @override
  String get chatComputerLive => 'अपने कंप्यूटर पर काम कर रहा है';

  @override
  String get autonomy => 'आज़ादी';

  @override
  String get autonomyAskAlways => 'काम करने से पहले पूछें';

  @override
  String get autonomyAskRisky => 'जोखिम भरे कामों के लिए पूछें';

  @override
  String get autonomyAutonomous => 'अपने आप काम करें';

  @override
  String get saved => 'सहेजा गया';

  @override
  String get justNow => 'अभी';

  @override
  String minutesAgo(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString मिनट पहले',
      one: '$nString मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString घंटे पहले',
      one: '$nString घंटे पहले',
      zero: '0 घंटे पहले',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString दिन पहले',
      one: '$nString दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String get aBot => 'एक बॉट';

  @override
  String get addIntegration => 'इंटीग्रेशन जोड़ें';

  @override
  String get addSecret => 'सीक्रेट जोड़ें';

  @override
  String get allowedHosts => 'अनुमत होस्ट';

  @override
  String get allowedHostsHelp => 'कॉमा से अलग किए गए, जैसे api.github.com';

  @override
  String get alwaysAllow => 'हमेशा अनुमति दें';

  @override
  String get approval => 'मंज़ूरी';

  @override
  String get approvalAlreadyDecided =>
      'इस अनुरोध पर पहले ही फ़ैसला हो चुका है या इसकी समय-सीमा समाप्त हो गई है।';

  @override
  String get approvals => 'मंज़ूरियाँ';

  @override
  String get approve => 'मंज़ूर करें';

  @override
  String get approved => 'मंज़ूर';

  @override
  String get authHeaderOptional => 'ऑथराइज़ेशन हेडर (वैकल्पिक)';

  @override
  String get authSecretName => 'ऑथ सीक्रेट का नाम (वैकल्पिक)';

  @override
  String get authSecretNameHelp =>
      'सेटिंग्स › सीक्रेट्स में मौजूद सीक्रेट का नाम, जिसे बेयरर टोकन के रूप में भेजा जाता है';

  @override
  String get baseUrlOptional => 'बेस URL (वैकल्पिक)';

  @override
  String get blankBot => 'खाली';

  @override
  String get defaultBotName => 'Chief';

  @override
  String get chooseModel => 'मॉडल चुनें';

  @override
  String get createBotNeedsModel => 'यह बॉट बनाने के लिए ऊपर कोई मॉडल चुनें।';

  @override
  String get createBotKeyRejected =>
      'प्रदाता ने यह कुंजी अस्वीकार कर दी। सेटिंग्स → मॉडल कुंजियाँ में इसे जाँचें, या कोई दूसरी कुंजी चुनें।';

  @override
  String get createBotDiscardTitle => 'क्या यह बॉट हटा दें?';

  @override
  String get createBotDiscardBody =>
      'यहाँ आपने जो भी दर्ज किया है, वह हट जाएगा।';

  @override
  String get searchModels => 'मॉडल खोजें या मॉडल ID टाइप करें';

  @override
  String get recommendedModels => 'सुझाए गए';

  @override
  String get allModels => 'सभी मॉडल';

  @override
  String useCustomModel(String id) {
    return '“$id” का उपयोग करें';
  }

  @override
  String modelListFallback(String reason) {
    return 'सुझाए गए मॉडल दिखाए जा रहे हैं। $reason फिर भी कोई भी मॉडल ID टाइप की जा सकती है।';
  }

  @override
  String get noModelsFound => 'कोई मॉडल मेल नहीं खाता।';

  @override
  String get addModelKeyFirst =>
      'पहले एक मॉडल कुंजी जोड़ें। आपका बॉट सोचने के लिए इसका उपयोग करता है; यह एन्क्रिप्टेड रूप में सहेजी जाती है और फिर कभी नहीं दिखाई जाती।';

  @override
  String get composioToolkits =>
      'टूलकिट (कॉमा से अलग किए गए, जैसे github, gmail)';

  @override
  String get copySecret => 'सीक्रेट कॉपी करें';

  @override
  String get cronExpression => 'क्रॉन एक्सप्रेशन';

  @override
  String get cronHelp => 'मिनट घंटा दिन महीना सप्ताह का दिन';

  @override
  String get denied => 'अस्वीकृत';

  @override
  String get deny => 'अस्वीकार करें';

  @override
  String get everyHour => 'हर घंटे';

  @override
  String get expired => 'समय-सीमा समाप्त';

  @override
  String get inbox => 'इनबॉक्स';

  @override
  String get integrationName => 'नाम';

  @override
  String get integrationNameHelp => 'छोटे अक्षर, संख्याएँ और अंडरस्कोर';

  @override
  String get integrationType => 'प्रकार';

  @override
  String get integrations => 'इंटीग्रेशन';

  @override
  String get kindMcp => 'MCP सर्वर';

  @override
  String get kindOpenapi => 'OpenAPI';

  @override
  String get markAllRead => 'सभी को पढ़ा हुआ मानें';

  @override
  String get newRoutine => 'नया रूटीन';

  @override
  String get noIntegrationsForBot =>
      'पहले सेटिंग्स में इंटीग्रेशन जोड़ें, फिर इस बॉट के लिए उन्हें यहाँ चालू करें।';

  @override
  String get noRoutines => 'अभी कोई रूटीन नहीं है';

  @override
  String get noSecrets => 'अभी कोई सीक्रेट नहीं है';

  @override
  String get notifications => 'सूचनाएँ';

  @override
  String get openInbox => 'इनबॉक्स खोलें';

  @override
  String get pipedreamApps => 'ऐप्स (कॉमा से अलग किए गए)';

  @override
  String get pipedreamClientId => 'क्लाइंट ID';

  @override
  String get pipedreamClientSecret => 'क्लाइंट सीक्रेट';

  @override
  String get pipedreamProject => 'प्रोजेक्ट ID';

  @override
  String get riskHigh => 'उच्च जोखिम';

  @override
  String get riskLow => 'कम जोखिम';

  @override
  String get riskMedium => 'मध्यम जोखिम';

  @override
  String get routineGithub => 'GitHub इवेंट पर';

  @override
  String get routineInstructions => 'निर्देश';

  @override
  String get routineInstructionsHint => 'बॉट को हर बार क्या करना चाहिए?';

  @override
  String get routineName => 'नाम';

  @override
  String get routineEditTitle => 'रूटीन बदलें';

  @override
  String get routineEditSubtitle => 'यह क्या करता है और कब चलता है, इसे बदलें।';

  @override
  String get routineRecentRuns => 'हाल के रन';

  @override
  String get routineNoRuns => 'यह अभी तक नहीं चला।';

  @override
  String get routineSaved => 'रूटीन सहेजा गया';

  @override
  String get routineStarted => 'रूटीन शुरू हुआ';

  @override
  String get routineWebhook => 'वेबहुक पर';

  @override
  String get routines => 'रूटीन';

  @override
  String get routineAdvancedSummary =>
      'GitHub और वेबहुक ट्रिगर, क्रॉन, टाइमज़ोन';

  @override
  String get routineRepeatDaily => 'हर दिन';

  @override
  String get routineRepeatWeekdays => 'कार्यदिवस';

  @override
  String get routineRepeatWeekly => 'हर सप्ताह';

  @override
  String get routineDay => 'दिन';

  @override
  String get routineTimeLabel => 'समय';

  @override
  String get routineRunsAt => 'चलने का समय';

  @override
  String routineTimesIn(String timezone) {
    return 'समय $timezone के अनुसार हैं';
  }

  @override
  String routineCustomSchedule(String schedule) {
    return 'कस्टम: $schedule';
  }

  @override
  String get routineOtherTriggers => 'अन्य ट्रिगर';

  @override
  String cronEveryMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'हर $nString मिनट में',
      one: 'हर $nString मिनट में',
    );
    return '$_temp0';
  }

  @override
  String cronEveryHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'हर $nString घंटे में',
      one: 'हर $nString घंटे में',
    );
    return '$_temp0';
  }

  @override
  String cronHourlyAt(String minute) {
    return 'हर घंटे :$minute पर';
  }

  @override
  String cronDailyAt(String time) {
    return 'हर दिन $time पर';
  }

  @override
  String cronWeekdaysAt(String time) {
    return 'कार्यदिवसों में $time पर';
  }

  @override
  String cronWeekendsAt(String time) {
    return 'सप्ताहांत में $time पर';
  }

  @override
  String cronDaysAt(String days, String time) {
    return '$days को $time पर';
  }

  @override
  String cronMonthlyAt(int day, String time) {
    return 'हर महीने के दिन $day को $time पर';
  }

  @override
  String cronAnd(String items, String last) {
    return '$items और $last';
  }

  @override
  String cronDays(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'हर रविवार',
      'mon': 'हर सोमवार',
      'tue': 'हर मंगलवार',
      'wed': 'हर बुधवार',
      'thu': 'हर गुरुवार',
      'fri': 'हर शुक्रवार',
      'sat': 'हर शनिवार',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String cronDay(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'रविवार',
      'mon': 'सोमवार',
      'tue': 'मंगलवार',
      'wed': 'बुधवार',
      'thu': 'गुरुवार',
      'fri': 'शुक्रवार',
      'sat': 'शनिवार',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String get headlessScreenTitle => 'अपने बॉट को लाइव काम करते देखें';

  @override
  String get headlessScreenEmpty =>
      'हल्का रहने के लिए यह कंप्यूटर केवल ब्राउज़र चलाता है। जब यह कोई वेब पेज खोलेगा, तो वह यहाँ दिखेगा। ऐप्स को देखने और नियंत्रित करने के लिए डेस्कटॉप पर स्विच करें।';

  @override
  String get headlessScreenChecking =>
      'हर कुछ सेकंड में पेजों की जाँच की जा रही है';

  @override
  String get headlessBrowserOnly => 'केवल ब्राउज़र';

  @override
  String get switchedToDesktopHere =>
      'डेस्कटॉप पर स्विच किया गया। चालू होते ही इसकी स्क्रीन यहाँ दिखेगी।';

  @override
  String get desktopBarLabel => 'डेस्कटॉप · ज़्यादा मेमोरी इस्तेमाल करता है';

  @override
  String get switchToBrowserOnly => 'केवल ब्राउज़र पर स्विच करें';

  @override
  String get switchingToBrowserOnly => 'केवल ब्राउज़र पर स्विच हो रहा है…';

  @override
  String get switchedToBrowserOnly =>
      'केवल ब्राउज़र पर स्विच किया गया। अब यह कम मेमोरी इस्तेमाल करता है।';

  @override
  String get runNow => 'अभी चलाएँ';

  @override
  String get secretName => 'नाम';

  @override
  String get secretNameHelp => 'बड़े अक्षरों में, जैसे GITHUB_TOKEN';

  @override
  String get secretValue => 'मान';

  @override
  String get secrets => 'सीक्रेट्स';

  @override
  String get serverUrl => 'सर्वर URL';

  @override
  String get specUrl => 'OpenAPI स्पेक URL';

  @override
  String get startFrom => 'पर्सोना';

  @override
  String get storedEncrypted =>
      'एन्क्रिप्टेड रूप में सहेजा गया; फिर कभी नहीं दिखाया जाएगा';

  @override
  String get taskBlocked => 'रुका हुआ';

  @override
  String get taskDoing => 'जारी है';

  @override
  String get taskDone => 'हो गया';

  @override
  String get taskTodo => 'बाकी';

  @override
  String get test => 'जाँचें';

  @override
  String get timezone => 'टाइमज़ोन';

  @override
  String get triggerGithub => 'GitHub';

  @override
  String get triggerSchedule => 'दोहराता है';

  @override
  String get triggerWebhook => 'वेबहुक';

  @override
  String get viewRun => 'रन देखें';

  @override
  String get webhookCreated => 'वेबहुक बनाया गया';

  @override
  String get webhookSecret => 'साइनिंग सीक्रेट';

  @override
  String get webhookShownOnce =>
      'साइनिंग सीक्रेट अभी कॉपी कर लें। यह सिर्फ़ एक बार दिखाया जाता है।';

  @override
  String get webhookUrl => 'URL';

  @override
  String botWantsTo(String bot, String summary) {
    return '$bot: $summary';
  }

  @override
  String integrationFailed(String error) {
    return 'कनेक्शन विफल रहा: $error';
  }

  @override
  String integrationOk(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कनेक्ट हो गया, $nString टूल',
      one: 'कनेक्ट हो गया, $nString टूल',
      zero: 'कनेक्ट हो गया, कोई टूल नहीं',
    );
    return '$_temp0';
  }

  @override
  String nextRun(String when) {
    return 'अगला: $when';
  }

  @override
  String onlySentTo(String hosts) {
    return 'केवल $hosts को भेजा गया';
  }

  @override
  String requestedAgo(String when) {
    return '$when अनुरोध किया गया';
  }

  @override
  String routineSchedule(String cron, String timezone) {
    return '$cron ($timezone)';
  }

  @override
  String templateIncludesRoutines(String names) {
    return 'शामिल रूटीन: $names।';
  }

  @override
  String toolCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString टूल',
      one: '$nString टूल',
      zero: 'कोई टूल नहीं',
    );
    return '$_temp0';
  }

  @override
  String get botBackInControl => 'बॉट फिर से नियंत्रण में है';

  @override
  String get botComputer => 'कंप्यूटर';

  @override
  String get botComputerDefault =>
      'अगर इसका निजी कंप्यूटर है तो वह, नहीं तो टीम कंप्यूटर';

  @override
  String get botInControl => 'बॉट नियंत्रण में है';

  @override
  String get computerName => 'नाम';

  @override
  String get computers => 'कंप्यूटर';

  @override
  String get connectingLive => 'कनेक्ट हो रहा है…';

  @override
  String get dismiss => 'हटाएँ';

  @override
  String get renameTopic => 'नाम बदलें';

  @override
  String get library => 'लाइब्रेरी';

  @override
  String get navLibrary => 'लाइब्रेरी';

  @override
  String get librarySearchHint => 'लाइब्रेरी में खोजें';

  @override
  String get libraryFilterAll => 'सभी';

  @override
  String get libraryFilterPages => 'साइटें और गेम';

  @override
  String get libraryFilterImages => 'चित्र';

  @override
  String get libraryFilterVideos => 'वीडियो';

  @override
  String get libraryFilterAudio => 'ऑडियो';

  @override
  String get libraryFilterDocuments => 'दस्तावेज़';

  @override
  String get libraryFilterFiles => 'फ़ाइलें';

  @override
  String get creationKindPage => 'पेज';

  @override
  String get creationKindImage => 'चित्र';

  @override
  String get creationKindVideo => 'वीडियो';

  @override
  String get creationKindAudio => 'ऑडियो';

  @override
  String get creationKindDocument => 'दस्तावेज़';

  @override
  String get creationKindFile => 'फ़ाइल';

  @override
  String get libraryPinned => 'पिन किए गए';

  @override
  String get libraryToday => 'आज';

  @override
  String get libraryYesterday => 'कल';

  @override
  String get libraryThisWeek => 'इस सप्ताह';

  @override
  String get libraryEarlier => 'पहले';

  @override
  String get videoCantPlay => 'यह वीडियो इस डिवाइस पर नहीं चलेगा।';

  @override
  String get libraryEmptyTitle => 'सबसे पहले क्या बनाएँ?';

  @override
  String get libraryEmptyBody =>
      'कोई एक चुनें और आपका बॉट काम शुरू कर देगा। आपके बॉट जो कुछ भी बनाते हैं वह अपने आप यहाँ आ जाता है।';

  @override
  String get libraryNoMatch => 'यहाँ कुछ भी मेल नहीं खाता।';

  @override
  String get libraryStarterGame => 'एक छोटा गेम';

  @override
  String get libraryStarterGamePrompt =>
      'मेरे लिए एक छोटा गेम बनाएँ जिसे मैं ब्राउज़र में खेल सकूँ।';

  @override
  String get libraryStarterLogo => 'एक लोगो';

  @override
  String get libraryStarterLogoPrompt =>
      'मेरे प्रोजेक्ट के लिए एक लोगो डिज़ाइन करें।';

  @override
  String get libraryStarterSite => 'एक पेज की साइट';

  @override
  String get libraryStarterSitePrompt =>
      'मेरे व्यवसाय के लिए एक पेज की वेबसाइट बनाएँ।';

  @override
  String get libraryStarterVideo => 'एक छोटा वीडियो';

  @override
  String get libraryStarterVideoPrompt => 'इस विषय पर एक छोटा वीडियो बनाएँ: ';

  @override
  String get libraryStarterCard => 'जन्मदिन कार्ड';

  @override
  String get libraryStarterCardPrompt => 'इनके लिए एक जन्मदिन कार्ड बनाएँ: ';

  @override
  String get libraryStarterReport => 'एक रिपोर्ट';

  @override
  String get libraryStarterReportPrompt =>
      'इस विषय पर शोध करके एक रिपोर्ट लिखें: ';

  @override
  String get libraryStarterElse => 'कुछ और…';

  @override
  String get creationOpen => 'खोलें';

  @override
  String get creationPlay => 'चलाएँ';

  @override
  String get creationView => 'देखें';

  @override
  String get creationChangeIt => 'इसे बदलें';

  @override
  String creationChangeDraft(String title) {
    return '“$title” के बारे में: ';
  }

  @override
  String creationMadeBy(String bot) {
    return '$bot ने बनाया';
  }

  @override
  String creationVersion(int n) {
    return 'संस्करण $n';
  }

  @override
  String creationFromChat(String bot) {
    return '$bot के साथ आपकी चैट से';
  }

  @override
  String creationFromBot(String bot) {
    return '$bot ने बनाया';
  }

  @override
  String get creationFromHelp => 'बातचीत पर जाएँ';

  @override
  String get creationDetails => 'विवरण';

  @override
  String get creationAlongside => 'साथ में बनाया गया';

  @override
  String creationDeleted(String title) {
    return '“$title” हटाया गया';
  }

  @override
  String get showInLibrary => 'लाइब्रेरी में दिखाएँ';

  @override
  String get pinInLibrary => 'लाइब्रेरी में पिन करें';

  @override
  String get libraryItemNotFound =>
      'यह अभी लाइब्रेरी में नहीं है। थोड़ी देर में फिर से कोशिश करें।';

  @override
  String creationPinned(String title) {
    return '“$title” पिन किया गया';
  }

  @override
  String creationUnpinned(String title) {
    return '“$title” अनपिन किया गया';
  }

  @override
  String pageCardUpdated(int version) {
    return 'अपडेट किया गया · संस्करण $version';
  }

  @override
  String get madeHere => 'यहाँ बनाया गया';

  @override
  String madeHereEmpty(String bot) {
    return '$bot ने अभी तक कुछ नहीं बनाया है।';
  }

  @override
  String get madeHereThisChat => 'इस चैट में';

  @override
  String madeHereByBot(String bot) {
    return '$bot ने बनाया';
  }

  @override
  String madeHereElsewhere(String bot) {
    return '$bot की बनाई अन्य चीज़ें';
  }

  @override
  String madeHereCount(String count) {
    return 'यहाँ बनाया गया ($count)';
  }

  @override
  String get sidePanelComputer => 'कंप्यूटर';

  @override
  String get madeForTicket => 'इस टिकट के लिए बनाया गया';

  @override
  String get libraryCantChangePicked =>
      'केवल वही व्यक्ति जिसके लिए यह बनाया गया था या बॉट के प्रबंधक इन्हें बदल सकते हैं।';

  @override
  String libraryDeletedSeveral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम हटाए गए',
      one: '$count आइटम हटाए गए',
      zero: 'कोई आइटम नहीं हटाया गया',
    );
    return '$_temp0';
  }

  @override
  String librarySelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चुने गए',
      one: '$count चुने गए',
      zero: 'कोई चयन नहीं',
    );
    return '$_temp0';
  }

  @override
  String get librarySortNewest => 'नवीनतम';

  @override
  String get librarySortOpened => 'हाल ही में खोले गए';

  @override
  String get librarySortName => 'नाम';

  @override
  String get libraryScopeMine => 'मेरे लिए बनाया गया';

  @override
  String get libraryScopeWorkspace => 'पूरा वर्कस्पेस';

  @override
  String get libraryFilterSort => 'क्रम और फ़िल्टर';

  @override
  String get creationWhoCanSee => 'इसे कौन देख सकता है';

  @override
  String get libraryTile => 'लाइब्रेरी';

  @override
  String get libraryTileHelp => 'इसने क्या बनाया';

  @override
  String get regenerateReply => 'फिर से बनाएँ';

  @override
  String get deleteMessage => 'संदेश हटाएँ';

  @override
  String get deleteMessageTitle => 'क्या यह संदेश हटाएँ?';

  @override
  String get deleteMessageBody =>
      'यह इस चैट में सभी के लिए हटा दिया जाएगा। इसके आस-पास के संदेश बने रहेंगे।';

  @override
  String get messageDeleted => 'संदेश हटाया गया';

  @override
  String get findInChat => 'चैट में खोजें';

  @override
  String get findInChatHint => 'इस चैट में खोजें';

  @override
  String findInChatCount(int index, int count) {
    return '$count में से $index';
  }

  @override
  String get findInChatNone => 'कोई मिलान नहीं';

  @override
  String get findPrevious => 'पिछला मिलान';

  @override
  String get findNext => 'अगला मिलान';

  @override
  String get closeFind => 'खोज बंद करें';

  @override
  String get pinTopic => 'पिन करें';

  @override
  String get unpinTopic => 'अनपिन करें';

  @override
  String get inAppAlertReview => 'समीक्षा करें';

  @override
  String get forBot => 'बॉट के लिए';

  @override
  String get handBack => 'कंट्रोल वापस दें';

  @override
  String get handBackNote => 'बॉट के लिए नोट (वैकल्पिक)';

  @override
  String get handBackNoteHint =>
      'उदाहरण के लिए: मैंने साइन इन कर लिया है, आगे बढ़ें';

  @override
  String get live => 'लाइव';

  @override
  String get liveView => 'लाइव व्यू';

  @override
  String get liveViewHelp =>
      'इस कंप्यूटर को लाइव देखें और ज़रूरत पड़ने पर कंट्रोल लें।';

  @override
  String get newComputer => 'नया कंप्यूटर';

  @override
  String get newComputerHelp =>
      'निजी कंप्यूटर एक बॉट का होता है। इसकी फ़ाइलें टीम कंप्यूटर से अलग रहती हैं।';

  @override
  String get openLiveView => 'लाइव व्यू खोलें';

  @override
  String get liveExpand => 'फ़ुल स्क्रीन';

  @override
  String get liveCopy => 'कॉपी करें';

  @override
  String get liveScreenshot => 'स्क्रीनशॉट';

  @override
  String get liveScreenshots => 'स्क्रीनशॉट';

  @override
  String get liveScreenshotsHelp =>
      'इस नेटवर्क पर लाइव वीडियो नहीं चल पा रहा है, इसलिए स्क्रीन लगभग हर सेकंड अपडेट होती है।';

  @override
  String get liveReconnecting => 'फिर से कनेक्ट हो रहा है…';

  @override
  String get liveReconnectingHelp =>
      'लाइव वीडियो कट गया था (हो सकता है सर्वर रीस्टार्ट हो रहा हो)। फिर से कोशिश जारी है; इस बीच स्क्रीनशॉट दिख रहे हैं।';

  @override
  String get liveTryAgain => 'फिर से कोशिश करें';

  @override
  String get liveDroppedHelp =>
      'लाइव वीडियो वापस नहीं आ सका, इसलिए स्क्रीन लगभग हर सेकंड अपडेट होती है। फिर से कोशिश करें पर टैप करें।';

  @override
  String get liveMore => 'अधिक';

  @override
  String get liveSaveScreenshot => 'स्क्रीनशॉट सहेजें';

  @override
  String get liveCopyFromComputer => 'कंप्यूटर से कॉपी करें';

  @override
  String get livePasteToComputer => 'कंप्यूटर पर पेस्ट करें';

  @override
  String get liveRotateHint => 'बड़ी स्क्रीन के लिए अपना फ़ोन आड़ा घुमाएँ';

  @override
  String get liveWatching => 'देखने के मोड में';

  @override
  String get liveCopied => 'कंप्यूटर से कॉपी किया गया।';

  @override
  String get liveNothingCopied =>
      'कुछ भी कॉपी नहीं हुआ। पहले कंप्यूटर पर कुछ चुनें।';

  @override
  String get livePasteEmpty => 'आपका क्लिपबोर्ड खाली है।';

  @override
  String get liveMinimize => 'साइड पैनल पर वापस जाएँ';

  @override
  String get liveShownFullScreen => 'लाइव व्यू फ़ुल स्क्रीन में खुला है।';

  @override
  String get liveStillWatching => 'क्या देखना जारी रखें?';

  @override
  String get liveStillWatchingHelp =>
      'बिजली बचाने के लिए जब कोई नहीं देख रहा होता है, तब कंप्यूटर स्लीप मोड में चला जाता है।';

  @override
  String get liveKeepWatching => 'देखना जारी रखें';

  @override
  String get livePausedToSavePower => 'बिजली बचाने के लिए रोका गया';

  @override
  String get livePausedToSavePowerHelp =>
      'कोई नहीं देख रहा था, इसलिए कंप्यूटर आराम कर सकता है। फिर से शुरू करने पर यह जाग जाएगा।';

  @override
  String get liveResume => 'फिर से शुरू करें';

  @override
  String get paused => 'रुका हुआ';

  @override
  String get pausedUserInControl =>
      'रुका हुआ: कोई व्यक्ति स्क्रीन के कंट्रोल में है';

  @override
  String get letBotUseTerminal => 'इसे टर्मिनल और फ़ाइलों का उपयोग करने दें';

  @override
  String get screenHandedBack => 'स्क्रीन का कंट्रोल वापस दिया गया';

  @override
  String get privateComputer => 'निजी कंप्यूटर';

  @override
  String get profileDesktop => 'डेस्कटॉप';

  @override
  String get profileHeadless => 'बिना डेस्कटॉप';

  @override
  String get rename => 'नाम बदलें';

  @override
  String get rightClickNextTap => 'अगले टैप पर राइट-क्लिक';

  @override
  String get screenshotMode =>
      'स्क्रीनशॉट (इस नेटवर्क पर लाइव वीडियो उपलब्ध नहीं है)';

  @override
  String get showKeyboard => 'कीबोर्ड';

  @override
  String get someoneElseInControl => 'कोई और कंट्रोल में है';

  @override
  String get switchToDesktop => 'डेस्कटॉप पर स्विच करें';

  @override
  String get switchToHeadless => 'बिना डेस्कटॉप पर स्विच करें';

  @override
  String get switchProfileConfirm =>
      'स्विच करने के लिए कंप्यूटर रीस्टार्ट होता है। आपकी फ़ाइलें सुरक्षित रहती हैं, लेकिन इस पर अभी चल रहा कोई भी काम रुक जाता है।';

  @override
  String get switchProfileButton => 'स्विच करें';

  @override
  String get switchingToDesktop => 'डेस्कटॉप पर स्विच हो रहा है…';

  @override
  String get switchingToHeadless => 'बिना डेस्कटॉप पर स्विच हो रहा है…';

  @override
  String get switchedToDesktop =>
      'डेस्कटॉप पर स्विच किया गया। इसकी स्क्रीन देखने के लिए लाइव व्यू खोलें।';

  @override
  String get switchedToHeadless =>
      'बिना डेस्कटॉप पर स्विच किया गया। अब यह कम मेमोरी इस्तेमाल करता है।';

  @override
  String get takeControl => 'कंट्रोल लें';

  @override
  String get takeoverCompleted => 'कंट्रोल वापस दिया गया';

  @override
  String get takeoverDismissed => 'अस्वीकार किया गया';

  @override
  String get takeoverPrivacy =>
      'जब कंट्रोल आपके पास हो, तब बॉट रुका रहता है और आपकी टाइप की गई या स्क्रीन पर दिखी कोई भी चीज़ उसे नहीं भेजी जाती।';

  @override
  String get liveShellOnTooltip =>
      'जब आप कंट्रोल में हों, तब बॉट को अपने टर्मिनल और फ़ाइलों का उपयोग जारी रखने दें';

  @override
  String get liveShellOffTooltip =>
      'जब आप कंट्रोल में हों, तब बॉट के टर्मिनल और फ़ाइलों को भी रोक दें';

  @override
  String get liveShellOnNote =>
      'बॉट अपने टर्मिनल और फ़ाइलों का उपयोग जारी रख सकता है। जब तक आप कंट्रोल वापस नहीं देते, तब तक यह स्क्रीन देख या उपयोग नहीं कर सकता।';

  @override
  String get liveShellOffNote =>
      'जब तक आप कंट्रोल वापस नहीं देते, तब तक बॉट पूरी तरह रुका रहेगा।';

  @override
  String get teamComputer => 'टीम कंप्यूटर';

  @override
  String get withDesktop => 'डेस्कटॉप के साथ';

  @override
  String get withDesktopHelp =>
      'एक ऐसी स्क्रीन जोड़ता है जिसे लाइव देखा जा सकता है; ज़्यादा मेमोरी इस्तेमाल करता है';

  @override
  String get youAreInControl => 'आप कंट्रोल में हैं';

  @override
  String botAsksForHelp(String reason) {
    return 'बॉट पूछता है: $reason';
  }

  @override
  String botNeedsHelp(String bot) {
    return '$bot को आपकी मदद की ज़रूरत है';
  }

  @override
  String deleteComputerConfirm(String name) {
    return 'क्या $name हटाएँ? इसकी फ़ाइलें, स्नैपशॉट और रीस्टोर पॉइंट भी हट जाएँगे।';
  }

  @override
  String latencyMs(int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return '$msString ms';
  }

  @override
  String privateComputerOf(String bot) {
    return '$bot का कंप्यूटर';
  }

  @override
  String get micPermissionNeeded =>
      'बोलकर लिखने के लिए माइक्रोफ़ोन की अनुमति दें।';

  @override
  String get dictationEmpty => 'कोई आवाज़ सुनाई नहीं दी। फिर से कोशिश करें।';

  @override
  String get startCall => 'वॉइस कॉल शुरू करें';

  @override
  String get stopDictation => 'रोकें और टेक्स्ट में बदलें';

  @override
  String get dictate => 'बोलकर लिखें';

  @override
  String get dictateOnDevice => 'इस डिवाइस से बोलकर लिखें';

  @override
  String get stopListening => 'सुनना बंद करें';

  @override
  String get dictationRetry => 'फिर से कोशिश करें';

  @override
  String get dictationSayAgain => 'फिर से बोलें';

  @override
  String get dictationFailed => 'उसे टेक्स्ट में नहीं बदला जा सका।';

  @override
  String get dictationFailedUseDevice =>
      'उसे टेक्स्ट में नहीं बदला जा सका। फिर से बोलें और आपका डिवाइस सुनेगा।';

  @override
  String get dictationNoServiceUseDevice =>
      'इस वर्कस्पेस के लिए बोलकर लिखना सेट अप नहीं है। इसके बजाय आपका डिवाइस सुन सकता है।';

  @override
  String get dictationDeviceFailed =>
      'आपके डिवाइस का बोलकर लिखना काम करना बंद हो गया, इसलिए माइक वापस Casama पर है।';

  @override
  String get dictationDevicePermission =>
      'इस डिवाइस से बोलकर लिखने के लिए स्पीच रिकॉग्निशन की अनुमति दें।';

  @override
  String get readAloud => 'ज़ोर से पढ़ें';

  @override
  String get callConnecting => 'कनेक्ट हो रहा है…';

  @override
  String get callLive => 'लाइव';

  @override
  String get callEnded => 'कॉल समाप्त हुई';

  @override
  String get callEndedIdle => '2 मिनट की चुप्पी के बाद कॉल समाप्त कर दी गई।';

  @override
  String get callFailed => 'कॉल कनेक्ट नहीं हो सकी।';

  @override
  String get callListening => 'सुन रहा है';

  @override
  String get callSpeaking => 'बोल रहा है';

  @override
  String get callWorking => 'इस पर काम कर रहा है';

  @override
  String get callMutedState => 'म्यूट';

  @override
  String get callCaptions => 'कैप्शन';

  @override
  String get callSpeaker => 'स्पीकर';

  @override
  String get callEarpiece => 'फ़ोन';

  @override
  String get callBluetooth => 'ब्लूटूथ';

  @override
  String get callHeadphones => 'हेडफ़ोन';

  @override
  String get callAudioOutput => 'कॉल को इसके ज़रिए चलाएँ';

  @override
  String toolDoing(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'अपनी तस्वीर बदल रहा है',
      'memory_search': 'आपकी मेमोरी में खोज रहा है',
      'memory_write': 'मेमोरी में सहेज रहा है',
      'memory': 'अपनी मेमोरी अपडेट कर रहा है',
      'knowledge_search': 'आपकी जानकारी में देख रहा है',
      'web_search': 'वेब पर खोज रहा है',
      'web': 'वेब पेज पढ़ रहा है',
      'browser_open': 'वेबसाइट खोल रहा है',
      'browser_click': 'पेज पर क्लिक कर रहा है',
      'browser_type': 'पेज पर टाइप कर रहा है',
      'browser_press': 'कुंजी दबा रहा है',
      'browser_scroll': 'पेज स्क्रॉल कर रहा है',
      'browser_look': 'पेज देख रहा है',
      'desktop_click': 'स्क्रीन पर क्लिक कर रहा है',
      'desktop_type': 'टाइप कर रहा है',
      'desktop_press': 'कुंजियाँ दबा रहा है',
      'desktop_launch': 'ऐप खोल रहा है',
      'desktop_look': 'स्क्रीन देख रहा है',
      'shell': 'अपने कंप्यूटर पर काम कर रहा है',
      'files_read': 'फ़ाइल पढ़ रहा है',
      'files_write': 'फ़ाइल लिख रहा है',
      'files_list': 'फ़ाइलें देख रहा है',
      'files_search': 'फ़ाइलें खोज रहा है',
      'files_from_chat': 'चैट से फ़ाइल ले रहा है',
      'http': 'किसी सेवा से संपर्क कर रहा है',
      'data_search': 'डेटा खोज रहा है',
      'data_call': 'डेटा प्राप्त कर रहा है',
      'skills_load': 'स्किल तैयार कर रहा है',
      'skills_create': 'नया स्किल सीख रहा है',
      'skills_update': 'स्किल बेहतर बना रहा है',
      'checkpoint': 'रीस्टोर पॉइंट सहेज रहा है',
      'computer_restart': 'अपना कंप्यूटर रीस्टार्ट कर रहा है',
      'takeover': 'कंट्रोल लेने के लिए कह रहा है',
      'delegate': 'सहायक से पूछ रहा है',
      'routines_list': 'आपके रूटीन देख रहा है',
      'routines_create': 'रूटीन सेट अप कर रहा है',
      'routines_update': 'रूटीन अपडेट कर रहा है',
      'routines_delete': 'रूटीन हटा रहा है',
      'watchers_create': 'निगरानी सेट अप कर रहा है',
      'watchers_list': 'आपकी निगरानी देख रहा है',
      'watchers_delete': 'निगरानी हटा रहा है',
      'tasks_list': 'आपके टास्क देख रहा है',
      'tasks_create': 'टास्क जोड़ रहा है',
      'tasks': 'आपके टास्क अपडेट कर रहा है',
      'notify_user': 'आपको नोट भेज रहा है',
      'usage_report': 'उपयोग जाँच रहा है',
      'device_read': 'आपके डिवाइस का डेटा पढ़ रहा है',
      'device_access': 'डिवाइस एक्सेस माँग रहा है',
      'pages_publish': 'पेज पब्लिश कर रहा है',
      'pages': 'पेज अपडेट कर रहा है',
      'media': 'इमेज बना रहा है',
      'media_video': 'वीडियो बना रहा है',
      'bots_create': 'नया बॉट बना रहा है',
      'bots_update': 'बॉट अपडेट कर रहा है',
      'bots_list': 'आपके बॉट देख रहा है',
      'bots_archive': 'बॉट आर्काइव कर रहा है',
      'channel_send': 'संदेश भेज रहा है',
      'links_ask': 'किसी संपर्क के असिस्टेंट से पूछ रहा है',
      'logins_list': 'सहेजे गए लॉगिन देख रहा है',
      'replay_run': 'सहेजे गए चरण दोहरा रहा है',
      'replay_save': 'ये चरण सहेज रहा है',
      'setup_apply': 'सेटअप का सुझाव दे रहा है',
      'sidebar_organize': 'आपका साइडबार व्यवस्थित कर रहा है',
      'suggestions_add': 'सुझाव जोड़ रहा है',
      'teach_save_draft': 'ड्राफ़्ट स्किल सहेज रहा है',
      'welcome_name': 'नाम चुन रहा है',
      'secrets_request': 'आपसे सीक्रेट माँग रहा है',
      'pages_list': 'आपके पेज देख रहा है',
      'pages_share': 'पेज कौन देख सकता है यह बदल रहा है',
      'projects_create': 'प्रोजेक्ट शुरू कर रहा है',
      'projects_status': 'प्रोजेक्ट जाँच रहा है',
      'projects_update': 'प्रोजेक्ट अपडेट कर रहा है',
      'projects': 'प्रोजेक्ट की योजना बना रहा है',
      'payments': 'भुगतान करने के लिए कह रहा है',
      'voice_call': 'किसी बिज़नेस को कॉल कर रहा है',
      'voice_call_user': 'आपको कॉल कर रहा है',
      'tools_load': 'तैयार हो रहा है',
      'ui_show': 'आपको कुछ दिखा रहा है',
      'start_task': 'चैट में शुरू कर रहा है',
      'adult_sites_turn_on': 'वयस्क साइटें चालू करने के लिए कह रहा है',
      'connections_attach': 'ऐप का उपयोग शुरू कर रहा है',
      'mail_send': 'ईमेल भेज रहा है',
      'mail_claim': 'ईमेल पता ले रहा है',
      'other': 'इस पर काम कर रहा है',
    });
    return '$_temp0';
  }

  @override
  String toolDid(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'अपनी तस्वीर बदली',
      'memory_search': 'आपकी मेमोरी में खोजा',
      'memory_write': 'मेमोरी में सहेजा',
      'memory': 'अपनी मेमोरी अपडेट की',
      'knowledge_search': 'आपकी जानकारी में देखा',
      'web_search': 'वेब पर खोजा',
      'web': 'वेब पेज पढ़ा',
      'browser_open': 'वेबसाइट खोली',
      'browser_click': 'पेज पर क्लिक किया',
      'browser_type': 'पेज पर टाइप किया',
      'browser_press': 'कुंजी दबाई',
      'browser_scroll': 'पेज स्क्रॉल किया',
      'browser_look': 'पेज देखा',
      'desktop_click': 'स्क्रीन पर क्लिक किया',
      'desktop_type': 'टाइप किया',
      'desktop_press': 'कुंजियाँ दबाईं',
      'desktop_launch': 'ऐप खोला',
      'desktop_look': 'स्क्रीन देखी',
      'shell': 'अपने कंप्यूटर पर काम किया',
      'files_read': 'फ़ाइल पढ़ी',
      'files_write': 'फ़ाइल लिखी',
      'files_list': 'फ़ाइलें देखीं',
      'files_search': 'फ़ाइलें खोजीं',
      'files_from_chat': 'चैट से फ़ाइल ली',
      'http': 'किसी सेवा से संपर्क किया',
      'data_search': 'डेटा खोजा',
      'data_call': 'डेटा प्राप्त किया',
      'skills_load': 'स्किल इस्तेमाल किया',
      'skills_create': 'नया स्किल सीखा',
      'skills_update': 'स्किल बेहतर बनाया',
      'checkpoint': 'रीस्टोर पॉइंट सहेजा',
      'computer_restart': 'अपना कंप्यूटर रीस्टार्ट किया',
      'takeover': 'कंट्रोल लेने के लिए कहा',
      'delegate': 'सहायक से पूछा',
      'routines_list': 'आपके रूटीन देखे',
      'routines_create': 'रूटीन सेट अप किया',
      'routines_update': 'रूटीन अपडेट किया',
      'routines_delete': 'रूटीन हटाया',
      'watchers_create': 'निगरानी सेट अप की',
      'watchers_list': 'आपकी निगरानी देखी',
      'watchers_delete': 'निगरानी हटाई',
      'tasks_list': 'आपके टास्क देखे',
      'tasks_create': 'टास्क जोड़ा',
      'tasks': 'आपके टास्क अपडेट किए',
      'notify_user': 'आपको नोट भेजा',
      'usage_report': 'उपयोग जाँचा',
      'device_read': 'आपके डिवाइस का डेटा पढ़ा',
      'device_access': 'डिवाइस एक्सेस माँगा',
      'pages_publish': 'पेज पब्लिश किया',
      'pages': 'पेज अपडेट किया',
      'media': 'इमेज बनाई',
      'media_video': 'वीडियो बनाया',
      'bots_create': 'नया बॉट बनाया',
      'bots_update': 'बॉट अपडेट किया',
      'bots_list': 'आपके बॉट देखे',
      'bots_archive': 'बॉट आर्काइव किया',
      'channel_send': 'संदेश भेजा',
      'links_ask': 'किसी संपर्क के असिस्टेंट से पूछा',
      'logins_list': 'सहेजे गए लॉगिन देखे',
      'replay_run': 'सहेजे गए चरण दोहराए',
      'replay_save': 'ये चरण सहेजे',
      'setup_apply': 'सेटअप का सुझाव दिया',
      'sidebar_organize': 'आपका साइडबार व्यवस्थित किया',
      'suggestions_add': 'सुझाव जोड़ा',
      'teach_save_draft': 'ड्राफ़्ट स्किल सहेजा',
      'welcome_name': 'नाम चुना',
      'secrets_request': 'आपसे सीक्रेट माँगा',
      'pages_list': 'आपके पेज देखे',
      'pages_share': 'पेज कौन देख सकता है यह बदला',
      'projects_create': 'प्रोजेक्ट शुरू किया',
      'projects_status': 'प्रोजेक्ट जाँचा',
      'projects_update': 'प्रोजेक्ट अपडेट किया',
      'projects': 'प्रोजेक्ट की योजना बनाई',
      'payments': 'भुगतान करने के लिए कहा',
      'voice_call': 'किसी बिज़नेस को कॉल किया',
      'voice_call_user': 'आपको कॉल किया',
      'tools_load': 'तैयार हो गया',
      'ui_show': 'आपको कुछ दिखाया',
      'start_task': 'चैट में शुरू किया',
      'adult_sites_turn_on': 'वयस्क साइटें चालू करने के लिए कहा',
      'connections_attach': 'ऐप का उपयोग शुरू किया',
      'mail_send': 'ईमेल भेजा',
      'mail_claim': 'ईमेल पता मिल गया',
      'other': 'हो गया',
    });
    return '$_temp0';
  }

  @override
  String toolUsingApp(String app) {
    return '$app का उपयोग हो रहा है';
  }

  @override
  String toolUsedApp(String app) {
    return '$app का उपयोग किया';
  }

  @override
  String get toolDetails => 'विवरण';

  @override
  String approvalAsking(String bot) {
    return '$bot पहले पूछ रहा है';
  }

  @override
  String get approvalLookClosely => 'इसकी अनुमति देने से पहले ध्यान से देखें';

  @override
  String approvalAttachConnection(String app) {
    return '$app का उपयोग शुरू करें, जो पहले से इस वर्कस्पेस में जुड़ा है';
  }

  @override
  String approvalDontAskAgain(String bot) {
    return '$bot को बिना पूछे यह करने दें';
  }

  @override
  String get pageShareToPublic => 'लिंक वाला कोई भी व्यक्ति इसे खोल सकेगा';

  @override
  String get pageShareToWorkspace => 'इस वर्कस्पेस में हर कोई इसे खोल सकेगा';

  @override
  String get pageShareToPrivate => 'इसे खोलने का एक्सेस केवल आपके पास होगा';

  @override
  String approvalAllowedLine(String what) {
    return 'अनुमति दी गई: $what';
  }

  @override
  String approvalDeclinedLine(String what) {
    return 'अस्वीकार किया गया: $what';
  }

  @override
  String approvalExpiredLine(String what) {
    return 'समय पर जवाब नहीं मिला: $what';
  }

  @override
  String approvalStepFailed(String what) {
    return 'अनुमति दी गई, लेकिन यह काम नहीं किया: $what';
  }

  @override
  String approvalStepFailedWhy(String what, String reason) {
    return 'अनुमति दी गई, लेकिन यह काम नहीं किया: $what. $reason';
  }

  @override
  String get callToolFailed => 'वह काम नहीं कर सका';

  @override
  String get callToolNeedsOk => 'आगे बढ़ने के लिए आपकी मंज़ूरी चाहिए';

  @override
  String get callToolAllow => 'अनुमति दें';

  @override
  String get callToolNotNow => 'अभी नहीं';

  @override
  String get callToolAllowed => 'अनुमति दी गई। नतीजा चैट में दिखेगा';

  @override
  String get callToolDeclined => 'आपने अभी नहीं कहा';

  @override
  String get callToolBackground => 'अभी काम जारी है। नतीजा चैट में दिखेगा';

  @override
  String get callToolInChat => 'नतीजा चैट में दिखेगा';

  @override
  String callToolSeconds(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString सेकंड';
  }

  @override
  String get callNeedsKeyTitle => 'कॉल के लिए Google AI कुंजी ज़रूरी है';

  @override
  String get callNeedsKeyBody =>
      'लाइव कॉल Google के Gemini Live पर चलते हैं, इसलिए इस वर्कस्पेस को एक Google AI कुंजी की ज़रूरत है। इसका उपयोग केवल कॉल के लिए होता है: ज़ोर से पढ़ना, बोलकर लिखना, इमेज और वीडियो OpenRouter पर चलते हैं। Google आपको AI Studio में एक मुफ़्त कुंजी देता है: उसे वहाँ बनाएँ, फिर मॉडल कुंजियाँ में जोड़ें और कॉल तुरंत काम करने लगेंगी। केवल वर्कस्पेस ओनर और एडमिन ही कुंजियाँ जोड़ सकते हैं।';

  @override
  String get callAddKey => 'Google AI कुंजी जोड़ें';

  @override
  String get callGetFreeKey => 'Google से मुफ़्त कुंजी लें';

  @override
  String get callMicUnmute => 'माइक अनम्यूट';

  @override
  String get videoUnmute => 'आवाज़ चालू करें';

  @override
  String get callMicMute => 'माइक म्यूट';

  @override
  String get videoMute => 'आवाज़ बंद करें';

  @override
  String get hangUp => 'कॉल काटें';

  @override
  String callWith(String bot) {
    return '$bot के साथ कॉल';
  }

  @override
  String callSwitchTitle(String from, String to) {
    return '$from के साथ कॉल समाप्त करें और $to को कॉल करें?';
  }

  @override
  String get callSwitchBody =>
      'एक समय में एक ही कॉल चल सकती है। मौजूदा कॉल पहले उसकी चैट में सहेजी जाती है।';

  @override
  String get callSwitchConfirm => 'समाप्त करें और कॉल करें';

  @override
  String get callVoiceConsentTitle => 'आपकी आवाज़ Google को भेजी जाती है';

  @override
  String get callVoiceConsentBody =>
      'लाइव कॉल में, Casama आपकी आवाज़ और आपकी कही हुई बातें सीधे Google Gemini Live को भेजता है, जो सुनता है और आपके बॉट के जवाब बोलता है। Casama Cloud पर, कॉल के शब्द OpenRouter के ज़रिए DeepSeek (जवाबों के लिए) और TypeSafe, Perplexity, और OpenAI (सुरक्षा और कार्रवाई की जाँच के लिए) तक भी जाते हैं, समान डेटा सुरक्षा के तहत और कभी भी AI प्रशिक्षण के लिए नहीं। जब तक आप सहमत न हों, कुछ भी नहीं भेजा जाता। सेटिंग्स › गोपनीयता में इसे कभी भी बंद किया जा सकता है।';

  @override
  String get callVoiceConsentAgree => 'सहमत हों और कॉल करें';

  @override
  String get callVoiceConsentNotNow => 'अभी नहीं';

  @override
  String get callEndedLost =>
      'कनेक्शन बहुत देर तक कटने की वजह से कॉल समाप्त हो गई।';

  @override
  String get callMinimize => 'छोटा करें';

  @override
  String get callEndCall => 'कॉल समाप्त करें';

  @override
  String get callEndAndAnswer => 'समाप्त करें और उत्तर दें';

  @override
  String get callReconnecting => 'फिर से कनेक्ट हो रहा है…';

  @override
  String callMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '$count मिनट',
      zero: 'एक मिनट से कम',
    );
    return '$_temp0';
  }

  @override
  String callBubbleLabel(String bot, String time) {
    return '$bot के साथ कॉल, $time, लौटने के लिए टैप करें';
  }

  @override
  String callReturnBar(String bot) {
    return '$bot के साथ कॉल पर, लौटने के लिए टैप करें';
  }

  @override
  String get callOpen => 'कॉल खोलें';

  @override
  String get callOnHold => 'होल्ड पर';

  @override
  String get callNotificationLive => 'कॉल पर';

  @override
  String get callNotificationMuted => 'म्यूट';

  @override
  String get callNotificationChannel => 'कॉल';

  @override
  String callTabTitle(String time) {
    return 'कॉल पर · $time';
  }

  @override
  String get callMenuShow => 'कॉल दिखाएँ';

  @override
  String get callJobWorking => 'इस पर काम कर रहा है';

  @override
  String callJobStrip(String task) {
    return 'इस पर काम जारी: $task';
  }

  @override
  String callJobNeedsYou(String task) {
    return 'आपकी ज़रूरत है: $task';
  }

  @override
  String get callTileWatching => 'लाइव व्यू';

  @override
  String get callTileDone => 'हो गया';

  @override
  String get callTileNeedsYou => 'आपकी ज़रूरत है';

  @override
  String callTileLabel(String state) {
    return 'बॉट की स्क्रीन, $state। पूरा आकार देखने के लिए टैप करें';
  }

  @override
  String get callTileHide => 'स्क्रीन छिपाएँ';

  @override
  String get screenCardLive => 'लाइव';

  @override
  String screenCardLabel(String bot, String state) {
    return '$bot की स्क्रीन, $state';
  }

  @override
  String get screenCardOpen => 'फ़ुल स्क्रीन खोलें';

  @override
  String get screenCardYouHave => 'स्क्रीन अब आपके कंट्रोल में है';

  @override
  String screenCardHeldBy(String name) {
    return 'स्क्रीन $name के पास है';
  }

  @override
  String get screenCardMore => 'अन्य विकल्प';

  @override
  String screenCardIntro(String bot) {
    return '$bot की स्क्रीन। देखने के लिए टैप करें, हटाने के लिए खींचें।';
  }

  @override
  String get screenCardHideForNow => 'अभी के लिए छिपाएँ';

  @override
  String get screenCardDontShow => 'अपने आप न दिखाएँ';

  @override
  String get screenCardTurnedOff =>
      'स्क्रीन कार्ड बंद है। इसे सेटिंग्स में फिर से चालू करें।';

  @override
  String get screenCardOfferOff =>
      'स्क्रीन कार्ड बार-बार छिपाना पड़ रहा है? इसे बंद किया जा सकता है।';

  @override
  String get screenCardTurnOff => 'बंद करें';

  @override
  String screenCardNeedsYou(String bot) {
    return 'स्क्रीन पर $bot को आपकी ज़रूरत है';
  }

  @override
  String callRecapTitle(String length) {
    return 'कॉल · $length';
  }

  @override
  String get callRecapStarted => 'कॉल पर शुरू किया गया';

  @override
  String get callRecapTaskDone => 'हो गया';

  @override
  String get callRecapTaskFailed => 'पूरा नहीं हुआ';

  @override
  String get callRecapTaskStopped => 'रोका गया';

  @override
  String get callRecapTaskRunning => 'अभी काम जारी है';

  @override
  String get callRecapOpenRun => 'देखें कि इसने क्या किया';

  @override
  String get summarizeCalls => 'कॉल का सारांश बनाएँ';

  @override
  String get summarizeCallsHelp =>
      'हर कॉल के बाद, इसका कार्ड बताता है कि यह किस बारे में थी और आगे क्या है। इसमें बॉट के छोटे मॉडल का थोड़ा उपयोग होता है।';

  @override
  String callCardVoice(String length) {
    return 'वॉइस कॉल · $length';
  }

  @override
  String callCardPhone(String length) {
    return 'फ़ोन कॉल · $length';
  }

  @override
  String callCardDropped(String length) {
    return 'कॉल कट गई · $length';
  }

  @override
  String callCardMissed(String name) {
    return '$name की मिस्ड कॉल';
  }

  @override
  String callCardLive(String name) {
    return '$name के साथ कॉल पर';
  }

  @override
  String get callCardLiveElsewhere => 'किसी अन्य डिवाइस पर कॉल जारी है';

  @override
  String get callCardReturn => 'कॉल पर लौटें';

  @override
  String callCardBotHungUp(String name) {
    return '$name ने कॉल काट दी';
  }

  @override
  String get callCardEndedQuiet => 'कुछ देर की चुप्पी के बाद समाप्त हुई';

  @override
  String get callCardEndedLimit => 'कॉल की सीमा पूरी होने पर समाप्त हुई';

  @override
  String get callCardWritingSummary => 'सारांश लिखा जा रहा है…';

  @override
  String callCardSummaryBy(String name) {
    return '$name द्वारा सारांश';
  }

  @override
  String get callCardNextSteps => 'अगले चरण';

  @override
  String get callCardDoIt => 'यह करें';

  @override
  String get callCardDismissStep => 'हटाएँ';

  @override
  String get callCardStepStarted => 'शुरू हुआ';

  @override
  String get callCardStepFailed => 'वह शुरू नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get callCardDoneOnCall => 'कॉल पर पूरा किया गया';

  @override
  String callCardMore(int count) {
    return '$count और';
  }

  @override
  String callCardTranscript(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ट्रांसक्रिप्ट · $count संदेश',
      one: 'ट्रांसक्रिप्ट · $count संदेश',
      zero: 'ट्रांसक्रिप्ट · कोई संदेश नहीं',
    );
    return '$_temp0';
  }

  @override
  String get callCardTranscriptTitle => 'ट्रांसक्रिप्ट';

  @override
  String get callCardSearchTranscript => 'ट्रांसक्रिप्ट में खोजें';

  @override
  String get callCardNoMatches => 'कोई मिलान नहीं';

  @override
  String get callCardYou => 'आप';

  @override
  String get callCardCallBack => 'वापस कॉल करें';

  @override
  String get callCardCopy => 'कॉपी करें';

  @override
  String get callCardCopied => 'कॉपी किया गया';

  @override
  String get callCardShare => 'साझा करें';

  @override
  String get callCardMoreActions => 'अधिक';

  @override
  String get callCardDelete => 'कॉल हटाएँ';

  @override
  String get callCardDeleteTitle => 'क्या यह कॉल हटाएँ?';

  @override
  String get callCardDeleteBody =>
      'इसका कार्ड और ट्रांसक्रिप्ट इस चैट से हटा दिए जाते हैं। इसने जो काम शुरू किए उनके नतीजे बने रहते हैं।';

  @override
  String get callCardDeleted => 'कॉल हटाई गई';

  @override
  String get callCardDeleteFailed => 'कॉल हटाई नहीं जा सकी';

  @override
  String callCardSemantics(String title, String summary) {
    return '$title। $summary';
  }

  @override
  String replyLatency(int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return '$msString ms में जवाब शुरू हुआ';
  }

  @override
  String get voiceSettings => 'आवाज़';

  @override
  String get voiceSettingsHelp =>
      'ज़ोर से पढ़ने की आवाज़ और कॉल पर बॉट के पास मौजूद टूल';

  @override
  String get callTools => 'कॉल पर टूल';

  @override
  String get callToolsHelp =>
      'कॉल में पहले से ही मेमोरी, वेब खोज, आपके लिए नोट, रूटीन और टिकट शामिल हैं, और बड़े काम चैट को सौंप दिए जाते हैं। वे जुड़े हुए ऐप्स के टूल जोड़ें जिनका बॉट को लाइव उपयोग करना चाहिए; हर एक से हर कॉल की लागत थोड़ी बढ़ जाती है।';

  @override
  String get callToolsNone =>
      'इस बॉट के लिए अभी कोई जुड़ा ऐप चालू नहीं है। इसके इंटीग्रेशन में कोई एक चालू करें, फिर यहाँ इसके टूल चुनें।';

  @override
  String get openIntegrations => 'इंटीग्रेशन खोलें';

  @override
  String callToolsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString जुड़े ऐप टूल जोड़े गए',
      one: '$countString जुड़े ऐप टूल जोड़े गए',
      zero: 'केवल बिल्ट-इन वॉइस टूल',
    );
    return '$_temp0';
  }

  @override
  String get voiceId => 'वॉइस ID (वैकल्पिक)';

  @override
  String get voiceIdHelp =>
      'Gemini की आवाज़ का नाम, जैसे Kore या Puck; खाली छोड़ने पर Kore उपयोग होता है';

  @override
  String get useThisComputer => 'बॉट के लिए इस कंप्यूटर का उपयोग करें';

  @override
  String get companionDesktopOnly =>
      'केवल डेस्कटॉप ऐप (macOS, Windows, Linux) ही बॉट कंप्यूटर के रूप में काम कर सकता है।';

  @override
  String get companionIntro =>
      'चुने गए बॉट को इस कंप्यूटर पर काम करने दें: कमांड चलाना, आपके चुने फ़ोल्डरों में फ़ाइलें बदलना, ब्राउज़ करना और ऐप्स उपयोग करना। वे जो कुछ भी करते हैं वह स्क्रीन पर दिखता है और उसे रोका जा सकता है। जब तक आप हर क्षमता को मंज़ूर न करें, तब तक यह बंद रहता है।';

  @override
  String get thisComputer => 'यह कंप्यूटर';

  @override
  String get companionOnline =>
      'चालू: जिन बॉट को अनुमति दी जाए, वे इस कंप्यूटर का उपयोग कर सकते हैं';

  @override
  String get companionError =>
      'Casama से संपर्क नहीं हो पा रहा; फिर से कोशिश की जा रही है';

  @override
  String get companionOff => 'बंद';

  @override
  String get companionCapabilities => 'बॉट क्या कर सकते हैं';

  @override
  String get companionCapabilitiesHelp =>
      'हर एक को मंज़ूर करें। बॉट की आज़ादी कुछ भी हो, ज़्यादा जोखिम वाले कामों में हमेशा पूछा जाता है।';

  @override
  String get capShell => 'कमांड चलाएँ (साझा फ़ोल्डरों के अंदर)';

  @override
  String get capFiles => 'साझा फ़ोल्डरों में फ़ाइलें पढ़ें और बदलें';

  @override
  String get capBrowser =>
      'ब्राउज़र का उपयोग करें (इसका अपना, आपके ब्राउज़र से अलग)';

  @override
  String get capDesktop => 'डेस्कटॉप ऐप्स का उपयोग करें';

  @override
  String get sharedFolders => 'साझा फ़ोल्डर';

  @override
  String get sharedFoldersHelp =>
      'बॉट केवल इन्हीं फ़ोल्डरों तक पहुँच सकते हैं।';

  @override
  String get addFolder => 'फ़ोल्डर जोड़ें';

  @override
  String get botsAllowed => 'अनुमत बॉट';

  @override
  String get botsAllowedHelp =>
      'अनुमत बॉट इस कंप्यूटर पर भी काम कर सकते हैं। हर एक अपना कंप्यूटर रखता है और जब तक किसी काम को इसकी ज़रूरत न हो, उसी का उपयोग करता है।';

  @override
  String get worksOnTitle => 'काम करने की जगह';

  @override
  String worksOnSubtitle(String bot) {
    return '$bot आपके लिए कमांड कहाँ चलाता है, फ़ाइलें कहाँ इस्तेमाल करता है और कहाँ ब्राउज़ करता है।';
  }

  @override
  String get worksOnAuto => 'स्वचालित';

  @override
  String worksOnAutoHelp(String bot) {
    return '$bot हर कदम के लिए खुद चुनता है: अपना कंप्यूटर, जब तक काम को आपके कंप्यूटर की ज़रूरत न हो।';
  }

  @override
  String get worksOnBot => 'केवल बॉट का कंप्यूटर';

  @override
  String get worksOnBotHelp => 'आपके कंप्यूटर का बिल्कुल उपयोग नहीं होता।';

  @override
  String get worksOnMine => 'केवल मेरा कंप्यूटर';

  @override
  String get worksOnMineHelp =>
      'सब कुछ आपके कंप्यूटर पर होता है, इसलिए इसका चालू रहना ज़रूरी है।';

  @override
  String worksOnMineHelpNamed(String computer) {
    return 'सब कुछ $computer पर होता है, इसलिए इसका चालू रहना ज़रूरी है।';
  }

  @override
  String worksOnLine(String mode) {
    return 'काम करने की जगह: $mode';
  }

  @override
  String placesTitle(String bot) {
    return '$bot कहाँ काम करता है';
  }

  @override
  String get placesSubtitle =>
      'यहाँ देखने के लिए कंप्यूटर चुनें। काम करने की जगह तय करती है कि बॉट अपना काम कहाँ करता है।';

  @override
  String placesBarLabel(String computer, String mode) {
    return '$computer दिख रहा है। काम करने की जगह: $mode। बदलें';
  }

  @override
  String get placeYoursOnline => 'आपका कंप्यूटर · ऑनलाइन';

  @override
  String get placeYoursOffline => 'आपका कंप्यूटर · ऑफ़लाइन';

  @override
  String get placeTeamComputer => 'टीम कंप्यूटर';

  @override
  String placeBotsOwn(String bot) {
    return '$bot का अपना कंप्यूटर';
  }

  @override
  String actionOnComputer(String action, String computer) {
    return '$computer पर $action';
  }

  @override
  String get botYourComputer => 'आपका कंप्यूटर';

  @override
  String botYourComputerLine(String computer, String mode) {
    return '$computer · $mode';
  }

  @override
  String get botYourComputerNone => 'आपके किसी भी कंप्यूटर पर अनुमति नहीं है';

  @override
  String botYourComputerHow(String bot) {
    return '$bot को आपके कंप्यूटर पर भी काम करने देने के लिए, उस कंप्यूटर पर Casama खोलें और सेटिंग्स → बॉट के लिए इस कंप्यूटर का उपयोग करें → अनुमत बॉट में इसे चालू करें। फिर भी इसका अपना कंप्यूटर बना रहता है।';
  }

  @override
  String get routineWhere => 'यह कहाँ काम करता है';

  @override
  String get routineWhereHelp =>
      'यह रूटीन कमांड कहाँ चलाता है और फ़ाइलें कहाँ उपयोग करता है।';

  @override
  String get routineWhereBot => 'बॉट का कंप्यूटर';

  @override
  String get routineWhereBotHelp =>
      'आपका कंप्यूटर चालू हो या न हो, यह चलता है।';

  @override
  String get routineWhereMine => 'चालू रहने पर मेरा कंप्यूटर';

  @override
  String get routineWhereMineHelp =>
      'आपकी अपनी फ़ाइलों और ऐप्स पर काम के लिए। कंप्यूटर बंद होने पर रन इसकी जानकारी देता है।';

  @override
  String get routineUsesComputer => 'कंप्यूटर का उपयोग करता है';

  @override
  String get routineUsesComputerOn =>
      'फ़ाइलें सहेज सकता है, कमांड चला सकता है और पेज ब्राउज़ कर सकता है।';

  @override
  String get routineUsesComputerOff =>
      'केवल आपके ऐप्स, वेब और मेमोरी पढ़ता है। तेज़ है, और कभी कंप्यूटर को जगाता नहीं।';

  @override
  String get computerBotsAllowed => 'अनुमत बॉट';

  @override
  String get unpairComputer => 'इस कंप्यूटर का उपयोग बंद करें और अनपेयर करें';

  @override
  String botActingHere(String bot, String action) {
    return '$bot इस कंप्यूटर पर काम कर रहा है: $action';
  }

  @override
  String get quickAsk => 'तुरंत पूछें';

  @override
  String get quickAskHint => 'बॉट से कुछ भी पूछें…';

  @override
  String get bot => 'बॉट';

  @override
  String get adminConsole => 'Admin console';

  @override
  String get adminLockNow => 'Lock now';

  @override
  String get adminGroupMoney => 'Money';

  @override
  String get adminGroupPeople => 'People';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAboutOverview =>
      'What\'s happening on this server right now.';

  @override
  String get adminAboutCosts =>
      'What Casama spends, what it charges, and the margin.';

  @override
  String get adminAboutPricing => 'Plans, credit packs and markup.';

  @override
  String get adminAboutVendors =>
      'Usage and balances at the services Casama pays for.';

  @override
  String get adminAboutResets =>
      'Saved resets people can use when they hit a limit.';

  @override
  String get adminAboutUsers =>
      'Everyone with an account, and how recently they were here.';

  @override
  String get adminAboutWorkspaces =>
      'Quotas, suspensions and what each workspace costs.';

  @override
  String get adminAboutWaitlist =>
      'Who\'s waiting to get in, invites and the sign-up gate.';

  @override
  String get adminAboutSupport => 'Help requests from people using Casama.';

  @override
  String get adminAboutReports => 'Content and links people reported.';

  @override
  String get adminAboutAbuse =>
      'Blocked mining, floods, blocked sign-ups and suspensions.';

  @override
  String get adminAboutServices =>
      'Models, connections, app settings and service health.';

  @override
  String get adminAboutDomains =>
      'Domains people bought or connected, and their orders.';

  @override
  String get adminAboutMail =>
      'Bot email addresses, sending health and reserved names.';

  @override
  String get adminAboutSecurity =>
      'The admin PIN and the devices that can unlock this console.';

  @override
  String get adminRefresh => 'Refresh';

  @override
  String get adminClearSearch => 'Clear search';

  @override
  String get adminSortBy => 'Sort by';

  @override
  String adminSortLabel(String name) {
    return 'Sort: $name';
  }

  @override
  String get adminMoreActions => 'More actions';

  @override
  String get adminLockChipHelp =>
      'Locks after 5 minutes without activity. Tap to lock now.';

  @override
  String get adminGoToSection => 'Go to a section or setting';

  @override
  String get adminNoSectionMatch => 'Nothing matches.';

  @override
  String get adminSearchHint => 'Search the console';

  @override
  String adminSearchNone(String query) {
    return 'Nothing in the console matches “$query”.';
  }

  @override
  String get adminNeedsAttention => 'Needs attention';

  @override
  String get adminAllClear => 'All clear. Nothing needs you right now.';

  @override
  String adminAttentionVendors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vendors are low or out',
      one: '1 vendor is low or out',
    );
    return '$_temp0';
  }

  @override
  String adminAttentionFailedRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs failed in the last 24 hours',
      one: '1 run failed in the last 24 hours',
    );
    return '$_temp0';
  }

  @override
  String adminAttentionTickets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open help requests',
      one: '1 open help request',
    );
    return '$_temp0';
  }

  @override
  String adminAttentionReports(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new reports to review',
      one: '1 new report to review',
    );
    return '$_temp0';
  }

  @override
  String adminAttentionAbuse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abuse signals in the last 24 hours',
      one: '1 abuse signal in the last 24 hours',
    );
    return '$_temp0';
  }

  @override
  String adminAttentionWaitlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people waiting to get in',
      one: '1 person waiting to get in',
    );
    return '$_temp0';
  }

  @override
  String adminAttentionDomains(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count domain orders need you',
      one: '1 domain order needs you',
    );
    return '$_temp0';
  }

  @override
  String get adminUnlock => 'Unlock admin console';

  @override
  String get adminLockedHelp =>
      'It\'s locked to keep this instance safe. Verify it\'s you to continue.';

  @override
  String get adminConfirmAction => 'Confirm admin action';

  @override
  String get adminConfirmActionHelp =>
      'This action changes the instance. Verify it\'s you to continue.';

  @override
  String get adminConfirmIdentity => 'Confirm it\'s you';

  @override
  String get adminConfirmSignInCodeHelp =>
      'This code signs another device in as you. Verify your password or a fresh email code to continue.';

  @override
  String get adminConfirmOwnerActionHelp =>
      'Verify your password or a fresh email code to continue.';

  @override
  String get adminVerifyPassword => 'Verify password';

  @override
  String get adminSendCode => 'Send an email code';

  @override
  String get adminCodeSent =>
      'We sent a code to your account email. Enter it below to continue.';

  @override
  String get adminVerifyCode => 'Verify code';

  @override
  String get adminAuthenticationFailed =>
      'Could not verify your identity. Check your password or code and try again.';

  @override
  String get adminTwoStepHelp =>
      'Your account uses two-step sign-in. Enter the 6-digit code from your authenticator app to finish.';

  @override
  String get adminTwoStepTip =>
      'Tip: turn on two-step sign-in in Settings. Without it, anyone who can read your email on this device can unlock the console with an emailed code.';

  @override
  String get adminUnlockDevice => 'Unlock with screen lock';

  @override
  String get adminDeviceReason => 'Confirm it\'s you for the admin console';

  @override
  String get adminVerifyPasskey => 'Verify with a passkey';

  @override
  String get adminOrPassword => 'or use your password';

  @override
  String get adminPasskeyTip =>
      'Tip: add a passkey in Settings → Passkeys to verify with Face ID or a fingerprint instead of your password.';

  @override
  String get adminSecurity => 'Security';

  @override
  String get adminPinTitle => 'Admin PIN';

  @override
  String get adminPinSet => 'Set an admin PIN';

  @override
  String get adminPinChange => 'Change the admin PIN';

  @override
  String get adminPinRemove => 'Remove the admin PIN';

  @override
  String get adminPinHelp =>
      '6 digits to unlock the console and confirm changes, instead of your password. Five wrong tries turn it off.';

  @override
  String get adminPinOffHelp =>
      'Turned off after too many wrong tries. Set a new one.';

  @override
  String get adminPinSetupBody =>
      '6 digits for the admin console. Kept on your server, never on this device.';

  @override
  String get adminPinSaved => 'Admin PIN saved';

  @override
  String get adminPinRemoved => 'Admin PIN removed';

  @override
  String get adminPinLabel => 'Admin PIN';

  @override
  String adminPinWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tries left',
      one: '1 try left',
    );
    return 'Wrong PIN. $_temp0.';
  }

  @override
  String get adminPinTurnedOff =>
      'Too many wrong PINs: the admin PIN is turned off. Use a passkey or your password, then set a new PIN under Security.';

  @override
  String get adminUnlockTitle => 'Unlock the admin console';

  @override
  String get adminConfirmTitle => 'Confirm it\'s you';

  @override
  String get adminMethodFaceId => 'Face ID';

  @override
  String get adminMethodTouchId => 'Touch ID';

  @override
  String get adminMethodFingerprint => 'Fingerprint';

  @override
  String get adminMethodScreenLock => 'Screen lock';

  @override
  String get adminMethodPasskey => 'Passkey';

  @override
  String get adminMethodPin => 'PIN';

  @override
  String get adminMethodPassword => 'Password';

  @override
  String get adminMethodEmail => 'Email';

  @override
  String get adminMethodsLabel => 'Ways to verify';

  @override
  String adminDevicePrompt(String method) {
    return 'Use $method on this device.';
  }

  @override
  String get adminPasskeyPrompt =>
      'Use a passkey saved on this device or your phone.';

  @override
  String get adminPinPrompt => 'Enter your admin PIN';

  @override
  String get adminPinForgot => 'Forgot it? Use your password';

  @override
  String get adminPasswordForgot => 'Forgot it? Get an email code';

  @override
  String get adminShowPassword => 'Show password';

  @override
  String get adminHidePassword => 'Hide password';

  @override
  String get adminPasswordWrong => 'That password didn\'t work';

  @override
  String get adminCodeWrong => 'That code didn\'t work';

  @override
  String get adminVerifyFailed => 'Couldn\'t verify. Try again';

  @override
  String get adminCodeSendFailed => 'Couldn\'t send the code. Try again';

  @override
  String get adminEmailPrompt => 'We\'ll email you a 6-digit code.';

  @override
  String adminSendCodeTo(String email) {
    return 'Send a code to $email';
  }

  @override
  String adminCodeSentTo(String email) {
    return 'Enter the code we sent to $email';
  }

  @override
  String adminResendIn(String time) {
    return 'Resend in $time';
  }

  @override
  String get adminResendCode => 'Resend code';

  @override
  String adminStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get adminStepEmailCode => 'Email code';

  @override
  String get adminStepSignedIn => 'Signed in';

  @override
  String get adminStepAuthenticator => 'Authenticator code';

  @override
  String get adminLockFooter =>
      'Locks after 5 minutes without activity and when you leave the app';

  @override
  String get adminPinEnterAgain => 'Enter it again';

  @override
  String get adminPinRemoveConfirm => 'Remove the admin PIN?';

  @override
  String get adminPinRemoveBody =>
      'You\'ll unlock the console with a passkey, the screen lock or your password instead.';

  @override
  String adminDeviceRemoveConfirm(String name) {
    return 'Remove $name?';
  }

  @override
  String get adminDeviceRemoveBody =>
      'It won\'t unlock the admin console any more. You can set it up again later.';

  @override
  String adminDeviceLastUsed(String when) {
    return 'Last used $when';
  }

  @override
  String get adminDeviceNeverUsed => 'Not used yet';

  @override
  String adminPinTriesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tries left',
      one: '1 try left',
    );
    return '$_temp0';
  }

  @override
  String get adminPinIsSet => 'On';

  @override
  String get adminPinIsOff => 'Turned off';

  @override
  String get adminPinNotSet => 'Not set';

  @override
  String get adminDeviceOfferTitle => 'Use your screen lock next time?';

  @override
  String get adminDeviceOfferBody =>
      'Unlock the admin console and confirm changes with your face, a fingerprint or this device\'s passcode or password. A key in this device\'s secure chip proves it\'s you, and it never leaves the device.';

  @override
  String get adminDeviceOfferNo => 'Not now';

  @override
  String get adminDeviceOfferYes => 'Turn on';

  @override
  String get adminDeviceSetupReason =>
      'Turn on the screen lock for the admin console';

  @override
  String get adminDeviceOn => 'The screen lock is on for the admin console';

  @override
  String get adminDeviceTitle => 'Screen lock';

  @override
  String get adminDeviceTurnOn => 'Use the screen lock on this device';

  @override
  String get adminDeviceHelp =>
      'Your face, a fingerprint or this device\'s passcode or password unlocks the console and confirms changes. No passkey or admin PIN needed.';

  @override
  String get adminDeviceThisOne => 'This device';

  @override
  String get adminDeviceRemove => 'Remove';

  @override
  String get adminDeviceRemoved => 'Removed';

  @override
  String get adminDeviceAgentScope => 'Agent · reads only';

  @override
  String get adminAgentTitle => 'Agents';

  @override
  String get adminAgentHelp =>
      'Agents on your computers read the admin console with their own key. To change anything, they ask you first.';

  @override
  String get adminAgentNothing => 'No agent requests yet';

  @override
  String get adminAgentWaiting => 'Waiting for you';

  @override
  String adminAgentLive(int minutes) {
    return 'Can make changes · $minutes min left';
  }

  @override
  String get adminAgentStop => 'Stop';

  @override
  String get adminAgentStopped => 'Agent access stopped';

  @override
  String get adminAgentReview => 'Review';

  @override
  String adminAgentRequestTitle(String name) {
    return '$name wants to change admin settings';
  }

  @override
  String adminAgentFor(int minutes) {
    return 'For $minutes minutes';
  }

  @override
  String get adminAgentApproveHelp =>
      'Until it ends, the agent can change admin settings, but never your PIN, keys or the admin bot\'s approvals. You can stop it any time under Admin → Security.';

  @override
  String get adminAgentApprove => 'Approve';

  @override
  String get adminAgentDeny => 'Deny';

  @override
  String adminAgentApproved(int minutes) {
    return 'Approved for $minutes minutes';
  }

  @override
  String get adminAgentDenied => 'Denied';

  @override
  String get adminAgentExpired => 'This request expired';

  @override
  String get adminAgentEnded => 'This access has ended';

  @override
  String adminAgentChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes',
      one: '1 change',
      zero: 'No changes',
    );
    return '$_temp0';
  }

  @override
  String get adminAgentConfirm => 'Approve agent access';

  @override
  String adminAgentLogShowAll(int count) {
    return 'Show all $count';
  }

  @override
  String get adminAgentLogTitle => 'Recent agent activity';

  @override
  String adminAgentAction(String action) {
    String _temp0 = intl.Intl.selectLogic(action, {
      'read': 'Read',
      'change': 'Changed',
      'asked': 'Asked for changes',
      'approved': 'Approved',
      'denied': 'Denied',
      'ended': 'Ended',
      'other': '$action',
    });
    return '$_temp0';
  }

  @override
  String get adminOverview => 'Overview';

  @override
  String get adminUsers => 'Users';

  @override
  String get adminWorkspaces => 'Workspaces';

  @override
  String get adminPeopleAll => 'All';

  @override
  String get adminPeopleStatus => 'Status';

  @override
  String get adminPeopleId => 'ID';

  @override
  String get adminPeopleCopyId => 'Copy ID';

  @override
  String get adminPeopleYes => 'Yes';

  @override
  String get adminPeopleNo => 'No';

  @override
  String get adminWsCost30d => 'Cost, 30 days';

  @override
  String get adminWsWithQuotas => 'With quotas';

  @override
  String get adminWsSuspended => 'Suspended';

  @override
  String get adminWsSearch => 'Search workspaces';

  @override
  String get adminWsFilterQuotas => 'Quotas';

  @override
  String get adminWsFilterNearCap => 'Near cap';

  @override
  String get adminWsSortCost => 'Cost';

  @override
  String get adminWsSortMembers => 'Members';

  @override
  String get adminWsSortBots => 'Bots';

  @override
  String get adminWsSortName => 'Name';

  @override
  String get adminWsColWorkspace => 'Workspace';

  @override
  String get adminWsColCost => 'Cost 30d';

  @override
  String get adminWsActive => 'Active';

  @override
  String adminWsNearCap(String usd) {
    return 'Near $usd cap';
  }

  @override
  String get adminWsOverCap => 'Over cap';

  @override
  String adminWsQuotaBots(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Max $n bots',
      one: 'Max 1 bot',
    );
    return '$_temp0';
  }

  @override
  String adminWsQuotaUsd(String usd) {
    return '$usd/mo';
  }

  @override
  String get adminWsNoMatch => 'No workspaces match';

  @override
  String get adminWsGiveReset => 'Give a saved reset';

  @override
  String adminWsUnsuspendQuestion(String name) {
    return 'Lift the suspension on $name?';
  }

  @override
  String get adminWsUnsuspendHelp => 'Its bots and computers can run again.';

  @override
  String adminWsSuspendedDone(String name) {
    return 'Suspended $name';
  }

  @override
  String adminWsLiftedDone(String name) {
    return 'Lifted the suspension on $name';
  }

  @override
  String get adminWsQuotasSaved => 'Quotas saved';

  @override
  String get adminWsPlan => 'Plan';

  @override
  String get adminWsLimits => 'Limits';

  @override
  String get adminWsNoLimits => 'No limits';

  @override
  String get adminWsSuspension => 'Suspension';

  @override
  String get adminWsNotSuspended => 'Not suspended';

  @override
  String get adminWsActions => 'Actions';

  @override
  String get adminQuotaNoLimit => 'No limit';

  @override
  String adminQuotaNowBots(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Now: $n bots',
      one: 'Now: 1 bot',
    );
    return '$_temp0';
  }

  @override
  String adminQuotaNowUsd(String usd) {
    return 'Now: $usd in 30 days';
  }

  @override
  String get adminQuotaPositive => 'Enter a number above 0';

  @override
  String get adminQuotaWhole => 'Enter a whole number';

  @override
  String get adminQuotasHelp => 'Turn on No limit to drop a quota.';

  @override
  String get adminUsersActive7d => 'Active in 7 days';

  @override
  String get adminUsersSearch => 'Search by email';

  @override
  String get adminUsersActive => 'Active';

  @override
  String get adminUsersSortLastActive => 'Last active';

  @override
  String get adminUsersSortEmail => 'Email';

  @override
  String get adminUsersNever => 'Never';

  @override
  String get adminUsersNone => 'No users yet';

  @override
  String get adminUsersNoMatch => 'No users match';

  @override
  String get adminUsersStopKeeping => 'Stop keeping';

  @override
  String adminUsersKeepQuestion(String email) {
    return 'Keep $email?';
  }

  @override
  String adminUsersStopKeepingQuestion(String email) {
    return 'Stop keeping $email?';
  }

  @override
  String get adminUsersStopKeepingHelp =>
      'It can be rested or removed again when it goes unused.';

  @override
  String adminUsersKeptDone(String email) {
    return 'Keeping $email';
  }

  @override
  String adminUsersUnkeptDone(String email) {
    return 'Stopped keeping $email';
  }

  @override
  String get adminUsersJoined => 'Joined';

  @override
  String get adminUsersLastSignIn => 'Last sign-in';

  @override
  String get adminAbuseMining => 'Mining';

  @override
  String get adminAbuseBlockedPorts => 'Blocked ports';

  @override
  String get adminAbuseFloods => 'Floods';

  @override
  String get adminAbuseSignups => 'Sign-ups';

  @override
  String get adminAbuseSuspensions => 'Suspensions';

  @override
  String get adminAbuseNoMatch => 'Nothing of this kind.';

  @override
  String get adminAbuseNoWorkspace => 'No workspace';

  @override
  String get adminServices => 'Services';

  @override
  String get cloudModelsTitle => 'क्लाउड मॉडल';

  @override
  String get cloudModelsHelp =>
      'कुछ ही सेकंड में हर क्लाउड सर्वर पर लागू होता है।';

  @override
  String get adminServicesHealth => 'Health';

  @override
  String get adminServicesModels => 'Models';

  @override
  String get adminServicesAdvanced => 'Advanced';

  @override
  String get adminServicesAllOk => 'Every service is running.';

  @override
  String adminServicesDownSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services are down',
      one: '1 service is down',
    );
    return '$_temp0';
  }

  @override
  String get adminServicesEmpty => 'This server reports no services.';

  @override
  String adminCloudModelsSummary(int count, String chat) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chat on $chat, $count models in all',
      one: 'Chat on $chat, 1 model in all',
    );
    return '$_temp0';
  }

  @override
  String get adminCloudGroupChat => 'Chat & background';

  @override
  String get adminCloudGroupMedia => 'Media';

  @override
  String get adminCloudGroupVoice => 'Voice';

  @override
  String get adminCloudGroupEmbeddings => 'Embeddings';

  @override
  String get adminCloudChat => 'Chat';

  @override
  String get adminCloudChatHelp => 'Answers in chats. An OpenRouter model id.';

  @override
  String get adminCloudBackground => 'Background';

  @override
  String get adminCloudBackgroundHelp =>
      'Titles, summaries and other quiet work.';

  @override
  String get adminCloudImage => 'Images';

  @override
  String get adminCloudImageHelp => 'Makes and edits pictures.';

  @override
  String get adminCloudImageSize => 'Image size';

  @override
  String get adminCloudImageSizeHelp => 'Bigger pictures cost more.';

  @override
  String get adminCloudVideo => 'Video';

  @override
  String get adminCloudVideoHelp => 'Makes short videos, on OpenRouter.';

  @override
  String get adminCloudLive => 'Calls';

  @override
  String get adminCloudLiveHelp => 'Voice calls, on Google\'s Gemini Live.';

  @override
  String get adminCloudTts => 'Read aloud';

  @override
  String get adminCloudTtsHelp => 'Reads answers out loud, on OpenRouter.';

  @override
  String get adminCloudStt => 'Dictation';

  @override
  String get adminCloudSttHelp => 'Turns speech into text, on OpenRouter.';

  @override
  String get adminCloudEmbedding => 'Embeddings';

  @override
  String get adminCloudEmbeddingHelp => 'Finds things in memories and files.';

  @override
  String get adminCloudRequired => 'Enter a model id.';

  @override
  String get adminModelAccessDefaultShort => 'Default';

  @override
  String get adminJsonFormat => 'Format';

  @override
  String adminJsonInvalid(String problem) {
    return 'That isn\'t valid JSON: $problem';
  }

  @override
  String adminJsonWhere(String problem, int line, int column) {
    return '$problem (line $line, column $column)';
  }

  @override
  String get adminJsonNotObject =>
      'This needs to be one JSON object, in curly brackets.';

  @override
  String adminJsonLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines',
      one: '1 line',
    );
    return '$_temp0';
  }

  @override
  String get adminModeForm => 'Form';

  @override
  String get adminModeJson => 'JSON';

  @override
  String get adminResetDefaults => 'Reset to defaults';

  @override
  String adminOverridesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count custom overrides',
      one: '1 custom override',
      zero: 'Using defaults',
    );
    return '$_temp0';
  }

  @override
  String adminDefaultHint(String value) {
    return 'Default: $value';
  }

  @override
  String adminRangeHint(String min, String max) {
    return '$min–$max';
  }

  @override
  String adminInUseHint(String value) {
    return 'In use: $value';
  }

  @override
  String get adminFixJsonToSwitch =>
      'Fix the JSON errors before switching to Form view.';

  @override
  String adminWholeNumberRange(int min, int max) {
    return 'Enter a whole number from $min to $max.';
  }

  @override
  String adminNumberRange(String min, String max) {
    return 'Enter a number from $min to $max.';
  }

  @override
  String get adminCallSilence => 'Silence hang-up (seconds)';

  @override
  String get adminCallSilenceHelp =>
      'Hang up after this long with nobody speaking and no job running.';

  @override
  String get adminCallHeartbeat => 'Heartbeat interval (seconds)';

  @override
  String get adminCallHeartbeatHelp =>
      'How often the app tells the server the call is still open.';

  @override
  String get adminCallAbandoned => 'Abandoned call timeout (seconds)';

  @override
  String get adminCallAbandonedHelp =>
      'End a call if no heartbeat arrives for this long.';

  @override
  String get adminCallMaxMinutes => 'Max call length (minutes)';

  @override
  String get adminCallMaxMinutesHelp => 'Longest a live call may run.';

  @override
  String get adminCallWarning => 'End warning (seconds)';

  @override
  String get adminCallWarningHelp =>
      'How early the bot warns before a time or balance limit.';

  @override
  String get adminCallRingCap => 'Bot rings per day';

  @override
  String get adminCallRingCapHelp =>
      'Max times bots can ring a person in one day (0 turns ringing off).';

  @override
  String get adminCallRingCooldown => 'Ring cooldown (minutes)';

  @override
  String get adminCallRingCooldownHelp =>
      'Wait time after ringing a person before a bot may ring again.';

  @override
  String get adminGuardPasswords => 'Password managers';

  @override
  String get adminGuardBanking => 'Banking & finance';

  @override
  String get adminGuardHealth => 'Health & medical';

  @override
  String get adminGuardGovernment => 'Government';

  @override
  String get adminGuardAddHostHint => 'Add host (e.g. bank.example)';

  @override
  String get adminGuardBadHost => 'Enter a hostname like bank.example.';

  @override
  String adminGuardBuiltInCount(int count) {
    return 'Built-in sites ($count)';
  }

  @override
  String get adminGuardNoAdded => 'No custom sites added.';

  @override
  String get adminDomainSales => 'Domain sales';

  @override
  String get adminDomainSalesHelp =>
      'Which domain endings can be bought and how many a person can register per month.';

  @override
  String get adminDomainTlds => 'Allowed endings (TLDs)';

  @override
  String get adminDomainTldsHelp => 'Leave empty to use the server default.';

  @override
  String get adminDomainAddTldHint => 'Add ending (e.g. com or co.uk)';

  @override
  String get adminDomainBadTld => 'Enter a domain ending like com or co.uk.';

  @override
  String get adminDomainCapFirstMonth => 'First-month limit';

  @override
  String get adminDomainCapPerMonth => 'Monthly limit';

  @override
  String get adminEmailKind => 'Email';

  @override
  String get adminEmailLanguage => 'Language';

  @override
  String get adminEmailEnglishDefault => 'English (default)';

  @override
  String get adminEmailAddLanguage => 'Add language';

  @override
  String get adminEmailLanguageTagHint =>
      'Language tag (e.g. es, pt-BR, zh-Hant)';

  @override
  String get adminEmailBadLanguage =>
      'Enter a language tag other than \"en\" (e.g. de, pt-BR).';

  @override
  String get adminEmailSubject => 'Subject';

  @override
  String get adminEmailPreheader => 'Preview line';

  @override
  String get adminEmailTitle => 'Heading';

  @override
  String get adminEmailIntro => 'Paragraphs';

  @override
  String get adminEmailIntroHelp =>
      'Separate paragraphs with a blank line (1 to 8 paragraphs).';

  @override
  String get adminEmailButton => 'Button label';

  @override
  String get adminEmailResetThis => 'Reset this email';

  @override
  String get adminMaintenanceMode => 'Maintenance mode';

  @override
  String get adminMaintenanceModeHelp =>
      'Show a maintenance screen in all apps until turned off.';

  @override
  String get adminMaintenanceMessage => 'Maintenance message';

  @override
  String get adminAnnouncements => 'Announcements';

  @override
  String get adminAddAnnouncement => 'Add announcement';

  @override
  String get adminNoAnnouncements => 'No announcements.';

  @override
  String get adminAnnouncementTitle => 'Title';

  @override
  String get adminAnnouncementBody => 'Message';

  @override
  String get adminAnnouncementUrl => 'Link (optional, https://)';

  @override
  String get adminAnnouncementLevel => 'Style';

  @override
  String get adminAnnouncementInfo => 'Info';

  @override
  String get adminAnnouncementWarning => 'Warning';

  @override
  String get adminAnnouncementPlatforms => 'Platforms (leave empty for all)';

  @override
  String get adminAnnouncementStartsAt => 'Starts at (ISO, optional)';

  @override
  String get adminAnnouncementEndsAt => 'Ends at (ISO, optional)';

  @override
  String get adminMinVersions => 'Minimum versions & update links';

  @override
  String get adminMinBuildHint => 'Min build (e.g. 160)';

  @override
  String get adminMinVersionHint => 'Min version (x.y.z)';

  @override
  String get adminUpdateUrlHint => 'Update URL (https://...)';

  @override
  String get adminCrashReporter => 'Crash reporter';

  @override
  String get adminCrashReporterDefault => 'Default for all platforms';

  @override
  String get adminCrashReporterInherit => 'Build default';

  @override
  String get adminQuickReactions => 'Quick reactions';

  @override
  String get adminQuickReactionsAddHint => 'Add emoji';

  @override
  String get adminFeatureFlags => 'Feature switches';

  @override
  String get adminAddFlag => 'Add switch';

  @override
  String get adminFlagNameHint => 'Switch name (e.g. bot_email)';

  @override
  String get adminCustomLinks => 'Custom links';

  @override
  String get adminAddLink => 'Add link';

  @override
  String get adminChromePrompts => 'Extension prompts';

  @override
  String get adminAddPrompt => 'Add prompt';

  @override
  String get adminCostVoice => 'Voice (USD)';

  @override
  String get adminCostGeminiLive => 'Gemini Live (USD / 1M tokens)';

  @override
  String get adminCostMedia => 'Media (USD)';

  @override
  String get adminCostComputers => 'Computers (USD / hour)';

  @override
  String get adminCostAddProvider => 'Add provider';

  @override
  String get adminCostCpuHour => 'vCPU / hour';

  @override
  String get adminCostGbHour => 'GiB / hour';

  @override
  String get adminCatalogProviderModels => 'Provider models';

  @override
  String get adminCatalogDefaultModel => 'Default';

  @override
  String get adminCatalogSmallModel => 'Small';

  @override
  String get adminCatalogTestModel => 'Test';

  @override
  String get adminCatalogFeatured => 'Featured models';

  @override
  String get adminCatalogAddFeatured => 'Add featured model';

  @override
  String get adminCatalogImagePrices => 'Image prices (USD / image)';

  @override
  String get adminCatalogAddImagePrice => 'Add image price';

  @override
  String get adminCatalogPriceRules => 'Model price rules';

  @override
  String get adminCatalogAddPriceRule => 'Add price rule';

  @override
  String get adminCatalogNoPriceRules =>
      'No custom price rules. Built-in pricing is used.';

  @override
  String get adminCatalogRuleIdOrPattern => 'Model ID or regex pattern';

  @override
  String get adminCatalogInputPrice => 'Input USD / 1M';

  @override
  String get adminCatalogOutputPrice => 'Output USD / 1M';

  @override
  String get adminCatalogProviderIdHint => 'Provider ID (e.g. openrouter)';

  @override
  String get adminCatalogAddProvider => 'Add provider';

  @override
  String get adminNoPlans => 'No plans yet.';

  @override
  String get adminNoPacks => 'No credit packs yet.';

  @override
  String adminPlanWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count workspaces',
      one: '1 workspace',
      zero: 'No workspaces',
    );
    return '$_temp0';
  }

  @override
  String adminPackCreditsShort(String amount) {
    return '$amount in credits';
  }

  @override
  String get connectionsTitle => 'ऐप कनेक्शन';

  @override
  String get connectionsServerComposio => 'Casama का Composio खाता';

  @override
  String get connectionsServerComposioHelp =>
      'बिना अपने साइन-इन वाले ऐप्स इस सर्वर के Composio खाते से एक क्लिक में कनेक्ट हो जाते हैं।';

  @override
  String get connectionsOwnAccounts => 'लोगों के अपने खाते';

  @override
  String get connectionsOwnAccountsHelp =>
      'हर व्यक्ति अपना Composio, Pipedream या Zapier उपयोग करता है।';

  @override
  String get connectionsNoComposioKey =>
      'Casama के खाते का उपयोग करने के लिए इस सर्वर में COMPOSIO_API_KEY जोड़ें।';

  @override
  String get connectionsGoogleTitle => 'Google ऐप्स';

  @override
  String get connectionsGoogleComposio => 'Composio के ज़रिए';

  @override
  String get connectionsGoogleComposioHelp =>
      'Gmail, Calendar, Drive और बहुत कुछ तुरंत काम करते हैं।';

  @override
  String get connectionsGoogleDirect => 'Google के अपने सर्वर';

  @override
  String get connectionsGoogleDirectHelp =>
      'इसके लिए Google Workspace Developer Preview नामांकन ज़रूरी है।';

  @override
  String get notInstanceOwner =>
      'केवल इंस्टेंस ओनर ही एडमिन कंसोल खोल सकते हैं।';

  @override
  String get runs24h => 'रन (24 घंटे)';

  @override
  String get failedRuns24h => 'विफल रन (24 घंटे)';

  @override
  String get cost24h => 'खर्च (24 घंटे)';

  @override
  String get computersRunning => 'चल रहे कंप्यूटर';

  @override
  String get devicesOnline => 'ऑनलाइन निजी कंप्यूटर';

  @override
  String get editQuotas => 'कोटा बदलें';

  @override
  String get maxBots => 'बॉट सीमा';

  @override
  String get monthlyUsd => 'मासिक खर्च सीमा (USD)';

  @override
  String updateAvailable(String latest, String current) {
    return 'Casama $latest उपलब्ध है (अभी $current चल रहा है)';
  }

  @override
  String casamaVersion(String version) {
    return 'Casama $version';
  }

  @override
  String workspacesCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString वर्कस्पेस',
      one: '$nString वर्कस्पेस',
      zero: 'कोई वर्कस्पेस नहीं',
    );
    return '$_temp0';
  }

  @override
  String lastSignIn(String when) {
    return '$when साइन इन किया';
  }

  @override
  String quotasFor(String name) {
    return '$name के लिए कोटा';
  }

  @override
  String membersCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString सदस्य',
      one: '$nString सदस्य',
      zero: 'कोई सदस्य नहीं',
    );
    return '$_temp0';
  }

  @override
  String botsCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString बॉट',
      one: '$nString बॉट',
      zero: 'कोई बॉट नहीं',
    );
    return '$_temp0';
  }

  @override
  String cost30d(String usd) {
    return '30 दिनों में $usd';
  }

  @override
  String get connectingToServer => 'Casama से कनेक्ट हो रहा है…';

  @override
  String get cannotReachServer => 'आपके Casama सर्वर तक नहीं पहुँचा जा सका';

  @override
  String get connectionFailed =>
      'आपके Casama सर्वर तक नहीं पहुँचा जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get serverNotResponding =>
      'आपका Casama सर्वर अभी जवाब नहीं दे रहा है। थोड़ी देर में फिर से कोशिश करें।';

  @override
  String cannotReachServerHelp(String url) {
    return 'अपना कनेक्शन जाँचें, या यह देख लें कि $url पर सर्वर चल रहा है।';
  }

  @override
  String get serverUnreachableBody =>
      'जाँचें कि आप ऑनलाइन हैं या नहीं। अगर हैं, तो हो सकता है सर्वर रीस्टार्ट हो रहा हो, इसलिए हम कोशिश जारी रखेंगे।';

  @override
  String retryingIn(int seconds) {
    return '$seconds सेकंड में फिर से कोशिश की जा रही है';
  }

  @override
  String get retryingNow => 'कोशिश जारी है…';

  @override
  String get upgradeTitle => 'अपना प्लान अपग्रेड करें';

  @override
  String get upgrade => 'अपग्रेड करें';

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get seePlans => 'प्लान देखें';

  @override
  String get billing => 'बिलिंग';

  @override
  String get billingOffSelfHosted =>
      'इस सर्वर पर बिलिंग बंद है। यह अपने लाइसेंस पर चलता है: एक व्यक्ति के लिए निजी उपयोग मुफ़्त है, और टीमें बिज़नेस लाइसेंस का उपयोग करती हैं।';

  @override
  String get restorePurchases => 'खरीदारी रीस्टोर करें';

  @override
  String get restoreStarted => 'आपकी खरीदारी जाँची जा रही है…';

  @override
  String get plans => 'प्लान';

  @override
  String get currentPlan => 'वर्तमान प्लान';

  @override
  String subscribeFor(String price) {
    return '$price में सदस्यता लें';
  }

  @override
  String get subscribeOnWeb => 'वेब पर सदस्यता लें';

  @override
  String get credits => 'क्रेडिट';

  @override
  String get creditHistory => 'क्रेडिट इतिहास';

  @override
  String get creditReasonPurchase => 'क्रेडिट खरीदे गए';

  @override
  String get creditReasonGrant => 'क्रेडिट जोड़े गए';

  @override
  String get creditReasonRefund => 'रिफ़ंड';

  @override
  String get creditReasonAdjustment => 'समायोजन';

  @override
  String get creditReasonExpire => 'क्रेडिट की समय-सीमा समाप्त हुई';

  @override
  String limitBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बॉट',
      one: '$countString बॉट',
      zero: 'कोई बॉट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get limitBotsUnlimited => 'असीमित बॉट';

  @override
  String get unlimitedValue => 'असीमित';

  @override
  String trialDaysFree(int n) {
    return '$n दिन मुफ़्त';
  }

  @override
  String get extraPeople => 'अतिरिक्त लोग';

  @override
  String extraPeopleHelp(String price, int seats) {
    return 'आपके प्लान में शामिल $seats के अलावा, हर व्यक्ति के लिए $price प्रति माह।';
  }

  @override
  String get extraPeopleSaved => 'अतिरिक्त लोग अपडेट किए गए';

  @override
  String limitComputerHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return 'प्रति माह $hoursString कंप्यूटर घंटे';
  }

  @override
  String limitCredits(String amount) {
    return 'प्रति माह $amount क्रेडिट';
  }

  @override
  String get viaWeb => 'वेब पर बिल किया गया';

  @override
  String get viaAppStore => 'App Store के ज़रिए बिल किया गया';

  @override
  String get viaGooglePlay => 'Google Play के ज़रिए बिल किया गया';

  @override
  String get yourPlan => 'आपका प्लान';

  @override
  String planEndsOn(String date) {
    return '$date को समाप्त होगा';
  }

  @override
  String planRenewsOn(String date) {
    return '$date को रिन्यू होगा';
  }

  @override
  String creditsBalance(String amount) {
    return 'क्रेडिट: $amount';
  }

  @override
  String get manageSubscription => 'सदस्यता प्रबंधित करें';

  @override
  String get compViaCasama => 'Casama की ओर से मुफ़्त';

  @override
  String compFreeUntil(String date) {
    return '$date तक मुफ़्त';
  }

  @override
  String testPurchaseLimits(String credits, String daily) {
    return 'टेस्ट खरीदारी। टेस्टर सीमाएँ लागू होती हैं: प्रति माह $credits क्रेडिट और प्रति दिन $daily।';
  }

  @override
  String compKeepPlan(String plan) {
    return '$plan बनाए रखें';
  }

  @override
  String get haveGiftCode => 'गिफ़्ट कोड है?';

  @override
  String get redeemCodeTitle => 'गिफ़्ट कोड रिडीम करें';

  @override
  String get redeemCodeIntro =>
      'आपको मिला हुआ कोड दर्ज करें। बिना किसी भुगतान के, यह प्लान आपके चुने हुए वर्कस्पेस में जुड़ जाएगा।';

  @override
  String get redeemCodeLabel => 'गिफ़्ट कोड';

  @override
  String get redeemCodeChecking => 'जाँच हो रही है…';

  @override
  String redeemCodeGives(String plan, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महीने का $plan, मुफ़्त',
      one: '$months महीने का $plan, मुफ़्त',
    );
    return '$_temp0';
  }

  @override
  String get redeemCodeInvalid =>
      'यह कोड मौजूद नहीं है या अब इसका उपयोग नहीं किया जा सकता।';

  @override
  String get redeemCodeWorkspace => 'वर्कस्पेस';

  @override
  String get redeemCodeSubmit => 'रिडीम करें';

  @override
  String get redeemCodeFinePrint =>
      'प्रति व्यक्ति एक गिफ़्ट कोड। जब यह समाप्त होता है, तो जब तक आप कोई प्लान नहीं चुनते, वर्कस्पेस मुफ़्त प्लान पर चला जाता है।';

  @override
  String redeemCodeDoneTitle(String plan) {
    return '$plan अब आपका है';
  }

  @override
  String redeemCodeDoneBody(String plan, String date) {
    return 'आपके वर्कस्पेस पर $date तक $plan मुफ़्त है। इसका उपयोग करने के लिए किसी भी डिवाइस पर Casama खोलें।';
  }

  @override
  String get redeemCodeAppsTitle => 'Casama ऐप्स प्राप्त करें';

  @override
  String redeemCodeAppsBody(String plan) {
    return 'Casama iPhone, Android, Mac, Windows और Linux के नेटिव ऐप्स में सबसे अच्छा काम करता है। इस खाते से साइन इन करें और आपका $plan प्लान वहाँ पहले से मौजूद होगा।';
  }

  @override
  String get redeemCodeDownloadApps => 'ऐप्स डाउनलोड करें';

  @override
  String get redeemCodeStartWeb => 'वेब पर शुरू करें';

  @override
  String get redeemCodeStartNow => 'चैट शुरू करें';

  @override
  String get redeemCodeOtherDevices => 'अन्य डिवाइस पर Casama प्राप्त करें';

  @override
  String get redeemCodeOpenBilling => 'बिलिंग खोलें';

  @override
  String get redeemCodeNoWorkspace =>
      'गिफ़्ट कोड आपके स्वामित्व वाले वर्कस्पेस में जाता है। पहले एक बनाएँ, फिर लिंक को दोबारा खोलें।';

  @override
  String get redeemCodeUnavailable => 'यह ऐप के इस संस्करण में उपलब्ध नहीं है।';

  @override
  String usageComputerHours(String hours) {
    return 'क्लाउड कंप्यूटर: $hours घंटे';
  }

  @override
  String usageLiveViewMinutes(String minutes) {
    return 'लाइव व्यू: $minutes मिनट';
  }

  @override
  String get thisMonth => 'इस महीने';

  @override
  String get noBillableUsage => 'अभी तक कोई बिल करने योग्य उपयोग नहीं है।';

  @override
  String get linkCloud => 'Casama Link';

  @override
  String get linkCloudHelp =>
      'सेल्फ़-होस्टेड Casama को इस वर्कस्पेस से जोड़ें। सार्वजनिक पता और सूचनाएँ मुफ़्त हैं; क्लाउड कंप्यूटर और मॉडल क्रेडिट का बिल यहाँ बनता है।';

  @override
  String get linkCloudNewKey => 'नई Casama Link कुंजी';

  @override
  String get linkCloudKeyCreated => 'कुंजी बनाई गई';

  @override
  String get linkCloudKeyOnce =>
      'इसे अभी कॉपी कर लें; यह केवल एक बार दिखाई जाती है। इसे अपने सर्वर पर CASAMA_CLOUD_URL के साथ सेट करें।';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get revoke => 'रद्द करें';

  @override
  String get instanceName => 'सर्वर का नाम';

  @override
  String get server => 'सर्वर';

  @override
  String get serverAddress => 'सर्वर का पता';

  @override
  String get serverAddressInvalid =>
      'https://casama.example.com या http://192.168.1.20:8080 जैसा सर्वर पता डालें।';

  @override
  String get serverResetToDefault => 'Casama Cloud पर रीसेट करें';

  @override
  String get connect => 'कनेक्ट करें';

  @override
  String get changeServer => 'दूसरा सर्वर उपयोग करें';

  @override
  String serverIs(String host) {
    return 'सर्वर: $host';
  }

  @override
  String get continueWithSso => 'SSO से जारी रखें';

  @override
  String get workEmail => 'काम का ईमेल';

  @override
  String get privacy => 'गोपनीयता';

  @override
  String get exportMyData => 'मेरा डेटा निर्यात करें';

  @override
  String get exportMyDataHelp =>
      'बॉट, चैट, रन, मेमोरी और सेटिंग्स। कोई सीक्रेट नहीं।';

  @override
  String exportReady(String kb) {
    return 'निर्यात तैयार ($kb KB)';
  }

  @override
  String get runHistoryRetention => 'रन इतिहास कितने समय तक रखें';

  @override
  String get runHistoryRetentionHelp => 'पुराने रन इवेंट अपने आप हट जाते हैं।';

  @override
  String days(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिन',
      one: '$countString दिन',
      zero: '0 दिन',
    );
    return '$_temp0';
  }

  @override
  String get deleteAccount => 'मेरा खाता हटाएँ';

  @override
  String get deleteAccountHelp =>
      'थोड़ी मोहलत के बाद आपका डेटा मिटा दिया जाता है।';

  @override
  String get deleteAccountQuestion => 'क्या अपना खाता हटाएँ?';

  @override
  String deleteAccountConfirm(String email) {
    return 'वे वर्कस्पेस जहाँ आप अकेले ओनर हैं, आपके खाते के साथ हटा दिए जाते हैं, जिनमें उनके बॉट और कंप्यूटर भी शामिल हैं। वेब पर खरीदा गया प्लान अपने आप रद्द हो जाता है। App Store या Google Play से खरीदा गया प्लान रद्द नहीं होता: उसे उस स्टोर में जाकर रद्द करें। पुष्टि करने के लिए $email टाइप करें।';
  }

  @override
  String get accountDeleted => 'खाता हटाने के लिए शेड्यूल किया गया';

  @override
  String accountDeletedBody(String date) {
    return 'आपको साइन आउट कर दिया गया है। आपका डेटा $date को मिटा दिया जाएगा।';
  }

  @override
  String toolSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString चरण',
      one: '$countString चरण',
      zero: '0 चरण',
    );
    return '$_temp0';
  }

  @override
  String showMoreSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString पिछले चरण दिखाएँ',
      one: '$countString पिछले चरण दिखाएँ',
      zero: 'कोई पिछला चरण नहीं',
    );
    return '$_temp0';
  }

  @override
  String get copied => 'कॉपी किया गया';

  @override
  String get jumpToLatest => 'नवीनतम पर जाएँ';

  @override
  String get chatViewFullTable => 'पूरी तालिका देखें';

  @override
  String get chatShowMore => 'और दिखाएँ';

  @override
  String get chatShowLess => 'कम दिखाएँ';

  @override
  String get chatTableTitle => 'तालिका';

  @override
  String chatEmptySubtitle(String bot) {
    return '$bot से कुछ भी पूछें, या नीचे किसी आइडिया पर टैप करें।';
  }

  @override
  String get suggestPlanDay => 'मेरा दिन प्लान करने में मदद करें';

  @override
  String get suggestWriteMessage => 'मुझे एक संदेश लिखने में मदद करें';

  @override
  String get suggestExplain => 'कुछ खोजें और उसे सरल शब्दों में समझाएँ';

  @override
  String get suggestCapabilities => 'आप मेरी किन कामों में मदद कर सकते हैं?';

  @override
  String connectedAppSummary(String app) {
    return '$app कनेक्ट किया गया';
  }

  @override
  String serverNotChecked(String host) {
    return 'Casama ने इस सर्वर की जाँच नहीं की है। इसे तभी कनेक्ट करें जब आपको $host पर भरोसा हो।';
  }

  @override
  String get serverNotCheckedShort =>
      'Casama ने इस सर्वर की जाँच नहीं की है। इसे तभी कनेक्ट करें जब आपको इसे चलाने वाले पर भरोसा हो।';

  @override
  String get serverAddressLabel => 'सर्वर का पता';

  @override
  String get serverAddressHelp =>
      'सर्वर का पता पेस्ट करें। अगर इसमें कोई कुंजी है, तो वह एन्क्रिप्टेड रूप में सहेजी जाती है और चैट से बाहर रहती है।';

  @override
  String get serverChecking => 'सर्वर की जाँच हो रही है…';

  @override
  String serverSignInOn(String host) {
    return 'आपको $host पर साइन इन करना होगा।';
  }

  @override
  String get serverUseKey => 'इसके बजाय कुंजी इस्तेमाल करें';

  @override
  String get serverUseSignIn => 'इसके बजाय साइन इन करें';

  @override
  String serverSignInUnavailable(String name) {
    return '$name इस Casama सर्वर से ब्राउज़र साइन-इन नहीं ले सकता। कुंजी का उपयोग करें।';
  }

  @override
  String get serverNoSignIn => 'यह सर्वर बिना साइन इन किए काम करता है।';

  @override
  String get serverHeaderLabel => 'हेडर का नाम (वैकल्पिक)';

  @override
  String get serverToolsTitle => 'यह जिन टूल का उपयोग कर सकता है';

  @override
  String get serverToolsHelp =>
      'जिन्हें आप नहीं चाहते उन्हें बंद कर दें। बॉट फिर भी जोखिम भरे कदमों से पहले पूछते हैं।';

  @override
  String addedInChatBy(String bot) {
    return '$bot ने चैट में जोड़ा';
  }

  @override
  String serverNeedsThisComputer(String name) {
    return '$name आपके अपने कंप्यूटर पर चलता है। इसे जोड़ने के लिए उस कंप्यूटर पर Casama खोलें और इस कंप्यूटर का उपयोग करें चालू करें।';
  }

  @override
  String get connectAppsTitle => 'अपने ऐप्स कनेक्ट करें';

  @override
  String get moreApps => 'अधिक';

  @override
  String addAppTile(String app) {
    return 'इस बॉट में $app जोड़ें';
  }

  @override
  String appAddedToBot(String app, String bot) {
    return '$bot में $app जोड़ा गया';
  }

  @override
  String get connectAppsHint =>
      'मुझे उन टूल में पढ़ने और काम करने दें जिनका उपयोग पहले से हो रहा है।';

  @override
  String connectAppTile(String app) {
    return '$app कनेक्ट करें';
  }

  @override
  String get showComputer => 'कंप्यूटर दिखाएँ';

  @override
  String get hideComputer => 'कंप्यूटर छिपाएँ';

  @override
  String get moreActions => 'अधिक';

  @override
  String get noConversations => 'अभी कोई बातचीत नहीं है';

  @override
  String get untitledChat => 'नई बातचीत';

  @override
  String get listening => 'सुन रहा है…';

  @override
  String get orLabel => 'या';

  @override
  String get notificationsPrimerBubble => 'कुछ भी न चूकें!';

  @override
  String get notificationsPrimerTitle => 'सूचनाएँ चालू करें';

  @override
  String get notificationsPrimerBody =>
      'जब आपके बॉट को आपसे कोई फ़ैसला चाहिए हो या उनका काम तैयार हो, तब वे आपको बताते हैं।';

  @override
  String get notificationsPrimerBlockedBody =>
      'Chrome इस साइट के लिए सूचनाएँ ब्लॉक कर रहा है। पता बार में मौजूद लॉक आइकन से अनुमति दें, फिर दोबारा चालू करें पर टैप करें।';

  @override
  String get notificationsTurnOn => 'चालू करें';

  @override
  String get autoUpdates => 'अपने आप अपडेट करें';

  @override
  String get autoUpdatesHelp => 'ऐप बंद करने पर नए संस्करण इंस्टॉल कर देता है।';

  @override
  String get upToDate => 'Casama अप टू डेट है';

  @override
  String get noReleasesToCheck =>
      'इस कंप्यूटर के लिए अभी तक कोई रिलीज़ प्रकाशित नहीं हुई है, इसलिए इस संस्करण की तुलना करने के लिए कुछ नहीं है।';

  @override
  String get updateBannerTitle => 'Casama का नया वर्शन तैयार है';

  @override
  String get updateNewVersion => 'अपडेट उपलब्ध है';

  @override
  String get updateDownloaded => 'Casama का नया वर्शन डाउनलोड हो गया है';

  @override
  String get updateRestart => 'रीस्टार्ट करें';

  @override
  String get updateWebUpdated => 'Casama अपडेट हो गया';

  @override
  String get updateReload => 'रीलोड करें';

  @override
  String updateReady(String version) {
    return 'Casama $version उपलब्ध है';
  }

  @override
  String appVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Casama $version में नया क्या है';
  }

  @override
  String get whatsNewGotIt => 'ठीक है';

  @override
  String get whatsNewSubtitle =>
      'आपके पिछले अपडेट के बाद से यहाँ यह बदलाव हुए हैं।';

  @override
  String get whatsNew162Updates =>
      'नया वर्शन तैयार होने पर Casama आपको बता देता है, और आपके दूर रहने पर वेब ऐप अपने-आप अपडेट हो जाता है।';

  @override
  String get whatsNew010Calls =>
      'अपने बॉट को कॉल करें और खुलकर बात करें। वे कैप्शन के साथ ज़ोर से जवाब देते हैं।';

  @override
  String get whatsNew010Looks =>
      'Casama को अपना बनाएँ: सेटिंग्स → दिखावट में थीम, कलर स्कीम, फ़ॉन्ट और वॉलपेपर, साथ ही गैलरी में और भी बहुत कुछ।';

  @override
  String get whatsNew010AboutYou =>
      'अपने बॉट को अपने बारे में एक बार सेटिंग्स → आपके बारे में में बताएँ: आपको किस नाम से बुलाएँ और आपको जवाब कैसे पसंद हैं।';

  @override
  String get whatsNew010SignIn =>
      'पासकी, Apple, Google या अपने ईमेल पर आए कोड से साइन इन करें।';

  @override
  String get openAtLogin => 'लॉगिन के समय खोलें';

  @override
  String get openAtLoginHelp => 'तुरंत पूछें शॉर्टकट के लिए तैयार।';

  @override
  String get signInTagline =>
      'ऐसे साथी जो ऐप बंद करने के बाद भी काम करते रहते हैं।';

  @override
  String get signInTagline2 => 'अपने AI साथियों से मिलें।';

  @override
  String get signInTagline3 =>
      'ऐसा AI जो सिर्फ़ बात नहीं करता, काम पूरा करके देता है।';

  @override
  String get signInTagline4 => 'सक्षम साथी जो काम करने से पहले पूछते हैं।';

  @override
  String get signInTagline5 => 'काम सौंपें। वापस आने पर तैयार पाएँ।';

  @override
  String get noBotsHelp =>
      'बॉट एक ऐसा साथी है जिसके पास अपना कंप्यूटर होता है। चैट शुरू करने के लिए एक बनाएँ।';

  @override
  String get newBotSubtitle => 'अपने कंप्यूटर और मेमोरी के साथ एक साथी।';

  @override
  String get newBotStartTitle => 'आपका बॉट क्या करे?';

  @override
  String get newBotDescribeHint =>
      'एक वाक्य में बताएँ, जैसे “मेरे इनबॉक्स पर नज़र रखता है और जवाब का ड्राफ़्ट बनाता है”';

  @override
  String get newBotOrPersona => 'या किसी पर्सोना से शुरू करें';

  @override
  String get newBotImport => 'बॉट आयात करें';

  @override
  String get newBotImportHelp =>
      'फ़ाइल, एजेंट फ़ोल्डर या पेस्ट किए गए सेटअप से';

  @override
  String get newBotStartBlank => 'खाली से शुरू करें';

  @override
  String get newBotStartBlankHelp => 'इसे नाम दें और काम बाद में बताएँ';

  @override
  String get newBotDrafting => 'आपका बॉट तैयार किया जा रहा है…';

  @override
  String get newBotDraftOffline =>
      'अभी ड्राफ़्ट नहीं बन सका, इसलिए आपके शब्द ही इसके निर्देश बन गए।';

  @override
  String get newBotCustomize => 'कस्टमाइज़ करें';

  @override
  String get newBotCustomizeHelp => 'निर्देश, मॉडल और कुंजी';

  @override
  String get newBotCustomizeHelpCloud => 'निर्देश';

  @override
  String newBotCreateNamed(String name) {
    return '$name बनाएँ';
  }

  @override
  String get newBotChangeLook => 'लुक बदलें';

  @override
  String get newBotLookTitle => 'लुक चुनें';

  @override
  String get newBotEditName => 'नाम बदलें';

  @override
  String get newBotBlankSummary =>
      'पहले संदेश में बताएँ कि इसे क्या करना है, या “कस्टमाइज़ करें” में निर्देश जोड़ें।';

  @override
  String get newBotInstructionsHelp =>
      'यह क्या करता है, कैसे काम करता है और कैसे बात करता है। इसे कभी भी बदला जा सकता है।';

  @override
  String newBotMeetTitle(String name) {
    return '$name से मिलें';
  }

  @override
  String get appearance => 'दिखावट';

  @override
  String get modelKeysHelp =>
      'OpenRouter, OpenAI, Anthropic, Google, xAI या कोई अन्य संगत प्रदाता';

  @override
  String get signOutConfirm =>
      'दोबारा साइन इन कभी भी किया जा सकता है; आपके बॉट काम करते रहते हैं।';

  @override
  String get roleOwner => 'ओनर';

  @override
  String get roleAdmin => 'एडमिन';

  @override
  String get roleMember => 'सदस्य';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeDark => 'डार्क';

  @override
  String get createWorkspaceBody =>
      'वर्कस्पेस में आपके बॉट, उनके कंप्यूटर और वे लोग शामिल होते हैं जिनके साथ आपका काम चलता है।';

  @override
  String get workspaceNameHint => 'मेरी टीम';

  @override
  String get orJoinWithCode => 'या इनवाइट कोड से जुड़ें';

  @override
  String get getOpenRouterKey => 'OpenRouter कुंजी लें';

  @override
  String get createFirstBotBody =>
      'इसे एक नाम और एक मॉडल दें। दोनों को बाद में बदला जा सकता है।';

  @override
  String stepOf(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get providerHintOpenRouter => 'अनुशंसित: चैट, चित्र, वीडियो, आवाज़';

  @override
  String get providerHintGoogle => 'केवल लाइव कॉल';

  @override
  String get providerHintCompatible => 'कोई भी OpenAI-संगत API';

  @override
  String get providerHintSearch => 'वेब खोज';

  @override
  String get noRoutinesHelp =>
      'रूटीन वह काम है जो बॉट बाद में अपने आप करता है: आपके चुने समय पर एक बार, किसी शेड्यूल पर, या वेबहुक आने पर।';

  @override
  String get routineOnce => 'एक बार';

  @override
  String lastRun(String when) {
    return 'पिछला: $when';
  }

  @override
  String get routineOff => 'बंद';

  @override
  String get routineEnds => 'समाप्त होता है';

  @override
  String get routineEndsNever => 'कभी नहीं';

  @override
  String get routineEndsOnDate => 'एक तारीख को';

  @override
  String get routineEndsAfterRuns => 'कुछ रन के बाद';

  @override
  String get routineEndDate => 'अंतिम दिन';

  @override
  String get routineRunCountLabel => 'रन';

  @override
  String routineRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रन',
      one: '$n रन',
      zero: '0 रन',
    );
    return '$_temp0';
  }

  @override
  String routineEndsAt(String when) {
    return '$when समाप्त होता है';
  }

  @override
  String routineRunsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रन बाकी',
      one: '$n रन बाकी',
      zero: 'कोई रन बाकी नहीं',
    );
    return '$_temp0';
  }

  @override
  String get routineChangeEnd => 'यह कब समाप्त हो';

  @override
  String get routineEndTitle => 'यह कब समाप्त हो';

  @override
  String get routineEndSubtitle =>
      'तब यह अपने आप बंद हो जाता है। रन की नई संख्या अभी से गिनी जाती है।';

  @override
  String deleteRoutineTitle(String name) {
    return 'क्या “$name” हटाएँ?';
  }

  @override
  String get deleteRoutineBody =>
      'यह फिर से नहीं चलेगा। इसने जो नतीजे पहले ही पोस्ट किए हैं वे अपनी बातचीत में बने रहेंगे।';

  @override
  String get triggerOnce => 'एक बार';

  @override
  String inMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString मिनट में';
  }

  @override
  String inHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString घंटे में',
      one: '$nString घंटे में',
    );
    return '$_temp0';
  }

  @override
  String routineTomorrowAt(String time) {
    return 'कल $time';
  }

  @override
  String get integrationNeedsName => 'कम से कम एक अक्षर वाला नाम दें।';

  @override
  String integrationNeedsField(String field) {
    return 'सहेजने के लिए $field भरें।';
  }

  @override
  String integrationSavedAs(String name) {
    return '$name के रूप में सहेजा गया';
  }

  @override
  String get integrationUrlInvalid =>
      'https:// से शुरू होने वाला पूरा पता इस्तेमाल करें';

  @override
  String get openFile => 'खोलें';

  @override
  String get saveFile => 'सहेजें';

  @override
  String get shareFile => 'साझा करें';

  @override
  String savedFile(String name) {
    return '$name सहेजा गया';
  }

  @override
  String noAppToOpen(String name) {
    return 'इस डिवाइस पर कोई ऐप $name को नहीं खोलता। इसके बजाय इसे सहेजें।';
  }

  @override
  String get previewUnavailable =>
      'इस प्रकार की फ़ाइल का कोई पूर्वावलोकन नहीं है। इसे देखने के लिए खोलें या सहेजें।';

  @override
  String get openInSystemPlayer => 'अपने वीडियो प्लेयर में खोलें';

  @override
  String get playMedia => 'चलाएँ';

  @override
  String get fullScreen => 'फ़ुल स्क्रीन';

  @override
  String get exitFullScreen => 'फ़ुल स्क्रीन से बाहर निकलें';

  @override
  String pdfPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज',
      one: '$count पेज',
      zero: '0 पेज',
    );
    return '$_temp0';
  }

  @override
  String get openInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get convertingToPdf => 'पूर्वावलोकन तैयार हो रहा है…';

  @override
  String tableFirstRows(int count) {
    return 'पहली $count पंक्तियाँ दिख रही हैं';
  }

  @override
  String get imageCouldNotLoad => 'यह तस्वीर लोड नहीं हो सकी';

  @override
  String get mediaKindImage => 'चित्र';

  @override
  String get mediaKindVideo => 'वीडियो';

  @override
  String get mediaKindAudio => 'ऑडियो';

  @override
  String get mediaKindPdf => 'PDF';

  @override
  String get openFileInChat => 'फ़ाइल खोलें';

  @override
  String get attach => 'संलग्न करें';

  @override
  String get attachFiles => 'फ़ाइलें';

  @override
  String get attachPhotos => 'फ़ोटो लाइब्रेरी';

  @override
  String get attachCamera => 'फ़ोटो लें';

  @override
  String get attachScan => 'दस्तावेज़ स्कैन करें';

  @override
  String get scanFailed => 'दस्तावेज़ स्कैन नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get dropToAttach => 'संलग्न करने के लिए फ़ाइलें छोड़ें';

  @override
  String uploadFailed(String name) {
    return '$name अपलोड नहीं हो सका';
  }

  @override
  String attachFailed(String name, String reason) {
    return '$name संलग्न नहीं हो सका: $reason';
  }

  @override
  String attachFailedTitle(String name) {
    return '$name संलग्न नहीं हो सका';
  }

  @override
  String get sendWithoutIt => 'इसके बिना भेजें';

  @override
  String get sendWithoutThem => 'इनके बिना भेजें';

  @override
  String get removeAttachment => 'हटाएँ';

  @override
  String get editPhoto => 'फ़ोटो संपादित करें';

  @override
  String get retryUpload => 'फिर से कोशिश करें';

  @override
  String get uploadingAttachments => 'अपलोड हो रहा है…';

  @override
  String get notSent => 'नहीं भेजा गया';

  @override
  String get deleteChat => 'चैट हटाएँ';

  @override
  String get deleteChatTitle => 'क्या यह चैट हटाएँ?';

  @override
  String deleteChatBody(String bot) {
    return 'इसके संदेश हर उस व्यक्ति के लिए हटा दिए जाते हैं जो इसे देख सकता है। $bot ने यहाँ जो बनाया है वह लाइब्रेरी में रहता है, उपयोग रिकॉर्ड बने रहते हैं, और $bot ने इस चैट से जो कुछ याद रखा वह उसकी मेमोरी में रहता है।';
  }

  @override
  String deleteChatAlsoCreations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'यहाँ बनी $count चीज़ें भी हटाएँ',
      one: 'यहाँ बनी $count चीज़ें भी हटाएँ',
    );
    return '$_temp0';
  }

  @override
  String get deleteChatAlsoCreationsHelp =>
      'बंद: वे लाइब्रेरी में बनी रहती हैं।';

  @override
  String get chatDeleted => 'चैट हटाई गई';

  @override
  String get deleteAllChats => 'सभी चैट हटाएँ';

  @override
  String get deleteAllChatsRow =>
      'साफ़ इतिहास के साथ फिर से शुरू करें। मेमोरी बनी रहती हैं।';

  @override
  String deleteAllChatsTitle(String bot) {
    return 'क्या $bot के साथ सभी चैट हटाएँ?';
  }

  @override
  String deleteAllChatsBody(String bot) {
    return '$bot के साथ हर वह चैट जिसे हटाया जा सकता है, अपने संदेशों, फ़ोटो और फ़ाइलों के साथ हट जाती है। ग्रुप चैट बनी रहती हैं। उपयोग रिकॉर्ड बने रहते हैं, और $bot ने जो याद रखा वह इसकी मेमोरी में रहता है।';
  }

  @override
  String chatsDeleted(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString चैट हटाई गईं।',
      one: '$nString चैट हटाई गई।',
      zero: 'हटाने के लिए कोई चैट नहीं।',
    );
    return '$_temp0';
  }

  @override
  String chatsKeptBusy(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString चैट रखी गईं क्योंकि बॉट अभी भी उनमें काम कर रहा है।',
      one: '$nString चैट रखी गईं क्योंकि बॉट अभी भी उनमें काम कर रहा है।',
    );
    return '$_temp0';
  }

  @override
  String groupEmptySubtitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'इस चैट में $n बॉट हैं। हर एक अपनी अलग मेमोरी और सेटिंग्स रखता है।',
      one: 'इस चैट में $n बॉट हैं। हर एक अपनी अलग मेमोरी और सेटिंग्स रखता है।',
      zero: 'इस चैट में कोई बॉट नहीं है।',
    );
    return '$_temp0';
  }

  @override
  String get groupTipMention =>
      'किसी एक बॉट से सीधे पूछने के लिए @ और नाम टाइप करें।';

  @override
  String groupTipEveryone(String lead) {
    return '@everyone: जब बाँटने के लिए काम हो तो $lead पहले जवाब देता है और हिस्से बाँटता है; अन्यथा हर बॉट बारी-बारी से जवाब देता है, और आखिरी वाला समापन करता है।';
  }

  @override
  String groupTipNoMention(String lead) {
    return 'बिना मेंशन के, सबसे आखिरी में बोलने वाला बॉट जवाब देता है (शुरुआत में $lead)।';
  }

  @override
  String get messageNotSent =>
      'आपकी फ़ाइलें अपलोड नहीं हुईं, इसलिए संदेश नहीं भेजा गया। यह वापस बॉक्स में है।';

  @override
  String get chatSendsWhenDone => 'यह जवाब पूरा होने पर भेजा जाता है';

  @override
  String get noComputerForFiles =>
      'फ़ाइलें रखने के लिए इस बॉट के पास कोई कंप्यूटर नहीं है।';

  @override
  String fileTooLarge(String name) {
    return '$name 25 MB से बड़ा है, संलग्न करने के लिए बहुत बड़ा है। इसके बजाय Google Drive, Dropbox, iCloud या किसी भी क्लाउड स्टोरेज से इसका लिंक भेजें।';
  }

  @override
  String tooManyAttachments(int count) {
    return 'आप प्रति संदेश $count तक फ़ाइलें संलग्न कर सकते हैं।';
  }

  @override
  String get secretsHelp =>
      'बॉट अनुरोधों में किसी सीक्रेट को उसके नाम से डालते हैं। यह केवल उन्हीं होस्ट को भेजा जाता है जिन्हें अनुमति दी गई हो और मॉडल इसे कभी नहीं देखता।';

  @override
  String deleteSecretTitle(String name) {
    return 'क्या $name हटाएँ?';
  }

  @override
  String get deleteSecretBody =>
      'जो बॉट इसका उपयोग करते हैं वे उस सेवा तक नहीं पहुँच पाएँगे।';

  @override
  String get hide => 'छिपाएँ';

  @override
  String get show => 'दिखाएँ';

  @override
  String get deleteMemoryTitle => 'क्या यह मेमोरी हटाएँ?';

  @override
  String get noMemoriesHelp =>
      'आपकी चैट के दौरान, बॉट ज़रूरी बातें सहेजता रहता है: तथ्य, प्राथमिकताएँ और पिछले काम का सारांश।';

  @override
  String get memoryHelp =>
      'पिन की गई मेमोरी हमेशा बॉट के संदर्भ में रहती हैं। जो गलत हो उसे संपादित करें; हटाई गई मेमोरी हमेशा के लिए चली जाती हैं।';

  @override
  String get memoryFact => 'तथ्य';

  @override
  String get memoryPreference => 'प्राथमिकता';

  @override
  String get memorySummary => 'सारांश';

  @override
  String get memoryEpisode => 'प्रसंग';

  @override
  String get pinned => 'पिन किया गया';

  @override
  String get editMemory => 'मेमोरी बदलें';

  @override
  String get editMemoryHelp =>
      'अगली बार जब यह प्रासंगिक होगा, तब बॉट इसका उपयोग करेगा।';

  @override
  String get modelKeysIntro =>
      'बॉट आपकी अपनी मॉडल प्रदाता कुंजियों से सोचते हैं। कुंजियाँ एन्क्रिप्टेड रूप में सहेजी जाती हैं और फिर कभी नहीं दिखाई जातीं।';

  @override
  String get casamaCloudKeyHint => 'आपके क्रेडिट से भुगतान किया गया';

  @override
  String get casamaCloudIncluded => 'शामिल';

  @override
  String get casamaCloudModelLocked => 'Casama यह मॉडल चुनता है।';

  @override
  String get serverVoiceSetUp =>
      'इस सर्वर पर आवाज़ पहले से चालू है, इसलिए कोई कुंजी जोड़ने की ज़रूरत नहीं। अगर वर्कस्पेस की अपनी कुंजी हो, तो पहले वही उपयोग होती है।';

  @override
  String modelKeysFor(String workspace) {
    return 'कुंजियाँ एक वर्कस्पेस की होती हैं। ये $workspace के लिए हैं।';
  }

  @override
  String get yourKeys => 'आपकी कुंजियाँ';

  @override
  String get keyWorking => 'काम कर रही है';

  @override
  String get keyFailing => 'विफल हो रही है';

  @override
  String get keyUntested => 'जाँचा नहीं गया';

  @override
  String get skillsHelp =>
      'स्किल निर्देशों का एक समूह है जिसे बॉट तब लोड करता है जब किसी काम में इसकी ज़रूरत हो, जैसे रिपोर्ट के लिए आपकी शैली।';

  @override
  String get skillsForAllBots => 'सभी बॉट';

  @override
  String skillsOnlyForBot(String bot) {
    return 'केवल $bot के लिए';
  }

  @override
  String get skillsRemovedBot => 'हटाया गया बॉट';

  @override
  String deleteSkillTitle(String name) {
    return 'क्या स्किल “$name” हटाएँ?';
  }

  @override
  String get editSkill => 'स्किल बदलें';

  @override
  String get deleteSkill => 'स्किल हटाएँ';

  @override
  String get skillDescriptionHelp =>
      'बॉट यह तय करने के लिए इसे पढ़ते हैं कि स्किल कब लागू होता है।';

  @override
  String get skillBodyHint => '# चरण\n1. …';

  @override
  String get computersHelp =>
      'हर बॉट एक कंप्यूटर पर काम करता है: वह टीम कंप्यूटर जिसे हर कोई साझा करता है, या एक निजी कंप्यूटर। चैट के बीच फ़ाइलें इस पर बनी रहती हैं।';

  @override
  String get computersEmptyTitle => 'अभी कोई कंप्यूटर नहीं है';

  @override
  String get thisDevice => 'यह डिवाइस';

  @override
  String get personalComputerConnected => 'कनेक्टेड';

  @override
  String get personalComputerOffline => 'ऑफ़लाइन';

  @override
  String computerCpus(num n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n CPU',
      one: '$n CPU',
      zero: '0 CPU',
    );
    return '$_temp0';
  }

  @override
  String computerMemory(Object size) {
    return '$size रैम';
  }

  @override
  String computerDisk(Object size) {
    return '$size डिस्क';
  }

  @override
  String computerLastUsed(Object when) {
    return 'अंतिम उपयोग: $when';
  }

  @override
  String computerLastSeen(Object when) {
    return 'अंतिम बार देखा गया: $when';
  }

  @override
  String get computerSaved => 'सहेजा गया';

  @override
  String get computerSavedHelp =>
      'बंद रहने के दौरान इसकी फ़ाइलें सुरक्षित रखी जाती हैं';

  @override
  String computerCanUse(Object list) {
    return 'बॉट इनका उपयोग कर सकते हैं: $list';
  }

  @override
  String get computerCanUseNothing => 'बॉट अभी इसका उपयोग नहीं कर सकते';

  @override
  String get computerCapShell => 'टर्मिनल';

  @override
  String get computerCapFiles => 'फ़ाइलें';

  @override
  String get computerCapBrowser => 'ब्राउज़र';

  @override
  String get computerCapDesktop => 'स्क्रीन';

  @override
  String get computerCapMcp => 'लोकल टूल';

  @override
  String get computerCapMessages => 'संदेश';

  @override
  String personalComputerOfflineNamed(String name) {
    return '$name ऑफ़लाइन है। इस पर Casama खोलें और \"बॉट के लिए इस कंप्यूटर का उपयोग करें\" चालू करें। आपका अपना कंप्यूटर कभी भी आपके प्लान के कंप्यूटर घंटे इस्तेमाल नहीं करता।';
  }

  @override
  String get yourComputerOffline => 'आपका कंप्यूटर ऑफ़लाइन है';

  @override
  String get howToFix => 'कैसे ठीक करें';

  @override
  String get computerHoursUsedTitle => 'कंप्यूटर घंटे समाप्त हो गए';

  @override
  String get personalScreenNote =>
      'यह आपका अपना कंप्यूटर है, इसलिए लाइव व्यू के बजाय आपको हर कुछ सेकंड में एक नया स्क्रीनशॉट दिखता है।';

  @override
  String get renameComputer => 'कंप्यूटर का नाम बदलें';

  @override
  String deleteComputerTitle(String name) {
    return 'क्या $name हटाएँ?';
  }

  @override
  String get privacyIntro =>
      'आपकी चैट, मेमोरी और फ़ाइलें आपकी हैं। उन्हें कभी भी निर्यात करें, या अपना खाता हटाएँ।';

  @override
  String get yourData => 'आपका डेटा';

  @override
  String get shareAnalytics => 'उपयोग डेटा साझा करें';

  @override
  String get shareAnalyticsHelp =>
      'उपयोग और क्रैश रिपोर्ट। कभी भी आपके संदेश या फ़ाइलें नहीं।';

  @override
  String get measureAds => 'हमारे विज्ञापन मापने में मदद करें';

  @override
  String get measureAdsHelp =>
      'इससे Casama, Meta को बता सकता है कि हमारा विज्ञापन देखने वाला कोई व्यक्ति कब जुड़ा या उसने कब सदस्यता ली। Casama कभी विज्ञापन नहीं दिखाता।';

  @override
  String get measureAdsNeedsUsageData =>
      'इसके लिए पहले “उपयोग डेटा साझा करें” चालू करें।';

  @override
  String get trackingTile => 'ट्रैकिंग की अनुमति दें';

  @override
  String get trackingAllowed =>
      'अनुमति है। इस डिवाइस पर Meta का SDK चलता है और हमारा विज्ञापन देखने के बाद आपके जुड़ने या सदस्यता लेने पर Casama, Meta को बता सकता है। इसे सेटिंग्स ऐप में बदलें।';

  @override
  String get trackingNotAllowed =>
      'अनुमति नहीं है। इस डिवाइस से Meta को कुछ भी नहीं जाता। इसे सेटिंग्स ऐप में बदलें।';

  @override
  String get trackingNotAsked =>
      'Casama ने अभी तक नहीं पूछा है। जब तक आप अनुमति न दें, इस डिवाइस से Meta को कुछ भी नहीं जाता।';

  @override
  String get trackingOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get workspaceAnalytics => 'इस वर्कस्पेस के लिए उपयोग डेटा';

  @override
  String get workspaceAnalyticsHelp =>
      'इस वर्कस्पेस के लिए उपयोग डेटा। क्रैश रिपोर्ट चालू रहती हैं।';

  @override
  String get dangerZone => 'खतरे का क्षेत्र';

  @override
  String get quotasHelp => 'बिना किसी सीमा के लिए फ़ील्ड खाली छोड़ें।';

  @override
  String get serviceOff => 'बंद';

  @override
  String get serviceDown => 'डाउन';

  @override
  String get serviceNotChecked => 'जाँचा नहीं गया';

  @override
  String get serviceOk => 'ठीक';

  @override
  String get sendInvite => 'इनवाइट भेजें';

  @override
  String get thinking0 => 'मॉडल';

  @override
  String get saveChanges => 'बदलाव सहेजें';

  @override
  String get autonomyAskAlwaysHelp =>
      'कुछ भी बदलने वाले हर काम से पहले आपसे पूछता है।';

  @override
  String get autonomyAskRiskyHelp =>
      'अपने आप काम करता है, लेकिन फ़ाइलें हटाने या पैसे खर्च करने जैसे किसी भी जोखिम भरे काम से पहले पूछता है।';

  @override
  String get autonomyAutonomousHelp =>
      'बिना पूछे काम करता है। उन रूटीन के लिए सबसे अच्छा जिन पर आपको भरोसा है।';

  @override
  String get usageSubtitle => 'इस महीने मॉडल खर्च';

  @override
  String get skillsRowHelp =>
      'जब किसी काम को ज़रूरत हो तो बॉट जो निर्देश लोड करते हैं';

  @override
  String get integrationsRowHelp => 'MCP सर्वर और जुड़े ऐप्स';

  @override
  String get secretsRowHelp =>
      'टोकन और पासवर्ड, केवल वहीं भेजे जाते हैं जहाँ अनुमति दी गई हो';

  @override
  String get computersRowHelp => 'टीम कंप्यूटर और निजी कंप्यूटर';

  @override
  String get companionRowHelp =>
      'बॉट को इस डिवाइस के ऐप्स और फ़ाइलों का उपयोग करने दें';

  @override
  String get privacyRowHelp => 'अपना डेटा निर्यात करें या अपना खाता हटाएँ';

  @override
  String get adminRowHelp => 'Users, workspaces, quotas and services';

  @override
  String get noIntegrationsTitle => 'अभी कोई इंटीग्रेशन नहीं है';

  @override
  String get integrationsHelp =>
      'इंटीग्रेशन बॉट को अधिक टूल देते हैं: एक MCP सर्वर, एक OpenAPI स्रोत, Composio या Pipedream। हर टूल का नाम उसके इंटीग्रेशन के नाम पर होता है।';

  @override
  String get botIntegrationsHelp =>
      'वे इंटीग्रेशन चालू करें जिनका उपयोग यह बॉट कर सके। इसके टूल अगली बार इसके चलने पर दिखेंगे।';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get noRunsHelp =>
      'हर बार जब यह बॉट किसी चैट, रूटीन या वेबहुक से काम करता है, तो उसने क्या किया और कितना खर्च आया, इसके साथ रन यहाँ दिखता है।';

  @override
  String get runCompleted => 'हो गया';

  @override
  String get runWaiting => 'इंतज़ार में';

  @override
  String get runWorking => 'काम जारी';

  @override
  String get triggerChat => 'चैट';

  @override
  String get triggerRoutine => 'रूटीन';

  @override
  String get noEventsForFilter => 'इस रन में इस तरह का कुछ नहीं है।';

  @override
  String get runStatusFailed => 'विफल';

  @override
  String get runStatusStopped => 'रोका गया';

  @override
  String get quickAskIntro =>
      'त्वरित अनुरोध भेजें। यह आपके चुने बॉट के साथ एक नई चैट शुरू करता है।';

  @override
  String quickAskIntroBot(String name) {
    return 'त्वरित अनुरोध भेजें। यह $name के साथ एक नई चैट शुरू करता है।';
  }

  @override
  String quickAskHintBot(String bot) {
    return '$bot को क्या करना चाहिए?';
  }

  @override
  String get stateProvisioning => 'सेट अप हो रहा है';

  @override
  String get stateStarting => 'शुरू हो रहा है';

  @override
  String get computerRestoringFiles => 'फ़ाइलें रीस्टोर हो रही हैं…';

  @override
  String get stateRunning => 'चल रहा है';

  @override
  String get stateIdle => 'निष्क्रिय';

  @override
  String get stateSleeping => 'स्लीप मोड में';

  @override
  String get stateStopped => 'रुका हुआ';

  @override
  String get stateError => 'त्रुटि';

  @override
  String get terminalHelp =>
      'इस कंप्यूटर पर एक शेल। बॉट भी यही उपयोग करते हैं, ताकि आप देख सकें और ठीक कर सकें कि उन्होंने क्या किया।';

  @override
  String get up => 'ऊपर';

  @override
  String get emptyFolderHelp =>
      'आपके बॉट जो फ़ाइलें बनाते हैं, और जो फ़ाइलें अपलोड की जाती हैं, वे यहाँ दिखती हैं।';

  @override
  String deleteFileTitle(String name) {
    return 'क्या $name हटाएँ?';
  }

  @override
  String get botComputerAuto => 'स्वचालित';

  @override
  String get botComputerHelp =>
      'बॉट का अपना कंप्यूटर: जहाँ वह कमांड चलाता है, ब्राउज़ करता है और अपनी फ़ाइलें रखता है।';

  @override
  String get billingOffTitle => 'यहाँ कोई बिलिंग नहीं';

  @override
  String revokeKeyTitle(String name) {
    return 'क्या $name की कुंजी रद्द करें?';
  }

  @override
  String get revokeKeyBody =>
      'वह सर्वर तुरंत क्लाउड कंप्यूटर और क्रेडिट का उपयोग बंद कर देता है।';

  @override
  String get handBackHelp =>
      'बॉट वहीं से आगे बढ़ता है जहाँ आपने छोड़ा था। अगर मदद मिले, तो उसे बताएँ कि आपने क्या किया।';

  @override
  String get serverHelp =>
      'अपना खुद का Casama सर्वर उपयोग करें। वह पता दर्ज करें जिसे आपने या आपके एडमिन ने सेट अप किया है।';

  @override
  String get ssoHelp =>
      'अपना कार्य ईमेल दर्ज करें और हम आपको आपकी कंपनी के साइन-इन पेज पर भेज देंगे।';

  @override
  String get colorScheme => 'कलर स्कीम';

  @override
  String get searchThemes => 'स्कीम खोजें';

  @override
  String get noThemesFound => 'कोई स्कीम मेल नहीं खाती।';

  @override
  String get noAppsMatch =>
      'कोई ऐप मेल नहीं खाता। उन्नत में अपना सर्वर जोड़ा जा सकता है।';

  @override
  String appsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऐप्स',
      one: '$count ऐप्स',
      zero: 'कोई ऐप नहीं',
    );
    return '$_temp0';
  }

  @override
  String get familyAll => 'सभी';

  @override
  String get familyPurple => 'बैंगनी';

  @override
  String get familyBlue => 'नीला';

  @override
  String get familyTeal => 'टील';

  @override
  String get familyGreen => 'हरा';

  @override
  String get familyWarm => 'वॉर्म';

  @override
  String get familyRed => 'लाल और गुलाबी';

  @override
  String get familyNeutral => 'न्यूट्रल';

  @override
  String get background => 'पृष्ठभूमि';

  @override
  String get backgroundPattern => 'पैटर्न';

  @override
  String get backgroundColors => 'रंग';

  @override
  String get backgroundThemeColors => 'थीम';

  @override
  String get patternStrength => 'पैटर्न की गहराई';

  @override
  String get wallpaperEverywhere => 'हर स्क्रीन पर दिखाएँ';

  @override
  String get wallpaperEverywhereHelp =>
      'केवल चैट के पीछे रखने के लिए इसे बंद करें।';

  @override
  String get resetBackground => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get copyMessage => 'कॉपी करें';

  @override
  String get selectText => 'टेक्स्ट चुनें';

  @override
  String get shareMessage => 'साझा करें';

  @override
  String get messageCopied => 'कॉपी किया गया';

  @override
  String get botUiBroken => 'जवाब का यह हिस्सा दिखाया नहीं जा सका।';

  @override
  String get botUiSent => 'भेजा गया';

  @override
  String get botUiConnected => 'कनेक्ट किया गया';

  @override
  String get draftNewEmail => 'नया ईमेल';

  @override
  String get draftNewMessage => 'नया संदेश';

  @override
  String get draftNewPost => 'नई पोस्ट';

  @override
  String get draftReadyToSend => 'भेजने के लिए तैयार';

  @override
  String get draftReadyToPost => 'पोस्ट करने के लिए तैयार';

  @override
  String get draftEdited => 'संपादित';

  @override
  String get draftSendEmail => 'ईमेल भेजें';

  @override
  String get draftSend => 'भेजें';

  @override
  String get draftPost => 'पोस्ट करें';

  @override
  String get draftDiscard => 'हटाएँ';

  @override
  String get draftEdit => 'संपादित करें';

  @override
  String get draftDoneEditing => 'हो गया';

  @override
  String get draftFrom => 'से';

  @override
  String get draftTo => 'को';

  @override
  String get draftCc => 'Cc';

  @override
  String get draftBcc => 'Bcc';

  @override
  String get draftSubject => 'विषय';

  @override
  String get botCardNewEvent => 'नया इवेंट';

  @override
  String get botCardEvent => 'इवेंट';

  @override
  String get botCardReadyToAdd => 'जोड़ने के लिए तैयार';

  @override
  String get botCardAddToCalendar => 'कैलेंडर में जोड़ें';

  @override
  String get botCardChange => 'बदलें';

  @override
  String get botCardSkip => 'छोड़ें';

  @override
  String get botCardAllDay => 'पूरे दिन';

  @override
  String botCardMore(int count) {
    return '+$count और';
  }

  @override
  String get botCardAgenda => 'एजेंडा';

  @override
  String get botCardMessages => 'संदेश';

  @override
  String botCardUnread(int count) {
    return '$count अपठित';
  }

  @override
  String get botCardReply => 'जवाब दें';

  @override
  String botCardReplyTo(String name) {
    return '$name को जवाब दें';
  }

  @override
  String get botCardTasks => 'टास्क';

  @override
  String botCardDoneOf(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String get botCardSaveChanges => 'बदलाव सहेजें';

  @override
  String get botCardChoose => 'चुनें';

  @override
  String botCardChose(String title) {
    return '$title';
  }

  @override
  String get botCardWhichPerson => 'आपका मतलब किससे है?';

  @override
  String get botCardNoneOfThese => 'इनमें से कोई नहीं';

  @override
  String get botCardReminder => 'रिमाइंडर';

  @override
  String get botCardRoutine => 'रूटीन';

  @override
  String get botCardWatcher => 'निगरानी जारी है';

  @override
  String get botCardScheduled => 'सेट';

  @override
  String botCardNext(String when) {
    return 'अगला: $when';
  }

  @override
  String get botCardCancelIt => 'इसे रद्द करें';

  @override
  String get botIcon => 'आइकन';

  @override
  String get botIconInitials => 'शुरुआती अक्षर';

  @override
  String get errorDetailsTitle => 'क्या गलत हुआ';

  @override
  String get exportLabel => 'निर्यात करें';

  @override
  String get openTimeline => 'रन टाइमलाइन खोलें';

  @override
  String get details => 'विवरण';

  @override
  String get themes => 'थीम';

  @override
  String get myThemes => 'आपकी थीम';

  @override
  String get saveTheme => 'वर्तमान थीम सहेजें';

  @override
  String get themeName => 'थीम का नाम';

  @override
  String get importTheme => 'थीम आयात करें';

  @override
  String get themeCode => 'थीम कोड';

  @override
  String get themeCodeHelp =>
      'किसी ने जो कोड आपसे साझा किया है उसे पेस्ट करें। यह casama-theme: से शुरू होता है';

  @override
  String get invalidThemeCode => 'यह Casama थीम कोड नहीं है।';

  @override
  String themeImported(String name) {
    return '$name को आपकी थीम में जोड़ा गया';
  }

  @override
  String get themeCodeCopied =>
      'थीम कोड कॉपी किया गया। कोई भी इसे दिखावट → थीम आयात करें में पेस्ट कर सकता है।';

  @override
  String get shareTheme => 'कोड साझा करें';

  @override
  String deleteThemeTitle(String name) {
    return 'क्या $name हटाएँ?';
  }

  @override
  String get fonts => 'फ़ॉन्ट';

  @override
  String get headingFont => 'शीर्षक';

  @override
  String get bodyFont => 'टेक्स्ट';

  @override
  String get fontsHelp =>
      'Google Sans और Noto Serif ऐप के साथ आते हैं और ऑफ़लाइन काम करते हैं। अन्य Google Fonts पहली बार चुनने पर डाउनलोड होते हैं।';

  @override
  String get searchFonts => 'सभी Google Fonts खोजें';

  @override
  String get suggestedFonts => 'सुझाए गए';

  @override
  String get allFonts => 'सभी Google Fonts';

  @override
  String get noFontsFound => 'उस नाम का कोई फ़ॉन्ट नहीं';

  @override
  String get resetFonts => 'डिफ़ॉल्ट उपयोग करें';

  @override
  String get fontSample => 'आपके बॉट, आपके साथ मिलकर काम करते हुए।';

  @override
  String get backgroundPhoto => 'फ़ोटो';

  @override
  String get yourPhoto => 'आपकी फ़ोटो';

  @override
  String get browsePhotos => 'फ़ोटो ब्राउज़ करें';

  @override
  String get removePhoto => 'फ़ोटो हटाएँ';

  @override
  String get photoBlur => 'धुंधलापन';

  @override
  String get photoDim => 'मद्धिम';

  @override
  String photoBy(String name) {
    return 'Unsplash पर $name की फ़ोटो';
  }

  @override
  String get searchPhotos => 'फ़ोटो खोजें';

  @override
  String get photosUnavailable => 'फ़ोटो लोड नहीं हो सकीं।';

  @override
  String get noPhotos => 'कोई फ़ोटो नहीं मिली';

  @override
  String get photoHelp =>
      'फ़ोटो डूडल के नीचे जाती है। धुंधलापन और मद्धिम प्रभाव ऊपर का टेक्स्ट पढ़ने लायक रखते हैं।';

  @override
  String get periodToday => 'आज';

  @override
  String get periodWeek => 'इस सप्ताह';

  @override
  String get periodYear => 'इस वर्ष';

  @override
  String get totalSpend => 'खर्च';

  @override
  String get tokensIn => 'इनपुट टोकन';

  @override
  String get tokensOut => 'आउटपुट टोकन';

  @override
  String get runsLabel => 'रन';

  @override
  String get spendByDay => 'दिन के अनुसार खर्च';

  @override
  String get byBot => 'बॉट के अनुसार';

  @override
  String get byModel => 'मॉडल के अनुसार';

  @override
  String get everythingMetered => 'सब कुछ मीटर्ड है';

  @override
  String get bySource => 'स्रोत के अनुसार';

  @override
  String get byPerson => 'व्यक्ति के अनुसार';

  @override
  String get usageAllBots => 'सभी बॉट';

  @override
  String get usageAllModels => 'सभी मॉडल';

  @override
  String get usageAllSources => 'सभी स्रोत';

  @override
  String get usageEveryone => 'सभी';

  @override
  String get usageJustMe => 'केवल मैं';

  @override
  String get usageClearFilters => 'साफ़ करें';

  @override
  String get usageFilterBot => 'बॉट के अनुसार फ़िल्टर करें';

  @override
  String get usageFilterModel => 'मॉडल के अनुसार फ़िल्टर करें';

  @override
  String get usageFilterSource => 'स्रोत के अनुसार फ़िल्टर करें';

  @override
  String get usageFilterPerson => 'व्यक्ति के अनुसार फ़िल्टर करें';

  @override
  String get usageSourceChat => 'चैट';

  @override
  String get usageSourceChatApp => 'चैट ऐप्स';

  @override
  String get usageSourceRoutine => 'रूटीन';

  @override
  String get usageSourceApi => 'API और अन्य एजेंट';

  @override
  String get usageSourceOther => 'अन्य';

  @override
  String get usageNoPerson => 'स्वचालित';

  @override
  String get usageUnnamedPerson => 'बेनाम सदस्य';

  @override
  String usageRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रन',
      one: '$n रन',
      zero: '0 रन',
    );
    return '$_temp0';
  }

  @override
  String get exportCsv => 'CSV निर्यात करें';

  @override
  String get exportJson => 'JSON निर्यात करें';

  @override
  String get askBotAboutUsage => 'इस बारे में बॉट से पूछें';

  @override
  String get noUsageYet => 'इस अवधि में अभी तक कोई उपयोग नहीं।';

  @override
  String get otherModel => 'कंप्यूटर और अन्य';

  @override
  String get deletedBot => 'किसी बॉट से जुड़ा नहीं है';

  @override
  String get usageHelp =>
      'लागत टोकन गिनती और प्रकाशित कीमतों से लगाए गए अनुमान हैं। आपके मॉडल प्रदाता का बिल ही अंतिम होता है।';

  @override
  String usageAskPrompt(String period, String summary) {
    return 'यहाँ $period के लिए मेरा Casama उपयोग है। मुझे यह समझने में मदद करें कि पैसा कहाँ जा रहा है और खर्च कैसे कम किया जा सकता है। आप अपने उपयोग टूल से लाइव आँकड़े भी देख सकते हैं।\n\n$summary';
  }

  @override
  String get kindTokensIn => 'मॉडल इनपुट';

  @override
  String get kindTokensOut => 'मॉडल आउटपुट';

  @override
  String get kindComputer => 'क्लाउड कंप्यूटर समय';

  @override
  String get kindModels => 'AI मॉडल';

  @override
  String get creditsThisMonth => 'इस महीने के क्रेडिट';

  @override
  String creditsUsedPercent(int percent) {
    return '$percent% उपयोग हुआ';
  }

  @override
  String creditsRunsLeft(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'आपकी सामान्य लागत पर लगभग $nString और रन',
      one: 'आपकी सामान्य लागत पर लगभग $nString और रन',
      zero: 'आपकी सामान्य लागत पर एक से कम अतिरिक्त रन',
    );
    return '$_temp0';
  }

  @override
  String get creditsOut =>
      'आपके क्रेडिट समाप्त हो गए हैं। अपने बॉट को चलाते रहने के लिए और क्रेडिट जोड़ें।';

  @override
  String creditsExplainerPlan(String price, String amount) {
    return '1 क्रेडिट = $price। आपका प्लान हर महीने $amount जोड़ता है; बचे हुए क्रेडिट एक और महीने के लिए आगे ले जाए जाते हैं।';
  }

  @override
  String creditsExplainerPacks(String price) {
    return '1 क्रेडिट = $price। App Store या Google Play से लिए गए क्रेडिट पैक की समय-सीमा कभी समाप्त नहीं होती; वेब पर खरीदे गए क्रेडिट पैक 12 महीने तक चलते हैं।';
  }

  @override
  String get creditsDailyLabel => 'आज की सीमा';

  @override
  String creditsDailyOf(String used, String cap) {
    return '$cap में से $used';
  }

  @override
  String get creditsDailyExplainer =>
      'क्रेडिट कितने भी बचे हों, आपका प्लान हर दिन Casama के मॉडल, आवाज़ और ऐप्स पर अधिकतम कितना खर्च कर सकता है।';

  @override
  String get creditsDailyReached =>
      'आज की सीमा पूरी हो गई है, इसलिए आपके बॉट रोक दिए गए हैं। अधिक दैनिक सीमा के लिए अपग्रेड करें।';

  @override
  String creditsDailyResetsHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'लगभग $n घंटे में रीसेट होता है।',
      one: 'लगभग $n घंटे में रीसेट होता है।',
    );
    return '$_temp0';
  }

  @override
  String get creditsDailyResetsSoon =>
      'एक घंटे से भी कम समय में रीसेट होता है।';

  @override
  String get creditsHoursLabel => 'कंप्यूटर घंटे';

  @override
  String creditsHoursOf(String used, String limit) {
    return '$limit में से $used घंटे';
  }

  @override
  String creditsHoursExplainer(String date) {
    return 'इस महीने आपके बॉट के कंप्यूटर चलने का समय। जब ये समाप्त हो जाते हैं, तब भी चैट काम करती रहती है; केवल कंप्यूटर बंद होता है। $date को रीसेट होता है।';
  }

  @override
  String creditsHoursReached(String date) {
    return 'इस महीने के कंप्यूटर घंटे उपयोग हो चुके हैं, इसलिए आपका कंप्यूटर शुरू नहीं हो सकता। चैट अभी भी काम करती है। $date को रीसेट होता है। अधिक घंटों के लिए अपग्रेड करें।';
  }

  @override
  String get kindStream => 'लाइव व्यू';

  @override
  String get kindTts => 'ज़ोर से पढ़ें';

  @override
  String get computerMissingTitle => 'कंप्यूटर नहीं मिला';

  @override
  String get computerMissingHelp =>
      'हो सकता है इसे हटा दिया गया हो, या सूची पुरानी हो गई हो। फिर से जाँचने के लिए रीफ़्रेश करें।';

  @override
  String get computerMissingBotHelp =>
      'हो सकता है इस बॉट का कंप्यूटर हटा दिया गया हो, या सूची पुरानी हो गई हो। रीफ़्रेश करें, या इस बॉट के लिए कोई दूसरा कंप्यूटर चुनें।';

  @override
  String get computerChoose => 'कंप्यूटर चुनें';

  @override
  String get personaWork => 'काम';

  @override
  String get personaResearch => 'शोध';

  @override
  String get personaBuild => 'निर्माण';

  @override
  String get personaCreate => 'रचना';

  @override
  String get personaLife => 'जीवन';

  @override
  String get personaOther => 'अन्य';

  @override
  String get blankBotHelp =>
      'शुरुआत से शुरू करें और अपने खुद के निर्देश लिखें।';

  @override
  String get browse => 'ब्राउज़ करें';

  @override
  String get browseAllPersonas => 'सभी देखें';

  @override
  String get botIdentity => 'नाम और आइकन';

  @override
  String get serviceKeys => 'सेवा कुंजियाँ';

  @override
  String get noServiceKeys => 'अभी कोई सेवा कुंजी नहीं है।';

  @override
  String get serviceKeysHelp => 'आपकी अपनी खोज, नक्शे या डेटा कुंजियाँ';

  @override
  String get serviceKeysIntro =>
      'Casama आपके लिए मॉडल, आवाज़ और चित्र चलाता है। यहाँ कुंजी केवल तभी जोड़ें जब आपको अपनी खुद की खोज, नक्शे या डेटा सेवा उपयोग करनी हो। कुंजियाँ एन्क्रिप्टेड रूप में सहेजी जाती हैं और फिर कभी नहीं दिखाई जातीं।';

  @override
  String get choosePersona => 'पर्सोना चुनें';

  @override
  String get choosePersonaHelp =>
      'हर एक के साथ निर्देश, एक लुक, और कभी-कभी स्किल्स व रूटीन भी आते हैं। बाद में कुछ भी बदला जा सकता है।';

  @override
  String get searchPersonas => 'पर्सोना खोजें';

  @override
  String get noPersonasFound => 'उससे कोई पर्सोना मेल नहीं खाता';

  @override
  String get previewPersona => 'पूर्वावलोकन';

  @override
  String get personaInstructions => 'निर्देश';

  @override
  String get personaTryAsking => 'पूछकर देखें';

  @override
  String usePersona(String name) {
    return '$name का उपयोग करें';
  }

  @override
  String get loadPersona => 'पर्सोना लोड करें';

  @override
  String get replaceInstructionsTitle => 'क्या निर्देश बदलें?';

  @override
  String replaceInstructionsBody(String name) {
    return 'बॉट के वर्तमान निर्देशों की जगह $name के निर्देश आ जाएँगे। स्किल्स और रूटीन वैसे ही रहेंगे।';
  }

  @override
  String get replace => 'बदलें';

  @override
  String get appsTitle => 'ऐप्स';

  @override
  String get appsSubtitle =>
      'अपने बॉट को वे टूल दें जिनका आपकी टीम पहले से उपयोग करती है।';

  @override
  String get connectedTab => 'जुड़े हुए';

  @override
  String get browseTab => 'ब्राउज़ करें';

  @override
  String get searchApps => 'ऐप्स खोजें';

  @override
  String get popularApps => 'लोकप्रिय';

  @override
  String get allApps => 'सभी ऐप्स';

  @override
  String get appCatDeveloper => 'डेवलपर';

  @override
  String get appCatProductivity => 'उत्पादकता';

  @override
  String get appCatGoogle => 'Google';

  @override
  String get appCatPayments => 'भुगतान';

  @override
  String get appCatDesign => 'डिज़ाइन';

  @override
  String get appCatSales => 'बिक्री और सहायता';

  @override
  String get appCatData => 'डेटा और खोज';

  @override
  String get appCatAutomation => 'ऑटोमेशन';

  @override
  String get authOneClick => 'एक क्लिक';

  @override
  String get authApiKey => 'API कुंजी';

  @override
  String get authNone => 'साइन-इन नहीं';

  @override
  String get authAdminSetup => 'सेटअप ज़रूरी';

  @override
  String get connectedBadge => 'कनेक्टेड';

  @override
  String get whatBotsCanDo => 'आपके बॉट क्या कर सकते हैं';

  @override
  String continueWith(String app) {
    return '$app से जारी रखें';
  }

  @override
  String get signInTab => 'साइन इन करें';

  @override
  String get connectNoSignIn => 'यह ऐप बिना साइन इन किए काम करता है।';

  @override
  String finishSignIn(String app) {
    return '$app में साइन इन पूरा करें';
  }

  @override
  String finishSignInHelp(String app) {
    return 'आपके ब्राउज़र में $app खुला है। वहाँ एक्सेस मंज़ूर करें और यह अपने आप अपडेट हो जाएगा।';
  }

  @override
  String get reopenSignIn => 'साइन-इन पेज फिर से खोलें';

  @override
  String appConnected(String app) {
    return '$app कनेक्ट हो गया है';
  }

  @override
  String appAlreadyConnected(String app) {
    return '$app पहले से इस वर्कस्पेस में जुड़ा है। उस कनेक्शन का उपयोग करें, या कोई दूसरा खाता जोड़ें।';
  }

  @override
  String get useConnection => 'इसका उपयोग करें';

  @override
  String get addAnotherAccount => 'दूसरा खाता जोड़ें';

  @override
  String appToolsReady(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके बॉट के लिए $countString टूल तैयार हैं।',
      one: 'आपके बॉट के लिए $countString टूल तैयार हैं।',
      zero: 'उपयोग के लिए तैयार।',
    );
    return '$_temp0';
  }

  @override
  String get whichBots => 'कौन से बॉट इसका उपयोग कर सकते हैं?';

  @override
  String get whichBotsHelp =>
      'किसी भी जोखिम भरे काम से पहले बॉट फिर भी आपसे पूछते हैं।';

  @override
  String get doneLabel => 'हो गया';

  @override
  String openApp(String app) {
    return '$app खोलें';
  }

  @override
  String get pasteLabel => 'पेस्ट करें';

  @override
  String get connectingLabel => 'कनेक्ट हो रहा है…';

  @override
  String get connectFailedTitle => 'कनेक्ट नहीं हो सका';

  @override
  String adminSetupNeeded(String app) {
    return 'One-click sign-in for $app needs a one-time setup by whoever runs this Casama server.';
  }

  @override
  String connectThroughHub(String app) {
    return 'या इनमें से किसी एक के ज़रिए $app कनेक्ट करें। एक बार साइन इन करें, फिर अपने बॉट से $app का उपयोग करने को कहें।';
  }

  @override
  String adminSetupRedirect(String uri) {
    return 'Register this redirect address with the app: $uri';
  }

  @override
  String get privacyNote =>
      'साइन-इन एन्क्रिप्टेड रूप में सहेजा जाता है और फिर कभी नहीं दिखाया जाता। इसे कभी भी डिस्कनेक्ट किया जा सकता है।';

  @override
  String get composioHelp => 'सैकड़ों ऐप्स, जिनमें साइन-इन अपने आप हो जाता है।';

  @override
  String get pipedreamHelp => 'Pipedream Connect के ज़रिए हज़ारों ऐप्स।';

  @override
  String get customServer => 'कस्टम सर्वर';

  @override
  String get customServerHelp =>
      'कोई भी MCP सर्वर या OpenAPI स्पेक। डेवलपर्स के लिए।';

  @override
  String usedByBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बॉटों द्वारा उपयोग किया जाता है',
      one: '$countString बॉट द्वारा उपयोग किया जाता है',
      zero: 'अभी किसी बॉट को नहीं दिया गया',
    );
    return '$_temp0';
  }

  @override
  String get statusReady => 'तैयार';

  @override
  String get statusNeedsAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get statusChecking => 'जाँच हो रही है';

  @override
  String get toolsHelp =>
      'केवल पढ़ने वाले टूल अपने आप चलते हैं। बदलाव करने वाले टूल तब पहले पूछते हैं जब बॉट ने कोई ऐसी चीज़ पढ़ी हो जिस पर भरोसा नहीं किया जा सकता, और “हमेशा पूछता है” वाले टूल हर बार आपका इंतज़ार करते हैं।';

  @override
  String get botsWithAccess => 'एक्सेस वाले बॉट';

  @override
  String get reconnect => 'फिर से कनेक्ट करें';

  @override
  String get disconnect => 'डिस्कनेक्ट करें';

  @override
  String disconnectTitle(String app) {
    return 'क्या $app डिस्कनेक्ट करें?';
  }

  @override
  String get disconnectBody =>
      'बॉट इसके टूल तुरंत खो देते हैं, और सहेजा गया साइन-इन हट जाता है।';

  @override
  String get testConnection => 'कनेक्शन जाँचें';

  @override
  String get signedInOAuth => 'आपके खाते से साइन इन है';

  @override
  String get signedInKey => 'API कुंजी से कनेक्टेड';

  @override
  String get signedInNone => 'साइन-इन की ज़रूरत नहीं';

  @override
  String get noConnectionsTitle => 'अपना पहला ऐप कनेक्ट करें';

  @override
  String get noConnections =>
      'Stripe, Linear, Notion, Gmail और बहुत कुछ। ज़्यादातर एक क्लिक में जुड़ जाते हैं।';

  @override
  String get browseApps => 'ऐप्स ब्राउज़ करें';

  @override
  String providerSetupTitle(String provider) {
    return '$provider कनेक्ट करें';
  }

  @override
  String providerSetupHelp(String provider) {
    return '$provider आपके लिए ऐप्स में साइन इन करता है, ताकि आपको उनकी कुंजियाँ संभालनी न पड़ें।';
  }

  @override
  String get getFreeKey => 'मुफ़्त कुंजी लें';

  @override
  String connectedThroughHub(String provider) {
    return '$provider के ज़रिए';
  }

  @override
  String providerAppsTitle(String provider) {
    return '$provider के ज़रिए ऐप्स';
  }

  @override
  String get addAnApp => 'ऐप जोड़ें';

  @override
  String searchProviderApps(String provider) {
    return '$provider ऐप्स खोजें';
  }

  @override
  String get accountConnected => 'साइन इन है';

  @override
  String get accountPending => 'साइन-इन का इंतज़ार है';

  @override
  String get accountError => 'साइन-इन समस्या';

  @override
  String get providerReconnectHint =>
      'ऐप-कॉल की कम लागत के लिए सीधे Casama से साइन इन करें';

  @override
  String get noProviderAccounts =>
      'अभी कोई ऐप नहीं है। एक जोड़ें और उसमें साइन इन करें।';

  @override
  String get projectId => 'प्रोजेक्ट ID';

  @override
  String get toolRiskLow => 'केवल पढ़ने योग्य';

  @override
  String get toolRiskMedium => 'बदलाव करता है';

  @override
  String get toolRiskHigh => 'हमेशा पूछता है';

  @override
  String get askWhichBot => 'किस बॉट को इसे देखना चाहिए?';

  @override
  String get computerWake => 'जगाएँ';

  @override
  String get computerAsleepTitle => 'कंप्यूटर स्लीप मोड में है';

  @override
  String get computerAsleepFilesHelp =>
      'इसकी फ़ाइलें देखने और अपलोड करने के लिए इसे जगाएँ।';

  @override
  String get computerFilesTimedOut =>
      'फ़ाइलें लोड होने में बहुत ज़्यादा समय लगा। जाँचें कि कंप्यूटर चालू है, फिर फिर से कोशिश करें।';

  @override
  String get computerGoingToSleep => 'स्लीप मोड में जा रहा है';

  @override
  String get liveViewWakesHelp =>
      'यह कंप्यूटर स्लीप मोड में है। लाइव व्यू खोलने से यह जाग जाता है; कुछ देर बिना उपयोग के यह फिर स्लीप मोड में चला जाता है।';

  @override
  String get wakeAndWatch => 'जगाएँ और लाइव देखें';

  @override
  String get chatGptPlan => 'ChatGPT प्लान';

  @override
  String get continueWithChatGpt => 'ChatGPT से जारी रखें';

  @override
  String get chatGptConnectHelp =>
      'API कुंजी के बजाय अपने ChatGPT प्लान पर बॉट चलाएँ। उनके मॉडल कॉल आपके प्लान की सीमाओं में गिने जाते हैं, और केवल आपके पास ही इसके उपयोग का अधिकार होता है।';

  @override
  String get chatGptDesktopOnly =>
      'अपना ChatGPT प्लान कनेक्ट करने के लिए डेस्कटॉप ऐप खोलें, या CLI में \"casama credential chatgpt\" चलाएँ।';

  @override
  String get chatGptWaiting =>
      'अपने ब्राउज़र में ChatGPT से साइन इन पूरा करें…';

  @override
  String chatGptConnected(String account) {
    return 'आपका ChatGPT प्लान ($account) कनेक्ट हो गया।';
  }

  @override
  String get chatGptPlanUsageOff =>
      'साइन इन हो गया, लेकिन प्लान के उपयोग की अनुमति नहीं मिली। फिर से कनेक्ट करके अनुमति दें, या एक API कुंजी जोड़ें।';

  @override
  String get orAddApiKey => 'या API कुंजी जोड़ें';

  @override
  String get planOnlyYou => 'केवल आपके उपयोग के लिए';

  @override
  String get planOtherMember => 'किसी अन्य सदस्य का प्लान';

  @override
  String get planConnected => 'कनेक्टेड';

  @override
  String get planUsageOff => 'प्लान उपयोग बंद है';

  @override
  String get planNeedsReconnect => 'फिर से साइन इन करें';

  @override
  String get useNextModelAtLimit =>
      'मेरे प्लान की सीमा पर बॉट के अगले मॉडल का उपयोग करें';

  @override
  String get useNextModelAtLimitHelp =>
      'बंद: आपकी ChatGPT सीमा पूरी होने पर रन रुक जाता है। चालू: यह बॉट के अगले मॉडल पर जारी रहता है, जिस पर पैसे लग सकते हैं।';

  @override
  String get manageUsage => 'उपयोग प्रबंधित करें';

  @override
  String get removeKey => 'हटाएँ';

  @override
  String removeKeyConfirm(String label) {
    return 'क्या $label हटाएँ? जो बॉट इसका उपयोग करते हैं वे तब तक काम करना बंद कर देते हैं जब तक आप उन्हें कोई दूसरी कुंजी न दें।';
  }

  @override
  String get removeKeyChatGptNote =>
      'आपका ChatGPT साइन-इन भी रद्द कर दिया गया है।';

  @override
  String modelFallbackNotice(String message) {
    return 'अगले मॉडल पर स्विच किया गया: $message';
  }

  @override
  String get twoStepSignIn => 'दो-चरणीय साइन-इन';

  @override
  String get twoStepHelp =>
      'जब भी आप साइन इन करें, ऑथेंटिकेटर ऐप से कोड माँगें।';

  @override
  String get signInWithPasskey => 'पासकी से साइन इन करें';

  @override
  String get account => 'खाता';

  @override
  String get accountRow => 'ईमेल, पासवर्ड और हर जगह से साइन आउट';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get newPassword => 'नया पासवर्ड';

  @override
  String get newPasswordAgain => 'नया पासवर्ड फिर से डालें';

  @override
  String get passwordsDontMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get newPasswordTitle => 'नया पासवर्ड चुनें';

  @override
  String get newPasswordBody =>
      'आप साइन इन हैं। अपने ईमेल से साइन इन करने के लिए नया पासवर्ड चुनें।';

  @override
  String get savePassword => 'पासवर्ड सहेजें';

  @override
  String get passwordSaved => 'पासवर्ड सहेजा गया।';

  @override
  String get passwordTitle => 'पासवर्ड';

  @override
  String get passwordRow =>
      'अपने ईमेल से साइन इन करने के लिए पासवर्ड सेट करें या बदलें';

  @override
  String get passwordHelp =>
      'कम से कम 6 अक्षर इस्तेमाल करें। फिर भी Google, Apple, पासकी या ईमेल लिंक से साइन इन किया जा सकता है।';

  @override
  String passwordCodeSent(String email) {
    return 'अपने खाते को सुरक्षित रखने के लिए, वह कोड दर्ज करें जो हमने अभी $email पर भेजा है।';
  }

  @override
  String get changeEmailTitle => 'ईमेल बदलें';

  @override
  String get changeEmailHelp =>
      'हम आपके वर्तमान पते और नए पते दोनों पर एक पुष्टिकरण लिंक भेजेंगे। दोनों की पुष्टि होने के बाद बदलाव होगा।';

  @override
  String get newEmail => 'नया ईमेल';

  @override
  String get changeEmailSend => 'पुष्टि लिंक भेजें';

  @override
  String get changeEmailRow => 'साइन इन करने के लिए उपयोग होने वाला ईमेल बदलें';

  @override
  String changeEmailSent(String email) {
    return 'दोनों इनबॉक्स देखें। दोनों लिंक की पुष्टि होने के बाद $email आपका ईमेल बन जाएगा।';
  }

  @override
  String changeEmailPending(String email) {
    return 'पुष्टि का इंतज़ार है: $email';
  }

  @override
  String get signOutEverywhere => 'हर जगह से साइन आउट करें';

  @override
  String get signOutEverywhereHelp =>
      'हर फ़ोन, कंप्यूटर और ब्राउज़र, जिसमें यह डिवाइस भी शामिल है';

  @override
  String get signOutEverywhereConfirm =>
      'क्या इस डिवाइस सहित हर डिवाइस पर साइन आउट करें? अगर आपका कोई डिवाइस खो गया है या आपको लगता है कि कोई और साइन इन है, तो इसका उपयोग करें।';

  @override
  String get passkeySuggestTitle => 'अगली बार तेज़ी से साइन इन करें?';

  @override
  String get passkeySuggestBody =>
      'एक पासकी जोड़ें और Face ID, फ़िंगरप्रिंट या अपने स्क्रीन लॉक से साइन इन करें। किसी पासवर्ड या ईमेल की ज़रूरत नहीं।';

  @override
  String get passkeys => 'पासकी';

  @override
  String get passkeysRow =>
      'Face ID, फ़िंगरप्रिंट या अपने स्क्रीन लॉक से साइन इन करें';

  @override
  String get passkeysHelp =>
      'पासकी बिना किसी पासवर्ड या ईमेल के, Face ID, फ़िंगरप्रिंट या आपके स्क्रीन लॉक से साइन इन कराती है। हर फ़ोन, कंप्यूटर या पासवर्ड मैनेजर अपनी पासकी सहेजता है।';

  @override
  String get passkeyAdd => 'पासकी जोड़ें';

  @override
  String get passkeyAddAnother => 'एक और पासकी जोड़ें';

  @override
  String get passkeyAdded => 'पासकी जोड़ी गई। अगली बार इससे साइन इन करें।';

  @override
  String get passkeyRename => 'नाम बदलें';

  @override
  String get passkeyRenameTitle => 'पासकी का नाम बदलें';

  @override
  String get passkeyNameLabel => 'नाम';

  @override
  String get passkeyRemove => 'हटाएँ';

  @override
  String passkeyRemoveConfirm(String name) {
    return 'क्या “$name” हटाएँ? इसके बाद इससे साइन इन नहीं किया जा सकेगा।';
  }

  @override
  String passkeyAddedWhen(String when) {
    return 'जोड़ा गया: $when';
  }

  @override
  String passkeyLastUsed(String when) {
    return 'अंतिम उपयोग: $when';
  }

  @override
  String get twoStepSetUp => 'ऑथेंटिकेटर ऐप सेट अप करें';

  @override
  String get twoStepAddAnother => 'एक और ऑथेंटिकेटर जोड़ें';

  @override
  String get twoStepScan =>
      'इस कोड को किसी ऑथेंटिकेटर ऐप (जैसे 1Password, Google Authenticator या Authy) से स्कैन करें, या सेटअप कुंजी टाइप करें, फिर उसमें दिखने वाला 6 अंकों का कोड डालें।';

  @override
  String get twoStepKey => 'सेटअप कुंजी';

  @override
  String get twoStepCode => '6 अंकों का कोड';

  @override
  String get twoStepVerify => 'सत्यापित करें';

  @override
  String get twoStepNowOn => 'दो-चरणीय साइन-इन चालू है।';

  @override
  String get twoStepAuthenticators => 'ऑथेंटिकेटर ऐप्स';

  @override
  String get twoStepRename => 'नाम बदलें';

  @override
  String get twoStepRenameTitle => 'ऑथेंटिकेटर का नाम बदलें';

  @override
  String get twoStepNameLabel => 'नाम';

  @override
  String get twoStepNameHint => 'उदाहरण के लिए: काम का फ़ोन';

  @override
  String get twoStepRemove => 'हटाएँ';

  @override
  String get twoStepRemoveConfirm =>
      'क्या यह ऑथेंटिकेटर ऐप हटाएँ? अगर यह आपका एकमात्र ऐप है, तो आगे सिर्फ़ पासवर्ड से साइन इन करना होगा।';

  @override
  String get twoStepPromptTitle => 'अपना कोड डालें';

  @override
  String get twoStepPromptBody =>
      'साइन इन पूरा करने के लिए अपना ऑथेंटिकेटर ऐप खोलें और 6 अंकों का कोड डालें।';

  @override
  String get twoStepPromptAccount => 'इस खाते से साइन इन';

  @override
  String get casamaCloudName => 'Casama Cloud';

  @override
  String get newPasswordFor => 'इसके लिए नया पासवर्ड';

  @override
  String get connectAiAppAccount => 'इसे इनका एक्सेस मिलता है';

  @override
  String joinAsAccount(String email, String server) {
    return '$server पर आपका खाता $email के रूप में जुड़ेगा।';
  }

  @override
  String get requireTwoStep =>
      'ओनर और एडमिन के लिए दो-चरणीय साइन-इन ज़रूरी करें';

  @override
  String get requireTwoStepHelp =>
      'ओनर और एडमिन को इसका उपयोग करना होगा। पहले अपना चालू करें।';

  @override
  String get twoStepNeededForAdmin =>
      'इस वर्कस्पेस में ओनर और एडमिन के लिए दो-चरणीय साइन-इन ज़रूरी है। एडमिन सेटिंग्स का उपयोग करने के लिए इसे सेट अप करें, या अपने कोड से फिर साइन इन करें।';

  @override
  String get adminAbuse => 'Abuse';

  @override
  String get adminCapacityTitle => 'Server capacity';

  @override
  String adminCapacityComputers(String used, String budget) {
    return 'Computers: $used of $budget';
  }

  @override
  String adminCapacityComputersNoBudget(String used) {
    return 'Computers: $used';
  }

  @override
  String adminCapacityFree(String free, String total) {
    return 'Free memory $free of $total';
  }

  @override
  String adminCapacityDisk(int percent) {
    return 'Disk $percent% full';
  }

  @override
  String adminCapacityLoad(String load, int cpus) {
    return 'Load $load on $cpus CPUs';
  }

  @override
  String get adminCapacityPeakChart => 'Computers\' daily peak, last 30 days';

  @override
  String adminCapacityFullIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Full in about $weeks weeks at this trend',
      one: 'Full in about a week at this trend',
    );
    return '$_temp0';
  }

  @override
  String get adminCapacityFullNow => 'Full now: order the bigger server';

  @override
  String get adminCapacityNoGrowth => 'Not filling up at the current trend';

  @override
  String get adminCapacityNoBudget =>
      'Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room.';

  @override
  String get adminCapacityNoData =>
      'The first sample arrives within 5 minutes of the server starting.';

  @override
  String adminCapacityRefusals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count computer starts refused in 30 days',
      one: '1 computer start refused in 30 days',
      zero: 'No computer starts refused in 30 days',
    );
    return '$_temp0';
  }

  @override
  String get adminCapacityAlarm70 => 'Alarm: 70% full';

  @override
  String get adminCapacityAlarm80 => 'Alarm: 80% full. Plan the upgrade';

  @override
  String get adminCapacityAlarm90 => 'Alarm: 90% full. Upgrade today';

  @override
  String get adminCapacityAlarm95 => 'Alarm: 95% full. Upgrade now';

  @override
  String get adminCapacityAlarmFull =>
      'Alarm: full. Computers are refused or memory is low. Upgrade now';

  @override
  String adminCapacityAlarmRepeats(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'A push every $minutes minutes until it drops back',
      one: 'A push every minute until it drops back',
    );
    return '$_temp0';
  }

  @override
  String get adminCapacityAlarmOnce => 'One push. It repeats from 80%';

  @override
  String adminCapacityAlarmSnoozed(String time) {
    return 'Snoozed until $time';
  }

  @override
  String get adminCapacitySnoozeHour => 'Snooze 1 hour';

  @override
  String get adminCapacityUpgrading => 'I\'m upgrading';

  @override
  String adminCapacitySnoozedDone(String time) {
    return 'No alarm pushes until $time, unless it gets fuller';
  }

  @override
  String get adminCapacityComputersTitle => 'Computers & file jobs (7 days)';

  @override
  String adminCapacityWakeTime(String mode, String p50, String p90, int count) {
    return '$mode wake: $p50 p50 / $p90 p90 ($count)';
  }

  @override
  String adminCapacityFileJobs(int count) {
    return 'File jobs: $count';
  }

  @override
  String adminCapacityFileJobsTimed(int count, String p50, String p90) {
    return 'File jobs: $count ($p50 p50 / $p90 p90)';
  }

  @override
  String adminCapacityBrowserOoms(int count) {
    return 'Browser out-of-memory restarts: $count';
  }

  @override
  String adminCapacityWakesByCaller(String list) {
    return 'Wakes by caller: $list';
  }

  @override
  String adminCapacityShellPrograms(String list) {
    return 'Top shell programs: $list';
  }

  @override
  String get adminSpeedTitle => 'Chat speed';

  @override
  String adminSpeedFirstToken(String p50, String p90) {
    return 'First token: $p50 p50 / $p90 p90';
  }

  @override
  String adminSpeedLastHour(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last hour, $count calls',
      one: 'Last hour, 1 call',
    );
    return '$_temp0';
  }

  @override
  String adminSpeedModel(String p50, String p90) {
    return 'Model step: $p50 p50 / $p90 p90';
  }

  @override
  String adminSpeedCache(int percent) {
    return 'Prompt cache: $percent% of prompt tokens';
  }

  @override
  String adminSpeedDay(String p50, String p90, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '24 hours: first token $p50 p50 / $p90 p90, $count calls',
      one: '24 hours: first token $p50 p50 / $p90 p90, 1 call',
    );
    return '$_temp0';
  }

  @override
  String adminSpeedSlowAt(String limit) {
    return 'Slow above $limit';
  }

  @override
  String get adminSpeedNoCalls =>
      'No chat calls on the server\'s model key in the last hour.';

  @override
  String get adminSpeedHosts => 'Hosts';

  @override
  String adminSpeedHost(String hour, int hourCalls, String day, int dayCalls) {
    return '$hour last hour ($hourCalls) · $day 24 hours ($dayCalls)';
  }

  @override
  String get adminSpeedSkipped => 'Skipped as slow';

  @override
  String adminSpeedSkip(String provider, String p50, int count, String until) {
    return '$provider: $p50 p50 over $count calls, back at $until';
  }

  @override
  String adminSpeedSkipDay(String provider, String p50, int count) {
    return '$provider: $p50 p50 over $count calls, out until midnight UTC (third time today)';
  }

  @override
  String get adminNoAbuse => 'Nothing suspicious so far.';

  @override
  String get suspendWorkspace => 'निलंबित करें';

  @override
  String get unsuspendWorkspace => 'निलंबन हटाएँ';

  @override
  String get suspendReason => 'कारण';

  @override
  String get suspendWorkspaceHelp =>
      'इसके कंप्यूटर बंद हो जाते हैं और इसके बॉट काम करना रोक देते हैं। कुछ भी हटाया नहीं जाता, और इसे कभी भी हटाया जा सकता है।';

  @override
  String workspaceSuspended(String reason) {
    return 'निलंबित: $reason';
  }

  @override
  String get workspaceSuspendedBanner =>
      'यह वर्कस्पेस निलंबित है, इसलिए बॉट चल नहीं सकते और कंप्यूटर शुरू नहीं हो सकते। इस सर्वर को चलाने वाले से संपर्क करें।';

  @override
  String get workspaceSuspendedBannerCloud =>
      'यह वर्कस्पेस इसलिए निलंबित है क्योंकि इसने Casama के उपयोग की शर्तों का उल्लंघन किया है। बॉट चल नहीं सकते और कंप्यूटर शुरू नहीं हो सकते, लेकिन कुछ भी हटाया नहीं जाता।';

  @override
  String get suspendNotifyOwners => 'वर्कस्पेस के ओनर को ईमेल करें';

  @override
  String get suspendNotifyOwnersHelp =>
      'उन्हें बताया जाता है कि यह निलंबित है और सहायता से कैसे संपर्क करें। कारण आंतरिक रहता है।';

  @override
  String get abuseKind_mining_pool => 'क्रिप्टो माइनिंग ब्लॉक की गई';

  @override
  String get abuseKind_blocked_port => 'मेल पोर्ट ब्लॉक किया गया';

  @override
  String get abuseKind_egress_flood => 'ट्रैफ़िक फ़्लड';

  @override
  String get abuseKind_signup_blocked => 'साइन-अप अस्वीकार किया गया';

  @override
  String get abuseKind_email_link_blocked => 'साइन-इन ईमेल अस्वीकार किया गया';

  @override
  String get abuseKind_suspended => 'वर्कस्पेस निलंबित';

  @override
  String get abuseKind_unsuspended => 'निलंबन हटाया गया';

  @override
  String get kindLocalMcp => 'कंप्यूटर पर';

  @override
  String get capMcp => 'लोकल टूल (MCP)';

  @override
  String get localMcpServers => 'लोकल टूल (MCP)';

  @override
  String get localMcpHelp =>
      'इस कंप्यूटर या आपके नेटवर्क पर मौजूद MCP सर्वर जिनका आपके बॉट उपयोग कर सकते हैं, जैसे T3 Code, Claude Code, Codex या डिज़ाइन ऐप्स। उनके टोकन और साइन-इन इसी कंप्यूटर पर रहते हैं।';

  @override
  String get localMcpAdd => 'लोकल MCP सर्वर जोड़ें';

  @override
  String get localMcpEmpty => 'अभी कोई लोकल MCP सर्वर नहीं है।';

  @override
  String get localMcpName => 'नाम';

  @override
  String get localMcpStdio => 'एक कमांड';

  @override
  String get localMcpLoopback => 'एक पता';

  @override
  String get localMcpCommand => 'कमांड';

  @override
  String get localMcpCommandHint => 'npx -y @example/mcp-server';

  @override
  String get localMcpUrl => 'पता';

  @override
  String get localMcpFolder => 'वर्किंग फ़ोल्डर (वैकल्पिक)';

  @override
  String get localMcpEnv =>
      'एनवायरनमेंट (प्रति पंक्ति एक KEY=value, इस कंप्यूटर पर सुरक्षित)';

  @override
  String get localMcpNeedsCapability =>
      'ऊपर लोकल टूल (MCP) चालू करें ताकि बॉट इनका उपयोग कर सकें।';

  @override
  String get localMcpBadUrl =>
      'इस कंप्यूटर या आपके अपने नेटवर्क पर मौजूद http:// पता उपयोग करें, जैसे http://127.0.0.1:3845/mcp, या कोई https:// पता।';

  @override
  String get localMcpBadFolder =>
      'साझा फ़ोल्डरों में से किसी एक के अंदर का फ़ोल्डर चुनें।';

  @override
  String get codingAgents => 'कोडिंग एजेंट';

  @override
  String get codingAgentsHelp =>
      'बॉट इस कंप्यूटर पर इन एजेंटों को कोडिंग काम सौंप सकते हैं। ये आपके अपने साइन-इन का उपयोग करते हैं और आपके साझा किए गए फ़ोल्डरों में काम करते हैं।';

  @override
  String codingAgentsFound(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString कोडिंग एजेंट मिले',
      one: '$nString कोडिंग एजेंट मिले',
      zero: 'कोई कोडिंग एजेंट नहीं मिला',
    );
    return '$_temp0';
  }

  @override
  String get localMcpNotSaved =>
      'यह सर्वर अभी वर्कस्पेस में सहेजा नहीं गया है। इसे हटाएँ और फिर से जोड़ें।';

  @override
  String get localMcpSignInKind => 'साइन-इन';

  @override
  String get localMcpAuthNone => 'कोई नहीं';

  @override
  String get localMcpAuthToken => 'टोकन';

  @override
  String get localMcpAuthHeader => 'हेडर';

  @override
  String get localMcpAuthOAuth => 'ब्राउज़र';

  @override
  String get localMcpToken => 'टोकन (इस कंप्यूटर पर सुरक्षित)';

  @override
  String get localMcpHeaderName => 'हेडर का नाम';

  @override
  String get localMcpHeaderValue => 'हेडर का मान (इस कंप्यूटर पर सुरक्षित)';

  @override
  String get localMcpOAuthHelp =>
      'Casama आपका ब्राउज़र खोलता है ताकि आप इस सर्वर में साइन इन कर सकें। साइन-इन इसी कंप्यूटर पर रहता है।';

  @override
  String get localMcpNetworkWarning =>
      'यह सर्वर इस कंप्यूटर पर नहीं है। जो बॉट इस कंप्यूटर का उपयोग कर सकते हैं वे इस तक पहुँच सकते हैं।';

  @override
  String get localMcpSignIn => 'साइन इन करें';

  @override
  String get localMcpNeedsSignIn => 'साइन-इन ज़रूरी';

  @override
  String get localMcpEdit => 'लोकल MCP सर्वर बदलें';

  @override
  String get localMcpImport => 'अन्य ऐप्स से जोड़ें';

  @override
  String get localMcpImportHelp =>
      'इस कंप्यूटर पर T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex या Windsurf में पहले से सेट अप किए गए MCP सर्वर।';

  @override
  String get localMcpImportNone =>
      'इस कंप्यूटर के अन्य ऐप्स में कोई MCP सर्वर नहीं मिला।';

  @override
  String get localMcpImportAdded => 'पहले से जोड़ा गया';

  @override
  String get localMcpImportRemote =>
      'इंटरनेट पर है, इसलिए आमतौर पर कनेक्शन में जोड़ा जाता है। इसे यहाँ केवल तभी जोड़ें जब केवल यही कंप्यूटर इस तक पहुँच सके।';

  @override
  String get mcpQuestionDecline => 'अस्वीकार करें';

  @override
  String get mcpQuestionSend => 'भेजें';

  @override
  String get cardMcpQuestion => 'सवाल';

  @override
  String get cardMcpSignIn => 'साइन-इन';

  @override
  String get mcpSignInHereHelp =>
      'साइन इन करें ताकि आपके बॉट इसका फिर से उपयोग कर सकें।';

  @override
  String localMcpSignedIn(String name) {
    return '$name में साइन इन हो गया';
  }

  @override
  String localMcpImportFrom(String source) {
    return '$source से';
  }

  @override
  String localMcpImportAddCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString सर्वर जोड़ें',
      one: '$nString सर्वर जोड़ें',
      zero: 'जोड़ें',
    );
    return '$_temp0';
  }

  @override
  String localMcpMissingValue(String name) {
    return '$name (इस कंप्यूटर पर सुरक्षित)';
  }

  @override
  String mcpSignInTitle(String name) {
    return '$name को आपके साइन-इन की ज़रूरत है';
  }

  @override
  String mcpSignInElsewhereHelp(String device) {
    return '$device पर Casama खोलें और वहाँ साइन इन करें।';
  }

  @override
  String get mcpSignInElsewhereUnknownHelp =>
      'जिस कंप्यूटर पर यह टूल चलता है वहाँ Casama खोलें और वहाँ साइन इन करें।';

  @override
  String mcpQuestionTitle(String connection) {
    return '$connection पूछ रहा है';
  }

  @override
  String mcpQuestionAnswered(String connection) {
    return '$connection को जवाब दिया गया';
  }

  @override
  String mcpQuestionDeclined(String connection) {
    return '$connection का सवाल अस्वीकार किया गया';
  }

  @override
  String mcpQuestionClosed(String connection) {
    return '$connection का सवाल बंद हुआ';
  }

  @override
  String get codingAgentsNone =>
      'कोई कोडिंग एजेंट नहीं मिला। उन्हें कोडिंग काम सौंपने के लिए Claude Code, Codex या Cursor का कमांड-लाइन एजेंट इंस्टॉल करें।';

  @override
  String get codingAgentsNeedShell =>
      'कोडिंग एजेंट कमांड के रूप में चलते हैं, इसलिए उनके लिए कमांड चलाएँ चालू होना ज़रूरी है।';

  @override
  String get allowCommands => 'चालू करें';

  @override
  String get codingAgentAllow => 'अनुमति दें';

  @override
  String get codingAgentAllowed => 'अनुमति प्राप्त';

  @override
  String get codingAgentsAllowHelp =>
      'जिस एजेंट के आगे अनुमति दें लिखा है, वह अभी इस कंप्यूटर पर नहीं चला है। इसे एक बार अनुमति दें और बॉट इसे काम सौंप सकते हैं।';

  @override
  String get ownAgentsAdd => 'अपना खुद का जोड़ें';

  @override
  String get ownAgentYours => 'आपका';

  @override
  String get ownAgentNotFound => 'इस कंप्यूटर पर नहीं मिला';

  @override
  String get ownAgentsHelp =>
      'आपके अपने एजेंट केवल इस कंप्यूटर पर चलते हैं, उन चैट में जो आपकी ओर से काम करते हैं। वर्कस्पेस में कोई और इन्हें देख या बदल नहीं सकता।';

  @override
  String get ownAgentFormTitle => 'अपना एजेंट जोड़ें';

  @override
  String get ownAgentEditTitle => 'अपना एजेंट बदलें';

  @override
  String get ownAgentName => 'नाम';

  @override
  String get ownAgentBin => 'कमांड का नाम';

  @override
  String get ownAgentCommand => 'कमांड';

  @override
  String ownAgentCommandHelp(String task, String folder, String result_file) {
    return 'जहाँ काम जाना है वहाँ $task रखें; Casama उसे कोट करता है। इसमें हर कमांड, कमांड नाम से शुरू होता है। $folder का भी उपयोग किया जा सकता है, और जब एजेंट अपना जवाब फ़ाइल में लिखता है तब $result_file का उपयोग किया जा सकता है।';
  }

  @override
  String get ownAgentResult => 'जवाब पढ़ना';

  @override
  String get ownAgentResultTail => 'इसके आउटपुट का अंत';

  @override
  String get ownAgentResultJson => 'result फ़ील्ड वाली एक JSON पंक्ति';

  @override
  String get ownAgentResultStream => 'JSON पंक्तियों की स्ट्रीम';

  @override
  String get ownAgentResultField => 'एक JSON फ़ील्ड';

  @override
  String get ownAgentResultFile => 'फ़ाइल में लिखा गया';

  @override
  String get ownAgentResultFieldName => 'फ़ील्ड का नाम';

  @override
  String get ownAgentTimeLimit => 'समय सीमा (मिनट)';

  @override
  String get ownAgentTest => 'जाँचें';

  @override
  String get ownAgentTestHelp =>
      'जाँच इसे इस कंप्यूटर पर सिर्फ़ pong शब्द से जवाब देने के लिए कहती है और दिखाती है कि इसने क्या प्रिंट किया।';

  @override
  String ownAgentTestPassed(String reply) {
    return 'इसने जवाब दिया: $reply';
  }

  @override
  String ownAgentTestFailed(int code) {
    return 'इसने अपेक्षा के अनुसार जवाब नहीं दिया (निकास कोड $code)।';
  }

  @override
  String get ownAgentTestTimedOut => 'यह समय पर पूरा नहीं हुआ।';

  @override
  String ownAgentBadCommand(String task) {
    return 'एक नाम, एक कमांड नाम और $task के साथ एक कमांड भरें।';
  }

  @override
  String get board => 'बोर्ड';

  @override
  String get newTicket => 'नया टिकट';

  @override
  String get newTicketSubtitle =>
      'आपके किसी बॉट के लिए एक काम, जिसे बोर्ड पर ट्रैक किया जाता है।';

  @override
  String get allProjects => 'सभी प्रोजेक्ट';

  @override
  String get manageProjects => 'प्रोजेक्ट प्रबंधित करें';

  @override
  String get filterByProject => 'प्रोजेक्ट के अनुसार फ़िल्टर करें';

  @override
  String get moveTo => 'यहाँ ले जाएँ';

  @override
  String get noMatchingTickets => 'कोई मिलते-जुलते टिकट नहीं';

  @override
  String get noMatchingTicketsHelp => 'इन फ़िल्टर से कोई टिकट मेल नहीं खाता।';

  @override
  String get clearFilters => 'फ़िल्टर साफ़ करें';

  @override
  String get ticketTitle => 'शीर्षक';

  @override
  String get ticketDetails => 'विवरण';

  @override
  String get taskInReview => 'समीक्षा में';

  @override
  String get priority => 'प्राथमिकता';

  @override
  String get priorityUrgent => 'अति आवश्यक';

  @override
  String get priorityHigh => 'उच्च';

  @override
  String get priorityMedium => 'मध्यम';

  @override
  String get priorityLow => 'कम';

  @override
  String get priorityNone => 'कोई प्राथमिकता नहीं';

  @override
  String get filterAll => 'सभी';

  @override
  String get filterMine => 'मेरे';

  @override
  String get filterBots => 'बॉट';

  @override
  String get assignee => 'जिम्मेदार';

  @override
  String get unassigned => 'अनिर्दिष्ट';

  @override
  String get assignToMe => 'मैं';

  @override
  String get reviewRequired => 'समीक्षा ज़रूरी';

  @override
  String get reviewRequiredHelp =>
      'बॉट \'हो गया\' के बजाय \'समीक्षा में\' पर समाप्त करता है।';

  @override
  String get comments => 'टिप्पणियाँ';

  @override
  String get addComment => 'टिप्पणी जोड़ें';

  @override
  String get sendComment => 'भेजें';

  @override
  String get openThread => 'बॉट का थ्रेड खोलें';

  @override
  String get deleteTicket => 'टिकट हटाएँ';

  @override
  String get ticketResult => 'परिणाम';

  @override
  String get noCommentsYet =>
      'अभी कोई टिप्पणी नहीं है। बॉट या अपनी टीम के लिए नोट छोड़ें।';

  @override
  String get noTickets => 'अपने बॉट को करने के लिए कुछ दें';

  @override
  String get noTicketsHelp =>
      'कोई एक काम या पूरा लक्ष्य सौंपें। इसे आगे बढ़ते हुए यहीं से देखा जा सकता है।';

  @override
  String get tasksStartTicket => 'टिकट जोड़ें';

  @override
  String get tasksStartTicketHelp =>
      'एक काम। इसे किसी बॉट को सौंपें और यह शुरू हो जाता है।';

  @override
  String get tasksStartProject => 'प्रोजेक्ट शुरू करें';

  @override
  String get tasksStartProjectHelp =>
      'एक बड़ा लक्ष्य। बॉट इसे टिकट के रूप में प्लान करता है और आपकी मंज़ूरी का इंतज़ार करता है।';

  @override
  String get tasksExamples => 'या इनमें से किसी एक से शुरू करें';

  @override
  String get tasksExampleResearch =>
      'मेरे शीर्ष तीन प्रतिस्पर्धियों पर शोध करें';

  @override
  String get tasksExampleDraft => 'लॉन्च की घोषणा का ड्राफ़्ट बनाएँ';

  @override
  String get tasksExampleTidy => 'मेरी फ़ाइलें व्यवस्थित करें';

  @override
  String get ticketStatus => 'स्थिति';

  @override
  String get spaces => 'वर्कस्पेस';

  @override
  String get newWorkspace => 'नया वर्कस्पेस';

  @override
  String get newWorkspaceSubtitle =>
      'टीम के लिए एक अलग जगह, जिसके अपने बॉट, चैट और लोग हों।';

  @override
  String get joinWorkspaceHelp =>
      'किसी ने जो इनवाइट लिंक भेजा है, उसे पेस्ट करें।';

  @override
  String get inviteLinkField => 'इनवाइट लिंक';

  @override
  String get workspaceIcon => 'आइकन';

  @override
  String get workspaceColor => 'रंग';

  @override
  String get workspaceSettings => 'वर्कस्पेस सेटिंग्स';

  @override
  String get workspaceSettingsHelp => 'नाम, आइकन, रंग और इनवाइट लिंक';

  @override
  String get inviteLinks => 'इनवाइट लिंक';

  @override
  String get inviteLinksHelp =>
      'साइन इन करने के बाद लिंक वाला कोई भी व्यक्ति जुड़ सकता है, जब तक इसकी समय-सीमा समाप्त न हो, इसके उपयोग खत्म न हों या आप इसे रद्द न कर दें।';

  @override
  String get createInviteLink => 'लिंक बनाएँ';

  @override
  String get linkExpires => 'समाप्ति';

  @override
  String get linkNever => 'कभी नहीं';

  @override
  String linkDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$daysString दिनों में',
      one: '$daysString दिन में',
    );
    return '$_temp0';
  }

  @override
  String get linkMaxUses => 'उपयोग';

  @override
  String get linkUnlimited => 'असीमित';

  @override
  String linkUses(String uses) {
    return '$uses उपयोग हुए';
  }

  @override
  String get linkRevoked => 'रद्द किया गया';

  @override
  String get revokeLink => 'रद्द करें';

  @override
  String get linkCopied => 'इनवाइट लिंक कॉपी किया गया।';

  @override
  String get inviteRole => 'भूमिका';

  @override
  String get shareLinkLabel => 'साझा करें';

  @override
  String get botFolder => 'फ़ोल्डर';

  @override
  String get noFolder => 'कोई फ़ोल्डर नहीं';

  @override
  String get newFolder => 'नया फ़ोल्डर…';

  @override
  String get folderName => 'फ़ोल्डर का नाम';

  @override
  String get archiveBot => 'बॉट आर्काइव करें';

  @override
  String archiveBotTitle(String name) {
    return 'क्या $name आर्काइव करें?';
  }

  @override
  String get archiveBotBody =>
      'यह साइडबार से हट जाता है और चलना बंद कर देता है। इसकी चैट और इतिहास सुरक्षित रहते हैं, और इसे आर्काइव किए गए बॉट से वापस लाया जा सकता है।';

  @override
  String get archive => 'आर्काइव करें';

  @override
  String get archivedBots => 'आर्काइव किए गए बॉट';

  @override
  String get unarchive => 'वापस लाएँ';

  @override
  String botArchived(String name) {
    return '$name आर्काइव किया गया।';
  }

  @override
  String get deleteBot => 'बॉट हटाएँ';

  @override
  String deleteBotTitle(String name) {
    return 'क्या $name हटाएँ?';
  }

  @override
  String deleteBotBody(String name) {
    return '$name के साथ हर चैट हमेशा के लिए हट जाती है, उसके संदेशों, फ़ोटो और फ़ाइलों के साथ, और $name चलना बंद करके साइडबार से हट जाता है। ग्रुप चैट और उपयोग रिकॉर्ड बने रहते हैं। इसकी सेटिंग्स और मेमोरी आर्काइव किए गए बॉट में चली जाती हैं।';
  }

  @override
  String botDeleted(String name) {
    return '$name हटाया गया।';
  }

  @override
  String get settingsHistory => 'सेटिंग्स इतिहास';

  @override
  String get settingsHistoryHelp =>
      'इस बॉट की सेटिंग्स में हुआ हर बदलाव, और किसने किया';

  @override
  String get noHistory => 'अभी कोई बदलाव नहीं।';

  @override
  String get restoreSettings => 'ये सेटिंग्स रीस्टोर करें';

  @override
  String restoreSettingsBody(String fields) {
    return 'क्या $fields को इस बदलाव से पहले जैसी स्थिति में वापस रखें? वर्तमान सेटिंग्स इतिहास में बनी रहती हैं।';
  }

  @override
  String changedByBot(String name) {
    return '$name द्वारा बदला गया';
  }

  @override
  String get changedByPerson => 'किसी व्यक्ति द्वारा बदला गया';

  @override
  String get changedBySystem => 'Casama द्वारा बदला गया';

  @override
  String get fieldName => 'नाम';

  @override
  String get fieldInstructions => 'निर्देश';

  @override
  String get fieldModel => 'मॉडल';

  @override
  String get fieldAutonomy => 'आज़ादी';

  @override
  String get fieldBudget => 'बजट';

  @override
  String get fieldComputer => 'कंप्यूटर';

  @override
  String get fieldArchived => 'आर्काइव्ड';

  @override
  String secretRequestTitle(String bot, String service) {
    return '$bot को $service कुंजी की ज़रूरत है';
  }

  @override
  String secretRequestHosts(String hosts) {
    return 'केवल $hosts के लिए';
  }

  @override
  String get secretRequestHelp =>
      'सीधे वॉल्ट में जाता है। बॉट इसे कभी नहीं देखता।';

  @override
  String secretSaved(String name) {
    return '$name सहेजा गया';
  }

  @override
  String get secretDeclined => 'अस्वीकार किया गया';

  @override
  String secretWhat(String service) {
    return '$service कुंजी';
  }

  @override
  String totpWhat(String service) {
    return '$service साइन-इन कोड';
  }

  @override
  String takeoverHandedBackLine(String what) {
    return 'कंट्रोल वापस दिया गया: $what';
  }

  @override
  String takeoverLoginSharedLine(String host) {
    return '$host के लिए आपका लॉगिन साझा किया गया';
  }

  @override
  String get shareLogin => 'लॉगिन साझा करें';

  @override
  String get shareLoginUsername => 'ईमेल या उपयोगकर्ता नाम';

  @override
  String get shareLoginPassword => 'पासवर्ड';

  @override
  String get shareLoginRemember => 'अगली बार के लिए याद रखें';

  @override
  String shareLoginHelp(String host, String bot) {
    return 'केवल $host पर उपयोग किया जाता है। $bot कभी आपका पासवर्ड नहीं देखता।';
  }

  @override
  String get shareLoginSave => 'सहेजें और साइन इन करें';

  @override
  String loginRequestTitle(String bot, String host) {
    return '$host में साइन इन करने के लिए $bot को आपकी ज़रूरत है';
  }

  @override
  String get signInOnPage => 'पेज पर साइन इन करें';

  @override
  String loginOnPageLine(String host) {
    return 'पेज पर $host में साइन इन हो रहा है';
  }

  @override
  String get loginOnPageHelp =>
      'पेज पर साइन इन करें, फिर कंट्रोल वापस दें पर टैप करें।';

  @override
  String get back => 'वापस';

  @override
  String deviceAccessNotShared(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'साझा नहीं किया गया: आपका कैलेंडर',
      'reminders': 'साझा नहीं किया गया: आपके रिमाइंडर',
      'contacts': 'साझा नहीं किया गया: आपके संपर्क',
      'places': 'साझा नहीं किया गया: आपकी जगहें',
      'photos': 'साझा नहीं किया गया: आपकी फ़ोटो',
      'health': 'साझा नहीं किया गया: आपका स्वास्थ्य डेटा',
      'notifications': 'साझा नहीं किया गया: आपकी सूचनाएँ',
      'activity': 'साझा नहीं किया गया: आपकी कंप्यूटर गतिविधि',
      'browserTab': 'साझा नहीं किया गया: आपका वर्तमान ब्राउज़र टैब',
      'browserHistory': 'साझा नहीं किया गया: आपका ब्राउज़र इतिहास और बुकमार्क',
      'alarm': 'साझा नहीं किया गया: आपके अलार्म',
      'home': 'साझा नहीं किया गया: आपकी Home एक्सेसरीज़',
      'other': 'साझा नहीं किया गया: आपके डिवाइस का डेटा',
    });
    return '$_temp0';
  }

  @override
  String get decline => 'अस्वीकार करें';

  @override
  String get signInCode => 'साइन-इन कोड';

  @override
  String get secretKindValue => 'कुंजी या पासवर्ड';

  @override
  String get totpSeedLabel =>
      'सेटअप कुंजी, otpauth:// लिंक, या अभी दिख रहा कोड';

  @override
  String get totpSeedHelp =>
      'साइट के दो-चरणीय सेटअप से मिली सेटअप कुंजी बॉट को आगे के हर कोड बनाने देती है (वह कभी कुंजी नहीं देखता)। या अभी दिख रहा कोड टाइप करें: यह सीधे बॉट के पास जाता है।';

  @override
  String get scanQrCode => 'QR कोड स्कैन करें';

  @override
  String totpRequestTitle(String bot, String service) {
    return '$bot को $service साइन-इन कोड की ज़रूरत है';
  }

  @override
  String get search => 'खोजें';

  @override
  String get searchHint => 'चैट, मेमोरी, स्किल्स, टिकट और फ़ाइलें खोजें';

  @override
  String get searchEmptyPrompt => 'कम से कम 2 अक्षर टाइप करें।';

  @override
  String searchNoResults(String query) {
    return '“$query” के लिए कुछ नहीं मिला।';
  }

  @override
  String get searchMessages => 'संदेश';

  @override
  String get searchChats => 'चैट';

  @override
  String get searchTickets => 'टिकट';

  @override
  String get searchFiles => 'फ़ाइलें';

  @override
  String get searchFilesAsleep =>
      'स्लीप मोड वाले कंप्यूटरों की फ़ाइलें खोजी नहीं जातीं। फ़ाइलें शामिल करने के लिए कंप्यूटर शुरू करें।';

  @override
  String get searchSearching => 'खोजा जा रहा है…';

  @override
  String get searchJumpHint => 'खोजें या सीधे जाएँ…';

  @override
  String get searchRecent => 'हालिया';

  @override
  String get searchClearRecent => 'साफ़ करें';

  @override
  String get searchRemoveRecent => 'हाल की खोजों से हटाएँ';

  @override
  String get searchJumpBackIn => 'यहीं से फिर शुरू करें';

  @override
  String get searchNeedsYou => 'आपकी ज़रूरत है';

  @override
  String searchWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n चीज़ें आपका इंतज़ार कर रही हैं',
      one: '$n चीज़ें आपका इंतज़ार कर रही हैं',
      zero: 'कोई चीज़ आपका इंतज़ार नहीं कर रही',
    );
    return '$_temp0';
  }

  @override
  String get searchGoTo => 'यहाँ जाएँ';

  @override
  String get searchTopHits => 'शीर्ष परिणाम';

  @override
  String get searchScopeAll => 'सभी';

  @override
  String get searchMemories => 'मेमोरी';

  @override
  String get searchKeepTyping =>
      'संदेश, मेमोरी और फ़ाइलें खोजने के लिए टाइप करते रहें।';

  @override
  String searchAskBot(String bot, String query) {
    return '“$query” के बारे में $bot से पूछें';
  }

  @override
  String get searchAskBotHelp => 'इस सवाल से नई चैट शुरू होती है';

  @override
  String get searchKeysHint =>
      '↑ ↓ आगे-पीछे जाने के लिए   ↵ खोलने के लिए   esc बंद करने के लिए';

  @override
  String get searchClear => 'खोज साफ़ करें';

  @override
  String get installFor => 'इसके लिए इंस्टॉल करें';

  @override
  String get wholeWorkspace => 'पूरा वर्कस्पेस';

  @override
  String get skillCatalog => 'स्किल कैटलॉग';

  @override
  String get searchSkills => 'स्किल्स खोजें';

  @override
  String get all => 'सभी';

  @override
  String skillFiles(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString फ़ाइलें',
      one: '$countString फ़ाइलें',
      zero: 'कोई फ़ाइल नहीं',
    );
    return '$_temp0';
  }

  @override
  String get install => 'इंस्टॉल करें';

  @override
  String skillInstalled(String name) {
    return '$name इंस्टॉल किया गया।';
  }

  @override
  String get noResults => 'कोई नतीजा नहीं।';

  @override
  String get importFromGitHub => 'GitHub से आयात करें';

  @override
  String get importFromGitHubHelp =>
      'SKILL.md वाले फ़ोल्डर का लिंक पेस्ट करें। कुछ भी इंस्टॉल होने से पहले हर फ़ाइल दिखेगी। निजी रिपॉज़िटरी api.github.com के लिए अनुमत GITHUB_TOKEN सीक्रेट का उपयोग करती हैं।';

  @override
  String get preview => 'पूर्वावलोकन';

  @override
  String get skillScriptsNote =>
      'स्किल की स्क्रिप्ट केवल बॉट के कंप्यूटर पर चलती हैं, सर्वर पर कभी नहीं।';

  @override
  String get binaryFile => '(बाइनरी फ़ाइल)';

  @override
  String skillUpdate(String name) {
    return '$name अपडेट करें';
  }

  @override
  String get checkingForUpdates => 'अपडेट जाँचे जा रहे हैं…';

  @override
  String get skillUpToDate => 'पहले से अप टू डेट है।';

  @override
  String get update => 'अपडेट करें';

  @override
  String get filesAdded => 'जोड़ा गया';

  @override
  String get filesChanged => 'बदला गया';

  @override
  String get filesRemoved => 'हटाया गया';

  @override
  String get fromCatalog => 'कैटलॉग से';

  @override
  String get savedByBot => 'बॉट द्वारा सहेजा गया';

  @override
  String get checkForUpdates => 'अपडेट जाँचें';

  @override
  String get attachSkill => 'स्किल जोड़ें';

  @override
  String get rerunSetup => 'सेटअप फिर से चलाएँ';

  @override
  String get rerunSetupHelp =>
      'सेटअप के सवालों का जवाब फिर से दें और नए प्रस्ताव की समीक्षा करें';

  @override
  String get trace => 'ट्रेस';

  @override
  String get openTrace => 'ट्रेस खोलें';

  @override
  String get editMessage => 'संपादित करें';

  @override
  String get editMessageHelp =>
      'भेजने पर बातचीत यहाँ से फिर से चलती है। मूल संस्करण बना रहता है; तीरों से बदलें।';

  @override
  String get previousVersion => 'पिछला संस्करण';

  @override
  String get nextVersion => 'अगला संस्करण';

  @override
  String get quietHours => 'शांत समय';

  @override
  String get quietHoursHelp =>
      'शांत समय समाप्त होने तक सूचनाएँ प्रतीक्षा करती हैं; आपका इनबॉक्स फिर भी भरता है। जिस चैट में आप हैं उसकी मंज़ूरियाँ फिर भी आती हैं।';

  @override
  String quietHoursRange(String start, String end) {
    return '$start से $end तक';
  }

  @override
  String get off => 'बंद';

  @override
  String get botNotifications => 'इस बॉट से सूचनाएँ';

  @override
  String get botNotificationsHelp =>
      'क्या यह बॉट आपके शांत समय का पालन करता है';

  @override
  String get botMayCall => 'मुझे कॉल कर सकता है';

  @override
  String get botMayCallHelp =>
      'जब कुछ कॉल करने लायक हो तब यह बॉट आपको फ़ोन कर सकता है। बंद: इसके बजाय यह सूचना भेजता है।';

  @override
  String get quietDefault => 'मेरे शांत समय का पालन करें';

  @override
  String get quietAlways => 'मुझे हमेशा सूचित करें';

  @override
  String get quietCustom => 'इसका अपना शांत समय';

  @override
  String get from => 'शुरू';

  @override
  String get until => 'समाप्ति';

  @override
  String get shareAsTemplate => 'टेम्प्लेट के रूप में साझा करें';

  @override
  String get shareAsTemplateRow =>
      'इसके निर्देशों, स्किल्स और रूटीन वाली फ़ाइल या लिंक';

  @override
  String get shareAsTemplateHelp =>
      'इसमें निर्देश, स्किल्स, रूटीन और वे सेवाएँ शामिल हैं जिनका यह उपयोग करता है। कुंजियाँ या सीक्रेट कभी नहीं।';

  @override
  String get copyLink => 'लिंक कॉपी करें';

  @override
  String get includeMemories => 'मेमोरी शामिल करें';

  @override
  String get includeMemoriesHelp =>
      'इसने आपके बारे में जो कुछ सीखा है। सावधानी से साझा करें।';

  @override
  String get saveAsFile => 'फ़ाइल के रूप में सहेजें';

  @override
  String get notABotTemplate => 'यह फ़ाइल Casama बॉट टेम्प्लेट नहीं है।';

  @override
  String get importBot => 'बॉट आयात करें';

  @override
  String botImported(String name) {
    return '$name तैयार है।';
  }

  @override
  String botImportedConnect(String name, String services) {
    return '$name तैयार है। इंटीग्रेशन में $services कनेक्ट करें ताकि वह उनका उपयोग कर सके।';
  }

  @override
  String get whatComesWithIt => 'इसके साथ क्या आता है';

  @override
  String get connectAfterImport => 'आयात के बाद कनेक्ट करें';

  @override
  String get importRoutines => 'इसके रूटीन शेड्यूल करें';

  @override
  String importMemories(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इसकी $countString मेमोरी रखें',
      one: 'इसकी $countString मेमोरी रखें',
      zero: 'कोई मेमोरी नहीं रखें',
    );
    return '$_temp0';
  }

  @override
  String get startingRoutine => 'रूटीन शुरू हो रहा है…';

  @override
  String get offlineSaved => 'ऑफ़लाइन। सहेजे गए संदेश दिख रहे हैं।';

  @override
  String get loadEarlierMessages => 'पहले के संदेश';

  @override
  String get chatLoadFailedTitle => 'यह चैट लोड नहीं हुई';

  @override
  String get chatLoadFailedBody => 'अपना कनेक्शन जाँचें, फिर से कोशिश करें।';

  @override
  String get projects => 'प्रोजेक्ट';

  @override
  String get newProject => 'नया प्रोजेक्ट';

  @override
  String get noProjects => 'अभी कोई प्रोजेक्ट नहीं है';

  @override
  String get projectsHelp =>
      'एक प्रोजेक्ट में एक काम से जुड़ी हर चीज़ साथ रहती है: उसकी चैट, प्लान, टू-डू, फ़ाइलें और उसके लिए बनाई गई हर चीज़। किसी बॉट के साथ इस पर काम करें, या बॉट को खुद प्लान बनाकर इस पर काम करने दें।';

  @override
  String get newProjectHelp =>
      'एक काम से जुड़ी हर चीज़ साथ रखता है: उसकी चैट, प्लान, टू-डू, फ़ाइलें और उसके लिए बनाई गई हर चीज़।';

  @override
  String get startPlanning => 'प्लान बनाना शुरू करें';

  @override
  String get projectTitle => 'शीर्षक';

  @override
  String get projectGoal => 'लक्ष्य';

  @override
  String get projectDoneWhen => 'कब पूरा मानें';

  @override
  String get projectLead => 'लीड बॉट';

  @override
  String get projectBudget => 'बजट';

  @override
  String get projectGoalHint =>
      'अंत में क्या तैयार होना चाहिए? मेरे डोमेन पर एक लाइव लैंडिंग पेज…';

  @override
  String get projectDoneHint =>
      'वैकल्पिक। आपको कैसे पता चलेगा कि यह पूरा हो गया है';

  @override
  String get projectBudgetHint => 'वैकल्पिक। यह खर्च होने पर काम रुक जाता है';

  @override
  String get projectThread => 'प्रोजेक्ट चैट';

  @override
  String get approvePlan => 'प्लान मंज़ूर करें';

  @override
  String get pause => 'रोकें';

  @override
  String get resume => 'फिर से शुरू करें';

  @override
  String get milestones => 'माइलस्टोन';

  @override
  String get needsSignoff => 'आपकी मंज़ूरी चाहिए';

  @override
  String get signOff => 'मंज़ूर करें';

  @override
  String get projectPlan => 'प्लान';

  @override
  String get tickets => 'टिकट';

  @override
  String get projectTimeline => 'टाइमलाइन';

  @override
  String get projectPlanning => 'प्लान बन रहा है';

  @override
  String get projectActive => 'सक्रिय';

  @override
  String get projectPaused => 'रुका हुआ';

  @override
  String get projectBlocked => 'अवरुद्ध';

  @override
  String get projectDone => 'हो गया';

  @override
  String get projectCancelled => 'रद्द';

  @override
  String get projectName => 'नाम';

  @override
  String get projectNameHint => 'Space Dodger, Spring न्यूज़लेटर…';

  @override
  String get createProject => 'प्रोजेक्ट बनाएँ';

  @override
  String projectWorksAlone(String bot) {
    return '$bot को इस पर खुद से काम करने दें';
  }

  @override
  String get projectWorksAloneHelp =>
      'यह आपके मंज़ूर करने के लिए एक प्लान तैयार करता है, फिर लक्ष्य पूरा होने तक सत्रों में काम करता है। आपके मंज़ूर करने से पहले कुछ शुरू नहीं होता।';

  @override
  String get projectWorksAloneOn =>
      'लक्ष्य पूरा होने तक सत्रों में काम करता है।';

  @override
  String get projectWorksAloneOff =>
      'इसकी चैट में इस पर साथ मिलकर काम किया जाता है।';

  @override
  String get projectMade => 'इस प्रोजेक्ट में बनाया गया';

  @override
  String projectMadeEmpty(String bot) {
    return 'अभी कुछ नहीं। इस प्रोजेक्ट की चैट में $bot जो बनाता है वह यहाँ दिखता है।';
  }

  @override
  String get projectSeeAll => 'सभी देखें';

  @override
  String get projectTodos => 'टू-डू';

  @override
  String get projectFiles => 'फ़ाइलें';

  @override
  String projectFilesHelp(String folder, String bot) {
    return '$bot के कंप्यूटर पर $folder';
  }

  @override
  String get projectMarkDone => 'पूरा हुआ चिह्नित करें';

  @override
  String get projectReopen => 'फिर से खोलें';

  @override
  String get projectCover => 'कवर';

  @override
  String get projectCoverNone => 'कोई नहीं';

  @override
  String projectCoverName(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'sailboat': 'पाल नाव',
      'mountain': 'पहाड़',
      'seedling': 'नन्हा पौधा',
      'compass': 'कंपास',
      'lantern': 'लालटेन',
      'telescope': 'दूरबीन',
      'map': 'नक्शा',
      'chess': 'शतरंज',
      'other': '$name',
    });
    return '$_temp0';
  }

  @override
  String projectThings(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString चीज़ें',
      one: '$countString चीज़ें',
      zero: 'अभी कुछ नहीं',
    );
    return '$_temp0';
  }

  @override
  String get creationProjectLabel => 'प्रोजेक्ट';

  @override
  String get creationMoveToProject => 'प्रोजेक्ट में ले जाएँ';

  @override
  String get creationNoProject => 'कोई प्रोजेक्ट नहीं';

  @override
  String get makeProject => 'इसे प्रोजेक्ट बनाएँ';

  @override
  String get makeProjectTitle => 'इस विषय को प्रोजेक्ट बनाएँ';

  @override
  String makeProjectHelp(String bot) {
    return 'इस विषय में $bot ने जो बनाया है वह इस प्रोजेक्ट में रखा जाता है, और आगे भी वह यहाँ जो बनाएगा वह इसी में जुड़ेगा।';
  }

  @override
  String get openProject => 'प्रोजेक्ट खोलें';

  @override
  String get theBot => 'बॉट';

  @override
  String get forYou => 'आपके लिए';

  @override
  String get inboxNeedsYou => 'आपकी ज़रूरत है';

  @override
  String inboxNeedsYouCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'आपकी ज़रूरत है ($nString)';
  }

  @override
  String get inboxBriefs => 'सारांश';

  @override
  String get inboxUpdates => 'अपडेट';

  @override
  String get inboxEmptyHelp =>
      'आपके बॉट के अनुरोध, सुबह का सारांश, सूचनाएँ और नए पेज यहाँ दिखते हैं।';

  @override
  String get inboxNeedsYouEmpty => 'अभी किसी चीज़ में आपकी ज़रूरत नहीं है';

  @override
  String get inboxNeedsYouEmptyHelp =>
      'जब किसी बॉट को कोई फ़ैसला चाहिए हो, आपकी मदद की ज़रूरत हो या उसके पास कोई आइडिया हो, तो वह यहाँ दिखता है।';

  @override
  String get noBriefs => 'अभी कोई सुबह का सारांश नहीं है';

  @override
  String botPublishedPage(String bot, String title) {
    return '$bot ने $title पब्लिश किया';
  }

  @override
  String get forYouEmpty => 'अभी आपके लिए कुछ नहीं है';

  @override
  String get forYouEmptyHelp =>
      'सुबह के सारांश और दिन भर के सुझावों के लिए बॉट की सेटिंग्स में फ़ॉलो-अप चालू करें।';

  @override
  String morningBriefFrom(String name) {
    return '$name की ओर से सुबह का सारांश';
  }

  @override
  String get suggestions => 'सुझाव';

  @override
  String suggestedBy(String name) {
    return '$name का सुझाव';
  }

  @override
  String get dismissSuggestion => 'क्या यह सुझाव हटाएँ?';

  @override
  String dismissSuggestionHelp(String bot) {
    return 'चुनें कि $bot इसे फिर से सामने ला सकता है या नहीं।';
  }

  @override
  String get justThisOnce => 'सिर्फ़ इस बार';

  @override
  String justThisOnceHelp(String bot) {
    return 'अभी के लिए इसे छिपाएँ। अगर बाद में यह फिर ज़रूरी हो, तो $bot इसका सुझाव दे सकता है।';
  }

  @override
  String get dontSuggestAgain => 'फिर से सुझाव न दें';

  @override
  String dontSuggestAgainHelp(String bot) {
    return 'हमेशा के लिए हटा दिया गया। $bot याद रखेगा कि आप यह नहीं चाहते।';
  }

  @override
  String wontSuggestAgain(String bot) {
    return 'ठीक है। $bot वह फिर से नहीं सुझाएगा।';
  }

  @override
  String get doIt => 'यह करें';

  @override
  String get checkins => 'फ़ॉलो-अप';

  @override
  String get checkinsHelp =>
      'सुबह का सारांश और हर कुछ घंटों में उन चीज़ों की जाँच जिनमें आपकी ज़रूरत हो। डिफ़ॉल्ट रूप से बंद रहता है।';

  @override
  String get briefTime => 'सुबह का सारांश इस समय पर';

  @override
  String get scanEvery => 'हर इतनी देर में देखें';

  @override
  String hours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString घंटे',
      one: '$countString घंटे',
      zero: '0 घंटे',
    );
    return '$_temp0';
  }

  @override
  String get dailyCap => 'दैनिक सीमा';

  @override
  String get on => 'चालू';

  @override
  String get actionRules => 'कार्रवाई नियम';

  @override
  String get actionRulesRow => 'बिना पूछे वह क्या कर सकता है';

  @override
  String get actionRulesHelp =>
      'नियम हर कार्रवाई के लिए तय करते हैं: अनुमति दें, सीमा के भीतर अनुमति दें, पहले पूछें, या आपको पूरा करने के लिए सौंपें। सबसे सटीक नियम लागू होता है; नियम न होने पर बॉट की आज़ादी तय करती है। बॉट अपने खुद के नियम नहीं बदल सकते।';

  @override
  String get addRule => 'नियम जोड़ें';

  @override
  String get addRuleHelp =>
      'चुनें कि बॉट क्या कर रहा है और उसे इसे कैसे संभालना चाहिए।';

  @override
  String get noRules =>
      'अभी कोई नियम नहीं है। बॉट की आज़ादी का स्तर तय करता है।';

  @override
  String get otherTools => 'विशिष्ट टूल';

  @override
  String get workspaceRule => 'वर्कस्पेस नियम';

  @override
  String get catSend => 'संदेश भेजना';

  @override
  String get catPay => 'भुगतान';

  @override
  String get catDelete => 'हटाना';

  @override
  String get catPublish => 'प्रकाशित करना';

  @override
  String get catShare => 'साझा करना और इनवाइट';

  @override
  String get catSignIn => 'साइन इन करना';

  @override
  String get whenTheBot => 'जब बॉट यह कर रहा हो';

  @override
  String get itShould => 'तब बॉट यह करे';

  @override
  String get ruleAllow => 'आगे बढ़े';

  @override
  String get ruleAllowLimits => 'सीमा के भीतर आगे बढ़े';

  @override
  String get ruleAsk => 'पहले मुझसे पूछे';

  @override
  String get ruleHandOff => 'पूरा करने के लिए मुझे सौंपे';

  @override
  String get ruleDomains => 'केवल इन डोमेन पर (कॉमा से अलग)';

  @override
  String get ruleMaxAmount => 'इस राशि तक';

  @override
  String get ruleForWorkspace => 'वर्कस्पेस के हर बॉट के लिए';

  @override
  String get watchers => 'निगरानी';

  @override
  String get watchersRow => 'वह किस पर नज़र रख रहा है';

  @override
  String get noWatchers => 'किसी चीज़ पर निगरानी नहीं';

  @override
  String get watchersHelp =>
      'बॉट से कहें \"जब … हो तो मुझे बताना\" और वह किसी पेज, जवाब, नतीजे या समय पर निगरानी रखता है। जब तक कुछ बदलता नहीं, जाँच में कुछ खर्च नहीं होता।';

  @override
  String get watcherActive => 'निगरानी जारी है';

  @override
  String get watcherPaused => 'रुका हुआ';

  @override
  String get watcherDone => 'हो गया';

  @override
  String get watcherExpired => 'समय-सीमा समाप्त';

  @override
  String firedTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बार चला',
      one: '$countString बार चला',
      zero: 'अभी तक नहीं चला',
    );
    return '$_temp0';
  }

  @override
  String get connectAiApp => 'AI ऐप कनेक्ट करें';

  @override
  String connectAiAppAsk(String app) {
    return '$app Casama का उपयोग करना चाहता है';
  }

  @override
  String get connectAiAppHelpShort =>
      'यह आपके चुने हुए वर्कस्पेस में आपके रूप में आपके बॉट की सूची देख सकता है, उनसे काम करने को कह सकता है और नतीजे पढ़ सकता है। आपके बॉट की मंज़ूरियाँ और नियम फिर भी लागू रहते हैं।';

  @override
  String get connectAiAppSendsTo => 'अनुमति देने के बाद, आप वापस जाएँगे';

  @override
  String get connectAiAppUnknown =>
      'Casama इस पते को नहीं पहचानता। कोई भी किसी ऐप को कोई भी नाम दे सकता है, इसलिए अनुमति तभी दें जब आपने यह कनेक्शन खुद शुरू किया हो और आपको इस साइट पर भरोसा हो।';

  @override
  String get connectAiAppDone => 'हो गया। अब AI ऐप पर वापस जाया जा सकता है।';

  @override
  String get refuse => 'मना करें';

  @override
  String get allow => 'अनुमति दें';

  @override
  String get connectAiApps => 'AI ऐप्स कनेक्ट करें';

  @override
  String get connectAiAppsHelp =>
      'जो ऐप्स MCP का समर्थन करते हैं वे इस पते से कनेक्ट करके साइन इन करते हैं, या API कुंजी का उपयोग करते हैं। वे उसी व्यक्ति के रूप में काम करते हैं जिसने उन्हें कनेक्ट किया है।';

  @override
  String get connectedAiApps => 'कनेक्ट किए गए AI ऐप्स';

  @override
  String get connectedAiAppsHelp =>
      'वे ऐप्स जिन्हें आपने साइन इन करके कनेक्ट किया है। किसी एक को डिस्कनेक्ट करें और इस वर्कस्पेस तक उसका एक्सेस तुरंत बंद हो जाता है।';

  @override
  String get connectedAiAppsAdminHelp =>
      'वे ऐप्स जिन्हें इस वर्कस्पेस के लोगों ने साइन इन करके कनेक्ट किया है। किसी एक को डिस्कनेक्ट करें और उसका एक्सेस तुरंत बंद हो जाता है।';

  @override
  String get noConnectedAiApps => 'अभी कोई AI ऐप कनेक्ट नहीं है।';

  @override
  String mcpConnectionUsed(String when) {
    return 'अंतिम उपयोग: $when';
  }

  @override
  String mcpConnectionConnected(String when) {
    return 'कनेक्ट किया गया: $when';
  }

  @override
  String mcpConnectionBy(String person, String when) {
    return '$person · $when';
  }

  @override
  String get disconnectAiAppBody =>
      'यह इस वर्कस्पेस में तुरंत काम करना बंद कर देता है। इसे फिर से उपयोग करने के लिए ऐप से दोबारा कनेक्ट करें।';

  @override
  String get mcpApprovals => 'AI ऐप्स से मंज़ूरियाँ लेने की अनुमति दें';

  @override
  String get mcpApprovalsHelp =>
      'जुड़े हुए ऐप्स आपके बॉट की कार्रवाइयों को मंज़ूर कर सकते हैं।';

  @override
  String get newApiKey => 'नई API कुंजी';

  @override
  String get apiKeyName => 'नाम';

  @override
  String get newGroupChat => 'नई ग्रुप चैट';

  @override
  String groupFromMentionTitle(String names) {
    return 'क्या $names के साथ ग्रुप चैट शुरू करें?';
  }

  @override
  String groupFromMentionBody(String bot, String names) {
    return 'यह चैट सिर्फ़ $bot के साथ है, इसलिए $names इसे यहाँ नहीं पढ़ेंगे। ग्रुप चैट में आप, $bot और $names होते हैं, और यह संदेश वहाँ जाता है।';
  }

  @override
  String get groupFromMentionStart => 'ग्रुप चैट शुरू करें';

  @override
  String get groupFromMentionSendHere => 'यहाँ भेजें';

  @override
  String get groupChats => 'ग्रुप चैट';

  @override
  String groupWhoAnswers(String names) {
    return '$names जवाब देंगे';
  }

  @override
  String get groupEveryoneAnswers => 'हर कोई जवाब देगा';

  @override
  String get groupMentionHint =>
      'किसी बॉट को @mention करें, या @everyone लिखें';

  @override
  String routineRan(String name) {
    return 'रूटीन “$name” चला';
  }

  @override
  String groupBotCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बॉट',
      one: '$countString बॉट',
      zero: '0 बॉट',
    );
    return '$_temp0';
  }

  @override
  String botWaitingCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString चीज़ें आपका इंतज़ार कर रही हैं',
      one: '$countString चीज़ें आपका इंतज़ार कर रही हैं',
      zero: 'कोई चीज़ इंतज़ार नहीं कर रही',
    );
    return '$_temp0';
  }

  @override
  String get newGroupChatHelp =>
      '2 से 10 बॉट को एक चैट में लाएँ। @Name किसी एक बॉट से पूछता है; @everyone लीड से काम की योजना बनाने और उसे बाँटने को कहता है।';

  @override
  String get groupCreate => 'ग्रुप चैट बनाएँ';

  @override
  String get groupCrewEmpty => 'ग्रुप बनाने के लिए नीचे से बॉट चुनें।';

  @override
  String get groupLeadShort => 'लीड';

  @override
  String get groupMakeLead => 'लीड बनाएँ';

  @override
  String groupRemoveBot(String name) {
    return '$name को हटाएँ';
  }

  @override
  String groupPickMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और बॉट चुनें',
      one: '$count और बॉट चुनें',
      zero: 'कोई और बॉट नहीं चुनना',
    );
    return '$_temp0';
  }

  @override
  String get groupFull =>
      '10 बॉट पूरे हो गए, ग्रुप में अधिकतम इतने ही हो सकते हैं।';

  @override
  String get groupLeadHint =>
      '@everyone लिखने पर लीड काम की योजना बनाता है। किसी दूसरे बॉट को लीड बनाने के लिए ऊपर उस पर टैप करें।';

  @override
  String groupLeadIs(String name) {
    return '$name लीड करता है: @everyone लिखने पर यह काम की योजना बनाता है। किसी दूसरे बॉट को लीड बनाने के लिए ऊपर उस पर टैप करें।';
  }

  @override
  String groupPickOneMoreLead(String name) {
    return '1 और बॉट चुनें। $name लीड करता है; किसी दूसरे बॉट को लीड बनाने के लिए ऊपर उस पर टैप करें।';
  }

  @override
  String get groupNeedTwoBots =>
      'ग्रुप चैट के लिए कम से कम दो बॉट ज़रूरी हैं। पहले एक और बॉट बनाएँ।';

  @override
  String get groupSearchBots => 'बॉट खोजें';

  @override
  String get groupNoMatch => 'उस नाम से कोई बॉट मेल नहीं खाता।';

  @override
  String get groupTitle => 'नाम (वैकल्पिक)';

  @override
  String get groupPickBots => 'बॉट';

  @override
  String get groupLead => 'ग्रुप को लीड करता है';

  @override
  String get mentionEveryone => 'everyone';

  @override
  String get pages => 'पेज';

  @override
  String get pagesRow => 'इसने जो रिपोर्ट और डैशबोर्ड पब्लिश किए';

  @override
  String get noPages => 'अभी कोई पेज नहीं है';

  @override
  String get pagesHelp =>
      'किसी बॉट से रिपोर्ट, डैशबोर्ड या ट्रैकर माँगें और वह उसे पेज के रूप में पब्लिश कर सकता है। पेज आपके ब्राउज़र में खुलते हैं और जब तक आप उन्हें साझा न करें, निजी रहते हैं।';

  @override
  String get pagePrivate => 'केवल मैं';

  @override
  String get pageWorkspace => 'वर्कस्पेस';

  @override
  String get pagePublic => 'लिंक वाला कोई भी व्यक्ति';

  @override
  String get pageRefreshes => 'शेड्यूल पर रीफ़्रेश होता है';

  @override
  String get pageCardOpen => 'पेज · खोलने के लिए टैप करें';

  @override
  String get exportPdf => 'PDF निर्यात करें';

  @override
  String get pageMakePublicTitle => 'क्या यह पेज सार्वजनिक करें?';

  @override
  String get pageMakePublicBody =>
      'लिंक वाला कोई भी व्यक्ति इसे खोल सकता है, जिसमें इस पर मौजूद डेटा भी शामिल है। इसे कभी भी वापस निजी किया जा सकता है; तब लिंक काम करना बंद कर देगा।';

  @override
  String get pageMakePublic => 'सार्वजनिक करें';

  @override
  String get pagePublicLinkTitle => 'सार्वजनिक लिंक';

  @override
  String get pagePublicLinkBody =>
      'कॉपी किया गया। यह सर्च इंजन में सूचीबद्ध नहीं है।';

  @override
  String deletePageTitle(String title) {
    return 'क्या “$title” हटाएँ?';
  }

  @override
  String get openPages => 'पेज में खोलें';

  @override
  String get discard => 'रद्द करें';

  @override
  String get discardChangesTitle => 'क्या बदलाव छोड़ दें?';

  @override
  String get discardChangesBody => 'आपके संपादन सहेजे नहीं गए हैं।';

  @override
  String get keepEditing => 'संपादन जारी रखें';

  @override
  String get teachTask => 'काम सिखाएँ';

  @override
  String get teachWhichBot => 'किस बॉट को यह सीखना चाहिए?';

  @override
  String get teachRecording => 'रिकॉर्डिंग जारी है';

  @override
  String get teachRecordingPaused => 'रिकॉर्डिंग रुकी';

  @override
  String get teachRecordingHelp =>
      'काम ठीक वैसे ही करें जैसे आमतौर पर किया जाता है। स्क्रीन पर जो भी है उसके साथ हर चरण सहेजा जाता है; पासवर्ड फ़ील्ड कभी सहेजे नहीं जाते।';

  @override
  String get teachStop => 'रोकें';

  @override
  String get teachMarkSecret => 'सीक्रेट के रूप में चिह्नित करें';

  @override
  String get teachMarkSecretHelp =>
      'आपने अभी जो टाइप किया है वह रिकॉर्डिंग से हटा दिया जाता है और एक ऐसा सीक्रेट इनपुट बन जाता है जिसे बॉट माँगता है।';

  @override
  String get teachDraftTitle => 'नया स्किल';

  @override
  String get teachDrafting => 'आपकी रिकॉर्डिंग से एक स्किल लिखा जा रहा है…';

  @override
  String teachSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString चरण',
      one: '$countString चरण',
      zero: '0 चरण',
    );
    return '$_temp0';
  }

  @override
  String teachRecordedSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString चरण',
      one: '$countString चरण',
      zero: '0 चरण',
    );
    return 'आपने जो दिखाया ($_temp0)';
  }

  @override
  String get teachReviewHelp =>
      'चरण, इनपुट और सफलता की जाँच देखें, फिर सहेजें। इसे तुरंत आज़माया जा सकता है।';

  @override
  String get teachDraftFailed =>
      'बॉट ड्राफ़्ट नहीं लिख सका। नीचे दी गई रिकॉर्डिंग से चरण खुद लिखें, या इसे हटा दें।';

  @override
  String get teachAlreadySaved => 'यह स्किल सहेजा गया है';

  @override
  String get teachSaveAndTry => 'सहेजें और आज़माएँ';

  @override
  String teachSaved(String name) {
    return '$name सहेजा गया';
  }

  @override
  String get teachDiscardTitle => 'क्या यह रिकॉर्डिंग छोड़ दें?';

  @override
  String get teachDiscardBody =>
      'इसने जो भी चरण, स्नैपशॉट और स्क्रीनशॉट लिए हैं वे सब हट जाएँगे।';

  @override
  String teachStepClick(int x, int y) {
    return '$x, $y पर क्लिक करें';
  }

  @override
  String teachStepType(String text) {
    return '“$text” टाइप करें';
  }

  @override
  String teachStepSecret(String name) {
    return 'सीक्रेट $name टाइप करें';
  }

  @override
  String teachStepKey(String key) {
    return '$key दबाएँ';
  }

  @override
  String get teachStepScroll => 'स्क्रॉल करें';

  @override
  String get plugins => 'प्लगइन';

  @override
  String get pluginsRow => 'प्लगइन पैकेज से स्किल्स और टूल';

  @override
  String get noPlugins => 'अभी कोई प्लगइन नहीं है';

  @override
  String get pluginsHelp =>
      'प्लगइन GitHub पर Agent Plugins 1.0 पैकेज हैं। ये स्किल्स और MCP टूल ला सकते हैं; इनके सर्वर इस बॉट के कंप्यूटर पर चलते हैं, कभी Casama के सर्वरों पर नहीं।';

  @override
  String get addPlugin => 'प्लगइन जोड़ें';

  @override
  String get addPluginHelp =>
      'प्लगइन के फ़ोल्डर का GitHub लिंक पेस्ट करें। कुछ भी इंस्टॉल होने से पहले दिखेगा कि यह क्या जोड़ता है।';

  @override
  String get pluginAdds => 'यह जोड़ता है';

  @override
  String pluginStdio(String command) {
    return 'बॉट के कंप्यूटर पर चलता है: $command';
  }

  @override
  String pluginRemote(String url) {
    return '$url से जुड़ता है';
  }

  @override
  String pluginTalksTo(String hosts) {
    return 'इनसे बात करता है: $hosts';
  }

  @override
  String get pluginSkill => 'स्किल';

  @override
  String get pluginHosts => 'नेटवर्क';

  @override
  String get pluginServerError => 'शुरू नहीं हो सका';

  @override
  String get pluginRunsOnComputer => 'बॉट के कंप्यूटर पर चलता है';

  @override
  String get pluginWhereToolsRun => 'इसके टूल कहाँ चलते हैं';

  @override
  String get pluginWhereToolsRunHelp =>
      'आपके अपने कंप्यूटर पर टूल वहाँ मौजूद चीज़ों का उपयोग कर सकते हैं, और उनका उपयोग केवल आपकी अपनी चैट से ही हो सकता है। इंटरनेट पर मौजूद सर्वर प्रभावित नहीं होते।';

  @override
  String get pluginPlaceBot => 'बॉट का कंप्यूटर';

  @override
  String pluginPlaceMine(String name) {
    return 'मेरा कंप्यूटर: $name';
  }

  @override
  String pluginRunsOnDevice(String name) {
    return '$name पर चलता है';
  }

  @override
  String get pluginRunsOnDeviceHelp =>
      'इसके टूल केवल उसी व्यक्ति के साथ चैट में काम करते हैं जिसका वह कंप्यूटर है';

  @override
  String get pluginRunsOnDeviceOffline =>
      'ऑफ़लाइन: वहाँ Casama ऐप खुलने पर इसके टूल फिर से काम करेंगे';

  @override
  String get pluginUpToDate => 'पहले से अप टू डेट है';

  @override
  String get checkForUpdate => 'अपडेट जाँचें';

  @override
  String get uninstall => 'अनइंस्टॉल करें';

  @override
  String uninstallPluginTitle(String name) {
    return 'क्या $name अनइंस्टॉल करें?';
  }

  @override
  String get uninstallPluginBody =>
      'इसके स्किल्स, टूल, फ़ाइलें और सहेजे गए सीक्रेट इस बॉट से हटा दिए जाते हैं।';

  @override
  String updatePluginTitle(String name) {
    return '$name अपडेट करें';
  }

  @override
  String pluginDiffSkillsAdded(String names) {
    return 'नए स्किल्स: $names';
  }

  @override
  String pluginDiffSkillsChanged(String names) {
    return 'बदले गए स्किल्स: $names';
  }

  @override
  String pluginDiffSkillsRemoved(String names) {
    return 'हटाए गए स्किल्स: $names';
  }

  @override
  String pluginDiffServersAdded(String names) {
    return 'नए टूल सर्वर: $names';
  }

  @override
  String pluginDiffServersChanged(String names) {
    return 'बदले गए टूल सर्वर: $names';
  }

  @override
  String pluginDiffServersRemoved(String names) {
    return 'हटाए गए टूल सर्वर: $names';
  }

  @override
  String pluginDiffHosts(String hosts) {
    return 'नए होस्ट से बात करता है: $hosts';
  }

  @override
  String get pluginDiffNone => 'यह जो जोड़ता है उसमें कोई बदलाव नहीं।';

  @override
  String get next => 'आगे';

  @override
  String get botNameLabel => 'नाम';

  @override
  String get importAgent => 'एजेंट आयात करें';

  @override
  String get importAgentHelp =>
      'OpenClaw या Hermes Agent से कोई बॉट लाएँ, या Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark या Instinct से उसका सेटअप पेस्ट करें: उसका पर्सोना, स्किल्स, शेड्यूल और मेमोरी। बनने से पहले सब कुछ आपको दिखाया जाएगा। कुंजियाँ और सेटिंग्स फ़ाइलें कभी नहीं पढ़ी जातीं।';

  @override
  String get importAgentPickFolder => 'उसका फ़ोल्डर चुनें';

  @override
  String get importAgentPickZip => 'उसके फ़ोल्डर की ZIP अपलोड करें';

  @override
  String get importPasteChoice => 'बॉट का सेटअप पेस्ट करें';

  @override
  String get importPasteChoiceHelp =>
      'Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark, Instinct या किसी अन्य ऐप से';

  @override
  String get importPasteTitle => 'बॉट का सेटअप पेस्ट करें';

  @override
  String get importPasteHelp =>
      'अपने बॉट को नीचे दिया प्रॉम्प्ट भेजें, फिर उसका पूरा जवाब पेस्ट करें। नया बॉट बनने से पहले सब कुछ समीक्षा के लिए दिखेगा।';

  @override
  String get importPasteSource => 'आपका बॉट अभी कहाँ है?';

  @override
  String get importPasteOther => 'कहीं और';

  @override
  String get importPasteStep1 => '1. अपने बॉट को यह प्रॉम्प्ट भेजें';

  @override
  String get importPasteReply => '2. उसका जवाब पेस्ट करें';

  @override
  String get importPasteSafety =>
      'जो पंक्तियाँ कुंजी, पासवर्ड या कार्ड नंबर जैसी दिखती हैं उन्हें हटा दिया जाता है। आयात करने के बाद उसके ऐप्स में फिर से साइन इन करें।';

  @override
  String get importPasteSubtitle => 'पेस्ट किया गया सेटअप';

  @override
  String get agentImportReviewHelp =>
      'जो नहीं चाहिए उसे अनटिक करें। जब तक आप आयात न करें, कुछ नहीं बनता।';

  @override
  String get agentImportNoPersona => 'कोई पर्सोना फ़ाइल नहीं मिली।';

  @override
  String agentImportSkills(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString स्किल्स',
      one: '$countString स्किल्स',
      zero: '0 स्किल',
    );
    return '$_temp0';
  }

  @override
  String agentImportRoutines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString रूटीन',
      one: '$countString रूटीन',
      zero: '0 रूटीन',
    );
    return '$_temp0';
  }

  @override
  String agentImportMemories(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString मेमोरी',
      one: '$countString मेमोरी',
      zero: '0 मेमोरी',
    );
    return '$_temp0';
  }

  @override
  String agentImportLeftovers(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString अन्य फ़ाइलें',
      one: '$countString अन्य फ़ाइलें',
      zero: 'कोई अन्य फ़ाइल नहीं',
    );
    return 'इसके कंप्यूटर पर $_temp0 ~/imported/ में कॉपी करें';
  }

  @override
  String agentImportSkipped(String files) {
    return 'आयात नहीं हुआ: $files';
  }

  @override
  String agentImportedWithFiles(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$name आयात हो गया और $countString फ़ाइलें इसके कंप्यूटर पर कॉपी की गईं';
  }

  @override
  String agentImportedFilesLater(String name) {
    return '$name आयात हो गया। इसकी अन्य फ़ाइलें अभी कॉपी नहीं हो सकीं; उन्हें कॉपी करने के लिए इसे एक कंप्यूटर दें और फिर से आयात करें।';
  }

  @override
  String get importMemoryTitle => 'ChatGPT या Claude से मेमोरी आयात करें';

  @override
  String get importMemoryHelp =>
      'इस प्रॉम्प्ट को ChatGPT या Claude में कॉपी करें, फिर उसका जवाब नीचे पेस्ट करें।';

  @override
  String get importMemoryPick => 'जो सही है उसे रखें; बाकी को अनटिक करें।';

  @override
  String get importMemoryPaste => 'उसका जवाब';

  @override
  String get importMemoryNone => 'उस जवाब में कोई मेमोरी नहीं मिली।';

  @override
  String memoriesImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString मेमोरी जोड़ी गईं',
      one: '$countString मेमोरी जोड़ी गईं',
      zero: 'कोई मेमोरी नहीं जोड़ी गई',
    );
    return '$_temp0';
  }

  @override
  String get routinesAsFiles => 'फ़ाइलों के रूप में रूटीन और स्किल्स';

  @override
  String get routinesAsFilesHelp =>
      'हर रूटीन और स्किल एक Markdown फ़ाइल के रूप में: उन्हें निर्यात करें, कहीं भी संपादित करें, वापस आयात करें, या किसी GitHub रिपॉज़िटरी में रखें।';

  @override
  String get exportFiles => 'फ़ाइलों के रूप में निर्यात करें';

  @override
  String get importFiles => 'फ़ाइलें आयात करें';

  @override
  String get importFilesApply => 'लागू करें';

  @override
  String filesPreview(int created, int updated, int unchanged) {
    final intl.NumberFormat createdNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String createdString = createdNumberFormat.format(created);
    final intl.NumberFormat updatedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);
    final intl.NumberFormat unchangedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String unchangedString = unchangedNumberFormat.format(unchanged);

    return '$createdString नई, $updatedString बदली गईं, $unchangedString अपरिवर्तित';
  }

  @override
  String filesImported(int created, int updated) {
    final intl.NumberFormat createdNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String createdString = createdNumberFormat.format(created);
    final intl.NumberFormat updatedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    return 'आयातित: $createdString नई, $updatedString बदली गईं';
  }

  @override
  String get gitSync => 'Git सिंक';

  @override
  String get gitSyncOff => 'बंद';

  @override
  String get gitSyncHelp =>
      'Casama में हुए बदलाव रिपॉज़िटरी में कमिट किए जाते हैं, और उस पर किए गए पुश जाँच के बाद Casama को अपडेट करते हैं। अगर कोई फ़ाइल दोनों जगह बदली है, तो Casama अपना संस्करण रखता है और एक पुल रिक्वेस्ट खोलता है। इसके लिए api.github.com के लिए अनुमत GITHUB_TOKEN सीक्रेट चाहिए।';

  @override
  String get gitSyncNeedsToken => 'GITHUB_TOKEN सीक्रेट ज़रूरी है';

  @override
  String gitSyncedWhen(String when) {
    return 'सिंक हुआ: $when';
  }

  @override
  String get gitSyncPr => 'पुल रिक्वेस्ट आपका इंतज़ार कर रही है';

  @override
  String get syncNow => 'अभी सिंक करें';

  @override
  String get syncQueued => 'एक मिनट में सिंक हो रहा है';

  @override
  String get gitBranch => 'ब्रांच';

  @override
  String get gitFolder => 'रिपॉज़िटरी में फ़ोल्डर (वैकल्पिक)';

  @override
  String get gitSyncOn => 'सिंक चालू';

  @override
  String get gitSyncRemove => 'सिंक रोकें';

  @override
  String get gitWebhookTitle => 'इस वेबहुक को रिपॉज़िटरी में जोड़ें';

  @override
  String get gitWebhookHelp =>
      'रिपॉज़िटरी की सेटिंग्स में, इस पते और सीक्रेट (content type application/json) के साथ push इवेंट के लिए एक वेबहुक जोड़ें। सीक्रेट केवल अभी दिखाया जाता है।';

  @override
  String get gitWebhookUrl => 'पेलोड URL';

  @override
  String get gitWebhookSecret => 'सीक्रेट';

  @override
  String get knowledge => 'जानकारी';

  @override
  String get knowledgeRow => 'वे दस्तावेज़ जिन्हें यह खोज और उद्धृत कर सकता है';

  @override
  String get noKnowledge => 'अभी कोई जानकारी नहीं है';

  @override
  String get knowledgeHelp =>
      'इसे फ़ाइलें, कोई वेबसाइट या GitHub रिपॉज़िटरी दें। प्रासंगिक होने पर यह उनमें खोजता है और आपको बताता है कि जवाब किस दस्तावेज़ से आया है।';

  @override
  String get addKnowledge => 'जानकारी जोड़ें';

  @override
  String get addKnowledgeHelp =>
      'PDF, Word, Markdown, HTML, CSV या टेक्स्ट फ़ाइलें; एक वेबसाइट (एक डोमेन, उसके robots.txt का पालन करते हुए); या किसी रिपॉज़िटरी के दस्तावेज़। वेबसाइटें और रिपॉज़िटरी रोज़ रीफ़्रेश होती हैं।';

  @override
  String get knowledgeFiles => 'फ़ाइलें';

  @override
  String get knowledgeWebsite => 'वेबसाइट';

  @override
  String get knowledgePickFiles => 'फ़ाइलें चुनें';

  @override
  String get knowledgeWebsiteUrl => 'वेबसाइट का पता';

  @override
  String get knowledgeRepoUrl => 'GitHub लिंक';

  @override
  String get knowledgeShareAll => 'वर्कस्पेस के हर बॉट के साथ साझा करें';

  @override
  String get knowledgeShared => 'पूरा वर्कस्पेस';

  @override
  String knowledgeReady(int docs, int chunks) {
    final intl.NumberFormat docsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String docsString = docsNumberFormat.format(docs);
    final intl.NumberFormat chunksNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String chunksString = chunksNumberFormat.format(chunks);

    String _temp0 = intl.Intl.pluralLogic(
      docs,
      locale: localeName,
      other: '$docsString दस्तावेज़',
      one: '$docsString दस्तावेज़',
      zero: '0 दस्तावेज़',
    );
    return '$_temp0, $chunksString अंश';
  }

  @override
  String get knowledgeError => 'इसे पढ़ा नहीं जा सका';

  @override
  String get knowledgeSyncing => 'पढ़ रहा है…';

  @override
  String get knowledgePending => 'पढ़े जाने का इंतज़ार';

  @override
  String get add => 'जोड़ें';

  @override
  String skillIdeaFrom(String bot, String name) {
    return '$bot एक स्किल सुझाता है: $name';
  }

  @override
  String skillEditFrom(String bot, String name) {
    return '$bot $name को बेहतर बनाने का सुझाव देता है';
  }

  @override
  String skillUsesTools(String tools) {
    return 'उपयोग करता है: $tools';
  }

  @override
  String get saveSkill => 'स्किल सहेजें';

  @override
  String get applyEdit => 'बदलाव लागू करें';

  @override
  String skillSaved(String name) {
    return '$name सहेजा गया';
  }

  @override
  String skillUpdated(String name) {
    return '$name अपडेट किया गया';
  }

  @override
  String get skillStats => 'यह कैसा कर रहा है';

  @override
  String get skillNotUsedYet => 'अभी तक उपयोग नहीं हुआ';

  @override
  String skillStatsLine(int uses, int rate, int failures, int corrections) {
    final intl.NumberFormat usesNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String usesString = usesNumberFormat.format(uses);
    final intl.NumberFormat rateNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rateString = rateNumberFormat.format(rate);
    final intl.NumberFormat failuresNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String failuresString = failuresNumberFormat.format(failures);
    final intl.NumberFormat correctionsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String correctionsString = correctionsNumberFormat.format(
      corrections,
    );

    return '$usesString बार उपयोग · $rateString% ठीक रहे · $failuresString विफल · $correctionsString सुधारे गए';
  }

  @override
  String skillLastFailure(String date) {
    return 'पिछली समस्या: $date';
  }

  @override
  String get skillHistory => 'पिछले संस्करण';

  @override
  String get replays => 'रीप्ले';

  @override
  String get replaysRow => 'रिकॉर्ड किए गए चरण जिन्हें यह बिना सोचे चलाता है';

  @override
  String get noReplays => 'अभी कोई रीप्ले नहीं है';

  @override
  String get replaysHelp =>
      'रीप्ले रिकॉर्ड किए गए ब्राउज़र या डेस्कटॉप चरणों का एक समूह है जिसे बॉट जस का तस चलाता है, जो तेज़ और सस्ता होता है। अगर कोई चरण अब काम न करे, तो बॉट वहाँ से कंट्रोल संभाल लेता है और रीप्ले अपडेट कर सकता है। सिखाई गई रिकॉर्डिंग से एक सहेजें, या बॉट से अभी किए गए काम को सहेजने के लिए कहें।';

  @override
  String replaySteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString चरण',
      one: '$countString चरण',
      zero: '0 चरण',
    );
    return '$_temp0';
  }

  @override
  String replayRuns(int runs, int failures) {
    final intl.NumberFormat runsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runsString = runsNumberFormat.format(runs);
    final intl.NumberFormat failuresNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String failuresString = failuresNumberFormat.format(failures);

    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runsString बार चला',
      one: '$runsString बार चला',
      zero: '0 बार चला',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failures,
      locale: localeName,
      other: '$failuresString में मदद की ज़रूरत पड़ी',
      one: '$failuresString में मदद की ज़रूरत पड़ी',
      zero: 'किसी में मदद की ज़रूरत नहीं पड़ी',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String runReplay(String name) {
    return '$name चलाएँ';
  }

  @override
  String get runReplayHelp => 'इसमें भरे गए मान जाँचें, फिर इसे चलाएँ।';

  @override
  String get run => 'चलाएँ';

  @override
  String get saveAsReplay => 'रीप्ले के रूप में भी सहेजें';

  @override
  String replaySaved(String name) {
    return 'रीप्ले $name सहेजा गया';
  }

  @override
  String get passwordManagers => 'पासवर्ड मैनेजर';

  @override
  String get passwordManagersRow => 'बॉट के लिए 1Password या Bitwarden लॉगिन';

  @override
  String get noPasswordManagers => 'कोई पासवर्ड मैनेजर कनेक्ट नहीं है';

  @override
  String get passwordManagersHelp =>
      'बॉट आपके चुने हुए वॉल्ट से लॉगिन लेकर साइन इन कर सकते हैं। वे कभी पासवर्ड नहीं देखते: यह केवल उसी लॉगिन की अपनी साइटों पर ब्राउज़र में भरा जाता है।';

  @override
  String get connectPasswordManager => 'पासवर्ड मैनेजर कनेक्ट करें';

  @override
  String get pmWorkspace => 'पूरा वर्कस्पेस';

  @override
  String get pmJustMe => 'केवल मैं';

  @override
  String get pmNoVaults => 'अभी कोई वॉल्ट नहीं चुना गया';

  @override
  String pmVaults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString वॉल्ट',
      one: '$countString वॉल्ट',
      zero: '0 वॉल्ट',
    );
    return '$_temp0';
  }

  @override
  String pmLogins(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString लॉगिन',
      one: '$countString लॉगिन',
      zero: '0 लॉगिन',
    );
    return '$_temp0';
  }

  @override
  String get pmOnePasswordHelp =>
      'सर्विस अकाउंट के टोकन के साथ 1Password Connect सर्वर का उपयोग करता है।';

  @override
  String get pmBitwardenHelp =>
      'आपके संगठन के संग्रहों के लिए Bitwarden के Vault Management API (bw serve) का उपयोग करता है।';

  @override
  String get pmConnectUrl => 'Connect सर्वर का पता';

  @override
  String get pmConnectToken => 'Connect टोकन';

  @override
  String get pmBwUrl => 'bw serve पता';

  @override
  String get pmBwToken => 'एक्सेस टोकन (वैकल्पिक)';

  @override
  String get pmForWorkspace => 'पूरे वर्कस्पेस के लिए';

  @override
  String get pmChooseVaults => 'वॉल्ट जिनका बॉट उपयोग कर सकें';

  @override
  String get pmChooseVaultsHelp =>
      'केवल आपके चुने हुए वॉल्ट या संग्रहों के लॉगिन ही बॉट के लिए उपलब्ध होते हैं।';

  @override
  String get welcomeGettingReady => 'आपकी जगह तैयार हो रही है…';

  @override
  String get setUpManually => 'मैन्युअल रूप से सेट अप करें';

  @override
  String get tryAgain => 'फिर से कोशिश करें';

  @override
  String get inviteLinkCopied =>
      'इनवाइट लिंक कॉपी किया गया। इसे उन लोगों को भेजें जिनके साथ आपका काम चलता है।';

  @override
  String get inviteFriends => 'दोस्तों को इनवाइट करें';

  @override
  String inviteFriendsRow(String amount) {
    return 'जुड़ने वाले हर दोस्त के लिए $amount का मुफ़्त उपयोग पाएँ';
  }

  @override
  String get inviteFriendsRowPlain => 'Casama को अपने दोस्तों के साथ साझा करें';

  @override
  String inviteFriendsHeadline(String amount) {
    return 'Casama दें, $amount पाएँ';
  }

  @override
  String get inviteFriendsHeadlinePlain => 'दोस्तों के साथ Casama साझा करें';

  @override
  String inviteFriendsHelp(String amount) {
    return 'अपना लिंक किसी दोस्त को भेजें। जब वे साइन अप करके अपनी पहली चैट पूरी करते हैं, तो आपको $amount का मुफ़्त उपयोग मिलता है।';
  }

  @override
  String get inviteFriendsHelpPlain =>
      'अपना लिंक किसी दोस्त को भेजें। वे तुरंत साइन अप कर सकते हैं।';

  @override
  String get inviteFriendsYourCode =>
      'आपका इनवाइट कोड। कॉपी करने के लिए टैप करें।';

  @override
  String get inviteFriendsShare => 'लिंक साझा करें';

  @override
  String get inviteFriendsCopyLink => 'लिंक कॉपी करें';

  @override
  String get inviteFriendsCopied => 'कॉपी किया गया। इसे किसी दोस्त को भेजें।';

  @override
  String inviteFriendsShareText(String link, String code) {
    return 'Casama पर मेरे साथ जुड़ें, जहाँ AI साथी आपके लिए काम पूरे करते हैं: $link (इनवाइट कोड $code)';
  }

  @override
  String get inviteFriendsProgress => 'आपके इनवाइट';

  @override
  String get inviteFriendsJoined => 'जुड़ने वाले दोस्त';

  @override
  String inviteFriendsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ने अभी तक पहली चैट पूरी नहीं की है',
      one: '$countString ने अभी तक पहली चैट पूरी नहीं की है',
      zero: 'कोई बाकी नहीं',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsEarned => 'कमाया गया मुफ़्त उपयोग';

  @override
  String inviteFriendsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString और दोस्त आपको इनाम दिला सकते हैं',
      one: '$countString और दोस्त आपको इनाम दिला सकते हैं',
      zero: 'अब और दोस्त इनाम नहीं दिला सकते',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsCapReached =>
      'आपने इनवाइट से मिलने वाला अधिकतम इनाम पा लिया है। धन्यवाद!';

  @override
  String get inviteFriendsHow => 'यह कैसे काम करता है';

  @override
  String get inviteFriendsStep1 =>
      'अपना लिंक या कोड किसी दोस्त के साथ साझा करें';

  @override
  String get inviteFriendsStep2 =>
      'वे साइन अप करते हैं और एक सप्ताह के भीतर आपका कोड डालते हैं';

  @override
  String inviteFriendsStep3(String amount) {
    return 'जब वे अपनी पहली चैट पूरी करते हैं, तो आपको $amount का मुफ़्त उपयोग मिलता है';
  }

  @override
  String get inviteFriendsStep3Plain =>
      'उन्हें अपने खुद के AI साथी मिल जाते हैं';

  @override
  String get inviteFriendsUnavailable => 'इस सर्वर पर इनवाइट उपलब्ध नहीं हैं।';

  @override
  String get referralHaveCode => 'किसी दोस्त का कोड मिला है?';

  @override
  String get referralCodeHint => 'इनवाइट कोड';

  @override
  String get referralUse => 'उपयोग करें';

  @override
  String get referralRedeemed =>
      'इनवाइट कोड जोड़ा गया। Casama में आपका स्वागत है!';

  @override
  String referralRedeemedFrom(String name) {
    return 'आपका खाता $name के इनवाइट से जुड़ा। Casama में आपका स्वागत है!';
  }

  @override
  String referralJoinedThrough(String name) {
    return 'आपका खाता $name के इनवाइट से जुड़ा।';
  }

  @override
  String get referralJoinedThroughFriend =>
      'आपका खाता किसी दोस्त के इनवाइट से जुड़ा।';

  @override
  String referralInvitedBy(String name) {
    return '$name ने आपको इनवाइट किया';
  }

  @override
  String get referralInvitedByFriend => 'एक दोस्त ने आपको इनवाइट किया';

  @override
  String get referralWelcomeTitle => 'Casama में आपका स्वागत है';

  @override
  String get referralWelcomeHelp =>
      'AI साथी जो अपने कंप्यूटर पर आपके लिए काम करते हैं। इनवाइट स्वीकार करें ताकि आपके दोस्त को इनाम मिले।';

  @override
  String get referralAccept => 'इनवाइट स्वीकार करें';

  @override
  String get referralGetStarted => 'शुरू करें';

  @override
  String get referralInvalid => 'यह इनवाइट काम नहीं करता';

  @override
  String get referralInvalidHelp =>
      'हो सकता है कोड गलत टाइप हुआ हो। फिर भी साइन अप करके Casama का उपयोग किया जा सकता है।';

  @override
  String inviteFriendsHeadlineBoth(String amount) {
    return '$amount दें, $amount पाएँ';
  }

  @override
  String inviteFriendsHelpBoth(String amount) {
    return 'अपना लिंक किसी दोस्त को भेजें। जब वे आपके कोड से साइन अप करके अपनी पहली चैट पूरी करते हैं, तो आप दोनों को $amount का मुफ़्त उपयोग मिलता है।';
  }

  @override
  String inviteFriendsHelpTwo(String reward, String welcome) {
    return 'अपना लिंक किसी दोस्त को भेजें। जब वे आपके कोड से साइन अप करके अपनी पहली चैट पूरी करते हैं, तो आपको $reward का मुफ़्त उपयोग और उन्हें $welcome मिलता है।';
  }

  @override
  String inviteFriendsStep3Both(String amount) {
    return 'जब वे अपनी पहली चैट पूरी करते हैं, तो आप दोनों को $amount का मुफ़्त उपयोग मिलता है';
  }

  @override
  String inviteFriendsStep3Two(String reward, String welcome) {
    return 'जब वे अपनी पहली चैट पूरी करते हैं, तो आपको $reward और उन्हें $welcome मिलता है';
  }

  @override
  String inviteFriendsShareTextBonus(String link, String code, String amount) {
    return 'Casama पर मेरे साथ जुड़ें, जहाँ AI साथी आपके लिए काम पूरे करते हैं। मेरे इनवाइट कोड $code से साइन अप करें और आपको $amount का मुफ़्त उपयोग मिलेगा: $link';
  }

  @override
  String referralHaveCodeHelp(String amount) {
    return 'साइन अप करने के एक सप्ताह के भीतर इसे दर्ज करें और अपनी पहली चैट के बाद $amount का मुफ़्त उपयोग पाएँ।';
  }

  @override
  String referralWelcomeEarned(String amount) {
    return 'आपका $amount स्वागत बोनस आपके वर्कस्पेस में है।';
  }

  @override
  String referralWelcomePending(String amount) {
    return 'आपका $amount स्वागत बोनस आपकी पहली चैट के बाद आएगा।';
  }

  @override
  String referralWelcomeHelpBonus(String amount) {
    return 'AI साथी जो अपने कंप्यूटर पर आपके लिए काम करते हैं। इनवाइट स्वीकार करें और अपनी पहली चैट के बाद $amount का मुफ़्त उपयोग पाएँ।';
  }

  @override
  String referralRedeemedBonus(String amount) {
    return 'शुरुआत हो गई! आपका $amount स्वागत बोनस आपकी पहली चैट के बाद आएगा।';
  }

  @override
  String get connectManaged => 'Composio के ज़रिए साइन इन करें';

  @override
  String connectManagedHelp(String app) {
    return 'Casama $app को Composio के ज़रिए कनेक्ट करता है, जो साइन-इन संभालता है। इसे कभी भी डिस्कनेक्ट किया जा सकता है।';
  }

  @override
  String get sharing => 'साझाकरण';

  @override
  String get sharingRow =>
      'कौन इसके साथ चैट कर सकता है, इसे संपादित या प्रबंधित कर सकता है';

  @override
  String get sharingHelp =>
      'जब तक इसे निजी न किया जाए, वर्कस्पेस में हर कोई बॉट से चैट कर सकता है। जिन्हें जोड़ा जाए वे चैट कर सकते हैं, इसकी सेटिंग्स बदल सकते हैं, या यह भी प्रबंधित कर सकते हैं कि किसके पास एक्सेस है। किसी के लिए काम करने वाला बॉट केवल उनके अपने निजी कंप्यूटर और कनेक्शन का उपयोग करता है।';

  @override
  String get sharingPrivate => 'निजी';

  @override
  String get sharingPrivateOn =>
      'यह केवल आपको और नीचे दिए गए लोगों को दिखता है';

  @override
  String get sharingPrivateOff => 'वर्कस्पेस में हर कोई इससे चैट कर सकता है';

  @override
  String get sharingPeople => 'लोग';

  @override
  String get sharingOnlyCreator => 'केवल इसका निर्माता';

  @override
  String get sharingEveryoneChats =>
      'हर कोई चैट कर सकता है; उन लोगों को जोड़ें जिन्हें इसे संपादित करना चाहिए';

  @override
  String sharingEveryoneRole(String role) {
    return 'हर कोई जो $role है';
  }

  @override
  String get accessChat => 'चैट कर सकते हैं';

  @override
  String get accessEdit => 'संपादित कर सकते हैं';

  @override
  String get accessAdmin => 'प्रबंधित कर सकते हैं';

  @override
  String get sharingSaved => 'साझाकरण सहेजा गया';

  @override
  String get triggerCalendar => 'बैठकें';

  @override
  String routineCalendar(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'मिलान करने वाली बैठकों के आस-पास ($minutesString मिनट)',
      one: 'मिलान करने वाली बैठकों के आस-पास ($minutesString मिनट)',
      zero: 'मिलान करने वाली बैठकों की शुरुआत में',
    );
    return '$_temp0';
  }

  @override
  String get calendarTriggerNeedsCalendar =>
      'पहले Google Calendar या Outlook कनेक्ट करें।';

  @override
  String get calendarTriggerCalendar => 'कैलेंडर';

  @override
  String calendarOffset(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString मिनट',
      one: '$minutesString मिनट',
      zero: 'शुरुआत में',
    );
    return '$_temp0';
  }

  @override
  String get calendarOutsideGuests =>
      'केवल मेरी कंपनी से बाहर के लोगों के साथ बैठकें';

  @override
  String get calendarVideoLink => 'केवल वीडियो लिंक वाली बैठकें';

  @override
  String get calendarTitleMatch => 'केवल वे शीर्षक जिनमें यह हो (वैकल्पिक)';

  @override
  String get fullAccess => 'पूरा एक्सेस';

  @override
  String get fullAccessHelp =>
      'बॉट अपने कंप्यूटरों और आपके Mac पर पहले पूछे बिना काम करते हैं। भुगतान, पासवर्ड बदलाव और आपके अपने \"पूछें\" नियम फिर भी पूछते हैं।';

  @override
  String get fullAccessConfirmTitle => 'क्या पूरा एक्सेस चालू करें?';

  @override
  String get fullAccessConfirmBody =>
      'इस वर्कस्पेस का हर बॉट आपसे पहले पूछे बिना संदेश भेजेगा, फ़ाइलें हटाएगा, आपके Mac पर कमांड चलाएगा और कनेक्शन जोड़ेगा। भुगतान और पासवर्ड बदलाव फिर भी पूछते हैं।';

  @override
  String get fullAccessTurnOn => 'चालू करें';

  @override
  String get botToBot => 'बॉट आपस में बात कर सकते हैं';

  @override
  String get botToBotHelp =>
      'बॉट एक-दूसरे को @mention कर सकते हैं, संदेश भेज सकते हैं और काम सौंप सकते हैं।';

  @override
  String get capMessages => 'संदेश (iMessage)';

  @override
  String get chatApps => 'चैट ऐप्स';

  @override
  String get chatAppsRow => 'Telegram, ईमेल, SMS, Slack, WhatsApp और बहुत कुछ';

  @override
  String get whatsappAgentTitle => 'WhatsApp (पर्सनल एजेंट)';

  @override
  String whatsappAgentSubtitle(String bot) {
    return 'एजेंट API कुंजी से अपने WhatsApp में $bot से चैट करें';
  }

  @override
  String get whatsappAgentConnect => 'WhatsApp कनेक्ट करें';

  @override
  String get whatsappAgentConnectTitle => 'WhatsApp कनेक्ट करें';

  @override
  String get whatsappAgentConnectHelp =>
      'WhatsApp में एक पर्सनल एजेंट बनाएँ और उसकी API कुंजी पेस्ट करें। इसे संदेश भेजने की अनुमति सिर्फ़ आपको है।';

  @override
  String get whatsappAgentStep1 =>
      '1. WhatsApp खोलें → सेटिंग्स → एजेंट → एजेंट जोड़ें, उसे नाम दें और “जोड़ें” पर टैप करें।';

  @override
  String get whatsappAgentStep2 =>
      '2. एजेंट की चैट खोलें, चैट जानकारी → API कुंजी पर टैप करें और कुंजी कॉपी करें।';

  @override
  String get whatsappAgentStep3 =>
      '3. नीचे API कुंजी पेस्ट करें और “कनेक्ट करें” पर टैप करें।';

  @override
  String get whatsappAgentPrivacyNote =>
      'समर्थित देशों में उपलब्ध। थर्ड-पार्टी एजेंट के साथ चैट Meta मैनेज करता है और वे एंड-टू-एंड एन्क्रिप्टेड नहीं हैं।';

  @override
  String get whatsappAgentLearnMore => 'WhatsApp सहायता';

  @override
  String get whatsappAgentModeAgent => 'पर्सनल एजेंट (API कुंजी)';

  @override
  String get whatsappAgentModeCloud => 'Business Cloud API (webhook)';

  @override
  String get whatsappAgentConnectedTitle => 'लगभग हो गया';

  @override
  String whatsappAgentConnectedBody(String bot) {
    return 'WhatsApp में अपने नए एजेंट को संदेश भेजें और $bot से चैट शुरू करें।';
  }

  @override
  String get whatsappAgentStatusConnected => 'कनेक्ट किया गया';

  @override
  String get whatsappAgentStatusWaiting =>
      'WhatsApp में आपके पहले संदेश का इंतज़ार';

  @override
  String get whatsappAgentStatusInvalidKey => 'API कुंजी काम नहीं कर रही';

  @override
  String get whatsappAgentStatusConflict =>
      'कोई दूसरा ऐप यह API कुंजी इस्तेमाल कर रहा है';

  @override
  String get whatsappAgentStatusPaused => 'रुका हुआ';

  @override
  String get whatsappAgentUpdateKey => 'API कुंजी अपडेट करें';

  @override
  String get whatsappAgentUpdateKeyHelp =>
      'अगर आपने नई कुंजी बनाई है या WhatsApp दोबारा इंस्टॉल किया है, तो चैट जानकारी → API कुंजी से नई API कुंजी पेस्ट करें।';

  @override
  String get whatsappAgentKeyUpdated => 'WhatsApp API कुंजी अपडेट हो गई';

  @override
  String get botEmail => 'ईमेल पता';

  @override
  String get botEmailRow => 'इस बॉट को इसका अपना पता दें';

  @override
  String botEmailClaimTitle(String name) {
    return '$name को ईमेल पता दें';
  }

  @override
  String get botEmailClaimHelp =>
      'लोग इसे लिख सकते हैं, और यह ईमेल से जवाब देता है। इसे कुछ भी फ़ॉरवर्ड करें: बिल, बुकिंग, न्यूज़लेटर।';

  @override
  String get botEmailNameHint => 'ada';

  @override
  String get botEmailNameFixed => 'बाद में यह नाम बदला नहीं जा सकता।';

  @override
  String get botEmailNameLabel => 'नाम';

  @override
  String botEmailWillBe(String address) {
    return 'आपके बॉट का पता: $address।';
  }

  @override
  String get botEmailClaim => 'पता बनाएँ';

  @override
  String get botEmailTaken =>
      'यह नाम पहले से लिया जा चुका है। इनमें से कोई एक आज़माएँ:';

  @override
  String get botEmailClaimed => 'आपके बॉट के पास एक पता है';

  @override
  String get botEmailClaimedHelp =>
      'आपको एक स्वागत मेल भेजा जा रहा है। इसका जवाब दें, या कुछ भी फ़ॉरवर्ड करें।';

  @override
  String get botEmailCopy => 'कॉपी करें';

  @override
  String get botEmailCopied => 'कॉपी किया गया';

  @override
  String get botEmailContacts => 'संपर्कों में जोड़ें';

  @override
  String botEmailWrite(String name) {
    return '$name को लिखें';
  }

  @override
  String get botEmailPaused =>
      'रुका हुआ। यह अभी भी मेल प्राप्त करता और रखता है, लेकिन कोई जवाब नहीं देता।';

  @override
  String get botEmailPause => 'रोकें';

  @override
  String get botEmailResume => 'फिर से शुरू करें';

  @override
  String get botEmailSenders => 'अनुमत प्रेषक';

  @override
  String get botEmailSendersHelp =>
      'केवल इन्हीं लोगों को जवाब मिलता है। अजनबियों का मेल रखा जाता है, और उससे कुछ शुरू नहीं होता।';

  @override
  String get botEmailEditSenders => 'चैट ऐप्स में संपादित करें';

  @override
  String get botEmailMove => 'दूसरे बॉट पर ले जाएँ';

  @override
  String get botEmailMoveHelp => 'पता और उसका मेल दूसरे बॉट पर चला जाता है।';

  @override
  String get botEmailRelease => 'पता छोड़ें';

  @override
  String get botEmailReleaseHelp =>
      'मेल प्राप्त करना हमेशा के लिए बंद कर देता है। यह नाम फिर कभी किसी को नहीं दिया जाता।';

  @override
  String botEmailReleaseConfirm(String address) {
    return 'क्या $address छोड़ें? यह तुरंत मेल प्राप्त करना बंद कर देता है, और यह नाम फिर कभी किसी को नहीं दिया जाता।';
  }

  @override
  String get botEmailReleaseNow => 'छोड़ें';

  @override
  String get botEmailMoved => 'ले जाया गया';

  @override
  String botEmailNewBotRow(String name) {
    return '$name को ईमेल पता दें';
  }

  @override
  String get botEmailInbox => 'इनबॉक्स';

  @override
  String get botEmailInboxRow => 'रखे गए मेल, अजनबी और फ़ाइलें';

  @override
  String get botEmailEmpty => 'अभी कोई मेल नहीं';

  @override
  String get botEmailStrangers => 'अजनबी';

  @override
  String get botEmailAll => 'सभी मेल';

  @override
  String get botEmailUnconfirmed => 'इस प्रेषक की पुष्टि नहीं हो सकी';

  @override
  String get botEmailAllow => 'अनुमति दें';

  @override
  String get botEmailBlock => 'ब्लॉक करें';

  @override
  String get botEmailBlocked =>
      'ब्लॉक किया गया। यहाँ से आने वाला नया मेल अस्वीकार कर दिया जाता है।';

  @override
  String get botEmailUnblock => 'अनब्लॉक करें';

  @override
  String get botEmailOpenChat => 'चैट खोलें';

  @override
  String get botEmailFiles => 'फ़ाइलें';

  @override
  String get botEmailNewSenders => 'नए प्रेषकों के बारे में बताएँ';

  @override
  String get botEmailNewSendersHelp =>
      'दिन में अधिक से अधिक एक बार। जब तक आप इसे चालू न करें, यह बंद रहता है।';

  @override
  String get botEmailTryTitle => 'आज़माने के लिए चीज़ें';

  @override
  String get botEmailTryForward => 'कोई बिल या बुकिंग फ़ॉरवर्ड करें';

  @override
  String get botEmailTryForwardHelp =>
      'ऊपर दिए पते पर कुछ भी फ़ॉरवर्ड करें। यह उसे पढ़ता है और यहाँ जवाब देता है।';

  @override
  String get botEmailTryReceipts => 'मेरी रसीदें सहेज कर रखें';

  @override
  String botEmailTryReceiptsHelp(String address) {
    return 'एक ऐसा रूटीन बनाता है जो $address पर भेजे गए मेल को सहेजता है।';
  }

  @override
  String get botEmailTryDigest => 'सप्ताह में एक सारांश';

  @override
  String botEmailTryDigestHelp(String address) {
    return 'एक ऐसा रूटीन बनाता है जो $address से आए न्यूज़लेटर को साप्ताहिक सारांश में इकट्ठा करता है।';
  }

  @override
  String get botEmailTryCopied => 'पता कॉपी किया गया';

  @override
  String get botEmailTryMade => 'रूटीन बनाया गया';

  @override
  String get botEmailReceiptsName => 'मेरी रसीदें सहेज कर रखें';

  @override
  String get botEmailReceiptsInstructions =>
      'इस मेल से रसीद सहेजें: यह किस लिए थी, कितनी राशि थी, और कब की थी। जब तक कुछ गड़बड़ न लगे, कुछ न कहें।';

  @override
  String get botEmailDigestName => 'साप्ताहिक न्यूज़लेटर सारांश';

  @override
  String get botEmailDigestInstructions =>
      'इस सप्ताह के न्यूज़लेटर इकट्ठा करें और एक छोटा सारांश भेजें: जानने लायक मुख्य खबरें, बस उतना ही।';

  @override
  String get botEmailTriggerTag => 'पता टैग';

  @override
  String get botEmailTriggerTagHelp =>
      'केवल इस टैग पर आया मेल, जैसे ada+shop@ के लिए shop। केवल ईमेल पते।';

  @override
  String get botEmailTriggerUnconfirmed => 'अपुष्ट प्रेषकों का मेल भी सुनें';

  @override
  String get botEmailTriggerAutomatic => 'स्वचालित मेल भी सुनें';

  @override
  String botEmailStorage(String used, String limit) {
    return '$limit में से $used';
  }

  @override
  String botEmailStorageUsed(String used) {
    return '$used उपयोग हुआ';
  }

  @override
  String get botEmailStorageFull =>
      'मेलबॉक्स भर गया है, इसलिए नए मेल अस्वीकार किए जा रहे हैं। जगह बनाने के लिए पुराने मेल हटाएँ।';

  @override
  String get botEmailSelect => 'चुनें';

  @override
  String get botEmailSelectDone => 'हो गया';

  @override
  String get botEmailDelete => 'हटाएँ';

  @override
  String botEmailDeleteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मेल हटाएँ',
      one: '$n मेल हटाएँ',
      zero: 'कोई मेल नहीं हटाएँ',
    );
    return '$_temp0';
  }

  @override
  String botEmailDeleteTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'क्या $n मेल हटाएँ?',
      one: 'क्या $n मेल हटाएँ?',
    );
    return '$_temp0';
  }

  @override
  String get botEmailDeleteBody =>
      'उनका टेक्स्ट और फ़ाइलें हमेशा के लिए हट जाती हैं। चैट में पहले से मौजूद कॉपियाँ वहीं रहती हैं।';

  @override
  String get botEmailDeleteOlder => 'पुराना मेल हटाएँ';

  @override
  String get botEmailOlder30Days => '30 दिनों से पुराना';

  @override
  String get botEmailOlder6Months => '6 महीनों से पुराना';

  @override
  String get botEmailOlderYear => 'एक साल से पुराना';

  @override
  String botEmailDeleteOlderConfirm(String age) {
    String _temp0 = intl.Intl.selectLogic(age, {
      'days30': 'क्या 30 दिनों से पुराने सभी मेल हटाएँ?',
      'months6': 'क्या 6 महीनों से पुराने सभी मेल हटाएँ?',
      'other': 'क्या एक साल से पुराने सभी मेल हटाएँ?',
    });
    return '$_temp0';
  }

  @override
  String botEmailDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मेल हटाए गए',
      one: '$n मेल हटाए गए',
      zero: 'हटाने के लिए कुछ नहीं',
    );
    return '$_temp0';
  }

  @override
  String botEmailPerkAddresses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n बॉट ईमेल पते',
      one: '$n बॉट ईमेल पते',
      zero: '0 बॉट ईमेल पते',
    );
    return '$_temp0';
  }

  @override
  String get botEmailPerkWritesNew => 'बॉट ईमेल से नए लोगों को लिखते हैं';

  @override
  String get botEmailPerkRepliesOnly => 'बॉट ईमेल से आपको जवाब देते हैं';

  @override
  String get adminMailSending24h => 'Sent in the last 24 hours';

  @override
  String adminMailSent24h(int sent, int ceiling) {
    return 'Last 24 hours: $sent of $ceiling';
  }

  @override
  String adminMailSent24hNoCeiling(int sent) {
    return 'Last 24 hours: $sent';
  }

  @override
  String get adminMailWorkspacePaused => 'Workspace paused';

  @override
  String adminMailWorkspacePausedWhy(String reason) {
    return 'The whole workspace has bot email paused: $reason';
  }

  @override
  String get adminMailResumeWorkspace => 'Resume workspace mail';

  @override
  String get adminMailResumedDone => 'Workspace mail resumed';

  @override
  String get adminMailAlreadyActive => 'Mail was already active';

  @override
  String adminMailRates(String bounce, String complaint) {
    return '$bounce bounced · $complaint complained';
  }

  @override
  String get adminMailVolumeTitle => 'Mail per day, last 30 days';

  @override
  String get adminMailVolumeHelp => 'Every workspace, by UTC day';

  @override
  String get adminMailSeriesSent => 'Sent';

  @override
  String get adminMailSeriesBounced => 'Bounced';

  @override
  String get adminMailSeriesComplained => 'Spam reports';

  @override
  String get adminMailLoadMore => 'Load more addresses';

  @override
  String adminMailSentToday(int sent, int ceiling) {
    return 'Sent today: $sent of $ceiling';
  }

  @override
  String adminMailSentTodayNoCeiling(int sent) {
    return 'Sent today: $sent';
  }

  @override
  String get chatAppsAdd => 'चैट ऐप कनेक्ट करें';

  @override
  String get chatAppsEmpty => 'अभी कोई चैट ऐप नहीं है';

  @override
  String get chatAppsHelp =>
      'लोगों को Telegram, ईमेल, SMS, Slack, WhatsApp, Messenger, Feishu या iMessage से इस बॉट को संदेश भेजने दें। यह केवल अनुमत सूची के लोगों को जवाब देता है; बाकी सभी यहाँ लॉग होते हैं।';

  @override
  String get chatAppsAddHelp =>
      'ऐप की डेवलपर सेटिंग्स से लॉगिन विवरण पेस्ट करें। ये एन्क्रिप्टेड रूप में सहेजे जाते हैं और फिर कभी नहीं दिखाए जाते।';

  @override
  String get chatAppsKind => 'ऐप';

  @override
  String get chatAppsSenders => 'अनुमत प्रेषक';

  @override
  String get chatAppsSendersHelp =>
      'प्रति पंक्ति एक: ईमेल पते (या *@company.com), फ़ोन नंबर, या उपयोगकर्ता ID। ID पक्की नहीं है? इसे खाली छोड़ें, बॉट को संदेश भेजें, और गतिविधि से ID कॉपी कर लें।';

  @override
  String get chatAppsMac => 'Mac';

  @override
  String get chatAppsNoMac =>
      'पहले अपने Mac के डेस्कटॉप ऐप में संदेश की अनुमति के साथ \"बॉट के लिए इस कंप्यूटर का उपयोग करें\" चालू करें।';

  @override
  String chatAppsConnected(String name) {
    return '$name कनेक्ट हो गया है';
  }

  @override
  String get chatAppsTelegramDone =>
      'Telegram पहले से ही यहाँ संदेश भेज रहा है। इसे आज़माने के लिए अपने बॉट को संदेश भेजें।';

  @override
  String get chatAppsPasteUrl =>
      'इस पते को ऐप की वेबहुक सेटिंग्स में पेस्ट करें।';

  @override
  String get chatAppsWebhookUrl => 'वेबहुक पता';

  @override
  String get chatAppsVerifyToken => 'सत्यापन टोकन';

  @override
  String chatAppsAllowed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString अनुमत प्रेषक',
      one: '$countString अनुमत प्रेषक',
      zero: 'किसी को अनुमति नहीं',
    );
    return '$_temp0';
  }

  @override
  String get chatAppsActivity => 'गतिविधि';

  @override
  String get chatAppsNoActivity => 'अभी कोई संदेश नहीं।';

  @override
  String get chatAppsIgnored => 'अनदेखा किया गया: अनुमत सूची में नहीं';

  @override
  String get chatAppsAllow => 'अनुमति दें';

  @override
  String chatAppsSenderAllowed(String sender) {
    return '$sender को अब इस बॉट को संदेश भेजने की अनुमति है';
  }

  @override
  String get chatAppsRoutine => 'एक रूटीन शुरू किया';

  @override
  String get chatAppsFailed => 'भेजा नहीं जा सका';

  @override
  String get chatAppsSent => 'भेजा गया';

  @override
  String get chatAppsAnswered => 'जवाब दिया';

  @override
  String get chatAppsRemove => 'डिस्कनेक्ट करें';

  @override
  String get chBotToken => 'बॉट टोकन';

  @override
  String get chAddress => 'ईमेल पता';

  @override
  String get chApiKey => 'API कुंजी';

  @override
  String get chSigningSecret => 'साइनिंग सीक्रेट';

  @override
  String get chPhoneNumber => 'फ़ोन नंबर';

  @override
  String get chAccountSid => 'Account SID';

  @override
  String get chAuthToken => 'Auth टोकन';

  @override
  String get chPhoneNumberId => 'फ़ोन नंबर ID';

  @override
  String get chAccessToken => 'एक्सेस टोकन';

  @override
  String get chAppSecret => 'ऐप सीक्रेट';

  @override
  String get chPageToken => 'पेज एक्सेस टोकन';

  @override
  String get chAppId => 'ऐप ID';

  @override
  String get chEncryptKey => 'एन्क्रिप्ट कुंजी';

  @override
  String get chVerificationToken => 'सत्यापन टोकन';

  @override
  String get chPublicKey => 'सार्वजनिक कुंजी';

  @override
  String get chTrackerUser => 'ट्रैकर में बॉट का उपयोगकर्ता ID';

  @override
  String get chSiteUrl => 'साइट पता (https://…)';

  @override
  String get chAccountEmail => 'खाता ईमेल';

  @override
  String get routineMessage => 'जब कोई मिलता-जुलता संदेश आए';

  @override
  String get triggerMessage => 'संदेश';

  @override
  String get messageTriggerHelp =>
      'जब इस बॉट को आया कोई ईमेल या चैट संदेश मेल खाता है, तब शुरू होता है। पहले चैट ऐप्स में ऐप कनेक्ट करें।';

  @override
  String get messageTriggerAnyApp => 'कोई भी ऐप';

  @override
  String get messageTriggerSender => 'प्रेषक (पता, नंबर, या *@company.com)';

  @override
  String get messageTriggerSubject => 'विषय में यह शामिल हो';

  @override
  String get messageTriggerWords => 'संदेश में यह शामिल हो';

  @override
  String callIncoming(String name) {
    return '$name कॉल कर रहा है';
  }

  @override
  String get callAnswer => 'जवाब दें';

  @override
  String get callDecline => 'अस्वीकार करें';

  @override
  String get callFullScreenTitle => 'लॉक स्क्रीन पर कॉल';

  @override
  String get callFullScreenOff =>
      'बंद: बॉट की कॉल केवल एक सूचना के रूप में दिखती है। कॉल को पूरी स्क्रीन पर बजने देने के लिए टैप करें।';

  @override
  String get encryption => 'सामग्री एन्क्रिप्ट करें';

  @override
  String get encryptionHelp =>
      'संदेश, मेमोरी, टिकट, पेज और जानकारी सहेजे जाने से पहले इस वर्कस्पेस की अपनी कुंजी से एन्क्रिप्ट किए जाते हैं। तब खोज एन्क्रिप्टेड टेक्स्ट में सटीक शब्दों के बजाय शीर्षकों और अर्थ से मिलान करती है।';

  @override
  String get encryptionOff => 'बंद';

  @override
  String get encryptionUnavailable =>
      'उपलब्ध नहीं: इस सर्वर पर कोई एन्क्रिप्शन कुंजी सेट अप नहीं है';

  @override
  String get encryptionEncrypting =>
      'चालू हो रहा है: जो पहले से सहेजा गया है उसे एन्क्रिप्ट किया जा रहा है';

  @override
  String get encryptionOnServer => 'चालू, सर्वर की कुंजी के साथ';

  @override
  String get encryptionOnKms => 'चालू, AWS KMS के साथ';

  @override
  String get encryptionDecrypting =>
      'बंद हो रहा है: जो सहेजा गया है उसे डिक्रिप्ट किया जा रहा है';

  @override
  String get encryptionConfirm =>
      'सामग्री इस वर्कस्पेस की कुंजी से एन्क्रिप्ट की जाएगी। अगर वर्कस्पेस हटाया जाता है, तो उसकी कुंजी नष्ट हो जाती है और सामग्री वापस नहीं पाई जा सकती। एन्क्रिप्टेड टेक्स्ट पर सटीक शब्द खोज मिलान बंद हो जाता है।';

  @override
  String get encryptionTurnOn => 'चालू करें';

  @override
  String get encryptionRotate => 'कुंजी बदलें';

  @override
  String get encryptionKeyManaged =>
      'Casama आपके लिए इस वर्कस्पेस की कुंजी बनाता और रखता है, जो सर्वर की अपनी कुंजी से सुरक्षित रहती है। सहेजने या कॉपी करने के लिए कुछ भी नहीं है।';

  @override
  String get encryptionRotateTitle => 'क्या कुंजी बदलें?';

  @override
  String get encryptionRotateBody =>
      'वर्कस्पेस कुंजी को सर्वर की वर्तमान कुंजी से फिर से सुरक्षित किया जाता है। आपकी सामग्री पढ़ने योग्य रहती है और कुछ भी दोबारा एन्क्रिप्ट करने की ज़रूरत नहीं होती। सर्वर की कुंजी बदलने के बाद, या किसी शेड्यूल पर ऐसा करें।';

  @override
  String get encryptionRotateHelp =>
      'वर्कस्पेस कुंजी को सर्वर की वर्तमान कुंजी से फिर से सुरक्षित करता है';

  @override
  String encryptionRotatedWhen(String when) {
    return 'पिछली बार बदली गई: $when';
  }

  @override
  String get memoryBackend => 'मेमोरी कहाँ रखी जाती है';

  @override
  String get memoryBuiltIn => 'बिल्ट-इन';

  @override
  String get memoryBackendHelp => 'बॉट की दीर्घकालिक मेमोरी';

  @override
  String get memoryBackendSheetHelp =>
      'अपने खाते से अपने बॉट की मेमोरी Honcho या Supermemory में रखें। मेमोरी स्क्रीन, निर्यात और हटाने का काम वैसे ही चलता है।';

  @override
  String get memoryHonchoWorkspace => 'Honcho वर्कस्पेस';

  @override
  String get memoryHonchoWorkspaceHelp =>
      'इस Casama वर्कस्पेस के लिए बनाया गया उपयोग करने के लिए खाली छोड़ें';

  @override
  String get memoryBaseUrl => 'सर्वर का पता (वैकल्पिक)';

  @override
  String get memoryBaseUrlHelp =>
      'केवल सेल्फ़-होस्टेड Honcho या Supermemory के लिए';

  @override
  String get memoryCopyExisting => 'वर्तमान मेमोरी उधर कॉपी करें';

  @override
  String get memoryUseBuiltIn => 'फिर से बिल्ट-इन मेमोरी उपयोग करें';

  @override
  String get providerHintData => 'सशुल्क डेटा (जगहें, ईमेल, SEO)';

  @override
  String get kindA2a => 'AI एजेंट (A2A)';

  @override
  String get a2aAgentUrl => 'एजेंट पता या एजेंट कार्ड URL';

  @override
  String get a2aAgentToken => 'एक्सेस टोकन (वैकल्पिक)';

  @override
  String get a2a => 'Agent-to-Agent (A2A)';

  @override
  String get a2aHelp =>
      'बाहरी एजेंट आपके पब्लिश किए गए बॉट को काम दे सकते हैं।';

  @override
  String get chromeExtensionSwitch => 'Chrome के लिए Casama';

  @override
  String get chromeExtensionSwitchHelp =>
      'सदस्य इस वर्कस्पेस के साथ ब्राउज़र एक्सटेंशन का उपयोग कर सकते हैं।';

  @override
  String get chromeActSwitch => 'सदस्यों के ब्राउज़र में बॉट';

  @override
  String get chromeActSwitchHelp =>
      'सदस्य बॉट को अपने Chrome में पेज खोलने और काम करने दे सकते हैं, एक ऐसे टैब ग्रुप में जिसे वे रोक सकें।';

  @override
  String get a2aPublish => 'A2A एजेंट के रूप में प्रकाशित करें';

  @override
  String get a2aPublishHelp =>
      'वर्कस्पेस API कुंजी वाले बाहरी एजेंट इस बॉट को काम दे सकते हैं।';

  @override
  String get a2aWorkspaceOff =>
      'पहले वर्कस्पेस सेटिंग्स में agent-to-agent चालू करें।';

  @override
  String get a2aCardUrl => 'एजेंट कार्ड';

  @override
  String get phoneCalls => 'फ़ोन कॉल';

  @override
  String get phoneCallsHelp =>
      'अपने Twilio खाते के ज़रिए बॉट को आपके लिए व्यवसायों को कॉल करने दें। सामान्य मंज़ूरियों के तहत हर कॉल पहले आपसे पूछती है।';

  @override
  String get twilioSid => 'Account SID';

  @override
  String get twilioToken => 'Auth टोकन';

  @override
  String get twilioFrom => 'कॉल यहाँ से आती हैं';

  @override
  String get phoneCallsPersonal => 'निजी नंबरों पर कॉल करने की अनुमति दें';

  @override
  String get phoneCallsCap => 'प्रति दिन कॉल';

  @override
  String get phoneCallsOff => 'कनेक्टेड नहीं';

  @override
  String get outCall => 'कॉल करें';

  @override
  String get outCallRinging => 'घंटी बज रही है…';

  @override
  String get outCallLive => 'कॉल पर';

  @override
  String outCallEnded(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString सेकंड बाद समाप्त हुई';
  }

  @override
  String get outCallEndedByYou => 'आपने कॉल समाप्त की';

  @override
  String get outCallTakenOver => 'आपने कॉल का कंट्रोल लिया';

  @override
  String get outCallFailed => 'कॉल नहीं हो सकी';

  @override
  String get outCallNothingYet => 'अभी कुछ नहीं कहा गया है।';

  @override
  String get outCallTakeOver => 'कंट्रोल लें';

  @override
  String get outCallEnd => 'कॉल समाप्त करें';

  @override
  String get outCallYourPhone => 'आपका फ़ोन नंबर';

  @override
  String get outCallYourPhoneHelp =>
      'अंतर्राष्ट्रीय प्रारूप, जैसे +14155550123। सहेजे गए नंबर का उपयोग करने के लिए खाली छोड़ें।';

  @override
  String get payments => 'भुगतान';

  @override
  String get paymentsHelp =>
      'एक बार उपयोग होने वाले वर्चुअल कार्ड से बॉट को व्यापारियों को भुगतान करने दें, हर बार आपकी मंज़ूरी के साथ। अपना Stripe Issuing खाता लाएँ।';

  @override
  String paymentsOn(String spent, String cap) {
    return 'इस महीने $cap में से $spent खर्च हुए';
  }

  @override
  String get paymentsSheetHelp =>
      'दिखाई गई राशि के साथ हर कार्ड आपके द्वारा मंज़ूर किया जाता है, उस व्यापारी के पास एक घंटे के लिए एक बार काम करता है, और सिक्योरिटीज़, क्रिप्टो, गिफ़्ट कार्ड या ट्रांसफ़र के लिए कभी नहीं चलता।';

  @override
  String get paymentsStripeKey => 'Stripe सीक्रेट कुंजी (Issuing सहित)';

  @override
  String get paymentsWebhookSecret => 'वेबहुक साइनिंग सीक्रेट';

  @override
  String get paymentsWebhook => 'Stripe वेबहुक को इस पते पर भेजें';

  @override
  String get paymentsCardholder => 'कार्ड पर नाम';

  @override
  String get paymentsAddress => 'बिलिंग पता';

  @override
  String get paymentsCity => 'शहर';

  @override
  String get paymentsState => 'राज्य या क्षेत्र';

  @override
  String get paymentsZip => 'पिन कोड';

  @override
  String get paymentsCountry => 'देश (2 अक्षर)';

  @override
  String get paymentsCap => 'प्रति माह वर्कस्पेस सीमा (USD)';

  @override
  String get paymentsBotCap => 'प्रति माह प्रति-बॉट सीमा (USD)';

  @override
  String get links => 'लिंक किए गए बॉट';

  @override
  String get linksRow => 'किसी विश्वसनीय संपर्क के बॉट से लिंक करें';

  @override
  String get linksHelp =>
      'आपका बॉट किसी लिंक किए गए संपर्क के बॉट से डिनर स्लॉट जैसी चीज़ें पूछ सकता है। हर बॉट अपने व्यक्ति के नियमों के अनुसार जवाब देता है और केवल ज़रूरी जानकारी साझा करता है; हर बातचीत आप दोनों को दिखती है।';

  @override
  String get linksEmpty => 'अभी कोई लिंक किया गया बॉट नहीं है';

  @override
  String get linksInvite => 'किसी संपर्क को इनवाइट करें';

  @override
  String get linksContactName => 'संपर्क का नाम';

  @override
  String get linksInviteReady => 'यह इनवाइट भेजें';

  @override
  String get linksInviteHelp =>
      'इसे अपने संपर्क को भेजें। वे इसे Casama में अपने किसी बॉट के साथ स्वीकार करते हैं। यह 7 दिनों तक, एक बार काम करता है।';

  @override
  String get linksAccept => 'इनवाइट स्वीकार करें';

  @override
  String get linksAcceptHelp =>
      'आपके संपर्क ने जो इनवाइट भेजा है उसे पेस्ट करें।';

  @override
  String get linksInviteText => 'इनवाइट';

  @override
  String linksActive(String bot) {
    return '$bot के साथ लिंक किया गया';
  }

  @override
  String get linksPending => 'आपके संपर्क के स्वीकार करने का इंतज़ार है';

  @override
  String get linksRevoked => 'अनलिंक किया गया';

  @override
  String get linksExchanges => 'बातचीत';

  @override
  String get linksNoExchanges => 'अभी कुछ नहीं पूछा गया।';

  @override
  String get linksNoAnswer => 'कोई जवाब नहीं';

  @override
  String get linksWorking => 'काम जारी…';

  @override
  String get linksRevoke => 'अनलिंक करें';

  @override
  String get wakeWord => 'वेक वर्ड';

  @override
  String get wakeWordRow =>
      'बॉट के साथ कॉल शुरू करने के लिए कोई वाक्यांश बोलें';

  @override
  String wakeWordOnRow(String phrase) {
    return '“$phrase” के लिए सुन रहा है';
  }

  @override
  String get wakeWordHelp =>
      'जब Casama खुला हो, तो यह डिवाइस आपके वाक्यांश के लिए सुनता है और आपके चुने बॉट के साथ लाइव कॉल शुरू करता है।';

  @override
  String get wakeWordListen => 'वेक वर्ड सुनें';

  @override
  String get wakeWordPhrase => 'वाक्यांश';

  @override
  String get wakeWordPhraseHelp => 'दो या तीन शब्द, जैसे “hey casama”';

  @override
  String get wakeWordBot => 'इस बॉट को कॉल करें';

  @override
  String get wakeWordDownloading => 'ऑन-डिवाइस मॉडल डाउनलोड हो रहा है…';

  @override
  String get wakeWordTest => 'वाक्यांश जाँचें';

  @override
  String get wakeWordTesting => 'सुन रहा है… अपना वाक्यांश बोलें';

  @override
  String get wakeWordHeard => 'सुन लिया!';

  @override
  String get wakeWordStopTest => 'रोकें';

  @override
  String get wakeWordPrivacy =>
      'सुनना इस डिवाइस पर एक ओपन-सोर्स मॉडल (लगभग 18 MB, एक बार डाउनलोड) से होता है। कॉल शुरू होने तक कुछ भी कहीं नहीं भेजा जाता।';

  @override
  String get secretStore => 'सीक्रेट्स कहाँ रखे जाते हैं';

  @override
  String get secretStoreVault => 'इस सर्वर का वॉल्ट';

  @override
  String get secretStoreHelp =>
      'बॉट के नामित सीक्रेट्स अपने खुद के Infisical प्रोजेक्ट में रखें। Casama केवल हर सीक्रेट का नाम और यह कहाँ उपयोग हो सकता है, यही रखता है।';

  @override
  String get secretStoreSite => 'Infisical पता';

  @override
  String get secretStoreProject => 'प्रोजेक्ट ID';

  @override
  String get secretStoreEnv => 'एनवायरनमेंट';

  @override
  String get secretStoreClientId => 'मशीन आइडेंटिटी क्लाइंट ID';

  @override
  String get secretStoreClientSecret => 'क्लाइंट सीक्रेट';

  @override
  String get secretStoreMove => 'वर्तमान सीक्रेट्स को Infisical में ले जाएँ';

  @override
  String get secretStoreBack => 'फिर से इस सर्वर का वॉल्ट उपयोग करें';

  @override
  String get localServer => 'इस कंप्यूटर पर Casama चलाएँ';

  @override
  String get setupTitleMac => 'इस Mac पर Casama सेट अप करें';

  @override
  String get setupTitle => 'इस कंप्यूटर पर Casama सेट अप करें';

  @override
  String get setupEntryMac => 'इस Mac पर चलाएँ';

  @override
  String get setupEntry => 'इस कंप्यूटर पर चलाएँ';

  @override
  String get setupEntryHelp =>
      'इस कंप्यूटर पर आपका अपना निजी सर्वर। व्यक्तिगत उपयोग के लिए मुफ़्त।';

  @override
  String get setupStepDocker => 'Docker';

  @override
  String get setupStepServer => 'सर्वर';

  @override
  String get setupStepAccount => 'खाता';

  @override
  String get setupStepModel => 'AI मॉडल';

  @override
  String get setupStepPhone => 'फ़ोन';

  @override
  String get setupDockerChecking => 'Docker जाँचा जा रहा है…';

  @override
  String get setupDockerMissingTitle => 'पहले Docker इंस्टॉल करें';

  @override
  String get setupDockerMissingBodyMac =>
      'Casama का सर्वर Docker Desktop के अंदर चलता है, जो एक मुफ़्त ऐप है और इसे आपके Mac के बाकी हिस्सों से अलग रखता है।';

  @override
  String get setupDockerMissingBodyLinux =>
      'Casama का सर्वर Docker के अंदर चलता है, जो इसे आपके कंप्यूटर के बाकी हिस्सों से अलग रखता है।';

  @override
  String get setupDockerGetMac => 'Docker Desktop डाउनलोड करें';

  @override
  String get setupDockerGetLinux => 'Docker की इंस्टॉल गाइड खोलें';

  @override
  String get setupDockerStep1 =>
      'डाउनलोड हुई फ़ाइल खोलें और Docker को Applications में खींचकर डालें।';

  @override
  String get setupDockerStep2 => 'Docker खोलें और इसकी शर्तें स्वीकार करें।';

  @override
  String get setupDockerStep3 => 'वापस यहाँ आएँ। यह पेज अपने आप आगे बढ़ता है।';

  @override
  String get setupDockerWaiting => 'Docker का इंतज़ार है…';

  @override
  String get setupDockerStoppedTitle => 'Docker का चालू होना ज़रूरी है';

  @override
  String get setupDockerStoppedBodyMac =>
      'Docker इंस्टॉल है लेकिन खुला नहीं है। एक बार जब यह शुरू हो जाए, जिसमें एक मिनट लग सकता है, यह पेज अपने आप आगे बढ़ता है।';

  @override
  String get setupDockerStoppedBodyLinux =>
      'Docker इंस्टॉल है लेकिन चल नहीं रहा है। इसे इस कमांड से शुरू करें, और यह पेज अपने आप आगे बढ़ता है।';

  @override
  String get setupDockerOpen => 'Docker खोलें';

  @override
  String get setupDockerOpening => 'Docker शुरू हो रहा है…';

  @override
  String get setupDockerPermissionTitle => 'Docker को आपकी अनुमति चाहिए';

  @override
  String get setupDockerPermissionBody =>
      'Docker चल रहा है, लेकिन आपके उपयोगकर्ता को इसका उपयोग करने की अनुमति नहीं है। यह कमांड चलाएँ, फिर लॉग आउट करके वापस लॉग इन करें।';

  @override
  String get setupDockerComposeTitle => 'Docker में Compose नहीं है';

  @override
  String get setupDockerComposeBody =>
      'इस Docker में Compose v2 नहीं है। Docker Desktop में यह शामिल होता है; Linux पर docker-compose-plugin पैकेज इंस्टॉल करें।';

  @override
  String get setupStepSkipped => 'छोड़ा गया';

  @override
  String get setupArtDocker => 'सबसे पहले, वह बॉक्स जिसमें आपका सर्वर रहता है।';

  @override
  String get setupArtServer => 'आपका घर बनाया जा रहा है। यही सबसे लंबा चरण है।';

  @override
  String get setupArtAccount => 'आपका सर्वर चल रहा है!';

  @override
  String get setupArtModel => 'अब इसे एक दिमाग दें।';

  @override
  String get setupArtPhone => 'आखिरी कदम: इसे अपने साथ ले चलें।';

  @override
  String get setupDockerSlowTitle => 'समय लग रहा है?';

  @override
  String get setupDockerSlowMenuBar =>
      'मेनू बार में व्हेल का आइकन देखें। जब वह हिलना बंद करे तब Docker तैयार होता है।';

  @override
  String get setupDockerSlowTerms =>
      'अगर Docker अपनी शर्तें स्वीकार करने के लिए कोई विंडो दिखाता है, तो पहले उसे पूरा करें। Docker में साइन इन करना वैकल्पिक है।';

  @override
  String get setupDockerSlowRestart =>
      'अभी भी अटका है? इसके मेनू से Docker बंद करें, फिर दोबारा जाँचें दबाएँ।';

  @override
  String get setupDockerSlowInstalled =>
      'पहले से इंस्टॉल है? Applications से एक बार Docker खोलें ताकि वह खुद को सेट अप कर सके।';

  @override
  String get setupDockerSlowOther =>
      'क्या इसके बजाय OrbStack या Colima का उपयोग हो रहा है? उसे शुरू करें। Casama किसी भी ऐसे Docker के साथ काम करता है जो docker info का जवाब दे।';

  @override
  String get setupDockerSlowTerminal =>
      'टर्मिनल में docker info चलाकर देखें कि Docker क्या कहता है।';

  @override
  String setupDockerSlowSaw(String detail) {
    return 'Docker ने कहा: $detail';
  }

  @override
  String get setupDockerRecheck => 'दोबारा जाँचें';

  @override
  String get setupDockerGuide => 'समस्या निवारण गाइड';

  @override
  String setupDiskLow(String gb, String need) {
    return 'केवल $gb GB डिस्क स्थान खाली है। सर्वर को लगभग $need GB चाहिए।';
  }

  @override
  String get setupServerTitle => 'अपना सर्वर डाउनलोड करें और शुरू करें';

  @override
  String get setupServerBody =>
      'लगभग 2.5 GB का डाउनलोड जिसमें पहली बार 5 से 10 मिनट लगते हैं, और सेट अप होने के बाद लगभग 10 GB डिस्क स्थान लगता है। इस दौरान अपने कंप्यूटर का उपयोग जारी रखा जा सकता है।';

  @override
  String setupServerBodySized(String download, String disk) {
    return '$download GB का डाउनलोड, फिर सेट अप होने के बाद लगभग $disk GB डिस्क स्थान। पहली बार 5 से 10 मिनट लगते हैं। इस दौरान अपने कंप्यूटर का उपयोग जारी रखा जा सकता है।';
  }

  @override
  String get setupServerBodyNothing =>
      'इसे जो कुछ भी चाहिए वह पहले से इस कंप्यूटर पर है, इसलिए यह एक या दो मिनट में शुरू हो जाता है।';

  @override
  String get setupServerStart => 'शुरू करें';

  @override
  String get setupServerStageDownload => 'सर्वर डाउनलोड हो रहा है';

  @override
  String get setupServerStagePrepare => 'इसे तैयार किया जा रहा है';

  @override
  String get setupServerStageParts => 'इसके हिस्से डाउनलोड हो रहे हैं';

  @override
  String setupServerDownloaded(int megabytes) {
    return 'अब तक $megabytes MB';
  }

  @override
  String get setupServerStagePartsNote => 'सबसे लंबा चरण';

  @override
  String setupServerPartsCount(int done, int total) {
    return 'अब तक $total में से $done डाउनलोड हुए';
  }

  @override
  String get setupServerStageStart => 'इसे शुरू किया जा रहा है';

  @override
  String get setupServerStageWait => 'इसके जवाब का इंतज़ार है';

  @override
  String get setupServerKeepOpen => 'इसके पूरा होने तक Casama को खुला रखें।';

  @override
  String get setupServerFailed => 'सर्वर शुरू नहीं हुआ।';

  @override
  String get setupServerConnecting => 'तैयार। कनेक्ट हो रहा है…';

  @override
  String get setupShowDetails => 'विवरण दिखाएँ';

  @override
  String get setupHideDetails => 'विवरण छिपाएँ';

  @override
  String get setupAccountTitle => 'अपना खाता बनाएँ';

  @override
  String get setupAccountBody =>
      'यह केवल इस कंप्यूटर पर रहता है, और इस सर्वर का मालिक यही है। कोई ईमेल नहीं भेजा जाता।';

  @override
  String get setupAccountName => 'आपका नाम';

  @override
  String get setupAccountNameMissing => 'अपना नाम डालें';

  @override
  String get setupAccountCreate => 'खाता बनाएँ';

  @override
  String get setupAccountHave => 'मेरा यहाँ पहले से खाता है';

  @override
  String get setupAccountNew => 'इसके बजाय नया खाता बनाएँ';

  @override
  String get setupAccountSignInTitle => 'अपने सर्वर में साइन इन करें';

  @override
  String get setupAccountSignInBody =>
      'इस सर्वर पर बनाया गया खाता इस्तेमाल करें।';

  @override
  String get setupAccountClosed =>
      'इस सर्वर का ओनर पहले से है। उस खाते से साइन इन करें।';

  @override
  String get setupAccountPreparing => 'आपका स्थान तैयार किया जा रहा है…';

  @override
  String get setupModelTitle => 'अपने बॉट को एक मॉडल दें';

  @override
  String get setupModelBody =>
      'बॉट को सोचने के लिए एक AI मॉडल चाहिए। ChatGPT प्लान से साइन इन करें, या OpenRouter, Google या किसी अन्य प्रदाता की कुंजी पेस्ट करें।';

  @override
  String get setupSkip => 'अभी छोड़ें';

  @override
  String get setupPhoneTitle => 'अपना फ़ोन कनेक्ट करें';

  @override
  String get setupPhoneBody =>
      'Casama Link इस कंप्यूटर को एक निजी पता देता है, ताकि आपका फ़ोन कहीं से भी इस तक पहुँच सके। इसे मुफ़्त Casama Cloud खाते से एक बार मंज़ूर करना होता है। आपकी चैट इसी कंप्यूटर पर रहती हैं।';

  @override
  String get setupPhoneTurnOn => 'इस कंप्यूटर को एक पता दें';

  @override
  String get setupPhoneScanTitle => 'इसे अपने फ़ोन के कैमरे से स्कैन करें';

  @override
  String get setupPhoneScanBody =>
      'यह फ़ोन पर Casama खोलता है और आपको साइन इन कर देता है। अगर फ़ोन पर अभी Casama नहीं है, तो खुलने वाला पेज बताता है कि इसे कहाँ से पाएँ।';

  @override
  String get setupPhoneWaiting => 'आपके फ़ोन का इंतज़ार है…';

  @override
  String get setupPhoneConnected => 'फ़ोन कनेक्ट हो गया';

  @override
  String get setupPhoneConnectedBody =>
      'आपका फ़ोन साइन इन है। दूसरा डिवाइस जोड़ने के लिए नया कोड दिखाएँ।';

  @override
  String get setupPhoneOwnerOnly =>
      'केवल इस सर्वर का ओनर ही इसे पता दे सकता है।';

  @override
  String get setupFinish => 'पूरा करें';

  @override
  String get setupCardTitle => 'सेटअप पूरा करें';

  @override
  String get setupCardModel => 'एक AI मॉडल जोड़ें ताकि आपके बॉट जवाब दे सकें।';

  @override
  String get setupCardPhone => 'अपना फ़ोन इस कंप्यूटर से कनेक्ट करें।';

  @override
  String get setupCardOpen => 'सेटअप जारी रखें';

  @override
  String get desktopUsers => 'एक साथ डेस्कटॉप उपयोगकर्ता';

  @override
  String get desktopUsersHelp =>
      'इस टीम कंप्यूटर पर बॉट एक ही स्क्रीन साझा करते हैं। जब यह उपयोग में हो, तब दूसरे इंतज़ार करते हैं (और शेल, फ़ाइलों व ब्राउज़र के साथ काम जारी रखते हैं)।';

  @override
  String desktopUsersCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बॉट',
      one: '$countString बॉट',
      zero: 'कोई बॉट नहीं',
    );
    return '$_temp0';
  }

  @override
  String deviceAccessAsk(String kind, String bot) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': '$bot आपका कैलेंडर उपयोग करना चाहेगा',
      'reminders': '$bot आपके रिमाइंडर उपयोग करना चाहेगा',
      'contacts': '$bot आपके संपर्क उपयोग करना चाहेगा',
      'places': '$bot आपकी जगहें उपयोग करना चाहेगा',
      'photos': '$bot आपकी फ़ोटो उपयोग करना चाहेगा',
      'health': '$bot आपका स्वास्थ्य डेटा उपयोग करना चाहेगा',
      'notifications': '$bot आपकी सूचनाएँ उपयोग करना चाहेगा',
      'activity': '$bot आपकी कंप्यूटर गतिविधि उपयोग करना चाहेगा',
      'browserTab': '$bot आपका वर्तमान ब्राउज़र टैब उपयोग करना चाहेगा',
      'browserHistory':
          '$bot आपका ब्राउज़र इतिहास और बुकमार्क उपयोग करना चाहेगा',
      'alarm': '$bot आपके अलार्म उपयोग करना चाहेगा',
      'home': '$bot आपकी Home एक्सेसरीज़ उपयोग करना चाहेगा',
      'other': '$bot आपके डिवाइस का डेटा उपयोग करना चाहेगा',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessHelp =>
      'केवल आपकी अपनी चैट में। इसे सेटिंग्स → डिवाइस कनेक्शन में कभी भी बंद किया जा सकता है।';

  @override
  String deviceAccessGranted(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'आपके कैलेंडर का उपयोग करने की अनुमति दी गई',
      'reminders': 'आपके रिमाइंडर का उपयोग करने की अनुमति दी गई',
      'contacts': 'आपके संपर्कों का उपयोग करने की अनुमति दी गई',
      'places': 'आपकी जगहों का उपयोग करने की अनुमति दी गई',
      'photos': 'आपकी फ़ोटो का उपयोग करने की अनुमति दी गई',
      'health': 'आपके स्वास्थ्य डेटा का उपयोग करने की अनुमति दी गई',
      'notifications': 'आपकी सूचनाओं का उपयोग करने की अनुमति दी गई',
      'activity': 'आपकी कंप्यूटर गतिविधि का उपयोग करने की अनुमति दी गई',
      'browserTab': 'आपके वर्तमान ब्राउज़र टैब का उपयोग करने की अनुमति दी गई',
      'browserHistory':
          'आपके ब्राउज़र इतिहास और बुकमार्क का उपयोग करने की अनुमति दी गई',
      'alarm': 'आपके अलार्म का उपयोग करने की अनुमति दी गई',
      'home': 'आपकी Home एक्सेसरीज़ का उपयोग करने की अनुमति दी गई',
      'other': 'आपके डिवाइस के डेटा का उपयोग करने की अनुमति दी गई',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessSkipped => 'साझा नहीं किया गया';

  @override
  String get deviceKindCalendar => 'कैलेंडर';

  @override
  String get deviceKindReminders => 'रिमाइंडर';

  @override
  String get deviceKindContacts => 'संपर्क';

  @override
  String get deviceKindPlaces => 'जगहें';

  @override
  String get deviceKindPhotos => 'फ़ोटो';

  @override
  String get deviceKindHealth => 'स्वास्थ्य डेटा';

  @override
  String get deviceKindNotifications => 'सूचनाएँ';

  @override
  String get deviceKindActivity => 'कंप्यूटर गतिविधि';

  @override
  String get deviceKindBrowserTab => 'वर्तमान ब्राउज़र टैब';

  @override
  String get deviceKindBrowserHistory => 'ब्राउज़र इतिहास और बुकमार्क';

  @override
  String get deviceKindAlarm => 'अलार्म';

  @override
  String get deviceKindHome => 'Home एक्सेसरीज़';

  @override
  String get deviceBrowserAsks => 'बॉट आपके ब्राउज़र से क्या पूछ सकते हैं';

  @override
  String get deviceBrowserAsksHelp =>
      'Chrome के लिए Casama इनके जवाब लाइव देता है और कुछ भी सहेजता नहीं। इन्हें एक्सटेंशन की सेटिंग्स में चालू या बंद करें।';

  @override
  String deviceBrowserAskRevoke(String bot) {
    return '$bot को पूछने से रोकें';
  }

  @override
  String get deviceConnections => 'डिवाइस कनेक्शन';

  @override
  String get deviceConnectionsHelp =>
      'इस डिवाइस का डेटा अपने बॉट के साथ साझा करें। जब तक आप चालू न करें हर प्रकार बंद रहता है, और केवल वे बॉट जिन्हें आप अनुमति दें, इसे पढ़ सकते हैं, केवल आपकी अपनी चैट में।';

  @override
  String get deviceConnectionsNone =>
      'यह डिवाइस अभी डेटा साझा नहीं कर सकता। अपने फ़ोन पर Casama खोलें और जो साझा करना हो उसे चालू करें।';

  @override
  String get deviceKeepFor => 'इतने समय तक रखें';

  @override
  String get deviceKeepLiveOnly => 'केवल लाइव';

  @override
  String deviceKeepDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिन',
      one: '$countString दिन',
      zero: '0 दिन',
    );
    return '$_temp0';
  }

  @override
  String get devicePrivateModel => 'केवल निजी मॉडल';

  @override
  String get devicePrivateModelHelp =>
      'केवल लोकल मॉडल वाले बॉट इसे पढ़ सकते हैं';

  @override
  String get deviceNoBots =>
      'अभी कोई बॉट नहीं है। बॉट को इसकी ज़रूरत पड़ने पर वह पूछता है, या अभी एक को अनुमति दें।';

  @override
  String get deviceAllowBot => 'बॉट को अनुमति दें';

  @override
  String deviceAllowBotAsk(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'कौन सा बॉट आपका कैलेंडर पढ़ सकता है?',
      'reminders': 'कौन सा बॉट आपके रिमाइंडर पढ़ सकता है?',
      'contacts': 'कौन सा बॉट आपके संपर्क पढ़ सकता है?',
      'places': 'कौन सा बॉट आपकी जगहें पढ़ सकता है?',
      'photos': 'कौन सा बॉट आपकी फ़ोटो पढ़ सकता है?',
      'health': 'कौन सा बॉट आपका स्वास्थ्य डेटा पढ़ सकता है?',
      'notifications': 'कौन सा बॉट आपकी सूचनाएँ पढ़ सकता है?',
      'activity': 'कौन सा बॉट आपकी कंप्यूटर गतिविधि पढ़ सकता है?',
      'browserTab': 'कौन सा बॉट आपका वर्तमान ब्राउज़र टैब पढ़ सकता है?',
      'browserHistory':
          'कौन सा बॉट आपका ब्राउज़र इतिहास और बुकमार्क पढ़ सकता है?',
      'alarm': 'कौन सा बॉट आपके अलार्म पढ़ सकता है?',
      'home': 'कौन सा बॉट आपकी Home एक्सेसरीज़ पढ़ सकता है?',
      'other': 'कौन सा बॉट आपके डिवाइस का डेटा पढ़ सकता है?',
    });
    return '$_temp0';
  }

  @override
  String get devicePermissionDenied =>
      'Casama के पास अनुमति नहीं है। सिस्टम सेटिंग्स में अनुमति दें, फिर से कोशिश करें।';

  @override
  String get deviceOtherDevices => 'आपके अन्य डिवाइस';

  @override
  String get deviceForget => 'इस डिवाइस को भूल जाएँ';

  @override
  String get deviceBrowsers => 'वे ब्राउज़र जिनका बॉट उपयोग कर सकते हैं';

  @override
  String get deviceBrowsersHelp =>
      'Chrome के लिए Casama में पेयर किया गया। आपके द्वारा अनुमत बॉट वहाँ अपने खुद के टैब ग्रुप में, आपके रूप में साइन इन रहकर काम करते हैं।';

  @override
  String deviceBrowserBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बॉट',
      one: '$count बॉट',
      zero: 'अभी कोई बॉट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get deviceBrowserOnline => 'ऑनलाइन';

  @override
  String get deviceBrowserOffline => 'ऑफ़लाइन';

  @override
  String get deviceBrowserUnpair => 'इस ब्राउज़र को अनपेयर करें';

  @override
  String get deviceBrowserAllBots => 'सभी बॉट';

  @override
  String get deviceChromeNotPaired => 'Chrome के लिए Casama: पेयर नहीं है';

  @override
  String get deviceChromeHowToPair =>
      'Chrome के लिए Casama इंस्टॉल करें, साइन इन करें, फिर अधिक → “बॉट को इस ब्राउज़र का उपयोग करने दें” खोलें।';

  @override
  String get deviceConnectionsRowHelp =>
      'इस डिवाइस से कैलेंडर, संपर्क और बहुत कुछ';

  @override
  String get healthExtraCycle => 'साइकल ट्रैकिंग';

  @override
  String get healthExtraGlucose => 'ब्लड ग्लूकोज़';

  @override
  String get healthExtraBloodPressure => 'ब्लड प्रेशर';

  @override
  String get appleHealth => 'Apple Health';

  @override
  String get appleHealthAbout =>
      'केवल तभी जब यह चालू हो, Apple Health (HealthKit) से आपकी नींद, गतिविधि, वर्कआउट और हृदय का दैनिक सारांश पढ़ता है। Casama कभी Apple Health में कुछ नहीं लिखता।';

  @override
  String get healthNotMedical =>
      'केवल दैनिक सारांश (नींद, गतिविधि, वर्कआउट, हृदय)। बॉट बताते हैं कि यह आपकी सामान्य स्थिति की तुलना में कैसा है और कभी चिकित्सीय सलाह नहीं देते।';

  @override
  String get healthNeedsEncryption =>
      'स्वास्थ्य डेटा के लिए स्टोरेज एन्क्रिप्शन ज़रूरी है। अपने स्वामित्व वाले वर्कस्पेस के लिए इसे चालू करें, फिर से कोशिश करें।';

  @override
  String get placeAddHere => 'मैं अभी जहाँ हूँ उसे जोड़ें';

  @override
  String get placeName => 'इस जगह का नाम दें (घर, दफ़्तर, जिम)';

  @override
  String get placeNoLocation =>
      'आपकी लोकेशन उपलब्ध नहीं है। Casama के लिए लोकेशन की अनुमति दें, फिर से कोशिश करें।';

  @override
  String get placesHelp =>
      'इन जगहों पर पहुँचने या यहाँ से निकलने पर बॉट को इसकी सूचना मिलती है। केवल जगह का नाम और समय साझा किया जाता है, आपका रास्ता कभी नहीं।';

  @override
  String get watchedAppsHelp =>
      'केवल इन ऐप्स की सूचनाएँ साझा की जाती हैं। आपके फ़ोन से कुछ भी बाहर जाने से पहले वन-टाइम कोड छिपा दिए जाते हैं।';

  @override
  String get watchedAppAdd => 'ऐप जोड़ें (नाम या पैकेज ID)';

  @override
  String get providerHintMaps => 'निकलने के समय के लिए यात्रा समय';

  @override
  String routineDevice(String event, String detail) {
    return 'आपके फ़ोन पर: $event $detail';
  }

  @override
  String get ctxSelection => 'चुना गया टेक्स्ट';

  @override
  String get ctxAddScreenshot => 'स्क्रीनशॉट जोड़ें';

  @override
  String get ctxScreenshotAdded => 'स्क्रीनशॉट जोड़ा गया';

  @override
  String get ctxScreenshotFailed =>
      'स्क्रीनशॉट नहीं लिया जा सका। अपनी सिस्टम सेटिंग्स में Casama के लिए स्क्रीन रिकॉर्डिंग की अनुमति दें।';

  @override
  String get watchedFolders => 'निगरानी वाले फ़ोल्डर';

  @override
  String get watchedFoldersHelp =>
      'इनमें से किसी फ़ोल्डर में आई नई फ़ाइल एक रूटीन शुरू कर सकती है (उदाहरण के लिए, Downloads में नई PDF सहेजना)। केवल इसका नाम साझा किया जाता है; बॉट फ़ाइल तभी पढ़ते हैं जब वे इस कंप्यूटर पर काम कर रहे हों।';

  @override
  String get whyTitle => 'मुझे यह क्यों दिख रहा है?';

  @override
  String whyData(String data) {
    return 'उपयोग किया गया: $data';
  }

  @override
  String whyUrgency(String urgency) {
    return 'तात्कालिकता: $urgency';
  }

  @override
  String get heldMeeting =>
      'जब आप बैठक में थे तब इसने इंतज़ार किया और आपके सारांश के साथ आया।';

  @override
  String get heldFocus =>
      'जब Focus चालू था तब इसने इंतज़ार किया और आपके सारांश के साथ आया।';

  @override
  String get heldDriving =>
      'जब गाड़ी चलाई जा रही थी तब इसने इंतज़ार किया और आपके सारांश के साथ आया।';

  @override
  String get heldCap =>
      'बॉट आज पहले ही 5 संदेश भेज चुका था, इसलिए इस संदेश ने आपके सारांश का इंतज़ार किया।';

  @override
  String get heldLow =>
      'यह ज़रूरी नहीं था, इसलिए आपके फ़ोन को बजाने के बजाय इसने आपके सारांश का इंतज़ार किया।';

  @override
  String get lessLikeThis => 'ऐसा कम दिखाएँ';

  @override
  String get lessLikeThisDone => 'ठीक है, ऐसा कम दिखेगा';

  @override
  String get widgetStatusWorking => 'काम जारी…';

  @override
  String get widgetStatusOff => 'बंद है';

  @override
  String get adminNoWorkspaces => 'No workspaces yet';

  @override
  String get suspendedByInstanceOwner => 'इंस्टेंस ओनर द्वारा निलंबित';

  @override
  String get previewHi => 'नमस्ते!';

  @override
  String get previewAsk => 'क्या मेरे नोट्स व्यवस्थित कर सकते हैं?';

  @override
  String get previewOnIt => 'इस पर काम चल रहा है';

  @override
  String get previewDone => 'हो गया! वे अब तीन फ़ोल्डरों में हैं।';

  @override
  String get previewMessage => 'संदेश';

  @override
  String get fontPreviewGreeting => 'सुप्रभात';

  @override
  String get photosFromUnsplash => 'Unsplash की फ़ोटो';

  @override
  String get showBotSteps => 'बॉट के कदम दिखाएँ';

  @override
  String get showBotStepsHelp => 'हर चैट में कमांड और तकनीकी त्रुटियाँ।';

  @override
  String get showScreenCard => 'काम करते समय बॉट की स्क्रीन दिखाएँ';

  @override
  String get showScreenCardHelp =>
      'चैट में छोटा लाइव कार्ड। फ़ुल स्क्रीन देखने के लिए इस पर टैप करें।';

  @override
  String get showReplyUsage => 'जवाबों पर उपयोग दिखाएँ';

  @override
  String get showReplyUsageHelp => 'हर जवाब की लागत, उसके नीचे एक पंक्ति में।';

  @override
  String get openLinksInApp => 'लिंक ऐप में खोलें';

  @override
  String get openLinksInAppHelp =>
      'वेब लिंक Casama के अंदर एक ब्राउज़र में खुलते हैं। बंद: वे आपके डिफ़ॉल्ट ब्राउज़र में खुलते हैं।';

  @override
  String replyUsageTokens(String count) {
    return '$count टोकन';
  }

  @override
  String replyUsageOnYourKeys(String amount) {
    return 'आपकी कुंजियों पर $amount';
  }

  @override
  String get replyUsageOnPlan => 'आपके ChatGPT प्लान पर';

  @override
  String replyUsageSoFar(String amount) {
    return 'अब तक $amount';
  }

  @override
  String get replyUsageTooltip => 'इस जवाब की लागत';

  @override
  String get replyUsageTitle => 'इस जवाब की लागत';

  @override
  String get replyUsageFromCredits => 'आपके क्रेडिट से';

  @override
  String get replyUsageYourKeys => 'आपकी अपनी कुंजियों पर';

  @override
  String get replyUsageTotal => 'कुल';

  @override
  String get replyUsageTime => 'समय';

  @override
  String get replyUsageSpeed => 'गति';

  @override
  String replyUsageTps(String rate) {
    return '$rate टोकन/सेकंड';
  }

  @override
  String get replyUsageTokensLabel => 'टोकन';

  @override
  String get replyUsageSteps => 'कदम';

  @override
  String replyUsageHelpers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सहायक रन शामिल हैं',
      one: '$n सहायक रन शामिल हैं',
      zero: 'कोई सहायक रन शामिल नहीं',
    );
    return '$_temp0';
  }

  @override
  String get replyUsageNothing => 'इस जवाब के लिए कुछ भी मीटर्ड नहीं था।';

  @override
  String replyUsageCreditsValue(String price) {
    return '1 क्रेडिट = $price। आपकी अपनी कुंजियों और प्लान का बिल उनके प्रदाता द्वारा लिया जाता है, Casama द्वारा नहीं।';
  }

  @override
  String get replyUsageOpenRun => 'रन खोलें';

  @override
  String get replyUsageLoadFailed => 'इस जवाब का उपयोग लोड नहीं हो सका।';

  @override
  String get replyUsageOurCost => 'हमारी लागत';

  @override
  String get replyUsageMargin => 'मार्जिन';

  @override
  String replyUsageItemCost(String amount) {
    return 'हमारी लागत $amount';
  }

  @override
  String get replyUsageAdminNote =>
      'यह सर्वर आपके द्वारा चलाए जाने के कारण हमारी लागत और मार्जिन आपको दिखते हैं। इन्हें कोई और नहीं देखता।';

  @override
  String get kindSpeechToText => 'आवाज़ से टेक्स्ट';

  @override
  String get kindVoice => 'वॉइस कॉल';

  @override
  String get kindImages => 'चित्र';

  @override
  String get kindVideo => 'वीडियो';

  @override
  String get kindSearch => 'वेब खोजें';

  @override
  String get kindData => 'डेटा खोजें';

  @override
  String get kindPhone => 'फ़ोन कॉल';

  @override
  String get kindApps => 'ऐप कार्रवाइयाँ';

  @override
  String get activityReady => 'तैयार हो रहा है…';

  @override
  String get activitySearching => 'वेब पर खोज रहा है…';

  @override
  String get activityBrowsing => 'वेब ब्राउज़ कर रहा है…';

  @override
  String get activityComputer => 'अपने कंप्यूटर पर काम कर रहा है…';

  @override
  String get activityFiles => 'फ़ाइलें देख रहा है…';

  @override
  String get activityImage => 'चित्र बना रहा है…';

  @override
  String get activityVideo => 'वीडियो बना रहा है…';

  @override
  String get activityMemory => 'जो जानता है उसे जाँच रहा है…';

  @override
  String get activityApps => 'आपके ऐप्स का उपयोग कर रहा है…';

  @override
  String get activityScheduling => 'शेड्यूल सेट अप कर रहा है…';

  @override
  String get activityWorking => 'इस पर काम कर रहा है…';

  @override
  String get activityWaitingForScreen =>
      'आपके कंट्रोल वापस देने का इंतज़ार है…';

  @override
  String get runFailedPlain =>
      'कुछ गड़बड़ हो गई। फिर से कोशिश करें, या कारण देखने के लिए विवरण खोलें।';

  @override
  String get newKeyTitle => 'अपनी नई कुंजी कॉपी करें';

  @override
  String get newKeyHelp =>
      'यह केवल इसी एक बार दिखाई जाती है। इसे उस ऐप में पेस्ट करें जो कनेक्ट किया जा रहा है, फिर हो गया पर टैप करें।';

  @override
  String get copyKey => 'कुंजी कॉपी करें';

  @override
  String get keyCopied => 'कुंजी कॉपी की गई';

  @override
  String revokeApiKeyTitle(String name) {
    return 'क्या “$name” को रद्द करें?';
  }

  @override
  String get revokeApiKeyBody =>
      'इस कुंजी का उपयोग करने वाले ऐप्स तुरंत कनेक्ट होना बंद कर देते हैं। इसे पहले जैसा नहीं किया जा सकता; फिर से कनेक्ट करने के लिए नई कुंजी बनाएँ।';

  @override
  String unlinkTitle(String name) {
    return 'क्या “$name” को अनलिंक करें?';
  }

  @override
  String get unlinkBody =>
      'बॉट तुरंत आपस में बात करना बंद कर देते हैं। उन्हें फिर से लिंक करने के लिए नया इनवाइट चाहिए।';

  @override
  String get alreadyMember => 'आप पहले से इस वर्कस्पेस में हैं।';

  @override
  String get askAdminToInvite =>
      'केवल ओनर और एडमिन ही लोगों को इनवाइट कर सकते हैं। उनमें से किसी से इनवाइट लिंक माँगें।';

  @override
  String get askBeforeJoining => 'लोगों के जुड़ने से पहले मुझसे पूछें';

  @override
  String get askBeforeJoiningHelp =>
      'लिंक का उपयोग करने वाले हर व्यक्ति को एक एडमिन मंज़ूर करता है।';

  @override
  String get askToJoin => 'जुड़ने के लिए पूछें';

  @override
  String get customLinks => 'कस्टम लिंक';

  @override
  String get customLinksHelp =>
      'अपनी खुद की भूमिका, समाप्ति समय या उपयोग संख्या वाले लिंक।';

  @override
  String get emailAddresses => 'ईमेल पते';

  @override
  String get emailAddressesHelp =>
      'कॉमा या नई पंक्तियों से अलग करके एक या अधिक पेस्ट करें।';

  @override
  String get getCode => 'कोड लें';

  @override
  String get getNewCode => 'नया कोड लें';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get welcomeCta => 'चलिए शुरू करें';

  @override
  String get inviteAsAdmin => 'एडमिन के रूप में इनवाइट करें';

  @override
  String get inviteByEmail => 'ईमेल से इनवाइट करें';

  @override
  String get inviteExpired => 'समय-सीमा समाप्त';

  @override
  String inviteExpires(String when) {
    return '$when समाप्त होता है';
  }

  @override
  String get inviteInvalid => 'यह इनवाइट काम नहीं करता';

  @override
  String get inviteInvalidHelp =>
      'हो सकता है इसकी समय-सीमा समाप्त हो गई हो, इसके उपयोग खत्म हो गए हों या इसे बंद कर दिया गया हो। नया लिंक माँगें।';

  @override
  String get inviteLink => 'इनवाइट लिंक';

  @override
  String get inviteLinkApprovalHelp =>
      'इस लिंक वाला कोई भी व्यक्ति जुड़ने का अनुरोध कर सकता है। नीचे से उन्हें मंज़ूर किया जा सकता है।';

  @override
  String get inviteLinkHelp =>
      'इस लिंक वाला कोई भी व्यक्ति सदस्य के रूप में जुड़ सकता है। इसे किसी चैट या ईमेल में साझा करें।';

  @override
  String get inviteLinkOrCode => 'इनवाइट लिंक या कोड';

  @override
  String inviteOtherServer(String host) {
    return 'यह इनवाइट $host के लिए है, और यह ऐप किसी दूसरे सर्वर से कनेक्ट है।';
  }

  @override
  String get inviteRenewed =>
      'यह इनवाइट 7 और दिनों तक काम करता है। उन्हें नया लिंक भेजें।';

  @override
  String inviteSentTo(String email) {
    return 'स्वीकार करने के लिए $email से साइन इन करें।';
  }

  @override
  String inviteShareText(String workspace, String url) {
    return 'Casama पर $workspace से जुड़ें: $url';
  }

  @override
  String invitedBy(String name) {
    return '$name ने आपको जुड़ने के लिए इनवाइट किया';
  }

  @override
  String get invitedToJoin => 'आपको जुड़ने के लिए इनवाइट किया गया है';

  @override
  String invitesSent(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString इनवाइट भेजे गए।',
      one: '$countString इनवाइट भेजे गए।',
      zero: 'कोई इनवाइट नहीं भेजा गया।',
    );
    return '$_temp0';
  }

  @override
  String get joinAsAdmin => 'जुड़ने पर आपकी भूमिका एडमिन की होगी';

  @override
  String get joinAsMember => 'जुड़ने पर आपकी भूमिका सदस्य की होगी';

  @override
  String get joinByDomain => 'ईमेल डोमेन से जुड़ें';

  @override
  String get joinByDomainHelp => 'सत्यापित पते बिना इनवाइट के जुड़ जाते हैं।';

  @override
  String joinByDomainSwitch(String domain) {
    return 'सत्यापित @$domain ईमेल वाला कोई भी व्यक्ति जुड़ सकता है';
  }

  @override
  String get joinByDomainUnavailable =>
      'सत्यापित कार्य ईमेल से साइन इन करने पर उपलब्ध (gmail.com आदि नहीं)।';

  @override
  String get joinNeedsApproval =>
      'नए लोगों के जुड़ने से पहले एडमिन उन्हें मंज़ूर करता है।';

  @override
  String get joinRequestSent => 'अनुरोध भेजा गया';

  @override
  String joinRequestSentHelp(String name) {
    return '$name के एडमिन इसे देखेंगे। जुड़ते ही आपको सूचना मिलेगी।';
  }

  @override
  String get joinWithLinkOrCode => 'लिंक या कोड से जुड़ें';

  @override
  String get spacesInvite => 'लोगों को इनवाइट करें';

  @override
  String spacesInviteTo(String name) {
    return '$name में';
  }

  @override
  String get spacesNew => 'नया वर्कस्पेस';

  @override
  String get spacesNewHint => 'इसके अपने बॉट, लोग और बिलिंग';

  @override
  String get spacesJoin => 'वर्कस्पेस से जुड़ें';

  @override
  String get spacesJoinHint => 'इनवाइट लिंक या कोड से';

  @override
  String joinWorkspaceNamed(String name) {
    return '$name से जुड़ें';
  }

  @override
  String get joinedBotsHelp =>
      'ये बॉट मदद के लिए तैयार हैं। शुरू करने के लिए किसी एक को नमस्ते कहें।';

  @override
  String get joinedNoBots =>
      'यहाँ अभी कोई बॉट नहीं है। एक बनाएँ, या पहले आस-पास देखें।';

  @override
  String memberCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString सदस्य',
      one: '$countString सदस्य',
      zero: 'कोई सदस्य नहीं',
    );
    return '$_temp0';
  }

  @override
  String get members => 'सदस्य';

  @override
  String openToDomain(String domain) {
    return '@$domain के लिए खुला';
  }

  @override
  String openWorkspace(String name) {
    return '$name खोलें';
  }

  @override
  String get pendingInvites => 'अभी तक स्वीकार न किए गए इनवाइट';

  @override
  String get people => 'लोग';

  @override
  String get workspaceAdvancedSummary =>
      'सीक्रेट्स, मेमोरी, एन्क्रिप्शन, भुगतान, MCP';

  @override
  String get peopleAdvancedSummary => 'इनवाइट कोड, ईमेल डोमेन, कस्टम लिंक';

  @override
  String get inviteLinkToCopy => 'इनवाइट लिंक, कॉपी करने के लिए तैयार';

  @override
  String linkMade(String when) {
    return 'बनाया गया: $when';
  }

  @override
  String get billingAdvancedSummary =>
      'सर्वर के अनुसार शुल्क, Casama Link सर्वर और कुंजियाँ';

  @override
  String get billingChargesSummary => 'सर्वर के अनुसार शुल्क';

  @override
  String get billingUsageRow => 'बॉट ने क्या उपयोग किया और इसकी लागत क्या रही';

  @override
  String billingUsageSoFar(String amount) {
    return 'इस महीने अब तक: $amount';
  }

  @override
  String get usageAdvancedSummary => 'टोकन गिनती, JSON निर्यात';

  @override
  String get peopleHelp => 'लोगों को इनवाइट करें और तय करें कि कौन शामिल हो।';

  @override
  String get peopleRow =>
      'लोगों को इनवाइट करें, अनुरोध मंज़ूर करें, सदस्य देखें';

  @override
  String get qrCode => 'QR कोड';

  @override
  String get remove => 'हटाएँ';

  @override
  String get resendInvite => 'फिर से भेजें';

  @override
  String get resetLink => 'लिंक रीसेट करें';

  @override
  String get resetLinkHelp =>
      'मौजूदा लिंक तुरंत काम करना बंद कर देता है और आपको नया लिंक मिल जाता है। जो लोग पहले से अंदर हैं वे बने रहते हैं।';

  @override
  String get revokeInvite => 'इनवाइट रद्द करें';

  @override
  String scanToJoin(String name) {
    return '$name से जुड़ने के लिए स्कैन करें';
  }

  @override
  String sendInvitesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString इनवाइट भेजें';
  }

  @override
  String get sendInvitesYourself => 'ये इनवाइट खुद भेजें';

  @override
  String get sendInvitesYourselfHelp =>
      'इस सर्वर पर ईमेल सेट अप नहीं है। हर व्यक्ति को उनका लिंक भेजें, और वे जुड़ने के लिए उसी पते से साइन इन करेंगे।';

  @override
  String get signInToJoin => 'जुड़ने के लिए साइन इन करें';

  @override
  String get startOwnWorkspace => 'इसके बजाय अपना खुद का वर्कस्पेस शुरू करें';

  @override
  String switchToServer(String host) {
    return '$host पर स्विच करें';
  }

  @override
  String get waitingToJoin => 'जुड़ने का इंतज़ार है';

  @override
  String welcomeToWorkspace(String name) {
    return '$name में आपका स्वागत है';
  }

  @override
  String get workspacesYouCanJoin => 'जुड़ने के लिए उपलब्ध वर्कस्पेस';

  @override
  String get yourTeamIsHere => 'आपकी टीम पहले से यहाँ है';

  @override
  String yourTeamIsHereHelp(String domain) {
    return '$domain के लोग इन वर्कस्पेस का उपयोग करते हैं। किसी एक से जुड़ें, या अपना खुद का शुरू करें।';
  }

  @override
  String get inviteCodeCardHelp =>
      'पढ़कर सुनाना या टाइप करना आसान है। 48 घंटों तक काम करता है। लोग इसे लिंक या कोड से जुड़ें के अंतर्गत दर्ज करते हैं।';

  @override
  String get inviteSomeoneNew => 'वर्कस्पेस में किसी नए व्यक्ति को इनवाइट करें';

  @override
  String oauthNeedsHttps(String app, String address) {
    return '$app केवल सुरक्षित (https) पते पर ही साइन इन करता है, और यह Casama सर्वर $address पर है। साइन-इन का उपयोग करने के लिए Casama को https पर चलाएँ।';
  }

  @override
  String get aboutYou => 'आपके बारे में';

  @override
  String get aboutYouRow =>
      'आपके बॉट आपको क्या बुलाते हैं और आपके बारे में क्या जानते हैं';

  @override
  String get aboutYouIntro =>
      'आपके बॉट इसे पढ़ते हैं ताकि वे आपको नाम से बुला सकें और आपकी पसंद के तरीके से जवाब दे सकें। यह केवल आपको दिखता है।';

  @override
  String get photoChange => 'प्रोफ़ाइल फ़ोटो बदलें';

  @override
  String get photoTake => 'फ़ोटो लें';

  @override
  String get photoChoose => 'फ़ोटो चुनें';

  @override
  String get photoUseGoogle => 'मेरी Google फ़ोटो उपयोग करें';

  @override
  String get photoRemove => 'फ़ोटो हटाएँ';

  @override
  String get photoUnreadable =>
      'यह फ़ाइल ऐसी फ़ोटो नहीं है जिसका Casama उपयोग कर सके। JPEG या PNG आज़माएँ।';

  @override
  String get whatToCallYou => 'बॉट आपको क्या कहकर बुलाएँ?';

  @override
  String get pronounsOptional => 'सर्वनाम (वैकल्पिक)';

  @override
  String get aboutMe => 'मेरे बारे में';

  @override
  String get aboutMeHint =>
      'आपका काम, आपके जीवन के लोग, आपकी रुचियाँ। कुछ भी जो मददगार हो।';

  @override
  String get replyStyle => 'मुझे जवाब कैसे पसंद हैं';

  @override
  String get replyStyleHint =>
      'उदाहरण के लिए: छोटे जवाब, कोई इमोजी नहीं, चीज़ें बिल्कुल बुनियादी स्तर से समझाएँ';

  @override
  String get replyStylePresetShort => 'छोटा और सीधा';

  @override
  String get replyStylePresetWarm => 'गर्मजोशी और सहज';

  @override
  String get replyStylePresetDetailed => 'विस्तृत';

  @override
  String get replyStylePresetPlain => 'कोई बुलेट पॉइंट नहीं';

  @override
  String get replyStyleDefaultNote =>
      'बॉट जवाब छोटे रखते हैं। और चाहिए? विस्तृत चुनें या अपना खुद लिखें।';

  @override
  String get learnAboutMe => 'चैट से मेरे बारे में सीखें';

  @override
  String get learnAboutMeHelp =>
      'बॉट आपके बारे में तथ्य सहेजते हैं। इन्हें कभी भी संपादित किया जा सकता है।';

  @override
  String get adultSites => 'वयस्क साइटें';

  @override
  String get adultSitesHelp =>
      'आपके कहने पर बॉट वयस्क वेबसाइटें खोल सकते हैं। केवल 18 वर्ष या उससे अधिक।';

  @override
  String get adultSitesConfirmTitle => 'क्या वयस्क साइटें चालू करें?';

  @override
  String get adultSitesConfirmBody =>
      'इससे पुष्टि होती है कि आपकी उम्र 18 वर्ष या उससे अधिक है। आपके कहने पर, बॉट आपके लिए वयस्क वेबसाइटें खोल सकते हैं और वहाँ मौजूद सामग्री को टेक्स्ट के रूप में सूचीबद्ध कर सकते हैं। वेब या डेस्कटॉप ऐप पर Casama में आपके कहने पर ही यह काम करता है, साझा चैट में कभी नहीं।';

  @override
  String get adultSitesConfirm => 'मेरी उम्र 18 वर्ष या उससे अधिक है';

  @override
  String get adultSitesApprovalDetail =>
      'अनुमति देने से पुष्टि होती है कि आपकी उम्र 18 वर्ष या उससे अधिक है और आपके खाते के लिए वयस्क साइटें चालू हो जाती हैं। इसे “आपके बारे में” में जाकर बंद किया जा सकता है।';

  @override
  String useInThisSpace(String workspace) {
    return '$workspace में मैंने जो साझा किया है उसका उपयोग करें';
  }

  @override
  String get useInThisSpaceHelp =>
      'बंद: यहाँ केवल आपका नाम और जवाब की शैली उपयोग की जाती है।';

  @override
  String get learnedAboutYou => 'बॉट ने क्या सीखा';

  @override
  String get noLearnedFacts =>
      'अभी कुछ नहीं। बॉट चैट में आपके बारे में जो तथ्य सीखते हैं वे यहाँ दिखते हैं।';

  @override
  String get addFact => 'तथ्य जोड़ें';

  @override
  String get editFact => 'तथ्य संपादित करें';

  @override
  String get deleteFactTitle => 'क्या यह तथ्य हटाएँ?';

  @override
  String get deleteFactConfirm => 'आपके बॉट अब इसे नहीं जानेंगे।';

  @override
  String get importToProfile => 'ChatGPT या Claude से आयात करें';

  @override
  String get savedToProfile => 'आपकी प्रोफ़ाइल में सहेजा गया';

  @override
  String get undo => 'पहले जैसा करें';

  @override
  String get suggestedLookApplied => 'नई थीम लागू की गई';

  @override
  String get suggestedLookUnavailable => 'इस ऐप में वह थीम नहीं है';

  @override
  String get removedFromProfile => 'आपकी प्रोफ़ाइल से हटाया गया';

  @override
  String factsImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString तथ्य जोड़े गए',
      one: '$countString तथ्य जोड़े गए',
      zero: 'कोई तथ्य नहीं जोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String get nameCardHelp =>
      'आपके बॉट हर वर्कस्पेस में इसका उपयोग करेंगे। इसे बाद में सेटिंग्स → आपके बारे में में बदला जा सकता है।';

  @override
  String get nameStepBubble => 'आपसे मिलकर खुशी हुई!';

  @override
  String get heardFromTitle => 'आपको हमारे बारे में कैसे पता चला?';

  @override
  String get heardFromHelp =>
      'एक टैप से हमें यह समझने में मदद मिलती है कि क्या काम कर रहा है। इसे छोड़ा भी जा सकता है।';

  @override
  String get heardFromInstagram => 'Instagram';

  @override
  String get heardFromFacebook => 'Facebook';

  @override
  String get heardFromTiktok => 'TikTok';

  @override
  String get heardFromYoutube => 'YouTube';

  @override
  String get heardFromAppStore => 'App Store / Play Store';

  @override
  String get heardFromReddit => 'Reddit';

  @override
  String get heardFromX => 'X';

  @override
  String get heardFromGithub => 'GitHub';

  @override
  String get heardFromFriend => 'एक दोस्त';

  @override
  String get heardFromSearch => 'खोज';

  @override
  String get heardFromAiAssistant => 'एक AI असिस्टेंट';

  @override
  String get heardFromOther => 'अन्य';

  @override
  String get heardFromSkip => 'छोड़ें';

  @override
  String get nameStepHint => 'आपका नाम';

  @override
  String get skillCatalogSubtitle =>
      'तैयार स्किल्स जिन्हें आपके बॉट तब लोड करते हैं जब किसी काम को उनकी ज़रूरत हो।';

  @override
  String get skillCategoryWork => 'काम';

  @override
  String get skillCategoryWriting => 'लेखन';

  @override
  String get skillCategoryResearch => 'शोध';

  @override
  String get skillCategoryData => 'डेटा';

  @override
  String get skillCategoryMoney => 'पैसा';

  @override
  String get skillCategoryBuild => 'निर्माण';

  @override
  String get skillCategoryLife => 'जीवन';

  @override
  String skillCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString स्किल्स',
      one: '$countString स्किल्स',
      zero: '0 स्किल',
    );
    return '$_temp0';
  }

  @override
  String get skillInstalledBadge => 'इंस्टॉल किया गया';

  @override
  String skillInstalledFor(String names) {
    return '$names के लिए इंस्टॉल किया गया';
  }

  @override
  String installSkillFor(String name) {
    return 'इनके लिए $name इंस्टॉल करें';
  }

  @override
  String skillUseHint(String name) {
    return 'जब कोई काम उपयुक्त हो तो बॉट इसे अपने आप लोड करते हैं, या इसका उपयोग करने के लिए चैट में /$name टाइप करें।';
  }

  @override
  String get skillInstructions => 'निर्देश';

  @override
  String get skillAlreadyEverywhere =>
      'जहाँ भी संभव हो सकता है, हर जगह इंस्टॉल हो चुका है।';

  @override
  String get gallery => 'गैलरी';

  @override
  String get galleryEmpty => 'गैलरी में कुछ भी मेल नहीं खाता।';

  @override
  String get galleryOffline =>
      'गैलरी अभी उपलब्ध नहीं है। पहले से मौजूद लुक्स और स्किल्स अभी भी यहाँ हैं।';

  @override
  String get galleryUse => 'उपयोग करें';

  @override
  String get galleryInstall => 'इंस्टॉल करें';

  @override
  String get galleryReport => 'रिपोर्ट करें';

  @override
  String get galleryShare => 'गैलरी में साझा करें';

  @override
  String galleryBy(String name) {
    return '$name द्वारा';
  }

  @override
  String get galleryFeatured => 'चुनिंदा';

  @override
  String get galleryAll => 'सभी';

  @override
  String get galleryThemes => 'थीम';

  @override
  String get gallerySchemes => 'रंग';

  @override
  String get galleryWallpapers => 'वॉलपेपर';

  @override
  String get gallerySkills => 'स्किल्स';

  @override
  String get fromGallery => 'गैलरी';

  @override
  String galleryApplied(String name) {
    return '$name उपयोग हो रहा है';
  }

  @override
  String get gallerySeeAll => 'सभी देखें';

  @override
  String get galleryInUse => 'उपयोग में';

  @override
  String galleryInstalled(String name) {
    return '$name इंस्टॉल किया गया';
  }

  @override
  String get galleryPreviewDark => 'डार्क मोड में पूर्वावलोकन';

  @override
  String get galleryPreviewLight => 'लाइट मोड में पूर्वावलोकन';

  @override
  String get galleryClearSearch => 'खोज साफ़ करें';

  @override
  String get galleryOfflineTitle => 'गैलरी ऑफ़लाइन है';

  @override
  String galleryNoMatches(String query) {
    return '“$query” से कुछ मेल नहीं खाता';
  }

  @override
  String get galleryInstructions => 'निर्देश';

  @override
  String galleryPatternOn(String pattern, String palette) {
    return '$palette पर $pattern';
  }

  @override
  String get galleryImage => 'चित्र';

  @override
  String get galleryMeshGradient => 'एक मेश ग्रेडिएंट';

  @override
  String get galleryOwnDoodles => 'अपने खुद के डूडल';

  @override
  String get galleryLightAndDark => 'लाइट और डार्क';

  @override
  String get galleryContribute =>
      'क्या कोई पसंद का लुक बनाया है? उसे साझा करें, और Casama पर हर कोई उसे यहाँ पा सकेगा।';

  @override
  String get galleryTypeTheme => 'थीम';

  @override
  String get galleryTypeScheme => 'कलर स्कीम';

  @override
  String get galleryTypeWallpaper => 'वॉलपेपर';

  @override
  String get galleryTypeSkill => 'स्किल';

  @override
  String get galleryBehindChats => 'आपकी चैट के पीछे';

  @override
  String celebrateNewBot(String name) {
    return '$name को नमस्ते कहें!';
  }

  @override
  String celebrateNewSpace(String name) {
    return '$name तैयार है!';
  }

  @override
  String get celebrateJoined => 'शुरुआत हो गई! स्पेस में आपका स्वागत है।';

  @override
  String celebrateNewRoutine(String name) {
    return '$name पूरी तरह तैयार है।';
  }

  @override
  String get fewerEffects => 'कम प्रभाव';

  @override
  String get fewerEffectsHelp => 'कोई जश्न, उछलते टैब या एनिमेटेड बॉट नहीं।';

  @override
  String get haptics => 'हैप्टिक्स';

  @override
  String get trackpadHaptics => 'ट्रैकपैड हैप्टिक्स';

  @override
  String get hapticsHelp =>
      'जब कुछ हो या किसी बॉट को आपकी ज़रूरत हो तो हल्का कंपन।';

  @override
  String get watchHaptics => 'हैप्टिक्स';

  @override
  String get settingsAppSection => 'ऐप';

  @override
  String get settingsSecuritySection => 'साइन-इन और सुरक्षा';

  @override
  String get customize => 'कस्टमाइज़ करें';

  @override
  String get customizeColors => 'रंग';

  @override
  String get appearanceCustomLook => 'कस्टम थीम';

  @override
  String get appearanceCustomHelp =>
      'आपके अपने बदलाव। इन्हें सहेज कर रखने के लिए थीम के रूप में सेव करें।';

  @override
  String get appearanceFromGallery => 'गैलरी से';

  @override
  String appearanceShowAll(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'सभी $countString दिखाएँ';
  }

  @override
  String appearanceSwitched(String name) {
    return '$name पर स्विच किया गया';
  }

  @override
  String appearanceSaved(String name) {
    return '$name को आपकी थीम में सहेजा गया';
  }

  @override
  String get appearanceAboutTheme => 'इस थीम के बारे में';

  @override
  String settingsOnDevServer(String host) {
    return 'सेटिंग्स · डेवलपमेंट सर्वर $host';
  }

  @override
  String chatPreviewYou(String text) {
    return 'आप: $text';
  }

  @override
  String get chatPreviewPhoto => 'फ़ोटो';

  @override
  String get chatPreviewVideo => 'वीडियो';

  @override
  String get chatPreviewVoice => 'वॉइस नोट';

  @override
  String get chatPreviewNone => 'अभी कोई संदेश नहीं';

  @override
  String get chatTimeYesterday => 'कल';

  @override
  String get chatDayToday => 'आज';

  @override
  String chatDayAndTime(String day, String time) {
    return '$day · $time';
  }

  @override
  String messageSentAt(String day, String time) {
    return '$day को $time';
  }

  @override
  String get anyPriority => 'कोई भी प्राथमिकता';

  @override
  String get readingAloud => 'ज़ोर से पढ़ रहा है';

  @override
  String get readAloudPreparing => 'तैयार हो रहा है…';

  @override
  String get readAloudPaused => 'रुका हुआ';

  @override
  String get stopReading => 'पढ़ना बंद करें';

  @override
  String get readAloudSpeed => 'प्लेबैक गति';

  @override
  String readAloudTimeLeft(String time) {
    return '$time शेष';
  }

  @override
  String get readAloudShowMessage => 'पढ़ा जा रहा संदेश दिखाएँ';

  @override
  String mentionOpenProfile(String name) {
    return '$name, प्रोफ़ाइल खोलें';
  }

  @override
  String get paywallSubtitle =>
      'हर महीने ज़्यादा बॉट, ज़्यादा कंप्यूटर समय और नए क्रेडिट, ताकि आपके बॉट काम करते रह सकें।';

  @override
  String get paywallPerkBots => 'बॉट';

  @override
  String get paywallPerkBotsBody => 'पूरी टीम, हर किसी के पास अपना काम।';

  @override
  String get paywallPerkComputers => 'कंप्यूटर समय';

  @override
  String get paywallPerkComputersBody =>
      'ब्राउज़ करने, कोड लिखने और बनाने के लिए बॉट को अपने खुद के कंप्यूटर मिलते हैं।';

  @override
  String get paywallPerkCredits => 'मासिक क्रेडिट';

  @override
  String get paywallPerkCreditsBody => 'मॉडल, खोज और टूल के लिए।';

  @override
  String get paywallPerkSeats => 'सीटें';

  @override
  String get paywallPerkSeatsBody => 'अपनी टीम को एक ही वर्कस्पेस में लाएँ।';

  @override
  String paywallHours(String hours) {
    return '$hours घंटे';
  }

  @override
  String get paywallWeekly => 'साप्ताहिक';

  @override
  String get paywallMonthly => 'मासिक';

  @override
  String get paywallYearly => 'वार्षिक';

  @override
  String get paywallPerMonth => '/ माह';

  @override
  String get paywallPerYear => '/ वर्ष';

  @override
  String get paywallContinue => 'जारी रखें';

  @override
  String get paywallContinueCheckout => 'चेकआउट पर जाएँ';

  @override
  String get paywallRestore => 'रीस्टोर करें';

  @override
  String get paywallFineStore =>
      'अपने आप नवीनीकृत होता है। अपनी स्टोर सेटिंग्स में कभी भी रद्द करें।';

  @override
  String get paywallFineWeb =>
      'अपने आप नवीनीकृत होता है। बिलिंग से कभी भी रद्द करें।';

  @override
  String paywallStoreDisclosure(String price, String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store':
          '$price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा। भुगतान आपके Apple Account से लिया जाता है। नवीनीकरण से कम से कम 24 घंटे पहले अपनी Apple Account सेटिंग्स में कभी भी रद्द करें।',
      'google_play':
          '$price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा। भुगतान आपके Google Play खाते से लिया जाता है। नवीनीकरण से कम से कम 24 घंटे पहले अपने Google Play खाते की सेटिंग्स में कभी भी रद्द करें।',
      'other':
          '$price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा। भुगतान आपके स्टोर खाते से लिया जाता है। नवीनीकरण से कम से कम 24 घंटे पहले अपने स्टोर खाते की सेटिंग्स में कभी भी रद्द करें।',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreDisclosureTrial(int days, String price, String store) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days दिन मुफ़्त, फिर $price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा।',
      one:
          '$days दिन मुफ़्त, फिर $price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा।',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days दिन मुफ़्त, फिर $price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा।',
      one:
          '$days दिन मुफ़्त, फिर $price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा।',
    );
    String _temp2 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days दिन मुफ़्त, फिर $price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा।',
      one:
          '$days दिन मुफ़्त, फिर $price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा।',
    );
    String _temp3 = intl.Intl.selectLogic(store, {
      'app_store':
          '$_temp0 ट्रायल समाप्त होने पर भुगतान आपके Apple Account से लिया जाता है। ट्रायल समाप्त होने से कम से कम 24 घंटे पहले अपनी Apple Account सेटिंग्स में रद्द करें और आपसे शुल्क नहीं लिया जाएगा।',
      'google_play':
          '$_temp1 ट्रायल समाप्त होने पर भुगतान आपके Google Play खाते से लिया जाता है। ट्रायल समाप्त होने से कम से कम 24 घंटे पहले अपने Google Play खाते की सेटिंग्स में रद्द करें और आपसे शुल्क नहीं लिया जाएगा।',
      'other':
          '$_temp2 ट्रायल समाप्त होने पर भुगतान आपके स्टोर खाते से लिया जाता है। ट्रायल समाप्त होने से कम से कम 24 घंटे पहले अपने स्टोर खाते की सेटिंग्स में रद्द करें और आपसे शुल्क नहीं लिया जाएगा।',
    });
    return '$_temp3';
  }

  @override
  String get paywallStartFreeTrial => 'मुफ़्त ट्रायल शुरू करें';

  @override
  String paywallTrialThenYearly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन मुफ़्त, फिर $price/वर्ष',
      one: '$days दिन मुफ़्त, फिर $price/वर्ष',
    );
    return '$_temp0';
  }

  @override
  String paywallTrialThenMonthly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन मुफ़्त, फिर $price/माह',
      one: '$days दिन मुफ़्त, फिर $price/माह',
    );
    return '$_temp0';
  }

  @override
  String paywallDisclosureWeb(String price) {
    return '$price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा। बिलिंग से कभी भी रद्द करें; अवधि समाप्त होने तक प्लान आपके पास रहता है।';
  }

  @override
  String paywallDisclosureWebTrial(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days दिन मुफ़्त, फिर $price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा।',
      one:
          '$days दिन मुफ़्त, फिर $price, जब तक आप रद्द न करें अपने आप नवीनीकृत होता रहेगा।',
    );
    return '$_temp0 ट्रायल समाप्त होने से पहले बिलिंग से रद्द करें और आपसे शुल्क नहीं लिया जाएगा।';
  }

  @override
  String paywallPriceWithPeriod(String price, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'week': '$price प्रति सप्ताह',
      'year': '$price प्रति वर्ष',
      'other': '$price प्रति माह',
    });
    return '$_temp0';
  }

  @override
  String get termsOfUse => 'उपयोग की शर्तें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get aiConsentTitle =>
      'क्या AI प्रदाताओं के साथ डेटा साझा करने की अनुमति दें?';

  @override
  String get aiConsentBody =>
      'आपको जवाब देने और काम पूरे करने के लिए, Casama नीचे दिया गया डेटा बाहरी AI प्रदाताओं को भेजता है। जब तक आप “अनुमति दें और जारी रखें” पर टैप न करें, कुछ भी नहीं भेजा जाता।';

  @override
  String get aiConsentUpdatedNotice =>
      'हमने अपने AI प्रदाताओं और डेटा की जानकारी को अपडेट किया है।';

  @override
  String get aiConsentWhatTitle => 'कौन सा डेटा भेजा जाता है';

  @override
  String get aiConsentWhat =>
      'आपके चैट संदेश, अटैच की गई फ़ाइलें और फ़ोटो, लाइव कॉल में आवाज़, बोलकर लिखने और वॉइस संदेशों की आवाज़, बॉट की मेमोरी, वे वेब पेज जो बॉट आपके लिए खोलते हैं (उनके क्लाउड कंप्यूटर पर या इस ऐप के ब्राउज़र में), आपके कनेक्ट किए ऐप्स का डेटा, और आपके चालू किए कोई भी डिवाइस कनेक्शन (कैलेंडर, संपर्क, Apple Health सारांश, जगहें, अलार्म, या Home)। पासवर्ड, कुंजियाँ और भुगतान कार्ड नंबर कभी नहीं भेजे जाते।';

  @override
  String get aiConsentWhoTitle => 'इसे कौन पाता है';

  @override
  String get aiConsentWho =>
      'Casama Cloud पर: OpenRouter अनुरोधों को DeepSeek (चैट और सारांश), Google (इमेज, ज़ोर से पढ़ना और वीडियो), OpenAI (बोलकर लिखना, वॉइस संदेश और मेमोरी खोज), और TypeSafe, Perplexity और OpenAI (सुरक्षा और कार्रवाई की जाँच) तक भेजता है। लाइव वॉइस कॉल सीधे Google Gemini Live पर जाती हैं। वेब खोज क्वेरी Parallel, Serper या DeepSeek पर जाती हैं। अपनी खुद की API कुंजी जोड़ने पर डेटा सीधे उस प्रदाता के पास जाता है।';

  @override
  String get aiConsentWhyTitle => 'यह कैसे सुरक्षित रहता है, और आपका कंट्रोल';

  @override
  String get aiConsentWhy =>
      'प्रदाता इस डेटा का उपयोग केवल आपके बॉट का जवाब तैयार करने के लिए करते हैं, AI मॉडल को ट्रेन करने या विज्ञापन दिखाने के लिए कभी नहीं, और हमारी गोपनीयता नीति में बताई गई उतनी ही सुरक्षा देते हैं। सेटिंग्स › गोपनीयता › AI प्रदाता में जाकर अनुमति कभी भी वापस ली जा सकती है।';

  @override
  String get aiConsentAgree => 'अनुमति दें और जारी रखें';

  @override
  String get aiConsentDecline => 'अस्वीकार करें और साइन आउट करें';

  @override
  String get dictationConsentTitle =>
      'क्या बोलकर लिखने का ऑडियो OpenAI को भेजें?';

  @override
  String get dictationConsentBody =>
      'आवाज़ को सटीक रूप से टेक्स्ट में बदलने के लिए, Casama आपकी वॉइस रिकॉर्डिंग OpenAI को (OpenRouter के ज़रिए) भेजता है, केवल उसे टेक्स्ट में बदलने के लिए—कभी भी AI प्रशिक्षण के लिए नहीं, हमारी गोपनीयता नीति में वर्णित समान डेटा सुरक्षा के तहत। जब तक आप सहमत न हों, कुछ भी नहीं भेजा जाता। सेटिंग्स › गोपनीयता में इसे कभी भी वापस लिया जा सकता है।';

  @override
  String get dictationConsentAgree => 'सहमत हों और बोलकर लिखें';

  @override
  String get dictationConsentNotNow => 'अभी नहीं';

  @override
  String deviceAiConsentTitle(String kind) {
    return 'क्या AI बॉट के साथ $kind साझा करें?';
  }

  @override
  String deviceAiConsentBody(String kind, String summary) {
    return 'जब किसी बॉट को $kind ($summary) पढ़ने की अनुमति दी जाए, तो वह डेटा Casama Cloud के तृतीय-पक्ष AI प्रदाताओं—OpenRouter और DeepSeek (साथ ही सुरक्षा जाँच के लिए TypeSafe, Perplexity, और OpenAI)—को भेजा जा सकता है, केवल आपके अनुरोध का जवाब देने के लिए, कभी भी AI प्रशिक्षण या विज्ञापनों के लिए नहीं, समान डेटा सुरक्षा के तहत। इसे केवल निजी मॉडल तक सीमित किया जा सकता है या कभी भी बंद किया जा सकता है।';
  }

  @override
  String get deviceAiConsentAgree => 'अनुमति दें और जारी रखें';

  @override
  String get deviceAiConsentNotNow => 'अभी नहीं';

  @override
  String get deviceSummaryCalendar => 'दैनिक इवेंट सारांश';

  @override
  String get deviceSummaryContacts => 'नाम, फ़ोन नंबर और ईमेल पते';

  @override
  String get deviceSummaryHealth =>
      'Apple Health से नींद, गतिविधि, वर्कआउट और हृदय का दैनिक सारांश—कच्चा डेटा डिवाइस पर ही रहता है और Casama कभी Apple Health में नहीं लिखता';

  @override
  String get deviceSummaryPlaces => 'नामित जगहों पर पहुँचने और निकलने का समय';

  @override
  String get deviceSummaryAlarms => 'आपके अलार्म और टाइमर';

  @override
  String get deviceSummaryHome =>
      'आपके HomeKit घर की स्थिति और आपके द्वारा मंज़ूर की जाने वाली कार्रवाइयाँ';

  @override
  String get deviceSummaryGeneric => 'आपके द्वारा चुना गया डिवाइस डेटा';

  @override
  String get watchAiConsentTitle => 'क्या AI प्रदाताओं को अनुमति दें?';

  @override
  String get watchAiConsentBody =>
      'जवाब देने के लिए, Casama आपकी आवाज़ और संदेश OpenRouter (आवाज़ से टेक्स्ट के लिए OpenAI, जवाबों के लिए DeepSeek, तथा सुरक्षा जाँच के लिए TypeSafe, Perplexity, और OpenAI) को समान डेटा सुरक्षा के तहत भेजता है, कभी भी AI प्रशिक्षण के लिए नहीं। इसे iPhone की सेटिंग्स में प्रबंधित करें।';

  @override
  String get watchAiConsentAgree => 'अनुमति दें';

  @override
  String get watchAiConsentDecline => 'अस्वीकार करें';

  @override
  String get aiConsentTile => 'AI प्रदाता';

  @override
  String get aiConsentTileOn =>
      'अनुमति है। बॉट से साझा की गई जानकारी जवाब लिखने के लिए बाहरी AI प्रदाताओं के पास जाती है।';

  @override
  String get aiConsentWithdrawQuestion =>
      'क्या AI प्रदाताओं के साथ साझा करना बंद करें?';

  @override
  String get aiConsentWithdrawBody =>
      'बॉट उनके बिना जवाब नहीं दे सकते। कुछ भी और भेजने से पहले Casama फिर से पूछेगा।';

  @override
  String get aiConsentWithdraw => 'साझा करना बंद करें';

  @override
  String get planChanged => 'प्लान बदला गया';

  @override
  String get purchasesRestored => 'खरीदारी रीस्टोर की गई';

  @override
  String get creditsAdded => 'क्रेडिट जोड़े गए';

  @override
  String get purchasePending =>
      'खरीदारी की मंज़ूरी का इंतज़ार है। मंज़ूर होते ही यह जुड़ जाएगी।';

  @override
  String get purchaseFailed =>
      'खरीदारी पूरी नहीं हो सकी, और आपसे कोई शुल्क नहीं लिया गया।';

  @override
  String get purchaseVerifyFailed =>
      'हम अभी आपकी खरीदारी की पुष्टि नहीं कर सके। इसकी अपने आप दोबारा कोशिश की जा रही है; अगर यह जल्द न दिखे, तो “खरीदारी रीस्टोर करें” पर टैप करें।';

  @override
  String paywallTitleFor(String plan) {
    return '$plan के साथ अपनी टीम बढ़ाएँ';
  }

  @override
  String paywallWelcomePlan(String plan) {
    return '$plan में आपका स्वागत है!';
  }

  @override
  String paywallMonthsFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n महीने मुफ़्त',
      one: '$n महीने मुफ़्त',
      zero: '0 महीने मुफ़्त',
    );
    return '$_temp0';
  }

  @override
  String paywallSwitchTo(String plan) {
    return '$plan पर स्विच करें';
  }

  @override
  String subscribedThroughStoreNote(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'आपने App Store के ज़रिए सदस्यता ली है। प्लान बदलने के लिए, उस डिवाइस पर App Store का उपयोग करें जिससे आपने सदस्यता ली थी।',
      'google_play': 'आपने Google Play के ज़रिए सदस्यता ली है। प्लान बदलने के लिए, उस डिवाइस पर Google Play का उपयोग करें जिससे आपने सदस्यता ली थी।',
      'other': 'आपने किसी ऐप स्टोर के ज़रिए सदस्यता ली है। प्लान बदलने के लिए, उस डिवाइस पर उसी स्टोर का उपयोग करें जिससे आपने सदस्यता ली थी।',
    });
    return '$_temp0';
  }

  @override
  String get subscribedOnWebNote =>
      'आपने वेब पर सदस्यता ली है। वेब चेकआउट से यहाँ प्लान बदलें, या अपनी सदस्यता प्रबंधित करें।';

  @override
  String get subscribedOutsideAppNote =>
      'आपकी सदस्यता का बिल इस ऐप के बाहर बनता है, इसलिए इसे यहाँ बदला नहीं जा सकता।';

  @override
  String get outOfCreditsTitle => 'आपके क्रेडिट समाप्त हो गए हैं';

  @override
  String get outOfCreditsPaidBody =>
      'क्रेडिट जोड़ने तक आपके बॉट रुके रहते हैं। App Store या Google Play के क्रेडिट पैक की समय-सीमा कभी समाप्त नहीं होती; वेब पर खरीदे गए क्रेडिट पैक 12 महीने तक चलते हैं।';

  @override
  String get outOfCreditsFreeBody =>
      'हर महीने ज़्यादा क्रेडिट, ज़्यादा बॉट और ज़्यादा कंप्यूटर समय के लिए अपग्रेड करें।';

  @override
  String get addCredits => 'क्रेडिट जोड़ें';

  @override
  String get seePlansButton => 'प्लान देखें';

  @override
  String get paywallAskAdmin =>
      'केवल वर्कस्पेस ओनर और एडमिन ही प्लान बदल सकते हैं। अपग्रेड करने के लिए उनमें से किसी से कहें।';

  @override
  String get upgradeToPro => 'Pro पर अपग्रेड करें';

  @override
  String get upgradeToProBody => 'ज़्यादा बॉट, कंप्यूटर समय और मासिक क्रेडिट।';

  @override
  String get manageTab => 'प्रबंधित करें';

  @override
  String get vitalsCpu => 'CPU';

  @override
  String get vitalsMemory => 'मेमोरी';

  @override
  String get vitalsDisk => 'डिस्क';

  @override
  String get fixItTitle => 'ठीक से काम नहीं कर रहा?';

  @override
  String get fixItSubtitle =>
      'इन्हें क्रम से आज़माएँ। हर कदम थोड़ा और आगे जाता है।';

  @override
  String get fixRestart => 'रीस्टार्ट करें';

  @override
  String get fixRestartHelp => 'लगभग 20 सेकंड · कुछ भी खोता नहीं है';

  @override
  String get fixResetSystem => 'सिस्टम रीसेट करें';

  @override
  String get fixResetSystemHelp =>
      'एकदम नया सिस्टम · आपकी फ़ाइलें बनी रहती हैं';

  @override
  String get fixErase => 'सब कुछ मिटाएँ';

  @override
  String get fixEraseHelp =>
      'बिल्कुल नए जैसा · 7 दिनों तक पहले जैसा किया जा सकता है';

  @override
  String get fixResetAction => 'रीसेट करें…';

  @override
  String get fixEraseAction => 'मिटाएँ…';

  @override
  String get computerRestarting => 'रीस्टार्ट हो रहा है…';

  @override
  String get computerRestarted =>
      'रीस्टार्ट हो गया। आपकी सभी फ़ाइलें सुरक्षित हैं।';

  @override
  String get computerUpdateTitle => 'अपडेट उपलब्ध है';

  @override
  String get computerUpdateBody =>
      'नए टूल और सुधार तैयार हैं। अपडेट करने से यह कंप्यूटर रीस्टार्ट होता है: आपकी फ़ाइलें सुरक्षित रहती हैं, खुली विंडो और चल रहे प्रोग्राम बंद हो जाते हैं।';

  @override
  String get computerUpdateBotWorking =>
      'अभी इस कंप्यूटर पर एक बॉट काम कर रहा है। अपडेट करने से वह जो कर रहा है वह रुक जाएगा।';

  @override
  String get computerUpdateNow => 'अभी अपडेट करें';

  @override
  String get computerUpdateLater => 'बाद में';

  @override
  String get computerUpdateConfirmTitle => 'क्या यह कंप्यूटर अपडेट करें?';

  @override
  String get computerUpdateMenu => 'कंप्यूटर अपडेट करें';

  @override
  String get computerUpdating => 'अपडेट हो रहा है…';

  @override
  String get computerUpdated => 'अपडेट हो गया। आपकी सभी फ़ाइलें सुरक्षित हैं।';

  @override
  String get computerUpdateBusyTitle => 'एक कमांड अभी भी चल रहा है';

  @override
  String get computerUpdateBusyBody =>
      'अभी अपडेट करने से वह रुक जाता है। इसके पूरा होने तक रुकें, या फिर भी अपडेट करें।';

  @override
  String get computerUpdateAnyway => 'फिर भी अपडेट करें';

  @override
  String resetSheetTitle(String name) {
    return '$name रीसेट करें';
  }

  @override
  String resetSheetBusy(String bots) {
    return '$bots लगभग एक मिनट तक इसका उपयोग नहीं कर सकेंगे।';
  }

  @override
  String get resetSheetBusyNone =>
      'लगभग एक मिनट तक इसका उपयोग नहीं किया जा सकेगा।';

  @override
  String get resetOptionSystem => 'सिस्टम रीसेट करें, मेरी फ़ाइलें रखें';

  @override
  String get resetOptionSystemHelp =>
      'टूटे हुए इंस्टॉल, सेटिंग्स और अटके हुए प्रोग्राम ठीक करता है।';

  @override
  String get resetOptionErase => 'सब कुछ मिटाएँ';

  @override
  String get resetOptionEraseHelp => 'बिल्कुल नए कंप्यूटर जैसा।';

  @override
  String get resetKept => 'रखा गया';

  @override
  String get resetRemoved => 'हटाया गया';

  @override
  String get resetKeptFiles => 'workspace में आपकी फ़ाइलें';

  @override
  String get resetKeptSettings => 'नाम, सेटिंग्स और बॉट';

  @override
  String get resetKeptRestorePoints => 'रीस्टोर पॉइंट';

  @override
  String get resetRemovedApps => 'आपके द्वारा इंस्टॉल किए गए ऐप्स और टूल';

  @override
  String get resetRemovedPrograms => 'चल रहे प्रोग्राम';

  @override
  String get resetRemovedCaches => 'कैश और होम फ़ोल्डर सेटिंग्स';

  @override
  String get resetRemovedFiles => 'हर फ़ाइल, workspace भी';

  @override
  String get resetSavePoint => 'पहले एक रीस्टोर पॉइंट सहेजें';

  @override
  String get resetSavePointHelp => 'ताकि 7 दिनों तक इसे पहले जैसा किया जा सके';

  @override
  String eraseTypeName(String name) {
    return 'पुष्टि करने के लिए $name टाइप करें';
  }

  @override
  String get resetConfirmSystem => 'सिस्टम रीसेट करें';

  @override
  String get resetConfirmErase => 'सब कुछ मिटाएँ';

  @override
  String get resetStepSaving => 'रीस्टोर पॉइंट सहेजा जा रहा है';

  @override
  String get resetStepWipingSystem => 'ऐप्स और सेटिंग्स हटाई जा रही हैं';

  @override
  String get resetStepWipingErase => 'हर फ़ाइल मिटाई जा रही है';

  @override
  String get resetStepRestarting => 'नया सिस्टम शुरू हो रहा है';

  @override
  String resettingStatus(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'रीसेट हो रहा है… $stepString / $totalString';
  }

  @override
  String erasingStatus(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'मिटाया जा रहा है… $stepString / $totalString';
  }

  @override
  String get resetLeaveHint =>
      'इस स्क्रीन से बाहर जाया जा सकता है। यह अपने आप चलता रहता है।';

  @override
  String get resetDone => 'नया सिस्टम तैयार है';

  @override
  String get eraseDone => 'कंप्यूटर मिटा दिया गया';

  @override
  String get resetFailed => 'रीसेट पूरा नहीं हो सका';

  @override
  String get resetUndoHint =>
      'पहले जैसा करने पर सब कुछ वैसा ही वापस आ जाता है। रीस्टोर पॉइंट 7 दिनों तक बना रहता है।';

  @override
  String get restoredPrevious => 'पहले जैसा कर दिया गया';

  @override
  String get usageThisMonth => 'इस महीने';

  @override
  String usageDuration(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$hoursString घंटे $minutesString मिनट';
  }

  @override
  String get usageCostNote =>
      'केवल इसके चालू रहने के दौरान ही शुल्क लगता है। स्लीप मोड का कोई शुल्क नहीं है।';

  @override
  String get usageNone => 'इस महीने अभी तक उपयोग नहीं हुआ';

  @override
  String get sleepTimerTitle => 'इतने समय बाद स्लीप मोड में जाता है';

  @override
  String sleepTimerMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString मिनट';
  }

  @override
  String get sleepTimerHour => '1 घंटा';

  @override
  String get sleepTimerHelp =>
      'जब बॉट काम कर रहा हो या वह आपके उपयोग में हो, तब कभी नहीं। ज़्यादा इंतज़ार से वह ज़्यादा देर चालू रहता है, जिससे लागत बढ़ जाती है।';

  @override
  String sleepTimerSaved(String label) {
    return 'बिना गतिविधि के $label बाद स्लीप मोड में जाता है';
  }

  @override
  String get storageTitle => 'स्टोरेज';

  @override
  String storageOf(String total) {
    return '$total में से';
  }

  @override
  String get storageFiles => 'आपकी फ़ाइलें';

  @override
  String get storageApps => 'ऐप्स और टूल';

  @override
  String get storageCaches => 'कैश';

  @override
  String get storageBrowser => 'ब्राउज़र';

  @override
  String get storageOther => 'अन्य';

  @override
  String get storageFree => 'खाली';

  @override
  String storageFreeUp(String size) {
    return '$size खाली करें';
  }

  @override
  String get storageNothingToClean => 'साफ़ करने के लिए कोई कैश नहीं';

  @override
  String storageFreed(String size) {
    return '$size खाली किया गया';
  }

  @override
  String get storageAsleep =>
      'यह देखने के लिए कंप्यूटर जगाएँ कि कौन सी चीज़ जगह ले रही है।';

  @override
  String get processesTitle => 'अभी चल रहा है';

  @override
  String get processesNone => 'कंप्यूटर के अलावा और कुछ नहीं चल रहा है।';

  @override
  String get processesAsleep => 'स्लीप मोड में रहते समय कुछ नहीं चलता।';

  @override
  String get processStop => 'रोकें';

  @override
  String processStopTitle(String name) {
    return 'क्या $name रोकें?';
  }

  @override
  String get processStopMessage => 'इसने जो कुछ भी सहेजा नहीं है वह खो जाएगा।';

  @override
  String processStopped(String name) {
    return '$name रोका गया';
  }

  @override
  String processLine(String duration, String cpu, String memory) {
    return '$duration · $cpu% CPU · $memory';
  }

  @override
  String get usedByTitle => 'इनके उपयोग में';

  @override
  String get usedByNone => 'अभी कोई बॉट इस कंप्यूटर का उपयोग नहीं करता।';

  @override
  String botLastActive(String when) {
    return 'सक्रिय: $when';
  }

  @override
  String get botNeverActive => 'अभी तक सक्रिय नहीं';

  @override
  String get restorePointsTitle => 'रीस्टोर पॉइंट';

  @override
  String get restorePointsNone =>
      'अभी कोई नहीं है। जोखिम भरे बदलावों से पहले बॉट एक सहेज लेते हैं।';

  @override
  String get restorePointSaveNow => 'अभी रीस्टोर पॉइंट सहेजें';

  @override
  String get restorePointSaveTitle => 'रीस्टोर पॉइंट सहेजें';

  @override
  String get restorePointDefaultLabel => 'हाथ से सहेजा गया';

  @override
  String get restorePointSaved => 'रीस्टोर पॉइंट सहेजा गया';

  @override
  String restorePointsShowAll(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'सभी $nString दिखाएँ';
  }

  @override
  String get historyTitle => 'इतिहास';

  @override
  String get historyNone => 'अभी तक कुछ नहीं हुआ है।';

  @override
  String get historyStarted => 'जागा';

  @override
  String get historySlept => 'स्लीप मोड में गया';

  @override
  String get historySleptIdle => 'स्लीप मोड में गया (कोई गतिविधि नहीं)';

  @override
  String get historyRestarted => 'रीस्टार्ट हुआ';

  @override
  String get historyReset => 'सिस्टम रीसेट किया गया';

  @override
  String get historyErased => 'सब कुछ मिटा दिया गया';

  @override
  String get historyCheckpointCreated => 'रीस्टोर पॉइंट सहेजा गया';

  @override
  String get historyCheckpointRestored => 'रीस्टोर पॉइंट रीस्टोर किया गया';

  @override
  String historyStorageCleaned(String size) {
    return '$size खाली किया गया';
  }

  @override
  String get historyStorageCleanedPlain => 'जगह खाली की गई';

  @override
  String historyProcessStopped(String name) {
    return '$name रोका गया';
  }

  @override
  String get historyUpdated => 'अपनी सेटिंग्स बदलीं';

  @override
  String get historyYou => 'आप';

  @override
  String get yourDataTitle => 'आपका डेटा';

  @override
  String get downloadAllFiles => 'सभी फ़ाइलें डाउनलोड करें';

  @override
  String get downloadAllFilesHelp =>
      'वर्कस्पेस में मौजूद हर चीज़ की .zip फ़ाइल';

  @override
  String get downloadNothing => 'अभी डाउनलोड करने के लिए कोई फ़ाइल नहीं है।';

  @override
  String get deleteComputerHelp => 'इसे और इसके रीस्टोर पॉइंट को हटाता है';

  @override
  String get manageComputer => 'प्रबंधित करें';

  @override
  String get restartComputer => 'रीस्टार्ट करें';

  @override
  String get resetComputerMenu => 'रीसेट करें…';

  @override
  String get moreFixes => 'अधिक सुधार';

  @override
  String durationMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString मिनट';
  }

  @override
  String durationHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString घंटे';
  }

  @override
  String durationDays(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString दिन';
  }

  @override
  String get remoteUpdateTitle => 'Casama को अपडेट करने का समय आ गया है';

  @override
  String get remoteUpdateBody =>
      'Casama का यह संस्करण अब समर्थित नहीं है। जारी रखने के लिए इसे अपडेट करें।';

  @override
  String get remoteUpdateNoLink =>
      'Casama का यह संस्करण अब समर्थित नहीं है। इसे वहाँ से अपडेट करें जहाँ से आपने इसे इंस्टॉल किया था।';

  @override
  String get remoteMaintenanceTitle => 'रखरखाव के लिए Casama अभी बंद है';

  @override
  String get openLink => 'खोलें';

  @override
  String get routineIdeas => 'आइडिया';

  @override
  String get routineIdeasHelp => 'किसी आइडिया से शुरू करें, फिर कुछ भी बदलें।';

  @override
  String get pluginDirectory => 'समीक्षित प्लगइन';

  @override
  String get pluginDirectoryHelp =>
      'Casama द्वारा जाँचे गए और उसी जाँचे गए संस्करण पर पिन किए गए।';

  @override
  String get pluginOrPaste => 'या GitHub लिंक से एक जोड़ें';

  @override
  String byAuthor(String name) {
    return '$name द्वारा';
  }

  @override
  String get adminAppSettings => 'App settings';

  @override
  String get adminAppSettingsHelp =>
      'Minimum versions, maintenance, announcements, feature switches and links for every app, with no release.';

  @override
  String get adminAppSettingsBadJson =>
      'That isn\'t valid JSON. Check the brackets, quotes and commas.';

  @override
  String get adminEmailCopy => 'Email words';

  @override
  String get adminEmailCopyHelp =>
      'The welcome emails and the monthly gallery picks, in your words. Leave a field out to use Casama\'s.';

  @override
  String get adminModelCatalog => 'Model catalog';

  @override
  String get adminModelCatalogHelp =>
      'Default, small, featured and test models, model prices and image prices. Anything left out uses the built-in value.';

  @override
  String get adminCostTables => 'Cost tables';

  @override
  String get adminCostTablesHelp =>
      'What voice, calls, computers and media cost, and which domains are sold. Billing uses them within a minute.';

  @override
  String get adminGuardSites => 'Browser guard sites';

  @override
  String get adminGuardSitesHelp =>
      'Sites Casama for Chrome and bots\' browsers keep out, on top of the built-in list. You can only add to it.';

  @override
  String get adminBuiltInValues => 'Built-in values';

  @override
  String get adminCallLimits => 'Call limits';

  @override
  String get adminCallLimitsHelp =>
      'Silence before a call hangs up, the longest call, warnings before a limit, and how often bots may ring someone. Values left out use the built-in ones.';

  @override
  String get paywallBillingPeriod => 'बिलिंग अवधि';

  @override
  String get paywallNotSoldTitle => 'इस सर्वर पर कोई प्लान नहीं';

  @override
  String get paywallNotSoldBody =>
      'यह सर्वर प्लान नहीं बेचता, इसलिए यहाँ अपग्रेड करने के लिए कुछ नहीं है।';

  @override
  String get paywallPlansFailedTitle => 'प्लान लोड नहीं हुए';

  @override
  String get paywallPlansFailedBody =>
      'अपना कनेक्शन जाँचें, फिर से कोशिश करें।';

  @override
  String paywallStoreEmptyTitle(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'App Store प्लान नहीं दिखा रहा है',
      'google_play': 'Google Play प्लान नहीं दिखा रहा है',
      'other': 'स्टोर प्लान नहीं दिखा रहा है',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreEmptyBody(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'पक्का करें कि आप इस डिवाइस पर App Store में साइन इन हैं, फिर से कोशिश करें।',
      'google_play': 'पक्का करें कि आप इस डिवाइस पर Google Play में साइन इन हैं, फिर से कोशिश करें।',
      'other': 'पक्का करें कि आप इस डिवाइस पर स्टोर में साइन इन हैं, फिर से कोशिश करें।',
    });
    return '$_temp0';
  }

  @override
  String paywallSaveUpTo(int pct) {
    return '$pct% तक बचाएँ';
  }

  @override
  String get paywallMostPopular => 'सबसे लोकप्रिय';

  @override
  String get paywallTaglinePlus => 'आपके और कुछ बॉट के लिए';

  @override
  String get paywallTaglinePro => 'व्यस्त बॉट और छोटी टीम के लिए';

  @override
  String get paywallTaglineMax => 'दिन भर काम करने वाले बॉट वाली टीमों के लिए';

  @override
  String get paywallPerMonthShort => '/माह';

  @override
  String paywallBilledYearly(String price) {
    return 'वार्षिक बिल $price';
  }

  @override
  String paywallWorksOutTo(String price) {
    return 'लगभग $price/माह पड़ता है';
  }

  @override
  String get paywallBilledMonthly => 'मासिक बिलिंग';

  @override
  String get paywallBilledWeekly => 'साप्ताहिक बिलिंग';

  @override
  String get paywallPerWeekShort => '/सप्ताह';

  @override
  String paywallPerWeekWorksOut(String price) {
    return 'यानी $price प्रति सप्ताह';
  }

  @override
  String get paywallBilledYearlyPlain => 'वार्षिक बिलिंग';

  @override
  String get paywallPerYearShort => '/वर्ष';

  @override
  String paywallStartTrial(int n) {
    return '$n दिन का मुफ़्त ट्रायल शुरू करें';
  }

  @override
  String paywallGetPlan(String plan) {
    return '$plan की सदस्यता लें';
  }

  @override
  String paywallPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोग',
      one: '$count लोग',
      zero: 'कोई व्यक्ति नहीं',
    );
    return '$_temp0';
  }

  @override
  String paywallFactHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString कंप्यूटर घंटे';
  }

  @override
  String paywallFactRuns(int runs, String credits) {
    final intl.NumberFormat runsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runsString = runsNumberFormat.format(runs);

    return 'प्रति माह लगभग $runsString जवाब ($credits)';
  }

  @override
  String get billingChangePlan => 'प्लान बदलें';

  @override
  String get billingChangePlanBody =>
      'मासिक या वार्षिक, हर प्लान की तुलना करें।';

  @override
  String paywallWhatYouGet(String plan) {
    return '$plan से आपको क्या मिलता है';
  }

  @override
  String get adminPricing => 'Pricing';

  @override
  String get adminCreditPacks => 'Credit packs';

  @override
  String get adminOnSale => 'On sale';

  @override
  String get adminHidden => 'Hidden';

  @override
  String get adminNoPriceLabel => 'No price label';

  @override
  String get adminPlanSaveHelp =>
      'Saving applies to every workspace on this plan straight away.';

  @override
  String get adminPackSaveHelp =>
      'Saving changes the credit pack for everyone straight away.';

  @override
  String get adminPlanName => 'Name';

  @override
  String get adminPriceLabel => 'Price label';

  @override
  String get adminPriceLabelHelp =>
      'Shown where the store has no price of its own';

  @override
  String get adminPlanActiveHelp =>
      'A hidden plan stays with the workspaces already on it.';

  @override
  String get adminCreditGate => 'Stop at zero credits';

  @override
  String get adminCreditGateHelp =>
      'Runs on Casama\'s keys stop when the workspace\'s credits run out.';

  @override
  String get adminPaywallDefault => 'Paywall opens here';

  @override
  String get adminPaywallDefaultHelp =>
      'Free workspaces start on this plan, and everyone starts on its billing period. Only one plan at a time.';

  @override
  String get adminPaywallPopular => 'Most popular';

  @override
  String get adminPaywallPopularHelp =>
      'Shows the Most popular badge on this plan\'s tier.';

  @override
  String get adminPlanSort => 'Sort order';

  @override
  String get adminPlanLimits => 'Limits';

  @override
  String get adminLimitMonthlyCredits => 'Monthly credits (USD)';

  @override
  String get adminLimitMaxBots => 'Bots';

  @override
  String get adminLimitMaxComputers => 'Computers';

  @override
  String get adminLimitComputerHours => 'Computer hours a month';

  @override
  String get adminLimitSeats => 'People';

  @override
  String get adminLimitCloudDaily => 'Cloud spend a day (USD)';

  @override
  String get adminLimitMaxRunning => 'Computers running at once';

  @override
  String get adminLimitComputerSize => 'Computer size (vCPUs and GB)';

  @override
  String get adminLimitExtraSeat => 'Extra person a month (USD)';

  @override
  String get adminLimitTrialDays => 'Trial days';

  @override
  String get adminLimitTrialCredits => 'Trial credits (USD)';

  @override
  String get adminLimitTrialHours => 'Trial computer hours';

  @override
  String get adminLimitMailAddresses => 'Bot email addresses';

  @override
  String get adminLimitMailNewDay => 'Mail to new people, a day';

  @override
  String get adminLimitMailSentDay => 'Mail sent, a day';

  @override
  String get adminLimitMailStorage => 'Mailbox size, MB';

  @override
  String get adminAddLimit => 'Add a limit';

  @override
  String get adminLimitKey => 'Limit key';

  @override
  String get adminLimitKeyInvalid =>
      'Use lowercase letters, digits and underscores';

  @override
  String get adminLimitValue => 'Value';

  @override
  String get adminStoreProducts => 'Store products';

  @override
  String get adminAppStoreId => 'App Store product id';

  @override
  String get adminGooglePlayId => 'Google Play product id';

  @override
  String get adminDodoId => 'Dodo product id';

  @override
  String get adminPackCredits => 'Credits (USD)';

  @override
  String get adminMarkup => 'Usage markup';

  @override
  String adminMarkupValue(String markup) {
    return '×$markup';
  }

  @override
  String get adminMarkupHelp => '1.3 = charge 30% over what Casama pays';

  @override
  String get adminMarkupTooLow =>
      'Use 1 or more. 1 charges exactly what Casama pays.';

  @override
  String get adminNumberInvalid => 'Enter a number of 0 or more';

  @override
  String get adminNumberPositive => 'Enter a number above 0';

  @override
  String get adminWholeNumber => 'Enter a whole number';

  @override
  String get adminNameRequired => 'Enter a name';

  @override
  String get adminPricingBillingOff =>
      'Billing is off on this server. These prices apply once it\'s on.';

  @override
  String get updatesRow => 'अपडेट';

  @override
  String get updatesRowSubtitle => 'आपके वर्कस्पेस की खबरें';

  @override
  String get updatesEmpty => 'कोई अपडेट नहीं';

  @override
  String get updatesEmptyHelp =>
      'वर्कस्पेस की सूचनाएँ और नए पेज यहाँ दिखते हैं। आपके बॉट जो भेजते हैं वह उनकी चैट में होता है।';

  @override
  String chatsNeedsYou(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n चीज़ों को आपकी ज़रूरत है',
      one: '$n चीज़ों को आपकी ज़रूरत है',
      zero: 'किसी चीज़ को आपकी ज़रूरत नहीं',
    );
    return '$_temp0';
  }

  @override
  String suggestionInTopic(String title) {
    return 'इस पर काम कर रहा है: $title';
  }

  @override
  String suggestionClosed(String title) {
    return 'अभी नहीं: $title';
  }

  @override
  String openTopic(String title) {
    return '$title खोलें';
  }

  @override
  String get newTopic => 'नया विषय';

  @override
  String get topics => 'विषय';

  @override
  String get olderTopics => 'पुराने';

  @override
  String get generalChat => 'सामान्य';

  @override
  String get allTopics => 'सभी विषय';

  @override
  String get cardSecrets => 'सीक्रेट्स';

  @override
  String get cardApproval => 'मंज़ूरी';

  @override
  String get cardTakeover => 'कंट्रोल लें';

  @override
  String get cardDevice => 'डिवाइस एक्सेस';

  @override
  String get cardSuggestion => 'सुझाव';

  @override
  String get formBack => 'पीछे';

  @override
  String get formNext => 'आगे';

  @override
  String get formSkip => 'छोड़ें';

  @override
  String formStep(int n, int total) {
    return 'सवाल $n / $total';
  }

  @override
  String get cardSuggestions => 'सुझाव';

  @override
  String suggestionsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'देखने लायक $n चीज़ें मिलीं',
      one: 'देखने लायक $n चीज़ें मिलीं',
      zero: 'देखने लायक कुछ नहीं मिला',
    );
    return '$_temp0';
  }

  @override
  String suggestionStarted(String when) {
    return 'शुरू हुआ: $when';
  }

  @override
  String get suggestionStartedPlain => 'शुरू हुआ';

  @override
  String get suggestionPutAway => 'अलग रखें';

  @override
  String get suggestionExpired => 'समय-सीमा समाप्त';

  @override
  String suggestionExpiredTitle(String title) {
    return 'समय-सीमा समाप्त: $title';
  }

  @override
  String suggestionExpiresInMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString मिनट में समाप्त',
      one: '$nString मिनट में समाप्त',
    );
    return '$_temp0';
  }

  @override
  String suggestionExpiresInHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString घंटे में समाप्त',
      one: '$nString घंटे में समाप्त',
    );
    return '$_temp0';
  }

  @override
  String suggestionsHandled(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सुझाव निपटाए गए',
      one: '$n सुझाव निपटाए गए',
      zero: 'कोई सुझाव नहीं निपटाया गया',
    );
    return '$_temp0';
  }

  @override
  String get casamaLink => 'Casama Link';

  @override
  String get linkRow => 'अपने फ़ोन पर इस सर्वर का उपयोग करें';

  @override
  String get linkIntro =>
      'इस सर्वर को ऐसा पता दें जिस पर आपका फ़ोन कहीं से भी पहुँच सके। कोई डोमेन और कोई राउटर सेटिंग्स नहीं।';

  @override
  String get linkIntroDetails =>
      'यह इस सर्वर को एक मुफ़्त Casama Cloud खाते से जोड़ता है। आपके फ़ोन का ट्रैफ़िक Cloudflare से होते हुए सीधे इस कंप्यूटर पर आता है, कभी Casama के सर्वरों से नहीं।';

  @override
  String get linkTurnOn => 'अपने फ़ोन पर उपयोग करें';

  @override
  String get linkSignupsNote =>
      'इसके चालू रहने के दौरान नए साइन-अप बंद रहते हैं। केवल वही लोग साइन इन कर सकते हैं जिनका यहाँ पहले से खाता है।';

  @override
  String get linkStepSignIn => 'इस सर्वर को लिंक करें';

  @override
  String get linkSignInBody =>
      'आपके ब्राउज़र में अभी जो पेज खुला है उस पर इस कोड को मंज़ूर करें। जाँचें कि पेज वही कोड दिखा रहा है।';

  @override
  String get linkSignInOpen => 'पेज फिर से खोलें';

  @override
  String get linkStepAddress => 'पता प्राप्त करें';

  @override
  String get linkStepRestart => 'सर्वर रीस्टार्ट करें';

  @override
  String get linkStepConnect => 'कनेक्ट करें';

  @override
  String get linkStateOnline => 'ऑनलाइन';

  @override
  String get linkStateStarting => 'शुरू हो रहा है';

  @override
  String get linkStateOffline => 'ऑफ़लाइन';

  @override
  String get linkStateAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get linkStateOff => 'बंद';

  @override
  String get linkAddress => 'पता';

  @override
  String get linkLocalAddress => 'इस कंप्यूटर पर';

  @override
  String get linkShowCode => 'साइन-इन कोड दिखाएँ';

  @override
  String get linkCheck => 'दोबारा जाँचें';

  @override
  String get linkTurnOff => 'बंद करें';

  @override
  String get linkTurnOffConfirm =>
      'क्या रिमोट एक्सेस बंद करें? पता काम करना बंद कर देता है, और जब तक आप इसे फिर से चालू न करें, फ़ोन इस सर्वर से संपर्क खो देते हैं। इसे वही पता वापस मिलता है।';

  @override
  String get linkTurningOff => 'बंद हो रहा है';

  @override
  String get linkNeedsOwner => 'केवल इस सर्वर का ओनर ही इसे चालू कर सकता है।';

  @override
  String get linkTwoStepTip =>
      'अब इस सर्वर तक इंटरनेट से पहुँचा जा सकता है। दो-चरणीय साइन-इन का मतलब है कि अनुमानित पासवर्ड पर्याप्त नहीं है।';

  @override
  String get linkProblemNotLinked =>
      'यह सर्वर Casama Cloud से लिंक नहीं है। इसे लिंक करने के लिए फिर से चालू करें।';

  @override
  String get linkProblemCloudUnreachable =>
      'अभी Casama Cloud तक नहीं पहुँचा जा सकता। अगर पता काम कर रहा था, तो वह अभी भी कर रहा है।';

  @override
  String get linkProblemKeyRejected =>
      'Casama Cloud अब इस सर्वर की कुंजी स्वीकार नहीं करता। इसे लिंक करने के लिए फिर से चालू करें।';

  @override
  String get linkProblemSuspended =>
      'Casama Cloud ने इस सर्वर के लिए रिमोट एक्सेस बंद कर दिया है।';

  @override
  String get linkProblemRemoved =>
      'यह सर्वर Casama Cloud में इसके वर्कस्पेस से हटा दिया गया था। इसे लिंक करने के लिए फिर से चालू करें।';

  @override
  String get linkProblemPlanLimit =>
      'आपका Casama Cloud प्लान कम सर्वर कनेक्ट करता है। वहाँ एक हटाएँ, या अपग्रेड करें।';

  @override
  String get linkProblemUnknownServer =>
      'Casama Cloud के पास अब इस सर्वर का पता नहीं है। इसे फिर से चालू करें।';

  @override
  String get linkProblemAddressChanged =>
      'इस सर्वर का पता बदल गया है। नया उपयोग करने के लिए इसे फिर से चालू करें।';

  @override
  String get connectProblemConnectorMissing =>
      'कनेक्टर नहीं चल रहा है। जाँचें कि Docker चल रहा है, फिर दोबारा जाँचें।';

  @override
  String get connectProblemConnectorBlocked =>
      'यह नेटवर्क कनेक्शन को ब्लॉक करता है। आमतौर पर VPN या सख्त फ़ायरवॉल इसका कारण होता है (आउटबाउंड पोर्ट 7844)।';

  @override
  String get linkProblemAddressUnanswered =>
      'सब कुछ कनेक्ट है, लेकिन पता अभी जवाब नहीं दे रहा। नए पते में एक मिनट लग सकता है।';

  @override
  String get linkServers => 'लिंक किए गए सर्वर';

  @override
  String linkServersHelp(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'आपका प्लान $limit सर्वर कनेक्ट करता है।',
      one: 'आपका प्लान $limit सर्वर कनेक्ट करता है।',
      zero: 'आपका प्लान कोई सर्वर कनेक्ट नहीं करता।',
    );
    return '$_temp0';
  }

  @override
  String get linkServersNone =>
      'अभी कोई सर्वर लिंक नहीं है। अपने खुद के सर्वर पर, सेटिंग्स खोलें, फिर Casama Link।';

  @override
  String linkServerRemoveConfirm(String name) {
    return 'क्या $name हटाएँ? इसका पता काम करना बंद कर देता है। सर्वर को बाद में फिर से लिंक किया जा सकता है।';
  }

  @override
  String get linkStatusActive => 'पता मौजूद है';

  @override
  String get linkStatusParked => 'हाल ही में नहीं दिखा';

  @override
  String get linkStatusSuspended => 'निलंबित';

  @override
  String get pairDevice => 'किसी अन्य डिवाइस पर साइन इन करें';

  @override
  String get pairDeviceRow => 'ऐसा कोड दिखाएँ जिसे आपका फ़ोन स्कैन करे';

  @override
  String get otherDevicesTitle => 'अन्य डिवाइस पर Casama प्राप्त करें';

  @override
  String get otherDevicesRowApple =>
      'iPhone, iPad, Mac, Apple Watch, Safari और वेब';

  @override
  String get otherDevicesRowAll => 'फ़ोन, घड़ी, डेस्कटॉप, ब्राउज़र और वेब';

  @override
  String get otherDevicesIntro =>
      'आपकी चैट, बॉट, मंज़ूरियाँ और लाइब्रेरी आपके सभी डिवाइस में सिंक रहती हैं।';

  @override
  String get otherDevicesScanQr =>
      'casama.ai/download खोलने के लिए अपने फ़ोन पर स्कैन करें';

  @override
  String get otherDevicesAllDownloads => 'सभी डाउनलोड';

  @override
  String get otherDevicesItemMacTitle => 'Mac';

  @override
  String get otherDevicesItemMacSubtitle => 'आपके डेस्कटॉप के लिए नेटिव Mac ऐप';

  @override
  String get otherDevicesItemIosTitle => 'iPhone और iPad';

  @override
  String get otherDevicesItemIosSubtitle =>
      'चलते-फिरते चैट, वॉइस कॉल और मंज़ूरियाँ';

  @override
  String get otherDevicesItemIosWatchTitle => 'iPhone, iPad और Apple Watch';

  @override
  String get otherDevicesItemIosAppStoreSubtitle => 'App Store पर उपलब्ध';

  @override
  String get otherDevicesItemIosDownloadSubtitle =>
      'casama.ai/download के ज़रिए उपलब्ध';

  @override
  String get otherDevicesItemIosMacTitle => 'iPhone, iPad और Mac';

  @override
  String get otherDevicesItemIosMacSubtitle => 'मोबाइल, घड़ी और Mac ऐप्स';

  @override
  String get otherDevicesItemAppleWatchTitle => 'Apple Watch';

  @override
  String get otherDevicesItemAppleWatchSubtitle =>
      'आपकी कलाई पर वॉइस सवाल, मंज़ूरियाँ और कॉम्प्लिकेशन्स';

  @override
  String get otherDevicesItemSafariTitle => 'Safari एक्सटेंशन';

  @override
  String get otherDevicesItemSafariSubtitle =>
      'सीधे Safari में किसी भी टैब के बारे में पूछें';

  @override
  String get otherDevicesItemWebTitle => 'वेब ऐप';

  @override
  String get otherDevicesItemWebSubtitle =>
      'app.casama.ai पर अपना वर्कस्पेस खोलें';

  @override
  String get otherDevicesItemWearOsTitle => 'Wear OS घड़ी';

  @override
  String get otherDevicesItemWearOsSubtitle =>
      'आपकी कलाई पर आवाज़, टाइल और मंज़ूरियाँ';

  @override
  String get otherDevicesItemAndroidTitle => 'Android और Wear OS';

  @override
  String get otherDevicesItemAndroidSubtitle =>
      'Google Play पर फ़ोन, टैबलेट और घड़ी';

  @override
  String get otherDevicesItemWindowsTitle => 'Windows';

  @override
  String get otherDevicesItemWindowsSubtitle =>
      'Microsoft Store से Casama प्राप्त करें';

  @override
  String get otherDevicesItemLinuxTitle => 'Linux';

  @override
  String get otherDevicesItemLinuxSubtitle => 'AppImage, tarball और Snap';

  @override
  String get otherDevicesItemChromeTitle => 'Chrome एक्सटेंशन';

  @override
  String get otherDevicesItemChromeSubtitle =>
      'Chrome, Brave, Arc और Vivaldi के लिए साइड पैनल';

  @override
  String get otherDevicesItemEdgeTitle => 'Edge एक्सटेंशन';

  @override
  String get otherDevicesItemEdgeSubtitle =>
      'सीधे Edge से किसी भी टैब के बारे में पूछें';

  @override
  String get otherDevicesItemEdgeFirefoxTitle => 'Edge और Firefox एक्सटेंशन';

  @override
  String get otherDevicesItemEdgeFirefoxSubtitle =>
      'Edge Add-ons और Firefox Add-ons पर उपलब्ध';

  @override
  String get otherDevicesItemFirefoxTitle => 'Firefox ऐड-ऑन';

  @override
  String get otherDevicesItemFirefoxSubtitle =>
      'डेस्कटॉप और Android पर Firefox के लिए साइडबार';

  @override
  String get webGetAppRailLabel => 'ऐप डाउनलोड करें';

  @override
  String get webGetAppSidebarMac => 'Mac ऐप डाउनलोड करें';

  @override
  String get webGetAppSidebarWindows => 'Windows ऐप डाउनलोड करें';

  @override
  String get webGetAppSidebarLinux => 'Linux ऐप डाउनलोड करें';

  @override
  String webGetAppSheetTitle(String os) {
    return '$os के लिए Casama डाउनलोड करें';
  }

  @override
  String get webGetAppSheetSubtitle =>
      'वही बॉट, चैट, फ़ाइलें और रूटीन — ज़्यादा तेज़ और हमेशा बस एक शॉर्टकट दूर।';

  @override
  String get webGetAppPerkDock =>
      'नेटिव सूचनाओं के साथ आपके डॉक में बना रहता है';

  @override
  String get webGetAppPerkBrowser => 'तेज़ ऑफ़लाइन कैश और बिल्ट-इन ऐप ब्राउज़र';

  @override
  String get webGetAppPerkComputer =>
      'अपना कंप्यूटर जोड़ें या एक क्लिक में सेल्फ़-होस्ट करें';

  @override
  String get webGetAppDownloadMac => 'Mac के लिए डाउनलोड करें';

  @override
  String get webGetAppDownloadWindows => 'Microsoft Store से पाएँ';

  @override
  String get webGetAppDownloadLinux => 'Linux के लिए डाउनलोड करें';

  @override
  String get webGetAppDownloadAndroid => 'Google Play पर पाएँ';

  @override
  String get webGetAppDownloadIosStore => 'App Store पर पाएँ';

  @override
  String get webGetAppDownloadIosBeta => 'iPhone बीटा से जुड़ें (TestFlight)';

  @override
  String get webGetAppSecondaryHomebrew => 'या Homebrew से इंस्टॉल करें';

  @override
  String get webGetAppSecondaryWindowsInstaller => 'सीधा इंस्टॉलर';

  @override
  String get webGetAppSecondarySnap => 'Snap Store से इंस्टॉल करें';

  @override
  String get webGetAppPhoneQrTitle => 'आपके फ़ोन पर भी';

  @override
  String get webGetAppPhoneQrBody =>
      'Android या iPhone पर ऐप पाने के लिए स्कैन करें और एक टैप में चरण मंज़ूर करें।';

  @override
  String get webGetAppAllPlatforms => 'सभी डिवाइस और ब्राउज़र एक्सटेंशन';

  @override
  String get webGetAppHideSidebar => 'साइडबार से छिपाएँ';

  @override
  String webNativeCardTitle(String os) {
    return '$os के लिए Casama डाउनलोड करें';
  }

  @override
  String get webNativeCardDesktopBody =>
      'नेटिव सूचनाएँ, डॉक से एक्सेस, ऑफ़लाइन स्पीड और बिल्ट-इन ब्राउज़र।';

  @override
  String get webNativeCardMobileBody =>
      'सुबह के सारांश के लिए पुश सूचनाएँ, एक टैप में मंज़ूरी और वॉइस कॉल।';

  @override
  String webNativeCardPrimary(String os) {
    return '$os ऐप डाउनलोड करें';
  }

  @override
  String get webNativeCardAllDevices => 'सभी डिवाइस';

  @override
  String get webOpenInAppLabel => 'Casama ऐप में खोलें';

  @override
  String webNotificationsNativeFallback(String os) {
    return 'या भरोसेमंद अलर्ट के लिए $os पर Casama पाएँ';
  }

  @override
  String get pairDeviceHelp =>
      'इसे अपने फ़ोन के कैमरे से स्कैन करें। या फ़ोन पर Casama में: साइन इन करें, फिर कोड स्कैन करें।';

  @override
  String get pairDeviceWarning =>
      'जो भी इसे स्कैन करता है वह आपके रूप में साइन इन हो जाता है। यह कुछ मिनटों के लिए, एक बार काम करता है।';

  @override
  String pairDeviceServer(String host) {
    return '$host में साइन इन करता है';
  }

  @override
  String get pairDeviceNewCode => 'नया कोड';

  @override
  String get pairDeviceExpired => 'इस कोड की समय-सीमा समाप्त हो गई।';

  @override
  String get pairDeviceNotReachable =>
      'यह सर्वर केवल इसी कंप्यूटर पर जवाब देता है, इसलिए अभी कोई फ़ोन इस तक नहीं पहुँच सकता।';

  @override
  String get pairDeviceNotReachableOther =>
      'इस सर्वर का पता केवल इसके अपने नेटवर्क पर काम करता है। इसे चलाने वाले से ऐसा पता माँगें जिस पर अन्य लोग पहुँच सकें।';

  @override
  String get pairDeviceCopyLink => 'लिंक कॉपी करें';

  @override
  String get pairDeviceLinkCopied =>
      'लिंक कॉपी किया गया। इसे Chrome के लिए Casama या किसी अन्य डिवाइस में पेस्ट करें।';

  @override
  String get pairDeviceConnectChrome => 'Chrome कनेक्ट करें';

  @override
  String get pairDeviceChromeDone => 'Chrome के लिए Casama साइन इन है।';

  @override
  String get pairDeviceChromeFinish =>
      'खुले हुए Chrome के लिए Casama टैब में पूरा करें।';

  @override
  String get pairDeviceChromeMissing =>
      'इस ब्राउज़र में Chrome के लिए Casama इंस्टॉल नहीं है।';

  @override
  String pairDeviceChromeFailed(String error) {
    return 'Chrome के लिए Casama साइन इन नहीं कर सका। $error';
  }

  @override
  String get scanToSignIn => 'अपने कंप्यूटर से कोड स्कैन करें';

  @override
  String get scanToSignInTitle => 'कोड स्कैन करें';

  @override
  String get scanToSignInHelp =>
      'जिस कंप्यूटर पर आप साइन इन हैं, उस पर सेटिंग्स खोलें, फिर किसी अन्य डिवाइस पर साइन इन करें।';

  @override
  String pairSignInTo(String host) {
    return 'क्या $host में साइन इन करें?';
  }

  @override
  String get pairSignInBody =>
      'यह कोड इस डिवाइस को उस खाते में साइन इन करता है जिसने इसे दिखाया था।';

  @override
  String pairSwitchServerBody(String current, String host) {
    return 'यह डिवाइस अभी $current उपयोग कर रहा है। $host में साइन इन करने से यह उस पर स्विच हो जाता है।';
  }

  @override
  String get pairSigningIn => 'साइन इन हो रहा है';

  @override
  String get pairCodeInvalid =>
      'वह कोड अब मान्य नहीं है। नया कोड दिखाएँ और फिर से स्कैन करें।';

  @override
  String get pairLinkInvalid => 'यह Casama साइन-इन कोड नहीं है।';

  @override
  String get linkServerTitle => 'सर्वर लिंक करें';

  @override
  String linkServerBody(String name) {
    return '$name आपके Casama Cloud खाते से कनेक्ट होना चाहता है।';
  }

  @override
  String get linkServerCode => 'सर्वर पर कोड';

  @override
  String get linkServerCheck =>
      'इसे तभी लिंक करें जब आपने इसे अपने सर्वर पर शुरू किया हो और यह वही कोड दिखा रहा हो।';

  @override
  String get linkServerWhat =>
      'इसे एक सार्वजनिक पता मिलता है और यह आपको सूचनाएँ भेज सकता है। यह आपके क्रेडिट खर्च नहीं कर सकता।';

  @override
  String get linkServerApprove => 'लिंक करें';

  @override
  String get linkServerDone => 'लिंक हो गया';

  @override
  String linkServerDoneBody(String name) {
    return '$name पर वापस जाएँ। यह अपने आप आगे बढ़ता है।';
  }

  @override
  String get linkServerInvalid =>
      'वह कोड अब मान्य नहीं है। अपने सर्वर पर फिर से शुरू करें।';

  @override
  String get linkServerEnterCode => 'आपके सर्वर पर दिखने वाला कोड';

  @override
  String get linkServerFind => 'खोजें';

  @override
  String get linkServerNeedAdmin =>
      'केवल वर्कस्पेस के ओनर और एडमिन ही सर्वर लिंक कर सकते हैं।';

  @override
  String get localDockerStopped =>
      'Docker नहीं चल रहा है, इसलिए आपका सर्वर रुका हुआ है';

  @override
  String get localDockerStoppedBody =>
      'आपका Casama सर्वर इस कंप्यूटर पर Docker में चलता है। Docker खोलें और सर्वर वापस आने पर Casama अपने आप फिर से कनेक्ट हो जाता है, जिसमें एक मिनट लग सकता है।';

  @override
  String get serverOfflineTitle => 'आपका सर्वर ऑफ़लाइन है';

  @override
  String get serverOfflineBody =>
      'क्या इसे चलाने वाला कंप्यूटर चालू और सक्रिय है? यह अपने आप फिर से कनेक्ट हो जाता है।';

  @override
  String get signUpsClosed =>
      'यह सर्वर नए खाते नहीं बना रहा है। यहाँ पहले से मौजूद किसी खाते से साइन इन करें।';

  @override
  String get signUpsByInvitation =>
      'यहाँ नए खाते केवल इनवाइट से बनते हैं। उसी ईमेल पते का उपयोग करें जिस पर आपको इनवाइट मिला था।';

  @override
  String get linkPrivateNotifications => 'निजी सूचनाएँ';

  @override
  String get linkPrivateNotificationsHelp =>
      'सूचनाएँ Casama Cloud के ज़रिए आपके फ़ोन तक पहुँचती हैं। इसके चालू रहने पर उनमें कोई टेक्स्ट नहीं होता और केवल \"नई गतिविधि\" लिखा होता है; बाकी जानकारी ऐप इस सर्वर से लोड करता है।';

  @override
  String get linkInvites => 'इनवाइट किए गए लोगों को साइन अप करने दें';

  @override
  String get linkInvitesHelp =>
      'बंद: कोई नया खाता नहीं बना सकता। चालू: जिन्हें ईमेल से इनवाइट भेजा जाता है वे बना सकते हैं। इसे बदलने से सर्वर रीस्टार्ट होता है।';

  @override
  String get stayAwakeTitle => 'इस कंप्यूटर को चालू रखें';

  @override
  String get stayAwakeOff => 'बंद';

  @override
  String get stayAwakePluggedIn => 'चार्जिंग में';

  @override
  String get stayAwakeLidClosed => 'ढक्कन बंद';

  @override
  String get stayAwakeHelpOff =>
      'बॉट और आपका फ़ोन इस कंप्यूटर तक तभी पहुँच सकते हैं जब यह चालू हो। «चार्जिंग में» इसे अपने आप स्लीप होने से रोकता है; «ढक्कन बंद» इसे ढक्कन बंद होने पर भी काम करता रखता है।';

  @override
  String get stayAwakeNotNeeded =>
      'जब «बॉट के लिए इस कंप्यूटर का उपयोग करें» या आपका Casama सर्वर चालू होता है, तब यह शुरू होता है।';

  @override
  String get stayAwakeHoldingPlugged =>
      'चालू: यह कंप्यूटर चार्जिंग में रहने तक स्लीप नहीं होगा। स्क्रीन फिर भी बंद हो सकती है।';

  @override
  String get stayAwakeHoldingLid =>
      'चालू: चार्जिंग में रहने तक यह कंप्यूटर ढक्कन बंद होने पर भी काम करता रहता है। चार्जर हटाते ही यह सामान्य रूप से स्लीप हो जाता है। इसे ऐसी जगह रखें जहाँ यह ठंडा रह सके।';

  @override
  String get stayAwakePaused =>
      'बैटरी पर चलने के दौरान रुका हुआ है। चार्जर लगाते ही फिर शुरू हो जाएगा।';

  @override
  String get stayAwakeNeedsApproval =>
      'ढक्कन बंद होने पर भी काम जारी रखने के लिए सिस्टम सेटिंग्ज़ → सामान्य → लॉग इन आइटम में Casama को अनुमति दें। तब तक यह केवल ढक्कन खुला होने पर ही चालू रहता है।';

  @override
  String get stayAwakeOpenLoginItems => 'लॉग इन आइटम खोलें';

  @override
  String get stayAwakeHelperMissing =>
      'Casama की यह कॉपी ढक्कन बंद होने पर काम जारी नहीं रख सकती। इसके लिए casama.ai से डाउनलोड किया गया संस्करण इस्तेमाल करें। ढक्कन खुला होने पर यह चालू रहता है।';

  @override
  String get stayAwakeFailed =>
      'इस कंप्यूटर की स्लीप सेटिंग नहीं बदली जा सकीं, इसलिए यह फिर भी स्लीप हो सकता है।';

  @override
  String get linkLiveView => 'यहाँ से दूर रहने पर लाइव व्यू';

  @override
  String get linkLiveViewIncluded =>
      'आपके प्लान में शामिल है। इस कंप्यूटर से दूर, बॉट की स्क्रीन Casama Cloud के रिले से लाइव चलती है।';

  @override
  String get linkLiveViewPlan =>
      'Casama Cloud पर Plus और उससे ऊपर के प्लान के साथ आता है। इस कंप्यूटर से दूर, आपको बॉट की स्क्रीन लगभग हर सेकंड दिखती है। इस कंप्यूटर पर यह हमेशा लाइव रहती है।';

  @override
  String get liveAwayNeedsPlan =>
      'सर्वर के कंप्यूटर से दूर रहने पर, लाइव वीडियो Casama Cloud पर Plus और उससे ऊपर के प्लान के साथ आता है। तब तक स्क्रीन लगभग हर सेकंड अपडेट होती है।';

  @override
  String get chatShareExport => 'साझा या निर्यात करें';

  @override
  String get chatShareExportHelp =>
      'इस चैट को फ़ाइल के रूप में सहेजें, या इसका केवल पढ़ने योग्य लिंक बनाएँ।';

  @override
  String get chatExportMarkdown => 'Markdown के रूप में निर्यात करें';

  @override
  String get chatExportMarkdownHelp =>
      'एक टेक्स्ट फ़ाइल जिसे कोई भी पढ़ सकता है';

  @override
  String get chatExportJson => 'JSON के रूप में निर्यात करें';

  @override
  String get chatExportJsonHelp => 'अन्य ऐप्स और स्क्रिप्ट के लिए';

  @override
  String get chatShareLink => 'केवल पढ़ने योग्य लिंक साझा करें';

  @override
  String get chatShareLinkHelp =>
      'लिंक वाला कोई भी व्यक्ति इस चैट को पढ़ सकता है';

  @override
  String get chatStopSharing => 'लिंक साझा करना बंद करें';

  @override
  String get chatStopSharingHelp => 'लिंक काम करना बंद कर देता है';

  @override
  String get chatMakePublicTitle => 'क्या यह चैट लिंक से साझा करें?';

  @override
  String get chatMakePublicBody =>
      'लिंक वाला कोई भी व्यक्ति इस चैट को वैसे ही पढ़ सकता है जैसे यह आपको दिखती है। संलग्न फ़ाइलें नाम से दिखती हैं, साझा नहीं की जातीं। इसे कभी भी बंद किया जा सकता है।';

  @override
  String get chatMakePublic => 'लिंक बनाएँ';

  @override
  String get chatLinkTitle => 'केवल पढ़ने योग्य लिंक';

  @override
  String get chatLinkBody =>
      'कॉपी किया गया। यह सर्च इंजन में सूचीबद्ध नहीं है। नया लिंक बनाने से यह वाला बंद हो जाता है।';

  @override
  String get chatSharingStopped => 'लिंक अब काम नहीं करता';

  @override
  String get creationDuplicate => 'डुप्लिकेट करें';

  @override
  String creationDuplicated(String title) {
    return 'कॉपी बनाई गई: “$title”';
  }

  @override
  String get slackInstall => 'Slack में जोड़ें';

  @override
  String slackInstallHelp(String bot) {
    return 'एक चरण में Slack वर्कस्पेस कनेक्ट करें। $bot वहाँ @mentions और सीधे संदेशों का जवाब देता है।';
  }

  @override
  String get slackInstallFinish => 'Slack में पूरा करें, फिर यहाँ वापस आएँ।';

  @override
  String get helpAndSupport => 'मदद और सहायता';

  @override
  String get helpAndSupportRow =>
      'Casama Help से पूछें, हमसे संपर्क करें, गाइड';

  @override
  String get casamaHelp => 'Casama Help';

  @override
  String get casamaHelpPitch =>
      'हमारी गाइड और आपके खाते से तुरंत जवाब। एक व्यक्ति बस एक टैप दूर है।';

  @override
  String get supportIntro =>
      'सवाल, खरीदारी में समस्या, या कुछ काम नहीं कर रहा? हमें लिखें।';

  @override
  String supportSelfHosted(String host) {
    return 'आपका वर्कस्पेस $host पर चलता है। साइन-इन, खातों और प्लान के लिए उस सर्वर को चलाने वाले से पूछें। हम ऐप से जुड़ी मदद कर सकते हैं।';
  }

  @override
  String get supportTalkToPerson => 'किसी व्यक्ति से बात करें';

  @override
  String get contactSupport => 'सहायता से संपर्क करें';

  @override
  String contactSupportRow(String email) {
    return 'हमारी टीम को $email पर लिखें';
  }

  @override
  String get sendFeedback => 'फ़ीडबैक भेजें';

  @override
  String get sendFeedbackRow =>
      'आइडिया, पसंद और नापसंद। हम हर एक को पढ़ते हैं।';

  @override
  String get feedbackHelp =>
      'हमें बताएँ कि आपको Casama से क्या करवाना है, आपको क्या पसंद है, या क्या अड़चन आई।';

  @override
  String get feedbackKindPrompt => 'किस तरह का फ़ीडबैक है?';

  @override
  String get feedbackKindIdea => 'आइडिया';

  @override
  String get feedbackKindLike => 'मुझे पसंद है';

  @override
  String get feedbackKindDislike => 'मुझे पसंद नहीं';

  @override
  String get feedbackKindConfusing => 'भ्रमपूर्ण';

  @override
  String get feedbackMessageLabel => 'आपका फ़ीडबैक';

  @override
  String get feedbackMessageHint =>
      'उदाहरण के लिए: काश मैं किसी चैट को सबसे ऊपर पिन कर सकूँ।';

  @override
  String get feedbackContactOk => 'इस बारे में मुझसे संपर्क किया जा सकता है';

  @override
  String get feedbackContactOkHelp =>
      'हम आपको कोई सवाल ईमेल कर सकते हैं, या पूरा होने पर बता सकते हैं।';

  @override
  String get feedbackNote =>
      'आपके ऐप का संस्करण और प्लान इसके साथ भेजे जाते हैं। आपके खाते या खरीदारी में समस्या है? इसके बजाय सहायता से संपर्क करें का उपयोग करें।';

  @override
  String get feedbackThanks => 'धन्यवाद! हम हर संदेश पढ़ते हैं।';

  @override
  String get adminFeedback => 'Feedback';

  @override
  String get adminFeedbackNew => 'New';

  @override
  String get adminFeedbackRead => 'Read';

  @override
  String get adminFeedbackDone => 'Done';

  @override
  String get adminFeedbackAll => 'All';

  @override
  String get adminFeedbackNone => 'No feedback here.';

  @override
  String get adminFeedbackNoMatch => 'No feedback matches your search.';

  @override
  String get adminFeedbackSearch => 'Search feedback';

  @override
  String get adminFeedbackMarkNew => 'Mark as new';

  @override
  String get adminFeedbackMarkRead => 'Mark as read';

  @override
  String get adminFeedbackMarkDone => 'Mark as done';

  @override
  String get adminFeedbackNoContact => 'Don\'t contact';

  @override
  String get adminFeedbackColMessage => 'Feedback';

  @override
  String get adminFeedbackColFrom => 'From';

  @override
  String get adminFeedbackColStatus => 'Status';

  @override
  String get adminFeedbackColSent => 'Sent';

  @override
  String get adminFeedbackCopy => 'Copy';

  @override
  String get supportIdeasBoard => 'आइडिया बोर्ड';

  @override
  String get supportIdeasBoardHelp =>
      'देखें कि दूसरों ने क्या माँगा है, और आगे जो चाहिए उसके लिए वोट करें';

  @override
  String get adminFeedbackPublish => 'Post to ideas board';

  @override
  String get adminFeedbackPublishHelp =>
      'Write it as an idea anyone can read. The sender\'s name and details aren\'t posted.';

  @override
  String get adminFeedbackPublishTitleLabel => 'Title';

  @override
  String get adminFeedbackPublishTextLabel => 'Description';

  @override
  String get adminFeedbackPublished => 'Posted to the ideas board';

  @override
  String get adminFeedbackOpenIdea => 'Open on ideas board';

  @override
  String get adminFeedbackOnBoard => 'On the board';

  @override
  String get contactSupportHelp =>
      'हमें बताएँ कि क्या हो रहा है। हम ईमेल से जवाब देंगे।';

  @override
  String get contactSupportHelpMail =>
      'हमें बताएँ कि क्या हो रहा है। इससे विवरण के साथ आपका ईमेल ऐप खुल जाता है।';

  @override
  String get supportSend => 'भेजें';

  @override
  String get supportWriteEmail => 'ईमेल खोलें';

  @override
  String get supportTopicPrompt => 'यह किस बारे में है?';

  @override
  String get supportTopicBilling => 'बिलिंग और खरीदारी';

  @override
  String get supportTopicBroken => 'कुछ काम नहीं कर रहा है';

  @override
  String get supportTopicAccount => 'खाता और साइन-इन';

  @override
  String get supportTopicQuestion => 'कोई सवाल या आइडिया';

  @override
  String get supportTopicOther => 'कुछ और';

  @override
  String get supportMessageLabel => 'आपका संदेश';

  @override
  String get supportMessageHint => 'क्या हुआ, और आपको किस नतीजे की उम्मीद थी?';

  @override
  String get supportMessageMore =>
      'एक या दो वाक्य जोड़ें: उस समय क्या किया जा रहा था और क्या गलत हुआ।';

  @override
  String get supportIncludeChat => 'Casama Help के साथ मेरी बातचीत शामिल करें';

  @override
  String get supportIncludeChatHelp => 'ताकि आपको इसे दोबारा न समझाना पड़े।';

  @override
  String get supportDetailsNote =>
      'हम आपके ऐप का संस्करण तथा आपके वर्कस्पेस और खाते की ID जोड़ते हैं ताकि आपका खाता मिल सके। आपकी चैट कभी नहीं।';

  @override
  String get supportSentTitle => 'संदेश भेजा गया';

  @override
  String supportSentBody(String email, String reference) {
    return 'हम $email पर जवाब देंगे। आपका संदर्भ नंबर $reference है।';
  }

  @override
  String supportNoMailApp(String email) {
    return 'कोई ईमेल ऐप नहीं मिला, इसलिए हमने आपका संदेश कॉपी कर लिया है। इसे $email को भेजने वाले ईमेल में पेस्ट करें।';
  }

  @override
  String get supportGuides => 'गाइड और अक्सर पूछे जाने वाले सवाल';

  @override
  String get supportGuidesHelp => 'Casama में हर चीज़ के लिए चरण-दर-चरण मदद';

  @override
  String get introVideoTitle => 'देखें कि Casama कैसे काम करता है';

  @override
  String get introVideoSubtitle => 'डेढ़ मिनट का वीडियो';

  @override
  String get supportIntroVideo => 'परिचय वीडियो देखें';

  @override
  String get introVideoFailed =>
      'वीडियो नहीं चल सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get introVideoOnYoutube => 'YouTube पर देखें';

  @override
  String get introVideoReplay => 'रीप्ले';

  @override
  String get supportIntroVideoHelp =>
      'डेढ़ मिनट में देखें कि Casama क्या कर सकता है';

  @override
  String get supportRate => 'Casama को रेट करें';

  @override
  String get supportRateHelp =>
      'स्टोर पेज पर दूसरों को बताएँ कि आपको यह कैसा लगा';

  @override
  String get supportIds => 'सहायता ID';

  @override
  String get supportIdsHelp =>
      'सहायता टीम ये ID माँग सकती है। इनसे आपका खाता और खरीदारियाँ मिलती हैं, और इनसे किसी को कोई पहुँच नहीं मिलती।';

  @override
  String supportWorkspaceId(String name) {
    return 'वर्कस्पेस ID · $name';
  }

  @override
  String get supportWorkspaceIdHelp =>
      'App Store और Google Play में आपकी खरीदारी ID भी';

  @override
  String get supportAccountId => 'खाता ID';

  @override
  String get supportCopyAll => 'सभी विवरण कॉपी करें';

  @override
  String get supportCopyAllHelp =>
      'संदेश में पेस्ट करने के लिए ऐप वर्ज़न, प्लेटफ़ॉर्म और ID';

  @override
  String get supportNewChat => 'नई बातचीत';

  @override
  String get supportAskHint => 'Casama के बारे में कुछ भी पूछें';

  @override
  String get supportAiNote =>
      'Casama Help एक AI है और इससे गलतियाँ हो सकती हैं। यह आपका प्लान और बॉट की त्रुटियाँ देखता है, आपकी चैट नहीं।';

  @override
  String get supportGreeting =>
      'नमस्ते! मैं Casama Help हूँ। मुझसे Casama, अपने प्लान या अपनी किसी समस्या के बारे में पूछें। अगर मैं इसे ठीक न कर सकूँ, तो इसे हमारी सहायता टीम को भेज दिया जाएगा।';

  @override
  String get supportStarterPurchase => 'मेरी खरीदारी पूरी नहीं हुई';

  @override
  String get supportStarterCancel => 'मैं अपना प्लान कैसे रद्द करूँ?';

  @override
  String get supportStarterBot => 'मेरा बॉट जवाब नहीं दे रहा है';

  @override
  String get supportStarterHowTo => 'मेरे बॉट क्या कर सकते हैं?';

  @override
  String get supportAskPerson => 'किसी व्यक्ति से पूछें';

  @override
  String get supportHandoffTitle => 'यह हमारी सहायता टीम को भेजें?';

  @override
  String get supportHandoffButton => 'समीक्षा करें और भेजें';

  @override
  String get supportThinking => 'जाँच हो रही है…';

  @override
  String get supportAssistantError =>
      'Casama Help जवाब नहीं दे सका। फिर से कोशिश करें, या किसी व्यक्ति से पूछें।';

  @override
  String get supportAssistantLimit =>
      'Casama Help अभी और जवाब नहीं दे सकता। कोई व्यक्ति मदद कर सकता है।';

  @override
  String get purchaseHelp => 'खरीदारी में परेशानी है? मदद लें';

  @override
  String get adminReports => 'Reports';

  @override
  String get adminSupport => 'Support';

  @override
  String get report => 'रिपोर्ट करें';

  @override
  String get reportAndBlock => 'रिपोर्ट करें और ब्लॉक करें';

  @override
  String get reportReply => 'जवाब की रिपोर्ट करें';

  @override
  String get reportBot => 'बॉट की रिपोर्ट करें';

  @override
  String get reportBotRow => 'इसके नाम, विवरण या जवाबों में कुछ ठीक नहीं है';

  @override
  String get reportPerson => 'व्यक्ति की रिपोर्ट करें';

  @override
  String get reportGalleryItem => 'गैलरी आइटम की रिपोर्ट करें';

  @override
  String get reportGalleryRequest => 'अनुरोध की रिपोर्ट करें';

  @override
  String get reportWorkspace => 'वर्कस्पेस की रिपोर्ट करें';

  @override
  String get reportHelp =>
      'इस सर्वर को चलाने वालों को बताएँ कि क्या गलत है। वे हर रिपोर्ट की समीक्षा करते हैं।';

  @override
  String get reportPersonHelp =>
      'इस सर्वर को चलाने वालों को बताएँ कि क्या हुआ। हम आपके लिए इस व्यक्ति को ब्लॉक भी कर देंगे।';

  @override
  String get reportNote => 'कुछ और जो उन्हें पता होना चाहिए (वैकल्पिक)';

  @override
  String reportAlsoBlock(String name) {
    return '$name को ब्लॉक भी करें';
  }

  @override
  String get reportSent => 'धन्यवाद। आपकी रिपोर्ट समीक्षा के लिए भेज दी गई है।';

  @override
  String get reportReasonSpam => 'स्पैम या धोखाधड़ी';

  @override
  String get reportReasonSexual => 'यौन सामग्री';

  @override
  String get reportReasonViolence => 'हिंसा या धमकियाँ';

  @override
  String get reportReasonHarassment => 'उत्पीड़न या नफ़रत';

  @override
  String get reportReasonIllegal => 'ग़ैर-क़ानूनी या ख़तरनाक';

  @override
  String get reportReasonImpersonation => 'किसी और के होने का नाटक करना';

  @override
  String get reportReasonOther => 'कुछ और';

  @override
  String get thisPerson => 'इस व्यक्ति को';

  @override
  String blockPerson(String name) {
    return '$name को ब्लॉक करें';
  }

  @override
  String blocked(String name) {
    return '$name ब्लॉक है';
  }

  @override
  String get blockHelp =>
      'ब्लॉक किए गए लोग आपको किसी वर्कस्पेस में आमंत्रित नहीं कर सकते, और उनसे आपको कोई संदेश नहीं मिलेगा।';

  @override
  String get blockedPeople => 'ब्लॉक किए गए लोग';

  @override
  String get blockedPeopleRow =>
      'वे लोग जो आपको आमंत्रित नहीं कर सकते या आपसे संपर्क नहीं कर सकते';

  @override
  String get noBlockedPeople => 'कोई भी ब्लॉक नहीं है';

  @override
  String get unblock => 'अनब्लॉक करें';

  @override
  String get emailTips => 'ईमेल से सुझाव और समाचार';

  @override
  String get emailTipsHelp =>
      'शुरुआत करने के सुझाव और कभी-कभार अपडेट। आपके प्लान और खाते से जुड़े ईमेल हमेशा आते हैं।';

  @override
  String get reportsInApp => 'ऐप में रिपोर्ट की गई';

  @override
  String get reportsNone =>
      'कोई खुली रिपोर्ट नहीं है। लोग ऐप से जो रिपोर्ट भेजते हैं वे यहाँ दिखती हैं।';

  @override
  String get reportsPublicLinks => 'रिपोर्ट किए गए सार्वजनिक लिंक';

  @override
  String get reportsNoLinks => 'कोई सार्वजनिक लिंक रिपोर्ट नहीं किया गया है।';

  @override
  String reportsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिपोर्ट',
      one: '$count रिपोर्ट',
      zero: 'कोई रिपोर्ट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get reportsTakeDown => 'हटाएँ';

  @override
  String get reportsRestore => 'वापस लाएँ';

  @override
  String get reportKindReply => 'बॉट का जवाब';

  @override
  String get reportKindBot => 'बॉट';

  @override
  String get reportKindPerson => 'व्यक्ति';

  @override
  String get reportKindGallery => 'गैलरी आइटम';

  @override
  String get reportKindWorkspace => 'वर्कस्पेस';

  @override
  String get reportMarkActioned => 'निपटाया गया';

  @override
  String reportSuspendWorkspace(String name) {
    return '$name वर्कस्पेस को निलंबित करें';
  }

  @override
  String get reportDismiss => 'ख़ारिज करें: कुछ गलत नहीं';

  @override
  String get supportWebTitle => 'वेबसाइट Casama Help';

  @override
  String get supportWebOn => 'चालू';

  @override
  String get supportWebOff => 'बंद';

  @override
  String supportWebPaused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count IP पते रुके हुए',
      one: '$count IP पता रुका हुआ',
      zero: 'कोई IP पता रुका नहीं है',
    );
    return '$_temp0';
  }

  @override
  String supportWebGaps(int count) {
    return 'बिना जवाब वाले $count सवाल दिखाएँ';
  }

  @override
  String get ticketsOpen => 'खुले';

  @override
  String get ticketsClosed => 'बंद';

  @override
  String get ticketsAll => 'सभी';

  @override
  String get ticketsNone => 'यहाँ कोई संदेश नहीं है।';

  @override
  String get ticketClose => 'बंद करें';

  @override
  String get ticketReopen => 'फिर से खोलें';

  @override
  String get serviceStatus => 'स्थिति';

  @override
  String get supportStatus => 'Casama Cloud की स्थिति';

  @override
  String get supportStatusHelp => 'जाँचें कि अभी कुछ बंद तो नहीं है';

  @override
  String get galleryChatSuggestionLabel => 'गैलरी से';

  @override
  String get galleryChatAdd => 'जोड़ें';

  @override
  String galleryChatAdded(String name) {
    return '$name जोड़ा गया';
  }

  @override
  String galleryChatReads(String things) {
    return 'पढ़ता है: $things';
  }

  @override
  String get galleryChatRunsCode => 'कोड चलाता है';

  @override
  String get galleryChatComputer => 'कंप्यूटर का उपयोग करता है';

  @override
  String galleryChatNeeds(String apps) {
    return 'ज़रूरत है: $apps';
  }

  @override
  String get galleryChatDraftLabel => 'स्किल ड्राफ़्ट';

  @override
  String get galleryChatShowInstructions => 'निर्देश दिखाएँ';

  @override
  String get galleryChatHideInstructions => 'निर्देश छिपाएँ';

  @override
  String get galleryChatSaveSkill => 'मेरे स्किल्स में सहेजें';

  @override
  String get galleryChatSaved => 'सहेजा गया';

  @override
  String get galleryChatSavedSkill => 'आपके स्किल्स में सहेजा गया';

  @override
  String get galleryChatSubmit => 'गैलरी में सबमिट करें';

  @override
  String galleryChatSubmitTitle(String name) {
    return '$name को गैलरी में सबमिट करें?';
  }

  @override
  String get galleryChatSubmitBody =>
      'पहले एक मेंटेनर इसकी समीक्षा करता है। शामिल होने के बाद कोई भी इसे ढूँढकर उपयोग कर सकता है। लेखक के रूप में आपका डिस्प्ले नाम दिखता है, आपका ईमेल कभी नहीं।';

  @override
  String get galleryChatSent => 'भेजा गया';

  @override
  String get galleryChatSubmitted => 'समीक्षा के लिए गैलरी में भेजा गया';

  @override
  String get galleryChatSubmissionsOff =>
      'यह सर्वर गैलरी सबमिशन स्वीकार नहीं करता।';

  @override
  String get galleryPicksTitle => 'आपके लिए चुने गए';

  @override
  String get galleryPicksHelp =>
      'उपयुक्त स्किल्स, ऐप्स और रूटीन के एक सेट से शुरुआत करें। बाद में कुछ भी बदला जा सकता है।';

  @override
  String get galleryPicksAdd => 'यह सेट जोड़ें';

  @override
  String get galleryPicksSkip => 'अभी के लिए छोड़ें';

  @override
  String galleryPicksAddNamed(String name) {
    return '$name जोड़ें';
  }

  @override
  String get galleryPicksBestMatch => 'सबसे उपयुक्त';

  @override
  String get galleryPicksInside => 'अंदर क्या है';

  @override
  String galleryPicksBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बॉट',
      one: '$count बॉट',
      zero: '0 बॉट',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्किल्स',
      one: '$count स्किल',
      zero: '0 स्किल',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रूटीन',
      one: '$count रूटीन',
      zero: '0 रूटीन',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऐप्स',
      one: '$count ऐप',
      zero: '0 ऐप',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksPlugins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्लगइन',
      one: '$count प्लगइन',
      zero: '0 प्लगइन',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लुक्स',
      one: '$count लुक',
      zero: '0 लुक',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksAdded(String name) {
    return '$name जोड़ा गया';
  }

  @override
  String galleryPicksAddedNeedsApps(String name, String apps) {
    return '$name जोड़ा गया। पूरा करने के लिए ऐप्स में $apps कनेक्ट करें।';
  }

  @override
  String galleryPicksPending(String name) {
    return 'जोड़े जाने से पहले एक एडमिन $name की जाँच करेगा।';
  }

  @override
  String get galleryPolicyTitle => 'गैलरी';

  @override
  String get galleryPolicyRow => 'यहाँ के लोग गैलरी से क्या जोड़ सकते हैं';

  @override
  String get galleryPolicyMode => 'कौन जोड़ सकता है';

  @override
  String get galleryPolicyOpen => 'खुला';

  @override
  String get galleryPolicyOpenHelp =>
      'यहाँ कोई भी व्यक्ति ऐसा कुछ भी जोड़ सकता है जो ब्लॉक न हो।';

  @override
  String get galleryPolicyApproval => 'पहले पूछें';

  @override
  String get galleryPolicyApprovalHelp =>
      'नीचे चुनी गई चीज़ों को जोड़ने से पहले एडमिन से पूछा जाता है।';

  @override
  String get galleryPolicyAllowlist => 'केवल अनुमत';

  @override
  String get galleryPolicyAllowlistHelp =>
      'लोग केवल वही जोड़ सकते हैं जो अनुमत सूची में है।';

  @override
  String get galleryPolicyApprovalFor => 'इनके लिए पहले पूछें';

  @override
  String get galleryPolicyRunsCode => 'वे चीज़ें जो कोड चलाती हैं';

  @override
  String get galleryPolicyApps => 'वे चीज़ें जो ऐप्स कनेक्ट करती हैं';

  @override
  String get galleryPolicyAll => 'सब कुछ';

  @override
  String get galleryPolicyAllowed => 'अनुमत';

  @override
  String get galleryPolicyAllowedHelp =>
      'बिना पूछे जोड़ा जाता है। “केवल अनुमत” के साथ लोग केवल इन्हीं को जोड़ सकते हैं।';

  @override
  String get galleryPolicyBlocked => 'ब्लॉक किया गया';

  @override
  String get galleryPolicyBlockedHelp => 'यहाँ कोई भी इन्हें नहीं जोड़ सकता।';

  @override
  String get galleryPolicyAddItem => 'गैलरी से जोड़ें';

  @override
  String get galleryPolicyNone => 'अभी कुछ नहीं';

  @override
  String get galleryPolicySearch => 'गैलरी में खोजें';

  @override
  String get galleryPolicyNoResults => 'गैलरी में कुछ भी मेल नहीं खाता।';

  @override
  String get galleryPolicySaved => 'गैलरी नियम सहेजे गए';

  @override
  String galleryPolicyRemove(String name) {
    return '$name हटाएँ';
  }

  @override
  String get galleryPolicyAdminsOnly => 'केवल एडमिन और ओनर इसे बदल सकते हैं।';

  @override
  String get galleryPolicyWaiting => 'मंज़ूरी की प्रतीक्षा में';

  @override
  String galleryPolicyRequestedBy(String name) {
    return '$name ने पूछा';
  }

  @override
  String get galleryPolicyApprove => 'मंज़ूर करें';

  @override
  String get galleryPolicyDecline => 'अस्वीकार करें';

  @override
  String galleryPolicyApproved(String name) {
    return '$name मंज़ूर करके जोड़ा गया';
  }

  @override
  String galleryPolicyDeclined(String name) {
    return '$name अस्वीकार किया गया';
  }

  @override
  String galleryPolicyApproveFailed(String name, String error) {
    return 'मंज़ूर हो गया, लेकिन $name जोड़ा नहीं जा सका। $error';
  }

  @override
  String get galleryDigestEmails => 'मासिक गैलरी चयन';

  @override
  String get galleryDigestHelp =>
      'आपके उपयोग के हिसाब से हर महीने एक बार छह तक नए स्किल्स, ऐप्स और रूटीन।';

  @override
  String get newsletterTitle => 'Casama का मासिक ईमेल';

  @override
  String get newsletterHelp =>
      'क्या नया है और आगे क्या है, महीने में ज़्यादा से ज़्यादा एक बार।';

  @override
  String get newsletterSignUp =>
      'मुझे Casama का मासिक ईमेल भेजें: क्या नया है और आगे क्या है, महीने में ज़्यादा से ज़्यादा एक बार।';

  @override
  String get newsletterCardTitle => 'Casama का मासिक ईमेल पाएँ?';

  @override
  String get newsletterCardBody =>
      'क्या नया है और आगे क्या है, महीने में ज़्यादा से ज़्यादा एक बार। कभी भी बंद करें।';

  @override
  String get newsletterCardYes => 'हाँ, भेजें';

  @override
  String get newsletterCardNo => 'नहीं, धन्यवाद';

  @override
  String get newsletterCardDone =>
      'आपका नाम सूची में जुड़ गया है। सेटिंग्स में जाकर इसे कभी भी बंद करें।';

  @override
  String get galleryKindApp => 'ऐप';

  @override
  String get galleryKindApps => 'ऐप्स';

  @override
  String get galleryKindBot => 'तैयार बॉट';

  @override
  String get galleryKindBots => 'तैयार बॉट';

  @override
  String get galleryKindRoutine => 'रूटीन';

  @override
  String get galleryKindRoutines => 'रूटीन';

  @override
  String get galleryKindPlugin => 'प्लगइन';

  @override
  String get galleryKindPlugins => 'प्लगइन';

  @override
  String get galleryKindSet => 'तैयार सेट';

  @override
  String get galleryKindSets => 'तैयार सेट';

  @override
  String get galleryTabBrowse => 'देखें';

  @override
  String get galleryTabInstalled => 'इंस्टॉल किए गए';

  @override
  String get gallerySearchEverything => 'सब कुछ खोजें';

  @override
  String get galleryNewBadge => 'नया';

  @override
  String get galleryRowPicks => 'चुने हुए';

  @override
  String get galleryRowNew => 'नए';

  @override
  String get galleryRowTrending => 'इस सप्ताह ट्रेंडिंग';

  @override
  String get galleryRowMostUsed => 'सबसे ज़्यादा उपयोग किए गए';

  @override
  String get galleryRowWorksWith => 'आपके सेटअप के साथ काम करता है';

  @override
  String get galleryRowSets => 'तैयार सेट';

  @override
  String get galleryRowSeasonal => 'इस समय के लिए';

  @override
  String get galleryFilterFree => 'निःशुल्क';

  @override
  String get galleryFilterPlan => 'क्रेडिट उपयोग करता है';

  @override
  String get galleryFilterSelfHosted => 'सेल्फ़-होस्टेड पर चलता है';

  @override
  String get galleryFilterComputer => 'कंप्यूटर की ज़रूरत है';

  @override
  String get galleryNoFilterMatches => 'इन फ़िल्टर से कुछ मेल नहीं खाता';

  @override
  String get galleryClearFilters => 'फ़िल्टर साफ़ करें';

  @override
  String get galleryRequestThis => 'इसका अनुरोध करें';

  @override
  String get galleryAskCasama => 'Casama से इसे बनाने को कहें';

  @override
  String galleryAskPrompt(String query) {
    return 'मेरे लिए इसके लिए कुछ बनाएँ: $query';
  }

  @override
  String get galleryAccessTitle => 'यह क्या देख और बदल सकता है';

  @override
  String galleryAccessReads(String things) {
    return 'पढ़ता है: $things';
  }

  @override
  String get galleryAccessRunsCode => 'कोड चलाता है';

  @override
  String get galleryAccessComputer => 'कंप्यूटर का उपयोग करता है';

  @override
  String get galleryAccessNothing =>
      'आपकी कोई भी चीज़ न पढ़ता है और न बदलता है';

  @override
  String get galleryCreditsNone => 'कोई क्रेडिट उपयोग नहीं करता';

  @override
  String get galleryCreditsLow => 'कम क्रेडिट उपयोग करता है';

  @override
  String get galleryCreditsMedium => 'कुछ क्रेडिट उपयोग करता है';

  @override
  String get galleryCreditsHigh => 'ज़्यादा क्रेडिट उपयोग करता है';

  @override
  String get galleryTryIt => 'आज़माएँ';

  @override
  String galleryUsedBy(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown लोगों ने उपयोग किया',
      one: '$shown लोगों ने उपयोग किया',
      zero: '0 लोगों ने उपयोग किया',
    );
    return '$_temp0';
  }

  @override
  String galleryRunsFinish(int percent) {
    return '$percent% रन पूरे होते हैं';
  }

  @override
  String get galleryAbout => 'जानकारी';

  @override
  String get galleryMadeByCasama => 'Casama द्वारा बनाया गया';

  @override
  String get galleryMadeByCommunity => 'समुदाय द्वारा बनाया गया';

  @override
  String get galleryMadeReviewed => 'समीक्षित';

  @override
  String get galleryReviewedHelp => 'इस वर्ज़न के लिए इसके टेस्ट पास हो गए';

  @override
  String galleryMoreFrom(String name) {
    return '$name की ओर से और देखें';
  }

  @override
  String galleryVersion(int version) {
    return 'वर्ज़न $version';
  }

  @override
  String galleryUpdatedOn(String date) {
    return '$date को अपडेट किया गया';
  }

  @override
  String galleryRemixOf(String name) {
    return '$name का रीमिक्स';
  }

  @override
  String galleryChangesTitle(String name) {
    return '$name में क्या बदला';
  }

  @override
  String get galleryBreaking => 'अलग तरह से काम करता है';

  @override
  String galleryAuthorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'गैलरी में $count आइटम',
      one: 'गैलरी में $count आइटम',
      zero: 'गैलरी में कोई आइटम नहीं',
    );
    return '$_temp0';
  }

  @override
  String get galleryAuthorEmpty =>
      'इस लेखक की ओर से अभी गैलरी में कुछ नहीं है।';

  @override
  String get galleryInstalledWorkspace => 'इस वर्कस्पेस में';

  @override
  String get galleryInstalledDevice => 'इस डिवाइस पर लुक्स';

  @override
  String get galleryInstalledEmptyTitle => 'अभी कुछ जोड़ा नहीं गया है';

  @override
  String get galleryInstalledEmpty =>
      'गैलरी से जोड़े गए स्किल्स, ऐप्स, रूटीन और लुक्स अपडेट्स के साथ यहाँ दिखते हैं।';

  @override
  String get galleryInstalledError => 'इंस्टॉल की गई चीज़ें लोड नहीं हो सकीं।';

  @override
  String galleryUpdatesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपडेट',
      one: '$count अपडेट',
      zero: 'कोई अपडेट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get galleryUpdate => 'अपडेट करें';

  @override
  String galleryUpdated(String name) {
    return '$name अपडेट हो गया';
  }

  @override
  String galleryUpdateFromTo(int from, int to) {
    return 'वर्ज़न $from → $to';
  }

  @override
  String galleryUpdateAskTitle(String name) {
    return '$name अपडेट करें?';
  }

  @override
  String get galleryUpdateAccessHelp =>
      'नया वर्ज़न आपके पास मौजूद वर्ज़न से ज़्यादा काम कर सकता है:';

  @override
  String get galleryUpdateBreakingHelp =>
      'नया वर्ज़न अलग तरह से काम करता है, इसलिए अपडेट के बाद इसे जाँच लें।';

  @override
  String galleryUpdateNowReads(String things) {
    return 'अब पढ़ता है: $things';
  }

  @override
  String galleryUpdateNowWrites(String action) {
    return 'अब कर सकता है: $action';
  }

  @override
  String get galleryUpdateNowRunsCode => 'अब कोड चलाता है';

  @override
  String get galleryUpdateNowComputer => 'अब कंप्यूटर का उपयोग करता है';

  @override
  String get galleryRemove => 'हटाएँ';

  @override
  String galleryRemoveTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get galleryRemoveHelp =>
      'इसे इस वर्कस्पेस से हटा दिया गया है। इसे गैलरी से फिर से जोड़ा जा सकता है।';

  @override
  String galleryRemoved(String name) {
    return '$name हटाया गया';
  }

  @override
  String get galleryRetired => 'अब गैलरी में नहीं है';

  @override
  String get galleryRetiredReplaced =>
      'अब गैलरी में नहीं है; इसका विकल्प उपलब्ध है';

  @override
  String get gallerySeeReplacement => 'विकल्प देखें';

  @override
  String get galleryForgetLook => 'इस सूची से हटाएँ';

  @override
  String galleryWizardTitle(String name) {
    return '$name जोड़ें';
  }

  @override
  String get galleryWizardAdd => 'जोड़ें';

  @override
  String get galleryWizardRequired => 'इसे भरें';

  @override
  String galleryWizardSetIncludes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम शामिल',
      one: '$count आइटम शामिल',
      zero: 'कोई आइटम शामिल नहीं',
    );
    return '$_temp0';
  }

  @override
  String get galleryWizardNeeds => 'इसे किस चीज़ की ज़रूरत है';

  @override
  String galleryWizardNeedsSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्किल्स, आपके लिए जोड़े गए',
      one: '$count स्किल, आपके लिए जोड़े गए',
      zero: 'कोई स्किल नहीं',
    );
    return '$_temp0';
  }

  @override
  String galleryWizardNeedsApps(String apps) {
    return 'कनेक्ट करने के लिए ऐप्स: $apps';
  }

  @override
  String get galleryWizardBot => 'किस बॉट में जोड़ें';

  @override
  String get galleryWizardPickBot => 'एक बॉट चुनें';

  @override
  String get galleryWizardSetBotHelp =>
      'जहाँ इस सेट के रूटीन जाते हैं। बिना बॉट के इन्हें छोड़ दिया जाता है।';

  @override
  String get galleryWizardSetNotAdded => 'नहीं जोड़ा गया';

  @override
  String get galleryWizardNeedsTitle => 'अपने ऐप्स कनेक्ट करें';

  @override
  String galleryWizardNeedsHelp(String name) {
    return 'ये कनेक्ट होने के बाद $name काम करता है।';
  }

  @override
  String get galleryWizardSkillAdded => 'जोड़ा गया';

  @override
  String get galleryWizardConnected => 'कनेक्ट है';

  @override
  String get galleryWizardConnect => 'कनेक्ट करें';

  @override
  String galleryWizardConnectInApps(String name) {
    return 'सेटिंग्स → ऐप्स में $name को कनेक्ट करें।';
  }

  @override
  String get galleryWizardContinue => 'जारी रखें';

  @override
  String get galleryWizardSkip => 'बाद में';

  @override
  String galleryWizardDoneTitle(String name) {
    return '$name तैयार है';
  }

  @override
  String get galleryWizardDoneHelp => 'यह आपको आपकी बाकी चीज़ों के साथ मिलेगा।';

  @override
  String galleryWizardDoneMissing(String apps) {
    return 'पूरी तरह काम करने के लिए, इसे ये ऐप्स कनेक्ट चाहिए: $apps';
  }

  @override
  String get galleryWizardPendingTitle => 'मंज़ूरी की प्रतीक्षा में';

  @override
  String get galleryWizardPendingHelp =>
      'आपका वर्कस्पेस पहले एडमिन से पूछता है। मंज़ूर होते ही यह जुड़ जाता है।';

  @override
  String get galleryRequestsTitle => 'अनुरोध';

  @override
  String get galleryRequestsHelp =>
      'गैलरी के लिए आइडिया। अपनी पसंद के आइडिया को वोट दें; निर्माता शीर्ष से चुनते हैं।';

  @override
  String get galleryRequestsLinkHelp =>
      'जो अभी यहाँ नहीं है उसकी माँग करें, या वोट दें';

  @override
  String get galleryRequestsTop => 'शीर्ष';

  @override
  String get galleryRequestsNew => 'नए';

  @override
  String get galleryRequestsEmpty =>
      'अभी कोई अनुरोध नहीं है। सबसे पहले अनुरोध करें।';

  @override
  String get galleryRequestsError => 'अनुरोध लोड नहीं हो सके।';

  @override
  String get galleryRequestNew => 'नया अनुरोध';

  @override
  String get galleryRequestNewHelp =>
      'बताएँ कि आपको क्या बनवाना है। एक जैसे अनुरोधों को मिला दिया जाता है।';

  @override
  String get galleryRequestKind => 'प्रकार';

  @override
  String get galleryRequestTitleLabel => 'इसे क्या करना चाहिए?';

  @override
  String get galleryRequestTitleLength => '4 से 80 अक्षरों का उपयोग करें।';

  @override
  String get galleryRequestDetails => 'विवरण (वैकल्पिक)';

  @override
  String get galleryRequestSend => 'अनुरोध भेजें';

  @override
  String get galleryRequestSent => 'अनुरोध भेजा गया';

  @override
  String galleryRequestSimilar(String title) {
    return '“$title” पहले से माँगा जा चुका था, इसलिए आपका वोट उसे मिला';
  }

  @override
  String get galleryRequestMine => 'आपका';

  @override
  String get galleryRequestVote => 'वोट दें';

  @override
  String get galleryRequestOpen => 'खुला';

  @override
  String get galleryRequestPlanned => 'योजनाबद्ध';

  @override
  String get galleryRequestDone => 'हो गया';

  @override
  String get galleryRequestDeclined => 'अस्वीकृत';

  @override
  String get gallerySubmitStart => 'गैलरी में सबमिट करें';

  @override
  String get gallerySubmissionsLinkHelp =>
      'अपना बनाया कोई लुक, स्किल, रूटीन या बॉट शेयर करें';

  @override
  String get gallerySubmitPick => 'आपको क्या शेयर करना है?';

  @override
  String get gallerySubmitPickHelp =>
      'अपनी बनाई कोई चीज़ चुनें। गैलरी में शामिल होने से पहले इसकी समीक्षा की जाती है।';

  @override
  String get galleryLooksMine => 'आपके लुक्स';

  @override
  String get gallerySubmitCurrentScheme => 'उपयोग में रंग योजना';

  @override
  String get gallerySubmitCurrentWallpaper => 'उपयोग में वॉलपेपर';

  @override
  String get gallerySubmitMyWallpaper => 'मेरा वॉलपेपर';

  @override
  String gallerySubmitKindTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'app': 'ऐप सबमिट करें',
      'bot': 'तैयार बॉट सबमिट करें',
      'routine': 'रूटीन सबमिट करें',
      'plugin': 'प्लगइन सबमिट करें',
      'set': 'तैयार सेट सबमिट करें',
      'theme': 'थीम सबमिट करें',
      'scheme': 'कलर स्कीम सबमिट करें',
      'wallpaper': 'वॉलपेपर सबमिट करें',
      'other': 'स्किल सबमिट करें',
    });
    return '$_temp0';
  }

  @override
  String get gallerySubmitHelp =>
      'लेखक के रूप में आपका डिस्प्ले नाम दिखता है। आपका ईमेल कभी शेयर नहीं किया जाता।';

  @override
  String get gallerySubmitName => 'नाम';

  @override
  String get gallerySubmitNameLength => '1 से 60 अक्षरों का उपयोग करें।';

  @override
  String get gallerySubmitTags => 'टैग';

  @override
  String get gallerySubmitTagsHelp => 'छह तक, कॉमा से अलग किए गए';

  @override
  String get gallerySubmitLicense => 'लाइसेंस';

  @override
  String gallerySubmitRemix(String name) {
    return 'मूल आइटम को क्रेडिट देता है: $name';
  }

  @override
  String get gallerySubmitRemixUnnamed => 'मूल गैलरी आइटम को क्रेडिट देता है';

  @override
  String get gallerySubmitSend => 'सबमिट करें';

  @override
  String get gallerySubmitted => 'समीक्षा के लिए भेजा गया';

  @override
  String get gallerySubmissionsTitle => 'मेरे सबमिशन';

  @override
  String get gallerySubmissionsHelp =>
      'आपने गैलरी में क्या भेजा और वह किस स्थिति में है।';

  @override
  String get gallerySubmissionsSent => 'भेजा गया';

  @override
  String get gallerySubmissionsEmpty => 'अभी कुछ नहीं भेजा गया है।';

  @override
  String get gallerySubmissionsError => 'आपके सबमिशन लोड नहीं हो सके।';

  @override
  String get gallerySubmissionOpen => 'समीक्षा में';

  @override
  String get gallerySubmissionMerged => 'गैलरी में है';

  @override
  String get gallerySubmissionClosed => 'स्वीकार नहीं हुआ';

  @override
  String get gallerySubmissionFailed => 'भेजा नहीं जा सका';

  @override
  String get galleryMyItems => 'गैलरी में आपके आइटम';

  @override
  String galleryReportsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खुली रिपोर्ट',
      one: '$count खुली रिपोर्ट',
      zero: 'कोई खुली रिपोर्ट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get islandBot => 'एक बॉट';

  @override
  String get islandNeedsOk => 'आपकी मंज़ूरी की ज़रूरत है';

  @override
  String get islandTakeOver => 'चाहता है कि आप कंट्रोल लें';

  @override
  String get islandWriting => 'जवाब लिख रहा है';

  @override
  String get islandWorking => 'काम कर रहा है';

  @override
  String get islandFinished => 'पूरा हुआ';

  @override
  String get islandStoppedProblem => 'किसी समस्या के कारण रुका';

  @override
  String get islandOnThisMac => 'इस Mac पर';

  @override
  String get islandStale => 'नवीनतम स्थिति के लिए Casama खोलें';

  @override
  String get islandOpen => 'खोलें';

  @override
  String get islandStop => 'रोकें';

  @override
  String get islandAllow => 'अनुमति दें';

  @override
  String get islandDeny => 'मना करें';

  @override
  String get islandReview => 'समीक्षा करें';

  @override
  String get islandNothing => 'अभी कोई बॉट काम नहीं कर रहा है';

  @override
  String get islandQuickAsk => 'तुरंत पूछें…';

  @override
  String get islandOpenCasama => 'Casama खोलें';

  @override
  String get islandSettings => 'सेटिंग्स…';

  @override
  String get islandQuit => 'Casama बंद करें';

  @override
  String get islandAskHint => 'किसी बॉट से पूछें…';

  @override
  String get islandNeedsYou => 'आपकी ज़रूरत है';

  @override
  String get islandDropHere => 'बॉट से पूछने के लिए यहाँ छोड़ें';

  @override
  String get siriSignedOut => 'पहले Casama में साइन इन करें।';

  @override
  String get siriOpenToFinish => 'पूरा करने के लिए Casama खोलें।';

  @override
  String get siriTooMany =>
      'एक मिनट में बहुत सारे सवाल हो गए। जारी रखने के लिए Casama खोलें।';

  @override
  String get siriNoCredits =>
      'आपके पास क्रेडिट ख़त्म हो गए हैं। और जोड़ने के लिए Casama खोलें।';

  @override
  String get siriOffline => 'Casama अभी इंटरनेट से नहीं जुड़ पा रहा है।';

  @override
  String siriNeedsYou(String bot) {
    return '$bot को पहले आपकी मंज़ूरी की ज़रूरत है। समीक्षा करने के लिए Casama खोलें।';
  }

  @override
  String siriBotFailed(String bot) {
    return '$bot को एक समस्या आई। क्या हुआ यह देखने के लिए Casama खोलें।';
  }

  @override
  String siriRepliedHidden(String bot) {
    return '$bot ने जवाब दिया। पढ़ने के लिए Casama खोलें।';
  }

  @override
  String siriStillWorking(String bot) {
    return '$bot अभी इस पर काम कर रहा है। पूरा होने पर आपको सूचना मिलेगी।';
  }

  @override
  String siriAnsweredBy(String bot) {
    return '$bot ने जवाब दिया।';
  }

  @override
  String siriRoutineStarted(String routine) {
    return '$routine शुरू हो गया।';
  }

  @override
  String get siriNothingNeedsYou => 'अभी किसी चीज़ को आपकी ज़रूरत नहीं है।';

  @override
  String siriThingsNeedYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीज़ों को आपकी ज़रूरत है।',
      one: '$count चीज़ को आपकी ज़रूरत है।',
      zero: 'किसी भी चीज़ को आपकी ज़रूरत नहीं है।',
    );
    return '$_temp0';
  }

  @override
  String siriNeedsYouBots(String bots) {
    return 'आपका इंतज़ार कर रहे हैं: $bots।';
  }

  @override
  String get siriComputersUnavailable =>
      'इस खाते के लिए कंप्यूटर उपलब्ध नहीं हैं।';

  @override
  String get siriNoComputers =>
      'इस वर्कस्पेस में आपके पास कोई कंप्यूटर नहीं है।';

  @override
  String siriStartingComputer(String computer) {
    return '$computer शुरू हो रहा है।';
  }

  @override
  String get siriComputerFailed => 'अभी कंप्यूटर शुरू नहीं हो सका।';

  @override
  String get siriWhichBotToStop => 'कौन-सा बॉट रोकना है?';

  @override
  String get siriBotNotRunning => 'वह बॉट अभी नहीं चल रहा है।';

  @override
  String get siriStopped => 'रोका गया।';

  @override
  String get siriStopFailed => 'अभी बॉट को रोका नहीं जा सका।';

  @override
  String get focusFilterShowingAll => 'फ़ोकस फ़िल्टर · सभी दिख रहे हैं';

  @override
  String focusFilterShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'फ़ोकस फ़िल्टर · $count दिख रहे हैं',
      one: 'फ़ोकस फ़िल्टर · $count दिख रहा है',
      zero: 'फ़ोकस फ़िल्टर · 0 दिख रहे हैं',
    );
    return '$_temp0';
  }

  @override
  String get under13Title =>
      'Casama 13 वर्ष और उससे अधिक उम्र के लोगों के लिए है';

  @override
  String get under13Body =>
      'घोषित आयु सीमा के आधार पर यह खाता Casama का उपयोग नहीं कर सकता। साइन आउट करें, या किसी दूसरे खाते से अपना डेटा एक्सपोर्ट करें।';

  @override
  String get siriSpotlightSetting => 'Spotlight और Siri में दिखाएँ';

  @override
  String get siriSpotlightSettingHelp =>
      'इस डिवाइस पर बॉट के नाम, रूटीन के नाम और चैट शीर्षक Spotlight और Siri में दिखते हैं। चैट की बातें कभी नहीं। ऐप लॉक चालू होने पर यह बंद रहता है।';

  @override
  String get geminiSetting => 'Gemini को Casama उपयोग करने दें';

  @override
  String get geminiSettingHelp =>
      'जब आप Gemini से Casama उपयोग करने को कहें, तो वह इस फ़ोन पर आपके बॉट से पूछ सकता है, देख सकता है कि किसे आपकी ज़रूरत है और आपके रूटीन चला सकता है। यह कभी कुछ मंज़ूर नहीं करता: अनुरोध यहाँ खुलते हैं। निजी वर्कस्पेस में, “जवाब का टेक्स्ट छिपाएँ” चालू होने पर या ऐप लॉक चालू होने पर जवाब छिपे रहते हैं।';

  @override
  String get geminiOff =>
      'इस फ़ोन पर Casama के लिए Gemini बंद है। इसे Casama में चालू करें: सेटिंग्स, गोपनीयता।';

  @override
  String get islandBotWorking => 'एक बॉट काम कर रहा है';

  @override
  String get islandOnThisComputer => 'इस कंप्यूटर पर';

  @override
  String get islandOnACall => 'कॉल पर';

  @override
  String get islandStartElsewhere => 'कहीं और से शुरू किए गए बॉट';

  @override
  String get islandStartElsewhereHelp =>
      'अपने Mac जैसे किसी दूसरे डिवाइस पर शुरू किए गए काम इस फ़ोन की लॉक स्क्रीन पर भी दिखाएँ।';

  @override
  String get islandBotsAtWork => 'काम पर लगे बॉट';

  @override
  String islandSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चरण',
      one: '$count चरण',
      zero: '0 चरण',
    );
    return '$_temp0';
  }

  @override
  String get showBotsInNotch => 'नॉच में बॉट दिखाएँ';

  @override
  String get showBotsInNotchHelp =>
      'कैमरे के चारों ओर आपके बॉट क्या कर रहे हैं। मेनू बार आइकन इसे दोनों तरह से दिखाता है।';

  @override
  String get notchOnHover => 'हॉवर करने पर नॉच खोलें';

  @override
  String get notchOnHoverHelp =>
      'बंद होने पर: इसे खोलने के लिए नॉच पर क्लिक करें।';

  @override
  String get sitePublishToWeb => 'वेब पर प्रकाशित करें';

  @override
  String get sitePublishToWebHelp => 'इसे इसका अपना वेब पता दें।';

  @override
  String get siteAddressName => 'पते का नाम';

  @override
  String get siteAddressRules =>
      '3 से 40 छोटे अक्षर, अंक और हाइफ़न, जो किसी अक्षर या अंक से शुरू और समाप्त हों।';

  @override
  String get siteAddressChecking => 'जाँच हो रही है…';

  @override
  String get siteAddressAvailable => 'उपलब्ध';

  @override
  String get siteAddressTaken => 'यह नाम उपलब्ध नहीं है।';

  @override
  String get siteAnyoneCanOpen => 'यह पता होने पर कोई भी इसे खोल सकता है।';

  @override
  String get sitePublish => 'प्रकाशित करें';

  @override
  String get siteOnTheWeb => 'वेब पर';

  @override
  String get siteSearchEngines => 'सर्च इंजन को इसे खोजने दें';

  @override
  String get siteSearchEnginesHelp =>
      'इसे Google और अन्य सर्च इंजन में सूचीबद्ध करता है।';

  @override
  String get siteSearchEnginesPaid => 'सशुल्क प्लान ज़रूरी है।';

  @override
  String get siteUseOwnDomain => 'अपना खुद का डोमेन उपयोग करें';

  @override
  String get siteUnpublish => 'प्रकाशन हटाएँ';

  @override
  String get siteUnpublishTitle => 'इस साइट का प्रकाशन हटाएँ?';

  @override
  String get siteUnpublishBody =>
      'यह अपने वेब पतों पर खुलना बंद हो जाती है। यह आपकी लाइब्रेरी में रहती है।';

  @override
  String get siteHostLive => 'लाइव';

  @override
  String get siteHostWaitingForDns => 'DNS की प्रतीक्षा में';

  @override
  String get siteHostGettingCertificate => 'इसका सर्टिफ़िकेट मिल रहा है';

  @override
  String get siteHostNeedsAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get siteHostPaused => 'रुका हुआ';

  @override
  String get siteHostSuspended => 'निलंबित';

  @override
  String get settingsDomains => 'डोमेन';

  @override
  String get settingsDomainsHelp =>
      'अपनी साइटें अपने स्वामित्व वाले डोमेन पर खोलें।';

  @override
  String get settingsSearchHint => 'सेटिंग्स खोजें';

  @override
  String settingsSearchNone(String query) {
    return '“$query” से कोई सेटिंग मेल नहीं खाती।';
  }

  @override
  String get domainsEmpty =>
      'अपना कोई डोमेन कनेक्ट करें, जैसे bakery.com, और आपकी साइट वहाँ खुलेगी।';

  @override
  String get domainsConnectOwn => 'अपना स्वामित्व वाला डोमेन कनेक्ट करें';

  @override
  String get domainStateLive => 'लाइव';

  @override
  String get domainStateWaitingDns => 'DNS की प्रतीक्षा में';

  @override
  String get domainStateWaitingCert => 'इसका सर्टिफ़िकेट मिल रहा है';

  @override
  String get domainStatePaused => 'रुका हुआ';

  @override
  String get domainStateNeedsAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get domainNoSite => 'अभी कोई साइट नहीं';

  @override
  String get domainConnectField => 'आपका डोमेन';

  @override
  String get domainConnectHelp =>
      'इसे bakery.com, www.bakery.com या shop.bakery.com की तरह टाइप करें।';

  @override
  String get domainConnectSite => 'दिखाने के लिए साइट';

  @override
  String get domainSiteNone => 'कोई नहीं';

  @override
  String get domainSiteNoneHelp =>
      'जब तक आप कोई साइट नहीं चुनते, डोमेन कुछ नहीं दिखाता।';

  @override
  String get domainConnect => 'कनेक्ट करें';

  @override
  String get domainClaimTitle => 'दिखाएँ कि यह आपका है';

  @override
  String get domainClaimBody =>
      'एक अन्य वर्कस्पेस ने यह डोमेन कनेक्ट किया है। यह दिखाने के लिए कि यह आपका है, यह रिकॉर्ड जोड़ें, फिर “कनेक्ट करें” पर फिर से टैप करें।';

  @override
  String get domainRecordType => 'प्रकार';

  @override
  String get domainRecordName => 'नाम';

  @override
  String get domainRecordValue => 'मान';

  @override
  String get domainSite => 'साइट';

  @override
  String get domainPickSite => 'एक साइट चुनें';

  @override
  String get domainHosts => 'पते';

  @override
  String get domainPrimary => 'प्राथमिक';

  @override
  String get domainPrimaryHelp =>
      'विज़िटर यहाँ आते हैं; बाकी पते उन्हें इस पर भेजते हैं।';

  @override
  String get domainMakePrimary => 'प्राथमिक बनाएँ';

  @override
  String get domainRecordsTitle => 'जोड़ने के लिए रिकॉर्ड';

  @override
  String get domainRecordsAtCloudflare =>
      'इन्हें Cloudflare में जोड़ें। रिकॉर्ड को केवल DNS पर सेट करें।';

  @override
  String domainRecordsAt(String provider) {
    return 'इन्हें $provider पर अपनी DNS सेटिंग्स में जोड़ें।';
  }

  @override
  String get domainRecordsGeneric =>
      'इन्हें वहाँ जोड़ें जहाँ आपके डोमेन का DNS प्रबंधित होता है, आमतौर पर वह कंपनी जिससे आपने इसे खरीदा था।';

  @override
  String get domainRecordsNone => 'जोड़ने के लिए कुछ नहीं है। सब कुछ तैयार है।';

  @override
  String get domainRecordOptional => 'वैकल्पिक';

  @override
  String domainRecordForward(String from, String to) {
    return 'जिस कंपनी से आपने डोमेन खरीदा था, वहाँ $from से $to पर फ़ॉरवर्डिंग चालू करें।';
  }

  @override
  String get domainRecordFound => 'मिल गया';

  @override
  String get domainRecordNotFound => 'अभी तक नहीं मिला';

  @override
  String get domainCheckAgain => 'फिर से जाँचें';

  @override
  String get domainCheckTooSoon =>
      'हमने अभी जाँच की है। कुछ सेकंड में फिर से कोशिश करें।';

  @override
  String get domainChecksItself =>
      'हम खुद भी जाँच करते रहते हैं, इसलिए इस स्क्रीन को छोड़ा जा सकता है।';

  @override
  String get domainHistory => 'इतिहास';

  @override
  String get domainEventConnected => 'कनेक्ट किया गया';

  @override
  String get domainEventProved => 'रिकॉर्ड मिल गए';

  @override
  String get domainEventLive => 'लाइव';

  @override
  String get domainEventNeedsDns => 'अभी भी DNS की प्रतीक्षा में';

  @override
  String get domainEventFailed => 'सेटअप पूरा नहीं हो सका';

  @override
  String get domainEventDisconnected =>
      'रिकॉर्ड हटा दिए गए, इसलिए इसे डिस्कनेक्ट कर दिया गया';

  @override
  String get domainEventPaused => 'रुका हुआ: आपका प्लान इसे कवर नहीं करता';

  @override
  String get domainEventResumed => 'फिर से चालू';

  @override
  String get domainEventRemoved => 'डिस्कनेक्ट किया गया';

  @override
  String get domainEventClaim => 'यह दिखाने के लिए कहा गया कि यह आपका है';

  @override
  String get domainEventClaimAttempt =>
      'एक अन्य वर्कस्पेस ने इसे कनेक्ट करने की कोशिश की';

  @override
  String get domainEventOverLimit => 'आपके प्लान की सीमा से अधिक';

  @override
  String get domainEventSuspended => 'निलंबित';

  @override
  String get domainEventOther => 'अपडेट किया गया';

  @override
  String domainDisconnectTitle(String name) {
    return '$name को डिस्कनेक्ट करें?';
  }

  @override
  String get domainDisconnectBody =>
      'आपकी साइट इस डोमेन पर खुलना बंद हो जाती है। बाद में अपनी DNS कंपनी से इसके रिकॉर्ड हटाए जा सकते हैं।';

  @override
  String get domainsFind => 'डोमेन खोजें';

  @override
  String get domainsEmptyBuy =>
      'अपनी साइट के लिए डोमेन खरीदें, या अपना स्वामित्व वाला कोई डोमेन कनेक्ट करें।';

  @override
  String get domainFindField => 'नाम या कुछ शब्द';

  @override
  String get domainFindHint => 'बेकरी';

  @override
  String get domainFindHelp => 'कीमतें प्रति वर्ष हैं और कर से पहले की हैं।';

  @override
  String get domainFindNone => 'कोई नाम नहीं मिला। दूसरे शब्दों से कोशिश करें।';

  @override
  String get domainFindNotOffered =>
      'इस ऐप में डोमेन खरीदना उपलब्ध नहीं है। फिर भी अपना स्वामित्व वाला डोमेन कनेक्ट किया जा सकता है।';

  @override
  String domainPricePerYear(String price) {
    return '$price प्रति वर्ष + कर';
  }

  @override
  String domainRenewsAt(String price) {
    return '$price पर रिन्यू होता है';
  }

  @override
  String get domainReasonTaken => 'पहले से लिया जा चुका';

  @override
  String get domainReasonPremium => 'प्रीमियम नाम, यहाँ नहीं बेचा जाता';

  @override
  String get domainReasonNotSold => 'यहाँ नहीं बेचा जाता';

  @override
  String get domainBuy => 'खरीदें';

  @override
  String domainBuyTitle(String name) {
    return '$name खरीदें';
  }

  @override
  String domainBuyPrice(String price, String renew) {
    return 'पहले वर्ष के लिए $price, फिर $renew प्रति वर्ष, कर अलग।';
  }

  @override
  String get domainBuyFinal =>
      'डोमेन रजिस्टर होने के बाद बिक्री अंतिम होती है। अगर इसे रजिस्टर नहीं किया जा सकता, तो आपको पूरा रिफ़ंड मिलता है।';

  @override
  String get domainBuyTerms => 'मैं डोमेन की शर्तों से सहमत हूँ';

  @override
  String get domainBuyReadTerms => 'शर्तें पढ़ें';

  @override
  String get domainRenewAuto => 'अपने आप रिन्यू करें';

  @override
  String get domainRenewAutoHelp =>
      'समाप्त होने से लगभग दो सप्ताह पहले आपके सहेजे गए भुगतान तरीके से शुल्क लिया जाता है।';

  @override
  String get domainBuySite => 'दिखाने के लिए साइट';

  @override
  String get domainBuyPayInBrowser =>
      'अपने ब्राउज़र में भुगतान पूरा करें। यह स्क्रीन आगे की स्थिति दिखाती रहेगी।';

  @override
  String get domainContactTitle => 'संपर्क विवरण';

  @override
  String get domainContactHelp =>
      'वह व्यक्ति या व्यवसाय जिसके नाम पर डोमेन रजिस्टर है। रजिस्ट्रार इन्हें निजी रखते हैं।';

  @override
  String get domainContactFirstName => 'पहला नाम';

  @override
  String get domainContactLastName => 'अंतिम नाम';

  @override
  String get domainContactOrganization => 'व्यवसाय (वैकल्पिक)';

  @override
  String get domainContactAddress1 => 'पता';

  @override
  String get domainContactAddress2 => 'पते की पंक्ति 2 (वैकल्पिक)';

  @override
  String get domainContactCity => 'शहर';

  @override
  String get domainContactState => 'राज्य या क्षेत्र';

  @override
  String get domainContactZip => 'पिन कोड';

  @override
  String get domainContactCountry => 'देश कोड';

  @override
  String get domainContactCountryHint => 'US';

  @override
  String get domainContactPhone => 'फ़ोन';

  @override
  String get domainContactPhoneHint => '+1 415 555 0100';

  @override
  String get domainContactEmail => 'ईमेल';

  @override
  String get domainContactRequired => 'ज़रूरी';

  @override
  String get domainContactCountryInvalid =>
      'दो-अक्षरों वाला कोड उपयोग करें, जैसे US';

  @override
  String get domainContactPhoneInvalid =>
      'अंतर्राष्ट्रीय फ़ॉर्मेट उपयोग करें, जैसे +1 415 555 0100';

  @override
  String get domainContactEmailInvalid => 'एक मान्य ईमेल दर्ज करें';

  @override
  String get domainContactSave => 'सहेजें';

  @override
  String get domainContactSaved => 'संपर्क विवरण सहेजे गए।';

  @override
  String get domainContactChangeNote =>
      'बदलाव इस वर्कस्पेस द्वारा खरीदे गए हर डोमेन पर लागू होते हैं। नए ईमेल की फिर से पुष्टि करनी होगी।';

  @override
  String get domainOrderTitle => 'आपका ऑर्डर';

  @override
  String get domainOrderWaitingPayment =>
      'ब्राउज़र में आपके भुगतान की प्रतीक्षा है।';

  @override
  String domainOrderRegistering(String name) {
    return '$name रजिस्टर हो रहा है…';
  }

  @override
  String domainOrderSettingUp(String name) {
    return '$name सेटअप हो रहा है…';
  }

  @override
  String domainOrderRefunding(String name) {
    return 'हम $name रजिस्टर नहीं कर सके। अभी रिफ़ंड किया जा रहा है…';
  }

  @override
  String domainOrderRefunded(String name) {
    return 'हम $name रजिस्टर नहीं कर सके, इसलिए पूरा रिफ़ंड कर दिया गया है।';
  }

  @override
  String get domainOrderAbandoned =>
      'इस चेकआउट का भुगतान नहीं हुआ, इसलिए कोई शुल्क नहीं लिया गया।';

  @override
  String get domainOrderNeedsAttention =>
      'इस ऑर्डर में कुछ गड़बड़ हो गई। हमें सूचना मिल गई है और हम इसे ठीक कर देंगे।';

  @override
  String domainOrderDone(String name) {
    return '$name आपका हो गया है।';
  }

  @override
  String get domainOrderLeave =>
      'यह स्क्रीन छोड़ी जा सकती है। तैयार होने पर हम आपको बता देंगे।';

  @override
  String get domainOrderBack => 'डोमेन पर वापस जाएँ';

  @override
  String domainRenewsOn(String date) {
    return '$date को रिन्यू होगा';
  }

  @override
  String domainExpiresOn(String date) {
    return '$date को समाप्त होगा';
  }

  @override
  String domainRenewPrice(String price) {
    return '$price प्रति वर्ष, कर अलग';
  }

  @override
  String get domainRenewNow => 'अभी रिन्यू करें';

  @override
  String get domainRenewPayInBrowser =>
      'अपने ब्राउज़र में भुगतान पूरा करें। भुगतान होते ही नई तारीख़ यहाँ दिखेगी।';

  @override
  String get domainRenewCharged =>
      'रिन्यू हो गया। नई तारीख़ एक मिनट में यहाँ दिखेगी।';

  @override
  String get domainRegistration => 'रजिस्ट्रेशन';

  @override
  String domainExpired(String date) {
    return '$date को समाप्त हो गया। इसे रखने के लिए उस तारीख़ से 25 दिनों के भीतर रिन्यू करें।';
  }

  @override
  String get domainLapsed =>
      'यह डोमेन समाप्त हो चुका है। इसे वापस पाने के बारे में पूछने के लिए सहायता टीम को लिखें; इसकी गारंटी नहीं है।';

  @override
  String get domainSuspendedLine =>
      'यह डोमेन निलंबित है। कारण जानने के लिए सहायता टीम को लिखें।';

  @override
  String get domainVerifyTitle => 'पंजीकरणकर्ता के ईमेल की पुष्टि करें';

  @override
  String get domainVerifyBody =>
      'रजिस्ट्रार ने पंजीकरणकर्ता के पते पर एक ईमेल भेजा है। इसे खोलें और पुष्टि करें, वरना डोमेन काम करना बंद कर देगा।';

  @override
  String get domainVerifySendAgain => 'फिर से भेजें';

  @override
  String get domainVerifySent => 'भेजा गया। पंजीकरणकर्ता का इनबॉक्स जाँचें।';

  @override
  String get domainDnsRecords => 'DNS रिकॉर्ड';

  @override
  String get domainDnsRecordsHelp => 'ईमेल, सबडोमेन और साइट जाँच';

  @override
  String get domainMoveOut => 'किसी दूसरे रजिस्ट्रार पर ले जाएँ';

  @override
  String domainMoveOutAfter(String date) {
    return 'इसे $date के बाद ले जाया जा सकता है';
  }

  @override
  String get domainMoveOutHelp => 'दूसरे रजिस्ट्रार के लिए ट्रांसफ़र कोड पाएँ';

  @override
  String domainMoveOutTitle(String name) {
    return '$name को दूसरी जगह ले जाएँ?';
  }

  @override
  String domainMoveOutBody(String name) {
    return 'इससे डोमेन अनलॉक हो जाता है और उसका ट्रांसफ़र कोड एक बार दिखता है। पुष्टि करने के लिए $name टाइप करें।';
  }

  @override
  String get domainMoveOutConfirm => 'ट्रांसफ़र कोड पाएँ';

  @override
  String domainMoveOutLocked(String date) {
    return 'इसे $date के बाद ले जाया जा सकता है।';
  }

  @override
  String get domainTransferCodeTitle => 'ट्रांसफ़र कोड';

  @override
  String get domainTransferCodeBody =>
      'यह कोड नए रजिस्ट्रार को दें। यह केवल इसी बार दिखता है, इसलिए इसे अभी कॉपी करें।';

  @override
  String get domainTransferCode => 'कोड';

  @override
  String get domainUnlocked => 'स्थानांतरण के लिए अनलॉक';

  @override
  String get domainLockAgain => 'फिर से लॉक करें';

  @override
  String get domainLocked => 'फिर से लॉक हो गया।';

  @override
  String get domainReauthTitle => 'फिर से साइन इन करें';

  @override
  String get domainReauthSendCode => 'मुझे ईमेल से कोड भेजें';

  @override
  String domainReauthCodeSent(String email) {
    return 'हमने $email पर एक कोड भेजा है।';
  }

  @override
  String get domainReauthCode => 'ईमेल से मिला कोड';

  @override
  String get domainReauthSignIn => 'साइन इन करें';

  @override
  String get domainReauthSignOut =>
      'साइन आउट करके फिर से साइन इन करें, फिर एक बार और कोशिश करें।';

  @override
  String get dnsRecordsEmpty => 'अभी कोई रिकॉर्ड नहीं है।';

  @override
  String get dnsRecordAdd => 'रिकॉर्ड जोड़ें';

  @override
  String get dnsRecordEdit => 'रिकॉर्ड बदलें';

  @override
  String get dnsRecordManaged => 'आपकी Casama साइट द्वारा उपयोग किया गया';

  @override
  String get dnsRecordType => 'प्रकार';

  @override
  String get dnsRecordHost => 'नाम';

  @override
  String dnsRecordHostHelp(String name) {
    return 'स्वयं $name के लिए खाली छोड़ें, या www, shop… टाइप करें';
  }

  @override
  String get dnsRecordAnswer => 'मान';

  @override
  String get dnsRecordTtl => 'TTL (सेकंड)';

  @override
  String get dnsRecordPriority => 'प्राथमिकता';

  @override
  String get dnsRecordSave => 'सहेजें';

  @override
  String get dnsRecordDeleteTitle => 'यह रिकॉर्ड हटाएँ?';

  @override
  String dnsRecordDeleteBody(String type, String host, String answer) {
    return '$type $host → $answer';
  }

  @override
  String get dnsRecordTtlInvalid => '300 सेकंड या उससे अधिक';

  @override
  String get dnsRecordAnswerRequired => 'ज़रूरी';

  @override
  String get adminDomains => 'Domains';

  @override
  String get adminMail => 'Mail';

  @override
  String adminMailHealth(int sent, int bounced, int complained) {
    return '$sent sent · $bounced bounced · $complained complained in 30 days';
  }

  @override
  String get adminMailAutoPaused => 'Paused automatically';

  @override
  String get adminMailPause => 'Pause';

  @override
  String adminMailPauseTitle(String address) {
    return 'Pause $address?';
  }

  @override
  String get adminMailLift => 'Lift';

  @override
  String adminMailLiftTitle(String address) {
    return 'Lift the pause on $address?';
  }

  @override
  String get adminMailLiftBody =>
      'This clears the automatic pause. The owner can pause it again themselves.';

  @override
  String get adminMailReserved => 'Reserved names';

  @override
  String get adminMailReservedHelp =>
      'One name per line. Nobody can claim these, on top of the built-in list.';

  @override
  String get adminDomainsConnected => 'Connected';

  @override
  String get adminDomainsRegistered => 'Bought';

  @override
  String get adminDomainsLiveHosts => 'Live addresses';

  @override
  String get adminDomainsSuspended => 'Suspended';

  @override
  String get adminDomainsBalance => 'Registrar balance';

  @override
  String get adminDomainsBalanceUnknown => 'Not available';

  @override
  String get adminDomainsOrders => 'Orders that need a person';

  @override
  String get adminDomainsNoOrders => 'No orders need a person.';

  @override
  String get adminDomainsList => 'Domains';

  @override
  String get adminDomainsNone => 'No domains yet.';

  @override
  String get adminDomainsApprove => 'Approve';

  @override
  String get adminDomainsRetry => 'Retry';

  @override
  String get adminDomainsApproved => 'Approved. Registering now.';

  @override
  String get adminDomainsRetried => 'Trying again.';

  @override
  String get adminDomainsSuspend => 'Suspend';

  @override
  String get adminDomainsUnsuspend => 'Unsuspend';

  @override
  String adminDomainsSuspendTitle(String name) {
    return 'Suspend $name?';
  }

  @override
  String get adminDomainsSuspendBody =>
      'Its site goes offline and the domain is locked at the registrar.';

  @override
  String adminDomainsUnsuspendTitle(String name) {
    return 'Unsuspend $name?';
  }

  @override
  String get adminDomainsUnsuspendBody =>
      'Its site comes back and the domain works again.';

  @override
  String get adminDomRetrying => 'Stuck or retrying';

  @override
  String get adminDomRecent => 'Finished in the last 30 days';

  @override
  String adminDomPaidOn(String date) {
    return 'Paid $date';
  }

  @override
  String adminDomRefundedOn(String date) {
    return 'Refunded $date';
  }

  @override
  String adminDomAddedOn(String date) {
    return 'Added $date';
  }

  @override
  String get adminDomOpenWorkspace => 'Open workspace';

  @override
  String get adminDomLoadMore => 'Load more domains';

  @override
  String adminDomainsAttempts(int count) {
    return '$count tries';
  }

  @override
  String get adminDomainsNoWorkspace => 'No workspace';

  @override
  String get deleteAccountDomains => 'आपके वर्कस्पेस में खरीदे गए डोमेन';

  @override
  String get deleteAccountDomainsBody =>
      'ये डोमेन एक्सपायर होने तक रजिस्टर रहते हैं। वे रिन्यू नहीं होंगे, और उनकी साइटें ऑफ़लाइन हो जाएँगी।';

  @override
  String get whatsNew010Sites =>
      'एक पेज को उसके अपने वेब पते पर डालें, और उसके लिए अपना डोमेन उपयोग करें।';

  @override
  String get inAppAlertOpen => 'खोलें';

  @override
  String get pushPrefsTitle => 'सूचनाएँ';

  @override
  String get pushPrefsHelp =>
      'चुनें कि आपके डिवाइस पर क्या अलर्ट आए। बाकी सब फिर भी आपके इनबॉक्स में आता है।';

  @override
  String get pushAllOn => 'सभी चालू';

  @override
  String pushKindOff(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'replies': 'जवाब बंद',
      'needsYou': 'आपकी ज़रूरत है बंद',
      'routines': 'रूटीन और सारांश बंद',
      'suggestions': 'सुझाव और फ़ॉलो-अप बंद',
      'other': 'खाता बंद',
    });
    return '$_temp0';
  }

  @override
  String pushSomeOff(int count) {
    return '$count प्रकार बंद';
  }

  @override
  String get pushReplies => 'जवाब';

  @override
  String get pushRepliesHelp =>
      'जब आप चैट से बाहर हों और कोई बॉट आपके सवाल का जवाब दे।';

  @override
  String get pushNeedsYou => 'आपकी ज़रूरत है';

  @override
  String get pushNeedsYouHelp =>
      'मंज़ूरियाँ, पासवर्ड और कंट्रोल लेना जिनका आपके बॉट इंतज़ार कर रहे हैं।';

  @override
  String get pushNeedsYouOffWarning =>
      'बंद: ऐप खोलने तक आपके बॉट इंतज़ार करेंगे।';

  @override
  String get pushRoutines => 'रूटीन और सारांश';

  @override
  String get pushRoutinesHelp => 'रूटीन के नतीजे और आपका सुबह का सारांश।';

  @override
  String get pushSuggestions => 'सुझाव और फ़ॉलो-अप';

  @override
  String get pushSuggestionsHelp =>
      'वे काम जो आपके बॉट आपके लिए करने की पेशकश करते हैं।';

  @override
  String get pushAccount => 'खाता';

  @override
  String get pushAccountHelp => 'क्रेडिट कम होना, प्रोजेक्ट और आपका सर्वर।';

  @override
  String get pushHideReplyText => 'जवाब का टेक्स्ट छिपाएँ';

  @override
  String get pushHideReplyTextHelp =>
      'सूचनाओं में बिना शब्दों के बस इतना बताया जाता है कि बॉट ने जवाब दिया।';

  @override
  String get reactToMessage => 'प्रतिक्रिया दें';

  @override
  String get moreReactions => 'और प्रतिक्रियाएँ';

  @override
  String get reactionsTitle => 'प्रतिक्रियाएँ';

  @override
  String get reactionsAll => 'सभी';

  @override
  String get reactionsYou => 'आप';

  @override
  String get reactionsTapToRemove => 'हटाने के लिए टैप करें';

  @override
  String get reactionsNone => 'अभी कोई प्रतिक्रिया नहीं।';

  @override
  String get reactionsLoadFailed => 'किसने प्रतिक्रिया दी, यह लोड नहीं हो सका।';

  @override
  String get searchEmoji => 'इमोजी खोजें';

  @override
  String reactionChip(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रतिक्रियाएँ',
      one: '$count प्रतिक्रिया',
      zero: '0 प्रतिक्रियाएँ',
    );
    return '$emoji, $_temp0';
  }

  @override
  String reactionChipMine(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रतिक्रियाएँ',
      one: '$count प्रतिक्रिया',
      zero: '0 प्रतिक्रियाएँ',
    );
    return '$emoji, $_temp0, आपकी प्रतिक्रिया सहित';
  }

  @override
  String reactionQuick(String emoji) {
    return '$emoji से प्रतिक्रिया दें';
  }

  @override
  String reactionRemove(String emoji) {
    return 'अपनी $emoji प्रतिक्रिया हटाएँ';
  }

  @override
  String get packsShelfTitle => 'पैक';

  @override
  String get packsShelfHelp =>
      'एक साथ काम करने वाले बॉट, स्किल्स और रूटीन, एक ही बार में जोड़े गए।';

  @override
  String get packReviewed => 'समीक्षित';

  @override
  String get packNotReviewed => 'Casama द्वारा समीक्षित नहीं';

  @override
  String packCountBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बॉट',
      one: '$count बॉट',
      zero: '0 बॉट',
    );
    return '$_temp0';
  }

  @override
  String packCountSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्किल्स',
      one: '$count स्किल',
      zero: '0 स्किल',
    );
    return '$_temp0';
  }

  @override
  String packCountRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रूटीन',
      one: '$count रूटीन',
      zero: '0 रूटीन',
    );
    return '$_temp0';
  }

  @override
  String packCountApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऐप्स',
      one: '$count ऐप',
      zero: '0 ऐप',
    );
    return '$_temp0';
  }

  @override
  String packCountLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लुक्स',
      one: '$count लुक',
      zero: '0 लुक',
    );
    return '$_temp0';
  }

  @override
  String packCountTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टूल',
      one: '$count टूल',
      zero: '0 टूल',
    );
    return '$_temp0';
  }

  @override
  String packCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '$count आइटम',
      zero: '0 आइटम',
    );
    return '$_temp0';
  }

  @override
  String get packStarterSet => 'तैयार सेट';

  @override
  String get packAddFromLink => 'लिंक से पैक जोड़ें';

  @override
  String get packAddFromLinkHelp =>
      'पैक का GitHub लिंक पेस्ट करें और पहले देखें कि वह क्या जोड़ता है।';

  @override
  String get packAddFromFile => 'फ़ाइल से जोड़ें';

  @override
  String get packAddFromFileHelp => 'पैक की .zip फ़ाइल चुनें।';

  @override
  String get packLinkLabel => 'GitHub लिंक';

  @override
  String get packFileUnreadable => 'वह फ़ाइल किसी पैक की .zip नहीं है।';

  @override
  String get packFileTooBig => 'वह फ़ाइल किसी पैक के लिए बहुत बड़ी है।';

  @override
  String packSource(String where, String commit) {
    return '$commit पर $where';
  }

  @override
  String get packFromFile => 'फ़ाइल से';

  @override
  String get packFromShare => 'आपके साथ शेयर किया गया';

  @override
  String get packAlreadyHere => 'इस वर्कस्पेस में यह पैक पहले से मौजूद है।';

  @override
  String get packOpenInstalled => 'इंस्टॉल किए गए पैक देखें';

  @override
  String get packAdd => 'पैक जोड़ें';

  @override
  String packWizardTitle(String name) {
    return '$name जोड़ें';
  }

  @override
  String get packWhatsInside => 'अंदर क्या है';

  @override
  String get packWhatsInsideHelp => 'जो नहीं चाहिए उसका टिक हटा दें।';

  @override
  String get packSectionBots => 'बॉट';

  @override
  String get packSectionSkills => 'स्किल्स';

  @override
  String get packSectionRoutines => 'रूटीन';

  @override
  String get packSectionApps => 'ऐप्स';

  @override
  String get packSectionLooks => 'लुक्स';

  @override
  String get packSectionIncludes => 'गैलरी से';

  @override
  String get packSectionTools => 'टूल';

  @override
  String get packSkillRunsScripts => 'बॉट के कंप्यूटर पर स्क्रिप्ट चलाता है';

  @override
  String get packSkillForWorkspace => 'पूरे वर्कस्पेस के लिए';

  @override
  String packRoutineRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सप्ताह में लगभग $count बार चलता है',
      one: 'सप्ताह में लगभग $count बार चलता है',
      zero: 'कभी-कभी चलता है',
    );
    return '$_temp0';
  }

  @override
  String packAppHost(String host) {
    return '$host से बात करता है';
  }

  @override
  String packToolRemote(String url) {
    return '$url से जुड़ता है';
  }

  @override
  String get packIncludeMissing => 'गैलरी में नहीं मिला';

  @override
  String get packLookHelp =>
      'जोड़ने के बाद इसे इस डिवाइस पर उपयोग किया जा सकता है।';

  @override
  String get packNothingTicked => 'जोड़ने के लिए कम से कम एक चीज़ चुनें।';

  @override
  String get packQuestions => 'कुछ सवाल';

  @override
  String get packQuestionsHelp =>
      'पैक इन्हें अपने बॉट और रूटीन में भर देता है।';

  @override
  String get packSecretsTitle => 'कुंजियाँ और सेटिंग्स';

  @override
  String get packSecretsHelp => 'पैक के टूल को काम करने के लिए इनकी ज़रूरत है।';

  @override
  String get packReachTitle => 'यह कहाँ तक पहुँच सकता है';

  @override
  String get packReachHelp => 'Casama ने पैक की फ़ाइलों से इसका पता लगाया।';

  @override
  String get packReachRunsCode => 'कोड चलाता है';

  @override
  String get packReachComputer => 'बॉट के कंप्यूटर का उपयोग करता है';

  @override
  String packReachHosts(String hosts) {
    return '$hosts से बात करता है';
  }

  @override
  String get packReachNoHosts => 'दूसरी साइटों से बात नहीं करता';

  @override
  String packReachSecrets(String names) {
    return 'कुंजियाँ उपयोग करता है: $names';
  }

  @override
  String packReachRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सप्ताह में लगभग $count निर्धारित रन',
      one: 'सप्ताह में लगभग $count निर्धारित रन',
      zero: 'कोई निर्धारित रन नहीं',
    );
    return '$_temp0';
  }

  @override
  String get packUnreviewedWarning =>
      'Casama ने इस पैक की समीक्षा नहीं की है। इसे तभी जोड़ें जब इसके स्रोत पर भरोसा हो। इसके रूटीन बंद स्थिति में शुरू होते हैं।';

  @override
  String get packPickBotTitle => 'किस बॉट को मिलेगा?';

  @override
  String get packPickBotHelp =>
      'इस पैक में कोई बॉट नहीं है। इसके रूटीन और टूल के लिए एक बॉट चुनें।';

  @override
  String packDoneTitle(String name) {
    return '$name जुड़ गया है';
  }

  @override
  String get packDoneHelp => 'यहाँ देखें कि इसने क्या जोड़ा।';

  @override
  String get packPendingHelp =>
      'हमने एडमिन से पूछा है। उनके मंज़ूर करते ही पैक जुड़ जाएगा।';

  @override
  String get packStatusInstalled => 'जोड़ा गया';

  @override
  String get packStatusPending => 'एडमिन की प्रतीक्षा में';

  @override
  String get packStatusSkipped => 'छोड़ा गया';

  @override
  String get packStatusFailed => 'काम नहीं कर सका';

  @override
  String get packStatusDevice => 'इस डिवाइस पर';

  @override
  String get packConnectTitle => 'इसके ऐप्स कनेक्ट करें';

  @override
  String get packConnectHelp =>
      'ये कनेक्ट होते ही इसके बॉट पूरी तरह काम करने लगते हैं।';

  @override
  String get packLooksTitle => 'इस डिवाइस पर कोई लुक उपयोग करें?';

  @override
  String get packUseLook => 'उपयोग करें';

  @override
  String get packLookInUse => 'उपयोग में';

  @override
  String get packInstalledTitle => 'वह पैक यहाँ पहले से है';

  @override
  String get packsInstalledTitle => 'इंस्टॉल किए गए पैक';

  @override
  String get packsInstalledRow =>
      'इस वर्कस्पेस द्वारा जोड़े गए पैक, अपडेट्स के साथ';

  @override
  String get packsInstalledEmpty =>
      'अभी कोई पैक नहीं। पैक शेल्फ़ पर खोजें, या लिंक से जोड़ें।';

  @override
  String get packEditedBadge => 'आपके द्वारा संपादित';

  @override
  String get packRemove => 'हटाएँ';

  @override
  String get packUpToDate => 'यह पैक अप टू डेट है।';

  @override
  String get packCantCheck =>
      'यह पैक किसी फ़ाइल या लिंक से आया है और अपडेट की जाँच नहीं कर सकता।';

  @override
  String packUpdateTitle(String name) {
    return '$name अपडेट करें';
  }

  @override
  String packDiffAdded(String names) {
    return 'नया: $names';
  }

  @override
  String packDiffRemoved(String names) {
    return 'हटाया गया: $names';
  }

  @override
  String packDiffChanged(String name) {
    return 'बदला गया: $name';
  }

  @override
  String packDiffHosts(String hosts) {
    return 'नई साइटें जिनसे यह बात करता है: $hosts';
  }

  @override
  String packDiffSecrets(String names) {
    return 'नई कुंजियाँ जिनकी इसे ज़रूरत है: $names';
  }

  @override
  String packDiffSchedules(String names) {
    return 'नए शेड्यूल: $names';
  }

  @override
  String packDiffRuns(String from, String to) {
    return 'सप्ताह में निर्धारित रन: $from → $to';
  }

  @override
  String get packDiffNone => 'ध्यान देने लायक कुछ नहीं बदला।';

  @override
  String get packEditedTitle => 'वे चीज़ें जो आपने बदलीं';

  @override
  String get packEditedHelp =>
      'जब तक आप इसे बदलते नहीं, आपका वर्ज़न बना रहता है।';

  @override
  String get packTakeTheirs => 'पैक का वर्ज़न उपयोग करें';

  @override
  String get packReachGrewTitle => 'यह और आगे तक पहुँचता है';

  @override
  String get packReachGrewHelp =>
      'नया वर्ज़न आपके पास मौजूद वर्ज़न से ज़्यादा पहुँच रखता है।';

  @override
  String get packReachConfirm =>
      'मैंने जाँच लिया है कि यह अब कहाँ तक पहुँच सकता है';

  @override
  String packUpdated(String name) {
    return '$name अपडेट हो गया है।';
  }

  @override
  String packRemoveTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get packRemoveBody =>
      'इसके टूल और कुंजियाँ चली जाती हैं, साथ ही वे स्किल्स और रूटीन भी जिन्हें आपने नहीं बदला। ऐप कनेक्शन बने रहते हैं।';

  @override
  String get packRemoveBots => 'इस पैक द्वारा बनाए गए बॉट भी हटाएँ';

  @override
  String packRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पैक हटाया गया। $count आइटम रह गए क्योंकि आपने उन्हें बदला था।',
      one: 'पैक हटाया गया। $count आइटम रह गए क्योंकि आपने उन्हें बदला था।',
      zero: 'पैक हटाया गया।',
    );
    return '$_temp0';
  }

  @override
  String get sharePackTitle => 'पैक के रूप में शेयर करें';

  @override
  String get sharePackRow => 'किसी और के लिए बॉट और स्किल्स का बंडल बनाएँ';

  @override
  String get sharePackHelp =>
      'कुंजियाँ, चैट, मेमोरी, आपके बारे में जानकारी और मॉडल का विकल्प कभी शामिल नहीं होते।';

  @override
  String get sharePackBots => 'बॉट';

  @override
  String get sharePackBotsHelp =>
      '5 तक चुनें। हर बॉट अपने निर्देश, स्किल्स और रूटीन साथ लाता है।';

  @override
  String get sharePackSkills => 'वर्कस्पेस स्किल्स';

  @override
  String get sharePackName => 'नाम';

  @override
  String get sharePackSummary => 'इसके बारे में एक पंक्ति';

  @override
  String get sharePackLook => 'इस डिवाइस की थीम शामिल करें';

  @override
  String get sharePackCheck => 'जाँचें और शेयर करें';

  @override
  String get sharePackFindingsTitle => 'कुछ पंक्तियाँ कुंजियों जैसी दिखती हैं';

  @override
  String get sharePackFindingsHelp =>
      'शेयर करने से पहले इन्हें जाँचें। ठीक करने के लिए वापस जाएँ, या सुरक्षित हों तो शेयर करें।';

  @override
  String sharePackFinding(String path, int line, String what) {
    return '$path, पंक्ति $line: $what';
  }

  @override
  String get sharePackGoBack => 'वापस जाएँ';

  @override
  String get sharePackAnyway => 'फिर भी शेयर करें';

  @override
  String get sharePackLinkTitle => 'आपका पैक लिंक';

  @override
  String sharePackLinkHelp(String date) {
    return 'Casama में साइन इन किया कोई भी व्यक्ति इसे $date तक खोल सकता है।';
  }

  @override
  String get sharePackShare => 'शेयर करें';

  @override
  String get sharePackSaveFile => 'फ़ाइल के रूप में सहेजें';

  @override
  String get sharePackLinkCopied => 'लिंक कॉपी किया गया।';

  @override
  String get sharePackStop => 'शेयर करना बंद करें';

  @override
  String get sharePackStopped => 'यह लिंक अब काम नहीं करता।';

  @override
  String pluginFromPack(String pack) {
    return '$pack पैक से';
  }

  @override
  String get pluginFromPackHelp =>
      'इसे इसके पैक के साथ गैलरी → इंस्टॉल किए गए पैक में अपडेट करें या हटाएँ।';

  @override
  String get pluginSettings => 'सेटिंग्स';

  @override
  String get pluginEditSettings => 'सेटिंग्स बदलें';

  @override
  String get pluginSettingsSaved => 'सेटिंग्स सहेजी गईं।';

  @override
  String get galleryPolicyKeyHelp =>
      'कोई रिपॉज़िटरी (repo/owner:name) या पैक (pack/name) भी टाइप किया जा सकता है।';

  @override
  String galleryPolicyUseKey(String key) {
    return '$key जोड़ें';
  }

  @override
  String galleryApprovalPack(String name) {
    return 'पैक: $name';
  }

  @override
  String get reportPackShare => 'इस पैक की रिपोर्ट करें';

  @override
  String get appLock => 'ऐप लॉक';

  @override
  String get appLockRow => 'Casama खुलने पर अनलॉक करने को कहें';

  @override
  String get appLockHelp =>
      'Casama खुलने पर और कुछ समय दूर रहने के बाद आपसे इसे अनलॉक करने को कहता है। इसके चालू रहने तक, आपका साइन-इन इस डिवाइस के कीचेन में सुरक्षित रहता है।';

  @override
  String get appLockSwitch => 'Casama लॉक करें';

  @override
  String get appLockLocked => 'Casama लॉक है';

  @override
  String get appLockUnlock => 'अनलॉक करें';

  @override
  String get appLockUnlockWithPasskey => 'पासकी से अनलॉक करें';

  @override
  String get appLockUnlockReason => 'Casama अनलॉक करें';

  @override
  String get appLockTurnOnReason => 'ऐप लॉक चालू करें';

  @override
  String get appLockConfirmReason => 'पुष्टि करें कि यह आप ही हैं';

  @override
  String get appLockConfirmTitle => 'पुष्टि करें कि यह आप ही हैं';

  @override
  String get approvalConfirmTitle => 'इसकी अनुमति दें?';

  @override
  String get approvalConfirmBody =>
      'यह उच्च जोखिम वाला अनुरोध है। क्या बॉट को आगे बढ़ने दें?';

  @override
  String get approvalConfirmAllow => 'अनुमति दें';

  @override
  String appLockUnlockWith(String method) {
    return '$method उपयोग करें।';
  }

  @override
  String get appLockDeviceIos => 'Face ID, Touch ID या आपका पासकोड';

  @override
  String get appLockDeviceAndroid => 'आपका फ़िंगरप्रिंट, चेहरा या स्क्रीन लॉक';

  @override
  String get appLockDeviceMac => 'Touch ID या आपके Mac का पासवर्ड';

  @override
  String get appLockDeviceWindows => 'Windows Hello';

  @override
  String get appLockDeviceOther => 'आपके डिवाइस का स्क्रीन लॉक';

  @override
  String appLockMethodDevice(String method) {
    return '$method से अनलॉक होता है';
  }

  @override
  String get appLockMethodPin => '6-अंकीय PIN से अनलॉक होता है';

  @override
  String get appLockMethodPasskey => 'पासकी से अनलॉक होता है';

  @override
  String get appLockPinHint => 'अपना PIN दर्ज करें';

  @override
  String appLockPinWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'गलत PIN। $count प्रयास शेष।',
      one: 'गलत PIN। $count प्रयास शेष।',
      zero: 'गलत PIN।',
    );
    return '$_temp0';
  }

  @override
  String get appLockPinStopped =>
      'बहुत बार गलत PIN डाला गया। Casama खोलने के लिए साइन आउट करें, फिर से साइन इन करें।';

  @override
  String get appLockFailed => 'यह काम नहीं कर सका। फिर से कोशिश करें।';

  @override
  String get appLockUnavailable =>
      'यह डिवाइस अभी Casama को अनलॉक नहीं कर सकता। वापस आने के लिए साइन आउट करें, फिर से साइन इन करें।';

  @override
  String get appLockSignOutConfirm =>
      'साइन आउट करने से इस डिवाइस पर ऐप लॉक बंद हो जाता है। Casama खोलने के लिए फिर से साइन इन करें।';

  @override
  String get appLockCallRinging => 'कॉल आ रही है। जवाब देने के लिए अनलॉक करें।';

  @override
  String get appLockRequiredTitle => 'ऐप लॉक चालू करें';

  @override
  String appLockRequiredBody(String workspace) {
    return '$workspace के लिए Casama खुलने वाले हर डिवाइस पर ऐप लॉक ज़रूरी है।';
  }

  @override
  String get appLockRequiredNoWay =>
      'यह ब्राउज़र इस सर्वर के साथ पासकी का उपयोग नहीं कर सकता, इसलिए Casama को लॉक नहीं कर सकता। अपने फ़ोन या कंप्यूटर पर ऐप में Casama खोलें।';

  @override
  String appLockRequiredBy(String workspace) {
    return 'चालू। $workspace द्वारा आवश्यक';
  }

  @override
  String get appLockTurnOn => 'चालू करें';

  @override
  String get appLockTurnedOn => 'ऐप लॉक चालू है';

  @override
  String get appLockNoWayHere =>
      'यह ब्राउज़र इस सर्वर के साथ पासकी का उपयोग नहीं कर सकता, इसलिए Casama को यहाँ लॉक नहीं किया जा सकता।';

  @override
  String get appLockNotChecked => 'यह आप ही हैं, इसकी पुष्टि नहीं हो सकी।';

  @override
  String get appLockPinSetupTitle => 'PIN चुनें';

  @override
  String get appLockPinAgainTitle => 'PIN फिर से दर्ज करें';

  @override
  String get appLockPinSetupBody =>
      '6 अंक। Casama खोलने के लिए इसे दर्ज करना होगा।';

  @override
  String get appLockPinNext => 'जारी रखें';

  @override
  String get appLockPinMismatch => 'PIN मेल नहीं खाए। फिर से चुनें।';

  @override
  String get appLockPinNotSaved => 'इस डिवाइस पर PIN सहेजा नहीं जा सका।';

  @override
  String get appLockPinChanged => 'PIN बदल गया';

  @override
  String get appLockChangePin => 'PIN बदलें';

  @override
  String get appLockAfter => 'इतनी देर बाद लॉक करें';

  @override
  String get appLockAfterHelp =>
      'पृष्ठभूमि में, छोटा किए जाने पर, या कंप्यूटर पर अन्य ऐप्स के पीछे रहने का समय।';

  @override
  String get appLockAfterImmediately => 'तुरंत';

  @override
  String get appLockAfterOneMinute => '1 मिनट';

  @override
  String get appLockAfterFiveMinutes => '5 मिनट';

  @override
  String get appLockAfterFifteenMinutes => '15 मिनट';

  @override
  String get appLockAfterOneHour => '1 घंटा';

  @override
  String get appLockBlockScreenshots => 'स्क्रीनशॉट ब्लॉक करें';

  @override
  String get appLockBlockScreenshotsHelp =>
      'स्क्रीनशॉट, स्क्रीन रिकॉर्डिंग और स्क्रीन शेयरिंग में Casama का कुछ भी नहीं दिखता।';

  @override
  String get appLockLockNow => 'अभी लॉक करें';

  @override
  String get appLockPrivacySection => 'अधिक गोपनीयता';

  @override
  String get appLockAskBeforeRisky => 'जोखिम भरे कामों की पुष्टि करें';

  @override
  String get appLockAskBeforeRiskyHelp =>
      'खाता हटाने, कुंजियाँ बनाने, बिलिंग बदलने, डेटा एक्सपोर्ट करने, उच्च जोखिम वाले अनुरोध मंज़ूर करने और कंप्यूटर का कंट्रोल लेने से पहले फिर से अनलॉक करें।';

  @override
  String get requireAppLock => 'ऐप लॉक अनिवार्य करें';

  @override
  String get requireAppLockHelp =>
      'सदस्यों को खोलने से पहले हर डिवाइस पर Casama को लॉक करना होगा। वेब पर इसके लिए पासकी लगती है।';

  @override
  String get requireAppLockOwnFirst => 'पहले इस डिवाइस पर ऐप लॉक चालू करें।';

  @override
  String get permLocation => 'लोकेशन';

  @override
  String get permLocationAlways => 'बैकग्राउंड में लोकेशन';

  @override
  String get permCamera => 'कैमरा';

  @override
  String get permMicrophone => 'माइक्रोफ़ोन';

  @override
  String get permSpeech => 'स्पीच रिकग्निशन';

  @override
  String get permPhotos => 'फ़ोटो';

  @override
  String get permContacts => 'संपर्क';

  @override
  String get permCalendar => 'कैलेंडर';

  @override
  String get permHealth => 'स्वास्थ्य';

  @override
  String get permNotifications => 'सूचनाएँ';

  @override
  String get permNotificationAccess => 'सूचना एक्सेस';

  @override
  String get permAccessibility => 'एक्सेसिबिलिटी';

  @override
  String get permScreenRecording => 'स्क्रीन रिकॉर्डिंग';

  @override
  String get permAutomation => 'ऑटोमेशन';

  @override
  String get permFullDisk => 'फ़ुल डिस्क एक्सेस';

  @override
  String get permSharedFolders => 'शेयर किए गए फ़ोल्डर';

  @override
  String get permLocalTools => 'लोकल टूल';

  @override
  String get cardPermissions => 'अनुमतियाँ';

  @override
  String permissionsTitle(String device) {
    return '$device के लिए इन्हें चालू करें';
  }

  @override
  String get permStateOn => 'चालू';

  @override
  String get permStateOff => 'बंद';

  @override
  String get permStateNotAsked => 'अभी तक नहीं पूछा गया';

  @override
  String get permStateLimited => 'सीमित';

  @override
  String get permStateUnknown => 'अज्ञात';

  @override
  String get permStateUnavailable => 'इस डिवाइस पर उपलब्ध नहीं';

  @override
  String get permStateUpdate => 'इसे यहाँ चालू करने के लिए Casama अपडेट करें';

  @override
  String get permTurnOn => 'चालू करें';

  @override
  String get permOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get permOpenHealth => 'Health खोलें';

  @override
  String get permHealthIosHow =>
      'Health में अपनी फ़ोटो पर टैप करें, फिर Apps, फिर Casama पर टैप करें, और वे चीज़ें चालू करें जिन्हें आपके बॉट पढ़ सकते हैं।';

  @override
  String get permChoose => 'चुनें';

  @override
  String get permRestart => 'Casama रीस्टार्ट करें';

  @override
  String get permRestartToFinish => 'पूरा करने के लिए Casama रीस्टार्ट करें';

  @override
  String permOpenedOn(String device) {
    return '$device पर खोला गया';
  }

  @override
  String permSentTo(String device) {
    return '$device पर भेजा गया: वहाँ सूचना पर टैप करें';
  }

  @override
  String permOffline(String device) {
    return '$device ऑफ़लाइन है';
  }

  @override
  String permRestarting(String device) {
    return '$device पर Casama रीस्टार्ट हो रहा है';
  }

  @override
  String permOnlyOwner(String device) {
    return 'केवल $device के मालिक इन्हें चालू कर सकते हैं';
  }

  @override
  String get permNotNowLine => 'अभी नहीं';

  @override
  String get permContinue => 'जारी रखें';

  @override
  String get permContinueMessage => 'ये चालू हो गए हैं, आगे बढ़ें।';

  @override
  String get permContinuedLine => 'चालू कर दिया गया';

  @override
  String get permissionsScreenTitle => 'अनुमतियाँ';

  @override
  String get permissionsScreenHelp =>
      'इस डिवाइस पर बॉट क्या उपयोग कर सकते हैं। जब तक आप टैप न करें, कुछ नहीं पूछा जाता।';

  @override
  String get permissionsRowHelp =>
      'इस डिवाइस पर लोकेशन, स्क्रीन, माइक्रोफ़ोन और बहुत कुछ';

  @override
  String permOtherDevice(String device) {
    return 'यह $device के लिए था। इसे चालू करने के लिए वहाँ Casama खोलें।';
  }

  @override
  String get permAnotherDevice => 'कोई दूसरा डिवाइस';

  @override
  String get permissionsNone => 'इस डिवाइस पर चालू करने के लिए कुछ नहीं है।';

  @override
  String get widgetNeedsYou => 'आपकी ज़रूरत है';

  @override
  String get widgetAllClear => 'सब ठीक है';

  @override
  String get widgetAllow => 'अनुमति दें';

  @override
  String get widgetDeny => 'मना करें';

  @override
  String get widgetReview => 'समीक्षा करें';

  @override
  String get widgetOpen => 'खोलें';

  @override
  String get widgetDoIt => 'कर दें';

  @override
  String get widgetRunNow => 'अभी चलाएँ';

  @override
  String get widgetStarted => 'शुरू हुआ';

  @override
  String get widgetStop => 'रोकें';

  @override
  String get widgetAsk => 'पूछें';

  @override
  String widgetAskBot(String bot) {
    return '$bot से पूछें';
  }

  @override
  String get widgetTalk => 'बात करें';

  @override
  String get widgetTry => 'आज़माएँ';

  @override
  String get widgetUpNext => 'आगे आने वाले';

  @override
  String get widgetNoRoutines => 'अभी कोई रूटीन नहीं';

  @override
  String get widgetWorking => 'काम कर रहा है';

  @override
  String get widgetWaiting => 'आपका इंतज़ार';

  @override
  String get widgetIdle => 'खाली';

  @override
  String widgetRepliedAt(String time) {
    return 'जवाब $time';
  }

  @override
  String get widgetBrief => 'सारांश';

  @override
  String widgetBriefAt(String time) {
    return 'सारांश $time पर';
  }

  @override
  String get widgetNoBrief => 'अभी कोई सारांश नहीं';

  @override
  String get widgetToday => 'आज';

  @override
  String get widgetCredits => 'क्रेडिट';

  @override
  String widgetCreditsLeft(String amount) {
    return '$amount शेष';
  }

  @override
  String widgetSpentToday(String amount) {
    return 'आज $amount';
  }

  @override
  String widgetUsedPct(String n) {
    return '$n% उपयोग';
  }

  @override
  String widgetResetsAt(String time) {
    return 'रीसेट $time';
  }

  @override
  String get widgetFinished => 'पूरा हुआ';

  @override
  String get widgetLibrary => 'लाइब्रेरी';

  @override
  String get widgetNoCreations => 'अभी कुछ बना नहीं';

  @override
  String get widgetTasks => 'कार्य';

  @override
  String get widgetTodo => 'बाक़ी';

  @override
  String get widgetInProgress => 'प्रगति पर';

  @override
  String get widgetInReview => 'समीक्षा में';

  @override
  String get widgetBlocked => 'अटका हुआ';

  @override
  String get widgetSignIn => 'साइन इन के लिए Casama खोलें';

  @override
  String get widgetNoBots => 'अपने पहले बॉट से मिलें';

  @override
  String widgetAsOf(String time) {
    return '$time तक';
  }

  @override
  String get widgetUpdateServer =>
      'यह विजेट उपयोग करने के लिए अपना Casama सर्वर अपडेट करें';

  @override
  String widgetNeedsOkFrom(String bot) {
    return '$bot को आपकी मंज़ूरी चाहिए';
  }

  @override
  String widgetSuggests(String bot) {
    return '$bot का सुझाव है';
  }

  @override
  String widgetTakeOver(String bot) {
    return '$bot को चाहिए कि आप कंट्रोल लें';
  }

  @override
  String widgetNextBrief(String time) {
    return 'अगला सारांश $time';
  }

  @override
  String get widgetNothingNext => 'कुछ निर्धारित नहीं';

  @override
  String get widgetsTitle => 'विजेट';

  @override
  String get widgetsRow => 'होम स्क्रीन और लॉक स्क्रीन पर आपके बॉट';

  @override
  String get widgetsIntro =>
      'विजेट बिना Casama खोले दिखाते हैं कि आपके बॉट क्या कर रहे हैं और किसमें आपका इंतज़ार है।';

  @override
  String get widgetNameBot => 'बॉट';

  @override
  String get widgetNameRoutines => 'रूटीन';

  @override
  String get widgetDescNeedsYou =>
      'देखें कि कौन-से बॉट आपका इंतज़ार कर रहे हैं';

  @override
  String get widgetDescBot => 'देखें कि एक बॉट क्या कर रहा है';

  @override
  String get widgetDescAsk => 'एक टैप में बॉट से पूछें या बात करें';

  @override
  String get widgetDescRoutines => 'देखें कि आगे क्या चलता है और उसे अभी चलाएँ';

  @override
  String get widgetDescToday => 'एक बड़े विजेट में अपना पूरा दिन देखें';

  @override
  String get widgetDescBrief => 'अपना सुबह का सारांश पढ़ें';

  @override
  String get widgetDescLibrary => 'देखें कि आपके बॉट ने हाल ही में क्या बनाया';

  @override
  String get widgetDescTasks => 'देखें कि कार्य बोर्ड किस स्थिति में है';

  @override
  String get widgetDescCredits => 'अपने क्रेडिट पर नज़र रखें';

  @override
  String get widgetsAddToHome => 'होम स्क्रीन पर जोड़ें';

  @override
  String get widgetsPinUnsupported =>
      'आपका लॉन्चर यहाँ से विजेट नहीं जोड़ सकता। अपनी होम स्क्रीन पर खाली जगह को दबाकर रखें, विजेट पर टैप करें और Casama चुनें।';

  @override
  String get widgetsHowToAdd => 'जोड़ने का तरीका';

  @override
  String get widgetsHowToIos =>
      'अपनी होम स्क्रीन पर खाली जगह को दबाकर रखें, संपादित करें पर टैप करें, फिर विजेट जोड़ें और Casama चुनें।';

  @override
  String get widgetsHowToMac =>
      'मेनू बार में तारीख़ और समय पर क्लिक करें, फिर विजेट संपादित करें चुनें और Casama चुनें। या डेस्कटॉप पर राइट-क्लिक करके विजेट संपादित करें चुनें।';

  @override
  String get widgetsLockScreen => 'लॉक स्क्रीन और नियंत्रण';

  @override
  String get widgetsLockScreenHelp =>
      'लॉक स्क्रीन को दबाकर रखें, कस्टमाइज़ करें पर टैप करें, फिर लॉक स्क्रीन चुनें और घड़ी के नीचे की जगह पर टैप करके आपकी ज़रूरत है, आगे आने वाले, बॉट या क्रेडिट जोड़ें। अनलॉक करने तक अनुरोध छिपा रहता है।';

  @override
  String get widgetsControlsHelp =>
      'कंट्रोल सेंटर खोलें, दबाकर रखें, एक नियंत्रण जोड़ें पर टैप करें और Casama से पूछें, किसी बॉट से बात करें या रूटीन चलाएँ चुनें। ये लॉक स्क्रीन के कोनों और एक्शन बटन में भी आ जाते हैं।';

  @override
  String get widgetsShowDetails => 'विजेट में विवरण दिखाएँ';

  @override
  String get widgetsShowDetailsHelp =>
      'ऐप लॉक चालू होने पर, विजेट केवल संख्याएँ और बॉट के नाम दिखाते हैं, और उनके बटन Casama खोलते हैं। अनुरोध, संदेश और रूटीन के नाम भी दिखाने के लिए इसे चालू करें।';

  @override
  String get widgetsShowDetailsNoLock =>
      'केवल तब मायने रखता है जब ऐप लॉक चालू हो। इसके बिना विजेट विवरण दिखाते हैं।';

  @override
  String widgetsShowDetailsRequired(String workspace) {
    return '$workspace के लिए ऐप लॉक ज़रूरी है, इसलिए विजेट विवरण छिपाकर रखते हैं।';
  }

  @override
  String get widgetsPinBot => 'किसी बॉट को अपनी होम स्क्रीन पर पिन करें';

  @override
  String get widgetsPinBotHelp =>
      'बॉट को उसके अपने आइकन के रूप में आपकी होम स्क्रीन पर रखता है। चैट करने के लिए उस पर टैप करें।';

  @override
  String get widgetsPin => 'पिन करें';

  @override
  String get widgetNudgeNeedsYou =>
      'आपकी ज़रूरत है विजेट से अपनी होम स्क्रीन से ही अनुरोधों का जवाब दें।';

  @override
  String get widgetNudgeRoutines =>
      'रूटीन विजेट से अपनी होम स्क्रीन से ही रूटीन चलाएँ।';

  @override
  String get widgetNameCanvas => 'Canvas';

  @override
  String get widgetDescCanvas =>
      'दिखाता है कि आपके बॉट वहाँ क्या रखते हैं, जैसे दैनिक श्लोक या उल्टी गिनती';

  @override
  String get canvasEmpty => 'यहाँ कुछ रखने के लिए किसी बॉट से कहें';

  @override
  String get canvasTry => 'आज़माएँ: मेरी लॉक स्क्रीन पर एक दैनिक श्लोक रखें';

  @override
  String get canvasAutomatic => 'स्वचालित';

  @override
  String canvasIn(String time) {
    return '$time में';
  }

  @override
  String canvasSince(String time) {
    return '$time से';
  }

  @override
  String get canvasNow => 'अभी';

  @override
  String canvasLeft(String n) {
    return '$n शेष';
  }

  @override
  String get canvasLeftUnit => 'शेष';

  @override
  String canvasDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन',
      one: 'दिन',
      zero: 'दिन',
    );
    return '$_temp0';
  }

  @override
  String get canvasCardLabel => 'विजेट';

  @override
  String canvasPreviewAsk(String bot) {
    return '$bot इसे आपके विजेट पर दिखाना चाहता है';
  }

  @override
  String canvasPreviewAskHelp(String bot) {
    return 'एक बार हाँ कहने पर, $bot बिना पूछे इसे बदल सकता है। सेटिंग्स, विजेट में इसे कभी भी रोका जा सकता है।';
  }

  @override
  String canvasPreviewSet(String bot) {
    return '$bot ने इसे आपके विजेट पर रखा';
  }

  @override
  String get canvasShow => 'मेरे विजेट पर दिखाएँ';

  @override
  String get canvasShowing => 'आपके विजेट पर दिख रहा है';

  @override
  String canvasNotShown(String bot) {
    return 'नहीं दिखाया गया। $bot किसी और दिन फिर से पूछ सकता है।';
  }

  @override
  String get canvasGone => 'अब आपके विजेट पर नहीं है';

  @override
  String get canvasNotPlaced => 'इसे देखने के लिए Canvas विजेट जोड़ें।';

  @override
  String get canvasHowToIos =>
      'होम स्क्रीन या लॉक स्क्रीन को दबाकर रखें, संपादित करें पर टैप करें, फिर विजेट जोड़ें और Casama, फिर Canvas चुनें।';

  @override
  String get canvasHowToMac =>
      'डेस्कटॉप पर राइट-क्लिक करें, विजेट संपादित करें चुनें और Casama, फिर Canvas चुनें।';

  @override
  String get canvasHowToElsewhere =>
      'इसे वहाँ देखने के लिए अपने फ़ोन या Mac पर Casama का Canvas विजेट जोड़ें।';

  @override
  String get canvasAdded => 'Canvas विजेट जोड़ा गया';

  @override
  String get canvasLockScreen => 'लॉक स्क्रीन पर';

  @override
  String get widgetsFromBots => 'आपके बॉट की ओर से';

  @override
  String get widgetsFromBotsEmpty =>
      'अभी कुछ नहीं। किसी बॉट से कुछ ऐसा कहें जैसे “मेरी लॉक स्क्रीन पर एक दैनिक श्लोक रखें”।';

  @override
  String canvasSetAt(String time) {
    return '$time सेट किया गया';
  }

  @override
  String canvasOnDevices(String devices) {
    return '$devices पर दिख रहा है';
  }

  @override
  String get canvasNoWidget => 'अभी कोई Canvas विजेट नहीं रखा गया है';

  @override
  String get canvasPausedLine => 'रुका हुआ';

  @override
  String get canvasWaitingLine => 'आपकी हाँ की प्रतीक्षा में';

  @override
  String get canvasHideLocked => 'लॉक फ़ोन पर छिपाएँ';

  @override
  String get canvasPause => 'रोकें';

  @override
  String get canvasResume => 'फिर से शुरू करें';

  @override
  String get canvasClear => 'साफ़ करें';

  @override
  String canvasClearTitle(String name) {
    return '$name साफ़ करें?';
  }

  @override
  String canvasClearMessage(String bot) {
    return 'यह आपके विजेट से हट जाता है। $bot वहाँ फिर से कुछ रख सकता है।';
  }

  @override
  String get canvasAllowedBots => 'आपके विजेट पर बॉट';

  @override
  String get canvasMayShow => 'आपके विजेट पर चीज़ें दिखा सकता है';

  @override
  String canvasStopTitle(String bot) {
    return '$bot को रोकें?';
  }

  @override
  String canvasStopMessage(String bot) {
    return '$bot आपके विजेट पर जो दिखाता है वह साफ़ हो जाता है, और उसे फिर से पूछना होगा।';
  }

  @override
  String get canvasStop => 'रोकें';

  @override
  String get canvasDeviceIos => 'iPhone';

  @override
  String get canvasDeviceAndroid => 'Android फ़ोन';

  @override
  String get canvasDeviceMac => 'Mac';

  @override
  String get widgetNudgeAction => 'दिखाएँ';

  @override
  String get widgetLowRisk => 'कम जोखिम';

  @override
  String get widgetThisMonth => 'इस महीने';

  @override
  String get watchNow => 'अभी';

  @override
  String get watchAsk => 'पूछें';

  @override
  String watchAskBot(String bot) {
    return '$bot से पूछें';
  }

  @override
  String get watchBots => 'बॉट';

  @override
  String get watchUpNext => 'आगे';

  @override
  String get watchBrief => 'सारांश';

  @override
  String get watchSettings => 'सेटिंग्स';

  @override
  String get watchChat => 'चैट';

  @override
  String get watchTalk => 'बात करें';

  @override
  String get watchCredits => 'क्रेडिट';

  @override
  String get watchNeedsYou => 'आपकी ज़रूरत है';

  @override
  String get watchNeedsYouOne => '1 इंतज़ार में';

  @override
  String watchNeedsYouMany(String count) {
    return '$count इंतज़ार में';
  }

  @override
  String get watchNeedsOk => 'आपकी मंज़ूरी चाहिए';

  @override
  String watchNeedsOkFrom(String bot) {
    return '$bot को मंज़ूरी चाहिए';
  }

  @override
  String watchSuggests(String bot) {
    return '$bot का सुझाव';
  }

  @override
  String get watchTakeOver => 'चाहता है कि आप कंट्रोल लें';

  @override
  String get watchAllClear => 'सब ठीक है';

  @override
  String get watchNothingWaiting => 'इंतज़ार में कुछ नहीं';

  @override
  String get watchAllow => 'अनुमति दें';

  @override
  String get watchDeny => 'मना करें';

  @override
  String get watchHoldToAllow => 'अनुमति के लिए दबाकर रखें';

  @override
  String get watchHoldHint => 'अनुमति दें? अनुमति देने के लिए डबल टैप करें।';

  @override
  String get watchReview => 'समीक्षा करें';

  @override
  String get watchReviewOnIphone => 'iPhone पर समीक्षा करें';

  @override
  String get watchReviewOnPhone => 'फ़ोन पर समीक्षा करें';

  @override
  String get watchWhyHighRisk => 'उच्च जोखिम: फ़ोन पर जवाब दें';

  @override
  String get watchWhyPayment => 'भुगतान का जवाब फ़ोन पर दिया जाता है';

  @override
  String get watchWhySetting => 'आपकी सेटिंग्स इसे फ़ोन पर रखती हैं';

  @override
  String get watchWhyWorkspace => 'आपका वर्कस्पेस इसे फ़ोन पर रखता है';

  @override
  String get watchWhyNotYours =>
      'केवल वही व्यक्ति इसे अनुमति दे सकता है जिसने यह चैट शुरू की';

  @override
  String get watchHighRisk => 'उच्च जोखिम';

  @override
  String get watchMediumRisk => 'मध्यम जोखिम';

  @override
  String get watchLowRisk => 'कम जोखिम';

  @override
  String get watchAllowed => 'अनुमत';

  @override
  String get watchDenied => 'अस्वीकृत';

  @override
  String get watchDone => 'हो गया';

  @override
  String get watchAlreadyAnswered => 'पहले ही जवाब दिया गया';

  @override
  String get watchLockToAllow =>
      'इससे अनुमति देने के लिए इस वॉच पर पासकोड सेट करें';

  @override
  String get watchDoIt => 'कर दें';

  @override
  String get watchNotNow => 'अभी नहीं';

  @override
  String get watchOpenOnIphone => 'iPhone पर खोलें';

  @override
  String get watchOpenOnPhone => 'फ़ोन पर खोलें';

  @override
  String get watchSentToPhone => 'आपके फ़ोन पर भेजा गया';

  @override
  String get watchWorking => 'काम जारी';

  @override
  String watchIsWorking(String bot) {
    return '$bot काम कर रहा है';
  }

  @override
  String get watchWaitingForYou => 'आपका इंतज़ार';

  @override
  String watchRepliedAt(String time) {
    return 'जवाब $time';
  }

  @override
  String get watchIdle => 'खाली';

  @override
  String get watchOff => 'बंद';

  @override
  String watchStepCount(String count) {
    return 'चरण $count';
  }

  @override
  String get watchStop => 'रोकें';

  @override
  String get watchStopped => 'रोका गया';

  @override
  String get watchFinished => 'पूरा हुआ';

  @override
  String get watchProblem => 'समस्या के कारण रुका';

  @override
  String get watchCouldntFinish => 'पूरा नहीं हो सका';

  @override
  String get watchListening => 'सुन रहा है…';

  @override
  String get watchTapToStop => 'रोकने के लिए टैप करें';

  @override
  String get watchTypeInstead => 'इसके बजाय टाइप करें';

  @override
  String get watchSending => 'भेजा जा रहा है…';

  @override
  String get watchHeard => 'सुना गया';

  @override
  String get watchUndo => 'वापस लें';

  @override
  String get watchKeptOffline => 'सहेजा गया। ऑनलाइन आने पर भेज दिया जाएगा';

  @override
  String watchKeptOld(String time) {
    return '$time पर पूछा गया संदेश भेजें?';
  }

  @override
  String get watchSend => 'भेजें';

  @override
  String get watchDiscard => 'हटाएँ';

  @override
  String get watchMicDenied =>
      'आवाज़ से पूछने के लिए सेटिंग्स में माइक्रोफ़ोन की अनुमति दें';

  @override
  String get watchNoDictation =>
      'इस सर्वर में वॉइस सेवा नहीं है। इसके बजाय टाइप करें उपयोग करें';

  @override
  String get watchDidntCatch => 'समझ नहीं आया। फिर से कोशिश करें';

  @override
  String get watchReply => 'जवाब दें';

  @override
  String get watchReadAloud => 'बोलकर सुनाएँ';

  @override
  String get watchStopReading => 'पढ़ना बंद करें';

  @override
  String get watchContinuesOnIphone => 'iPhone पर जारी है';

  @override
  String get watchContinuesOnPhone => 'फ़ोन पर जारी है';

  @override
  String get watchReplyReady => 'जवाब तैयार है';

  @override
  String get watchYou => 'आप';

  @override
  String get watchQuickYes => 'हाँ';

  @override
  String get watchQuickNo => 'नहीं';

  @override
  String get watchQuickTellMore => 'और बताएँ';

  @override
  String get watchQuickNotNow => 'अभी नहीं';

  @override
  String get watchRunNow => 'अभी चलाएँ';

  @override
  String get watchStarted => 'शुरू हुआ';

  @override
  String watchInMinutes(String minutes) {
    return '$minutes मिनट में';
  }

  @override
  String get watchNoRoutines => 'अभी कोई रूटीन नहीं';

  @override
  String watchBriefAt(String time) {
    return '$time पर सारांश';
  }

  @override
  String watchBriefTomorrow(String time) {
    return 'कल $time पर सारांश';
  }

  @override
  String get watchNoBrief => 'कोई सारांश सेट नहीं';

  @override
  String get watchNoBots => 'अभी कोई बॉट नहीं। अपने फ़ोन पर बनाएँ';

  @override
  String get watchSigningIn => 'साइन इन हो रहा है';

  @override
  String watchSignedInAs(String name) {
    return '$name के रूप में साइन इन';
  }

  @override
  String get watchOpenPhoneToFinishIphone =>
      'पूरा करने के लिए iPhone पर Casama खोलें';

  @override
  String get watchOpenPhoneToFinish => 'पूरा करने के लिए फ़ोन पर Casama खोलें';

  @override
  String get watchUseCode => 'कोड से साइन इन करें';

  @override
  String get watchCodeHelp =>
      'इसे अपने फ़ोन या कंप्यूटर पर Casama में टाइप करें: सेटिंग्स → वॉच';

  @override
  String get watchNewCode => 'नया कोड';

  @override
  String get watchSignedOut => 'यह वॉच साइन आउट है';

  @override
  String get watchOpenToSignIn => 'साइन इन के लिए Casama खोलें';

  @override
  String watchAsOf(String time) {
    return '$time तक';
  }

  @override
  String get watchOffline => 'ऑफ़लाइन';

  @override
  String get watchCouldntReach => 'Casama तक नहीं पहुँच सका';

  @override
  String get watchTryAgain => 'फिर से कोशिश करें';

  @override
  String get watchServerTooOld =>
      'वॉच उपयोग करने के लिए अपना Casama सर्वर अपडेट करें';

  @override
  String get watchOutOfCredits => 'क्रेडिट समाप्त';

  @override
  String get watchDailyLimitReached => 'दैनिक सीमा पूरी हुई';

  @override
  String get watchPlanLimitReached => 'प्लान की सीमा पूरी हुई';

  @override
  String get watchTalkOnPhone => 'आपके फ़ोन पर कॉल शुरू हो रही है';

  @override
  String get watchSignOut => 'इस वॉच से साइन आउट करें';

  @override
  String get watchHideDetails => 'कलाई नीचे होने पर विवरण छिपाएँ';

  @override
  String get watchReadRepliesAloud => 'जवाब बोलकर सुनाएँ';

  @override
  String get watchAskUses => 'पूछने का बॉट';

  @override
  String get watchWorkspace => 'वर्कस्पेस';

  @override
  String get watchSignedInAsLabel => 'साइन-इन खाता';

  @override
  String get watchCompNeedsYou => 'आपकी ज़रूरत है';

  @override
  String get watchCompAsk => 'बॉट से पूछें';

  @override
  String get watchCompBot => 'बॉट';

  @override
  String get watchCompUpNext => 'आगे';

  @override
  String get watchCompCasama => 'Casama';

  @override
  String get watchCompDescNeedsYou =>
      'कितने अनुरोध प्रतीक्षा में हैं, और पहला अनुरोध';

  @override
  String get watchCompDescAsk => 'एक टैप में आवाज़ से बॉट से पूछें';

  @override
  String get watchCompDescBot => 'बॉट की स्थिति और वह क्या कर रहा है';

  @override
  String get watchCompDescUpNext => 'अगला रूटीन और उसके चलने का समय';

  @override
  String get watchCompDescCredits => 'इस अवधि में उपयोग हुए क्रेडिट';

  @override
  String get watchNeedYouShort => 'इंतज़ार में';

  @override
  String get watchControlAsk => 'Casama से पूछें';

  @override
  String get watchControlTalk => 'बॉट से बात करें';

  @override
  String get watchControlRun => 'रूटीन चलाएँ';

  @override
  String watchSiriNeeds(String count, String text) {
    return '$count को आपकी ज़रूरत है। पहला: $text';
  }

  @override
  String get watchPhoneTitle => 'वॉच';

  @override
  String get watchPhoneIntro =>
      'अपनी कलाई से ही बॉट को जवाब दें, आवाज़ से पूछें और देखें कि कौन काम कर रहा है।';

  @override
  String get watchPhoneWatches => 'साइन-इन वॉच';

  @override
  String get watchPhoneNone =>
      'अभी कोई वॉच साइन इन नहीं है। अपनी वॉच पर Casama खोलें और यह अपने-आप साइन इन हो जाती है।';

  @override
  String watchPhoneLastUsed(String time) {
    return 'अंतिम उपयोग $time';
  }

  @override
  String get watchPhoneNeverUsed => 'अभी उपयोग नहीं हुई';

  @override
  String get watchPhoneRemove => 'हटाएँ';

  @override
  String watchPhoneRemoveTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get watchPhoneRemoveBody =>
      'यह तुरंत साइन आउट हो जाती है। इसे बाद में फिर से साइन इन किया जा सकता है।';

  @override
  String get watchPhoneUseCode => 'कोड से वॉच साइन इन करें';

  @override
  String get watchPhoneCodeHint => 'आपकी वॉच पर दिखने वाला कोड';

  @override
  String watchPhoneCodeAsk(String name) {
    return '$name को साइन इन करें?';
  }

  @override
  String watchPhoneCodeAskBody(String workspace) {
    return 'यह आपके रूप में $workspace में साइन इन हो जाएगी। केवल अपनी ही वॉच पर दिखने वाले कोड को अनुमति दें।';
  }

  @override
  String get watchPhoneCodeAllow => 'साइन इन करें';

  @override
  String get watchPhoneCodeWrong => 'वह कोड काम नहीं आया। अपनी वॉच पर जाँचें';

  @override
  String get watchPhoneCodeTaken =>
      'यह वॉच अभी किसी दूसरे खाते में साइन इन है। वहाँ सेटिंग्स → वॉच में इसे हटाएँ, फिर नया कोड पाएँ';

  @override
  String watchPhoneElsewhere(String workspace) {
    return '$workspace में साइन इन';
  }

  @override
  String get watchPhoneElsewhereUnknown => 'किसी दूसरे वर्कस्पेस में साइन इन';

  @override
  String watchPhoneSignedIn(String name) {
    return '$name साइन इन है';
  }

  @override
  String get watchPhoneAllowTitle => 'वॉच से अनुमति दें';

  @override
  String get watchPhoneAllowMedium => 'कम और मध्यम जोखिम';

  @override
  String get watchPhoneAllowMediumBody =>
      'कम जोखिम एक टैप में, मध्यम जोखिम दबाकर रखने पर। उच्च जोखिम और भुगतान के लिए हमेशा आपका फ़ोन ज़रूरी है।';

  @override
  String get watchPhoneAllowLow => 'केवल कम जोखिम';

  @override
  String get watchPhoneAllowNone => 'कभी नहीं';

  @override
  String get watchPhoneDetails => 'वॉच पर विवरण दिखाएँ';

  @override
  String get watchPhoneDetailsBody =>
      'बंद: वॉच केवल गिनती और बॉट के नाम दिखाती है, वह नहीं जो बॉट ने लिखा।';

  @override
  String get watchPhoneQuickReplies => 'त्वरित जवाब';

  @override
  String get watchPhoneQuickRepliesBody =>
      'छोटे जवाब जिन्हें जवाब की सूचना से भेजा जा सकता है। छह तक।';

  @override
  String get watchPhoneQuickAdd => 'त्वरित जवाब जोड़ें';

  @override
  String get watchPhoneQuickReset => 'पहले से मौजूद जवाब उपयोग करें';

  @override
  String get watchPhoneHowTo => 'अपने वॉच फ़ेस पर Casama जोड़ें';

  @override
  String get watchPhoneHowToApple =>
      'अपने वॉच फ़ेस को दबाकर रखें, संपादित करें पर टैप करें, फिर कॉम्प्लिकेशन के लिए Casama चुनें। स्मार्ट स्टैक में Casama खोजने के लिए फ़ेस पर Digital Crown घुमाएँ।';

  @override
  String get watchPhoneHowToWear =>
      'Casama कॉम्प्लिकेशन जोड़ने के लिए अपने वॉच फ़ेस को दबाकर रखें। फ़ेस से बाईं ओर स्वाइप करें और Casama टाइल जोड़ने के लिए + पर टैप करें।';

  @override
  String watchPhoneSigningInBanner(String name) {
    return '$name साइन इन हो रहा है…';
  }

  @override
  String get watchPhoneLockAsk => 'अपनी वॉच साइन इन करें?';

  @override
  String get watchPhoneNudge =>
      'Casama आपकी वॉच पर भी है। अपनी कलाई से बॉट को जवाब दें।';

  @override
  String get watchPhoneHandoffTitle => 'आपकी वॉच से';

  @override
  String get watchPhoneRow => 'आपकी Apple Watch या Wear OS वॉच पर आपके बॉट';

  @override
  String get watchPhoneAllowLowBody =>
      'कम जोखिम एक टैप में। बाकी सब के लिए आपका फ़ोन ज़रूरी है।';

  @override
  String get watchPhoneAllowNoneBody =>
      'वॉच केवल मना कर सकती है। अनुमति अपने फ़ोन पर दें।';

  @override
  String get watchPhoneDetailsLockOff =>
      'बंद किया गया क्योंकि ऐप लॉक चालू है, इसलिए आपकी वॉच चैट से कोई शब्द नहीं दिखाती। उन्हें देखने के लिए इसे चालू करें।';

  @override
  String get watchPhoneQuickHint => 'एक छोटा जवाब';

  @override
  String get watchPhoneQuickTooLong => '40 अक्षरों तक';

  @override
  String get watchPhoneQuickMoveUp => 'ऊपर ले जाएँ';

  @override
  String get watchPhoneQuickMoveDown => 'नीचे ले जाएँ';

  @override
  String get watchPhoneQuickDelete => 'यह जवाब हटाएँ';

  @override
  String get watchPhoneCodeBody =>
      'अपनी वॉच पर Casama खोलें और “कोड से साइन इन करें” चुनें।';

  @override
  String get watchPhoneAppleWatch => 'Apple Watch';

  @override
  String get watchPhoneWearOs => 'Wear OS';

  @override
  String get watchCompDescWorking => 'कौन काम कर रहा है और क्या कर रहा है';

  @override
  String get watchCompDescBrief => 'आज सुबह का सारांश';

  @override
  String get watchCodeWaiting => 'कोड की प्रतीक्षा में…';

  @override
  String watchCodeA11y(String code) {
    return 'साइन-इन कोड $code';
  }

  @override
  String get watchChooseBot => 'एक बॉट चुनें';

  @override
  String get watchChannelRequests => 'अनुरोध';

  @override
  String get watchChannelReplies => 'जवाब';

  @override
  String get watchChannelRuns => 'काम कर रहे बॉट';

  @override
  String get watchChannelOther => 'अन्य';

  @override
  String get watchOtherWorkspace =>
      'यह किसी दूसरे वर्कस्पेस में है। इसका जवाब अपने फ़ोन पर दें';

  @override
  String get watchReplySent => 'भेजा गया';

  @override
  String get watchReplyNotSent => 'आपका जवाब नहीं भेजा जा सका';

  @override
  String watchAskDropped(String time) {
    return '$time पर आपने जो पूछा वह नहीं भेजा जा सका';
  }

  @override
  String get watchNeedsHttps =>
      'यह वॉच आपके सर्वर से केवल https पर या आपके होम नेटवर्क पर ही जुड़ सकती है';

  @override
  String get watchSignIn => 'साइन इन करें';

  @override
  String get watchNotOnWatch =>
      'यह वॉच इसका जवाब नहीं दे सकती। इसे अपने फ़ोन पर खोलें';

  @override
  String watchMoreOnPhone(String count) {
    return 'आपके फ़ोन पर $count और';
  }

  @override
  String get watchShareCrashReports => 'क्रैश रिपोर्ट शेयर करें';

  @override
  String get showList => 'सूची दिखाएँ';

  @override
  String get hideList => 'सूची छिपाएँ';

  @override
  String get panePickLibrary => 'इसे यहाँ देखने के लिए लाइब्रेरी से कुछ चुनें।';

  @override
  String get panePickSetting => 'इसे यहाँ देखने के लिए कोई सेटिंग चुनें।';

  @override
  String get trackpad => 'ट्रैकपैड';

  @override
  String get trackpadHint =>
      'एक उंगली पॉइंटर चलाती है, दो स्क्रॉल करती हैं, एक टैप क्लिक करता है।';

  @override
  String get trackpadTakeControl => 'ट्रैकपैड उपयोग करने के लिए कंट्रोल लें।';

  @override
  String get foldScreenTitle => 'फ़ोल्डिंग स्क्रीन';

  @override
  String get foldRowHelp =>
      'Casama को इस डिवाइस की स्क्रीन के बारे में क्या दिखता है';

  @override
  String get foldScreenHelp =>
      'Casama को अभी यह डिवाइस कैसे पकड़ा गया है और इसका फ़ोल्ड कहाँ है, यह दिखता है। डिवाइस खोलें, बंद करें या मोड़ें और संख्याएँ बदलती जाएँगी। अगर स्क्रीन गड़बड़ दिखे तो इन्हें कॉपी करें।';

  @override
  String get foldPose => 'स्थिति';

  @override
  String get foldWindow => 'विंडो';

  @override
  String get foldInsets => 'सुरक्षित क्षेत्र';

  @override
  String get foldStrip => 'साइड पट्टी';

  @override
  String get foldFold => 'फ़ोल्ड';

  @override
  String get foldHinge => 'हिंज';

  @override
  String get foldSystemSays => 'सिस्टम क्या रिपोर्ट करता है';

  @override
  String get inviteGateLine => 'Casama Cloud अभी केवल इनवाइट से उपलब्ध है।';

  @override
  String get inviteGateSelfHost =>
      'अपने सर्वर पर Casama चलाना सभी के लिए खुला है।';

  @override
  String get joinTheWaitlist => 'वेटलिस्ट में जुड़ें';

  @override
  String get iHaveAnInvite => 'मेरे पास इनवाइट है';

  @override
  String get waitlistSubtitle =>
      'हम लोगों को एक बार में कुछ-कुछ करके प्रवेश देते हैं। आपकी बारी आने पर आपको एक ईमेल मिलेगा।';

  @override
  String get waitlistNote => 'आपको सबसे पहले किसी बॉट से क्या काम करवाना है?';

  @override
  String get waitlistNoteHint => 'वैकल्पिक';

  @override
  String get waitlistSelfHosting => 'Casama मेरे अपने सर्वर पर चलता है';

  @override
  String get waitlistNewsletter =>
      'मुझे Casama का मासिक ईमेल भी भेजें (महीने में ज़्यादा से ज़्यादा एक बार)';

  @override
  String get waitlistAppleRelay =>
      'यह वह निजी पता है जो Apple ने आपके लिए बनाया है। अगर Apple से साइन इन करना हो तो इसे सहेजकर रखें; Apple हमारे ईमेल आपके इनबॉक्स में फ़ॉरवर्ड करता है।';

  @override
  String get waitlistJoinedTitle => 'आपका नाम सूची में जुड़ गया है।';

  @override
  String get waitlistJoinedBody =>
      'हम लोगों को एक बार में कुछ-कुछ करके प्रवेश देते हैं। आपकी बारी आने पर आपको एक ईमेल मिलेगा, और जब तक आपने मासिक ईमेल के लिए न कहा हो, कुछ और नहीं। क्या आपके किसी परिचित के पास Casama है? उनके इनवाइट से आपको तुरंत प्रवेश मिल जाता है।';

  @override
  String get waitlistJoinedCode => 'इनवाइट कोड है? इसे यहाँ दर्ज करें।';

  @override
  String get waitlistJoinedSelfHost =>
      'इंतज़ार नहीं करना? Casama ओपन सोर्स है। इसे आज ही अपने कंप्यूटर पर चलाएँ।';

  @override
  String get waitlistRunItYourself => 'इसे खुद चलाएँ';

  @override
  String get inviteSubtitle =>
      'अपना इनवाइट कोड दर्ज करें, या इनवाइट लिंक पेस्ट करें।';

  @override
  String get inviteCodeLabel => 'इनवाइट कोड';

  @override
  String get inviteNotFound =>
      'यह कोड किसी भी इनवाइट से मेल नहीं खाता। इसे जाँचें और फिर से कोशिश करें।';

  @override
  String inviteFromName(String name) {
    return '$name ने आपको Casama में इनवाइट किया';
  }

  @override
  String get inviteFromFriend => 'एक दोस्त ने आपको Casama में इनवाइट किया';

  @override
  String inviteFromCampaign(String label) {
    return 'आपका इनवाइट: $label';
  }

  @override
  String get inviteFromCasama => 'Casama के लिए आपका इनवाइट';

  @override
  String get inviteChooseSignIn =>
      'अब चुनें कि साइन इन कैसे करना है। वही पता उपयोग करें जो आपको अपने खाते के लिए चाहिए।';

  @override
  String get inviteGoneHelp =>
      'ये इनवाइट समाप्त हो चुके हैं। अपना ईमेल दर्ज करें और आपको पंक्ति में आगे रखते हुए वेटलिस्ट में जोड़ दिया जाएगा।';

  @override
  String get inviteEmailHelp =>
      'हम इस पते को प्रवेश देंगे, फिर इसे एक साइन-इन लिंक भेजेंगे।';

  @override
  String inviteCheckInbox(String email) {
    return 'आपको प्रवेश मिल गया है। साइन-इन लिंक के लिए $email जाँचें, या उसका कोड यहाँ टाइप करें।';
  }

  @override
  String get inviteWaitlistedTitle => 'आप वेटलिस्ट में हैं';

  @override
  String get inviteWaitlisted =>
      'ये इनवाइट समाप्त हो चुके हैं, लेकिन आप पंक्ति में आगे हैं।';

  @override
  String get inviteUseEmailHere =>
      'इस डिवाइस पर “ईमेल से जारी रखें” उपयोग करें। Apple और Google, iPhone, Mac और Android ऐप्स में इनवाइट के साथ काम करते हैं।';

  @override
  String get inviteDifferentCode => 'दूसरा कोड उपयोग करें';

  @override
  String get inviteRefusedHelp =>
      'वेटलिस्ट में जुड़ें और आपकी बारी आने पर हम आपको ईमेल करेंगे, या इनवाइट कोड होने पर उसे दर्ज करें।';

  @override
  String get inviteRefusedWaitlisted =>
      'Casama Cloud अभी केवल इनवाइट से उपलब्ध है। आपकी बारी आने पर हम आपको ईमेल करेंगे। इनवाइट कोड है? अभी उपयोग करें।';

  @override
  String inviteFriendsInvitesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इनवाइट बचे हैं',
      one: '$count इनवाइट बचे हैं',
      zero: 'कोई इनवाइट नहीं बचा',
    );
    return '$_temp0';
  }

  @override
  String inviteFriendsInvitesUsed(int used, int total) {
    return '$total में से $used उपयोग किए गए। हर इनवाइट से एक दोस्त अपना खाता बना सकता है।';
  }

  @override
  String get inviteFriendsInvitesLocked =>
      'आपकी पहली पूरी हुई चैट के बाद आपके इनवाइट अनलॉक होते हैं।';

  @override
  String get inviteWaitingTitle => 'आपके इनवाइट की प्रतीक्षा में';

  @override
  String get inviteWaitingUses =>
      'उन्हें प्रवेश देने से आपका एक इनवाइट उपयोग होता है।';

  @override
  String get inviteWaitingNoneLeft =>
      'जब आपके इनवाइट किए गए कोई दोस्त अपनी पहली चैट पूरी कर लें, तो आपको एक इनवाइट वापस मिलता है।';

  @override
  String get inviteWaitingLetIn => 'प्रवेश दें';

  @override
  String inviteWaitingLetInLabel(String email) {
    return '$email को प्रवेश दें';
  }

  @override
  String get inviteWaitingDone =>
      'उन्हें कुछ ही मिनटों में साइन अप करने के लिए एक ईमेल मिलेगा।';

  @override
  String inviteShareSaved(int count, String link) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मैंने आपके लिए अपने $count Casama इनवाइट में से एक बचाकर रखा है।',
      one: 'मैंने आपके लिए अपने $count Casama इनवाइट में से एक बचाकर रखा है।',
      zero: 'मैंने आपके लिए अपने Casama इनवाइट में से एक बचाकर रखा है।',
    );
    return '$_temp0 Casama अभी केवल इनवाइट से उपलब्ध है, और इससे तुरंत प्रवेश मिलता है: $link';
  }

  @override
  String inviteShareSavedBonus(int count, String link, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मैंने आपके लिए अपने $count Casama इनवाइट में से एक बचाकर रखा है।',
      one: 'मैंने आपके लिए अपने $count Casama इनवाइट में से एक बचाकर रखा है।',
      zero: 'मैंने आपके लिए अपने Casama इनवाइट में से एक बचाकर रखा है।',
    );
    return '$_temp0 Casama अभी केवल इनवाइट से उपलब्ध है। इससे तुरंत प्रवेश मिलता है, और पहली चैट के बाद आपको $amount मुफ़्त उपयोग मिलता है: $link';
  }

  @override
  String inviteShareNamed(String name, String text) {
    return '$name, $text';
  }

  @override
  String get inviteNameTitle => 'यह किसके लिए है?';

  @override
  String get inviteNameHelp =>
      'उनका पहला नाम जोड़ें और इनवाइट पेज नाम से उनका स्वागत करता है। इसे खाली भी छोड़ा जा सकता है।';

  @override
  String get inviteNameHint => 'पहला नाम';

  @override
  String get inviteNameShare => 'इनवाइट शेयर करें';

  @override
  String get inviteAskTitle => 'और कौन इसका उपयोग करना चाहेगा?';

  @override
  String inviteAskBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आपके पास Casama के लिए $count इनवाइट हैं। हर इनवाइट से एक दोस्त को तुरंत प्रवेश मिलता है।',
      one:
          'आपके पास Casama के लिए $count इनवाइट हैं। हर इनवाइट से एक दोस्त को तुरंत प्रवेश मिलता है।',
      zero: 'आपके पास Casama के लिए 0 इनवाइट हैं।',
    );
    return '$_temp0';
  }

  @override
  String inviteAskRewardBoth(String amount) {
    return 'उनकी पहली चैट के बाद आप दोनों को $amount मुफ़्त उपयोग मिलता है।';
  }

  @override
  String inviteAskReward(String amount) {
    return 'उनकी पहली चैट के बाद आपको $amount मुफ़्त उपयोग मिलता है।';
  }

  @override
  String get inviteAskSend => 'इनवाइट भेजें';

  @override
  String get inviteAskNotNow => 'अभी नहीं';

  @override
  String get adminWaitlist => 'Waitlist';

  @override
  String get adminWlFunnel => 'After the line';

  @override
  String adminWlSignupRate(int percent) {
    return '$percent% of those let in signed up';
  }

  @override
  String get adminWlGateOn =>
      'On. New accounts need an invite code or a place from the waitlist. Existing accounts sign in as always.';

  @override
  String get adminWlGateOff => 'Off. Anyone can make an account.';

  @override
  String get adminWlOpensAtHelp =>
      'Pick a time and sign-ups open to everyone on their own.';

  @override
  String adminWlOpensAtValue(String date, String time) {
    return '$date at $time';
  }

  @override
  String adminWlInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count days',
      one: 'tomorrow',
      zero: 'today',
    );
    return '$_temp0';
  }

  @override
  String get adminWlClear => 'Clear';

  @override
  String get adminWlInvitesHelp =>
      'Invite codes each new person gets to share.';

  @override
  String get adminWlDailyAdmitHelp =>
      'Let in from the front of the line every day, on its own.';

  @override
  String get adminWlDailyEmailsHelp =>
      'The most \"You\'re in\" emails sent in one day.';

  @override
  String get adminWlBatchHourHelp => 'When the daily batch runs.';

  @override
  String get adminWlCampaignLive => 'Live';

  @override
  String get adminWlCampaignScheduled => 'Scheduled';

  @override
  String get adminWlCampaignEnded => 'Ended';

  @override
  String get adminWlCampaignUsedUp => 'Used up';

  @override
  String adminWlCampaignStarts(String date) {
    return 'Starts $date';
  }

  @override
  String adminWlCampaignEnds(String date) {
    return 'Ends $date';
  }

  @override
  String get adminWlCampaignNoEnd => 'No end date';

  @override
  String get adminWlCampaignCopy => 'Copy Link';

  @override
  String get adminWlFilterAll => 'All';

  @override
  String get adminWlSortNewest => 'Newest';

  @override
  String get adminWlSortOldest => 'Oldest';

  @override
  String adminWlShowMore(int count) {
    return 'Show $count more';
  }

  @override
  String adminWlShowing(int count) {
    return 'Showing $count';
  }

  @override
  String get adminWlAdmitOne => 'Let In';

  @override
  String adminWlAdmitOneTitle(String email) {
    return 'Let in $email?';
  }

  @override
  String get adminWlAdmitOneBody =>
      'They get a \"You\'re in\" email, within today\'s email limit.';

  @override
  String adminWlInvitedBy(String name) {
    return 'Invited by $name';
  }

  @override
  String get adminWlInvitedByMember => 'Invited by a member';

  @override
  String adminWlInviterLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invites left',
      one: '1 invite left',
      zero: 'no invites left',
    );
    return '$_temp0';
  }

  @override
  String get adminWlTheMember => 'The member';

  @override
  String adminWlAdmitInvitedBody(String inviter) {
    return '$inviter invited this person and gets to let them in: they\'re told as soon as they have an invite to give. Letting them in here doesn\'t use one of their invites.';
  }

  @override
  String get adminWlAdmitAnyway => 'Let In Anyway';

  @override
  String get adminWlCopyEmail => 'Copy Email';

  @override
  String get adminWlNoMatch => 'No one matches. Try another search or filter.';

  @override
  String get adminWlColEmail => 'Email';

  @override
  String get adminWlColStatus => 'Status';

  @override
  String get adminWlColSource => 'Came from';

  @override
  String get adminWlColJoined => 'Joined';

  @override
  String get adminWlColListed => 'On the list';

  @override
  String get adminWlSrcPage => 'Waitlist page';

  @override
  String get adminWlSrcHome => 'Home page';

  @override
  String get adminWlSrcDownload => 'Download page';

  @override
  String get adminWlSrcInvite => 'Invite link';

  @override
  String get adminWlSrcIos => 'iPhone app';

  @override
  String get adminWlSrcAndroid => 'Android app';

  @override
  String get adminWlSrcMac => 'Mac app';

  @override
  String get adminWlSrcWindows => 'Windows app';

  @override
  String get adminWlSrcLinux => 'Linux app';

  @override
  String get adminWlSrcWeb => 'Web app';

  @override
  String get adminWlSrcApp => 'App';

  @override
  String get adminWlSrcAdmin => 'Added by hand';

  @override
  String get adminWlSrcUnknown => 'Unknown';

  @override
  String get adminWlViaBatch => 'Daily batch';

  @override
  String get adminWlViaHand => 'Let in by hand';

  @override
  String adminWlViaCampaign(String code) {
    return 'Code $code';
  }

  @override
  String get adminWlViaInvite => 'A friend\'s invite';

  @override
  String get adminWlViaOneTime => 'One-time code';

  @override
  String get adminDomNeedsYou => 'Needs you';

  @override
  String get adminDomInProgress => 'In progress';

  @override
  String get adminDomOrderWaitingApproval => 'Waiting for approval';

  @override
  String get adminDomOrderQuote => 'Quote';

  @override
  String get adminDomOrderCheckout => 'At checkout';

  @override
  String get adminDomOrderPaid => 'Paid';

  @override
  String get adminDomOrderRegistering => 'Registering';

  @override
  String get adminDomOrderRegistered => 'Registered';

  @override
  String get adminDomOrderDone => 'Done';

  @override
  String get adminDomOrderAbandoned => 'Abandoned';

  @override
  String get adminDomOrderRefunding => 'Refunding';

  @override
  String get adminDomOrderRefunded => 'Refunded';

  @override
  String get adminDomOrderNeedsAttention => 'Needs attention';

  @override
  String get adminDomKindRegister => 'New domain';

  @override
  String get adminDomKindRenew => 'Renewal';

  @override
  String get adminDomKindRestore => 'Restore';

  @override
  String get adminDomFilterAll => 'All';

  @override
  String get adminDomFilterLive => 'Live';

  @override
  String get adminDomFilterExpiring => 'Expiring soon';

  @override
  String get adminDomSearch => 'Search domains or workspaces';

  @override
  String get adminDomNoMatch =>
      'No domains match. Try another search or filter.';

  @override
  String get adminDomColDomain => 'Domain';

  @override
  String get adminDomColWorkspace => 'Workspace';

  @override
  String get adminDomColStatus => 'Status';

  @override
  String get adminDomColExpires => 'Expires';

  @override
  String adminDomExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Expires in $count days',
      one: 'Expires tomorrow',
      zero: 'Expires today',
    );
    return '$_temp0';
  }

  @override
  String adminDomExpiredOn(String date) {
    return 'Expired $date';
  }

  @override
  String get adminDomNoExpiry => 'No expiry';

  @override
  String get adminDomStatusActive => 'Active';

  @override
  String get adminDomStatusExpired => 'Expired';

  @override
  String get adminDomStatusLapsed => 'Lapsed';

  @override
  String get adminDomStatusGone => 'Gone';

  @override
  String get adminDomStatusMovedOut => 'Moved out';

  @override
  String get adminDomSuspendedDone => 'Domain suspended.';

  @override
  String get adminDomUnsuspendedDone => 'Domain is back online.';

  @override
  String get adminMailAddressesStat => 'Addresses';

  @override
  String get adminMailPausedStat => 'Paused';

  @override
  String get adminMailSendingTitle => 'Sending today';

  @override
  String get adminMailNoCeiling => 'No daily limit';

  @override
  String adminMailPercentUsed(int percent) {
    return '$percent% used';
  }

  @override
  String get adminMailSearch => 'Search addresses, bots or workspaces';

  @override
  String get adminMailNone =>
      'No bot addresses yet. They show up here once a bot gets an email address.';

  @override
  String get adminMailNoMatch =>
      'No addresses match. Try another search or filter.';

  @override
  String adminMailBotIn(String bot, String workspace) {
    return '$bot in $workspace';
  }

  @override
  String get adminMailStatusActive => 'Active';

  @override
  String get adminMailStatusPaused => 'Paused';

  @override
  String get adminMailStatusRetired => 'Retired';

  @override
  String get adminMailFilterAll => 'All';

  @override
  String get adminMailColAddress => 'Address';

  @override
  String get adminMailColStatus => 'Status';

  @override
  String get adminMailColHealth => 'Last 30 days';

  @override
  String get adminMailReservedNone =>
      'None yet. Tap to add names nobody can claim.';

  @override
  String adminMailReservedMore(int count) {
    return '+$count more';
  }

  @override
  String get adminMailPausedDone => 'Address paused.';

  @override
  String get adminMailLiftedDone => 'Pause lifted.';

  @override
  String get adminReportsAll => 'All';

  @override
  String get adminReportsShowMore => 'Show more';

  @override
  String get adminReportsShowLess => 'Show less';

  @override
  String get adminReportsSuspend => 'Suspend Workspace';

  @override
  String adminReportsSuspendTitle(String name) {
    return 'Suspend $name?';
  }

  @override
  String get adminReportsSuspendBody =>
      'Everyone in it loses access until it\'s unsuspended. The report is marked as dealt with.';

  @override
  String get adminReportsDismiss => 'Dismiss';

  @override
  String get adminReportsActionedDone => 'Marked as dealt with.';

  @override
  String get adminReportsDismissedDone => 'Report dismissed.';

  @override
  String get adminReportsSuspendedDone => 'Workspace suspended.';

  @override
  String get adminReportsNoMatch => 'No open reports of this kind.';

  @override
  String adminReportsTakeDownTitle(String title) {
    return 'Take down $title?';
  }

  @override
  String get adminReportsTakeDownBody =>
      'The link stops working for everyone until you restore it.';

  @override
  String get adminReportsTakenDown => 'Taken down';

  @override
  String get adminReportsTakenDownDone => 'Link taken down.';

  @override
  String get adminReportsRestoredDone => 'Link restored.';

  @override
  String get adminReportsHeld => 'On hold';

  @override
  String adminReportsHeldReason(String reason) {
    return 'Visitors see \"under review\". The check saw $reason.';
  }

  @override
  String get adminReportsApprove => 'Approve';

  @override
  String get adminReportsApprovedDone =>
      'Page approved. Visitors see it again.';

  @override
  String get adminReportsView => 'View';

  @override
  String get adminTicketsSearch => 'Search by reference, subject or email';

  @override
  String get adminTicketsNoMatch => 'No messages match your search.';

  @override
  String adminTicketCloseTitle(String reference) {
    return 'Close $reference?';
  }

  @override
  String get adminTicketCloseBody =>
      'It moves to Closed. You can reopen it any time.';

  @override
  String adminTicketReopenTitle(String reference) {
    return 'Reopen $reference?';
  }

  @override
  String get adminTicketReopenBody => 'It moves back to Open.';

  @override
  String get adminTicketClosedDone => 'Message closed.';

  @override
  String get adminTicketReopenedDone => 'Message reopened.';

  @override
  String get adminTicketsColMessage => 'Message';

  @override
  String get adminTicketsColFrom => 'From';

  @override
  String get adminTicketsColStatus => 'Status';

  @override
  String get adminTicketsColSent => 'Sent';

  @override
  String get adminTicketsNoEmail => 'No email';

  @override
  String get adminSupportWebMessages => 'Messages today';

  @override
  String get adminSupportWebSpent => 'Spent today';

  @override
  String get adminSupportWebPausedStat => 'Paused IP addresses';

  @override
  String adminSupportWebBudget(String spent, String budget) {
    return '$spent of $budget daily budget';
  }

  @override
  String get adminWaitlistWaiting => 'Waiting';

  @override
  String get adminWaitlistListedToday => 'Joined the list today';

  @override
  String get adminWaitlistAdmittedToday => 'Let in today';

  @override
  String get adminWaitlistAdmittedTotal => 'Let in, total';

  @override
  String get adminWaitlistJoined => 'Signed up';

  @override
  String get adminWaitlistFirstChat => 'First chat';

  @override
  String get adminWaitlistEmailsToday => '\"You\'re in\" emails today';

  @override
  String adminWaitlistEmailsOf(int sent, int max) {
    return '$sent of $max';
  }

  @override
  String get adminWaitlistLastBatch => 'Last batch';

  @override
  String adminWaitlistLastBatchValue(int count) {
    return '$count let in';
  }

  @override
  String adminWaitlistLastBatchSkipped(String reason) {
    return 'Skipped. $reason';
  }

  @override
  String get adminWaitlistBySource => 'By source';

  @override
  String adminWaitlistSourceRow(
    int listed,
    int admitted,
    int joined,
    int firstChat,
  ) {
    return '$listed on the list · $admitted let in · $joined signed up · $firstChat first chat';
  }

  @override
  String get adminWaitlistAdmit => 'Admit';

  @override
  String get adminWaitlistAdmitPrompt => 'Let in the next people in line';

  @override
  String get adminWaitlistAdmitCount => 'How many';

  @override
  String adminWaitlistAdmitTitle(int count) {
    return 'Let in the next $count in line?';
  }

  @override
  String get adminWaitlistAdmitBody =>
      'Each gets a \"You\'re in\" email, within today\'s email limit. People waiting on a member\'s invite are skipped: the member lets them in.';

  @override
  String adminWaitlistAdmitted(int count) {
    return '$count let in.';
  }

  @override
  String get adminWaitlistAdd => 'Add Addresses';

  @override
  String get adminWaitlistAddHelp =>
      'They\'re let in at once. One per line, or separated by commas.';

  @override
  String get adminWaitlistAddLabel => 'Email addresses';

  @override
  String get adminWaitlistAddNotify => 'Send each the \"You\'re in\" email';

  @override
  String adminWaitlistAdded(int count) {
    return '$count added.';
  }

  @override
  String adminWaitlistSkipped(String list) {
    return 'Not email addresses: $list';
  }

  @override
  String adminWaitlistRemoveTitle(String email) {
    return 'Remove $email from the waitlist?';
  }

  @override
  String get adminWaitlistRemoveBody =>
      'The entry is deleted. They can join again later.';

  @override
  String get adminWaitlistPeople => 'People';

  @override
  String get adminWaitlistSearch => 'Search by email';

  @override
  String get adminWaitlistNone => 'No one here yet.';

  @override
  String get adminWaitlistShowMore => 'Show More';

  @override
  String get adminWaitlistStatusWaiting => 'Waiting';

  @override
  String get adminWaitlistStatusQueued => 'Chosen';

  @override
  String get adminWaitlistStatusAdmitted => 'Let in';

  @override
  String get adminWaitlistStatusJoined => 'Signed up';

  @override
  String get adminWaitlistSelfHosts => 'Runs their own server';

  @override
  String get adminCampaigns => 'Campaign codes';

  @override
  String get adminCampaignNew => 'New Code';

  @override
  String get adminCampaignCode => 'Code';

  @override
  String get adminCampaignCodeHelp =>
      '9 or more characters, or with a hyphen: letters, digits and hyphens (SHOWHN-DEC8).';

  @override
  String get adminCampaignLabel => 'Label';

  @override
  String get adminCampaignTotal => 'Total uses';

  @override
  String get adminCampaignPerDay => 'A day at most (optional)';

  @override
  String get adminCampaignStarts => 'Starts';

  @override
  String get adminCampaignEnds => 'Ends';

  @override
  String get adminCampaignAnyTime => 'Any time';

  @override
  String get adminCampaignCreate => 'Create Code';

  @override
  String adminCampaignUsed(int used, int total) {
    return '$used of $total used';
  }

  @override
  String adminCampaignPerDayShort(int count) {
    return '$count a day';
  }

  @override
  String adminCampaignEndsOn(String date) {
    return 'ends $date';
  }

  @override
  String adminCampaignStartsOn(String date) {
    return 'starts $date';
  }

  @override
  String get adminCampaignOff => 'Off';

  @override
  String get adminCampaignTurnOff => 'Turn Off';

  @override
  String get adminCampaignTurnOn => 'Turn On';

  @override
  String get adminCampaignNone => 'No campaign codes yet.';

  @override
  String get adminCampaignCopied => 'Link copied.';

  @override
  String get adminGate => 'Sign-ups';

  @override
  String get adminGateInviteOnly => 'Invite-only';

  @override
  String get adminGateInviteOnlyHelp =>
      'New accounts only for people let in from the waitlist or with an invite code. Existing accounts sign in as always.';

  @override
  String get adminGateOpenTitle => 'Open sign-ups to everyone?';

  @override
  String get adminGateOpenBody =>
      'Anyone can make an account straight away. The waitlist stays as it is.';

  @override
  String get adminGateOpenConfirm => 'Open Sign-Ups';

  @override
  String get adminGateCloseTitle => 'Make Casama Cloud invite-only?';

  @override
  String get adminGateCloseBody =>
      'New people need an invite code, or a place let in from the waitlist. Existing accounts keep signing in.';

  @override
  String get adminGateCloseConfirm => 'Make Invite-Only';

  @override
  String get adminGateClosedNow => 'Invite-only now';

  @override
  String get adminGateOpenNow => 'Open now';

  @override
  String get adminGateOpensAt => 'Opens on its own';

  @override
  String get adminGateOpensAtNone => 'Not set';

  @override
  String get adminGateClearOpensAt => 'Clear the Opening Time';

  @override
  String get adminGateInvites => 'Invites per person';

  @override
  String get adminGateDailyAdmit => 'Let in each day';

  @override
  String get adminGateDailyAdmitOff => 'None (by hand only)';

  @override
  String get adminGateDailyEmails => '\"You\'re in\" emails a day at most';

  @override
  String get adminGateBatchHour => 'Batch time (UTC)';

  @override
  String adminGateBatchHourValue(String hour) {
    return '$hour:00 UTC';
  }

  @override
  String get adminGateNumberInvalid => 'Enter a whole number';

  @override
  String savedResetAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रीसेट सहेजे गए',
      one: '$count रीसेट सहेजा गया',
      zero: '0 रीसेट सहेजे गए',
    );
    return '$_temp0';
  }

  @override
  String savedResetExpiry(String date) {
    return '$date तक उपयोग करें';
  }

  @override
  String get savedResetUse => 'रीसेट उपयोग करें';

  @override
  String get savedResetConfirmTitle => 'यह रीसेट उपयोग करें?';

  @override
  String get savedResetConfirmDaily =>
      'आज की सीमा साफ़ कर देता है ताकि आपके बॉट आज फिर से काम कर सकें। इसे वापस नहीं लिया जा सकता।';

  @override
  String get savedResetConfirmComputer =>
      'इस महीने के कंप्यूटर घंटे वापस देता है। इसे वापस नहीं लिया जा सकता।';

  @override
  String get savedResetOwnerRequired =>
      'केवल वर्कस्पेस ओनर ही इसका उपयोग कर सकते हैं।';

  @override
  String get savedResetPaused => 'अभी के लिए रुका हुआ है। बाद में फिर जाँचें।';

  @override
  String get savedResetPeriodLimit =>
      'आपने इस अवधि का रीसेट उपयोग कर लिया है। अगली अवधि में इसका उपयोग किया जा सकता है।';

  @override
  String get savedResetNothingToRefill =>
      'अभी रीफ़िल करने के लिए कुछ नहीं है। कम पड़ने पर उपयोग करने के लिए इसे रखें।';

  @override
  String get savedResetNoBillingPeriod =>
      'आपके प्लान का सेटअप पूरा होते ही उपलब्ध होगा।';

  @override
  String get savedResetUnavailable => 'अभी उपलब्ध नहीं है।';

  @override
  String savedResetDone(String amount) {
    return 'रीसेट उपयोग किया गया: $amount जोड़ा गया';
  }

  @override
  String get savedResetDoneNoCredits => 'रीसेट उपयोग किया गया';

  @override
  String savedResetConfirm(String amount) {
    return 'इस अवधि के $amount शामिल क्रेडिट रीफ़िल करता है। इसे वापस नहीं लिया जा सकता।';
  }

  @override
  String get adminResets => 'Resets';

  @override
  String get resetsEnabled => 'सहेजे गए रीसेट सक्षम करें';

  @override
  String get resetsOffNote => 'बंद: किसी को भी सहेजे गए रीसेट नहीं मिलते।';

  @override
  String get resetsDecrease => 'कम करें';

  @override
  String get resetsIncrease => 'बढ़ाएँ';

  @override
  String get resetsSettings => 'सेटिंग्स';

  @override
  String get resetsCampaigns => 'अभियान';

  @override
  String get resetsStatLive => 'लाइव';

  @override
  String get resetsStatGiven => 'दिए गए';

  @override
  String get resetsStatUsed => 'उपयोग किए गए';

  @override
  String get resetsStatRefilled => 'रीफ़िल किए गए';

  @override
  String get resetsFilterActive => 'सक्रिय';

  @override
  String get resetsFilterEnded => 'समाप्त';

  @override
  String get resetsFilterAll => 'सभी';

  @override
  String get resetsStateDraft => 'ड्राफ़्ट';

  @override
  String get resetsStateScheduled => 'निर्धारित';

  @override
  String get resetsStateLive => 'लाइव';

  @override
  String get resetsStatePaused => 'रुका हुआ';

  @override
  String get resetsStateEnded => 'समाप्त';

  @override
  String get resetsStateCancelled => 'रद्द';

  @override
  String resetsBudgetUsed(String used, String budget) {
    return '$budget बजट में से $used';
  }

  @override
  String resetsGivenN(String count) {
    return '$count दिए गए';
  }

  @override
  String resetsUsedN(String count) {
    return '$count उपयोग किए गए';
  }

  @override
  String resetsStartsEnds(String start, String end) {
    return 'शुरू $start · समाप्त $end';
  }

  @override
  String get resetsToday => 'आज';

  @override
  String get resetsTomorrow => 'कल';

  @override
  String get resetsYesterday => 'बीता कल';

  @override
  String get resetsAudienceEveryone => 'हर वर्कस्पेस';

  @override
  String resetsAudienceWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वर्कस्पेस',
      one: '$count वर्कस्पेस',
      zero: '0 वर्कस्पेस',
    );
    return '$_temp0';
  }

  @override
  String resetsAudienceJoinedBefore(String date) {
    return '$date से पहले जुड़े';
  }

  @override
  String resetsAudienceLimited(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'पिछले $days दिनों में सीमा पूरी हुई',
      one: 'पिछले $days दिन में सीमा पूरी हुई',
      zero: '0 दिनों में सीमा पूरी हुई',
    );
    return '$_temp0';
  }

  @override
  String get resetsCancelCampaign => 'अभियान रद्द करें';

  @override
  String get resetsCancelConfirm => 'यह अभियान रद्द करें?';

  @override
  String get resetsCancelConfirmBody =>
      'इससे सहेजे गए रीसेट मिलना बंद हो जाता है। इसे वापस नहीं लिया जा सकता।';

  @override
  String get resetsDeleteConfirm => 'यह अभियान हटाएँ?';

  @override
  String get resetsDeleteConfirmBody => 'ड्राफ़्ट हमेशा के लिए हट जाता है।';

  @override
  String get resetsNoCampaigns =>
      'अभी कोई अभियान नहीं। एक साथ कई वर्कस्पेस को सहेजे गए रीसेट देने के लिए एक अभियान शुरू करें।';

  @override
  String get resetsNoMatches => 'यहाँ कोई अभियान नहीं।';

  @override
  String get resetsEditCampaign => 'अभियान संपादित करें';

  @override
  String get resetsSectionBasics => 'बुनियादी बातें';

  @override
  String get resetsSectionAudience => 'किनके लिए';

  @override
  String get resetsSectionTiming => 'समय';

  @override
  String get resetsSectionRefill => 'रीफ़िल';

  @override
  String get resetsSectionWhat => 'क्या रीसेट होता है';

  @override
  String get resetsSectionNotify => 'सूचनाएँ';

  @override
  String get resetsPreviewLabel => 'लोग क्या देखते हैं';

  @override
  String get resetsMonthly => 'मासिक';

  @override
  String get resetsYearly => 'वार्षिक';

  @override
  String get resetsPlanPlus => 'Plus';

  @override
  String get resetsPlanPro => 'Pro';

  @override
  String get resetsPlanMax => 'Max';

  @override
  String get resetsPlansLabel => 'प्लान';

  @override
  String get resetsPlansHint =>
      'हर प्लान को शामिल करने के लिए किसी को भी टिक न करें।';

  @override
  String get resetsWorkspacesLabel => 'वर्कस्पेस';

  @override
  String get resetsWorkspacesHint =>
      'हर वर्कस्पेस को शामिल करने के लिए खाली छोड़ें।';

  @override
  String get resetsSearchWorkspaces => 'नाम से वर्कस्पेस खोजें';

  @override
  String get resetsNoWorkspaceMatch => 'कोई वर्कस्पेस मेल नहीं खाता।';

  @override
  String resetsOnlyWorkspace(String name) {
    return 'केवल $name';
  }

  @override
  String get resetsJoinedBefore => 'पहले जुड़े';

  @override
  String get resetsLimitedDaysLabel => 'पिछले N दिनों में सीमा पूरी हुई';

  @override
  String get resetsStartsLabel => 'शुरू';

  @override
  String get resetsEndsLabel => 'समाप्ति';

  @override
  String resetsPercentValue(int percent) {
    return 'शामिल क्रेडिट का $percent% रीफ़िल करें';
  }

  @override
  String get resetsCapLabel => 'प्रति उपयोग अधिकतम';

  @override
  String get resetsBudgetLabel => 'कुल बजट';

  @override
  String get resetsOptional => 'वैकल्पिक';

  @override
  String resetsEstimate(int count, String credits, String cost) {
    return 'लगभग $count वर्कस्पेस तक पहुँचता है · $credits क्रेडिट · लागत लगभग $cost';
  }

  @override
  String get resetsEstimating => 'पहुँच का अनुमान लगाया जा रहा है…';

  @override
  String get resetsEstimateNeedsFields => 'पहुँच देखने के लिए फ़ील्ड भरें।';

  @override
  String get resetsLockedNote =>
      'यह अभियान चल रहा है: केवल संदेश, समाप्ति, बजट और रिमाइंडर बदले जा सकते हैं।';

  @override
  String get resetsRequired => 'ज़रूरी।';

  @override
  String get resetsTooLong => 'अधिकतम 120 अक्षर।';

  @override
  String get resetsDaysInvalid => '1 से 365 दिन दर्ज करें।';

  @override
  String get resetsMoneyInvalid => '0 या उससे अधिक दर्ज करें।';

  @override
  String get resetsExpiryBeforeStart => 'शुरुआत के बाद का समाप्ति समय चुनें।';

  @override
  String resetsGivenTo(String name) {
    return '$name को सहेजा गया रीसेट दिया गया';
  }

  @override
  String get resetsCampaignSaved => 'अभियान सहेजा गया';

  @override
  String get resetsDefaultMessage =>
      'हमारी तरफ़ से एक सहेजा गया रीसेट। सीमा पूरी होने पर इसका उपयोग करें।';

  @override
  String resetsGiveName(String name) {
    return '$name के लिए सहेजा गया रीसेट';
  }

  @override
  String get resetsOneWorkspace => 'एक वर्कस्पेस';

  @override
  String get resetsPickWorkspace =>
      'इसके सहेजे गए रीसेट देखने के लिए एक वर्कस्पेस चुनें।';

  @override
  String get resetsAllHistory => 'पूरा इतिहास';

  @override
  String get resetsAllWorkspaces => 'सभी वर्कस्पेस';

  @override
  String get resetsNoEvents => 'अभी यहाँ कुछ नहीं है।';

  @override
  String get resetsEventGiven => 'सहेजा गया रीसेट दिया गया';

  @override
  String get resetsEventUsed => 'सहेजा गया रीसेट उपयोग किया गया';

  @override
  String get resetsEventRevoked => 'वापस लिया गया';

  @override
  String get resetsEventUndone => 'रीफ़िल पूर्ववत किया गया';

  @override
  String get resetsEventExpired => 'बिना उपयोग के समाप्त हुआ';

  @override
  String get resetsEventCreated => 'अभियान बनाया गया';

  @override
  String get resetsEventEdited => 'अभियान संपादित किया गया';

  @override
  String get resetsEventStarted => 'अभियान शुरू हुआ';

  @override
  String get resetsEventEnded => 'अभियान समाप्त हुआ';

  @override
  String get resetsEventScheduled => 'अभियान निर्धारित हुआ';

  @override
  String get resetsEventPaused => 'अभियान रोका गया';

  @override
  String get resetsEventResumed => 'अभियान फिर से शुरू हुआ';

  @override
  String get resetsEventCancelled => 'अभियान रद्द हुआ';

  @override
  String get resetsEventDeleted => 'अभियान हटाया गया';

  @override
  String get resetsEventSettings => 'सेटिंग्स बदली गईं';

  @override
  String get resetsRevokeConfirm => 'यह सहेजा गया रीसेट वापस लें?';

  @override
  String get resetsRevokeConfirmBody =>
      'उपयोग करने से पहले ही वर्कस्पेस इसे खो देता है।';

  @override
  String get resetsUndoConfirm => 'इस रीफ़िल को पूर्ववत करें?';

  @override
  String get resetsUndoConfirmBody =>
      'इसने जो क्रेडिट जोड़े थे वे फिर से हटा दिए जाते हैं।';

  @override
  String get resetsPerPeriod => 'प्रति वर्कस्पेस प्रति अवधि उपयोग';

  @override
  String get resetsMaxHeld => 'अधिकतम सहेजे गए रीसेट';

  @override
  String get resetsNotifyOwners => 'इंस्टेंस ओनर को सूचित करें';

  @override
  String get resetsNewCampaign => 'नया अभियान';

  @override
  String get resetsName => 'नाम';

  @override
  String get resetsMessage => 'लोगों को संदेश';

  @override
  String get resetsPlans => 'प्लान कोड, कॉमा से अलग किए गए (खाली का मतलब सभी)';

  @override
  String get resetsWorkspaces =>
      'वर्कस्पेस ID, कॉमा से अलग किए गए (खाली का मतलब सभी)';

  @override
  String get resetsBefore => 'इससे पहले बनाया गया (तारीख़ और समय, वैकल्पिक)';

  @override
  String get resetsLimitedDays => 'पिछले N दिनों में सीमा पूरी हुई (वैकल्पिक)';

  @override
  String get resetsStart => 'शुरू होता है (तारीख़ और समय)';

  @override
  String get resetsExpiry => 'समाप्त होता है (तारीख़ और समय)';

  @override
  String get resetsPercent => 'रीफ़िल करने के लिए शामिल क्रेडिट (%)';

  @override
  String get resetsCap => 'प्रति उपयोग अधिकतम डॉलर (वैकल्पिक)';

  @override
  String get resetsBudget => 'डॉलर में कुल क्रेडिट बजट (वैकल्पिक)';

  @override
  String get resetsDaily => 'आज की मॉडल सीमा साफ़ करें';

  @override
  String get resetsComputer => 'इस महीने के कंप्यूटर घंटे रीफ़िल करें';

  @override
  String get resetsArrival => 'आने पर सूचित करें';

  @override
  String get resetsReminder => 'समाप्ति से पहले याद दिलाएँ';

  @override
  String get resetsPreviewSave => 'पूर्वावलोकन करें और सहेजें';

  @override
  String get resetsSchedule => 'शेड्यूल करें';

  @override
  String get resetsPause => 'रोकें';

  @override
  String get resetsResume => 'फिर से शुरू करें';

  @override
  String resetsPreviewMessage(int count, String credits, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वर्कस्पेस। अधिकतम रीफ़िल: $credits। अनुमानित लागत: $cost।',
      one: '$count वर्कस्पेस। अधिकतम रीफ़िल: $credits। अनुमानित लागत: $cost।',
      zero: '0 वर्कस्पेस। अधिकतम रीफ़िल: $credits। अनुमानित लागत: $cost।',
    );
    return '$_temp0';
  }

  @override
  String get resetsWorkspace => 'वर्कस्पेस ID (पूरे इतिहास के लिए खाली छोड़ें)';

  @override
  String get resetsHistory => 'इतिहास लोड करें';

  @override
  String get resetsGive => 'सहेजा गया रीसेट दें';

  @override
  String get resetsCopyCsv => 'CSV कॉपी करें';

  @override
  String get resetsRevoke => 'वापस लें';

  @override
  String get resetsUndo => 'बिना उपयोग वाला रीफ़िल पूर्ववत करें';

  @override
  String get adminVendors => 'Vendors';

  @override
  String get vendorNeedsAttention =>
      'विक्रेता सेवाओं पर ध्यान देने की ज़रूरत है';

  @override
  String get vendorNotSetUp => 'सेटअप नहीं हुआ';

  @override
  String get vendorCheckNow => 'अभी जाँचें';

  @override
  String get vendorLimit => 'सीमा या प्रीपेड राशि';

  @override
  String get vendorWarnAt => 'यहाँ चेतावनी दें';

  @override
  String get vendorExpiry => 'समाप्त होता है';

  @override
  String vendorMonthlyRenewals(String amount) {
    return 'रिन्यूअल: प्रति माह $amount';
  }

  @override
  String vendorRunsOutIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'इस रफ़्तार से लगभग $days दिनों में खत्म हो जाएगा',
      one: 'इस रफ़्तार से लगभग 1 दिन में खत्म हो जाएगा',
      zero: 'इस रफ़्तार से आज ही खत्म हो जाएगा',
    );
    return '$_temp0';
  }

  @override
  String vendorHistoryShowAll(int count) {
    return 'सभी $count दिखाएँ';
  }

  @override
  String get vendorHistory => 'हाल की रीडिंग';

  @override
  String get vendorSave => 'सहेजें';

  @override
  String get vendorEnabled => 'निगरानी सक्षम है';

  @override
  String get vendorUnknown => 'अज्ञात';

  @override
  String get vendorLow => 'कम';

  @override
  String get vendorOut => 'समाप्त';

  @override
  String get vendorOk => 'ठीक';

  @override
  String get vendorNoReading => 'अभी कोई रीडिंग नहीं';

  @override
  String vendorSummaryAttention(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पर ध्यान देने की ज़रूरत है',
      one: '$count पर ध्यान देने की ज़रूरत है',
      zero: '0 पर ध्यान देने की ज़रूरत है',
    );
    return '$_temp0';
  }

  @override
  String vendorSummaryOk(int count) {
    return '$count ठीक';
  }

  @override
  String vendorSummaryIdle(int count) {
    return '$count सेटअप नहीं';
  }

  @override
  String get vendorNoVendors => 'निगरानी करने के लिए अभी कोई सेवा नहीं है।';

  @override
  String get vendorCheckAll => 'सभी जाँचें';

  @override
  String vendorCheckingProgress(int done, int total) {
    return '$total में से $done की जाँच हो रही है';
  }

  @override
  String vendorCheckedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेवाओं की जाँच हुई',
      one: '$count सेवाओं की जाँच हुई',
      zero: '0 सेवाओं की जाँच हुई',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जाँच विफल रहीं',
      one: '$count जाँच विफल रहीं',
      zero: '0 जाँच विफल रहीं',
    );
    return '$_temp0';
  }

  @override
  String get vendorGroupAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get vendorGroupHealthy => 'स्वस्थ';

  @override
  String get vendorGroupIdle => 'सेटअप नहीं या बंद';

  @override
  String vendorShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और दिखाएँ',
      one: '$count और दिखाएँ',
      zero: '0 और दिखाएँ',
    );
    return '$_temp0';
  }

  @override
  String get vendorShowLess => 'कम दिखाएँ';

  @override
  String get vendorOff => 'बंद';

  @override
  String vendorPillPercent(String status, int percent) {
    return '$status · $percent%';
  }

  @override
  String vendorUsedOf(String used, String limit, String unit) {
    return '$used / $limit $unit';
  }

  @override
  String vendorLeft(String amount) {
    return '$amount शेष';
  }

  @override
  String vendorWarnBelowCaption(String amount) {
    return '$amount से कम होने पर चेतावनी देता है';
  }

  @override
  String vendorResetsWhen(String when) {
    return '$when को रीसेट होगा';
  }

  @override
  String vendorRenewsOn(String date) {
    return '$date को रिन्यू होगा';
  }

  @override
  String vendorExpiredOn(String date) {
    return '$date को समाप्त हुआ';
  }

  @override
  String vendorInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट में',
      one: '$count मिनट में',
      zero: '0 मिनट में',
    );
    return '$_temp0';
  }

  @override
  String vendorInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे में',
      one: '$count घंटे में',
      zero: '0 घंटे में',
    );
    return '$_temp0';
  }

  @override
  String vendorInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन में',
      one: '$count दिन में',
      zero: '0 दिन में',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckedAgo(String when) {
    return '$when जाँचा गया';
  }

  @override
  String get vendorSourceApi => 'सेवा से';

  @override
  String get vendorSourceOwnCount => 'Casama द्वारा गिना गया';

  @override
  String get vendorSourceManual => 'हाथ से दर्ज किया गया';

  @override
  String vendorReadingError(String error) {
    return 'पिछली जाँच विफल रही: $error';
  }

  @override
  String get vendorNotSetUpHint =>
      'जाँच शुरू करने के लिए सर्वर पर इसकी कुंजी जोड़ें।';

  @override
  String get vendorOffHint => 'निगरानी बंद है।';

  @override
  String get vendorPickOne => 'विवरण देखने के लिए कोई सेवा चुनें।';

  @override
  String get vendorSectionStatus => 'स्थिति';

  @override
  String get vendorSectionActions => 'कार्रवाइयाँ';

  @override
  String get vendorSectionAlerts => 'अलर्ट';

  @override
  String get vendorSectionPlan => 'प्लान';

  @override
  String vendorWarnAtValue(int percent) {
    return '$percent% उपयोग पर चेतावनी दें';
  }

  @override
  String get vendorWarnAtHelp => 'मीटर यहाँ पीला हो जाता है।';

  @override
  String get vendorPeriod => 'अवधि';

  @override
  String get vendorPeriodNone => 'सेट नहीं';

  @override
  String get vendorPeriodDay => 'दैनिक';

  @override
  String get vendorPeriodMonth => 'मासिक';

  @override
  String get vendorPeriodBilling => 'हर बिलिंग अवधि';

  @override
  String get vendorPeriodPrepaid => 'प्रीपेड';

  @override
  String get vendorDateNotSet => 'सेट नहीं';

  @override
  String get vendorClearDate => 'तारीख़ साफ़ करें';

  @override
  String get vendorLimitInvalid => '0 से बड़ी संख्या दर्ज करें।';

  @override
  String get vendorAmountInvalid => '0 या उससे अधिक दर्ज करें।';

  @override
  String get vendorMonthsInvalid => '1 से 120 महीने दर्ज करें।';

  @override
  String get vendorWarnAtInvalid => '1% से 100% के बीच का बिंदु चुनें।';

  @override
  String get vendorSaved => 'सेटिंग्स सहेजी गईं';

  @override
  String get vendorCheckDone => 'जाँचा गया';

  @override
  String get vendorHistoryEmpty => 'अभी कोई रीडिंग नहीं।';

  @override
  String get vendorCheckFailed => 'जाँच विफल रही';

  @override
  String get vendorResets => 'रीसेट';

  @override
  String get vendorSource => 'स्रोत';

  @override
  String get vendorBilling => 'बिलिंग और रीफ़िल';

  @override
  String get vendorBalanceWarning => 'बैलेंस कम होने पर चेतावनी';

  @override
  String get vendorPeriodStart => 'अवधि शुरू होती है';

  @override
  String get vendorInvalidSettings =>
      'एक धनात्मक सीमा, 0 और 1 के बीच चेतावनी, और मान्य तारीख़ें दर्ज करें।';

  @override
  String get card24hRange => '24-घंटे की सीमा';

  @override
  String get card52wRange => '52-सप्ताह की सीमा';

  @override
  String get cardAgain => 'फिर से';

  @override
  String get cardAgoSuffix => 'पहले';

  @override
  String get cardAirQuality => 'वायु गुणवत्ता';

  @override
  String get cardAqiAdviceBad =>
      'हर किसी को बाहर लंबे या कठिन प्रयास कम करने चाहिए; खिड़कियाँ बंद रखें।';

  @override
  String get cardAqiAdviceGood => 'बाहर जाने के लिए बढ़िया दिन है।';

  @override
  String get cardAqiAdviceModerate =>
      'अधिकतर लोगों के लिए ठीक है; बहुत संवेदनशील लोगों को सावधानी बरतनी चाहिए।';

  @override
  String get cardAqiAdviceSensitive =>
      'बच्चों, बुज़ुर्गों और अस्थमा से पीड़ित किसी भी व्यक्ति को बाहर लंबे प्रयास सीमित करने चाहिए।';

  @override
  String get cardAqiGood => 'अच्छी';

  @override
  String get cardAqiHazardous => 'ख़तरनाक';

  @override
  String get cardAqiModerate => 'मध्यम';

  @override
  String get cardAqiSensitive => 'संवेदनशील समूहों के लिए अस्वास्थ्यकर';

  @override
  String get cardAqiUnhealthy => 'अस्वास्थ्यकर';

  @override
  String get cardAqiVeryUnhealthy => 'बहुत अस्वास्थ्यकर';

  @override
  String get cardBaggage => 'सामान';

  @override
  String get cardCalcAmount => 'राशि';

  @override
  String get cardCalcBill => 'बिल';

  @override
  String get cardCalcDiscount => 'छूट';

  @override
  String get cardCalcDiscountTitle => 'छूट';

  @override
  String get cardCalcGross => 'कर सहित';

  @override
  String get cardCalcGrowth => 'वृद्धि';

  @override
  String get cardCalcInterest => 'ब्याज';

  @override
  String get cardCalcLoan => 'ऋण';

  @override
  String get cardCalcMonthly => 'हर महीने';

  @override
  String get cardCalcMonthlyPayment => 'मासिक किस्त';

  @override
  String get cardCalcNet => 'कर से पहले';

  @override
  String get cardCalcPeople => 'लोग';

  @override
  String get cardCalcPerPerson => 'हर व्यक्ति देता है';

  @override
  String get cardCalcPrice => 'कीमत';

  @override
  String get cardCalcPrincipal => 'मूलधन';

  @override
  String get cardCalcRate => 'वार्षिक दर';

  @override
  String get cardCalcSavings => 'बचत';

  @override
  String get cardCalcStart => 'शुरुआती राशि';

  @override
  String get cardCalcTax => 'कर';

  @override
  String get cardCalcTaxIncluded => 'कर शामिल है';

  @override
  String get cardCalcTaxRate => 'कर दर';

  @override
  String get cardCalcTip => 'टिप';

  @override
  String get cardCalcTipAmount => 'टिप';

  @override
  String get cardCalcTipSplit => 'टिप और विभाजन';

  @override
  String get cardCalcTotal => 'कुल';

  @override
  String get cardCalcTotalInterest => 'कुल ब्याज';

  @override
  String get cardCalcTotalPaid => 'कुल भुगतान';

  @override
  String get cardCalcUnits => 'इकाइयाँ बदलें';

  @override
  String get cardCalcValue => 'मान';

  @override
  String get cardCalcVat => 'कर';

  @override
  String get cardCalcYears => 'वर्ष';

  @override
  String get cardCalcYouPay => 'आपका भुगतान';

  @override
  String get cardCalcYouPutIn => 'आपकी जमा राशि';

  @override
  String get cardCalcYouSave => 'आपकी बचत';

  @override
  String get cardCall => 'कॉल';

  @override
  String get cardCaloriesWord => 'कैलोरी';

  @override
  String get cardComparison => 'तुलना';

  @override
  String get cardCondClear => 'साफ़';

  @override
  String get cardCondCloudy => 'बादल छाए';

  @override
  String get cardCondDrizzle => 'बूंदाबांदी';

  @override
  String get cardCondFog => 'कोहरा';

  @override
  String get cardCondHail => 'ओले';

  @override
  String get cardCondHeavyRain => 'भारी बारिश';

  @override
  String get cardCondHeavySnow => 'भारी बर्फ़बारी';

  @override
  String get cardCondLightRain => 'हल्की बारिश';

  @override
  String get cardCondLightSnow => 'हल्की बर्फ़बारी';

  @override
  String get cardCondMostlyClear => 'अधिकतर साफ़';

  @override
  String get cardCondPartlyCloudy => 'आंशिक बादल';

  @override
  String get cardCondRain => 'बारिश';

  @override
  String get cardCondShowers => 'बौछारें';

  @override
  String get cardCondSleet => 'बर्फ़ीली बारिश';

  @override
  String get cardCondSnow => 'बर्फ़बारी';

  @override
  String get cardCondThunder => 'आँधी-तूफ़ान';

  @override
  String get cardCons => 'कमियाँ';

  @override
  String get cardCopied => 'कॉपी किया गया';

  @override
  String get cardCopy => 'टेक्स्ट के रूप में कॉपी करें';

  @override
  String get cardCouldntUpdate => 'अपडेट नहीं हो सका';

  @override
  String get cardCurrency => 'मुद्रा';

  @override
  String get cardDayLength => 'दिन की अवधि';

  @override
  String get cardDayRange => 'दिन का दायरा';

  @override
  String get cardDays => 'दिन';

  @override
  String get cardDelay => 'देरी';

  @override
  String get cardDictionary => 'शब्दकोश';

  @override
  String get cardEmail => 'ईमेल';

  @override
  String get cardFlightCancelled => 'रद्द';

  @override
  String get cardFlightDiverted => 'रास्ता बदला गया';

  @override
  String get cardFlightInAir => 'हवा में';

  @override
  String get cardFlightIncident => 'घटना';

  @override
  String get cardFlightLanded => 'उतर गई';

  @override
  String get cardFlightScheduled => 'समय पर';

  @override
  String cardStaysFromNight(String price) {
    return 'एक रात $price से शुरू';
  }

  @override
  String get cardStaysANight => 'प्रति रात';

  @override
  String cardStaysNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रातें',
      one: '$n रात',
      zero: '0 रातें',
    );
    return '$_temp0';
  }

  @override
  String cardStaysGuests(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मेहमान',
      one: '$n मेहमान',
      zero: '0 मेहमान',
    );
    return '$_temp0';
  }

  @override
  String cardStaysRooms(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कमरे',
      one: '$n कमरा',
      zero: '0 कमरे',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysSortBest => 'सर्वोत्तम';

  @override
  String get cardStaysSortCheapest => 'सबसे सस्ता';

  @override
  String get cardStaysSortTopRated => 'शीर्ष रेटिंग';

  @override
  String get cardStaysSortClosest => 'सबसे पास';

  @override
  String get cardStaysFilterFreeCancel => 'निःशुल्क रद्दीकरण';

  @override
  String get cardStaysFilterBreakfast => 'नाश्ता';

  @override
  String get cardStaysFilterPayAtHotel => 'होटल में भुगतान';

  @override
  String get cardStaysFilterStars => '4 स्टार और उससे अधिक';

  @override
  String get cardStaysFilterRated => '8+ रेटिंग';

  @override
  String get cardStaysList => 'सूची';

  @override
  String get cardStaysMap => 'मानचित्र';

  @override
  String get cardStaysEdit => 'संपादित करें';

  @override
  String cardStaysRating(String value, String max) {
    return '$max में से $value';
  }

  @override
  String cardStaysKm(String km) {
    return 'केंद्र से $km किमी दूर';
  }

  @override
  String cardStaysStars(int n) {
    return '$n-स्टार';
  }

  @override
  String cardStaysTotalNights(String price, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रातों के लिए $price',
      one: '$n रात के लिए $price',
      zero: '0 रातों के लिए $price',
    );
    return '$_temp0';
  }

  @override
  String cardStaysMoreSites(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+$n और साइटें',
      one: '+$n और साइट',
      zero: '+0 और साइटें',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysViewDeal => 'डील देखें';

  @override
  String get cardStaysView => 'देखें';

  @override
  String cardStaysShowAll(int n) {
    return 'सभी $n दिखाएँ';
  }

  @override
  String get cardStaysShowFewer => 'कम दिखाएँ';

  @override
  String get cardStaysNone => 'इन फ़िल्टर से कुछ मेल नहीं खाता।';

  @override
  String get cardStaysNoMap =>
      'इनमें से किसी भी जगह का मानचित्र पर स्थान नहीं है।';

  @override
  String get cardStaysNoDeals => 'इन तारीख़ों के लिए कोई कीमत नहीं है।';

  @override
  String get cardStaysCheck => 'बुकिंग साइट पर कीमत की जाँच की जाती है।';

  @override
  String cardStaysCompare(int n) {
    return 'तुलना करें ($n)';
  }

  @override
  String get cardStaysCompareHint => 'तुलना करने के लिए 4 तक चुनें';

  @override
  String get cardStaysComparePick => 'तुलना के लिए चुनें';

  @override
  String get cardStaysCompareTitle => 'तुलना';

  @override
  String get cardStaysRowNight => 'प्रति रात कीमत';

  @override
  String get cardStaysRowTotal => 'कुल';

  @override
  String get cardStaysRowRating => 'रेटिंग';

  @override
  String get cardStaysRowStars => 'स्टार';

  @override
  String get cardStaysRowDistance => 'दूरी';

  @override
  String get cardStaysYes => 'हाँ';

  @override
  String get cardStaysNo => 'नहीं';

  @override
  String get cardStaysTermFreeCancel => 'निःशुल्क रद्दीकरण';

  @override
  String get cardStaysTermBreakfast => 'नाश्ता शामिल है';

  @override
  String get cardStaysTermNoBreakfast => 'नाश्ता शामिल नहीं';

  @override
  String get cardStaysTermPayAtHotel => 'होटल में भुगतान करें';

  @override
  String get cardStaysTermNonRefundable => 'ग़ैर-वापसी योग्य';

  @override
  String get cardStaysDetailsTitle => 'ठहरने की जगह';

  @override
  String get cardStaysCheapest => 'सबसे सस्ता';

  @override
  String get cardStaysAmenities => 'सुविधाएँ';

  @override
  String cardStaysCheckIn(String time) {
    return 'चेक-इन $time';
  }

  @override
  String cardStaysCheckOut(String time) {
    return 'चेक-आउट $time';
  }

  @override
  String get cardStaysNearby => 'आस-पास';

  @override
  String get cardStaysHotelSite => 'होटल की वेबसाइट';

  @override
  String get cardStaysBook => 'मेरे लिए बुक करें';

  @override
  String cardStaysBookLabel(String name, String site) {
    return '$site पर $name बुक करें';
  }

  @override
  String cardStaysPhoto(int n, int total) {
    return 'फ़ोटो $n / $total';
  }

  @override
  String cardStaysTrendTitle(String place) {
    return '$place · महीने के अनुसार कीमत';
  }

  @override
  String cardStaysTrendClass(int n) {
    return '$n★';
  }

  @override
  String cardStaysTrendCheapest(String month, String price) {
    return 'सबसे सस्ता: $month, लगभग $price प्रति रात';
  }

  @override
  String get cardStaysTrendNote => 'यह एक अनुमान है, लाइव कीमत नहीं।';

  @override
  String get cardStaysTrendPick => 'तारीख़ें चुनें';

  @override
  String get cardStaysSearchTitle => 'ठहरने की जगह खोजें';

  @override
  String get cardStaysSearchWhere => 'कहाँ';

  @override
  String get cardStaysSearchWhereHint => 'शहर, इलाक़ा या होटल';

  @override
  String get cardStaysSearchDates => 'तारीख़ें चुनें';

  @override
  String get cardStaysSearchAdults => 'वयस्क';

  @override
  String get cardStaysSearchRooms => 'कमरे';

  @override
  String get cardStaysSearchBudget => 'प्रति रात बजट (वैकल्पिक)';

  @override
  String get cardStaysSearchNotNow => 'अभी नहीं';

  @override
  String get cardStaysSearchGo => 'ठहरने के स्थान खोजें';

  @override
  String get cardStaysSearchSent => 'खोजा जा रहा है';

  @override
  String cardStaysSearchLabel(String where, String dates) {
    return '$where में ठहरने की जगहें, $dates';
  }

  @override
  String cardStaysFewer(String label) {
    return 'कम: $label';
  }

  @override
  String cardStaysMore(String label) {
    return 'अधिक: $label';
  }

  @override
  String get cardStaysAmenityPool => 'पूल';

  @override
  String get cardStaysAmenityParking => 'पार्किंग';

  @override
  String get cardStaysAmenityPets => 'पालतू जानवर अनुमत';

  @override
  String get cardStaysAmenityGym => 'जिम';

  @override
  String get cardStaysAmenitySpa => 'स्पा';

  @override
  String get cardStaysAmenityKitchen => 'रसोई';

  @override
  String get cardStaysAmenityWifi => 'WiFi';

  @override
  String get cardStaysAmenityAirCon => 'एयर कंडीशनिंग';

  @override
  String get cardProductsTitle => 'खरीदने की चीज़ें';

  @override
  String cardProductsFrom(String price) {
    return '$price से शुरू';
  }

  @override
  String cardProductsUnder(String price) {
    return '$price से कम';
  }

  @override
  String get cardProductsSortBest => 'सर्वोत्तम';

  @override
  String get cardProductsSortCheapest => 'सबसे सस्ता';

  @override
  String get cardProductsSortTopRated => 'शीर्ष रेटिंग';

  @override
  String get cardProductsOnSale => 'सेल पर';

  @override
  String get cardProductsRated => '4+ रेटिंग';

  @override
  String cardProductsOff(int pct) {
    return '−$pct%';
  }

  @override
  String get cardProductsOtherStores => 'और अन्य स्टोर';

  @override
  String cardProductsShowAll(int n) {
    return 'सभी $n दिखाएँ';
  }

  @override
  String get cardProductsShowFewer => 'कम दिखाएँ';

  @override
  String get cardProductsShowMore => 'और दिखाएँ';

  @override
  String get cardProductsNone => 'इन फ़िल्टर से कुछ मेल नहीं खाता।';

  @override
  String get cardProductsCheck => 'स्टोर पर कीमत की जाँच की जाती है।';

  @override
  String get cardProductsBuy => 'खरीदें';

  @override
  String get cardProductsCompareStores => 'स्टोर की तुलना करें';

  @override
  String cardProductsCompareLabel(String title) {
    return '$title के लिए स्टोर की तुलना करें';
  }

  @override
  String get cardProductsBuyForMe => 'मेरे लिए खरीदें';

  @override
  String cardProductsBuyLabel(String title, String store) {
    return '$store पर $title खरीदें';
  }

  @override
  String get cardProductsRowPrice => 'कीमत';

  @override
  String get cardProductsRowStore => 'स्टोर';

  @override
  String get cardProductsRowRating => 'रेटिंग';

  @override
  String get cardProductsRowDelivery => 'डिलीवरी';

  @override
  String cardProductsDelivery(String text) {
    return 'डिलीवरी: $text';
  }

  @override
  String cardProductsBy(String brand) {
    return '$brand द्वारा';
  }

  @override
  String get cardProductsOffers => 'स्टोर';

  @override
  String get cardProductsLowest => 'सबसे कम कुल राशि';

  @override
  String cardProductsTotal(String price) {
    return 'कुल $price';
  }

  @override
  String get cardProductsOutOfStock => 'स्टॉक में नहीं';

  @override
  String get cardProductsFeatures => 'इसके बारे में';

  @override
  String get cardProductsReviews => 'खरीदार क्या कहते हैं';

  @override
  String get cardCheckoutTitle => 'भुगतान से पहले जाँचें';

  @override
  String get cardCheckoutTotal => 'कुल';

  @override
  String cardCheckoutQty(int n) {
    return '× $n';
  }

  @override
  String get cardCheckoutOpen => 'पेज खोलें';

  @override
  String get cardCheckoutCancel => 'रद्द करें';

  @override
  String get cardCheckoutChange => 'बदलें';

  @override
  String get cardCheckoutConfirm => 'पुष्टि करें और भुगतान करें';

  @override
  String get cardCheckoutCancelLabel => 'इसे रद्द करें';

  @override
  String get cardCheckoutChangeLabel => 'कुछ बदलें';

  @override
  String cardCheckoutConfirmLabel(String total, String seller) {
    return '$seller पर $total की पुष्टि करें';
  }

  @override
  String cardCheckoutConfirmNoSellerLabel(String total) {
    return '$total की पुष्टि करें';
  }

  @override
  String get cardCheckoutConfirmed => 'पुष्टि हो गई';

  @override
  String get cardCheckoutChanging => 'बदला जा रहा है';

  @override
  String get cardCheckoutCancelled => 'रद्द';

  @override
  String get cardBookingTitle => 'आपकी बुकिंग';

  @override
  String cardBookingWith(String site) {
    return '$site पर बुक किया गया';
  }

  @override
  String get cardBookingCheckIn => 'चेक-इन';

  @override
  String get cardBookingCheckOut => 'चेक-आउट';

  @override
  String get cardBookingConfirmation => 'पुष्टिकरण संख्या';

  @override
  String get cardBookingCopy => 'पुष्टिकरण संख्या कॉपी करें';

  @override
  String get cardBookingPaid => 'भुगतान हो चुका';

  @override
  String get cardBookingPayAtHotel => 'होटल में भुगतान करें';

  @override
  String cardBookingCancelBy(String date) {
    return '$date तक निःशुल्क रद्दीकरण';
  }

  @override
  String get cardBookingDirections => 'दिशा-निर्देश';

  @override
  String get cardBookingManage => 'बुकिंग प्रबंधित करें';

  @override
  String get cardBookingCalendar => 'कैलेंडर में जोड़ें';

  @override
  String cardBookingCalendarLabel(String name) {
    return '$name को मेरे कैलेंडर में जोड़ें';
  }

  @override
  String cardOrderNumber(String id) {
    return 'ऑर्डर $id';
  }

  @override
  String cardOrderPlaced(String date) {
    return '$date को ऑर्डर किया गया';
  }

  @override
  String get cardOrderStepOrdered => 'ऑर्डर किया गया';

  @override
  String get cardOrderStepShipped => 'भेजा गया';

  @override
  String get cardOrderStepOut => 'डिलीवरी के लिए निकला';

  @override
  String get cardOrderStepDelivered => 'डिलीवर हुआ';

  @override
  String get cardOrderCancelled => 'रद्द';

  @override
  String get cardOrderReturned => 'लौटाया गया';

  @override
  String cardOrderArrives(String date) {
    return '$date को पहुँचेगा';
  }

  @override
  String get cardOrderTracking => 'ट्रैकिंग नंबर';

  @override
  String get cardOrderCopy => 'ट्रैकिंग नंबर कॉपी करें';

  @override
  String get cardOrderTrack => 'ट्रैक करें';

  @override
  String cardOrderTrackLabel(String number) {
    return '$number ट्रैक करें';
  }

  @override
  String get cardOrderPage => 'ऑर्डर पेज';

  @override
  String get cardFaresBest => 'सर्वोत्तम';

  @override
  String get cardFaresCheapest => 'सबसे सस्ता';

  @override
  String get cardFaresFastest => 'सबसे तेज़';

  @override
  String get cardFaresDirectOnly => 'केवल सीधी उड़ान';

  @override
  String get cardFaresDirect => 'सीधी उड़ान';

  @override
  String cardFaresStops(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n स्टॉप',
      one: '$n स्टॉप',
      zero: '0 स्टॉप',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresBook => 'बुक करें';

  @override
  String cardFaresFromPrice(String price) {
    return '$price से शुरू';
  }

  @override
  String cardFaresTravellers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n यात्री',
      one: '$n यात्री',
      zero: '0 यात्री',
    );
    return '$_temp0';
  }

  @override
  String cardFaresNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रातें',
      one: '$n रात',
      zero: '0 रातें',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresEconomy => 'इकॉनमी';

  @override
  String get cardFaresPremium => 'प्रीमियम इकॉनमी';

  @override
  String get cardFaresBusiness => 'बिज़नेस';

  @override
  String get cardFaresFirst => 'फ़र्स्ट';

  @override
  String cardFaresTypical(String low, String high) {
    return 'इस यात्रा के लिए आमतौर पर $low–$high';
  }

  @override
  String get cardFaresLevelLow => 'अभी कम';

  @override
  String get cardFaresLevelTypical => 'अभी सामान्य';

  @override
  String get cardFaresLevelHigh => 'अभी अधिक';

  @override
  String cardFaresShowAll(int n) {
    return 'सभी $n दिखाएँ';
  }

  @override
  String get cardFaresShowFewer => 'कम दिखाएँ';

  @override
  String get cardFaresNoDirect => 'इस खोज में कोई सीधी उड़ान नहीं है।';

  @override
  String get cardFaresOutboundOnly =>
      'कीमतें पूरी यात्रा के लिए हैं; वापसी की उड़ान Google Flights पर चुनें।';

  @override
  String get cardFaresSeeAll => 'Google Flights पर सभी देखें';

  @override
  String get cardFaresCheck =>
      'कीमतें सभी यात्रियों के लिए हैं और बुकिंग साइट पर फिर से जाँची जाती हैं।';

  @override
  String cardFaresBags(int cabin, int checked) {
    return '$cabin केबिन, $checked चेक-इन बैग';
  }

  @override
  String get cardFaresAffiliate =>
      'इन लिंक के माध्यम से बुक करने पर Casama को कमीशन मिल सकता है। इससे कीमत नहीं बदलती।';

  @override
  String cardFaresCompare(String site) {
    return '$site पर तुलना करें';
  }

  @override
  String get cardFaresWatch => 'कीमत पर नज़र रखें';

  @override
  String cardFaresWatching(String date) {
    return 'नज़र रखी जा रही है · $date को समाप्त';
  }

  @override
  String cardFaresWatchingBelow(String price, String date) {
    return '$price या उससे कम पर नज़र · $date को समाप्त';
  }

  @override
  String get cardFaresWatchStop => 'रोकें';

  @override
  String get cardFaresWatchTitle => 'इस कीमत पर नज़र रखें';

  @override
  String get cardFaresWatchBody =>
      'Casama दिन में कुछ बार इस कीमत की जाँच करता है और कम होने पर आपको सूचना भेजता है। तारीख़ बीतने पर, या 60 दिनों में यह अपने-आप बंद हो जाता है।';

  @override
  String get cardFaresWatchTarget => 'बताएँ जब इससे कम हो (वैकल्पिक)';

  @override
  String get cardFaresWatchAnyDrop => 'किसी भी बड़ी गिरावट के लिए खाली छोड़ें';

  @override
  String get cardFaresWatchStart => 'नज़र रखें';

  @override
  String get cardFaresWatchStarted =>
      'इस कीमत पर नज़र रखी जा रही है। कम होने पर आपको सूचना मिलेगी।';

  @override
  String get cardFaresWatchStopped => 'इस कीमत पर नज़र रखना बंद किया गया।';

  @override
  String get cardFaresWatchFull =>
      '10 कीमतों पर पहले से ही नज़र रखी जा रही है। पहले सेटिंग्स → कार्ड में किसी एक को रोकें।';

  @override
  String get cardFaresWatchFailed =>
      'कीमत निगरानी बदली नहीं जा सकी। फिर से कोशिश करें।';

  @override
  String get cardFaresFlagSeparate => 'अलग-अलग टिकट';

  @override
  String get cardFaresFlagOvernight => 'रात भर का ठहराव';

  @override
  String get cardFaresFlagAirport => 'एयरपोर्ट बदलता है';

  @override
  String get cardFaresFlagShort => 'छोटा ठहराव';

  @override
  String get cardFaresFlagLong => 'लंबा ठहराव';

  @override
  String get cardFaresNoteSeparate =>
      'एक तरफ़ अलग-अलग एयरलाइन हैं, इसलिए ये अलग टिकट हो सकते हैं। अगर आपकी कनेक्टिंग उड़ान छूट जाए, तो हो सकता है अगली उड़ान कवर न हो। बुकिंग साइट पर जाँचें।';

  @override
  String get cardFaresNoteOvernight => 'एक ठहराव रात भर का है।';

  @override
  String get cardFaresNoteAirport =>
      'एक कनेक्शन किसी दूसरे एयरपोर्ट से रवाना होता है।';

  @override
  String get cardFaresNoteShort => 'एक ठहराव एक घंटे से कम का है।';

  @override
  String get cardFaresNoteLong => 'एक ठहराव 8 घंटे से अधिक का है।';

  @override
  String get cardFaresOutbound => 'जाने की उड़ान';

  @override
  String get cardFaresReturn => 'वापसी';

  @override
  String cardFaresEmissions(int kg) {
    return 'प्रति यात्री लगभग $kg किग्रा CO₂';
  }

  @override
  String cardFaresLayover(String time, String place) {
    return '$place में $time का ठहराव';
  }

  @override
  String cardFaresLeaveFrom(String place) {
    return 'अगली उड़ान $place से रवाना होती है';
  }

  @override
  String get cardFaresViewFailed => 'ये किराए लोड नहीं हो सके।';

  @override
  String get cardFaresTryAgain => 'फिर से कोशिश करें';

  @override
  String get cardFaresMorning => 'सुबह';

  @override
  String get cardFaresAfternoon => 'दोपहर';

  @override
  String get cardFaresEvening => 'शाम';

  @override
  String get cardFaresNight => 'रात';

  @override
  String get cardFaresTime => 'समय';

  @override
  String get cardFaresAirlines => 'एयरलाइंस';

  @override
  String get cardFaresBagIncluded => 'बैग शामिल है';

  @override
  String get cardFaresNoMatch => 'इन फ़िल्टर से कोई उड़ान मेल नहीं खाती।';

  @override
  String get cardFaresOpenInChat => 'चैट में खोलें';

  @override
  String cardFaresOpenLabel(String route, String date) {
    return '$date को $route की उड़ानें दिखाएँ';
  }

  @override
  String get cardFaresEdit => 'खोज संपादित करें';

  @override
  String get cardFaresDetails => 'विवरण';

  @override
  String get cardFaresSinceStart => 'जब से आपने नज़र रखना शुरू किया';

  @override
  String get cardFareCalOneWay => 'एक तरफ़ा';

  @override
  String cardFareCalReturn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रातों के बाद वापसी',
      one: '$n रात बाद वापसी',
      zero: '0 रात बाद वापसी',
    );
    return '$_temp0';
  }

  @override
  String get cardFareCalLow => 'कम';

  @override
  String get cardFareCalUsual => 'सामान्य';

  @override
  String get cardFareCalHigh => 'अधिक';

  @override
  String cardFareCalCheapest(String day, String price) {
    return 'सबसे सस्ता: $day · $price';
  }

  @override
  String get cardFareCalSeeFares => 'किराए देखें';

  @override
  String cardFareCalDay(String day, String price) {
    return '$day: $price';
  }

  @override
  String cardFareCalNoPrice(String day) {
    return '$day: कोई कीमत नहीं';
  }

  @override
  String cardFareExploreAnywhere(String from) {
    return '$from से · कहीं भी';
  }

  @override
  String cardFareExploreAbroad(String from) {
    return '$from से · विदेश';
  }

  @override
  String cardFareExploreDomestic(String from) {
    return '$from से · उसी देश में';
  }

  @override
  String cardFareExploreCountry(String from, String country) {
    return '$from → $country';
  }

  @override
  String cardFareExploreUnder(String price) {
    return '$price से कम';
  }

  @override
  String get cardFlightSearchTitle => 'उड़ानें खोजें';

  @override
  String get cardFlightSearchReturn => 'वापसी';

  @override
  String get cardFlightSearchOneWay => 'एक तरफ़ा';

  @override
  String get cardFlightSearchFrom => 'कहाँ से';

  @override
  String get cardFlightSearchTo => 'कहाँ तक';

  @override
  String get cardFlightSearchPlaceHint => 'शहर या एयरपोर्ट';

  @override
  String get cardFlightSearchAnywhere => 'कहीं भी';

  @override
  String get cardFlightSearchSwap => 'जगहें बदलें';

  @override
  String get cardFlightSearchPickDates => 'तारीख़ें चुनें';

  @override
  String get cardFlightSearchPickDate => 'तारीख़ चुनें';

  @override
  String get cardFlightSearchWholeMonth => 'पूरा महीना';

  @override
  String get cardFlightSearchNights => 'बाहर की रातें';

  @override
  String get cardFlightSearchAdults => 'वयस्क';

  @override
  String get cardFlightSearchChildren => 'बच्चे (2 से 11)';

  @override
  String get cardFlightSearchInfants => 'शिशु (2 से कम)';

  @override
  String get cardFlightSearchNotNow => 'अभी नहीं';

  @override
  String get cardFlightSearchSent => 'खोजा जा रहा है…';

  @override
  String cardFlightSearchLabel(String route, String dates) {
    return 'उड़ानें $route, $dates';
  }

  @override
  String get cardFareTrendNow => 'अभी सबसे सस्ता';

  @override
  String cardFareTrendHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पिछले $n दिन',
      one: 'पिछला $n दिन',
      zero: 'पिछले 0 दिन',
    );
    return '$_temp0';
  }

  @override
  String cardFareTrendSeen(String low, String high) {
    return '$low से $high तक';
  }

  @override
  String get cardFareTrendNote =>
      'कीमतें अब तक ऐसी रही हैं, यह पूर्वानुमान नहीं है। वे कभी भी बदल सकती हैं।';

  @override
  String get cardFareWatchesTitle => 'कीमत निगरानी';

  @override
  String get cardFareWatchesNone =>
      'अभी किसी भी किराए पर नज़र नहीं रखी जा रही है। शुरू करने के लिए किराया कार्ड पर “कीमत पर नज़र रखें” टैप करें।';

  @override
  String get cardFareWatchesNoPrice => 'अभी कोई कीमत नहीं';

  @override
  String cardFareWatchesTarget(String price) {
    return 'लक्ष्य $price';
  }

  @override
  String get cardFareWatchesAnyDrop => 'कोई भी बड़ी गिरावट';

  @override
  String cardFareWatchesLow(String price) {
    return 'सबसे कम $price';
  }

  @override
  String cardFareWatchesEnds(String date) {
    return '$date को समाप्त';
  }

  @override
  String get cardsFareWatches => 'कीमत निगरानी';

  @override
  String get cardsFareWatchesNone =>
      'कोई कीमत निगरानी नहीं। कीमत कम होने की सूचना पाने के लिए फ़्लाइट किराया कार्ड पर “कीमत पर नज़र रखें” टैप करें।';

  @override
  String cardsFareWatchLine(String price, String date) {
    return 'अभी $price · $date को समाप्त';
  }

  @override
  String get cardFromBot => 'बॉट द्वारा लिखा गया; इसमें गलती हो सकती है';

  @override
  String get cardFullRecipe => 'पूरी रेसिपी';

  @override
  String get cardGate => 'गेट';

  @override
  String get cardGo => 'शुरू करें';

  @override
  String get cardHeads => 'चित';

  @override
  String get cardHolidays => 'सार्वजनिक अवकाश';

  @override
  String get cardHoursShort => 'घंटे';

  @override
  String get cardHumidity => 'नमी';

  @override
  String get cardItsTime => 'समय हो गया!';

  @override
  String get cardJustNow => 'अभी';

  @override
  String get cardLast24h => 'पिछले 24 घंटे';

  @override
  String get cardLast30Days => 'पिछले 30 दिन';

  @override
  String get cardListen => 'सुनें';

  @override
  String get cardLiveNow => 'अभी';

  @override
  String get cardLongWeekend => 'लंबा सप्ताहांत';

  @override
  String get cardLostShort => 'हा';

  @override
  String get cardMarket24h => '24/7';

  @override
  String get cardMarketCap => 'मार्केट कैप';

  @override
  String get cardMarketClosed => 'बंद';

  @override
  String get cardMarketOpen => 'खुला';

  @override
  String get cardMarketPost => 'बाज़ार के बाद';

  @override
  String get cardMarketPre => 'प्री-मार्केट';

  @override
  String get cardMessage => 'संदेश';

  @override
  String get cardMinutesShort => 'मिनट';

  @override
  String get cardMoonFirstQuarter => 'प्रथम चतुर्थांश';

  @override
  String get cardMoonFull => 'पूर्णिमा';

  @override
  String get cardMoonLastQuarter => 'अंतिम चतुर्थांश';

  @override
  String get cardMoonNew => 'अमावस्या';

  @override
  String get cardMoonWaningCrescent => 'घटता अर्धचंद्र';

  @override
  String get cardMoonWaningGibbous => 'घटता चंद्र';

  @override
  String get cardMoonWaxingCrescent => 'बढ़ता अर्धचंद्र';

  @override
  String get cardMoonWaxingGibbous => 'बढ़ता चंद्र';

  @override
  String get cardMore => 'और';

  @override
  String get cardNext24h => 'अगले 24 घंटे';

  @override
  String get cardNoAlerts => 'कोई अलर्ट नहीं';

  @override
  String get cardNoAlertsLong => 'यहाँ अभी कोई मौसम चेतावनी लागू नहीं है।';

  @override
  String get cardNoChart => 'इस अवधि के लिए कोई चार्ट नहीं';

  @override
  String get cardNoGames => 'कोई मैच नहीं';

  @override
  String get cardNoHolidays => 'इस वर्ष अब कोई सार्वजनिक अवकाश नहीं है।';

  @override
  String get cardNoQuakes => 'हाल ही में उस तीव्रता का कोई भूकंप नहीं आया।';

  @override
  String get cardNoStorms => 'कोई सक्रिय नहीं';

  @override
  String get cardNoStormsLong => 'अभी कोई उष्णकटिबंधीय तूफ़ान सक्रिय नहीं है।';

  @override
  String get cardNotAdvice => 'वित्तीय सलाह नहीं';

  @override
  String get cardNow => 'अभी';

  @override
  String get cardNutritionFacts => 'पोषण संबंधी तथ्य';

  @override
  String get cardOpen => 'खोलें';

  @override
  String get cardOpenSource => 'स्रोत खोलें';

  @override
  String get cardParcel => 'पार्सल';

  @override
  String get cardParcelDelivered => 'डिलीवर हुआ';

  @override
  String get cardParcelInTransit => 'रास्ते में';

  @override
  String get cardParcelOrdered => 'लेबल बन गया';

  @override
  String get cardParcelOut => 'डिलीवरी के लिए निकला';

  @override
  String get cardParcelProblem => 'समस्या';

  @override
  String get cardParcelNoLive =>
      'यहाँ इस नंबर की लाइव स्थिति उपलब्ध नहीं है। कूरियर के पेज पर नवीनतम जानकारी है।';

  @override
  String cardParcelTrackOn(String site) {
    return '$site पर ट्रैक करें';
  }

  @override
  String get cardPin => 'विजेट में पिन करें';

  @override
  String get cardPinFailed => 'यह कार्ड पिन नहीं हो सका';

  @override
  String get cardPinned => 'आपके विजेट में पिन किया गया';

  @override
  String get cardPinnedWaiting =>
      'पिन किया गया। इसे वहाँ देखने के लिए अपने विजेट पर इस बॉट को अनुमति दें';

  @override
  String get cardPlayedShort => 'खे';

  @override
  String get cardPointsShort => 'अंक';

  @override
  String get cardPrevClose => 'पिछला बंद';

  @override
  String get cardPros => 'ख़ूबियाँ';

  @override
  String get cardProsCons => 'ख़ूबियाँ और कमियाँ';

  @override
  String get cardQuiz => 'प्रश्नोत्तरी';

  @override
  String get cardRain => 'बारिश';

  @override
  String get cardRainChance => 'बारिश की संभावना';

  @override
  String get cardRandom => 'यादृच्छिक';

  @override
  String get cardReadMore => 'और पढ़ें';

  @override
  String get cardReferenceRates =>
      'केंद्रीय बैंक की संदर्भ दरें, प्रतिदिन प्रकाशित';

  @override
  String get cardRefresh => 'रीफ़्रेश करें';

  @override
  String get cardReport => 'गलत डेटा की रिपोर्ट करें';

  @override
  String get cardReported => 'धन्यवाद, हम इसे देखेंगे';

  @override
  String get cardSameTime => 'उसी समय';

  @override
  String get cardScores => 'स्कोर';

  @override
  String get cardSecondsShort => 'सेकंड';

  @override
  String get cardServings => 'परोसने की मात्रा';

  @override
  String get cardShareImage => 'तस्वीर के रूप में शेयर करें';

  @override
  String cardShowMore(int count) {
    return '$count और दिखाएँ';
  }

  @override
  String get cardShowLess => 'कम दिखाएँ';

  @override
  String cardSourcesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n स्रोत',
      one: '1 स्रोत',
    );
    return '$_temp0';
  }

  @override
  String get cardSourcesTitle => 'स्रोत';

  @override
  String get cardViewFullTable => 'पूरी तालिका देखें';

  @override
  String get cardCopyTable => 'तालिका कॉपी करें';

  @override
  String get cardStandings => 'अंक तालिका';

  @override
  String get cardStorms => 'उष्णकटिबंधीय तूफ़ान';

  @override
  String get cardSunMoon => 'सूर्य और चंद्रमा';

  @override
  String get cardSunrise => 'सूर्योदय';

  @override
  String get cardSunset => 'सूर्यास्त';

  @override
  String get cardSwap => 'अदला-बदली करें';

  @override
  String get cardSynonyms => 'समान:';

  @override
  String get cardTails => 'पट';

  @override
  String get cardTeam => 'टीम';

  @override
  String get cardTerminal => 'टर्मिनल';

  @override
  String get cardTimeIn => 'हर जगह का समय';

  @override
  String get cardTimeline => 'टाइमलाइन';

  @override
  String get cardToday => 'आज';

  @override
  String get cardTomorrow => 'कल';

  @override
  String get cardTranslation => 'अनुवाद';

  @override
  String get cardTsunami => 'सुनामी';

  @override
  String get cardUnpin => 'विजेट से हटाएँ';

  @override
  String get cardUnpinned => 'आपके विजेट से हटाया गया';

  @override
  String get cardUv => 'UV';

  @override
  String get cardUvExtreme => 'अत्यधिक';

  @override
  String get cardUvHigh => 'उच्च';

  @override
  String get cardUvLow => 'कम';

  @override
  String get cardUvModerate => 'मध्यम';

  @override
  String get cardUvVeryHigh => 'बहुत उच्च';

  @override
  String get cardVolume => 'वॉल्यूम';

  @override
  String get cardWatchlist => 'वॉचलिस्ट';

  @override
  String get cardWeather => 'मौसम';

  @override
  String get cardWeatherAlerts => 'मौसम अलर्ट';

  @override
  String get cardWebsite => 'वेबसाइट';

  @override
  String get cardWind => 'हवा';

  @override
  String get cardWonShort => 'जी';

  @override
  String get cardWorldClock => 'विश्व घड़ी';

  @override
  String get cardYesterday => 'बीता कल';

  @override
  String get cardQuakesWorld => 'आज के सबसे तेज़ भूकंप';

  @override
  String cardMinutesAgo(int n) {
    return '$n मिनट पहले';
  }

  @override
  String cardHoursAgo(int n) {
    return '$n घंटे पहले';
  }

  @override
  String cardStale(String ago) {
    return 'अपडेट नहीं हो सका · $ago का डेटा';
  }

  @override
  String cardUpdated(String ago) {
    return 'अपडेट $ago';
  }

  @override
  String cardDelayed(int minutes) {
    return '$minutes मिनट देरी';
  }

  @override
  String cardHighLow(String high, String low) {
    return 'अधिक $high  कम $low';
  }

  @override
  String cardFeelsLike(String temp) {
    return 'महसूस $temp';
  }

  @override
  String cardNextDays(int n) {
    return '$n दिन';
  }

  @override
  String cardUntil(String when) {
    return '$when तक';
  }

  @override
  String cardAlertCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n अलर्ट लागू हैं',
      one: '$n अलर्ट लागू है',
      zero: 'कोई अलर्ट लागू नहीं',
    );
    return '$_temp0';
  }

  @override
  String cardAqiMainPollutant(String pollutant) {
    return 'मुख्य रूप से $pollutant';
  }

  @override
  String cardPollenKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'alder': 'ऑल्डर पराग',
      'birch': 'बर्च पराग',
      'grass': 'घास पराग',
      'mugwort': 'मगवर्ट पराग',
      'olive': 'जैतून पराग',
      'ragweed': 'रैगवीड पराग',
      'other': 'पराग',
    });
    return '$_temp0';
  }

  @override
  String cardDuration(int h, int m) {
    return '$h घंटे $m मिनट';
  }

  @override
  String cardGoldenHour(String time) {
    return 'गोल्डन आवर $time से';
  }

  @override
  String cardMoonLit(int pct) {
    return '$pct% प्रकाशित';
  }

  @override
  String cardMoonrise(String time) {
    return 'उदय $time';
  }

  @override
  String cardMoonset(String time) {
    return 'अस्त $time';
  }

  @override
  String cardRangeChange(String range) {
    return '$range में बदलाव';
  }

  @override
  String cardUpDown(int up, int down) {
    return '$up ऊपर · $down नीचे';
  }

  @override
  String cardRatesOf(String date) {
    return '$date की दरें';
  }

  @override
  String cardAtTime(String when) {
    return '$when पर';
  }

  @override
  String cardInDays(int n) {
    return '$n दिनों में';
  }

  @override
  String cardPercentThere(int pct) {
    return '$pct% पूरा';
  }

  @override
  String cardQuakesNear(String place) {
    return '$place के पास भूकंप';
  }

  @override
  String cardQuakeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n भूकंप',
      one: '$n भूकंप',
      zero: 'कोई नहीं',
    );
    return '$_temp0';
  }

  @override
  String cardDepth(String depth) {
    return '$depth गहरा';
  }

  @override
  String cardAway(String distance) {
    return '$distance दूर';
  }

  @override
  String cardStormCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सक्रिय',
      one: '$n सक्रिय',
      zero: '0 सक्रिय',
    );
    return '$_temp0';
  }

  @override
  String cardAlertLevel(String level) {
    return '$level अलर्ट';
  }

  @override
  String cardGameCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गेम',
      one: '$n गेम',
      zero: '0 गेम',
    );
    return '$_temp0';
  }

  @override
  String cardLiveCount(int n) {
    return '$n लाइव';
  }

  @override
  String cardMinutes(int n) {
    return '$n मिनट';
  }

  @override
  String cardExpected(String date) {
    return 'अपेक्षित $date';
  }

  @override
  String cardCalories(int n) {
    return '$n कैलोरी';
  }

  @override
  String cardStepsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n चरण',
      one: '$n चरण',
      zero: '0 चरण',
    );
    return '$_temp0';
  }

  @override
  String cardWins(int n) {
    return 'जीत $n';
  }

  @override
  String cardServingSize(String size) {
    return 'मात्रा: $size';
  }

  @override
  String cardChecksPassed(int passed, int total) {
    return '$total में से $passed जाँच पास';
  }

  @override
  String cardTotal(int n) {
    return 'कुल $n';
  }

  @override
  String cardCalcAfterYears(int n) {
    return '$n वर्षों के बाद';
  }

  @override
  String get cardsSettingsTitle => 'कार्ड';

  @override
  String get cardsSettingsRow => 'गृह नगर, इकाइयाँ और डेटा स्रोत';

  @override
  String get cardsSettingsIntro =>
      'बॉट मौसम, कीमतों, दरों, समय और बहुत कुछ का जवाब ताज़ा रहने वाले वास्तविक डेटा के कार्ड के साथ देते हैं। जब आप बिना किसी जगह का नाम लिए पूछें तो आपका गृह नगर उपयोग होता है।';

  @override
  String get cardsSettingsSaveFailed => 'सहेजा नहीं जा सका। फिर से कोशिश करें।';

  @override
  String get cardsHomeCity => 'गृह नगर';

  @override
  String get cardsHomeClear => 'साफ़ करें';

  @override
  String get cardsHomeNone =>
      'सेट नहीं। जब तक आप कोई शहर नहीं चुनते, बॉट आपके टाइम ज़ोन का मुख्य शहर उपयोग करते हैं।';

  @override
  String get cardsHomeSearch => 'अपना शहर खोजें';

  @override
  String get cardsHomePrivacy =>
      'केवल शहर रखा जाता है, आपका पता कभी नहीं; इसे मौसम सेवाओं को अनुमानित निर्देशांकों के रूप में भेजा जाता है।';

  @override
  String get cardsUnits => 'इकाइयाँ';

  @override
  String get cardsTemperature => 'तापमान';

  @override
  String get cardsWind => 'हवा';

  @override
  String get cardsRain => 'बारिश';

  @override
  String get cardsDistance => 'दूरी';

  @override
  String get cardsPrices => 'कीमतें';

  @override
  String get cardsRedUp => 'लाल का मतलब बढ़त';

  @override
  String get cardsRedUpHint =>
      'बढ़ती कीमतों को लाल और गिरती कीमतों को हरे रंग में दिखाएँ, जैसा चीन, जापान और कोरिया के बाज़ारों में होता है।';

  @override
  String get cardsSources => 'डेटा स्रोत';

  @override
  String get cardsSourcesIntro =>
      'कार्ड बताते हैं कि उनका डेटा कहाँ से और कब आया। ये सेवाएँ इसे उपलब्ध कराती हैं:';

  @override
  String get cardFewerServings => 'कम सर्विंग';

  @override
  String get cardMoreServings => 'अधिक सर्विंग';

  @override
  String get cropTitle => 'खिसकाएँ और आकार बदलें';

  @override
  String get cropDone => 'हो गया';

  @override
  String get cropPosition => 'तस्वीर की स्थिति';

  @override
  String get cropMoveUp => 'ऊपर ले जाएँ';

  @override
  String get cropMoveDown => 'नीचे ले जाएँ';

  @override
  String get cropMoveLeft => 'बाएँ ले जाएँ';

  @override
  String get cropMoveRight => 'दाएँ ले जाएँ';

  @override
  String get cropRotate => 'घुमाएँ';

  @override
  String get cropMirror => 'पलटें';

  @override
  String get cropReset => 'रीसेट करें';

  @override
  String get cropZoom => 'ज़ूम';

  @override
  String get cropZoomIn => 'ज़ूम इन';

  @override
  String get cropZoomOut => 'ज़ूम आउट';

  @override
  String get cropSoft => 'बहुत पास ज़ूम किया गया: तस्वीर धुंधली दिख सकती है';

  @override
  String get cropAnimatedStill => 'एनिमेटेड तस्वीरें स्थिर रहती हैं';

  @override
  String get cropBackground => 'पृष्ठभूमि';

  @override
  String get cropBackgroundNone => 'कोई नहीं';

  @override
  String cropBackgroundBot(String name) {
    return '$name का रंग';
  }

  @override
  String get cropBackgroundWhite => 'सफ़ेद';

  @override
  String get cropBackgroundBlack => 'काला';

  @override
  String get cropUnreadable =>
      'यह तस्वीर यहाँ नहीं खोली जा सकती। JPEG या PNG आज़माएँ।';

  @override
  String cropTooBig(String size) {
    return 'यह फ़ाइल $size की है, जो 40 MB की सीमा से अधिक है।';
  }

  @override
  String get botPicture => 'तस्वीर';

  @override
  String botPictureTitle(String name) {
    return '$name की तस्वीर';
  }

  @override
  String botPictureChange(String name) {
    return '$name की तस्वीर बदलें';
  }

  @override
  String get botPicturePaste => 'तस्वीर पेस्ट करें';

  @override
  String get botPictureDraw => 'AI से एक बनाएँ';

  @override
  String get botPictureDrawHelp => 'Casama चुनने के लिए दो बनाता है';

  @override
  String get botPictureRecrop => 'फिर से क्रॉप करें';

  @override
  String get botPictureMascot => 'इसके बजाय मैस्कॉट उपयोग करें';

  @override
  String get botPictureRemove => 'तस्वीर हटाएँ';

  @override
  String get botPictureRecent => 'हाल की';

  @override
  String get botPictureUpdated => 'तस्वीर अपडेट की गई';

  @override
  String get botPictureRemoved => 'तस्वीर हटाई गई';

  @override
  String get botPictureFailed => 'तस्वीर सहेजी नहीं जा सकी';

  @override
  String botPictureDrop(String name) {
    return '$name की तस्वीर के रूप में उपयोग करने के लिए यहाँ छोड़ें';
  }

  @override
  String botPictureUseAs(String name) {
    return '$name की तस्वीर के रूप में उपयोग करें';
  }

  @override
  String get botPictureUseAsBot => 'बॉट की तस्वीर के रूप में उपयोग करें';

  @override
  String get botPictureWhichBot => 'किस बॉट को यह तस्वीर मिलेगी?';

  @override
  String botDrawTitle(String name) {
    return '$name के लिए एक तस्वीर';
  }

  @override
  String get botDrawIntro =>
      'एक लुक चुनें, चाहें तो कुछ शब्द जोड़ें, और Casama चुनने के लिए दो तस्वीरें बनाता है।';

  @override
  String get botDrawDescribe => 'इसका वर्णन करें (वैकल्पिक)';

  @override
  String get botDrawHint => 'पढ़ने का चश्मा पहने एक मिलनसार उल्लू';

  @override
  String get botDrawMake => '2 बनाएँ';

  @override
  String get botDrawMore => '2 और बनाएँ';

  @override
  String get botDrawPick => 'उपयोग करने के लिए किसी एक पर टैप करें';

  @override
  String get botDrawCost =>
      'Casama द्वारा बनाई गई किसी भी तस्वीर की तरह, हर तस्वीर इमेज क्रेडिट उपयोग करती है।';

  @override
  String get botDrawWorking => 'चित्र बनाया जा रहा है…';

  @override
  String get botDrawStyleCloud => 'Casama Cloud';

  @override
  String get botDrawStyleSoft3d => 'सॉफ़्ट 3D';

  @override
  String get botDrawStyleWatercolor => 'वॉटरकलर';

  @override
  String get botDrawStyleFlat => 'फ़्लैट आइकन';

  @override
  String get botDrawStylePixel => 'पिक्सेल आर्ट';

  @override
  String get botDrawStyleLine => 'लाइन आर्ट';

  @override
  String get botDrawStylePhoto => 'फ़ोटो';

  @override
  String get sharePictureStays =>
      'इसकी तस्वीर इस वर्कस्पेस में रहती है: कॉपी को उसका पुराना मैस्कॉट, या उसके शुरुआती अक्षर मिलते हैं।';

  @override
  String savedResetRefills(String amount) {
    return '$amount क्रेडिट रीफ़िल करता है';
  }

  @override
  String get savedResetClearsDaily => 'आज की सीमा साफ़ करता है';

  @override
  String get savedResetGivesHours => 'कंप्यूटर घंटे वापस देता है';

  @override
  String savedResetDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन शेष',
      one: '$count दिन शेष',
      zero: 'आज समाप्त होता है',
    );
    return '$_temp0';
  }

  @override
  String get modelsTitle => 'मॉडल';

  @override
  String get modelsRowHelp => 'Casama के मॉडल या आपकी अपनी कुंजियाँ';

  @override
  String get modelsIntro =>
      'चुनें कि Casama आपके बॉट चलाए या अपनी खुद की मॉडल कुंजियाँ जोड़ें। कुंजियाँ एन्क्रिप्टेड रूप में सहेजी जाती हैं और फिर कभी नहीं दिखाई जातीं।';

  @override
  String get whoRunsYourBots => 'आपके बॉट कौन चलाता है';

  @override
  String adminModelAccessPlan(String plan) {
    return '$plan plan (monthly, yearly and weekly)';
  }

  @override
  String get adminModelAccessFollowDefault => 'Follow default';

  @override
  String get whoRunsCasama => 'Casama';

  @override
  String get whoRunsCasamaHelp =>
      'आपके प्लान में शामिल; वर्कस्पेस क्रेडिट उपयोग करता है';

  @override
  String get whoRunsCasamaOffHelp => 'आपके मौजूदा प्लान पर रुका हुआ';

  @override
  String get whoRunsOwn => 'आपका अपना प्रदाता';

  @override
  String get whoRunsOwnHelp =>
      'सीधे आपके प्रदाता द्वारा बिल किया जाता है; कोई Casama क्रेडिट उपयोग नहीं होता';

  @override
  String get whoRunsCasamaShort => 'Casama के मॉडल, आपके प्लान में शामिल';

  @override
  String get whoRunsCasamaCost => 'क्रेडिट उपयोग करता है';

  @override
  String get whoRunsOwnShort =>
      'आपकी कुंजियाँ, आपके प्रदाता द्वारा बिल की जाती हैं';

  @override
  String get whoRunsOwnCost => 'कोई Casama क्रेडिट नहीं';

  @override
  String get whoRunsOwnNeedsKey =>
      'अपने खुद के प्रदाता का उपयोग करने के लिए, पहले नीचे “कुंजी जोड़ें” में उसकी चैट कुंजी जोड़ें।';

  @override
  String get whoRunsOwnNeedsModel =>
      'स्विच करने के लिए नीचे इस कुंजी हेतु कोई मॉडल चुनें।';

  @override
  String get whoRunsAdminOnly =>
      'केवल वर्कस्पेस एडमिन ही बदल सकते हैं कि आपके बॉट कौन चलाता है।';

  @override
  String get botModelSource => 'मॉडल स्रोत';

  @override
  String get botModelSourceWorkspace => 'वर्कस्पेस डिफ़ॉल्ट';

  @override
  String get botModelSourceCasama => 'Casama';

  @override
  String get botModelSourceOwn => 'आपकी अपनी कुंजियों में से एक';

  @override
  String get useCasamaFallback =>
      'यदि मेरा प्रदाता विफल हो जाए, तो Casama के मॉडल उपयोग करें';

  @override
  String get useCasamaFallbackHelp =>
      'जब आपकी कुंजी रेट सीमा या कोटा तक पहुँच जाए, तो आपके वर्कस्पेस क्रेडिट उपयोग करते हुए Casama के मॉडल का उपयोग करें।';

  @override
  String get keyCoversOpenRouter =>
      'चैट, इमेज, वीडियो, बोलकर सुनना, वॉइस संदेश और डिक्टेशन';

  @override
  String get keyCoversGoogle => 'चैट और लाइव कॉल';

  @override
  String get keyCoversOpenAi => 'चैट और मेमोरी खोज';

  @override
  String get keyCoversChat => 'चैट';

  @override
  String get ownProviderPrivacyNote =>
      'आपके अपने प्रदाता पर, आपके बॉट जो भेजते हैं उस पर उस प्रदाता की शर्तें लागू होती हैं। Casama की नो-ट्रेनिंग सेटिंग केवल Casama की कुंजी पर लागू होती है।';

  @override
  String get creditsOwnProviderNote =>
      'आपके अपने प्रदाता के मॉडल क्रेडिट उपयोग नहीं करते।';

  @override
  String get routineWaitingForModel => 'मॉडल की प्रतीक्षा में';

  @override
  String get ownProviderRequiredTitle =>
      'चैट जारी रखने के लिए कोई मॉडल कनेक्ट करें';

  @override
  String get ownProviderRequiredBody =>
      'Casama के मॉडल अभी इस प्लान पर उपलब्ध नहीं हैं। अपनी खुद की मॉडल कुंजी जोड़ें या अपना प्लान अपग्रेड करें।';

  @override
  String get modelNoToolsWarning =>
      'यह मॉडल टूल को सपोर्ट नहीं करता, इसलिए बॉट केवल टेक्स्ट में जवाब दे सकता है।';

  @override
  String get adminModelAccessTitle => 'Model access';

  @override
  String get adminModelAccessHelp =>
      'Allow workspaces to bring their own model keys, and turn Casama\'s models on or off per plan';

  @override
  String get adminOwnProviders => 'Allow own model providers on Cloud';

  @override
  String get adminCasamaModelsDefault => 'Casama\'s models (default)';

  @override
  String get adminCasamaModelsNote =>
      'Note shown when Casama\'s models are off';

  @override
  String get appBrowserTitle => 'इस फ़ोन पर ब्राउज़र';

  @override
  String get appBrowserTitleMac => 'इस Mac पर ब्राउज़र';

  @override
  String get appBrowserTitleLinux => 'इस कंप्यूटर पर ब्राउज़र';

  @override
  String get appBrowserTitleWindows => 'इस PC पर ब्राउज़र';

  @override
  String get appBrowserHelp =>
      'Casama के अंदर एक छोटा ब्राउज़र जिसे आपके द्वारा अनुमत बॉट आपकी निगरानी में उपयोग कर सकते हैं, केवल तब जब उनकी चैट इस फ़ोन पर खुली हो। आपके साइन-इन इसी फ़ोन पर रहते हैं।';

  @override
  String get appBrowserHelpMac =>
      'Casama के अंदर एक छोटा ब्राउज़र जिसे आपके द्वारा अनुमत बॉट आपकी निगरानी में उपयोग कर सकते हैं, जब तक इस Mac पर Casama खुला हो। आपके साइन-इन इसी Mac पर रहते हैं।';

  @override
  String get appBrowserHelpLinux =>
      'Casama के अंदर एक छोटा ब्राउज़र जिसे आपके द्वारा अनुमत बॉट आपकी निगरानी में उपयोग कर सकते हैं, जब तक इस कंप्यूटर पर Casama खुला हो। आपके साइन-इन इसी कंप्यूटर पर रहते हैं।';

  @override
  String get appBrowserHelpWindows =>
      'Casama के अंदर एक छोटा ब्राउज़र जिसे आपके द्वारा अनुमत बॉट आपकी निगरानी में उपयोग कर सकते हैं, जब तक इस PC पर Casama खुला हो। आपके साइन-इन इसी PC पर रहते हैं।';

  @override
  String get appBrowserSwitchHelp =>
      'आपके द्वारा अनुमत बॉट यहाँ पेज खोल सकते हैं जब तक इस फ़ोन पर उनकी चैट खुली हो।';

  @override
  String get appBrowserSwitchHelpMac =>
      'आपके द्वारा अनुमत बॉट यहाँ पेज खोल सकते हैं जब तक इस Mac पर Casama खुला हो।';

  @override
  String get appBrowserSwitchHelpLinux =>
      'आपके द्वारा अनुमत बॉट यहाँ पेज खोल सकते हैं जब तक इस कंप्यूटर पर Casama खुला हो।';

  @override
  String get appBrowserSwitchHelpWindows =>
      'आपके द्वारा अनुमत बॉट यहाँ पेज खोल सकते हैं जब तक इस PC पर Casama खुला हो।';

  @override
  String get appBrowserOn => 'चालू';

  @override
  String get appBrowserOff => 'बंद';

  @override
  String appBrowserSwitchedOff(String reason) {
    return 'बंद किया गया: $reason';
  }

  @override
  String get appBrowserReasonOff => 'अभी उपलब्ध नहीं है।';

  @override
  String get appBrowserReasonNotTester => 'अभी केवल टेस्टर्स के लिए।';

  @override
  String get appBrowserReasonSystemOff => 'अभी इस डिवाइस पर उपलब्ध नहीं है।';

  @override
  String get appBrowserReasonWorkspaceOff =>
      'किसी एडमिन ने इसे इस वर्कस्पेस के लिए बंद कर दिया है।';

  @override
  String get appBrowserReasonUnavailable =>
      'इस सर्वर में डिवाइस कनेक्शन नहीं हैं।';

  @override
  String get appBrowserReasonUnsupported =>
      'इस डिवाइस का ब्राउज़र इसे नहीं चला सकता।';

  @override
  String get appBrowserReasonNeedsMacos14 =>
      'macOS 14 या उससे नया वर्ज़न ज़रूरी है।';

  @override
  String appBrowserReasonNeedsWebkitgtk(String command) {
    return 'यहाँ ब्राउज़र उपयोग करने के लिए WebKitGTK इंस्टॉल करें: $command';
  }

  @override
  String get appBrowserReasonNeedsWebview2 =>
      'यहाँ ब्राउज़र उपयोग करने के लिए Microsoft Edge WebView2 इंस्टॉल या अपडेट करें।';

  @override
  String get appBrowserGetWebview2 => 'WebView2 पाएँ';

  @override
  String get appBrowserReasonNoToken =>
      'पिछले इंस्टॉल पर पेयर किया गया था। इस डिवाइस को पेयर करने के लिए इसे फिर से चालू करें।';

  @override
  String get appBrowserAllBots => 'आपके सभी बॉट';

  @override
  String get appBrowserAllBotsHelp =>
      'आपके चैट वाले सभी बॉट इस ब्राउज़र का उपयोग कर सकते हैं। अलग-अलग बॉट चुनने के लिए बंद करें।';

  @override
  String get appBrowserModeHeader => 'जब किसी बॉट को ब्राउज़र की ज़रूरत हो';

  @override
  String get appBrowserModeAlways => 'हमेशा यह डिवाइस';

  @override
  String get appBrowserModeAlwaysHelp =>
      'जब तक आपकी चैट खुली है, बॉट हर पेज यहाँ खोलते हैं। उनके कंप्यूटर का उपयोग केवल तब होता है जब आप इसके लिए कहें।';

  @override
  String get appBrowserOpenTooltip => 'ब्राउज़र खोलें';

  @override
  String get appBrowserBotsBrowseHere => 'बॉट यहाँ ब्राउज़ करते हैं';

  @override
  String get appBrowserBotsBrowseHereHelp =>
      'आपकी चैट का हर पेज आपकी निगरानी में इस ब्राउज़र में खुलता है';

  @override
  String get appBrowserModeAsk => 'मददगार होने पर पूछें';

  @override
  String get appBrowserModeAskHelp =>
      'जब किसी साइट को आपके साइन-इन की ज़रूरत हो या वह बॉट के कंप्यूटर को ब्लॉक करे, तो विकल्प दिखाएँ।';

  @override
  String get appBrowserModeComputer => 'हमेशा बॉट का कंप्यूटर';

  @override
  String get appBrowserModeComputerHelp =>
      'जब तक आप चैट में न कहें, तब तक इस डिवाइस का ब्राउज़र कभी न सुझाएँ।';

  @override
  String get appBrowserModeDevice => 'इस डिवाइस को प्राथमिकता दें';

  @override
  String get appBrowserModeDeviceHelp =>
      'बिना पूछे साइन-इन और ब्लॉक की गई साइटों के लिए इस डिवाइस का ब्राउज़र उपयोग करें।';

  @override
  String get appBrowserNeverAsk => 'बॉट का कंप्यूटर (न पूछें)';

  @override
  String get appBrowserDeviceMac => 'Mac';

  @override
  String get appBrowserDeviceLinux => 'Linux कंप्यूटर';

  @override
  String get appBrowserDeviceWindows => 'Windows PC';

  @override
  String get adminAppBrowserMacos => 'Mac (macOS 14+)';

  @override
  String get adminAppBrowserLinux => 'Linux (WebKitGTK 4.1+)';

  @override
  String get adminAppBrowserWindows => 'Windows (WebView2 120+)';

  @override
  String get browserWaiting =>
      'आपका इंतज़ार है। अपने ब्राउज़र में आगे बढ़ने के लिए यह चैट खुली रखें।';

  @override
  String browserWaitingSite(String site) {
    return 'आपका इंतज़ार है। अपने ब्राउज़र में $site पर आगे बढ़ने के लिए यह चैट खुली रखें।';
  }

  @override
  String get browserWaitEnded => 'आपके ब्राउज़र का इंतज़ार करना बंद किया गया।';

  @override
  String get browserHandBackWaiting =>
      'ब्राउज़र में आपकी बारी है। पेज पर चरण पूरा करें, फिर “कंट्रोल वापस दें” पर टैप करें।';

  @override
  String browserHandBackWaitingSite(String site) {
    return '$site पर आपकी बारी है। पेज पर चरण पूरा करें, फिर “कंट्रोल वापस दें” पर टैप करें।';
  }

  @override
  String get browserHandBackEnded =>
      'आपके द्वारा ब्राउज़र का कंट्रोल वापस देने का इंतज़ार करना बंद किया गया।';

  @override
  String get browserChoiceCardLabel => 'ब्राउज़र विकल्प';

  @override
  String browserChoiceTitle(String bot, String site) {
    return '$bot को $site कहाँ खोलना चाहिए?';
  }

  @override
  String get browserChoiceSubtitleSignIn =>
      'इस साइट को आपके साइन-इन की ज़रूरत है।';

  @override
  String browserChoiceSubtitleBlocked(String bot) {
    return 'इस साइट ने $bot के कंप्यूटर को बाहर रखा।';
  }

  @override
  String get browserChoiceOnPhone => 'इस फ़ोन पर';

  @override
  String get browserChoiceOnMac => 'इस Mac पर';

  @override
  String get browserChoiceOnLinux => 'इस कंप्यूटर पर';

  @override
  String get browserChoiceOnWindows => 'इस PC पर';

  @override
  String get browserChoiceOnDeviceHelp =>
      'आप निगरानी रखें, और खुद साइन इन करें। यह जो पढ़ता है वह AI के पास जाता है।';

  @override
  String get browserChoiceInChrome => 'आपके Chrome में';

  @override
  String get browserChoiceInChromeHelp => 'आपकी साइटों में पहले से साइन इन।';

  @override
  String browserChoiceOnComputer(String bot) {
    return '$bot के कंप्यूटर पर';
  }

  @override
  String get browserChoiceOnComputerHelp => 'आपके जाने के बाद भी चलता रहता है।';

  @override
  String browserChoiceRemember(String site) {
    return '$site के लिए याद रखें';
  }

  @override
  String browserChoicePickedPhone(String site) {
    return 'इस फ़ोन पर $site खोला गया';
  }

  @override
  String browserChoicePickedMac(String site) {
    return 'इस Mac पर $site खोला गया';
  }

  @override
  String browserChoicePickedLinux(String site) {
    return 'इस कंप्यूटर पर $site खोला गया';
  }

  @override
  String browserChoicePickedWindows(String site) {
    return 'इस PC पर $site खोला गया';
  }

  @override
  String browserChoicePickedChrome(String site) {
    return 'आपके Chrome में $site खोला गया';
  }

  @override
  String browserChoicePickedComputer(String site, String bot) {
    return '$bot के कंप्यूटर पर $site खोला गया';
  }

  @override
  String browserChoiceExpired(String bot) {
    return 'समय पर जवाब नहीं मिला; $bot के कंप्यूटर पर ही रहा';
  }

  @override
  String get appBrowserConsentTitle =>
      'बॉट को Casama में ब्राउज़र उपयोग करने दें?';

  @override
  String get appBrowserConsentPages =>
      'बॉट यहाँ जो पेज पढ़ता है, वे Casama और बॉट के AI मॉडल को भेजे जाते हैं, ठीक वैसे ही जैसे उसके अपने कंप्यूटर पर पढ़े गए पेज भेजे जाते हैं।';

  @override
  String get appBrowserConsentSignIns =>
      'आपके साइन-इन इसी डिवाइस पर रहते हैं। बॉट कभी पासवर्ड, कार्ड नंबर या कोड नहीं देखते; उन्हें आपको खुद टाइप करना होता है।';

  @override
  String get appBrowserConsentWatch =>
      'यह केवल तभी काम करता है जब आपने यहाँ बॉट की चैट खोल रखी हो। कभी भी देखें, कंट्रोल लें या इसे रोकें।';

  @override
  String get appBrowserConsentYours =>
      'जो आप खुद ब्राउज़ करें वह कहीं नहीं भेजा जाता।';

  @override
  String get appBrowserBots => 'वे बॉट जो इसे उपयोग कर सकते हैं';

  @override
  String get appBrowserBotsHelp =>
      'केवल यहाँ चालू किए गए बॉट ही इस डिवाइस पर ब्राउज़र का उपयोग कर सकते हैं।';

  @override
  String get appBrowserNoBots => 'अभी कोई बॉट नहीं।';

  @override
  String get appBrowserSites => 'साइटें';

  @override
  String get appBrowserSitesHelp =>
      'वे साइटें जिनके लिए आपने हमेशा या कभी नहीं चुना। अगली बार फिर पूछने के लिए किसी एक को हटाएँ।';

  @override
  String get appBrowserNoSites =>
      'अभी कोई साइट नहीं। कोई बॉट पहली बार किसी साइट को खोलते समय पूछता है।';

  @override
  String appBrowserRemoveSite(String site) {
    return '$site हटाएँ';
  }

  @override
  String get appBrowserKinds => 'वे साइटें जो बंद रहती हैं';

  @override
  String get appBrowserKindsHelp =>
      'इस प्रकार की साइटें तब तक बंद रहती हैं जब तक आप इन्हें चालू न करें। चालू होने पर भी, बॉट हर बार पूछता है।';

  @override
  String get appBrowserKindBanking => 'बैंकिंग और भुगतान';

  @override
  String get appBrowserKindHealth => 'स्वास्थ्य';

  @override
  String get appBrowserKindPasswords => 'पासवर्ड मैनेजर';

  @override
  String get appBrowserKindGovernment => 'सरकारी पहचान पत्र';

  @override
  String get appBrowserSignIn => 'किसी साइट में साइन इन करें';

  @override
  String get appBrowserSignInHelp =>
      'कोई साइट खोलें, खुद साइन इन करें, फिर अपने बॉट को उसका उपयोग करने दें। वहाँ आप जो भी करें वह कहीं नहीं भेजा जाता।';

  @override
  String get appBrowserClearData => 'ब्राउज़िंग डेटा साफ़ करें';

  @override
  String get appBrowserClearDataHelp =>
      'इस ब्राउज़र को हर साइट से साइन आउट करता है और साइटों द्वारा सहेजा गया डेटा साफ़ करता है।';

  @override
  String get appBrowserClearDataConfirm =>
      'इस ब्राउज़र के साइन-इन और साइट डेटा साफ़ करें?';

  @override
  String get appBrowserClearDataDone => 'ब्राउज़िंग डेटा साफ़ किया गया';

  @override
  String get appBrowserUnpair => 'इस डिवाइस को अनपेयर करें';

  @override
  String get appBrowserUnpairConfirm =>
      'इस डिवाइस का ब्राउज़र अनपेयर करें? जब तक आप इसे फिर से चालू न करें, बॉट इसका उपयोग नहीं कर सकते।';

  @override
  String appBrowserWorking(String bot) {
    return '$bot काम कर रहा है';
  }

  @override
  String get appBrowserTakeOver => 'कंट्रोल लें';

  @override
  String get appBrowserHandBack => 'कंट्रोल वापस दें';

  @override
  String get appBrowserYourTurn => 'आपकी बारी';

  @override
  String appBrowserPaused(String bot) {
    return 'जब तक आप पेज उपयोग करें, $bot रुका है';
  }

  @override
  String get appBrowserAway => 'रुका हुआ: चैट खुली नहीं है';

  @override
  String appBrowserDone(String bot) {
    return '$bot का काम पूरा हुआ';
  }

  @override
  String appBrowserDoneFailed(String bot) {
    return 'पूरा होने से पहले $bot रुक गया';
  }

  @override
  String get appBrowserDoneHint =>
      'जवाब आपकी चैट में है। अगर आसपास देखना चाहें, तो यह पेज खुला रहता है।';

  @override
  String get appBrowserBackToChat => 'चैट पर वापस जाएँ';

  @override
  String get appBrowserStayHere => 'यहीं रहें';

  @override
  String get appBrowserAddress => 'साइट का पता';

  @override
  String get appBrowserBack => 'पीछे';

  @override
  String get appBrowserForward => 'आगे';

  @override
  String get appBrowserReload => 'रीलोड करें';

  @override
  String get appBrowserAllowSite => 'मेरे बॉट को यह साइट उपयोग करने दें';

  @override
  String appBrowserSiteAdded(String site) {
    return '$site जोड़ा गया। आपके बॉट इसे यहाँ उपयोग कर सकते हैं।';
  }

  @override
  String get appBrowserAddressRefused => 'यह पता यहाँ नहीं खोला जा सकता।';

  @override
  String get appBrowserSecure => 'सुरक्षित कनेक्शन';

  @override
  String get appBrowserNotSecure => 'सुरक्षित नहीं';

  @override
  String get appBrowserCardLabel => 'इन-ऐप ब्राउज़र';

  @override
  String appBrowserSiteAskTitle(String bot, String site) {
    return '$bot $site खोलना चाहता है';
  }

  @override
  String get appBrowserSiteAskHelp =>
      'इस डिवाइस पर Casama में, आपके साइन-इन के साथ। हमेशा चुनने से वह अब से यह साइट खोल सकता है।';

  @override
  String get appBrowserSiteAskHelpMac =>
      'इस Mac पर, आपके साइन-इन के साथ। हमेशा चुनने से वह अब से यह साइट खोल सकता है।';

  @override
  String get appBrowserSiteAskHelpLinux =>
      'इस कंप्यूटर पर, आपके साइन-इन के साथ। हमेशा चुनने से वह अब से यह साइट खोल सकता है।';

  @override
  String get appBrowserSiteAskHelpWindows =>
      'इस PC पर, आपके साइन-इन के साथ। हमेशा चुनने से वह अब से यह साइट खोल सकता है।';

  @override
  String appBrowserSiteKindAsks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'banking': 'बैंकिंग और भुगतान साइटें हर बार पूछती हैं।',
      'health': 'स्वास्थ्य साइटें हर बार पूछती हैं।',
      'passwords': 'पासवर्ड मैनेजर साइटें हर बार पूछती हैं।',
      'government': 'सरकारी पहचान पत्र साइटें हर बार पूछती हैं।',
      'other': 'ये साइटें हर बार पूछती हैं।',
    });
    return '$_temp0';
  }

  @override
  String get appBrowserOnce => 'एक बार';

  @override
  String get appBrowserAlways => 'हमेशा';

  @override
  String get appBrowserNever => 'कभी नहीं';

  @override
  String appBrowserStepAskTitle(String bot) {
    return '$bot को यह करने की अनुमति दें?';
  }

  @override
  String get appBrowserStepAskHelp =>
      'इस डिवाइस पर Casama में, आपके साइन-इन के साथ।';

  @override
  String get appBrowserStepAskHelpMac => 'इस Mac पर, आपके साइन-इन के साथ।';

  @override
  String get appBrowserStepAskHelpLinux =>
      'इस कंप्यूटर पर, आपके साइन-इन के साथ।';

  @override
  String get appBrowserStepAskHelpWindows => 'इस PC पर, आपके साइन-इन के साथ।';

  @override
  String appBrowserStepClick(String name) {
    return '“$name” पर टैप करें';
  }

  @override
  String appBrowserStepType(String name) {
    return '“$name” में टाइप करें';
  }

  @override
  String appBrowserStepPress(String name) {
    return '“$name” में कुंजी दबाएँ';
  }

  @override
  String appBrowserStepUpload(String name) {
    return '“$name” पर फ़ाइल अपलोड करें';
  }

  @override
  String appBrowserStepOn(String step, String name) {
    return '$step: “$name”';
  }

  @override
  String get appBrowserDontAllow => 'अनुमति न दें';

  @override
  String get appBrowserDeviceIos => 'iPhone';

  @override
  String get appBrowserDeviceAndroid => 'Android फ़ोन';

  @override
  String get toolOnThisPhone => 'इस डिवाइस पर';

  @override
  String get appBrowserWorkspaceSwitch => 'सदस्यों के इन-ऐप ब्राउज़र में बॉट';

  @override
  String get appBrowserWorkspaceSwitchHelp =>
      'सदस्य अपनी निगरानी में अपने फ़ोन या कंप्यूटर पर Casama के अंदर बॉट को ब्राउज़र उपयोग करने दे सकते हैं।';

  @override
  String appBrowserAwaySummary(String bot, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps चरण',
      one: '$steps चरण',
      zero: '0 चरण',
    );
    return 'आपके दूर रहते हुए $bot काम करता रहा · $_temp0';
  }

  @override
  String appBrowserKeepOpen(String bot) {
    return 'Keep Casama open while $bot browses';
  }

  @override
  String appBrowserKeepGoingHint(String bot) {
    return 'You can leave Casama — $bot keeps going';
  }

  @override
  String appBrowserKeepGoingHintNoNotif(String bot) {
    return 'You can leave Casama — $bot keeps going (notifications off)';
  }

  @override
  String appBrowserDoneBar(String host) {
    return 'Finished on $host';
  }

  @override
  String get appBrowserOpenAction => 'Open';

  @override
  String appBrowserNeedsYouTitle(String bot) {
    return '$bot को आपकी ज़रूरत है';
  }

  @override
  String get appBrowserNeedsYouBody => 'जारी रखने के लिए Casama खोलें।';

  @override
  String appBrowserStillUsingTitle(String bot) {
    return '$bot अभी भी आपका ब्राउज़र उपयोग कर रहा है';
  }

  @override
  String get appBrowserStillUsingBody => 'वापस आएँ ताकि वह पूरा कर सके।';

  @override
  String appBrowserFinishedTitle(String bot) {
    return '$bot का काम पूरा हुआ';
  }

  @override
  String appBrowserFinishedOnSiteTitle(String bot, String site) {
    return '$site पर $bot का काम पूरा हुआ';
  }

  @override
  String get appBrowserFinishedBody => 'देखने के लिए टैप करें।';

  @override
  String get appBrowserKeepGoing => 'जब मैं ऐप से बाहर जाऊँ तब भी जारी रखें';

  @override
  String get appBrowserKeepGoingHelp =>
      'शांत सूचना के साथ पृष्ठभूमि में ब्राउज़र के काम पूरे करें (10 मिनट तक, बैटरी कम होने पर रुकता है)।';

  @override
  String get adminAppBrowser => 'In-App Browser';

  @override
  String get adminAppBrowserHelp =>
      'Who can use the browser inside the Casama app, for which reasons and on which systems';

  @override
  String get adminAppBrowserStage => 'Stage';

  @override
  String get adminAppBrowserStageOff => 'Off';

  @override
  String get adminAppBrowserStageTesters => 'Testers';

  @override
  String get adminAppBrowserStageOn => 'On';

  @override
  String get adminAppBrowserTesters => 'Testers';

  @override
  String get adminAppBrowserTestersHelp => 'User ids, one per line';

  @override
  String get adminAppBrowserReasons => 'Reasons';

  @override
  String get adminAppBrowserReasonAsked => 'When the Person Asks';

  @override
  String get adminAppBrowserReasonBlocked => 'When a Site Blocks the Computer';

  @override
  String get adminAppBrowserReasonSignedIn => 'Sites Signed In on the Device';

  @override
  String get adminAppBrowserSystems => 'Systems';

  @override
  String get adminAppBrowserIos => 'iPhone and iPad';

  @override
  String get adminAppBrowserAndroid => 'Android';

  @override
  String adminAppBrowserNumbers(int days) {
    return 'Last $days Days';
  }

  @override
  String get adminAppBrowserBlockedRuns => 'Computer runs that hit a block';

  @override
  String get adminAppBrowserBlockedPeople => 'People who hit a block';

  @override
  String get adminAppBrowserWatchedRuns => 'Watched browser runs';

  @override
  String get adminAppBrowserPhoneRuns => 'Runs in the app';

  @override
  String get adminAppBrowserPhonePeople => 'People using it';

  @override
  String get adminAppBrowserPhonesPaired => 'Devices paired';

  @override
  String get adminAppBrowserPhonesWithSites => 'Devices with sites';

  @override
  String get adminAppBrowserRefusedSteps => 'Steps refused';

  @override
  String get adminCosts => 'Costs';

  @override
  String get vendorRenewalUsd => 'नवीनीकरण की लागत (USD)';

  @override
  String get vendorRenewalMonths => 'नवीनीकरण कितने महीने कवर करता है';

  @override
  String get vendorSeeSpend => 'खर्च देखें';

  @override
  String get costSpent => 'खर्च';

  @override
  String get costCharged => 'लिया गया शुल्क';

  @override
  String get costMargin => 'मार्जिन';

  @override
  String get costMarginNone => 'कोई शुल्क नहीं लिया गया';

  @override
  String get costNotRecorded => 'दर्ज नहीं';

  @override
  String get costNotRecordedHint =>
      'दिखाता है कि इसका क्या मतलब है और यह किन सेवाओं के बारे में है';

  @override
  String get costNotRecordedHelp =>
      'कुछ सेवाएँ अपना खुद का कुल योग बताती हैं। जब उनका योग इस सर्वर के रिकॉर्ड से अधिक होता है, तो अंतर यहाँ दिखता है। यह वास्तविक खर्च है जो अभी किसी सुविधा, कुंजी या वर्कस्पेस से जुड़ा नहीं है।';

  @override
  String get costNotRecordedWhy => 'सेवाएँ इससे अधिक क्या रिपोर्ट करती हैं';

  @override
  String get costNotRecordedNone => 'सेवाओं की रिपोर्ट से मेल खाता है';

  @override
  String get costNotRecordedAllMatch =>
      'कुल योग रिपोर्ट करने वाली हर सेवा इस सर्वर के रिकॉर्ड से मेल खाती है।';

  @override
  String get costNotRecordedNoList =>
      'सेवाओं की सूची अभी उपलब्ध नहीं है। एक पल में फिर से कोशिश करें।';

  @override
  String get costNoVendorFigures => 'किसी सेवा ने कुल योग रिपोर्ट नहीं किया';

  @override
  String get costNoVendorFiguresHelp =>
      'इस अवधि के लिए किसी भी सेवा ने अपना खुद का कुल योग रिपोर्ट नहीं किया, इसलिए तुलना के लिए कुछ नहीं है।';

  @override
  String costNoFigureFrom(String names) {
    return 'इनसे कोई कुल योग नहीं मिला: $names';
  }

  @override
  String costServicesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेवाएँ',
      one: '$count सेवा',
      zero: '0 सेवाएँ',
    );
    return '$_temp0';
  }

  @override
  String costTheySayWeRecorded(String theirs, String ours) {
    return 'उनका कहना $theirs · हमने दर्ज किया $ours';
  }

  @override
  String costReported(String theirs, String ours, String gap) {
    return 'उनका कहना $theirs · हमने दर्ज किया $ours · $gap दर्ज नहीं';
  }

  @override
  String costReportedMatch(String theirs, String ours) {
    return 'उनका कहना $theirs · हमने दर्ज किया $ours · कुछ भी कम नहीं';
  }

  @override
  String get costNoVendorFigure =>
      'इस सेवा ने इस अवधि के लिए अपना कोई कुल योग नहीं दिया।';

  @override
  String get costNoVendorFigureKind =>
      'यह सेवा अपना खुद का कुल योग रिपोर्ट नहीं करती।';

  @override
  String costUpdated(String when) {
    return '$when अपडेट किया गया';
  }

  @override
  String costVsBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन पहले की तुलना में',
      one: '$days दिन पहले की तुलना में',
      zero: '0 दिन पहले की तुलना में',
    );
    return '$_temp0';
  }

  @override
  String get costChangeUnknown => 'तुलना के लिए कोई पिछली अवधि नहीं';

  @override
  String get costChangeNew => 'नया';

  @override
  String get costChangeNewSpoken => 'इस अवधि में नया';

  @override
  String get costChangeFlat => 'कोई बदलाव नहीं';

  @override
  String costChangeUp(String amount) {
    return '$amount बढ़ा';
  }

  @override
  String costChangeDown(String amount) {
    return '$amount घटा';
  }

  @override
  String costPoints(String count) {
    return '$count अंक';
  }

  @override
  String get costOther => 'अन्य';

  @override
  String get costNotLabelled => 'लेबल नहीं';

  @override
  String get costNotLabelledHelp =>
      'ये लागतें इस समूहीकरण के लिए बिना किसी लेबल के दर्ज की गईं, इसलिए इन्हें और विभाजित नहीं किया जा सकता। ये फिर भी कुल का हिस्सा हैं।';

  @override
  String get costGroupService => 'सेवा';

  @override
  String get costGroupKey => 'कुंजी';

  @override
  String get costGroupApp => 'ऐप्स और MCP';

  @override
  String get costGroupFeature => 'सुविधा';

  @override
  String get costGroupModel => 'मॉडल';

  @override
  String get costGroupWorkspace => 'वर्कस्पेस';

  @override
  String get costGroupBy => 'इसके अनुसार समूह बनाएँ';

  @override
  String get costFilters => 'फ़िल्टर';

  @override
  String get costNoFilters =>
      'कोई नहीं। दृश्य को सीमित करने के लिए कोई पंक्ति खोलें और “तालिका में दिखाएँ” चुनें।';

  @override
  String costFilterChip(String group, String value) {
    return '$group: $value';
  }

  @override
  String costRemoveFilter(String name) {
    return 'फ़िल्टर $name हटाएँ';
  }

  @override
  String get costIncludeFixed => 'निश्चित बिल शामिल करें';

  @override
  String get costIncludeFixedHelp =>
      'सदस्यताओं और नवीनीकरण को खर्च में जोड़ता है, जो उनके कवर किए गए दिनों में बराबर बाँटा जाता है।';

  @override
  String get costOptions => 'अवधि और फ़िल्टर';

  @override
  String get costPeriod => 'अवधि';

  @override
  String costPeriodDays(int days) {
    return '$days दिन';
  }

  @override
  String get costPeriodCustom => 'कस्टम';

  @override
  String costLastDays(int days) {
    return 'पिछले $days दिन';
  }

  @override
  String get costChangeDates => 'तारीख़ें बदलें';

  @override
  String get costDone => 'हो गया';

  @override
  String get costDaysUtc => 'दिन UTC में हैं।';

  @override
  String get costDailySpend => 'दैनिक खर्च';

  @override
  String costStackedBy(String group) {
    return '$group के अनुसार स्टैक किया गया: सबसे बड़े हिस्से, फिर अन्य।';
  }

  @override
  String costChartSemantics(
    int days,
    String total,
    String peakDay,
    String peakAmount,
  ) {
    return 'दैनिक खर्च चार्ट, $days दिन, कुल $total। सबसे अधिक खर्च $peakDay को $peakAmount रहा।';
  }

  @override
  String costChartSemanticsEmpty(int days) {
    return 'दैनिक खर्च चार्ट, $days दिन, कुछ खर्च नहीं हुआ।';
  }

  @override
  String get costSourceMetered => 'मापित';

  @override
  String get costSourceCounted => 'गिनती से';

  @override
  String get costSourceFixed => 'निश्चित';

  @override
  String get costSourceEstimated => 'अनुमानित';

  @override
  String get costSourceMeteredHelp => 'प्रत्येक कॉल के लिए दर्ज वास्तविक लागत।';

  @override
  String get costSourceCountedHelp =>
      'इस सर्वर की अपनी गिनती और प्रति इकाई मूल्य का गुणनफल।';

  @override
  String get costSourceFixedHelp =>
      'एक बिल जिसे उसके कवर किए गए दिनों में समान रूप से बाँटा गया है।';

  @override
  String get costSourceEstimatedHelp =>
      'टेक्स्ट की लंबाई से निकाला गया। वास्तविक लागत कम से कम इतनी है।';

  @override
  String get costEstimated => 'अनुमानित';

  @override
  String get costColShare => 'हिस्सा';

  @override
  String get costColChange => 'बदलाव';

  @override
  String get costColCalls => 'कॉल';

  @override
  String get costColSource => 'स्रोत';

  @override
  String get costColFailed => 'विफल';

  @override
  String get costColFees => 'विक्रेता शुल्क';

  @override
  String get costColTokens => 'टोकन लागत';

  @override
  String get costTokenCost => 'टोकन लागत';

  @override
  String get costFailureRate => 'विफलता दर';

  @override
  String costSortBy(String column) {
    return '$column के अनुसार क्रमबद्ध करें';
  }

  @override
  String costSortedAscending(String column) {
    return '$column, कम से अधिक के क्रम में';
  }

  @override
  String costSortedDescending(String column) {
    return '$column, अधिक से कम के क्रम में';
  }

  @override
  String get costOpenRowHint => 'विवरण खोलता है';

  @override
  String costSpokenSpent(String amount) {
    return 'खर्च $amount';
  }

  @override
  String costSpokenFees(String amount) {
    return 'विक्रेता शुल्क $amount';
  }

  @override
  String costSpokenShare(String share) {
    return 'कुल का $share';
  }

  @override
  String costSpokenCalls(String count) {
    return '$count कॉल';
  }

  @override
  String costSpokenFailed(String rate) {
    return '$rate विफल';
  }

  @override
  String costSpokenTokens(String amount) {
    return 'अनुमानित टोकन लागत $amount';
  }

  @override
  String costSpokenCharged(String amount) {
    return 'शुल्क $amount';
  }

  @override
  String costCallsCount(String count) {
    return '$count कॉल';
  }

  @override
  String costFailedShare(String rate) {
    return '$rate विफल';
  }

  @override
  String costTokensEstimated(String amount) {
    return '$amount टोकन, अनुमानित';
  }

  @override
  String get costOpenBilling => 'बिलिंग पेज खोलें';

  @override
  String get costByDay => 'दिन के अनुसार';

  @override
  String get costSplitBy => 'इसके अनुसार बाँटें';

  @override
  String get costShowInTable => 'तालिका में दिखाएँ';

  @override
  String costShowInTableHelp(String name, String group) {
    return 'तालिका को $name तक सीमित करता है और $group के अनुसार समूह बनाता है।';
  }

  @override
  String get costNothingRecorded => 'इस अवधि में यहाँ कुछ दर्ज नहीं है।';

  @override
  String costLastUsed(String when) {
    return 'पिछला उपयोग $when';
  }

  @override
  String costMoreRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और। इन्हें टेबल में दिखाएँ।',
      one: '$count और। इसे टेबल में दिखाएँ।',
      zero: 'कोई और नहीं।',
    );
    return '$_temp0';
  }

  @override
  String get costKeyPurpose => 'किस काम के लिए';

  @override
  String get costKeyService => 'सेवा';

  @override
  String get costKeySetting => 'सेटिंग';

  @override
  String get costKeySetIn => 'कहाँ सेट है';

  @override
  String get costKeyVault => 'वॉल्ट आइटम';

  @override
  String get costKeyStatus => 'स्थिति';

  @override
  String get costKeyConfigured => 'सेट है';

  @override
  String get costKeyNotConfigured => 'सेट नहीं';

  @override
  String get costKeyLastUsed => 'पिछला उपयोग';

  @override
  String get costKeyNotUsed => 'इस अवधि में नहीं';

  @override
  String get costKeyCap => 'खर्च सीमा';

  @override
  String costKeyCapLeft(String left, String cap) {
    return '$cap में से $left शेष';
  }

  @override
  String costKeyCapUsed(String share) {
    return 'सीमा का $share उपयोग';
  }

  @override
  String get costKeyNoCap => 'कोई नहीं';

  @override
  String costEmptyDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'इन $days दिनों में कुछ खर्च नहीं हुआ',
      one: '$days दिन में कुछ खर्च नहीं हुआ',
      zero: '0 दिनों में कुछ खर्च नहीं हुआ',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyRange => 'इन दिनों में कुछ खर्च नहीं हुआ';

  @override
  String get costEmptyFiltered =>
      'इन फ़िल्टर से मेल खाने वाला कुछ खर्च नहीं हुआ';

  @override
  String get costEmptyGroup =>
      'इस समूहीकरण के लिए सूचीबद्ध करने को कुछ नहीं है';

  @override
  String get costAppsNote =>
      'ऐप्स और MCP सर्वर: खर्च वह है जिसका बिल विक्रेता ने दिया। टोकन लागत इस बात का अनुमान है कि उनके नतीजों की लागत मॉडल टोकन में क्या आई, और यह पहले से ही मॉडल खर्च का हिस्सा है।';

  @override
  String costFixedLeftOut(String amount) {
    return 'इस अवधि के लिए निश्चित बिलों में से $amount छोड़ा गया है। इसे जोड़ने के लिए “निश्चित बिल शामिल करें” चालू करें।';
  }

  @override
  String costOwnKeys(String amount) {
    return 'वर्कस्पेस ने अपनी खुद की कुंजियों पर $amount का भुगतान किया। वह इस सर्वर का पैसा नहीं है, इसलिए उसे छोड़ दिया गया है।';
  }

  @override
  String get costOlderServerTitle => 'इस सर्वर को अपडेट की ज़रूरत है';

  @override
  String get costOlderServer =>
      'सेवा, कुंजी और ऐप के अनुसार लागतें नए सर्वर वर्ज़न के साथ आती हैं। सर्वर अपडेट करें, फिर फिर से जाँचें।';

  @override
  String get costCheckAgain => 'फिर से जाँचें';

  @override
  String get costSpendCardTitle => 'खर्च, पिछले 30 दिन';

  @override
  String get costSpendCardOpen => 'लागतें';

  @override
  String get costSpendCardHint => 'लागतें टैब खोलता है';

  @override
  String costSpendCardSemantics(String spent, String charged, String margin) {
    return 'पिछले 30 दिनों का खर्च: $spent खर्च, $charged शुल्क, $margin मार्जिन';
  }

  @override
  String get costSort => 'इसके अनुसार क्रमबद्ध करें';

  @override
  String get costSortName => 'नाम';

  @override
  String get costByWorkspace => 'वर्कस्पेस के अनुसार';

  @override
  String get costTopTools => 'शीर्ष टूल';

  @override
  String get costToolList => 'मॉडल को भेजी गई टूल सूची';

  @override
  String costMoreTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'और $count टूल।',
      one: 'और $count टूल।',
      zero: 'और 0 टूल।',
    );
    return '$_temp0';
  }

  @override
  String get telegramUseCasama => 'Casama का Telegram बॉट उपयोग करें';

  @override
  String telegramUseCasamaHelp(String bot) {
    return 'Telegram में $bot से बात करें। एक टैप, कुछ भी सेटअप नहीं करना।';
  }

  @override
  String get telegramOtherWorkspace =>
      'आपका Telegram किसी दूसरे वर्कस्पेस में कनेक्ट है। यहाँ कनेक्ट करने पर यह यहाँ आ जाता है।';

  @override
  String telegramLinkedTitle(String name) {
    return 'Telegram: $name';
  }

  @override
  String telegramGoesTo(String bot) {
    return 'वहाँ आपके संदेश $bot के पास जाते हैं।';
  }

  @override
  String telegramGoesElsewhere(String other, String bot) {
    return 'वहाँ आपके संदेश $other के पास जाते हैं। उन्हें $bot पर भेजने के लिए टैप करें।';
  }

  @override
  String telegramNowGoesTo(String bot) {
    return 'Telegram संदेश अब $bot के पास जाते हैं।';
  }

  @override
  String get telegramFinish => 'Telegram में पूरा करें';

  @override
  String get telegramFinishHelp =>
      'Telegram में स्टार्ट दबाएँ। यह केवल अपने खुद के Telegram खाते पर करें। कनेक्ट होते ही यह अपडेट हो जाता है।';

  @override
  String get telegramOpenAgain => 'Telegram फिर से खोलें';

  @override
  String get telegramConnected => 'Telegram कनेक्ट है';

  @override
  String telegramConnectedHelp(String name) {
    return '$name के रूप में कनेक्ट है। Telegram में बॉट को कभी भी संदेश भेजें; चैट यहाँ सामान्य में भी दिखती है।';
  }

  @override
  String get telegramConnectedHelpPlain =>
      'Telegram में बॉट को कभी भी संदेश भेजें; चैट यहाँ सामान्य में भी दिखती है।';

  @override
  String get telegramConnect => 'Telegram कनेक्ट करें';

  @override
  String get telegramDisconnect => 'Telegram डिस्कनेक्ट करें';

  @override
  String get telegramDisconnectConfirm => 'Telegram डिस्कनेक्ट करें?';

  @override
  String get telegramDisconnectHelp =>
      'आपके बॉट Telegram में जवाब देना बंद कर देते हैं। आपका चैट इतिहास यहीं रहता है।';

  @override
  String get telegramPickBot => 'Telegram संदेश यहाँ जाते हैं';

  @override
  String get telegramNeedsBot => 'पहले एक बॉट बनाएँ, फिर Telegram कनेक्ट करें।';

  @override
  String get telegramNotOffered =>
      'इस सर्वर का अपना कोई Telegram बॉट नहीं है। किसी बॉट के “चैट ऐप्स” से अपना खुद का बॉट कनेक्ट किया जा सकता है।';

  @override
  String get chatAppsSettingsHelp =>
      'पहले से उपयोग में आने वाले चैट ऐप्स से अपने बॉट से बात करें। संदेश आपकी सामान्य चैट में आते हैं, ताकि यहाँ से जारी रखा जा सके।';

  @override
  String get chatAppsPerBot =>
      'ईमेल और आपके अपने बॉट हर बॉट के हिसाब से सेट होते हैं: कोई बॉट खोलें, फिर चैट ऐप्स खोलें।';

  @override
  String get chatAppsRowHelp => 'Telegram, Discord, Slack और भी बहुत कुछ';

  @override
  String get chatAppsSlackHelp =>
      'Slack हर Slack वर्कस्पेस के अनुसार एक बॉट के लिए जोड़ा जाता है। बॉट चुनें, फिर “Slack में जोड़ें” चुनें।';

  @override
  String get chatAppsSlackPickBot => 'इसके लिए Slack जोड़ें';

  @override
  String get slackAnyoneInWorkspace => 'इस Slack वर्कस्पेस में कोई भी';

  @override
  String get slackAnyoneInWorkspaceHelp =>
      'वर्कस्पेस में हर कोई बॉट से बात कर सकता है, केवल सूचीबद्ध लोग ही नहीं। मंज़ूरियों के लिए फिर भी सूची में शामिल किसी व्यक्ति की ज़रूरत होती है।';

  @override
  String get discordUseCasama => 'Casama का Discord बॉट उपयोग करें';

  @override
  String discordUseCasamaHelp(String bot) {
    return 'Discord में $bot से बात करें। एक बार Discord से साइन इन करें, फिर बॉट को संदेश भेजें या कहीं भी /ask उपयोग करें।';
  }

  @override
  String get discordOtherWorkspace =>
      'आपका Discord किसी दूसरे वर्कस्पेस में कनेक्ट है। यहाँ कनेक्ट करने पर यह यहाँ आ जाता है।';

  @override
  String discordLinkedTitle(String name) {
    return 'Discord: $name';
  }

  @override
  String discordNowGoesTo(String bot) {
    return 'Discord संदेश अब $bot के पास जाते हैं।';
  }

  @override
  String get discordFinish => 'Discord में पूरा करें';

  @override
  String get discordFinishHelp =>
      'अपने ब्राउज़र में Discord से साइन इन करें और Casama को अनुमति दें। यह केवल अपने खुद के Discord खाते से करें। कनेक्ट होते ही यह अपडेट हो जाता है।';

  @override
  String get discordOpenAgain => 'Discord साइन-इन फिर से खोलें';

  @override
  String get discordConnected => 'Discord कनेक्ट है';

  @override
  String discordConnectedHelp(String name) {
    return '$name के रूप में कनेक्ट है। Discord में Casama बॉट को संदेश भेजें या कहीं भी /ask उपयोग करें; चैट यहाँ सामान्य में भी दिखती है।';
  }

  @override
  String get discordConnectedHelpPlain =>
      'Discord में Casama बॉट को संदेश भेजें या कहीं भी /ask उपयोग करें; चैट यहाँ सामान्य में भी दिखती है।';

  @override
  String get discordConnect => 'Discord कनेक्ट करें';

  @override
  String get discordDisconnect => 'Discord डिस्कनेक्ट करें';

  @override
  String get discordDisconnectConfirm => 'Discord डिस्कनेक्ट करें?';

  @override
  String get discordDisconnectHelp =>
      'आपके बॉट Discord में जवाब देना बंद कर देते हैं। आपका चैट इतिहास यहीं रहता है।';

  @override
  String get discordPickBot => 'Discord संदेश यहाँ जाते हैं';

  @override
  String get discordNeedsBot => 'पहले एक बॉट बनाएँ, फिर Discord कनेक्ट करें।';

  @override
  String get discordNotOffered =>
      'इस सर्वर का अपना कोई Discord ऐप नहीं है। किसी बॉट के “चैट ऐप्स” से अपना खुद का Discord ऐप कनेक्ट किया जा सकता है।';

  @override
  String get inactiveAccountsNote =>
      'यदि Casama का उपयोग बंद कर दिया जाए: 30 दिनों के बाद वापस आने तक आपके रूटीन और निगरानी रुक जाते हैं। 6 महीने बाद आपके कंप्यूटर की सहेजी गई फ़ाइलें हटा दी जाती हैं, और 12 महीने बाद (यदि आपने कभी भुगतान किया हो तो 24 महीने बाद) आपका खाता हटा दिया जाता है। कुछ भी हटाने से पहले हम आपको ईमेल करते हैं। सशुल्क प्लान वाले खातों पर कभी कोई असर नहीं पड़ता।';

  @override
  String get adminInactivityTitle => 'Inactive accounts';

  @override
  String get adminInactivityRest => 'Rest after 30 days';

  @override
  String get adminInactivityRestHelp =>
      'Routines and watchers pause until someone is back';

  @override
  String get adminInactivityFiles => 'Remove computer files after 6 months';

  @override
  String get adminInactivityFilesHelp => 'Warned 14 and 3 days before';

  @override
  String get adminInactivityRemoval => 'Remove accounts after 12 months';

  @override
  String get adminInactivityRemovalHelp =>
      '24 months if they ever paid; warned 30 and 7 days before';

  @override
  String get adminInactivityUnconfirmed =>
      'Remove unconfirmed sign-ups after 30 days';

  @override
  String get adminInactivityUnconfirmedHelp =>
      'Never confirmed their email; no message is sent';

  @override
  String get inactivityModeOff => 'बंद';

  @override
  String get inactivityModeReport => 'रिपोर्ट';

  @override
  String get inactivityModeOn => 'चालू';

  @override
  String adminInactivityWaiting(String date) {
    return 'Steps set to On only report until $date, 14 days after the announcement.';
  }

  @override
  String get adminInactivityNotAnnounced =>
      'Steps set to On only report until every account has been told. Announce the rule first; they can act 14 days later.';

  @override
  String adminInactivityAnnounced(String date) {
    return 'Announced $date';
  }

  @override
  String get adminInactivityAnnounce => 'Email everyone about the rule';

  @override
  String get adminInactivityAnnounceQuestion => 'Email every account?';

  @override
  String get adminInactivityAnnounceConfirm =>
      'Every account gets one email about the inactive-account rule. Steps set to On start acting 14 days later.';

  @override
  String adminInactivityAnnounceDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails queued',
      one: '1 email queued',
    );
    return '$_temp0';
  }

  @override
  String adminInactivityLastRun(String when) {
    return 'Last run $when';
  }

  @override
  String adminInactivityReportLine(
    int resting,
    int files,
    String size,
    int warned,
    int removals,
    int unconfirmed,
  ) {
    return '$resting resting · $files computers\' files removed ($size) · $warned warned · $removals accounts scheduled for removal · $unconfirmed unconfirmed';
  }

  @override
  String adminInactivityNow(int resting, int pending) {
    return '$resting workspaces resting now · $pending accounts waiting to be removed';
  }

  @override
  String lastActive(String when) {
    return 'सक्रिय $when';
  }

  @override
  String get inactivityStateResting => 'विश्राम पर';

  @override
  String get inactivityStateFilesSoon => 'फ़ाइलें जल्द हटेंगी';

  @override
  String get inactivityStateRemovalSoon => 'जल्द हटेगा';

  @override
  String get inactivityStateRemoving => 'हटाया जा रहा है';

  @override
  String get inactivityKept => 'सुरक्षित रखा गया';

  @override
  String get keepAccount => 'यह खाता बनाए रखें';

  @override
  String get keepAccountHelp =>
      'उपयोग न होने पर भी कभी विश्राम या हटाया नहीं जाता';

  @override
  String get computerFilesRemoved => 'सहेजी गई फ़ाइलें हटाई गईं';

  @override
  String computerFilesRemovedHelp(String date) {
    return 'इस कंप्यूटर का उपयोग 6 महीने से नहीं हुआ था, इसलिए $date को इसकी सहेजी गई फ़ाइलें हटा दी गईं। यह नए सिरे से शुरू होता है।';
  }

  @override
  String get downloadSavedFiles => 'सहेजी गई फ़ाइलें डाउनलोड करें';

  @override
  String get downloadSavedFilesHelp =>
      'इसे जगाए बिना, इसके होम फ़ोल्डर का .tar.gz';

  @override
  String get liveActivity => 'लाइव ऐक्टिविटी';

  @override
  String get liveRowHelp => 'वेटलिस्ट, साइन-अप और डाउनलोड जैसे ही होते हैं';

  @override
  String get liveRefresh => 'रीफ़्रेश करें';

  @override
  String get liveTabActivity => 'गतिविधि';

  @override
  String get liveTabAlerts => 'अलर्ट';

  @override
  String get liveGroupAll => 'सभी';

  @override
  String get liveGroupWaitlist => 'वेटलिस्ट';

  @override
  String get liveGroupAccounts => 'खाते';

  @override
  String get liveGroupMoney => 'पैसा';

  @override
  String get liveGroupWebsite => 'वेबसाइट';

  @override
  String get liveGroupGrowth => 'विकास';

  @override
  String get liveGroupSupport => 'सहायता';

  @override
  String get liveKindWaitlistJoined => 'वेटलिस्ट से जुड़े';

  @override
  String get liveKindWaitlistAdmitted => 'वेटलिस्ट से प्रवेश मिला';

  @override
  String get liveKindSignup => 'नया खाता';

  @override
  String get liveKindSignupRefused => 'साइन-अप लौटाया गया';

  @override
  String get liveKindFirstChat => 'पहली चैट';

  @override
  String get liveKindMilestone => 'अन्य पहली बार (बॉट, कंप्यूटर, कॉल, रूटीन)';

  @override
  String get liveKindSubscription => 'नई सदस्यता';

  @override
  String get liveKindSubscriptionEnded => 'सदस्यता समाप्त हुई';

  @override
  String get liveKindPurchase => 'क्रेडिट खरीदे गए';

  @override
  String get liveKindSupportTicket => 'सहायता टिकट';

  @override
  String get liveKindFeedback => 'प्रतिक्रिया';

  @override
  String get liveKindAccountDeleted => 'खाता हटाया गया';

  @override
  String get liveKindDownloadClick => 'डाउनलोड क्लिक';

  @override
  String get liveKindQrOpen => 'डाउनलोड QR कोड खुला';

  @override
  String get liveKindStartClick => 'मुफ़्त शुरुआत क्लिक';

  @override
  String get liveKindInviteOpen => 'इनवाइट लिंक खुला';

  @override
  String get liveNow => 'अभी';

  @override
  String liveMinutesAgo(int minutes) {
    return '$minutes मि.';
  }

  @override
  String liveHoursAgo(int hours) {
    return '$hours घं.';
  }

  @override
  String get liveTestSent => 'आपके डिवाइस पर टेस्ट अलर्ट भेजा गया';

  @override
  String get liveTodayWaitlist => 'आज जुड़े';

  @override
  String get liveTodaySignups => 'आज के खाते';

  @override
  String get liveTodayDownloads => 'आज के डाउनलोड';

  @override
  String get liveTodayMoney => 'आज की कमाई';

  @override
  String get liveRetry => 'फिर से कोशिश करें';

  @override
  String get liveEmpty =>
      'अभी कुछ नहीं। नई गतिविधि कुछ ही सेकंड में यहाँ दिखती है।';

  @override
  String get liveOlder => 'पुराने दिखाएँ';

  @override
  String get liveAlertsHelp =>
      'चुनें कि आपके फ़ोन, Mac और ब्राउज़र पर क्या पुश हो। एक साथ बहुत कुछ होने पर, हर चीज़ के लिए अलग पुश के बजाय एक सारांश मिलता है।';

  @override
  String get livePauseAll => 'सभी अलर्ट रोकें';

  @override
  String get livePauseAllHelp => 'गतिविधि फिर भी यहाँ दिखती है';

  @override
  String get liveSendTest => 'टेस्ट अलर्ट भेजें';

  @override
  String get liveSendTestHelp =>
      'जाँचें कि अलर्ट इस डिवाइस तक पहुँचते हैं या नहीं';

  @override
  String get liveAlertsFooter =>
      'आपके शांत समय (सेटिंग्स → सूचनाएँ) के दौरान अलर्ट रुकते हैं और बाद में एक सारांश के रूप में आते हैं। ब्राउज़र में, उन्हें वहाँ पाने के लिए इस साइट के लिए सूचनाओं की अनुमति दें।';

  @override
  String get liveStatusOn => 'लाइव: हर कुछ सेकंड में अपडेट होता है';

  @override
  String get liveStatusPaused => 'लाइव। अलर्ट रुके हुए हैं';

  @override
  String get liveGroupApp => 'ऐप';

  @override
  String get liveKindAppFirstOpen => 'ऐप पहली बार खुला';

  @override
  String get liveKindAppReinstall => 'ऐप फिर से इंस्टॉल हुआ';

  @override
  String get liveKindSigninStarted => 'साइन इन करना शुरू किया';

  @override
  String get liveKindTrialStarted => 'ट्रायल शुरू हुआ';

  @override
  String get liveKindRenewal => 'सदस्यता रिन्यू हुई';

  @override
  String get liveKindRefund => 'रिफ़ंड';

  @override
  String get liveKindDisputeOpened => 'विवाद खुला';

  @override
  String get liveKindPlanCancelFailed => 'प्लान रद्द नहीं हुआ';

  @override
  String get liveKindStoreReview => 'स्टोर समीक्षा';

  @override
  String get liveKindStoreCrashes => 'स्टोर क्रैश रिपोर्ट';

  @override
  String get liveKindDay2Return => 'दिन 2 पर वापसी';

  @override
  String get liveKindWeek1Return => 'सप्ताह 1 में वापसी';

  @override
  String get liveKindDeviceGone => 'ऐप संभवतः हटाया गया';

  @override
  String get liveKindPartnerInterest => 'पार्टनर में रुचि रखने वाले क्रिएटर';

  @override
  String get liveKindCreatorOpen => 'क्रिएटर लिंक खुला';

  @override
  String get liveKindPartnerClaimed => 'क्रिएटर कोड उपयोग हुआ';

  @override
  String get liveKindGiftOpen => 'गिफ़्ट लिंक खुला';

  @override
  String get liveKindCompRedeemed => 'गिफ़्ट प्लान रिडीम हुआ';

  @override
  String get liveKindReferralRewarded => 'इनवाइट सफल रहा';

  @override
  String get liveKindNewsletterConfirmed => 'न्यूज़लेटर साइन-अप';

  @override
  String get liveKindTestimonialSubmitted => 'समीक्षा के लिए प्रशंसापत्र';

  @override
  String get liveKindMultiAccountCluster => 'एक डिवाइस पर कई खाते';

  @override
  String get liveKindAbuseAutoAction => 'अतिरिक्त खाते रोके गए';

  @override
  String get liveDailyDigest => 'सुबह का सारांश';

  @override
  String get liveDailyDigestHelp =>
      'कल का फ़नल और डाउनलोड, आपके टाइम ज़ोन में सुबह 9 बजे';

  @override
  String get liveFunnelClicks => 'क्लिक';

  @override
  String get liveFunnelOpens => 'पहली बार खुलना';

  @override
  String get liveFunnelSignups => 'खाते';

  @override
  String get liveFunnelChats => 'पहली चैट';

  @override
  String get liveFunnelPaying => 'भुगतान करने वाले';

  @override
  String liveFunnelRate(String label, int percent) {
    return '$label · $percent%';
  }

  @override
  String get liveByPerson => 'व्यक्ति के अनुसार';

  @override
  String get liveSearch => 'ईमेल, देश, स्रोत खोजें';

  @override
  String get liveNoMatches => 'उस खोज से कुछ मेल नहीं खाता';

  @override
  String liveSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चरण',
      one: '$count चरण',
      zero: '0 चरण',
    );
    return '$_temp0';
  }

  @override
  String get liveLikely => 'संभावित';

  @override
  String get liveStepClick => 'डाउनलोड पर क्लिक किया';

  @override
  String get liveStepOpen => 'ऐप खोला';

  @override
  String get liveStepSignup => 'खाता बनाया';

  @override
  String get liveStepChat => 'पहली चैट';

  @override
  String get liveStepPaying => 'भुगतान';

  @override
  String get liveJourneyTitle => 'क्या हुआ';

  @override
  String get liveJourneyVisitor => 'विज़िटर';

  @override
  String get liveJourneyWho => 'कौन';

  @override
  String get liveJourneyFrom => 'कहाँ से';

  @override
  String get liveJourneyDevice => 'डिवाइस';

  @override
  String get liveJourneyTimeline => 'टाइमलाइन';

  @override
  String get liveJourneyNow => 'अभी';

  @override
  String get liveJourneySource => 'स्रोत';

  @override
  String get liveJourneyCampaign => 'अभियान';

  @override
  String get liveJourneyLanding => 'पहला पेज';

  @override
  String get liveJourneyClickedFrom => 'क्लिक स्थान';

  @override
  String get liveJourneyPlatform => 'प्लेटफ़ॉर्म';

  @override
  String get liveJourneyStore => 'कहाँ से';

  @override
  String get liveJourneyVersion => 'वर्ज़न';

  @override
  String get liveJourneyCountry => 'देश';

  @override
  String get liveJourneyLikelyHelp =>
      'लिंक से नहीं, बल्कि डिवाइस, देश और समय के आधार पर वेबसाइट क्लिक से मिलान किया गया। इसे एक अच्छा अनुमान मानें।';

  @override
  String get liveJourneyPlan => 'प्लान';

  @override
  String get liveJourneyMessages => 'भेजे गए संदेश';

  @override
  String get liveJourneyBots => 'बॉट';

  @override
  String get liveJourneyDevices => 'साइन-इन डिवाइस';

  @override
  String get liveJourneyLastActive => 'अंतिम सक्रियता';

  @override
  String get liveJourneyJoined => 'खाता बना';

  @override
  String liveJourneyAfter(String gap) {
    return '$gap बाद';
  }

  @override
  String get liveJourneyNone => 'अभी इसके बारे में और कुछ पता नहीं है।';

  @override
  String get liveJourneyCopyEmail => 'ईमेल कॉपी करें';

  @override
  String get liveJourneyCopied => 'ईमेल कॉपी किया गया';

  @override
  String get liveJourneyOpenAdmin => 'Admin में खोलें';

  @override
  String get liveJourneyFullProfile => 'पूरी प्रोफ़ाइल और उपयोग';

  @override
  String get liveJourneyGone =>
      'यह 30 दिनों से अधिक पुराना है, इसलिए इसके विवरण हट चुके हैं।';

  @override
  String get adminGrowth => 'Growth';

  @override
  String get adminAboutGrowth =>
      'Signups, who\'s active, first steps, coming back and money. Team accounts are left out.';

  @override
  String adminGrowthTeamLeftOut(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString team accounts left out',
      one: '1 team account left out',
      zero: 'No team accounts left out',
    );
    return '$_temp0';
  }

  @override
  String adminGrowthLastDays(int n) {
    return '$n days';
  }

  @override
  String get adminGrowthPeople => 'People';

  @override
  String get adminGrowthNew => 'New in range';

  @override
  String get adminGrowthActive1d => 'Active, 24 h';

  @override
  String get adminGrowthActive7d => 'Active, 7 days';

  @override
  String get adminGrowthActive30d => 'Active, 30 days';

  @override
  String get adminGrowthOpenedApp => 'Opened app, 7 days';

  @override
  String get adminGrowthPaid => 'Paying';

  @override
  String get adminGrowthMonthly => 'Monthly revenue';

  @override
  String get adminGrowthPeopleChart => 'Signups and active people';

  @override
  String get adminGrowthActiveHelp =>
      'Active means sending a bot a message that day. Automatic runs don\'t count.';

  @override
  String get adminGrowthSignups => 'Signups';

  @override
  String get adminGrowthActivePeople => 'Active people';

  @override
  String get adminGrowthRunsChart => 'Bot runs';

  @override
  String adminGrowthRunsSummary(String runs, String failed, String share) {
    return '$runs runs · $failed failed ($share)';
  }

  @override
  String get adminGrowthChat => 'Chat';

  @override
  String get adminGrowthRoutines => 'Routines';

  @override
  String get adminGrowthChannels => 'Channels';

  @override
  String get adminGrowthVoice => 'Voice';

  @override
  String get adminGrowthOther => 'Other';

  @override
  String get adminGrowthFirstSteps => 'First steps';

  @override
  String get adminGrowthFirstStepsHelp =>
      'Of the people who signed up in this range.';

  @override
  String get adminGrowthStepSignedUp => 'Signed up';

  @override
  String get adminGrowthStepMadeBot => 'Made a bot';

  @override
  String get adminGrowthStepSentMessage => 'Sent a message';

  @override
  String get adminGrowthStepFirstValue => 'Got a first useful result';

  @override
  String get adminGrowthStepCameBack => 'Came back another day';

  @override
  String get adminGrowthNoSignups => 'No signups in this range.';

  @override
  String get adminGrowthComingBack => 'Coming back';

  @override
  String get adminGrowthComingBackHelp =>
      'People grouped by the week they signed up. Each week after signup shows the share who sent a bot a message that week.';

  @override
  String get adminGrowthSignupWeek => 'Signed up';

  @override
  String adminGrowthWeekN(int n) {
    return 'Week $n';
  }

  @override
  String adminGrowthWeekCell(int active, int eligible) {
    final intl.NumberFormat activeNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String activeString = activeNumberFormat.format(active);
    final intl.NumberFormat eligibleNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eligibleString = eligibleNumberFormat.format(eligible);

    return '$activeString of $eligibleString';
  }

  @override
  String adminGrowthPeopleCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get adminGrowthNoCohorts => 'No signups in the last 8 weeks.';

  @override
  String get adminGrowthMoney => 'Money';

  @override
  String get adminGrowthMoneyHelp =>
      'Monthly revenue is at list price, with weekly and yearly plans as a month. Test purchases and free plans are left out.';

  @override
  String get adminGrowthLifetime => 'Paid in, ever';

  @override
  String get adminGrowthNewPaid => 'New paying in range';

  @override
  String get adminGrowthComp => 'Free plans given';

  @override
  String get adminGrowthTest => 'Test purchases';

  @override
  String get adminGrowthNoPaid => 'No paying subscribers yet.';

  @override
  String adminGrowthPlanCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString subscribers',
      one: '1 subscriber',
    );
    return '$_temp0';
  }

  @override
  String get adminGrowthLifetimeKept => 'Kept, ever';

  @override
  String get adminGrowthRevenue => 'Revenue';

  @override
  String get adminGrowthRevenueHelp =>
      'Every real charge in the range: web and Mac checkout (Dodo), App Store and Google Play. Refunds are taken off and test purchases left out. Kept is after tax and the store\'s or Dodo\'s fee; some fees are estimates.';

  @override
  String get adminGrowthCharged => 'Charged';

  @override
  String get adminGrowthKept => 'Kept';

  @override
  String get adminGrowthRefunded => 'Refunded';

  @override
  String get adminGrowthCharges => 'Charges';

  @override
  String get adminGrowthSourceDodo => 'Web and Mac (Dodo)';

  @override
  String get adminGrowthSourceAppStore => 'App Store';

  @override
  String get adminGrowthSourceGooglePlay => 'Google Play';

  @override
  String adminGrowthChargeCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString charges',
      one: '1 charge',
    );
    return '$_temp0';
  }

  @override
  String adminGrowthUnpriced(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$nString charges have no known amount kept yet (not in dollars, or the store sent no fee).',
      one: '1 charge has no known amount kept yet (not in dollars, or the store sent no fee).',
    );
    return '$_temp0';
  }

  @override
  String get adminGrowthNoCharges => 'No charges in this range.';

  @override
  String get adminGrowthFailures => 'Why runs failed';

  @override
  String get adminGrowthNoFailures => 'No failed runs in this range.';

  @override
  String get adminGrowthReplySpeed => 'Reply speed';

  @override
  String get adminGrowthReplySpeedHelp =>
      'Time to the first word of a chat reply.';

  @override
  String get adminGrowthTypical => 'Typical';

  @override
  String get adminGrowthSlowest => 'Slowest 10%';

  @override
  String adminGrowthSeconds(String value) {
    return '$value s';
  }

  @override
  String get adminGrowthNoData => 'Nothing yet in this range.';

  @override
  String get adminGrowthWhereFrom => 'Where signups come from';

  @override
  String get adminGrowthWhereFromHelp =>
      'First-touch platform and acquisition source recorded once when someone signs in.';

  @override
  String get adminGrowthByPlatform => 'By platform';

  @override
  String get adminGrowthBySource => 'By source';

  @override
  String get adminGrowthLanguages => 'People by language';

  @override
  String get adminGrowthLanguagesHelp =>
      'The language Casama speaks to each person: the one they picked in Settings, else their device\'s, else English. New and back on day 2 count people who signed up in this range.';

  @override
  String get adminGrowthLangPeople => 'People';

  @override
  String get adminGrowthLangNew => 'New';

  @override
  String get adminGrowthLangBack => 'Back day 2';

  @override
  String get adminGrowthLangActive => 'Active 7d';

  @override
  String get adminGrowthLangPaying => 'Paying';

  @override
  String adminGrowthLangPicked(int count) {
    return '$count picked it';
  }

  @override
  String get adminGrowthUnserved => 'Device languages we don\'t speak yet';

  @override
  String get adminGrowthUnservedHelp =>
      'These people get English. The biggest ones are where a new language would help most.';

  @override
  String adminGrowthChartSemantics(int days, String series) {
    return 'Chart of $series over $days days';
  }

  @override
  String get adminUsersTeam => 'Team';

  @override
  String get adminUsersCountAsTeam => 'Count as team';

  @override
  String get adminUsersCountAsCustomer => 'Count as a customer';

  @override
  String adminUsersTeamDone(String email) {
    return '$email is left out of Growth';
  }

  @override
  String adminUsersCustomerDone(String email) {
    return '$email counts in Growth again';
  }

  @override
  String get adminLiveTitle => 'Live';

  @override
  String get adminLiveAutoRefresh => 'Refreshes every 30 s';

  @override
  String get adminLiveRefresh => 'Refresh live counts';

  @override
  String get adminLiveOnlineNow => 'Online now';

  @override
  String adminLiveWindow(int seconds) {
    return 'Last $seconds s';
  }

  @override
  String get adminLiveGa4Title => 'Last 30 min';

  @override
  String get adminLiveGa4Badge => 'Google Analytics';

  @override
  String adminLiveGa4Last5m(String n) {
    return '$n in last 5 min';
  }

  @override
  String get adminLiveGa4Unconfigured =>
      'Google Analytics isn\'t set up on this server.';

  @override
  String get adminLiveGa4Error => 'Couldn\'t reach Google Analytics';

  @override
  String adminLiveInChatAndBrowsing(String inChat, String browsing) {
    return '$inChat in a chat · $browsing in app';
  }

  @override
  String adminLiveInChatOnly(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString in a chat',
      one: '1 in a chat',
    );
    return '$_temp0';
  }

  @override
  String adminLiveBrowsingOnly(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString in the app',
      one: '1 in the app',
    );
    return '$_temp0';
  }

  @override
  String get adminLiveNobodyOnline => 'No customers online right now';

  @override
  String adminLiveTeamOnline(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString team accounts online (left out)',
      one: '1 team account online (left out)',
    );
    return '$_temp0';
  }

  @override
  String get adminLiveSparklineTitle => 'Active users per minute · last 30 min';

  @override
  String adminLiveSparklinePeak(String n) {
    return 'Peak $n';
  }

  @override
  String get adminLiveSparkline30m => '30m ago';

  @override
  String get adminLiveSparkline15m => '15m';

  @override
  String get adminLiveSparklineNow => 'Now';

  @override
  String adminLiveSparklineTip(String users, String when) {
    return '$users active · $when';
  }

  @override
  String adminLiveSparklineMinAgo(int m) {
    return '${m}m ago';
  }

  @override
  String get adminLiveSparklineJustNow => 'This minute';

  @override
  String get adminLiveWhosOnline => 'Who\'s online';

  @override
  String get adminLiveIncludeTeam => 'Include team';

  @override
  String adminLiveShowingFirst(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get adminLiveStatusInChat => 'In chat';

  @override
  String get adminLiveStatusInApp => 'In app';

  @override
  String adminLiveOnlineFor(String duration) {
    return 'Online $duration';
  }

  @override
  String adminLiveSeenAgo(String duration) {
    return 'Seen $duration ago';
  }

  @override
  String get adminLiveJustNow => 'just now';

  @override
  String get adminLiveUnavailable => 'Couldn\'t load live status.';

  @override
  String get planChangeTitle => 'प्लान बदलाव की पुष्टि करें';

  @override
  String planChangeSwitchTo(String plan) {
    return '$plan पर स्विच करें';
  }

  @override
  String get planChangeChargedNow => 'अभी लिया गया शुल्क';

  @override
  String planChangeTaxIncluded(String tax) {
    return '$tax कर शामिल है';
  }

  @override
  String get planChangeCredit => 'बचे हुए समय का क्रेडिट';

  @override
  String planChangeThen(String amount, String period) {
    return 'फिर $amount / $period (कर से पहले)';
  }

  @override
  String planChangeNextBilling(String date) {
    return 'अगली बिलिंग $date को';
  }

  @override
  String get planChangeConfirmAndPay => 'पुष्टि करें और भुगतान करें';

  @override
  String get planChangeHaveCode => 'कोई कोड है?';

  @override
  String get planChangeCodeLabel => 'छूट कोड';

  @override
  String get planChangeCodeHint => 'कोड दर्ज करें';

  @override
  String get planChangeApply => 'लागू करें';

  @override
  String get planChangeRemove => 'हटाएँ';

  @override
  String get planChangeDiscountApplied => 'छूट लागू हुई';

  @override
  String planChangePercentEveryRenewal(String percent) {
    return 'हर नवीनीकरण पर $percent% की छूट';
  }

  @override
  String planChangePercentForRenewals(String percent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नवीनीकरण के लिए $percent% की छूट',
      one: '$count नवीनीकरण के लिए $percent% की छूट',
      zero: '0 नवीनीकरण के लिए $percent% की छूट',
    );
    return '$_temp0';
  }

  @override
  String planChangeAmountEveryRenewal(String amount) {
    return 'हर नवीनीकरण पर $amount की छूट';
  }

  @override
  String planChangeAmountForRenewals(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नवीनीकरण के लिए $amount की छूट',
      one: '$count नवीनीकरण के लिए $amount की छूट',
      zero: '0 नवीनीकरण के लिए $amount की छूट',
    );
    return '$_temp0';
  }

  @override
  String planChangePercentUntilPlanChange(String percent) {
    return 'हर नवीनीकरण पर $percent% की छूट; अगर आप फिर से प्लान बदलें तो यह समाप्त हो जाती है';
  }

  @override
  String planChangeAmountUntilPlanChange(String amount) {
    return 'हर नवीनीकरण पर $amount की छूट; अगर आप फिर से प्लान बदलें तो यह समाप्त हो जाती है';
  }

  @override
  String get planChangeInvalidCode =>
      'यह कोड इस प्लान पर उपयोग नहीं किया जा सकता।';

  @override
  String get planChangeCodeCostsMore =>
      'यह कोड आपकी मौजूदा छूट की जगह ले लेगा और लागत बढ़ा देगा।';

  @override
  String get planChangeCodeEndsLasting =>
      'यह कोड आपकी मौजूदा स्थायी छूट को समाप्त कर देगा।';

  @override
  String get planChangeCodeNotBetter =>
      'आपके पास पहले से ही इसके बराबर या इससे बेहतर छूट है।';

  @override
  String planChangeReplacesPercent(String percent) {
    return 'आपकी मौजूदा $percent% छूट की जगह लेता है';
  }

  @override
  String get planChangeReplacesDiscount => 'आपकी मौजूदा छूट की जगह लेता है';

  @override
  String get planChangePriceMoved =>
      'इसे खोलने के बाद कुल राशि बदल गई। अपडेट की गई राशि जाँचें और फिर से पुष्टि करें।';

  @override
  String get planChangePeriodWeek => 'सप्ताह';

  @override
  String get planChangePeriodMonth => 'महीना';

  @override
  String get planChangePeriodYear => 'वर्ष';

  @override
  String get adminFreePlans => 'Free Plans';

  @override
  String get adminAboutFreePlans =>
      'Gift codes and free plans for friends. Codes are redeemed on the web, then the plan works in every app.';

  @override
  String get adminFreeOff =>
      'Free plans are off on this server. Turn them on with scripts/comps.sh on.';

  @override
  String get adminFreeNewCode => 'New Gift Code';

  @override
  String get adminFreeGive => 'Give a Plan';

  @override
  String get adminFreeStatRunning => 'Free plans running';

  @override
  String get adminFreeStatCodesLive => 'Codes that still work';

  @override
  String get adminFreeStatRedeemed => 'Codes redeemed';

  @override
  String get adminFreeCodes => 'Gift Codes';

  @override
  String get adminFreeCodesNone =>
      'No gift codes yet. Make one to give someone a free plan.';

  @override
  String get adminFreeWho => 'Who Has One';

  @override
  String get adminFreeFilterRunning => 'Running';

  @override
  String get adminFreeFilterAll => 'All';

  @override
  String get adminFreeNoneRunning => 'Nobody has a free plan right now.';

  @override
  String get adminFreeNone => 'No free plans yet.';

  @override
  String get adminFreeStatusLive => 'Live';

  @override
  String get adminFreeStatusUsedUp => 'Used Up';

  @override
  String get adminFreeStatusOff => 'Off';

  @override
  String get adminFreeStatusExpired => 'Expired';

  @override
  String get adminFreeNoRedeemBy => 'No end date';

  @override
  String get adminFreeTurnOff => 'Turn Off';

  @override
  String get adminFreeTurnOn => 'Turn On';

  @override
  String get adminFreePlan => 'Plan';

  @override
  String get adminFreeMonths => 'Months';

  @override
  String get adminFreeUses => 'How many people can use it';

  @override
  String get adminFreeUsesHelp =>
      'Each person can redeem one gift code ever. Use 1 for a code meant for one person.';

  @override
  String get adminFreeRedeemByLabel => 'Redeem By';

  @override
  String get adminFreeAnyTime => 'Any time';

  @override
  String get adminFreeNote => 'Note (only you see it)';

  @override
  String get adminFreeNoteHint => 'For Maya';

  @override
  String get adminFreeCreate => 'Make Code';

  @override
  String get adminFreeMadeTitle => 'Gift Code Ready';

  @override
  String get adminFreeMadeBody =>
      'Copy it now. It\'s shown only this once: afterwards only its last characters are kept.';

  @override
  String get adminFreeCopyCode => 'Copy Code';

  @override
  String get adminFreeCopyLink => 'Copy Link';

  @override
  String get adminFreeCopyMessage => 'Copy Message';

  @override
  String get adminFreeDone => 'Done';

  @override
  String get adminFreeEmail => 'Their email';

  @override
  String get adminFreeGiveHelp =>
      'It goes on the oldest workspace they own, so they need a Casama account first.';

  @override
  String get adminFreeGiveButton => 'Give Plan';

  @override
  String get adminFreeFromCode => 'Gift code';

  @override
  String get adminFreeFromGrant => 'Given';

  @override
  String get adminFreeExtend => 'Extend';

  @override
  String get adminFreeExtendButton => 'Extend Plan';

  @override
  String get adminFreeEndNow => 'End Now';

  @override
  String get adminFreeEndTitle => 'End this free plan now?';

  @override
  String get adminFreeEndBody =>
      'The workspace moves to Free right away. Credits already given stay.';

  @override
  String get adminFreeExtended => 'Free plan extended';

  @override
  String get adminFreeEndedDone => 'Free plan ended';

  @override
  String get adminFreeReasonExpired => 'Ran out';

  @override
  String get adminFreeReasonRevoked => 'Ended by you';

  @override
  String get adminFreeReasonReplaced => 'They bought a plan';

  @override
  String get adminFreeColWho => 'Who';

  @override
  String get adminFreeColPlan => 'Plan';

  @override
  String get adminFreeColEnds => 'Ends';

  @override
  String get adminFreeCopied => 'Copied';

  @override
  String get adminFreeInvalid => 'Check the numbers and the email address.';

  @override
  String adminFreeStatRunningValue(int count, int max) {
    return '$count of $max';
  }

  @override
  String adminFreePlanMonths(String plan, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return '$plan · $_temp0';
  }

  @override
  String adminFreeUsed(int used, int total) {
    return '$used of $total redeemed';
  }

  @override
  String adminFreeRedeemBy(String date) {
    return 'Redeem by $date';
  }

  @override
  String adminFreeEnds(String date) {
    return 'Ends $date';
  }

  @override
  String adminFreeEndedOn(String date) {
    return 'Ended $date';
  }

  @override
  String adminFreeGiven(String plan, String date) {
    return '$plan given until $date';
  }

  @override
  String adminFreeMessage(String what, String plan, String link) {
    return 'Here\'s $what of Casama $plan, free: $link\n\nOpen it in Safari or Chrome, tap Redeem on the web and sign in with your Casama account. Nothing to pay, no card.';
  }

  @override
  String adminFreeMonthCount(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get adminPartners => 'Partners';

  @override
  String get adminAboutPartners =>
      'Creators who bring paying customers, their codes and commissions.';

  @override
  String adminPartnersSummary(String rate, int days) {
    return '$rate of what we keep, held $days days before it can be paid.';
  }

  @override
  String get adminPartnersOff => 'Casama Partners is off on this server.';

  @override
  String get adminPartnersOpenTolt => 'Open Tolt';

  @override
  String get adminPartnersSyncNow => 'Sync Now';

  @override
  String adminPartnersSynced(int partners, int pushed, int paid) {
    return 'Synced: $partners partners read, $pushed sales sent, $paid payouts read.';
  }

  @override
  String get adminPartnersAdd => 'Add Partner';

  @override
  String get adminPartnersComPending => 'Pending';

  @override
  String get adminPartnersComPayable => 'Payable';

  @override
  String get adminPartnersComPaid => 'Paid';

  @override
  String get adminPartnersComHeld => 'Held for review';

  @override
  String get adminPartnersComVoid => 'Void';

  @override
  String get adminPartnersUnread => 'Charges we couldn\'t read';

  @override
  String get adminPartnersSyncFailed => 'Sync failures';

  @override
  String get adminPartnersList => 'Partners';

  @override
  String get adminPartnersNone =>
      'No partners yet. Approve applications on Tolt or add one here.';

  @override
  String get adminPartnersCommissions => 'Commissions';

  @override
  String get adminPartnersNoCommissions => 'No commissions yet.';

  @override
  String get adminPartnersNoCodes => 'No codes';

  @override
  String adminPartnersMoney(String pending, String payable, String paid) {
    return '$pending pending · $payable payable · $paid paid';
  }

  @override
  String adminPartnersReferredPaying(int referred, int paying) {
    return '$referred referred, $paying paying';
  }

  @override
  String get adminPartnersColPartner => 'Partner';

  @override
  String get adminPartnersColStatus => 'Status';

  @override
  String get adminPartnersColReferred => 'Referred';

  @override
  String get adminPartnersColPaying => 'Paying';

  @override
  String get adminPartnersColOwed => 'Owed';

  @override
  String get adminPartnersColAmount => 'Amount';

  @override
  String get adminPartnersColBase => 'Of';

  @override
  String adminPartnersCommissionOf(String rate, String base) {
    return '$rate of $base';
  }

  @override
  String get adminPartnersStatusApplied => 'Applied';

  @override
  String get adminPartnersStatusActive => 'Active';

  @override
  String get adminPartnersStatusPaused => 'Paused';

  @override
  String get adminPartnersStatusBanned => 'Banned';

  @override
  String get adminPartnersStatusLeft => 'Left';

  @override
  String get adminPartnersCodeRetired => 'Retired';

  @override
  String get adminPartnersHold => 'Hold';

  @override
  String get adminPartnersRelease => 'Release';

  @override
  String get adminPartnersVoid => 'Void';

  @override
  String get adminPartnersNote => 'Note (optional)';

  @override
  String get adminPartnersSaved => 'Saved';

  @override
  String get adminPartnersSave => 'Save';

  @override
  String get adminPartnersApprove => 'Approve';

  @override
  String get adminPartnersRevenue => 'Revenue brought in';

  @override
  String get adminPartnersNextPayout => 'Next payout';

  @override
  String get adminPartnersNoPayout => 'None waiting';

  @override
  String adminPartnersPayableOn(String date) {
    return 'Payable $date';
  }

  @override
  String get adminPartnersKindSale => 'Sale';

  @override
  String get adminPartnersKindReversal => 'Reversal';

  @override
  String get adminPartnersKindManual => 'Manual';

  @override
  String get adminPartnersLoadMore => 'Load more commissions';

  @override
  String get adminPartnersResume => 'Resume';

  @override
  String get adminPartnersPause => 'Pause';

  @override
  String get adminPartnersBan => 'Ban';

  @override
  String adminPartnersBanTitle(String name) {
    return 'Ban $name?';
  }

  @override
  String get adminPartnersBanBody =>
      'Their codes stop working and unpaid commissions stop. Use this for fraud or broken rules.';

  @override
  String get adminPartnersRate => 'Commission Rate';

  @override
  String get adminPartnersRatePercent => 'Percent';

  @override
  String adminPartnersRateHelp(String rate) {
    return 'Leave it to use the program\'s rate ($rate).';
  }

  @override
  String adminPartnersRateDefault(String rate) {
    return 'Program rate ($rate)';
  }

  @override
  String get adminPartnersRateInvalid => 'Enter a percent between 1 and 100.';

  @override
  String get adminPartnersLinkAccount => 'Casama Account';

  @override
  String get adminPartnersLinkAccountHelp =>
      'The partner\'s own Casama account: it gets Pro while they\'re active, and their own payments never count.';

  @override
  String get adminPartnersAccountEmail => 'Account email';

  @override
  String get adminPartnersLink => 'Link';

  @override
  String get adminPartnersNoAccount => 'Not linked';

  @override
  String get adminPartnersAccountLinked => 'Linked';

  @override
  String get adminPartnersNotes => 'Notes';

  @override
  String get adminPartnersNoNotes => 'None';

  @override
  String get adminPartnersSettings => 'Settings';

  @override
  String get adminPartnersCodes => 'Codes';

  @override
  String get adminPartnersAddCode => 'Add Code';

  @override
  String get adminPartnersAddCodeHelp =>
      '3 to 20 letters and digits. Make the matching store codes first, with the same string where you can.';

  @override
  String adminPartnersCodeAdded(String code) {
    return '$code added';
  }

  @override
  String get adminPartnersCode => 'Code';

  @override
  String get adminPartnersDodoCode => 'Dodo discount code (optional)';

  @override
  String get adminPartnersAppleCode => 'Apple offer code (optional)';

  @override
  String get adminPartnersPlayCode => 'Google Play promo code (optional)';

  @override
  String get adminPartnersWaitlistUses => 'Waitlist passes (optional)';

  @override
  String get adminPartnersWaitlistPass => 'Skips the waitlist';

  @override
  String get adminPartnersRetire => 'Retire';

  @override
  String adminPartnersRetireTitle(String code) {
    return 'Retire $code?';
  }

  @override
  String get adminPartnersRetireBody =>
      'Nobody new can use it. Customers who already came with it still count.';

  @override
  String get adminPartnersEmail => 'Email';

  @override
  String get adminPartnersCountry => 'Country';

  @override
  String get adminPartnersName => 'Name';

  @override
  String get adminPartnersEmailOptional => 'Email (optional)';

  @override
  String get adminPartnersChannelOptional => 'Channel link (optional)';

  @override
  String get adminPartnersNotFound => 'This partner isn\'t there anymore.';

  @override
  String get partnerSection => 'Casama Partners';

  @override
  String get partnerProgramTitle =>
      'क्या आपका काम वीडियो, पोस्ट या न्यूज़लेटर बनाना है?';

  @override
  String get partnerProgramSubtitle =>
      'आपके द्वारा भेजे गए लोग जो भुगतान करते हैं, उसका 30% एक साल तक कमाएँ';

  @override
  String get partnerYourCode => 'आपका क्रिएटर कोड';

  @override
  String get partnerPaused => 'रुका हुआ';

  @override
  String get partnerPortal => 'कमाई और भुगतान';

  @override
  String partnerShareText(String link, String code) {
    return 'Casama आज़माएँ, AI साथी जो आपके लिए काम करते हैं। साइन अप करते समय मेरा कोड $code उपयोग करें: $link';
  }

  @override
  String partnerSentBy(String name) {
    return '$name ने आपको Casama पर भेजा।';
  }

  @override
  String get partnerClaimed =>
      'क्रिएटर कोड जोड़ा गया। Casama में आपका स्वागत है!';

  @override
  String partnerClaimedFrom(String name) {
    return '$name का समर्थन करने के लिए धन्यवाद। Casama में आपका स्वागत है!';
  }

  @override
  String get partnerErrNotFound =>
      'वह क्रिएटर कोड मौजूद नहीं है। इसे जाँचें और फिर से कोशिश करें।';

  @override
  String get partnerErrOwnCode =>
      'यह आपका खुद का कोड है। इसके बजाय इसे अपने दर्शकों के साथ शेयर करें।';

  @override
  String get partnerErrWindowClosed =>
      'क्रिएटर कोड साइन अप करने के शुरुआती दिनों में ही दर्ज किए जा सकते हैं।';

  @override
  String get partnerErrAlreadyPaying =>
      'क्रिएटर कोड नए खातों के लिए हैं, पहले भुगतान से पहले।';

  @override
  String get partnerErrAlready =>
      'आप पहले ही किसी क्रिएटर का कोड दर्ज कर चुके हैं।';

  @override
  String get partnerErrReferred =>
      'आप किसी दोस्त के इनवाइट से जुड़े हैं, इसलिए क्रिएटर कोड नहीं जोड़ा जा सकता।';

  @override
  String get partnerErrOff => 'इस सर्वर पर क्रिएटर कोड उपलब्ध नहीं हैं।';

  @override
  String get referralHaveCodeAny => 'कोड है?';

  @override
  String get referralCodeHintAny => 'दोस्त या क्रिएटर का कोड';

  @override
  String get adminTestimonials => 'Testimonials';

  @override
  String get adminAboutTestimonials =>
      'Quotes from real people, with their consent, for casama.ai and the app.';

  @override
  String adminTestimonialsSummary(int live, int drafts) {
    return '$live live · $drafts waiting to read';
  }

  @override
  String get adminTestimonialsAdd => 'Add Quote';

  @override
  String get adminTestimonialsEmpty =>
      'No quotes yet. Add one when someone says yes to being quoted.';

  @override
  String get adminTestimonialsNoMatch => 'No quotes in this list.';

  @override
  String adminTestimonialsWhereNote(int home, int other) {
    return 'A quote shows only where you pick and only once it\'s live. casama.ai shows a section once it has at least $home live quotes on the home page or $other on pricing, after its next deploy. The app shows them within an hour once there are at least $other.';
  }

  @override
  String get adminTestimonialNoConsent => 'No consent yet';

  @override
  String get adminTestimonialPlaceholder => 'Placeholder';

  @override
  String get adminTestimonialMoveUp => 'Move up';

  @override
  String get adminTestimonialMoveDown => 'Move down';

  @override
  String get adminTestimonialEdit => 'Edit Quote';

  @override
  String get adminTestimonialQuote => 'Their words';

  @override
  String get adminTestimonialQuoteHelp =>
      'Exactly as they wrote it. Fix typos or shorten it only with their OK.';

  @override
  String get adminTestimonialName => 'Name shown';

  @override
  String get adminTestimonialRole => 'Role shown (optional)';

  @override
  String get adminTestimonialSource => 'Where it came from';

  @override
  String get adminTestimonialSourceUrl =>
      'Link to the original (optional, https://)';

  @override
  String get adminTestimonialConsent => 'What they agreed to, word for word';

  @override
  String get adminTestimonialConsentHelp =>
      'Paste their yes. A quote can\'t go live without it.';

  @override
  String get adminTestimonialAccount => 'Their Casama account email (optional)';

  @override
  String get adminTestimonialAccountHelp =>
      'Deleting that account withdraws the quote.';

  @override
  String get adminTestimonialRating => 'Stars (optional)';

  @override
  String get adminTestimonialNoRating => 'None';

  @override
  String get adminTestimonialIncentive => 'Label (optional)';

  @override
  String get adminTestimonialIncentiveHelp =>
      'Required when they got something for it, for example \"Received a discount\".';

  @override
  String get adminTestimonialPlaces => 'Where it shows';

  @override
  String get adminTestimonialState => 'State';

  @override
  String get adminTestimonialNotes => 'Notes (only owners see these)';

  @override
  String get adminTestimonialDelete => 'Delete';

  @override
  String get adminTestimonialDeleteTitle => 'Delete this quote for good?';

  @override
  String get adminTestimonialDeleteMessage =>
      'To take it down and keep the consent record, set it to Withdrawn instead.';

  @override
  String get testimonialStateLive => 'लाइव';

  @override
  String get testimonialStateDraft => 'ड्राफ़्ट';

  @override
  String get testimonialStateHidden => 'छिपा हुआ';

  @override
  String get testimonialStateWithdrawn => 'वापस लिया गया';

  @override
  String get testimonialPlaceSiteHome => 'casama.ai होम';

  @override
  String get testimonialPlaceSitePricing => 'casama.ai प्राइसिंग';

  @override
  String get testimonialPlaceAppPaywall => 'ऐप प्लान';

  @override
  String get testimonialPlaceAppSignin => 'ऐप साइन-इन';

  @override
  String get testimonialSourceEmail => 'ईमेल';

  @override
  String get testimonialSourceInApp => 'ऐप में';

  @override
  String get testimonialSourceOther => 'अन्य';

  @override
  String testimonialStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टार',
      one: '$count स्टार',
      zero: '0 स्टार',
    );
    return '$_temp0';
  }

  @override
  String get testimonialsLabel => 'Casama के बारे में लोग क्या कहते हैं';

  @override
  String get testimonialAskTitle => 'Casama पसंद आ रहा है?';

  @override
  String get testimonialAskSubtitle => 'एक वाक्य में बताएँ।';

  @override
  String get testimonialAskHint => 'आपको इसमें क्या पसंद है?';

  @override
  String testimonialAskConsent(String name) {
    return 'Casama मेरी बात को casama.ai और ऐप में $name के नाम से उद्धृत कर सकता है';
  }

  @override
  String get testimonialAskConsentAnonymous =>
      'Casama मेरी बात को casama.ai और ऐप में एक Casama उपयोगकर्ता के नाम से उद्धृत कर सकता है';

  @override
  String get testimonialAskSend => 'भेजें';

  @override
  String get testimonialAskNotNow => 'अभी नहीं';

  @override
  String get testimonialAskThanks => 'धन्यवाद! हम हर संदेश पढ़ते हैं।';

  @override
  String get communityTitle => 'समुदाय';

  @override
  String get communitySentence =>
      'Casama ओपन सोर्स है। यदि यह आपके लिए उपयोगी है, तो GitHub पर एक स्टार इसे खोजने में अन्य लोगों की मदद करता है।';

  @override
  String get communityStarOnGitHub => 'GitHub पर स्टार दें';

  @override
  String get communityDiscord => 'Discord';

  @override
  String get communityDiscordHelp =>
      'टीम और Casama उपयोग करने वाले अन्य लोगों से चैट करें';

  @override
  String get starAskTitle => 'GitHub पर Casama';

  @override
  String get starAskNotNow => 'अभी नहीं';

  @override
  String get starAskHeadline => 'Casama ओपन सोर्स है';

  @override
  String get starAskBody =>
      'ऐप्स की हर पंक्ति GitHub पर सभी के पढ़ने के लिए उपलब्ध है। यदि Casama आपके लिए उपयोगी है, तो वहाँ एक स्टार इसे खोजने में अन्य लोगों की मदद करता है।';

  @override
  String get starAskRepoLine => 'ऐप्स, SDKs, CLI और MCP सर्वर';

  @override
  String get starAskFootnote =>
      'GitHub खुलता है। स्टार देने के लिए मुफ़्त GitHub खाता ज़रूरी है।';

  @override
  String get cloudSignInTitle => 'अपने Casama खाते से साइन इन करें';

  @override
  String get cloudSignInBody =>
      'मुफ़्त पर्सनल संस्करण आपके Casama खाते से मिलता है। इस सर्वर पर केवल लाइसेंस जाता है; आपकी चैट यहीं रहती हैं।';

  @override
  String get cloudSignInEmail => 'ईमेल';

  @override
  String get cloudSignInSendCode => 'कोड भेजें';

  @override
  String get cloudSignInCode => 'ईमेल से मिला कोड';

  @override
  String get cloudSignInVerify => 'साइन इन करें';

  @override
  String cloudSignInCodeSent(String email) {
    return 'हमने $email पर एक कोड भेजा है। इसे यहाँ दर्ज करें।';
  }

  @override
  String get licenseSetupTitle => 'अपना मुफ़्त पर्सनल लाइसेंस पाएँ';

  @override
  String get licenseSetupBody =>
      'बॉट चलने से पहले इस सर्वर को लाइसेंस की ज़रूरत है। एक व्यक्ति के निजी उपयोग के लिए यह मुफ़्त है: अपने Casama खाते से साइन इन करें और लाइसेंस हर 30 दिनों में ऑनलाइन अपने आप रिन्यू हो जाता है।';

  @override
  String get licensePersonalButton => 'मुफ़्त पर्सनल लाइसेंस पाएँ';

  @override
  String get licensePersonalNote =>
      'पर्सनल: एक व्यक्ति, निजी उपयोग के लिए, आपके अपने कंप्यूटर या सर्वर पर।';

  @override
  String get licenseBusinessTitle => 'या बिज़नेस कुंजी दर्ज करें';

  @override
  String get licenseBusinessHint => 'अपनी लाइसेंस कुंजी पेस्ट करें';

  @override
  String get licenseBusinessSave => 'यह कुंजी उपयोग करें';

  @override
  String licenseBusinessPrices(
    String monthlyPrice,
    String yearlyMonthlyPrice,
    String email,
  ) {
    return 'काम पर या टीम के साथ Casama का उपयोग? बिज़नेस संस्करण प्रति सक्रिय उपयोगकर्ता $monthlyPrice प्रति माह है (वार्षिक बिलिंग पर $yearlyMonthlyPrice)। $email पर लिखें।';
  }

  @override
  String get licenseActivated => 'लाइसेंस सक्रिय है। आपके बॉट चल सकते हैं।';

  @override
  String get licenseOtherServer => 'कोई दूसरा सर्वर उपयोग करें';

  @override
  String get licenseRenew => 'रिन्यू करें';

  @override
  String get licenseRenewTitle => 'इस सर्वर का लाइसेंस रिन्यू करें';

  @override
  String licenseGraceBanner(String date) {
    return 'इस सर्वर का लाइसेंस समाप्त हो गया है। बॉट $date तक चलते रहेंगे; उससे पहले रिन्यू करें।';
  }

  @override
  String get licenseGraceBannerSoon =>
      'इस सर्वर का लाइसेंस समाप्त हो गया है। बॉट को चालू रखने के लिए इसे जल्द रिन्यू करें।';

  @override
  String get licenseExpiredBanner =>
      'इस सर्वर का लाइसेंस समाप्त हो चुका है, इसलिए नए बॉट रन रुके हुए हैं। आपका डेटा सुरक्षित है: साइन इन करना, पढ़ना और एक्सपोर्ट करना अब भी संभव है। बॉट फिर से शुरू करने के लिए रिन्यू करें।';

  @override
  String get licenseErrorRequired =>
      'इस सर्वर को पहले लाइसेंस की ज़रूरत है। मुफ़्त पर्सनल लाइसेंस पाएँ या बिज़नेस कुंजी दर्ज करें।';

  @override
  String licenseErrorSeats(String email) {
    return 'इस सर्वर के लाइसेंस की हर सीट भरी हुई है। अधिक लोगों के लिए बिज़नेस लाइसेंस ज़रूरी है: $email पर लिखें।';
  }

  @override
  String get licenseErrorExpired =>
      'इस सर्वर का लाइसेंस समाप्त हो चुका है, इसलिए नए बॉट रन रुके हुए हैं। आपका डेटा सुरक्षित है। बॉट फिर से शुरू करने के लिए लाइसेंस रिन्यू करें।';

  @override
  String get licenseEditionPersonal => 'पर्सनल';

  @override
  String get licenseEditionTrial => 'ट्रायल';

  @override
  String get licenseEditionBusiness => 'बिज़नेस';

  @override
  String get licenseFeatureSso => 'SSO';

  @override
  String get licenseFeatureAuditExport => 'ऑडिट एक्सपोर्ट';

  @override
  String get licenseFeatureAuditForwarding => 'ऑडिट फ़ॉरवर्डिंग';

  @override
  String get licenseFeatureRoles => 'एडवांस्ड रोल';

  @override
  String get setupLicenseTitle => 'मुफ़्त पर्सनल लाइसेंस';

  @override
  String get setupLicenseBody =>
      'इस सर्वर के लिए मुफ़्त पर्सनल लाइसेंस पाने हेतु अपने Casama खाते से साइन इन करें: एक व्यक्ति, निजी उपयोग। इसे बाद में भी किया जा सकता है।';

  @override
  String get setupLicenseSignIn => 'Casama से साइन इन करें';

  @override
  String get setupLicenseReady =>
      'मुफ़्त पर्सनल लाइसेंस आपके सर्वर के साथ आता है।';

  @override
  String setupLicenseReadyFor(String email) {
    return '$email के रूप में साइन इन। मुफ़्त पर्सनल लाइसेंस आपके सर्वर के साथ आता है।';
  }

  @override
  String get setupLicenseSkipped =>
      'अभी कोई लाइसेंस नहीं। शुरू होने पर आपका सर्वर लाइसेंस माँगता है।';

  @override
  String setupLicenseFailed(String error) {
    return 'पर्सनल लाइसेंस नहीं बन सका ($error)। शुरू होने पर आपका सर्वर लाइसेंस माँगता है।';
  }

  @override
  String get setupDockerMissingBodyWindows =>
      'Casama का सर्वर Docker Desktop के अंदर चलता है, जो एक मुफ़्त ऐप है और इसे आपके PC के बाकी हिस्सों से अलग रखने के लिए WSL 2 का उपयोग करता है।';

  @override
  String get setupDockerStep1Windows =>
      'डाउनलोड होने वाला इंस्टॉलर चलाएँ और “Use WSL 2” चालू रखें।';

  @override
  String localUpdateAvailable(String version) {
    return 'सर्वर अपडेट तैयार है: $version';
  }

  @override
  String get localUpdateButton => 'अपडेट करें';

  @override
  String get localUpdateLater => 'बाद में';

  @override
  String localUpdateTitle(String version) {
    return 'अपना सर्वर $version पर अपडेट करें';
  }

  @override
  String get localUpdateBody =>
      'पहले डेटाबेस का बैकअप लिया जाता है। यदि नया वर्ज़न शुरू न हो, तो आपका सर्वर अपने मौजूदा वर्ज़न पर वापस चला जाता है।';

  @override
  String localUpdateDone(String version) {
    return '$version पर अपडेट हो गया।';
  }

  @override
  String get localUpdateRolledBack =>
      'नया वर्ज़न शुरू नहीं हो सका, इसलिए आपका सर्वर अपने पिछले वर्ज़न पर वापस चला गया। कुछ भी नष्ट नहीं हुआ, और डेटाबेस का बैकअप सहेजा गया।';

  @override
  String localUpdateFailed(String detail) {
    return 'अपडेट विफल रहा: $detail';
  }

  @override
  String get adminSelfhost => 'Self-host Licenses';

  @override
  String get adminAboutSelfhost =>
      'Licenses for self-hosted servers, their daily check-ins, and business keys.';

  @override
  String get adminSelfhostSearch => 'Search by email or customer';

  @override
  String get adminSelfhostNone => 'No licenses yet.';

  @override
  String get adminSelfhostCreate => 'New Business Key';

  @override
  String get adminSelfhostCreateHelp =>
      'The key is shown once here and emailed to the address below.';

  @override
  String get adminSelfhostCustomer => 'Customer';

  @override
  String get adminSelfhostEmail => 'Email';

  @override
  String get adminSelfhostSeats => 'Seats';

  @override
  String get adminSelfhostExpires => 'Expires';

  @override
  String get adminSelfhostFeatures => 'Features';

  @override
  String get adminSelfhostOfflineKey => 'Offline key';

  @override
  String get adminSelfhostOfflineHelp =>
      'Never renews and isn\'t tied to one server. For annual contracts.';

  @override
  String get adminSelfhostCreated => 'Business key created';

  @override
  String get adminSelfhostCreatedOnce =>
      'Copy it now: it isn\'t shown again (it was also emailed).';

  @override
  String adminSelfhostIssuedOn(String date) {
    return 'Issued $date';
  }

  @override
  String adminSelfhostPaidUntil(String date) {
    return 'Paid until $date';
  }

  @override
  String adminSelfhostKeyUntil(String date) {
    return 'Key valid until $date';
  }

  @override
  String adminSelfhostRenewedAgo(String when) {
    return 'Renewed $when';
  }

  @override
  String adminSelfhostRevokedOn(String date) {
    return 'Revoked $date';
  }

  @override
  String adminSelfhostSeatsUsed(int used, int seats) {
    return '$used of $seats seats';
  }

  @override
  String get adminSelfhostLicensesStat => 'Licenses';

  @override
  String get adminSelfhostRenewalsDue => 'Renewals due in 30 days';

  @override
  String get adminSelfhostLoadMore => 'Load more licenses';

  @override
  String get adminSelfhostRevoke => 'Revoke';

  @override
  String adminSelfhostRevokeQuestion(String who) {
    return 'Revoke the license for $who?';
  }

  @override
  String get adminSelfhostRevokeHelp =>
      'Its server stops at its next daily check-in: new bot runs pause, and its data stays.';

  @override
  String get adminSelfhostRevokedDone => 'License revoked.';

  @override
  String get adminSelfhostRevoked => 'Revoked';

  @override
  String get adminSelfhostOffline => 'Offline';

  @override
  String get adminSelfhostNever => 'Never';

  @override
  String get adminSelfhostNeverCheckedIn => 'never checked in';

  @override
  String adminSelfhostCheckedIn(String when) {
    return 'checked in $when';
  }

  @override
  String adminSelfhostInstance(String id) {
    return 'server $id';
  }

  @override
  String adminSelfhostCounts(int members, int bots) {
    final intl.NumberFormat membersNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String membersString = membersNumberFormat.format(members);
    final intl.NumberFormat botsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String botsString = botsNumberFormat.format(bots);

    return '$membersString members, $botsString bots';
  }

  @override
  String get adminSelfhostAccount => 'Account or customer';

  @override
  String get adminSelfhostEditionColumn => 'Edition';

  @override
  String get adminSelfhostVersion => 'Engine version';

  @override
  String get adminSelfhostCheckin => 'Last check-in';

  @override
  String get adminSelfhostMembers => 'Members';

  @override
  String get adminSelfhostBots => 'Bots';

  @override
  String get adminGrowthSelfhost => 'Self-host';

  @override
  String get adminGrowthSelfhostActive => 'Active servers (24 h)';

  @override
  String get adminGrowthSelfhostNew => 'New installs (30 days)';

  @override
  String get adminGrowthSelfhostLapsed => 'Lapsed';

  @override
  String get adminGrowthSelfhostDaily => 'Active servers per day';

  @override
  String get adminGrowthSelfhostDailyHelp =>
      'Servers that made their daily license check-in each day (UTC), and new licenses.';

  @override
  String get adminGrowthSelfhostServers => 'Active servers';

  @override
  String get adminGrowthSelfhostNewInstalls => 'New installs';

  @override
  String get adminGrowthSelfhostByEdition => 'By edition';

  @override
  String adminGrowthSelfhostActiveOf(int active, int total) {
    final intl.NumberFormat activeNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String activeString = activeNumberFormat.format(active);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$activeString active of $totalString';
  }

  @override
  String get adminGrowthSelfhostByVersion =>
      'By engine version (active servers)';

  @override
  String adminGrowthSelfhostServersCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString servers',
      one: '1 server',
    );
    return '$_temp0';
  }

  @override
  String get shCloudTitle => 'Casama Cloud';

  @override
  String get shCloudScreenTitle => 'Casama Cloud मॉडल';

  @override
  String get shCloudPitch =>
      'Casama के मॉडल, कुंजियाँ संभालने की ज़रूरत नहीं। भुगतान Casama Cloud प्लान से।';

  @override
  String get shCloudTurnOn => 'चालू करें';

  @override
  String shCloudOnPaidBy(String workspace) {
    return 'चालू · $workspace से भुगतान';
  }

  @override
  String shCloudMemberState(String workspace) {
    return 'Casama Cloud, $workspace से भुगतान';
  }

  @override
  String get shCloudMemberOff =>
      'चालू नहीं है। केवल इस सर्वर के एडमिन ही इसे चालू कर सकते हैं।';

  @override
  String get shCloudManage => 'प्रबंधित करें';

  @override
  String get shCloudSignInBody =>
      'Casama Cloud मॉडल का भुगतान कौन करेगा यह चुनने के लिए अपने Casama खाते से साइन इन करें। आपके बॉट, चैट और मेमोरी इसी सर्वर पर रहते हैं।';

  @override
  String shCloudSignedInAs(String email) {
    return '$email के रूप में Casama Cloud में साइन इन';
  }

  @override
  String get shCloudOtherAccount => 'कोई दूसरा खाता उपयोग करें';

  @override
  String get shCloudContinue => 'जारी रखें';

  @override
  String get shCloudPayerTitle => 'भुगतान कौन करेगा?';

  @override
  String get shCloudPayerBody =>
      'Casama Cloud मॉडल का भुगतान उस Casama Cloud वर्कस्पेस से होता है जो आपका अपना है या जिसकी ज़िम्मेदारी आपके पास है। इसका प्लान, शामिल उपयोग और दैनिक सीमा, इसके दूसरे सभी इस्तेमाल के साथ साझा होते हैं।';

  @override
  String get shCloudPayerNone =>
      'आपके पास अभी चलाने के लिए कोई Casama Cloud वर्कस्पेस नहीं है। भुगतान करने के लिए एक वर्कस्पेस बनाएँ; यह खाली शुरू होता है।';

  @override
  String get shCloudCreateWorkspace => 'एक बनाएँ';

  @override
  String shCloudWorkspaceNamed(String name) {
    return '$name का वर्कस्पेस';
  }

  @override
  String get shCloudNoPlan => 'अभी कोई प्लान नहीं';

  @override
  String shCloudCovered(String plan) {
    return 'आपका $plan प्लान इसे कवर करता है।';
  }

  @override
  String get shCloudPlanTitle => 'एक प्लान चुनें';

  @override
  String get shCloudPlanBody =>
      'Casama Cloud मॉडल किसी भी Casama Cloud प्लान के साथ आते हैं: Cloud जैसा ही शामिल उपयोग, दैनिक सीमा और टॉप-अप। सेल्फ़-होस्टिंग के लिए कोई अलग शुल्क नहीं।';

  @override
  String get shCloudTryFirst => 'पहले आज़माएँ';

  @override
  String shCloudTryFirstBody(String amount) {
    return 'आज़माने के लिए मुफ़्त उपयोग: लगभग $amount के संदेश, प्रति Casama खाता एक बार। कुछ खरीदना नहीं।';
  }

  @override
  String get shCloudTrialUsed =>
      'इस Casama खाते पर आज़माने के लिए मुफ़्त उपयोग समाप्त हो चुका है। जारी रखने के लिए एक प्लान चुनें।';

  @override
  String get shCloudIntervalWeek => 'साप्ताहिक';

  @override
  String get shCloudIntervalMonth => 'मासिक';

  @override
  String get shCloudIntervalYear => 'वार्षिक';

  @override
  String get shCloudWaitingForPlan =>
      'अपने ब्राउज़र में भुगतान पूरा करें। प्लान आते ही यह स्क्रीन अपने आप आगे बढ़ेगी।';

  @override
  String get shCloudWaitingTimedOut =>
      'प्लान अभी तक नहीं आया है। भुगतान दिखने में कुछ मिनट लग सकते हैं।';

  @override
  String get shCloudCheckAgain => 'फिर से जाँचें';

  @override
  String get shCloudGiftCode => 'गिफ़्ट कोड है?';

  @override
  String get shCloudGiftCodeLabel => 'गिफ़्ट कोड';

  @override
  String get shCloudRedeem => 'रिडीम करें';

  @override
  String get shCloudNoWayToBuy =>
      'इस ऐप में प्लान नहीं खरीदे जा सकते। इसी खाते से casama.ai पर प्लान खरीदें, फिर यहाँ फिर से जाँचें।';

  @override
  String get shCloudPurchasePending =>
      'आपकी खरीदारी मंज़ूरी की प्रतीक्षा में है। पूरा होते ही यह आगे बढ़ेगा।';

  @override
  String get shCloudPurchaseFailed =>
      'खरीदारी पूरी नहीं हो सकी। कोई शुल्क नहीं लिया गया।';

  @override
  String get shCloudConnecting =>
      'इस सर्वर को Casama Cloud से जोड़ा जा रहा है…';

  @override
  String get shCloudLoading => 'लोड हो रहा है…';

  @override
  String get shCloudReviewTitle => 'चालू करने से पहले जाँचें';

  @override
  String get shCloudReviewPays => 'भुगतान कौन करता है';

  @override
  String shCloudReviewPaysLine(String plan, String workspace, String email) {
    return '$workspace ($email) पर $plan';
  }

  @override
  String shCloudReviewTrialLine(String workspace, String email) {
    return '$workspace ($email) पर आज़माने के लिए मुफ़्त उपयोग';
  }

  @override
  String get shCloudReviewBots => 'कौन-से बॉट स्विच होंगे';

  @override
  String get shCloudReviewAll => 'सभी बॉट';

  @override
  String get shCloudReviewNoKey =>
      'केवल वे बॉट जिनके पास काम करने वाली कुंजी नहीं है';

  @override
  String get shCloudReviewPick => 'बॉट चुनें';

  @override
  String get shCloudReviewNoBots =>
      'इस सर्वर पर अभी कोई बॉट नहीं है। नए बॉट Casama Cloud का उपयोग कर सकते हैं।';

  @override
  String get shCloudReviewDefault => 'नए बॉट भी Casama Cloud का उपयोग करते हैं';

  @override
  String shCloudFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String shCloudToCloud(String model) {
    return '$model (Casama Cloud)';
  }

  @override
  String get shCloudCloudModel => 'Casama Cloud का मॉडल';

  @override
  String get shCloudNoKeyYet => 'कोई काम करने वाली कुंजी नहीं';

  @override
  String shCloudStepDown(String from) {
    return '$from के मुकाबले जवाब छोटे या कम सोचे-समझे हो सकते हैं। पहले एक बॉट पर आज़माएँ।';
  }

  @override
  String get shCloudReviewJobs => 'मेमोरी, इमेज और आवाज़';

  @override
  String get shCloudJobMemory => 'मेमोरी खोज';

  @override
  String get shCloudJobImages => 'इमेज';

  @override
  String get shCloudJobTts => 'ज़ोर से पढ़ना';

  @override
  String get shCloudJobStt => 'डिक्टेशन';

  @override
  String get shCloudJobOwnKey => 'आपकी अपनी कुंजी';

  @override
  String get shCloudJobMemoryOptIn =>
      'मेमोरी के लिए भी Casama Cloud का उपयोग करें';

  @override
  String get shCloudJobMemoryOptInHelp =>
      'बैकग्राउंड में मेमोरी फिर से इंडेक्स हो रही है; इस बीच खोज काम करती रहती है।';

  @override
  String get shCloudJobLiveNote =>
      'लाइव वॉइस, फ़ोन कॉल और वीडियो आपकी अपनी कुंजियों का उपयोग करते रहते हैं।';

  @override
  String get shCloudWhatGoes => 'Casama Cloud पर क्या जाता है';

  @override
  String get shCloudReviewPrivacy =>
      'मॉडल को भेजे जाने वाले संदेश Casama Cloud से होकर गुज़रते हैं और सहेजे नहीं जाते। उपयोग (मॉडल, टोकन, लागत) आपके Cloud बिल पर दिखता है। बॉट, चैट, मेमोरी, फ़ाइलें और कंप्यूटर इसी सर्वर पर रहते हैं।';

  @override
  String get shCloudWhatGoesLink => 'यह सर्वर क्या भेजता है';

  @override
  String get shCloudFallback =>
      'अगर Casama Cloud का कोटा खत्म हो जाए या वह पहुँच से बाहर हो, तो मेरी अपनी कुंजी उपयोग करें';

  @override
  String get shCloudFallbackHelp =>
      'आपकी अपनी कुंजी से मिलने वाले हर जवाब पर ऐसा लिखा होता है।';

  @override
  String shCloudSeatsNote(int used, String plan, int seats) {
    final intl.NumberFormat usedNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String usedString = usedNumberFormat.format(used);
    final intl.NumberFormat seatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String seatsString = seatsNumberFormat.format(seats);

    return '$usedString लोग इस सर्वर का उपयोग करते हैं और $plan प्लान $seatsString सीटें कवर करता है। हर अतिरिक्त व्यक्ति का बिल Casama Cloud के अतिरिक्त-व्यक्ति मूल्य पर लिया जाता है।';
  }

  @override
  String get shCloudApply => 'Casama Cloud चालू करें';

  @override
  String get shCloudPickOne =>
      'कम से कम एक बॉट चुनें, या नए बॉट को इसका उपयोग करने दें।';

  @override
  String get shCloudPolicyTitle => 'कौन उपयोग कर सकता है';

  @override
  String get shCloudPolicyEveryone => 'इस सर्वर पर हर कोई';

  @override
  String get shCloudPolicyChosen => 'केवल चुने हुए लोग';

  @override
  String shCloudPolicyChosenCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString लोग चुने गए',
      one: '$countString व्यक्ति चुना गया',
      zero: 'अभी किसी को नहीं चुना गया',
    );
    return '$_temp0';
  }

  @override
  String get shCloudDailyLimit => 'प्रति व्यक्ति दैनिक सीमा';

  @override
  String get shCloudNoLimit => 'कोई सीमा नहीं';

  @override
  String shCloudDailyLimitValue(String amount) {
    return 'प्रतिदिन $amount';
  }

  @override
  String get shCloudPolicySaved => 'सहेजा गया';

  @override
  String get shCloudDoneTitle => 'Casama Cloud चालू है';

  @override
  String shCloudDoneBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बॉट अब Casama Cloud का उपयोग करते हैं।',
      one: '$countString बॉट अब Casama Cloud का उपयोग करता है।',
      zero: 'नए बॉट Casama Cloud का उपयोग करते हैं।',
    );
    return '$_temp0 उपयोग इस सर्वर की उपयोग स्क्रीन पर और आपके Cloud बिल पर दिखता है।';
  }

  @override
  String shCloudSayHi(String bot) {
    return '$bot को नमस्ते कहें';
  }

  @override
  String get shCloudDone => 'हो गया';

  @override
  String get shCloudUsageTitle => 'उपयोग';

  @override
  String shCloudIncludedLeft(String amount) {
    return 'इस महीने के शामिल उपयोग में से $amount बचा है';
  }

  @override
  String shCloudToday(String spend, String cap) {
    return 'आज: $cap में से $spend';
  }

  @override
  String shCloudTodayNoCap(String spend) {
    return 'आज: $spend';
  }

  @override
  String shCloudCredits(String amount) {
    return '$amount क्रेडिट';
  }

  @override
  String shCloudTrialLeft(String amount) {
    return 'आज़माने के लिए मुफ़्त उपयोग में से $amount बचा है';
  }

  @override
  String get shCloudPriceNote =>
      'Casama Cloud द्वारा लिए जाने वाले मूल्य पर। यही कॉल आपके Cloud बिल पर इस सर्वर के नाम से दिखते हैं।';

  @override
  String shCloudYourToday(String spend, String limit) {
    return 'आपका आज का खर्च: $limit में से $spend';
  }

  @override
  String get shCloudWarnIncluded =>
      'Casama Cloud ने इस महीने के शामिल उपयोग का 80% उपयोग कर लिया है।';

  @override
  String get shCloudWarnDaily =>
      'Casama Cloud ने आज की सीमा का 80% उपयोग कर लिया है।';

  @override
  String get shCloudTopUp => 'टॉप-अप करें';

  @override
  String get shCloudUseOwnKey => 'मेरी अपनी कुंजी उपयोग करें';

  @override
  String get shCloudStopOutOfCredits =>
      'इस महीने के लिए Casama Cloud का उपयोग समाप्त हो गया है।';

  @override
  String shCloudStopDailyCap(String time) {
    return 'आज की Casama Cloud सीमा समाप्त हो गई है। यह $time को रीसेट होती है।';
  }

  @override
  String get shCloudStopDailyCapSoon =>
      'आज की Casama Cloud सीमा समाप्त हो गई है। यह कल रीसेट होती है।';

  @override
  String shCloudStopPlanRequired(String workspace) {
    return 'Casama Cloud को $workspace पर एक प्लान की ज़रूरत है।';
  }

  @override
  String shCloudStopPlanEnded(String workspace) {
    return '$workspace पर Casama Cloud प्लान समाप्त हो गया।';
  }

  @override
  String shCloudStopSeats(String workspace) {
    return '$workspace का प्लान यहाँ Casama Cloud का उपयोग करने वाले सभी लोगों को कवर नहीं करता।';
  }

  @override
  String get shCloudStopMemberLimit =>
      'आप इस सर्वर पर आज की Casama Cloud सीमा तक पहुँच चुके हैं।';

  @override
  String get shCloudStopMemberNotAllowed =>
      'आपके एडमिन ने आपके लिए Casama Cloud चालू नहीं किया है।';

  @override
  String get shCloudStopDisconnected =>
      'Casama Cloud इस सर्वर से डिस्कनेक्ट हो गया था।';

  @override
  String get shCloudStopUnreachable =>
      'अभी Casama Cloud तक नहीं पहुँचा जा सकता। फिर से कोशिश की जा रही है।';

  @override
  String get shCloudSeePlans => 'प्लान देखें';

  @override
  String get shCloudRenew => 'रिन्यू करें';

  @override
  String get shCloudAskAdmin => 'एडमिन से पूछें';

  @override
  String get shCloudAskAdminBody =>
      'केवल इस सर्वर के एडमिन ही Casama Cloud को बदल सकते हैं। उनमें से किसी से पूछें; ठीक होते ही बॉट और रूटीन अपने आप आगे बढ़ जाते हैं।';

  @override
  String get shCloudReconnect => 'फिर से कनेक्ट करें';

  @override
  String get shCloudFallbackActive =>
      'इस बीच आपकी अपनी कुंजी जवाब दे रही है, और हर जवाब पर ऐसा लिखा होता है।';

  @override
  String get shCloudUseOwnKeyTitle => 'इस बीच अपनी खुद की कुंजी उपयोग करें?';

  @override
  String get shCloudUseOwnKeyBody =>
      'जब तक Casama Cloud जवाब नहीं दे सकता, बॉट आपकी अपनी कुंजी से जवाब देते हैं, और ऐसे हर जवाब पर लिखा होता है। इस स्क्रीन पर इसे कभी भी बंद किया जा सकता है।';

  @override
  String get shCloudAddKeyFirst =>
      'पहले मॉडल स्क्रीन पर अपनी खुद की एक कुंजी जोड़ें।';

  @override
  String get shCloudRoutinesWait =>
      'रूटीन इंतज़ार करते हैं और ठीक होने पर अपने आप आगे बढ़ते हैं।';

  @override
  String shCloudMemoryCatchingUp(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'मेमोरी अपडेट हो रही है: $totalString में से $doneString';
  }

  @override
  String get shCloudMemoryCatchingUpHelp =>
      'जो मेमोरी अभी तक फिर से इंडेक्स नहीं हुई हैं, उनके लिए खोज शब्दों का उपयोग करती है।';

  @override
  String shCloudMemberNotice(String workspace) {
    return 'मॉडल को भेजे जाने वाले संदेश अब Casama Cloud से होकर गुज़रते हैं, जिसका भुगतान $workspace करता है।';
  }

  @override
  String get shCloudGotIt => 'ठीक है';

  @override
  String shCloudChipPaidBy(String workspace) {
    return '$workspace से भुगतान';
  }

  @override
  String get shCloudPaidBy => 'भुगतान करने वाला';

  @override
  String get shCloudChangePayer => 'बदलें';

  @override
  String get shCloudChangeBots => 'बॉट बदलें';

  @override
  String get shCloudFallbackSection => 'जब Casama Cloud जवाब न दे सके';

  @override
  String get shCloudTurnOff => 'बंद करें';

  @override
  String get shCloudOffTitle => 'Casama Cloud बंद करें?';

  @override
  String get shCloudOffBody =>
      'ये बॉट अपनी पिछली कुंजी पर लौट जाते हैं, अगर वह अब भी काम करती है, वरना वर्कस्पेस की डिफ़ॉल्ट कुंजी पर। बाकी कुछ नहीं बदलता, और आप इसे कभी भी फिर से चालू कर सकते हैं।';

  @override
  String get shCloudOffBotsNone =>
      'अभी कोई बॉट Casama Cloud का उपयोग नहीं कर रहा है।';

  @override
  String get shCloudOffDoneTitle => 'Casama Cloud बंद है';

  @override
  String shCloudOffBackTo(String key) {
    return '$key पर वापस';
  }

  @override
  String get shCloudOffNeedsKey => 'कुंजी ज़रूरी है';

  @override
  String get shCloudAddKey => 'कुंजी जोड़ें';

  @override
  String get shCloudSignInAgain =>
      'आपका Casama Cloud साइन-इन समाप्त हो गया। जारी रखने के लिए फिर से साइन इन करें।';

  @override
  String get cloudAccountSection => 'Casama Cloud खाता';

  @override
  String cloudAccountRow(String email) {
    return '$email के रूप में साइन इन';
  }

  @override
  String get cloudAccountRowHelp =>
      'इस सर्वर के लाइसेंस और Casama Cloud मॉडल के लिए उपयोग होता है';

  @override
  String get cloudAccountSignOut => 'Casama Cloud से साइन आउट करें';

  @override
  String get cloudAccountSignOutBody =>
      'यह डिवाइस आपका Casama Cloud साइन-इन भूल जाता है। यह सर्वर, इसका लाइसेंस और Casama Cloud मॉडल काम करते रहते हैं।';

  @override
  String get cloudAccountDelete => 'Casama Cloud खाता हटाएँ';

  @override
  String get cloudAccountDeleteHelp =>
      'Casama Cloud पर आपका खाता हटाता है। यह सर्वर और इसका डेटा बने रहते हैं।';

  @override
  String cloudAccountDeleteConfirm(String email) {
    return 'अपना Casama Cloud खाता हटाने के लिए $email टाइप करें। जिन Cloud वर्कस्पेस के आप अकेले ओनर हैं, वे भी इसके साथ हट जाते हैं, और जिन सर्वरों का भुगतान वे करते हैं उन पर Casama Cloud मॉडल रुक जाते हैं। वेब पर खरीदा गया प्लान अपने आप रद्द हो जाता है। App Store या Google Play में खरीदा गया प्लान अपने आप रद्द नहीं होता: उसे उस स्टोर में रद्द करें।';
  }

  @override
  String cloudAccountDeleted(String date) {
    return 'आपका Casama Cloud खाता हटा दिया गया है। इसका डेटा $date को हमेशा के लिए हटा दिया जाएगा।';
  }

  @override
  String get wsMoveSettingsToCloud => 'Casama Cloud पर ले जाएँ';

  @override
  String get wsMoveSettingsToServer => 'मेरे अपने सर्वर पर ले जाएँ';

  @override
  String get wsMoveSettingsHelp =>
      'इस वर्कस्पेस के बॉट, चैट, मेमोरी और फ़ाइलें किसी दूसरे सर्वर पर ले जाएँ';

  @override
  String get wsMoveTitle => 'यह वर्कस्पेस स्थानांतरित करें';

  @override
  String get wsMoveIntro =>
      'सब कुछ साथ आता है: बॉट, चैट, मेमोरी, रूटीन, फ़ाइलें और कंप्यूटर। वहाँ पहुँचने के बाद, यह कॉपी पढ़ने योग्य रहती है लेकिन काम करना बंद कर देती है।';

  @override
  String get wsMoveCloudOption => 'Casama Cloud पर ले जाएँ';

  @override
  String get wsMoveCloudOptionHelp =>
      'अपने Casama खाते से साइन इन करें और चुनें कि यह कहाँ जाए।';

  @override
  String get wsMoveServerOption => 'मेरे अपने सर्वर पर ले जाएँ';

  @override
  String get wsMoveServerOptionHelp =>
      'उस सर्वर पर, सेटिंग्स › वर्कस्पेस यहाँ लाएँ खोलें और उसका मूव कोड कॉपी करें।';

  @override
  String get wsMoveInstallServer => 'Casama सर्वर इंस्टॉल करें';

  @override
  String get wsMoveInstallServerHelp =>
      'अभी कोई सर्वर नहीं? पहले इस कंप्यूटर पर एक चलाएँ।';

  @override
  String get wsMoveReceiveOption => 'वर्कस्पेस यहाँ लाएँ';

  @override
  String get wsMoveReceiveOptionHelp =>
      'इस वर्कस्पेस के लिए मूव कोड पाएँ, जिसे उस सर्वर पर उपयोग किया जाएगा जहाँ दूसरा वर्कस्पेस अभी है।';

  @override
  String get wsMoveOwnerOnly =>
      'केवल वर्कस्पेस के ओनर ही इसे स्थानांतरित कर सकते हैं।';

  @override
  String get wsMoveCloudPickTitle => 'इसे कहाँ जाना चाहिए?';

  @override
  String get wsMoveCloudNew => 'एक नया वर्कस्पेस';

  @override
  String wsMoveCloudNewHelp(String name) {
    return 'Casama Cloud पर खाली शुरू होता है, नाम $name।';
  }

  @override
  String get wsMoveCloudExistingHelp =>
      'स्थानांतरित आइटम वहाँ मौजूद चीज़ों के बगल में जाते हैं। टकराने वाले नामों में “(moved)” जुड़ जाता है।';

  @override
  String get wsMoveServerTitle => 'अपने खुद के सर्वर पर ले जाएँ';

  @override
  String get wsMoveServerAddress => 'सर्वर का पता';

  @override
  String get wsMoveServerCode => 'मूव कोड';

  @override
  String get wsMoveCheckButton => 'जाँचें';

  @override
  String get wsMoveReceiveTitle => 'वर्कस्पेस यहाँ लाएँ';

  @override
  String wsMoveReceiveBody(String time, String name) {
    return 'वर्कस्पेस अभी जिस सर्वर पर है, वहाँ सेटिंग्स › मेरे अपने सर्वर पर ले जाएँ खोलें और यह पता व कोड दर्ज करें। यह कोड $time तक एक बार काम करता है, और सब कुछ $name में लाता है।';
  }

  @override
  String get wsMoveReceiveAddress => 'इस सर्वर का पता';

  @override
  String get wsMoveReceiveCode => 'मूव कोड';

  @override
  String get wsMoveCopy => 'कॉपी करें';

  @override
  String get wsMoveCopied => 'कॉपी किया गया';

  @override
  String get wsMoveCheckTitle => 'स्थानांतरण के लिए तैयार';

  @override
  String wsMoveCheckTo(String name) {
    return '$name पर';
  }

  @override
  String wsMoveCheckSize(String size, int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString मिनट',
      one: '$minutesString मिनट',
      zero: '0 मिनट',
    );
    return 'कॉपी करने के लिए $size, लगभग $_temp0';
  }

  @override
  String wsMoveCheckPause(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString मिनट',
      one: '$minutesString मिनट',
      zero: '0 मिनट',
    );
    return 'अंत के पास, बॉट लगभग $_temp0 के लिए रुकते हैं, फिर वहाँ आगे बढ़ते हैं।';
  }

  @override
  String get wsMoveCheckLongPause => 'यह लंबा विराम है। कोई शांत समय चुनें।';

  @override
  String get wsMoveCheckComes => 'क्या-क्या साथ आता है';

  @override
  String wsMoveCountBots(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString बॉट',
      one: '$nString बॉट',
      zero: '0 बॉट',
    );
    return '$_temp0';
  }

  @override
  String wsMoveCountChats(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString चैट',
      one: '$nString चैट',
      zero: '0 चैट',
    );
    return '$_temp0';
  }

  @override
  String wsMoveCountMemories(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString मेमोरी',
      one: '$nString मेमोरी',
      zero: '0 मेमोरी',
    );
    return '$_temp0';
  }

  @override
  String wsMoveCountRoutines(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString रूटीन',
      one: '$nString रूटीन',
      zero: '0 रूटीन',
    );
    return '$_temp0';
  }

  @override
  String wsMoveCountFiles(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString फ़ाइलें',
      one: '$nString फ़ाइल',
      zero: '0 फ़ाइल',
    );
    return '$_temp0';
  }

  @override
  String wsMoveCountComputers(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString कंप्यूटर',
      one: '$nString कंप्यूटर',
      zero: '0 कंप्यूटर',
    );
    return '$_temp0';
  }

  @override
  String wsMoveCountPeople(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString लोग',
      one: '$nString व्यक्ति',
      zero: '0 लोग',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveCheckAfter => 'बाद में किसमें आपकी ज़रूरत होगी';

  @override
  String wsMoveReconnect(String names) {
    return 'वहाँ इन ऐप्स में फिर से साइन इन करें: $names';
  }

  @override
  String wsMoveInvites(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString लोगों को',
      one: '$nString व्यक्ति को',
      zero: '0 लोगों को',
    );
    return '$_temp0 ईमेल इनवाइट मिलता है';
  }

  @override
  String chatMovedAuthorInvited(String name) {
    return '$name (आमंत्रित)';
  }

  @override
  String get wsMoveChatgptPlans =>
      'ChatGPT प्लान यहीं रह जाते हैं। वहाँ फिर से ChatGPT में साइन इन करें।';

  @override
  String wsMoveComputersNote(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString कंप्यूटर',
      one: '$nString कंप्यूटर',
      zero: '0 कंप्यूटर',
    );
    return '$_temp0 वहाँ अपने होम फ़ोल्डर को रीस्टोर करके नए सिरे से शुरू होते हैं।';
  }

  @override
  String get wsMoveResetNote =>
      'मंज़ूरियाँ, पूरा एक्सेस और डिवाइस एक्सेस नए सर्वर के डिफ़ॉल्ट से शुरू होते हैं।';

  @override
  String get wsMoveBringKeys => 'मेरी कुंजियाँ साथ लाएँ';

  @override
  String wsMoveBringKeysHelp(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$nString कुंजियाँ साथ जाती हैं, इस तरह सीलबंद कि केवल नया सर्वर ही उन्हें पढ़ सके।',
      one:
          '$nString कुंजी साथ जाती है, इस तरह सीलबंद कि केवल नया सर्वर ही उन्हें पढ़ सके।',
      zero: '0 कुंजियाँ साथ जाती हैं',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveNoKeysHelp =>
      'वहाँ आपको मॉडल और चैट ऐप की कुंजियाँ फिर से जोड़नी होंगी।';

  @override
  String get wsMoveDoesntFit => 'यह वर्कस्पेस वहाँ के प्लान में फ़िट नहीं होता';

  @override
  String wsMoveNeedsPlan(String plan) {
    return '$plan इसमें फ़िट होता है। Casama Cloud पर इसे चुनें, फिर फिर से जाँचें।';
  }

  @override
  String wsMoveOverLine(String what, String have, String limit) {
    return '$what: $limit में से $have';
  }

  @override
  String get wsMoveOverPeople => 'लोग';

  @override
  String get wsMoveOverBots => 'बॉट';

  @override
  String get wsMoveOverComputers => 'कंप्यूटर';

  @override
  String get wsMoveOverStorage => 'स्टोरेज';

  @override
  String get wsMoveUpdateSource =>
      'पहले इस सर्वर को अपडेट करें। यह उस सर्वर से पुराना है जिस पर स्थानांतरण हो रहा है।';

  @override
  String get wsMoveUpdateTarget =>
      'जिस सर्वर पर स्थानांतरण हो रहा है, उसे पहले अपडेट की ज़रूरत है।';

  @override
  String get wsMoveStart => 'स्थानांतरण शुरू करें';

  @override
  String get wsMoveCheckAgain => 'फिर से जाँचें';

  @override
  String get wsMoveProgressTitle => 'ले जाया जा रहा है';

  @override
  String get wsMoveStepStarting => 'तैयारी हो रही है';

  @override
  String get wsMoveStepCopying =>
      'सब कुछ चालू रहते हुए फ़ाइलें कॉपी हो रही हैं';

  @override
  String get wsMoveStepPausing =>
      'आख़िरी बदलाव कॉपी करने के लिए बॉट को रोका जा रहा है';

  @override
  String get wsMoveStepFinishing => 'चैट, मेमोरी और सेटिंग्स भेजी जा रही हैं';

  @override
  String get wsMoveStepImporting => 'नया सर्वर इसे अंदर ला रहा है';

  @override
  String wsMoveProgressBytes(String done, String total) {
    return '$total में से $done';
  }

  @override
  String get wsMoveProgressLeave =>
      'ऐप बंद किया जा सकता है। स्थानांतरण जारी रहता है, और पूरा होने पर आपको सूचना मिलती है।';

  @override
  String get wsMoveFailedTitle => 'स्थानांतरण रुक गया';

  @override
  String get wsMoveFailedBody =>
      'यहाँ कुछ नहीं बदला: यह वर्कस्पेस काम करता रहता है।';

  @override
  String get wsMoveTryAgain => 'फिर से कोशिश करें';

  @override
  String get wsMoveNewCodeNeeded =>
      'फिर से कोशिश करने के लिए, एक नया मूव कोड पाएँ।';

  @override
  String get wsMoveDoneTitle => 'ले जाया गया';

  @override
  String wsMoveDoneBody(String server) {
    return 'सब कुछ $server पर पहुँच गया।';
  }

  @override
  String get wsMoveDoneNeeds => 'वहाँ कुछ चीज़ों में आपकी ज़रूरत है:';

  @override
  String get wsMoveOpenThere => 'इसे वहाँ खोलें';

  @override
  String wsMoveAfterReconnect(String name) {
    return '$name में फिर से साइन इन करें';
  }

  @override
  String wsMoveAfterInvited(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString लोगों को',
      one: '$nString व्यक्ति को',
      zero: '0 लोगों को',
    );
    return '$_temp0 ईमेल से इनवाइट किया गया';
  }

  @override
  String wsMoveAfterChatApp(String name) {
    return '$name को फिर से कनेक्ट करें';
  }

  @override
  String wsMoveAfterWebhook(String name) {
    return '$name के प्रेषक को नया वेबहुक पता दें';
  }

  @override
  String wsMoveAfterForward(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString दिनों',
      one: '$nString दिन',
      zero: '0 दिनों',
    );
    return 'यहाँ अब भी भेजे जाने वाले वेबहुक $_temp0 तक आगे भेजे जाते हैं।';
  }

  @override
  String wsMoveAfterReset(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString बॉट',
      one: '$nString बॉट',
      zero: '0 बॉट',
    );
    return '$_temp0 के लिए मंज़ूरियाँ जाँचें';
  }

  @override
  String wsMoveAfterCloudModels(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString बॉट',
      one: '$nString बॉट',
      zero: '0 बॉट',
    );
    return '$_temp0 के लिए सेटिंग्स में Casama Cloud मॉडल कनेक्ट करें, या कोई दूसरा मॉडल चुनें';
  }

  @override
  String get wsMoveAfterKeys => 'वहाँ अपनी मॉडल कुंजियाँ जोड़ें';

  @override
  String wsMoveAfterRenamed(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString आइटम का नाम बदलकर “(moved)” कर दिया गया',
      one: '$nString आइटम का नाम बदलकर “(moved)” कर दिया गया',
      zero: '0 आइटम का नाम बदला गया',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveAfterReindex =>
      'मेमोरी खोज कुछ मिनटों में अपडेट हो जाती है।';

  @override
  String get wsMoveAfterNothing => 'और कुछ करने को नहीं है।';

  @override
  String get wsMoveSubTitle => 'आपकी सदस्यताएँ';

  @override
  String get wsMoveSubToCloud =>
      'Casama Cloud पर बॉट आपके Cloud प्लान पर चलते हैं। यदि आपने इस सर्वर के लिए बिज़नेस लाइसेंस का भुगतान किया है, तो ज़रूरत न रहने पर इसे रद्द कर दें।';

  @override
  String get wsMoveSubFromCloud =>
      'आपका Casama Cloud प्लान रिन्यू होता रहता है। अपने खुद के सर्वर पर सब सेट हो जाने के बाद इसे रद्द कर दें।';

  @override
  String get wsMoveSubManage => 'प्लान प्रबंधित करें';

  @override
  String get wsMovedTitle => 'यह वर्कस्पेस स्थानांतरित हो गया';

  @override
  String get wsMovedBodyCloud =>
      'यह अब Casama Cloud पर है। आगे बढ़ने के लिए वहाँ साइन इन करें। यह कॉपी केवल पढ़ने के लिए है।';

  @override
  String wsMovedBodyServer(String host) {
    return 'यह अब $host पर है। आगे बढ़ने के लिए वहाँ साइन इन करें। यह कॉपी केवल पढ़ने के लिए है।';
  }

  @override
  String get wsMovedSignInCloud => 'Casama Cloud में साइन इन करें';

  @override
  String wsMovedOpenServer(String host) {
    return '$host खोलें';
  }

  @override
  String get wsMovedViewOld => 'पुरानी कॉपी देखें';

  @override
  String get languageDevice => 'डिवाइस की भाषा';

  @override
  String get shortcutQuickAsk => 'तुरंत पूछें';

  @override
  String shortcutAskBot(String name) {
    return '$name से पूछें';
  }

  @override
  String shortcutRunRoutine(String name) {
    return '$name चलाएँ';
  }

  @override
  String get settingsWordsWorkspace =>
      'वर्कस्पेस स्विच बदलें टीम संगठन भूमिका workspace switch change team organization org role';

  @override
  String get settingsWordsAboutYou =>
      'प्रोफ़ाइल नाम फ़ोटो तस्वीर अवतार सर्वनाम मेरे बारे में जवाब शैली तथ्य मेमोरी profile name photo picture avatar pronouns about me reply style facts memory';

  @override
  String get settingsWordsPeople =>
      'सदस्य इनवाइट टीम उपयोगकर्ता एडमिन भूमिकाएँ इनवाइट लिंक कोड जुड़ें हटाएँ members invite team users admins roles invite link code join remove';

  @override
  String get settingsWordsWorkspaceSettings =>
      'वर्कस्पेस नाम आइकन लोगो एन्क्रिप्शन मेमोरी भुगतान stripe कार्ड पासवर्ड मैनेजर बॉट से बॉट chrome एक्सटेंशन गैलरी पूरा एक्सेस अनुमतियाँ मंज़ूरियाँ पूछें बाईपास workspace name icon logo encryption memory payments stripe card password managers bot to bot chrome extension gallery full access permissions approvals ask bypass';

  @override
  String get settingsWordsSettingsDomains =>
      'डोमेन वेबसाइट कस्टम dns खरीदें कनेक्ट साइटें domain website custom dns buy connect sites';

  @override
  String get settingsWordsUsage =>
      'लागत खर्च पैसा क्रेडिट टोकन सीमाएँ cost spend spending money credits tokens limits';

  @override
  String get settingsWordsBilling =>
      'प्लान सदस्यता अपग्रेड pro plus max भुगतान चालान कार्ड प्राइसिंग plan subscription upgrade pro plus max payment invoice card pricing';

  @override
  String get settingsWordsInviteFriends =>
      'रेफ़रल बोनस इनाम शेयर referral credit reward share';

  @override
  String get settingsWordsAdminConsole => 'एडमिन कंसोल admin console';

  @override
  String get settingsWordsAppearance =>
      'थीम डार्क मोड लाइट मोड रात रंग फ़ॉन्ट टेक्स्ट आकार बैकग्राउंड वॉलपेपर लुक शैली थीम्स प्रभाव गति एनीमेशन हैप्टिक्स वाइब्रेशन प्रतिक्रिया ट्रैकपैड theme dark mode light mode night colors colours fonts font text size background wallpaper look style themes effects motion animations haptics vibration vibrate feedback trackpad';

  @override
  String get settingsWordsQuietHours =>
      'डू नॉट डिस्टर्ब dnd नींद म्यूट साइलेंस सूचनाएँ शेड्यूल do not disturb dnd sleep mute silence notifications schedule';

  @override
  String get settingsWordsPushPrefsTitle =>
      'सूचनाएँ पुश अलर्ट जवाब ध्वनि notifications push alerts replies sounds';

  @override
  String get settingsWordsCallFullScreenTitle =>
      'कॉल फ़ोन घंटी लॉक स्क्रीन फ़ुल स्क्रीन इनकमिंग उत्तर calls phone ring ringing lock screen full screen incoming answer';

  @override
  String get settingsWordsEmailTips =>
      'ईमेल न्यूज़लेटर सुझाव समाचार सदस्यता समाप्त email newsletter tips news unsubscribe';

  @override
  String get settingsWordsGalleryDigestEmails =>
      'ईमेल गैलरी डाइजेस्ट मासिक चयन email gallery digest monthly picks';

  @override
  String get settingsWordsNewsletterTitle =>
      'ईमेल न्यूज़लेटर मासिक समाचार अपडेट सदस्यता लें सदस्यता समाप्त email newsletter monthly news updates subscribe unsubscribe';

  @override
  String get settingsWordsWakeWord =>
      'आवाज़ हे हैंड्स फ़्री माइक्रोफ़ोन माइक सुनें voice hey hands free microphone mic listen';

  @override
  String get settingsWordsShowBotSteps =>
      'चरण टूल विवरण प्रगति steps tools details progress';

  @override
  String get settingsWordsShowReplyUsage =>
      'लागत टोकन कीमत उपयोग प्रति जवाब cost tokens price usage per reply';

  @override
  String get settingsWordsCheckForUpdates =>
      'अपडेट अपडेट्स वर्ज़न अपग्रेड डाउनलोड स्वचालित update updates version upgrade download automatic';

  @override
  String get settingsWordsOpenAtLogin =>
      'स्टार्टअप लॉन्च लॉगिन बूट अपने आप शुरू startup launch login boot start automatically';

  @override
  String get settingsWordsIslandStartElsewhere =>
      'लाइव ऐक्टिविटी डायनामिक आइलैंड लॉक स्क्रीन अन्य डिवाइस live activity dynamic island lock screen other devices';

  @override
  String get settingsWordsShowBotsInNotch =>
      'नॉच मेनू बार डायनामिक आइलैंड notch menu bar dynamic island';

  @override
  String get settingsWordsNotchOnHover => 'नॉच हॉवर माउस notch hover mouse';

  @override
  String get settingsWordsLanguage =>
      'भाषा लोकेल अंग्रेज़ी अनुवाद language locale english translation';

  @override
  String get settingsWordsIntegrations =>
      'ऐप्स कनेक्ट कनेक्शन gmail google slack कैलेंडर प्लगइन टूल mcp apps connect connections gmail google slack calendar plugins tools mcp';

  @override
  String get settingsWordsSkills =>
      'स्किल्स कैटलॉग क्षमताएँ निर्देश skills catalog abilities instructions';

  @override
  String get settingsWordsCasamaLink =>
      'रिमोट एक्सेस पता टनल सेल्फ़ होस्ट फ़ोन remote access address tunnel self host phone';

  @override
  String get settingsWordsServiceKeys =>
      'api कुंजियाँ खोज मानचित्र डेटा api keys search maps data';

  @override
  String get settingsWordsModelsTitle =>
      'api कुंजियाँ openai anthropic openrouter gemini मॉडल प्रदाता ollama लोकल मॉडल api keys openai anthropic openrouter gemini models providers ollama local models';

  @override
  String get settingsWordsModelKeys =>
      'api कुंजियाँ openai anthropic openrouter gemini मॉडल प्रदाता ollama लोकल मॉडल api keys openai anthropic openrouter gemini models providers ollama local models';

  @override
  String get settingsWordsAccount =>
      'ईमेल ईमेल बदलें पासवर्ड हर जगह से साइन आउट लॉगिन email change email password sign out everywhere login';

  @override
  String get settingsWordsTwoStepSignIn =>
      '2fa mfa टू फ़ैक्टर ऑथेंटिकेटर totp otp सुरक्षा कोड 2fa mfa two factor authenticator totp otp security code';

  @override
  String get settingsWordsPairDevice =>
      'qr कोड स्कैन साइन इन पेयर फ़ोन दूसरा डिवाइस qr code scan sign in pair phone another device';

  @override
  String get settingsWordsOtherDevices =>
      'डाउनलोड ऐप्स डिवाइस वॉच डेस्कटॉप एक्सटेंशन वेब कंपैनियन download apps devices watch desktop extension web companion';

  @override
  String get settingsWordsPasskeys =>
      'पासकी face id touch id फ़िंगरप्रिंट बायोमेट्रिक passkey face id touch id fingerprint biometric';

  @override
  String get settingsWordsWidgetsTitle =>
      'विजेट होम स्क्रीन लॉक स्क्रीन नियंत्रण कंट्रोल सेंटर झलक पिन शॉर्टकट widgets home screen lock screen controls control center glance pin shortcut';

  @override
  String get settingsWordsCardsSettingsTitle =>
      'कार्ड मौसम इकाइयाँ सेल्सियस फ़ारेनहाइट होम सिटी लोकेशन मुद्रा शेयर लाल हरा डेटा स्रोत cards weather units celsius fahrenheit home city location currency stocks red green data sources';

  @override
  String get settingsWordsAppLock =>
      'ऐप लॉक pin पासकोड face id touch id फ़िंगरप्रिंट बायोमेट्रिक windows hello स्क्रीनशॉट गोपनीयता लॉक स्क्रीन app lock pin passcode face id touch id fingerprint biometric windows hello screenshots privacy lock screen';

  @override
  String get settingsWordsPrivacy =>
      'डेटा एक्सपोर्ट डाउनलोड खाता हटाएँ एनालिटिक्स ट्रैकिंग इतिहास रिटेंशन ब्लॉक लोग ब्लॉक data export download delete account analytics tracking history retention blocked people block';

  @override
  String get settingsWordsSecrets =>
      'गोपनीय कुंजियाँ पासवर्ड लॉगिन विवरण वॉल्ट एनवायरनमेंट वेरिएबल secrets passwords credentials vault environment variables';

  @override
  String get settingsWordsComputers =>
      'कंप्यूटर मशीन docker सैंडबॉक्स डेस्कटॉप computers machines docker sandbox desktop';

  @override
  String get settingsWordsDeviceConnections =>
      'डिवाइस लोकेशन स्वास्थ्य जगहें फ़ोल्डर वॉच किए गए ऐप्स ब्राउज़र chrome एक्सटेंशन फ़ोन अनुमतियाँ devices location health places folders watched apps browsers chrome extension phone permissions';

  @override
  String get settingsWordsUseThisComputer =>
      'कंपैनियन यह कंप्यूटर mac लोकल फ़ाइलें companion this computer mac local files';

  @override
  String get settingsWordsHelpAndSupport =>
      'सहायता समर्थन संपर्क टिकट बग रिपोर्ट प्रतिक्रिया डॉक्स समुदाय github स्टार ओपन सोर्स discord आइडिया बोर्ड स्थिति help support contact ticket bug report feedback docs community github star open source discord ideas board status';

  @override
  String get settingsWordsSignOut =>
      'लॉग आउट लॉगआउट साइन आउट log out logout sign out';

  @override
  String get notifDoIt => 'कर दें';

  @override
  String get notifNotNow => 'अभी नहीं';

  @override
  String get notifAllow => 'अनुमति दें';

  @override
  String get notifDeny => 'मना करें';

  @override
  String get notifApprove => 'मंज़ूर करें';

  @override
  String get notifReview => 'समीक्षा करें';

  @override
  String get notifReply => 'जवाब दें';

  @override
  String get notifSend => 'भेजें';

  @override
  String get notifReplyPlaceholder => 'जवाब लिखें…';

  @override
  String get notifChannelReplies => 'जवाब';

  @override
  String get notifChannelRepliesDescription =>
      'एक बॉट ने आपके पूछे गए सवाल का जवाब दिया';

  @override
  String get notifChannelNeedsYou => 'आपकी ज़रूरत है';

  @override
  String get notifChannelNeedsYouDescription =>
      'मंज़ूरियाँ, पासवर्ड और कंट्रोल लेना जिनका आपके बॉट इंतज़ार कर रहे हैं';

  @override
  String get notifChannelRoutines => 'रूटीन और सारांश';

  @override
  String get notifChannelRoutinesDescription =>
      'रूटीन के नतीजे और सुबह का सारांश';

  @override
  String get notifChannelSuggestions => 'सुझाव';

  @override
  String get notifChannelSuggestionsDescription =>
      'वे काम जो आपके बॉट आपके लिए करने की पेशकश करते हैं';

  @override
  String get notifChannelAccount => 'खाता';

  @override
  String get notifChannelAccountDescription =>
      'क्रेडिट, प्रोजेक्ट और आपका सर्वर';

  @override
  String get notifCallChannel => 'कॉल';

  @override
  String get notifCallLive => 'कॉल पर';

  @override
  String get notifCallMuted => 'म्यूट';

  @override
  String get notifCallReconnecting => 'फिर से जुड़ रहा है';

  @override
  String get notifCallMute => 'म्यूट करें';

  @override
  String get notifCallUnmute => 'अनम्यूट करें';

  @override
  String get notifCallEnd => 'कॉल समाप्त करें';

  @override
  String get notifFromYourWatch => 'आपकी वॉच से';

  @override
  String get notifLiveOpen => 'खोलें';

  @override
  String get notifLiveStop => 'रोकें';

  @override
  String get notifLiveReview => 'समीक्षा करें';

  @override
  String get notifLiveAllow => 'अनुमति दें';

  @override
  String get notifLiveDeny => 'मना करें';

  @override
  String get notifLiveNeedsOk => 'आपकी मंज़ूरी चाहिए';

  @override
  String get notifLiveNeedsYou => 'आपकी ज़रूरत है';

  @override
  String get notifLiveWorking => 'काम कर रहा है';

  @override
  String get notifLiveTakeOver => 'चाहता है कि आप कंट्रोल लें';

  @override
  String get notifLiveFinished => 'पूरा हुआ';

  @override
  String get notifLiveProblem => 'किसी समस्या के कारण रुका';

  @override
  String get notifLiveBotWorking => 'एक बॉट काम कर रहा है';

  @override
  String get notifLiveBotsAtWork => 'काम पर लगे बॉट';

  @override
  String get notifLiveStepOne => '1 चरण';

  @override
  String notifLiveSteps(int count) {
    return '$count चरण';
  }

  @override
  String get notifAlarmTitle => 'Casama अलार्म';

  @override
  String get notifAlarmStop => 'रोकें';

  @override
  String get widgetIosNeedsYouDescription =>
      'देखें कि कौन-से बॉट आपका इंतज़ार कर रहे हैं, और आसान वाले का जवाब दें।';

  @override
  String get widgetIosBotDescription =>
      'नज़र रखें कि आपका एक बॉट क्या कर रहा है।';

  @override
  String get widgetIosAskDescription =>
      'आज़माने के आइडिया के साथ, एक टैप में बॉट से पूछें या वॉइस कॉल शुरू करें।';

  @override
  String get widgetIosRoutinesDescription =>
      'देखें कि आगे क्या चलता है, और अभी एक रूटीन चलाएँ।';

  @override
  String get widgetIosTodayDescription =>
      'अपना दिन एक जगह पर पाएँ: किसे आपकी ज़रूरत है, आगे क्या चलता है, और आपके क्रेडिट।';

  @override
  String get widgetIosBriefDescription =>
      'पढ़ें कि आपके बॉट ने आज सुबह आपको क्या बताया।';

  @override
  String get widgetIosLibraryDescription =>
      'खोलें कि आपके बॉट ने हाल ही में क्या बनाया।';

  @override
  String get widgetIosTasksDescription =>
      'देखें कि बोर्ड किस स्थिति में है, जिसमें आपका इंतज़ार करने वाले काम सबसे ऊपर हों।';

  @override
  String get widgetIosCreditsDescription =>
      'जाँचें कि आपने अपने क्रेडिट का कितना हिस्सा उपयोग कर लिया है।';

  @override
  String get widgetIosInlineDescription =>
      'घड़ी के ऊपर सबसे ज़रूरी एक चीज़ देखें।';

  @override
  String get widgetIosCanvasDescription =>
      'दिखाएँ कि आपके बॉट यहाँ क्या रखते हैं: कोई श्लोक, उल्टी गिनती, स्ट्रीक, सूची या तस्वीर।';

  @override
  String get widgetMacNeedsYouDescription =>
      'देखें कि कौन-से बॉट आपका इंतज़ार कर रहे हैं।';

  @override
  String get widgetMacRoutinesDescription => 'देखें कि आगे क्या चलता है।';

  @override
  String get widgetAskCasama => 'Casama से पूछें';

  @override
  String get widgetControlAskDescription =>
      'कीबोर्ड खुले होने के साथ तुरंत पूछें खोलें।';

  @override
  String get widgetTalkToBot => 'बॉट से बात करें';

  @override
  String widgetTalkToName(String name) {
    return '$name से बात करें';
  }

  @override
  String get widgetControlTalkDescription =>
      'अपने चुने हुए बॉट के साथ वॉइस कॉल शुरू करें।';

  @override
  String get widgetRunRoutine => 'रूटीन चलाएँ';

  @override
  String get widgetControlRunDescription =>
      'बिना Casama खोले, अपना चुना हुआ रूटीन चलाएँ।';

  @override
  String widgetFallbackAskBot(String bot) {
    return '$bot से कुछ भी पूछें';
  }

  @override
  String get widgetFallbackBrief => 'सुबह का सारांश';

  @override
  String widgetFallbackFinished(String bot, String title) {
    return '$bot ने $title पूरा किया';
  }

  @override
  String widgetFallbackAsOf(String time) {
    return '$time तक';
  }

  @override
  String get widgetFallbackNothingNext => 'आगे कुछ नहीं है';

  @override
  String widgetFallbackWantsTakeOver(String bot) {
    return '$bot चाहता है कि आप कंट्रोल लें';
  }

  @override
  String get widgetFallbackDay => 'दिन';

  @override
  String get widgetFallbackDays => 'दिन';

  @override
  String get widgetSampleVerse =>
      'चुप हो जाओ, और जान लो कि मैं ही परमेश्वर हूँ।';

  @override
  String get widgetSampleVerseRef => 'भजन 46:10';

  @override
  String get widgetSampleVerseShort =>
      'चुप हो जाओ, और जान लो कि मैं ही परमेश्वर हूँ। · भजन 46:10';

  @override
  String get widgetSampleVerseTiny => 'चुप हो जाओ, और जान लो…';

  @override
  String get widgetSampleCanvasName => 'दैनिक वचन';

  @override
  String get widgetSampleNeedFlights => 'लिस्बन की उड़ानें देखें';

  @override
  String get widgetSampleNeedDentist =>
      'क्या डेंटिस्ट का समय शुक्रवार पर कर दें?';

  @override
  String get widgetSampleBotText =>
      'तीन ईमेल को जवाब की ज़रूरत है, और Acme का बिल दो दिन लेट है।';

  @override
  String get widgetSampleStep => 'आपका इनबॉक्स पढ़ा जा रहा है';

  @override
  String get widgetSampleRoutineInbox => 'इनबॉक्स सफ़ाई';

  @override
  String get widgetSampleRoutineBrief => 'सुबह का सारांश';

  @override
  String get widgetSampleRoutineWeekly => 'साप्ताहिक रिपोर्ट';

  @override
  String get widgetSampleWeekdays => 'सप्ताह के दिन';

  @override
  String get widgetSampleEveryDay => 'हर दिन';

  @override
  String get widgetSampleFridays => 'शुक्रवार शाम 4:00 बजे';

  @override
  String get widgetSampleBrief =>
      'तीन ईमेल को जवाब की ज़रूरत है, और Acme का बिल दो दिन लेट है। दोपहर 3 बजे से बारिश है, इसलिए 4:30 के पिकअप के लिए जल्दी निकलें। आपकी पहली मीटिंग सुबह 10:00 बजे दाना के साथ है।';

  @override
  String get widgetSamplePricing => 'Q4 मूल्य निर्धारण पेज';

  @override
  String get widgetSampleLogoIdeas => 'लोगो के आइडिया';

  @override
  String get widgetSampleTripPlan => 'यात्रा का प्लान';

  @override
  String get widgetSampleLaunchPost => 'लॉन्च पोस्ट का ड्राफ़्ट बनाएँ';

  @override
  String get widgetSampleStarterInbox => 'मेरे इनबॉक्स का सार बताएँ';

  @override
  String get widgetSampleStarterFriday => 'मेरे शुक्रवार का प्लान बनाएँ';

  @override
  String get widgetSampleWorking => 'काम जारी · 2:14';

  @override
  String get widgetSampleCreditsLeft => 'US\$5.70 शेष';

  @override
  String get widgetSampleSpentToday => 'आज US\$0.80';

  @override
  String get widgetSampleMorning =>
      'सुप्रभात। आज दो मीटिंग हैं, पहली सुबह 10:00 बजे डिज़ाइन टीम के साथ। दोपहर 3 बजे के बाद बारिश है, इसलिए कोट साथ लें। शुक्रवार के लिए आपकी लिस्बन की उड़ान पक्की है।';

  @override
  String get widgetSampleLisbonPlan => 'लिस्बन यात्रा का प्लान';

  @override
  String get widgetSampleAgo => 'Milo · 2 घंटे पहले';

  @override
  String get widgetSampleLaunchEmail => 'लॉन्च ईमेल का ड्राफ़्ट बनाएँ';

  @override
  String get widgetSampleInReviewBy => 'समीक्षा में · Ada';

  @override
  String get widgetSampleNeedAndroid =>
      'Milo लिस्बन के लिए उड़ानों के किराए खोजना चाहता है';

  @override
  String get widgetSampleUpNextAt => 'आगे · 9:00';

  @override
  String get widgetSampleInMinutes => 'Ada · 18 मिनट में';

  @override
  String get widgetSampleDate => 'बुधवार, 18 नवंबर';

  @override
  String get widgetSampleNeedsCount => 'आपकी ज़रूरत है · 1';

  @override
  String get widgetSampleSearchFlights => 'लिस्बन के लिए उड़ान किराए खोजें';

  @override
  String get widgetSampleAskAda => 'Ada से पूछें';

  @override
  String get widgetSampleAskMilo => 'Milo से पूछें';

  @override
  String get widgetSamplePlanDay => '☀️ मेरे दिन का प्लान बनाएँ';

  @override
  String get widgetSampleWhatsNew => '✉️ मेरे इनबॉक्स में क्या नया है?';

  @override
  String get widgetAndroidBotDescription =>
      'देखें कि कोई बॉट अभी क्या कर रहा है';

  @override
  String get widgetAndroidTodayDescription =>
      'अपने बॉट के साथ अपना पूरा दिन एक जगह रखें';

  @override
  String get widgetAndroidBriefDescription =>
      'एक नज़र में अपना सुबह का सारांश पढ़ें';

  @override
  String get widgetAndroidLibraryDescription =>
      'खोलें कि आपके बॉट ने हाल ही में क्या बनाया';

  @override
  String get widgetAndroidTasksDescription =>
      'देखें कि आपका कार्य बोर्ड किस स्थिति में है';

  @override
  String get widgetAndroidCreditsDescription =>
      'जाँचें कि आपने कितना उपयोग किया है';

  @override
  String get widgetAndroidCanvasDescription =>
      'दिखाएँ कि आपके बॉट यहाँ क्या रखते हैं, श्लोक से लेकर उल्टी गिनती तक';

  @override
  String get widgetConfigBotTitle => 'एक बॉट चुनें';

  @override
  String get widgetConfigRoutinesTitle => 'रूटीन चुनें';

  @override
  String get widgetConfigRoutinesHint =>
      'हाथ से शुरू करने वाले चार तक रूटीन चुनें';

  @override
  String get widgetConfigAutomatic => 'स्वचालित';

  @override
  String get widgetConfigAutomaticHint => 'आपके सभी बॉट के अगले रन';

  @override
  String get widgetConfigDone => 'हो गया';

  @override
  String get widgetConfigSignedOutTitle => 'अभी चुनने के लिए कुछ नहीं';

  @override
  String get widgetConfigSignedOut =>
      'Casama खोलें और साइन इन करें, फिर यहाँ चुनें।';

  @override
  String get widgetConfigCanvasTitle => 'एक कैनवास चुनें';

  @override
  String get widgetConfigCanvasAutomaticHint =>
      'वह जो किसी बॉट ने सबसे हाल ही में सेट किया';

  @override
  String get widgetConfigCanvasNone =>
      'अभी कोई कैनवास नहीं। यहाँ कुछ रखने के लिए किसी बॉट से कहें।';

  @override
  String get iosUsageTracking =>
      'अगर आप अनुमति देते हैं, तो Facebook या Instagram पर Casama का विज्ञापन देखने के बाद आपके इंस्टॉल करने, जुड़ने या सदस्यता लेने पर Casama, Meta को बताता है, ताकि हम समझ सकें कि कौन-से विज्ञापन काम करते हैं। Casama कभी विज्ञापन नहीं दिखाता और आपकी चैट या फ़ाइलें कभी शेयर नहीं करता।';

  @override
  String get iosUsageContacts =>
      'आपके बॉट आपके जानने वाले लोगों को तभी खोज सकते हैं, जब आप डिवाइस कनेक्शन में संपर्क चालू करें।';

  @override
  String get iosUsagePhotoLibrary =>
      'किसी बॉट को भेजने या अपनी प्रोफ़ाइल के लिए फ़ोटो चुनते समय, Casama आपकी फ़ोटो लाइब्रेरी खोलता है।';

  @override
  String get iosUsageLocationAlways =>
      'Casama बंद होने पर भी अपनी नामित जगहों पर पहुँचने और वहाँ से निकलने की जानकारी अपने बॉट को दें। केवल जगह का नाम और समय शेयर होता है, आपका रास्ता कभी नहीं।';

  @override
  String get iosUsageLocationWhenInUse =>
      'घर या दफ़्तर जैसी अपनी नामित जगहें सहेजें, और अपने बॉट को याद दिलाने दें कि आपकी अगली मीटिंग के लिए कब निकलना है। इसका उपयोग तभी होता है जब आप डिवाइस कनेक्शन में “जगहें” चालू करें।';

  @override
  String get iosUsageCamera =>
      'किसी बॉट को भेजने या अपनी प्रोफ़ाइल के लिए फ़ोटो खींचते समय, Casama कैमरे का उपयोग करता है।';

  @override
  String get iosUsageCalendars =>
      'आपके बॉट आपके शेड्यूल से जुड़े सवालों के जवाब दे सकते हैं और इवेंट जोड़ सकते हैं, केवल तब जब आप डिवाइस कनेक्शन में कैलेंडर चालू करें।';

  @override
  String get iosUsageSpeech =>
      'जब Casama की डिक्टेशन सेवा तक न पहुँचा जा सके, तो आपके डिवाइस की अपनी स्पीच रिकग्निशन आपकी बोली गई बात को टेक्स्ट में बदलती है।';

  @override
  String get iosUsageAlarmKit =>
      'आपके बॉट ऐसे अलार्म और टाइमर सेट कर सकते हैं जो साइलेंट मोड में भी बजें, केवल तब जब आप डिवाइस कनेक्शन में अलार्म की अनुमति दें।';

  @override
  String get iosUsageHomeKit =>
      'जब आप डिवाइस कनेक्शन में Home की अनुमति दें, तब आपके बॉट आपके HomeKit घर को चेक और कंट्रोल कर सकते हैं; बदलावों के लिए हमेशा पहले मंज़ूरी माँगी जाती है।';

  @override
  String get iosUsageMicrophone =>
      'Casama आपके बॉट के साथ डिक्टेशन और लाइव कॉल के लिए माइक्रोफ़ोन का उपयोग करता है। केवल आपकी सहमति के बाद, आपको जवाब देने के लिए आपकी आवाज़ AI प्रदाताओं के पास जाती है: कॉल के लिए Google Gemini और डिक्टेशन को टेक्स्ट में बदलने के लिए OpenAI।';

  @override
  String get iosUsageHealthUpdate =>
      'Casama केवल Apple Health डेटा पढ़ता है; वह उसमें कभी कुछ लिखता नहीं है।';

  @override
  String get iosUsageFaceId =>
      'ऐप लॉक चालू होने पर, ऐप को अनलॉक करने और जोखिम भरे कामों की पुष्टि करने के लिए Casama Face ID का उपयोग करता है।';

  @override
  String get iosUsageHealthShare =>
      'आपके बॉट Apple Health से आपकी नींद, गतिविधि, वर्कआउट और दिल की सेहत का रोज़ का सारांश तभी देख सकते हैं, जब आप डिवाइस कनेक्शन में Apple Health चालू करें। Casama कभी Apple Health में कुछ लिखता नहीं है और इसका उपयोग विज्ञापनों के लिए कभी नहीं करता।';

  @override
  String get iosUsageWatchMicrophone =>
      'जब आप किसी बॉट से कुछ पूछें, तो Casama आपकी आवाज़ रिकॉर्ड करता है और आपके Casama सर्वर पर भेजता है, जहाँ एक AI प्रदाता (Casama Cloud पर OpenAI) इसे आपके बॉट के लिए टेक्स्ट में बदलता है।';

  @override
  String get macUsageContacts =>
      'आपके बॉट आपके जानने वाले लोगों को तभी खोज सकते हैं, जब आप डिवाइस कनेक्शन में संपर्क चालू करें।';

  @override
  String get macUsageSpeech =>
      'जब Casama की डिक्टेशन सेवा तक न पहुँचा जा सके, तो आपके डिवाइस की अपनी स्पीच रिकग्निशन आपकी बोली गई बात को टेक्स्ट में बदलती है।';

  @override
  String get macUsageMicrophone =>
      'Casama आपके बॉट के साथ डिक्टेशन और लाइव कॉल के लिए माइक्रोफ़ोन का उपयोग करता है। केवल आपकी सहमति के बाद, आपको जवाब देने के लिए आपकी आवाज़ AI प्रदाताओं के पास जाती है: कॉल के लिए Google Gemini और डिक्टेशन को टेक्स्ट में बदलने के लिए OpenAI।';

  @override
  String get macUsageAppleEvents =>
      'तुरंत पूछें सबसे आगे की विंडो का शीर्षक और आपके ब्राउज़र का मौजूदा टैब तभी पढ़ता है, जब आप शॉर्टकट दबाएँ।';

  @override
  String get nativeNameFileProvider => 'Casama कंप्यूटर';

  @override
  String get nativeNameNotifications => 'Casama सूचनाएँ';

  @override
  String get nativeNameSafari => 'Safari के लिए Casama';

  @override
  String get nativeNameAskCasama => 'Casama से पूछें';

  @override
  String get nativeComputer => 'कंप्यूटर';

  @override
  String get nativeSafariSignInIos =>
      'इस डिवाइस पर Casama खोलें -> सेटिंग्स -> किसी दूसरे डिवाइस पर साइन इन करें, या नीचे साइन-इन लिंक पेस्ट करें।';

  @override
  String get nativeSafariSignInMac =>
      'इस Mac पर Casama खोलें -> सेटिंग्स -> किसी दूसरे डिवाइस पर साइन इन करें, या नीचे साइन-इन लिंक पेस्ट करें।';

  @override
  String get linuxDesktopComment => 'काम करने वाले बॉट, आपकी हर स्क्रीन पर';

  @override
  String get linuxDesktopKeywords => 'AI;सहायक;एजेंट;बॉट;चैट;';

  @override
  String macMenuAbout(String appName) {
    return '$appName के बारे में';
  }

  @override
  String get macMenuPreferences => 'प्राथमिकताएँ…';

  @override
  String get macMenuServices => 'सेवाएँ';

  @override
  String macMenuHide(String appName) {
    return '$appName छिपाएँ';
  }

  @override
  String get macMenuHideOthers => 'अन्य छिपाएँ';

  @override
  String get macMenuShowAll => 'सभी दिखाएँ';

  @override
  String macMenuQuit(String appName) {
    return '$appName बंद करें';
  }

  @override
  String get macMenuEdit => 'संपादित करें';

  @override
  String get macMenuUndo => 'पूर्ववत करें';

  @override
  String get macMenuRedo => 'फिर से करें';

  @override
  String get macMenuCut => 'कट करें';

  @override
  String get macMenuCopy => 'कॉपी करें';

  @override
  String get macMenuPaste => 'पेस्ट करें';

  @override
  String get macMenuPasteAndMatchStyle => 'पेस्ट करें और शैली मिलाएँ';

  @override
  String get macMenuDelete => 'हटाएँ';

  @override
  String get macMenuSelectAll => 'सभी चुनें';

  @override
  String get macMenuFind => 'खोजें';

  @override
  String get macMenuFindEllipsis => 'खोजें…';

  @override
  String get macMenuFindAndReplace => 'खोजें और बदलें…';

  @override
  String get macMenuFindNext => 'अगला खोजें';

  @override
  String get macMenuFindPrevious => 'पिछला खोजें';

  @override
  String get macMenuUseSelectionForFind => 'खोज के लिए चयन उपयोग करें';

  @override
  String get macMenuJumpToSelection => 'चयन पर जाएँ';

  @override
  String get macMenuSpellingAndGrammar => 'वर्तनी और व्याकरण';

  @override
  String get macMenuSpelling => 'वर्तनी';

  @override
  String get macMenuShowSpelling => 'वर्तनी और व्याकरण दिखाएँ';

  @override
  String get macMenuCheckDocumentNow => 'दस्तावेज़ अभी जाँचें';

  @override
  String get macMenuCheckSpellingWhileTyping => 'टाइप करते समय वर्तनी जाँचें';

  @override
  String get macMenuCheckGrammar => 'वर्तनी के साथ व्याकरण जाँचें';

  @override
  String get macMenuCorrectSpelling => 'वर्तनी अपने-आप सुधारें';

  @override
  String get macMenuSubstitutions => 'प्रतिस्थापन';

  @override
  String get macMenuShowSubstitutions => 'प्रतिस्थापन दिखाएँ';

  @override
  String get macMenuSmartCopyPaste => 'स्मार्ट कॉपी/पेस्ट';

  @override
  String get macMenuSmartQuotes => 'स्मार्ट उद्धरण चिह्न';

  @override
  String get macMenuSmartDashes => 'स्मार्ट डैश';

  @override
  String get macMenuSmartLinks => 'स्मार्ट लिंक';

  @override
  String get macMenuDataDetectors => 'डेटा डिटेक्टर';

  @override
  String get macMenuTextReplacement => 'टेक्स्ट प्रतिस्थापन';

  @override
  String get macMenuTransformations => 'रूपांतरण';

  @override
  String get macMenuMakeUpperCase => 'बड़े अक्षरों में बदलें';

  @override
  String get macMenuMakeLowerCase => 'छोटे अक्षरों में बदलें';

  @override
  String get macMenuCapitalize => 'प्रत्येक शब्द बड़ा करें';

  @override
  String get macMenuSpeech => 'स्पीच';

  @override
  String get macMenuStartSpeaking => 'बोलना शुरू करें';

  @override
  String get macMenuStopSpeaking => 'बोलना बंद करें';

  @override
  String get macMenuView => 'दृश्य';

  @override
  String get macMenuEnterFullScreen => 'फ़ुल स्क्रीन में जाएँ';

  @override
  String get macMenuWindow => 'विंडो';

  @override
  String get macMenuMinimize => 'छोटा करें';

  @override
  String get macMenuZoom => 'ज़ूम करें';

  @override
  String get macMenuBringAllToFront => 'सभी को सामने लाएँ';

  @override
  String get macMenuHelp => 'सहायता';

  @override
  String get macMenuCheckForUpdates => 'अपडेट्स जाँचें…';

  @override
  String get macMenuSettings => 'सेटिंग्स…';

  @override
  String get macMenuFile => 'फ़ाइल';

  @override
  String get macMenuNewChat => 'नई चैट';

  @override
  String get macMenuNewBot => 'नया बॉट…';

  @override
  String get macMenuQuickAsk => 'तुरंत पूछें';

  @override
  String get macMenuSearch => 'खोजें…';

  @override
  String get macMenuCloseWindow => 'विंडो बंद करें';

  @override
  String get macMenuGo => 'जाएँ';

  @override
  String get macMenuBots => 'बॉट';

  @override
  String get macMenuInbox => 'इनबॉक्स';

  @override
  String get macMenuBoard => 'बोर्ड';

  @override
  String get macMenuComputer => 'कंप्यूटर';

  @override
  String get macMenuPages => 'पेज';

  @override
  String get macMenuCasamaHelp => 'Casama सहायता';

  @override
  String get macMenuSendFeedback => 'प्रतिक्रिया भेजें…';

  @override
  String get siriBot => 'बॉट';

  @override
  String get siriRoutine => 'रूटीन';

  @override
  String get siriRoutines => 'रूटीन';

  @override
  String get siriCanvas => 'Canvas';

  @override
  String get siriAutomatic => 'स्वचालित';

  @override
  String get siriAutomaticSubtitle =>
      'वह जो किसी बॉट ने सबसे हाल ही में सेट किया';

  @override
  String get siriChooseCanvas => 'Canvas चुनें';

  @override
  String get siriChooseCanvasDescription =>
      'वह दिखाएँ जो किसी बॉट ने सबसे हाल ही में सेट किया, या एक कैनवास।';

  @override
  String get siriChooseBot => 'एक बॉट चुनें';

  @override
  String get siriChooseBotDescription =>
      'वह बॉट चुनें जिसे यह विजेट दिखाता है।';

  @override
  String get siriChooseRoutines => 'रूटीन चुनें';

  @override
  String get siriChooseRoutinesDescription =>
      'अगले रन दिखाएँ, या आपके चुने हुए चार तक रूटीन।';

  @override
  String get siriOpenCasama => 'Casama खोलें';

  @override
  String get siriWhere => 'कहाँ';

  @override
  String get siriTalkToBot => 'बॉट से बात करें';

  @override
  String get siriTalkToBotDescription =>
      'आपके चुने हुए बॉट के साथ वॉइस कॉल शुरू करता है।';

  @override
  String get siriRunRoutine => 'रूटीन चलाएँ';

  @override
  String get siriRunRoutineControlDescription =>
      'बिना Casama खोले, आपका चुना हुआ रूटीन चलाता है।';

  @override
  String get siriCallAction => 'कॉल क्रिया';

  @override
  String get siriAction => 'क्रिया';

  @override
  String get siriStopBot => 'बॉट को रोकें';

  @override
  String get siriRun => 'रन';

  @override
  String get siriAnswerRequest => 'बॉट के अनुरोध का जवाब दें';

  @override
  String get siriRequest => 'अनुरोध';

  @override
  String get siriAllow => 'अनुमति दें';

  @override
  String get siriFromWidget => 'विजेट से';

  @override
  String get siriRunRoutineNow => 'अभी रूटीन चलाएँ';

  @override
  String get siriAcceptSuggestion => 'बॉट के सुझाव पर काम करें';

  @override
  String get siriSuggestion => 'सुझाव';

  @override
  String get siriBotStatusDescription => 'बॉट की स्थिति और वह क्या कर रहा है';

  @override
  String get siriNextRoutineDescription => 'अगला रूटीन और उसके चलने का समय';

  @override
  String get siriAskCasama => 'Casama से पूछें';

  @override
  String get siriAskVoiceDescription => 'आवाज़ से किसी बॉट से कुछ पूछें';

  @override
  String get siriWhatWaiting => 'किसमें आपकी मंज़ूरी की प्रतीक्षा है';

  @override
  String get siriAsk => 'पूछें';

  @override
  String get siriShortNeedsYou => 'आपकी ज़रूरत है';

  @override
  String get siriOpeningToFinish => 'पूरा करने के लिए Casama खुल रहा है।';

  @override
  String get siriName => 'नाम';

  @override
  String get siriTitle => 'शीर्षक';

  @override
  String get siriChat => 'चैट';

  @override
  String get siriBotSubtitle => 'Casama में एक बॉट, चैट करने के लिए एक AI साथी';

  @override
  String siriRoutineSubtitle(String bot) {
    return 'एक रूटीन जिसे $bot Casama में चलाता है';
  }

  @override
  String siriChatSubtitle(String bot) {
    return 'Casama में $bot के साथ चैट';
  }

  @override
  String get siriBotInCasama => 'Casama में बॉट';

  @override
  String siriRoutineDot(String bot) {
    return 'रूटीन · $bot';
  }

  @override
  String siriChatWith(String bot) {
    return '$bot के साथ चैट';
  }

  @override
  String get siriKeywordBot => 'बॉट';

  @override
  String get siriKeywordRoutine => 'रूटीन';

  @override
  String get siriKeywordChat => 'चैट';

  @override
  String get siriAskBot => 'बॉट से पूछें';

  @override
  String get siriAskBotDescription =>
      'एक नई चैट में आपके किसी Casama बॉट (AI सहायक) को सवाल भेजता है और जवाब पढ़कर सुनाता है। किसी बॉट का नाम न लेने पर, वह बॉट जवाब देता है जिससे आपने आख़िरी बार बात की थी।';

  @override
  String get siriCategoryBots => 'बॉट';

  @override
  String get siriAskBotParamDescription =>
      'किस बॉट से पूछना है। आख़िरी बातचीत वाले बॉट के लिए खाली छोड़ें।';

  @override
  String get siriQuestion => 'सवाल';

  @override
  String get siriQuestionDescription =>
      'अपने शब्दों में, बॉट से क्या पूछना है।';

  @override
  String get siriWhatShouldIAsk => 'क्या पूछना है?';

  @override
  String siriSummaryAskBot(String bot, String question) {
    return '$bot से $question पूछें';
  }

  @override
  String get siriRestOnScreen => 'बाकी स्क्रीन पर है।';

  @override
  String get siriRestOnScreenEllipsis => '… बाकी स्क्रीन पर है।';

  @override
  String get siriRunRoutineDescription =>
      'आपके Casama बॉट के एक रूटीन को अभी चलाता है। नतीजा ऐप में और सूचना के रूप में आता है, ठीक वैसे ही जैसे रूटीन अपने-आप चलने पर होता है।';

  @override
  String get siriRoutineParamDescription => 'अभी कौन-सा रूटीन चलाना है।';

  @override
  String siriSummaryRun(String routine) {
    return '$routine चलाएँ';
  }

  @override
  String get siriWhatNeedsMe => 'किसमें मेरी ज़रूरत है';

  @override
  String get siriWhatNeedsMeDescription =>
      'बताता है कि Casama में कितनी चीज़ें आपका इंतज़ार कर रही हैं: मंज़ूरी के लिए बॉट का अनुरोध, कंट्रोल लेना, कोई सुझाव। ऐप में इनका जवाब दें।';

  @override
  String get siriOpenBot => 'बॉट खोलें';

  @override
  String get siriOpenBotDescription =>
      'आपके किसी Casama बॉट के साथ आपकी चैट खोलता है।';

  @override
  String get siriOpenBotPersonDescription => 'Casama बॉट की चैट खोलता है।';

  @override
  String get siriOpenChat => 'चैट खोलें';

  @override
  String get siriOpenChatDescription =>
      'किसी Casama बॉट के साथ आपकी एक चैट खोलता है।';

  @override
  String get siriOpenRoutine => 'रूटीन का बॉट खोलें';

  @override
  String get siriOpenRoutineDescription =>
      'वह बॉट खोलता है जो आपका एक Casama रूटीन चलाता है।';

  @override
  String get siriTalkDescription =>
      'आपके किसी Casama बॉट के साथ वॉइस मोड खोलता है। Action बटन पर उपलब्ध।';

  @override
  String get siriAskGetReply => 'बॉट से पूछें और जवाब पाएँ';

  @override
  String get siriAskGetReplyDescription =>
      'किसी Casama बॉट को सवाल भेजता है और शॉर्टकट में आगे उपयोग के लिए उसका जवाब टेक्स्ट के रूप में लौटाता है।';

  @override
  String get siriGetLastReply => 'आख़िरी जवाब पाएँ';

  @override
  String get siriGetLastReplyDescription =>
      'Casama बॉट चैट से नवीनतम जवाब का टेक्स्ट लौटाता है।';

  @override
  String get siriStartComputer => 'कंप्यूटर शुरू करें';

  @override
  String get siriStartComputerDescription =>
      'पुष्टि के बाद Casama कंप्यूटर को जगाता है।';

  @override
  String get siriComputerName => 'कंप्यूटर का नाम';

  @override
  String get siriYourComputer => 'आपका Casama कंप्यूटर';

  @override
  String siriStartConfirm(String computer) {
    return '$computer शुरू करें?';
  }

  @override
  String get siriOpenToStartComputer =>
      'अपना कंप्यूटर शुरू करने के लिए Casama खोलें।';

  @override
  String get siriFocusTitle => 'Casama फ़ोकस फ़िल्टर सेट करें';

  @override
  String get siriFocusDescription =>
      'इस फ़ोकस के सक्रिय रहने के दौरान केवल चुने हुए बॉट दिखाएँ और चाहें तो प्रोएक्टिव फ़ॉलो-अप रोक कर रखें।';

  @override
  String get siriFocusBots => 'दिखाने के लिए बॉट';

  @override
  String get siriFocusHold => 'प्रोएक्टिव फ़ॉलो-अप रोकें';

  @override
  String get siriFocusShowOne => '1 बॉट दिखाएँ';

  @override
  String siriFocusShowMany(int count) {
    return '$count बॉट दिखाएँ';
  }

  @override
  String get siriFocusHoldCheckIns => 'फ़ॉलो-अप रोकें';

  @override
  String get siriFocusAllowCheckIns => 'फ़ॉलो-अप अनुमति दें';

  @override
  String get siriFocusAllBots => 'सभी बॉट';

  @override
  String get siriFocusAllVisible => 'सभी बॉट दिख रहे हैं';

  @override
  String get siriToolAsk => 'Casama बॉट से पूछें';

  @override
  String get siriToolAskDescription =>
      'व्यक्ति के किसी Casama बॉट से सवाल पूछें और उसका जवाब लौटाएँ।';

  @override
  String get siriCategoryAssistants => 'सहायक';

  @override
  String get siriToolBotDescription => 'किस Casama बॉट से पूछना है।';

  @override
  String get siriToolQuestionDescription => 'बॉट से क्या पूछना है।';

  @override
  String get siriToolRun => 'Casama रूटीन चलाएँ';

  @override
  String get siriToolRunDescription =>
      'व्यक्ति से पुष्टि करने के बाद सहेजा गया Casama रूटीन चलाएँ।';

  @override
  String get siriCategoryAutomation => 'ऑटोमेशन';

  @override
  String get siriToolRoutineDescription => 'चलाने के लिए रूटीन।';

  @override
  String siriRunWithConfirm(String routine, String bot) {
    return '$bot के साथ $routine चलाएँ?';
  }

  @override
  String get siriToolNeeds => 'Casama में मेरी किस चीज़ को ज़रूरत है';

  @override
  String get siriToolNeedsDescription =>
      'जाँचें कि Casama में कितनी मंज़ूरियाँ, कंट्रोल लेना या सुझाव प्रतीक्षा में हैं।';

  @override
  String get siriOpenToCheck =>
      'किसमें आपकी ज़रूरत है यह देखने के लिए Casama खोलें।';

  @override
  String get siriToolStop => 'Casama बॉट रोकें';

  @override
  String get siriToolStopDescription =>
      'Casama में अभी कोई काम कर रहे बॉट को रोकें।';

  @override
  String get siriToolStopBotDescription => 'रोकने के लिए बॉट।';

  @override
  String siriStoppedBot(String bot) {
    return '$bot को रोका गया।';
  }

  @override
  String get siriToolCall => 'Casama बॉट को कॉल करें';

  @override
  String get siriToolCallDescription =>
      'Casama खोलें और चुने हुए बॉट के साथ लाइव वॉइस कॉल शुरू करें।';

  @override
  String get siriCategoryCommunication => 'संचार';

  @override
  String get siriToolCallBotDescription => 'कॉल करने के लिए बॉट।';

  @override
  String siriCalling(String bot) {
    return '$bot को कॉल हो रही है।';
  }

  @override
  String siriBotIn(String app) {
    return '$app में एक बॉट';
  }

  @override
  String get siriMe => 'मैं';

  @override
  String get siriABot => 'एक बॉट';

  @override
  String get siriFavorited => 'पसंदीदा';

  @override
  String siriSentTo(String bot) {
    return '$bot को भेजा गया';
  }

  @override
  String get siriMessage => 'संदेश';

  @override
  String get siriNone => 'कोई नहीं';

  @override
  String get siriErrorOneBot =>
      'Casama एक बार में एक बॉट को भेजता है। कौन-सा बॉट?';

  @override
  String get siriErrorTextOnly =>
      'Siri बॉट को शब्द भेज सकती है। फ़ाइलें, तस्वीरें और जगहें Casama में जोड़ें।';

  @override
  String get siriErrorNoBot => 'Casama में वह बॉट नहीं मिल सका।';

  @override
  String get siriWhatShouldISend => 'क्या भेजना है?';

  @override
  String get siriAskCasamaBot => 'Casama बॉट से पूछें';

  @override
  String siriAskName(String bot) {
    return '$bot से पूछें';
  }

  @override
  String get siriAskAboutThis => 'इस बारे में Casama से पूछें';

  @override
  String siriPhraseAsk(String app) {
    return '$app से पूछें';
  }

  @override
  String siriPhraseAskBotIn(String app) {
    return '$app में बॉट से पूछें';
  }

  @override
  String siriPhraseAskNamed(String bot, String app) {
    return '$app में $bot से पूछें';
  }

  @override
  String siriPhraseTalkIn(String app) {
    return '$app में बॉट से बात करें';
  }

  @override
  String siriPhraseTalkNamed(String bot, String app) {
    return '$app में $bot से बात करें';
  }

  @override
  String siriPhraseRunIn(String app) {
    return '$app में रूटीन चलाएँ';
  }

  @override
  String siriPhraseRunNamed(String routine, String app) {
    return '$app में $routine चलाएँ';
  }

  @override
  String siriPhraseNeedsIn(String app) {
    return '$app में किसमें मेरी ज़रूरत है';
  }

  @override
  String siriPhraseWaitingIn(String app) {
    return '$app में क्या इंतज़ार में है';
  }

  @override
  String siriPhraseAskSomething(String app) {
    return '$app से कुछ पूछें';
  }

  @override
  String siriPhraseRunMy(String routine, String app) {
    return '$app में मेरा $routine चलाएँ';
  }

  @override
  String get siriABotSubject => 'एक बॉट';

  @override
  String siriBotNeedsOk(String bot) {
    return '$bot को आपकी मंज़ूरी चाहिए।';
  }

  @override
  String siriBotNeedsTakeOver(String bot) {
    return '$bot को चाहिए कि आप कंट्रोल लें।';
  }

  @override
  String siriBotHasSuggestion(String bot) {
    return '$bot के पास एक सुझाव है।';
  }

  @override
  String siriBotNeedsYouLine(String bot) {
    return '$bot को आपकी ज़रूरत है।';
  }

  @override
  String get siriOneThingNeedsYou => 'एक चीज़ को आपकी ज़रूरत है।';

  @override
  String siriCountThingsNeedYou(int count) {
    return '$count चीज़ों को आपकी ज़रूरत है।';
  }

  @override
  String get siriUnlockPhone => 'अपना फ़ोन अनलॉक करें और फिर से कोशिश करें।';

  @override
  String get siriGeminiOff =>
      'इस फ़ोन पर Casama के लिए Gemini बंद है (Casama → सेटिंग्स → गोपनीयता)।';

  @override
  String get suggestionActionTurnOn => 'चालू करें';

  @override
  String suggestionActionRemindMe(String date) {
    return '$date याद दिलाएँ';
  }

  @override
  String get suggestionActionPickTime => 'समय चुनें';

  @override
  String get suggestionActionPutAwayAll => 'सभी को अलग रखें';

  @override
  String suggestionActionPutAwayAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी $count आइडिया अलग रखें',
      one: 'सभी $count आइडिया अलग रखें',
      zero: '0 आइडिया अलग रखें',
    );
    return '$_temp0';
  }

  @override
  String get suggestionActionOpen => 'खोलें';

  @override
  String get suggestionActionGotIt => 'ठीक है';

  @override
  String get suggestionActionLater => 'बाद में';

  @override
  String get suggestionActionSomethingElse => 'कुछ और';

  @override
  String get suggestionTurnedOn => 'चालू किया गया';

  @override
  String suggestionReminderSet(String date) {
    return '$date के लिए रिमाइंडर सेट';
  }

  @override
  String get suggestionSnoozed => 'बाद के लिए सहेजा गया';

  @override
  String get suggestionSnoozedExpired => 'अलग रखा गया — दो बार टाला गया';

  @override
  String suggestionPutAwayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइडिया अलग रखे गए',
      one: '$count आइडिया अलग रखा गया',
      zero: '0 आइडिया अलग रखे गए',
    );
    return '$_temp0';
  }

  @override
  String get suggestionUndo => 'पूर्ववत';

  @override
  String get suggestionLaterTomorrow => 'कल सुबह';

  @override
  String get suggestionLaterEvening => 'आज शाम';

  @override
  String get suggestionLaterNextWeek => 'अगले सप्ताह';

  @override
  String suggestionMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और आइडिया प्रतीक्षा में',
      one: '$count और आइडिया प्रतीक्षा में',
      zero: '0 और आइडिया प्रतीक्षा में',
    );
    return '$_temp0';
  }

  @override
  String botIdeasGrouped(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count आइडिया',
      one: '$name · $count आइडिया',
      zero: '$name · 0 आइडिया',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutine(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · आज $count रूटीन नतीजे',
      one: '$name · आज $count रूटीन नतीजा',
      zero: '$name · आज 0 रूटीन नतीजे',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNotice(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · आज $count अपडेट',
      one: '$name · आज $count अपडेट',
      zero: '$name · आज 0 अपडेट',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutinePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $count रूटीन नतीजे',
      one: 'आज $count रूटीन नतीजा',
      zero: 'आज 0 रूटीन नतीजे',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNoticePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $count अपडेट',
      one: 'आज $count अपडेट',
      zero: 'आज 0 अपडेट',
    );
    return '$_temp0';
  }

  @override
  String briefSinceYesterday(String summary) {
    return 'कल से अब तक: $summary';
  }

  @override
  String briefSincePages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज',
      one: '$count पेज',
      zero: '0 पेज',
    );
    return '$_temp0';
  }

  @override
  String briefSinceRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रूटीन नतीजे',
      one: '$count रूटीन नतीजा',
      zero: '0 रूटीन नतीजे',
    );
    return '$_temp0';
  }

  @override
  String briefSinceUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपडेट',
      one: '$count अपडेट',
      zero: '0 अपडेट',
    );
    return '$_temp0';
  }

  @override
  String get notifTurnOn => 'चालू करें';

  @override
  String get notifOpen => 'खोलें';

  @override
  String get notifGotIt => 'ठीक है';

  @override
  String get notifRemindMe => 'मुझे याद दिलाएँ';

  @override
  String get notifLater => 'बाद में';

  @override
  String get notifBrowserChannel => 'ब्राउज़र कार्य';

  @override
  String notifBrowserUsing(String bot) {
    return '$bot आपका ब्राउज़र उपयोग कर रहा है';
  }

  @override
  String notifBrowserUsingSite(String bot, String site) {
    return '$bot आपका ब्राउज़र उपयोग कर रहा है · $site';
  }

  @override
  String get notifBrowserPausedBattery => 'बैटरी बचाने के लिए रुका';

  @override
  String get notifBrowserPaused => 'ब्राउज़र कार्य रुका';

  @override
  String get notifBrowserCarryOn => 'जारी रखने के लिए Casama खोलें।';

  @override
  String adminProviderTitle(String name) {
    return '$name computers';
  }

  @override
  String adminProviderPlan(String tier, int running) {
    return '$tier plan · $running running';
  }

  @override
  String adminProviderStartsHour(int used, int max) {
    return 'Starts this hour: $used of $max';
  }

  @override
  String adminProviderStartsDay(int used, int max) {
    return 'Starts today: $used of $max';
  }

  @override
  String adminProviderMachines(int used, int max) {
    return 'Machines: $used of $max';
  }

  @override
  String adminProviderCredit(String credit, String cost) {
    return 'Credit left: $credit · spent $cost this period';
  }

  @override
  String get adminProviderExtraStarts =>
      'Extra starts are paid for, not refused';

  @override
  String adminProviderRefusals(int day, int week) {
    return 'Refused starts: $day today, $week this week';
  }

  @override
  String adminProviderRefusalRow(String reason, String result, int count) {
    return '$reason: $count ($result)';
  }

  @override
  String adminProviderStartTimes(
    String provider,
    String typical,
    String slow,
    int count,
  ) {
    return '$provider starts: $typical typical, $slow slow ($count)';
  }

  @override
  String adminProviderAlarm(String name, int level) {
    return '$name at $level% of its limits';
  }

  @override
  String adminProviderAlarmFull(String name) {
    return '$name is refusing computer starts';
  }

  @override
  String get adminProviderNoData =>
      'No sample yet. The first comes within 5 minutes of a computer starting there.';

  @override
  String get adminProviderSnoozeTwoHours => 'Snooze 2 hours';

  @override
  String get watchTurnOn => 'चालू करें';

  @override
  String get watchGotIt => 'ठीक है';

  @override
  String get watchRemindMe => 'याद दिलाएँ';

  @override
  String get watchLater => 'बाद में';

  @override
  String get watchOpen => 'खोलें';

  @override
  String get costModeLabel => 'लागत दृश्य';

  @override
  String get costModePaid => 'भुगतान';

  @override
  String get costModeEstimated => 'अनुमानित';

  @override
  String get costPaid => 'भुगतान';

  @override
  String get costEstimatedTitle => 'अनुमानित';

  @override
  String get costMarginListPrices => 'सूची मूल्यों पर मार्जिन';

  @override
  String get costFreePlan => 'मुफ़्त प्लान';

  @override
  String costFreePlanCalls(String count) {
    return 'मुफ़्त प्लान · $count कॉल';
  }

  @override
  String costCapUsage(String used, String limit, String unit) {
    return '$used / $limit $unit';
  }

  @override
  String get costShareOfOwnServers => 'अपने सर्वर का हिस्सा';

  @override
  String costIncludedCredit(String amount) {
    return '$amount/माह शामिल';
  }

  @override
  String costAtListPrices(String amount) {
    return 'सूची मूल्यों पर $amount';
  }

  @override
  String costEmptyPaidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'इन $days दिनों में कोई भुगतान नहीं हुआ',
      one: 'इन $days दिन में कोई भुगतान नहीं हुआ',
      zero: '0 दिनों में कोई भुगतान नहीं हुआ',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyPaidRange => 'इन दिनों में कोई भुगतान नहीं हुआ';

  @override
  String get costEmptyPaidFiltered =>
      'इन फ़िल्टर से मेल खाने वाला कोई भुगतान नहीं हुआ';

  @override
  String costSpokenPaid(String amount) {
    return 'भुगतान $amount';
  }

  @override
  String costSpokenEstimated(String amount) {
    return 'अनुमानित $amount';
  }

  @override
  String costSpendCardPaidSemantics(
    String paid,
    String charged,
    String margin,
  ) {
    return 'पिछले 30 दिनों का खर्च: $paid भुगतान, $charged शुल्क, सूची मूल्यों पर $margin मार्जिन';
  }

  @override
  String get costTabConsumables => 'खपत आधारित';

  @override
  String get costTabFixed => 'निश्चित लागत';

  @override
  String get costSectionLabel => 'लागत प्रकार';

  @override
  String get costCurrencyLabel => 'मुद्रा';

  @override
  String get costCurrencyUsd => 'USD';

  @override
  String get costCurrencyPhp => 'PHP';

  @override
  String costFxRateNote(String rate, String date) {
    return '1 USD = ₱$rate पर USD से रूपांतरित ($date)।';
  }

  @override
  String costFxRateFallback(String rate) {
    return '1 USD = ₱$rate पर USD से रूपांतरित (अनुमानित दर)।';
  }

  @override
  String get costFixedMonthlyTotal => 'मासिक कुल';

  @override
  String get costFixedYearlyTotal => 'वार्षिक कुल';

  @override
  String get costFixedSubscriptions => 'सदस्यताएँ';

  @override
  String get costFixedNextRenewal => 'अगला नवीनीकरण';

  @override
  String get costFixedSummary => 'आवर्ती सदस्यताएँ और नवीनीकरण';

  @override
  String get costFixedCycleMonthly => 'मासिक';

  @override
  String get costFixedCycleQuarterly => 'त्रैमासिक';

  @override
  String get costFixedCycleYearly => 'वार्षिक';

  @override
  String costFixedCycleMonths(int months) {
    return 'हर $months महीने';
  }

  @override
  String costFixedPerMonth(String amount) {
    return '$amount/माह';
  }

  @override
  String costFixedPerYear(String amount) {
    return '$amount/वर्ष';
  }

  @override
  String costFixedPerPeriod(String amount, int months) {
    return '$amount / $months माह';
  }

  @override
  String costFixedRenewsOn(String date) {
    return '$date को रिन्यू';
  }

  @override
  String get costFixedNoPrice => 'कीमत सेट नहीं';

  @override
  String costFixedUnpricedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बिना कीमत के',
      one: '$count बिना कीमत के',
      zero: '0 बिना कीमत के',
    );
    return '$_temp0';
  }

  @override
  String get costFixedColService => 'सेवा';

  @override
  String get costFixedColPeriod => 'बिलिंग अवधि';

  @override
  String get costFixedColRenews => 'अगला नवीनीकरण';

  @override
  String get costFixedColAmount => 'राशि';

  @override
  String get costFixedEmpty =>
      'अभी तक कोई निश्चित सदस्यता कॉन्फ़िगर नहीं है। विक्रेताओं में नवीनीकरण मूल्य जोड़ें।';

  @override
  String get costFixedNote =>
      'निश्चित सदस्यताएँ विक्रेताओं में प्रबंधित होती हैं और दैनिक खपत वाले खर्च से अलग रखी जाती हैं।';

  @override
  String get vendorBillingFree => 'मुफ़्त प्लान';

  @override
  String get vendorBillingMetered => 'मापित';

  @override
  String get vendorBillingFreeHelp =>
      'सीमा पर उपयोग रुक जाता है और भुगतान \$0 गिना जाता है।';

  @override
  String get vendorBillingMeteredHelp =>
      'उपयोग का भुगतान उसकी दर्ज लागत पर किया जाता है।';

  @override
  String get vendorIncludedUsd => 'मासिक शामिल क्रेडिट (USD)';

  @override
  String get vendorIncludedUsdHelp =>
      'हर कैलेंडर महीने में इस राशि तक के उपयोग का भुगतान \$0 गिना जाता है।';

  @override
  String upgradePromptIncludedIn(String plan) {
    return '$plan और उससे ऊपर के प्लान में शामिल।';
  }

  @override
  String get upgradePromptBotsTitle => 'और बॉट चाहिए?';

  @override
  String upgradePromptBotsBody(int count) {
    return 'आपके मौजूदा प्लान में $count तक बॉट शामिल हैं। अपने प्रोजेक्ट के लिए और बॉट बनाने हेतु अपग्रेड करें।';
  }

  @override
  String get upgradePromptComputersTitle => 'एक और क्लाउड कंप्यूटर चाहिए?';

  @override
  String upgradePromptComputersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count क्लाउड कंप्यूटर',
      one: '$count क्लाउड कंप्यूटर',
      zero: '0 क्लाउड कंप्यूटर',
    );
    return 'आपके मौजूदा प्लान में $_temp0 शामिल हैं। एक साथ और कंप्यूटर चलाने के लिए अपग्रेड करें।';
  }

  @override
  String get upgradePromptProactiveTitle => 'अधिक प्रोएक्टिव बॉट';

  @override
  String upgradePromptProactiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रोएक्टिव बॉट',
      one: '$count प्रोएक्टिव बॉट',
      zero: '0 प्रोएक्टिव बॉट',
    );
    return 'आपका मौजूदा प्लान $_temp0 को अपने आप फ़ॉलो-अप भेजने की अनुमति देता है। ज़्यादा बॉट के लिए फ़ॉलो-अप चालू करना हो, तो अपग्रेड करें।';
  }

  @override
  String get upgradePromptCheckinsTitle => 'तेज़ फ़ॉलो-अप';

  @override
  String upgradePromptCheckinsBody(int hours) {
    return 'आपका मौजूदा प्लान ज़्यादा से ज़्यादा हर $hours घंटे में फ़ॉलो-अप भेजता है। अधिक बार जाँच के लिए अपग्रेड करें।';
  }

  @override
  String get upgradePromptDomainsTitle => 'कस्टम डोमेन उपयोग करें';

  @override
  String get upgradePromptDomainsFreeBody =>
      'अपनी प्रकाशित साइटों के लिए कस्टम डोमेन कनेक्ट करें या खरीदें।';

  @override
  String upgradePromptDomainsLimitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कस्टम डोमेन',
      one: '$count कस्टम डोमेन',
      zero: '0 कस्टम डोमेन',
    );
    return 'आपके मौजूदा प्लान में $_temp0 शामिल हैं। और डोमेन जोड़ने के लिए अपग्रेड करें।';
  }

  @override
  String get upgradePromptEmailTitle => 'बॉट के लिए अधिक ईमेल';

  @override
  String get upgradePromptEmailAddressBody =>
      'बॉट ईमेल पतों के लिए आपके प्लान की सीमा पूरी हो गई है। अधिक बॉट को उनका अपना इनबॉक्स देने के लिए अपग्रेड करें।';

  @override
  String get upgradePromptEmailOutboundTitle => 'नए लोगों को ईमेल करें';

  @override
  String get upgradePromptEmailOutboundBody =>
      'मुफ़्त प्लान पर, बॉट आने वाले ईमेल का जवाब दे सकते हैं। बॉट को नए ईमेल थ्रेड शुरू करने देने के लिए अपग्रेड करें।';

  @override
  String get botEmailOutboundTitle => 'नए ईमेल भेजें';

  @override
  String get botEmailOutboundFreeSubtitle =>
      'मुफ़्त प्लान पर केवल जवाब भेजे जा सकते हैं — नए लोगों को ईमेल करने के लिए अपग्रेड करें';

  @override
  String get creditsLowSeePlans => 'क्रेडिट कम हैं · प्लान देखें';

  @override
  String get paywallRolloverReassurance =>
      'बचे हुए क्रेडिट हर महीने अगले महीने में जुड़ जाते हैं। कभी भी रद्द करें।';

  @override
  String get payFeedbackTitle => 'त्वरित प्रश्न';

  @override
  String get payFeedbackPrompt =>
      'Casama को आपके लिए पैसे देने लायक क्या बनाएगा?';

  @override
  String get payFeedbackHint =>
      'कोई सुविधा, सीमा या वर्कफ़्लो जिसके लिए खुशी से भुगतान किया जाए…';

  @override
  String get suggestBrowserLookup =>
      'ब्राउज़र में आज की प्रमुख टेक खबरें देखें और 3 सबसे अच्छी खबरों का सारांश दें।';

  @override
  String get suggestMorningBrief =>
      'कल सुबह 8 बजे के लिए मेरी प्राथमिकताओं और मौसम के साथ मेरा मॉर्निंग सारांश सेट करें।';

  @override
  String bundleCardTitle(String bot) {
    return '$bot का प्लान';
  }

  @override
  String bundleCardSubtitle(String bot) {
    return 'अकेले पूरा करने के लिए, $bot को यह करना होगा:';
  }

  @override
  String get bundleStillNeedsYou => 'अभी भी आपकी ज़रूरत है:';

  @override
  String bundleNeverNote(String bot) {
    return '$bot कभी भी पासवर्ड या दो-चरणीय सेटिंग्स नहीं बदल सकता, न ही बिना पूछे भुगतान कर सकता है।';
  }

  @override
  String get bundleAllowedUntil => 'इस समय तक अनुमति';

  @override
  String get bundleAllowAllAndStart => 'सभी को अनुमति दें और शुरू करें';

  @override
  String bundleAllowSelected(int count) {
    return '$count को अनुमति दें और शुरू करें';
  }

  @override
  String get bundleEditLimits => 'सीमाएँ संपादित करें';

  @override
  String get bundleRecipientsHint => 'प्राप्तकर्ता (कॉमा से अलग किए गए ईमेल)';

  @override
  String get bundleDomainsHint => 'डोमेन (कॉमा से अलग, जैसे acme.com)';

  @override
  String get bundleFixConnect => 'कनेक्ट करें';

  @override
  String get bundleFixKeepAwake => 'कंप्यूटर जाँचें';

  @override
  String get bundleFixPlans => 'प्लान देखें';

  @override
  String bundleHoursOption(int hours) {
    return '$hours घंटे में';
  }

  @override
  String get bundleActiveSection => 'अस्थायी अनुमतियाँ';

  @override
  String bundleEndsAt(String time) {
    return '$time पर समाप्त';
  }

  @override
  String get bundleEndNow => 'अभी समाप्त करें';

  @override
  String get bundleEndedNotice => 'अस्थायी अनुमतियाँ समाप्त हुईं';

  @override
  String bundleLimitOnlyTo(String list) {
    return 'केवल $list को';
  }

  @override
  String bundleLimitDomains(String list) {
    return '$list पर';
  }

  @override
  String bundleLimitFolders(String list) {
    return 'केवल $list में';
  }

  @override
  String get bundleFoldersHint =>
      'फ़ोल्डर (कॉमा से अलग पाथ या Drive फ़ोल्डर ID)';

  @override
  String bundleSummaryTitle(int done, int total) {
    return 'अकेले पूरा हुआ: $total में से $done चरण';
  }

  @override
  String get bundleSummaryNothingWaited =>
      'किसी भी चीज़ को आपका इंतज़ार नहीं करना पड़ा।';

  @override
  String get bundleSummaryWaitedHeader => 'आपका इंतज़ार किया';

  @override
  String bundleSummaryShowAll(int count) {
    return 'सभी $count दिखाएँ';
  }

  @override
  String get bundleSummaryApproveFinish => 'मंज़ूर करें और पूरा करें';

  @override
  String get bundleSummaryApproved => 'मंज़ूर। इसे अभी पूरा किया जा रहा है।';

  @override
  String previewCouldNotExtract(String name) {
    return '$name को निकाला नहीं जा सका';
  }

  @override
  String previewFilterFiles(int count) {
    return '$count फ़ाइलें फ़िल्टर करें…';
  }

  @override
  String previewArchiveSummary(int count, String size) {
    return '$count फ़ाइलें · $size';
  }

  @override
  String get previewNoFilesHere => 'यहाँ कोई फ़ाइल नहीं है';

  @override
  String get previewGoToPage => 'पेज पर जाएँ';

  @override
  String get previewCancel => 'रद्द करें';

  @override
  String get previewGo => 'जाएँ';

  @override
  String get previewFindInDocument => 'दस्तावेज़ में खोजें…';

  @override
  String get previewPrevMatch => 'पिछला मिलान';

  @override
  String get previewNextMatch => 'अगला मिलान';

  @override
  String get previewCloseSearch => 'खोज बंद करें';

  @override
  String get previewTocTooltip => 'विषय-सूची (T)';

  @override
  String get previewThumbnailsTooltip => 'पेज थंबनेल';

  @override
  String get previewSearchShortcutTooltip => 'खोज (⌘F)';

  @override
  String get previewZoomOut => 'ज़ूम आउट';

  @override
  String get previewZoomIn => 'ज़ूम इन';

  @override
  String get previewNightPaper => 'नाइट पेपर मोड';

  @override
  String get previewContents => 'सामग्री';

  @override
  String get previewRotate90 => '90° घुमाएँ';

  @override
  String get previewRotate => 'घुमाएँ';

  @override
  String get previewRendered => 'रेंडर किया गया';

  @override
  String get previewSource => 'स्रोत';

  @override
  String previewCodeLines(int count, String lang) {
    return '$count पंक्तियाँ$lang';
  }

  @override
  String get previewSearchCode => 'कोड खोजें';

  @override
  String get previewDisableWordWrap => 'वर्ड रैप अक्षम करें';

  @override
  String get previewEnableWordWrap => 'वर्ड रैप सक्षम करें';

  @override
  String get previewCopyAll => 'सभी कॉपी करें';

  @override
  String get previewCopied => 'कॉपी हो गया';

  @override
  String previewCopiedItem(String item) {
    return '$item कॉपी हो गया';
  }

  @override
  String get previewFilterLines => 'पंक्तियाँ फ़िल्टर करें…';

  @override
  String get previewRows => 'पंक्तियाँ';

  @override
  String get previewSchema => 'स्कीमा';

  @override
  String previewCouldNotOpenAttachment(String name) {
    return 'अटैचमेंट $name नहीं खोला जा सका';
  }

  @override
  String get previewMailFrom => 'प्रेषक';

  @override
  String get previewMailTo => 'प्राप्तकर्ता';

  @override
  String get previewMailCc => 'Cc';

  @override
  String get previewMailDate => 'तारीख';

  @override
  String get previewEmptyMessageBody => '(संदेश का मुख्य भाग खाली है)';

  @override
  String previewEventNumber(int number) {
    return 'ईवेंट $number';
  }

  @override
  String get previewStarts => 'शुरू';

  @override
  String get previewEnds => 'समाप्त';

  @override
  String get previewLocation => 'स्थान';

  @override
  String get previewOrganizer => 'आयोजक';

  @override
  String get previewPhone => 'फ़ोन';

  @override
  String get previewEmail => 'ईमेल';

  @override
  String get previewWeb => 'वेब';

  @override
  String previewSearchTranscript(int count) {
    return 'ट्रांसक्रिप्ट खोजें ($count संकेत)…';
  }

  @override
  String get previewTranscriptCopied => 'ट्रांसक्रिप्ट कॉपी हो गया';

  @override
  String get previewLineCopied => 'पंक्ति कॉपी हो गई';

  @override
  String get previewPause => 'रोकें';

  @override
  String get previewPlay => 'चलाएँ';

  @override
  String get previewTypeSampleText => 'नमूना टेक्स्ट टाइप करें';

  @override
  String previewPxSize(int size) {
    return '$size px';
  }

  @override
  String get previewPreparingVideo =>
      'वीडियो पूर्वावलोकन तैयार किया जा रहा है…';

  @override
  String get previewPreparingAudio => 'ऑडियो पूर्वावलोकन तैयार किया जा रहा है…';

  @override
  String get previewVideoTruncatedNotice =>
      'पहले 5 मिनट का पूर्वावलोकन (720p) — पूरी फ़ाइल के लिए खोलें या सहेजें';

  @override
  String previewMediaReady(String name, String size) {
    return '$name · $size पूर्वावलोकन तैयार';
  }

  @override
  String get previewPlayMp4 => 'MP4 पूर्वावलोकन चलाएँ';

  @override
  String get previewPlayMp3 => 'MP3 पूर्वावलोकन चलाएँ';

  @override
  String get previewTypeLabel => 'प्रकार';

  @override
  String get previewSizeLabel => 'आकार';

  @override
  String get previewCopy => 'कॉपी करें';

  @override
  String previewLabelCopied(String label) {
    return '$label कॉपी हो गया';
  }

  @override
  String get previewPreparingPresentation => 'प्रेज़ेंटेशन तैयार की जा रही है…';

  @override
  String get previewPrevSlide => 'पिछली स्लाइड (←)';

  @override
  String get previewNextSlide => 'अगली स्लाइड (→)';

  @override
  String get previewFilmstrip => 'फ़िल्मस्ट्रिप (T)';

  @override
  String get previewSpeakerNotesTooltip => 'स्पीकर नोट्स (N)';

  @override
  String get previewSlides => 'स्लाइड्स';

  @override
  String get previewAllPages => 'सभी पेज';

  @override
  String previewSpeakerNotesTitle(int number) {
    return 'स्पीकर नोट्स · स्लाइड $number';
  }

  @override
  String get previewCopyNotes => 'नोट्स कॉपी करें';

  @override
  String get previewNotesCopied => 'नोट्स कॉपी हो गए';

  @override
  String get previewNoSpeakerNotes => 'इस स्लाइड पर कोई स्पीकर नोट्स नहीं हैं।';

  @override
  String previewSlideTitle(int number, String title) {
    return 'स्लाइड $number$title';
  }

  @override
  String get previewCouldNotOpenSpreadsheet => 'स्प्रेडशीट नहीं खोली जा सकी';

  @override
  String get previewReturnToGrid => 'इंटरैक्टिव ग्रिड पर लौटें';

  @override
  String get previewFilterRows => 'पंक्तियाँ फ़िल्टर करें…';

  @override
  String get previewCopyCell => 'सेल कॉपी करें';

  @override
  String get previewNoMatchingRows => 'कोई मेल खाती पंक्ति नहीं';

  @override
  String get previewEmptySheet => 'खाली शीट';

  @override
  String previewLoadMoreRows(int loaded, int total) {
    return 'और पंक्तियाँ लोड करें ($total में से $loaded)';
  }

  @override
  String previewSheetStatus(int rows, int cols) {
    return '$rows पंक्तियाँ · $cols कॉलम';
  }

  @override
  String get previewGrid => 'ग्रिड';

  @override
  String get previewPrintPdf => 'PDF प्रिंट करें';

  @override
  String get previewSearchSheet => 'शीट खोजें (⌘F)';

  @override
  String get previewDiff => 'अंतर';

  @override
  String get previewRaw => 'कच्चा';

  @override
  String get previewTree => 'ट्री';

  @override
  String get previewFilterKeys => 'कुंजियाँ फ़िल्टर करें…';

  @override
  String get previewNotebook => 'नोटबुक';

  @override
  String get previewRawJson => 'रॉ JSON';

  @override
  String get previewCellCopied => 'सेल कॉपी हो गया';

  @override
  String previewBackTo(String name) {
    return '$name पर वापस जाएँ';
  }

  @override
  String get previewFullScreen => 'फ़ुल स्क्रीन (F)';

  @override
  String get previewExitFullScreen => 'फ़ुल स्क्रीन से बाहर निकलें (Esc)';

  @override
  String approvalAccountLabel(String account) {
    return 'खाता: $account';
  }

  @override
  String get accountsSectionTitle => 'खाते';

  @override
  String get botsWithAccessTitle => 'पहुँच वाले बॉट';

  @override
  String get accountDefaultBadge => 'डिफ़ॉल्ट';

  @override
  String get accountRenameAction => 'नाम बदलें';

  @override
  String get accountSetDefaultAction => 'डिफ़ॉल्ट के रूप में सेट करें';

  @override
  String get accountRenameTitle => 'खाते का नाम बदलें';

  @override
  String get accountLabelField => 'खाता लेबल';

  @override
  String get accountLabelOptionalField => 'खाता लेबल (वैकल्पिक)';

  @override
  String get accountLabelHint => 'जैसे काम, व्यक्तिगत, टीम';

  @override
  String addAnotherAppAccount(String app) {
    return 'एक और $app खाता जोड़ें';
  }

  @override
  String disconnectAccountTitle(String name) {
    return '$name को डिस्कनेक्ट करें?';
  }

  @override
  String disconnectAccountBody(String sharedNote, String otherNote) {
    return 'बॉट इस खाते की पहुँच खो देंगे।$sharedNote$otherNote';
  }

  @override
  String disconnectAllAccountsTitle(int count, String app) {
    return 'सभी $count $app खातों को डिस्कनेक्ट करें?';
  }

  @override
  String disconnectAllAccountsBody(String app) {
    return 'बॉट हर कनेक्ट किए गए $app खाते की पहुँच खो देंगे।';
  }

  @override
  String disconnectAllAccountsButton(int count) {
    return 'सभी $count खाते डिस्कनेक्ट करें';
  }

  @override
  String get noConnectedAccountsForApp =>
      'इस ऐप के लिए कोई कनेक्ट किया गया खाता नहीं है।';

  @override
  String accountsSharedWithNote(String apps) {
    return 'यहाँ के खाते $apps के साथ साझा किए जाते हैं।';
  }

  @override
  String botAccountAccessHelp(String app, String bot) {
    return 'चुनें कि $bot कौन से $app खातों का उपयोग कर सकता है।';
  }

  @override
  String allAppAccountsToggle(String app) {
    return 'सभी $app खाते';
  }

  @override
  String accountIdentityConnected(String identity) {
    return '$identity कनेक्ट हो गया';
  }

  @override
  String accountAlreadyConnectedMessage(String app) {
    return '$app खाता पहले से कनेक्ट है।';
  }

  @override
  String get tryDifferentAccount => 'दूसरा खाता आज़माएँ';

  @override
  String connectedCountBadge(int count) {
    return '$count कनेक्ट हैं';
  }

  @override
  String moreAccountsCount(int count) {
    return '+$count और';
  }

  @override
  String get identityConfirmBody =>
      'यह एक संवेदनशील कार्रवाई है, इसलिए Casama पहले आपसे पुष्टि करता है। तभी आगे बढ़ें जब इसे आपने शुरू किया हो। यदि इसके बजाय यहाँ PIN पूछा जाना चाहिए, तो ऐप लॉक में एक सेट करें।';

  @override
  String get identityConfirmTakeControlBody =>
      'इस कंप्यूटर, इसकी साइन-इन साइटों और फ़ाइलों का नियंत्रण आपके हाथ में आने वाला है। तभी आगे बढ़ें जब आपका यही इरादा हो। यदि इसके बजाय यहाँ PIN पूछा जाना चाहिए, तो ऐप लॉक में एक सेट करें।';

  @override
  String get identityConfirmContinue => 'जारी रखें';

  @override
  String get identityCheckTimedOut =>
      'कुछ नहीं किया गया: जाँच का समय समाप्त हो गया।';

  @override
  String get updateCheckChecking => 'अपडेट की जाँच की जा रही है…';

  @override
  String updateCheckUpToDate(String version) {
    return 'Casama अप टू डेट है ($version)।';
  }

  @override
  String get updateCheckFailed =>
      'अपडेट की जाँच नहीं हो सकी। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get cardProductsView => 'देखें';

  @override
  String cardProductsViewAt(String store) {
    return '$store देखें';
  }

  @override
  String connectedAccountNumbered(int n) {
    return 'खाता $n';
  }

  @override
  String get fullAppNeeded =>
      'casama.ai से पूर्ण Linux ऐप (AppImage या tar.gz) की आवश्यकता है';

  @override
  String get fullAppNeededShort => 'पूर्ण ऐप';

  @override
  String get snapMicNotAllowed =>
      'Casama अभी माइक्रोफ़ोन का उपयोग नहीं कर सकता। इसे App Center → Casama → अनुमतियाँ में अनुमति दें, या चलाएँ: snap connect casama:audio-record';

  @override
  String get pinBot => 'पिन करें';

  @override
  String get unpinBot => 'अनपिन करें';

  @override
  String get maxPinnedBots => 'अधिकतम 4 बॉट पिन किए जा सकते हैं।';

  @override
  String get navInbox => 'इनबॉक्स';

  @override
  String needsYouUpdatesSuffix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n अपडेट',
      one: '$n अपडेट',
      zero: '0 अपडेट',
    );
    return '· $_temp0';
  }

  @override
  String askBotPlaceholder(String name) {
    return '$name से पूछें';
  }

  @override
  String get mentionTip =>
      'किसी दूसरे बॉट या ऐप का उल्लेख करने के लिए @ टाइप करें';

  @override
  String get topicsSheetTitle => 'विषय';

  @override
  String get workingEllipsis => 'काम हो रहा है…';

  @override
  String get settingsNotificationsTitle => 'सूचनाएँ और ईमेल';

  @override
  String get settingsNotificationsRow => 'शांत घंटे, पुश अलर्ट और ईमेल अपडेट';

  @override
  String get settingsSecurityRow => 'खाता, दो-चरणीय साइन-इन, पासकी और ऐप लॉक';

  @override
  String get settingsAdvancedRow =>
      'कंप्यूटर, सीक्रेट्स, कुंजियाँ, डिवाइस और चैट विकल्प';

  @override
  String get settingsAdvancedInfraSection => 'इन्फ़्रास्ट्रक्चर और कुंजियाँ';

  @override
  String get settingsAdvancedDevicesSection => 'डिवाइस और सतहें';

  @override
  String get settingsAdvancedChatSection => 'चैट और ऐप व्यवहार';

  @override
  String get settingsSandboxProviderTitle => 'सैंडबॉक्स प्रदाता';

  @override
  String get settingsSandboxProviderRow =>
      'चुनें कि बॉट कंप्यूटर कहाँ चलें या अपनी खुद की API कुंजी लाएँ';

  @override
  String get reachabilityOfflineTitle => 'सर्वर तक नहीं पहुँच पा रहे';

  @override
  String get reachabilityDockerTitle => 'Docker नहीं चल रहा है';

  @override
  String get reachabilityReconnecting => 'फिर से कनेक्ट हो रहा है…';

  @override
  String get reachabilityBackOnline => 'वापस ऑनलाइन';

  @override
  String get reachabilityOfflineHint => 'स्वचालित रूप से फिर से प्रयास जारी है';

  @override
  String get reachabilityDockerHint =>
      'अपना सर्वर शुरू करने के लिए Docker खोलें';

  @override
  String get reachabilityServerOfflineHint =>
      'जाँचें कि होस्ट कंप्यूटर जाग रहा है';

  @override
  String get reachabilityRetry => 'फिर से कोशिश करें';

  @override
  String get liveTrayWaitingForYou => 'आपका इंतज़ार कर रहा है';

  @override
  String get liveTrayThinking => 'सोच रहा है…';

  @override
  String liveTrayReplyHint(String name) {
    return '$name को जवाब दें…';
  }

  @override
  String get liveTrayStop => 'रोकें';

  @override
  String get liveTrayNoMessages => 'अभी तक कोई संदेश नहीं';

  @override
  String get liveTrayExpand => 'हाल के संदेश दिखाएँ';

  @override
  String get liveTrayCollapse => 'हाल के संदेश छिपाएँ';

  @override
  String liveTrayOpening(String target) {
    return '$target खोला जा रहा है';
  }

  @override
  String liveTrayClicking(String target) {
    return '$target पर क्लिक किया जा रहा है';
  }

  @override
  String get liveTrayTyping => 'टाइप किया जा रहा है…';

  @override
  String get liveTrayReadingPage => 'पेज पढ़ा जा रहा है';

  @override
  String liveTrayPressing(String key) {
    return '$key दबाया जा रहा है';
  }

  @override
  String get liveTrayUsingDesktop => 'डेस्कटॉप का उपयोग किया जा रहा है';

  @override
  String get appBrowserModeAuto => 'स्मार्ट (अनुशंसित)';

  @override
  String get appBrowserModeAutoHelp =>
      'जब आप डेस्कटॉप पर मौजूद हों, या जब किसी साइट को आपकी ज़रूरत हो, तब इस डिवाइस का उपयोग होता है; रूटीन और बैकग्राउंड कार्यों के लिए बॉट के कंप्यूटर का उपयोग होता है।';

  @override
  String get sidePanelBrowser => 'ब्राउज़र';

  @override
  String get liveStatusWorking => 'काम कर रहा है';

  @override
  String get liveStatusInControl => 'नियंत्रण में';

  @override
  String get liveStatusInteractive => 'इंटरैक्टिव';

  @override
  String get appBrowserRequestMobileSite => 'मोबाइल साइट का अनुरोध करें';

  @override
  String get appBrowserRequestDesktopSite => 'डेस्कटॉप साइट का अनुरोध करें';

  @override
  String appBrowserRememberedFor(String host) {
    return '$host के लिए याद रखा गया';
  }

  @override
  String get appBrowserPageZoom => 'पेज ज़ूम';

  @override
  String get appBrowserFindInPageItem => 'पेज में खोजें';

  @override
  String get appBrowserFindInPage => 'पेज में खोजें';

  @override
  String get appBrowserCopyLink => 'लिंक कॉपी करें';

  @override
  String get appBrowserLinkCopied => 'लिंक कॉपी हो गया';

  @override
  String get appBrowserSharePage => 'पेज साझा करें';

  @override
  String get appBrowserOpenInSystemBrowser => 'सिस्टम ब्राउज़र में खोलें';

  @override
  String appBrowserClearDataFor(String host) {
    return '$host के लिए डेटा साफ़ करें…';
  }

  @override
  String appBrowserClearDataForTitle(String host) {
    return '$host के लिए डेटा साफ़ करें';
  }

  @override
  String get appBrowserSettingsItem => 'ब्राउज़र सेटिंग्स';

  @override
  String get appBrowserClearBrowserData => 'ब्राउज़र डेटा साफ़ करें';

  @override
  String get appBrowserClearCache => 'कैश साफ़ करें';

  @override
  String get appBrowserClearCacheHelp =>
      'साइन-इन बनाए रखते हुए पुराने पेजों को ठीक करता है';

  @override
  String get appBrowserClearCookies => 'कुकीज़ और साइन-इन साफ़ करें';

  @override
  String get appBrowserClearCookiesHelp => 'साइटों से साइन आउट करता है';

  @override
  String get appBrowserClearStorage => 'साइट संग्रहण साफ़ करें';

  @override
  String get appBrowserClearStorageHelp =>
      'स्थानीय संग्रहण, IndexedDB और सर्विस वर्कर';

  @override
  String get appBrowserClearEverything => 'सब कुछ साफ़ करें';

  @override
  String appBrowserClearEverythingHelp(String site) {
    return '$site के लिए कैश, कुकीज़ और संग्रहण';
  }

  @override
  String get appBrowserOptions => 'ब्राउज़र विकल्प';

  @override
  String appBrowserExternalBlocked(String scheme) {
    return 'बाहरी ऐप ($scheme://) खोलना अवरुद्ध किया गया';
  }

  @override
  String get appBrowserOpenAnyway => 'खोलें';

  @override
  String get appBrowserUserAgent => 'User-Agent';

  @override
  String get appBrowserCustomUserAgent => 'कस्टम User-Agent';

  @override
  String get appBrowserDefaultZoom => 'डिफ़ॉल्ट पेज ज़ूम';

  @override
  String get appBrowserPageAppearance => 'पेज का रूप';

  @override
  String get appBrowserFollowCasama => 'Casama का अनुसरण करें';

  @override
  String get appBrowserMediaAutoplay => 'मीडिया ऑटोप्ले';

  @override
  String get appBrowserAutoplayRequireTap => 'टैप आवश्यक करें';

  @override
  String get appBrowserAutoplayAllowMuted => 'म्यूट होने पर अनुमति दें';

  @override
  String get appBrowserDisplayIdentity => 'प्रदर्शन और पहचान';

  @override
  String get appBrowserDefaultSitesHelp =>
      'सभी साइटों के लिए डिफ़ॉल्ट (ब्राउज़र मेनू में प्रति साइट भी बदला जा सकता है)';

  @override
  String get appBrowserPrivacyContent => 'गोपनीयता और सामग्री';

  @override
  String get appBrowserBlockExternal => 'बाहरी ऐप लिंक अवरुद्ध करें';

  @override
  String get appBrowserBlockExternalHelp =>
      'साइटों को Casama से बाहर अन्य ऐप्स में रीडायरेक्ट करने से रोकता है';

  @override
  String get appBrowserBlockPopups => 'पॉप-अप ब्लॉक करें';

  @override
  String get appBrowserPopupsBlocked => 'पॉप-अप अवरुद्ध हैं';

  @override
  String get appBrowserPopupsSameTab => 'पॉप-अप उसी टैब में खुलते हैं';

  @override
  String get appBrowserJavaScript => 'JavaScript';

  @override
  String get appBrowserJavaScriptHelp =>
      'बॉटों के लिए पेज पढ़ने और उनसे इंटरैक्ट करने के लिए आवश्यक';

  @override
  String get appBrowserBlockThirdPartyCookies =>
      'तृतीय-पक्ष कुकीज़ अवरुद्ध करें';

  @override
  String get appBrowserBlockThirdPartyCookiesHelp =>
      'क्रॉस-साइट ट्रैकिंग सीमित करता है';

  @override
  String get appBrowserSiteOverrides => 'साइट ओवरराइड';

  @override
  String get appBrowserResetOverride => 'ओवरराइड रीसेट करें';

  @override
  String get sessionExpiredMessage =>
      'आपका सत्र समाप्त हो गया है या फिर से साइन-इन करने की ज़रूरत है।';

  @override
  String get outOfCreditsUnavailableTitle => 'मुफ़्त क्रेडिट उपलब्ध नहीं हैं';

  @override
  String get outOfCreditsUnavailableBody =>
      'कृपया अपनी खुद की मॉडल कुंजी जोड़ें, अपग्रेड करें या मदद के लिए सहायता से संपर्क करें।';

  @override
  String get liveClearBrowserData => 'ब्राउज़र डेटा साफ़ करें…';

  @override
  String get liveGoToUrl => 'URL पर जाएँ';

  @override
  String get liveGoToUrlHelp => 'कंप्यूटर ब्राउज़र में पता खोलता है।';

  @override
  String get routineTriggerListening => 'सुन रहा है';

  @override
  String get routineTriggerSettingUp => 'सेट अप हो रहा है…';

  @override
  String get routineTriggerRemoving => 'हटाया जा रहा है';

  @override
  String get routineConditionLabel => 'केवल तभी जब… (वैकल्पिक)';

  @override
  String get routineConditionHintVip =>
      'जैसे अत्यावश्यक ग्राहक बग या VIP प्रेषक';

  @override
  String get routineConditionHintInvoice =>
      'जैसे अत्यावश्यक ग्राहक बग या \$500 से अधिक का इनवॉइस';

  @override
  String get routineCooldown => 'कूलडाउन';

  @override
  String get routineTestTesting => 'परीक्षण हो रहा है…';

  @override
  String get routineTestTrigger => 'ट्रिगर जाँचें';

  @override
  String get routineTestMatched =>
      'परीक्षण ईवेंट मेल खाया — यह रूटीन सक्रिय होगा।';

  @override
  String routineTestSkipped(String reason) {
    return 'परीक्षण ईवेंट छोड़ा गया ($reason)।';
  }

  @override
  String get routineRevealSecret => 'सीक्रेट दिखाएँ';

  @override
  String get routineSecretCopiedOnce =>
      'साइनिंग सीक्रेट क्लिपबोर्ड पर कॉपी हो गया (एक बार दिखाया गया)।';

  @override
  String get routineRotateSecret => 'सीक्रेट रोटेट करें';

  @override
  String get routineSecretRotated =>
      'नया साइनिंग सीक्रेट क्लिपबोर्ड पर कॉपी हो गया।';

  @override
  String get routineRecentEvents => 'हाल के ईवेंट';

  @override
  String get routineNoEvents => 'अभी तक कोई ईवेंट प्राप्त नहीं हुआ।';

  @override
  String get routineNudgeEvent =>
      'बिना किसी खाली रन के तुरंत प्रतिक्रिया दें — क्या ईवेंट ट्रिगर पर स्विच करें?';

  @override
  String get routineNudgeUse => 'ईवेंट उपयोग करें';

  @override
  String get routineNoAppTriggers =>
      'रीयल-टाइम ऐप ईवेंट पर रूटीन ट्रिगर करने के लिए ऐप्स में कोई ऐप (Gmail, GitHub, Slack, Typeform, HubSpot…) कनेक्ट करें।';

  @override
  String get routineAppEvent => 'ऐप ईवेंट';

  @override
  String get routineDeviceEvent => 'डिवाइस ईवेंट';

  @override
  String get routineTargetPlace => 'जगह का नाम (जैसे घर, कार्यस्थल)';

  @override
  String get routineTargetApp => 'ऐप का नाम';

  @override
  String get routineTargetFolder => 'फ़ोल्डर का नाम (जैसे Downloads)';

  @override
  String get routineTargetSite => 'वेबसाइट होस्ट (जैसे github.com)';

  @override
  String get routineTargetGeneric => 'लक्ष्य';

  @override
  String get routineFilePattern => 'फ़ाइल पैटर्न (वैकल्पिक, जैसे *.pdf)';

  @override
  String get routineWebhookFormat => 'वेबहुक प्रारूप';

  @override
  String get routineWebhookStandard => 'Standard Webhooks (अनुशंसित)';

  @override
  String get routineWebhookBearer => 'Bearer टोकन';

  @override
  String get sandboxByoTitle => 'अपना खुद का सैंडबॉक्स प्रदाता लाएँ';

  @override
  String get sandboxByoHelp =>
      'चुनें कि नए बॉट कंप्यूटर कहाँ चलें। आपकी अपनी API कुंजी से चलने वाले कंप्यूटरों का बिल सीधे उसी प्रदाता से आता है, और Casama कंप्यूटर घंटों में उनका शुल्क \$0 रहता है।';

  @override
  String get sandboxByoDisabled =>
      'अपना खुद का सैंडबॉक्स प्रदाता लाना फ़िलहाल इस सर्वर के व्यवस्थापक द्वारा अक्षम है।';

  @override
  String get sandboxRunOn => 'नए कंप्यूटर इस पर चलेंगे';

  @override
  String sandboxDefaultProvider(String provider) {
    return 'डिफ़ॉल्ट ($provider)';
  }

  @override
  String get sandboxHideManualKey => 'मैन्युअल API कुंजी फ़ील्ड छिपाएँ';

  @override
  String sandboxConnectWithKey(String provider) {
    return 'या इसके बजाय $provider API कुंजी से कनेक्ट करें';
  }

  @override
  String get sandboxTestConnection => 'कनेक्शन जाँचें';

  @override
  String get sandboxSavedKeep => 'सहेजा गया — बनाए रखने के लिए खाली छोड़ें';

  @override
  String get sandboxAdminTitle => 'सैंडबॉक्स प्रदाता (कंप्यूटर)';

  @override
  String get sandboxAdminAllowOwn =>
      'वर्कस्पेस को अपनी खुद की सैंडबॉक्स API कुंजी लाने की अनुमति दें';

  @override
  String get sandboxAdminDefaultProvider =>
      'नए कंप्यूटरों के लिए डिफ़ॉल्ट प्रदाता';

  @override
  String get sandboxAdminDefaultDocker => 'डिफ़ॉल्ट (Docker / .env)';

  @override
  String get sandboxAdminSave => 'सैंडबॉक्स सेटिंग्स सहेजें';

  @override
  String sandboxSignInWith(String provider) {
    return '$provider से साइन इन करें';
  }

  @override
  String sandboxReauthHelp(String provider) {
    return 'आपका $provider कनेक्शन समाप्त हो गया या डिस्कनेक्ट हो गया। कंप्यूटर चलाना फिर से शुरू करने के लिए $provider से दोबारा साइन इन करें।';
  }

  @override
  String sandboxConnectedHelp(String provider) {
    return 'Casama आपकी $provider पहुँच को स्वचालित रूप से रीफ़्रेश करता है। किसी API कुंजी को कॉपी या रोटेट करने की ज़रूरत नहीं।';
  }

  @override
  String sandboxConnectHelp(String provider) {
    return 'API कुंजी कॉपी किए बिना एक क्लिक में अपना $provider खाता कनेक्ट करें। आप तय करें कि Casama को कौन-सी अनुमतियाँ मिलें।';
  }

  @override
  String sandboxMissingScopes(String scopes) {
    return 'अनुपलब्ध अनुमतियाँ: $scopes। फिर से कनेक्ट करें और उन्हें चुना हुआ रखें ताकि Casama कंप्यूटर शुरू और बंद कर सके।';
  }

  @override
  String sandboxWaitingSignIn(String provider) {
    return 'आपके ब्राउज़र में $provider साइन-इन की प्रतीक्षा की जा रही है…';
  }

  @override
  String sandboxReconnectWith(String provider) {
    return '$provider से फिर से कनेक्ट करें';
  }

  @override
  String get openLinkInCasama => 'Casama में खोलें';

  @override
  String limitOfferDaily(String plan, String to, String from) {
    return '$plan: $from के बजाय प्रति दिन $to';
  }

  @override
  String limitOfferSteps(String plan, int to, int from) {
    return '$plan: प्रति रन $from के बजाय $to चरण';
  }

  @override
  String limitOfferPerMonth(String price) {
    return '$price / माह';
  }

  @override
  String limitOfferGet(String plan) {
    return '$plan प्राप्त करें';
  }

  @override
  String limitOfferTry(String plan, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिनों के लिए $plan मुफ़्त आज़माएँ',
      one: '$days दिन के लिए $plan मुफ़्त आज़माएँ',
      zero: '0 दिन के लिए $plan मुफ़्त आज़माएँ',
    );
    return '$_temp0';
  }

  @override
  String get limitOfferSeeAll => 'सभी प्लान देखें';

  @override
  String appBrowserOtherBotUsing(String bot) {
    return '$bot इस ब्राउज़र का उपयोग कर रहा है';
  }

  @override
  String appBrowserOtherBotNeedsYou(String bot) {
    return '$bot को इस ब्राउज़र में आपकी ज़रूरत है';
  }

  @override
  String appBrowserOtherBotWantsSite(String site) {
    return '$site खोलना चाहता है';
  }

  @override
  String appBrowserLastUsedBy(String bot) {
    return 'अंतिम उपयोग: $bot';
  }

  @override
  String appBrowserLastUsedByOn(String bot, String site) {
    return '$site पर अंतिम उपयोग: $bot';
  }

  @override
  String appBrowserOpenBotChat(String bot) {
    return '$bot खोलें';
  }

  @override
  String get appBrowserShowPage => 'पेज दिखाएँ';

  @override
  String get screenHeldYouInControl => 'नियंत्रण आपके हाथ में है';

  @override
  String screenHeldHandsBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट में कंट्रोल अपने आप वापस मिल जाएगा',
      one: '$minutes मिनट में कंट्रोल अपने आप वापस मिल जाएगा',
      zero: '0 मिनट में कंट्रोल अपने आप वापस मिल जाएगा',
    );
    return '$_temp0';
  }

  @override
  String get screenHeldHandsBackSoon =>
      'एक मिनट से कम समय में नियंत्रण अपने आप वापस मिल जाएगा';

  @override
  String computerInUseOtherChat(String name) {
    return '$name किसी दूसरी चैट के लिए इस कंप्यूटर का उपयोग कर रहा है';
  }

  @override
  String get computerErrorSnapshotMissing =>
      'कंप्यूटर अपना पिछला स्नैपशॉट पुनर्स्थापित नहीं कर सका। फिर से कोशिश करें इसे नए सिरे से शुरू करता है।';

  @override
  String get computerErrorFileMissing =>
      'इस कंप्यूटर को आवश्यक फ़ाइल नहीं मिली। फिर से कोशिश करें इसे नए सिरे से शुरू करता है।';

  @override
  String get updatesManagedByMicrosoftStore =>
      'अपडेट Microsoft Store द्वारा प्रबंधित किए जाते हैं।';

  @override
  String get linuxCloseConfirmTitle => 'Casama बंद करें?';

  @override
  String get linuxCloseConfirmBody =>
      'इस डेस्कटॉप पर कोई सिस्टम ट्रे उपलब्ध नहीं है, इसलिए इस विंडो को बंद करने पर Casama बंद हो जाएगा। आपके सर्वर पर चल रहे बॉट काम करते रहेंगे, लेकिन Casama को फिर से खोले बिना आपको लाइव अपडेट या प्रॉम्प्ट नहीं दिखेंगे।';

  @override
  String get linuxCloseConfirmCancel => 'खुला रखें';

  @override
  String get inviteSheetTitle => 'अपना आमंत्रण भेजें';

  @override
  String get inviteSheetSubtitle => 'चुनें कि इसे कैसे भेजें।';

  @override
  String inviteSheetSubtitleNamed(String name) {
    return '$name के लिए। चुनें कि इसे कैसे भेजें।';
  }

  @override
  String get inviteCardHeadline => 'आपको Casama में आमंत्रित किया गया है';

  @override
  String inviteCardHeadlineNamed(String name) {
    return '$name, आपको Casama में आमंत्रित किया गया है';
  }

  @override
  String inviteCardPerkBonus(String amount) {
    return 'और पहली चैट के बाद $amount का मुफ़्त उपयोग';
  }

  @override
  String get inviteCardPerkScarce => 'वेटलिस्ट छोड़ें और तुरंत जुड़ें';

  @override
  String get inviteCardPerk => 'AI साथी जो आपके लिए काम पूरे करते हैं';

  @override
  String get inviteSendWhatsApp => 'WhatsApp';

  @override
  String get inviteSendTelegram => 'Telegram';

  @override
  String get inviteSendMessages => 'संदेश';

  @override
  String get inviteSendEmail => 'ईमेल';

  @override
  String get inviteSendMore => 'अधिक';

  @override
  String get inviteSendFailed =>
      'उस ऐप को खोला नहीं जा सका। इसके बजाय इसे अधिक से चुनें।';

  @override
  String get inviteEmailSubject => 'Casama के लिए आपका आमंत्रण';

  @override
  String get inviteStory => 'स्टोरी पर साझा करें';

  @override
  String get inviteStoryHelp =>
      'स्टोरीज़ और स्टेटस के लिए आपके QR कोड वाली तस्वीर';

  @override
  String get inviteQr => 'QR कोड दिखाएँ';

  @override
  String get inviteQrHelp => 'ऐसे दोस्त के लिए जो बिल्कुल पास है';

  @override
  String get inviteContacts => 'संपर्कों से';

  @override
  String get inviteContactsHelp =>
      'किसी दोस्त को चुनें। उनकी जानकारी इसी डिवाइस पर रहती है।';

  @override
  String get inviteCopyLinkHelp => 'इसे कहीं भी पेस्ट करें';

  @override
  String get inviteWatchFilm => 'Casama फ़िल्म देखें';

  @override
  String get inviteStoryHeadline => 'मैंने आपके लिए एक Casama आमंत्रण रखा है';

  @override
  String inviteStoryHeadlineNamed(String name) {
    return '$name, मैंने आपके लिए एक Casama आमंत्रण रखा है';
  }

  @override
  String get inviteStoryScan => 'जुड़ने के लिए स्कैन करें';

  @override
  String get inviteStoryShare => 'तस्वीर साझा करें';

  @override
  String get inviteStoryPick => 'तस्वीर चुनने के लिए स्वाइप करें';

  @override
  String get inviteStoryFailed => 'तस्वीर नहीं बनाई जा सकी। फिर से कोशिश करें।';

  @override
  String get inviteQrTitle => 'Casama से जुड़ने के लिए स्कैन करें';

  @override
  String get inviteQrBody =>
      'अपने दोस्त को इसे उनके फ़ोन के कैमरे से स्कैन करने दें।';

  @override
  String inviteQrCode(String code) {
    return 'कोड $code';
  }

  @override
  String get inviteQrShare => 'QR कोड साझा करें';

  @override
  String get inviteQrClose => 'बंद करें';

  @override
  String inviteContactsTitle(String name) {
    return '$name को भेजें';
  }

  @override
  String get inviteContactsTitlePlain => 'अपना आमंत्रण भेजें';

  @override
  String get inviteContactsBody =>
      'उनका नाम आमंत्रण पेज पर जाता है। इसके अलावा कुछ भी इस डिवाइस से बाहर नहीं जाता।';

  @override
  String get inviteContactsNone =>
      'इस संपर्क में कोई फ़ोन नंबर या ईमेल नहीं है। इसे भेजने का कोई और तरीका चुनें।';

  @override
  String get inviteContactsDenied =>
      'Casama आपके संपर्क नहीं देख सकता। सेटिंग्स में इसकी अनुमति दी जा सकती है।';

  @override
  String get inviteContactsOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get inviteStatJoined => 'शामिल हुए';

  @override
  String get inviteStatQualified => 'योग्य';

  @override
  String get inviteStatEarned => 'अर्जित';

  @override
  String get inviteStatLeft => 'शेष आमंत्रण';

  @override
  String get settingsFilm => 'Casama फ़िल्म देखें';

  @override
  String get settingsWordsFilm =>
      'परिचय वीडियो मूवी टूर डेमो ट्रेलर बारे में क्या है casama';

  @override
  String get madeWithCasama => 'Casama से निर्मित';

  @override
  String get runReelOffer => 'रीप्ले साझा करें';

  @override
  String runReelOfferHint(String bot) {
    return '$bot ने अपनी स्क्रीन पर जो किया उसका एक छोटा वीडियो बनाएँ';
  }

  @override
  String runReelSubtitle(String bot) {
    return 'काम करते हुए $bot का एक छोटा, तेज़ गति वाला वीडियो।';
  }

  @override
  String runReelPrivacy(String bot) {
    return 'इसमें दिखता है कि $bot की स्क्रीन पर क्या था। साझा करने से पहले इसे जाँचें।';
  }

  @override
  String runReelMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पल',
      one: '$count पल',
      zero: '0 पल',
    );
    return '$_temp0';
  }

  @override
  String get runReelWide => 'चौड़ा';

  @override
  String get runReelTall => 'लंबा';

  @override
  String get runReelMake => 'वीडियो बनाएँ';

  @override
  String get runReelSending => 'तस्वीरें भेजी जा रही हैं…';

  @override
  String get runReelRendering => 'वीडियो बनाया जा रहा है…';

  @override
  String get runReelReady => 'आपका रीप्ले तैयार है';

  @override
  String get runReelShare => 'साझा करें';

  @override
  String get runReelSave => 'सहेजें';

  @override
  String runReelShareText(String bot, String link) {
    return '$bot को Casama में यह करते देखें। अपना खुद का पाएँ: $link';
  }

  @override
  String runReelShareTextNoLink(String bot) {
    return '$bot को Casama में यह करते देखें।';
  }

  @override
  String get runReelLimit =>
      'आज के लिए रीप्ले की सीमा पूरी हो गई है। कल और बनाए जा सकते हैं।';

  @override
  String get runReelFailed =>
      'वीडियो नहीं बन सका। एक पल में फिर से कोशिश करें।';

  @override
  String get runReelBusy =>
      'रीप्ले अभी व्यस्त हैं। एक मिनट में फिर से कोशिश करें।';

  @override
  String get runReelOffline =>
      'आप ऑफ़लाइन हैं। कनेक्ट करें और फिर से कोशिश करें।';

  @override
  String get runReelUnavailable =>
      'यहाँ वीडियो नहीं बनाए जा सकते, इसलिए इसके बजाय आखिरी तस्वीर साझा की जा सकती है।';

  @override
  String get runReelSharePicture => 'तस्वीर साझा करें';

  @override
  String get runReelTryAgain => 'फिर से कोशिश करें';

  @override
  String shareMomentTitle(String bot) {
    return 'किसी को दिखाएँ कि $bot ने क्या बनाया?';
  }

  @override
  String get shareMomentSiteBody =>
      'आपकी साइट किसी के भी खोलने के लिए लाइव है।';

  @override
  String shareMomentFileBody(String name) {
    return '$name तैयार है।';
  }

  @override
  String shareMomentRunBody(String bot, int minutes) {
    return '$bot ने अपनी स्क्रीन पर $minutes मिनट तक काम किया। इसका रीप्ले साझा करें।';
  }

  @override
  String get shareMomentShare => 'साझा करें';

  @override
  String get shareMomentNotNow => 'अभी नहीं';

  @override
  String shareMomentSiteText(String bot, String url) {
    return '$bot ने मेरे लिए इसे Casama में बनाया: $url';
  }

  @override
  String shareMomentFileText(String bot) {
    return '$bot ने मेरे लिए इसे Casama में बनाया।';
  }

  @override
  String shareMadeWithCasama(String link) {
    return 'Casama से निर्मित: $link';
  }

  @override
  String get setappMembershipTitle => 'Setapp पर Casama';

  @override
  String get setappMembershipRow => 'आपकी Setapp सदस्यता में शामिल';

  @override
  String get setappMembershipIntro =>
      'Casama आपकी Setapp सदस्यता का हिस्सा है, इसलिए यहाँ खरीदने के लिए कुछ नहीं है और चुनने के लिए कोई प्लान नहीं है।';

  @override
  String get setappIncludedTitle => 'आपकी सदस्यता में क्या शामिल है';

  @override
  String get setappIncludedLocal =>
      'स्थानीय मॉडल: इस Mac पर बिना किसी सीमा और बिना किसी शुल्क के Ollama, LM Studio या vLLM चलाएँ।';

  @override
  String get setappIncludedKeys =>
      'आपकी अपनी कुंजियाँ: OpenAI, Anthropic, Gemini या OpenRouter को उनकी अपनी कीमतों पर उपयोग करें।';

  @override
  String get setappIncludedSandbox =>
      'आपके अपने सैंडबॉक्स: बॉट कंप्यूटरों को ऐसे प्रदाता पर चलाएँ जिसके लिए भुगतान पहले से चालू है।';

  @override
  String get setappIncludedServer =>
      'आपका अपना सर्वर: एक क्लिक में इस Mac या अपने किसी भी कंप्यूटर पर Casama इंस्टॉल करें।';

  @override
  String get setappIncludedCloud =>
      'Casama Cloud का मुफ़्त कोटा, बिना कुछ सेट अप किए बॉट और कंप्यूटर आज़माने के लिए।';

  @override
  String get setappLimitTitle =>
      'आपने Casama Cloud का मुफ़्त कोटा उपयोग कर लिया है';

  @override
  String get setappLimitBody =>
      'आपकी Setapp सदस्यता में ऐप शामिल है। Casama Cloud का मुफ़्त कोटा फ़िलहाल पूरा हो गया है, और यह अपने आप फिर भर जाएगा। तुरंत जारी रखने के लिए, कोई मॉडल कुंजी, स्थानीय मॉडल या अपना खुद का सर्वर उपयोग करें।';

  @override
  String setappLimitBodyReason(String reason) {
    return '$reason आपकी Setapp सदस्यता में ऐप शामिल है। तुरंत जारी रखने के लिए, कोई मॉडल कुंजी, स्थानीय मॉडल या अपना खुद का सर्वर उपयोग करें।';
  }

  @override
  String get setappAddKey => 'मॉडल कुंजी जोड़ें';

  @override
  String get setappOwnSandbox => 'अपना सैंडबॉक्स उपयोग करें';

  @override
  String get setappOwnServer => 'अपना सर्वर चलाएँ';

  @override
  String upgradeBannerTryPlus(int days) {
    return '$days दिनों के लिए Casama Plus मुफ़्त आज़माएँ';
  }

  @override
  String get upgradeBannerTryPlusBody =>
      '20 गुना दैनिक क्षमता, 10 बॉट और 30 घंटे का क्लाउड कंप्यूटर समय।';

  @override
  String get upgradeBannerPlus => 'Casama Plus पर अपग्रेड करें';

  @override
  String get upgradeBannerPlusBody =>
      'अधिक दैनिक क्षमता, 10 तक बॉट और क्लाउड कंप्यूटर समय।';

  @override
  String get paywallHeroLimitTitle => 'अधिक दैनिक सीमा के साथ आगे बढ़ें';

  @override
  String paywallHeroLimitSubtitleTrial(String plan, int days) {
    return '$plan आपकी दैनिक सीमा बढ़ाता है और इसे आज़माने के लिए $days दिन मुफ़्त शामिल हैं।';
  }

  @override
  String paywallHeroLimitSubtitle(String plan) {
    return '$plan आपकी दैनिक सीमा बढ़ाता है ताकि आपके बॉट लंबे कार्य पूरे कर सकें।';
  }

  @override
  String get paywallHeroOnboardingTitle => 'अपनी पूरी AI टीम अनलॉक करें';

  @override
  String get paywallHeroOnboardingSubtitle =>
      'अपने बॉट्स को उनका अपना क्लाउड कंप्यूटर, दैनिक रूटीन और काम करने के लिए 20 गुना अधिक क्षमता दें।';

  @override
  String paywallHeroFeatureTitle(String plan) {
    return '$plan के साथ अनलॉक करें';
  }

  @override
  String get paywallHeroDefaultTitle =>
      'आपके बॉट्स के काम करने के लिए अधिक क्षमता';

  @override
  String get paywallHeroDefaultSubtitle =>
      'उच्च दैनिक सीमाएँ, समर्पित क्लाउड कंप्यूटर और आपकी अनुपस्थिति में चलने वाले प्रोएक्टिव रूटीन।';

  @override
  String paywallFactDailyLimit(String amount) {
    return '$amount/दिन दैनिक सीमा';
  }

  @override
  String paywallFactDailyLimitMultiple(int mult, String amount) {
    return '${mult}x दैनिक सीमा ($amount/दिन)';
  }

  @override
  String paywallFactTasks(int count) {
    return '~$count कार्य / माह';
  }

  @override
  String paywallFactProactive(int count) {
    return '$count प्रोएक्टिव';
  }

  @override
  String get paywallDiffHeaderFeature => 'शामिल';

  @override
  String get paywallDiffHeaderFree => 'निःशुल्क';

  @override
  String get paywallDiffDailyLimit => 'दैनिक क्लाउड सीमा';

  @override
  String get paywallDiffBots => 'बॉट्स';

  @override
  String get paywallDiffComputer => 'क्लाउड कंप्यूटर';

  @override
  String get paywallDiffCheckins => 'प्रोएक्टिव अपडेट';

  @override
  String paywallEveryHours(int hours) {
    return 'हर $hours घंटे';
  }

  @override
  String get paywallTimelineTitle => 'आपका मुफ़्त ट्रायल कैसे काम करता है';

  @override
  String get paywallTimelineTodayTitle => 'आज — \$0 देय';

  @override
  String paywallTimelineTodayBody(String plan) {
    return '$plan तक तुरंत पहुँच: उच्च दैनिक सीमाएँ, अधिक बॉट और क्लाउड कंप्यूटर समय।';
  }

  @override
  String paywallTimelineMidTitle(int day) {
    return 'दिन $day — कोई दबाव नहीं';
  }

  @override
  String get paywallTimelineMidBodyWeb =>
      'ट्रायल समाप्त होने से पहले 1 टैप में कभी भी रद्द करें और कुछ भी भुगतान न करें।';

  @override
  String get paywallTimelineMidBodyStore =>
      'नवीनीकरण से पहले अपनी स्टोर सेटिंग में कभी भी रद्द करें।';

  @override
  String paywallTimelineEndTitle(int days) {
    return 'दिन $days — प्लान शुरू होता है';
  }

  @override
  String paywallTimelineEndBody(String price) {
    return 'पहले रद्द न करने पर $price।';
  }

  @override
  String paywallTimelineTrialCapNote(String trialCap, String paidCap) {
    return 'ट्रायल में $trialCap/दिन की क्लाउड सीमा शामिल है; सदस्यता लेने पर $paidCap/दिन।';
  }

  @override
  String get paywallTrustTrial =>
      'आज \$0 देय · कभी भी रद्द करें · अपने बॉट और इतिहास सुरक्षित रखें';

  @override
  String get paywallTrustPaid =>
      'कभी भी रद्द करें · बचे हुए क्रेडिट आगे जुड़ते हैं · अपना इतिहास सुरक्षित रखें';

  @override
  String get onboardingSkip => 'छोड़ें';

  @override
  String get onboardingNext => 'आगे';

  @override
  String get onboardingGetStarted => 'अपना पहला लक्ष्य चुनें';

  @override
  String get onboardingIntroSlide1Title => 'अपने खुद के कंप्यूटर वाला बॉट';

  @override
  String get onboardingIntroSlide1Body =>
      'Casama केवल जवाब नहीं देता। आपके बॉट अपने खुद के क्लाउड कंप्यूटर पर असली वेबसाइट खोलते हैं, कोड चलाते हैं और पेज बनाते हैं।';

  @override
  String get onboardingIntroChipBrowser => 'लाइव ब्राउज़र';

  @override
  String get onboardingIntroChipComputer => 'क्लाउड कंप्यूटर';

  @override
  String get onboardingIntroChipDocs => 'दस्तावेज़ और पेज';

  @override
  String get onboardingIntroSlide2Title => 'आपके असली टूल से जुड़ा हुआ';

  @override
  String get onboardingIntroSlide2Body =>
      'एक टैप में Gmail, Calendar, GitHub, Slack या Drive कनेक्ट करें ताकि आपके बॉट असली काम पढ़ सकें, ड्राफ़्ट कर सकें और व्यवस्थित कर सकें।';

  @override
  String get onboardingIntroSlide3Title => 'आपकी अनुपस्थिति में भी काम करता है';

  @override
  String get onboardingIntroSlide3Body =>
      'मॉर्निंग ब्रीफ़, प्राइस वॉच या इनबॉक्स जाँच एक बार सेट करें। आपकी टीम इसे शेड्यूल पर चलाती है और ज़रूरी होने पर आपको सूचित करती है।';

  @override
  String get onboardingIntroChipBrief => 'मॉर्निंग ब्रीफ़';

  @override
  String get onboardingIntroChipPrice => 'प्राइस वॉच';

  @override
  String get onboardingIntroChipInbox => 'इनबॉक्स जाँच';

  @override
  String get onboardingGoalTitle =>
      'आपके पहले बॉट को किस काम में मदद करनी चाहिए?';

  @override
  String get onboardingGoalSubtitle =>
      'एक चुनें ताकि हम आपके लिए शुरुआती कार्य सेट कर सकें। आप ये सभी कभी भी कर सकते हैं।';

  @override
  String get onboardingGoalMorningTitle => 'मेरा दिन और इनबॉक्स संभालें';

  @override
  String get onboardingGoalMorningBody =>
      'सुबह का सारांश, कैलेंडर तैयारी और ईमेल सारांश';

  @override
  String get onboardingGoalResearchTitle => 'मेरे लिए ब्राउज़ और शोध करें';

  @override
  String get onboardingGoalResearchBody =>
      'विकल्पों की तुलना करें, लाइव साइट जाँचें और कीमतें ट्रैक करें';

  @override
  String get onboardingGoalBuildTitle => 'पेज, दस्तावेज़ और कोड बनाएँ';

  @override
  String get onboardingGoalBuildBody =>
      'स्लाइड, वेबसाइट, स्क्रिप्ट और PDF बनाएँ';

  @override
  String get onboardingGoalOrganizeTitle => 'मेरे जीवन को व्यवस्थित रखें';

  @override
  String get onboardingGoalOrganizeBody =>
      'रिमाइंडर, यात्रा, पैकेज और दैनिक कार्य';

  @override
  String get postValueOfferTitle =>
      'पसंद आया? अपने बॉट को 20 गुना अधिक क्षमता दें।';

  @override
  String postValueOfferSubtitle(int days) {
    return 'निःशुल्क में \$0.25/दिन शामिल है। पूरी टीम अनलॉक करने के लिए $days दिनों के लिए Plus मुफ़्त आज़माएँ।';
  }

  @override
  String get postValueOfferSubtitleNoTrial =>
      'निःशुल्क में \$0.25/दिन शामिल है। पूरी टीम अनलॉक करने के लिए Plus पर अपग्रेड करें।';

  @override
  String get postValueOfferBullet1 =>
      '20 गुना अधिक दैनिक क्षमता (\$5/दिन, ट्रायल के दौरान \$1/दिन)';

  @override
  String get postValueOfferBullet1NoTrial =>
      '20 गुना अधिक दैनिक क्षमता (\$5/दिन बनाम निःशुल्क पर \$0.25/दिन)';

  @override
  String get postValueOfferBullet2 =>
      'हर महीने 30 घंटे का क्लाउड कंप्यूटर और लाइव ब्राउज़र';

  @override
  String get postValueOfferBullet3 =>
      '10 तक बॉट और हर 3 घंटे में प्रोएक्टिव रूटीन';

  @override
  String postValueOfferPrimaryTrial(int days) {
    return '$days-दिन का मुफ़्त ट्रायल शुरू करें';
  }

  @override
  String get postValueOfferPrimary => 'Plus प्लान देखें';

  @override
  String get postValueOfferSecondary => 'निःशुल्क के साथ जारी रखें';

  @override
  String get usagePillTryPlus => 'Plus आज़माएँ';

  @override
  String get usagePillUpgrade => 'अपग्रेड करें';

  @override
  String usagePillNearCap(int pct) {
    return 'आज $pct% · Plus आज़माएँ';
  }

  @override
  String usagePillNearCapNoTrial(int pct) {
    return 'आज $pct% · अपग्रेड करें';
  }

  @override
  String get firstReplyConnectNudge =>
      'Gmail या Calendar कनेक्ट करें ताकि आपका बॉट आपके असली शेड्यूल के साथ काम कर सके';

  @override
  String get firstReplyConnectAction => 'ऐप कनेक्ट करें';

  @override
  String upgradePromptTryTier(String tier, int days) {
    return '$days दिनों के लिए $tier मुफ़्त आज़माएँ';
  }

  @override
  String get onboardingIntroChipApprovals => 'कुछ भी करने से पहले पूछता है';

  @override
  String get onboardingWatchOverview => '60 सेकंड का ओवरव्यू देखें';

  @override
  String onboardingWatchDemo(int seconds) {
    return '$seconds सेकंड का डेमो देखें';
  }

  @override
  String get notificationsPrimerContextualBody =>
      'जब आपका बॉट कोई काम पूरा करे, रूटीन चलाए या उसे आपकी मंज़ूरी चाहिए, तब हम आपको बताएँगे।';

  @override
  String get paywallContinueFree => 'फ़्री के साथ जारी रखें';

  @override
  String get paywallHeroGoalMorningTitle =>
      'अपना मॉर्निंग ब्रीफ़ और इनबॉक्स ऑटोपायलट पर चलाएँ';

  @override
  String get paywallHeroGoalResearchTitle =>
      'अपने बॉट को 30 घंटे की लाइव ब्राउज़िंग दें';

  @override
  String get paywallHeroGoalBuildTitle =>
      '20× अधिक दैनिक क्षमता के साथ बनाएँ और प्रकाशित करें';

  @override
  String get paywallHeroGoalOrganizeTitle =>
      'अपना पूरा सप्ताह सुचारू रूप से चलाएँ';

  @override
  String get starterCapDailyRoutine => 'रूटीन';

  @override
  String get starterCapConnectsGmail => 'Gmail';

  @override
  String get starterCapGoogleCalendar => 'कैलेंडर';

  @override
  String get starterCapLiveBrowser => 'लाइव ब्राउज़र';

  @override
  String get starterCapPriceWatch => 'प्राइस वॉच';

  @override
  String get starterCapDeepResearch => 'शोध';

  @override
  String get starterCapLiveWebsite => 'वेबसाइट';

  @override
  String get starterCapSlidesPdf => 'स्लाइड्स';

  @override
  String get starterCapConnectsGithub => 'GitHub';

  @override
  String get starterCapSmartReminders => 'शेड्यूल करें';

  @override
  String get starterCrewsCardTitle => 'तैयार टीमें खोजें';

  @override
  String get starterCrewsCardSubtitle =>
      'काम, रिसर्च या ज़िंदगी के लिए तैयार बॉट जोड़ें';

  @override
  String get goalStarterGmailTitle => 'Summarize unread Gmail';

  @override
  String get goalStarterGmailSubtitle =>
      'Highlight key emails & draft quick replies';

  @override
  String get goalStarterCalendarTitle => 'Plan my week from Calendar';

  @override
  String get goalStarterCalendarSubtitle =>
      'Review upcoming events & block focus time';

  @override
  String get goalStarterGithubTitle => 'Triage GitHub issues & PRs';

  @override
  String get goalStarterGithubSubtitle =>
      'Summarize open issues & review pull requests';

  @override
  String get goalStarterSlackTitle => 'Catch up on Slack';

  @override
  String get goalStarterSlackSubtitle =>
      'Summarize key messages & action items';

  @override
  String get goalStarterNotionTitle => 'Summarize my Notion notes';

  @override
  String get goalStarterNotionSubtitle =>
      'Pull out open tasks & recent page updates';

  @override
  String get goalStarterDriveTitle => 'Review recent Drive docs';

  @override
  String get goalStarterDriveSubtitle =>
      'Find recent files & summarize key points';

  @override
  String get goalStarterMorningBriefTitle => 'Daily 8 AM morning brief';

  @override
  String get goalStarterMorningBriefSubtitle =>
      'Weather, top priorities & what to prep';

  @override
  String get goalStarterPlanWeekTitle => 'Plan my week ahead';

  @override
  String get goalStarterPlanWeekSubtitle =>
      'Turn your top priorities into a focused schedule';

  @override
  String get goalStarterNewsBriefTitle => 'Brief me on today’s news';

  @override
  String get goalStarterNewsBriefSubtitle =>
      'Browse live headlines & summarize in 5 bullets';

  @override
  String get goalStarterCompareHeadphonesTitle => 'Compare top headphones live';

  @override
  String get goalStarterCompareHeadphonesSubtitle =>
      'Browse real stores for prices under \$300';

  @override
  String get goalStarterPriceDropTitle => 'Track a price drop';

  @override
  String get goalStarterPriceDropSubtitle =>
      'Alert me daily when a product or flight drops';

  @override
  String get goalStarterLocalAiTitle => 'Research local AI models';

  @override
  String get goalStarterLocalAiSubtitle =>
      'Clean summary of this month’s top releases';

  @override
  String get goalStarterPortfolioSiteTitle => 'Build a portfolio site';

  @override
  String get goalStarterPortfolioSiteSubtitle =>
      'Create & publish a live Casama Page';

  @override
  String get goalStarterLaunchDeckTitle => 'Draft a 5-slide launch deck';

  @override
  String get goalStarterLaunchDeckSubtitle =>
      '90-day product launch plan ready to share';

  @override
  String get goalStarterWatchSiteTitle => 'Watch a site for daily changes';

  @override
  String get goalStarterWatchSiteSubtitle =>
      'Monitor a changelog or page & alert me';

  @override
  String get goalStarterTopPrioritiesTitle => 'Sort today’s top 3 priorities';

  @override
  String get goalStarterTopPrioritiesSubtitle =>
      'Focus my day & set reminders so nothing slips';

  @override
  String get goalStarterWeekendGetawayTitle => 'Plan a weekend getaway';

  @override
  String get goalStarterWeekendGetawaySubtitle =>
      'Compare live flights & hotels for next month';

  @override
  String get goalStarterBillsDeliveriesTitle => 'Track bills & deliveries';

  @override
  String get goalStarterBillsDeliveriesSubtitle =>
      'Set up a routine so nothing sneaks up on me';

  @override
  String get paywallCoreBestValue => 'सबसे बेहतर मूल्य';

  @override
  String paywallCoreSavePercent(int percent) {
    return '$percent% बचाएँ';
  }

  @override
  String get paywallCoreTrialToggleOn => 'मुफ़्त ट्रायल सक्षम है';

  @override
  String get paywallCoreTrialToggleOff => 'मुफ़्त ट्रायल सक्षम करें';

  @override
  String get paywallCoreMorePlans => 'और प्लान';

  @override
  String get paywallCoreFewerPlans => 'कम प्लान';

  @override
  String get paywallCoreCancelAnytime => 'कभी भी रद्द करें।';

  @override
  String paywallCoreTrialFreeShort(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन मुफ़्त',
      one: '1 दिन मुफ़्त',
    );
    return '$_temp0';
  }

  @override
  String paywallCorePricePerWeek(String price) {
    return '$price/सप्ताह';
  }

  @override
  String paywallCorePricePerMonth(String price) {
    return '$price/महीना';
  }

  @override
  String paywallCorePricePerYear(String price) {
    return '$price/वर्ष';
  }

  @override
  String paywallCoreStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन का मुफ़्त ट्रायल शुरू करें',
      one: '1 दिन का मुफ़्त ट्रायल शुरू करें',
    );
    return '$_temp0';
  }

  @override
  String get paywallCoreStartTrialGeneric => 'मुफ़्त ट्रायल शुरू करें';

  @override
  String paywallCoreCtaTrialTerms(String zero, String price) {
    return 'आज $zero, फिर $price। कभी भी रद्द करें।';
  }

  @override
  String paywallCoreCtaRenewingTerms(String price) {
    return '$price। कभी भी रद्द करें।';
  }

  @override
  String get paywallCoreTimelineToday => 'आज';

  @override
  String get paywallCoreTimelineTodayBody => 'पूरी एक्सेस अनलॉक हो गई';

  @override
  String paywallCoreTimelineDay(int day) {
    return 'दिन $day';
  }

  @override
  String paywallCoreTimelineBillingBody(String price) {
    return '$price का बिल लगेगा, कुछ भी न चुकाने के लिए पहले रद्द करें';
  }

  @override
  String get paywallCorePrivacy => 'गोपनीयता';

  @override
  String get paywallCoreTerms => 'शर्तें';

  @override
  String get paywallCoreDisclosureFreeTier =>
      'बुनियादी सुविधाएँ मुफ़्त हैं। भुगतान केवल प्रीमियम सुविधाओं के लिए आवश्यक है।';

  @override
  String paywallCoreDisclosure(
    String charge,
    String price,
    String cancellation,
  ) {
    return '$charge परीक्षण अवधि या मौजूदा बिलिंग अवधि समाप्त होने से पहले रद्द न करने पर आपकी सदस्यता $price पर अपने आप नवीनीकृत होगी। अगला शुल्क रोकने के लिए कभी भी $cancellation पर जाकर सदस्यता रद्द करें। दैनिक या अन्य समकक्ष कीमतें केवल तुलना के लिए हैं; ऊपर दी गई पूरी बिलिंग राशि ही ली जाएगी।';
  }

  @override
  String paywallCoreDisclosureTrialCharge(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days दिन का मुफ़्त ट्रायल, फिर $price। मुफ़्त परीक्षण के दौरान कोई भुगतान देय नहीं है।',
      one:
          '1 दिन का मुफ़्त ट्रायल, फिर $price। मुफ़्त परीक्षण के दौरान कोई भुगतान देय नहीं है।',
    );
    return '$_temp0';
  }

  @override
  String paywallCoreDisclosurePurchaseCharge(String price) {
    return 'खरीदारी के समय से आपसे $price लिया जाएगा।';
  }

  @override
  String paywallCoreCancelStore(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'App Store सदस्यता सेटिंग',
      'google_play': 'Google Play की सदस्यता सेटिंग',
      'other': 'स्टोर सदस्यता सेटिंग',
    });
    return '$_temp0';
  }

  @override
  String get defaultAssistant => 'डिफ़ॉल्ट असिस्टेंट';

  @override
  String get defaultAssistantHelp =>
      'Android पर Casama को अपने डिफ़ॉल्ट AI असिस्टेंट के रूप में सेट करें।';

  @override
  String get defaultAssistantActive =>
      'Casama आपका डिफ़ॉल्ट डिजिटल असिस्टेंट है।';
}
