// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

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
  String get tabTitleChat => 'الدردشة';

  @override
  String get tabTitleCall => 'المكالمة';

  @override
  String get tabTitleProject => 'المشروع';

  @override
  String get tabTitleGroupChat => 'دردشة جماعية';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get keepGoing => 'متابعة';

  @override
  String get keepGoingMessage => 'تابع من حيث توقفت.';

  @override
  String get startOver => 'البدء من جديد';

  @override
  String get continueRunHint =>
      'يكمل من حيث توقف، بميزانية جديدة، بدلًا من بدء الطلب من جديد.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get close => 'إغلاق';

  @override
  String get create => 'إنشاء';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get errorViewHint => 'إعادة تشغيل التطبيق ستحل المشكلة على الأرجح.';

  @override
  String get signInTitle => 'تسجيل الدخول إلى Casama';

  @override
  String get signUpTitle => 'إنشاء حسابك';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get haveAccount => 'لديك حساب؟ سجل الدخول';

  @override
  String get needAccount => 'جديد هنا؟ أنشئ حسابًا';

  @override
  String get magicLink => 'إرسال رابط تسجيل الدخول إلى بريدي';

  @override
  String get magicLinkSent =>
      'تحقق من بريدك الإلكتروني للعثور على رابط تسجيل الدخول.';

  @override
  String get continueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get continueWithApple => 'المتابعة باستخدام Apple';

  @override
  String get continueWithEmail => 'المتابعة بالبريد الإلكتروني';

  @override
  String get moreSignInOptions => 'خيارات أخرى';

  @override
  String get usePasswordInstead => 'استخدام كلمة مرور بدلًا من ذلك';

  @override
  String get checkInboxTitle => 'تحقق من صندوق الوارد';

  @override
  String checkInboxBody(String email) {
    return 'أرسلنا رابط تسجيل دخول ورمزًا من 6 أرقام إلى $email. اضغط على الرابط، أو اكتب الرمز هنا.';
  }

  @override
  String get emailCodeLabel => 'رمز من 6 أرقام';

  @override
  String get resendLink => 'إعادة الإرسال';

  @override
  String resendLinkIn(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'إعادة الإرسال بعد $secondsString ث';
  }

  @override
  String get useDifferentEmail => 'استخدام بريد إلكتروني آخر';

  @override
  String get authWrongPassword =>
      'البريد الإلكتروني وكلمة المرور غير متطابقين. حاول مرة أخرى، أو سجل الدخول برابط عبر البريد الإلكتروني بدلًا من ذلك.';

  @override
  String get authEmailNotConfirmed =>
      'أكد بريدك الإلكتروني أولًا: افتح الرابط الذي أرسلناه إليك.';

  @override
  String get authCodeInvalid =>
      'الرمز غير صحيح أو انتهت صلاحيته. تحقق من أحدث رسالة، أو اطلب رمزًا جديدًا.';

  @override
  String get authTooManyTries =>
      'محاولات كثيرة جدًا. انتظر دقيقة ثم حاول مرة أخرى.';

  @override
  String get authEmailCheckFailed =>
      'تعذّر إرسال هذا البريد الآن. حدّث Casama إن كان هناك تحديث متاح، ثم حاول مرة أخرى.';

  @override
  String tooManyRequestsWait(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      many: '$seconds ثانية',
      few: '$seconds ثوانٍ',
      two: 'ثانيتين',
      one: 'ثانية واحدة',
      zero: 'لحظة',
    );
    return 'طلبات كثيرة في وقت واحد. حاول مرة أخرى بعد $_temp0.';
  }

  @override
  String get tooManyRequestsReady => 'يمكنك المحاولة مرة أخرى الآن.';

  @override
  String computerInUseBy(String name) {
    return 'يستخدم $name هذا الكمبيوتر';
  }

  @override
  String get authAccountExists =>
      'يوجد حساب بهذا البريد الإلكتروني بالفعل. سجل الدخول بدلًا من ذلك.';

  @override
  String get authSignupDisabled => 'لا يقبل هذا الخادم تسجيلات جديدة.';

  @override
  String get useMagicLinkInstead => 'إرسال رابط إلى بريدي بدلًا من ذلك';

  @override
  String get invalidEmail => 'أدخل عنوان بريد إلكتروني صالحًا';

  @override
  String get passwordTooShort => 'استخدم 6 أحرف على الأقل';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get onboardingTitle => 'إعداد مساحة عملك';

  @override
  String get createWorkspace => 'إنشاء مساحة عمل';

  @override
  String get workspaceName => 'اسم مساحة العمل';

  @override
  String get joinWorkspace => 'الانضمام باستخدام رمز دعوة';

  @override
  String get inviteCode => 'رمز الدعوة';

  @override
  String get join => 'انضمام';

  @override
  String get addModelKeyTitle => 'إضافة مفتاح نموذج';

  @override
  String get addModelKeyBody =>
      'تستخدم البوتات مفتاحك الخاص من مزود النماذج. يُحفظ مشفرًا ولن يظهر مرة أخرى.';

  @override
  String get provider => 'المزود';

  @override
  String get label => 'التسمية';

  @override
  String get apiKey => 'مفتاح API';

  @override
  String get baseUrl => 'عنوان URL الأساسي';

  @override
  String get testKey => 'اختبار المفتاح';

  @override
  String keyOk(String model, int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'المفتاح يعمل ($model، $msString مللي ثانية)';
  }

  @override
  String keyFailed(String error) {
    return 'فشل اختبار المفتاح: $error';
  }

  @override
  String get createFirstBot => 'إنشاء أول بوت لك';

  @override
  String get botName => 'اسم البوت';

  @override
  String get model => 'النموذج';

  @override
  String get persona => 'التعليمات';

  @override
  String get personaHint =>
      'ما يفعله هذا البوت وكيف يعمل. تملأ الشخصية هذا الحقل، ويمكنك تعديله كما تشاء.';

  @override
  String get modelKey => 'مفتاح النموذج';

  @override
  String get navComputer => 'الكمبيوتر';

  @override
  String get navChats => 'الدردشات';

  @override
  String get navTasks => 'المهام';

  @override
  String get settingsConnectionsSection => 'الحسابات المرتبطة';

  @override
  String get advanced => 'متقدم';

  @override
  String get settingsAdvancedSummary => 'الأسرار، أجهزة الكمبيوتر، الأجهزة';

  @override
  String get bots => 'البوتات';

  @override
  String get newBot => 'بوت جديد';

  @override
  String get noBots => 'لا توجد بوتات بعد';

  @override
  String get botStatusIdle => 'خامل';

  @override
  String get botStatusWorking => 'يعمل';

  @override
  String get botStatusWaiting => 'بانتظارك';

  @override
  String sidebarMoreWorking(int count) {
    return '$count أخرى تعمل';
  }

  @override
  String get botStatusDisabled => 'معطل';

  @override
  String costToday(String cost) {
    return '$cost اليوم';
  }

  @override
  String get newChat => 'دردشة جديدة';

  @override
  String get conversations => 'المحادثات';

  @override
  String messageHint(String bot) {
    return 'مراسلة $bot';
  }

  @override
  String messageHintWithApps(String bot) {
    return 'مراسلة $bot · @ للإشارة إلى تطبيق';
  }

  @override
  String get mentionSectionBots => 'البوتات';

  @override
  String get mentionSectionApps => 'التطبيقات';

  @override
  String get mentionSectionAddToBot => 'إضافة إلى هذا البوت';

  @override
  String get mentionSectionConnect => 'ربط';

  @override
  String get mentionSectionStartGroup => 'بدء دردشة جماعية';

  @override
  String get mentionBadgeBot => 'بوت';

  @override
  String get mentionBadgeApp => 'تطبيق';

  @override
  String get mentionAddAction => 'إضافة';

  @override
  String get mentionConnectAction => 'ربط';

  @override
  String get mentionMaxApps =>
      'يمكنك الإشارة إلى 3 تطبيقات كحد أقصى في كل رسالة.';

  @override
  String get mentionRemovedApp => 'تطبيق تمت إزالته';

  @override
  String get send => 'إرسال';

  @override
  String get stop => 'إيقاف';

  @override
  String get thinking => 'يفكر…';

  @override
  String get chatTakingLonger => 'يستغرق وقتًا أطول من المعتاد…';

  @override
  String get chatDelayed => 'المحادثات متأخرة. اضغط لعرض الحالة';

  @override
  String get checkingItsWork => 'يراجع عمله…';

  @override
  String get mapFullScreen => 'ملء الشاشة';

  @override
  String get mapTitle => 'الخريطة';

  @override
  String runFailed(String message) {
    return '$message';
  }

  @override
  String get runCancelled => 'تم الإيقاف.';

  @override
  String emptyChat(String bot) {
    return 'ابدأ بتحية $bot.';
  }

  @override
  String get toolRunning => 'قيد التشغيل';

  @override
  String get toolFailedLabel => 'تعذر التنفيذ';

  @override
  String get toolOutput => 'المخرجات';

  @override
  String get remembered => 'تذكر شيئًا';

  @override
  String skillLoaded(String name) {
    return 'تم تحميل المهارة $name';
  }

  @override
  String checkpointSaved(String label) {
    return 'تم حفظ نقطة استعادة: $label';
  }

  @override
  String computerState(String state) {
    return 'الكمبيوتر $state';
  }

  @override
  String get activity => 'النشاط';

  @override
  String get timelineTitle => 'الخط الزمني للتشغيل';

  @override
  String get allEvents => 'الكل';

  @override
  String get filterTools => 'الأدوات';

  @override
  String get filterMessages => 'الرسائل';

  @override
  String get filterSystem => 'النظام';

  @override
  String get restore => 'استعادة';

  @override
  String get restoreConfirm =>
      'الرجوع إلى نقطة الاستعادة هذه؟ ستُستبدل الملفات التي تغيرت منذ ذلك الحين.';

  @override
  String get restored => 'تمت استعادة نقطة الاستعادة.';

  @override
  String get noRuns => 'لا توجد عمليات تشغيل بعد.';

  @override
  String get computerTitle => 'الكمبيوتر';

  @override
  String get computerStart => 'تشغيل';

  @override
  String get computerSleep => 'سكون';

  @override
  String get screen => 'الشاشة';

  @override
  String get terminal => 'الطرفية';

  @override
  String get files => 'الملفات';

  @override
  String get noScreen =>
      'لا شيء على الشاشة بعد. تظهر هنا صفحة المتصفح التي يفتحها البوت.';

  @override
  String get refresh => 'تحديث';

  @override
  String get upload => 'رفع';

  @override
  String get download => 'تنزيل';

  @override
  String get emptyFolder => 'هذا المجلد فارغ';

  @override
  String get noCheckpoints =>
      'تُحفظ تلقائيًا قبل التغييرات الخطرة، لتتمكن من التراجع عنها.';

  @override
  String get computerAsleep =>
      'الكمبيوتر في وضع السكون. ملفاته محفوظة، ويستيقظ عند الحاجة.';

  @override
  String get connectTerminal => 'اتصال';

  @override
  String get terminalDisconnected => 'انقطع الاتصال.';

  @override
  String get terminalReconnecting => 'يُعاد تشغيل الخادم، جارٍ إعادة الاتصال…';

  @override
  String get memory => 'الذاكرة';

  @override
  String get noMemories => 'لا شيء في الذاكرة بعد.';

  @override
  String get noMemoriesMatch => 'لا توجد عناصر مطابقة في الذاكرة.';

  @override
  String get clearSearch => 'مسح';

  @override
  String get addMemory => 'إضافة عنصر إلى الذاكرة';

  @override
  String get addMemoryHelp => 'شيء يجب أن يعرفه البوت دائمًا عنك أو عن عملك.';

  @override
  String get addMemoryFactHint => 'مثال: تبدأ سنتنا المالية في أبريل.';

  @override
  String get addMemoryPreferenceHint => 'مثال: اجعل الملخصات أقل من خمس نقاط.';

  @override
  String get memoryAdded => 'تمت الإضافة إلى الذاكرة';

  @override
  String get pin => 'تثبيت';

  @override
  String get unpin => 'إلغاء التثبيت';

  @override
  String get deleteMemoryConfirm => 'نسيان هذا العنصر؟ لا يمكن التراجع عن ذلك.';

  @override
  String get skills => 'المهارات';

  @override
  String get noSkills =>
      'لا توجد مهارات بعد. المهارات تعليمات تحملها البوتات عند الحاجة.';

  @override
  String get newSkill => 'مهارة جديدة';

  @override
  String get skillName => 'الاسم (أحرف صغيرة وشرطات)';

  @override
  String get skillDescription => 'وصف في سطر واحد';

  @override
  String get skillBody => 'التعليمات (Markdown)';

  @override
  String get enabled => 'مفعل';

  @override
  String get settings => 'الإعدادات';

  @override
  String get workspace => 'مساحة العمل';

  @override
  String get switchWorkspace => 'تبديل مساحة العمل';

  @override
  String get modelKeys => 'مفاتيح النماذج';

  @override
  String get moreProviders => 'مزودون آخرون';

  @override
  String get integrationsAdvancedSummary => 'Composio وPipedream وخوادم مخصصة';

  @override
  String get toolPermissions => 'أذونات الأدوات';

  @override
  String get devicesAdvancedSummary =>
      'مدة الاحتفاظ، النماذج الخاصة، البوتات التي لديها وصول';

  @override
  String get companionAdvancedSummary =>
      'الأوامر، الأدوات المحلية (MCP)، وكلاء البرمجة';

  @override
  String get noKeys => 'لا توجد مفاتيح نماذج بعد.';

  @override
  String get addKey => 'إضافة مفتاح';

  @override
  String get usage => 'الاستخدام';

  @override
  String get language => 'اللغة';

  @override
  String inviteSent(String email) {
    return 'تم إرسال الدعوة إلى $email.';
  }

  @override
  String get botProfile => 'ملف البوت';

  @override
  String get groupMembers => 'البوتات في هذه الدردشة';

  @override
  String get groupMembersHelp =>
      'لكل بوت ذاكرته وإعداداته الخاصة. اضغط على أي بوت لفتح ملفه الشخصي.';

  @override
  String get botAdvancedSummary =>
      'تطبيقات الدردشة، الروابط، القواعد، عمليات التتبع، المكونات الإضافية، النشاط';

  @override
  String get botActivityRow => 'كل عملية تشغيل، خطوة بخطوة';

  @override
  String get createBotAdvancedSummary => 'مفتاح النموذج والنموذج';

  @override
  String get botProfileSection => 'الملف الشخصي';

  @override
  String get botBrain => 'العقل';

  @override
  String get botAbilities => 'القدرات';

  @override
  String get botSchedule => 'الجدول';

  @override
  String get chatComputerLive => 'يعمل على الكمبيوتر الخاص به';

  @override
  String get autonomy => 'الاستقلالية';

  @override
  String get autonomyAskAlways => 'السؤال قبل أي إجراء';

  @override
  String get autonomyAskRisky => 'السؤال قبل الإجراءات الخطرة';

  @override
  String get autonomyAutonomous => 'التصرف باستقلالية';

  @override
  String get saved => 'تم الحفظ.';

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'منذ $nString دقيقة',
      many: 'منذ $nString دقيقة',
      few: 'منذ $nString دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة واحدة',
      zero: 'الآن',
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
      other: 'منذ $nString ساعة',
      many: 'منذ $nString ساعة',
      few: 'منذ $nString ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة واحدة',
      zero: 'الآن',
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
      other: 'منذ $nString يوم',
      many: 'منذ $nString يومًا',
      few: 'منذ $nString أيام',
      two: 'منذ يومين',
      one: 'أمس',
      zero: 'اليوم',
    );
    return '$_temp0';
  }

  @override
  String get aBot => 'بوت';

  @override
  String get addIntegration => 'إضافة تكامل';

  @override
  String get addSecret => 'إضافة سر';

  @override
  String get allowedHosts => 'المضيفون المسموح بهم';

  @override
  String get allowedHostsHelp => 'مفصولة بفواصل، مثل api.github.com';

  @override
  String get alwaysAllow => 'السماح دائمًا';

  @override
  String get approval => 'الموافقة';

  @override
  String get approvalAlreadyDecided =>
      'تم البت في هذا الطلب بالفعل أو انتهت صلاحيته.';

  @override
  String get approvals => 'الموافقات';

  @override
  String get approve => 'موافقة';

  @override
  String get approved => 'تمت الموافقة';

  @override
  String get authHeaderOptional => 'ترويسة Authorization (اختيارية)';

  @override
  String get authSecretName => 'اسم سر المصادقة (اختياري)';

  @override
  String get authSecretNameHelp =>
      'اسم سر من «الإعدادات ← الأسرار»، يُرسل كرمز مميز من نوع bearer';

  @override
  String get baseUrlOptional => 'عنوان URL الأساسي (اختياري)';

  @override
  String get blankBot => 'فارغ';

  @override
  String get defaultBotName => 'Chief';

  @override
  String get chooseModel => 'اختيار نموذج';

  @override
  String get createBotNeedsModel => 'اختر نموذجًا أعلاه لإنشاء هذا البوت.';

  @override
  String get createBotKeyRejected =>
      'رفض المزود هذا المفتاح. تحقق منه في «الإعدادات ← مفاتيح النماذج»، أو اختر مفتاحًا آخر.';

  @override
  String get createBotDiscardTitle => 'تجاهل هذا البوت؟';

  @override
  String get createBotDiscardBody => 'ستفقد ما أدخلته هنا.';

  @override
  String get searchModels => 'ابحث عن نموذج أو اكتب معرف نموذج';

  @override
  String get recommendedModels => 'المقترحة';

  @override
  String get allModels => 'كل النماذج';

  @override
  String useCustomModel(String id) {
    return 'استخدام «$id»';
  }

  @override
  String modelListFallback(String reason) {
    return 'تُعرض النماذج المقترحة. $reason لا يزال بإمكانك كتابة أي معرف نموذج.';
  }

  @override
  String get noModelsFound => 'لا توجد نماذج مطابقة.';

  @override
  String get addModelKeyFirst =>
      'أضف مفتاح نموذج أولًا. يستخدمه البوت للتفكير، ويُحفظ مشفرًا ولن يظهر مرة أخرى.';

  @override
  String get composioToolkits =>
      'مجموعات الأدوات (مفصولة بفواصل، مثل github, gmail)';

  @override
  String get copySecret => 'نسخ السر';

  @override
  String get cronExpression => 'تعبير Cron';

  @override
  String get cronHelp => 'الدقيقة الساعة اليوم الشهر يوم الأسبوع';

  @override
  String get denied => 'مرفوض';

  @override
  String get deny => 'رفض';

  @override
  String get everyHour => 'كل ساعة';

  @override
  String get expired => 'منتهي الصلاحية';

  @override
  String get inbox => 'صندوق الوارد';

  @override
  String get integrationName => 'الاسم';

  @override
  String get integrationNameHelp => 'أحرف إنجليزية صغيرة وأرقام وشرطات سفلية';

  @override
  String get integrationType => 'النوع';

  @override
  String get integrations => 'التكاملات';

  @override
  String get kindMcp => 'خادم MCP';

  @override
  String get kindOpenapi => 'OpenAPI';

  @override
  String get markAllRead => 'تعليم الكل كمقروء';

  @override
  String get newRoutine => 'روتين جديد';

  @override
  String get noIntegrationsForBot =>
      'أضف التكاملات في الإعدادات أولًا، ثم فعلها لهذا البوت هنا.';

  @override
  String get noRoutines => 'لا توجد إجراءات روتينية بعد';

  @override
  String get noSecrets => 'لا توجد أسرار بعد';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get openInbox => 'فتح صندوق الوارد';

  @override
  String get pipedreamApps => 'التطبيقات (مفصولة بفواصل)';

  @override
  String get pipedreamClientId => 'معرف العميل';

  @override
  String get pipedreamClientSecret => 'سر العميل';

  @override
  String get pipedreamProject => 'معرف المشروع';

  @override
  String get riskHigh => 'خطورة عالية';

  @override
  String get riskLow => 'خطورة منخفضة';

  @override
  String get riskMedium => 'خطورة متوسطة';

  @override
  String get routineGithub => 'عند أحداث GitHub';

  @override
  String get routineInstructions => 'التعليمات';

  @override
  String get routineInstructionsHint => 'ماذا يجب أن يفعل البوت في كل مرة؟';

  @override
  String get routineName => 'الاسم';

  @override
  String get routineEditTitle => 'تعديل الروتين';

  @override
  String get routineEditSubtitle => 'غير ما يفعله ومتى يعمل.';

  @override
  String get routineRecentRuns => 'آخر عمليات التشغيل';

  @override
  String get routineNoRuns => 'لم يعمل بعد.';

  @override
  String get routineSaved => 'تم حفظ الروتين';

  @override
  String get routineStarted => 'بدأ الروتين';

  @override
  String get routineWebhook => 'عند استدعاء Webhook';

  @override
  String get routines => 'الإجراءات الروتينية';

  @override
  String get routineAdvancedSummary =>
      'مشغلات GitHub وWebhook، وCron، والمنطقة الزمنية';

  @override
  String get routineRepeatDaily => 'كل يوم';

  @override
  String get routineRepeatWeekdays => 'أيام العمل';

  @override
  String get routineRepeatWeekly => 'كل أسبوع';

  @override
  String get routineDay => 'اليوم';

  @override
  String get routineTimeLabel => 'الوقت';

  @override
  String get routineRunsAt => 'يعمل في';

  @override
  String routineTimesIn(String timezone) {
    return 'الأوقات حسب $timezone';
  }

  @override
  String routineCustomSchedule(String schedule) {
    return 'مخصص: $schedule';
  }

  @override
  String get routineOtherTriggers => 'مشغلات أخرى';

  @override
  String cronEveryMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'كل $nString دقيقة',
      many: 'كل $nString دقيقة',
      few: 'كل $nString دقائق',
      two: 'كل دقيقتين',
      one: 'كل دقيقة',
      zero: 'كل $nString دقيقة',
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
      other: 'كل $nString ساعة',
      many: 'كل $nString ساعة',
      few: 'كل $nString ساعات',
      two: 'كل ساعتين',
      one: 'كل ساعة',
      zero: 'كل $nString ساعة',
    );
    return '$_temp0';
  }

  @override
  String cronHourlyAt(String minute) {
    return 'كل ساعة عند الدقيقة :$minute';
  }

  @override
  String cronDailyAt(String time) {
    return 'كل يوم في $time';
  }

  @override
  String cronWeekdaysAt(String time) {
    return 'أيام العمل في $time';
  }

  @override
  String cronWeekendsAt(String time) {
    return 'عطلات نهاية الأسبوع في $time';
  }

  @override
  String cronDaysAt(String days, String time) {
    return '$days في $time';
  }

  @override
  String cronMonthlyAt(int day, String time) {
    return 'اليوم $day من كل شهر في $time';
  }

  @override
  String cronAnd(String items, String last) {
    return '$items و$last';
  }

  @override
  String cronDays(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'كل أحد',
      'mon': 'كل اثنين',
      'tue': 'كل ثلاثاء',
      'wed': 'كل أربعاء',
      'thu': 'كل خميس',
      'fri': 'كل جمعة',
      'sat': 'كل سبت',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String cronDay(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'الأحد',
      'mon': 'الاثنين',
      'tue': 'الثلاثاء',
      'wed': 'الأربعاء',
      'thu': 'الخميس',
      'fri': 'الجمعة',
      'sat': 'السبت',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String get headlessScreenTitle => 'شاهد البوت وهو يعمل مباشرة';

  @override
  String get headlessScreenEmpty =>
      'يعمل هذا الكمبيوتر بالمتصفح فقط ليبقى خفيفًا. سترى صفحات الويب هنا عندما يفتح إحداها. بدل إلى سطح المكتب لمشاهدة التطبيقات والتحكم فيها أيضًا.';

  @override
  String get headlessScreenChecking => 'يبحث عن صفحات كل بضع ثوانٍ';

  @override
  String get headlessBrowserOnly => 'المتصفح فقط';

  @override
  String get switchedToDesktopHere =>
      'تم التبديل إلى سطح المكتب. ستظهر شاشته هنا عندما يصبح جاهزًا.';

  @override
  String get desktopBarLabel => 'سطح المكتب · يستخدم ذاكرة أكثر';

  @override
  String get switchToBrowserOnly => 'التبديل إلى المتصفح فقط';

  @override
  String get switchingToBrowserOnly => 'جارٍ التبديل إلى المتصفح فقط…';

  @override
  String get switchedToBrowserOnly =>
      'تم التبديل إلى المتصفح فقط. يستخدم الآن ذاكرة أقل.';

  @override
  String get runNow => 'تشغيل الآن';

  @override
  String get secretName => 'الاسم';

  @override
  String get secretNameHelp => 'أحرف كبيرة، مثل GITHUB_TOKEN';

  @override
  String get secretValue => 'القيمة';

  @override
  String get secrets => 'الأسرار';

  @override
  String get serverUrl => 'عنوان URL للخادم';

  @override
  String get specUrl => 'عنوان URL لمواصفات OpenAPI';

  @override
  String get startFrom => 'الشخصية';

  @override
  String get storedEncrypted => 'يُحفظ مشفرًا ولن يظهر مرة أخرى';

  @override
  String get taskBlocked => 'متوقفة';

  @override
  String get taskDoing => 'قيد التنفيذ';

  @override
  String get taskDone => 'مكتملة';

  @override
  String get taskTodo => 'للتنفيذ';

  @override
  String get test => 'اختبار';

  @override
  String get timezone => 'المنطقة الزمنية';

  @override
  String get triggerGithub => 'GitHub';

  @override
  String get triggerSchedule => 'التكرار';

  @override
  String get triggerWebhook => 'Webhook';

  @override
  String get viewRun => 'عرض عملية التشغيل';

  @override
  String get webhookCreated => 'تم إنشاء Webhook';

  @override
  String get webhookSecret => 'سر التوقيع';

  @override
  String get webhookShownOnce => 'انسخ سر التوقيع الآن. لن يظهر إلا مرة واحدة.';

  @override
  String get webhookUrl => 'عنوان URL';

  @override
  String botWantsTo(String bot, String summary) {
    return '$bot: $summary';
  }

  @override
  String integrationFailed(String error) {
    return 'تعذر الاتصال: $error';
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
      other: 'متصل، $nString أداة',
      many: 'متصل، $nString أداة',
      few: 'متصل، $nString أدوات',
      two: 'متصل، أداتان',
      one: 'متصل، أداة واحدة',
      zero: 'متصل، بلا أدوات',
    );
    return '$_temp0';
  }

  @override
  String nextRun(String when) {
    return 'التالي: $when';
  }

  @override
  String onlySentTo(String hosts) {
    return 'يُرسل فقط إلى $hosts';
  }

  @override
  String requestedAgo(String when) {
    return 'طُلب $when';
  }

  @override
  String routineSchedule(String cron, String timezone) {
    return '$cron ($timezone)';
  }

  @override
  String templateIncludesRoutines(String names) {
    return 'يتضمن الإجراءات الروتينية: $names.';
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
      other: '$nString أداة',
      many: '$nString أداة',
      few: '$nString أدوات',
      two: 'أداتان',
      one: 'أداة واحدة',
      zero: 'لا توجد أدوات',
    );
    return '$_temp0';
  }

  @override
  String get botBackInControl => 'عاد التحكم إلى البوت';

  @override
  String get botComputer => 'الكمبيوتر';

  @override
  String get botComputerDefault =>
      'الكمبيوتر الخاص به إن وُجد، وإلا كمبيوتر الفريق';

  @override
  String get botInControl => 'البوت يتحكم';

  @override
  String get computerName => 'الاسم';

  @override
  String get computers => 'أجهزة الكمبيوتر';

  @override
  String get connectingLive => 'جارٍ الاتصال…';

  @override
  String get dismiss => 'تجاهل';

  @override
  String get renameTopic => 'إعادة التسمية';

  @override
  String get library => 'المكتبة';

  @override
  String get navLibrary => 'المكتبة';

  @override
  String get librarySearchHint => 'البحث في المكتبة';

  @override
  String get libraryFilterAll => 'الكل';

  @override
  String get libraryFilterPages => 'المواقع والألعاب';

  @override
  String get libraryFilterImages => 'الصور';

  @override
  String get libraryFilterVideos => 'الفيديوهات';

  @override
  String get libraryFilterAudio => 'الصوت';

  @override
  String get libraryFilterDocuments => 'المستندات';

  @override
  String get libraryFilterFiles => 'الملفات';

  @override
  String get creationKindPage => 'صفحة';

  @override
  String get creationKindImage => 'صورة';

  @override
  String get creationKindVideo => 'فيديو';

  @override
  String get creationKindAudio => 'صوت';

  @override
  String get creationKindDocument => 'مستند';

  @override
  String get creationKindFile => 'ملف';

  @override
  String get libraryPinned => 'المثبتة';

  @override
  String get libraryToday => 'اليوم';

  @override
  String get libraryYesterday => 'أمس';

  @override
  String get libraryThisWeek => 'هذا الأسبوع';

  @override
  String get libraryEarlier => 'أقدم';

  @override
  String get videoCantPlay => 'لا يمكن تشغيل هذا الفيديو على هذا الجهاز.';

  @override
  String get libraryEmptyTitle => 'ماذا نصنع أولًا؟';

  @override
  String get libraryEmptyBody =>
      'اختر شيئًا وسيبدأ البوت العمل. كل ما تصنعه البوتات يصل إلى هنا تلقائيًا.';

  @override
  String get libraryNoMatch => 'لا شيء هنا يطابق البحث.';

  @override
  String get libraryStarterGame => 'لعبة صغيرة';

  @override
  String get libraryStarterGamePrompt =>
      'اصنع لي لعبة صغيرة أستطيع لعبها في المتصفح.';

  @override
  String get libraryStarterLogo => 'شعار';

  @override
  String get libraryStarterLogoPrompt => 'صمم شعارًا لمشروعي.';

  @override
  String get libraryStarterSite => 'موقع من صفحة واحدة';

  @override
  String get libraryStarterSitePrompt => 'اصنع موقع ويب من صفحة واحدة لعملي.';

  @override
  String get libraryStarterVideo => 'فيديو قصير';

  @override
  String get libraryStarterVideoPrompt => 'اصنع فيديو قصيرًا عن ';

  @override
  String get libraryStarterCard => 'بطاقة عيد ميلاد';

  @override
  String get libraryStarterCardPrompt => 'اصنع بطاقة عيد ميلاد من أجل ';

  @override
  String get libraryStarterReport => 'تقرير';

  @override
  String get libraryStarterReportPrompt => 'ابحث واكتب تقريرًا عن ';

  @override
  String get libraryStarterElse => 'شيء آخر…';

  @override
  String get creationOpen => 'فتح';

  @override
  String get creationPlay => 'تشغيل';

  @override
  String get creationView => 'عرض';

  @override
  String get creationChangeIt => 'تغييره';

  @override
  String creationChangeDraft(String title) {
    return 'بخصوص «$title»: ';
  }

  @override
  String creationMadeBy(String bot) {
    return 'من صنع $bot';
  }

  @override
  String creationVersion(int n) {
    return 'الإصدار $n';
  }

  @override
  String creationFromChat(String bot) {
    return 'من دردشتك مع $bot';
  }

  @override
  String creationFromBot(String bot) {
    return 'من صنع $bot';
  }

  @override
  String get creationFromHelp => 'الانتقال إلى المحادثة';

  @override
  String get creationDetails => 'التفاصيل';

  @override
  String get creationAlongside => 'صُنع معه';

  @override
  String creationDeleted(String title) {
    return 'تم حذف «$title»';
  }

  @override
  String get showInLibrary => 'عرض في المكتبة';

  @override
  String get pinInLibrary => 'تثبيت في المكتبة';

  @override
  String get libraryItemNotFound =>
      'هذا العنصر ليس في المكتبة بعد. حاول مرة أخرى بعد لحظة.';

  @override
  String creationPinned(String title) {
    return 'تم تثبيت «$title»';
  }

  @override
  String creationUnpinned(String title) {
    return 'تم إلغاء تثبيت «$title»';
  }

  @override
  String pageCardUpdated(int version) {
    return 'تم التحديث · الإصدار $version';
  }

  @override
  String get madeHere => 'صُنع هنا';

  @override
  String madeHereEmpty(String bot) {
    return 'لم يصنع $bot أي شيء بعد.';
  }

  @override
  String get madeHereThisChat => 'في هذه الدردشة';

  @override
  String madeHereByBot(String bot) {
    return 'من صنع $bot';
  }

  @override
  String madeHereElsewhere(String bot) {
    return 'أشياء أخرى صنعها $bot';
  }

  @override
  String madeHereCount(String count) {
    return 'صُنع هنا ($count)';
  }

  @override
  String get sidePanelComputer => 'الكمبيوتر';

  @override
  String get madeForTicket => 'صُنع لهذه التذكرة';

  @override
  String get libraryCantChangePicked =>
      'لا يمكن تغيير هذه إلا للشخص الذي صُنعت له أو لمديري البوت.';

  @override
  String libraryDeletedSeveral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حذف $count عنصر',
      many: 'تم حذف $count عنصرًا',
      few: 'تم حذف $count عناصر',
      two: 'تم حذف عنصرين',
      one: 'تم حذف عنصر واحد',
      zero: 'لم يُحذف أي عنصر',
    );
    return '$_temp0';
  }

  @override
  String librarySelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count عنصر',
      many: 'تم تحديد $count عنصرًا',
      few: 'تم تحديد $count عناصر',
      two: 'تم تحديد عنصرين',
      one: 'تم تحديد عنصر واحد',
      zero: 'لم يُحدد أي عنصر',
    );
    return '$_temp0';
  }

  @override
  String get librarySortNewest => 'الأحدث';

  @override
  String get librarySortOpened => 'المفتوحة مؤخرًا';

  @override
  String get librarySortName => 'الاسم';

  @override
  String get libraryScopeMine => 'مصنوعة لي';

  @override
  String get libraryScopeWorkspace => 'مساحة العمل بالكامل';

  @override
  String get libraryFilterSort => 'الترتيب والتصفية';

  @override
  String get creationWhoCanSee => 'من يمكنه رؤيته';

  @override
  String get libraryTile => 'المكتبة';

  @override
  String get libraryTileHelp => 'ما صنعه';

  @override
  String get regenerateReply => 'إعادة الإنشاء';

  @override
  String get deleteMessage => 'حذف الرسالة';

  @override
  String get deleteMessageTitle => 'حذف هذه الرسالة؟';

  @override
  String get deleteMessageBody =>
      'ستُحذف لدى الجميع في هذه الدردشة. تبقى الرسائل المحيطة بها كما هي.';

  @override
  String get messageDeleted => 'تم حذف الرسالة';

  @override
  String get findInChat => 'البحث في الدردشة';

  @override
  String get findInChatHint => 'البحث في هذه الدردشة';

  @override
  String findInChatCount(int index, int count) {
    return '$index من $count';
  }

  @override
  String get findInChatNone => 'لا توجد نتائج';

  @override
  String get findPrevious => 'النتيجة السابقة';

  @override
  String get findNext => 'النتيجة التالية';

  @override
  String get closeFind => 'إغلاق البحث';

  @override
  String get pinTopic => 'تثبيت';

  @override
  String get unpinTopic => 'إلغاء التثبيت';

  @override
  String get inAppAlertReview => 'مراجعة';

  @override
  String get forBot => 'للبوت';

  @override
  String get handBack => 'إعادة التحكم';

  @override
  String get handBackNote => 'ملاحظة للبوت (اختيارية)';

  @override
  String get handBackNoteHint => 'مثال: سجلت الدخول، تابع';

  @override
  String get live => 'مباشر';

  @override
  String get liveView => 'العرض المباشر';

  @override
  String get liveViewHelp => 'شاهد هذا الكمبيوتر مباشرة وتحكم فيه عند الحاجة.';

  @override
  String get newComputer => 'كمبيوتر جديد';

  @override
  String get newComputerHelp =>
      'الكمبيوتر الخاص يتبع بوتًا واحدًا. تبقى ملفاته منفصلة عن كمبيوتر الفريق.';

  @override
  String get openLiveView => 'فتح العرض المباشر';

  @override
  String get liveExpand => 'ملء الشاشة';

  @override
  String get liveCopy => 'نسخ';

  @override
  String get liveScreenshot => 'لقطة شاشة';

  @override
  String get liveScreenshots => 'لقطات الشاشة';

  @override
  String get liveScreenshotsHelp =>
      'لا يمكن للفيديو المباشر العمل على هذه الشبكة، لذا تتحدث الشاشة نحو مرة كل ثانية.';

  @override
  String get liveReconnecting => 'جارٍ إعادة الاتصال…';

  @override
  String get liveReconnectingHelp =>
      'انقطع الفيديو المباشر (ربما يُعاد تشغيل الخادم). جارٍ المحاولة مرة أخرى، وتظهر لقطات الشاشة في الأثناء.';

  @override
  String get liveTryAgain => 'إعادة المحاولة';

  @override
  String get liveDroppedHelp =>
      'تعذرت استعادة الفيديو المباشر، لذا تتحدث الشاشة نحو مرة كل ثانية. اضغط على «إعادة المحاولة».';

  @override
  String get liveMore => 'المزيد';

  @override
  String get liveSaveScreenshot => 'حفظ لقطة الشاشة';

  @override
  String get liveCopyFromComputer => 'نسخ من الكمبيوتر';

  @override
  String get livePasteToComputer => 'لصق في الكمبيوتر';

  @override
  String get liveRotateHint => 'أدر هاتفك أفقيًا للحصول على شاشة أكبر';

  @override
  String get liveWatching => 'مشاهدة فقط';

  @override
  String get liveCopied => 'تم النسخ من الكمبيوتر.';

  @override
  String get liveNothingCopied =>
      'لم يُنسخ شيء. حدد شيئًا على الكمبيوتر أولًا.';

  @override
  String get livePasteEmpty => 'الحافظة فارغة.';

  @override
  String get liveMinimize => 'العودة إلى اللوحة الجانبية';

  @override
  String get liveShownFullScreen => 'العرض المباشر مفتوح بملء الشاشة.';

  @override
  String get liveStillWatching => 'هل ما زلت تشاهد؟';

  @override
  String get liveStillWatchingHelp =>
      'ينتقل الكمبيوتر إلى وضع السكون عندما لا يشاهده أحد، لتوفير الطاقة.';

  @override
  String get liveKeepWatching => 'متابعة المشاهدة';

  @override
  String get livePausedToSavePower => 'متوقف مؤقتًا لتوفير الطاقة';

  @override
  String get livePausedToSavePowerHelp =>
      'لم يكن أحد يشاهد، لذا يمكن للكمبيوتر أن يرتاح. «استئناف» يوقظه من جديد.';

  @override
  String get liveResume => 'استئناف';

  @override
  String get paused => 'متوقف مؤقتًا';

  @override
  String get pausedUserInControl => 'متوقف مؤقتًا: شخص يتحكم في الشاشة';

  @override
  String get letBotUseTerminal => 'السماح له باستخدام الطرفية والملفات';

  @override
  String get screenHandedBack => 'تمت إعادة الشاشة إلى البوت';

  @override
  String get privateComputer => 'كمبيوتر خاص';

  @override
  String get profileDesktop => 'سطح المكتب';

  @override
  String get profileHeadless => 'بدون سطح مكتب';

  @override
  String get rename => 'إعادة التسمية';

  @override
  String get rightClickNextTap => 'نقر بزر الماوس الأيمن عند النقرة التالية';

  @override
  String get screenshotMode =>
      'لقطات الشاشة (الفيديو المباشر غير متاح على هذه الشبكة)';

  @override
  String get showKeyboard => 'لوحة المفاتيح';

  @override
  String get someoneElseInControl => 'شخص آخر يتحكم';

  @override
  String get switchToDesktop => 'التبديل إلى سطح المكتب';

  @override
  String get switchToHeadless => 'التبديل إلى وضع بدون سطح مكتب';

  @override
  String get switchProfileConfirm =>
      'يُعاد تشغيل الكمبيوتر للتبديل. تبقى ملفاتك محفوظة، لكن سيتوقف كل ما يعمل عليه الآن.';

  @override
  String get switchProfileButton => 'تبديل';

  @override
  String get switchingToDesktop => 'جارٍ التبديل إلى سطح المكتب…';

  @override
  String get switchingToHeadless => 'جارٍ التبديل إلى وضع بدون سطح مكتب…';

  @override
  String get switchedToDesktop =>
      'تم التبديل إلى سطح المكتب. افتح العرض المباشر لمشاهدة شاشته.';

  @override
  String get switchedToHeadless =>
      'تم التبديل إلى وضع بدون سطح مكتب. يستخدم الآن ذاكرة أقل.';

  @override
  String get takeControl => 'تولي التحكم';

  @override
  String get takeoverCompleted => 'تمت إعادة التحكم';

  @override
  String get takeoverDismissed => 'مرفوض';

  @override
  String get takeoverPrivacy =>
      'أثناء تحكمك، يتوقف البوت مؤقتًا ولا يُرسل إليه شيء مما تكتبه أو تراه.';

  @override
  String get liveShellOnTooltip =>
      'السماح للبوت بمواصلة استخدام الطرفية والملفات أثناء تحكمك';

  @override
  String get liveShellOffTooltip =>
      'إيقاف طرفية البوت وملفاته مؤقتًا أيضًا أثناء تحكمك';

  @override
  String get liveShellOnNote =>
      'يمكن للبوت مواصلة استخدام الطرفية والملفات. لكنه لا يستطيع رؤية الشاشة أو استخدامها حتى تعيد التحكم إليه.';

  @override
  String get liveShellOffNote =>
      'البوت متوقف مؤقتًا بالكامل حتى تعيد التحكم إليه.';

  @override
  String get teamComputer => 'كمبيوتر الفريق';

  @override
  String get withDesktop => 'مع سطح مكتب';

  @override
  String get withDesktopHelp =>
      'يضيف شاشة يمكنك مشاهدتها مباشرة، ويستخدم ذاكرة أكثر';

  @override
  String get youAreInControl => 'التحكم بيدك';

  @override
  String botAsksForHelp(String reason) {
    return 'يسأل البوت: $reason';
  }

  @override
  String botNeedsHelp(String bot) {
    return 'يحتاج $bot إلى مساعدتك';
  }

  @override
  String deleteComputerConfirm(String name) {
    return 'حذف $name؟ ستُحذف ملفاته ولقطاته ونقاط الاستعادة الخاصة به أيضًا.';
  }

  @override
  String latencyMs(int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return '$msString مللي ثانية';
  }

  @override
  String privateComputerOf(String bot) {
    return 'كمبيوتر $bot';
  }

  @override
  String get micPermissionNeeded =>
      'اسمح بالوصول إلى الميكروفون لتتمكن من الإملاء.';

  @override
  String get dictationEmpty => 'لم يُلتقط أي كلام. حاول مرة أخرى.';

  @override
  String get startCall => 'بدء مكالمة صوتية';

  @override
  String get stopDictation => 'إيقاف وتحويل إلى نص';

  @override
  String get dictate => 'إملاء';

  @override
  String get dictateOnDevice => 'الإملاء باستخدام هذا الجهاز';

  @override
  String get stopListening => 'إيقاف الاستماع';

  @override
  String get dictationRetry => 'إعادة المحاولة';

  @override
  String get dictationSayAgain => 'قلها مرة أخرى';

  @override
  String get dictationFailed => 'تعذر تحويل ذلك إلى نص.';

  @override
  String get dictationFailedUseDevice =>
      'تعذر تحويل ذلك إلى نص. قلها مرة أخرى وسيستمع جهازك.';

  @override
  String get dictationNoServiceUseDevice =>
      'الإملاء غير مُعد لمساحة العمل هذه. يمكن لجهازك الاستماع بدلًا من ذلك.';

  @override
  String get dictationDeviceFailed =>
      'توقف الإملاء على جهازك عن العمل، لذا عاد الميكروفون إلى إملاء Casama.';

  @override
  String get dictationDevicePermission =>
      'اسمح بالتعرف على الكلام لتتمكن من الإملاء باستخدام هذا الجهاز.';

  @override
  String get readAloud => 'قراءة بصوت عالٍ';

  @override
  String get callConnecting => 'جارٍ الاتصال…';

  @override
  String get callLive => 'مباشر';

  @override
  String get callEnded => 'انتهت المكالمة';

  @override
  String get callEndedIdle => 'أُنهيت المكالمة بعد دقيقتين من الصمت.';

  @override
  String get callFailed => 'تعذر الاتصال بالمكالمة.';

  @override
  String get callListening => 'يستمع';

  @override
  String get callSpeaking => 'يتحدث';

  @override
  String get callWorking => 'يعمل على ذلك';

  @override
  String get callMutedState => 'مكتوم';

  @override
  String get callCaptions => 'الترجمة النصية';

  @override
  String get callSpeaker => 'مكبر الصوت';

  @override
  String get callEarpiece => 'الهاتف';

  @override
  String get callBluetooth => 'Bluetooth';

  @override
  String get callHeadphones => 'سماعات الرأس';

  @override
  String get callAudioOutput => 'تشغيل المكالمة عبر';

  @override
  String toolDoing(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'يغير صورته',
      'memory_search': 'يبحث في الذاكرة',
      'memory_write': 'يحفظ ذلك في الذاكرة',
      'memory': 'يحدّث ذاكرته',
      'knowledge_search': 'يبحث في قاعدة المعرفة',
      'web_search': 'يبحث في الويب',
      'web': 'يقرأ صفحة ويب',
      'browser_open': 'يفتح موقعًا',
      'browser_click': 'ينقر على الصفحة',
      'browser_type': 'يكتب في الصفحة',
      'browser_press': 'يضغط على مفتاح',
      'browser_scroll': 'يمرر الصفحة',
      'browser_look': 'ينظر إلى الصفحة',
      'desktop_click': 'ينقر على الشاشة',
      'desktop_type': 'يكتب',
      'desktop_press': 'يضغط على مفاتيح',
      'desktop_launch': 'يفتح تطبيقًا',
      'desktop_look': 'ينظر إلى الشاشة',
      'shell': 'يعمل على الكمبيوتر الخاص به',
      'files_read': 'يقرأ ملفًا',
      'files_write': 'يكتب ملفًا',
      'files_list': 'يتصفح الملفات',
      'files_search': 'يبحث في الملفات',
      'files_from_chat': 'يجلب ملفًا من الدردشة',
      'http': 'يتواصل مع خدمة',
      'data_search': 'يبحث عن بيانات',
      'data_call': 'يجلب بيانات',
      'skills_load': 'يجهّز مهارة',
      'skills_create': 'يتعلم مهارة جديدة',
      'skills_update': 'يحسّن مهارة',
      'checkpoint': 'يحفظ نقطة استعادة',
      'computer_restart': 'يعيد تشغيل الكمبيوتر الخاص به',
      'takeover': 'يطلب منك تولي التحكم',
      'delegate': 'يطلب مساعدة بوت آخر',
      'routines_list': 'يراجع إجراءاتك الروتينية',
      'routines_create': 'يعد روتينًا',
      'routines_update': 'يحدّث روتينًا',
      'routines_delete': 'يزيل روتينًا',
      'watchers_create': 'يعد تتبعًا',
      'watchers_list': 'يراجع عمليات التتبع',
      'watchers_delete': 'يزيل تتبعًا',
      'tasks_list': 'يراجع مهامك',
      'tasks_create': 'يضيف مهمة',
      'tasks': 'يحدّث مهامك',
      'notify_user': 'يرسل إليك ملاحظة',
      'usage_report': 'يراجع الاستخدام',
      'device_read': 'يقرأ بيانات جهازك',
      'device_access': 'يطلب الوصول إلى الجهاز',
      'pages_publish': 'ينشر صفحة',
      'pages': 'يحدّث صفحة',
      'media': 'ينشئ صورة',
      'media_video': 'ينشئ فيديو',
      'bots_create': 'ينشئ بوتًا جديدًا',
      'bots_update': 'يحدّث بوتًا',
      'bots_list': 'يراجع بوتاتك',
      'bots_archive': 'يؤرشف بوتًا',
      'channel_send': 'يرسل رسالة',
      'links_ask': 'يسأل مساعد جهة اتصال',
      'logins_list': 'يراجع بيانات الدخول المحفوظة',
      'replay_run': 'يكرر خطوات محفوظة',
      'replay_save': 'يحفظ هذه الخطوات',
      'setup_apply': 'يقترح إعدادًا',
      'sidebar_organize': 'ينظم الشريط الجانبي',
      'suggestions_add': 'يضيف اقتراحًا',
      'teach_save_draft': 'يحفظ مسودة مهارة',
      'welcome_name': 'يختار اسمًا',
      'secrets_request': 'يطلب منك سرًا',
      'pages_list': 'يراجع صفحاتك',
      'pages_share': 'يغير من يمكنه رؤية صفحة',
      'projects_create': 'يبدأ مشروعًا',
      'projects_status': 'يراجع مشروعًا',
      'projects_update': 'يحدّث مشروعًا',
      'projects': 'يخطط لمشروع',
      'payments': 'يطلب إجراء دفعة',
      'voice_call': 'يتصل بنشاط تجاري',
      'voice_call_user': 'يتصل بك',
      'tools_load': 'يستعد',
      'ui_show': 'يعرض لك شيئًا',
      'start_task': 'يبدأ هذا في الدردشة',
      'adult_sites_turn_on': 'يطلب تفعيل مواقع البالغين',
      'connections_attach': 'يبدأ استخدام تطبيق',
      'mail_send': 'يرسل بريدًا إلكترونيًا',
      'mail_claim': 'يحصل على عنوان بريد إلكتروني',
      'other': 'يعمل على ذلك',
    });
    return '$_temp0';
  }

  @override
  String toolDid(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'غير صورته',
      'memory_search': 'بحث في الذاكرة',
      'memory_write': 'حفظ في الذاكرة',
      'memory': 'حدّث ذاكرته',
      'knowledge_search': 'بحث في قاعدة المعرفة',
      'web_search': 'بحث في الويب',
      'web': 'قرأ صفحة ويب',
      'browser_open': 'فتح موقعًا',
      'browser_click': 'نقر على الصفحة',
      'browser_type': 'كتب في الصفحة',
      'browser_press': 'ضغط على مفتاح',
      'browser_scroll': 'مرر الصفحة',
      'browser_look': 'نظر إلى الصفحة',
      'desktop_click': 'نقر على الشاشة',
      'desktop_type': 'كتب',
      'desktop_press': 'ضغط على مفاتيح',
      'desktop_launch': 'فتح تطبيقًا',
      'desktop_look': 'نظر إلى الشاشة',
      'shell': 'عمل على الكمبيوتر الخاص به',
      'files_read': 'قرأ ملفًا',
      'files_write': 'كتب ملفًا',
      'files_list': 'تصفح الملفات',
      'files_search': 'بحث في الملفات',
      'files_from_chat': 'جلب ملفًا من الدردشة',
      'http': 'تواصل مع خدمة',
      'data_search': 'بحث عن بيانات',
      'data_call': 'جلب بيانات',
      'skills_load': 'استخدم مهارة',
      'skills_create': 'تعلم مهارة جديدة',
      'skills_update': 'حسّن مهارة',
      'checkpoint': 'حفظ نقطة استعادة',
      'computer_restart': 'أعاد تشغيل الكمبيوتر الخاص به',
      'takeover': 'طلب منك تولي التحكم',
      'delegate': 'طلب مساعدة بوت آخر',
      'routines_list': 'راجع إجراءاتك الروتينية',
      'routines_create': 'أعد روتينًا',
      'routines_update': 'حدّث روتينًا',
      'routines_delete': 'أزال روتينًا',
      'watchers_create': 'أعد تتبعًا',
      'watchers_list': 'راجع عمليات التتبع',
      'watchers_delete': 'أزال تتبعًا',
      'tasks_list': 'راجع مهامك',
      'tasks_create': 'أضاف مهمة',
      'tasks': 'حدّث مهامك',
      'notify_user': 'أرسل إليك ملاحظة',
      'usage_report': 'راجع الاستخدام',
      'device_read': 'قرأ بيانات جهازك',
      'device_access': 'طلب الوصول إلى الجهاز',
      'pages_publish': 'نشر صفحة',
      'pages': 'حدّث صفحة',
      'media': 'أنشأ صورة',
      'media_video': 'أنشأ فيديو',
      'bots_create': 'أنشأ بوتًا جديدًا',
      'bots_update': 'حدّث بوتًا',
      'bots_list': 'راجع بوتاتك',
      'bots_archive': 'أرشف بوتًا',
      'channel_send': 'أرسل رسالة',
      'links_ask': 'سأل مساعد جهة اتصال',
      'logins_list': 'راجع بيانات الدخول المحفوظة',
      'replay_run': 'كرر خطوات محفوظة',
      'replay_save': 'حفظ هذه الخطوات',
      'setup_apply': 'اقترح إعدادًا',
      'sidebar_organize': 'نظم الشريط الجانبي',
      'suggestions_add': 'أضاف اقتراحًا',
      'teach_save_draft': 'حفظ مسودة مهارة',
      'welcome_name': 'اختار اسمًا',
      'secrets_request': 'طلب منك سرًا',
      'pages_list': 'راجع صفحاتك',
      'pages_share': 'غير من يمكنه رؤية صفحة',
      'projects_create': 'بدأ مشروعًا',
      'projects_status': 'راجع مشروعًا',
      'projects_update': 'حدّث مشروعًا',
      'projects': 'خطط لمشروع',
      'payments': 'طلب إجراء دفعة',
      'voice_call': 'اتصل بنشاط تجاري',
      'voice_call_user': 'اتصل بك',
      'tools_load': 'استعد',
      'ui_show': 'عرض لك شيئًا',
      'start_task': 'بدأ في الدردشة',
      'adult_sites_turn_on': 'طلب تفعيل مواقع البالغين',
      'connections_attach': 'بدأ استخدام تطبيق',
      'mail_send': 'أرسل بريدًا إلكترونيًا',
      'mail_claim': 'حصل على عنوان بريد إلكتروني',
      'other': 'تم',
    });
    return '$_temp0';
  }

  @override
  String toolUsingApp(String app) {
    return 'يستخدم $app';
  }

  @override
  String toolUsedApp(String app) {
    return 'استخدم $app';
  }

  @override
  String get toolDetails => 'التفاصيل';

  @override
  String approvalAsking(String bot) {
    return 'يطلب $bot الإذن أولًا';
  }

  @override
  String get approvalLookClosely => 'راجع هذا جيدًا قبل السماح به';

  @override
  String approvalAttachConnection(String app) {
    return 'بدء استخدام $app، المرتبط بالفعل في مساحة العمل هذه';
  }

  @override
  String approvalDontAskAgain(String bot) {
    return 'السماح للبوت $bot بتنفيذ ذلك دون استئذان';
  }

  @override
  String get pageShareToPublic => 'سيتمكن أي شخص لديه الرابط من فتحها';

  @override
  String get pageShareToWorkspace => 'سيتمكن كل من في مساحة العمل هذه من فتحها';

  @override
  String get pageShareToPrivate => 'لن يتمكن أحد غيرك من فتحها';

  @override
  String approvalAllowedLine(String what) {
    return 'تم السماح: $what';
  }

  @override
  String approvalDeclinedLine(String what) {
    return 'تم الرفض: $what';
  }

  @override
  String approvalExpiredLine(String what) {
    return 'لم يصل رد في الوقت المحدد: $what';
  }

  @override
  String approvalStepFailed(String what) {
    return 'تم السماح، لكن لم ينجح الأمر: $what';
  }

  @override
  String approvalStepFailedWhy(String what, String reason) {
    return 'تم السماح، لكن لم ينجح الأمر: $what. $reason';
  }

  @override
  String get callToolFailed => 'لم ينجح ذلك';

  @override
  String get callToolNeedsOk => 'يحتاج إلى موافقتك للمتابعة';

  @override
  String get callToolAllow => 'سماح';

  @override
  String get callToolNotNow => 'ليس الآن';

  @override
  String get callToolAllowed => 'تم السماح. ستظهر النتيجة في الدردشة';

  @override
  String get callToolDeclined => 'اخترت «ليس الآن»';

  @override
  String get callToolBackground => 'لا يزال يعمل. ستظهر النتيجة في الدردشة';

  @override
  String get callToolInChat => 'ستظهر النتيجة في الدردشة';

  @override
  String callToolSeconds(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString ث';
  }

  @override
  String get callNeedsKeyTitle => 'تحتاج المكالمات إلى مفتاح Google AI';

  @override
  String get callNeedsKeyBody =>
      'تعمل المكالمات المباشرة على Gemini Live من Google، لذا تحتاج مساحة العمل هذه إلى مفتاح Google AI. يُستخدم للمكالمات فقط: تعمل القراءة بصوت عالٍ والإملاء والصور والفيديو عبر OpenRouter. يمنحك Google مفتاحًا مجانيًا في AI Studio: أنشئه هناك، ثم أضفه في «مفاتيح النماذج» وستعمل المكالمات فورًا. لا يستطيع إضافة المفاتيح إلا مالكو مساحة العمل ومشرفوها.';

  @override
  String get callAddKey => 'إضافة مفتاح Google AI';

  @override
  String get callGetFreeKey => 'الحصول على مفتاح مجاني من Google';

  @override
  String get callMicUnmute => 'تشغيل الميكروفون';

  @override
  String get videoUnmute => 'تشغيل الصوت';

  @override
  String get callMicMute => 'كتم الميكروفون';

  @override
  String get videoMute => 'كتم الصوت';

  @override
  String get hangUp => 'إنهاء المكالمة';

  @override
  String callWith(String bot) {
    return 'مكالمة مع $bot';
  }

  @override
  String callSwitchTitle(String from, String to) {
    return 'إنهاء المكالمة مع $from وبدء مكالمة مع $to؟';
  }

  @override
  String get callSwitchBody =>
      'يمكنك إجراء مكالمة واحدة فقط في كل مرة. تُحفظ المكالمة الحالية في دردشتها أولًا.';

  @override
  String get callSwitchConfirm => 'إنهاء واتصال';

  @override
  String get callVoiceConsentTitle => 'يُرسل صوتك إلى Google';

  @override
  String get callVoiceConsentBody =>
      'في المكالمة المباشرة، يرسل Casama صوتك وما تقوله مباشرة إلى Google Gemini Live، الذي يستمع وينطق ردود البوت. على Casama Cloud، تمر كلمات المكالمة أيضًا عبر OpenRouter إلى DeepSeek (للردود) وإلى TypeSafe وPerplexity وOpenAI (لفحوص الأمان والإجراءات)، بحماية بيانات مكافئة ودون استخدامها أبدًا لتدريب الذكاء الاصطناعي. لا يُرسل شيء حتى توافق. يمكنك إيقاف ذلك في أي وقت من «الإعدادات ← الخصوصية».';

  @override
  String get callVoiceConsentAgree => 'الموافقة والاتصال';

  @override
  String get callVoiceConsentNotNow => 'ليس الآن';

  @override
  String get callEndedLost => 'انتهت المكالمة لأن الاتصال انقطع لفترة طويلة.';

  @override
  String get callMinimize => 'تصغير';

  @override
  String get callEndCall => 'إنهاء المكالمة';

  @override
  String get callEndAndAnswer => 'إنهاء والرد';

  @override
  String get callReconnecting => 'جارٍ إعادة الاتصال…';

  @override
  String callMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: 'أقل من دقيقة',
    );
    return '$_temp0';
  }

  @override
  String callBubbleLabel(String bot, String time) {
    return 'مكالمة مع $bot، $time، اضغط للعودة';
  }

  @override
  String callReturnBar(String bot) {
    return 'في مكالمة مع $bot، اضغط للعودة';
  }

  @override
  String get callOpen => 'فتح المكالمة';

  @override
  String get callOnHold => 'قيد الانتظار';

  @override
  String get callNotificationLive => 'في مكالمة';

  @override
  String get callNotificationMuted => 'مكتوم';

  @override
  String get callNotificationChannel => 'المكالمات';

  @override
  String callTabTitle(String time) {
    return 'في مكالمة · $time';
  }

  @override
  String get callMenuShow => 'إظهار المكالمة';

  @override
  String get callJobWorking => 'يعمل على ذلك';

  @override
  String callJobStrip(String task) {
    return 'يعمل على: $task';
  }

  @override
  String callJobNeedsYou(String task) {
    return 'بانتظارك: $task';
  }

  @override
  String get callTileWatching => 'العرض المباشر';

  @override
  String get callTileDone => 'اكتمل';

  @override
  String get callTileNeedsYou => 'بانتظارك';

  @override
  String callTileLabel(String state) {
    return 'شاشة البوت، $state. اضغط لعرضها بالحجم الكامل';
  }

  @override
  String get callTileHide => 'إخفاء الشاشة';

  @override
  String get screenCardLive => 'مباشر';

  @override
  String screenCardLabel(String bot, String state) {
    return 'شاشة $bot، $state';
  }

  @override
  String get screenCardOpen => 'فتح بملء الشاشة';

  @override
  String get screenCardYouHave => 'التحكم لديك الآن';

  @override
  String screenCardHeldBy(String name) {
    return 'الشاشة بيد $name';
  }

  @override
  String get screenCardMore => 'خيارات أخرى';

  @override
  String screenCardIntro(String bot) {
    return 'شاشة $bot. اضغط للمشاهدة، واسحب للتحريك.';
  }

  @override
  String get screenCardHideForNow => 'إخفاء الآن';

  @override
  String get screenCardDontShow => 'عدم الإظهار تلقائيًا';

  @override
  String get screenCardTurnedOff =>
      'بطاقة الشاشة متوقفة. يمكنك تشغيلها مجددًا من الإعدادات.';

  @override
  String get screenCardOfferOff => 'تخفي بطاقة الشاشة كثيرًا؟ يمكنك إيقافها.';

  @override
  String get screenCardTurnOff => 'إيقاف';

  @override
  String screenCardNeedsYou(String bot) {
    return 'يحتاج $bot إليك على الشاشة';
  }

  @override
  String callRecapTitle(String length) {
    return 'مكالمة · $length';
  }

  @override
  String get callRecapStarted => 'بدأ أثناء المكالمة';

  @override
  String get callRecapTaskDone => 'اكتمل';

  @override
  String get callRecapTaskFailed => 'لم يكتمل';

  @override
  String get callRecapTaskStopped => 'متوقف';

  @override
  String get callRecapTaskRunning => 'لا يزال يعمل';

  @override
  String get callRecapOpenRun => 'عرض ما فعله';

  @override
  String get summarizeCalls => 'تلخيص المكالمات';

  @override
  String get summarizeCallsHelp =>
      'بعد كل مكالمة، توضح بطاقتها موضوعها والخطوة التالية. يستهلك قليلًا من النموذج الصغير للبوت.';

  @override
  String callCardVoice(String length) {
    return 'مكالمة صوتية · $length';
  }

  @override
  String callCardPhone(String length) {
    return 'مكالمة هاتفية · $length';
  }

  @override
  String callCardDropped(String length) {
    return 'انقطعت المكالمة · $length';
  }

  @override
  String callCardMissed(String name) {
    return 'مكالمة فائتة من $name';
  }

  @override
  String callCardLive(String name) {
    return 'في مكالمة مع $name';
  }

  @override
  String get callCardLiveElsewhere => 'في مكالمة على جهاز آخر';

  @override
  String get callCardReturn => 'العودة إلى المكالمة';

  @override
  String callCardBotHungUp(String name) {
    return 'أنهى $name المكالمة';
  }

  @override
  String get callCardEndedQuiet => 'انتهت بعد فترة من الصمت';

  @override
  String get callCardEndedLimit => 'انتهت عند بلوغ حد المكالمة';

  @override
  String get callCardWritingSummary => 'جارٍ كتابة ملخص…';

  @override
  String callCardSummaryBy(String name) {
    return 'ملخص من $name';
  }

  @override
  String get callCardNextSteps => 'الخطوات التالية';

  @override
  String get callCardDoIt => 'تنفيذ';

  @override
  String get callCardDismissStep => 'تجاهل';

  @override
  String get callCardStepStarted => 'بدأ';

  @override
  String get callCardStepFailed => 'تعذر بدء ذلك. حاول مرة أخرى.';

  @override
  String get callCardDoneOnCall => 'اكتمل أثناء المكالمة';

  @override
  String callCardMore(int count) {
    return '$count أخرى';
  }

  @override
  String callCardTranscript(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'النص · $count مداخلة',
      many: 'النص · $count مداخلة',
      few: 'النص · $count مداخلات',
      two: 'النص · مداخلتان',
      one: 'النص · مداخلة واحدة',
      zero: 'النص · لا توجد مداخلات',
    );
    return '$_temp0';
  }

  @override
  String get callCardTranscriptTitle => 'نص المكالمة';

  @override
  String get callCardSearchTranscript => 'البحث في نص المكالمة';

  @override
  String get callCardNoMatches => 'لا توجد نتائج';

  @override
  String get callCardYou => 'أنت';

  @override
  String get callCardCallBack => 'معاودة الاتصال';

  @override
  String get callCardCopy => 'نسخ';

  @override
  String get callCardCopied => 'تم النسخ';

  @override
  String get callCardShare => 'مشاركة';

  @override
  String get callCardMoreActions => 'المزيد';

  @override
  String get callCardDelete => 'حذف المكالمة';

  @override
  String get callCardDeleteTitle => 'حذف هذه المكالمة؟';

  @override
  String get callCardDeleteBody =>
      'ستُزال بطاقتها ونصها من هذه الدردشة. تحتفظ المهام التي بدأتها بنتائجها.';

  @override
  String get callCardDeleted => 'تم حذف المكالمة';

  @override
  String get callCardDeleteFailed => 'تعذر حذف المكالمة';

  @override
  String callCardSemantics(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String replyLatency(int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'بدأ الرد خلال $msString مللي ثانية';
  }

  @override
  String get voiceSettings => 'الصوت';

  @override
  String get voiceSettingsHelp =>
      'صوت القراءة بصوت عالٍ والأدوات المتاحة للبوت في المكالمات';

  @override
  String get callTools => 'الأدوات في المكالمات';

  @override
  String get callToolsHelp =>
      'تتضمن المكالمات بالفعل الذاكرة والبحث في الويب والملاحظات إليك والإجراءات الروتينية والتذاكر، وتحيل المهام الأكبر إلى الدردشة. أضف أدوات التطبيقات المرتبطة التي يجب أن يستخدمها البوت مباشرة، وكل أداة تزيد تكلفة كل مكالمة قليلًا.';

  @override
  String get callToolsNone =>
      'لم يُفعّل لهذا البوت أي تطبيق مرتبط بعد. فعّل تطبيقًا في «التكاملات» الخاصة به، ثم اختر أدواته هنا.';

  @override
  String get openIntegrations => 'فتح التكاملات';

  @override
  String callToolsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $countString أداة من التطبيقات المرتبطة',
      many: 'تمت إضافة $countString أداة من التطبيقات المرتبطة',
      few: 'تمت إضافة $countString أدوات من التطبيقات المرتبطة',
      two: 'تمت إضافة أداتين من التطبيقات المرتبطة',
      one: 'تمت إضافة أداة واحدة من التطبيقات المرتبطة',
      zero: 'أدوات الصوت المدمجة فقط',
    );
    return '$_temp0';
  }

  @override
  String get voiceId => 'معرّف الصوت (اختياري)';

  @override
  String get voiceIdHelp =>
      'اسم صوت من Gemini، مثل Kore أو Puck، وإذا تُرك فارغًا يُستخدم Kore';

  @override
  String get useThisComputer => 'استخدام هذا الكمبيوتر للبوتات';

  @override
  String get companionDesktopOnly =>
      'تطبيق سطح المكتب فقط (macOS وWindows وLinux) يمكنه العمل ككمبيوتر للبوتات.';

  @override
  String get companionIntro =>
      'اسمح لبوتات تختارها بالعمل على هذا الكمبيوتر: تنفيذ الأوامر، وتعديل الملفات في المجلدات التي تحددها، والتصفح واستخدام التطبيقات. كل ما تفعله يظهر على الشاشة ويمكن إيقافه. يبقى متوقفًا حتى توافق على كل قدرة.';

  @override
  String get thisComputer => 'هذا الكمبيوتر';

  @override
  String get companionOnline =>
      'مفعّل: يمكن للبوتات التي تسمح لها استخدام هذا الكمبيوتر';

  @override
  String get companionError => 'تعذر الوصول إلى Casama، جارٍ إعادة المحاولة';

  @override
  String get companionOff => 'متوقف';

  @override
  String get companionCapabilities => 'ما يمكن للبوتات فعله';

  @override
  String get companionCapabilitiesHelp =>
      'تلزم الموافقة على كل قدرة على حدة. تطلب الإجراءات عالية الخطورة الإذن دائمًا، مهما كان مستوى استقلالية البوت.';

  @override
  String get capShell => 'تنفيذ الأوامر (داخل المجلدات المشتركة)';

  @override
  String get capFiles => 'قراءة الملفات وتعديلها في المجلدات المشتركة';

  @override
  String get capBrowser => 'استخدام متصفح (متصفح خاص بها، منفصل عن متصفحك)';

  @override
  String get capDesktop => 'استخدام تطبيقات سطح المكتب';

  @override
  String get sharedFolders => 'المجلدات المشتركة';

  @override
  String get sharedFoldersHelp =>
      'لا يمكن للبوتات الوصول إلا إلى هذه المجلدات.';

  @override
  String get addFolder => 'إضافة مجلد';

  @override
  String get botsAllowed => 'البوتات المسموح بها';

  @override
  String get botsAllowedHelp =>
      'يمكن للبوتات المسموح بها العمل على هذا الكمبيوتر أيضًا. يحتفظ كل بوت بالكمبيوتر الخاص به ويستخدمه ما لم تحتج مهمة إلى هذا الكمبيوتر.';

  @override
  String get worksOnTitle => 'يعمل على';

  @override
  String worksOnSubtitle(String bot) {
    return 'المكان الذي ينفذ فيه $bot الأوامر ويستخدم الملفات ويتصفح من أجلك.';
  }

  @override
  String get worksOnAuto => 'تلقائي';

  @override
  String worksOnAutoHelp(String bot) {
    return 'يختار $bot لكل خطوة: الكمبيوتر الخاص به، ما لم تحتج المهمة إلى كمبيوترك.';
  }

  @override
  String get worksOnBot => 'كمبيوتر البوت فقط';

  @override
  String get worksOnBotHelp => 'لا يُستخدم كمبيوترك إطلاقًا.';

  @override
  String get worksOnMine => 'كمبيوتري فقط';

  @override
  String get worksOnMineHelp =>
      'يحدث كل شيء على كمبيوترك، لذا يجب أن يكون قيد التشغيل.';

  @override
  String worksOnMineHelpNamed(String computer) {
    return 'يحدث كل شيء على $computer، لذا يجب أن يكون قيد التشغيل.';
  }

  @override
  String worksOnLine(String mode) {
    return 'يعمل على: $mode';
  }

  @override
  String placesTitle(String bot) {
    return 'أين يعمل $bot';
  }

  @override
  String get placesSubtitle =>
      'اختر الكمبيوتر الذي تريد عرضه هنا. يحدد «يعمل على» المكان الذي ينجز فيه البوت عمله.';

  @override
  String placesBarLabel(String computer, String mode) {
    return 'يُعرض $computer. يعمل على: $mode. تغيير';
  }

  @override
  String get placeYoursOnline => 'كمبيوترك · متصل';

  @override
  String get placeYoursOffline => 'كمبيوترك · غير متصل';

  @override
  String get placeTeamComputer => 'كمبيوتر الفريق';

  @override
  String placeBotsOwn(String bot) {
    return 'الكمبيوتر الخاص بالبوت $bot';
  }

  @override
  String actionOnComputer(String action, String computer) {
    return '$action على $computer';
  }

  @override
  String get botYourComputer => 'كمبيوترك';

  @override
  String botYourComputerLine(String computer, String mode) {
    return '$computer · $mode';
  }

  @override
  String get botYourComputerNone =>
      'غير مسموح له على أي من أجهزة الكمبيوتر الخاصة بك';

  @override
  String botYourComputerHow(String bot) {
    return 'للسماح للبوت $bot بالعمل على كمبيوترك أيضًا، افتح Casama على ذلك الكمبيوتر وفعّله من «الإعدادات ← استخدام هذا الكمبيوتر للبوتات ← البوتات المسموح بها». يحتفظ بالكمبيوتر الخاص به في كل الأحوال.';
  }

  @override
  String get routineWhere => 'أين يعمل';

  @override
  String get routineWhereHelp =>
      'المكان الذي ينفذ فيه هذا الروتين الأوامر ويستخدم الملفات.';

  @override
  String get routineWhereBot => 'كمبيوتر البوت';

  @override
  String get routineWhereBotHelp => 'يعمل سواء كان كمبيوترك قيد التشغيل أم لا.';

  @override
  String get routineWhereMine => 'كمبيوتري عندما يكون قيد التشغيل';

  @override
  String get routineWhereMineHelp =>
      'للعمل على ملفاتك وتطبيقاتك. توضح عملية التشغيل ذلك إذا كان الكمبيوتر متوقفًا.';

  @override
  String get routineUsesComputer => 'يستخدم كمبيوترًا';

  @override
  String get routineUsesComputerOn =>
      'يمكنه حفظ الملفات وتنفيذ الأوامر وتصفح الصفحات.';

  @override
  String get routineUsesComputerOff =>
      'يقرأ تطبيقاتك والويب والذاكرة فقط. أسرع، ولا يوقظ أي كمبيوتر.';

  @override
  String get computerBotsAllowed => 'البوتات المسموح بها';

  @override
  String get unpairComputer => 'إيقاف استخدام هذا الكمبيوتر وإلغاء إقرانه';

  @override
  String botActingHere(String bot, String action) {
    return 'يعمل $bot على هذا الكمبيوتر: $action';
  }

  @override
  String get quickAsk => 'سؤال سريع';

  @override
  String get quickAskHint => 'اسأل بوتًا أي شيء…';

  @override
  String get bot => 'البوت';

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
  String get cloudModelsTitle => 'النماذج السحابية';

  @override
  String get cloudModelsHelp => 'يُطبق على كل خوادم Cloud خلال ثوانٍ.';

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
  String get connectionsTitle => 'ربط التطبيقات';

  @override
  String get connectionsServerComposio => 'حساب Casama على Composio';

  @override
  String get connectionsServerComposioHelp =>
      'التطبيقات التي ليس لها تسجيل دخول خاص بها تُربط بنقرة واحدة عبر حساب Composio الخاص بهذا الخادم.';

  @override
  String get connectionsOwnAccounts => 'حسابات الأشخاص الخاصة';

  @override
  String get connectionsOwnAccountsHelp =>
      'يستخدم كل شخص حسابه الخاص على Composio أو Pipedream أو Zapier.';

  @override
  String get connectionsNoComposioKey =>
      'أضف COMPOSIO_API_KEY إلى هذا الخادم لاستخدام حساب Casama.';

  @override
  String get connectionsGoogleTitle => 'تطبيقات Google';

  @override
  String get connectionsGoogleComposio => 'عبر Composio';

  @override
  String get connectionsGoogleComposioHelp =>
      'يعمل Gmail وCalendar وDrive وغيرها فورًا.';

  @override
  String get connectionsGoogleDirect => 'خوادم Google نفسها';

  @override
  String get connectionsGoogleDirectHelp =>
      'يتطلب التسجيل في Google Workspace Developer Preview.';

  @override
  String get notInstanceOwner => 'لا يمكن فتح لوحة الإدارة إلا لمالك الخادم.';

  @override
  String get runs24h => 'عمليات التشغيل (24 ساعة)';

  @override
  String get failedRuns24h => 'عمليات التشغيل الفاشلة (24 ساعة)';

  @override
  String get cost24h => 'الإنفاق (24 ساعة)';

  @override
  String get computersRunning => 'أجهزة الكمبيوتر قيد التشغيل';

  @override
  String get devicesOnline => 'أجهزة الكمبيوتر الشخصية المتصلة';

  @override
  String get editQuotas => 'تعديل الحصص';

  @override
  String get maxBots => 'حد البوتات';

  @override
  String get monthlyUsd => 'حد الإنفاق الشهري (USD)';

  @override
  String updateAvailable(String latest, String current) {
    return 'يتوفر Casama $latest (لديك $current)';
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
      other: '$nString مساحة عمل',
      many: '$nString مساحة عمل',
      few: '$nString مساحات عمل',
      two: 'مساحتا عمل',
      one: 'مساحة عمل واحدة',
      zero: 'لا توجد مساحات عمل',
    );
    return '$_temp0';
  }

  @override
  String lastSignIn(String when) {
    return 'سجل الدخول $when';
  }

  @override
  String quotasFor(String name) {
    return 'حصص $name';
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
      other: '$nString عضو',
      many: '$nString عضوًا',
      few: '$nString أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا يوجد أعضاء',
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
      other: '$nString بوت',
      many: '$nString بوتًا',
      few: '$nString بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا توجد بوتات',
    );
    return '$_temp0';
  }

  @override
  String cost30d(String usd) {
    return '$usd خلال 30 يومًا';
  }

  @override
  String get connectingToServer => 'جارٍ الاتصال بخدمة Casama…';

  @override
  String get cannotReachServer => 'تعذر الوصول إلى خادم Casama الخاص بك';

  @override
  String get connectionFailed =>
      'تعذر الوصول إلى خادم Casama الخاص بك. تحقق من اتصالك ثم أعد المحاولة.';

  @override
  String get serverNotResponding =>
      'خادم Casama الخاص بك لا يستجيب الآن. حاول مرة أخرى بعد لحظة.';

  @override
  String cannotReachServerHelp(String url) {
    return 'تحقق من اتصالك، أو من أن الخادم على $url يعمل.';
  }

  @override
  String get serverUnreachableBody =>
      'تحقق من اتصالك بالإنترنت. إذا كنت متصلًا، فربما يُعاد تشغيل الخادم، وسنواصل المحاولة.';

  @override
  String retryingIn(int seconds) {
    return 'إعادة المحاولة بعد $seconds ث';
  }

  @override
  String get retryingNow => 'جارٍ المحاولة…';

  @override
  String get upgradeTitle => 'ترقية خطتك';

  @override
  String get upgrade => 'ترقية';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get seePlans => 'عرض الخطط';

  @override
  String get billing => 'الفوترة';

  @override
  String get billingOffSelfHosted =>
      'الفوترة متوقفة على هذا الخادم. يعمل بترخيصه الخاص: الاستخدام الشخصي مجاني لشخص واحد، وتستخدم الفرق ترخيص الأعمال.';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get restoreStarted => 'جارٍ التحقق من مشترياتك…';

  @override
  String get plans => 'الخطط';

  @override
  String get currentPlan => 'الخطة الحالية';

  @override
  String subscribeFor(String price) {
    return 'الاشتراك مقابل $price';
  }

  @override
  String get subscribeOnWeb => 'الاشتراك عبر الويب';

  @override
  String get credits => 'الرصيد';

  @override
  String get creditHistory => 'سجل الرصيد';

  @override
  String get creditReasonPurchase => 'رصيد تم شراؤه';

  @override
  String get creditReasonGrant => 'رصيد مضاف';

  @override
  String get creditReasonRefund => 'استرداد';

  @override
  String get creditReasonAdjustment => 'تعديل';

  @override
  String get creditReasonExpire => 'رصيد منتهي الصلاحية';

  @override
  String limitBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString بوت',
      many: '$countString بوتًا',
      few: '$countString بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا توجد بوتات',
    );
    return '$_temp0';
  }

  @override
  String get limitBotsUnlimited => 'بوتات غير محدودة';

  @override
  String get unlimitedValue => 'غير محدود';

  @override
  String trialDaysFree(int n) {
    return 'الأيام المجانية: $n';
  }

  @override
  String get extraPeople => 'أشخاص إضافيون';

  @override
  String extraPeopleHelp(String price, int seats) {
    return 'يُضاف $price شهريًا عن كل شخص، فوق عدد الأشخاص المشمولين في خطتك ($seats).';
  }

  @override
  String get extraPeopleSaved => 'تم تحديث الأشخاص الإضافيين';

  @override
  String limitComputerHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString ساعة كمبيوتر شهريًا';
  }

  @override
  String limitCredits(String amount) {
    return 'رصيد بقيمة $amount شهريًا';
  }

  @override
  String get viaWeb => 'الفوترة عبر الويب';

  @override
  String get viaAppStore => 'الفوترة عبر App Store';

  @override
  String get viaGooglePlay => 'الفوترة عبر Google Play';

  @override
  String get yourPlan => 'خطتك';

  @override
  String planEndsOn(String date) {
    return 'تنتهي في $date';
  }

  @override
  String planRenewsOn(String date) {
    return 'تتجدد في $date';
  }

  @override
  String creditsBalance(String amount) {
    return 'الرصيد: $amount';
  }

  @override
  String get manageSubscription => 'إدارة الاشتراك';

  @override
  String get compViaCasama => 'مجانًا من Casama';

  @override
  String compFreeUntil(String date) {
    return 'مجانًا حتى $date';
  }

  @override
  String testPurchaseLimits(String credits, String daily) {
    return 'عملية شراء تجريبية. تنطبق حدود المختبِرين: رصيد بقيمة $credits شهريًا و$daily يوميًا.';
  }

  @override
  String compKeepPlan(String plan) {
    return 'الاحتفاظ بخطة $plan';
  }

  @override
  String get haveGiftCode => 'لديك رمز هدية؟';

  @override
  String get redeemCodeTitle => 'استرداد رمز هدية';

  @override
  String get redeemCodeIntro =>
      'أدخل الرمز الذي حصلت عليه. تُضاف الخطة إلى مساحة العمل التي تختارها، دون أي دفع.';

  @override
  String get redeemCodeLabel => 'رمز الهدية';

  @override
  String get redeemCodeChecking => 'جارٍ التحقق…';

  @override
  String redeemCodeGives(String plan, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months شهر من $plan مجانًا',
      many: '$months شهرًا من $plan مجانًا',
      few: '$months أشهر من $plan مجانًا',
      two: 'شهران من $plan مجانًا',
      one: 'شهر واحد من $plan مجانًا',
      zero: '$months شهر من $plan مجانًا',
    );
    return '$_temp0';
  }

  @override
  String get redeemCodeInvalid =>
      'هذا الرمز غير موجود أو لم يعد صالحًا للاستخدام.';

  @override
  String get redeemCodeWorkspace => 'مساحة العمل';

  @override
  String get redeemCodeSubmit => 'استرداد';

  @override
  String get redeemCodeFinePrint =>
      'رمز هدية واحد لكل شخص. عند انتهائه، تنتقل مساحة العمل إلى الخطة المجانية ما لم تختر خطة.';

  @override
  String redeemCodeDoneTitle(String plan) {
    return 'أصبحت خطة $plan لك';
  }

  @override
  String redeemCodeDoneBody(String plan, String date) {
    return 'لدى مساحة عملك خطة $plan مجانًا حتى $date. افتح Casama على أي جهاز لاستخدامها.';
  }

  @override
  String get redeemCodeAppsTitle => 'تنزيل تطبيقات Casama';

  @override
  String redeemCodeAppsBody(String plan) {
    return 'يعمل Casama بأفضل شكل في التطبيقات الأصلية لأجهزة iPhone وAndroid وMac وWindows وLinux. سجّل الدخول بهذا الحساب وستجد خطة $plan جاهزة.';
  }

  @override
  String get redeemCodeDownloadApps => 'تنزيل التطبيقات';

  @override
  String get redeemCodeStartWeb => 'البدء على الويب';

  @override
  String get redeemCodeStartNow => 'بدء الدردشة';

  @override
  String get redeemCodeOtherDevices => 'تنزيل Casama على أجهزة أخرى';

  @override
  String get redeemCodeOpenBilling => 'فتح الفوترة';

  @override
  String get redeemCodeNoWorkspace =>
      'يُضاف رمز الهدية إلى مساحة عمل تملكها. أنشئ مساحة عمل أولًا، ثم افتح الرابط مرة أخرى.';

  @override
  String get redeemCodeUnavailable => 'هذا غير متاح في هذا الإصدار من التطبيق.';

  @override
  String usageComputerHours(String hours) {
    return 'أجهزة الكمبيوتر السحابية: $hours س';
  }

  @override
  String usageLiveViewMinutes(String minutes) {
    return 'العرض المباشر: $minutes د';
  }

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String get noBillableUsage => 'لا يوجد استخدام قابل للفوترة بعد.';

  @override
  String get linkCloud => 'Casama Link';

  @override
  String get linkCloudHelp =>
      'اربط خادم Casama مستضافًا ذاتيًا بمساحة العمل هذه. العنوان العام والإشعارات مجانية، أما أجهزة الكمبيوتر السحابية ورصيد النماذج فتُدفع رسومها هنا.';

  @override
  String get linkCloudNewKey => 'مفتاح Casama Link جديد';

  @override
  String get linkCloudKeyCreated => 'تم إنشاء المفتاح';

  @override
  String get linkCloudKeyOnce =>
      'انسخه الآن، فلن يظهر إلا مرة واحدة. اضبطه على خادمك باستخدام CASAMA_CLOUD_URL.';

  @override
  String get copy => 'نسخ';

  @override
  String get revoke => 'إبطال';

  @override
  String get instanceName => 'اسم الخادم';

  @override
  String get server => 'الخادم';

  @override
  String get serverAddress => 'عنوان الخادم';

  @override
  String get serverAddressInvalid =>
      'أدخل عنوان خادم مثل https://casama.example.com أو http://192.168.1.20:8080.';

  @override
  String get serverResetToDefault => 'إعادة التعيين إلى Casama Cloud';

  @override
  String get connect => 'اتصال';

  @override
  String get changeServer => 'استخدام خادم آخر';

  @override
  String serverIs(String host) {
    return 'الخادم: $host';
  }

  @override
  String get continueWithSso => 'المتابعة باستخدام SSO';

  @override
  String get workEmail => 'بريد العمل الإلكتروني';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get exportMyData => 'تصدير بياناتي';

  @override
  String get exportMyDataHelp =>
      'البوتات والدردشات وعمليات التشغيل وعناصر الذاكرة والإعدادات. دون الأسرار.';

  @override
  String exportReady(String kb) {
    return 'التصدير جاهز ($kb KB)';
  }

  @override
  String get runHistoryRetention => 'الاحتفاظ بسجل التشغيل لمدة';

  @override
  String get runHistoryRetentionHelp => 'تُحذف أحداث التشغيل الأقدم تلقائيًا.';

  @override
  String days(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString يوم',
      many: '$countString يومًا',
      few: '$countString أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$countString يوم',
    );
    return '$_temp0';
  }

  @override
  String get deleteAccount => 'حذف حسابي';

  @override
  String get deleteAccountHelp => 'يمحو بياناتك بعد مهلة قصيرة.';

  @override
  String get deleteAccountQuestion => 'حذف حسابك؟';

  @override
  String deleteAccountConfirm(String email) {
    return 'تُحذف مع حسابك مساحات العمل التي أنت مالكها الوحيد، بما فيها بوتاتها وأجهزة الكمبيوتر الخاصة بها. تُلغى تلقائيًا الخطة التي اشتريتها عبر الويب. أما الخطة المشتراة من App Store أو Google Play فلا تُلغى تلقائيًا: ألغها من ذلك المتجر. اكتب $email للتأكيد.';
  }

  @override
  String get accountDeleted => 'تمت جدولة حذف الحساب';

  @override
  String accountDeletedBody(String date) {
    return 'تم تسجيل خروجك. ستُمحى بياناتك في $date.';
  }

  @override
  String toolSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString خطوة',
      many: '$countString خطوة',
      few: '$countString خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا توجد خطوات',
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
      other: 'عرض $countString خطوة سابقة',
      many: 'عرض $countString خطوة سابقة',
      few: 'عرض $countString خطوات سابقة',
      two: 'عرض خطوتين سابقتين',
      one: 'عرض خطوة سابقة واحدة',
      zero: 'لا توجد خطوات سابقة',
    );
    return '$_temp0';
  }

  @override
  String get copied => 'تم النسخ';

  @override
  String get jumpToLatest => 'الانتقال إلى الأحدث';

  @override
  String get chatViewFullTable => 'عرض الجدول كاملًا';

  @override
  String get chatShowMore => 'عرض المزيد';

  @override
  String get chatShowLess => 'عرض أقل';

  @override
  String get chatTableTitle => 'الجدول';

  @override
  String chatEmptySubtitle(String bot) {
    return 'اسأل $bot أي شيء، أو اضغط على فكرة أدناه.';
  }

  @override
  String get suggestPlanDay => 'ساعدني في تخطيط يومي';

  @override
  String get suggestWriteMessage => 'ساعدني في كتابة رسالة';

  @override
  String get suggestExplain => 'ابحث عن شيء واشرحه ببساطة';

  @override
  String get suggestCapabilities => 'بماذا يمكنك مساعدتي؟';

  @override
  String connectedAppSummary(String app) {
    return 'تم ربط $app';
  }

  @override
  String serverNotChecked(String host) {
    return 'لم يتحقق Casama من هذا الخادم. لا تربطه إلا إذا كنت تثق في $host.';
  }

  @override
  String get serverNotCheckedShort =>
      'لم يتحقق Casama من هذا الخادم. لا تربطه إلا إذا كنت تثق في من يديره.';

  @override
  String get serverAddressLabel => 'عنوان الخادم';

  @override
  String get serverAddressHelp =>
      'الصق عنوان الخادم. إذا كان يحتوي على مفتاح، فسيُحفظ المفتاح مشفرًا ويبقى خارج الدردشة.';

  @override
  String get serverChecking => 'جارٍ التحقق من الخادم…';

  @override
  String serverSignInOn(String host) {
    return 'ستسجل الدخول على $host.';
  }

  @override
  String get serverUseKey => 'استخدام مفتاح بدلًا من ذلك';

  @override
  String get serverUseSignIn => 'تسجيل الدخول بدلًا من ذلك';

  @override
  String serverSignInUnavailable(String name) {
    return 'لا يقبل $name تسجيل الدخول عبر المتصفح من خادم Casama هذا. استخدم مفتاحًا.';
  }

  @override
  String get serverNoSignIn => 'يعمل هذا الخادم دون تسجيل الدخول.';

  @override
  String get serverHeaderLabel => 'اسم الترويسة (اختياري)';

  @override
  String get serverToolsTitle => 'الأدوات التي يمكنه استخدامها';

  @override
  String get serverToolsHelp =>
      'أوقف أي أداة لا تريدها. تظل البوتات تسأل قبل الخطوات الخطرة.';

  @override
  String addedInChatBy(String bot) {
    return 'أضافه $bot في الدردشة';
  }

  @override
  String serverNeedsThisComputer(String name) {
    return 'يعمل $name على كمبيوترك الخاص. افتح Casama على ذلك الكمبيوتر وفعّل «استخدام هذا الكمبيوتر» لإضافته.';
  }

  @override
  String get connectAppsTitle => 'ربط تطبيقاتك';

  @override
  String get moreApps => 'المزيد';

  @override
  String addAppTile(String app) {
    return 'إضافة $app إلى هذا البوت';
  }

  @override
  String appAddedToBot(String app, String bot) {
    return 'تمت إضافة $app إلى $bot';
  }

  @override
  String get connectAppsHint =>
      'اسمح لي بالقراءة والعمل في الأدوات التي تستخدمها بالفعل.';

  @override
  String connectAppTile(String app) {
    return 'ربط $app';
  }

  @override
  String get showComputer => 'إظهار الكمبيوتر';

  @override
  String get hideComputer => 'إخفاء الكمبيوتر';

  @override
  String get moreActions => 'المزيد';

  @override
  String get noConversations => 'لا توجد محادثات بعد';

  @override
  String get untitledChat => 'محادثة جديدة';

  @override
  String get listening => 'جارٍ الاستماع…';

  @override
  String get orLabel => 'أو';

  @override
  String get notificationsPrimerBubble => 'لا تفوت أي شيء!';

  @override
  String get notificationsPrimerTitle => 'تشغيل الإشعارات';

  @override
  String get notificationsPrimerBody =>
      'تخبرك البوتات عندما تحتاج إلى قرار منك، أو عندما يصبح عملها جاهزًا.';

  @override
  String get notificationsPrimerBlockedBody =>
      'يحظر Chrome الإشعارات لهذا الموقع. اسمح بها من رمز القفل في شريط العناوين، ثم اضغط على «تشغيل» مرة أخرى.';

  @override
  String get notificationsTurnOn => 'تشغيل';

  @override
  String get autoUpdates => 'التحديث تلقائيًا';

  @override
  String get autoUpdatesHelp => 'يثبت الإصدارات الجديدة عند إغلاق التطبيق.';

  @override
  String get upToDate => 'Casama محدّث';

  @override
  String get noReleasesToCheck =>
      'لم يُنشر أي إصدار لهذا الكمبيوتر بعد، لذا لا يوجد ما تُقارن به هذه النسخة.';

  @override
  String get updateBannerTitle => 'إصدار جديد من Casama جاهز';

  @override
  String get updateNewVersion => 'يتوفر تحديث';

  @override
  String get updateDownloaded => 'تم تنزيل إصدار جديد من Casama';

  @override
  String get updateRestart => 'إعادة التشغيل';

  @override
  String get updateWebUpdated => 'تم تحديث Casama';

  @override
  String get updateReload => 'إعادة التحميل';

  @override
  String updateReady(String version) {
    return 'يتوفر Casama $version';
  }

  @override
  String appVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String whatsNewTitle(String version) {
    return 'الجديد في Casama $version';
  }

  @override
  String get whatsNewGotIt => 'حسنًا';

  @override
  String get whatsNewSubtitle => 'إليك ما تغير منذ آخر تحديث.';

  @override
  String get whatsNew162Updates =>
      'يخبرك Casama عندما يصبح إصدار جديد جاهزًا، ويحدّث تطبيق الويب نفسه أثناء غيابك.';

  @override
  String get whatsNew010Calls =>
      'اتصل ببوتاتك وناقش الأمور معها. تجيب بصوت مسموع، مع ترجمة نصية.';

  @override
  String get whatsNew010Looks =>
      'اجعل Casama على ذوقك: سمات وأنظمة ألوان وخطوط وخلفيات في «الإعدادات ← المظهر»، والمزيد من المعرض.';

  @override
  String get whatsNew010AboutYou =>
      'عرّف بوتاتك بنفسك مرة واحدة في «الإعدادات ← نبذة عنك»: بماذا تناديك وكيف تفضل الردود.';

  @override
  String get whatsNew010SignIn =>
      'سجّل الدخول باستخدام مفتاح مرور أو Apple أو Google أو رمز من بريدك الإلكتروني.';

  @override
  String get openAtLogin => 'الفتح عند تسجيل الدخول';

  @override
  String get openAtLoginHelp => 'جاهز لاختصار السؤال السريع.';

  @override
  String get signInTagline => 'زملاء فريق يواصلون العمل بعد إغلاقك التطبيق.';

  @override
  String get signInTagline2 => 'تعرف على فريقك من الذكاء الاصطناعي.';

  @override
  String get signInTagline3 => 'ذكاء اصطناعي لا يكتفي بالكلام، بل ينجز المهام.';

  @override
  String get signInTagline4 => 'زملاء أكفاء يسألون قبل أن يتصرفوا.';

  @override
  String get signInTagline5 => 'سلم المهمة، وعد لتجدها منجزة.';

  @override
  String get noBotsHelp =>
      'البوت زميل فريق لديه كمبيوتر خاص به. أنشئ بوتًا لتبدأ الدردشة.';

  @override
  String get newBotSubtitle => 'زميل فريق لديه كمبيوتر وذاكرة خاصان به.';

  @override
  String get newBotStartTitle => 'ماذا يجب أن يفعل بوتك؟';

  @override
  String get newBotDescribeHint =>
      'صف المهمة في جملة، مثل «يراقب صندوق الوارد ويصوغ الردود»';

  @override
  String get newBotOrPersona => 'أو ابدأ من شخصية';

  @override
  String get newBotImport => 'استيراد بوت';

  @override
  String get newBotImportHelp => 'من ملف أو مجلد وكيل أو إعداد ملصوق';

  @override
  String get newBotStartBlank => 'بدء من الصفر';

  @override
  String get newBotStartBlankHelp => 'أطلق عليه اسمًا وحدد مهمته لاحقًا';

  @override
  String get newBotDrafting => 'جارٍ صياغة بوتك…';

  @override
  String get newBotDraftOffline =>
      'تعذرت صياغته الآن، فصارت كلماتك هي تعليماته.';

  @override
  String get newBotCustomize => 'تخصيص';

  @override
  String get newBotCustomizeHelp => 'التعليمات والنموذج والمفتاح';

  @override
  String get newBotCustomizeHelpCloud => 'التعليمات';

  @override
  String newBotCreateNamed(String name) {
    return 'إنشاء $name';
  }

  @override
  String get newBotChangeLook => 'تغيير النمط';

  @override
  String get newBotLookTitle => 'اختيار نمط';

  @override
  String get newBotEditName => 'تعديل الاسم';

  @override
  String get newBotBlankSummary =>
      'حدد له مهمته في رسالتك الأولى، أو أضف تعليمات ضمن «تخصيص».';

  @override
  String get newBotInstructionsHelp =>
      'ما يفعله وكيف يعمل وكيف يتحدث. يمكنك تغيير ذلك في أي وقت.';

  @override
  String newBotMeetTitle(String name) {
    return 'تعرف على $name';
  }

  @override
  String get appearance => 'المظهر';

  @override
  String get modelKeysHelp =>
      'OpenRouter أو OpenAI أو Anthropic أو Google أو xAI أو أي مزود متوافق آخر';

  @override
  String get signOutConfirm =>
      'يمكنك تسجيل الدخول مجددًا في أي وقت، وستواصل بوتاتك العمل.';

  @override
  String get roleOwner => 'المالك';

  @override
  String get roleAdmin => 'مشرف';

  @override
  String get roleMember => 'عضو';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeDark => 'داكن';

  @override
  String get createWorkspaceBody =>
      'تضم مساحة العمل بوتاتك وأجهزة الكمبيوتر الخاصة بها والأشخاص الذين تعمل معهم.';

  @override
  String get workspaceNameHint => 'فريقي';

  @override
  String get orJoinWithCode => 'أو انضم باستخدام رمز دعوة';

  @override
  String get getOpenRouterKey => 'الحصول على مفتاح OpenRouter';

  @override
  String get createFirstBotBody =>
      'اختر له اسمًا ونموذجًا. يمكنك تغييرهما لاحقًا.';

  @override
  String stepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get providerHintOpenRouter =>
      'موصى به: الدردشة والصور والفيديو والصوت';

  @override
  String get providerHintGoogle => 'المكالمات المباشرة فقط';

  @override
  String get providerHintCompatible => 'أي API متوافقة مع OpenAI';

  @override
  String get providerHintSearch => 'البحث في الويب';

  @override
  String get noRoutinesHelp =>
      'الروتين عمل ينجزه البوت لاحقًا بمفرده: مرة واحدة في وقت تختاره، أو وفق جدول، أو عند وصول Webhook.';

  @override
  String get routineOnce => 'مرة واحدة';

  @override
  String lastRun(String when) {
    return 'آخر تشغيل: $when';
  }

  @override
  String get routineOff => 'متوقف';

  @override
  String get routineEnds => 'ينتهي';

  @override
  String get routineEndsNever => 'أبدًا';

  @override
  String get routineEndsOnDate => 'في تاريخ محدد';

  @override
  String get routineEndsAfterRuns => 'بعد عدد من مرات التشغيل';

  @override
  String get routineEndDate => 'اليوم الأخير';

  @override
  String get routineRunCountLabel => 'مرات التشغيل';

  @override
  String routineRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n مرة تشغيل',
      many: '$n مرة تشغيل',
      few: '$n مرات تشغيل',
      two: 'مرتا تشغيل',
      one: 'مرة تشغيل واحدة',
      zero: 'لا توجد مرات تشغيل',
    );
    return '$_temp0';
  }

  @override
  String routineEndsAt(String when) {
    return 'ينتهي $when';
  }

  @override
  String routineRunsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تتبقى $n مرة تشغيل',
      many: 'تتبقى $n مرة تشغيل',
      few: 'تتبقى $n مرات تشغيل',
      two: 'تتبقى مرتا تشغيل',
      one: 'تتبقى مرة تشغيل واحدة',
      zero: 'لم تتبق مرات تشغيل',
    );
    return '$_temp0';
  }

  @override
  String get routineChangeEnd => 'موعد الانتهاء';

  @override
  String get routineEndTitle => 'موعد الانتهاء';

  @override
  String get routineEndSubtitle =>
      'يتوقف تلقائيًا عندها. يُحسب أي عدد جديد من مرات التشغيل بدءًا من الآن.';

  @override
  String deleteRoutineTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String get deleteRoutineBody =>
      'لن يعمل مرة أخرى. تبقى النتائج التي نشرها بالفعل في محادثاتها.';

  @override
  String get triggerOnce => 'مرة واحدة';

  @override
  String inMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'بعد $nString د';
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
      other: 'بعد $nString ساعة',
      many: 'بعد $nString ساعة',
      few: 'بعد $nString ساعات',
      two: 'بعد ساعتين',
      one: 'بعد ساعة واحدة',
      zero: 'الآن',
    );
    return '$_temp0';
  }

  @override
  String routineTomorrowAt(String time) {
    return 'غدًا $time';
  }

  @override
  String get integrationNeedsName => 'اختر اسمًا يحتوي على حرف واحد على الأقل.';

  @override
  String integrationNeedsField(String field) {
    return 'املأ $field للحفظ.';
  }

  @override
  String integrationSavedAs(String name) {
    return 'تم الحفظ باسم $name';
  }

  @override
  String get integrationUrlInvalid =>
      'استخدم عنوانًا كاملًا يبدأ بالمقطع https://';

  @override
  String get openFile => 'فتح';

  @override
  String get saveFile => 'حفظ';

  @override
  String get shareFile => 'مشاركة';

  @override
  String savedFile(String name) {
    return 'تم حفظ $name';
  }

  @override
  String noAppToOpen(String name) {
    return 'لا يوجد تطبيق على هذا الجهاز يفتح $name. احفظه بدلًا من ذلك.';
  }

  @override
  String get previewUnavailable =>
      'لا تتوفر معاينة لهذا النوع من الملفات. افتحه أو احفظه لعرضه.';

  @override
  String get openInSystemPlayer => 'فتح في مشغل الفيديو';

  @override
  String get playMedia => 'تشغيل';

  @override
  String get fullScreen => 'ملء الشاشة';

  @override
  String get exitFullScreen => 'الخروج من ملء الشاشة';

  @override
  String pdfPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحة',
      many: '$count صفحة',
      few: '$count صفحات',
      two: 'صفحتان',
      one: 'صفحة واحدة',
      zero: 'لا توجد صفحات',
    );
    return '$_temp0';
  }

  @override
  String get openInBrowser => 'فتح في المتصفح';

  @override
  String get convertingToPdf => 'جارٍ تجهيز المعاينة…';

  @override
  String tableFirstRows(int count) {
    return 'عرض أول $count صف';
  }

  @override
  String get imageCouldNotLoad => 'تعذر تحميل هذه الصورة';

  @override
  String get mediaKindImage => 'صورة';

  @override
  String get mediaKindVideo => 'فيديو';

  @override
  String get mediaKindAudio => 'صوت';

  @override
  String get mediaKindPdf => 'PDF';

  @override
  String get openFileInChat => 'فتح الملف';

  @override
  String get attach => 'إرفاق';

  @override
  String get attachFiles => 'الملفات';

  @override
  String get attachPhotos => 'مكتبة الصور';

  @override
  String get attachCamera => 'التقاط صورة';

  @override
  String get attachScan => 'مسح مستند ضوئيًا';

  @override
  String get scanFailed => 'تعذر مسح المستند. حاول مرة أخرى.';

  @override
  String get dropToAttach => 'أفلت الملفات لإرفاقها';

  @override
  String uploadFailed(String name) {
    return 'تعذر رفع $name';
  }

  @override
  String attachFailed(String name, String reason) {
    return 'تعذر إرفاق $name: $reason';
  }

  @override
  String attachFailedTitle(String name) {
    return 'تعذر إرفاق $name';
  }

  @override
  String get sendWithoutIt => 'الإرسال بدونه';

  @override
  String get sendWithoutThem => 'الإرسال بدونها';

  @override
  String get removeAttachment => 'إزالة';

  @override
  String get editPhoto => 'تعديل الصورة';

  @override
  String get retryUpload => 'إعادة المحاولة';

  @override
  String get uploadingAttachments => 'جارٍ الرفع…';

  @override
  String get notSent => 'لم يُرسل';

  @override
  String get deleteChat => 'حذف الدردشة';

  @override
  String get deleteChatTitle => 'حذف هذه الدردشة؟';

  @override
  String deleteChatBody(String bot) {
    return 'ستُحذف رسائلها لدى كل من يمكنه رؤيتها. يبقى ما صنعه $bot هنا في المكتبة، وتبقى سجلات الاستخدام، ويبقى ما تذكره منها في ذاكرته.';
  }

  @override
  String deleteChatAlsoCreations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count عنصر صُنعت هنا أيضًا',
      many: 'حذف $count عنصرًا صُنعت هنا أيضًا',
      few: 'حذف $count عناصر صُنعت هنا أيضًا',
      two: 'حذف العنصرين اللذين صُنعا هنا أيضًا',
      one: 'حذف العنصر الذي صُنع هنا أيضًا',
      zero: 'لا توجد عناصر صُنعت هنا',
    );
    return '$_temp0';
  }

  @override
  String get deleteChatAlsoCreationsHelp => 'عند الإيقاف: تبقى في المكتبة.';

  @override
  String get chatDeleted => 'تم حذف الدردشة';

  @override
  String get deleteAllChats => 'حذف كل الدردشات';

  @override
  String get deleteAllChatsRow =>
      'ابدأ من جديد بسجل نظيف. تبقى الذاكرة كما هي.';

  @override
  String deleteAllChatsTitle(String bot) {
    return 'حذف كل الدردشات مع $bot؟';
  }

  @override
  String deleteAllChatsBody(String bot) {
    return 'ستُحذف كل دردشة مع $bot يمكنك حذفها، مع رسائلها وصورها وملفاتها. تبقى الدردشات الجماعية. وتبقى سجلات الاستخدام، ويبقى ما تذكره $bot في ذاكرته.';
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
      other: 'تم حذف $nString دردشة.',
      many: 'تم حذف $nString دردشة.',
      few: 'تم حذف $nString دردشات.',
      two: 'تم حذف دردشتين.',
      one: 'تم حذف دردشة واحدة.',
      zero: 'لا توجد دردشات لحذفها.',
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
      other: 'تم الإبقاء على $nString دردشة لأن البوت لا يزال يعمل فيها.',
      many: 'تم الإبقاء على $nString دردشة لأن البوت لا يزال يعمل فيها.',
      few: 'تم الإبقاء على $nString دردشات لأن البوت لا يزال يعمل فيها.',
      two: 'تم الإبقاء على دردشتين لأن البوت لا يزال يعمل فيهما.',
      one: 'تم الإبقاء على دردشة واحدة لأن البوت لا يزال يعمل فيها.',
      zero: 'لم يتم الإبقاء على أي دردشة.',
    );
    return '$_temp0';
  }

  @override
  String groupEmptySubtitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'يوجد $n بوت في هذه الدردشة. لكل بوت ذاكرته وإعداداته الخاصة.',
      many: 'يوجد $n بوتًا في هذه الدردشة. لكل بوت ذاكرته وإعداداته الخاصة.',
      few: 'توجد $n بوتات في هذه الدردشة. لكل بوت ذاكرته وإعداداته الخاصة.',
      two: 'يوجد بوتان في هذه الدردشة. لكل بوت ذاكرته وإعداداته الخاصة.',
      one: 'يوجد بوت واحد في هذه الدردشة. لكل بوت ذاكرته وإعداداته الخاصة.',
      zero: 'لا توجد بوتات في هذه الدردشة.',
    );
    return '$_temp0';
  }

  @override
  String get groupTipMention => 'اكتب @ ثم اسمًا لتسأل بوتًا واحدًا مباشرة.';

  @override
  String groupTipEveryone(String lead) {
    return '@everyone: يجيب $lead أولًا ويوزع الأجزاء عندما يكون هناك عمل يمكن تقسيمه، وإلا فيجيب كل بوت بدوره، ويختم آخرهم.';
  }

  @override
  String groupTipNoMention(String lead) {
    return 'دون إشارة، يجيب البوت الذي تحدث أخيرًا ($lead في البداية).';
  }

  @override
  String get messageNotSent =>
      'لم تُرفع ملفاتك، لذا لم تُرسل الرسالة. أُعيدت إلى مربع الكتابة.';

  @override
  String get chatSendsWhenDone => 'تُرسل عند اكتمال هذا الرد';

  @override
  String get noComputerForFiles =>
      'ليس لدى هذا البوت كمبيوتر لحفظ الملفات عليه.';

  @override
  String fileTooLarge(String name) {
    return 'حجم $name أكبر من 25 MB، وهو كبير جدًا لإرفاقه. أرسل رابطًا إليه بدلًا من ذلك، من Google Drive أو Dropbox أو iCloud أو أي خدمة تخزين سحابي.';
  }

  @override
  String tooManyAttachments(int count) {
    return 'يمكنك إرفاق ما يصل إلى $count من الملفات في كل رسالة.';
  }

  @override
  String get secretsHelp =>
      'تضع البوتات السر في الطلبات باسمه. لا يُرسل إلا إلى المضيفين الذين تسمح بهم، ولا يراه النموذج أبدًا.';

  @override
  String deleteSecretTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get deleteSecretBody =>
      'لن تتمكن البوتات التي تستخدمه من الوصول إلى تلك الخدمة.';

  @override
  String get hide => 'إخفاء';

  @override
  String get show => 'إظهار';

  @override
  String get deleteMemoryTitle => 'حذف عنصر الذاكرة هذا؟';

  @override
  String get noMemoriesHelp =>
      'أثناء الدردشة، يحتفظ البوت بما يهم: الحقائق والتفضيلات وملخصات العمل السابق.';

  @override
  String get memoryHelp =>
      'عناصر الذاكرة المثبتة موجودة دائمًا في سياق البوت. عدّل أي شيء غير صحيح، فالعناصر المحذوفة تختفي نهائيًا.';

  @override
  String get memoryFact => 'حقيقة';

  @override
  String get memoryPreference => 'تفضيل';

  @override
  String get memorySummary => 'ملخص';

  @override
  String get memoryEpisode => 'حدث';

  @override
  String get pinned => 'المثبتة';

  @override
  String get editMemory => 'تعديل عنصر الذاكرة';

  @override
  String get editMemoryHelp =>
      'يستخدم البوت هذا في المرة التالية التي يكون فيها مفيدًا.';

  @override
  String get modelKeysIntro =>
      'تفكر البوتات باستخدام مفاتيحك الخاصة من مزودي النماذج. تُحفظ المفاتيح مشفرة ولن تظهر مرة أخرى.';

  @override
  String get casamaCloudKeyHint => 'يُدفع من رصيدك';

  @override
  String get casamaCloudIncluded => 'مضمّن';

  @override
  String get casamaCloudModelLocked => 'يختار Casama هذا النموذج.';

  @override
  String get serverVoiceSetUp =>
      'يوفر هذا الخادم الصوت، لذا لا حاجة إلى إضافة مفتاح. يُستخدم مفتاح مساحة العمل الخاص أولًا.';

  @override
  String modelKeysFor(String workspace) {
    return 'تتبع المفاتيح مساحة عمل واحدة. هذه المفاتيح خاصة بمساحة العمل $workspace.';
  }

  @override
  String get yourKeys => 'مفاتيحك';

  @override
  String get keyWorking => 'يعمل';

  @override
  String get keyFailing => 'لا يعمل';

  @override
  String get keyUntested => 'لم يُختبر';

  @override
  String get skillsHelp =>
      'المهارة مجموعة تعليمات يحمّلها البوت عندما تتطلبها مهمة، مثل أسلوبك المعتمد في كتابة التقارير.';

  @override
  String get skillsForAllBots => 'كل البوتات';

  @override
  String skillsOnlyForBot(String bot) {
    return 'للبوت $bot فقط';
  }

  @override
  String get skillsRemovedBot => 'بوت تمت إزالته';

  @override
  String deleteSkillTitle(String name) {
    return 'حذف المهارة «$name»؟';
  }

  @override
  String get editSkill => 'تعديل المهارة';

  @override
  String get deleteSkill => 'حذف المهارة';

  @override
  String get skillDescriptionHelp =>
      'تقرأ البوتات هذا لتقرر متى تنطبق المهارة.';

  @override
  String get skillBodyHint => '# الخطوات\n1. …';

  @override
  String get computersHelp =>
      'يعمل كل بوت على كمبيوتر: كمبيوتر الفريق المشترك بين الجميع، أو كمبيوتر خاص. تبقى الملفات عليه بين الدردشات.';

  @override
  String get computersEmptyTitle => 'لا توجد أجهزة كمبيوتر بعد';

  @override
  String get thisDevice => 'هذا الجهاز';

  @override
  String get personalComputerConnected => 'متصل';

  @override
  String get personalComputerOffline => 'غير متصل';

  @override
  String computerCpus(num n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n وحدة CPU',
      many: '$n وحدة CPU',
      few: '$n وحدات CPU',
      two: 'وحدتا CPU',
      one: 'وحدة CPU واحدة',
      zero: 'لا توجد وحدات CPU',
    );
    return '$_temp0';
  }

  @override
  String computerMemory(Object size) {
    return 'ذاكرة RAM $size';
  }

  @override
  String computerDisk(Object size) {
    return 'قرص $size';
  }

  @override
  String computerLastUsed(Object when) {
    return 'آخر استخدام: $when';
  }

  @override
  String computerLastSeen(Object when) {
    return 'آخر ظهور: $when';
  }

  @override
  String get computerSaved => 'محفوظ';

  @override
  String get computerSavedHelp => 'تبقى ملفاته محفوظة أثناء إيقافه';

  @override
  String computerCanUse(Object list) {
    return 'يمكن للبوتات استخدام: $list';
  }

  @override
  String get computerCanUseNothing => 'لا يمكن للبوتات استخدامه بعد';

  @override
  String get computerCapShell => 'الطرفية';

  @override
  String get computerCapFiles => 'الملفات';

  @override
  String get computerCapBrowser => 'المتصفح';

  @override
  String get computerCapDesktop => 'الشاشة';

  @override
  String get computerCapMcp => 'الأدوات المحلية';

  @override
  String get computerCapMessages => 'الرسائل';

  @override
  String personalComputerOfflineNamed(String name) {
    return 'الكمبيوتر $name غير متصل. افتح Casama عليه وفعّل «استخدام هذا الكمبيوتر للبوتات». لا يستهلك كمبيوترك الخاص أبدًا ساعات الكمبيوتر في خطتك.';
  }

  @override
  String get yourComputerOffline => 'كمبيوترك غير متصل';

  @override
  String get howToFix => 'طريقة الإصلاح';

  @override
  String get computerHoursUsedTitle => 'نفدت ساعات الكمبيوتر';

  @override
  String get personalScreenNote =>
      'هذا كمبيوترك الخاص، لذا ترى لقطة شاشة جديدة كل بضع ثوانٍ بدلًا من العرض المباشر.';

  @override
  String get renameComputer => 'إعادة تسمية الكمبيوتر';

  @override
  String deleteComputerTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get privacyIntro =>
      'دردشاتك وذاكرتك وملفاتك ملك لك. صدّرها في أي وقت، أو احذف حسابك.';

  @override
  String get yourData => 'بياناتك';

  @override
  String get shareAnalytics => 'مشاركة بيانات الاستخدام';

  @override
  String get shareAnalyticsHelp =>
      'تقارير الاستخدام والأعطال. لا تشمل أبدًا رسائلك أو ملفاتك.';

  @override
  String get measureAds => 'المساعدة في قياس إعلاناتنا';

  @override
  String get measureAdsHelp =>
      'يسمح لتطبيق Casama بإبلاغ Meta عندما ينضم أو يشترك شخص رأى إعلاننا. لا يعرض Casama أي إعلانات أبدًا.';

  @override
  String get measureAdsNeedsUsageData =>
      'فعّل «مشاركة بيانات الاستخدام» لاستخدام هذا.';

  @override
  String get trackingTile => 'السماح بالتتبع';

  @override
  String get trackingAllowed =>
      'مسموح. تعمل حزمة SDK من Meta على هذا الجهاز ويمكن لتطبيق Casama إبلاغ Meta عندما تنضم أو تشترك بعد رؤية إعلاننا. يمكنك تغيير ذلك في تطبيق الإعدادات.';

  @override
  String get trackingNotAllowed =>
      'غير مسموح. لا يُرسل أي شيء من هذا الجهاز إلى Meta. يمكنك تغيير ذلك في تطبيق الإعدادات.';

  @override
  String get trackingNotAsked =>
      'لم يطلب Casama الإذن بعد. حتى تسمح بذلك، لا يُرسل أي شيء من هذا الجهاز إلى Meta.';

  @override
  String get trackingOpenSettings => 'فتح الإعدادات';

  @override
  String get workspaceAnalytics => 'بيانات الاستخدام لمساحة العمل هذه';

  @override
  String get workspaceAnalyticsHelp =>
      'بيانات الاستخدام لمساحة العمل هذه. تبقى تقارير الأعطال مفعّلة.';

  @override
  String get dangerZone => 'منطقة الخطر';

  @override
  String get quotasHelp => 'اترك الحقل فارغًا لعدم وضع حد.';

  @override
  String get serviceOff => 'متوقف';

  @override
  String get serviceDown => 'معطل';

  @override
  String get serviceNotChecked => 'لم يتم التحقق بعد';

  @override
  String get serviceOk => 'يعمل';

  @override
  String get sendInvite => 'إرسال الدعوة';

  @override
  String get thinking0 => 'النموذج';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get autonomyAskAlwaysHelp => 'يسألك قبل كل إجراء يغير شيئًا.';

  @override
  String get autonomyAskRiskyHelp =>
      'يعمل بمفرده، لكنه يسأل قبل أي شيء خطر، مثل حذف الملفات أو إنفاق المال.';

  @override
  String get autonomyAutonomousHelp =>
      'يتصرف دون سؤال. الأفضل للإجراءات الروتينية التي تثق بها.';

  @override
  String get usageSubtitle => 'إنفاق النماذج هذا الشهر';

  @override
  String get skillsRowHelp => 'تعليمات تحمّلها البوتات عندما تحتاج إليها مهمة';

  @override
  String get integrationsRowHelp => 'خوادم MCP والتطبيقات المرتبطة';

  @override
  String get secretsRowHelp =>
      'الرموز المميزة وكلمات المرور، تُرسل فقط حيث تسمح';

  @override
  String get computersRowHelp => 'كمبيوتر الفريق وأجهزة الكمبيوتر الخاصة';

  @override
  String get companionRowHelp =>
      'السماح للبوتات باستخدام تطبيقات هذا الجهاز وملفاته';

  @override
  String get privacyRowHelp => 'تصدير بياناتك أو حذف حسابك';

  @override
  String get adminRowHelp => 'Users, workspaces, quotas and services';

  @override
  String get noIntegrationsTitle => 'لا توجد تكاملات بعد';

  @override
  String get integrationsHelp =>
      'تمنح التكاملات البوتات أدوات أكثر: خادم MCP، أو مصدر OpenAPI، أو Composio، أو Pipedream. تُسمى كل أداة باسم تكاملها.';

  @override
  String get botIntegrationsHelp =>
      'فعّل التكاملات التي يُسمح لهذا البوت باستخدامها. تظهر أدواتها في المرة التالية التي يعمل فيها.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get noRunsHelp =>
      'في كل مرة يعمل فيها هذا البوت، من دردشة أو روتين أو Webhook، تظهر عملية التشغيل هنا مع ما فعله وتكلفته.';

  @override
  String get runCompleted => 'اكتمل';

  @override
  String get runWaiting => 'في الانتظار';

  @override
  String get runWorking => 'يعمل';

  @override
  String get triggerChat => 'دردشة';

  @override
  String get triggerRoutine => 'روتين';

  @override
  String get noEventsForFilter =>
      'لا يوجد شيء من هذا النوع في عملية التشغيل هذه.';

  @override
  String get runStatusFailed => 'فشل';

  @override
  String get runStatusStopped => 'متوقف';

  @override
  String get quickAskIntro =>
      'أرسل طلبًا سريعًا. يبدأ دردشة جديدة مع البوت الذي تختاره.';

  @override
  String quickAskIntroBot(String name) {
    return 'أرسل طلبًا سريعًا. يبدأ دردشة جديدة مع $name.';
  }

  @override
  String quickAskHintBot(String bot) {
    return 'ماذا يجب أن يفعل $bot؟';
  }

  @override
  String get stateProvisioning => 'جارٍ الإعداد';

  @override
  String get stateStarting => 'جارٍ البدء';

  @override
  String get computerRestoringFiles => 'جارٍ استعادة الملفات…';

  @override
  String get stateRunning => 'قيد التشغيل';

  @override
  String get stateIdle => 'خامل';

  @override
  String get stateSleeping => 'في وضع السكون';

  @override
  String get stateStopped => 'متوقف';

  @override
  String get stateError => 'خطأ';

  @override
  String get terminalHelp =>
      'واجهة أوامر على هذا الكمبيوتر. تستخدم البوتات الواجهة نفسها، لتتمكن من رؤية ما فعلته وإصلاحه.';

  @override
  String get up => 'لأعلى';

  @override
  String get emptyFolderHelp =>
      'تظهر هنا الملفات التي تصنعها بوتاتك والملفات التي ترفعها.';

  @override
  String deleteFileTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get botComputerAuto => 'تلقائي';

  @override
  String get botComputerHelp =>
      'الكمبيوتر الخاص بالبوت: حيث ينفذ الأوامر ويتصفح ويحتفظ بملفاته.';

  @override
  String get billingOffTitle => 'لا توجد فوترة هنا';

  @override
  String revokeKeyTitle(String name) {
    return 'إبطال مفتاح $name؟';
  }

  @override
  String get revokeKeyBody =>
      'سيتوقف ذلك الخادم فورًا عن استخدام أجهزة الكمبيوتر السحابية والرصيد.';

  @override
  String get handBackHelp =>
      'يكمل البوت من حيث توقفت. أخبره بما فعلته إن كان ذلك مفيدًا.';

  @override
  String get serverHelp =>
      'استخدم خادم Casama الخاص بك. أدخل العنوان الذي أعددته أنت أو المشرف.';

  @override
  String get ssoHelp =>
      'أدخل بريد عملك الإلكتروني وسننقلك إلى صفحة تسجيل الدخول الخاصة بشركتك.';

  @override
  String get colorScheme => 'نظام الألوان';

  @override
  String get searchThemes => 'البحث في أنظمة الألوان';

  @override
  String get noThemesFound => 'لا توجد أنظمة ألوان مطابقة.';

  @override
  String get noAppsMatch =>
      'لا توجد تطبيقات مطابقة. يمكنك إضافة خادمك الخاص من قسم «متقدم».';

  @override
  String appsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيق',
      many: '$count تطبيقًا',
      few: '$count تطبيقات',
      two: 'تطبيقان',
      one: 'تطبيق واحد',
      zero: 'لا توجد تطبيقات',
    );
    return '$_temp0';
  }

  @override
  String get familyAll => 'الكل';

  @override
  String get familyPurple => 'بنفسجي';

  @override
  String get familyBlue => 'أزرق';

  @override
  String get familyTeal => 'أزرق مخضر';

  @override
  String get familyGreen => 'أخضر';

  @override
  String get familyWarm => 'دافئ';

  @override
  String get familyRed => 'أحمر ووردي';

  @override
  String get familyNeutral => 'محايد';

  @override
  String get background => 'الخلفية';

  @override
  String get backgroundPattern => 'النقش';

  @override
  String get backgroundColors => 'الألوان';

  @override
  String get backgroundThemeColors => 'السمة';

  @override
  String get patternStrength => 'قوة النقش';

  @override
  String get wallpaperEverywhere => 'الإظهار في كل الشاشات';

  @override
  String get wallpaperEverywhereHelp => 'أوقفه لإبقائها خلف الدردشات فقط.';

  @override
  String get resetBackground => 'إعادة التعيين إلى الافتراضي';

  @override
  String get copyMessage => 'نسخ';

  @override
  String get selectText => 'تحديد النص';

  @override
  String get shareMessage => 'مشاركة';

  @override
  String get messageCopied => 'تم النسخ';

  @override
  String get botUiBroken => 'تعذر عرض هذا الجزء من الرد.';

  @override
  String get botUiSent => 'تم الإرسال';

  @override
  String get botUiConnected => 'متصل';

  @override
  String get draftNewEmail => 'بريد إلكتروني جديد';

  @override
  String get draftNewMessage => 'رسالة جديدة';

  @override
  String get draftNewPost => 'منشور جديد';

  @override
  String get draftReadyToSend => 'جاهز للإرسال';

  @override
  String get draftReadyToPost => 'جاهز للنشر';

  @override
  String get draftEdited => 'تم التعديل';

  @override
  String get draftSendEmail => 'إرسال البريد الإلكتروني';

  @override
  String get draftSend => 'إرسال';

  @override
  String get draftPost => 'نشر';

  @override
  String get draftDiscard => 'تجاهل';

  @override
  String get draftEdit => 'تعديل';

  @override
  String get draftDoneEditing => 'تم';

  @override
  String get draftFrom => 'من';

  @override
  String get draftTo => 'إلى';

  @override
  String get draftCc => 'نسخة';

  @override
  String get draftBcc => 'نسخة مخفية';

  @override
  String get draftSubject => 'الموضوع';

  @override
  String get botCardNewEvent => 'حدث جديد';

  @override
  String get botCardEvent => 'حدث';

  @override
  String get botCardReadyToAdd => 'جاهز للإضافة';

  @override
  String get botCardAddToCalendar => 'إضافة إلى التقويم';

  @override
  String get botCardChange => 'تغيير';

  @override
  String get botCardSkip => 'تخطي';

  @override
  String get botCardAllDay => 'طوال اليوم';

  @override
  String botCardMore(int count) {
    return '+$count أخرى';
  }

  @override
  String get botCardAgenda => 'جدول الأعمال';

  @override
  String get botCardMessages => 'الرسائل';

  @override
  String botCardUnread(int count) {
    return 'غير المقروءة: $count';
  }

  @override
  String get botCardReply => 'رد';

  @override
  String botCardReplyTo(String name) {
    return 'الرد على $name';
  }

  @override
  String get botCardTasks => 'المهام';

  @override
  String botCardDoneOf(int done, int total) {
    return 'اكتمل $done من $total';
  }

  @override
  String get botCardSaveChanges => 'حفظ التغييرات';

  @override
  String get botCardChoose => 'اختيار';

  @override
  String botCardChose(String title) {
    return '$title';
  }

  @override
  String get botCardWhichPerson => 'من تقصد؟';

  @override
  String get botCardNoneOfThese => 'لا شيء مما سبق';

  @override
  String get botCardReminder => 'تذكير';

  @override
  String get botCardRoutine => 'روتين';

  @override
  String get botCardWatcher => 'تتبع';

  @override
  String get botCardScheduled => 'تم الضبط';

  @override
  String botCardNext(String when) {
    return 'التالي: $when';
  }

  @override
  String get botCardCancelIt => 'إلغاؤه';

  @override
  String get botIcon => 'الأيقونة';

  @override
  String get botIconInitials => 'الأحرف الأولى';

  @override
  String get errorDetailsTitle => 'ما الخطأ الذي حدث';

  @override
  String get exportLabel => 'تصدير';

  @override
  String get openTimeline => 'فتح الخط الزمني للتشغيل';

  @override
  String get details => 'التفاصيل';

  @override
  String get themes => 'السمات';

  @override
  String get myThemes => 'سماتك';

  @override
  String get saveTheme => 'حفظ السمة الحالية';

  @override
  String get themeName => 'اسم السمة';

  @override
  String get importTheme => 'استيراد سمة';

  @override
  String get themeCode => 'رمز السمة';

  @override
  String get themeCodeHelp =>
      'الصق رمزًا شاركه أحدهم معك. يبدأ بالعبارة casama-theme:';

  @override
  String get invalidThemeCode => 'هذا ليس رمز سمة Casama.';

  @override
  String themeImported(String name) {
    return 'تمت إضافة $name إلى سماتك';
  }

  @override
  String get themeCodeCopied =>
      'تم نسخ رمز السمة. يمكن لأي شخص لصقه في «المظهر ← استيراد سمة».';

  @override
  String get shareTheme => 'مشاركة الرمز';

  @override
  String deleteThemeTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get fonts => 'الخطوط';

  @override
  String get headingFont => 'العناوين';

  @override
  String get bodyFont => 'النص';

  @override
  String get fontsHelp =>
      'يأتي Google Sans وNoto Serif مع التطبيق ويعملان دون اتصال. تُنزَّل خطوط Google الأخرى في أول مرة تختارها.';

  @override
  String get searchFonts => 'البحث في كل خطوط Google';

  @override
  String get suggestedFonts => 'المقترحة';

  @override
  String get allFonts => 'كل خطوط Google';

  @override
  String get noFontsFound => 'لا يوجد خط بهذا الاسم';

  @override
  String get resetFonts => 'استخدام الإعدادات الافتراضية';

  @override
  String get fontSample => 'بوتاتك، تعمل معك جنبًا إلى جنب.';

  @override
  String get backgroundPhoto => 'صورة';

  @override
  String get yourPhoto => 'صورتك';

  @override
  String get browsePhotos => 'تصفح الصور';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get photoBlur => 'تمويه';

  @override
  String get photoDim => 'تعتيم';

  @override
  String photoBy(String name) {
    return 'صورة من $name على Unsplash';
  }

  @override
  String get searchPhotos => 'البحث في الصور';

  @override
  String get photosUnavailable => 'تعذر تحميل الصور.';

  @override
  String get noPhotos => 'لم يُعثر على صور';

  @override
  String get photoHelp =>
      'توضع الصورة أسفل الرسومات. يحافظ التمويه والتعتيم على وضوح النص فوقها.';

  @override
  String get periodToday => 'اليوم';

  @override
  String get periodWeek => 'هذا الأسبوع';

  @override
  String get periodYear => 'هذا العام';

  @override
  String get totalSpend => 'الإنفاق';

  @override
  String get tokensIn => 'الرموز المميزة الواردة';

  @override
  String get tokensOut => 'الرموز المميزة الصادرة';

  @override
  String get runsLabel => 'عمليات التشغيل';

  @override
  String get spendByDay => 'الإنفاق حسب اليوم';

  @override
  String get byBot => 'حسب البوت';

  @override
  String get byModel => 'حسب النموذج';

  @override
  String get everythingMetered => 'كل ما يُحتسب';

  @override
  String get bySource => 'حسب المصدر';

  @override
  String get byPerson => 'حسب الشخص';

  @override
  String get usageAllBots => 'كل البوتات';

  @override
  String get usageAllModels => 'كل النماذج';

  @override
  String get usageAllSources => 'كل المصادر';

  @override
  String get usageEveryone => 'الجميع';

  @override
  String get usageJustMe => 'أنا فقط';

  @override
  String get usageClearFilters => 'مسح';

  @override
  String get usageFilterBot => 'التصفية حسب البوت';

  @override
  String get usageFilterModel => 'التصفية حسب النموذج';

  @override
  String get usageFilterSource => 'التصفية حسب المصدر';

  @override
  String get usageFilterPerson => 'التصفية حسب الشخص';

  @override
  String get usageSourceChat => 'الدردشات';

  @override
  String get usageSourceChatApp => 'تطبيقات الدردشة';

  @override
  String get usageSourceRoutine => 'الإجراءات الروتينية';

  @override
  String get usageSourceApi => 'API ووكلاء آخرون';

  @override
  String get usageSourceOther => 'أخرى';

  @override
  String get usageNoPerson => 'تلقائي';

  @override
  String get usageUnnamedPerson => 'عضو بلا اسم';

  @override
  String usageRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n عملية تشغيل',
      many: '$n عملية تشغيل',
      few: '$n عمليات تشغيل',
      two: 'عمليتا تشغيل',
      one: 'عملية تشغيل واحدة',
      zero: 'لا توجد عمليات تشغيل',
    );
    return '$_temp0';
  }

  @override
  String get exportCsv => 'تصدير CSV';

  @override
  String get exportJson => 'تصدير JSON';

  @override
  String get askBotAboutUsage => 'سؤال بوت عن هذا';

  @override
  String get noUsageYet => 'لا يوجد استخدام في هذه الفترة بعد.';

  @override
  String get otherModel => 'أجهزة الكمبيوتر وغيرها';

  @override
  String get deletedBot => 'غير مرتبط ببوت';

  @override
  String get usageHelp =>
      'التكاليف تقديرية بناءً على عدد الرموز المميزة والأسعار المنشورة. فاتورة مزود النموذج هي المرجع النهائي.';

  @override
  String usageAskPrompt(String period, String summary) {
    return 'هذا استخدامي في Casama خلال $period. ساعدني في فهم أين يذهب المال وكيف يمكنني إنفاق أقل. يمكنك أيضًا التحقق من الأرقام الحالية باستخدام أداة الاستخدام لديك.\n\n$summary';
  }

  @override
  String get kindTokensIn => 'مدخلات النموذج';

  @override
  String get kindTokensOut => 'مخرجات النموذج';

  @override
  String get kindComputer => 'وقت الكمبيوتر السحابي';

  @override
  String get kindModels => 'نماذج الذكاء الاصطناعي';

  @override
  String get creditsThisMonth => 'رصيد هذا الشهر';

  @override
  String creditsUsedPercent(int percent) {
    return 'تم استخدام $percent%';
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
      other: 'يكفي لنحو $nString عملية تشغيل أخرى بتكلفتك المعتادة',
      many: 'يكفي لنحو $nString عملية تشغيل أخرى بتكلفتك المعتادة',
      few: 'يكفي لنحو $nString عمليات تشغيل أخرى بتكلفتك المعتادة',
      two: 'يكفي لنحو عمليتي تشغيل أخريين بتكلفتك المعتادة',
      one: 'يكفي لنحو عملية تشغيل أخرى بتكلفتك المعتادة',
      zero: 'يكفي لأقل من عملية تشغيل أخرى بتكلفتك المعتادة',
    );
    return '$_temp0';
  }

  @override
  String get creditsOut => 'نفد رصيدك. أضف المزيد لتواصل بوتاتك العمل.';

  @override
  String creditsExplainerPlan(String price, String amount) {
    return 'وحدة رصيد واحدة = $price. تضيف خطتك $amount كل شهر، ويبقى الرصيد غير المستخدم صالحًا لشهر إضافي واحد.';
  }

  @override
  String creditsExplainerPacks(String price) {
    return 'وحدة رصيد واحدة = $price. حزم الرصيد المشتراة من App Store أو Google Play لا تنتهي صلاحيتها أبدًا، أما حزم الرصيد المشتراة عبر الويب فتبقى صالحة 12 شهرًا.';
  }

  @override
  String get creditsDailyLabel => 'حد اليوم';

  @override
  String creditsDailyOf(String used, String cap) {
    return '$used من $cap';
  }

  @override
  String get creditsDailyExplainer =>
      'ما يمكن لخطتك إنفاقه كل يوم على نماذج Casama والصوت والتطبيقات، مهما كان الرصيد المتبقي.';

  @override
  String get creditsDailyReached =>
      'تم بلوغ حد اليوم، لذا توقفت بوتاتك مؤقتًا. الترقية تمنحك حدًا يوميًا أعلى.';

  @override
  String creditsDailyResetsHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'يُعاد التعيين بعد $n ساعة تقريبًا.',
      many: 'يُعاد التعيين بعد $n ساعة تقريبًا.',
      few: 'يُعاد التعيين بعد $n ساعات تقريبًا.',
      two: 'يُعاد التعيين بعد ساعتين تقريبًا.',
      one: 'يُعاد التعيين بعد ساعة تقريبًا.',
      zero: 'يُعاد التعيين قريبًا.',
    );
    return '$_temp0';
  }

  @override
  String get creditsDailyResetsSoon => 'يُعاد التعيين بعد أقل من ساعة.';

  @override
  String get creditsHoursLabel => 'ساعات الكمبيوتر';

  @override
  String creditsHoursOf(String used, String limit) {
    return '$used من $limit س';
  }

  @override
  String creditsHoursExplainer(String date) {
    return 'الوقت الذي تعمل فيه أجهزة الكمبيوتر الخاصة ببوتاتك هذا الشهر. عند نفادها، تستمر الدردشة في العمل، ويتوقف الكمبيوتر فقط. يُعاد التعيين في $date.';
  }

  @override
  String creditsHoursReached(String date) {
    return 'نفدت ساعات الكمبيوتر لهذا الشهر، لذا لا يمكن تشغيل الكمبيوتر. لا تزال الدردشة تعمل. يُعاد التعيين في $date. الترقية تمنحك ساعات أكثر.';
  }

  @override
  String get kindStream => 'العرض المباشر';

  @override
  String get kindTts => 'القراءة بصوت عالٍ';

  @override
  String get computerMissingTitle => 'لم يُعثر على الكمبيوتر';

  @override
  String get computerMissingHelp =>
      'ربما أُزيل، أو أن القائمة قديمة. حدّث للتحقق مرة أخرى.';

  @override
  String get computerMissingBotHelp =>
      'ربما أُزيل كمبيوتر هذا البوت، أو أن القائمة قديمة. حدّث القائمة، أو اختر كمبيوترًا آخر لهذا البوت.';

  @override
  String get computerChoose => 'اختيار كمبيوتر';

  @override
  String get personaWork => 'العمل';

  @override
  String get personaResearch => 'البحث';

  @override
  String get personaBuild => 'البناء';

  @override
  String get personaCreate => 'الإبداع';

  @override
  String get personaLife => 'الحياة';

  @override
  String get personaOther => 'أخرى';

  @override
  String get blankBotHelp => 'ابدأ من الصفر واكتب تعليماتك الخاصة.';

  @override
  String get browse => 'تصفح';

  @override
  String get browseAllPersonas => 'تصفح الكل';

  @override
  String get botIdentity => 'الاسم والأيقونة';

  @override
  String get serviceKeys => 'مفاتيح الخدمات';

  @override
  String get noServiceKeys => 'لا توجد مفاتيح خدمات بعد.';

  @override
  String get serviceKeysHelp => 'مفاتيحك الخاصة للبحث أو الخرائط أو البيانات';

  @override
  String get serviceKeysIntro =>
      'يشغّل Casama النماذج والصوت والصور من أجلك. لا تضف مفتاحًا هنا إلا لاستخدام خدمة البحث أو الخرائط أو البيانات الخاصة بك. تُحفظ المفاتيح مشفرة ولن تظهر مرة أخرى.';

  @override
  String get choosePersona => 'اختيار شخصية';

  @override
  String get choosePersonaHelp =>
      'تأتي كل شخصية مع تعليمات ونمط، وأحيانًا مهارات وإجراءات روتينية. يمكنك تغيير أي شيء لاحقًا.';

  @override
  String get searchPersonas => 'البحث في الشخصيات';

  @override
  String get noPersonasFound => 'لا توجد شخصية مطابقة';

  @override
  String get previewPersona => 'معاينة';

  @override
  String get personaInstructions => 'التعليمات';

  @override
  String get personaTryAsking => 'جرّب أن تسأل';

  @override
  String usePersona(String name) {
    return 'استخدام $name';
  }

  @override
  String get loadPersona => 'تحميل شخصية';

  @override
  String get replaceInstructionsTitle => 'استبدال التعليمات؟';

  @override
  String replaceInstructionsBody(String name) {
    return 'ستحل تعليمات $name محل تعليمات البوت الحالية. تبقى المهارات والإجراءات الروتينية كما هي.';
  }

  @override
  String get replace => 'استبدال';

  @override
  String get appsTitle => 'التطبيقات';

  @override
  String get appsSubtitle => 'امنح بوتاتك الأدوات التي يستخدمها فريقك بالفعل.';

  @override
  String get connectedTab => 'المرتبطة';

  @override
  String get browseTab => 'تصفح';

  @override
  String get searchApps => 'البحث في التطبيقات';

  @override
  String get popularApps => 'الشائعة';

  @override
  String get allApps => 'كل التطبيقات';

  @override
  String get appCatDeveloper => 'المطورون';

  @override
  String get appCatProductivity => 'الإنتاجية';

  @override
  String get appCatGoogle => 'Google';

  @override
  String get appCatPayments => 'المدفوعات';

  @override
  String get appCatDesign => 'التصميم';

  @override
  String get appCatSales => 'المبيعات والدعم';

  @override
  String get appCatData => 'البيانات والبحث';

  @override
  String get appCatAutomation => 'الأتمتة';

  @override
  String get authOneClick => 'نقرة واحدة';

  @override
  String get authApiKey => 'مفتاح API';

  @override
  String get authNone => 'دون تسجيل دخول';

  @override
  String get authAdminSetup => 'يحتاج إلى إعداد';

  @override
  String get connectedBadge => 'مرتبط';

  @override
  String get whatBotsCanDo => 'ما يمكن لبوتاتك فعله';

  @override
  String continueWith(String app) {
    return 'المتابعة باستخدام $app';
  }

  @override
  String get signInTab => 'تسجيل الدخول';

  @override
  String get connectNoSignIn => 'يعمل هذا التطبيق دون تسجيل الدخول.';

  @override
  String finishSignIn(String app) {
    return 'إكمال تسجيل الدخول إلى $app';
  }

  @override
  String finishSignInHelp(String app) {
    return 'فُتح $app في متصفحك. وافق على الوصول هناك وسيتحدث هذا تلقائيًا.';
  }

  @override
  String get reopenSignIn => 'فتح صفحة تسجيل الدخول مرة أخرى';

  @override
  String appConnected(String app) {
    return 'تم ربط $app';
  }

  @override
  String appAlreadyConnected(String app) {
    return 'التطبيق $app مرتبط بالفعل في مساحة العمل هذه. استخدم هذا الربط، أو أضف حسابًا آخر.';
  }

  @override
  String get useConnection => 'استخدامه';

  @override
  String get addAnotherAccount => 'إضافة حساب آخر';

  @override
  String appToolsReady(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString أداة جاهزة لبوتاتك.',
      many: '$countString أداة جاهزة لبوتاتك.',
      few: '$countString أدوات جاهزة لبوتاتك.',
      two: 'أداتان جاهزتان لبوتاتك.',
      one: 'أداة واحدة جاهزة لبوتاتك.',
      zero: 'جاهز للاستخدام.',
    );
    return '$_temp0';
  }

  @override
  String get whichBots => 'ما البوتات التي يمكنها استخدامه؟';

  @override
  String get whichBotsHelp => 'تستأذنك البوتات دائمًا قبل أي شيء فيه مخاطرة.';

  @override
  String get doneLabel => 'تم';

  @override
  String openApp(String app) {
    return 'فتح $app';
  }

  @override
  String get pasteLabel => 'لصق';

  @override
  String get connectingLabel => 'جارٍ الاتصال…';

  @override
  String get connectFailedTitle => 'تعذر الاتصال';

  @override
  String adminSetupNeeded(String app) {
    return 'One-click sign-in for $app needs a one-time setup by whoever runs this Casama server.';
  }

  @override
  String connectThroughHub(String app) {
    return 'أو اربط $app عبر إحدى هذه الخدمات. سجل الدخول مرة واحدة، ثم اطلب من البوت استخدام $app.';
  }

  @override
  String adminSetupRedirect(String uri) {
    return 'Register this redirect address with the app: $uri';
  }

  @override
  String get privacyNote =>
      'يُحفظ تسجيل الدخول مشفرًا ولا يظهر مرة أخرى. يمكنك قطع الاتصال في أي وقت.';

  @override
  String get composioHelp => 'مئات التطبيقات، ويُدار تسجيل الدخول نيابة عنك.';

  @override
  String get pipedreamHelp => 'آلاف التطبيقات عبر Pipedream Connect.';

  @override
  String get customServer => 'خادم مخصص';

  @override
  String get customServerHelp => 'أي خادم MCP أو مواصفات OpenAPI. للمطورين.';

  @override
  String usedByBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يستخدمه $countString بوت',
      many: 'يستخدمه $countString بوتًا',
      few: 'يستخدمه $countString بوتات',
      two: 'يستخدمه بوتان',
      one: 'يستخدمه بوت واحد',
      zero: 'لم يُمنح لأي بوت بعد',
    );
    return '$_temp0';
  }

  @override
  String get statusReady => 'جاهز';

  @override
  String get statusNeedsAttention => 'يحتاج إلى انتباه';

  @override
  String get statusChecking => 'جارٍ التحقق';

  @override
  String get toolsHelp =>
      'تعمل أدوات القراءة فقط من تلقاء نفسها. أما الأدوات التي تُجري تغييرات فتستأذن أولًا إذا قرأ البوت شيئًا غير موثوق، والأدوات التي تحمل علامة «تستأذن دائمًا» تنتظرك في كل مرة.';

  @override
  String get botsWithAccess => 'البوتات التي لديها وصول';

  @override
  String get reconnect => 'إعادة الاتصال';

  @override
  String get disconnect => 'قطع الاتصال';

  @override
  String disconnectTitle(String app) {
    return 'قطع الاتصال مع $app؟';
  }

  @override
  String get disconnectBody =>
      'تفقد البوتات أدواته فورًا، ويُحذف تسجيل الدخول المحفوظ.';

  @override
  String get testConnection => 'اختبار الاتصال';

  @override
  String get signedInOAuth => 'تم تسجيل الدخول بحسابك';

  @override
  String get signedInKey => 'متصل بمفتاح API';

  @override
  String get signedInNone => 'لا يلزم تسجيل الدخول';

  @override
  String get noConnectionsTitle => 'ربط أول تطبيق';

  @override
  String get noConnections =>
      'Stripe وLinear وNotion وGmail وغيرها. معظمها بنقرة واحدة.';

  @override
  String get browseApps => 'تصفح التطبيقات';

  @override
  String providerSetupTitle(String provider) {
    return 'ربط $provider';
  }

  @override
  String providerSetupHelp(String provider) {
    return 'يسجل $provider الدخول إلى التطبيقات نيابة عنك، فلا تتعامل مع مفاتيحها أبدًا.';
  }

  @override
  String get getFreeKey => 'الحصول على مفتاح مجاني';

  @override
  String connectedThroughHub(String provider) {
    return 'عبر $provider';
  }

  @override
  String providerAppsTitle(String provider) {
    return 'التطبيقات عبر $provider';
  }

  @override
  String get addAnApp => 'إضافة تطبيق';

  @override
  String searchProviderApps(String provider) {
    return 'البحث في تطبيقات $provider';
  }

  @override
  String get accountConnected => 'تم تسجيل الدخول';

  @override
  String get accountPending => 'بانتظار تسجيل الدخول';

  @override
  String get accountError => 'مشكلة في تسجيل الدخول';

  @override
  String get providerReconnectHint =>
      'سجل الدخول عبر Casama مباشرة لتكلفة أقل لاستدعاءات التطبيقات';

  @override
  String get noProviderAccounts =>
      'لا توجد تطبيقات بعد. أضف تطبيقًا وسجل الدخول إليه.';

  @override
  String get projectId => 'معرف المشروع';

  @override
  String get toolRiskLow => 'قراءة فقط';

  @override
  String get toolRiskMedium => 'تُجري تغييرات';

  @override
  String get toolRiskHigh => 'تستأذن دائمًا';

  @override
  String get askWhichBot => 'أي بوت يجب أن يطلع على هذا؟';

  @override
  String get computerWake => 'إيقاظ';

  @override
  String get computerAsleepTitle => 'الكمبيوتر في وضع السكون';

  @override
  String get computerAsleepFilesHelp => 'أيقظه لعرض ملفاته ورفعها.';

  @override
  String get computerFilesTimedOut =>
      'استغرق تحميل الملفات وقتًا طويلًا. تحقق من أن الكمبيوتر يعمل، ثم أعد المحاولة.';

  @override
  String get computerGoingToSleep => 'ينتقل إلى السكون';

  @override
  String get liveViewWakesHelp =>
      'هذا الكمبيوتر في وضع السكون. فتح العرض المباشر يوقظه، ثم يعود إلى السكون بعد فترة من عدم الاستخدام.';

  @override
  String get wakeAndWatch => 'الإيقاظ والمشاهدة المباشرة';

  @override
  String get chatGptPlan => 'خطة ChatGPT';

  @override
  String get continueWithChatGpt => 'المتابعة باستخدام ChatGPT';

  @override
  String get chatGptConnectHelp =>
      'شغل بوتاتك على خطة ChatGPT بدلًا من مفتاح API. تُحتسب استدعاءات النموذج ضمن حدود خطتك، ولا يمكن لأحد غيرك استخدامها.';

  @override
  String get chatGptDesktopOnly =>
      'لربط خطة ChatGPT، افتح تطبيق سطح المكتب، أو شغل «casama credential chatgpt» في واجهة الأوامر CLI.';

  @override
  String get chatGptWaiting => 'أكمل تسجيل الدخول إلى ChatGPT في المتصفح…';

  @override
  String chatGptConnected(String account) {
    return 'تم ربط خطة ChatGPT ($account).';
  }

  @override
  String get chatGptPlanUsageOff =>
      'سجلت الدخول، لكن لم يُسمح باستخدام الخطة. أعد الاتصال واسمح بذلك، أو أضف مفتاح API.';

  @override
  String get orAddApiKey => 'أو أضف مفتاح API';

  @override
  String get planOnlyYou => 'أنت فقط من يمكنه استخدامها';

  @override
  String get planOtherMember => 'خطة عضو آخر';

  @override
  String get planConnected => 'متصل';

  @override
  String get planUsageOff => 'استخدام الخطة متوقف';

  @override
  String get planNeedsReconnect => 'تسجيل الدخول مجددًا';

  @override
  String get useNextModelAtLimit =>
      'استخدام النموذج التالي للبوت عند بلوغ حد خطتي';

  @override
  String get useNextModelAtLimitHelp =>
      'عند الإيقاف: يتوقف التشغيل عند بلوغ حد ChatGPT. عند التشغيل: يستمر على النموذج التالي للبوت، وقد يكلف ذلك مالًا.';

  @override
  String get manageUsage => 'إدارة الاستخدام';

  @override
  String get removeKey => 'إزالة';

  @override
  String removeKeyConfirm(String label) {
    return 'إزالة $label؟ تتوقف البوتات التي تستخدمه عن العمل حتى تمنحها مفتاحًا آخر.';
  }

  @override
  String get removeKeyChatGptNote => 'يُلغى أيضًا تسجيل دخولك إلى ChatGPT.';

  @override
  String modelFallbackNotice(String message) {
    return 'تم التبديل إلى النموذج التالي: $message';
  }

  @override
  String get twoStepSignIn => 'تسجيل الدخول بخطوتين';

  @override
  String get twoStepHelp => 'طلب رمز من تطبيق مصادقة عند كل تسجيل دخول.';

  @override
  String get signInWithPasskey => 'تسجيل الدخول بمفتاح مرور';

  @override
  String get account => 'الحساب';

  @override
  String get accountRow =>
      'البريد الإلكتروني وكلمة المرور وتسجيل الخروج من كل مكان';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get newPasswordAgain => 'تأكيد كلمة المرور الجديدة';

  @override
  String get passwordsDontMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get newPasswordTitle => 'اختيار كلمة مرور جديدة';

  @override
  String get newPasswordBody =>
      'تم تسجيل دخولك. اختر كلمة مرور جديدة لتسجيل الدخول ببريدك الإلكتروني.';

  @override
  String get savePassword => 'حفظ كلمة المرور';

  @override
  String get passwordSaved => 'تم حفظ كلمة المرور.';

  @override
  String get passwordTitle => 'كلمة المرور';

  @override
  String get passwordRow =>
      'تعيين كلمة المرور أو تغييرها لتسجيل الدخول ببريدك الإلكتروني';

  @override
  String get passwordHelp =>
      'استخدم 6 أحرف على الأقل. يمكنك أيضًا تسجيل الدخول باستخدام Google أو Apple أو مفتاح مرور أو رابط عبر البريد الإلكتروني.';

  @override
  String passwordCodeSent(String email) {
    return 'لحماية حسابك، أدخل الرمز الذي أرسلناه للتو إلى $email.';
  }

  @override
  String get changeEmailTitle => 'تغيير البريد الإلكتروني';

  @override
  String get changeEmailHelp =>
      'سنرسل رابط تأكيد إلى عنوانك الحالي وإلى العنوان الجديد. يتم التغيير بعد تأكيد الاثنين.';

  @override
  String get newEmail => 'البريد الإلكتروني الجديد';

  @override
  String get changeEmailSend => 'إرسال التأكيد';

  @override
  String get changeEmailRow => 'تغيير البريد الإلكتروني الذي تسجل الدخول به';

  @override
  String changeEmailSent(String email) {
    return 'تحقق من صندوقي الوارد. يصبح $email بريدك الإلكتروني بعد تأكيد الرابطين.';
  }

  @override
  String changeEmailPending(String email) {
    return 'بانتظار التأكيد: $email';
  }

  @override
  String get signOutEverywhere => 'تسجيل الخروج من كل مكان';

  @override
  String get signOutEverywhereHelp =>
      'كل هاتف وكمبيوتر ومتصفح، بما فيها هذا الجهاز';

  @override
  String get signOutEverywhereConfirm =>
      'تسجيل الخروج على كل الأجهزة، بما فيها هذا الجهاز؟ استخدم هذا الخيار إذا فقدت جهازًا أو تظن أن شخصًا آخر سجل الدخول.';

  @override
  String get passkeySuggestTitle => 'تسجيل دخول أسرع في المرة القادمة؟';

  @override
  String get passkeySuggestBody =>
      'أضف مفتاح مرور وسجل الدخول باستخدام Face ID أو بصمة الإصبع أو قفل الشاشة. لا حاجة إلى كلمة مرور أو بريد إلكتروني.';

  @override
  String get passkeys => 'مفاتيح المرور';

  @override
  String get passkeysRow =>
      'تسجيل الدخول باستخدام Face ID أو بصمة الإصبع أو قفل الشاشة';

  @override
  String get passkeysHelp =>
      'يتيح لك مفتاح المرور تسجيل الدخول باستخدام Face ID أو بصمة الإصبع أو قفل الشاشة، دون كلمة مرور أو بريد إلكتروني. يحتفظ كل هاتف أو كمبيوتر أو مدير كلمات المرور بمفتاحه الخاص.';

  @override
  String get passkeyAdd => 'إضافة مفتاح مرور';

  @override
  String get passkeyAddAnother => 'إضافة مفتاح مرور آخر';

  @override
  String get passkeyAdded =>
      'تمت إضافة مفتاح المرور. استخدمه لتسجيل الدخول في المرة القادمة.';

  @override
  String get passkeyRename => 'إعادة التسمية';

  @override
  String get passkeyRenameTitle => 'إعادة تسمية مفتاح المرور';

  @override
  String get passkeyNameLabel => 'الاسم';

  @override
  String get passkeyRemove => 'إزالة';

  @override
  String passkeyRemoveConfirm(String name) {
    return 'إزالة «$name»؟ لن تتمكن من تسجيل الدخول به بعد الآن.';
  }

  @override
  String passkeyAddedWhen(String when) {
    return 'تاريخ الإضافة: $when';
  }

  @override
  String passkeyLastUsed(String when) {
    return 'آخر استخدام: $when';
  }

  @override
  String get twoStepSetUp => 'إعداد تطبيق مصادقة';

  @override
  String get twoStepAddAnother => 'إضافة تطبيق مصادقة آخر';

  @override
  String get twoStepScan =>
      'امسح هذا الرمز بتطبيق مصادقة (مثل 1Password أو Google Authenticator أو Authy)، أو اكتب مفتاح الإعداد، ثم أدخل الرمز المكون من 6 أرقام الذي يظهر فيه.';

  @override
  String get twoStepKey => 'مفتاح الإعداد';

  @override
  String get twoStepCode => 'رمز من 6 أرقام';

  @override
  String get twoStepVerify => 'تحقق';

  @override
  String get twoStepNowOn => 'تم تفعيل تسجيل الدخول بخطوتين.';

  @override
  String get twoStepAuthenticators => 'تطبيقات المصادقة';

  @override
  String get twoStepRename => 'إعادة التسمية';

  @override
  String get twoStepRenameTitle => 'إعادة تسمية تطبيق المصادقة';

  @override
  String get twoStepNameLabel => 'الاسم';

  @override
  String get twoStepNameHint => 'مثال: هاتف العمل';

  @override
  String get twoStepRemove => 'إزالة';

  @override
  String get twoStepRemoveConfirm =>
      'إزالة تطبيق المصادقة هذا؟ إذا كان الوحيد لديك، فستسجل الدخول بكلمة المرور فقط.';

  @override
  String get twoStepPromptTitle => 'إدخال الرمز';

  @override
  String get twoStepPromptBody =>
      'افتح تطبيق المصادقة وأدخل الرمز المكون من 6 أرقام لإكمال تسجيل الدخول.';

  @override
  String get twoStepPromptAccount => 'تسجيل الدخول باسم';

  @override
  String get casamaCloudName => 'Casama Cloud';

  @override
  String get newPasswordFor => 'كلمة مرور جديدة للحساب';

  @override
  String get connectAiAppAccount => 'يحصل على وصول إلى';

  @override
  String joinAsAccount(String email, String server) {
    return 'ستنضم باسم $email على $server.';
  }

  @override
  String get requireTwoStep =>
      'طلب تسجيل الدخول بخطوتين من المالكين والمسؤولين';

  @override
  String get requireTwoStepHelp =>
      'يجب على المالكين والمسؤولين استخدامه. فعله لحسابك أولًا.';

  @override
  String get twoStepNeededForAdmin =>
      'تتطلب مساحة العمل هذه تسجيل الدخول بخطوتين من المالكين والمسؤولين. أعده، أو سجل الدخول مجددًا برمزك، لاستخدام إعدادات المسؤول.';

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
  String get suspendWorkspace => 'تعليق';

  @override
  String get unsuspendWorkspace => 'رفع التعليق';

  @override
  String get suspendReason => 'السبب';

  @override
  String get suspendWorkspaceHelp =>
      'تتوقف أجهزة الكمبيوتر الخاصة بها وتتوقف بوتاتها عن العمل. لا يُحذف شيء، ويمكنك رفع التعليق في أي وقت.';

  @override
  String workspaceSuspended(String reason) {
    return 'معلقة: $reason';
  }

  @override
  String get workspaceSuspendedBanner =>
      'مساحة العمل هذه معلقة، لذا لا يمكن للبوتات العمل ولا يمكن تشغيل أجهزة الكمبيوتر. تواصل مع من يدير هذا الخادم.';

  @override
  String get workspaceSuspendedBannerCloud =>
      'مساحة العمل هذه معلقة لمخالفتها شروط استخدام Casama. لا يمكن للبوتات العمل ولا يمكن تشغيل أجهزة الكمبيوتر، لكن لا يُحذف أي شيء.';

  @override
  String get suspendNotifyOwners =>
      'مراسلة مالكي مساحة العمل بالبريد الإلكتروني';

  @override
  String get suspendNotifyOwnersHelp =>
      'يُبلغون بتعليقها وبطريقة التواصل مع الدعم. يبقى السبب داخليًا.';

  @override
  String get abuseKind_mining_pool => 'تم حظر تعدين العملات المشفرة';

  @override
  String get abuseKind_blocked_port => 'تم حظر منفذ البريد';

  @override
  String get abuseKind_egress_flood => 'فيض في حركة البيانات';

  @override
  String get abuseKind_signup_blocked => 'تم رفض إنشاء الحساب';

  @override
  String get abuseKind_email_link_blocked => 'تم رفض بريد تسجيل الدخول';

  @override
  String get abuseKind_suspended => 'تم تعليق مساحة العمل';

  @override
  String get abuseKind_unsuspended => 'تم رفع التعليق';

  @override
  String get kindLocalMcp => 'على كمبيوتر';

  @override
  String get capMcp => 'أدوات محلية (MCP)';

  @override
  String get localMcpServers => 'الأدوات المحلية (MCP)';

  @override
  String get localMcpHelp =>
      'خوادم MCP على هذا الكمبيوتر أو على شبكتك يمكن لبوتاتك استخدامها، مثل T3 Code أو Claude Code أو Codex أو تطبيقات التصميم. تبقى رموزها المميزة وتسجيلات دخولها على هذا الكمبيوتر.';

  @override
  String get localMcpAdd => 'إضافة خادم MCP محلي';

  @override
  String get localMcpEmpty => 'لا توجد خوادم MCP محلية بعد.';

  @override
  String get localMcpName => 'الاسم';

  @override
  String get localMcpStdio => 'أمر';

  @override
  String get localMcpLoopback => 'عنوان';

  @override
  String get localMcpCommand => 'الأمر';

  @override
  String get localMcpCommandHint => 'npx -y @example/mcp-server';

  @override
  String get localMcpUrl => 'العنوان';

  @override
  String get localMcpFolder => 'مجلد العمل (اختياري)';

  @override
  String get localMcpEnv =>
      'متغيرات البيئة (KEY=value واحد في كل سطر، تُحفظ على هذا الكمبيوتر)';

  @override
  String get localMcpNeedsCapability =>
      'فعل «أدوات محلية (MCP)» أعلاه لتتمكن البوتات من استخدامها.';

  @override
  String get localMcpBadUrl =>
      'استخدم عنوان http:// على هذا الكمبيوتر أو على شبكتك، مثل http://127.0.0.1:3845/mcp، أو عنوان https://.';

  @override
  String get localMcpBadFolder => 'اختر مجلدًا داخل أحد المجلدات المشتركة.';

  @override
  String get codingAgents => 'وكلاء البرمجة';

  @override
  String get codingAgentsHelp =>
      'يمكن للبوتات تسليم مهام البرمجة إلى هؤلاء الوكلاء على هذا الكمبيوتر. يستخدمون تسجيلات دخولك ويعملون في المجلدات التي تشاركها.';

  @override
  String codingAgentsFound(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم العثور على $nString وكيل برمجة',
      many: 'تم العثور على $nString وكيل برمجة',
      few: 'تم العثور على $nString وكلاء برمجة',
      two: 'تم العثور على وكيلي برمجة',
      one: 'تم العثور على وكيل برمجة واحد',
      zero: 'لم يُعثر على وكلاء برمجة',
    );
    return '$_temp0';
  }

  @override
  String get localMcpNotSaved =>
      'هذا الخادم غير محفوظ في مساحة العمل بعد. أزله ثم أضفه مجددًا.';

  @override
  String get localMcpSignInKind => 'تسجيل الدخول';

  @override
  String get localMcpAuthNone => 'لا شيء';

  @override
  String get localMcpAuthToken => 'رمز مميز';

  @override
  String get localMcpAuthHeader => 'ترويسة';

  @override
  String get localMcpAuthOAuth => 'المتصفح';

  @override
  String get localMcpToken => 'الرمز المميز (يُحفظ على هذا الكمبيوتر)';

  @override
  String get localMcpHeaderName => 'اسم الترويسة';

  @override
  String get localMcpHeaderValue => 'قيمة الترويسة (تُحفظ على هذا الكمبيوتر)';

  @override
  String get localMcpOAuthHelp =>
      'يفتح Casama المتصفح لتسجل الدخول إلى هذا الخادم. يبقى تسجيل الدخول على هذا الكمبيوتر.';

  @override
  String get localMcpNetworkWarning =>
      'هذا الخادم ليس على هذا الكمبيوتر. يمكن للبوتات التي تستخدم هذا الكمبيوتر الوصول إليه.';

  @override
  String get localMcpSignIn => 'تسجيل الدخول';

  @override
  String get localMcpNeedsSignIn => 'يلزم تسجيل الدخول';

  @override
  String get localMcpEdit => 'تعديل خادم MCP المحلي';

  @override
  String get localMcpImport => 'إضافة من تطبيقات أخرى';

  @override
  String get localMcpImportHelp =>
      'خوادم MCP المعدة مسبقًا في T3 Code أو Claude Code أو Claude Desktop أو Cursor أو VS Code أو Codex أو Windsurf على هذا الكمبيوتر.';

  @override
  String get localMcpImportNone =>
      'لم يُعثر على خوادم MCP في تطبيقات أخرى على هذا الكمبيوتر.';

  @override
  String get localMcpImportAdded => 'تمت إضافته مسبقًا';

  @override
  String get localMcpImportRemote =>
      'موجود على الإنترنت، لذا يُضاف عادةً ضمن «الحسابات المرتبطة». أضفه هنا فقط إذا كان هذا الكمبيوتر وحده يستطيع الوصول إليه.';

  @override
  String get mcpQuestionDecline => 'رفض';

  @override
  String get mcpQuestionSend => 'إرسال';

  @override
  String get cardMcpQuestion => 'سؤال';

  @override
  String get cardMcpSignIn => 'تسجيل الدخول';

  @override
  String get mcpSignInHereHelp =>
      'سجل الدخول لتتمكن بوتاتك من استخدامه مجددًا.';

  @override
  String localMcpSignedIn(String name) {
    return 'تم تسجيل الدخول إلى $name';
  }

  @override
  String localMcpImportFrom(String source) {
    return 'من $source';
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
      other: 'إضافة $nString خادم',
      many: 'إضافة $nString خادمًا',
      few: 'إضافة $nString خوادم',
      two: 'إضافة خادمين',
      one: 'إضافة خادم واحد',
      zero: 'إضافة',
    );
    return '$_temp0';
  }

  @override
  String localMcpMissingValue(String name) {
    return '$name (يُحفظ على هذا الكمبيوتر)';
  }

  @override
  String mcpSignInTitle(String name) {
    return 'يحتاج $name إلى تسجيل دخولك';
  }

  @override
  String mcpSignInElsewhereHelp(String device) {
    return 'افتح Casama على $device وسجل الدخول هناك.';
  }

  @override
  String get mcpSignInElsewhereUnknownHelp =>
      'افتح Casama على الكمبيوتر الذي تعمل عليه هذه الأداة وسجل الدخول هناك.';

  @override
  String mcpQuestionTitle(String connection) {
    return 'سؤال من $connection';
  }

  @override
  String mcpQuestionAnswered(String connection) {
    return 'تمت الإجابة على $connection';
  }

  @override
  String mcpQuestionDeclined(String connection) {
    return 'تم رفض سؤال $connection';
  }

  @override
  String mcpQuestionClosed(String connection) {
    return 'تم إغلاق سؤال $connection';
  }

  @override
  String get codingAgentsNone =>
      'لم يُعثر على وكلاء برمجة. ثبت Claude Code أو Codex أو وكيل سطر الأوامر من Cursor لتسلمها مهام البرمجة.';

  @override
  String get codingAgentsNeedShell =>
      'يعمل وكلاء البرمجة كأوامر، لذا يلزم تفعيل «تشغيل الأوامر».';

  @override
  String get allowCommands => 'تفعيل';

  @override
  String get codingAgentAllow => 'سماح';

  @override
  String get codingAgentAllowed => 'مسموح';

  @override
  String get codingAgentsAllowHelp =>
      'الوكيل الذي بجانبه «سماح» لم يعمل على هذا الكمبيوتر بعد. اسمح له مرة واحدة لتتمكن البوتات من تسليمه المهام.';

  @override
  String get ownAgentsAdd => 'إضافة وكيلك الخاص';

  @override
  String get ownAgentYours => 'خاص بك';

  @override
  String get ownAgentNotFound => 'غير موجود على هذا الكمبيوتر';

  @override
  String get ownAgentsHelp =>
      'يعمل وكلاؤك الخاصون على هذا الكمبيوتر فقط، في المحادثات التي تعمل نيابة عنك. لا يمكن لأي شخص آخر في مساحة العمل رؤيتهم أو تغييرهم.';

  @override
  String get ownAgentFormTitle => 'إضافة وكيلك الخاص';

  @override
  String get ownAgentEditTitle => 'تعديل وكيلك';

  @override
  String get ownAgentName => 'الاسم';

  @override
  String get ownAgentBin => 'اسم الأمر';

  @override
  String get ownAgentCommand => 'الأمر';

  @override
  String ownAgentCommandHelp(String task, String folder, String result_file) {
    return 'ضع $task مكان المهمة، وسيضعها Casama بين علامتي اقتباس. يبدأ كل أمر فيه باسم الأمر. يمكنك أيضًا استخدام $folder، و$result_file عندما يكتب الوكيل إجابته في ملف.';
  }

  @override
  String get ownAgentResult => 'قراءة الإجابة';

  @override
  String get ownAgentResultTail => 'نهاية مخرجاته';

  @override
  String get ownAgentResultJson => 'سطر JSON يحتوي على حقل result';

  @override
  String get ownAgentResultStream => 'تدفق من أسطر JSON';

  @override
  String get ownAgentResultField => 'حقل JSON';

  @override
  String get ownAgentResultFile => 'مكتوبة في ملف';

  @override
  String get ownAgentResultFieldName => 'اسم الحقل';

  @override
  String get ownAgentTimeLimit => 'الحد الزمني (بالدقائق)';

  @override
  String get ownAgentTest => 'اختبار';

  @override
  String get ownAgentTestHelp =>
      'يطلب «اختبار» منه الرد بكلمة pong فقط على هذا الكمبيوتر، ويعرض ما طبعه.';

  @override
  String ownAgentTestPassed(String reply) {
    return 'كان رده: $reply';
  }

  @override
  String ownAgentTestFailed(int code) {
    return 'لم يُجب كما هو متوقع (رمز الخروج $code).';
  }

  @override
  String get ownAgentTestTimedOut => 'لم ينته في الوقت المحدد.';

  @override
  String ownAgentBadCommand(String task) {
    return 'املأ الاسم واسم الأمر وأمرًا يحتوي على $task.';
  }

  @override
  String get board => 'اللوحة';

  @override
  String get newTicket => 'تذكرة جديدة';

  @override
  String get newTicketSubtitle => 'مهمة لأحد بوتاتك، تُتابع على اللوحة.';

  @override
  String get allProjects => 'كل المشاريع';

  @override
  String get manageProjects => 'إدارة المشاريع';

  @override
  String get filterByProject => 'التصفية حسب المشروع';

  @override
  String get moveTo => 'نقل إلى';

  @override
  String get noMatchingTickets => 'لا توجد تذاكر مطابقة';

  @override
  String get noMatchingTicketsHelp => 'لا توجد تذاكر تطابق عوامل التصفية هذه.';

  @override
  String get clearFilters => 'مسح عوامل التصفية';

  @override
  String get ticketTitle => 'العنوان';

  @override
  String get ticketDetails => 'التفاصيل';

  @override
  String get taskInReview => 'قيد المراجعة';

  @override
  String get priority => 'الأولوية';

  @override
  String get priorityUrgent => 'عاجلة';

  @override
  String get priorityHigh => 'عالية';

  @override
  String get priorityMedium => 'متوسطة';

  @override
  String get priorityLow => 'منخفضة';

  @override
  String get priorityNone => 'بلا أولوية';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterMine => 'مهامي';

  @override
  String get filterBots => 'البوتات';

  @override
  String get assignee => 'مسندة إلى';

  @override
  String get unassigned => 'غير مسندة';

  @override
  String get assignToMe => 'أنا';

  @override
  String get reviewRequired => 'تحتاج إلى مراجعة';

  @override
  String get reviewRequiredHelp =>
      'ينهي البوت المهمة في «قيد المراجعة» بدلًا من «مكتملة».';

  @override
  String get comments => 'التعليقات';

  @override
  String get addComment => 'إضافة تعليق';

  @override
  String get sendComment => 'إرسال';

  @override
  String get openThread => 'فتح سلسلة البوت';

  @override
  String get deleteTicket => 'حذف التذكرة';

  @override
  String get ticketResult => 'النتيجة';

  @override
  String get noCommentsYet =>
      'لا توجد تعليقات بعد. اترك ملاحظة للبوت أو لفريقك.';

  @override
  String get noTickets => 'امنح بوتاتك شيئًا لتفعله';

  @override
  String get noTicketsHelp =>
      'سلم مهمة واحدة أو هدفًا كاملًا، وتابع تقدمها من هنا.';

  @override
  String get tasksStartTicket => 'إضافة تذكرة';

  @override
  String get tasksStartTicketHelp => 'مهمة واحدة. أسندها إلى بوت فيبدأ العمل.';

  @override
  String get tasksStartProject => 'بدء مشروع';

  @override
  String get tasksStartProjectHelp =>
      'هدف أكبر. يخطط له البوت في صورة تذاكر وينتظر موافقتك.';

  @override
  String get tasksExamples => 'أو ابدأ بأحد هذه الأمثلة';

  @override
  String get tasksExampleResearch => 'ابحث عن أكبر ثلاثة منافسين لي';

  @override
  String get tasksExampleDraft => 'اكتب مسودة لإعلان إطلاق';

  @override
  String get tasksExampleTidy => 'رتب ملفاتي';

  @override
  String get ticketStatus => 'الحالة';

  @override
  String get spaces => 'مساحات العمل';

  @override
  String get newWorkspace => 'مساحة عمل جديدة';

  @override
  String get newWorkspaceSubtitle =>
      'مكان مستقل لفريق، له بوتاته ومحادثاته وأشخاصه.';

  @override
  String get joinWorkspaceHelp => 'الصق رابط الدعوة الذي أرسله لك أحدهم.';

  @override
  String get inviteLinkField => 'رابط الدعوة';

  @override
  String get workspaceIcon => 'الأيقونة';

  @override
  String get workspaceColor => 'اللون';

  @override
  String get workspaceSettings => 'إعدادات مساحة العمل';

  @override
  String get workspaceSettingsHelp => 'الاسم والأيقونة واللون وروابط الدعوة';

  @override
  String get inviteLinks => 'روابط الدعوة';

  @override
  String get inviteLinksHelp =>
      'يمكن لأي شخص لديه رابط الانضمام بعد تسجيل الدخول، حتى تنتهي صلاحيته أو تنفد مرات استخدامه أو تلغيه.';

  @override
  String get createInviteLink => 'إنشاء رابط';

  @override
  String get linkExpires => 'ينتهي';

  @override
  String get linkNever => 'أبدًا';

  @override
  String linkDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'خلال $daysString يوم',
      many: 'خلال $daysString يومًا',
      few: 'خلال $daysString أيام',
      two: 'خلال يومين',
      one: 'خلال يوم واحد',
      zero: 'اليوم',
    );
    return '$_temp0';
  }

  @override
  String get linkMaxUses => 'مرات الاستخدام';

  @override
  String get linkUnlimited => 'غير محدود';

  @override
  String linkUses(String uses) {
    return 'مرات الاستخدام: $uses';
  }

  @override
  String get linkRevoked => 'ملغى';

  @override
  String get revokeLink => 'إبطال';

  @override
  String get linkCopied => 'تم نسخ رابط الدعوة.';

  @override
  String get inviteRole => 'الدور';

  @override
  String get shareLinkLabel => 'مشاركة';

  @override
  String get botFolder => 'المجلد';

  @override
  String get noFolder => 'بلا مجلد';

  @override
  String get newFolder => 'مجلد جديد…';

  @override
  String get folderName => 'اسم المجلد';

  @override
  String get archiveBot => 'أرشفة البوت';

  @override
  String archiveBotTitle(String name) {
    return 'أرشفة $name؟';
  }

  @override
  String get archiveBotBody =>
      'يختفي من الشريط الجانبي ويتوقف عن العمل. تُحفظ محادثاته وسجله، ويمكنك إعادته من «البوتات المؤرشفة».';

  @override
  String get archive => 'أرشفة';

  @override
  String get archivedBots => 'البوتات المؤرشفة';

  @override
  String get unarchive => 'إعادة';

  @override
  String botArchived(String name) {
    return 'تمت أرشفة $name.';
  }

  @override
  String get deleteBot => 'حذف البوت';

  @override
  String deleteBotTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String deleteBotBody(String name) {
    return 'تُحذف نهائيًا كل محادثة مع $name، مع رسائلها وصورها وملفاتها، ويتوقف $name عن العمل ويختفي من الشريط الجانبي. تبقى المحادثات الجماعية وسجلات الاستخدام. تنتقل إعداداته وذاكرته إلى «البوتات المؤرشفة».';
  }

  @override
  String botDeleted(String name) {
    return 'تم حذف $name.';
  }

  @override
  String get settingsHistory => 'سجل الإعدادات';

  @override
  String get settingsHistoryHelp => 'كل تغيير في إعدادات هذا البوت، ومن أجراه';

  @override
  String get noHistory => 'لا توجد تغييرات بعد.';

  @override
  String get restoreSettings => 'استعادة هذه الإعدادات';

  @override
  String restoreSettingsBody(String fields) {
    return 'إعادة $fields إلى ما كانت عليه قبل هذا التغيير؟ تبقى الإعدادات الحالية في السجل.';
  }

  @override
  String changedByBot(String name) {
    return 'غيره $name';
  }

  @override
  String get changedByPerson => 'غيره شخص';

  @override
  String get changedBySystem => 'غيره Casama';

  @override
  String get fieldName => 'الاسم';

  @override
  String get fieldInstructions => 'التعليمات';

  @override
  String get fieldModel => 'النموذج';

  @override
  String get fieldAutonomy => 'الاستقلالية';

  @override
  String get fieldBudget => 'الميزانية';

  @override
  String get fieldComputer => 'الكمبيوتر';

  @override
  String get fieldArchived => 'الأرشفة';

  @override
  String secretRequestTitle(String bot, String service) {
    return 'يحتاج $bot إلى مفتاح $service';
  }

  @override
  String secretRequestHosts(String hosts) {
    return 'على $hosts فقط';
  }

  @override
  String get secretRequestHelp =>
      'يذهب مباشرة إلى الخزنة. لا يراه البوت أبدًا.';

  @override
  String secretSaved(String name) {
    return 'تم حفظ $name';
  }

  @override
  String get secretDeclined => 'مرفوض';

  @override
  String secretWhat(String service) {
    return 'مفتاح $service';
  }

  @override
  String totpWhat(String service) {
    return 'رمز تسجيل الدخول إلى $service';
  }

  @override
  String takeoverHandedBackLine(String what) {
    return 'تمت إعادة التحكم: $what';
  }

  @override
  String takeoverLoginSharedLine(String host) {
    return 'تمت مشاركة بيانات تسجيل دخولك إلى $host';
  }

  @override
  String get shareLogin => 'مشاركة بيانات الدخول';

  @override
  String get shareLoginUsername => 'البريد الإلكتروني أو اسم المستخدم';

  @override
  String get shareLoginPassword => 'كلمة المرور';

  @override
  String get shareLoginRemember => 'التذكر للمرة القادمة';

  @override
  String shareLoginHelp(String host, String bot) {
    return 'تُستخدم على $host فقط. لا يرى $bot كلمة مرورك أبدًا.';
  }

  @override
  String get shareLoginSave => 'الحفظ وتسجيل الدخول';

  @override
  String loginRequestTitle(String bot, String host) {
    return 'يحتاج $bot إلى تسجيل دخولك إلى $host';
  }

  @override
  String get signInOnPage => 'تسجيل الدخول في الصفحة';

  @override
  String loginOnPageLine(String host) {
    return 'جارٍ تسجيل الدخول إلى $host في الصفحة';
  }

  @override
  String get loginOnPageHelp =>
      'سجل الدخول في الصفحة، ثم اضغط على «إعادة التحكم».';

  @override
  String get back => 'رجوع';

  @override
  String deviceAccessNotShared(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'لم تتم مشاركة تقويمك',
      'reminders': 'لم تتم مشاركة تذكيراتك',
      'contacts': 'لم تتم مشاركة جهات اتصالك',
      'places': 'لم تتم مشاركة أماكنك',
      'photos': 'لم تتم مشاركة صورك',
      'health': 'لم تتم مشاركة بياناتك الصحية',
      'notifications': 'لم تتم مشاركة إشعاراتك',
      'activity': 'لم تتم مشاركة نشاطك على الكمبيوتر',
      'browserTab': 'لم تتم مشاركة علامة التبويب الحالية في المتصفح',
      'browserHistory': 'لم تتم مشاركة سجل التصفح والإشارات المرجعية',
      'alarm': 'لم تتم مشاركة منبهاتك',
      'home': 'لم تتم مشاركة ملحقات المنزل',
      'other': 'لم تتم مشاركة بيانات جهازك',
    });
    return '$_temp0';
  }

  @override
  String get decline => 'رفض';

  @override
  String get signInCode => 'رمز تسجيل الدخول';

  @override
  String get secretKindValue => 'مفتاح أو كلمة مرور';

  @override
  String get totpSeedLabel =>
      'مفتاح الإعداد، أو رابط otpauth://، أو الرمز الظاهر الآن';

  @override
  String get totpSeedHelp =>
      'يتيح مفتاح الإعداد من خطوات إعداد التحقق بخطوتين في الموقع للبوت إنشاء كل الرموز اللاحقة (دون أن يرى المفتاح). أو اكتب الرمز الظاهر الآن: يذهب مباشرة إلى البوت.';

  @override
  String get scanQrCode => 'مسح رمز QR';

  @override
  String totpRequestTitle(String bot, String service) {
    return 'يحتاج $bot إلى رمز تسجيل الدخول إلى $service';
  }

  @override
  String get search => 'بحث';

  @override
  String get searchHint =>
      'البحث في المحادثات والذاكرة والمهارات والتذاكر والملفات';

  @override
  String get searchEmptyPrompt => 'اكتب حرفين على الأقل.';

  @override
  String searchNoResults(String query) {
    return 'لم يُعثر على نتائج عن «$query».';
  }

  @override
  String get searchMessages => 'الرسائل';

  @override
  String get searchChats => 'الدردشات';

  @override
  String get searchTickets => 'التذاكر';

  @override
  String get searchFiles => 'الملفات';

  @override
  String get searchFilesAsleep =>
      'لا يشمل البحث الملفات على أجهزة الكمبيوتر النائمة. شغل الكمبيوتر لتضمين ملفاته.';

  @override
  String get searchSearching => 'جارٍ البحث…';

  @override
  String get searchJumpHint => 'البحث أو الانتقال إلى…';

  @override
  String get searchRecent => 'الأخيرة';

  @override
  String get searchClearRecent => 'مسح';

  @override
  String get searchRemoveRecent => 'الإزالة من عمليات البحث الأخيرة';

  @override
  String get searchJumpBackIn => 'متابعة من حيث توقفت';

  @override
  String get searchNeedsYou => 'بانتظارك';

  @override
  String searchWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بانتظارك $n شيء',
      many: 'بانتظارك $n شيئًا',
      few: 'بانتظارك $n أشياء',
      two: 'شيئان بانتظارك',
      one: 'شيء واحد بانتظارك',
      zero: 'لا شيء بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String get searchGoTo => 'الانتقال إلى';

  @override
  String get searchTopHits => 'أفضل النتائج';

  @override
  String get searchScopeAll => 'الكل';

  @override
  String get searchMemories => 'الذاكرة';

  @override
  String get searchKeepTyping =>
      'تابع الكتابة للبحث في الرسائل والذاكرة والملفات.';

  @override
  String searchAskBot(String bot, String query) {
    return 'اسأل $bot عن «$query»';
  }

  @override
  String get searchAskBotHelp => 'يبدأ محادثة جديدة بهذا السؤال';

  @override
  String get searchKeysHint => '↑ ↓ للتنقل   ↵ للفتح   esc للإغلاق';

  @override
  String get searchClear => 'مسح البحث';

  @override
  String get installFor => 'التثبيت من أجل';

  @override
  String get wholeWorkspace => 'مساحة العمل بأكملها';

  @override
  String get skillCatalog => 'كتالوج المهارات';

  @override
  String get searchSkills => 'البحث في المهارات';

  @override
  String get all => 'الكل';

  @override
  String skillFiles(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ملف',
      many: '$countString ملفًا',
      few: '$countString ملفات',
      two: 'ملفان',
      one: 'ملف واحد',
      zero: 'لا توجد ملفات',
    );
    return '$_temp0';
  }

  @override
  String get install => 'تثبيت';

  @override
  String skillInstalled(String name) {
    return 'تم تثبيت $name.';
  }

  @override
  String get noResults => 'لا توجد نتائج.';

  @override
  String get importFromGitHub => 'الاستيراد من GitHub';

  @override
  String get importFromGitHubHelp =>
      'الصق رابطًا لمجلد يحتوي على SKILL.md. سترى كل ملف قبل تثبيت أي شيء. تستخدم المستودعات الخاصة سرًا باسم GITHUB_TOKEN مسموحًا له بالوصول إلى api.github.com.';

  @override
  String get preview => 'معاينة';

  @override
  String get skillScriptsNote =>
      'لا تعمل النصوص البرمجية في المهارة إلا على كمبيوتر البوت، وليس على الخادم أبدًا.';

  @override
  String get binaryFile => '(ملف ثنائي)';

  @override
  String skillUpdate(String name) {
    return 'تحديث $name';
  }

  @override
  String get checkingForUpdates => 'جارٍ البحث عن تحديثات…';

  @override
  String get skillUpToDate => 'محدث بالفعل.';

  @override
  String get update => 'تحديث';

  @override
  String get filesAdded => 'مضاف';

  @override
  String get filesChanged => 'متغير';

  @override
  String get filesRemoved => 'محذوف';

  @override
  String get fromCatalog => 'من الكتالوج';

  @override
  String get savedByBot => 'حفظه بوت';

  @override
  String get checkForUpdates => 'البحث عن تحديثات';

  @override
  String get attachSkill => 'إرفاق مهارة';

  @override
  String get rerunSetup => 'تشغيل الإعداد مجددًا';

  @override
  String get rerunSetupHelp =>
      'أجب عن أسئلة الإعداد مجددًا وراجع اقتراحًا جديدًا';

  @override
  String get trace => 'التتبع';

  @override
  String get openTrace => 'فتح التتبع';

  @override
  String get editMessage => 'تعديل';

  @override
  String get editMessageHelp =>
      'يؤدي الإرسال إلى إعادة تشغيل المحادثة من هنا. تبقى النسخة الأصلية؛ تنقل بينهما بالأسهم.';

  @override
  String get previousVersion => 'النسخة السابقة';

  @override
  String get nextVersion => 'النسخة التالية';

  @override
  String get quietHours => 'ساعات الهدوء';

  @override
  String get quietHoursHelp =>
      'تنتظر الإشعارات حتى تنتهي ساعات الهدوء، ويستمر صندوق الوارد في الامتلاء. تصلك طلبات الموافقة الخاصة بمحادثة أنت فيها.';

  @override
  String quietHoursRange(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String get off => 'متوقف';

  @override
  String get botNotifications => 'إشعارات هذا البوت';

  @override
  String get botNotificationsHelp => 'هل يتبع هذا البوت ساعات الهدوء الخاصة بك';

  @override
  String get botMayCall => 'يمكنه الاتصال بي';

  @override
  String get botMayCallHelp =>
      'يمكن لهذا البوت الاتصال بك هاتفيًا عندما يستحق الأمر مكالمة. عند الإيقاف: يرسل إشعارًا بدلًا من ذلك.';

  @override
  String get quietDefault => 'اتباع ساعات الهدوء الخاصة بي';

  @override
  String get quietAlways => 'إرسال إشعار دائمًا';

  @override
  String get quietCustom => 'ساعات هدوء خاصة به';

  @override
  String get from => 'من';

  @override
  String get until => 'حتى';

  @override
  String get shareAsTemplate => 'المشاركة كقالب';

  @override
  String get shareAsTemplateRow =>
      'ملف أو رابط مع تعليماته ومهاراته وإجراءاته الروتينية';

  @override
  String get shareAsTemplateHelp =>
      'يتضمن التعليمات والمهارات والإجراءات الروتينية والخدمات التي يستخدمها. لا يتضمن أبدًا المفاتيح أو الأسرار.';

  @override
  String get copyLink => 'نسخ الرابط';

  @override
  String get includeMemories => 'تضمين الذاكرة';

  @override
  String get includeMemoriesHelp => 'ما تعلمه عنك. شاركه بحذر.';

  @override
  String get saveAsFile => 'الحفظ كملف';

  @override
  String get notABotTemplate => 'هذا الملف ليس قالب بوت من Casama.';

  @override
  String get importBot => 'استيراد بوت';

  @override
  String botImported(String name) {
    return 'أصبح $name جاهزًا.';
  }

  @override
  String botImportedConnect(String name, String services) {
    return 'أصبح $name جاهزًا. اربط $services في «عمليات التكامل» ليتمكن من استخدامها.';
  }

  @override
  String get whatComesWithIt => 'ما يأتي معه';

  @override
  String get connectAfterImport => 'الربط بعد الاستيراد';

  @override
  String get importRoutines => 'جدولة إجراءاته الروتينية';

  @override
  String importMemories(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الإبقاء على $countString عنصر من ذاكرته',
      many: 'الإبقاء على $countString عنصرًا من ذاكرته',
      few: 'الإبقاء على $countString عناصر من ذاكرته',
      two: 'الإبقاء على عنصرين من ذاكرته',
      one: 'الإبقاء على عنصر واحد من ذاكرته',
      zero: 'لا توجد عناصر في ذاكرته',
    );
    return '$_temp0';
  }

  @override
  String get startingRoutine => 'جارٍ بدء الروتين…';

  @override
  String get offlineSaved => 'غير متصل. تُعرض الرسائل المحفوظة.';

  @override
  String get loadEarlierMessages => 'الرسائل السابقة';

  @override
  String get chatLoadFailedTitle => 'لم يتم تحميل هذه المحادثة';

  @override
  String get chatLoadFailedBody => 'تحقق من اتصالك، ثم أعد المحاولة.';

  @override
  String get projects => 'المشاريع';

  @override
  String get newProject => 'مشروع جديد';

  @override
  String get noProjects => 'لا توجد مشاريع بعد';

  @override
  String get projectsHelp =>
      'يجمع المشروع عملًا واحدًا في مكان واحد: محادثته وخطته ومهامه وملفاته وكل ما صُنع من أجله. اعمل عليه مع بوت، أو دع البوت يخطط له وينفذه بنفسه.';

  @override
  String get newProjectHelp =>
      'يجمع عملًا واحدًا في مكان واحد: محادثته وخطته ومهامه وملفاته وكل ما صُنع من أجله.';

  @override
  String get startPlanning => 'بدء التخطيط';

  @override
  String get projectTitle => 'العنوان';

  @override
  String get projectGoal => 'الهدف';

  @override
  String get projectDoneWhen => 'يكتمل عندما';

  @override
  String get projectLead => 'البوت المسؤول';

  @override
  String get projectBudget => 'الميزانية';

  @override
  String get projectGoalHint =>
      'ما الذي يجب أن يكون موجودًا في النهاية؟ صفحة هبوط منشورة على نطاقي…';

  @override
  String get projectDoneHint => 'اختياري. كيف ستعرف أنه اكتمل';

  @override
  String get projectBudgetHint => 'اختياري. يتوقف العمل مؤقتًا عند نفادها';

  @override
  String get projectThread => 'محادثة المشروع';

  @override
  String get approvePlan => 'الموافقة على الخطة';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get resume => 'استئناف';

  @override
  String get milestones => 'المراحل';

  @override
  String get needsSignoff => 'بانتظار موافقتك';

  @override
  String get signOff => 'الموافقة على الإنجاز';

  @override
  String get projectPlan => 'الخطة';

  @override
  String get tickets => 'التذاكر';

  @override
  String get projectTimeline => 'الخط الزمني';

  @override
  String get projectPlanning => 'قيد التخطيط';

  @override
  String get projectActive => 'نشط';

  @override
  String get projectPaused => 'متوقف مؤقتًا';

  @override
  String get projectBlocked => 'متعثر';

  @override
  String get projectDone => 'مكتمل';

  @override
  String get projectCancelled => 'ملغى';

  @override
  String get projectName => 'الاسم';

  @override
  String get projectNameHint => 'لعبة مراوغة الفضاء، نشرة الربيع…';

  @override
  String get createProject => 'إنشاء مشروع';

  @override
  String projectWorksAlone(String bot) {
    return 'دع $bot يعمل عليه بنفسه';
  }

  @override
  String get projectWorksAloneHelp =>
      'يعد مسودة خطة لتوافق عليها، ثم يعمل على جلسات حتى يتحقق الهدف. لا يبدأ شيء قبل موافقتك.';

  @override
  String get projectWorksAloneOn => 'يعمل على جلسات حتى يتحقق الهدف.';

  @override
  String get projectWorksAloneOff => 'تعملان عليه معًا في محادثته.';

  @override
  String get projectMade => 'صُنع في هذا المشروع';

  @override
  String projectMadeEmpty(String bot) {
    return 'لا شيء بعد. ما يصنعه $bot في محادثة هذا المشروع يظهر هنا.';
  }

  @override
  String get projectSeeAll => 'عرض الكل';

  @override
  String get projectTodos => 'المهام';

  @override
  String get projectFiles => 'الملفات';

  @override
  String projectFilesHelp(String folder, String bot) {
    return '$folder على كمبيوتر $bot';
  }

  @override
  String get projectMarkDone => 'التحديد كمكتمل';

  @override
  String get projectReopen => 'إعادة الفتح';

  @override
  String get projectCover => 'الغلاف';

  @override
  String get projectCoverNone => 'بلا غلاف';

  @override
  String projectCoverName(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'sailboat': 'مركب شراعي',
      'mountain': 'جبل',
      'seedling': 'شتلة',
      'compass': 'بوصلة',
      'lantern': 'فانوس',
      'telescope': 'تلسكوب',
      'map': 'خريطة',
      'chess': 'شطرنج',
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
      other: '$countString عنصر',
      many: '$countString عنصرًا',
      few: '$countString عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا شيء بعد',
    );
    return '$_temp0';
  }

  @override
  String get creationProjectLabel => 'المشروع';

  @override
  String get creationMoveToProject => 'النقل إلى مشروع';

  @override
  String get creationNoProject => 'بلا مشروع';

  @override
  String get makeProject => 'تحويله إلى مشروع';

  @override
  String get makeProjectTitle => 'تحويل هذا الموضوع إلى مشروع';

  @override
  String makeProjectHelp(String bot) {
    return 'يُضم ما صنعه $bot في هذا الموضوع إلى المشروع، وكذلك ما يصنعه هنا لاحقًا.';
  }

  @override
  String get openProject => 'فتح المشروع';

  @override
  String get theBot => 'البوت';

  @override
  String get forYou => 'لك';

  @override
  String get inboxNeedsYou => 'بانتظارك';

  @override
  String inboxNeedsYouCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'بانتظارك ($nString)';
  }

  @override
  String get inboxBriefs => 'الملخصات';

  @override
  String get inboxUpdates => 'التحديثات';

  @override
  String get inboxEmptyHelp =>
      'تظهر هنا الطلبات وملخصات الصباح والإشعارات والصفحات الجديدة من بوتاتك.';

  @override
  String get inboxNeedsYouEmpty => 'لا شيء بانتظارك الآن';

  @override
  String get inboxNeedsYouEmptyHelp =>
      'عندما يحتاج بوت إلى قرار أو مساعدتك أو لديه فكرة، يظهر ذلك هنا.';

  @override
  String get noBriefs => 'لا توجد ملخصات صباحية بعد';

  @override
  String botPublishedPage(String bot, String title) {
    return 'نشر $bot صفحة $title';
  }

  @override
  String get forYouEmpty => 'لا شيء لك الآن';

  @override
  String get forYouEmptyHelp =>
      'فعل رسائل المتابعة في إعدادات البوت لتحصل على ملخص الصباح واقتراحات على مدار اليوم.';

  @override
  String morningBriefFrom(String name) {
    return 'ملخص الصباح من $name';
  }

  @override
  String get suggestions => 'الاقتراحات';

  @override
  String suggestedBy(String name) {
    return 'اقتراح من $name';
  }

  @override
  String get dismissSuggestion => 'تجاهل هذا الاقتراح؟';

  @override
  String dismissSuggestionHelp(String bot) {
    return 'اختر ما إذا كان $bot يستطيع طرحه مجددًا.';
  }

  @override
  String get justThisOnce => 'هذه المرة فقط';

  @override
  String justThisOnceHelp(String bot) {
    return 'إخفاؤه الآن. إذا ظل مهمًا لاحقًا، فقد يقترحه $bot مجددًا.';
  }

  @override
  String get dontSuggestAgain => 'عدم اقتراحه مجددًا';

  @override
  String dontSuggestAgainHelp(String bot) {
    return 'يُزال نهائيًا. سيتذكر $bot أنك لا تفضله.';
  }

  @override
  String wontSuggestAgain(String bot) {
    return 'حسنًا. لن يقترح $bot ذلك مجددًا.';
  }

  @override
  String get doIt => 'تنفيذ';

  @override
  String get checkins => 'رسائل المتابعة';

  @override
  String get checkinsHelp =>
      'ملخص صباحي ونظرة كل بضع ساعات على ما يحتاج إليك. متوقفة افتراضيًا.';

  @override
  String get briefTime => 'ملخص الصباح في';

  @override
  String get scanEvery => 'النظر كل';

  @override
  String hours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ساعة',
      many: '$countString ساعة',
      few: '$countString ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
      zero: '$countString ساعة',
    );
    return '$_temp0';
  }

  @override
  String get dailyCap => 'الحد اليومي';

  @override
  String get on => 'مفعل';

  @override
  String get actionRules => 'قواعد الإجراءات';

  @override
  String get actionRulesRow => 'ما يمكنه فعله دون استئذان';

  @override
  String get actionRulesHelp =>
      'تحدد القواعد كل إجراء: السماح، أو السماح ضمن حدود، أو الاستئذان أولًا، أو تسليمه إليك لإكماله. القاعدة الأكثر تحديدًا هي التي تُطبق؛ وإن لم توجد قاعدة، يقرر مستوى استقلالية البوت. لا يمكن للبوتات تغيير قواعدها.';

  @override
  String get addRule => 'إضافة قاعدة';

  @override
  String get addRuleHelp => 'اختر ما يفعله البوت وكيف يجب أن يتعامل معه.';

  @override
  String get noRules => 'لا توجد قواعد بعد. يقرر مستوى استقلالية البوت.';

  @override
  String get otherTools => 'أدوات محددة';

  @override
  String get workspaceRule => 'قاعدة مساحة العمل';

  @override
  String get catSend => 'إرسال الرسائل';

  @override
  String get catPay => 'المدفوعات';

  @override
  String get catDelete => 'الحذف';

  @override
  String get catPublish => 'النشر';

  @override
  String get catShare => 'المشاركة والدعوات';

  @override
  String get catSignIn => 'تسجيل الدخول';

  @override
  String get whenTheBot => 'إجراء البوت';

  @override
  String get itShould => 'التصرف';

  @override
  String get ruleAllow => 'التنفيذ مباشرة';

  @override
  String get ruleAllowLimits => 'التنفيذ ضمن الحدود';

  @override
  String get ruleAsk => 'استئذاني أولًا';

  @override
  String get ruleHandOff => 'تسليمه إلي لأكمله';

  @override
  String get ruleDomains => 'إلى هذه النطاقات فقط (مفصولة بفواصل)';

  @override
  String get ruleMaxAmount => 'حتى هذا المبلغ';

  @override
  String get ruleForWorkspace => 'لكل بوت في مساحة العمل';

  @override
  String get watchers => 'عمليات التتبع';

  @override
  String get watchersRow => 'ما يتتبعه';

  @override
  String get noWatchers => 'لا يتتبع أي شيء';

  @override
  String get watchersHelp =>
      'قل للبوت «أخبرني عندما…» فيتتبع صفحة أو ردًا أو نتيجة أو وقتًا. لا تكلف عمليات التحقق شيئًا حتى يتغير شيء ما.';

  @override
  String get watcherActive => 'قيد التتبع';

  @override
  String get watcherPaused => 'متوقف مؤقتًا';

  @override
  String get watcherDone => 'مكتمل';

  @override
  String get watcherExpired => 'منتهي الصلاحية';

  @override
  String firedTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'انطلق $countString مرة',
      many: 'انطلق $countString مرة',
      few: 'انطلق $countString مرات',
      two: 'انطلق مرتين',
      one: 'انطلق مرة واحدة',
      zero: 'لم ينطلق بعد',
    );
    return '$_temp0';
  }

  @override
  String get connectAiApp => 'ربط تطبيق ذكاء اصطناعي';

  @override
  String connectAiAppAsk(String app) {
    return 'يريد $app استخدام Casama';
  }

  @override
  String get connectAiAppHelpShort =>
      'يمكنه عرض بوتاتك وطلب أشياء منها وقراءة النتائج في مساحة العمل التي تختارها، باسمك. تظل موافقات بوتاتك وقواعدها سارية.';

  @override
  String get connectAiAppSendsTo => 'بعد السماح، ستعود إلى';

  @override
  String get connectAiAppUnknown =>
      'لا يتعرف Casama على هذا العنوان. يمكن لأي شخص إعطاء أي تطبيق أي اسم، لذا لا تسمح به إلا إذا بدأت هذا الربط بنفسك وتثق بهذا الموقع.';

  @override
  String get connectAiAppDone => 'تم. يمكنك العودة إلى تطبيق الذكاء الاصطناعي.';

  @override
  String get refuse => 'رفض';

  @override
  String get allow => 'سماح';

  @override
  String get connectAiApps => 'ربط تطبيقات الذكاء الاصطناعي';

  @override
  String get connectAiAppsHelp =>
      'تتصل التطبيقات التي تدعم MCP بهذا العنوان وتسجل الدخول، أو تستخدم مفتاح API. وتعمل باسم الشخص الذي ربطها.';

  @override
  String get connectedAiApps => 'تطبيقات الذكاء الاصطناعي المرتبطة';

  @override
  String get connectedAiAppsHelp =>
      'التطبيقات التي ربطتها بتسجيل الدخول. إذا قطعت اتصال أحدها، يفقد الوصول إلى مساحة العمل هذه فورًا.';

  @override
  String get connectedAiAppsAdminHelp =>
      'التطبيقات التي ربطها أشخاص في مساحة العمل هذه بتسجيل الدخول. إذا قطعت اتصال أحدها، يفقد الوصول فورًا.';

  @override
  String get noConnectedAiApps => 'لا توجد تطبيقات ذكاء اصطناعي مرتبطة بعد.';

  @override
  String mcpConnectionUsed(String when) {
    return 'آخر استخدام: $when';
  }

  @override
  String mcpConnectionConnected(String when) {
    return 'تاريخ الربط: $when';
  }

  @override
  String mcpConnectionBy(String person, String when) {
    return '$person · $when';
  }

  @override
  String get disconnectAiAppBody =>
      'يتوقف عن العمل في مساحة العمل هذه فورًا. لاستخدامه مجددًا، اربطه مرة أخرى من التطبيق.';

  @override
  String get mcpApprovals => 'السماح بالموافقات من تطبيقات الذكاء الاصطناعي';

  @override
  String get mcpApprovalsHelp =>
      'يمكن للتطبيقات المرتبطة الموافقة على إجراءات بوتاتك.';

  @override
  String get newApiKey => 'مفتاح API جديد';

  @override
  String get apiKeyName => 'الاسم';

  @override
  String get newGroupChat => 'محادثة جماعية جديدة';

  @override
  String groupFromMentionTitle(String names) {
    return 'بدء محادثة جماعية مع $names؟';
  }

  @override
  String groupFromMentionBody(String bot, String names) {
    return 'هذه المحادثة مع $bot فقط، لذا لن يقرأها $names هنا. المحادثة الجماعية تضمك أنت و$bot و$names، وتُرسل هذه الرسالة إليها.';
  }

  @override
  String get groupFromMentionStart => 'بدء محادثة جماعية';

  @override
  String get groupFromMentionSendHere => 'الإرسال هنا';

  @override
  String get groupChats => 'المحادثات الجماعية';

  @override
  String groupWhoAnswers(String names) {
    return 'سيجيب $names';
  }

  @override
  String get groupEveryoneAnswers => 'سيجيب الجميع';

  @override
  String get groupMentionHint => 'اذكر بوتًا باستخدام @، أو استخدم @everyone';

  @override
  String routineRan(String name) {
    return 'تم تشغيل الروتين «$name»';
  }

  @override
  String groupBotCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString بوت',
      many: '$countString بوتًا',
      few: '$countString بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا توجد بوتات',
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
      other: 'بانتظارك $countString شيء',
      many: 'بانتظارك $countString شيئًا',
      few: 'بانتظارك $countString أشياء',
      two: 'شيئان بانتظارك',
      one: 'شيء واحد بانتظارك',
      zero: 'لا شيء بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String get newGroupChatHelp =>
      'اجمع من 2 إلى 10 بوتات في محادثة واحدة. استخدم @الاسم لسؤال بوت واحد، و@everyone ليخطط البوت المسؤول ويوزع العمل.';

  @override
  String get groupCreate => 'إنشاء محادثة جماعية';

  @override
  String get groupCrewEmpty => 'اختر بوتات بالأسفل لتكوين المجموعة.';

  @override
  String get groupLeadShort => 'المسؤول';

  @override
  String get groupMakeLead => 'تعيين كمسؤول';

  @override
  String groupRemoveBot(String name) {
    return 'إزالة $name';
  }

  @override
  String groupPickMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اختر $count بوت آخر',
      many: 'اختر $count بوتًا آخر',
      few: 'اختر $count بوتات أخرى',
      two: 'اختر بوتين آخرين',
      one: 'اختر بوتًا واحدًا آخر',
      zero: 'لا حاجة إلى بوتات أخرى',
    );
    return '$_temp0';
  }

  @override
  String get groupFull => 'هذه 10 بوتات، وهو الحد الأقصى للمجموعة.';

  @override
  String get groupLeadHint =>
      'يخطط البوت المسؤول للعمل عندما تستخدم @everyone. اضغط على بوت آخر في الأعلى لتعيينه مسؤولًا.';

  @override
  String groupLeadIs(String name) {
    return 'المسؤول هو $name: يخطط للعمل عندما تستخدم @everyone. اضغط على بوت آخر في الأعلى لتعيينه مسؤولًا.';
  }

  @override
  String groupPickOneMoreLead(String name) {
    return 'اختر بوتًا واحدًا آخر. المسؤول هو $name؛ اضغط على بوت آخر في الأعلى لتعيينه مسؤولًا.';
  }

  @override
  String get groupNeedTwoBots =>
      'تحتاج المحادثة الجماعية إلى بوتين على الأقل. أنشئ بوتًا آخر أولًا.';

  @override
  String get groupSearchBots => 'البحث في البوتات';

  @override
  String get groupNoMatch => 'لا توجد بوتات تطابق هذا الاسم.';

  @override
  String get groupTitle => 'الاسم (اختياري)';

  @override
  String get groupPickBots => 'البوتات';

  @override
  String get groupLead => 'يقود المجموعة';

  @override
  String get mentionEveryone => 'everyone';

  @override
  String get pages => 'الصفحات';

  @override
  String get pagesRow => 'التقارير ولوحات المعلومات التي نشرها';

  @override
  String get noPages => 'لا توجد صفحات بعد';

  @override
  String get pagesHelp =>
      'اطلب من بوت تقريرًا أو لوحة معلومات أو أداة متابعة، ويمكنه نشرها كصفحة. تُفتح الصفحات في المتصفح وتبقى خاصة حتى تشاركها.';

  @override
  String get pagePrivate => 'أنا فقط';

  @override
  String get pageWorkspace => 'مساحة العمل';

  @override
  String get pagePublic => 'أي شخص لديه الرابط';

  @override
  String get pageRefreshes => 'تتحدث وفق جدول';

  @override
  String get pageCardOpen => 'صفحة · اضغط للفتح';

  @override
  String get exportPdf => 'تصدير PDF';

  @override
  String get pageMakePublicTitle => 'جعل هذه الصفحة عامة؟';

  @override
  String get pageMakePublicBody =>
      'يمكن لأي شخص لديه الرابط فتحها، بما في ذلك البيانات التي فيها. يمكنك التراجع في أي وقت، فيتوقف الرابط عن العمل.';

  @override
  String get pageMakePublic => 'جعلها عامة';

  @override
  String get pagePublicLinkTitle => 'الرابط العام';

  @override
  String get pagePublicLinkBody => 'تم النسخ. لا يظهر في محركات البحث.';

  @override
  String deletePageTitle(String title) {
    return 'حذف «$title»؟';
  }

  @override
  String get openPages => 'الفتح في «الصفحات»';

  @override
  String get discard => 'تجاهل';

  @override
  String get discardChangesTitle => 'تجاهل التغييرات؟';

  @override
  String get discardChangesBody => 'لم تُحفظ تعديلاتك.';

  @override
  String get keepEditing => 'متابعة التعديل';

  @override
  String get teachTask => 'تعليم مهمة';

  @override
  String get teachWhichBot => 'أي بوت يجب أن يتعلم هذا؟';

  @override
  String get teachRecording => 'جارٍ التسجيل';

  @override
  String get teachRecordingPaused => 'توقف التسجيل';

  @override
  String get teachRecordingHelp =>
      'نفذ المهمة كما تفعل عادةً. تُحفظ كل خطوة مع ما يظهر على الشاشة، أما حقول كلمات المرور فلا تُحفظ أبدًا.';

  @override
  String get teachStop => 'إيقاف';

  @override
  String get teachMarkSecret => 'التحديد كسر';

  @override
  String get teachMarkSecretHelp =>
      'يُحذف ما كتبته للتو من التسجيل ويصبح مدخلًا سريًا يطلبه البوت.';

  @override
  String get teachDraftTitle => 'مهارة جديدة';

  @override
  String get teachDrafting => 'جارٍ كتابة مهارة من تسجيلك…';

  @override
  String teachSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString خطوة',
      many: '$countString خطوة',
      few: '$countString خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا توجد خطوات',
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
      other: '$countString خطوة',
      many: '$countString خطوة',
      few: '$countString خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا توجد خطوات',
    );
    return 'ما عرضته ($_temp0)';
  }

  @override
  String get teachReviewHelp =>
      'راجع الخطوات والمدخلات وفحوص النجاح، ثم احفظ. يمكنك تجربتها فورًا.';

  @override
  String get teachDraftFailed =>
      'تعذر على البوت كتابة مسودة. اكتب الخطوات بنفسك من التسجيل أدناه، أو تجاهله.';

  @override
  String get teachAlreadySaved => 'تم حفظ هذه المهارة';

  @override
  String get teachSaveAndTry => 'الحفظ والتجربة';

  @override
  String teachSaved(String name) {
    return 'تم حفظ $name';
  }

  @override
  String get teachDiscardTitle => 'تجاهل هذا التسجيل؟';

  @override
  String get teachDiscardBody => 'تُحذف كل خطوة ولقطة ولقطة شاشة التقطها.';

  @override
  String teachStepClick(int x, int y) {
    return 'النقر عند $x، $y';
  }

  @override
  String teachStepType(String text) {
    return 'كتابة «$text»';
  }

  @override
  String teachStepSecret(String name) {
    return 'كتابة السر $name';
  }

  @override
  String teachStepKey(String key) {
    return 'الضغط على $key';
  }

  @override
  String get teachStepScroll => 'تمرير';

  @override
  String get plugins => 'المكونات الإضافية';

  @override
  String get pluginsRow => 'مهارات وأدوات من حزم المكونات الإضافية';

  @override
  String get noPlugins => 'لا توجد مكونات إضافية بعد';

  @override
  String get pluginsHelp =>
      'المكونات الإضافية حزم Agent Plugins 1.0 على GitHub. يمكنها جلب مهارات وأدوات MCP، وتعمل خوادمها على كمبيوتر هذا البوت، وليس على خوادم Casama أبدًا.';

  @override
  String get addPlugin => 'إضافة مكون إضافي';

  @override
  String get addPluginHelp =>
      'الصق رابط GitHub لمجلد المكون الإضافي. سترى ما يضيفه قبل تثبيت أي شيء.';

  @override
  String get pluginAdds => 'يضيف';

  @override
  String pluginStdio(String command) {
    return 'يعمل على كمبيوتر البوت: $command';
  }

  @override
  String pluginRemote(String url) {
    return 'يتصل بالعنوان $url';
  }

  @override
  String pluginTalksTo(String hosts) {
    return 'يتواصل مع: $hosts';
  }

  @override
  String get pluginSkill => 'مهارة';

  @override
  String get pluginHosts => 'الشبكة';

  @override
  String get pluginServerError => 'تعذر التشغيل';

  @override
  String get pluginRunsOnComputer => 'يعمل على كمبيوتر البوت';

  @override
  String get pluginWhereToolsRun => 'مكان عمل أدواته';

  @override
  String get pluginWhereToolsRunHelp =>
      'على كمبيوترك الخاص يمكن للأدوات استخدام ما عليه، ولا يستخدمها أحد غيرك، من محادثاتك أنت. لا تتأثر الخوادم الموجودة على الإنترنت.';

  @override
  String get pluginPlaceBot => 'كمبيوتر البوت';

  @override
  String pluginPlaceMine(String name) {
    return 'كمبيوتري: $name';
  }

  @override
  String pluginRunsOnDevice(String name) {
    return 'يعمل على $name';
  }

  @override
  String get pluginRunsOnDeviceHelp =>
      'لا تعمل أدواته إلا في المحادثات مع صاحب هذا الكمبيوتر';

  @override
  String get pluginRunsOnDeviceOffline =>
      'غير متصل: تعود أدواته إلى العمل عند فتح تطبيق Casama هناك';

  @override
  String get pluginUpToDate => 'محدث بالفعل';

  @override
  String get checkForUpdate => 'البحث عن تحديث';

  @override
  String get uninstall => 'إلغاء التثبيت';

  @override
  String uninstallPluginTitle(String name) {
    return 'إلغاء تثبيت $name؟';
  }

  @override
  String get uninstallPluginBody =>
      'تُزال مهاراته وأدواته وملفاته وأسراره المحفوظة من هذا البوت.';

  @override
  String updatePluginTitle(String name) {
    return 'تحديث $name';
  }

  @override
  String pluginDiffSkillsAdded(String names) {
    return 'مهارات جديدة: $names';
  }

  @override
  String pluginDiffSkillsChanged(String names) {
    return 'مهارات تغيرت: $names';
  }

  @override
  String pluginDiffSkillsRemoved(String names) {
    return 'مهارات أزيلت: $names';
  }

  @override
  String pluginDiffServersAdded(String names) {
    return 'خوادم أدوات جديدة: $names';
  }

  @override
  String pluginDiffServersChanged(String names) {
    return 'خوادم أدوات تغيرت: $names';
  }

  @override
  String pluginDiffServersRemoved(String names) {
    return 'خوادم أدوات أزيلت: $names';
  }

  @override
  String pluginDiffHosts(String hosts) {
    return 'يتواصل مع مضيفين جدد: $hosts';
  }

  @override
  String get pluginDiffNone => 'لا تغيير في ما يضيفه.';

  @override
  String get next => 'التالي';

  @override
  String get botNameLabel => 'الاسم';

  @override
  String get importAgent => 'استيراد وكيل';

  @override
  String get importAgentHelp =>
      'انقل بوتًا من OpenClaw أو Hermes Agent، أو الصق إعداد بوت من Grok Bot أو Muse أو ChatGPT Dots أو Claude Duet أو Hark أو Instinct: شخصيته ومهاراته وجداوله وذاكرته. ستراجع كل شيء قبل إنشائه. لا تُقرأ المفاتيح وملفات الإعدادات أبدًا.';

  @override
  String get importAgentPickFolder => 'اختيار مجلده';

  @override
  String get importAgentPickZip => 'رفع ملف ZIP لمجلده';

  @override
  String get importPasteChoice => 'لصق إعداد بوت';

  @override
  String get importPasteChoiceHelp =>
      'من Grok Bot أو Muse أو ChatGPT Dots أو Claude Duet أو Hark أو Instinct أو تطبيق آخر';

  @override
  String get importPasteTitle => 'لصق إعداد بوت';

  @override
  String get importPasteHelp =>
      'أرسل إلى بوتك الطلب أدناه، ثم الصق رده كاملًا. ستراجع كل شيء قبل إنشاء البوت الجديد.';

  @override
  String get importPasteSource => 'أين بوتك الآن؟';

  @override
  String get importPasteOther => 'مكان آخر';

  @override
  String get importPasteStep1 => '1. أرسل هذا الطلب إلى بوتك';

  @override
  String get importPasteReply => '2. الصق رده';

  @override
  String get importPasteSafety =>
      'تُزال الأسطر التي تبدو كمفاتيح أو كلمات مرور أو أرقام بطاقات. سجل الدخول إلى تطبيقاته مجددًا بعد الاستيراد.';

  @override
  String get importPasteSubtitle => 'إعداد ملصوق';

  @override
  String get agentImportReviewHelp =>
      'ألغ تحديد أي شيء لا تريده. لا يُنشأ شيء حتى تستورد.';

  @override
  String get agentImportNoPersona => 'لم يُعثر على ملف للشخصية.';

  @override
  String agentImportSkills(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مهارة',
      many: '$countString مهارة',
      few: '$countString مهارات',
      two: 'مهارتان',
      one: 'مهارة واحدة',
      zero: 'لا توجد مهارات',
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
      other: '$countString إجراء روتيني',
      many: '$countString إجراءً روتينيًا',
      few: '$countString إجراءات روتينية',
      two: 'روتينان',
      one: 'روتين واحد',
      zero: 'لا توجد إجراءات روتينية',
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
      other: '$countString عنصر في الذاكرة',
      many: '$countString عنصرًا في الذاكرة',
      few: '$countString عناصر في الذاكرة',
      two: 'عنصران في الذاكرة',
      one: 'عنصر واحد في الذاكرة',
      zero: 'لا توجد عناصر في الذاكرة',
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
      other: '$countString ملف آخر',
      many: '$countString ملفًا آخر',
      few: '$countString ملفات أخرى',
      two: 'ملفين آخرين',
      one: 'ملف واحد آخر',
      zero: '$countString ملف آخر',
    );
    return 'نسخ $_temp0 إلى ~/imported/ على كمبيوتره';
  }

  @override
  String agentImportSkipped(String files) {
    return 'لم يُستورد: $files';
  }

  @override
  String agentImportedWithFiles(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تم استيراد $name ونسخ $countString من الملفات إلى كمبيوتره';
  }

  @override
  String agentImportedFilesLater(String name) {
    return 'تم استيراد $name. تعذر نسخ ملفاته الأخرى حتى الآن؛ امنحه كمبيوترًا واستورده مجددًا لنسخها.';
  }

  @override
  String get importMemoryTitle => 'استيراد الذاكرة من ChatGPT أو Claude';

  @override
  String get importMemoryHelp =>
      'انسخ هذا الطلب إلى ChatGPT أو Claude، ثم الصق إجابته أدناه.';

  @override
  String get importMemoryPick => 'احتفظ بما هو صحيح، وألغ تحديد الباقي.';

  @override
  String get importMemoryPaste => 'إجابته';

  @override
  String get importMemoryNone => 'لم يُعثر على عناصر للذاكرة في تلك الإجابة.';

  @override
  String memoriesImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString عنصر',
      many: '$countString عنصرًا',
      few: '$countString عناصر',
      two: 'عنصرين',
      one: 'عنصر واحد',
      zero: '$countString عنصر',
    );
    return 'تمت إضافة $_temp0 إلى الذاكرة';
  }

  @override
  String get routinesAsFiles => 'الإجراءات الروتينية والمهارات كملفات';

  @override
  String get routinesAsFilesHelp =>
      'كل روتين ومهارة كملف Markdown: صدرها، وعدلها في أي مكان، واستوردها مجددًا، أو احفظها في مستودع GitHub.';

  @override
  String get exportFiles => 'التصدير كملفات';

  @override
  String get importFiles => 'استيراد ملفات';

  @override
  String get importFilesApply => 'تطبيق';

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

    return 'جديدة: $createdString، متغيرة: $updatedString، بلا تغيير: $unchangedString';
  }

  @override
  String filesImported(int created, int updated) {
    final intl.NumberFormat createdNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String createdString = createdNumberFormat.format(created);
    final intl.NumberFormat updatedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    return 'تم الاستيراد: جديدة: $createdString، متغيرة: $updatedString';
  }

  @override
  String get gitSync => 'مزامنة Git';

  @override
  String get gitSyncOff => 'متوقفة';

  @override
  String get gitSyncHelp =>
      'تُسجل تغييرات Casama في المستودع (commit)، وتنتقل التغييرات المرفوعة إليه (push) إلى Casama بعد التحقق منها. إذا تغير ملف في المكانين، يحتفظ Casama بنسخته ويفتح طلب سحب (pull request). يتطلب سرًا باسم GITHUB_TOKEN مسموحًا له بالوصول إلى api.github.com.';

  @override
  String get gitSyncNeedsToken => 'يتطلب سرًا باسم GITHUB_TOKEN';

  @override
  String gitSyncedWhen(String when) {
    return 'آخر مزامنة: $when';
  }

  @override
  String get gitSyncPr => 'طلب سحب بانتظارك';

  @override
  String get syncNow => 'المزامنة الآن';

  @override
  String get syncQueued => 'تتم المزامنة خلال دقيقة';

  @override
  String get gitBranch => 'الفرع';

  @override
  String get gitFolder => 'المجلد في المستودع (اختياري)';

  @override
  String get gitSyncOn => 'تفعيل المزامنة';

  @override
  String get gitSyncRemove => 'إيقاف المزامنة';

  @override
  String get gitWebhookTitle => 'إضافة خطاف الويب (webhook) هذا إلى المستودع';

  @override
  String get gitWebhookHelp =>
      'في إعدادات المستودع، أضف خطاف ويب (webhook) لأحداث push بهذا العنوان وهذا السر (نوع المحتوى application/json). لا يظهر السر إلا الآن.';

  @override
  String get gitWebhookUrl => 'Payload URL';

  @override
  String get gitWebhookSecret => 'السر';

  @override
  String get knowledge => 'المعرفة';

  @override
  String get knowledgeRow => 'مستندات يمكنه البحث فيها والاستشهاد بها';

  @override
  String get noKnowledge => 'لا توجد معرفة بعد';

  @override
  String get knowledgeHelp =>
      'امنحه ملفات أو موقع ويب أو مستودع GitHub. يبحث فيها عندما تكون ذات صلة، ويخبرك من أي مستند جاءت الإجابة.';

  @override
  String get addKnowledge => 'إضافة معرفة';

  @override
  String get addKnowledgeHelp =>
      'ملفات PDF أو Word أو Markdown أو HTML أو CSV أو ملفات نصية؛ أو موقع ويب (نطاق واحد، مع احترام ملف robots.txt الخاص به)؛ أو مستندات مستودع. تتحدث المواقع والمستودعات يوميًا.';

  @override
  String get knowledgeFiles => 'الملفات';

  @override
  String get knowledgeWebsite => 'موقع ويب';

  @override
  String get knowledgePickFiles => 'اختيار الملفات';

  @override
  String get knowledgeWebsiteUrl => 'عنوان موقع الويب';

  @override
  String get knowledgeRepoUrl => 'رابط GitHub';

  @override
  String get knowledgeShareAll => 'المشاركة مع كل بوت في مساحة العمل';

  @override
  String get knowledgeShared => 'مساحة العمل بأكملها';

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
      other: '$docsString مستند',
      many: '$docsString مستندًا',
      few: '$docsString مستندات',
      two: 'مستندان',
      one: 'مستند واحد',
      zero: 'لا توجد مستندات',
    );
    return '$_temp0، المقاطع: $chunksString';
  }

  @override
  String get knowledgeError => 'تعذرت القراءة';

  @override
  String get knowledgeSyncing => 'جارٍ القراءة…';

  @override
  String get knowledgePending => 'بانتظار القراءة';

  @override
  String get add => 'إضافة';

  @override
  String skillIdeaFrom(String bot, String name) {
    return 'يقترح $bot مهارة: $name';
  }

  @override
  String skillEditFrom(String bot, String name) {
    return 'يقترح $bot تحسين $name';
  }

  @override
  String skillUsesTools(String tools) {
    return 'يستخدم: $tools';
  }

  @override
  String get saveSkill => 'حفظ المهارة';

  @override
  String get applyEdit => 'تطبيق التغيير';

  @override
  String skillSaved(String name) {
    return 'تم حفظ $name';
  }

  @override
  String skillUpdated(String name) {
    return 'تم تحديث $name';
  }

  @override
  String get skillStats => 'أداؤها';

  @override
  String get skillNotUsedYet => 'لم تُستخدم بعد';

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

    return 'الاستخدام: $usesString · النجاح: $rateString% · الإخفاق: $failuresString · التصحيح: $correctionsString';
  }

  @override
  String skillLastFailure(String date) {
    return 'آخر مشكلة: $date';
  }

  @override
  String get skillHistory => 'النسخ السابقة';

  @override
  String get replays => 'التسلسلات المسجلة';

  @override
  String get replaysRow => 'خطوات مسجلة ينفذها دون تفكير';

  @override
  String get noReplays => 'لا توجد تسلسلات مسجلة بعد';

  @override
  String get replaysHelp =>
      'التسلسل المسجل مجموعة خطوات مسجلة في المتصفح أو على سطح المكتب ينفذها البوت كما هي، وهذا أسرع وأرخص. إذا لم تعد خطوة ما تعمل، يتولى البوت الأمر من هناك ويمكنه تحديث التسلسل. احفظ واحدًا من تسجيل تعليم، أو اطلب من البوت حفظ ما فعله للتو.';

  @override
  String replaySteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString خطوة',
      many: '$countString خطوة',
      few: '$countString خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا توجد خطوات',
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
      other: 'شُغل $runsString مرة',
      many: 'شُغل $runsString مرة',
      few: 'شُغل $runsString مرات',
      two: 'شُغل مرتين',
      one: 'شُغل مرة واحدة',
      zero: 'لم يُشغل بعد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failures,
      locale: localeName,
      other: 'احتاج إلى المساعدة $failuresString مرة',
      many: 'احتاج إلى المساعدة $failuresString مرة',
      few: 'احتاج إلى المساعدة $failuresString مرات',
      two: 'احتاج إلى المساعدة مرتين',
      one: 'احتاج إلى المساعدة مرة واحدة',
      zero: 'لم يحتج إلى مساعدة',
    );
    return '$_temp0، $_temp1';
  }

  @override
  String runReplay(String name) {
    return 'تشغيل $name';
  }

  @override
  String get runReplayHelp => 'تحقق من القيم التي يملؤها، ثم شغله.';

  @override
  String get run => 'تشغيل';

  @override
  String get saveAsReplay => 'الحفظ أيضًا كتسلسل مسجل';

  @override
  String replaySaved(String name) {
    return 'تم حفظ التسلسل المسجل $name';
  }

  @override
  String get passwordManagers => 'مديرو كلمات المرور';

  @override
  String get passwordManagersRow =>
      'بيانات دخول 1Password أو Bitwarden للبوتات';

  @override
  String get noPasswordManagers => 'لا يوجد مدير كلمات مرور مرتبط';

  @override
  String get passwordManagersHelp =>
      'يمكن للبوتات تسجيل الدخول ببيانات الدخول من الخزنات التي تختارها. لا ترى كلمة المرور أبدًا: تُملأ في المتصفح فقط على المواقع الخاصة ببيانات الدخول تلك.';

  @override
  String get connectPasswordManager => 'ربط مدير كلمات المرور';

  @override
  String get pmWorkspace => 'مساحة العمل بأكملها';

  @override
  String get pmJustMe => 'أنا فقط';

  @override
  String get pmNoVaults => 'لم يتم اختيار خزنات بعد';

  @override
  String pmVaults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString خزنة',
      many: '$countString خزنة',
      few: '$countString خزنات',
      two: 'خزنتان',
      one: 'خزنة واحدة',
      zero: 'لا توجد خزنات',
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
      other: '$countString حساب',
      many: '$countString حسابًا',
      few: '$countString حسابات',
      two: 'حسابان',
      one: 'حساب واحد',
      zero: 'لا توجد حسابات',
    );
    return '$_temp0';
  }

  @override
  String get pmOnePasswordHelp =>
      'يستخدم خادم 1Password Connect برمز مميز لحساب خدمة.';

  @override
  String get pmBitwardenHelp =>
      'يستخدم Vault Management API من Bitwarden (bw serve) لمجموعات مؤسستك.';

  @override
  String get pmConnectUrl => 'عنوان خادم Connect';

  @override
  String get pmConnectToken => 'رمز Connect المميز';

  @override
  String get pmBwUrl => 'عنوان bw serve';

  @override
  String get pmBwToken => 'رمز الوصول المميز (اختياري)';

  @override
  String get pmForWorkspace => 'لمساحة العمل بأكملها';

  @override
  String get pmChooseVaults => 'الخزنات التي يمكن للبوتات استخدامها';

  @override
  String get pmChooseVaultsHelp =>
      'لا تتاح للبوتات إلا بيانات الدخول الموجودة في الخزنات أو المجموعات التي تحددها.';

  @override
  String get welcomeGettingReady => 'جارٍ تجهيز مساحتك…';

  @override
  String get setUpManually => 'الإعداد يدويًا';

  @override
  String get tryAgain => 'إعادة المحاولة';

  @override
  String get inviteLinkCopied => 'تم نسخ رابط الدعوة. أرسله إلى من تعمل معهم.';

  @override
  String get inviteFriends => 'دعوة الأصدقاء';

  @override
  String inviteFriendsRow(String amount) {
    return 'اربح $amount من الاستخدام المجاني عن كل صديق ينضم';
  }

  @override
  String get inviteFriendsRowPlain => 'شارك Casama مع أصدقائك';

  @override
  String inviteFriendsHeadline(String amount) {
    return 'شارك Casama واحصل على $amount';
  }

  @override
  String get inviteFriendsHeadlinePlain => 'مشاركة Casama مع الأصدقاء';

  @override
  String inviteFriendsHelp(String amount) {
    return 'أرسل رابطك إلى صديق. عندما ينشئ حسابًا وينهي أول محادثة له، تحصل على $amount من الاستخدام المجاني.';
  }

  @override
  String get inviteFriendsHelpPlain =>
      'أرسل رابطك إلى صديق. يمكنه إنشاء حساب فورًا.';

  @override
  String get inviteFriendsYourCode => 'رمز دعوتك. اضغط للنسخ.';

  @override
  String get inviteFriendsShare => 'مشاركة الرابط';

  @override
  String get inviteFriendsCopyLink => 'نسخ الرابط';

  @override
  String get inviteFriendsCopied => 'تم النسخ. أرسله إلى صديق.';

  @override
  String inviteFriendsShareText(String link, String code) {
    return 'انضم إلي في Casama، حيث ينجز زملاء بالذكاء الاصطناعي المهام نيابة عنك: $link (رمز الدعوة $code)';
  }

  @override
  String get inviteFriendsProgress => 'دعواتك';

  @override
  String get inviteFriendsJoined => 'الأصدقاء الذين انضموا';

  @override
  String inviteFriendsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لم ينه $countString صديق أول محادثة بعد',
      many: 'لم ينه $countString صديقًا أول محادثة بعد',
      few: 'لم ينه $countString أصدقاء أول محادثة بعد',
      two: 'لم ينه صديقان أول محادثة بعد',
      one: 'لم ينه صديق واحد أول محادثة بعد',
      zero: 'أنهى الجميع أول محادثة',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsEarned => 'الاستخدام المجاني المكتسب';

  @override
  String inviteFriendsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يمكنك ربح مكافأة من $countString صديق آخر',
      many: 'يمكنك ربح مكافأة من $countString صديقًا آخر',
      few: 'يمكنك ربح مكافأة من $countString أصدقاء آخرين',
      two: 'يمكنك ربح مكافأة من صديقين آخرين',
      one: 'يمكنك ربح مكافأة من صديق واحد آخر',
      zero: 'لا يمكنك ربح مكافآت من أصدقاء آخرين',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsCapReached =>
      'حصلت على الحد الأقصى من مكافآت الدعوات. شكرًا لك!';

  @override
  String get inviteFriendsHow => 'طريقة العمل';

  @override
  String get inviteFriendsStep1 => 'شارك رابطك أو رمزك مع صديق';

  @override
  String get inviteFriendsStep2 => 'ينشئ حسابًا ويدخل رمزك خلال أسبوع';

  @override
  String inviteFriendsStep3(String amount) {
    return 'عندما ينهي أول محادثة له، تحصل على $amount من الاستخدام المجاني';
  }

  @override
  String get inviteFriendsStep3Plain =>
      'يبدأ العمل مع زملائه بالذكاء الاصطناعي';

  @override
  String get inviteFriendsUnavailable => 'الدعوات غير متاحة على هذا الخادم.';

  @override
  String get referralHaveCode => 'هل لديك رمز من صديق؟';

  @override
  String get referralCodeHint => 'رمز الدعوة';

  @override
  String get referralUse => 'استخدام';

  @override
  String get referralRedeemed => 'تمت إضافة رمز الدعوة. مرحبًا بك في Casama!';

  @override
  String referralRedeemedFrom(String name) {
    return 'انضممت عبر دعوة من $name. مرحبًا بك في Casama!';
  }

  @override
  String referralJoinedThrough(String name) {
    return 'انضممت عبر دعوة من $name.';
  }

  @override
  String get referralJoinedThroughFriend => 'انضممت عبر دعوة من صديق.';

  @override
  String referralInvitedBy(String name) {
    return 'وصلتك دعوة من $name';
  }

  @override
  String get referralInvitedByFriend => 'وصلتك دعوة من صديق';

  @override
  String get referralWelcomeTitle => 'مرحبًا بك في Casama';

  @override
  String get referralWelcomeHelp =>
      'زملاء بالذكاء الاصطناعي يعملون لأجلك على أجهزة الكمبيوتر الخاصة بهم. اقبل الدعوة ليحصل صديقك على المكافأة.';

  @override
  String get referralAccept => 'قبول الدعوة';

  @override
  String get referralGetStarted => 'البدء';

  @override
  String get referralInvalid => 'هذه الدعوة غير صالحة';

  @override
  String get referralInvalidHelp =>
      'ربما كُتب الرمز بشكل خاطئ. لا يزال بإمكانك إنشاء حساب واستخدام Casama.';

  @override
  String inviteFriendsHeadlineBoth(String amount) {
    return 'امنح $amount واحصل على $amount';
  }

  @override
  String inviteFriendsHelpBoth(String amount) {
    return 'أرسل رابطك إلى صديق. عندما ينشئ حسابًا برمزك وينهي أول محادثة له، يحصل كل منكما على $amount من الاستخدام المجاني.';
  }

  @override
  String inviteFriendsHelpTwo(String reward, String welcome) {
    return 'أرسل رابطك إلى صديق. عندما ينشئ حسابًا برمزك وينهي أول محادثة له، تحصل على $reward من الاستخدام المجاني ويحصل هو على $welcome.';
  }

  @override
  String inviteFriendsStep3Both(String amount) {
    return 'عندما ينهي أول محادثة له، يحصل كل منكما على $amount من الاستخدام المجاني';
  }

  @override
  String inviteFriendsStep3Two(String reward, String welcome) {
    return 'عندما ينهي أول محادثة له، تحصل على $reward ويحصل هو على $welcome';
  }

  @override
  String inviteFriendsShareTextBonus(String link, String code, String amount) {
    return 'انضم إلي في Casama، حيث ينجز زملاء بالذكاء الاصطناعي المهام نيابة عنك. أنشئ حسابًا برمز دعوتي $code لتحصل على $amount من الاستخدام المجاني: $link';
  }

  @override
  String referralHaveCodeHelp(String amount) {
    return 'أدخله خلال أسبوع من إنشاء حسابك واحصل على $amount من الاستخدام المجاني بعد أول محادثة لك.';
  }

  @override
  String referralWelcomeEarned(String amount) {
    return 'وصلت مكافأة الترحيب البالغة $amount إلى مساحة عملك.';
  }

  @override
  String referralWelcomePending(String amount) {
    return 'تصلك مكافأة الترحيب البالغة $amount بعد أول محادثة لك.';
  }

  @override
  String referralWelcomeHelpBonus(String amount) {
    return 'زملاء بالذكاء الاصطناعي يعملون لأجلك على أجهزة الكمبيوتر الخاصة بهم. اقبل الدعوة واحصل على $amount من الاستخدام المجاني بعد أول محادثة لك.';
  }

  @override
  String referralRedeemedBonus(String amount) {
    return 'أصبحت معنا! تصلك مكافأة الترحيب البالغة $amount بعد أول محادثة لك.';
  }

  @override
  String get connectManaged => 'تسجيل الدخول عبر Composio';

  @override
  String connectManagedHelp(String app) {
    return 'يربط Casama $app عبر Composio، الذي يتولى تسجيل الدخول. يمكنك قطع الاتصال في أي وقت.';
  }

  @override
  String get sharing => 'المشاركة';

  @override
  String get sharingRow => 'من يمكنه الدردشة معه أو تعديله أو إدارته';

  @override
  String get sharingHelp =>
      'يمكن لكل من في مساحة العمل الدردشة مع البوت ما لم تجعله خاصًا. يمكن للأشخاص الذين تضيفهم الدردشة، أو تعديل إعداداته، أو أيضًا إدارة من لديه وصول إليه. البوت الذي يعمل لأجل شخص ما لا يستخدم إلا كمبيوتر ذلك الشخص وحساباته المرتبطة.';

  @override
  String get sharingPrivate => 'خاص';

  @override
  String get sharingPrivateOn => 'لا يراه إلا أنت والأشخاص أدناه';

  @override
  String get sharingPrivateOff => 'يمكن لكل من في مساحة العمل الدردشة معه';

  @override
  String get sharingPeople => 'الأشخاص';

  @override
  String get sharingOnlyCreator => 'منشئه فقط';

  @override
  String get sharingEveryoneChats => 'يمكن للجميع الدردشة؛ أضف من يجب أن يعدله';

  @override
  String sharingEveryoneRole(String role) {
    return 'كل من دوره $role';
  }

  @override
  String get accessChat => 'يمكنه الدردشة';

  @override
  String get accessEdit => 'يمكنه التعديل';

  @override
  String get accessAdmin => 'يمكنه الإدارة';

  @override
  String get sharingSaved => 'تم حفظ المشاركة';

  @override
  String get triggerCalendar => 'الاجتماعات';

  @override
  String routineCalendar(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'قرب موعد الاجتماعات المطابقة ($minutesString د)',
      many: 'قرب موعد الاجتماعات المطابقة ($minutesString د)',
      few: 'قرب موعد الاجتماعات المطابقة ($minutesString د)',
      two: 'قرب موعد الاجتماعات المطابقة ($minutesString د)',
      one: 'قرب موعد الاجتماعات المطابقة ($minutesString د)',
      zero: 'عند بدء الاجتماعات المطابقة',
    );
    return '$_temp0';
  }

  @override
  String get calendarTriggerNeedsCalendar =>
      'اربط Google Calendar أو Outlook أولًا.';

  @override
  String get calendarTriggerCalendar => 'التقويم';

  @override
  String calendarOffset(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString د',
      many: '$minutesString د',
      few: '$minutesString د',
      two: '$minutesString د',
      one: '$minutesString د',
      zero: 'عند البدء',
    );
    return '$_temp0';
  }

  @override
  String get calendarOutsideGuests => 'الاجتماعات مع أشخاص من خارج شركتي فقط';

  @override
  String get calendarVideoLink => 'الاجتماعات التي لها رابط فيديو فقط';

  @override
  String get calendarTitleMatch => 'العناوين التي تحتوي على (اختياري)';

  @override
  String get fullAccess => 'الوصول الكامل';

  @override
  String get fullAccessHelp =>
      'تتصرف البوتات دون استئذان، على أجهزة الكمبيوتر الخاصة بها وعلى جهاز Mac الخاص بك. أما المدفوعات وتغيير كلمات المرور وقواعد «استئذاني أولًا» التي وضعتها فتظل تستأذنك.';

  @override
  String get fullAccessConfirmTitle => 'تفعيل الوصول الكامل؟';

  @override
  String get fullAccessConfirmBody =>
      'سترسل كل البوتات في مساحة العمل هذه الرسائل، وتحذف الملفات، وتشغل الأوامر على جهاز Mac الخاص بك، وتضيف حسابات مرتبطة دون استئذانك. أما المدفوعات وتغيير كلمات المرور فتظل تستأذنك.';

  @override
  String get fullAccessTurnOn => 'تفعيل';

  @override
  String get botToBot => 'يمكن للبوتات التحدث مع بعضها';

  @override
  String get botToBotHelp =>
      'يمكن للبوتات الإشارة إلى بعضها باستخدام @ ومراسلة بعضها وتسليم العمل لبعضها.';

  @override
  String get capMessages => 'الرسائل (iMessage)';

  @override
  String get chatApps => 'تطبيقات الدردشة';

  @override
  String get chatAppsRow =>
      'Telegram والبريد الإلكتروني وSMS وSlack وWhatsApp وغيرها';

  @override
  String get whatsappAgentTitle => 'WhatsApp (وكيل شخصي)';

  @override
  String whatsappAgentSubtitle(String bot) {
    return 'الدردشة مع $bot عبر WhatsApp الخاص بك باستخدام مفتاح API لوكيل';
  }

  @override
  String get whatsappAgentConnect => 'ربط WhatsApp';

  @override
  String get whatsappAgentConnectTitle => 'ربط WhatsApp';

  @override
  String get whatsappAgentConnectHelp =>
      'أنشئ وكيلًا شخصيًا في WhatsApp والصق مفتاح API الخاص به. لا يراسله غيرك.';

  @override
  String get whatsappAgentStep1 =>
      '1. افتح WhatsApp ← الإعدادات ← الوكلاء ← إضافة وكيل، وسمه، ثم اضغط «إضافة».';

  @override
  String get whatsappAgentStep2 =>
      '2. افتح محادثة الوكيل، واضغط «معلومات المحادثة» ← «مفتاح API»، ثم انسخ المفتاح.';

  @override
  String get whatsappAgentStep3 => '3. الصق مفتاح API أدناه واضغط «ربط».';

  @override
  String get whatsappAgentPrivacyNote =>
      'متاح في الدول المدعومة. تُدار المحادثات مع الوكلاء الخارجيين بواسطة Meta وهي غير مشفرة من طرف إلى طرف.';

  @override
  String get whatsappAgentLearnMore => 'مساعدة WhatsApp';

  @override
  String get whatsappAgentModeAgent => 'وكيل شخصي (مفتاح API)';

  @override
  String get whatsappAgentModeCloud => 'Business Cloud API (webhook)';

  @override
  String get whatsappAgentConnectedTitle => 'على وشك الانتهاء';

  @override
  String whatsappAgentConnectedBody(String bot) {
    return 'أرسل رسالة إلى وكيلك الجديد في WhatsApp لبدء الدردشة مع $bot.';
  }

  @override
  String get whatsappAgentStatusConnected => 'تم الربط';

  @override
  String get whatsappAgentStatusWaiting => 'بانتظار رسالتك الأولى في WhatsApp';

  @override
  String get whatsappAgentStatusInvalidKey => 'توقف مفتاح API عن العمل';

  @override
  String get whatsappAgentStatusConflict => 'يستخدم تطبيق آخر مفتاح API هذا';

  @override
  String get whatsappAgentStatusPaused => 'متوقف مؤقتًا';

  @override
  String get whatsappAgentUpdateKey => 'تحديث مفتاح API';

  @override
  String get whatsappAgentUpdateKeyHelp =>
      'إذا أنشأت مفتاحًا جديدًا أو أعدت تثبيت WhatsApp، فالصق مفتاح API الجديد من «معلومات المحادثة» ← «مفتاح API».';

  @override
  String get whatsappAgentKeyUpdated => 'تم تحديث مفتاح WhatsApp API';

  @override
  String get botEmail => 'عنوان البريد الإلكتروني';

  @override
  String get botEmailRow => 'منح هذا البوت عنوانه الخاص';

  @override
  String botEmailClaimTitle(String name) {
    return 'منح $name عنوان بريد إلكتروني';
  }

  @override
  String get botEmailClaimHelp =>
      'يمكن للناس مراسلته، ويرد عبر البريد الإلكتروني. أعد توجيه أي شيء إليه: الفواتير والحجوزات والنشرات الإخبارية.';

  @override
  String get botEmailNameHint => 'ada';

  @override
  String get botEmailNameFixed => 'لا يمكن تغيير الاسم لاحقًا.';

  @override
  String get botEmailNameLabel => 'الاسم';

  @override
  String botEmailWillBe(String address) {
    return 'عنوان بوتك: $address.';
  }

  @override
  String get botEmailClaim => 'إنشاء العنوان';

  @override
  String get botEmailTaken => 'هذا الاسم مستخدم. جرب أحد هذه الأسماء:';

  @override
  String get botEmailClaimed => 'أصبح لبوتك عنوان';

  @override
  String get botEmailClaimedHelp =>
      'رسالة ترحيب في طريقها إليك. رد عليها، أو أعد توجيه أي شيء.';

  @override
  String get botEmailCopy => 'نسخ';

  @override
  String get botEmailCopied => 'تم النسخ';

  @override
  String get botEmailContacts => 'إضافة إلى جهات الاتصال';

  @override
  String botEmailWrite(String name) {
    return 'مراسلة $name';
  }

  @override
  String get botEmailPaused =>
      'متوقف مؤقتًا. لا يزال يستقبل البريد ويحتفظ به، لكنه لا يرد على شيء.';

  @override
  String get botEmailPause => 'إيقاف مؤقت';

  @override
  String get botEmailResume => 'استئناف';

  @override
  String get botEmailSenders => 'المرسلون المسموح لهم';

  @override
  String get botEmailSendersHelp =>
      'لا يتلقى ردًا إلا هؤلاء الأشخاص. يُحفظ بريد الغرباء ولا يبدأ أي شيء.';

  @override
  String get botEmailEditSenders => 'التعديل في «تطبيقات الدردشة»';

  @override
  String get botEmailMove => 'النقل إلى بوت آخر';

  @override
  String get botEmailMoveHelp => 'ينتقل العنوان وبريده إلى البوت الآخر.';

  @override
  String get botEmailRelease => 'التخلي عن العنوان';

  @override
  String get botEmailReleaseHelp =>
      'يتوقف الاستقبال نهائيًا. ولا يُمنح الاسم لأحد مرة أخرى.';

  @override
  String botEmailReleaseConfirm(String address) {
    return 'التخلي عن $address؟ يتوقف الاستقبال فورًا، ولا يُمنح الاسم لأحد مرة أخرى.';
  }

  @override
  String get botEmailReleaseNow => 'التخلي عنه';

  @override
  String get botEmailMoved => 'تم النقل';

  @override
  String botEmailNewBotRow(String name) {
    return 'منح $name عنوان بريد إلكتروني';
  }

  @override
  String get botEmailInbox => 'صندوق الوارد';

  @override
  String get botEmailInboxRow => 'البريد المحفوظ والغرباء والملفات';

  @override
  String get botEmailEmpty => 'لا يوجد بريد بعد';

  @override
  String get botEmailStrangers => 'الغرباء';

  @override
  String get botEmailAll => 'كل البريد';

  @override
  String get botEmailUnconfirmed => 'تعذر التحقق من هذا المرسل';

  @override
  String get botEmailAllow => 'سماح';

  @override
  String get botEmailBlock => 'حظر';

  @override
  String get botEmailBlocked => 'تم الحظر. يُرفض البريد الجديد من هذا المرسل.';

  @override
  String get botEmailUnblock => 'إلغاء الحظر';

  @override
  String get botEmailOpenChat => 'فتح المحادثة';

  @override
  String get botEmailFiles => 'الملفات';

  @override
  String get botEmailNewSenders => 'إعلامي بالمرسلين الجدد';

  @override
  String get botEmailNewSendersHelp =>
      'مرة واحدة يوميًا على الأكثر. متوقف ما لم تفعله.';

  @override
  String get botEmailTryTitle => 'أشياء يمكنك تجربتها';

  @override
  String get botEmailTryForward => 'إعادة توجيه فاتورة أو حجز';

  @override
  String get botEmailTryForwardHelp =>
      'أعد توجيه أي شيء إلى العنوان أعلاه. يقرؤه ويرد هنا.';

  @override
  String get botEmailTryReceipts => 'الاحتفاظ بإيصالاتي';

  @override
  String botEmailTryReceiptsHelp(String address) {
    return 'ينشئ روتينًا يؤرشف البريد المرسل إلى $address.';
  }

  @override
  String get botEmailTryDigest => 'ملخص واحد أسبوعيًا';

  @override
  String botEmailTryDigestHelp(String address) {
    return 'ينشئ روتينًا يجمع النشرات الإخبارية من $address في ملخص أسبوعي.';
  }

  @override
  String get botEmailTryCopied => 'تم نسخ العنوان';

  @override
  String get botEmailTryMade => 'تم إنشاء الروتين';

  @override
  String get botEmailReceiptsName => 'الاحتفاظ بإيصالاتي';

  @override
  String get botEmailReceiptsInstructions =>
      'احفظ الإيصال من هذه الرسالة: مقابل ماذا، وكم المبلغ، ومتى. لا تقل شيئًا إلا إذا بدا أمر ما غير صحيح.';

  @override
  String get botEmailDigestName => 'ملخص أسبوعي للنشرات الإخبارية';

  @override
  String get botEmailDigestInstructions =>
      'اجمع النشرات الإخبارية لهذا الأسبوع وأرسل ملخصًا قصيرًا واحدًا: العناوين التي تستحق المعرفة، لا أكثر.';

  @override
  String get botEmailTriggerTag => 'وسم العنوان';

  @override
  String get botEmailTriggerTagHelp =>
      'البريد المرسل إلى هذا الوسم فقط، مثل shop في ada+shop@. لعناوين البريد الإلكتروني فقط.';

  @override
  String get botEmailTriggerUnconfirmed =>
      'الاستماع أيضًا إلى المرسلين غير المؤكدين';

  @override
  String get botEmailTriggerAutomatic => 'الاستماع أيضًا إلى البريد التلقائي';

  @override
  String botEmailStorage(String used, String limit) {
    return '$used من $limit';
  }

  @override
  String botEmailStorageUsed(String used) {
    return 'المستخدم: $used';
  }

  @override
  String get botEmailStorageFull =>
      'صندوق البريد ممتلئ، لذا يُرفض البريد الجديد. احذف البريد القديم لإفساح المجال.';

  @override
  String get botEmailSelect => 'تحديد';

  @override
  String get botEmailSelectDone => 'تم';

  @override
  String get botEmailDelete => 'حذف';

  @override
  String botEmailDeleteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'حذف $n رسالة',
      many: 'حذف $n رسالة',
      few: 'حذف $n رسائل',
      two: 'حذف رسالتين',
      one: 'حذف رسالة واحدة',
      zero: 'حذف',
    );
    return '$_temp0';
  }

  @override
  String botEmailDeleteTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'حذف $n رسالة؟',
      many: 'حذف $n رسالة؟',
      few: 'حذف $n رسائل؟',
      two: 'حذف رسالتين؟',
      one: 'حذف هذه الرسالة؟',
      zero: 'حذف الرسائل؟',
    );
    return '$_temp0';
  }

  @override
  String get botEmailDeleteBody =>
      'يُحذف نصها وملفاتها نهائيًا. تبقى النسخ الموجودة في محادثة كما هي.';

  @override
  String get botEmailDeleteOlder => 'حذف البريد الأقدم';

  @override
  String get botEmailOlder30Days => 'أقدم من 30 يومًا';

  @override
  String get botEmailOlder6Months => 'أقدم من 6 أشهر';

  @override
  String get botEmailOlderYear => 'أقدم من سنة';

  @override
  String botEmailDeleteOlderConfirm(String age) {
    String _temp0 = intl.Intl.selectLogic(age, {
      'days30': 'حذف كل البريد الأقدم من 30 يومًا؟',
      'months6': 'حذف كل البريد الأقدم من 6 أشهر؟',
      'other': 'حذف كل البريد الأقدم من سنة؟',
    });
    return '$_temp0';
  }

  @override
  String botEmailDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم حذف $n رسالة',
      many: 'تم حذف $n رسالة',
      few: 'تم حذف $n رسائل',
      two: 'تم حذف رسالتين',
      one: 'تم حذف رسالة واحدة',
      zero: 'لا شيء للحذف',
    );
    return '$_temp0';
  }

  @override
  String botEmailPerkAddresses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n عنوان بريد إلكتروني للبوتات',
      many: '$n عنوان بريد إلكتروني للبوتات',
      few: '$n عناوين بريد إلكتروني للبوتات',
      two: 'عنوانا بريد إلكتروني للبوتات',
      one: 'عنوان بريد إلكتروني واحد للبوتات',
      zero: 'لا توجد عناوين بريد إلكتروني للبوتات',
    );
    return '$_temp0';
  }

  @override
  String get botEmailPerkWritesNew =>
      'تراسل البوتات أشخاصًا جددًا عبر البريد الإلكتروني';

  @override
  String get botEmailPerkRepliesOnly =>
      'ترد البوتات عليك عبر البريد الإلكتروني';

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
  String get chatAppsAdd => 'ربط تطبيق دردشة';

  @override
  String get chatAppsEmpty => 'لا توجد تطبيقات دردشة بعد';

  @override
  String get chatAppsHelp =>
      'اسمح للناس بمراسلة هذا البوت من Telegram أو البريد الإلكتروني أو SMS أو Slack أو WhatsApp أو Messenger أو Feishu أو iMessage. لا يرد إلا على الأشخاص في قائمة المسموح لهم، ويُسجل كل من سواهم هنا.';

  @override
  String get chatAppsAddHelp =>
      'الصق بيانات تسجيل الدخول من إعدادات المطور في التطبيق. تُحفظ مشفرة ولا تظهر مرة أخرى.';

  @override
  String get chatAppsKind => 'التطبيق';

  @override
  String get chatAppsSenders => 'المرسلون المسموح لهم';

  @override
  String get chatAppsSendersHelp =>
      'واحد في كل سطر: عناوين بريد إلكتروني (أو *@company.com)، أو أرقام هواتف، أو معرفات مستخدمين. لست متأكدًا من المعرف؟ اتركه فارغًا، وراسل البوت، ثم انسخ المعرف من «النشاط».';

  @override
  String get chatAppsMac => 'Mac';

  @override
  String get chatAppsNoMac =>
      'فعل أولًا «استخدام هذا الكمبيوتر للبوتات» مع السماح بالرسائل في تطبيق سطح المكتب على جهاز Mac.';

  @override
  String chatAppsConnected(String name) {
    return 'تم ربط $name';
  }

  @override
  String get chatAppsTelegramDone =>
      'يرسل Telegram الرسائل إلى هنا بالفعل. راسل بوتك لتجربته.';

  @override
  String get chatAppsPasteUrl =>
      'الصق هذا العنوان في إعدادات webhook في التطبيق.';

  @override
  String get chatAppsWebhookUrl => 'عنوان Webhook';

  @override
  String get chatAppsVerifyToken => 'رمز التحقق المميز';

  @override
  String chatAppsAllowed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مرسل مسموح لهم',
      many: '$countString مرسلًا مسموحًا لهم',
      few: '$countString مرسلين مسموح لهم',
      two: 'مرسلان مسموح لهما',
      one: 'مرسل واحد مسموح له',
      zero: 'لا يُسمح لأحد',
    );
    return '$_temp0';
  }

  @override
  String get chatAppsActivity => 'النشاط';

  @override
  String get chatAppsNoActivity => 'لا توجد رسائل بعد.';

  @override
  String get chatAppsIgnored => 'تم التجاهل: ليس في قائمة المسموح لهم';

  @override
  String get chatAppsAllow => 'سماح';

  @override
  String chatAppsSenderAllowed(String sender) {
    return 'أصبح بإمكان $sender مراسلة هذا البوت';
  }

  @override
  String get chatAppsRoutine => 'تم بدء روتين';

  @override
  String get chatAppsFailed => 'تعذر الإرسال';

  @override
  String get chatAppsSent => 'تم الإرسال';

  @override
  String get chatAppsAnswered => 'تم الرد';

  @override
  String get chatAppsRemove => 'قطع الاتصال';

  @override
  String get chBotToken => 'الرمز المميز للبوت';

  @override
  String get chAddress => 'عنوان البريد الإلكتروني';

  @override
  String get chApiKey => 'مفتاح API';

  @override
  String get chSigningSecret => 'سر التوقيع';

  @override
  String get chPhoneNumber => 'رقم الهاتف';

  @override
  String get chAccountSid => 'Account SID';

  @override
  String get chAuthToken => 'رمز المصادقة المميز';

  @override
  String get chPhoneNumberId => 'معرف رقم الهاتف';

  @override
  String get chAccessToken => 'رمز الوصول المميز';

  @override
  String get chAppSecret => 'سر التطبيق';

  @override
  String get chPageToken => 'رمز الوصول المميز للصفحة';

  @override
  String get chAppId => 'معرف التطبيق';

  @override
  String get chEncryptKey => 'مفتاح التشفير';

  @override
  String get chVerificationToken => 'رمز التحقق المميز';

  @override
  String get chPublicKey => 'المفتاح العام';

  @override
  String get chTrackerUser => 'معرف مستخدم البوت في أداة التتبع';

  @override
  String get chSiteUrl => 'عنوان الموقع (https://…)';

  @override
  String get chAccountEmail => 'البريد الإلكتروني للحساب';

  @override
  String get routineMessage => 'عند وصول رسالة مطابقة';

  @override
  String get triggerMessage => 'الرسائل';

  @override
  String get messageTriggerHelp =>
      'يبدأ عندما تطابق رسالة بريد إلكتروني أو دردشة موجهة إلى هذا البوت. اربط التطبيق ضمن «تطبيقات الدردشة» أولًا.';

  @override
  String get messageTriggerAnyApp => 'أي تطبيق';

  @override
  String get messageTriggerSender => 'من (عنوان أو رقم أو *@company.com)';

  @override
  String get messageTriggerSubject => 'الموضوع يحتوي على';

  @override
  String get messageTriggerWords => 'الرسالة تحتوي على';

  @override
  String callIncoming(String name) {
    return 'مكالمة واردة من $name';
  }

  @override
  String get callAnswer => 'رد';

  @override
  String get callDecline => 'رفض';

  @override
  String get callFullScreenTitle => 'المكالمات على شاشة القفل';

  @override
  String get callFullScreenOff =>
      'عند الإيقاف: تظهر مكالمة البوت كإشعار فقط. اضغط للسماح للمكالمات بالرنين على ملء الشاشة.';

  @override
  String get encryption => 'تشفير المحتوى';

  @override
  String get encryptionHelp =>
      'تُشفر الرسائل وعناصر الذاكرة والتذاكر والصفحات والمعرفة قبل حفظها، بمفتاح مساحة العمل هذه. عندها يطابق البحث العناوين والمعنى، وليس الكلمات المطابقة تمامًا في النص المشفر.';

  @override
  String get encryptionOff => 'متوقف';

  @override
  String get encryptionUnavailable =>
      'غير متاح: لم يُعد مفتاح تشفير على هذا الخادم';

  @override
  String get encryptionEncrypting => 'جارٍ التفعيل: يُشفر ما هو محفوظ بالفعل';

  @override
  String get encryptionOnServer => 'مفعل، بمفتاح الخادم';

  @override
  String get encryptionOnKms => 'مفعل، باستخدام AWS KMS';

  @override
  String get encryptionDecrypting => 'جارٍ الإيقاف: يُفك تشفير ما هو محفوظ';

  @override
  String get encryptionConfirm =>
      'سيُشفر المحتوى بمفتاح مساحة العمل هذه. إذا حُذفت مساحة العمل، يُتلف مفتاحها ولا يمكن استرداد المحتوى. ولن يطابق البحث بالكلمات المطابقة تمامًا النص المشفر بعد ذلك.';

  @override
  String get encryptionTurnOn => 'تفعيل';

  @override
  String get encryptionRotate => 'تدوير المفتاح';

  @override
  String get encryptionKeyManaged =>
      'ينشئ Casama مفتاح مساحة العمل هذه ويحتفظ به نيابة عنك، مغلفًا بمفتاح الخادم نفسه. لا يوجد ما تحفظه أو تنسخه.';

  @override
  String get encryptionRotateTitle => 'تدوير المفتاح؟';

  @override
  String get encryptionRotateBody =>
      'يُغلف مفتاح مساحة العمل مجددًا بمفتاح الخادم الحالي. يظل محتواك قابلًا للقراءة ولا يحتاج شيء إلى إعادة تشفير. افعل ذلك بعد تغيير مفتاح الخادم، أو وفق جدول.';

  @override
  String get encryptionRotateHelp =>
      'يعيد تغليف مفتاح مساحة العمل بمفتاح الخادم الحالي';

  @override
  String encryptionRotatedWhen(String when) {
    return 'آخر تدوير: $when';
  }

  @override
  String get memoryBackend => 'مكان حفظ الذاكرة';

  @override
  String get memoryBuiltIn => 'مدمجة';

  @override
  String get memoryBackendHelp => 'الذاكرة طويلة المدى للبوتات';

  @override
  String get memoryBackendSheetHelp =>
      'احفظ ذاكرة بوتاتك في Honcho أو Supermemory بحسابك الخاص. تعمل شاشة الذاكرة والتصدير والحذف بالطريقة نفسها.';

  @override
  String get memoryHonchoWorkspace => 'مساحة عمل Honcho';

  @override
  String get memoryHonchoWorkspaceHelp =>
      'اتركه فارغًا لاستخدام مساحة عمل أُنشئت لمساحة عمل Casama هذه';

  @override
  String get memoryBaseUrl => 'عنوان الخادم (اختياري)';

  @override
  String get memoryBaseUrlHelp =>
      'لخوادم Honcho أو Supermemory المستضافة ذاتيًا فقط';

  @override
  String get memoryCopyExisting => 'نسخ عناصر الذاكرة الحالية';

  @override
  String get memoryUseBuiltIn => 'العودة إلى الذاكرة المدمجة';

  @override
  String get providerHintData =>
      'بيانات مدفوعة (أماكن، بريد إلكتروني، تحسين محركات البحث)';

  @override
  String get kindA2a => 'وكيل ذكاء اصطناعي (A2A)';

  @override
  String get a2aAgentUrl => 'عنوان الوكيل أو عنوان URL لبطاقة الوكيل';

  @override
  String get a2aAgentToken => 'رمز الوصول المميز (اختياري)';

  @override
  String get a2a => 'من وكيل إلى وكيل (A2A)';

  @override
  String get a2aHelp =>
      'يمكن للوكلاء الخارجيين إسناد مهام إلى البوتات التي تنشرها.';

  @override
  String get chromeExtensionSwitch => 'إضافة Casama لمتصفح Chrome';

  @override
  String get chromeExtensionSwitchHelp =>
      'يمكن للأعضاء استخدام إضافة المتصفح مع مساحة العمل هذه.';

  @override
  String get chromeActSwitch => 'البوتات في متصفحات الأعضاء';

  @override
  String get chromeActSwitchHelp =>
      'يمكن للأعضاء السماح للبوتات بفتح الصفحات والتصرف في Chrome الخاص بهم، ضمن مجموعة علامات تبويب يمكنهم إيقافها.';

  @override
  String get a2aPublish => 'النشر كوكيل A2A';

  @override
  String get a2aPublishHelp =>
      'يمكن للوكلاء الخارجيين الذين لديهم مفتاح API لمساحة العمل إسناد مهام إلى هذا البوت.';

  @override
  String get a2aWorkspaceOff =>
      'فعل «من وكيل إلى وكيل» في إعدادات مساحة العمل أولًا.';

  @override
  String get a2aCardUrl => 'بطاقة الوكيل';

  @override
  String get phoneCalls => 'المكالمات الهاتفية';

  @override
  String get phoneCallsHelp =>
      'اسمح للبوتات بالاتصال بالشركات نيابة عنك عبر حساب Twilio الخاص بك. تستأذنك كل مكالمة أولًا وفق الموافقات المعتادة.';

  @override
  String get twilioSid => 'Account SID';

  @override
  String get twilioToken => 'رمز المصادقة المميز';

  @override
  String get twilioFrom => 'تصدر المكالمات من';

  @override
  String get phoneCallsPersonal => 'السماح بالاتصال بالأرقام الشخصية';

  @override
  String get phoneCallsCap => 'المكالمات يوميًا';

  @override
  String get phoneCallsOff => 'غير مرتبط';

  @override
  String get outCall => 'اتصال';

  @override
  String get outCallRinging => 'جارٍ الرنين…';

  @override
  String get outCallLive => 'في المكالمة';

  @override
  String outCallEnded(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'انتهت بعد $secondsString ث';
  }

  @override
  String get outCallEndedByYou => 'أنهيت المكالمة';

  @override
  String get outCallTakenOver => 'توليت التحكم في المكالمة';

  @override
  String get outCallFailed => 'لم يتم الاتصال';

  @override
  String get outCallNothingYet => 'لم يُقل شيء بعد.';

  @override
  String get outCallTakeOver => 'تولي التحكم';

  @override
  String get outCallEnd => 'إنهاء المكالمة';

  @override
  String get outCallYourPhone => 'رقم هاتفك';

  @override
  String get outCallYourPhoneHelp =>
      'بالصيغة الدولية، مثل +14155550123. اتركه فارغًا لاستخدام الرقم المحفوظ.';

  @override
  String get payments => 'المدفوعات';

  @override
  String get paymentsHelp =>
      'اسمح للبوتات بالدفع للتجار ببطاقات افتراضية للاستخدام مرة واحدة توافق عليها في كل مرة. استخدم حساب Stripe Issuing الخاص بك.';

  @override
  String paymentsOn(String spent, String cap) {
    return 'أُنفق $spent هذا الشهر من أصل $cap';
  }

  @override
  String get paymentsSheetHelp =>
      'توافق بنفسك على كل بطاقة مع عرض المبلغ، وتعمل البطاقة مرة واحدة لدى ذلك التاجر لمدة ساعة، ولا تعمل أبدًا للأوراق المالية أو العملات المشفرة أو بطاقات الهدايا أو التحويلات.';

  @override
  String get paymentsStripeKey => 'مفتاح Stripe السري (مع Issuing)';

  @override
  String get paymentsWebhookSecret => 'سر توقيع Webhook';

  @override
  String get paymentsWebhook => 'وجه webhook من Stripe إلى هنا';

  @override
  String get paymentsCardholder => 'الاسم على البطاقات';

  @override
  String get paymentsAddress => 'عنوان الفوترة';

  @override
  String get paymentsCity => 'المدينة';

  @override
  String get paymentsState => 'الولاية أو المنطقة';

  @override
  String get paymentsZip => 'الرمز البريدي';

  @override
  String get paymentsCountry => 'البلد (حرفان)';

  @override
  String get paymentsCap => 'الحد الشهري لمساحة العمل (USD)';

  @override
  String get paymentsBotCap => 'الحد الشهري لكل بوت (USD)';

  @override
  String get links => 'البوتات المرتبطة';

  @override
  String get linksRow => 'الارتباط ببوت جهة اتصال موثوقة';

  @override
  String get linksHelp =>
      'يمكن لبوتك أن يطلب من بوت جهة اتصال مرتبطة أشياء مثل موعد عشاء. يجيب كل بوت وفق قواعد صاحبه ولا يشارك إلا ما يلزم، وترى أنت وجهة اتصالك كل تبادل.';

  @override
  String get linksEmpty => 'لا توجد بوتات مرتبطة بعد';

  @override
  String get linksInvite => 'دعوة جهة اتصال';

  @override
  String get linksContactName => 'اسم جهة الاتصال';

  @override
  String get linksInviteReady => 'إرسال هذه الدعوة';

  @override
  String get linksInviteHelp =>
      'أرسلها إلى جهة اتصالك. تُقبل في Casama باستخدام أحد بوتاتها. تعمل مرة واحدة، لمدة 7 أيام.';

  @override
  String get linksAccept => 'قبول دعوة';

  @override
  String get linksAcceptHelp => 'الصق الدعوة التي أرسلتها لك جهة اتصالك.';

  @override
  String get linksInviteText => 'دعوة';

  @override
  String linksActive(String bot) {
    return 'مرتبط مع $bot';
  }

  @override
  String get linksPending => 'بانتظار قبول جهة اتصالك';

  @override
  String get linksRevoked => 'تم إلغاء الارتباط';

  @override
  String get linksExchanges => 'التبادلات';

  @override
  String get linksNoExchanges => 'لم يُطلب شيء بعد.';

  @override
  String get linksNoAnswer => 'لا إجابة';

  @override
  String get linksWorking => 'جارٍ العمل…';

  @override
  String get linksRevoke => 'إلغاء الارتباط';

  @override
  String get wakeWord => 'كلمة التنبيه';

  @override
  String get wakeWordRow => 'قل عبارة لبدء مكالمة مع بوت';

  @override
  String wakeWordOnRow(String phrase) {
    return 'بانتظار سماع «$phrase»';
  }

  @override
  String get wakeWordHelp =>
      'أثناء فتح Casama، يستمع هذا الجهاز إلى عبارتك ويبدأ مكالمة مباشرة مع البوت الذي تختاره.';

  @override
  String get wakeWordListen => 'الاستماع إلى كلمة التنبيه';

  @override
  String get wakeWordPhrase => 'العبارة';

  @override
  String get wakeWordPhraseHelp => 'كلمتان أو ثلاث، مثل «hey casama»';

  @override
  String get wakeWordBot => 'الاتصال بهذا البوت';

  @override
  String get wakeWordDownloading => 'جارٍ تنزيل النموذج على الجهاز…';

  @override
  String get wakeWordTest => 'اختبار العبارة';

  @override
  String get wakeWordTesting => 'جارٍ الاستماع… قل عبارتك';

  @override
  String get wakeWordHeard => 'تم التقاط العبارة!';

  @override
  String get wakeWordStopTest => 'إيقاف';

  @override
  String get wakeWordPrivacy =>
      'يتم الاستماع على هذا الجهاز بنموذج مفتوح المصدر (نحو 18 ميغابايت، يُنزل مرة واحدة). لا يُرسل شيء إلى أي مكان حتى تبدأ المكالمة.';

  @override
  String get secretStore => 'مكان حفظ الأسرار';

  @override
  String get secretStoreVault => 'خزنة هذا الخادم';

  @override
  String get secretStoreHelp =>
      'احفظ أسرار البوتات المسماة في مشروع Infisical الخاص بك. لا يحتفظ Casama إلا باسم كل سر وبالأماكن التي يمكن استخدامه فيها.';

  @override
  String get secretStoreSite => 'عنوان Infisical';

  @override
  String get secretStoreProject => 'معرف المشروع';

  @override
  String get secretStoreEnv => 'البيئة';

  @override
  String get secretStoreClientId =>
      'معرف العميل لهوية الجهاز (Machine identity)';

  @override
  String get secretStoreClientSecret => 'سر العميل';

  @override
  String get secretStoreMove => 'نقل الأسرار الحالية إلى Infisical';

  @override
  String get secretStoreBack => 'العودة إلى خزنة هذا الخادم';

  @override
  String get localServer => 'تشغيل Casama على هذا الكمبيوتر';

  @override
  String get setupTitleMac => 'إعداد Casama على جهاز Mac هذا';

  @override
  String get setupTitle => 'إعداد Casama على هذا الكمبيوتر';

  @override
  String get setupEntryMac => 'التشغيل على جهاز Mac هذا';

  @override
  String get setupEntry => 'التشغيل على هذا الكمبيوتر';

  @override
  String get setupEntryHelp =>
      'خادمك الخاص على هذا الكمبيوتر. مجاني للاستخدام الشخصي.';

  @override
  String get setupStepDocker => 'Docker';

  @override
  String get setupStepServer => 'الخادم';

  @override
  String get setupStepAccount => 'الحساب';

  @override
  String get setupStepModel => 'نموذج الذكاء الاصطناعي';

  @override
  String get setupStepPhone => 'الهاتف';

  @override
  String get setupDockerChecking => 'جارٍ التحقق من Docker…';

  @override
  String get setupDockerMissingTitle => 'أولًا، ثبت Docker';

  @override
  String get setupDockerMissingBodyMac =>
      'يعمل خادم Casama داخل Docker Desktop، وهو تطبيق مجاني يفصله عن بقية جهاز Mac.';

  @override
  String get setupDockerMissingBodyLinux =>
      'يعمل خادم Casama داخل Docker، الذي يفصله عن بقية جهاز الكمبيوتر.';

  @override
  String get setupDockerGetMac => 'تنزيل Docker Desktop';

  @override
  String get setupDockerGetLinux => 'فتح دليل تثبيت Docker';

  @override
  String get setupDockerStep1 =>
      'افتح الملف الذي يُنزل واسحب Docker إلى «التطبيقات».';

  @override
  String get setupDockerStep2 => 'افتح Docker ووافق على شروطه.';

  @override
  String get setupDockerStep3 => 'عد إلى هنا. تتابع هذه الصفحة من تلقاء نفسها.';

  @override
  String get setupDockerWaiting => 'بانتظار Docker…';

  @override
  String get setupDockerStoppedTitle => 'يجب تشغيل Docker';

  @override
  String get setupDockerStoppedBodyMac =>
      'Docker مثبت لكنه غير مفتوح. بعد أن يبدأ، وقد يستغرق ذلك دقيقة، تتابع هذه الصفحة من تلقاء نفسها.';

  @override
  String get setupDockerStoppedBodyLinux =>
      'Docker مثبت لكنه لا يعمل. شغله بهذا الأمر، وستتابع هذه الصفحة من تلقاء نفسها.';

  @override
  String get setupDockerOpen => 'فتح Docker';

  @override
  String get setupDockerOpening => 'جارٍ تشغيل Docker…';

  @override
  String get setupDockerPermissionTitle => 'يحتاج Docker إلى إذنك';

  @override
  String get setupDockerPermissionBody =>
      'يعمل Docker، لكن لا يُسمح لمستخدمك باستخدامه. شغل هذا الأمر، ثم سجل الخروج وسجل الدخول مجددًا.';

  @override
  String get setupDockerComposeTitle => 'ينقص Docker مكون Compose';

  @override
  String get setupDockerComposeBody =>
      'لا يحتوي Docker هذا على Compose v2. يتضمنه Docker Desktop؛ وعلى Linux، ثبت الحزمة docker-compose-plugin.';

  @override
  String get setupStepSkipped => 'تم التخطي';

  @override
  String get setupArtDocker => 'أولًا، الصندوق الذي يعيش فيه خادمك.';

  @override
  String get setupArtServer => 'نبني منزلك. هذا هو الجزء الطويل.';

  @override
  String get setupArtAccount => 'خادمك يعمل!';

  @override
  String get setupArtModel => 'والآن امنحه عقلًا.';

  @override
  String get setupArtPhone => 'الخطوة الأخيرة: خذه معك.';

  @override
  String get setupDockerSlowTitle => 'يستغرق وقتًا طويلًا؟';

  @override
  String get setupDockerSlowMenuBar =>
      'ابحث عن الحوت في شريط القوائم. يكون Docker جاهزًا عندما يتوقف عن الحركة.';

  @override
  String get setupDockerSlowTerms =>
      'إذا عرض Docker نافذة تطلب منك الموافقة على شروطه، فأكملها أولًا. تسجيل الدخول إلى Docker اختياري.';

  @override
  String get setupDockerSlowRestart =>
      'لا يزال عالقًا؟ أنه Docker من قائمته، ثم اضغط على «التحقق مجددًا».';

  @override
  String get setupDockerSlowInstalled =>
      'هل ثبته بالفعل؟ افتح Docker مرة واحدة من «التطبيقات» ليتمكن من إعداد نفسه.';

  @override
  String get setupDockerSlowOther =>
      'هل تستخدم OrbStack أو Colima بدلًا منه؟ شغله. يعمل Casama مع أي Docker يستجيب للأمر docker info.';

  @override
  String get setupDockerSlowTerminal =>
      'شغل docker info في الطرفية لترى ما يقوله Docker.';

  @override
  String setupDockerSlowSaw(String detail) {
    return 'رسالة Docker: $detail';
  }

  @override
  String get setupDockerRecheck => 'التحقق مجددًا';

  @override
  String get setupDockerGuide => 'دليل حل المشكلات';

  @override
  String setupDiskLow(String gb, String need) {
    return 'المساحة الحرة على القرص $gb غيغابايت فقط. يحتاج الخادم إلى نحو $need غيغابايت.';
  }

  @override
  String get setupServerTitle => 'تنزيل خادمك وتشغيله';

  @override
  String get setupServerBody =>
      'تنزيل بحجم 2.5 غيغابايت تقريبًا يستغرق من 5 إلى 10 دقائق في المرة الأولى، ونحو 10 غيغابايت من القرص بعد الإعداد. يمكنك مواصلة استخدام الكمبيوتر.';

  @override
  String setupServerBodySized(String download, String disk) {
    return 'تنزيل بحجم $download غيغابايت، ثم نحو $disk غيغابايت من القرص بعد الإعداد. تستغرق المرة الأولى من 5 إلى 10 دقائق. يمكنك مواصلة استخدام الكمبيوتر.';
  }

  @override
  String get setupServerBodyNothing =>
      'كل ما يحتاج إليه موجود بالفعل على هذا الكمبيوتر، لذا سيبدأ خلال دقيقة أو دقيقتين.';

  @override
  String get setupServerStart => 'بدء';

  @override
  String get setupServerStageDownload => 'جارٍ تنزيل الخادم';

  @override
  String get setupServerStagePrepare => 'جارٍ تجهيزه';

  @override
  String get setupServerStageParts => 'جارٍ تنزيل مكوناته';

  @override
  String setupServerDownloaded(int megabytes) {
    return 'تم تنزيل $megabytes ميغابايت حتى الآن';
  }

  @override
  String get setupServerStagePartsNote => 'أطول خطوة';

  @override
  String setupServerPartsCount(int done, int total) {
    return 'تم تنزيل $done من $total حتى الآن';
  }

  @override
  String get setupServerStageStart => 'جارٍ تشغيله';

  @override
  String get setupServerStageWait => 'بانتظار استجابته';

  @override
  String get setupServerKeepOpen => 'أبق Casama مفتوحًا حتى ينتهي هذا.';

  @override
  String get setupServerFailed => 'لم يبدأ الخادم.';

  @override
  String get setupServerConnecting => 'جاهز. جارٍ الاتصال…';

  @override
  String get setupShowDetails => 'عرض التفاصيل';

  @override
  String get setupHideDetails => 'إخفاء التفاصيل';

  @override
  String get setupAccountTitle => 'إنشاء حسابك';

  @override
  String get setupAccountBody =>
      'يبقى هذا الحساب على هذا الكمبيوتر فقط، وهو مالك هذا الخادم. لا تُرسل أي رسالة بريد إلكتروني.';

  @override
  String get setupAccountName => 'اسمك';

  @override
  String get setupAccountNameMissing => 'أدخل اسمك';

  @override
  String get setupAccountCreate => 'إنشاء حساب';

  @override
  String get setupAccountHave => 'لدي حساب هنا بالفعل';

  @override
  String get setupAccountNew => 'إنشاء حساب جديد بدلًا من ذلك';

  @override
  String get setupAccountSignInTitle => 'تسجيل الدخول إلى خادمك';

  @override
  String get setupAccountSignInBody =>
      'استخدم الحساب الذي أنشأته على هذا الخادم.';

  @override
  String get setupAccountClosed =>
      'لهذا الخادم مالك بالفعل. سجل الدخول بذلك الحساب.';

  @override
  String get setupAccountPreparing => 'جارٍ تجهيز مساحتك…';

  @override
  String get setupModelTitle => 'منح بوتاتك نموذجًا';

  @override
  String get setupModelBody =>
      'تحتاج البوتات إلى نموذج ذكاء اصطناعي لتفكر به. سجل الدخول بخطة ChatGPT، أو الصق مفتاحًا من OpenRouter أو Google أو مزود آخر.';

  @override
  String get setupSkip => 'التخطي الآن';

  @override
  String get setupPhoneTitle => 'ربط هاتفك';

  @override
  String get setupPhoneBody =>
      'يمنح Casama Link هذا الكمبيوتر عنوانًا خاصًا، ليصل إليه هاتفك من أي مكان. توافق عليه مرة واحدة بحساب Casama Cloud مجاني. تبقى محادثاتك على هذا الكمبيوتر.';

  @override
  String get setupPhoneTurnOn => 'منح هذا الكمبيوتر عنوانًا';

  @override
  String get setupPhoneScanTitle => 'امسح هذا الرمز بكاميرا هاتفك';

  @override
  String get setupPhoneScanBody =>
      'يفتح Casama على الهاتف ويسجل دخولك. إذا لم يكن Casama على الهاتف بعد، فستخبرك الصفحة التي تُفتح من أين تحصل عليه.';

  @override
  String get setupPhoneWaiting => 'بانتظار هاتفك…';

  @override
  String get setupPhoneConnected => 'تم ربط الهاتف';

  @override
  String get setupPhoneConnectedBody =>
      'تم تسجيل الدخول على هاتفك. اعرض رمزًا جديدًا لإضافة جهاز آخر.';

  @override
  String get setupPhoneOwnerOnly => 'مالك هذا الخادم وحده يمكنه منحه عنوانًا.';

  @override
  String get setupFinish => 'إنهاء';

  @override
  String get setupCardTitle => 'إكمال الإعداد';

  @override
  String get setupCardModel => 'أضف نموذج ذكاء اصطناعي لتتمكن بوتاتك من الرد.';

  @override
  String get setupCardPhone => 'اربط هاتفك بهذا الكمبيوتر.';

  @override
  String get setupCardOpen => 'متابعة الإعداد';

  @override
  String get desktopUsers => 'مستخدمو سطح المكتب في الوقت نفسه';

  @override
  String get desktopUsersHelp =>
      'تتشارك البوتات على كمبيوتر الفريق هذا شاشة واحدة. ينتظر الآخرون (ويواصلون العمل في الطرفية والملفات والمتصفح) أثناء استخدامها.';

  @override
  String desktopUsersCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString بوت',
      many: '$countString بوتًا',
      few: '$countString بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا توجد بوتات',
    );
    return '$_temp0';
  }

  @override
  String deviceAccessAsk(String kind, String bot) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'يريد $bot استخدام تقويمك',
      'reminders': 'يريد $bot استخدام تذكيراتك',
      'contacts': 'يريد $bot استخدام جهات اتصالك',
      'places': 'يريد $bot استخدام أماكنك',
      'photos': 'يريد $bot استخدام صورك',
      'health': 'يريد $bot استخدام بياناتك الصحية',
      'notifications': 'يريد $bot استخدام إشعاراتك',
      'activity': 'يريد $bot استخدام نشاطك على الكمبيوتر',
      'browserTab': 'يريد $bot استخدام علامة التبويب الحالية في متصفحك',
      'browserHistory': 'يريد $bot استخدام سجل التصفح والإشارات المرجعية',
      'alarm': 'يريد $bot استخدام منبهاتك',
      'home': 'يريد $bot استخدام ملحقات المنزل لديك',
      'other': 'يريد $bot استخدام بيانات جهازك',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessHelp =>
      'في محادثاتك أنت فقط. يمكنك إيقاف ذلك في أي وقت من «الإعدادات ← ربط الجهاز».';

  @override
  String deviceAccessGranted(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'تم السماح باستخدام تقويمك',
      'reminders': 'تم السماح باستخدام تذكيراتك',
      'contacts': 'تم السماح باستخدام جهات اتصالك',
      'places': 'تم السماح باستخدام أماكنك',
      'photos': 'تم السماح باستخدام صورك',
      'health': 'تم السماح باستخدام بياناتك الصحية',
      'notifications': 'تم السماح باستخدام إشعاراتك',
      'activity': 'تم السماح باستخدام نشاطك على الكمبيوتر',
      'browserTab': 'تم السماح باستخدام علامة التبويب الحالية في متصفحك',
      'browserHistory': 'تم السماح باستخدام سجل التصفح والإشارات المرجعية',
      'alarm': 'تم السماح باستخدام منبهاتك',
      'home': 'تم السماح باستخدام ملحقات المنزل لديك',
      'other': 'تم السماح باستخدام بيانات جهازك',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessSkipped => 'لم تتم المشاركة';

  @override
  String get deviceKindCalendar => 'التقويم';

  @override
  String get deviceKindReminders => 'التذكيرات';

  @override
  String get deviceKindContacts => 'جهات الاتصال';

  @override
  String get deviceKindPlaces => 'الأماكن';

  @override
  String get deviceKindPhotos => 'الصور';

  @override
  String get deviceKindHealth => 'البيانات الصحية';

  @override
  String get deviceKindNotifications => 'الإشعارات';

  @override
  String get deviceKindActivity => 'نشاط الكمبيوتر';

  @override
  String get deviceKindBrowserTab => 'علامة التبويب الحالية في المتصفح';

  @override
  String get deviceKindBrowserHistory => 'سجل التصفح والإشارات المرجعية';

  @override
  String get deviceKindAlarm => 'المنبهات';

  @override
  String get deviceKindHome => 'ملحقات المنزل';

  @override
  String get deviceBrowserAsks => 'ما يمكن للبوتات طلبه من متصفحك';

  @override
  String get deviceBrowserAsksHelp =>
      'تجيب إضافة Casama لمتصفح Chrome عن هذه الطلبات مباشرة ولا تحتفظ بأي شيء. فعلها أو أوقفها من إعدادات الإضافة.';

  @override
  String deviceBrowserAskRevoke(String bot) {
    return 'منع $bot من الطلب';
  }

  @override
  String get deviceConnections => 'ربط الجهاز';

  @override
  String get deviceConnectionsHelp =>
      'شارك بيانات من هذا الجهاز مع بوتاتك. كل نوع متوقف حتى تفعله، ولا يقرؤه إلا البوتات التي تسمح لها، وفي محادثاتك أنت فقط.';

  @override
  String get deviceConnectionsNone =>
      'لا يمكن لهذا الجهاز مشاركة البيانات بعد. افتح Casama على هاتفك وفعل ما تريد مشاركته.';

  @override
  String get deviceKeepFor => 'مدة الاحتفاظ';

  @override
  String get deviceKeepLiveOnly => 'مباشر فقط';

  @override
  String deviceKeepDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString يوم',
      many: '$countString يومًا',
      few: '$countString أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$countString يوم',
    );
    return '$_temp0';
  }

  @override
  String get devicePrivateModel => 'النماذج الخاصة فقط';

  @override
  String get devicePrivateModelHelp =>
      'لا يقرؤها إلا البوتات التي تعمل على نموذج محلي';

  @override
  String get deviceNoBots =>
      'لا توجد بوتات بعد. يطلب البوت ذلك عندما يحتاج إليه، أو اسمح لأحدها الآن.';

  @override
  String get deviceAllowBot => 'السماح لبوت';

  @override
  String deviceAllowBotAsk(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'أي بوت يمكنه قراءة تقويمك؟',
      'reminders': 'أي بوت يمكنه قراءة تذكيراتك؟',
      'contacts': 'أي بوت يمكنه قراءة جهات اتصالك؟',
      'places': 'أي بوت يمكنه قراءة أماكنك؟',
      'photos': 'أي بوت يمكنه قراءة صورك؟',
      'health': 'أي بوت يمكنه قراءة بياناتك الصحية؟',
      'notifications': 'أي بوت يمكنه قراءة إشعاراتك؟',
      'activity': 'أي بوت يمكنه قراءة نشاطك على الكمبيوتر؟',
      'browserTab': 'أي بوت يمكنه قراءة علامة التبويب الحالية في متصفحك؟',
      'browserHistory': 'أي بوت يمكنه قراءة سجل متصفحك وإشاراتك المرجعية؟',
      'alarm': 'أي بوت يمكنه قراءة منبهاتك؟',
      'home': 'أي بوت يمكنه قراءة ملحقات «المنزل» لديك؟',
      'other': 'أي بوت يمكنه قراءة بيانات جهازك؟',
    });
    return '$_temp0';
  }

  @override
  String get devicePermissionDenied =>
      'لا يملك Casama الإذن. اسمح به في إعدادات النظام، ثم أعد المحاولة.';

  @override
  String get deviceOtherDevices => 'أجهزتك الأخرى';

  @override
  String get deviceForget => 'نسيان هذا الجهاز';

  @override
  String get deviceBrowsers => 'المتصفحات التي يمكن للبوتات استخدامها';

  @override
  String get deviceBrowsersHelp =>
      'تم الإقران في Casama for Chrome. تعمل البوتات التي سمحت لها هناك في مجموعة علامات تبويب خاصة بها، مسجلة الدخول بحسابك.';

  @override
  String deviceBrowserBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بوت',
      many: '$count بوتًا',
      few: '$count بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا توجد بوتات بعد',
    );
    return '$_temp0';
  }

  @override
  String get deviceBrowserOnline => 'متصل';

  @override
  String get deviceBrowserOffline => 'غير متصل';

  @override
  String get deviceBrowserUnpair => 'إلغاء إقران هذا المتصفح';

  @override
  String get deviceBrowserAllBots => 'كل البوتات';

  @override
  String get deviceChromeNotPaired => 'لم يُقرن Casama for Chrome بعد';

  @override
  String get deviceChromeHowToPair =>
      'ثبت Casama for Chrome وسجل الدخول، ثم افتح المزيد ← «السماح للبوتات باستخدام هذا المتصفح».';

  @override
  String get deviceConnectionsRowHelp =>
      'التقويم وجهات الاتصال والمزيد من هذا الجهاز';

  @override
  String get healthExtraCycle => 'تتبع الدورة الشهرية';

  @override
  String get healthExtraGlucose => 'سكر الدم';

  @override
  String get healthExtraBloodPressure => 'ضغط الدم';

  @override
  String get appleHealth => 'Apple Health';

  @override
  String get appleHealthAbout =>
      'يقرأ ملخصات يومية لنومك ونشاطك وتمارينك وقلبك من Apple Health (HealthKit)، فقط عندما يكون هذا الخيار مفعلًا. لا يكتب Casama أبدًا في Apple Health.';

  @override
  String get healthNotMedical =>
      'ملخصات يومية فقط (النوم والنشاط والتمارين والقلب). تصف البوتات وضعك مقارنة بمعدلك المعتاد، ولا تقدم أبدًا نصائح طبية.';

  @override
  String get healthNeedsEncryption =>
      'تتطلب البيانات الصحية التشفير أثناء التخزين. فعّله في مساحة عمل تملكها، ثم أعد المحاولة.';

  @override
  String get placeAddHere => 'إضافة موقعي الحالي';

  @override
  String get placeName => 'اسم هذا المكان (المنزل، العمل، النادي الرياضي)';

  @override
  String get placeNoLocation =>
      'موقعك غير متاح. اسمح لتطبيق Casama بالوصول إلى الموقع، ثم أعد المحاولة.';

  @override
  String get placesHelp =>
      'تعرف البوتات متى تصل إلى هذه الأماكن أو تغادرها. لا يُشارك سوى اسم المكان والوقت، ولا يُشارك مسارك أبدًا.';

  @override
  String get watchedAppsHelp =>
      'لا تُشارك إلا الإشعارات الواردة من هذه التطبيقات. تُخفى الرموز التي تُستخدم مرة واحدة قبل أن يغادر أي شيء هاتفك.';

  @override
  String get watchedAppAdd => 'إضافة تطبيق (الاسم أو معرف الحزمة)';

  @override
  String get providerHintMaps => 'مدة التنقل لتنبيهات وقت المغادرة';

  @override
  String routineDevice(String event, String detail) {
    return 'على هاتفك: $event $detail';
  }

  @override
  String get ctxSelection => 'النص المحدد';

  @override
  String get ctxAddScreenshot => 'إضافة لقطة شاشة';

  @override
  String get ctxScreenshotAdded => 'تمت إضافة لقطة الشاشة';

  @override
  String get ctxScreenshotFailed =>
      'تعذر التقاط لقطة شاشة. اسمح لتطبيق Casama بتسجيل الشاشة في إعدادات النظام.';

  @override
  String get watchedFolders => 'المجلدات المراقبة';

  @override
  String get watchedFoldersHelp =>
      'يمكن لملف جديد في أحد هذه المجلدات أن يبدأ روتينًا (مثل ترتيب ملفات PDF الجديدة في «التنزيلات»). لا يُشارك إلا اسمه، ولا تقرأ البوتات الملف إلا إذا كانت تعمل على هذا الكمبيوتر.';

  @override
  String get whyTitle => 'لماذا يظهر لي هذا؟';

  @override
  String whyData(String data) {
    return 'البيانات المستخدمة: $data';
  }

  @override
  String whyUrgency(String urgency) {
    return 'درجة الاستعجال: $urgency';
  }

  @override
  String get heldMeeting => 'تأجل أثناء وجودك في اجتماع ووصل مع ملخصك.';

  @override
  String get heldFocus => 'تأجل أثناء تفعيل «التركيز» ووصل مع ملخصك.';

  @override
  String get heldDriving => 'تأجل أثناء قيادتك ووصل مع ملخصك.';

  @override
  String get heldCap =>
      'كان البوت قد أرسل 5 رسائل اليوم، لذلك انتظرت هذه الرسالة ملخصك.';

  @override
  String get heldLow => 'لم يكن عاجلًا، لذلك انتظر ملخصك بدلًا من تنبيه هاتفك.';

  @override
  String get lessLikeThis => 'عرض أقل من هذا';

  @override
  String get lessLikeThisDone => 'حسنًا، سيظهر أقل من هذا';

  @override
  String get widgetStatusWorking => 'جارٍ العمل…';

  @override
  String get widgetStatusOff => 'تم الإيقاف';

  @override
  String get adminNoWorkspaces => 'No workspaces yet';

  @override
  String get suspendedByInstanceOwner => 'أوقفه مالك الخادم مؤقتًا';

  @override
  String get previewHi => 'مرحبًا!';

  @override
  String get previewAsk => 'هل يمكنك ترتيب ملاحظاتي؟';

  @override
  String get previewOnIt => 'سأبدأ الآن';

  @override
  String get previewDone => 'تم! أصبحت في ثلاثة مجلدات الآن.';

  @override
  String get previewMessage => 'رسالة';

  @override
  String get fontPreviewGreeting => 'صباح الخير';

  @override
  String get photosFromUnsplash => 'صور من Unsplash';

  @override
  String get showBotSteps => 'عرض خطوات البوت';

  @override
  String get showBotStepsHelp => 'الأوامر والأخطاء التقنية في كل دردشة.';

  @override
  String get showScreenCard => 'عرض شاشة البوت أثناء عمله';

  @override
  String get showScreenCardHelp =>
      'بطاقة مباشرة صغيرة في الدردشة. اضغط عليها للمشاهدة بملء الشاشة.';

  @override
  String get showReplyUsage => 'عرض الاستخدام على الردود';

  @override
  String get showReplyUsageHelp => 'تكلفة كل رد، في سطر أسفله.';

  @override
  String get openLinksInApp => 'فتح الروابط في التطبيق';

  @override
  String get openLinksInAppHelp =>
      'تُفتح روابط الويب في متصفح داخل Casama. عند الإيقاف: تُفتح في متصفحك الافتراضي.';

  @override
  String replyUsageTokens(String count) {
    return 'الرموز المميزة: $count';
  }

  @override
  String replyUsageOnYourKeys(String amount) {
    return '$amount باستخدام مفاتيحك الخاصة';
  }

  @override
  String get replyUsageOnPlan => 'ضمن خطتك في ChatGPT';

  @override
  String replyUsageSoFar(String amount) {
    return '$amount حتى الآن';
  }

  @override
  String get replyUsageTooltip => 'تكلفة هذا الرد';

  @override
  String get replyUsageTitle => 'تكلفة هذا الرد';

  @override
  String get replyUsageFromCredits => 'من رصيدك';

  @override
  String get replyUsageYourKeys => 'باستخدام مفاتيحك الخاصة';

  @override
  String get replyUsageTotal => 'الإجمالي';

  @override
  String get replyUsageTime => 'الوقت';

  @override
  String get replyUsageSpeed => 'السرعة';

  @override
  String replyUsageTps(String rate) {
    return '$rate رمز/ث';
  }

  @override
  String get replyUsageTokensLabel => 'الرموز المميزة';

  @override
  String get replyUsageSteps => 'الخطوات';

  @override
  String replyUsageHelpers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'يتضمن $n عملية تشغيل مساعدة',
      many: 'يتضمن $n عملية تشغيل مساعدة',
      few: 'يتضمن $n عمليات تشغيل مساعدة',
      two: 'يتضمن عمليتي تشغيل مساعدتين',
      one: 'يتضمن عملية تشغيل مساعدة واحدة',
      zero: 'لا يتضمن أي عملية تشغيل مساعدة',
    );
    return '$_temp0';
  }

  @override
  String get replyUsageNothing => 'لم يُحتسب أي استخدام لهذا الرد.';

  @override
  String replyUsageCreditsValue(String price) {
    return 'وحدة رصيد واحدة = $price. يحاسبك مزود مفاتيحك وخططك الخاصة عليها، وليس Casama.';
  }

  @override
  String get replyUsageOpenRun => 'فتح عملية التشغيل';

  @override
  String get replyUsageLoadFailed => 'تعذر تحميل استخدام هذا الرد.';

  @override
  String get replyUsageOurCost => 'تكلفتنا';

  @override
  String get replyUsageMargin => 'الهامش';

  @override
  String replyUsageItemCost(String amount) {
    return 'تكلفتنا $amount';
  }

  @override
  String get replyUsageAdminNote =>
      'تظهر لك تكلفتنا والهامش لأنك تدير هذا الخادم. لا يراهما أحد غيرك.';

  @override
  String get kindSpeechToText => 'تحويل الصوت إلى نص';

  @override
  String get kindVoice => 'المكالمات الصوتية';

  @override
  String get kindImages => 'الصور';

  @override
  String get kindVideo => 'الفيديو';

  @override
  String get kindSearch => 'عمليات البحث على الويب';

  @override
  String get kindData => 'استعلامات البيانات';

  @override
  String get kindPhone => 'المكالمات الهاتفية';

  @override
  String get kindApps => 'إجراءات التطبيقات';

  @override
  String get activityReady => 'جارٍ التجهيز…';

  @override
  String get activitySearching => 'جارٍ البحث على الويب…';

  @override
  String get activityBrowsing => 'جارٍ تصفح الويب…';

  @override
  String get activityComputer => 'يعمل على الكمبيوتر الخاص به…';

  @override
  String get activityFiles => 'جارٍ فحص الملفات…';

  @override
  String get activityImage => 'جارٍ إنشاء صورة…';

  @override
  String get activityVideo => 'جارٍ إنشاء فيديو…';

  @override
  String get activityMemory => 'يراجع ما يعرفه…';

  @override
  String get activityApps => 'جارٍ استخدام تطبيقاتك…';

  @override
  String get activityScheduling => 'جارٍ إعداد جدول زمني…';

  @override
  String get activityWorking => 'جارٍ العمل على ذلك…';

  @override
  String get activityWaitingForScreen => 'بانتظار أن تعيد الشاشة إلى البوت…';

  @override
  String get runFailedPlain =>
      'حدث خطأ ما. أعد المحاولة، أو افتح «التفاصيل» لمعرفة السبب.';

  @override
  String get newKeyTitle => 'نسخ مفتاحك الجديد';

  @override
  String get newKeyHelp =>
      'لن يظهر إلا هذه المرة. الصقه في التطبيق الذي تربطه، ثم اضغط «تم».';

  @override
  String get copyKey => 'نسخ المفتاح';

  @override
  String get keyCopied => 'تم نسخ المفتاح';

  @override
  String revokeApiKeyTitle(String name) {
    return 'إبطال «$name»؟';
  }

  @override
  String get revokeApiKeyBody =>
      'تتوقف التطبيقات التي تستخدم هذا المفتاح عن الاتصال فورًا. لا يمكن التراجع عن ذلك؛ لإعادة الاتصال، أنشئ مفتاحًا جديدًا.';

  @override
  String unlinkTitle(String name) {
    return 'إلغاء ربط «$name»؟';
  }

  @override
  String get unlinkBody =>
      'تتوقف البوتات عن التحدث مع بعضها فورًا. تتطلب إعادة ربطها دعوة جديدة.';

  @override
  String get alreadyMember => 'أنت عضو في مساحة العمل هذه بالفعل.';

  @override
  String get askAdminToInvite =>
      'يمكن للمالكين والمسؤولين فقط دعوة الأشخاص. اطلب رابط دعوة من أحدهم.';

  @override
  String get askBeforeJoining => 'الاستئذان مني قبل انضمام الأشخاص';

  @override
  String get askBeforeJoiningHelp =>
      'يوافق أحد المسؤولين على كل شخص يستخدم الرابط.';

  @override
  String get askToJoin => 'طلب الانضمام';

  @override
  String get customLinks => 'روابط مخصصة';

  @override
  String get customLinksHelp =>
      'روابط لها دور أو تاريخ انتهاء أو عدد استخدامات خاص بها.';

  @override
  String get emailAddresses => 'عناوين البريد الإلكتروني';

  @override
  String get emailAddressesHelp =>
      'الصق عنوانًا واحدًا أو أكثر، مفصولة بفواصل أو أسطر جديدة.';

  @override
  String get getCode => 'الحصول على رمز';

  @override
  String get getNewCode => 'الحصول على رمز جديد';

  @override
  String get getStarted => 'البدء';

  @override
  String get welcomeCta => 'هيا بنا';

  @override
  String get inviteAsAdmin => 'دعوة كمسؤولين';

  @override
  String get inviteByEmail => 'دعوة عبر البريد الإلكتروني';

  @override
  String get inviteExpired => 'منتهية الصلاحية';

  @override
  String inviteExpires(String when) {
    return 'تنتهي $when';
  }

  @override
  String get inviteInvalid => 'هذه الدعوة لا تعمل';

  @override
  String get inviteInvalidHelp =>
      'ربما انتهت صلاحيتها أو استُنفدت أو أُوقفت. اطلب دعوة جديدة.';

  @override
  String get inviteLink => 'رابط الدعوة';

  @override
  String get inviteLinkApprovalHelp =>
      'يمكن لأي شخص لديه هذا الرابط طلب الانضمام، وأنت توافق على الطلبات أدناه.';

  @override
  String get inviteLinkHelp =>
      'يمكن لأي شخص لديه هذا الرابط الانضمام كعضو. شاركه في دردشة أو رسالة بريد إلكتروني.';

  @override
  String get inviteLinkOrCode => 'رابط الدعوة أو رمزها';

  @override
  String inviteOtherServer(String host) {
    return 'هذه الدعوة خاصة بالخادم $host، وهذا التطبيق متصل بخادم آخر.';
  }

  @override
  String get inviteRenewed =>
      'ستعمل الدعوة لمدة 7 أيام أخرى. أرسل لهم الرابط الجديد.';

  @override
  String inviteSentTo(String email) {
    return 'سجل الدخول باستخدام $email لقبول الدعوة.';
  }

  @override
  String inviteShareText(String workspace, String url) {
    return 'انضم إلى $workspace على Casama: $url';
  }

  @override
  String invitedBy(String name) {
    return 'وصلتك دعوة من $name للانضمام';
  }

  @override
  String get invitedToJoin => 'وصلتك دعوة للانضمام';

  @override
  String invitesSent(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم إرسال $countString دعوة.',
      many: 'تم إرسال $countString دعوة.',
      few: 'تم إرسال $countString دعوات.',
      two: 'تم إرسال دعوتين.',
      one: 'تم إرسال دعوة واحدة.',
      zero: 'لم تُرسل أي دعوة.',
    );
    return '$_temp0';
  }

  @override
  String get joinAsAdmin => 'ستنضم كمسؤول';

  @override
  String get joinAsMember => 'ستنضم كعضو';

  @override
  String get joinByDomain => 'الانضمام عبر نطاق البريد الإلكتروني';

  @override
  String get joinByDomainHelp => 'تنضم العناوين الموثقة دون دعوة.';

  @override
  String joinByDomainSwitch(String domain) {
    return 'يمكن لأي شخص لديه بريد إلكتروني موثق على @$domain الانضمام';
  }

  @override
  String get joinByDomainUnavailable =>
      'متاح عند تسجيل الدخول ببريد عمل موثق (ليس gmail.com وما شابه).';

  @override
  String get joinNeedsApproval =>
      'يوافق أحد المسؤولين على الأشخاص الجدد قبل انضمامهم.';

  @override
  String get joinRequestSent => 'تم إرسال الطلب';

  @override
  String joinRequestSentHelp(String name) {
    return 'سيراجعه أحد مسؤولي $name. سيصلك إشعار عند قبول انضمامك.';
  }

  @override
  String get joinWithLinkOrCode => 'الانضمام باستخدام رابط أو رمز';

  @override
  String get spacesInvite => 'دعوة أشخاص';

  @override
  String spacesInviteTo(String name) {
    return 'إلى $name';
  }

  @override
  String get spacesNew => 'مساحة عمل جديدة';

  @override
  String get spacesNewHint => 'بوتات وأشخاص وفوترة خاصة بها';

  @override
  String get spacesJoin => 'الانضمام إلى مساحة عمل';

  @override
  String get spacesJoinHint => 'باستخدام رابط دعوة أو رمز';

  @override
  String joinWorkspaceNamed(String name) {
    return 'الانضمام إلى $name';
  }

  @override
  String get joinedBotsHelp =>
      'هذه البوتات هنا لمساعدتك. ألق التحية على أحدها لتبدأ.';

  @override
  String get joinedNoBots =>
      'لا توجد بوتات هنا بعد. أنشئ بوتًا، أو استكشف المكان أولًا.';

  @override
  String memberCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString عضو',
      many: '$countString عضوًا',
      few: '$countString أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا يوجد أعضاء',
    );
    return '$_temp0';
  }

  @override
  String get members => 'الأعضاء';

  @override
  String openToDomain(String domain) {
    return 'مفتوحة أمام @$domain';
  }

  @override
  String openWorkspace(String name) {
    return 'فتح $name';
  }

  @override
  String get pendingInvites => 'دعوات لم تُقبل بعد';

  @override
  String get people => 'الأشخاص';

  @override
  String get workspaceAdvancedSummary =>
      'الأسرار والذاكرة والتشفير والمدفوعات وMCP';

  @override
  String get peopleAdvancedSummary =>
      'رمز الدعوة ونطاق البريد الإلكتروني والروابط المخصصة';

  @override
  String get inviteLinkToCopy => 'رابط الدعوة، جاهز للنسخ';

  @override
  String linkMade(String when) {
    return 'أُنشئ $when';
  }

  @override
  String get billingAdvancedSummary =>
      'الرسوم حسب الخادم وخوادم Casama Link والمفاتيح';

  @override
  String get billingChargesSummary => 'الرسوم حسب الخادم';

  @override
  String get billingUsageRow => 'ما استخدمته البوتات وتكلفته';

  @override
  String billingUsageSoFar(String amount) {
    return 'هذا الشهر حتى الآن: $amount';
  }

  @override
  String get usageAdvancedSummary => 'عدد الرموز المميزة، وتصدير JSON';

  @override
  String get peopleHelp => 'ادع أشخاصًا وحدد من يمكنه الانضمام.';

  @override
  String get peopleRow => 'دعوة الأشخاص، والموافقة على الطلبات، وعرض الأعضاء';

  @override
  String get qrCode => 'رمز QR';

  @override
  String get remove => 'إزالة';

  @override
  String get resendInvite => 'إعادة الإرسال';

  @override
  String get resetLink => 'إعادة تعيين الرابط';

  @override
  String get resetLinkHelp =>
      'يتوقف الرابط الحالي عن العمل فورًا وتحصل على رابط جديد. يبقى الأشخاص المنضمون بالفعل.';

  @override
  String get revokeInvite => 'إلغاء الدعوة';

  @override
  String scanToJoin(String name) {
    return 'امسح الرمز للانضمام إلى $name';
  }

  @override
  String sendInvitesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'إرسال الدعوات ($countString)';
  }

  @override
  String get sendInvitesYourself => 'إرسال هذه الدعوات بنفسك';

  @override
  String get sendInvitesYourselfHelp =>
      'البريد الإلكتروني غير مُعد على هذا الخادم. أرسل لكل شخص رابطه، وسيسجل الدخول بذلك العنوان للانضمام.';

  @override
  String get signInToJoin => 'تسجيل الدخول للانضمام';

  @override
  String get startOwnWorkspace => 'إنشاء مساحة عمل خاصة بي بدلًا من ذلك';

  @override
  String switchToServer(String host) {
    return 'التبديل إلى $host';
  }

  @override
  String get waitingToJoin => 'بانتظار الانضمام';

  @override
  String welcomeToWorkspace(String name) {
    return 'مرحبًا بك في $name';
  }

  @override
  String get workspacesYouCanJoin => 'مساحات عمل يمكنك الانضمام إليها';

  @override
  String get yourTeamIsHere => 'فريقك موجود هنا بالفعل';

  @override
  String yourTeamIsHereHelp(String domain) {
    return 'يستخدم الأشخاص في $domain مساحات العمل هذه. انضم إلى إحداها، أو أنشئ مساحتك الخاصة.';
  }

  @override
  String get inviteCodeCardHelp =>
      'سهل القراءة بصوت عالٍ أو الكتابة. صالح لمدة 48 ساعة. يُدخله الأشخاص في «الانضمام باستخدام رابط أو رمز».';

  @override
  String get inviteSomeoneNew => 'دعوة شخص جديد إلى مساحة العمل';

  @override
  String oauthNeedsHttps(String app, String address) {
    return 'لا يسجل $app الدخول إلا عبر عنوان آمن (https)، وخادم Casama هذا على العنوان $address. شغل Casama عبر https لاستخدام تسجيل الدخول.';
  }

  @override
  String get aboutYou => 'نبذة عنك';

  @override
  String get aboutYouRow => 'ما تناديك به بوتاتك وما تعرفه عنك';

  @override
  String get aboutYouIntro =>
      'تقرأ بوتاتك هذا لتناديك باسمك وتجيب بالطريقة التي تفضلها. لا يراه أحد غيرك.';

  @override
  String get photoChange => 'تغيير صورة الملف الشخصي';

  @override
  String get photoTake => 'التقاط صورة';

  @override
  String get photoChoose => 'اختيار صورة';

  @override
  String get photoUseGoogle => 'استخدام صورتي في Google';

  @override
  String get photoRemove => 'إزالة الصورة';

  @override
  String get photoUnreadable =>
      'لا يمكن لتطبيق Casama استخدام هذا الملف كصورة. جرب ملف JPEG أو PNG.';

  @override
  String get whatToCallYou => 'بماذا تناديك البوتات؟';

  @override
  String get pronounsOptional => 'الضمائر (اختياري)';

  @override
  String get aboutMe => 'نبذة عني';

  @override
  String get aboutMeHint => 'عملك، والأشخاص في حياتك، واهتماماتك. أي شيء يفيد.';

  @override
  String get replyStyle => 'الردود التي أفضلها';

  @override
  String get replyStyleHint =>
      'مثلًا: إجابات قصيرة، بلا رموز تعبيرية، اشرح الأمور كأنها جديدة علي';

  @override
  String get replyStylePresetShort => 'قصيرة ومباشرة';

  @override
  String get replyStylePresetWarm => 'ودية وعفوية';

  @override
  String get replyStylePresetDetailed => 'مفصلة';

  @override
  String get replyStylePresetPlain => 'بلا نقاط تعداد';

  @override
  String get replyStyleDefaultNote =>
      'تحتفظ البوتات بالردود قصيرة. تريد المزيد؟ اختر مفصلة، أو اكتب أسلوبك بنفسك.';

  @override
  String get learnAboutMe => 'التعرف علي من الدردشات';

  @override
  String get learnAboutMeHelp =>
      'تحفظ البوتات معلومات عنك. يمكنك تعديلها في أي وقت.';

  @override
  String get adultSites => 'مواقع البالغين';

  @override
  String get adultSitesHelp =>
      'قد تفتح البوتات مواقع ويب للبالغين عندما تطلب ذلك. لمن بلغوا 18 عامًا أو أكثر فقط.';

  @override
  String get adultSitesConfirmTitle => 'تفعيل مواقع البالغين؟';

  @override
  String get adultSitesConfirmBody =>
      'بهذا تؤكد أن عمرك 18 عامًا أو أكثر. عندما تطلب، قد تفتح البوتات مواقع ويب للبالغين لك وتعرض محتواها كنص. يعمل هذا عندما تطلب من Casama على الويب أو من تطبيق سطح المكتب، ولا يعمل أبدًا في الدردشات المشتركة.';

  @override
  String get adultSitesConfirm => 'عمري 18 عامًا أو أكثر';

  @override
  String get adultSitesApprovalDetail =>
      'يعني الضغط على «سماح» أنك تؤكد أن عمرك 18 عامًا أو أكثر وتفعّل مواقع البالغين لحسابك. يمكنك إيقافها من «نبذة عنك».';

  @override
  String useInThisSpace(String workspace) {
    return 'استخدام ما شاركته في $workspace';
  }

  @override
  String get useInThisSpaceHelp =>
      'عند الإيقاف: لا يُستخدم هنا سوى اسمك وأسلوب الردود.';

  @override
  String get learnedAboutYou => 'ما تعلمته البوتات';

  @override
  String get noLearnedFacts =>
      'لا شيء بعد. تظهر هنا المعلومات التي تتعلمها البوتات عنك في الدردشة.';

  @override
  String get addFact => 'إضافة معلومة';

  @override
  String get editFact => 'تعديل المعلومة';

  @override
  String get deleteFactTitle => 'حذف هذه المعلومة؟';

  @override
  String get deleteFactConfirm => 'لن تعرفها بوتاتك بعد الآن.';

  @override
  String get importToProfile => 'استيراد من ChatGPT أو Claude';

  @override
  String get savedToProfile => 'تم الحفظ في ملفك الشخصي';

  @override
  String get undo => 'تراجع';

  @override
  String get suggestedLookApplied => 'تم تطبيق السمة الجديدة';

  @override
  String get suggestedLookUnavailable => 'هذه السمة غير متوفرة في هذا التطبيق';

  @override
  String get removedFromProfile => 'تمت الإزالة من ملفك الشخصي';

  @override
  String factsImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $countString معلومة',
      many: 'تمت إضافة $countString معلومة',
      few: 'تمت إضافة $countString معلومات',
      two: 'تمت إضافة معلومتين',
      one: 'تمت إضافة معلومة واحدة',
      zero: 'لم تُضف أي معلومة',
    );
    return '$_temp0';
  }

  @override
  String get nameCardHelp =>
      'ستستخدمه بوتاتك في كل مساحة عمل. يمكنك تغييره لاحقًا من الإعدادات ← نبذة عنك.';

  @override
  String get nameStepBubble => 'سررت بلقائك!';

  @override
  String get heardFromTitle => 'كيف عرفت عنا؟';

  @override
  String get heardFromHelp =>
      'ضغطة واحدة تساعدنا على معرفة ما ينجح. يمكنك تخطي ذلك.';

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
  String get heardFromFriend => 'صديق';

  @override
  String get heardFromSearch => 'البحث';

  @override
  String get heardFromAiAssistant => 'مساعد بالذكاء الاصطناعي';

  @override
  String get heardFromOther => 'غير ذلك';

  @override
  String get heardFromSkip => 'تخطي';

  @override
  String get nameStepHint => 'اسمك';

  @override
  String get skillCatalogSubtitle =>
      'مهارات جاهزة تحملها بوتاتك عندما تتطلب مهمة إحداها.';

  @override
  String get skillCategoryWork => 'العمل';

  @override
  String get skillCategoryWriting => 'الكتابة';

  @override
  String get skillCategoryResearch => 'الأبحاث';

  @override
  String get skillCategoryData => 'البيانات';

  @override
  String get skillCategoryMoney => 'المال';

  @override
  String get skillCategoryBuild => 'البناء';

  @override
  String get skillCategoryLife => 'الحياة';

  @override
  String skillCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مهارة',
      many: '$countString مهارة',
      few: '$countString مهارات',
      two: 'مهارتان',
      one: 'مهارة واحدة',
      zero: 'لا توجد مهارات',
    );
    return '$_temp0';
  }

  @override
  String get skillInstalledBadge => 'مثبتة';

  @override
  String skillInstalledFor(String names) {
    return 'مثبتة لدى $names';
  }

  @override
  String installSkillFor(String name) {
    return 'تثبيت $name لدى';
  }

  @override
  String skillUseHint(String name) {
    return 'تحملها البوتات تلقائيًا عندما تناسب المهمة، أو اكتب /$name في دردشة لاستخدامها.';
  }

  @override
  String get skillInstructions => 'التعليمات';

  @override
  String get skillAlreadyEverywhere => 'مثبتة في كل مكان ممكن.';

  @override
  String get gallery => 'المعرض';

  @override
  String get galleryEmpty => 'لا شيء في المعرض يطابق البحث.';

  @override
  String get galleryOffline =>
      'تعذر الوصول إلى المعرض الآن. لا تزال الأنماط والمهارات المدمجة متاحة.';

  @override
  String get galleryUse => 'استخدام';

  @override
  String get galleryInstall => 'تثبيت';

  @override
  String get galleryReport => 'إبلاغ';

  @override
  String get galleryShare => 'مشاركة في المعرض';

  @override
  String galleryBy(String name) {
    return 'من $name';
  }

  @override
  String get galleryFeatured => 'مميز';

  @override
  String get galleryAll => 'الكل';

  @override
  String get galleryThemes => 'السمات';

  @override
  String get gallerySchemes => 'الألوان';

  @override
  String get galleryWallpapers => 'الخلفيات';

  @override
  String get gallerySkills => 'المهارات';

  @override
  String get fromGallery => 'المعرض';

  @override
  String galleryApplied(String name) {
    return 'قيد الاستخدام: $name';
  }

  @override
  String get gallerySeeAll => 'عرض الكل';

  @override
  String get galleryInUse => 'قيد الاستخدام';

  @override
  String galleryInstalled(String name) {
    return 'تم تثبيت $name';
  }

  @override
  String get galleryPreviewDark => 'معاينة في الوضع الداكن';

  @override
  String get galleryPreviewLight => 'معاينة في الوضع الفاتح';

  @override
  String get galleryClearSearch => 'مسح البحث';

  @override
  String get galleryOfflineTitle => 'المعرض غير متصل';

  @override
  String galleryNoMatches(String query) {
    return 'لا شيء يطابق «$query»';
  }

  @override
  String get galleryInstructions => 'التعليمات';

  @override
  String galleryPatternOn(String pattern, String palette) {
    return '$pattern على $palette';
  }

  @override
  String get galleryImage => 'صورة';

  @override
  String get galleryMeshGradient => 'تدرج شبكي';

  @override
  String get galleryOwnDoodles => 'رسومات خاصة';

  @override
  String get galleryLightAndDark => 'فاتح وداكن';

  @override
  String get galleryContribute =>
      'صممت نمطًا يعجبك؟ شاركه ليجده الجميع على Casama هنا.';

  @override
  String get galleryTypeTheme => 'سمة';

  @override
  String get galleryTypeScheme => 'نظام ألوان';

  @override
  String get galleryTypeWallpaper => 'خلفية';

  @override
  String get galleryTypeSkill => 'مهارة';

  @override
  String get galleryBehindChats => 'خلف دردشاتك';

  @override
  String celebrateNewBot(String name) {
    return 'ألق التحية على $name!';
  }

  @override
  String celebrateNewSpace(String name) {
    return 'كل شيء جاهز في $name!';
  }

  @override
  String get celebrateJoined => 'تم انضمامك! مرحبًا بك في المساحة.';

  @override
  String celebrateNewRoutine(String name) {
    return 'اكتمل إعداد $name.';
  }

  @override
  String get fewerEffects => 'تأثيرات أقل';

  @override
  String get fewerEffectsHelp =>
      'بلا احتفالات أو علامات تبويب تقفز أو بوتات متحركة.';

  @override
  String get haptics => 'الاهتزاز اللمسي';

  @override
  String get trackpadHaptics => 'الاهتزاز اللمسي للوحة التتبع';

  @override
  String get hapticsHelp => 'نقرات خفيفة عند حدوث شيء أو عندما يحتاجك بوت.';

  @override
  String get watchHaptics => 'الاهتزاز اللمسي';

  @override
  String get settingsAppSection => 'التطبيق';

  @override
  String get settingsSecuritySection => 'تسجيل الدخول والأمان';

  @override
  String get customize => 'تخصيص';

  @override
  String get customizeColors => 'الألوان';

  @override
  String get appearanceCustomLook => 'سمة مخصصة';

  @override
  String get appearanceCustomHelp =>
      'تغييراتك الخاصة. احفظها كسمة للاحتفاظ بها.';

  @override
  String get appearanceFromGallery => 'من المعرض';

  @override
  String appearanceShowAll(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'عرض الكل ($countString)';
  }

  @override
  String appearanceSwitched(String name) {
    return 'تم التبديل إلى $name';
  }

  @override
  String appearanceSaved(String name) {
    return 'تم حفظ $name في سماتك';
  }

  @override
  String get appearanceAboutTheme => 'حول هذه السمة';

  @override
  String settingsOnDevServer(String host) {
    return 'الإعدادات · خادم التطوير $host';
  }

  @override
  String chatPreviewYou(String text) {
    return 'أنت: $text';
  }

  @override
  String get chatPreviewPhoto => 'صورة';

  @override
  String get chatPreviewVideo => 'فيديو';

  @override
  String get chatPreviewVoice => 'رسالة صوتية';

  @override
  String get chatPreviewNone => 'لا توجد رسائل بعد';

  @override
  String get chatTimeYesterday => 'أمس';

  @override
  String get chatDayToday => 'اليوم';

  @override
  String chatDayAndTime(String day, String time) {
    return '$day · $time';
  }

  @override
  String messageSentAt(String day, String time) {
    return '$day الساعة $time';
  }

  @override
  String get anyPriority => 'أي أولوية';

  @override
  String get readingAloud => 'جارٍ القراءة بصوت عالٍ';

  @override
  String get readAloudPreparing => 'جارٍ التجهيز…';

  @override
  String get readAloudPaused => 'متوقف مؤقتًا';

  @override
  String get stopReading => 'إيقاف القراءة';

  @override
  String get readAloudSpeed => 'سرعة التشغيل';

  @override
  String readAloudTimeLeft(String time) {
    return 'المتبقي: $time';
  }

  @override
  String get readAloudShowMessage => 'عرض الرسالة التي تُقرأ';

  @override
  String mentionOpenProfile(String name) {
    return '$name، فتح الملف الشخصي';
  }

  @override
  String get paywallSubtitle =>
      'بوتات أكثر، ووقت كمبيوتر أطول، ورصيد جديد كل شهر، لتواصل بوتاتك العمل.';

  @override
  String get paywallPerkBots => 'البوتات';

  @override
  String get paywallPerkBotsBody => 'فريق كامل، لكل بوت مهمته.';

  @override
  String get paywallPerkComputers => 'وقت الكمبيوتر';

  @override
  String get paywallPerkComputersBody =>
      'تحصل البوتات على أجهزة كمبيوتر خاصة بها للتصفح والبرمجة والبناء.';

  @override
  String get paywallPerkCredits => 'رصيد شهري';

  @override
  String get paywallPerkCreditsBody => 'للنماذج والبحث والأدوات.';

  @override
  String get paywallPerkSeats => 'المقاعد';

  @override
  String get paywallPerkSeatsBody => 'ضم فريقك إلى مساحة العمل نفسها.';

  @override
  String paywallHours(String hours) {
    return '$hours س';
  }

  @override
  String get paywallWeekly => 'أسبوعي';

  @override
  String get paywallMonthly => 'شهري';

  @override
  String get paywallYearly => 'سنوي';

  @override
  String get paywallPerMonth => '/ شهر';

  @override
  String get paywallPerYear => '/ سنة';

  @override
  String get paywallContinue => 'متابعة';

  @override
  String get paywallContinueCheckout => 'المتابعة إلى الدفع';

  @override
  String get paywallRestore => 'استعادة';

  @override
  String get paywallFineStore =>
      'يتجدد تلقائيًا. يمكنك الإلغاء في أي وقت من إعدادات المتجر.';

  @override
  String get paywallFineWeb =>
      'يتجدد تلقائيًا. يمكنك الإلغاء في أي وقت من «الفوترة».';

  @override
  String paywallStoreDisclosure(String price, String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store':
          'الاشتراك بسعر $price، ويتجدد تلقائيًا حتى تلغيه. يُخصم المبلغ من حساب Apple الخاص بك. يمكنك الإلغاء في أي وقت من إعدادات حساب Apple قبل 24 ساعة على الأقل من التجديد.',
      'google_play':
          'الاشتراك بسعر $price، ويتجدد تلقائيًا حتى تلغيه. يُخصم المبلغ من حسابك على Google Play. يمكنك الإلغاء في أي وقت من إعدادات حسابك على Google Play قبل 24 ساعة على الأقل من التجديد.',
      'other':
          'الاشتراك بسعر $price، ويتجدد تلقائيًا حتى تلغيه. يُخصم المبلغ من حسابك في المتجر. يمكنك الإلغاء في أي وقت من إعدادات حسابك في المتجر قبل 24 ساعة على الأقل من التجديد.',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreDisclosureTrial(int days, String price, String store) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'مجانًا لمدة $days يوم، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      many: 'مجانًا لمدة $days يومًا، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      few: 'مجانًا لمدة $days أيام، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      two: 'مجانًا لمدة يومين، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      one: 'مجانًا لمدة يوم واحد، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      zero: 'مجانًا لمدة $days يوم، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'مجانًا لمدة $days يوم، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      many: 'مجانًا لمدة $days يومًا، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      few: 'مجانًا لمدة $days أيام، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      two: 'مجانًا لمدة يومين، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      one: 'مجانًا لمدة يوم واحد، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      zero: 'مجانًا لمدة $days يوم، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
    );
    String _temp2 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'مجانًا لمدة $days يوم، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      many: 'مجانًا لمدة $days يومًا، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      few: 'مجانًا لمدة $days أيام، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      two: 'مجانًا لمدة يومين، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      one: 'مجانًا لمدة يوم واحد، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      zero: 'مجانًا لمدة $days يوم، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
    );
    String _temp3 = intl.Intl.selectLogic(store, {
      'app_store':
          '$_temp0 يُخصم المبلغ من حساب Apple الخاص بك عند انتهاء الفترة التجريبية. إذا ألغيت الاشتراك من إعدادات حساب Apple قبل 24 ساعة على الأقل من انتهاء الفترة التجريبية، فلن يُخصم منك أي مبلغ.',
      'google_play':
          '$_temp1 يُخصم المبلغ من حسابك على Google Play عند انتهاء الفترة التجريبية. إذا ألغيت الاشتراك من إعدادات حسابك على Google Play قبل 24 ساعة على الأقل من انتهاء الفترة التجريبية، فلن يُخصم منك أي مبلغ.',
      'other':
          '$_temp2 يُخصم المبلغ من حسابك في المتجر عند انتهاء الفترة التجريبية. إذا ألغيت الاشتراك من إعدادات حسابك في المتجر قبل 24 ساعة على الأقل من انتهاء الفترة التجريبية، فلن يُخصم منك أي مبلغ.',
    });
    return '$_temp3';
  }

  @override
  String get paywallStartFreeTrial => 'بدء الفترة التجريبية المجانية والاشتراك';

  @override
  String paywallTrialThenYearly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم مجانًا، ثم $price/سنة',
      many: '$days يومًا مجانًا، ثم $price/سنة',
      few: '$days أيام مجانًا، ثم $price/سنة',
      two: 'يومان مجانًا، ثم $price/سنة',
      one: 'يوم واحد مجانًا، ثم $price/سنة',
      zero: '$days يوم مجانًا، ثم $price/سنة',
    );
    return '$_temp0';
  }

  @override
  String paywallTrialThenMonthly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم مجانًا، ثم $price/شهر',
      many: '$days يومًا مجانًا، ثم $price/شهر',
      few: '$days أيام مجانًا، ثم $price/شهر',
      two: 'يومان مجانًا، ثم $price/شهر',
      one: 'يوم واحد مجانًا، ثم $price/شهر',
      zero: '$days يوم مجانًا، ثم $price/شهر',
    );
    return '$_temp0';
  }

  @override
  String paywallDisclosureWeb(String price) {
    return 'الاشتراك بسعر $price، ويتجدد تلقائيًا حتى تلغيه. يمكنك الإلغاء في أي وقت من «الفوترة»، وتحتفظ بالخطة حتى نهاية الفترة.';
  }

  @override
  String paywallDisclosureWebTrial(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'مجانًا لمدة $days يوم، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      many: 'مجانًا لمدة $days يومًا، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      few: 'مجانًا لمدة $days أيام، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      two: 'مجانًا لمدة يومين، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      one: 'مجانًا لمدة يوم واحد، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
      zero: 'مجانًا لمدة $days يوم، ثم $price، ويتجدد تلقائيًا حتى تلغيه.',
    );
    return '$_temp0 إذا ألغيت الاشتراك من «الفوترة» قبل انتهاء الفترة التجريبية، فلن يُخصم منك أي مبلغ.';
  }

  @override
  String paywallPriceWithPeriod(String price, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'week': '$price أسبوعيًا',
      'year': '$price سنويًا',
      'other': '$price شهريًا',
    });
    return '$_temp0';
  }

  @override
  String get termsOfUse => 'شروط الاستخدام';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get aiConsentTitle =>
      'السماح بمشاركة البيانات مع مزودي الذكاء الاصطناعي؟';

  @override
  String get aiConsentBody =>
      'للرد عليك وتنفيذ المهام، يرسل Casama البيانات أدناه إلى مزودي ذكاء اصطناعي من أطراف خارجية. لا يُرسل أي شيء حتى تضغط «السماح والمتابعة».';

  @override
  String get aiConsentUpdatedNotice =>
      'أجرينا تحديثًا على مزودي الذكاء الاصطناعي وبيان الإفصاح عن البيانات.';

  @override
  String get aiConsentWhatTitle => 'البيانات التي تُرسل';

  @override
  String get aiConsentWhat =>
      'رسائلك في الدردشة، والملفات والصور المرفقة، وصوتك في المكالمات المباشرة، والإملاء والرسائل الصوتية، وذاكرة البوتات، وصفحات الويب التي تفتحها البوتات لك (على كمبيوترها السحابي أو في متصفح هذا التطبيق)، والبيانات من التطبيقات التي تربطها، وأي ربط بالجهاز تفعله (التقويم أو جهات الاتصال أو ملخصات Apple Health أو الأماكن أو المنبهات أو «المنزل»). لا تُرسل أبدًا كلمات المرور والمفاتيح وأرقام بطاقات الدفع.';

  @override
  String get aiConsentWhoTitle => 'من يتلقاها';

  @override
  String get aiConsentWho =>
      'على Casama Cloud: يوجه OpenRouter الطلبات إلى DeepSeek (الدردشة والملخصات)، وGoogle (الصور والقراءة بصوت عالٍ والفيديو)، وOpenAI (الإملاء والرسائل الصوتية والبحث في الذاكرة)، وTypeSafe وPerplexity وOpenAI (فحوص الأمان والإجراءات). تذهب المكالمات الصوتية المباشرة مباشرة إلى Google Gemini Live. تذهب استعلامات البحث على الويب إلى Parallel أو Serper أو DeepSeek. إذا أضفت مفتاح API خاصًا بك، تذهب البيانات مباشرة إلى ذلك المزود.';

  @override
  String get aiConsentWhyTitle => 'كيف تُحمى بياناتك وتحكمك فيها';

  @override
  String get aiConsentWhy =>
      'لا يستخدم المزودون هذه البيانات إلا لإنتاج رد بوتك، ولا يستخدمونها أبدًا لتدريب نماذج الذكاء الاصطناعي أو لعرض الإعلانات، ويوفرون الحماية نفسها أو حماية مكافئة لها كما هو موضح في سياسة الخصوصية. يمكنك سحب الإذن في أي وقت من «الإعدادات ← الخصوصية ← مزودو الذكاء الاصطناعي».';

  @override
  String get aiConsentAgree => 'السماح والمتابعة';

  @override
  String get aiConsentDecline => 'الرفض وتسجيل الخروج';

  @override
  String get dictationConsentTitle => 'إرسال صوت الإملاء إلى OpenAI؟';

  @override
  String get dictationConsentBody =>
      'لتحويل الكلام إلى نص بدقة، يرسل Casama تسجيلك الصوتي إلى OpenAI (عبر OpenRouter) لغرض واحد فقط هو تحويله إلى نص، وليس أبدًا لتدريب الذكاء الاصطناعي، وبموجب حماية البيانات نفسها الموضحة في سياسة الخصوصية. لا يُرسل أي شيء حتى توافق. يمكنك سحب موافقتك في أي وقت من الإعدادات ← الخصوصية.';

  @override
  String get dictationConsentAgree => 'الموافقة والإملاء';

  @override
  String get dictationConsentNotNow => 'ليس الآن';

  @override
  String deviceAiConsentTitle(String kind) {
    return 'مشاركة $kind مع بوتات الذكاء الاصطناعي؟';
  }

  @override
  String deviceAiConsentBody(String kind, String summary) {
    return 'عندما تسمح لبوت بقراءة $kind ($summary)، قد تُرسل هذه البيانات إلى مزودي الذكاء الاصطناعي من الأطراف الخارجية الذين يعتمد عليهم Casama Cloud، وهم OpenRouter وDeepSeek (بالإضافة إلى TypeSafe وPerplexity وOpenAI لفحوص الأمان)، فقط للرد على طلبك، وليس أبدًا لتدريب الذكاء الاصطناعي أو للإعلانات، وبحماية مكافئة للبيانات. يمكنك قصر ذلك على النماذج الخاصة فقط أو إيقافه في أي وقت.';
  }

  @override
  String get deviceAiConsentAgree => 'السماح والمتابعة';

  @override
  String get deviceAiConsentNotNow => 'ليس الآن';

  @override
  String get deviceSummaryCalendar => 'ملخصات يومية للأحداث';

  @override
  String get deviceSummaryContacts =>
      'الأسماء وأرقام الهواتف وعناوين البريد الإلكتروني';

  @override
  String get deviceSummaryHealth =>
      'ملخصات يومية للنوم والنشاط والتمارين والقلب من Apple Health، وتبقى العينات الأولية على الجهاز ولا يكتب Casama أبدًا في Apple Health';

  @override
  String get deviceSummaryPlaces =>
      'أوقات الوصول إلى الأماكن المسماة ومغادرتها';

  @override
  String get deviceSummaryAlarms => 'منبهاتك ومؤقتاتك';

  @override
  String get deviceSummaryHome =>
      'حالة منزلك في HomeKit والإجراءات التي توافق عليها';

  @override
  String get deviceSummaryGeneric => 'بيانات الجهاز التي تختارها';

  @override
  String get watchAiConsentTitle => 'السماح لمزودي الذكاء الاصطناعي؟';

  @override
  String get watchAiConsentBody =>
      'للرد، يرسل Casama صوتك ورسائلك إلى OpenRouter (OpenAI لتحويل الصوت إلى نص، وDeepSeek للردود، وTypeSafe وPerplexity وOpenAI لفحوص الأمان) بحماية مكافئة للبيانات، وليس أبدًا لتدريب الذكاء الاصطناعي. يمكنك إدارة ذلك من الإعدادات على iPhone.';

  @override
  String get watchAiConsentAgree => 'السماح';

  @override
  String get watchAiConsentDecline => 'رفض';

  @override
  String get aiConsentTile => 'مزودو الذكاء الاصطناعي';

  @override
  String get aiConsentTileOn =>
      'مسموح. ما تشاركه مع البوتات يذهب إلى مزودي ذكاء اصطناعي خارجيين لكتابة الردود.';

  @override
  String get aiConsentWithdrawQuestion =>
      'إيقاف المشاركة مع مزودي الذكاء الاصطناعي؟';

  @override
  String get aiConsentWithdrawBody =>
      'لا يمكن للبوتات الرد بدونهم. سيسألك Casama مجددًا قبل إرسال أي شيء آخر.';

  @override
  String get aiConsentWithdraw => 'إيقاف المشاركة';

  @override
  String get planChanged => 'تم تغيير الخطة';

  @override
  String get purchasesRestored => 'تمت استعادة المشتريات';

  @override
  String get creditsAdded => 'تمت إضافة الرصيد';

  @override
  String get purchasePending =>
      'بانتظار الموافقة على عملية الشراء. ستُضاف فور الموافقة عليها.';

  @override
  String get purchaseFailed => 'لم تكتمل عملية الشراء، ولم يُخصم منك أي مبلغ.';

  @override
  String get purchaseVerifyFailed =>
      'تعذر تأكيد عملية الشراء بعد. ستُعاد المحاولة تلقائيًا؛ إذا لم تظهر قريبًا، فاضغط «استعادة المشتريات».';

  @override
  String paywallTitleFor(String plan) {
    return 'وسع فريقك مع $plan';
  }

  @override
  String paywallWelcomePlan(String plan) {
    return 'مرحبًا بك في $plan!';
  }

  @override
  String paywallMonthsFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n شهر مجانًا',
      many: '$n شهرًا مجانًا',
      few: '$n أشهر مجانًا',
      two: 'شهران مجانًا',
      one: 'شهر واحد مجانًا',
      zero: 'بلا أشهر مجانية',
    );
    return '$_temp0';
  }

  @override
  String paywallSwitchTo(String plan) {
    return 'الدفع والتبديل إلى $plan';
  }

  @override
  String subscribedThroughStoreNote(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'اشتراكك عبر App Store. لتغيير الخطة، استخدم App Store على الجهاز الذي اشتركت منه.',
      'google_play': 'اشتراكك عبر Google Play. لتغيير الخطة، استخدم Google Play على الجهاز الذي اشتركت منه.',
      'other': 'اشتراكك عبر متجر تطبيقات. لتغيير الخطة، استخدم ذلك المتجر على الجهاز الذي اشتركت منه.',
    });
    return '$_temp0';
  }

  @override
  String get subscribedOnWebNote =>
      'اشتراكك عبر الويب. يمكنك تغيير الخطة هنا عبر الدفع على الويب، أو إدارة اشتراكك.';

  @override
  String get subscribedOutsideAppNote =>
      'يُدفع اشتراكك خارج هذا التطبيق، لذلك لا يمكن تغييره هنا.';

  @override
  String get outOfCreditsTitle => 'نفد رصيدك';

  @override
  String get outOfCreditsPaidBody =>
      'تتوقف بوتاتك مؤقتًا حتى تضيف رصيدًا. حزم الرصيد من App Store أو Google Play لا تنتهي صلاحيتها أبدًا؛ وحزم الرصيد المشتراة عبر الويب صالحة لمدة 12 شهرًا.';

  @override
  String get outOfCreditsFreeBody =>
      'الترقية تمنحك رصيدًا أكبر كل شهر، وبوتات أكثر، ووقت كمبيوتر أطول.';

  @override
  String get addCredits => 'إضافة رصيد';

  @override
  String get seePlansButton => 'عرض الخطط';

  @override
  String get paywallAskAdmin =>
      'يمكن لمالكي مساحة العمل ومسؤوليها فقط تغيير الخطة. اطلب من أحدهم الترقية.';

  @override
  String get upgradeToPro => 'الترقية إلى Pro';

  @override
  String get upgradeToProBody =>
      'بوتات أكثر، ووقت كمبيوتر أطول، ورصيد شهري أكبر.';

  @override
  String get manageTab => 'إدارة';

  @override
  String get vitalsCpu => 'المعالج';

  @override
  String get vitalsMemory => 'الذاكرة';

  @override
  String get vitalsDisk => 'القرص';

  @override
  String get fixItTitle => 'هل هناك خلل؟';

  @override
  String get fixItSubtitle =>
      'جرب هذه الخطوات بالترتيب. كل خطوة تذهب أبعد قليلًا من سابقتها.';

  @override
  String get fixRestart => 'إعادة التشغيل';

  @override
  String get fixRestartHelp => 'نحو 20 ثانية · لا يضيع شيء';

  @override
  String get fixResetSystem => 'إعادة تعيين النظام';

  @override
  String get fixResetSystemHelp => 'نظام جديد · تبقى ملفاتك';

  @override
  String get fixErase => 'مسح كل شيء';

  @override
  String get fixEraseHelp => 'كالجديد · يمكن التراجع خلال 7 أيام';

  @override
  String get fixResetAction => 'إعادة تعيين…';

  @override
  String get fixEraseAction => 'مسح…';

  @override
  String get computerRestarting => 'جارٍ إعادة التشغيل…';

  @override
  String get computerRestarted => 'تمت إعادة التشغيل. ملفاتك كلها موجودة.';

  @override
  String get computerUpdateTitle => 'يتوفر تحديث';

  @override
  String get computerUpdateBody =>
      'أدوات وإصلاحات جديدة جاهزة. يعيد التحديث تشغيل هذا الكمبيوتر: تبقى ملفاتك، وتُغلق النوافذ المفتوحة والبرامج قيد التشغيل.';

  @override
  String get computerUpdateBotWorking =>
      'يعمل بوت على هذا الكمبيوتر الآن. سيوقف التحديث ما يفعله.';

  @override
  String get computerUpdateNow => 'التحديث الآن';

  @override
  String get computerUpdateLater => 'لاحقًا';

  @override
  String get computerUpdateConfirmTitle => 'تحديث هذا الكمبيوتر؟';

  @override
  String get computerUpdateMenu => 'تحديث الكمبيوتر';

  @override
  String get computerUpdating => 'جارٍ التحديث…';

  @override
  String get computerUpdated => 'تم التحديث. ملفاتك كلها موجودة.';

  @override
  String get computerUpdateBusyTitle => 'لا يزال أمر قيد التشغيل';

  @override
  String get computerUpdateBusyBody =>
      'التحديث الآن يوقفه. انتظر حتى ينتهي، أو حدّث على أي حال.';

  @override
  String get computerUpdateAnyway => 'التحديث على أي حال';

  @override
  String resetSheetTitle(String name) {
    return 'إعادة تعيين $name';
  }

  @override
  String resetSheetBusy(String bots) {
    return 'لن يتمكن $bots من استخدامه لمدة دقيقة تقريبًا.';
  }

  @override
  String get resetSheetBusyNone => 'لا يمكن استخدامه لمدة دقيقة تقريبًا.';

  @override
  String get resetOptionSystem => 'إعادة تعيين النظام مع الاحتفاظ بملفاتي';

  @override
  String get resetOptionSystemHelp =>
      'يصلح عمليات التثبيت المعطلة والإعدادات والبرامج العالقة.';

  @override
  String get resetOptionErase => 'مسح كل شيء';

  @override
  String get resetOptionEraseHelp => 'العودة إلى كمبيوتر جديد تمامًا.';

  @override
  String get resetKept => 'ما يبقى';

  @override
  String get resetRemoved => 'ما يُزال';

  @override
  String get resetKeptFiles => 'ملفاتك في workspace';

  @override
  String get resetKeptSettings => 'الاسم والإعدادات والبوتات';

  @override
  String get resetKeptRestorePoints => 'نقاط الاستعادة';

  @override
  String get resetRemovedApps => 'التطبيقات والأدوات التي ثبتها';

  @override
  String get resetRemovedPrograms => 'البرامج قيد التشغيل';

  @override
  String get resetRemovedCaches =>
      'ذاكرات التخزين المؤقت وإعدادات المجلد الرئيسي';

  @override
  String get resetRemovedFiles => 'كل ملف، بما في ذلك workspace';

  @override
  String get resetSavePoint => 'حفظ نقطة استعادة أولًا';

  @override
  String get resetSavePointHelp => 'لتتمكن من التراجع خلال 7 أيام';

  @override
  String eraseTypeName(String name) {
    return 'اكتب $name للتأكيد';
  }

  @override
  String get resetConfirmSystem => 'إعادة تعيين النظام';

  @override
  String get resetConfirmErase => 'مسح كل شيء';

  @override
  String get resetStepSaving => 'جارٍ حفظ نقطة استعادة';

  @override
  String get resetStepWipingSystem => 'جارٍ إزالة التطبيقات والإعدادات';

  @override
  String get resetStepWipingErase => 'جارٍ مسح كل الملفات';

  @override
  String get resetStepRestarting => 'جارٍ بدء نظام جديد';

  @override
  String resettingStatus(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'جارٍ إعادة التعيين… $stepString من $totalString';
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

    return 'جارٍ المسح… $stepString من $totalString';
  }

  @override
  String get resetLeaveHint =>
      'يمكنك مغادرة هذه الشاشة. ستستمر العملية من تلقاء نفسها.';

  @override
  String get resetDone => 'النظام الجديد جاهز';

  @override
  String get eraseDone => 'تم مسح الكمبيوتر';

  @override
  String get resetFailed => 'لم تكتمل إعادة التعيين';

  @override
  String get resetUndoHint =>
      'يعيد التراجع كل شيء كما كان. تبقى نقطة الاستعادة لمدة 7 أيام.';

  @override
  String get restoredPrevious => 'أُعيد كل شيء كما كان';

  @override
  String get usageThisMonth => 'هذا الشهر';

  @override
  String usageDuration(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$hoursString س $minutesString د';
  }

  @override
  String get usageCostNote =>
      'لا يُحتسب إلا أثناء تشغيله. لا يكلف شيئًا وهو في وضع السكون.';

  @override
  String get usageNone => 'لم يُستخدم بعد هذا الشهر';

  @override
  String get sleepTimerTitle => 'يدخل في وضع السكون بعد';

  @override
  String sleepTimerMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString د';
  }

  @override
  String get sleepTimerHour => 'ساعة واحدة';

  @override
  String get sleepTimerHelp =>
      'لا يحدث ذلك أبدًا أثناء عمل بوت أو استخدامك له. الانتظار لمدة أطول يبقيه قيد التشغيل لفترة أطول، وهذا يكلف أكثر.';

  @override
  String sleepTimerSaved(String label) {
    return 'يدخل في وضع السكون بعد $label بلا نشاط';
  }

  @override
  String get storageTitle => 'التخزين';

  @override
  String storageOf(String total) {
    return 'من $total';
  }

  @override
  String get storageFiles => 'ملفاتك';

  @override
  String get storageApps => 'التطبيقات والأدوات';

  @override
  String get storageCaches => 'ذاكرات التخزين المؤقت';

  @override
  String get storageBrowser => 'المتصفح';

  @override
  String get storageOther => 'أخرى';

  @override
  String get storageFree => 'مساحة فارغة';

  @override
  String storageFreeUp(String size) {
    return 'تحرير $size';
  }

  @override
  String get storageNothingToClean => 'لا توجد ذاكرات تخزين مؤقت لمسحها';

  @override
  String storageFreed(String size) {
    return 'تم تحرير $size';
  }

  @override
  String get storageAsleep => 'أيقظ الكمبيوتر لمعرفة ما يشغل المساحة.';

  @override
  String get processesTitle => 'قيد التشغيل الآن';

  @override
  String get processesNone => 'لا شيء قيد التشغيل سوى الكمبيوتر نفسه.';

  @override
  String get processesAsleep => 'لا شيء يعمل أثناء وضع السكون.';

  @override
  String get processStop => 'إيقاف';

  @override
  String processStopTitle(String name) {
    return 'إيقاف $name؟';
  }

  @override
  String get processStopMessage => 'سيضيع كل ما لم يُحفظ.';

  @override
  String processStopped(String name) {
    return 'تم إيقاف $name';
  }

  @override
  String processLine(String duration, String cpu, String memory) {
    return '$duration · المعالج $cpu% · $memory';
  }

  @override
  String get usedByTitle => 'يستخدمه';

  @override
  String get usedByNone => 'لا يستخدم أي بوت هذا الكمبيوتر بعد.';

  @override
  String botLastActive(String when) {
    return 'آخر نشاط $when';
  }

  @override
  String get botNeverActive => 'لم ينشط بعد';

  @override
  String get restorePointsTitle => 'نقاط الاستعادة';

  @override
  String get restorePointsNone =>
      'لا شيء بعد. تحفظ البوتات نقطة استعادة قبل التغييرات الخطرة.';

  @override
  String get restorePointSaveNow => 'حفظ نقطة استعادة الآن';

  @override
  String get restorePointSaveTitle => 'حفظ نقطة استعادة';

  @override
  String get restorePointDefaultLabel => 'محفوظة يدويًا';

  @override
  String get restorePointSaved => 'تم حفظ نقطة الاستعادة';

  @override
  String restorePointsShowAll(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'عرض الكل ($nString)';
  }

  @override
  String get historyTitle => 'السجل';

  @override
  String get historyNone => 'لم يحدث شيء بعد.';

  @override
  String get historyStarted => 'الاستيقاظ';

  @override
  String get historySlept => 'الدخول في وضع السكون';

  @override
  String get historySleptIdle => 'الدخول في وضع السكون (بلا نشاط)';

  @override
  String get historyRestarted => 'إعادة التشغيل';

  @override
  String get historyReset => 'إعادة تعيين النظام';

  @override
  String get historyErased => 'مسح كل شيء';

  @override
  String get historyCheckpointCreated => 'حفظ نقطة استعادة';

  @override
  String get historyCheckpointRestored => 'الرجوع إلى نقطة استعادة';

  @override
  String historyStorageCleaned(String size) {
    return 'تحرير $size';
  }

  @override
  String get historyStorageCleanedPlain => 'تحرير مساحة';

  @override
  String historyProcessStopped(String name) {
    return 'إيقاف $name';
  }

  @override
  String get historyUpdated => 'تغيير إعداداته';

  @override
  String get historyYou => 'أنت';

  @override
  String get yourDataTitle => 'بياناتك';

  @override
  String get downloadAllFiles => 'تنزيل كل الملفات';

  @override
  String get downloadAllFilesHelp => 'ملف .zip بكل ما في workspace';

  @override
  String get downloadNothing => 'لا توجد ملفات لتنزيلها بعد.';

  @override
  String get deleteComputerHelp => 'يزيله مع نقاط الاستعادة الخاصة به';

  @override
  String get manageComputer => 'إدارة';

  @override
  String get restartComputer => 'إعادة التشغيل';

  @override
  String get resetComputerMenu => 'إعادة تعيين…';

  @override
  String get moreFixes => 'إصلاحات أخرى';

  @override
  String durationMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString د';
  }

  @override
  String durationHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString س';
  }

  @override
  String durationDays(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString يوم';
  }

  @override
  String get remoteUpdateTitle => 'حان وقت تحديث Casama';

  @override
  String get remoteUpdateBody =>
      'لم يعد هذا الإصدار من Casama مدعومًا. حدّثه لمواصلة الاستخدام.';

  @override
  String get remoteUpdateNoLink =>
      'لم يعد هذا الإصدار من Casama مدعومًا. حدّثه من المكان الذي ثبته منه.';

  @override
  String get remoteMaintenanceTitle => 'يخضع Casama للصيانة حاليًا';

  @override
  String get openLink => 'فتح';

  @override
  String get routineIdeas => 'أفكار';

  @override
  String get routineIdeasHelp => 'ابدأ من فكرة، ثم غير ما تريد.';

  @override
  String get pluginDirectory => 'مكونات إضافية تمت مراجعتها';

  @override
  String get pluginDirectoryHelp =>
      'فحصها Casama، وهي مثبتة على الإصدار الذي فُحص.';

  @override
  String get pluginOrPaste => 'أو أضف واحدًا من رابط GitHub';

  @override
  String byAuthor(String name) {
    return 'من $name';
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
  String get paywallBillingPeriod => 'فترة الفوترة';

  @override
  String get paywallNotSoldTitle => 'لا توجد خطط على هذا الخادم';

  @override
  String get paywallNotSoldBody =>
      'لا يبيع هذا الخادم خططًا، لذلك لا توجد ترقية هنا.';

  @override
  String get paywallPlansFailedTitle => 'تعذر تحميل الخطط';

  @override
  String get paywallPlansFailedBody => 'تحقق من اتصالك، ثم أعد المحاولة.';

  @override
  String paywallStoreEmptyTitle(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'لا يعرض App Store أي خطط',
      'google_play': 'لا يعرض Google Play أي خطط',
      'other': 'لا يعرض المتجر أي خطط',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreEmptyBody(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store':
          'تأكد من تسجيل الدخول إلى App Store على هذا الجهاز، ثم أعد المحاولة.',
      'google_play': 'تأكد من تسجيل الدخول إلى Google Play على هذا الجهاز، ثم أعد المحاولة.',
      'other':
          'تأكد من تسجيل الدخول إلى المتجر على هذا الجهاز، ثم أعد المحاولة.',
    });
    return '$_temp0';
  }

  @override
  String paywallSaveUpTo(int pct) {
    return 'توفير يصل إلى $pct%';
  }

  @override
  String get paywallMostPopular => 'الأكثر شيوعًا';

  @override
  String get paywallTaglinePlus => 'لك ولعدد قليل من البوتات';

  @override
  String get paywallTaglinePro => 'لطاقم بوتات نشيط وفريق صغير';

  @override
  String get paywallTaglineMax => 'للفرق التي تعمل بوتاتها طوال اليوم';

  @override
  String get paywallPerMonthShort => '/شهر';

  @override
  String paywallBilledYearly(String price) {
    return 'يُدفع $price سنويًا';
  }

  @override
  String paywallWorksOutTo(String price) {
    return 'أي ما يعادل $price/شهر';
  }

  @override
  String get paywallBilledMonthly => 'يُدفع شهريًا';

  @override
  String get paywallBilledWeekly => 'يُدفع أسبوعيًا';

  @override
  String get paywallPerWeekShort => '/أسبوع';

  @override
  String paywallPerWeekWorksOut(String price) {
    return 'أي $price أسبوعيًا';
  }

  @override
  String get paywallBilledYearlyPlain => 'يُدفع سنويًا';

  @override
  String get paywallPerYearShort => '/سنة';

  @override
  String paywallStartTrial(int n) {
    return 'بدء فترة تجريبية مجانية (الأيام: $n)';
  }

  @override
  String paywallGetPlan(String plan) {
    return 'الاشتراك في $plan';
  }

  @override
  String paywallPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص',
      many: '$count شخصًا',
      few: '$count أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
      zero: 'لا أحد',
    );
    return '$_temp0';
  }

  @override
  String paywallFactHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return 'ساعات الكمبيوتر: $hoursString';
  }

  @override
  String paywallFactRuns(int runs, String credits) {
    final intl.NumberFormat runsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runsString = runsNumberFormat.format(runs);

    return 'نحو $runsString من الردود شهريًا ($credits)';
  }

  @override
  String get billingChangePlan => 'تغيير الخطة';

  @override
  String get billingChangePlanBody => 'قارن بين كل الخطط، الشهرية أو السنوية.';

  @override
  String paywallWhatYouGet(String plan) {
    return 'ما تحصل عليه مع $plan';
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
  String get updatesRow => 'التحديثات';

  @override
  String get updatesRowSubtitle => 'أخبار من مساحة عملك';

  @override
  String get updatesEmpty => 'لا توجد تحديثات';

  @override
  String get updatesEmptyHelp =>
      'تظهر هنا إشعارات مساحة العمل والصفحات الجديدة. أما ما ترسله لك بوتاتك ففي دردشاتها.';

  @override
  String chatsNeedsYou(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أمر بانتظارك',
      many: '$n أمرًا بانتظارك',
      few: '$n أمور بانتظارك',
      two: 'أمران بانتظارك',
      one: 'أمر واحد بانتظارك',
      zero: 'لا شيء بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String suggestionInTopic(String title) {
    return 'جارٍ العمل عليه: $title';
  }

  @override
  String suggestionClosed(String title) {
    return 'ليس الآن: $title';
  }

  @override
  String openTopic(String title) {
    return 'فتح $title';
  }

  @override
  String get newTopic => 'موضوع جديد';

  @override
  String get topics => 'المواضيع';

  @override
  String get olderTopics => 'الأقدم';

  @override
  String get generalChat => 'عام';

  @override
  String get allTopics => 'كل المواضيع';

  @override
  String get cardSecrets => 'الأسرار';

  @override
  String get cardApproval => 'موافقة';

  @override
  String get cardTakeover => 'تولي التحكم';

  @override
  String get cardDevice => 'الوصول إلى الجهاز';

  @override
  String get cardSuggestion => 'اقتراح';

  @override
  String get formBack => 'رجوع';

  @override
  String get formNext => 'التالي';

  @override
  String get formSkip => 'تخطي';

  @override
  String formStep(int n, int total) {
    return 'السؤال $n من $total';
  }

  @override
  String get cardSuggestions => 'الاقتراحات';

  @override
  String suggestionsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'وجدت $n أمر يستحق الاطلاع',
      many: 'وجدت $n أمرًا يستحق الاطلاع',
      few: 'وجدت $n أمور تستحق الاطلاع',
      two: 'وجدت أمرين يستحقان الاطلاع',
      one: 'وجدت أمرًا واحدًا يستحق الاطلاع',
      zero: 'لم أجد شيئًا يستحق الاطلاع',
    );
    return '$_temp0';
  }

  @override
  String suggestionStarted(String when) {
    return 'بدأ $when';
  }

  @override
  String get suggestionStartedPlain => 'بدأ';

  @override
  String get suggestionPutAway => 'وضع جانبًا';

  @override
  String get suggestionExpired => 'منتهي الصلاحية';

  @override
  String suggestionExpiredTitle(String title) {
    return 'منتهي الصلاحية: $title';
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
      other: 'تنتهي صلاحيته خلال $nString دقيقة',
      many: 'تنتهي صلاحيته خلال $nString دقيقة',
      few: 'تنتهي صلاحيته خلال $nString دقائق',
      two: 'تنتهي صلاحيته خلال دقيقتين',
      one: 'تنتهي صلاحيته خلال دقيقة واحدة',
      zero: 'تنتهي صلاحيته الآن',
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
      other: 'تنتهي صلاحيته خلال $nString ساعة',
      many: 'تنتهي صلاحيته خلال $nString ساعة',
      few: 'تنتهي صلاحيته خلال $nString ساعات',
      two: 'تنتهي صلاحيته خلال ساعتين',
      one: 'تنتهي صلاحيته خلال ساعة واحدة',
      zero: 'تنتهي صلاحيته الآن',
    );
    return '$_temp0';
  }

  @override
  String suggestionsHandled(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تمت معالجة $n اقتراح',
      many: 'تمت معالجة $n اقتراحًا',
      few: 'تمت معالجة $n اقتراحات',
      two: 'تمت معالجة اقتراحين',
      one: 'تمت معالجة اقتراح واحد',
      zero: 'لم تتم معالجة أي اقتراح',
    );
    return '$_temp0';
  }

  @override
  String get casamaLink => 'Casama Link';

  @override
  String get linkRow => 'استخدام هذا الخادم على هاتفك';

  @override
  String get linkIntro =>
      'امنح هذا الخادم عنوانًا يصل إليه هاتفك من أي مكان. دون نطاق ودون إعدادات للموجه.';

  @override
  String get linkIntroDetails =>
      'يربط هذا الخادم بحساب مجاني على Casama Cloud. تمر حركة بيانات هاتفك عبر Cloudflare مباشرة إلى هذا الكمبيوتر، ولا تمر أبدًا عبر خوادم Casama.';

  @override
  String get linkTurnOn => 'الاستخدام على هاتفك';

  @override
  String get linkSignupsNote =>
      'يُغلق التسجيل الجديد أثناء تفعيله. لا يمكن تسجيل الدخول إلا لمن لديهم حساب هنا بالفعل.';

  @override
  String get linkStepSignIn => 'ربط هذا الخادم';

  @override
  String get linkSignInBody =>
      'وافق على هذا الرمز في الصفحة التي فُتحت للتو في متصفحك. تحقق من أن الصفحة تعرض الرمز نفسه.';

  @override
  String get linkSignInOpen => 'فتح الصفحة مجددًا';

  @override
  String get linkStepAddress => 'الحصول على عنوان';

  @override
  String get linkStepRestart => 'إعادة تشغيل الخادم';

  @override
  String get linkStepConnect => 'الاتصال';

  @override
  String get linkStateOnline => 'متصل';

  @override
  String get linkStateStarting => 'جارٍ البدء';

  @override
  String get linkStateOffline => 'غير متصل';

  @override
  String get linkStateAttention => 'يحتاج إلى انتباهك';

  @override
  String get linkStateOff => 'متوقف';

  @override
  String get linkAddress => 'العنوان';

  @override
  String get linkLocalAddress => 'على هذا الكمبيوتر';

  @override
  String get linkShowCode => 'عرض رمز تسجيل الدخول';

  @override
  String get linkCheck => 'التحقق مجددًا';

  @override
  String get linkTurnOff => 'إيقاف';

  @override
  String get linkTurnOffConfirm =>
      'إيقاف الوصول عن بُعد؟ سيتوقف العنوان عن العمل، وستفقد الهواتف الاتصال بهذا الخادم حتى تعيد تشغيله. وسيحصل على العنوان نفسه مجددًا.';

  @override
  String get linkTurningOff => 'جارٍ الإيقاف';

  @override
  String get linkNeedsOwner => 'لا يمكن تفعيل هذا إلا لمالك هذا الخادم.';

  @override
  String get linkTwoStepTip =>
      'أصبح الوصول إلى هذا الخادم ممكنًا من الإنترنت. مع تسجيل الدخول بخطوتين، لا تكفي كلمة مرور مخمنة.';

  @override
  String get linkProblemNotLinked =>
      'هذا الخادم غير مرتبط مع Casama Cloud. فعّله مجددًا لربطه.';

  @override
  String get linkProblemCloudUnreachable =>
      'تعذر الوصول إلى Casama Cloud الآن. إذا كان العنوان يعمل، فهو لا يزال يعمل.';

  @override
  String get linkProblemKeyRejected =>
      'لم يعد Casama Cloud يقبل مفتاح هذا الخادم. فعّله مجددًا لربطه.';

  @override
  String get linkProblemSuspended =>
      'أوقف Casama Cloud الوصول عن بُعد لهذا الخادم.';

  @override
  String get linkProblemRemoved =>
      'أُزيل هذا الخادم من مساحة عمله في Casama Cloud. فعّله مجددًا لربطه.';

  @override
  String get linkProblemPlanLimit =>
      'تربط خطتك في Casama Cloud عددًا أقل من الخوادم. أزل خادمًا من هناك، أو اختر خطة أعلى.';

  @override
  String get linkProblemUnknownServer =>
      'لم يعد لدى Casama Cloud عنوان لهذا الخادم. فعّله مجددًا.';

  @override
  String get linkProblemAddressChanged =>
      'تغير عنوان هذا الخادم. فعّله مجددًا لاستخدام العنوان الجديد.';

  @override
  String get connectProblemConnectorMissing =>
      'الموصل لا يعمل. تحقق من أن Docker يعمل، ثم تحقق مجددًا.';

  @override
  String get connectProblemConnectorBlocked =>
      'تحظر هذه الشبكة الاتصال. السبب المعتاد هو شبكة VPN أو جدار حماية صارم (المنفذ الصادر 7844).';

  @override
  String get linkProblemAddressUnanswered =>
      'كل شيء متصل، لكن العنوان لا يستجيب بعد. قد يستغرق العنوان الجديد دقيقة.';

  @override
  String get linkServers => 'الخوادم المرتبطة';

  @override
  String linkServersHelp(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'تربط خطتك $limit خادم.',
      many: 'تربط خطتك $limit خادمًا.',
      few: 'تربط خطتك $limit خوادم.',
      two: 'تربط خطتك خادمين.',
      one: 'تربط خطتك خادمًا واحدًا.',
      zero: 'لا تربط خطتك أي خادم.',
    );
    return '$_temp0';
  }

  @override
  String get linkServersNone =>
      'لا توجد خوادم مرتبطة بعد. على خادمك الخاص، افتح الإعدادات، ثم Casama Link.';

  @override
  String linkServerRemoveConfirm(String name) {
    return 'إزالة $name؟ سيتوقف عنوانه عن العمل. يمكن ربط الخادم مجددًا لاحقًا.';
  }

  @override
  String get linkStatusActive => 'لديه عنوان';

  @override
  String get linkStatusParked => 'لم يظهر مؤخرًا';

  @override
  String get linkStatusSuspended => 'معلق';

  @override
  String get pairDevice => 'تسجيل الدخول على جهاز آخر';

  @override
  String get pairDeviceRow => 'عرض رمز يمسحه هاتفك';

  @override
  String get otherDevicesTitle => 'تنزيل Casama على أجهزتك الأخرى';

  @override
  String get otherDevicesRowApple =>
      'iPhone وiPad وMac وApple Watch وSafari والويب';

  @override
  String get otherDevicesRowAll => 'الهاتف والساعة وسطح المكتب والمتصفح والويب';

  @override
  String get otherDevicesIntro =>
      'تبقى دردشاتك وبوتاتك وموافقاتك و«المكتبة» متزامنة على أجهزتك.';

  @override
  String get otherDevicesScanQr => 'امسح الرمز بهاتفك لفتح casama.ai/download';

  @override
  String get otherDevicesAllDownloads => 'كل التنزيلات';

  @override
  String get otherDevicesItemMacTitle => 'Mac';

  @override
  String get otherDevicesItemMacSubtitle => 'تطبيق Mac أصلي لسطح المكتب';

  @override
  String get otherDevicesItemIosTitle => 'iPhone وiPad';

  @override
  String get otherDevicesItemIosSubtitle =>
      'الدردشة والمكالمات الصوتية والموافقات أينما كنت';

  @override
  String get otherDevicesItemIosWatchTitle => 'iPhone وiPad وApple Watch';

  @override
  String get otherDevicesItemIosAppStoreSubtitle => 'متوفر على App Store';

  @override
  String get otherDevicesItemIosDownloadSubtitle =>
      'متوفر عبر casama.ai/download';

  @override
  String get otherDevicesItemIosMacTitle => 'iPhone وiPad وMac';

  @override
  String get otherDevicesItemIosMacSubtitle => 'تطبيقات للهاتف والساعة وMac';

  @override
  String get otherDevicesItemAppleWatchTitle => 'Apple Watch';

  @override
  String get otherDevicesItemAppleWatchSubtitle =>
      'طلبات صوتية وموافقات ومضاعفات على معصمك';

  @override
  String get otherDevicesItemSafariTitle => 'ملحق Safari';

  @override
  String get otherDevicesItemSafariSubtitle =>
      'اسأل عن أي علامة تبويب مباشرة في Safari';

  @override
  String get otherDevicesItemWebTitle => 'تطبيق الويب';

  @override
  String get otherDevicesItemWebSubtitle => 'افتح مساحة عملك على app.casama.ai';

  @override
  String get otherDevicesItemWearOsTitle => 'ساعة Wear OS';

  @override
  String get otherDevicesItemWearOsSubtitle =>
      'الصوت والمربعات والموافقات على معصمك';

  @override
  String get otherDevicesItemAndroidTitle => 'Android وWear OS';

  @override
  String get otherDevicesItemAndroidSubtitle =>
      'الهاتف والجهاز اللوحي والساعة على Google Play';

  @override
  String get otherDevicesItemWindowsTitle => 'Windows';

  @override
  String get otherDevicesItemWindowsSubtitle =>
      'احصل على Casama من Microsoft Store';

  @override
  String get otherDevicesItemLinuxTitle => 'Linux';

  @override
  String get otherDevicesItemLinuxSubtitle => 'AppImage وأرشيف tarball وSnap';

  @override
  String get otherDevicesItemChromeTitle => 'إضافة Chrome';

  @override
  String get otherDevicesItemChromeSubtitle =>
      'لوحة جانبية لمتصفحات Chrome وBrave وArc وVivaldi';

  @override
  String get otherDevicesItemEdgeTitle => 'إضافة Edge';

  @override
  String get otherDevicesItemEdgeSubtitle =>
      'اسأل عن أي علامة تبويب مباشرة من Edge';

  @override
  String get otherDevicesItemEdgeFirefoxTitle => 'إضافات Edge وFirefox';

  @override
  String get otherDevicesItemEdgeFirefoxSubtitle =>
      'متوفرة على Edge Add-ons وFirefox Add-ons';

  @override
  String get otherDevicesItemFirefoxTitle => 'إضافة Firefox';

  @override
  String get otherDevicesItemFirefoxSubtitle =>
      'شريط جانبي لمتصفح Firefox على سطح المكتب وAndroid';

  @override
  String get webGetAppRailLabel => 'تنزيل التطبيق';

  @override
  String get webGetAppSidebarMac => 'تنزيل تطبيق Mac';

  @override
  String get webGetAppSidebarWindows => 'تنزيل تطبيق Windows';

  @override
  String get webGetAppSidebarLinux => 'تنزيل تطبيق Linux';

  @override
  String webGetAppSheetTitle(String os) {
    return 'تنزيل Casama لنظام $os';
  }

  @override
  String get webGetAppSheetSubtitle =>
      'البوتات والمحادثات والملفات والإجراءات الروتينية نفسها، بسرعة أكبر وعلى بعد اختصار واحد.';

  @override
  String get webGetAppPerkDock => 'يبقى في Dock مع إشعارات أصلية';

  @override
  String get webGetAppPerkBrowser =>
      'ذاكرة تخزين مؤقت أسرع دون اتصال ومتصفح مدمج في التطبيق';

  @override
  String get webGetAppPerkComputer =>
      'اربط كمبيوترك الخاص أو استضف الخادم بنفسك بنقرة واحدة';

  @override
  String get webGetAppDownloadMac => 'تنزيل لنظام Mac';

  @override
  String get webGetAppDownloadWindows => 'تنزيل من Microsoft Store';

  @override
  String get webGetAppDownloadLinux => 'تنزيل لنظام Linux';

  @override
  String get webGetAppDownloadAndroid => 'تنزيل من Google Play';

  @override
  String get webGetAppDownloadIosStore => 'تنزيل من App Store';

  @override
  String get webGetAppDownloadIosBeta =>
      'الانضمام إلى النسخة التجريبية على iPhone (TestFlight)';

  @override
  String get webGetAppSecondaryHomebrew => 'أو التثبيت عبر Homebrew';

  @override
  String get webGetAppSecondaryWindowsInstaller => 'مثبت مباشر';

  @override
  String get webGetAppSecondarySnap => 'التثبيت من Snap Store';

  @override
  String get webGetAppPhoneQrTitle => 'على هاتفك أيضًا';

  @override
  String get webGetAppPhoneQrBody =>
      'امسح الرمز لتنزيل التطبيق على Android أو iPhone ووافق على الخطوات بلمسة واحدة.';

  @override
  String get webGetAppAllPlatforms => 'جميع الأجهزة وإضافات المتصفح';

  @override
  String get webGetAppHideSidebar => 'إخفاء من الشريط الجانبي';

  @override
  String webNativeCardTitle(String os) {
    return 'تنزيل Casama لنظام $os';
  }

  @override
  String get webNativeCardDesktopBody =>
      'إشعارات أصلية، ووصول من Dock، وسرعة دون اتصال، ومتصفح مدمج.';

  @override
  String get webNativeCardMobileBody =>
      'إشعارات فورية لملخصات الصباح، وموافقات بلمسة واحدة، ومكالمات صوتية.';

  @override
  String webNativeCardPrimary(String os) {
    return 'تنزيل تطبيق $os';
  }

  @override
  String get webNativeCardAllDevices => 'جميع الأجهزة';

  @override
  String get webOpenInAppLabel => 'فتح في تطبيق Casama';

  @override
  String webNotificationsNativeFallback(String os) {
    return 'أو نزّل Casama لنظام $os للحصول على تنبيهات موثوقة';
  }

  @override
  String get pairDeviceHelp =>
      'امسح هذا الرمز بكاميرا هاتفك. أو في تطبيق Casama على الهاتف: تسجيل الدخول، ثم مسح رمز.';

  @override
  String get pairDeviceWarning =>
      'أي شخص يمسحه يُسجل دخوله بحسابك. يعمل مرة واحدة، لبضع دقائق.';

  @override
  String pairDeviceServer(String host) {
    return 'يسجل الدخول إلى $host';
  }

  @override
  String get pairDeviceNewCode => 'رمز جديد';

  @override
  String get pairDeviceExpired => 'انتهت صلاحية هذا الرمز.';

  @override
  String get pairDeviceNotReachable =>
      'لا يستجيب هذا الخادم إلا على هذا الكمبيوتر، لذلك لا يمكن للهاتف الوصول إليه بعد.';

  @override
  String get pairDeviceNotReachableOther =>
      'لا يعمل عنوان هذا الخادم إلا على شبكته الخاصة. اطلب من مديره عنوانًا يمكن للآخرين الوصول إليه.';

  @override
  String get pairDeviceCopyLink => 'نسخ الرابط';

  @override
  String get pairDeviceLinkCopied =>
      'تم نسخ الرابط. الصقه في Casama for Chrome أو على جهاز آخر.';

  @override
  String get pairDeviceConnectChrome => 'ربط Chrome';

  @override
  String get pairDeviceChromeDone => 'تم تسجيل الدخول إلى Casama for Chrome.';

  @override
  String get pairDeviceChromeFinish =>
      'أكمل الخطوات في علامة تبويب Casama for Chrome التي فُتحت.';

  @override
  String get pairDeviceChromeMissing =>
      'لم يُثبت Casama for Chrome في هذا المتصفح.';

  @override
  String pairDeviceChromeFailed(String error) {
    return 'تعذر تسجيل الدخول إلى Casama for Chrome. $error';
  }

  @override
  String get scanToSignIn => 'مسح رمز من الكمبيوتر';

  @override
  String get scanToSignInTitle => 'مسح الرمز';

  @override
  String get scanToSignInHelp =>
      'على كمبيوتر سجلت الدخول عليه، افتح الإعدادات، ثم «تسجيل الدخول على جهاز آخر».';

  @override
  String pairSignInTo(String host) {
    return 'تسجيل الدخول إلى $host؟';
  }

  @override
  String get pairSignInBody =>
      'يسجل الرمز دخول هذا الجهاز إلى الحساب الذي عرضه.';

  @override
  String pairSwitchServerBody(String current, String host) {
    return 'يستخدم هذا الجهاز $current الآن. تسجيل الدخول إلى $host ينقله إليه.';
  }

  @override
  String get pairSigningIn => 'جارٍ تسجيل الدخول';

  @override
  String get pairCodeInvalid =>
      'لم يعد هذا الرمز صالحًا. اعرض رمزًا جديدًا وامسحه مجددًا.';

  @override
  String get pairLinkInvalid => 'هذا ليس رمز تسجيل دخول إلى Casama.';

  @override
  String get linkServerTitle => 'ربط خادم';

  @override
  String linkServerBody(String name) {
    return 'يريد $name الاتصال بحسابك على Casama Cloud.';
  }

  @override
  String get linkServerCode => 'الرمز على الخادم';

  @override
  String get linkServerCheck =>
      'لا تربطه إلا إذا بدأت هذا على خادمك الخاص وكان يعرض الرمز نفسه.';

  @override
  String get linkServerWhat =>
      'يحصل على عنوان عام ويمكنه إرسال إشعارات إليك. لا يمكنه إنفاق رصيدك.';

  @override
  String get linkServerApprove => 'ربط';

  @override
  String get linkServerDone => 'تم الربط';

  @override
  String linkServerDoneBody(String name) {
    return 'عد إلى $name. سيكمل من تلقاء نفسه.';
  }

  @override
  String get linkServerInvalid =>
      'لم يعد هذا الرمز صالحًا. ابدأ من جديد على خادمك.';

  @override
  String get linkServerEnterCode => 'الرمز الذي يعرضه خادمك';

  @override
  String get linkServerFind => 'بحث';

  @override
  String get linkServerNeedAdmin =>
      'يمكن لمالكي مساحة العمل ومسؤوليها فقط ربط خادم.';

  @override
  String get localDockerStopped => 'توقف خادمك لأن Docker لا يعمل';

  @override
  String get localDockerStoppedBody =>
      'يعمل خادم Casama الخاص بك في Docker على هذا الكمبيوتر. افتح Docker وسيعيد Casama الاتصال تلقائيًا بمجرد عودة الخادم، وقد يستغرق ذلك دقيقة.';

  @override
  String get serverOfflineTitle => 'خادمك غير متصل';

  @override
  String get serverOfflineBody =>
      'هل الكمبيوتر الذي يشغله قيد التشغيل وغير نائم؟ ستتم إعادة الاتصال تلقائيًا.';

  @override
  String get signUpsClosed =>
      'لا يقبل هذا الخادم حسابات جديدة. سجل الدخول بحساب لديك هنا بالفعل.';

  @override
  String get signUpsByInvitation =>
      'الحسابات الجديدة هنا بدعوة فقط. استخدم عنوان البريد الإلكتروني الذي تلقيت الدعوة عليه.';

  @override
  String get linkPrivateNotifications => 'إشعارات خاصة';

  @override
  String get linkPrivateNotificationsHelp =>
      'تصل الإشعارات إلى هاتفك عبر Casama Cloud. عند تفعيل هذا الخيار، لا تحمل أي نص وتقول فقط «نشاط جديد»؛ ويحمّل التطبيق الباقي من هذا الخادم.';

  @override
  String get linkInvites => 'السماح للمدعوين بالتسجيل';

  @override
  String get linkInvitesHelp =>
      'عند الإيقاف: لا يمكن لأحد إنشاء حساب جديد. عند التفعيل: يمكن لمن تدعوهم عبر البريد الإلكتروني ذلك. يؤدي تغييره إلى إعادة تشغيل الخادم.';

  @override
  String get stayAwakeTitle => 'إبقاء هذا الكمبيوتر مستيقظًا';

  @override
  String get stayAwakeOff => 'إيقاف';

  @override
  String get stayAwakePluggedIn => 'موصول بالكهرباء';

  @override
  String get stayAwakeLidClosed => 'الغطاء مغلق';

  @override
  String get stayAwakeHelpOff =>
      'لا تصل البوتات وهاتفك إلى هذا الكمبيوتر إلا عندما يكون مستيقظًا. «موصول بالكهرباء» يمنعه من السكون تلقائيًا، و«الغطاء مغلق» يبقيه يعمل أيضًا مع إغلاق الغطاء.';

  @override
  String get stayAwakeNotNeeded =>
      'يبدأ عند تشغيل «استخدام هذا الكمبيوتر للبوتات» أو خادم Casama الخاص بك.';

  @override
  String get stayAwakeHoldingPlugged =>
      'قيد التشغيل: لن ينام هذا الكمبيوتر وهو موصول بالكهرباء. ويمكن للشاشة أن تنطفئ مع ذلك.';

  @override
  String get stayAwakeHoldingLid =>
      'قيد التشغيل: يواصل هذا الكمبيوتر العمل مع إغلاق الغطاء ما دام موصولًا بالكهرباء. افصله عن الكهرباء وسينام كالمعتاد. ضعه في مكان يبقى فيه باردًا.';

  @override
  String get stayAwakePaused =>
      'متوقف مؤقتًا أثناء العمل على البطارية. يستأنف عند توصيله بالكهرباء.';

  @override
  String get stayAwakeNeedsApproval =>
      'لمواصلة العمل مع إغلاق الغطاء، اسمح لـ Casama في إعدادات النظام → عام → عناصر تسجيل الدخول. إلى ذلك الحين يبقى مستيقظًا فقط والغطاء مفتوح.';

  @override
  String get stayAwakeOpenLoginItems => 'فتح عناصر تسجيل الدخول';

  @override
  String get stayAwakeHelperMissing =>
      'لا تستطيع هذه النسخة من Casama مواصلة العمل مع إغلاق الغطاء. استخدم النسخة المنزّلة من casama.ai لذلك. يبقى مستيقظًا والغطاء مفتوح.';

  @override
  String get stayAwakeFailed =>
      'تعذّر تغيير إعدادات السكون لهذا الكمبيوتر، لذا قد ينام.';

  @override
  String get linkLiveView => 'العرض المباشر بعيدًا عن هنا';

  @override
  String get linkLiveViewIncluded =>
      'مشمول في خطتك. بعيدًا عن هذا الكمبيوتر، تُعرض شاشة البوت مباشرة عبر خادم الترحيل في Casama Cloud.';

  @override
  String get linkLiveViewPlan =>
      'متاح مع Plus وما فوقها على Casama Cloud. بعيدًا عن هذا الكمبيوتر، ترى شاشة البوت مرة كل ثانية تقريبًا. وعلى هذا الكمبيوتر تكون مباشرة دائمًا.';

  @override
  String get liveAwayNeedsPlan =>
      'بعيدًا عن كمبيوتر الخادم، يتوفر الفيديو المباشر مع Plus وما فوقها على Casama Cloud. وحتى ذلك الحين يتجدد عرض الشاشة مرة كل ثانية تقريبًا.';

  @override
  String get chatShareExport => 'المشاركة أو التصدير';

  @override
  String get chatShareExportHelp =>
      'احفظ هذه الدردشة كملف، أو أنشئ رابطًا للقراءة فقط إليها.';

  @override
  String get chatExportMarkdown => 'التصدير بتنسيق Markdown';

  @override
  String get chatExportMarkdownHelp => 'ملف نصي يمكن لأي شخص قراءته';

  @override
  String get chatExportJson => 'التصدير بتنسيق JSON';

  @override
  String get chatExportJsonHelp => 'للتطبيقات والبرامج النصية الأخرى';

  @override
  String get chatShareLink => 'مشاركة رابط للقراءة فقط';

  @override
  String get chatShareLinkHelp => 'يمكن لأي شخص لديه الرابط قراءة هذه الدردشة';

  @override
  String get chatStopSharing => 'إيقاف مشاركة الرابط';

  @override
  String get chatStopSharingHelp => 'يتوقف الرابط عن العمل';

  @override
  String get chatMakePublicTitle => 'مشاركة هذه الدردشة عبر رابط؟';

  @override
  String get chatMakePublicBody =>
      'يمكن لأي شخص لديه الرابط قراءة هذه الدردشة كما تراها. تُدرج الملفات المرفقة بأسمائها، ولا تُشارك. يمكنك إيقاف المشاركة في أي وقت.';

  @override
  String get chatMakePublic => 'إنشاء رابط';

  @override
  String get chatLinkTitle => 'رابط للقراءة فقط';

  @override
  String get chatLinkBody =>
      'تم النسخ. لا يظهر الرابط في محركات البحث. إنشاء رابط جديد يوقف هذا الرابط.';

  @override
  String get chatSharingStopped => 'لم يعد الرابط يعمل';

  @override
  String get creationDuplicate => 'إنشاء نسخة';

  @override
  String creationDuplicated(String title) {
    return 'تم إنشاء نسخة: «$title»';
  }

  @override
  String get slackInstall => 'إضافة إلى Slack';

  @override
  String slackInstallHelp(String bot) {
    return 'اربط مساحة عمل Slack بخطوة واحدة. يرد $bot هناك على الإشارات (@) والرسائل المباشرة.';
  }

  @override
  String get slackInstallFinish => 'أكمل الخطوات في Slack، ثم عد إلى هنا.';

  @override
  String get helpAndSupport => 'المساعدة والدعم';

  @override
  String get helpAndSupportRow =>
      'اسأل مساعدة Casama، أو تواصل معنا، أو اطلع على الأدلة';

  @override
  String get casamaHelp => 'مساعدة Casama';

  @override
  String get casamaHelpPitch =>
      'إجابات فورية من أدلتنا ومن حسابك. وشخص حقيقي على بعد ضغطة واحدة.';

  @override
  String get supportIntro =>
      'لديك أسئلة، أو مشكلة في عملية شراء، أو شيء لا يعمل؟ اكتب لنا.';

  @override
  String supportSelfHosted(String host) {
    return 'تعمل مساحة عملك على $host. لتسجيل الدخول والحسابات والخطط، اسأل من يدير ذلك الخادم. يمكننا المساعدة في التطبيق نفسه.';
  }

  @override
  String get supportTalkToPerson => 'التحدث إلى شخص';

  @override
  String get contactSupport => 'التواصل مع الدعم';

  @override
  String contactSupportRow(String email) {
    return 'راسل فريقنا على $email';
  }

  @override
  String get sendFeedback => 'إرسال ملاحظات';

  @override
  String get sendFeedbackRow =>
      'أفكار، وما يعجبك وما لا يعجبك. نقرأ كل ملاحظة.';

  @override
  String get feedbackHelp =>
      'أخبرنا بما تريد أن يفعله Casama، أو ما تحبه، أو ما أعاقك.';

  @override
  String get feedbackKindPrompt => 'ما نوع الملاحظات؟';

  @override
  String get feedbackKindIdea => 'فكرة';

  @override
  String get feedbackKindLike => 'يعجبني';

  @override
  String get feedbackKindDislike => 'لا يعجبني';

  @override
  String get feedbackKindConfusing => 'مربك';

  @override
  String get feedbackMessageLabel => 'ملاحظاتك';

  @override
  String get feedbackMessageHint =>
      'مثلًا: أتمنى لو أستطيع تثبيت دردشة في الأعلى.';

  @override
  String get feedbackContactOk => 'يمكنكم التواصل معي بشأن هذا';

  @override
  String get feedbackContactOkHelp =>
      'قد نراسلك بسؤال، أو نخبرك عند الانتهاء منه.';

  @override
  String get feedbackNote =>
      'يُرسل معها إصدار تطبيقك وخطتك. هل لديك مشكلة في حسابك أو في عملية شراء؟ استخدم «التواصل مع الدعم» بدلًا من ذلك.';

  @override
  String get feedbackThanks => 'شكرًا! نقرأ كل ملاحظة.';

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
  String get supportIdeasBoard => 'لوحة الأفكار';

  @override
  String get supportIdeasBoardHelp =>
      'اطلع على ما طلبه الآخرون، وصوّت لما تريده بعد ذلك';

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
      'أخبرنا بما يحدث. سنرد عبر البريد الإلكتروني.';

  @override
  String get contactSupportHelpMail =>
      'أخبرنا بما يحدث. سيفتح هذا تطبيق البريد الإلكتروني مع ملء التفاصيل.';

  @override
  String get supportSend => 'إرسال';

  @override
  String get supportWriteEmail => 'فتح البريد الإلكتروني';

  @override
  String get supportTopicPrompt => 'ما الموضوع؟';

  @override
  String get supportTopicBilling => 'الفوترة والمشتريات';

  @override
  String get supportTopicBroken => 'شيء لا يعمل';

  @override
  String get supportTopicAccount => 'الحساب وتسجيل الدخول';

  @override
  String get supportTopicQuestion => 'سؤال أو فكرة';

  @override
  String get supportTopicOther => 'شيء آخر';

  @override
  String get supportMessageLabel => 'رسالتك';

  @override
  String get supportMessageHint => 'ماذا حدث، وما الذي كنت تتوقعه؟';

  @override
  String get supportMessageMore =>
      'أضف جملة أو جملتين: ما الذي كنت تفعله وما الخطأ الذي حدث.';

  @override
  String get supportIncludeChat => 'تضمين محادثتي مع مساعدة Casama';

  @override
  String get supportIncludeChatHelp => 'حتى لا تضطر إلى شرح الأمر مرتين.';

  @override
  String get supportDetailsNote =>
      'نضيف إصدار تطبيقك ومعرفات مساحة عملك وحسابك حتى نتمكن من العثور على حسابك. ولا نضيف دردشاتك أبدًا.';

  @override
  String get supportSentTitle => 'تم إرسال الرسالة';

  @override
  String supportSentBody(String email, String reference) {
    return 'سنرد على $email. الرقم المرجعي لطلبك هو $reference.';
  }

  @override
  String supportNoMailApp(String email) {
    return 'لم يُعثر على تطبيق بريد إلكتروني، لذلك نسخنا رسالتك. الصقها في رسالة بريد إلكتروني إلى $email.';
  }

  @override
  String get supportGuides => 'الأدلة والأسئلة الشائعة';

  @override
  String get supportGuidesHelp => 'مساعدة خطوة بخطوة لكل شيء في Casama';

  @override
  String get introVideoTitle => 'تعرف على طريقة عمل Casama';

  @override
  String get introVideoSubtitle => 'فيلم مدته دقيقة ونصف';

  @override
  String get supportIntroVideo => 'مشاهدة الفيلم التعريفي';

  @override
  String get introVideoFailed =>
      'تعذر تشغيل الفيلم. تحقق من اتصالك وأعد المحاولة.';

  @override
  String get introVideoOnYoutube => 'المشاهدة على YouTube';

  @override
  String get introVideoReplay => 'إعادة المشاهدة';

  @override
  String get supportIntroVideoHelp =>
      'تعرف على ما يمكن أن يفعله Casama في دقيقة ونصف';

  @override
  String get supportRate => 'تقييم Casama';

  @override
  String get supportRateHelp => 'أخبر الآخرين برأيك في صفحة المتجر';

  @override
  String get supportIds => 'معرفات الدعم';

  @override
  String get supportIdsHelp =>
      'قد يطلبها فريق الدعم. تساعد في العثور على حسابك ومشترياتك، ولا تمنح أي شخص حق الوصول.';

  @override
  String supportWorkspaceId(String name) {
    return 'معرف مساحة العمل · $name';
  }

  @override
  String get supportWorkspaceIdHelp =>
      'وهو أيضًا معرف الشراء في App Store وGoogle Play';

  @override
  String get supportAccountId => 'معرف الحساب';

  @override
  String get supportCopyAll => 'نسخ كل التفاصيل';

  @override
  String get supportCopyAllHelp =>
      'إصدار التطبيق والنظام الأساسي والمعرفات، للصقها في رسالة';

  @override
  String get supportNewChat => 'محادثة جديدة';

  @override
  String get supportAskHint => 'اسأل عن أي شيء يخص Casama';

  @override
  String get supportAiNote =>
      'مساعدة Casama تعمل بالذكاء الاصطناعي وقد ترتكب أخطاء. ترى خطتك وأخطاء البوتات، لا دردشاتك.';

  @override
  String get supportGreeting =>
      'مرحبًا! أنا مساعدة Casama. اسألني عن Casama أو خطتك أو مشكلة تواجهها. إذا لم أتمكن من حلها، فسأحيلها إلى فريق الدعم لدينا.';

  @override
  String get supportStarterPurchase => 'لم تكتمل عملية الشراء';

  @override
  String get supportStarterCancel => 'كيف ألغي خطتي؟';

  @override
  String get supportStarterBot => 'البوت لا يرد';

  @override
  String get supportStarterHowTo => 'ما الذي يمكن أن تفعله بوتاتي؟';

  @override
  String get supportAskPerson => 'سؤال شخص حقيقي';

  @override
  String get supportHandoffTitle => 'إرسال هذا إلى فريق الدعم لدينا؟';

  @override
  String get supportHandoffButton => 'المراجعة والإرسال';

  @override
  String get supportThinking => 'جارٍ البحث في الأمر…';

  @override
  String get supportAssistantError =>
      'تعذر على مساعدة Casama الإجابة. أعد المحاولة، أو اسأل شخصًا حقيقيًا.';

  @override
  String get supportAssistantLimit =>
      'لا تستطيع مساعدة Casama الإجابة عن المزيد الآن. يمكن لشخص حقيقي المساعدة.';

  @override
  String get purchaseHelp => 'مشكلة في عملية شراء؟ الحصول على المساعدة';

  @override
  String get adminReports => 'Reports';

  @override
  String get adminSupport => 'Support';

  @override
  String get report => 'إبلاغ';

  @override
  String get reportAndBlock => 'إبلاغ وحظر';

  @override
  String get reportReply => 'الإبلاغ عن الرد';

  @override
  String get reportBot => 'الإبلاغ عن البوت';

  @override
  String get reportBotRow => 'هناك مشكلة في اسمه أو وصفه أو ردوده';

  @override
  String get reportPerson => 'الإبلاغ عن شخص';

  @override
  String get reportGalleryItem => 'الإبلاغ عن عنصر في المعرض';

  @override
  String get reportGalleryRequest => 'الإبلاغ عن الطلب';

  @override
  String get reportWorkspace => 'الإبلاغ عن مساحة العمل';

  @override
  String get reportHelp =>
      'أخبر القائمين على هذا الخادم بالمشكلة. يراجعون كل بلاغ.';

  @override
  String get reportPersonHelp =>
      'أخبر القائمين على هذا الخادم بما حدث. وسنحظر هذا الشخص لك أيضًا.';

  @override
  String get reportNote => 'أي شيء آخر ينبغي أن يعرفوه (اختياري)';

  @override
  String reportAlsoBlock(String name) {
    return 'حظر $name أيضًا';
  }

  @override
  String get reportSent => 'شكرًا. أُرسل بلاغك للمراجعة.';

  @override
  String get reportReasonSpam => 'رسائل مزعجة أو احتيال';

  @override
  String get reportReasonSexual => 'محتوى جنسي';

  @override
  String get reportReasonViolence => 'عنف أو تهديدات';

  @override
  String get reportReasonHarassment => 'مضايقة أو خطاب كراهية';

  @override
  String get reportReasonIllegal => 'محتوى غير قانوني أو خطير';

  @override
  String get reportReasonImpersonation => 'انتحال شخصية';

  @override
  String get reportReasonOther => 'شيء آخر';

  @override
  String get thisPerson => 'هذا الشخص';

  @override
  String blockPerson(String name) {
    return 'حظر $name';
  }

  @override
  String blocked(String name) {
    return 'تم حظر $name';
  }

  @override
  String get blockHelp =>
      'لا يمكن للأشخاص المحظورين دعوتك إلى مساحة عمل، ولن تصلك أي رسائل منهم.';

  @override
  String get blockedPeople => 'الأشخاص المحظورون';

  @override
  String get blockedPeopleRow => 'أشخاص لا يمكنهم دعوتك أو التواصل معك';

  @override
  String get noBlockedPeople => 'لا يوجد أي شخص محظور';

  @override
  String get unblock => 'إلغاء الحظر';

  @override
  String get emailTips => 'نصائح وأخبار عبر البريد الإلكتروني';

  @override
  String get emailTipsHelp =>
      'نصائح للبدء وتحديثات من حين لآخر. تصلك دائمًا رسائل البريد الإلكتروني المتعلقة بخطتك وحسابك.';

  @override
  String get reportsInApp => 'بلاغات من التطبيق';

  @override
  String get reportsNone =>
      'لا توجد بلاغات مفتوحة. تظهر هنا البلاغات التي يرسلها الأشخاص من التطبيق.';

  @override
  String get reportsPublicLinks => 'روابط عامة تم الإبلاغ عنها';

  @override
  String get reportsNoLinks => 'لم يتم الإبلاغ عن أي روابط عامة.';

  @override
  String reportsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بلاغ',
      many: '$count بلاغًا',
      few: '$count بلاغات',
      two: 'بلاغان',
      one: 'بلاغ واحد',
      zero: 'لا توجد بلاغات',
    );
    return '$_temp0';
  }

  @override
  String get reportsTakeDown => 'إزالة';

  @override
  String get reportsRestore => 'استعادة';

  @override
  String get reportKindReply => 'رد بوت';

  @override
  String get reportKindBot => 'بوت';

  @override
  String get reportKindPerson => 'شخص';

  @override
  String get reportKindGallery => 'عنصر في المعرض';

  @override
  String get reportKindWorkspace => 'مساحة عمل';

  @override
  String get reportMarkActioned => 'تمت المعالجة';

  @override
  String reportSuspendWorkspace(String name) {
    return 'تعليق مساحة العمل $name';
  }

  @override
  String get reportDismiss => 'تجاهل: لا توجد مشكلة';

  @override
  String get supportWebTitle => 'مساعدة Casama على الموقع';

  @override
  String get supportWebOn => 'مفعلة';

  @override
  String get supportWebOff => 'متوقفة';

  @override
  String supportWebPaused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم إيقاف $count عنوان IP مؤقتًا',
      many: 'تم إيقاف $count عنوان IP مؤقتًا',
      few: 'تم إيقاف $count عناوين IP مؤقتًا',
      two: 'تم إيقاف عنواني IP مؤقتًا',
      one: 'تم إيقاف عنوان IP واحد مؤقتًا',
      zero: 'لا توجد عناوين IP موقوفة',
    );
    return '$_temp0';
  }

  @override
  String supportWebGaps(int count) {
    return 'عرض الأسئلة التي لم يُجب عنها ($count)';
  }

  @override
  String get ticketsOpen => 'مفتوحة';

  @override
  String get ticketsClosed => 'مغلقة';

  @override
  String get ticketsAll => 'الكل';

  @override
  String get ticketsNone => 'لا توجد رسائل هنا.';

  @override
  String get ticketClose => 'إغلاق';

  @override
  String get ticketReopen => 'إعادة الفتح';

  @override
  String get serviceStatus => 'الحالة';

  @override
  String get supportStatus => 'حالة Casama Cloud';

  @override
  String get supportStatusHelp => 'تحقق مما إذا كان هناك عطل الآن';

  @override
  String get galleryChatSuggestionLabel => 'من المعرض';

  @override
  String get galleryChatAdd => 'إضافة';

  @override
  String galleryChatAdded(String name) {
    return 'تمت إضافة $name';
  }

  @override
  String galleryChatReads(String things) {
    return 'يقرأ: $things';
  }

  @override
  String get galleryChatRunsCode => 'يشغل تعليمات برمجية';

  @override
  String get galleryChatComputer => 'يستخدم كمبيوتر';

  @override
  String galleryChatNeeds(String apps) {
    return 'يحتاج إلى: $apps';
  }

  @override
  String get galleryChatDraftLabel => 'مسودة مهارة';

  @override
  String get galleryChatShowInstructions => 'عرض التعليمات';

  @override
  String get galleryChatHideInstructions => 'إخفاء التعليمات';

  @override
  String get galleryChatSaveSkill => 'الحفظ في مهاراتي';

  @override
  String get galleryChatSaved => 'تم الحفظ';

  @override
  String get galleryChatSavedSkill => 'تم الحفظ في مهاراتك';

  @override
  String get galleryChatSubmit => 'الإرسال إلى المعرض';

  @override
  String galleryChatSubmitTitle(String name) {
    return 'إرسال $name إلى المعرض؟';
  }

  @override
  String get galleryChatSubmitBody =>
      'يراجعه أحد المشرفين أولًا. وبعد قبوله، يمكن لأي شخص العثور عليه واستخدامه. يظهر اسمك المعروض بصفتك المؤلف، ولا يظهر بريدك الإلكتروني أبدًا.';

  @override
  String get galleryChatSent => 'تم الإرسال';

  @override
  String get galleryChatSubmitted => 'تم الإرسال إلى المعرض للمراجعة';

  @override
  String get galleryChatSubmissionsOff =>
      'لا يقبل هذا الخادم مساهمات في المعرض.';

  @override
  String get galleryPicksTitle => 'اختيارات لك';

  @override
  String get galleryPicksHelp =>
      'ابدأ بمجموعة من المهارات والتطبيقات والإجراءات الروتينية المناسبة لك. يمكنك تغيير أي شيء لاحقًا.';

  @override
  String get galleryPicksAdd => 'إضافة هذه المجموعة';

  @override
  String get galleryPicksSkip => 'التخطي حاليًا';

  @override
  String galleryPicksAddNamed(String name) {
    return 'إضافة $name';
  }

  @override
  String get galleryPicksBestMatch => 'الأنسب لك';

  @override
  String get galleryPicksInside => 'المحتويات';

  @override
  String galleryPicksBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بوت',
      many: '$count بوتًا',
      few: '$count بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا توجد بوتات',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهارة',
      many: '$count مهارة',
      few: '$count مهارات',
      two: 'مهارتان',
      one: 'مهارة واحدة',
      zero: 'لا توجد مهارات',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روتين',
      many: '$count روتينًا',
      few: '$count إجراءات روتينية',
      two: 'روتينان',
      one: 'روتين واحد',
      zero: 'لا توجد إجراءات روتينية',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيق',
      many: '$count تطبيقًا',
      few: '$count تطبيقات',
      two: 'تطبيقان',
      one: 'تطبيق واحد',
      zero: 'لا توجد تطبيقات',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksPlugins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكون إضافي',
      many: '$count مكونًا إضافيًا',
      few: '$count مكونات إضافية',
      two: 'مكونان إضافيان',
      one: 'مكون إضافي واحد',
      zero: 'لا توجد مكونات إضافية',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نمط',
      many: '$count نمطًا',
      few: '$count أنماط',
      two: 'نمطان',
      one: 'نمط واحد',
      zero: 'لا توجد أنماط',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksAdded(String name) {
    return 'تمت إضافة $name';
  }

  @override
  String galleryPicksAddedNeedsApps(String name, String apps) {
    return 'تمت إضافة $name. اربط $apps في «التطبيقات» لإكمال الإعداد.';
  }

  @override
  String galleryPicksPending(String name) {
    return 'سيراجع أحد المسؤولين $name قبل إضافته.';
  }

  @override
  String get galleryPolicyTitle => 'المعرض';

  @override
  String get galleryPolicyRow => 'ما يمكن للأشخاص هنا إضافته من المعرض';

  @override
  String get galleryPolicyMode => 'من يمكنه الإضافة';

  @override
  String get galleryPolicyOpen => 'مفتوح';

  @override
  String get galleryPolicyOpenHelp =>
      'يمكن لأي شخص هنا إضافة أي شيء غير محظور.';

  @override
  String get galleryPolicyApproval => 'الاستئذان أولًا';

  @override
  String get galleryPolicyApprovalHelp =>
      'تتطلب الإضافة موافقة أحد المسؤولين أولًا، للعناصر التي تختارها أدناه.';

  @override
  String get galleryPolicyAllowlist => 'المسموح به فقط';

  @override
  String get galleryPolicyAllowlistHelp =>
      'لا يمكن للأشخاص إضافة إلا ما في قائمة المسموح به.';

  @override
  String get galleryPolicyApprovalFor => 'الاستئذان أولًا بشأن';

  @override
  String get galleryPolicyRunsCode => 'العناصر التي تشغل تعليمات برمجية';

  @override
  String get galleryPolicyApps => 'العناصر التي تربط تطبيقات';

  @override
  String get galleryPolicyAll => 'كل شيء';

  @override
  String get galleryPolicyAllowed => 'مسموح به';

  @override
  String get galleryPolicyAllowedHelp =>
      'يُضاف دون استئذان. مع «المسموح به فقط»، هي الأشياء الوحيدة التي يمكن للأشخاص إضافتها.';

  @override
  String get galleryPolicyBlocked => 'محظور';

  @override
  String get galleryPolicyBlockedHelp => 'لا يمكن لأحد هنا إضافة هذه العناصر.';

  @override
  String get galleryPolicyAddItem => 'إضافة من المعرض';

  @override
  String get galleryPolicyNone => 'لا شيء بعد';

  @override
  String get galleryPolicySearch => 'البحث في المعرض';

  @override
  String get galleryPolicyNoResults => 'لا شيء في المعرض يطابق البحث.';

  @override
  String get galleryPolicySaved => 'تم حفظ قواعد المعرض';

  @override
  String galleryPolicyRemove(String name) {
    return 'إزالة $name';
  }

  @override
  String get galleryPolicyAdminsOnly =>
      'يمكن للمسؤولين والمالكين فقط تغيير هذا.';

  @override
  String get galleryPolicyWaiting => 'بانتظار الموافقة';

  @override
  String galleryPolicyRequestedBy(String name) {
    return 'طلب من $name';
  }

  @override
  String get galleryPolicyApprove => 'موافقة';

  @override
  String get galleryPolicyDecline => 'رفض';

  @override
  String galleryPolicyApproved(String name) {
    return 'تمت الموافقة على $name وإضافته';
  }

  @override
  String galleryPolicyDeclined(String name) {
    return 'تم رفض $name';
  }

  @override
  String galleryPolicyApproveFailed(String name, String error) {
    return 'تمت الموافقة، لكن تعذرت إضافة $name. $error';
  }

  @override
  String get galleryDigestEmails => 'اختيارات المعرض الشهرية';

  @override
  String get galleryDigestHelp =>
      'ما يصل إلى ست مهارات وتطبيقات وإجراءات روتينية جديدة تناسب ما تستخدمه، مرة واحدة في الشهر.';

  @override
  String get newsletterTitle => 'رسالة Casama الشهرية';

  @override
  String get newsletterHelp =>
      'ما الجديد وما القادم، مرة واحدة في الشهر على الأكثر.';

  @override
  String get newsletterSignUp =>
      'أرغب في تلقي رسالة Casama الشهرية عبر البريد الإلكتروني: ما الجديد وما القادم، مرة واحدة في الشهر على الأكثر.';

  @override
  String get newsletterCardTitle => 'تلقي رسالة Casama الشهرية؟';

  @override
  String get newsletterCardBody =>
      'ما الجديد وما القادم، مرة واحدة في الشهر على الأكثر. يمكنك الإيقاف في أي وقت.';

  @override
  String get newsletterCardYes => 'نعم، أرغب في ذلك';

  @override
  String get newsletterCardNo => 'لا، شكرًا';

  @override
  String get newsletterCardDone =>
      'تمت إضافتك إلى القائمة. يمكنك إيقاف ذلك في أي وقت من الإعدادات.';

  @override
  String get galleryKindApp => 'تطبيق';

  @override
  String get galleryKindApps => 'التطبيقات';

  @override
  String get galleryKindBot => 'بوت جاهز';

  @override
  String get galleryKindBots => 'بوتات جاهزة';

  @override
  String get galleryKindRoutine => 'روتين';

  @override
  String get galleryKindRoutines => 'الإجراءات الروتينية';

  @override
  String get galleryKindPlugin => 'مكون إضافي';

  @override
  String get galleryKindPlugins => 'المكونات الإضافية';

  @override
  String get galleryKindSet => 'مجموعة جاهزة';

  @override
  String get galleryKindSets => 'مجموعات جاهزة';

  @override
  String get galleryTabBrowse => 'تصفح';

  @override
  String get galleryTabInstalled => 'المثبتة';

  @override
  String get gallerySearchEverything => 'البحث في كل شيء';

  @override
  String get galleryNewBadge => 'جديد';

  @override
  String get galleryRowPicks => 'اختيارات';

  @override
  String get galleryRowNew => 'الجديد';

  @override
  String get galleryRowTrending => 'الأكثر رواجًا هذا الأسبوع';

  @override
  String get galleryRowMostUsed => 'الأكثر استخدامًا';

  @override
  String get galleryRowWorksWith => 'يعمل مع ما لديك';

  @override
  String get galleryRowSets => 'مجموعات جاهزة';

  @override
  String get galleryRowSeasonal => 'مناسب لهذا الموسم';

  @override
  String get galleryFilterFree => 'مجاني';

  @override
  String get galleryFilterPlan => 'يستخدم الرصيد';

  @override
  String get galleryFilterSelfHosted => 'يعمل على خادمك الخاص';

  @override
  String get galleryFilterComputer => 'يحتاج إلى كمبيوتر';

  @override
  String get galleryNoFilterMatches => 'لا شيء يطابق عوامل التصفية هذه';

  @override
  String get galleryClearFilters => 'مسح عوامل التصفية';

  @override
  String get galleryRequestThis => 'طلب هذا';

  @override
  String get galleryAskCasama => 'اطلب من Casama إنشاءه';

  @override
  String galleryAskPrompt(String query) {
    return 'اصنع لي شيئًا لهذا: $query';
  }

  @override
  String get galleryAccessTitle => 'ما يمكنه الوصول إليه';

  @override
  String galleryAccessReads(String things) {
    return 'يقرأ: $things';
  }

  @override
  String get galleryAccessRunsCode => 'يشغل تعليمات برمجية';

  @override
  String get galleryAccessComputer => 'يستخدم كمبيوتر';

  @override
  String get galleryAccessNothing => 'لا يقرأ أو يغير أي شيء يخصك';

  @override
  String get galleryCreditsNone => 'لا يستخدم أي رصيد';

  @override
  String get galleryCreditsLow => 'يستخدم رصيدًا قليلًا';

  @override
  String get galleryCreditsMedium => 'يستخدم بعض الرصيد';

  @override
  String get galleryCreditsHigh => 'يستخدم رصيدًا كبيرًا';

  @override
  String get galleryTryIt => 'تجربته';

  @override
  String galleryUsedBy(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يستخدمه $shown شخص',
      many: 'يستخدمه $shown شخصًا',
      few: 'يستخدمه $shown أشخاص',
      two: 'يستخدمه شخصان',
      one: 'يستخدمه شخص واحد',
      zero: 'لا يستخدمه أحد بعد',
    );
    return '$_temp0';
  }

  @override
  String galleryRunsFinish(int percent) {
    return 'تكتمل $percent% من عمليات التشغيل';
  }

  @override
  String get galleryAbout => 'حول';

  @override
  String get galleryMadeByCasama => 'من إنشاء Casama';

  @override
  String get galleryMadeByCommunity => 'من إنشاء المجتمع';

  @override
  String get galleryMadeReviewed => 'تمت مراجعته';

  @override
  String get galleryReviewedHelp => 'اجتاز اختباراته في هذا الإصدار';

  @override
  String galleryMoreFrom(String name) {
    return 'المزيد من $name';
  }

  @override
  String galleryVersion(int version) {
    return 'الإصدار $version';
  }

  @override
  String galleryUpdatedOn(String date) {
    return 'تاريخ التحديث: $date';
  }

  @override
  String galleryRemixOf(String name) {
    return 'نسخة معدلة من $name';
  }

  @override
  String galleryChangesTitle(String name) {
    return 'ما الذي تغير في $name';
  }

  @override
  String get galleryBreaking => 'يعمل بطريقة مختلفة';

  @override
  String galleryAuthorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر في المعرض',
      many: '$count عنصرًا في المعرض',
      few: '$count عناصر في المعرض',
      two: 'عنصران في المعرض',
      one: 'عنصر واحد في المعرض',
      zero: 'لا توجد عناصر في المعرض',
    );
    return '$_temp0';
  }

  @override
  String get galleryAuthorEmpty => 'لا يوجد شيء في المعرض من هذا المؤلف بعد.';

  @override
  String get galleryInstalledWorkspace => 'في مساحة العمل هذه';

  @override
  String get galleryInstalledDevice => 'الأنماط على هذا الجهاز';

  @override
  String get galleryInstalledEmptyTitle => 'لم تُضف أي عناصر بعد';

  @override
  String get galleryInstalledEmpty =>
      'تظهر هنا المهارات والتطبيقات والإجراءات الروتينية والأنماط التي تضيفها من المعرض، مع تحديثاتها.';

  @override
  String get galleryInstalledError => 'تعذر تحميل العناصر المثبتة.';

  @override
  String galleryUpdatesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تحديث',
      many: '$count تحديثًا',
      few: '$count تحديثات',
      two: 'تحديثان',
      one: 'تحديث واحد',
      zero: 'لا توجد تحديثات',
    );
    return '$_temp0';
  }

  @override
  String get galleryUpdate => 'تحديث';

  @override
  String galleryUpdated(String name) {
    return 'تم تحديث $name';
  }

  @override
  String galleryUpdateFromTo(int from, int to) {
    return 'الإصدار $from ← $to';
  }

  @override
  String galleryUpdateAskTitle(String name) {
    return 'تحديث $name؟';
  }

  @override
  String get galleryUpdateAccessHelp =>
      'يمكن للإصدار الجديد فعل أكثر مما يفعله إصدارك الحالي:';

  @override
  String get galleryUpdateBreakingHelp =>
      'يعمل الإصدار الجديد بطريقة مختلفة، لذا تحقق منه بعد التحديث.';

  @override
  String galleryUpdateNowReads(String things) {
    return 'يقرأ الآن: $things';
  }

  @override
  String galleryUpdateNowWrites(String action) {
    return 'يمكنه الآن: $action';
  }

  @override
  String get galleryUpdateNowRunsCode => 'يشغل الآن تعليمات برمجية';

  @override
  String get galleryUpdateNowComputer => 'يستخدم الآن كمبيوتر';

  @override
  String get galleryRemove => 'إزالة';

  @override
  String galleryRemoveTitle(String name) {
    return 'إزالة $name؟';
  }

  @override
  String get galleryRemoveHelp =>
      'ستتم إزالته من مساحة العمل هذه. يمكنك إضافته مجددًا من المعرض.';

  @override
  String galleryRemoved(String name) {
    return 'تمت إزالة $name';
  }

  @override
  String get galleryRetired => 'لم يعد متوفرًا في المعرض';

  @override
  String get galleryRetiredReplaced => 'لم يعد متوفرًا في المعرض؛ يوجد بديل له';

  @override
  String get gallerySeeReplacement => 'عرض البديل';

  @override
  String get galleryForgetLook => 'إزالة من هذه القائمة';

  @override
  String galleryWizardTitle(String name) {
    return 'إضافة $name';
  }

  @override
  String get galleryWizardAdd => 'إضافة';

  @override
  String get galleryWizardRequired => 'املأ هذا الحقل';

  @override
  String galleryWizardSetIncludes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يتضمن $count عنصر',
      many: 'يتضمن $count عنصرًا',
      few: 'يتضمن $count عناصر',
      two: 'يتضمن عنصرين',
      one: 'يتضمن عنصرًا واحدًا',
      zero: 'لا يتضمن أي عنصر',
    );
    return '$_temp0';
  }

  @override
  String get galleryWizardNeeds => 'ما يحتاج إليه';

  @override
  String galleryWizardNeedsSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهارة، تمت إضافتها لك',
      many: '$count مهارة، تمت إضافتها لك',
      few: '$count مهارات، تمت إضافتها لك',
      two: 'مهارتان، تمت إضافتهما لك',
      one: 'مهارة واحدة، تمت إضافتها لك',
      zero: 'لا توجد مهارات',
    );
    return '$_temp0';
  }

  @override
  String galleryWizardNeedsApps(String apps) {
    return 'تطبيقات يجب ربطها: $apps';
  }

  @override
  String get galleryWizardBot => 'إضافة إلى أي بوت';

  @override
  String get galleryWizardPickBot => 'اختيار بوت';

  @override
  String get galleryWizardSetBotHelp =>
      'تُضاف الإجراءات الروتينية للمجموعة إليه. وبدونه لن تُضاف.';

  @override
  String get galleryWizardSetNotAdded => 'لم تتم الإضافة';

  @override
  String get galleryWizardNeedsTitle => 'ربط تطبيقاتك';

  @override
  String galleryWizardNeedsHelp(String name) {
    return 'يعمل $name بمجرد ربط هذه التطبيقات.';
  }

  @override
  String get galleryWizardSkillAdded => 'تمت الإضافة';

  @override
  String get galleryWizardConnected => 'مرتبط';

  @override
  String get galleryWizardConnect => 'ربط';

  @override
  String galleryWizardConnectInApps(String name) {
    return 'اربط $name من الإعدادات ← التطبيقات.';
  }

  @override
  String get galleryWizardContinue => 'متابعة';

  @override
  String get galleryWizardSkip => 'لاحقًا';

  @override
  String galleryWizardDoneTitle(String name) {
    return 'أصبح $name جاهزًا';
  }

  @override
  String get galleryWizardDoneHelp => 'ستجده مع بقية أغراضك.';

  @override
  String galleryWizardDoneMissing(String apps) {
    return 'ليعمل بالكامل، يحتاج إلى ربط هذه التطبيقات: $apps';
  }

  @override
  String get galleryWizardPendingTitle => 'بانتظار الموافقة';

  @override
  String get galleryWizardPendingHelp =>
      'تتطلب مساحة عملك موافقة أحد المسؤولين أولًا. ستتم الإضافة بمجرد موافقته.';

  @override
  String get galleryRequestsTitle => 'الطلبات';

  @override
  String get galleryRequestsHelp =>
      'أفكار للمعرض. صوّت للأفكار التي تريدها؛ يختار المطورون من القمة.';

  @override
  String get galleryRequestsLinkHelp => 'اطلب شيئًا غير موجود بعد، أو صوّت';

  @override
  String get galleryRequestsTop => 'الأعلى';

  @override
  String get galleryRequestsNew => 'الأحدث';

  @override
  String get galleryRequestsEmpty => 'لا توجد طلبات بعد. كن أول من يطلب.';

  @override
  String get galleryRequestsError => 'تعذر تحميل الطلبات.';

  @override
  String get galleryRequestNew => 'طلب جديد';

  @override
  String get galleryRequestNewHelp =>
      'صف ما تريد أن يصنعه أحدهم. تُدمج الطلبات المتشابهة.';

  @override
  String get galleryRequestKind => 'النوع';

  @override
  String get galleryRequestTitleLabel => 'ماذا ينبغي أن يفعل؟';

  @override
  String get galleryRequestTitleLength => 'استخدم من 4 إلى 80 حرفًا.';

  @override
  String get galleryRequestDetails => 'التفاصيل (اختياري)';

  @override
  String get galleryRequestSend => 'إرسال الطلب';

  @override
  String get galleryRequestSent => 'تم إرسال الطلب';

  @override
  String galleryRequestSimilar(String title) {
    return 'سبق أن طُلب «$title»، لذلك ذهب صوتك إليه';
  }

  @override
  String get galleryRequestMine => 'طلبك';

  @override
  String get galleryRequestVote => 'تصويت';

  @override
  String get galleryRequestOpen => 'مفتوح';

  @override
  String get galleryRequestPlanned => 'مخطط له';

  @override
  String get galleryRequestDone => 'مكتمل';

  @override
  String get galleryRequestDeclined => 'مرفوض';

  @override
  String get gallerySubmitStart => 'الإرسال إلى المعرض';

  @override
  String get gallerySubmissionsLinkHelp =>
      'شارك نمطًا أو مهارة أو روتينًا أو بوتًا أنشأته';

  @override
  String get gallerySubmitPick => 'ماذا تريد أن تشارك؟';

  @override
  String get gallerySubmitPickHelp =>
      'اختر شيئًا أنشأته. ستتم مراجعته قبل إضافته إلى المعرض.';

  @override
  String get galleryLooksMine => 'أنماطك';

  @override
  String get gallerySubmitCurrentScheme => 'نظام الألوان المستخدم';

  @override
  String get gallerySubmitCurrentWallpaper => 'الخلفية المستخدمة';

  @override
  String get gallerySubmitMyWallpaper => 'خلفيتي';

  @override
  String gallerySubmitKindTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'app': 'إرسال تطبيق',
      'bot': 'إرسال بوت جاهز',
      'routine': 'إرسال روتين',
      'plugin': 'إرسال مكون إضافي',
      'set': 'إرسال مجموعة جاهزة',
      'theme': 'إرسال سمة',
      'scheme': 'إرسال نظام ألوان',
      'wallpaper': 'إرسال خلفية',
      'other': 'إرسال مهارة',
    });
    return '$_temp0';
  }

  @override
  String get gallerySubmitHelp =>
      'يظهر اسمك المعروض بصفتك المؤلف. لا يُشارك بريدك الإلكتروني أبدًا.';

  @override
  String get gallerySubmitName => 'الاسم';

  @override
  String get gallerySubmitNameLength => 'استخدم من 1 إلى 60 حرفًا.';

  @override
  String get gallerySubmitTags => 'الوسوم';

  @override
  String get gallerySubmitTagsHelp => 'ستة وسوم كحد أقصى، مفصولة بفواصل';

  @override
  String get gallerySubmitLicense => 'الترخيص';

  @override
  String gallerySubmitRemix(String name) {
    return 'يُنسب الفضل إلى العنصر الأصلي: $name';
  }

  @override
  String get gallerySubmitRemixUnnamed => 'يُنسب الفضل إلى عنصر المعرض الأصلي';

  @override
  String get gallerySubmitSend => 'إرسال';

  @override
  String get gallerySubmitted => 'أُرسل للمراجعة';

  @override
  String get gallerySubmissionsTitle => 'مساهماتي';

  @override
  String get gallerySubmissionsHelp => 'ما أرسلته إلى المعرض وحالته.';

  @override
  String get gallerySubmissionsSent => 'تم الإرسال';

  @override
  String get gallerySubmissionsEmpty => 'لم ترسل شيئًا بعد.';

  @override
  String get gallerySubmissionsError => 'تعذر تحميل مساهماتك.';

  @override
  String get gallerySubmissionOpen => 'قيد المراجعة';

  @override
  String get gallerySubmissionMerged => 'في المعرض';

  @override
  String get gallerySubmissionClosed => 'لم يُقبل';

  @override
  String get gallerySubmissionFailed => 'تعذر الإرسال';

  @override
  String get galleryMyItems => 'عناصرك في المعرض';

  @override
  String galleryReportsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بلاغ مفتوح',
      many: '$count بلاغًا مفتوحًا',
      few: '$count بلاغات مفتوحة',
      two: 'بلاغان مفتوحان',
      one: 'بلاغ مفتوح واحد',
      zero: 'لا توجد بلاغات مفتوحة',
    );
    return '$_temp0';
  }

  @override
  String get islandBot => 'بوت';

  @override
  String get islandNeedsOk => 'يحتاج إلى موافقتك';

  @override
  String get islandTakeOver => 'يطلب منك تولي التحكم';

  @override
  String get islandWriting => 'يكتب ردًا';

  @override
  String get islandWorking => 'يعمل';

  @override
  String get islandFinished => 'انتهى';

  @override
  String get islandStoppedProblem => 'توقف بسبب مشكلة';

  @override
  String get islandOnThisMac => 'على جهاز Mac هذا';

  @override
  String get islandStale => 'افتح Casama لمعرفة آخر المستجدات';

  @override
  String get islandOpen => 'فتح';

  @override
  String get islandStop => 'إيقاف';

  @override
  String get islandAllow => 'السماح';

  @override
  String get islandDeny => 'رفض';

  @override
  String get islandReview => 'مراجعة';

  @override
  String get islandNothing => 'لا يعمل أي بوت الآن';

  @override
  String get islandQuickAsk => 'سؤال سريع…';

  @override
  String get islandOpenCasama => 'فتح Casama';

  @override
  String get islandSettings => 'الإعدادات…';

  @override
  String get islandQuit => 'إنهاء Casama';

  @override
  String get islandAskHint => 'اسأل بوتًا…';

  @override
  String get islandNeedsYou => 'بانتظارك';

  @override
  String get islandDropHere => 'أفلت هنا لسؤال بوت';

  @override
  String get siriSignedOut => 'سجل الدخول إلى Casama أولًا.';

  @override
  String get siriOpenToFinish => 'افتح Casama للإكمال.';

  @override
  String get siriTooMany =>
      'هذه طلبات كثيرة في دقيقة واحدة. افتح Casama للمتابعة.';

  @override
  String get siriNoCredits => 'نفد رصيدك. افتح Casama لإضافة المزيد.';

  @override
  String get siriOffline => 'لا يستطيع Casama الوصول إلى الإنترنت الآن.';

  @override
  String siriNeedsYou(String bot) {
    return 'يحتاج $bot إلى موافقتك أولًا. افتح Casama لمراجعة الطلب.';
  }

  @override
  String siriBotFailed(String bot) {
    return 'واجه $bot مشكلة. افتح Casama لمعرفة ما حدث.';
  }

  @override
  String siriRepliedHidden(String bot) {
    return 'رد $bot. افتح Casama لقراءة الرد.';
  }

  @override
  String siriStillWorking(String bot) {
    return 'لا يزال $bot يعمل على ذلك. سيصلك إشعار عند الانتهاء.';
  }

  @override
  String siriAnsweredBy(String bot) {
    return 'أجاب $bot.';
  }

  @override
  String siriRoutineStarted(String routine) {
    return 'تم بدء $routine.';
  }

  @override
  String get siriNothingNeedsYou => 'لا شيء بانتظارك الآن.';

  @override
  String siriThingsNeedYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أمر بانتظارك.',
      many: '$count أمرًا بانتظارك.',
      few: '$count أمور بانتظارك.',
      two: 'أمران بانتظارك.',
      one: 'أمر واحد بانتظارك.',
      zero: 'لا شيء بانتظارك.',
    );
    return '$_temp0';
  }

  @override
  String siriNeedsYouBots(String bots) {
    return 'بانتظارك: $bots.';
  }

  @override
  String get siriComputersUnavailable =>
      'أجهزة الكمبيوتر غير متاحة لهذا الحساب.';

  @override
  String get siriNoComputers =>
      'لا توجد لديك أجهزة كمبيوتر في مساحة العمل هذه.';

  @override
  String siriStartingComputer(String computer) {
    return 'جارٍ تشغيل $computer.';
  }

  @override
  String get siriComputerFailed => 'تعذر تشغيل الكمبيوتر الآن.';

  @override
  String get siriWhichBotToStop => 'أي بوت تريد أن أوقفه؟';

  @override
  String get siriBotNotRunning => 'هذا البوت لا يعمل الآن.';

  @override
  String get siriStopped => 'تم الإيقاف.';

  @override
  String get siriStopFailed => 'تعذر إيقاف البوت الآن.';

  @override
  String get focusFilterShowingAll => 'عامل تصفية التركيز · عرض الكل';

  @override
  String focusFilterShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عامل تصفية التركيز · $count بوت ظاهر',
      many: 'عامل تصفية التركيز · $count بوتًا ظاهرًا',
      few: 'عامل تصفية التركيز · $count بوتات ظاهرة',
      two: 'عامل تصفية التركيز · بوتان ظاهران',
      one: 'عامل تصفية التركيز · بوت واحد ظاهر',
      zero: 'عامل تصفية التركيز · لا بوتات ظاهرة',
    );
    return '$_temp0';
  }

  @override
  String get under13Title => 'تطبيق Casama مخصص لمن بلغوا 13 عامًا أو أكثر';

  @override
  String get under13Body =>
      'لا يمكن لهذا الحساب استخدام Casama بناءً على الفئة العمرية المعلنة له. يمكنك تسجيل الخروج، أو تصدير بياناتك من حساب آخر.';

  @override
  String get siriSpotlightSetting => 'الإظهار في Spotlight وSiri';

  @override
  String get siriSpotlightSettingHelp =>
      'تظهر أسماء البوتات والإجراءات الروتينية وعناوين الدردشات في Spotlight وSiri على هذا الجهاز. ولا يظهر أبدًا ما يُقال في الدردشة. يتوقف هذا عند تفعيل قفل التطبيق.';

  @override
  String get geminiSetting => 'السماح لتطبيق Gemini باستخدام Casama';

  @override
  String get geminiSettingHelp =>
      'عندما تطلب من Gemini استخدام Casama، يمكنه سؤال بوتاتك، ومعرفة ما ينتظرك، وتشغيل إجراءاتك الروتينية على هذا الهاتف. لا يوافق أبدًا على أي شيء: تُفتح الطلبات هنا. تبقى الردود مخفية في مساحة عمل خاصة، أو مع «إخفاء نص الرد»، أو عند تفعيل قفل التطبيق.';

  @override
  String get geminiOff =>
      'تم إيقاف Gemini لتطبيق Casama على هذا الهاتف. فعّله في Casama: الإعدادات، الخصوصية.';

  @override
  String get islandBotWorking => 'بوت يعمل الآن';

  @override
  String get islandOnThisComputer => 'على هذا الكمبيوتر';

  @override
  String get islandOnACall => 'في مكالمة';

  @override
  String get islandStartElsewhere => 'البوتات التي تشغلها في مكان آخر';

  @override
  String get islandStartElsewhereHelp =>
      'اعرض ما تشغله على جهاز آخر، مثل Mac، على شاشة القفل في هذا الهاتف أيضًا.';

  @override
  String get islandBotsAtWork => 'بوتات تعمل';

  @override
  String islandSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      many: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا توجد خطوات',
    );
    return '$_temp0';
  }

  @override
  String get showBotsInNotch => 'عرض البوتات في النتوء';

  @override
  String get showBotsInNotchHelp =>
      'ما تفعله بوتاتك، حول الكاميرا. تعرضه أيقونة شريط القوائم في كلتا الحالتين.';

  @override
  String get notchOnHover => 'فتح النتوء عند التمرير فوقه';

  @override
  String get notchOnHoverHelp => 'عند الإيقاف: انقر على النتوء لفتحه.';

  @override
  String get sitePublishToWeb => 'النشر على الويب';

  @override
  String get sitePublishToWebHelp => 'امنحه عنوان ويب خاصًا به.';

  @override
  String get siteAddressName => 'اسم العنوان';

  @override
  String get siteAddressRules =>
      'من 3 إلى 40 حرفًا لاتينيًا صغيرًا أو رقمًا أو شرطة، يبدأ وينتهي بحرف أو رقم.';

  @override
  String get siteAddressChecking => 'جارٍ التحقق…';

  @override
  String get siteAddressAvailable => 'متاح';

  @override
  String get siteAddressTaken => 'هذا الاسم غير متاح.';

  @override
  String get siteAnyoneCanOpen => 'سيتمكن أي شخص لديه العنوان من فتحه.';

  @override
  String get sitePublish => 'نشر';

  @override
  String get siteOnTheWeb => 'على الويب';

  @override
  String get siteSearchEngines => 'السماح لمحركات البحث بالعثور عليه';

  @override
  String get siteSearchEnginesHelp => 'يُدرجه في Google ومحركات البحث الأخرى.';

  @override
  String get siteSearchEnginesPaid => 'يتطلب خطة مدفوعة.';

  @override
  String get siteUseOwnDomain => 'استخدام نطاقك الخاص';

  @override
  String get siteUnpublish => 'إلغاء النشر';

  @override
  String get siteUnpublishTitle => 'إلغاء نشر هذا الموقع؟';

  @override
  String get siteUnpublishBody =>
      'لن يُفتح بعد الآن على عناوين الويب الخاصة به. يبقى في «المكتبة».';

  @override
  String get siteHostLive => 'منشور';

  @override
  String get siteHostWaitingForDns => 'بانتظار DNS';

  @override
  String get siteHostGettingCertificate => 'جارٍ الحصول على الشهادة';

  @override
  String get siteHostNeedsAttention => 'يحتاج إلى انتباهك';

  @override
  String get siteHostPaused => 'متوقف مؤقتًا';

  @override
  String get siteHostSuspended => 'معلق';

  @override
  String get settingsDomains => 'النطاقات';

  @override
  String get settingsDomainsHelp => 'افتح مواقعك على نطاق تملكه.';

  @override
  String get settingsSearchHint => 'البحث في الإعدادات';

  @override
  String settingsSearchNone(String query) {
    return 'لا توجد إعدادات تطابق «$query».';
  }

  @override
  String get domainsEmpty =>
      'اربط نطاقًا تملكه، مثل bakery.com، وسيُفتح موقعك عليه.';

  @override
  String get domainsConnectOwn => 'ربط نطاق تملكه';

  @override
  String get domainStateLive => 'منشور';

  @override
  String get domainStateWaitingDns => 'بانتظار DNS';

  @override
  String get domainStateWaitingCert => 'جارٍ الحصول على الشهادة';

  @override
  String get domainStatePaused => 'متوقف مؤقتًا';

  @override
  String get domainStateNeedsAttention => 'يحتاج إلى انتباهك';

  @override
  String get domainNoSite => 'لا يوجد موقع بعد';

  @override
  String get domainConnectField => 'نطاقك';

  @override
  String get domainConnectHelp =>
      'اكتبه بالشكل bakery.com أو www.bakery.com أو shop.bakery.com.';

  @override
  String get domainConnectSite => 'الموقع المعروض';

  @override
  String get domainSiteNone => 'لا شيء';

  @override
  String get domainSiteNoneHelp => 'لا يعرض النطاق أي شيء حتى تختار موقعًا.';

  @override
  String get domainConnect => 'ربط';

  @override
  String get domainClaimTitle => 'إثبات ملكيتك';

  @override
  String get domainClaimBody =>
      'ربطت مساحة عمل أخرى هذا النطاق. أضف هذا السجل لإثبات أنه ملكك، ثم اضغط «ربط» مجددًا.';

  @override
  String get domainRecordType => 'النوع';

  @override
  String get domainRecordName => 'الاسم';

  @override
  String get domainRecordValue => 'القيمة';

  @override
  String get domainSite => 'الموقع';

  @override
  String get domainPickSite => 'اختيار موقع';

  @override
  String get domainHosts => 'العناوين';

  @override
  String get domainPrimary => 'أساسي';

  @override
  String get domainPrimaryHelp =>
      'يصل الزوار إلى هنا؛ وتحولهم العناوين الأخرى إليه.';

  @override
  String get domainMakePrimary => 'التعيين كأساسي';

  @override
  String get domainRecordsTitle => 'السجلات المطلوب إضافتها';

  @override
  String get domainRecordsAtCloudflare =>
      'أضف هذه السجلات في Cloudflare، واضبطها على «DNS only».';

  @override
  String domainRecordsAt(String provider) {
    return 'أضف هذه السجلات في إعدادات DNS لدى $provider.';
  }

  @override
  String get domainRecordsGeneric =>
      'أضف هذه السجلات حيث تُدار إعدادات DNS لنطاقك، وعادة ما تكون الشركة التي اشتريته منها.';

  @override
  String get domainRecordsNone => 'لا شيء لإضافته. كل شيء جاهز.';

  @override
  String get domainRecordOptional => 'اختياري';

  @override
  String domainRecordForward(String from, String to) {
    return 'فعّل إعادة التوجيه من $from إلى $to لدى الشركة التي اشتريت منها النطاق.';
  }

  @override
  String get domainRecordFound => 'تم العثور عليه';

  @override
  String get domainRecordNotFound => 'لم يُعثر عليه بعد';

  @override
  String get domainCheckAgain => 'التحقق مجددًا';

  @override
  String get domainCheckTooSoon => 'تحققنا للتو. أعد المحاولة بعد بضع ثوانٍ.';

  @override
  String get domainChecksItself =>
      'نتحقق تلقائيًا أيضًا، لذا يمكنك مغادرة هذه الشاشة.';

  @override
  String get domainHistory => 'السجل';

  @override
  String get domainEventConnected => 'تم الربط';

  @override
  String get domainEventProved => 'تم العثور على السجلات';

  @override
  String get domainEventLive => 'منشور';

  @override
  String get domainEventNeedsDns => 'لا يزال بانتظار DNS';

  @override
  String get domainEventFailed => 'تعذر إكمال الإعداد';

  @override
  String get domainEventDisconnected => 'أُزيلت السجلات، لذلك أُلغي الربط';

  @override
  String get domainEventPaused => 'متوقف مؤقتًا: خطتك لا تشمله';

  @override
  String get domainEventResumed => 'عاد للعمل';

  @override
  String get domainEventRemoved => 'أُلغي الربط';

  @override
  String get domainEventClaim => 'طُلب إثبات الملكية';

  @override
  String get domainEventClaimAttempt => 'حاولت مساحة عمل أخرى ربطه';

  @override
  String get domainEventOverLimit => 'تجاوز حد خطتك';

  @override
  String get domainEventSuspended => 'معلق';

  @override
  String get domainEventOther => 'تم التحديث';

  @override
  String domainDisconnectTitle(String name) {
    return 'إلغاء ربط $name؟';
  }

  @override
  String get domainDisconnectBody =>
      'لن يُفتح موقعك على هذا النطاق بعد الآن. يمكنك بعد ذلك إزالة سجلاته لدى شركة DNS.';

  @override
  String get domainsFind => 'البحث عن نطاق';

  @override
  String get domainsEmptyBuy => 'اشتر نطاقًا لموقعك، أو اربط نطاقًا تملكه.';

  @override
  String get domainFindField => 'اسم أو بضع كلمات';

  @override
  String get domainFindHint => 'مخبز';

  @override
  String get domainFindHelp => 'الأسعار سنوية وقبل الضريبة.';

  @override
  String get domainFindNone => 'لم يُعثر على أسماء. جرب كلمات أخرى.';

  @override
  String get domainFindNotOffered =>
      'شراء النطاقات غير متاح في هذا التطبيق. لا يزال بإمكانك ربط نطاق تملكه.';

  @override
  String domainPricePerYear(String price) {
    return '$price سنويًا بالإضافة إلى الضريبة';
  }

  @override
  String domainRenewsAt(String price) {
    return 'يتجدد بسعر $price';
  }

  @override
  String get domainReasonTaken => 'محجوز';

  @override
  String get domainReasonPremium => 'اسم مميز، غير معروض للبيع هنا';

  @override
  String get domainReasonNotSold => 'غير معروض للبيع هنا';

  @override
  String get domainBuy => 'شراء';

  @override
  String domainBuyTitle(String name) {
    return 'شراء $name';
  }

  @override
  String domainBuyPrice(String price, String renew) {
    return '$price للسنة الأولى، ثم $renew سنويًا، بالإضافة إلى الضريبة.';
  }

  @override
  String get domainBuyFinal =>
      'عمليات البيع نهائية بمجرد تسجيل النطاق. وإذا تعذر تسجيله، تسترد المبلغ كاملًا.';

  @override
  String get domainBuyTerms => 'أوافق على شروط النطاق';

  @override
  String get domainBuyReadTerms => 'قراءة الشروط';

  @override
  String get domainRenewAuto => 'التجديد التلقائي';

  @override
  String get domainRenewAutoHelp =>
      'يُخصم المبلغ من طريقة الدفع المحفوظة قبل انتهاء صلاحيته بنحو أسبوعين.';

  @override
  String get domainBuySite => 'الموقع المعروض';

  @override
  String get domainBuyPayInBrowser =>
      'أكمل الدفع في متصفحك. ستتابع هذه الشاشة التقدم.';

  @override
  String get domainContactTitle => 'بيانات الاتصال';

  @override
  String get domainContactHelp =>
      'الشخص أو النشاط التجاري المسجل باسمه النطاق. تحافظ جهات التسجيل على سرية هذه البيانات.';

  @override
  String get domainContactFirstName => 'الاسم الأول';

  @override
  String get domainContactLastName => 'اسم العائلة';

  @override
  String get domainContactOrganization => 'النشاط التجاري (اختياري)';

  @override
  String get domainContactAddress1 => 'العنوان';

  @override
  String get domainContactAddress2 => 'سطر العنوان 2 (اختياري)';

  @override
  String get domainContactCity => 'المدينة';

  @override
  String get domainContactState => 'الولاية أو المنطقة';

  @override
  String get domainContactZip => 'الرمز البريدي';

  @override
  String get domainContactCountry => 'رمز البلد';

  @override
  String get domainContactCountryHint => 'US';

  @override
  String get domainContactPhone => 'الهاتف';

  @override
  String get domainContactPhoneHint => '+1 415 555 0100';

  @override
  String get domainContactEmail => 'البريد الإلكتروني';

  @override
  String get domainContactRequired => 'مطلوب';

  @override
  String get domainContactCountryInvalid => 'استخدم رمزًا من حرفين، مثل US';

  @override
  String get domainContactPhoneInvalid =>
      'استخدم الصيغة الدولية، مثل +1 415 555 0100';

  @override
  String get domainContactEmailInvalid => 'أدخل بريدًا إلكترونيًا صالحًا';

  @override
  String get domainContactSave => 'حفظ';

  @override
  String get domainContactSaved => 'تم حفظ بيانات الاتصال.';

  @override
  String get domainContactChangeNote =>
      'تسري التغييرات على كل نطاق اشترته مساحة العمل هذه. يجب تأكيد أي بريد إلكتروني جديد مرة أخرى.';

  @override
  String get domainOrderTitle => 'طلبك';

  @override
  String get domainOrderWaitingPayment => 'بانتظار إتمام الدفع في المتصفح.';

  @override
  String domainOrderRegistering(String name) {
    return 'جارٍ تسجيل $name…';
  }

  @override
  String domainOrderSettingUp(String name) {
    return 'جارٍ إعداد $name…';
  }

  @override
  String domainOrderRefunding(String name) {
    return 'تعذر تسجيل $name. جارٍ استرداد المبلغ…';
  }

  @override
  String domainOrderRefunded(String name) {
    return 'تعذر تسجيل $name، لذا استرددنا لك المبلغ كاملًا.';
  }

  @override
  String get domainOrderAbandoned =>
      'لم يُدفع هذا الطلب، لذا لم يُخصم أي مبلغ.';

  @override
  String get domainOrderNeedsAttention =>
      'حدث خطأ في هذا الطلب. وصلنا إشعار بذلك وسنعمل على حله.';

  @override
  String domainOrderDone(String name) {
    return 'أصبح $name ملكك.';
  }

  @override
  String get domainOrderLeave =>
      'يمكنك مغادرة هذه الشاشة. سنخبرك عندما يصبح جاهزًا.';

  @override
  String get domainOrderBack => 'الرجوع إلى النطاقات';

  @override
  String domainRenewsOn(String date) {
    return 'يتجدد في $date';
  }

  @override
  String domainExpiresOn(String date) {
    return 'تنتهي صلاحيته في $date';
  }

  @override
  String domainRenewPrice(String price) {
    return '$price سنويًا بالإضافة إلى الضريبة';
  }

  @override
  String get domainRenewNow => 'الدفع والتجديد الآن';

  @override
  String get domainRenewPayInBrowser =>
      'أكمل الدفع في المتصفح. يظهر التاريخ الجديد هنا بعد الدفع.';

  @override
  String get domainRenewCharged =>
      'تم التجديد. يظهر التاريخ الجديد هنا خلال دقيقة.';

  @override
  String get domainRegistration => 'التسجيل';

  @override
  String domainExpired(String date) {
    return 'انتهت صلاحيته في $date. جدده خلال 25 يومًا من هذا التاريخ للاحتفاظ به.';
  }

  @override
  String get domainLapsed =>
      'انقضت مدة هذا النطاق. راسل الدعم للاستفسار عن استعادته، علمًا بأنها غير مضمونة.';

  @override
  String get domainSuspendedLine =>
      'هذا النطاق معلّق. راسل الدعم لمعرفة السبب.';

  @override
  String get domainVerifyTitle => 'تأكيد بريد صاحب التسجيل';

  @override
  String get domainVerifyBody =>
      'أرسلت جهة التسجيل رسالة إلى عنوان صاحب التسجيل. افتحها وأكّد، وإلا سيتوقف النطاق عن العمل.';

  @override
  String get domainVerifySendAgain => 'إعادة الإرسال';

  @override
  String get domainVerifySent =>
      'تم الإرسال. تحقق من صندوق الوارد لدى صاحب التسجيل.';

  @override
  String get domainDnsRecords => 'سجلات DNS';

  @override
  String get domainDnsRecordsHelp =>
      'البريد الإلكتروني والنطاقات الفرعية والتحقق من المواقع';

  @override
  String get domainMoveOut => 'النقل إلى جهة تسجيل أخرى';

  @override
  String domainMoveOutAfter(String date) {
    return 'يمكن نقله بعد $date';
  }

  @override
  String get domainMoveOutHelp => 'الحصول على رمز نقل لجهة تسجيل أخرى';

  @override
  String domainMoveOutTitle(String name) {
    return 'نقل $name؟';
  }

  @override
  String domainMoveOutBody(String name) {
    return 'يؤدي هذا إلى فتح قفل النطاق وعرض رمز النقل الخاص به مرة واحدة. اكتب $name للتأكيد.';
  }

  @override
  String get domainMoveOutConfirm => 'الحصول على رمز النقل';

  @override
  String domainMoveOutLocked(String date) {
    return 'يمكن نقله بعد $date.';
  }

  @override
  String get domainTransferCodeTitle => 'رمز النقل';

  @override
  String get domainTransferCodeBody =>
      'أعطِ هذا الرمز لجهة التسجيل الجديدة. لن يظهر إلا هذه المرة، لذا انسخه الآن.';

  @override
  String get domainTransferCode => 'الرمز';

  @override
  String get domainUnlocked => 'مفتوح القفل للنقل';

  @override
  String get domainLockAgain => 'إعادة القفل';

  @override
  String get domainLocked => 'تم القفل مجددًا.';

  @override
  String get domainReauthTitle => 'تسجيل الدخول مجددًا';

  @override
  String get domainReauthSendCode => 'إرسال رمز إلى بريدي';

  @override
  String domainReauthCodeSent(String email) {
    return 'أرسلنا رمزًا إلى $email.';
  }

  @override
  String get domainReauthCode => 'الرمز الوارد في البريد';

  @override
  String get domainReauthSignIn => 'تسجيل الدخول';

  @override
  String get domainReauthSignOut =>
      'سجّل الخروج ثم الدخول مجددًا، ثم أعد المحاولة.';

  @override
  String get dnsRecordsEmpty => 'لا توجد سجلات بعد.';

  @override
  String get dnsRecordAdd => 'إضافة سجل';

  @override
  String get dnsRecordEdit => 'تعديل السجل';

  @override
  String get dnsRecordManaged => 'يستخدمه موقعك على Casama';

  @override
  String get dnsRecordType => 'النوع';

  @override
  String get dnsRecordHost => 'الاسم';

  @override
  String dnsRecordHostHelp(String name) {
    return 'اتركه فارغًا للنطاق $name نفسه، أو اكتب www أو shop…';
  }

  @override
  String get dnsRecordAnswer => 'القيمة';

  @override
  String get dnsRecordTtl => 'TTL (بالثواني)';

  @override
  String get dnsRecordPriority => 'الأولوية';

  @override
  String get dnsRecordSave => 'حفظ';

  @override
  String get dnsRecordDeleteTitle => 'حذف هذا السجل؟';

  @override
  String dnsRecordDeleteBody(String type, String host, String answer) {
    return '$type $host ← $answer';
  }

  @override
  String get dnsRecordTtlInvalid => '300 ثانية أو أكثر';

  @override
  String get dnsRecordAnswerRequired => 'مطلوب';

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
  String get deleteAccountDomains => 'النطاقات المشتراة في مساحات عملك';

  @override
  String get deleteAccountDomainsBody =>
      'تظل هذه النطاقات مسجلة حتى تنتهي صلاحيتها. لن تتجدد، وستتوقف مواقعها عن العمل.';

  @override
  String get whatsNew010Sites =>
      'انشر صفحة على الويب بعنوانها الخاص، واستخدم نطاقك الخاص لها.';

  @override
  String get inAppAlertOpen => 'فتح';

  @override
  String get pushPrefsTitle => 'الإشعارات';

  @override
  String get pushPrefsHelp =>
      'اختر ما ينبّه أجهزتك. يصل كل شيء إلى صندوق الوارد في جميع الأحوال.';

  @override
  String get pushAllOn => 'الكل مفعّل';

  @override
  String pushKindOff(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'replies': 'الردود متوقفة',
      'needsYou': '«بانتظارك» متوقف',
      'routines': 'الإجراءات الروتينية والملخصات متوقفة',
      'suggestions': 'الاقتراحات ورسائل المتابعة متوقفة',
      'other': 'الحساب متوقف',
    });
    return '$_temp0';
  }

  @override
  String pushSomeOff(int count) {
    return 'أنواع متوقفة: $count';
  }

  @override
  String get pushReplies => 'الردود';

  @override
  String get pushRepliesHelp =>
      'عندما يرد بوت على شيء طلبته بعد مغادرتك المحادثة.';

  @override
  String get pushNeedsYou => 'بانتظارك';

  @override
  String get pushNeedsYouHelp =>
      'الموافقات وكلمات المرور وطلبات تولي التحكم التي تنتظرها بوتاتك.';

  @override
  String get pushNeedsYouOffWarning => 'متوقف: ستنتظر بوتاتك حتى تفتح التطبيق.';

  @override
  String get pushRoutines => 'الإجراءات الروتينية والملخصات';

  @override
  String get pushRoutinesHelp => 'نتائج الإجراءات الروتينية وملخص الصباح.';

  @override
  String get pushSuggestions => 'الاقتراحات ورسائل المتابعة';

  @override
  String get pushSuggestionsHelp => 'أشياء تعرض بوتاتك القيام بها نيابة عنك.';

  @override
  String get pushAccount => 'الحساب';

  @override
  String get pushAccountHelp => 'انخفاض الرصيد والمشاريع والخادم.';

  @override
  String get pushHideReplyText => 'إخفاء نص الرد';

  @override
  String get pushHideReplyTextHelp =>
      'تخبرك الإشعارات بأن بوتًا رد، دون عرض كلماته.';

  @override
  String get reactToMessage => 'تفاعل';

  @override
  String get moreReactions => 'المزيد من التفاعلات';

  @override
  String get reactionsTitle => 'التفاعلات';

  @override
  String get reactionsAll => 'الكل';

  @override
  String get reactionsYou => 'أنت';

  @override
  String get reactionsTapToRemove => 'اضغط للإزالة';

  @override
  String get reactionsNone => 'لا توجد تفاعلات بعد.';

  @override
  String get reactionsLoadFailed => 'تعذر تحميل من تفاعلوا.';

  @override
  String get searchEmoji => 'البحث عن رمز تعبيري';

  @override
  String reactionChip(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تفاعل',
      many: '$count تفاعلًا',
      few: '$count تفاعلات',
      two: 'تفاعلان',
      one: 'تفاعل واحد',
      zero: 'لا توجد تفاعلات',
    );
    return '$emoji، $_temp0';
  }

  @override
  String reactionChipMine(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تفاعل',
      many: '$count تفاعلًا',
      few: '$count تفاعلات',
      two: 'تفاعلان',
      one: 'تفاعل واحد',
      zero: 'لا توجد تفاعلات',
    );
    return '$emoji، $_temp0، منها تفاعلك';
  }

  @override
  String reactionQuick(String emoji) {
    return 'التفاعل باستخدام $emoji';
  }

  @override
  String reactionRemove(String emoji) {
    return 'إزالة تفاعلك $emoji';
  }

  @override
  String get packsShelfTitle => 'الحزم';

  @override
  String get packsShelfHelp =>
      'بوتات ومهارات وإجراءات روتينية تعمل معًا، تُضاف دفعة واحدة.';

  @override
  String get packReviewed => 'تمت مراجعتها';

  @override
  String get packNotReviewed => 'لم يراجعها Casama';

  @override
  String packCountBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بوت',
      many: '$count بوتًا',
      few: '$count بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا توجد بوتات',
    );
    return '$_temp0';
  }

  @override
  String packCountSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهارة',
      many: '$count مهارة',
      few: '$count مهارات',
      two: 'مهارتان',
      one: 'مهارة واحدة',
      zero: 'لا توجد مهارات',
    );
    return '$_temp0';
  }

  @override
  String packCountRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روتين',
      many: '$count روتينًا',
      few: '$count إجراءات روتينية',
      two: 'روتينان',
      one: 'روتين واحد',
      zero: 'لا توجد إجراءات روتينية',
    );
    return '$_temp0';
  }

  @override
  String packCountApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيق',
      many: '$count تطبيقًا',
      few: '$count تطبيقات',
      two: 'تطبيقان',
      one: 'تطبيق واحد',
      zero: 'لا توجد تطبيقات',
    );
    return '$_temp0';
  }

  @override
  String packCountLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نمط',
      many: '$count نمطًا',
      few: '$count أنماط',
      two: 'نمطان',
      one: 'نمط واحد',
      zero: 'لا توجد أنماط',
    );
    return '$_temp0';
  }

  @override
  String packCountTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أداة',
      many: '$count أداة',
      few: '$count أدوات',
      two: 'أداتان',
      one: 'أداة واحدة',
      zero: 'لا توجد أدوات',
    );
    return '$_temp0';
  }

  @override
  String packCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get packStarterSet => 'مجموعة جاهزة';

  @override
  String get packAddFromLink => 'إضافة حزمة من رابط';

  @override
  String get packAddFromLinkHelp =>
      'الصق رابط GitHub لحزمة واطّلع أولًا على ما تضيفه.';

  @override
  String get packAddFromFile => 'إضافة من ملف';

  @override
  String get packAddFromFileHelp => 'اختر ملف .zip الخاص بالحزمة.';

  @override
  String get packLinkLabel => 'رابط GitHub';

  @override
  String get packFileUnreadable => 'هذا الملف ليس ملف .zip لحزمة.';

  @override
  String get packFileTooBig => 'هذا الملف كبير جدًا على أن يكون حزمة.';

  @override
  String packSource(String where, String commit) {
    return '$where عند $commit';
  }

  @override
  String get packFromFile => 'من ملف';

  @override
  String get packFromShare => 'تمت مشاركتها معك';

  @override
  String get packAlreadyHere => 'هذه الحزمة موجودة بالفعل في مساحة العمل هذه.';

  @override
  String get packOpenInstalled => 'عرض الحزم المثبتة';

  @override
  String get packAdd => 'إضافة الحزمة';

  @override
  String packWizardTitle(String name) {
    return 'إضافة $name';
  }

  @override
  String get packWhatsInside => 'المحتويات';

  @override
  String get packWhatsInsideHelp => 'ألغِ تحديد ما لا تريده.';

  @override
  String get packSectionBots => 'البوتات';

  @override
  String get packSectionSkills => 'المهارات';

  @override
  String get packSectionRoutines => 'الإجراءات الروتينية';

  @override
  String get packSectionApps => 'التطبيقات';

  @override
  String get packSectionLooks => 'الأنماط';

  @override
  String get packSectionIncludes => 'من المعرض';

  @override
  String get packSectionTools => 'الأدوات';

  @override
  String get packSkillRunsScripts => 'تشغّل نصوصًا برمجية على كمبيوتر البوت';

  @override
  String get packSkillForWorkspace => 'لمساحة العمل كلها';

  @override
  String packRoutineRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يعمل نحو $count مرة في الأسبوع',
      many: 'يعمل نحو $count مرة في الأسبوع',
      few: 'يعمل نحو $count مرات في الأسبوع',
      two: 'يعمل مرتين في الأسبوع تقريبًا',
      one: 'يعمل مرة في الأسبوع تقريبًا',
      zero: 'يعمل من حين لآخر',
    );
    return '$_temp0';
  }

  @override
  String packAppHost(String host) {
    return 'يتواصل مع $host';
  }

  @override
  String packToolRemote(String url) {
    return 'يتصل بالعنوان $url';
  }

  @override
  String get packIncludeMissing => 'غير موجود في المعرض';

  @override
  String get packLookHelp => 'يمكنك استخدامه على هذا الجهاز بعد الإضافة.';

  @override
  String get packNothingTicked => 'حدد عنصرًا واحدًا على الأقل لإضافته.';

  @override
  String get packQuestions => 'بضعة أسئلة';

  @override
  String get packQuestionsHelp =>
      'تستخدم الحزمة إجاباتك في بوتاتها وإجراءاتها الروتينية.';

  @override
  String get packSecretsTitle => 'المفاتيح والإعدادات';

  @override
  String get packSecretsHelp => 'تحتاج أدوات الحزمة إلى هذه لتعمل.';

  @override
  String get packReachTitle => 'ما يمكنها الوصول إليه';

  @override
  String get packReachHelp => 'استنتجه Casama من ملفات الحزمة.';

  @override
  String get packReachRunsCode => 'تشغّل تعليمات برمجية';

  @override
  String get packReachComputer => 'تستخدم كمبيوتر البوت';

  @override
  String packReachHosts(String hosts) {
    return 'تتواصل مع $hosts';
  }

  @override
  String get packReachNoHosts => 'لا تتصل بمواقع أخرى';

  @override
  String packReachSecrets(String names) {
    return 'تستخدم المفاتيح: $names';
  }

  @override
  String packReachRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نحو $count عملية تشغيل مجدولة في الأسبوع',
      many: 'نحو $count عملية تشغيل مجدولة في الأسبوع',
      few: 'نحو $count عمليات تشغيل مجدولة في الأسبوع',
      two: 'نحو عمليتي تشغيل مجدولتين في الأسبوع',
      one: 'نحو عملية تشغيل مجدولة واحدة في الأسبوع',
      zero: 'لا توجد عمليات تشغيل مجدولة',
    );
    return '$_temp0';
  }

  @override
  String get packUnreviewedWarning =>
      'لم يراجع Casama هذه الحزمة. أضفها فقط إذا كنت تثق بمصدرها. تبدأ إجراءاتها الروتينية متوقفة.';

  @override
  String get packPickBotTitle => 'أي بوت سيحصل عليها؟';

  @override
  String get packPickBotHelp =>
      'لا تتضمن هذه الحزمة أي بوت. اختر بوتًا لإجراءاتها الروتينية وأدواتها.';

  @override
  String packDoneTitle(String name) {
    return 'تمت إضافة $name';
  }

  @override
  String get packDoneHelp => 'إليك ما أضافته.';

  @override
  String get packPendingHelp =>
      'أرسلنا طلبًا إلى أحد المشرفين. تُضاف الحزمة بعد موافقته.';

  @override
  String get packStatusInstalled => 'تمت الإضافة';

  @override
  String get packStatusPending => 'بانتظار أحد المشرفين';

  @override
  String get packStatusSkipped => 'تم التخطي';

  @override
  String get packStatusFailed => 'لم ينجح';

  @override
  String get packStatusDevice => 'على هذا الجهاز';

  @override
  String get packConnectTitle => 'ربط تطبيقاتها';

  @override
  String get packConnectHelp => 'تعمل بوتاتها بالكامل بعد ربط هذه التطبيقات.';

  @override
  String get packLooksTitle => 'استخدام نمط على هذا الجهاز؟';

  @override
  String get packUseLook => 'استخدام';

  @override
  String get packLookInUse => 'قيد الاستخدام';

  @override
  String get packInstalledTitle => 'هذه الحزمة موجودة بالفعل';

  @override
  String get packsInstalledTitle => 'الحزم المثبتة';

  @override
  String get packsInstalledRow =>
      'الحزم التي أضافتها مساحة العمل هذه، مع التحديثات';

  @override
  String get packsInstalledEmpty =>
      'لا توجد حزم بعد. ابحث عن حزمة في رف الحزم، أو أضف واحدة من رابط.';

  @override
  String get packEditedBadge => 'عدّلتها أنت';

  @override
  String get packRemove => 'إزالة';

  @override
  String get packUpToDate => 'هذه الحزمة محدّثة.';

  @override
  String get packCantCheck =>
      'أُضيفت هذه الحزمة من ملف أو رابط، ولا يمكنها التحقق من وجود تحديثات.';

  @override
  String packUpdateTitle(String name) {
    return 'تحديث $name';
  }

  @override
  String packDiffAdded(String names) {
    return 'جديد: $names';
  }

  @override
  String packDiffRemoved(String names) {
    return 'تمت إزالته: $names';
  }

  @override
  String packDiffChanged(String name) {
    return 'تم تغييره: $name';
  }

  @override
  String packDiffHosts(String hosts) {
    return 'مواقع جديدة تتواصل معها: $hosts';
  }

  @override
  String packDiffSecrets(String names) {
    return 'مفاتيح جديدة تحتاج إليها: $names';
  }

  @override
  String packDiffSchedules(String names) {
    return 'جداول جديدة: $names';
  }

  @override
  String packDiffRuns(String from, String to) {
    return 'عمليات التشغيل المجدولة أسبوعيًا: $from ← $to';
  }

  @override
  String get packDiffNone => 'لم يتغير شيء ملحوظ.';

  @override
  String get packEditedTitle => 'ما غيّرته';

  @override
  String get packEditedHelp => 'يبقى إصدارك ما لم تبدّله.';

  @override
  String get packTakeTheirs => 'استخدام إصدار الحزمة';

  @override
  String get packReachGrewTitle => 'يصل إلى أكثر من قبل';

  @override
  String get packReachGrewHelp =>
      'يمكن للإصدار الجديد الوصول إلى أكثر مما يصل إليه إصدارك الحالي.';

  @override
  String get packReachConfirm => 'راجعت ما يمكنها الوصول إليه الآن';

  @override
  String packUpdated(String name) {
    return 'تم تحديث $name.';
  }

  @override
  String packRemoveTitle(String name) {
    return 'إزالة $name؟';
  }

  @override
  String get packRemoveBody =>
      'تُزال أدواتها ومفاتيحها، والمهارات والإجراءات الروتينية التي لم تغيّرها. تبقى التطبيقات المرتبطة.';

  @override
  String get packRemoveBots => 'حذف البوتات التي أنشأتها هذه الحزمة أيضًا';

  @override
  String packRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إزالة الحزمة. بقي $count عنصر لأنك غيّرتها.',
      many: 'تمت إزالة الحزمة. بقي $count عنصرًا لأنك غيّرتها.',
      few: 'تمت إزالة الحزمة. بقيت $count عناصر لأنك غيّرتها.',
      two: 'تمت إزالة الحزمة. بقي عنصران لأنك غيّرتهما.',
      one: 'تمت إزالة الحزمة. بقي عنصر واحد لأنك غيّرته.',
      zero: 'تمت إزالة الحزمة.',
    );
    return '$_temp0';
  }

  @override
  String get sharePackTitle => 'المشاركة كحزمة';

  @override
  String get sharePackRow => 'تجميع البوتات والمهارات لشخص آخر';

  @override
  String get sharePackHelp =>
      'لا تُضمَّن أبدًا المفاتيح والمحادثات وعناصر الذاكرة و«عنك» واختيار النموذج.';

  @override
  String get sharePackBots => 'البوتات';

  @override
  String get sharePackBotsHelp =>
      'اختر حتى 5. يأتي كل بوت بتعليماته ومهاراته وإجراءاته الروتينية.';

  @override
  String get sharePackSkills => 'مهارات مساحة العمل';

  @override
  String get sharePackName => 'الاسم';

  @override
  String get sharePackSummary => 'سطر واحد عنها';

  @override
  String get sharePackLook => 'تضمين سمة هذا الجهاز';

  @override
  String get sharePackCheck => 'التحقق والمشاركة';

  @override
  String get sharePackFindingsTitle => 'بعض الأسطر تبدو كمفاتيح';

  @override
  String get sharePackFindingsHelp =>
      'تحقق منها قبل المشاركة. ارجع لإصلاحها، أو شارك إذا كانت آمنة.';

  @override
  String sharePackFinding(String path, int line, String what) {
    return '$path، السطر $line: $what';
  }

  @override
  String get sharePackGoBack => 'رجوع';

  @override
  String get sharePackAnyway => 'المشاركة على أي حال';

  @override
  String get sharePackLinkTitle => 'رابط حزمتك';

  @override
  String sharePackLinkHelp(String date) {
    return 'يمكن لأي شخص مسجل الدخول إلى Casama فتحه حتى $date.';
  }

  @override
  String get sharePackShare => 'مشاركة';

  @override
  String get sharePackSaveFile => 'الحفظ كملف';

  @override
  String get sharePackLinkCopied => 'تم نسخ الرابط.';

  @override
  String get sharePackStop => 'إيقاف المشاركة';

  @override
  String get sharePackStopped => 'لم يعد الرابط يعمل.';

  @override
  String pluginFromPack(String pack) {
    return 'من الحزمة $pack';
  }

  @override
  String get pluginFromPackHelp =>
      'حدّثه أو أزله مع حزمته من «المعرض ← الحزم المثبتة».';

  @override
  String get pluginSettings => 'الإعدادات';

  @override
  String get pluginEditSettings => 'تعديل الإعدادات';

  @override
  String get pluginSettingsSaved => 'تم حفظ الإعدادات.';

  @override
  String get galleryPolicyKeyHelp =>
      'يمكنك أيضًا كتابة مستودع (repo/owner:name) أو حزمة (pack/name).';

  @override
  String galleryPolicyUseKey(String key) {
    return 'إضافة $key';
  }

  @override
  String galleryApprovalPack(String name) {
    return 'الحزمة: $name';
  }

  @override
  String get reportPackShare => 'الإبلاغ عن هذه الحزمة';

  @override
  String get appLock => 'قفل التطبيق';

  @override
  String get appLockRow => 'طلب فتح قفل Casama عند فتحه';

  @override
  String get appLockHelp =>
      'يطلب منك Casama فتح قفله عند فتحه وبعد الابتعاد عنه لفترة. أثناء تفعيله، تُحفظ بيانات تسجيل دخولك في سلسلة مفاتيح هذا الجهاز.';

  @override
  String get appLockSwitch => 'قفل Casama';

  @override
  String get appLockLocked => 'تطبيق Casama مقفل';

  @override
  String get appLockUnlock => 'فتح القفل';

  @override
  String get appLockUnlockWithPasskey => 'فتح القفل بمفتاح مرور';

  @override
  String get appLockUnlockReason => 'فتح قفل Casama';

  @override
  String get appLockTurnOnReason => 'تفعيل قفل التطبيق';

  @override
  String get appLockConfirmReason => 'تأكيد هويتك';

  @override
  String get appLockConfirmTitle => 'تأكيد هويتك';

  @override
  String get approvalConfirmTitle => 'السماح بهذا؟';

  @override
  String get approvalConfirmBody =>
      'هذا طلب عالي الخطورة. هل تسمح للبوت بالمتابعة؟';

  @override
  String get approvalConfirmAllow => 'السماح';

  @override
  String appLockUnlockWith(String method) {
    return 'استخدم $method.';
  }

  @override
  String get appLockDeviceIos => 'Face ID أو Touch ID أو رمز الدخول';

  @override
  String get appLockDeviceAndroid => 'بصمة الإصبع أو الوجه أو قفل الشاشة';

  @override
  String get appLockDeviceMac => 'Touch ID أو كلمة سر Mac';

  @override
  String get appLockDeviceWindows => 'Windows Hello';

  @override
  String get appLockDeviceOther => 'قفل الشاشة في جهازك';

  @override
  String appLockMethodDevice(String method) {
    return 'يُفتح القفل باستخدام $method';
  }

  @override
  String get appLockMethodPin => 'يُفتح القفل برمز PIN من 6 أرقام';

  @override
  String get appLockMethodPasskey => 'يُفتح القفل بمفتاح مرور';

  @override
  String get appLockPinHint => 'أدخل رمز PIN';

  @override
  String appLockPinWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رمز PIN غير صحيح. بقيت $count محاولة.',
      many: 'رمز PIN غير صحيح. بقيت $count محاولة.',
      few: 'رمز PIN غير صحيح. بقيت $count محاولات.',
      two: 'رمز PIN غير صحيح. بقيت محاولتان.',
      one: 'رمز PIN غير صحيح. بقيت محاولة واحدة.',
      zero: 'رمز PIN غير صحيح.',
    );
    return '$_temp0';
  }

  @override
  String get appLockPinStopped =>
      'أُدخل رمز PIN خاطئ مرات كثيرة. سجّل الخروج ثم سجّل الدخول مجددًا لفتح Casama.';

  @override
  String get appLockFailed => 'لم ينجح ذلك. أعد المحاولة.';

  @override
  String get appLockUnavailable =>
      'لا يمكن لهذا الجهاز فتح قفل Casama الآن. سجّل الخروج ثم سجّل الدخول مجددًا للعودة.';

  @override
  String get appLockSignOutConfirm =>
      'يؤدي تسجيل الخروج إلى إيقاف قفل التطبيق على هذا الجهاز. سجّل الدخول مجددًا لفتح Casama.';

  @override
  String get appLockCallRinging => 'هناك مكالمة واردة. افتح القفل للرد عليها.';

  @override
  String get appLockRequiredTitle => 'تفعيل قفل التطبيق';

  @override
  String appLockRequiredBody(String workspace) {
    return 'تشترط مساحة العمل $workspace تفعيل قفل التطبيق على كل جهاز يفتح Casama.';
  }

  @override
  String get appLockRequiredNoWay =>
      'لا يمكن لهذا المتصفح استخدام مفاتيح المرور مع هذا الخادم، لذا لا يمكنه قفل Casama. افتح Casama في التطبيق على هاتفك أو الكمبيوتر.';

  @override
  String appLockRequiredBy(String workspace) {
    return 'مفعّل. تشترطه مساحة العمل $workspace';
  }

  @override
  String get appLockTurnOn => 'تفعيل';

  @override
  String get appLockTurnedOn => 'قفل التطبيق مفعّل';

  @override
  String get appLockNoWayHere =>
      'لا يمكن لهذا المتصفح استخدام مفاتيح المرور مع هذا الخادم، لذا لا يمكن قفل Casama هنا.';

  @override
  String get appLockNotChecked => 'تعذر تأكيد هويتك.';

  @override
  String get appLockPinSetupTitle => 'اختيار رمز PIN';

  @override
  String get appLockPinAgainTitle => 'إدخال رمز PIN مرة أخرى';

  @override
  String get appLockPinSetupBody => '6 أرقام. ستدخله لفتح Casama.';

  @override
  String get appLockPinNext => 'متابعة';

  @override
  String get appLockPinMismatch => 'لم يتطابق الرمزان. اختر رمزًا من جديد.';

  @override
  String get appLockPinNotSaved => 'تعذر حفظ رمز PIN على هذا الجهاز.';

  @override
  String get appLockPinChanged => 'تم تغيير رمز PIN';

  @override
  String get appLockChangePin => 'تغيير رمز PIN';

  @override
  String get appLockAfter => 'القفل بعد';

  @override
  String get appLockAfterHelp =>
      'المدة في الخلفية أو مصغرًا أو خلف تطبيقات أخرى على الكمبيوتر.';

  @override
  String get appLockAfterImmediately => 'فورًا';

  @override
  String get appLockAfterOneMinute => 'دقيقة واحدة';

  @override
  String get appLockAfterFiveMinutes => '5 دقائق';

  @override
  String get appLockAfterFifteenMinutes => '15 دقيقة';

  @override
  String get appLockAfterOneHour => 'ساعة واحدة';

  @override
  String get appLockBlockScreenshots => 'حظر لقطات الشاشة';

  @override
  String get appLockBlockScreenshotsHelp =>
      'لا تُظهر لقطات الشاشة وتسجيلاتها ومشاركة الشاشة أي شيء من Casama.';

  @override
  String get appLockLockNow => 'القفل الآن';

  @override
  String get appLockPrivacySection => 'مزيد من الخصوصية';

  @override
  String get appLockAskBeforeRisky => 'تأكيد الإجراءات الحساسة';

  @override
  String get appLockAskBeforeRiskyHelp =>
      'فتح القفل مجددًا قبل حذف حسابك، أو إنشاء مفاتيح، أو تغيير الفوترة، أو تصدير البيانات، أو الموافقة على الطلبات عالية الخطورة، أو تولي التحكم في كمبيوتر.';

  @override
  String get requireAppLock => 'اشتراط قفل التطبيق';

  @override
  String get requireAppLockHelp =>
      'يجب على الأعضاء قفل Casama على كل جهاز قبل فتحه. على الويب يتطلب ذلك مفتاح مرور.';

  @override
  String get requireAppLockOwnFirst => 'فعّل قفل التطبيق على هذا الجهاز أولًا.';

  @override
  String get permLocation => 'الموقع';

  @override
  String get permLocationAlways => 'الموقع في الخلفية';

  @override
  String get permCamera => 'الكاميرا';

  @override
  String get permMicrophone => 'الميكروفون';

  @override
  String get permSpeech => 'التعرف على الكلام';

  @override
  String get permPhotos => 'الصور';

  @override
  String get permContacts => 'جهات الاتصال';

  @override
  String get permCalendar => 'التقويمات';

  @override
  String get permHealth => 'الصحة';

  @override
  String get permNotifications => 'الإشعارات';

  @override
  String get permNotificationAccess => 'الوصول إلى الإشعارات';

  @override
  String get permAccessibility => 'تسهيلات الاستخدام';

  @override
  String get permScreenRecording => 'تسجيل الشاشة';

  @override
  String get permAutomation => 'الأتمتة';

  @override
  String get permFullDisk => 'الوصول الكامل إلى القرص';

  @override
  String get permSharedFolders => 'المجلدات المشتركة';

  @override
  String get permLocalTools => 'الأدوات المحلية';

  @override
  String get cardPermissions => 'الأذونات';

  @override
  String permissionsTitle(String device) {
    return 'تفعيل هذه الأذونات على $device';
  }

  @override
  String get permStateOn => 'مفعّل';

  @override
  String get permStateOff => 'غير مفعّل';

  @override
  String get permStateNotAsked => 'لم يُطلب بعد';

  @override
  String get permStateLimited => 'محدود';

  @override
  String get permStateUnknown => 'غير معروف';

  @override
  String get permStateUnavailable => 'غير متاح على هذا الجهاز';

  @override
  String get permStateUpdate => 'حدّث Casama لتفعيل هذا هنا';

  @override
  String get permTurnOn => 'تفعيل';

  @override
  String get permOpenSettings => 'فتح الإعدادات';

  @override
  String get permOpenHealth => 'فتح صحتي';

  @override
  String get permHealthIosHow =>
      'في تطبيق صحتي، اضغط على صورتك، ثم «التطبيقات»، ثم Casama، وفعّل ما يُسمح لبوتاتك بقراءته.';

  @override
  String get permChoose => 'اختيار';

  @override
  String get permRestart => 'إعادة تشغيل Casama';

  @override
  String get permRestartToFinish => 'أعد تشغيل Casama لإنهاء الإعداد';

  @override
  String permOpenedOn(String device) {
    return 'تم الفتح على $device';
  }

  @override
  String permSentTo(String device) {
    return 'تم الإرسال إلى $device: اضغط على الإشعار هناك';
  }

  @override
  String permOffline(String device) {
    return 'الجهاز $device غير متصل';
  }

  @override
  String permRestarting(String device) {
    return 'جارٍ إعادة تشغيل Casama على $device';
  }

  @override
  String permOnlyOwner(String device) {
    return 'لا يستطيع تفعيل هذه الأذونات إلا مالك $device';
  }

  @override
  String get permNotNowLine => 'ليس الآن';

  @override
  String get permContinue => 'متابعة';

  @override
  String get permContinueMessage => 'فعّلتها، تابع.';

  @override
  String get permContinuedLine => 'تم التفعيل';

  @override
  String get permissionsScreenTitle => 'الأذونات';

  @override
  String get permissionsScreenHelp =>
      'ما يمكن للبوتات استخدامه على هذا الجهاز. لا يُطلب أي إذن حتى تضغط.';

  @override
  String get permissionsRowHelp =>
      'الموقع والشاشة والميكروفون وغيرها على هذا الجهاز';

  @override
  String permOtherDevice(String device) {
    return 'كان هذا للجهاز $device. افتح Casama عليه لتفعيله.';
  }

  @override
  String get permAnotherDevice => 'جهاز آخر';

  @override
  String get permissionsNone => 'لا يوجد ما يحتاج إلى تفعيل على هذا الجهاز.';

  @override
  String get widgetNeedsYou => 'بانتظارك';

  @override
  String get widgetAllClear => 'لا شيء معلّق';

  @override
  String get widgetAllow => 'سماح';

  @override
  String get widgetDeny => 'رفض';

  @override
  String get widgetReview => 'مراجعة';

  @override
  String get widgetOpen => 'فتح';

  @override
  String get widgetDoIt => 'تنفيذ';

  @override
  String get widgetRunNow => 'تشغيل الآن';

  @override
  String get widgetStarted => 'بدأ';

  @override
  String get widgetStop => 'إيقاف';

  @override
  String get widgetAsk => 'سؤال';

  @override
  String widgetAskBot(String bot) {
    return 'اسأل $bot';
  }

  @override
  String get widgetTalk => 'اتصال';

  @override
  String get widgetTry => 'جرّب';

  @override
  String get widgetUpNext => 'التالي';

  @override
  String get widgetNoRoutines => 'لا توجد إجراءات روتينية بعد';

  @override
  String get widgetWorking => 'يعمل';

  @override
  String get widgetWaiting => 'بانتظارك';

  @override
  String get widgetIdle => 'خامل';

  @override
  String widgetRepliedAt(String time) {
    return 'رد في $time';
  }

  @override
  String get widgetBrief => 'الملخص';

  @override
  String widgetBriefAt(String time) {
    return 'الملخص في $time';
  }

  @override
  String get widgetNoBrief => 'لا يوجد ملخص بعد';

  @override
  String get widgetToday => 'اليوم';

  @override
  String get widgetCredits => 'الرصيد';

  @override
  String widgetCreditsLeft(String amount) {
    return 'المتبقي: $amount';
  }

  @override
  String widgetSpentToday(String amount) {
    return 'اليوم: $amount';
  }

  @override
  String widgetUsedPct(String n) {
    return 'المستخدم: $n%';
  }

  @override
  String widgetResetsAt(String time) {
    return 'يُعاد التعيين $time';
  }

  @override
  String get widgetFinished => 'اكتمل';

  @override
  String get widgetLibrary => 'المكتبة';

  @override
  String get widgetNoCreations => 'لم يُصنع شيء بعد';

  @override
  String get widgetTasks => 'المهام';

  @override
  String get widgetTodo => 'للتنفيذ';

  @override
  String get widgetInProgress => 'قيد التنفيذ';

  @override
  String get widgetInReview => 'قيد المراجعة';

  @override
  String get widgetBlocked => 'متعثرة';

  @override
  String get widgetSignIn => 'افتح Casama لتسجيل الدخول';

  @override
  String get widgetNoBots => 'تعرّف على أول بوت لك';

  @override
  String widgetAsOf(String time) {
    return 'حتى $time';
  }

  @override
  String get widgetUpdateServer => 'حدّث خادم Casama لاستخدام هذه الأداة';

  @override
  String widgetNeedsOkFrom(String bot) {
    return 'يحتاج $bot إلى موافقتك';
  }

  @override
  String widgetSuggests(String bot) {
    return 'يقترح $bot';
  }

  @override
  String widgetTakeOver(String bot) {
    return 'يحتاج $bot إلى توليك التحكم';
  }

  @override
  String widgetNextBrief(String time) {
    return 'الملخص التالي $time';
  }

  @override
  String get widgetNothingNext => 'لا شيء مجدول';

  @override
  String get widgetsTitle => 'الأدوات';

  @override
  String get widgetsRow => 'بوتاتك على الشاشة الرئيسية وشاشة القفل';

  @override
  String get widgetsIntro =>
      'تعرض الأدوات ما تفعله بوتاتك وما ينتظرك، دون فتح Casama.';

  @override
  String get widgetNameBot => 'البوت';

  @override
  String get widgetNameRoutines => 'الإجراءات الروتينية';

  @override
  String get widgetDescNeedsYou => 'معرفة البوتات التي تنتظرك';

  @override
  String get widgetDescBot => 'متابعة ما يفعله بوت واحد';

  @override
  String get widgetDescAsk => 'سؤال بوت أو التحدث إليه بضغطة واحدة';

  @override
  String get widgetDescRoutines => 'معرفة ما سيعمل تاليًا وتشغيله الآن';

  @override
  String get widgetDescToday => 'رؤية يومك كاملًا في أداة واحدة كبيرة';

  @override
  String get widgetDescBrief => 'قراءة ملخص الصباح';

  @override
  String get widgetDescLibrary => 'رؤية ما صنعته بوتاتك مؤخرًا';

  @override
  String get widgetDescTasks => 'معرفة حالة لوحة المهام';

  @override
  String get widgetDescCredits => 'متابعة رصيدك';

  @override
  String get widgetsAddToHome => 'إضافة إلى الشاشة الرئيسية';

  @override
  String get widgetsPinUnsupported =>
      'لا يمكن للمشغّل إضافة تطبيقات مصغرة من هنا. المس مع الاستمرار مكانًا فارغًا على الشاشة الرئيسية، واضغط على «التطبيقات المصغرة»، واختر Casama.';

  @override
  String get widgetsHowToAdd => 'طريقة الإضافة';

  @override
  String get widgetsHowToIos =>
      'المس مع الاستمرار مكانًا فارغًا على الشاشة الرئيسية، واضغط على «تعديل»، ثم «إضافة أداة»، واختر Casama.';

  @override
  String get widgetsHowToMac =>
      'انقر على التاريخ والوقت في شريط القائمة، ثم «تعديل الأدوات»، واختر Casama. أو انقر بزر الماوس الأيمن على سطح المكتب واختر «تعديل الأدوات».';

  @override
  String get widgetsLockScreen => 'شاشة القفل وعناصر التحكم';

  @override
  String get widgetsLockScreenHelp =>
      'المس شاشة القفل مع الاستمرار، واضغط على «تخصيص»، ثم «شاشة القفل»، واضغط على المساحة أسفل الساعة لإضافة «بانتظارك» أو «التالي» أو «البوت» أو «الرصيد». يظل الطلب مخفيًا حتى تفتح القفل.';

  @override
  String get widgetsControlsHelp =>
      'افتح مركز التحكم، والمس مع الاستمرار، واضغط على «إضافة عنصر تحكم»، واختر «سؤال Casama» أو «التحدث إلى بوت» أو «تشغيل روتين». تناسب هذه العناصر أيضًا زوايا شاشة القفل وزر الإجراءات.';

  @override
  String get widgetsShowDetails => 'إظهار التفاصيل في الأدوات';

  @override
  String get widgetsShowDetailsHelp =>
      'عند تفعيل قفل التطبيق، لا تعرض الأدوات إلا الأرقام وأسماء البوتات، وتفتح أزرارها Casama. فعّل هذا الخيار لعرض الطلبات والرسائل وأسماء الإجراءات الروتينية أيضًا.';

  @override
  String get widgetsShowDetailsNoLock =>
      'لا يهم إلا أثناء تفعيل قفل التطبيق. بدونه، تعرض الأدوات التفاصيل.';

  @override
  String widgetsShowDetailsRequired(String workspace) {
    return 'تشترط مساحة العمل $workspace قفل التطبيق، لذا تُبقي الأدوات التفاصيل مخفية.';
  }

  @override
  String get widgetsPinBot => 'تثبيت بوت على الشاشة الرئيسية';

  @override
  String get widgetsPinBotHelp =>
      'يضع البوت على الشاشة الرئيسية كأيقونة مستقلة. اضغط عليها للدردشة.';

  @override
  String get widgetsPin => 'تثبيت';

  @override
  String get widgetNudgeNeedsYou =>
      'أجب عن الطلبات من الشاشة الرئيسية باستخدام أداة «بانتظارك».';

  @override
  String get widgetNudgeRoutines =>
      'شغّل الإجراءات الروتينية من الشاشة الرئيسية باستخدام أداة «الإجراءات الروتينية».';

  @override
  String get widgetNameCanvas => 'اللوحة';

  @override
  String get widgetDescCanvas =>
      'تعرض ما تضعه بوتاتك فيها، مثل اقتباس يومي أو عد تنازلي';

  @override
  String get canvasEmpty => 'اطلب من بوت أن يضع شيئًا هنا';

  @override
  String get canvasTry => 'جرّب: ضع اقتباسًا يوميًا على شاشة القفل';

  @override
  String get canvasAutomatic => 'تلقائي';

  @override
  String canvasIn(String time) {
    return 'بعد $time';
  }

  @override
  String canvasSince(String time) {
    return 'منذ $time';
  }

  @override
  String get canvasNow => 'الآن';

  @override
  String canvasLeft(String n) {
    return 'المتبقي: $n';
  }

  @override
  String get canvasLeftUnit => 'متبقٍ';

  @override
  String canvasDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يومان',
      one: 'يوم',
      zero: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get canvasCardLabel => 'الأدوات';

  @override
  String canvasPreviewAsk(String bot) {
    return 'يريد $bot عرض هذا في أدواتك';
  }

  @override
  String canvasPreviewAskHelp(String bot) {
    return 'بعد موافقتك، يمكن للبوت $bot تغييره دون أن يسأل. يمكنك إيقافه في أي وقت من «الإعدادات ← الأدوات».';
  }

  @override
  String canvasPreviewSet(String bot) {
    return 'وضع $bot هذا في أدواتك';
  }

  @override
  String get canvasShow => 'العرض في أدواتي';

  @override
  String get canvasShowing => 'معروض في أدواتك';

  @override
  String canvasNotShown(String bot) {
    return 'لم يُعرض. يمكن للبوت $bot أن يسأل مجددًا في يوم آخر.';
  }

  @override
  String get canvasGone => 'لم يعد في أدواتك';

  @override
  String get canvasNotPlaced => 'أضف أداة «اللوحة» لرؤيته.';

  @override
  String get canvasHowToIos =>
      'المس مع الاستمرار الشاشة الرئيسية أو شاشة القفل، واضغط على «تعديل»، ثم «إضافة أداة»، واختر Casama، ثم «اللوحة».';

  @override
  String get canvasHowToMac =>
      'انقر بزر الماوس الأيمن على سطح المكتب، واختر «تعديل الأدوات»، واختر Casama، ثم «اللوحة».';

  @override
  String get canvasHowToElsewhere =>
      'أضف أداة «اللوحة» من Casama على هاتفك أو Mac لرؤيته هناك.';

  @override
  String get canvasAdded => 'تمت إضافة أداة «اللوحة»';

  @override
  String get canvasLockScreen => 'على شاشة القفل';

  @override
  String get widgetsFromBots => 'من بوتاتك';

  @override
  String get widgetsFromBotsEmpty =>
      'لا شيء بعد. اطلب من بوت شيئًا مثل «ضع اقتباسًا يوميًا على شاشة القفل».';

  @override
  String canvasSetAt(String time) {
    return 'ضُبطت $time';
  }

  @override
  String canvasOnDevices(String devices) {
    return 'معروضة على $devices';
  }

  @override
  String get canvasNoWidget => 'لم تُضف أداة «اللوحة» بعد';

  @override
  String get canvasPausedLine => 'متوقفة مؤقتًا';

  @override
  String get canvasWaitingLine => 'بانتظار موافقتك';

  @override
  String get canvasHideLocked => 'الإخفاء عندما يكون الهاتف مقفلًا';

  @override
  String get canvasPause => 'إيقاف مؤقت';

  @override
  String get canvasResume => 'استئناف';

  @override
  String get canvasClear => 'مسح';

  @override
  String canvasClearTitle(String name) {
    return 'مسح $name؟';
  }

  @override
  String canvasClearMessage(String bot) {
    return 'ستُزال من أدواتك. يمكن للبوت $bot وضع شيء هناك مجددًا.';
  }

  @override
  String get canvasAllowedBots => 'البوتات في أدواتك';

  @override
  String get canvasMayShow => 'يمكنه عرض أشياء في أدواتك';

  @override
  String canvasStopTitle(String bot) {
    return 'إيقاف $bot؟';
  }

  @override
  String canvasStopMessage(String bot) {
    return 'سيُمسح ما يعرضه $bot في أدواتك، وسيتعين عليه أن يسأل مجددًا.';
  }

  @override
  String get canvasStop => 'إيقاف';

  @override
  String get canvasDeviceIos => 'iPhone';

  @override
  String get canvasDeviceAndroid => 'هاتف Android';

  @override
  String get canvasDeviceMac => 'Mac';

  @override
  String get widgetNudgeAction => 'أرني';

  @override
  String get widgetLowRisk => 'منخفض الخطورة';

  @override
  String get widgetThisMonth => 'هذا الشهر';

  @override
  String get watchNow => 'الآن';

  @override
  String get watchAsk => 'سؤال';

  @override
  String watchAskBot(String bot) {
    return 'اسأل $bot';
  }

  @override
  String get watchBots => 'البوتات';

  @override
  String get watchUpNext => 'التالي';

  @override
  String get watchBrief => 'الملخص';

  @override
  String get watchSettings => 'الإعدادات';

  @override
  String get watchChat => 'المحادثة';

  @override
  String get watchTalk => 'اتصال';

  @override
  String get watchCredits => 'الرصيد';

  @override
  String get watchNeedsYou => 'بانتظارك';

  @override
  String get watchNeedsYouOne => 'طلب واحد بانتظارك';

  @override
  String watchNeedsYouMany(String count) {
    return 'بانتظارك: $count';
  }

  @override
  String get watchNeedsOk => 'بانتظار موافقتك';

  @override
  String watchNeedsOkFrom(String bot) {
    return 'يحتاج $bot إلى موافقتك';
  }

  @override
  String watchSuggests(String bot) {
    return 'يقترح $bot';
  }

  @override
  String get watchTakeOver => 'يطلب منك تولي التحكم';

  @override
  String get watchAllClear => 'لا شيء معلّق';

  @override
  String get watchNothingWaiting => 'لا شيء بانتظارك';

  @override
  String get watchAllow => 'سماح';

  @override
  String get watchDeny => 'رفض';

  @override
  String get watchHoldToAllow => 'اضغط مطولًا للسماح';

  @override
  String get watchHoldHint => 'السماح بهذا؟ اضغط مرتين للسماح.';

  @override
  String get watchReview => 'مراجعة';

  @override
  String get watchReviewOnIphone => 'المراجعة على iPhone';

  @override
  String get watchReviewOnPhone => 'المراجعة على الهاتف';

  @override
  String get watchWhyHighRisk => 'عالي الخطورة: أجب من هاتفك';

  @override
  String get watchWhyPayment => 'يُرد على المدفوعات من هاتفك';

  @override
  String get watchWhySetting => 'تُبقي إعداداتك هذا على هاتفك';

  @override
  String get watchWhyWorkspace => 'تُبقي مساحة عملك هذا على هاتفك';

  @override
  String get watchWhyNotYours => 'لا يمكن السماح بهذا إلا لمن بدأ هذه المحادثة';

  @override
  String get watchHighRisk => 'خطورة عالية';

  @override
  String get watchMediumRisk => 'خطورة متوسطة';

  @override
  String get watchLowRisk => 'خطورة منخفضة';

  @override
  String get watchAllowed => 'تم السماح';

  @override
  String get watchDenied => 'تم الرفض';

  @override
  String get watchDone => 'تم';

  @override
  String get watchAlreadyAnswered => 'تمت الإجابة مسبقًا';

  @override
  String get watchLockToAllow => 'عيّن رمز دخول لهذه الساعة للسماح منها';

  @override
  String get watchDoIt => 'تنفيذ';

  @override
  String get watchNotNow => 'ليس الآن';

  @override
  String get watchOpenOnIphone => 'فتح على iPhone';

  @override
  String get watchOpenOnPhone => 'فتح على الهاتف';

  @override
  String get watchSentToPhone => 'تم الإرسال إلى هاتفك';

  @override
  String get watchWorking => 'يعمل';

  @override
  String watchIsWorking(String bot) {
    return 'يعمل $bot';
  }

  @override
  String get watchWaitingForYou => 'بانتظارك';

  @override
  String watchRepliedAt(String time) {
    return 'رد في $time';
  }

  @override
  String get watchIdle => 'خامل';

  @override
  String get watchOff => 'متوقف';

  @override
  String watchStepCount(String count) {
    return 'الخطوة $count';
  }

  @override
  String get watchStop => 'إيقاف';

  @override
  String get watchStopped => 'تم الإيقاف';

  @override
  String get watchFinished => 'اكتمل';

  @override
  String get watchProblem => 'توقف بسبب مشكلة';

  @override
  String get watchCouldntFinish => 'تعذر الإكمال';

  @override
  String get watchListening => 'جارٍ الاستماع…';

  @override
  String get watchTapToStop => 'اضغط للإيقاف';

  @override
  String get watchTypeInstead => 'الكتابة بدلًا من ذلك';

  @override
  String get watchSending => 'جارٍ الإرسال…';

  @override
  String get watchHeard => 'ما سُمع';

  @override
  String get watchUndo => 'تراجع';

  @override
  String get watchKeptOffline => 'تم الحفظ. يُرسل عند عودة الاتصال';

  @override
  String watchKeptOld(String time) {
    return 'إرسال ما طلبته في $time؟';
  }

  @override
  String get watchSend => 'إرسال';

  @override
  String get watchDiscard => 'تجاهل';

  @override
  String get watchMicDenied => 'اسمح بالميكروفون في الإعدادات للسؤال بالصوت';

  @override
  String get watchNoDictation =>
      'لا توجد خدمة صوت على هذا الخادم. استخدم الكتابة بدلًا من ذلك';

  @override
  String get watchDidntCatch => 'لم يُسمع ذلك جيدًا. أعد المحاولة';

  @override
  String get watchReply => 'رد';

  @override
  String get watchReadAloud => 'قراءة بصوت عالٍ';

  @override
  String get watchStopReading => 'إيقاف القراءة';

  @override
  String get watchContinuesOnIphone => 'التتمة على iPhone';

  @override
  String get watchContinuesOnPhone => 'التتمة على الهاتف';

  @override
  String get watchReplyReady => 'الرد جاهز';

  @override
  String get watchYou => 'أنت';

  @override
  String get watchQuickYes => 'نعم';

  @override
  String get watchQuickNo => 'لا';

  @override
  String get watchQuickTellMore => 'أخبرني المزيد';

  @override
  String get watchQuickNotNow => 'ليس الآن';

  @override
  String get watchRunNow => 'تشغيل الآن';

  @override
  String get watchStarted => 'بدأ';

  @override
  String watchInMinutes(String minutes) {
    return 'بعد $minutes د';
  }

  @override
  String get watchNoRoutines => 'لا توجد إجراءات روتينية بعد';

  @override
  String watchBriefAt(String time) {
    return 'الملخص في $time';
  }

  @override
  String watchBriefTomorrow(String time) {
    return 'الملخص غدًا في $time';
  }

  @override
  String get watchNoBrief => 'لا يوجد ملخص مُعد';

  @override
  String get watchNoBots => 'لا توجد بوتات بعد. أنشئ بوتًا على هاتفك';

  @override
  String get watchSigningIn => 'جارٍ تسجيل دخولك';

  @override
  String watchSignedInAs(String name) {
    return 'تم تسجيل الدخول باسم $name';
  }

  @override
  String get watchOpenPhoneToFinishIphone => 'افتح Casama على iPhone للإنهاء';

  @override
  String get watchOpenPhoneToFinish => 'افتح Casama على هاتفك للإنهاء';

  @override
  String get watchUseCode => 'تسجيل الدخول برمز';

  @override
  String get watchCodeHelp =>
      'اكتبه في Casama على هاتفك أو الكمبيوتر: «الإعدادات ← الساعة»';

  @override
  String get watchNewCode => 'رمز جديد';

  @override
  String get watchSignedOut => 'تم تسجيل خروج هذه الساعة';

  @override
  String get watchOpenToSignIn => 'افتح Casama لتسجيل الدخول';

  @override
  String watchAsOf(String time) {
    return 'حتى $time';
  }

  @override
  String get watchOffline => 'غير متصل';

  @override
  String get watchCouldntReach => 'تعذر الوصول إلى Casama';

  @override
  String get watchTryAgain => 'إعادة المحاولة';

  @override
  String get watchServerTooOld => 'حدّث خادم Casama لاستخدام الساعة';

  @override
  String get watchOutOfCredits => 'نفد الرصيد';

  @override
  String get watchDailyLimitReached => 'تم بلوغ الحد اليومي';

  @override
  String get watchPlanLimitReached => 'تم بلوغ حد الخطة';

  @override
  String get watchTalkOnPhone => 'جارٍ بدء المكالمة على هاتفك';

  @override
  String get watchSignOut => 'تسجيل الخروج من هذه الساعة';

  @override
  String get watchHideDetails => 'إخفاء التفاصيل عند خفض معصمي';

  @override
  String get watchReadRepliesAloud => 'قراءة الردود بصوت عالٍ';

  @override
  String get watchAskUses => 'بوت «سؤال»';

  @override
  String get watchWorkspace => 'مساحة العمل';

  @override
  String get watchSignedInAsLabel => 'تم تسجيل الدخول باسم';

  @override
  String get watchCompNeedsYou => 'بانتظارك';

  @override
  String get watchCompAsk => 'سؤال بوت';

  @override
  String get watchCompBot => 'البوت';

  @override
  String get watchCompUpNext => 'التالي';

  @override
  String get watchCompCasama => 'Casama';

  @override
  String get watchCompDescNeedsYou => 'عدد الطلبات المنتظرة، وأولها';

  @override
  String get watchCompDescAsk => 'اسأل بوتًا بصوتك بضغطة واحدة';

  @override
  String get watchCompDescBot => 'حالة بوت وما يفعله';

  @override
  String get watchCompDescUpNext => 'الروتين التالي وموعد تشغيله';

  @override
  String get watchCompDescCredits => 'الرصيد المستخدم في هذه الفترة';

  @override
  String get watchNeedYouShort => 'بانتظارك';

  @override
  String get watchControlAsk => 'سؤال Casama';

  @override
  String get watchControlTalk => 'التحدث إلى بوت';

  @override
  String get watchControlRun => 'تشغيل روتين';

  @override
  String watchSiriNeeds(String count, String text) {
    return 'بانتظارك: $count. الأول: $text';
  }

  @override
  String get watchPhoneTitle => 'الساعة';

  @override
  String get watchPhoneIntro =>
      'أجب البوتات واسأل بصوتك واعرف من يعمل، من معصمك.';

  @override
  String get watchPhoneWatches => 'الساعات المسجل دخولها';

  @override
  String get watchPhoneNone =>
      'لم تُسجَّل أي ساعة بعد. افتح Casama على ساعتك وسيسجل الدخول تلقائيًا.';

  @override
  String watchPhoneLastUsed(String time) {
    return 'آخر استخدام: $time';
  }

  @override
  String get watchPhoneNeverUsed => 'لم تُستخدم بعد';

  @override
  String get watchPhoneRemove => 'إزالة';

  @override
  String watchPhoneRemoveTitle(String name) {
    return 'إزالة $name؟';
  }

  @override
  String get watchPhoneRemoveBody =>
      'سيُسجَّل خروجها فورًا. يمكنك تسجيل دخولها مجددًا لاحقًا.';

  @override
  String get watchPhoneUseCode => 'تسجيل دخول ساعة برمز';

  @override
  String get watchPhoneCodeHint => 'الرمز الظاهر على ساعتك';

  @override
  String watchPhoneCodeAsk(String name) {
    return 'تسجيل دخول $name؟';
  }

  @override
  String watchPhoneCodeAskBody(String workspace) {
    return 'سيُسجَّل دخولها إلى $workspace بحسابك. لا تسمح إلا برمز يظهر على ساعتك أنت.';
  }

  @override
  String get watchPhoneCodeAllow => 'تسجيل دخولها';

  @override
  String get watchPhoneCodeWrong => 'لم ينجح هذا الرمز. تحقق منه على ساعتك';

  @override
  String get watchPhoneCodeTaken =>
      'لا تزال هذه الساعة مسجلة الدخول إلى حساب آخر. أزلها من هناك عبر «الإعدادات ← الساعة»، ثم احصل على رمز جديد';

  @override
  String watchPhoneElsewhere(String workspace) {
    return 'مسجلة الدخول إلى $workspace';
  }

  @override
  String get watchPhoneElsewhereUnknown => 'مسجلة الدخول إلى مساحة عمل أخرى';

  @override
  String watchPhoneSignedIn(String name) {
    return 'تم تسجيل دخول $name';
  }

  @override
  String get watchPhoneAllowTitle => 'السماح من الساعة';

  @override
  String get watchPhoneAllowMedium => 'الخطورة المنخفضة والمتوسطة';

  @override
  String get watchPhoneAllowMediumBody =>
      'الخطورة المنخفضة بضغطة واحدة، والمتوسطة بضغطة مطولة. الطلبات عالية الخطورة والمدفوعات تحتاج دائمًا إلى هاتفك.';

  @override
  String get watchPhoneAllowLow => 'الخطورة المنخفضة فقط';

  @override
  String get watchPhoneAllowNone => 'أبدًا';

  @override
  String get watchPhoneDetails => 'إظهار التفاصيل على الساعة';

  @override
  String get watchPhoneDetailsBody =>
      'متوقف: تعرض الساعة الأعداد وأسماء البوتات، لا ما كتبته البوتات.';

  @override
  String get watchPhoneQuickReplies => 'الردود السريعة';

  @override
  String get watchPhoneQuickRepliesBody =>
      'إجابات قصيرة يمكنك إرسالها من إشعار الرد. حتى ستة ردود.';

  @override
  String get watchPhoneQuickAdd => 'إضافة رد سريع';

  @override
  String get watchPhoneQuickReset => 'استخدام الردود المدمجة';

  @override
  String get watchPhoneHowTo => 'إضافة Casama إلى واجهة الساعة';

  @override
  String get watchPhoneHowToApple =>
      'المس واجهة الساعة مع الاستمرار، واضغط على «تعديل»، ثم اختر Casama لإحدى الإضافات. أدر Digital Crown على الواجهة للعثور على Casama في الرزمة الذكية.';

  @override
  String get watchPhoneHowToWear =>
      'المس واجهة الساعة مع الاستمرار لإضافة إحدى إضافات Casama. اسحب لليسار من الواجهة واضغط على + لإضافة مربع Casama.';

  @override
  String watchPhoneSigningInBanner(String name) {
    return 'جارٍ تسجيل دخول $name…';
  }

  @override
  String get watchPhoneLockAsk => 'تسجيل دخول ساعتك؟';

  @override
  String get watchPhoneNudge =>
      'Casama متوفر على ساعتك أيضًا. أجب البوتات من معصمك.';

  @override
  String get watchPhoneHandoffTitle => 'من ساعتك';

  @override
  String get watchPhoneRow => 'بوتاتك على Apple Watch أو ساعة Wear OS';

  @override
  String get watchPhoneAllowLowBody =>
      'الخطورة المنخفضة بضغطة واحدة. كل ما عداها يحتاج إلى هاتفك.';

  @override
  String get watchPhoneAllowNoneBody =>
      'لا يمكن للساعة إلا الرفض. وافق من هاتفك.';

  @override
  String get watchPhoneDetailsLockOff =>
      'أُوقف لأن قفل التطبيق مفعّل، لذا لا تعرض ساعتك أي كلمات من محادثاتك. فعّله لرؤيتها.';

  @override
  String get watchPhoneQuickHint => 'رد قصير';

  @override
  String get watchPhoneQuickTooLong => 'حتى 40 حرفًا';

  @override
  String get watchPhoneQuickMoveUp => 'نقل لأعلى';

  @override
  String get watchPhoneQuickMoveDown => 'نقل لأسفل';

  @override
  String get watchPhoneQuickDelete => 'حذف هذا الرد';

  @override
  String get watchPhoneCodeBody =>
      'على ساعتك، افتح Casama واختر «تسجيل الدخول برمز».';

  @override
  String get watchPhoneAppleWatch => 'Apple Watch';

  @override
  String get watchPhoneWearOs => 'Wear OS';

  @override
  String get watchCompDescWorking => 'من يعمل وماذا يفعل';

  @override
  String get watchCompDescBrief => 'ملخص هذا الصباح';

  @override
  String get watchCodeWaiting => 'بانتظار الرمز…';

  @override
  String watchCodeA11y(String code) {
    return 'رمز تسجيل الدخول $code';
  }

  @override
  String get watchChooseBot => 'اختيار بوت';

  @override
  String get watchChannelRequests => 'الطلبات';

  @override
  String get watchChannelReplies => 'الردود';

  @override
  String get watchChannelRuns => 'البوتات العاملة';

  @override
  String get watchChannelOther => 'أخرى';

  @override
  String get watchOtherWorkspace => 'هذا في مساحة عمل أخرى. أجب عنه من هاتفك';

  @override
  String get watchReplySent => 'تم الإرسال';

  @override
  String get watchReplyNotSent => 'تعذر إرسال ردك';

  @override
  String watchAskDropped(String time) {
    return 'تعذر إرسال ما طلبته في $time';
  }

  @override
  String get watchNeedsHttps =>
      'لا يمكن لهذه الساعة الوصول إلى خادمك إلا عبر https أو على شبكتك المنزلية';

  @override
  String get watchSignIn => 'تسجيل الدخول';

  @override
  String get watchNotOnWatch =>
      'لا يمكن لهذه الساعة الرد على هذا الطلب. افتحه على هاتفك';

  @override
  String watchMoreOnPhone(String count) {
    return 'المزيد على هاتفك: $count';
  }

  @override
  String get watchShareCrashReports => 'مشاركة تقارير الأعطال';

  @override
  String get showList => 'إظهار القائمة';

  @override
  String get hideList => 'إخفاء القائمة';

  @override
  String get panePickLibrary => 'اختر شيئًا من المكتبة لرؤيته هنا.';

  @override
  String get panePickSetting => 'اختر إعدادًا لرؤيته هنا.';

  @override
  String get trackpad => 'لوحة التتبع';

  @override
  String get trackpadHint =>
      'إصبع واحد يحرك المؤشر، وإصبعان للتمرير، والضغط للنقر.';

  @override
  String get trackpadTakeControl => 'تولَّ التحكم لاستخدام لوحة التتبع.';

  @override
  String get foldScreenTitle => 'الشاشة القابلة للطي';

  @override
  String get foldRowHelp => 'ما يراه Casama من شاشات هذا الجهاز';

  @override
  String get foldScreenHelp =>
      'وضعية حمل هذا الجهاز ومكان طيّه، كما يراها Casama الآن. افتح الجهاز أو أغلقه أو اطوه وستتغير الأرقام. انسخها إذا بدت إحدى الشاشات غير صحيحة.';

  @override
  String get foldPose => 'الوضعية';

  @override
  String get foldWindow => 'النافذة';

  @override
  String get foldInsets => 'المنطقة الآمنة';

  @override
  String get foldStrip => 'الشريط الجانبي';

  @override
  String get foldFold => 'الطيّة';

  @override
  String get foldHinge => 'المفصل';

  @override
  String get foldSystemSays => 'ما يُبلغ عنه النظام';

  @override
  String get inviteGateLine => 'التسجيل في Casama Cloud بالدعوة فقط حاليًا.';

  @override
  String get inviteGateSelfHost => 'تشغيل Casama على خادمك الخاص متاح للجميع.';

  @override
  String get joinTheWaitlist => 'الانضمام إلى قائمة الانتظار';

  @override
  String get iHaveAnInvite => 'لدي دعوة';

  @override
  String get waitlistSubtitle =>
      'نسمح بدخول عدد قليل من الأشخاص في كل مرة. ستصلك رسالة بريد واحدة عندما يحين دورك.';

  @override
  String get waitlistNote => 'ما أول شيء تريد أن يفعله البوت لك؟';

  @override
  String get waitlistNoteHint => 'اختياري';

  @override
  String get waitlistSelfHosting => 'أشغّل Casama على خادمي الخاص';

  @override
  String get waitlistNewsletter =>
      'أرغب أيضًا في تلقي الرسالة الشهرية من Casama (مرة واحدة في الشهر على الأكثر)';

  @override
  String get waitlistAppleRelay =>
      'هذا هو العنوان الخاص الذي أنشأته Apple لك. احتفظ به إذا كنت ستسجل الدخول باستخدام Apple، إذ تعيد Apple توجيه رسائلنا إلى صندوق الوارد لديك.';

  @override
  String get waitlistJoinedTitle => 'تمت إضافتك إلى القائمة.';

  @override
  String get waitlistJoinedBody =>
      'نسمح بدخول عدد قليل من الأشخاص في كل مرة. ستصلك رسالة بريد واحدة عندما يحين دورك، ولا شيء غيرها ما لم تطلب الرسالة الشهرية. هل تعرف شخصًا يستخدم Casama؟ دعوة منه تُدخلك فورًا.';

  @override
  String get waitlistJoinedCode => 'هل لديك رمز دعوة؟ أدخله هنا.';

  @override
  String get waitlistJoinedSelfHost =>
      'لا تريد الانتظار؟ Casama مفتوح المصدر. شغّله على الكمبيوتر الخاص بك اليوم.';

  @override
  String get waitlistRunItYourself => 'التشغيل بنفسك';

  @override
  String get inviteSubtitle => 'أدخل رمز الدعوة، أو الصق رابط الدعوة.';

  @override
  String get inviteCodeLabel => 'رمز الدعوة';

  @override
  String get inviteNotFound =>
      'هذا الرمز لا يطابق أي دعوة. تحقق منه وأعد المحاولة.';

  @override
  String inviteFromName(String name) {
    return 'وصلتك دعوة من $name إلى Casama';
  }

  @override
  String get inviteFromFriend => 'وصلتك دعوة من صديق إلى Casama';

  @override
  String inviteFromCampaign(String label) {
    return 'دعوتك: $label';
  }

  @override
  String get inviteFromCasama => 'دعوتك إلى Casama';

  @override
  String get inviteChooseSignIn =>
      'اختر الآن طريقة تسجيل الدخول. استخدم العنوان الذي تريده لحسابك.';

  @override
  String get inviteGoneHelp =>
      'نفدت هذه الدعوات. أدخل بريدك الإلكتروني وستُضاف إلى قائمة الانتظار في مقدمة الصف.';

  @override
  String get inviteEmailHelp =>
      'سنسمح بدخول هذا العنوان، ثم نرسل إليه رابط تسجيل الدخول.';

  @override
  String inviteCheckInbox(String email) {
    return 'تم قبولك. تحقق من $email للعثور على رابط تسجيل الدخول، أو اكتب الرمز هنا.';
  }

  @override
  String get inviteWaitlistedTitle => 'تمت إضافتك إلى قائمة الانتظار';

  @override
  String get inviteWaitlisted => 'نفدت هذه الدعوات، لكنك في مقدمة الصف.';

  @override
  String get inviteUseEmailHere =>
      'على هذا الجهاز، استخدم «المتابعة بالبريد الإلكتروني». يعمل تسجيل الدخول باستخدام Apple وGoogle مع الدعوة في تطبيقات iPhone وMac وAndroid.';

  @override
  String get inviteDifferentCode => 'استخدام رمز آخر';

  @override
  String get inviteRefusedHelp =>
      'انضم إلى قائمة الانتظار وسنراسلك عندما يحين دورك، أو أدخل رمز دعوة إن كان لديك.';

  @override
  String get inviteRefusedWaitlisted =>
      'الاشتراك في Casama Cloud بالدعوة فقط حاليًا. سنراسلك عندما يحين دورك. هل لديك رمز دعوة؟ استخدمه الآن.';

  @override
  String inviteFriendsInvitesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count دعوة',
      many: 'بقيت $count دعوة',
      few: 'بقيت $count دعوات',
      two: 'بقيت دعوتان',
      one: 'بقيت دعوة واحدة',
      zero: 'لم تتبق دعوات',
    );
    return '$_temp0';
  }

  @override
  String inviteFriendsInvitesUsed(int used, int total) {
    return 'تم استخدام $used من $total. كل دعوة تتيح لصديق إنشاء حساب.';
  }

  @override
  String get inviteFriendsInvitesLocked =>
      'تُفتح دعواتك بعد أول محادثة مكتملة لك.';

  @override
  String get inviteWaitingTitle => 'بانتظار دعوتك';

  @override
  String get inviteWaitingUses => 'يستهلك قبولهم إحدى دعواتك.';

  @override
  String get inviteWaitingNoneLeft =>
      'تستعيد دعوة عندما يُكمل صديق دعوته أول محادثة له.';

  @override
  String get inviteWaitingLetIn => 'السماح بالدخول';

  @override
  String inviteWaitingLetInLabel(String email) {
    return 'قبول دخول $email';
  }

  @override
  String get inviteWaitingDone => 'ستصله رسالة للتسجيل خلال بضع دقائق.';

  @override
  String inviteShareSaved(int count, String link) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'احتفظت لك بواحدة من $count دعوة لدي إلى Casama.',
      many: 'احتفظت لك بواحدة من $count دعوة لدي إلى Casama.',
      few: 'احتفظت لك بواحدة من $count دعوات لدي إلى Casama.',
      two: 'احتفظت لك بإحدى دعوتيّ إلى Casama.',
      one: 'احتفظت لك بدعوتي إلى Casama.',
      zero: 'احتفظت لك بدعوة إلى Casama.',
    );
    return '$_temp0 الانضمام إلى Casama بالدعوة فقط حاليًا، وهذه الدعوة تُدخلك فورًا: $link';
  }

  @override
  String inviteShareSavedBonus(int count, String link, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'احتفظت لك بواحدة من $count دعوة لدي إلى Casama.',
      many: 'احتفظت لك بواحدة من $count دعوة لدي إلى Casama.',
      few: 'احتفظت لك بواحدة من $count دعوات لدي إلى Casama.',
      two: 'احتفظت لك بإحدى دعوتيّ إلى Casama.',
      one: 'احتفظت لك بدعوتي إلى Casama.',
      zero: 'احتفظت لك بدعوة إلى Casama.',
    );
    return '$_temp0 الانضمام إلى Casama بالدعوة فقط حاليًا. هذه الدعوة تُدخلك فورًا، وتحصل على $amount من الاستخدام المجاني بعد أول محادثة لك: $link';
  }

  @override
  String inviteShareNamed(String name, String text) {
    return '$name، $text';
  }

  @override
  String get inviteNameTitle => 'لمن هذه الدعوة؟';

  @override
  String get inviteNameHelp =>
      'أضف اسمه الأول لتحييه صفحة الدعوة باسمه. يمكنك تركه فارغًا.';

  @override
  String get inviteNameHint => 'الاسم الأول';

  @override
  String get inviteNameShare => 'مشاركة الدعوة';

  @override
  String get inviteAskTitle => 'من غيرك قد يستخدم هذا؟';

  @override
  String inviteAskBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك $count دعوة إلى Casama. كل واحدة تتيح لصديق الدخول فورًا.',
      many: 'لديك $count دعوة إلى Casama. كل واحدة تتيح لصديق الدخول فورًا.',
      few: 'لديك $count دعوات إلى Casama. كل واحدة تتيح لصديق الدخول فورًا.',
      two: 'لديك دعوتان إلى Casama. كل واحدة تتيح لصديق الدخول فورًا.',
      one: 'لديك دعوة واحدة إلى Casama. تتيح لصديق الدخول فورًا.',
      zero: 'ليست لديك دعوات إلى Casama.',
    );
    return '$_temp0';
  }

  @override
  String inviteAskRewardBoth(String amount) {
    return 'يحصل كل منكما على $amount من الاستخدام المجاني بعد أول محادثة لصديقك.';
  }

  @override
  String inviteAskReward(String amount) {
    return 'تحصل على $amount من الاستخدام المجاني بعد أول محادثة لصديقك.';
  }

  @override
  String get inviteAskSend => 'إرسال دعوة';

  @override
  String get inviteAskNotNow => 'ليس الآن';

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
      other: '$count عملية إعادة تعبئة محفوظة',
      many: '$count عملية إعادة تعبئة محفوظة',
      few: '$count عمليات إعادة تعبئة محفوظة',
      two: 'عمليتا إعادة تعبئة محفوظتان',
      one: 'إعادة تعبئة محفوظة واحدة',
      zero: 'لا توجد عمليات إعادة تعبئة محفوظة',
    );
    return '$_temp0';
  }

  @override
  String savedResetExpiry(String date) {
    return 'تُستخدم قبل $date';
  }

  @override
  String get savedResetUse => 'استخدام إعادة التعبئة';

  @override
  String get savedResetConfirmTitle => 'استخدام إعادة التعبئة هذه؟';

  @override
  String get savedResetConfirmDaily =>
      'تُصفّر حد اليوم لتتمكن بوتاتك من العمل مجددًا اليوم. لا يمكن التراجع عن ذلك.';

  @override
  String get savedResetConfirmComputer =>
      'تعيد ساعات الكمبيوتر لهذا الشهر. لا يمكن التراجع عن ذلك.';

  @override
  String get savedResetOwnerRequired =>
      'لا يستطيع استخدامها إلا مالك مساحة العمل.';

  @override
  String get savedResetPaused => 'متوقفة مؤقتًا حاليًا. تحقق لاحقًا.';

  @override
  String get savedResetPeriodLimit =>
      'استخدمت إعادة التعبئة الخاصة بهذه الفترة. يمكنك استخدام هذه في الفترة القادمة.';

  @override
  String get savedResetNothingToRefill =>
      'لا يوجد ما تجب إعادة تعبئته بعد. احتفظ بها لحين انخفاض رصيدك.';

  @override
  String get savedResetNoBillingPeriod => 'تتوفر بعد اكتمال إعداد خطتك.';

  @override
  String get savedResetUnavailable => 'غير متاحة الآن.';

  @override
  String savedResetDone(String amount) {
    return 'تم استخدام إعادة التعبئة: أُضيف $amount';
  }

  @override
  String get savedResetDoneNoCredits => 'تم استخدام إعادة التعبئة';

  @override
  String savedResetConfirm(String amount) {
    return 'تعيد تعبئة $amount من الرصيد المشمول لهذه الفترة. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get adminResets => 'Resets';

  @override
  String get resetsEnabled => 'تفعيل عمليات إعادة التعبئة المحفوظة';

  @override
  String get resetsOffNote =>
      'متوقف: لن يحصل أحد على عمليات إعادة تعبئة محفوظة.';

  @override
  String get resetsDecrease => 'إنقاص';

  @override
  String get resetsIncrease => 'زيادة';

  @override
  String get resetsSettings => 'الإعدادات';

  @override
  String get resetsCampaigns => 'الحملات';

  @override
  String get resetsStatLive => 'نشطة الآن';

  @override
  String get resetsStatGiven => 'الممنوحة';

  @override
  String get resetsStatUsed => 'المستخدمة';

  @override
  String get resetsStatRefilled => 'المُعاد تعبئتها';

  @override
  String get resetsFilterActive => 'النشطة';

  @override
  String get resetsFilterEnded => 'المنتهية';

  @override
  String get resetsFilterAll => 'الكل';

  @override
  String get resetsStateDraft => 'مسودة';

  @override
  String get resetsStateScheduled => 'مجدولة';

  @override
  String get resetsStateLive => 'نشطة';

  @override
  String get resetsStatePaused => 'متوقفة مؤقتًا';

  @override
  String get resetsStateEnded => 'منتهية';

  @override
  String get resetsStateCancelled => 'ملغاة';

  @override
  String resetsBudgetUsed(String used, String budget) {
    return 'المستخدم $used من ميزانية $budget';
  }

  @override
  String resetsGivenN(String count) {
    return 'الممنوحة: $count';
  }

  @override
  String resetsUsedN(String count) {
    return 'المستخدمة: $count';
  }

  @override
  String resetsStartsEnds(String start, String end) {
    return 'تبدأ $start · تنتهي $end';
  }

  @override
  String get resetsToday => 'اليوم';

  @override
  String get resetsTomorrow => 'غدًا';

  @override
  String get resetsYesterday => 'أمس';

  @override
  String get resetsAudienceEveryone => 'كل مساحات العمل';

  @override
  String resetsAudienceWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مساحة عمل',
      many: '$count مساحة عمل',
      few: '$count مساحات عمل',
      two: 'مساحتا عمل',
      one: 'مساحة عمل واحدة',
      zero: 'لا توجد مساحات عمل',
    );
    return '$_temp0';
  }

  @override
  String resetsAudienceJoinedBefore(String date) {
    return 'انضمت قبل $date';
  }

  @override
  String resetsAudienceLimited(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بلغت حدًا خلال آخر $days يوم',
      many: 'بلغت حدًا خلال آخر $days يومًا',
      few: 'بلغت حدًا خلال آخر $days أيام',
      two: 'بلغت حدًا خلال اليومين الماضيين',
      one: 'بلغت حدًا اليوم',
      zero: 'بلغت حدًا اليوم',
    );
    return '$_temp0';
  }

  @override
  String get resetsCancelCampaign => 'إلغاء الحملة';

  @override
  String get resetsCancelConfirm => 'إلغاء هذه الحملة؟';

  @override
  String get resetsCancelConfirmBody =>
      'تتوقف عن منح عمليات إعادة التعبئة المحفوظة. لا يمكن التراجع عن ذلك.';

  @override
  String get resetsDeleteConfirm => 'حذف هذه الحملة؟';

  @override
  String get resetsDeleteConfirmBody => 'ستُحذف المسودة نهائيًا.';

  @override
  String get resetsNoCampaigns =>
      'لا توجد حملات بعد. ابدأ حملة لمنح عمليات إعادة تعبئة محفوظة لمساحات عمل كثيرة دفعة واحدة.';

  @override
  String get resetsNoMatches => 'لا توجد حملات هنا.';

  @override
  String get resetsEditCampaign => 'تعديل الحملة';

  @override
  String get resetsSectionBasics => 'الأساسيات';

  @override
  String get resetsSectionAudience => 'الجمهور';

  @override
  String get resetsSectionTiming => 'التوقيت';

  @override
  String get resetsSectionRefill => 'إعادة التعبئة';

  @override
  String get resetsSectionWhat => 'ما تشمله إعادة التعبئة';

  @override
  String get resetsSectionNotify => 'الإشعارات';

  @override
  String get resetsPreviewLabel => 'ما يراه الأشخاص';

  @override
  String get resetsMonthly => 'شهرية';

  @override
  String get resetsYearly => 'سنوية';

  @override
  String get resetsPlanPlus => 'Plus';

  @override
  String get resetsPlanPro => 'Pro';

  @override
  String get resetsPlanMax => 'Max';

  @override
  String get resetsPlansLabel => 'الخطط';

  @override
  String get resetsPlansHint => 'لا تحدد شيئًا لتضمين كل الخطط.';

  @override
  String get resetsWorkspacesLabel => 'مساحات العمل';

  @override
  String get resetsWorkspacesHint => 'اتركه فارغًا لتضمين كل مساحات العمل.';

  @override
  String get resetsSearchWorkspaces => 'البحث عن مساحات العمل بالاسم';

  @override
  String get resetsNoWorkspaceMatch => 'لا توجد مساحة عمل مطابقة.';

  @override
  String resetsOnlyWorkspace(String name) {
    return 'مساحة العمل $name فقط';
  }

  @override
  String get resetsJoinedBefore => 'انضمت قبل';

  @override
  String get resetsLimitedDaysLabel => 'بلغت حدًا خلال آخر N من الأيام';

  @override
  String get resetsStartsLabel => 'تبدأ';

  @override
  String get resetsEndsLabel => 'تنتهي صلاحيتها';

  @override
  String resetsPercentValue(int percent) {
    return 'إعادة تعبئة $percent% من الرصيد المشمول';
  }

  @override
  String get resetsCapLabel => 'الحد الأقصى لكل استخدام';

  @override
  String get resetsBudgetLabel => 'الميزانية الإجمالية';

  @override
  String get resetsOptional => 'اختياري';

  @override
  String resetsEstimate(int count, String credits, String cost) {
    return 'مساحات العمل: $count تقريبًا · الرصيد: $credits · التكلفة: $cost تقريبًا';
  }

  @override
  String get resetsEstimating => 'جارٍ حساب مدى الوصول…';

  @override
  String get resetsEstimateNeedsFields => 'املأ الحقول لرؤية مدى الوصول.';

  @override
  String get resetsLockedNote =>
      'هذه الحملة قيد التشغيل: لا يمكن تغيير إلا الرسالة وتاريخ الانتهاء والميزانية والتذكير.';

  @override
  String get resetsRequired => 'مطلوب.';

  @override
  String get resetsTooLong => '120 حرفًا على الأكثر.';

  @override
  String get resetsDaysInvalid => 'أدخل من 1 إلى 365 يومًا.';

  @override
  String get resetsMoneyInvalid => 'أدخل 0 أو أكثر.';

  @override
  String get resetsExpiryBeforeStart => 'اختر نهاية بعد البداية.';

  @override
  String resetsGivenTo(String name) {
    return 'تم منح إعادة تعبئة محفوظة إلى $name';
  }

  @override
  String get resetsCampaignSaved => 'تم حفظ الحملة';

  @override
  String get resetsDefaultMessage =>
      'إعادة تعبئة محفوظة هدية منا. استخدمها عندما تبلغ أحد الحدود.';

  @override
  String resetsGiveName(String name) {
    return 'إعادة تعبئة محفوظة لمساحة العمل $name';
  }

  @override
  String get resetsOneWorkspace => 'مساحة عمل واحدة';

  @override
  String get resetsPickWorkspace =>
      'اختر مساحة عمل لرؤية عمليات إعادة التعبئة المحفوظة لديها.';

  @override
  String get resetsAllHistory => 'السجل كاملًا';

  @override
  String get resetsAllWorkspaces => 'كل مساحات العمل';

  @override
  String get resetsNoEvents => 'لا شيء هنا بعد.';

  @override
  String get resetsEventGiven => 'تم منح إعادة تعبئة محفوظة';

  @override
  String get resetsEventUsed => 'تم استخدام إعادة تعبئة محفوظة';

  @override
  String get resetsEventRevoked => 'تم سحبها';

  @override
  String get resetsEventUndone => 'تم التراجع عن إعادة التعبئة';

  @override
  String get resetsEventExpired => 'انتهت صلاحيتها دون استخدام';

  @override
  String get resetsEventCreated => 'تم إنشاء الحملة';

  @override
  String get resetsEventEdited => 'تم تعديل الحملة';

  @override
  String get resetsEventStarted => 'بدأت الحملة';

  @override
  String get resetsEventEnded => 'انتهت الحملة';

  @override
  String get resetsEventScheduled => 'تمت جدولة الحملة';

  @override
  String get resetsEventPaused => 'تم إيقاف الحملة مؤقتًا';

  @override
  String get resetsEventResumed => 'تم استئناف الحملة';

  @override
  String get resetsEventCancelled => 'تم إلغاء الحملة';

  @override
  String get resetsEventDeleted => 'تم حذف الحملة';

  @override
  String get resetsEventSettings => 'تم تغيير الإعدادات';

  @override
  String get resetsRevokeConfirm => 'سحب إعادة التعبئة المحفوظة هذه؟';

  @override
  String get resetsRevokeConfirmBody => 'ستفقدها مساحة العمل قبل استخدامها.';

  @override
  String get resetsUndoConfirm => 'التراجع عن إعادة التعبئة هذه؟';

  @override
  String get resetsUndoConfirmBody => 'سيُخصم الرصيد الذي أضافته مجددًا.';

  @override
  String get resetsPerPeriod => 'مرات الاستخدام لكل مساحة عمل في كل فترة';

  @override
  String get resetsMaxHeld => 'الحد الأقصى لعمليات إعادة التعبئة المحفوظة';

  @override
  String get resetsNotifyOwners => 'إشعار مالكي الخادم';

  @override
  String get resetsNewCampaign => 'حملة جديدة';

  @override
  String get resetsName => 'الاسم';

  @override
  String get resetsMessage => 'رسالة إلى الأشخاص';

  @override
  String get resetsPlans => 'رموز الخطط، مفصولة بفواصل (الفراغ يعني الكل)';

  @override
  String get resetsWorkspaces =>
      'معرّفات مساحات العمل، مفصولة بفواصل (الفراغ يعني الكل)';

  @override
  String get resetsBefore => 'أُنشئت قبل (التاريخ والوقت، اختياري)';

  @override
  String get resetsLimitedDays => 'بلغت حدًا خلال آخر N من الأيام (اختياري)';

  @override
  String get resetsStart => 'تبدأ (التاريخ والوقت)';

  @override
  String get resetsExpiry => 'تنتهي صلاحيتها (التاريخ والوقت)';

  @override
  String get resetsPercent => 'نسبة الرصيد المشمول المُعاد تعبئته (%)';

  @override
  String get resetsCap => 'الحد الأقصى بالدولار لكل استخدام (اختياري)';

  @override
  String get resetsBudget => 'إجمالي ميزانية الرصيد بالدولار (اختياري)';

  @override
  String get resetsDaily => 'تصفير حد النماذج لهذا اليوم';

  @override
  String get resetsComputer => 'إعادة تعبئة ساعات الكمبيوتر لهذا الشهر';

  @override
  String get resetsArrival => 'الإشعار عند الوصول';

  @override
  String get resetsReminder => 'التذكير قبل انتهاء الصلاحية';

  @override
  String get resetsPreviewSave => 'المعاينة والحفظ';

  @override
  String get resetsSchedule => 'جدولة';

  @override
  String get resetsPause => 'إيقاف مؤقت';

  @override
  String get resetsResume => 'استئناف';

  @override
  String resetsPreviewMessage(int count, String credits, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count مساحة عمل. الحد الأقصى لإعادة التعبئة: $credits. التكلفة التقديرية: $cost.',
      many:
          '$count مساحة عمل. الحد الأقصى لإعادة التعبئة: $credits. التكلفة التقديرية: $cost.',
      few:
          '$count مساحات عمل. الحد الأقصى لإعادة التعبئة: $credits. التكلفة التقديرية: $cost.',
      two:
          'مساحتا عمل. الحد الأقصى لإعادة التعبئة: $credits. التكلفة التقديرية: $cost.',
      one:
          'مساحة عمل واحدة. الحد الأقصى لإعادة التعبئة: $credits. التكلفة التقديرية: $cost.',
      zero:
          'لا توجد مساحات عمل. الحد الأقصى لإعادة التعبئة: $credits. التكلفة التقديرية: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get resetsWorkspace => 'معرّف مساحة العمل (اتركه فارغًا للسجل كاملًا)';

  @override
  String get resetsHistory => 'تحميل السجل';

  @override
  String get resetsGive => 'منح إعادة تعبئة محفوظة';

  @override
  String get resetsCopyCsv => 'نسخ CSV';

  @override
  String get resetsRevoke => 'سحب';

  @override
  String get resetsUndo => 'التراجع عن إعادة التعبئة غير المستخدمة';

  @override
  String get adminVendors => 'Vendors';

  @override
  String get vendorNeedsAttention => 'خدمات المزودين تحتاج إلى انتباه';

  @override
  String get vendorNotSetUp => 'غير مُعد';

  @override
  String get vendorCheckNow => 'التحقق الآن';

  @override
  String get vendorLimit => 'الحد أو المبلغ المدفوع مسبقًا';

  @override
  String get vendorWarnAt => 'التحذير عند';

  @override
  String get vendorExpiry => 'تنتهي الصلاحية';

  @override
  String vendorMonthlyRenewals(String amount) {
    return 'التجديدات: $amount شهريًا';
  }

  @override
  String vendorRunsOutIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ينفد خلال $days يوم تقريبًا بهذا المعدّل',
      many: 'ينفد خلال $days يومًا تقريبًا بهذا المعدّل',
      few: 'ينفد خلال $days أيام تقريبًا بهذا المعدّل',
      two: 'ينفد خلال يومين تقريبًا بهذا المعدّل',
      one: 'ينفد خلال يوم واحد تقريبًا بهذا المعدّل',
      zero: 'ينفد اليوم بهذا المعدّل',
    );
    return '$_temp0';
  }

  @override
  String vendorHistoryShowAll(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get vendorHistory => 'القراءات الأخيرة';

  @override
  String get vendorSave => 'حفظ';

  @override
  String get vendorEnabled => 'المراقبة مفعّلة';

  @override
  String get vendorUnknown => 'غير معروف';

  @override
  String get vendorLow => 'منخفض';

  @override
  String get vendorOut => 'نفد';

  @override
  String get vendorOk => 'سليم';

  @override
  String get vendorNoReading => 'لا توجد قراءة بعد';

  @override
  String vendorSummaryAttention(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خدمة تحتاج إلى انتباه',
      many: '$count خدمة تحتاج إلى انتباه',
      few: '$count خدمات تحتاج إلى انتباه',
      two: 'خدمتان تحتاجان إلى انتباه',
      one: 'خدمة واحدة تحتاج إلى انتباه',
      zero: 'لا شيء يحتاج إلى انتباه',
    );
    return '$_temp0';
  }

  @override
  String vendorSummaryOk(int count) {
    return 'السليمة: $count';
  }

  @override
  String vendorSummaryIdle(int count) {
    return 'غير المُعدة: $count';
  }

  @override
  String get vendorNoVendors => 'لا توجد خدمات لمراقبتها بعد.';

  @override
  String get vendorCheckAll => 'التحقق من الكل';

  @override
  String vendorCheckingProgress(int done, int total) {
    return 'جارٍ التحقق: $done من $total';
  }

  @override
  String vendorCheckedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم التحقق من $count خدمة',
      many: 'تم التحقق من $count خدمة',
      few: 'تم التحقق من $count خدمات',
      two: 'تم التحقق من خدمتين',
      one: 'تم التحقق من خدمة واحدة',
      zero: 'لم يتم التحقق من أي خدمة',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشلت $count عملية تحقق',
      many: 'فشلت $count عملية تحقق',
      few: 'فشلت $count عمليات تحقق',
      two: 'فشلت عمليتا تحقق',
      one: 'فشل تحقق واحد',
      zero: 'لم يفشل أي تحقق',
    );
    return '$_temp0';
  }

  @override
  String get vendorGroupAttention => 'تحتاج إلى انتباه';

  @override
  String get vendorGroupHealthy => 'سليمة';

  @override
  String get vendorGroupIdle => 'غير مُعدة أو متوقفة';

  @override
  String vendorShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إظهار $count عنصر آخر',
      many: 'إظهار $count عنصرًا آخر',
      few: 'إظهار $count عناصر أخرى',
      two: 'إظهار عنصرين آخرين',
      one: 'إظهار عنصر آخر',
      zero: 'إظهار المزيد',
    );
    return '$_temp0';
  }

  @override
  String get vendorShowLess => 'إظهار أقل';

  @override
  String get vendorOff => 'متوقف';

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
    return 'المتبقي: $amount';
  }

  @override
  String vendorWarnBelowCaption(String amount) {
    return 'يحذّر عند أقل من $amount';
  }

  @override
  String vendorResetsWhen(String when) {
    return 'يُعاد التعيين $when';
  }

  @override
  String vendorRenewsOn(String date) {
    return 'يتجدد $date';
  }

  @override
  String vendorExpiredOn(String date) {
    return 'انتهت الصلاحية $date';
  }

  @override
  String vendorInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count دقيقة',
      many: 'بعد $count دقيقة',
      few: 'بعد $count دقائق',
      two: 'بعد دقيقتين',
      one: 'بعد دقيقة واحدة',
      zero: 'بعد أقل من دقيقة',
    );
    return '$_temp0';
  }

  @override
  String vendorInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count ساعة',
      many: 'بعد $count ساعة',
      few: 'بعد $count ساعات',
      two: 'بعد ساعتين',
      one: 'بعد ساعة واحدة',
      zero: 'بعد أقل من ساعة',
    );
    return '$_temp0';
  }

  @override
  String vendorInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count يوم',
      many: 'بعد $count يومًا',
      few: 'بعد $count أيام',
      two: 'بعد يومين',
      one: 'بعد يوم واحد',
      zero: 'اليوم',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckedAgo(String when) {
    return 'آخر تحقق $when';
  }

  @override
  String get vendorSourceApi => 'من الخدمة';

  @override
  String get vendorSourceOwnCount => 'حسبه Casama';

  @override
  String get vendorSourceManual => 'أُدخل يدويًا';

  @override
  String vendorReadingError(String error) {
    return 'فشل آخر تحقق: $error';
  }

  @override
  String get vendorNotSetUpHint => 'أضف مفتاحها على الخادم لبدء التحقق.';

  @override
  String get vendorOffHint => 'المراقبة متوقفة.';

  @override
  String get vendorPickOne => 'اختر خدمة لرؤية تفاصيلها.';

  @override
  String get vendorSectionStatus => 'الحالة';

  @override
  String get vendorSectionActions => 'الإجراءات';

  @override
  String get vendorSectionAlerts => 'التنبيهات';

  @override
  String get vendorSectionPlan => 'الخطة';

  @override
  String vendorWarnAtValue(int percent) {
    return 'التحذير عند استخدام $percent%';
  }

  @override
  String get vendorWarnAtHelp => 'يتحول المؤشر إلى اللون الكهرماني هنا.';

  @override
  String get vendorPeriod => 'الفترة';

  @override
  String get vendorPeriodNone => 'غير محدد';

  @override
  String get vendorPeriodDay => 'يوميًا';

  @override
  String get vendorPeriodMonth => 'شهريًا';

  @override
  String get vendorPeriodBilling => 'كل فترة فوترة';

  @override
  String get vendorPeriodPrepaid => 'مدفوع مسبقًا';

  @override
  String get vendorDateNotSet => 'غير محدد';

  @override
  String get vendorClearDate => 'مسح التاريخ';

  @override
  String get vendorLimitInvalid => 'أدخل رقمًا أكبر من 0.';

  @override
  String get vendorAmountInvalid => 'أدخل 0 أو أكثر.';

  @override
  String get vendorMonthsInvalid => 'أدخل من 1 إلى 120 شهرًا.';

  @override
  String get vendorWarnAtInvalid => 'اختر نسبة بين 1% و100%.';

  @override
  String get vendorSaved => 'تم حفظ الإعدادات';

  @override
  String get vendorCheckDone => 'آخر تحقق';

  @override
  String get vendorHistoryEmpty => 'لا توجد قراءات بعد.';

  @override
  String get vendorCheckFailed => 'فشل التحقق';

  @override
  String get vendorResets => 'إعادة التعيين';

  @override
  String get vendorSource => 'المصدر';

  @override
  String get vendorBilling => 'الفوترة وإعادة الشحن';

  @override
  String get vendorBalanceWarning => 'التحذير عند انخفاض الرصيد عن';

  @override
  String get vendorPeriodStart => 'بداية الفترة';

  @override
  String get vendorInvalidSettings =>
      'أدخل حدًا موجبًا، وتحذيرًا بين 0 و1، وتواريخ صحيحة.';

  @override
  String get card24hRange => 'نطاق 24 ساعة';

  @override
  String get card52wRange => 'نطاق 52 أسبوعًا';

  @override
  String get cardAgain => 'مرة أخرى';

  @override
  String get cardAgoSuffix => 'مضت';

  @override
  String get cardAirQuality => 'جودة الهواء';

  @override
  String get cardAqiAdviceBad =>
      'ينبغي للجميع التقليل من المجهود الطويل أو الشاق في الخارج، وإبقاء النوافذ مغلقة.';

  @override
  String get cardAqiAdviceGood => 'يوم رائع للخروج.';

  @override
  String get cardAqiAdviceModerate =>
      'مناسب لمعظم الناس، وقد يرغب الأشخاص شديدو الحساسية في التمهل.';

  @override
  String get cardAqiAdviceSensitive =>
      'ينبغي للأطفال وكبار السن ومرضى الربو الحد من المجهود الطويل في الخارج.';

  @override
  String get cardAqiGood => 'جيدة';

  @override
  String get cardAqiHazardous => 'خطرة';

  @override
  String get cardAqiModerate => 'متوسطة';

  @override
  String get cardAqiSensitive => 'غير صحية للفئات الحساسة';

  @override
  String get cardAqiUnhealthy => 'غير صحية';

  @override
  String get cardAqiVeryUnhealthy => 'غير صحية جدًا';

  @override
  String get cardBaggage => 'الأمتعة';

  @override
  String get cardCalcAmount => 'المبلغ';

  @override
  String get cardCalcBill => 'الفاتورة';

  @override
  String get cardCalcDiscount => 'الخصم';

  @override
  String get cardCalcDiscountTitle => 'الخصم';

  @override
  String get cardCalcGross => 'شامل الضريبة';

  @override
  String get cardCalcGrowth => 'النمو';

  @override
  String get cardCalcInterest => 'الفائدة';

  @override
  String get cardCalcLoan => 'القرض';

  @override
  String get cardCalcMonthly => 'شهريًا';

  @override
  String get cardCalcMonthlyPayment => 'الدفعة الشهرية';

  @override
  String get cardCalcNet => 'قبل الضريبة';

  @override
  String get cardCalcPeople => 'الأشخاص';

  @override
  String get cardCalcPerPerson => 'يدفع كل شخص';

  @override
  String get cardCalcPrice => 'السعر';

  @override
  String get cardCalcPrincipal => 'أصل المبلغ';

  @override
  String get cardCalcRate => 'المعدل السنوي';

  @override
  String get cardCalcSavings => 'المدخرات';

  @override
  String get cardCalcStart => 'المبلغ الأولي';

  @override
  String get cardCalcTax => 'الضريبة';

  @override
  String get cardCalcTaxIncluded => 'شامل الضريبة';

  @override
  String get cardCalcTaxRate => 'نسبة الضريبة';

  @override
  String get cardCalcTip => 'البقشيش';

  @override
  String get cardCalcTipAmount => 'البقشيش';

  @override
  String get cardCalcTipSplit => 'البقشيش والتقسيم';

  @override
  String get cardCalcTotal => 'الإجمالي';

  @override
  String get cardCalcTotalInterest => 'إجمالي الفائدة';

  @override
  String get cardCalcTotalPaid => 'إجمالي المدفوع';

  @override
  String get cardCalcUnits => 'تحويل الوحدات';

  @override
  String get cardCalcValue => 'القيمة';

  @override
  String get cardCalcVat => 'الضريبة';

  @override
  String get cardCalcYears => 'السنوات';

  @override
  String get cardCalcYouPay => 'تدفع';

  @override
  String get cardCalcYouPutIn => 'تودع';

  @override
  String get cardCalcYouSave => 'توفر';

  @override
  String get cardCall => 'اتصال';

  @override
  String get cardCaloriesWord => 'السعرات الحرارية';

  @override
  String get cardComparison => 'مقارنة';

  @override
  String get cardCondClear => 'صافٍ';

  @override
  String get cardCondCloudy => 'غائم';

  @override
  String get cardCondDrizzle => 'رذاذ';

  @override
  String get cardCondFog => 'ضباب';

  @override
  String get cardCondHail => 'حبات البرد';

  @override
  String get cardCondHeavyRain => 'أمطار غزيرة';

  @override
  String get cardCondHeavySnow => 'ثلوج كثيفة';

  @override
  String get cardCondLightRain => 'أمطار خفيفة';

  @override
  String get cardCondLightSnow => 'ثلوج خفيفة';

  @override
  String get cardCondMostlyClear => 'صافٍ في الغالب';

  @override
  String get cardCondPartlyCloudy => 'غائم جزئيًا';

  @override
  String get cardCondRain => 'أمطار';

  @override
  String get cardCondShowers => 'زخات';

  @override
  String get cardCondSleet => 'مطر متجمد';

  @override
  String get cardCondSnow => 'ثلوج';

  @override
  String get cardCondThunder => 'عواصف رعدية';

  @override
  String get cardCons => 'السلبيات';

  @override
  String get cardCopied => 'تم النسخ';

  @override
  String get cardCopy => 'النسخ كنص';

  @override
  String get cardCouldntUpdate => 'تعذر التحديث';

  @override
  String get cardCurrency => 'العملة';

  @override
  String get cardDayLength => 'طول النهار';

  @override
  String get cardDayRange => 'نطاق اليوم';

  @override
  String get cardDays => 'أيام';

  @override
  String get cardDelay => 'التأخير';

  @override
  String get cardDictionary => 'القاموس';

  @override
  String get cardEmail => 'البريد الإلكتروني';

  @override
  String get cardFlightCancelled => 'ملغاة';

  @override
  String get cardFlightDiverted => 'تم تحويل مسارها';

  @override
  String get cardFlightInAir => 'في الجو';

  @override
  String get cardFlightIncident => 'حادث';

  @override
  String get cardFlightLanded => 'هبطت';

  @override
  String get cardFlightScheduled => 'في موعدها';

  @override
  String cardStaysFromNight(String price) {
    return 'من $price لليلة';
  }

  @override
  String get cardStaysANight => 'لليلة';

  @override
  String cardStaysNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ليلة',
      many: '$n ليلة',
      few: '$n ليال',
      two: 'ليلتان',
      one: 'ليلة واحدة',
      zero: 'لا ليالي',
    );
    return '$_temp0';
  }

  @override
  String cardStaysGuests(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ضيف',
      many: '$n ضيفًا',
      few: '$n ضيوف',
      two: 'ضيفان',
      one: 'ضيف واحد',
      zero: 'لا ضيوف',
    );
    return '$_temp0';
  }

  @override
  String cardStaysRooms(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n غرفة',
      many: '$n غرفة',
      few: '$n غرف',
      two: 'غرفتان',
      one: 'غرفة واحدة',
      zero: 'لا غرف',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysSortBest => 'الأفضل';

  @override
  String get cardStaysSortCheapest => 'الأرخص';

  @override
  String get cardStaysSortTopRated => 'الأعلى تقييمًا';

  @override
  String get cardStaysSortClosest => 'الأقرب';

  @override
  String get cardStaysFilterFreeCancel => 'إلغاء مجاني';

  @override
  String get cardStaysFilterBreakfast => 'الإفطار';

  @override
  String get cardStaysFilterPayAtHotel => 'الدفع في الفندق';

  @override
  String get cardStaysFilterStars => '4 نجوم فأكثر';

  @override
  String get cardStaysFilterRated => 'تقييم 8+';

  @override
  String get cardStaysList => 'القائمة';

  @override
  String get cardStaysMap => 'الخريطة';

  @override
  String get cardStaysEdit => 'تعديل';

  @override
  String cardStaysRating(String value, String max) {
    return '$value من $max';
  }

  @override
  String cardStaysKm(String km) {
    return 'على بعد $km كم من المركز';
  }

  @override
  String cardStaysStars(int n) {
    return 'فئة $n نجوم';
  }

  @override
  String cardStaysTotalNights(String price, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$price مقابل $n ليلة',
      many: '$price مقابل $n ليلة',
      few: '$price مقابل $n ليال',
      two: '$price لليلتين',
      one: '$price لليلة واحدة',
      zero: '$price',
    );
    return '$_temp0';
  }

  @override
  String cardStaysMoreSites(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+$n موقع آخر',
      many: '+$n موقعًا آخر',
      few: '+$n مواقع أخرى',
      two: '+موقعان آخران',
      one: '+موقع واحد آخر',
      zero: 'لا مواقع أخرى',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysViewDeal => 'عرض العرض';

  @override
  String get cardStaysView => 'عرض';

  @override
  String cardStaysShowAll(int n) {
    return 'عرض الكل ($n)';
  }

  @override
  String get cardStaysShowFewer => 'عرض أقل';

  @override
  String get cardStaysNone => 'لا شيء يطابق عوامل التصفية هذه.';

  @override
  String get cardStaysNoMap => 'لا يوجد لأي من هذه الأماكن موقع على الخريطة.';

  @override
  String get cardStaysNoDeals => 'لا توجد أسعار لهذه التواريخ.';

  @override
  String get cardStaysCheck => 'يُتحقق من السعر على موقع الحجز.';

  @override
  String cardStaysCompare(int n) {
    return 'مقارنة ($n)';
  }

  @override
  String get cardStaysCompareHint => 'حدد حتى 4 للمقارنة';

  @override
  String get cardStaysComparePick => 'التحديد للمقارنة';

  @override
  String get cardStaysCompareTitle => 'مقارنة';

  @override
  String get cardStaysRowNight => 'السعر لليلة';

  @override
  String get cardStaysRowTotal => 'الإجمالي';

  @override
  String get cardStaysRowRating => 'التقييم';

  @override
  String get cardStaysRowStars => 'النجوم';

  @override
  String get cardStaysRowDistance => 'المسافة';

  @override
  String get cardStaysYes => 'نعم';

  @override
  String get cardStaysNo => 'لا';

  @override
  String get cardStaysTermFreeCancel => 'إلغاء مجاني';

  @override
  String get cardStaysTermBreakfast => 'يشمل الإفطار';

  @override
  String get cardStaysTermNoBreakfast => 'بدون إفطار';

  @override
  String get cardStaysTermPayAtHotel => 'الدفع في الفندق';

  @override
  String get cardStaysTermNonRefundable => 'غير قابل للاسترداد';

  @override
  String get cardStaysDetailsTitle => 'مكان الإقامة';

  @override
  String get cardStaysCheapest => 'الأرخص';

  @override
  String get cardStaysAmenities => 'المرافق';

  @override
  String cardStaysCheckIn(String time) {
    return 'تسجيل الوصول $time';
  }

  @override
  String cardStaysCheckOut(String time) {
    return 'تسجيل المغادرة $time';
  }

  @override
  String get cardStaysNearby => 'بالقرب';

  @override
  String get cardStaysHotelSite => 'موقع الفندق';

  @override
  String get cardStaysBook => 'احجز لي';

  @override
  String cardStaysBookLabel(String name, String site) {
    return 'احجز $name على $site';
  }

  @override
  String cardStaysPhoto(int n, int total) {
    return 'الصورة $n من $total';
  }

  @override
  String cardStaysTrendTitle(String place) {
    return '$place · السعر حسب الشهر';
  }

  @override
  String cardStaysTrendClass(int n) {
    return '$n★';
  }

  @override
  String cardStaysTrendCheapest(String month, String price) {
    return 'الأرخص: $month، نحو $price لليلة';
  }

  @override
  String get cardStaysTrendNote => 'هذه توقعات، لا أسعار مباشرة.';

  @override
  String get cardStaysTrendPick => 'اختيار التواريخ';

  @override
  String get cardStaysSearchTitle => 'البحث عن مكان للإقامة';

  @override
  String get cardStaysSearchWhere => 'المكان';

  @override
  String get cardStaysSearchWhereHint => 'مدينة أو منطقة أو فندق';

  @override
  String get cardStaysSearchDates => 'اختيار التواريخ';

  @override
  String get cardStaysSearchAdults => 'البالغون';

  @override
  String get cardStaysSearchRooms => 'الغرف';

  @override
  String get cardStaysSearchBudget => 'الميزانية لليلة (اختياري)';

  @override
  String get cardStaysSearchNotNow => 'ليس الآن';

  @override
  String get cardStaysSearchGo => 'البحث عن إقامة';

  @override
  String get cardStaysSearchSent => 'جارٍ البحث';

  @override
  String cardStaysSearchLabel(String where, String dates) {
    return 'أماكن إقامة في $where، $dates';
  }

  @override
  String cardStaysFewer(String label) {
    return 'أقل: $label';
  }

  @override
  String cardStaysMore(String label) {
    return 'أكثر: $label';
  }

  @override
  String get cardStaysAmenityPool => 'مسبح';

  @override
  String get cardStaysAmenityParking => 'موقف سيارات';

  @override
  String get cardStaysAmenityPets => 'يُسمح بالحيوانات الأليفة';

  @override
  String get cardStaysAmenityGym => 'صالة رياضية';

  @override
  String get cardStaysAmenitySpa => 'منتجع صحي';

  @override
  String get cardStaysAmenityKitchen => 'مطبخ';

  @override
  String get cardStaysAmenityWifi => 'Wi-Fi';

  @override
  String get cardStaysAmenityAirCon => 'تكييف';

  @override
  String get cardProductsTitle => 'منتجات للشراء';

  @override
  String cardProductsFrom(String price) {
    return 'من $price';
  }

  @override
  String cardProductsUnder(String price) {
    return 'أقل من $price';
  }

  @override
  String get cardProductsSortBest => 'الأفضل';

  @override
  String get cardProductsSortCheapest => 'الأرخص';

  @override
  String get cardProductsSortTopRated => 'الأعلى تقييمًا';

  @override
  String get cardProductsOnSale => 'عليها تخفيض';

  @override
  String get cardProductsRated => 'تقييم 4+';

  @override
  String cardProductsOff(int pct) {
    return '−$pct%';
  }

  @override
  String get cardProductsOtherStores => 'ومتاجر أخرى';

  @override
  String cardProductsShowAll(int n) {
    return 'عرض الكل ($n)';
  }

  @override
  String get cardProductsShowFewer => 'عرض أقل';

  @override
  String get cardProductsShowMore => 'عرض المزيد';

  @override
  String get cardProductsNone => 'لا شيء يطابق عوامل التصفية هذه.';

  @override
  String get cardProductsCheck => 'يُتحقق من السعر في المتجر.';

  @override
  String get cardProductsBuy => 'شراء';

  @override
  String get cardProductsCompareStores => 'مقارنة المتاجر';

  @override
  String cardProductsCompareLabel(String title) {
    return 'مقارنة المتاجر للمنتج $title';
  }

  @override
  String get cardProductsBuyForMe => 'اشترِه لي';

  @override
  String cardProductsBuyLabel(String title, String store) {
    return 'اشترِ $title من $store';
  }

  @override
  String get cardProductsRowPrice => 'السعر';

  @override
  String get cardProductsRowStore => 'المتجر';

  @override
  String get cardProductsRowRating => 'التقييم';

  @override
  String get cardProductsRowDelivery => 'التوصيل';

  @override
  String cardProductsDelivery(String text) {
    return 'التوصيل: $text';
  }

  @override
  String cardProductsBy(String brand) {
    return 'من $brand';
  }

  @override
  String get cardProductsOffers => 'المتاجر';

  @override
  String get cardProductsLowest => 'أقل إجمالي';

  @override
  String cardProductsTotal(String price) {
    return 'الإجمالي $price';
  }

  @override
  String get cardProductsOutOfStock => 'غير متوفر';

  @override
  String get cardProductsFeatures => 'عن المنتج';

  @override
  String get cardProductsReviews => 'آراء المشترين';

  @override
  String get cardCheckoutTitle => 'للمراجعة قبل أن أدفع';

  @override
  String get cardCheckoutTotal => 'الإجمالي';

  @override
  String cardCheckoutQty(int n) {
    return '× $n';
  }

  @override
  String get cardCheckoutOpen => 'فتح الصفحة';

  @override
  String get cardCheckoutCancel => 'إلغاء';

  @override
  String get cardCheckoutChange => 'تغيير';

  @override
  String get cardCheckoutConfirm => 'التأكيد والدفع';

  @override
  String get cardCheckoutCancelLabel => 'ألغِ هذا';

  @override
  String get cardCheckoutChangeLabel => 'أريد تغيير شيء';

  @override
  String cardCheckoutConfirmLabel(String total, String seller) {
    return 'أوافق على دفع $total إلى $seller';
  }

  @override
  String cardCheckoutConfirmNoSellerLabel(String total) {
    return 'أوافق على دفع $total';
  }

  @override
  String get cardCheckoutConfirmed => 'تم التأكيد';

  @override
  String get cardCheckoutChanging => 'جارٍ التغيير';

  @override
  String get cardCheckoutCancelled => 'تم الإلغاء';

  @override
  String get cardBookingTitle => 'حجزك';

  @override
  String cardBookingWith(String site) {
    return 'تم الحجز عبر $site';
  }

  @override
  String get cardBookingCheckIn => 'تسجيل الوصول';

  @override
  String get cardBookingCheckOut => 'تسجيل المغادرة';

  @override
  String get cardBookingConfirmation => 'رقم التأكيد';

  @override
  String get cardBookingCopy => 'نسخ رقم التأكيد';

  @override
  String get cardBookingPaid => 'مدفوع';

  @override
  String get cardBookingPayAtHotel => 'الدفع في الفندق';

  @override
  String cardBookingCancelBy(String date) {
    return 'إلغاء مجاني حتى $date';
  }

  @override
  String get cardBookingDirections => 'الاتجاهات';

  @override
  String get cardBookingManage => 'إدارة الحجز';

  @override
  String get cardBookingCalendar => 'إضافة إلى التقويم';

  @override
  String cardBookingCalendarLabel(String name) {
    return 'أضف $name إلى تقويمي';
  }

  @override
  String cardOrderNumber(String id) {
    return 'الطلب $id';
  }

  @override
  String cardOrderPlaced(String date) {
    return 'تم الطلب $date';
  }

  @override
  String get cardOrderStepOrdered => 'تم الطلب';

  @override
  String get cardOrderStepShipped => 'تم الشحن';

  @override
  String get cardOrderStepOut => 'في الطريق إليك';

  @override
  String get cardOrderStepDelivered => 'تم التوصيل';

  @override
  String get cardOrderCancelled => 'ملغى';

  @override
  String get cardOrderReturned => 'مُرتجع';

  @override
  String cardOrderArrives(String date) {
    return 'يصل $date';
  }

  @override
  String get cardOrderTracking => 'رقم التتبع';

  @override
  String get cardOrderCopy => 'نسخ رقم التتبع';

  @override
  String get cardOrderTrack => 'تتبع';

  @override
  String cardOrderTrackLabel(String number) {
    return 'تتبع $number';
  }

  @override
  String get cardOrderPage => 'صفحة الطلب';

  @override
  String get cardFaresBest => 'الأفضل';

  @override
  String get cardFaresCheapest => 'الأرخص';

  @override
  String get cardFaresFastest => 'الأسرع';

  @override
  String get cardFaresDirectOnly => 'المباشرة فقط';

  @override
  String get cardFaresDirect => 'مباشرة';

  @override
  String cardFaresStops(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n توقف',
      many: '$n توقفًا',
      few: '$n توقفات',
      two: 'توقفان',
      one: 'توقف واحد',
      zero: 'بدون توقف',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresBook => 'حجز';

  @override
  String cardFaresFromPrice(String price) {
    return 'من $price';
  }

  @override
  String cardFaresTravellers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n مسافر',
      many: '$n مسافرًا',
      few: '$n مسافرين',
      two: 'مسافران',
      one: 'مسافر واحد',
      zero: 'لا مسافرين',
    );
    return '$_temp0';
  }

  @override
  String cardFaresNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ليلة',
      many: '$n ليلة',
      few: '$n ليال',
      two: 'ليلتان',
      one: 'ليلة واحدة',
      zero: 'لا ليالي',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresEconomy => 'الدرجة الاقتصادية';

  @override
  String get cardFaresPremium => 'الدرجة الاقتصادية الممتازة';

  @override
  String get cardFaresBusiness => 'درجة رجال الأعمال';

  @override
  String get cardFaresFirst => 'الدرجة الأولى';

  @override
  String cardFaresTypical(String low, String high) {
    return 'عادةً $low–$high لهذه الرحلة';
  }

  @override
  String get cardFaresLevelLow => 'منخفضة الآن';

  @override
  String get cardFaresLevelTypical => 'معتادة الآن';

  @override
  String get cardFaresLevelHigh => 'مرتفعة الآن';

  @override
  String cardFaresShowAll(int n) {
    return 'عرض الكل ($n)';
  }

  @override
  String get cardFaresShowFewer => 'عرض أقل';

  @override
  String get cardFaresNoDirect => 'لا توجد رحلات مباشرة في هذا البحث.';

  @override
  String get cardFaresOutboundOnly =>
      'الأسعار للرحلة كاملة، واختر رحلة العودة على Google Flights.';

  @override
  String get cardFaresSeeAll => 'عرض الكل على Google Flights';

  @override
  String get cardFaresCheck =>
      'الأسعار لجميع المسافرين، ويُعاد التحقق منها على موقع الحجز.';

  @override
  String cardFaresBags(int cabin, int checked) {
    return 'حقائب المقصورة: $cabin، الحقائب المسجلة: $checked';
  }

  @override
  String get cardFaresAffiliate =>
      'قد يحصل Casama على عمولة عند الحجز عبر هذه الروابط. لا يغيّر ذلك السعر.';

  @override
  String cardFaresCompare(String site) {
    return 'المقارنة على $site';
  }

  @override
  String get cardFaresWatch => 'تتبع السعر';

  @override
  String cardFaresWatching(String date) {
    return 'قيد التتبع · ينتهي $date';
  }

  @override
  String cardFaresWatchingBelow(String price, String date) {
    return 'تتبع سعر $price أو أقل · ينتهي $date';
  }

  @override
  String get cardFaresWatchStop => 'إيقاف';

  @override
  String get cardFaresWatchTitle => 'تتبع هذا السعر';

  @override
  String get cardFaresWatchBody =>
      'يتحقق Casama من هذا السعر بضع مرات يوميًا ويرسل إليك إشعارًا عند انخفاضه. يتوقف تلقائيًا عند مرور التاريخ، أو بعد 60 يومًا.';

  @override
  String get cardFaresWatchTarget => 'أخبرني عندما يقل عن (اختياري)';

  @override
  String get cardFaresWatchAnyDrop => 'اتركه فارغًا لأي انخفاض كبير';

  @override
  String get cardFaresWatchStart => 'تتبع';

  @override
  String get cardFaresWatchStarted =>
      'جارٍ تتبع هذا السعر. سيصلك إشعار عند انخفاضه.';

  @override
  String get cardFaresWatchStopped => 'تم إيقاف تتبع هذا السعر.';

  @override
  String get cardFaresWatchFull =>
      'تتتبع بالفعل 10 أسعار. أوقف أحدها أولًا من «الإعدادات ← البطاقات».';

  @override
  String get cardFaresWatchFailed => 'تعذر تغيير تتبع السعر. أعد المحاولة.';

  @override
  String get cardFaresFlagSeparate => 'تذاكر منفصلة';

  @override
  String get cardFaresFlagOvernight => 'توقف ليلي';

  @override
  String get cardFaresFlagAirport => 'تغيير المطار';

  @override
  String get cardFaresFlagShort => 'توقف قصير';

  @override
  String get cardFaresFlagLong => 'توقف طويل';

  @override
  String get cardFaresNoteSeparate =>
      'شركات طيران مختلفة في اتجاه واحد، لذا قد تكون هذه تذاكر منفصلة. إذا فاتتك الرحلة المتصلة، فقد لا تُغطى الرحلة التالية. تحقق من ذلك على موقع الحجز.';

  @override
  String get cardFaresNoteOvernight => 'يمتد أحد التوقفات طوال الليل.';

  @override
  String get cardFaresNoteAirport =>
      'تغادر إحدى الرحلات المتصلة من مطار مختلف.';

  @override
  String get cardFaresNoteShort => 'مدة أحد التوقفات أقل من ساعة.';

  @override
  String get cardFaresNoteLong => 'مدة أحد التوقفات أكثر من 8 ساعات.';

  @override
  String get cardFaresOutbound => 'الذهاب';

  @override
  String get cardFaresReturn => 'العودة';

  @override
  String cardFaresEmissions(int kg) {
    return 'نحو $kg كغ من CO₂ لكل مسافر';
  }

  @override
  String cardFaresLayover(String time, String place) {
    return 'توقف لمدة $time في $place';
  }

  @override
  String cardFaresLeaveFrom(String place) {
    return 'تغادر الرحلة التالية من $place';
  }

  @override
  String get cardFaresViewFailed => 'تعذر تحميل هذه الأسعار.';

  @override
  String get cardFaresTryAgain => 'إعادة المحاولة';

  @override
  String get cardFaresMorning => 'الصباح';

  @override
  String get cardFaresAfternoon => 'بعد الظهر';

  @override
  String get cardFaresEvening => 'المساء';

  @override
  String get cardFaresNight => 'الليل';

  @override
  String get cardFaresTime => 'الوقت';

  @override
  String get cardFaresAirlines => 'شركات الطيران';

  @override
  String get cardFaresBagIncluded => 'تشمل حقيبة';

  @override
  String get cardFaresNoMatch => 'لا توجد رحلات تطابق عوامل التصفية هذه.';

  @override
  String get cardFaresOpenInChat => 'فتح في المحادثة';

  @override
  String cardFaresOpenLabel(String route, String date) {
    return 'عرض رحلات $route في $date';
  }

  @override
  String get cardFaresEdit => 'تعديل البحث';

  @override
  String get cardFaresDetails => 'التفاصيل';

  @override
  String get cardFaresSinceStart => 'منذ أن بدأت التتبع';

  @override
  String get cardFareCalOneWay => 'ذهاب فقط';

  @override
  String cardFareCalReturn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'العودة بعد $n ليلة',
      many: 'العودة بعد $n ليلة',
      few: 'العودة بعد $n ليال',
      two: 'العودة بعد ليلتين',
      one: 'العودة بعد ليلة واحدة',
      zero: 'العودة في اليوم نفسه',
    );
    return '$_temp0';
  }

  @override
  String get cardFareCalLow => 'منخفض';

  @override
  String get cardFareCalUsual => 'معتاد';

  @override
  String get cardFareCalHigh => 'مرتفع';

  @override
  String cardFareCalCheapest(String day, String price) {
    return 'الأرخص: $day · $price';
  }

  @override
  String get cardFareCalSeeFares => 'عرض الأسعار';

  @override
  String cardFareCalDay(String day, String price) {
    return '$day: $price';
  }

  @override
  String cardFareCalNoPrice(String day) {
    return '$day: لا يوجد سعر';
  }

  @override
  String cardFareExploreAnywhere(String from) {
    return 'من $from · إلى أي مكان';
  }

  @override
  String cardFareExploreAbroad(String from) {
    return 'من $from · رحلات دولية';
  }

  @override
  String cardFareExploreDomestic(String from) {
    return 'من $from · رحلات داخلية';
  }

  @override
  String cardFareExploreCountry(String from, String country) {
    return '$from ← $country';
  }

  @override
  String cardFareExploreUnder(String price) {
    return 'أقل من $price';
  }

  @override
  String get cardFlightSearchTitle => 'البحث عن رحلات طيران';

  @override
  String get cardFlightSearchReturn => 'ذهاب وعودة';

  @override
  String get cardFlightSearchOneWay => 'ذهاب فقط';

  @override
  String get cardFlightSearchFrom => 'من';

  @override
  String get cardFlightSearchTo => 'إلى';

  @override
  String get cardFlightSearchPlaceHint => 'مدينة أو مطار';

  @override
  String get cardFlightSearchAnywhere => 'أي مكان';

  @override
  String get cardFlightSearchSwap => 'تبديل الوجهتين';

  @override
  String get cardFlightSearchPickDates => 'اختيار التواريخ';

  @override
  String get cardFlightSearchPickDate => 'اختيار تاريخ';

  @override
  String get cardFlightSearchWholeMonth => 'الشهر كاملًا';

  @override
  String get cardFlightSearchNights => 'عدد الليالي';

  @override
  String get cardFlightSearchAdults => 'البالغون';

  @override
  String get cardFlightSearchChildren => 'الأطفال (من 2 إلى 11)';

  @override
  String get cardFlightSearchInfants => 'الرضع (أقل من سنتين)';

  @override
  String get cardFlightSearchNotNow => 'ليس الآن';

  @override
  String get cardFlightSearchSent => 'جارٍ البحث…';

  @override
  String cardFlightSearchLabel(String route, String dates) {
    return 'رحلات $route، $dates';
  }

  @override
  String get cardFareTrendNow => 'الأرخص الآن';

  @override
  String cardFareTrendHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'آخر $n يوم',
      many: 'آخر $n يومًا',
      few: 'آخر $n أيام',
      two: 'آخر يومين',
      one: 'آخر يوم',
      zero: 'آخر يوم',
    );
    return '$_temp0';
  }

  @override
  String cardFareTrendSeen(String low, String high) {
    return 'من $low إلى $high';
  }

  @override
  String get cardFareTrendNote =>
      'هذه هي الأسعار السابقة، وليست توقعات. قد تتغير في أي وقت.';

  @override
  String get cardFareWatchesTitle => 'تتبع الأسعار';

  @override
  String get cardFareWatchesNone =>
      'لا تتتبع أي أسعار. اضغط على «تتبع السعر» في بطاقة أسعار للبدء.';

  @override
  String get cardFareWatchesNoPrice => 'لا يوجد سعر بعد';

  @override
  String cardFareWatchesTarget(String price) {
    return 'الهدف $price';
  }

  @override
  String get cardFareWatchesAnyDrop => 'أي انخفاض كبير';

  @override
  String cardFareWatchesLow(String price) {
    return 'الأدنى $price';
  }

  @override
  String cardFareWatchesEnds(String date) {
    return 'ينتهي $date';
  }

  @override
  String get cardsFareWatches => 'تتبع الأسعار';

  @override
  String get cardsFareWatchesNone =>
      'لا توجد عمليات تتبع للأسعار. اضغط على «تتبع السعر» في بطاقة أسعار رحلات ليصلك إشعار عند انخفاضه.';

  @override
  String cardsFareWatchLine(String price, String date) {
    return 'الآن $price · ينتهي $date';
  }

  @override
  String get cardFromBot => 'كتبه البوت، وقد يكون خاطئًا';

  @override
  String get cardFullRecipe => 'الوصفة كاملة';

  @override
  String get cardGate => 'البوابة';

  @override
  String get cardGo => 'ابدأ';

  @override
  String get cardHeads => 'صورة';

  @override
  String get cardHolidays => 'العطلات الرسمية';

  @override
  String get cardHoursShort => 'ساعات';

  @override
  String get cardHumidity => 'الرطوبة';

  @override
  String get cardItsTime => 'حان الوقت!';

  @override
  String get cardJustNow => 'الآن';

  @override
  String get cardLast24h => 'آخر 24 ساعة';

  @override
  String get cardLast30Days => 'آخر 30 يومًا';

  @override
  String get cardListen => 'استماع';

  @override
  String get cardLiveNow => 'الآن';

  @override
  String get cardLongWeekend => 'عطلة نهاية أسبوع طويلة';

  @override
  String get cardLostShort => 'خ';

  @override
  String get cardMarket24h => '24/7';

  @override
  String get cardMarketCap => 'القيمة السوقية';

  @override
  String get cardMarketClosed => 'مغلق';

  @override
  String get cardMarketOpen => 'مفتوح';

  @override
  String get cardMarketPost => 'بعد الإغلاق';

  @override
  String get cardMarketPre => 'قبل الافتتاح';

  @override
  String get cardMessage => 'رسالة';

  @override
  String get cardMinutesShort => 'د';

  @override
  String get cardMoonFirstQuarter => 'التربيع الأول';

  @override
  String get cardMoonFull => 'بدر';

  @override
  String get cardMoonLastQuarter => 'التربيع الأخير';

  @override
  String get cardMoonNew => 'محاق';

  @override
  String get cardMoonWaningCrescent => 'هلال متناقص';

  @override
  String get cardMoonWaningGibbous => 'أحدب متناقص';

  @override
  String get cardMoonWaxingCrescent => 'هلال متزايد';

  @override
  String get cardMoonWaxingGibbous => 'أحدب متزايد';

  @override
  String get cardMore => 'المزيد';

  @override
  String get cardNext24h => 'الـ 24 ساعة القادمة';

  @override
  String get cardNoAlerts => 'لا توجد تنبيهات';

  @override
  String get cardNoAlertsLong => 'لا توجد تحذيرات جوية سارية هنا الآن.';

  @override
  String get cardNoChart => 'لا يوجد رسم بياني لهذا النطاق';

  @override
  String get cardNoGames => 'لا توجد مباريات';

  @override
  String get cardNoHolidays => 'لا مزيد من العطلات الرسمية هذا العام.';

  @override
  String get cardNoQuakes => 'لا زلازل بهذه القوة مؤخرًا.';

  @override
  String get cardNoStorms => 'لا يوجد نشاط';

  @override
  String get cardNoStormsLong => 'لا توجد عواصف استوائية نشطة الآن.';

  @override
  String get cardNotAdvice => 'ليست نصيحة مالية';

  @override
  String get cardNow => 'الآن';

  @override
  String get cardNutritionFacts => 'الحقائق الغذائية';

  @override
  String get cardOpen => 'فتح';

  @override
  String get cardOpenSource => 'فتح المصدر';

  @override
  String get cardParcel => 'الطرد';

  @override
  String get cardParcelDelivered => 'تم التوصيل';

  @override
  String get cardParcelInTransit => 'في الطريق';

  @override
  String get cardParcelOrdered => 'تم إنشاء الملصق';

  @override
  String get cardParcelOut => 'خرج للتوصيل';

  @override
  String get cardParcelProblem => 'مشكلة';

  @override
  String get cardParcelNoLive =>
      'لا تتوفر حالة مباشرة لهذا الرقم هنا. تجد آخر المستجدات في صفحة شركة الشحن.';

  @override
  String cardParcelTrackOn(String site) {
    return 'التتبع على $site';
  }

  @override
  String get cardPin => 'التثبيت في الأدوات';

  @override
  String get cardPinFailed => 'تعذر تثبيت هذه البطاقة';

  @override
  String get cardPinned => 'تم التثبيت في أدواتك';

  @override
  String get cardPinnedWaiting =>
      'تم التثبيت. اسمح لهذا البوت بالظهور في أدواتك لرؤيتها هناك';

  @override
  String get cardPlayedShort => 'لعب';

  @override
  String get cardPointsShort => 'نقاط';

  @override
  String get cardPrevClose => 'الإغلاق السابق';

  @override
  String get cardPros => 'الإيجابيات';

  @override
  String get cardProsCons => 'الإيجابيات والسلبيات';

  @override
  String get cardQuiz => 'اختبار';

  @override
  String get cardRain => 'المطر';

  @override
  String get cardRainChance => 'احتمال المطر';

  @override
  String get cardRandom => 'عشوائي';

  @override
  String get cardReadMore => 'قراءة المزيد';

  @override
  String get cardReferenceRates =>
      'أسعار الصرف المرجعية للبنك المركزي، تُنشر يوميًا';

  @override
  String get cardRefresh => 'تحديث';

  @override
  String get cardReport => 'الإبلاغ عن بيانات خاطئة';

  @override
  String get cardReported => 'شكرًا، سنراجعها';

  @override
  String get cardSameTime => 'التوقيت نفسه';

  @override
  String get cardScores => 'النتائج';

  @override
  String get cardSecondsShort => 'ث';

  @override
  String get cardServings => 'الحصص';

  @override
  String get cardShareImage => 'المشاركة كصورة';

  @override
  String cardShowMore(int count) {
    return 'عرض المزيد ($count)';
  }

  @override
  String get cardShowLess => 'عرض أقل';

  @override
  String cardSourcesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n مصدر',
      many: '$n مصدرًا',
      few: '$n مصادر',
      two: 'مصدران',
      one: 'مصدر واحد',
      zero: 'لا مصادر',
    );
    return '$_temp0';
  }

  @override
  String get cardSourcesTitle => 'المصادر';

  @override
  String get cardViewFullTable => 'عرض الجدول كاملًا';

  @override
  String get cardCopyTable => 'نسخ الجدول';

  @override
  String get cardStandings => 'الترتيب';

  @override
  String get cardStorms => 'العواصف الاستوائية';

  @override
  String get cardSunMoon => 'الشمس والقمر';

  @override
  String get cardSunrise => 'الشروق';

  @override
  String get cardSunset => 'الغروب';

  @override
  String get cardSwap => 'تبديل';

  @override
  String get cardSynonyms => 'مشابه:';

  @override
  String get cardTails => 'كتابة';

  @override
  String get cardTeam => 'الفريق';

  @override
  String get cardTerminal => 'المبنى';

  @override
  String get cardTimeIn => 'الوقت في كل مكان';

  @override
  String get cardTimeline => 'الخط الزمني';

  @override
  String get cardToday => 'اليوم';

  @override
  String get cardTomorrow => 'غدًا';

  @override
  String get cardTranslation => 'الترجمة';

  @override
  String get cardTsunami => 'تسونامي';

  @override
  String get cardUnpin => 'الإزالة من الأدوات';

  @override
  String get cardUnpinned => 'تمت الإزالة من أدواتك';

  @override
  String get cardUv => 'الأشعة فوق البنفسجية';

  @override
  String get cardUvExtreme => 'شديدة جدًا';

  @override
  String get cardUvHigh => 'مرتفعة';

  @override
  String get cardUvLow => 'منخفضة';

  @override
  String get cardUvModerate => 'متوسطة';

  @override
  String get cardUvVeryHigh => 'مرتفعة جدًا';

  @override
  String get cardVolume => 'حجم التداول';

  @override
  String get cardWatchlist => 'قائمة المتابعة';

  @override
  String get cardWeather => 'الطقس';

  @override
  String get cardWeatherAlerts => 'تنبيهات الطقس';

  @override
  String get cardWebsite => 'الموقع الإلكتروني';

  @override
  String get cardWind => 'الرياح';

  @override
  String get cardWonShort => 'ف';

  @override
  String get cardWorldClock => 'الساعة العالمية';

  @override
  String get cardYesterday => 'أمس';

  @override
  String get cardQuakesWorld => 'أقوى الزلازل اليوم';

  @override
  String cardMinutesAgo(int n) {
    return 'منذ $n د';
  }

  @override
  String cardHoursAgo(int n) {
    return 'منذ $n س';
  }

  @override
  String cardStale(String ago) {
    return 'تعذر التحديث · آخر بيانات $ago';
  }

  @override
  String cardUpdated(String ago) {
    return 'تم التحديث $ago';
  }

  @override
  String cardDelayed(int minutes) {
    return 'متأخرة $minutes د';
  }

  @override
  String cardHighLow(String high, String low) {
    return 'العظمى $high  الصغرى $low';
  }

  @override
  String cardFeelsLike(String temp) {
    return 'المحسوسة $temp';
  }

  @override
  String cardNextDays(int n) {
    return '$n أيام';
  }

  @override
  String cardUntil(String when) {
    return 'حتى $when';
  }

  @override
  String cardAlertCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تنبيه سارٍ',
      many: '$n تنبيهًا ساريًا',
      few: '$n تنبيهات سارية',
      two: 'تنبيهان ساريان',
      one: 'تنبيه واحد سارٍ',
      zero: 'لا توجد تنبيهات سارية',
    );
    return '$_temp0';
  }

  @override
  String cardAqiMainPollutant(String pollutant) {
    return 'غالبًا $pollutant';
  }

  @override
  String cardPollenKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'alder': 'حبوب لقاح جار الماء',
      'birch': 'حبوب لقاح البتولا',
      'grass': 'حبوب لقاح الأعشاب',
      'mugwort': 'حبوب لقاح الشيح',
      'olive': 'حبوب لقاح الزيتون',
      'ragweed': 'حبوب لقاح الرجيد',
      'other': 'حبوب اللقاح',
    });
    return '$_temp0';
  }

  @override
  String cardDuration(int h, int m) {
    return '$h س $m د';
  }

  @override
  String cardGoldenHour(String time) {
    return 'الساعة الذهبية من $time';
  }

  @override
  String cardMoonLit(int pct) {
    return 'مضاء بنسبة $pct%';
  }

  @override
  String cardMoonrise(String time) {
    return 'يشرق $time';
  }

  @override
  String cardMoonset(String time) {
    return 'يغرب $time';
  }

  @override
  String cardRangeChange(String range) {
    return 'التغير خلال $range';
  }

  @override
  String cardUpDown(int up, int down) {
    return 'ارتفاع $up · انخفاض $down';
  }

  @override
  String cardRatesOf(String date) {
    return 'أسعار $date';
  }

  @override
  String cardAtTime(String when) {
    return 'في $when';
  }

  @override
  String cardInDays(int n) {
    return 'بعد $n أيام';
  }

  @override
  String cardPercentThere(int pct) {
    return 'قطع $pct% من الطريق';
  }

  @override
  String cardQuakesNear(String place) {
    return 'الزلازل قرب $place';
  }

  @override
  String cardQuakeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n زلزال',
      many: '$n زلزالًا',
      few: '$n زلازل',
      two: 'زلزالان',
      one: 'زلزال واحد',
      zero: 'لا شيء',
    );
    return '$_temp0';
  }

  @override
  String cardDepth(String depth) {
    return 'على عمق $depth';
  }

  @override
  String cardAway(String distance) {
    return 'على بعد $distance';
  }

  @override
  String cardStormCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n عاصفة نشطة',
      many: '$n عاصفة نشطة',
      few: '$n عواصف نشطة',
      two: 'عاصفتان نشطتان',
      one: 'عاصفة واحدة نشطة',
      zero: 'لا يوجد نشاط',
    );
    return '$_temp0';
  }

  @override
  String cardAlertLevel(String level) {
    return 'تنبيه $level';
  }

  @override
  String cardGameCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n مباراة',
      many: '$n مباراة',
      few: '$n مباريات',
      two: 'مباراتان',
      one: 'مباراة واحدة',
      zero: 'لا توجد مباريات',
    );
    return '$_temp0';
  }

  @override
  String cardLiveCount(int n) {
    return 'مباشر: $n';
  }

  @override
  String cardMinutes(int n) {
    return '$n د';
  }

  @override
  String cardExpected(String date) {
    return 'متوقع $date';
  }

  @override
  String cardCalories(int n) {
    return '$n سعرة حرارية';
  }

  @override
  String cardStepsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n خطوة',
      many: '$n خطوة',
      few: '$n خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا توجد خطوات',
    );
    return '$_temp0';
  }

  @override
  String cardWins(int n) {
    return 'الفوز: $n';
  }

  @override
  String cardServingSize(String size) {
    return 'الحصة: $size';
  }

  @override
  String cardChecksPassed(int passed, int total) {
    return 'اجتياز $passed من $total من الفحوص';
  }

  @override
  String cardTotal(int n) {
    return 'المجموع $n';
  }

  @override
  String cardCalcAfterYears(int n) {
    return 'بعد $n سنوات';
  }

  @override
  String get cardsSettingsTitle => 'البطاقات';

  @override
  String get cardsSettingsRow => 'المدينة الأساسية والوحدات ومصادر البيانات';

  @override
  String get cardsSettingsIntro =>
      'تجيب البوتات عن الطقس والأسعار وأسعار الصرف والوقت وغيرها ببطاقات تعرض بيانات حقيقية تبقى محدّثة. تُستخدم مدينتك الأساسية عندما تسأل دون ذكر مكان.';

  @override
  String get cardsSettingsSaveFailed => 'تعذر الحفظ. أعد المحاولة.';

  @override
  String get cardsHomeCity => 'المدينة الأساسية';

  @override
  String get cardsHomeClear => 'مسح';

  @override
  String get cardsHomeNone =>
      'غير محددة. تستخدم البوتات المدينة الرئيسية في منطقتك الزمنية إلى أن تختار مدينة.';

  @override
  String get cardsHomeSearch => 'البحث عن مدينتك';

  @override
  String get cardsHomePrivacy =>
      'لا يُحفظ إلا اسم المدينة، ولا يُحفظ عنوانك أبدًا، وتُرسل إلى خدمات الطقس كإحداثيات تقريبية.';

  @override
  String get cardsUnits => 'الوحدات';

  @override
  String get cardsTemperature => 'درجة الحرارة';

  @override
  String get cardsWind => 'الرياح';

  @override
  String get cardsRain => 'المطر';

  @override
  String get cardsDistance => 'المسافة';

  @override
  String get cardsPrices => 'الأسعار';

  @override
  String get cardsRedUp => 'الأحمر يعني الارتفاع';

  @override
  String get cardsRedUpHint =>
      'إظهار الأسعار المرتفعة باللون الأحمر والمنخفضة باللون الأخضر، كما في أسواق الصين واليابان وكوريا.';

  @override
  String get cardsSources => 'مصادر البيانات';

  @override
  String get cardsSourcesIntro =>
      'توضح البطاقات مصدر بياناتها ووقتها. تقدّم هذه الخدمات البيانات:';

  @override
  String get cardFewerServings => 'حصص أقل';

  @override
  String get cardMoreServings => 'حصص أكثر';

  @override
  String get cropTitle => 'النقل والتحجيم';

  @override
  String get cropDone => 'تم';

  @override
  String get cropPosition => 'موضع الصورة';

  @override
  String get cropMoveUp => 'نقل لأعلى';

  @override
  String get cropMoveDown => 'نقل لأسفل';

  @override
  String get cropMoveLeft => 'نقل لليسار';

  @override
  String get cropMoveRight => 'نقل لليمين';

  @override
  String get cropRotate => 'تدوير';

  @override
  String get cropMirror => 'عكس';

  @override
  String get cropReset => 'إعادة الضبط';

  @override
  String get cropZoom => 'التكبير';

  @override
  String get cropZoomIn => 'تكبير';

  @override
  String get cropZoomOut => 'تصغير';

  @override
  String get cropSoft => 'التكبير شديد: قد تبدو الصورة غير حادة';

  @override
  String get cropAnimatedStill => 'تبقى الصور المتحركة ثابتة';

  @override
  String get cropBackground => 'الخلفية';

  @override
  String get cropBackgroundNone => 'بلا';

  @override
  String cropBackgroundBot(String name) {
    return 'لون $name';
  }

  @override
  String get cropBackgroundWhite => 'أبيض';

  @override
  String get cropBackgroundBlack => 'أسود';

  @override
  String get cropUnreadable =>
      'لا يمكن فتح هذه الصورة هنا. جرّب صورة JPEG أو PNG.';

  @override
  String cropTooBig(String size) {
    return 'حجم هذا الملف $size، وهو يتجاوز الحد البالغ 40 ميغابايت.';
  }

  @override
  String get botPicture => 'الصورة';

  @override
  String botPictureTitle(String name) {
    return 'صورة $name';
  }

  @override
  String botPictureChange(String name) {
    return 'تغيير صورة $name';
  }

  @override
  String get botPicturePaste => 'لصق صورة';

  @override
  String get botPictureDraw => 'إنشاء صورة بالذكاء الاصطناعي';

  @override
  String get botPictureDrawHelp => 'يرسم Casama صورتين لتختار منهما';

  @override
  String get botPictureRecrop => 'إعادة القص';

  @override
  String get botPictureMascot => 'استخدام تميمة بدلًا من ذلك';

  @override
  String get botPictureRemove => 'إزالة الصورة';

  @override
  String get botPictureRecent => 'الأخيرة';

  @override
  String get botPictureUpdated => 'تم تحديث الصورة';

  @override
  String get botPictureRemoved => 'تمت إزالة الصورة';

  @override
  String get botPictureFailed => 'تعذر حفظ الصورة';

  @override
  String botPictureDrop(String name) {
    return 'أفلتها لاستخدامها كصورة $name';
  }

  @override
  String botPictureUseAs(String name) {
    return 'استخدامها كصورة $name';
  }

  @override
  String get botPictureUseAsBot => 'استخدامها كصورة لبوت';

  @override
  String get botPictureWhichBot => 'أي بوت سيحصل على هذه الصورة؟';

  @override
  String botDrawTitle(String name) {
    return 'صورة من أجل $name';
  }

  @override
  String get botDrawIntro =>
      'اختر نمطًا، وأضف بضع كلمات إن أردت، وسيرسم Casama صورتين لتختار منهما.';

  @override
  String get botDrawDescribe => 'الوصف (اختياري)';

  @override
  String get botDrawHint => 'بومة ودودة تضع نظارة قراءة';

  @override
  String get botDrawMake => 'إنشاء صورتين';

  @override
  String get botDrawMore => 'إنشاء صورتين أخريين';

  @override
  String get botDrawPick => 'اضغط على إحداهما لاستخدامها';

  @override
  String get botDrawCost =>
      'تستهلك كل صورة رصيد الصور، مثل أي صورة ينشئها Casama.';

  @override
  String get botDrawWorking => 'جارٍ الرسم…';

  @override
  String get botDrawStyleCloud => 'Casama Cloud';

  @override
  String get botDrawStyleSoft3d => 'ثلاثي الأبعاد ناعم';

  @override
  String get botDrawStyleWatercolor => 'ألوان مائية';

  @override
  String get botDrawStyleFlat => 'أيقونة مسطحة';

  @override
  String get botDrawStylePixel => 'فن البكسل';

  @override
  String get botDrawStyleLine => 'رسم خطي';

  @override
  String get botDrawStylePhoto => 'صورة فوتوغرافية';

  @override
  String get sharePictureStays =>
      'تبقى صورته في مساحة العمل هذه: تحصل النسخة على تميمته السابقة، أو على الأحرف الأولى من اسمه.';

  @override
  String savedResetRefills(String amount) {
    return 'تعيد تعبئة $amount من الرصيد';
  }

  @override
  String get savedResetClearsDaily => 'تصفّر حد اليوم';

  @override
  String get savedResetGivesHours => 'تعيد ساعات الكمبيوتر';

  @override
  String savedResetDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count يوم',
      many: 'بقي $count يومًا',
      few: 'بقيت $count أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
      zero: 'تنتهي اليوم',
    );
    return '$_temp0';
  }

  @override
  String get modelsTitle => 'النماذج';

  @override
  String get modelsRowHelp => 'نماذج Casama أو مفاتيحك الخاصة';

  @override
  String get modelsIntro =>
      'اختر ما إذا كان Casama سيشغّل بوتاتك، أو اربط مفاتيح النماذج الخاصة بك. تُحفظ المفاتيح مشفرة ولا تُعرض مرة أخرى.';

  @override
  String get whoRunsYourBots => 'من يشغّل بوتاتك';

  @override
  String adminModelAccessPlan(String plan) {
    return '$plan plan (monthly, yearly and weekly)';
  }

  @override
  String get adminModelAccessFollowDefault => 'Follow default';

  @override
  String get whoRunsCasama => 'Casama';

  @override
  String get whoRunsCasamaHelp => 'مشمول في خطتك، ويستخدم رصيد مساحة العمل';

  @override
  String get whoRunsCasamaOffHelp => 'متوقف مؤقتًا في خطتك الحالية';

  @override
  String get whoRunsOwn => 'مزودك الخاص';

  @override
  String get whoRunsOwnHelp => 'يحاسبك مزودك مباشرة، ولا يستخدم رصيد Casama';

  @override
  String get whoRunsCasamaShort => 'نماذج Casama، مشمولة في خطتك';

  @override
  String get whoRunsCasamaCost => 'يستخدم الرصيد';

  @override
  String get whoRunsOwnShort => 'مفاتيحك الخاصة، ويحاسبك مزودك';

  @override
  String get whoRunsOwnCost => 'لا يستخدم رصيد Casama';

  @override
  String get whoRunsOwnNeedsKey =>
      'لاستخدام مزودك الخاص، أضف أولًا مفتاح محادثة منه في «إضافة مفتاح» أدناه.';

  @override
  String get whoRunsOwnNeedsModel => 'اختر نموذجًا لهذا المفتاح أدناه للتبديل.';

  @override
  String get whoRunsAdminOnly =>
      'لا يستطيع تغيير من يشغّل بوتاتك إلا مشرفو مساحة العمل.';

  @override
  String get botModelSource => 'مصدر النموذج';

  @override
  String get botModelSourceWorkspace => 'الإعداد الافتراضي لمساحة العمل';

  @override
  String get botModelSourceCasama => 'Casama';

  @override
  String get botModelSourceOwn => 'أحد مفاتيحك';

  @override
  String get useCasamaFallback => 'استخدام نماذج Casama إذا تعطل مزودي';

  @override
  String get useCasamaFallbackHelp =>
      'عندما يبلغ مفتاحك حد المعدل أو الحصة، تُستخدم نماذج Casama بدلًا منه برصيد مساحة عملك.';

  @override
  String get keyCoversOpenRouter =>
      'المحادثة والصور والفيديو والقراءة بصوت عالٍ والرسائل الصوتية والإملاء';

  @override
  String get keyCoversGoogle => 'المحادثة والمكالمات المباشرة';

  @override
  String get keyCoversOpenAi => 'المحادثة والبحث في الذاكرة';

  @override
  String get keyCoversChat => 'المحادثة';

  @override
  String get ownProviderPrivacyNote =>
      'عند استخدام مزودك الخاص، تسري شروط ذلك المزود على ما ترسله بوتاتك إليه. لا ينطبق إعداد Casama الخاص بعدم التدريب إلا على مفتاح Casama.';

  @override
  String get creditsOwnProviderNote =>
      'النماذج على مزودك الخاص لا تستخدم الرصيد.';

  @override
  String get routineWaitingForModel => 'بانتظار نموذج';

  @override
  String get ownProviderRequiredTitle => 'اربط نموذجًا لمواصلة المحادثة';

  @override
  String get ownProviderRequiredBody =>
      'نماذج Casama غير متاحة في هذه الخطة حاليًا. أضف مفتاح نموذج خاصًا بك، أو اختر الترقية إلى خطة أعلى.';

  @override
  String get modelNoToolsWarning =>
      'لا يدعم هذا النموذج الأدوات، لذا لا يستطيع البوت الرد إلا نصيًا.';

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
  String get appBrowserTitle => 'المتصفح على هذا الهاتف';

  @override
  String get appBrowserTitleMac => 'المتصفح على جهاز Mac هذا';

  @override
  String get appBrowserTitleLinux => 'المتصفح على هذا الكمبيوتر';

  @override
  String get appBrowserTitleWindows => 'المتصفح على هذا الكمبيوتر الشخصي';

  @override
  String get appBrowserHelp =>
      'متصفح صغير داخل Casama يمكن للبوتات التي تسمح لها استخدامه وأنت تشاهد، فقط عندما تكون محادثتها مفتوحة على هذا الهاتف. تبقى بيانات تسجيل دخولك على هذا الهاتف.';

  @override
  String get appBrowserHelpMac =>
      'متصفح صغير داخل Casama يمكن للبوتات التي تسمح لها استخدامه وأنت تشاهد، عندما يكون Casama مفتوحًا على جهاز Mac هذا. تبقى بيانات تسجيل دخولك على جهاز Mac هذا.';

  @override
  String get appBrowserHelpLinux =>
      'متصفح صغير داخل Casama يمكن للبوتات التي تسمح لها استخدامه وأنت تشاهد، عندما يكون Casama مفتوحًا على هذا الكمبيوتر. تبقى بيانات تسجيل دخولك على هذا الكمبيوتر.';

  @override
  String get appBrowserHelpWindows =>
      'متصفح صغير داخل Casama يمكن للبوتات التي تسمح لها استخدامه وأنت تشاهد، عندما يكون Casama مفتوحًا على هذا الكمبيوتر الشخصي. تبقى بيانات تسجيل دخولك على هذا الكمبيوتر الشخصي.';

  @override
  String get appBrowserSwitchHelp =>
      'يمكن للبوتات التي تسمح لها فتح صفحات هنا عندما تكون محادثتها مفتوحة على هذا الهاتف.';

  @override
  String get appBrowserSwitchHelpMac =>
      'يمكن للبوتات التي تسمح لها فتح صفحات هنا عندما يكون Casama مفتوحًا على جهاز Mac هذا.';

  @override
  String get appBrowserSwitchHelpLinux =>
      'يمكن للبوتات التي تسمح لها فتح صفحات هنا عندما يكون Casama مفتوحًا على هذا الكمبيوتر.';

  @override
  String get appBrowserSwitchHelpWindows =>
      'يمكن للبوتات التي تسمح لها فتح صفحات هنا عندما يكون Casama مفتوحًا على هذا الكمبيوتر الشخصي.';

  @override
  String get appBrowserOn => 'مفعّل';

  @override
  String get appBrowserOff => 'متوقف';

  @override
  String appBrowserSwitchedOff(String reason) {
    return 'متوقف: $reason';
  }

  @override
  String get appBrowserReasonOff => 'غير متاح بعد.';

  @override
  String get appBrowserReasonNotTester => 'للمختبِرين فقط حاليًا.';

  @override
  String get appBrowserReasonSystemOff => 'غير متاح على هذا الجهاز بعد.';

  @override
  String get appBrowserReasonWorkspaceOff =>
      'أوقفه أحد المشرفين لمساحة العمل هذه.';

  @override
  String get appBrowserReasonUnavailable => 'لا يدعم هذا الخادم ربط الجهاز.';

  @override
  String get appBrowserReasonUnsupported =>
      'لا يستطيع متصفح هذا الجهاز تشغيله.';

  @override
  String get appBrowserReasonNeedsMacos14 => 'يتطلب macOS 14 أو أحدث.';

  @override
  String appBrowserReasonNeedsWebkitgtk(String command) {
    return 'ثبّت WebKitGTK لاستخدام المتصفح هنا: $command';
  }

  @override
  String get appBrowserReasonNeedsWebview2 =>
      'ثبّت Microsoft Edge WebView2 أو حدّثه لاستخدام المتصفح هنا.';

  @override
  String get appBrowserGetWebview2 => 'الحصول على WebView2';

  @override
  String get appBrowserReasonNoToken =>
      'تم الإقران في تثبيت سابق. فعّله مجددًا لإقران هذا الجهاز.';

  @override
  String get appBrowserAllBots => 'كل بوتاتك';

  @override
  String get appBrowserAllBotsHelp =>
      'يمكن لكل بوت تستطيع الدردشة معه استخدام هذا المتصفح. أوقف هذا الخيار لاختيار بوتات محددة.';

  @override
  String get appBrowserModeHeader => 'عندما يحتاج بوت إلى متصفح';

  @override
  String get appBrowserModeAlways => 'هذا الجهاز دائمًا';

  @override
  String get appBrowserModeAlwaysHelp =>
      'تفتح البوتات كل الصفحات هنا عندما تكون محادثتها مفتوحة لديك. لا يُستخدم كمبيوترها إلا عندما تطلب ذلك.';

  @override
  String get appBrowserOpenTooltip => 'فتح المتصفح';

  @override
  String get appBrowserBotsBrowseHere => 'البوتات تتصفح هنا';

  @override
  String get appBrowserBotsBrowseHereHelp =>
      'تُفتح كل صفحة في محادثاتك في هذا المتصفح وأنت تشاهد';

  @override
  String get appBrowserModeAsk => 'السؤال عندما يفيد ذلك';

  @override
  String get appBrowserModeAskHelp =>
      'عرض خيار عندما يحتاج موقع إلى تسجيل دخولك أو يحظر كمبيوتر البوت.';

  @override
  String get appBrowserModeComputer => 'كمبيوتر البوت دائمًا';

  @override
  String get appBrowserModeComputerHelp =>
      'عدم عرض متصفح هذا الجهاز أبدًا ما لم تطلبه في المحادثة.';

  @override
  String get appBrowserModeDevice => 'تفضيل هذا الجهاز';

  @override
  String get appBrowserModeDeviceHelp =>
      'استخدام متصفح هذا الجهاز لتسجيل الدخول وللمواقع المحظورة دون سؤال.';

  @override
  String get appBrowserNeverAsk => 'كمبيوتر البوت (دون سؤال)';

  @override
  String get appBrowserDeviceMac => 'Mac';

  @override
  String get appBrowserDeviceLinux => 'كمبيوتر Linux';

  @override
  String get appBrowserDeviceWindows => 'كمبيوتر Windows';

  @override
  String get adminAppBrowserMacos => 'Mac (macOS 14+)';

  @override
  String get adminAppBrowserLinux => 'Linux (WebKitGTK 4.1+)';

  @override
  String get adminAppBrowserWindows => 'Windows (WebView2 120+)';

  @override
  String get browserWaiting =>
      'بانتظارك. اترك هذه الدردشة مفتوحة لمتابعة العمل في متصفحك.';

  @override
  String browserWaitingSite(String site) {
    return 'بانتظارك. اترك هذه الدردشة مفتوحة لمتابعة العمل على $site في متصفحك.';
  }

  @override
  String get browserWaitEnded => 'تم إيقاف انتظار متصفحك.';

  @override
  String get browserHandBackWaiting =>
      'دورك في المتصفح. أكمل الخطوة في الصفحة، ثم اضغط على «إعادة التحكم».';

  @override
  String browserHandBackWaitingSite(String site) {
    return 'دورك على $site. أكمل الخطوة في الصفحة، ثم اضغط على «إعادة التحكم».';
  }

  @override
  String get browserHandBackEnded => 'تم إيقاف انتظار إعادة التحكم في المتصفح.';

  @override
  String get browserChoiceCardLabel => 'اختيار المتصفح';

  @override
  String browserChoiceTitle(String bot, String site) {
    return 'أين يفتح $bot الموقع $site؟';
  }

  @override
  String get browserChoiceSubtitleSignIn => 'يحتاج هذا الموقع إلى تسجيل دخولك.';

  @override
  String browserChoiceSubtitleBlocked(String bot) {
    return 'منع هذا الموقع كمبيوتر $bot من الدخول.';
  }

  @override
  String get browserChoiceOnPhone => 'على هذا الهاتف';

  @override
  String get browserChoiceOnMac => 'على جهاز Mac هذا';

  @override
  String get browserChoiceOnLinux => 'على هذا الكمبيوتر';

  @override
  String get browserChoiceOnWindows => 'على هذا الكمبيوتر الشخصي';

  @override
  String get browserChoiceOnDeviceHelp =>
      'تتابع ما يحدث ويمكنك تسجيل الدخول بنفسك. ما يقرؤه البوت يُرسل إلى الذكاء الاصطناعي.';

  @override
  String get browserChoiceInChrome => 'في متصفح Chrome لديك';

  @override
  String get browserChoiceInChromeHelp => 'تسجيل دخولك إلى مواقعك جاهز مسبقًا.';

  @override
  String browserChoiceOnComputer(String bot) {
    return 'على كمبيوتر $bot';
  }

  @override
  String get browserChoiceOnComputerHelp => 'يواصل العمل إذا غادرت.';

  @override
  String browserChoiceRemember(String site) {
    return 'حفظ الاختيار للموقع $site';
  }

  @override
  String browserChoicePickedPhone(String site) {
    return 'تم فتح $site على هذا الهاتف';
  }

  @override
  String browserChoicePickedMac(String site) {
    return 'تم فتح $site على جهاز Mac هذا';
  }

  @override
  String browserChoicePickedLinux(String site) {
    return 'تم فتح $site على هذا الكمبيوتر';
  }

  @override
  String browserChoicePickedWindows(String site) {
    return 'تم فتح $site على هذا الكمبيوتر الشخصي';
  }

  @override
  String browserChoicePickedChrome(String site) {
    return 'تم فتح $site في متصفح Chrome لديك';
  }

  @override
  String browserChoicePickedComputer(String site, String bot) {
    return 'تم فتح $site على كمبيوتر $bot';
  }

  @override
  String browserChoiceExpired(String bot) {
    return 'لم يصل رد في الوقت المحدد، فبقي على كمبيوتر $bot';
  }

  @override
  String get appBrowserConsentTitle =>
      'السماح للبوتات باستخدام المتصفح في Casama؟';

  @override
  String get appBrowserConsentPages =>
      'تُرسل الصفحات التي يقرؤها البوت هنا إلى Casama وإلى نموذج الذكاء الاصطناعي الخاص بالبوت، تمامًا كالصفحات التي يقرؤها على الكمبيوتر الخاص به.';

  @override
  String get appBrowserConsentSignIns =>
      'تبقى بيانات تسجيل دخولك على هذا الجهاز. لا ترى البوتات أبدًا كلمات المرور أو أرقام البطاقات أو الرموز؛ تكتبها أنت بنفسك.';

  @override
  String get appBrowserConsentWatch =>
      'لا يعمل إلا أثناء فتح دردشة البوت هنا. يمكنك المشاهدة أو تولي التحكم أو إيقافه في أي وقت.';

  @override
  String get appBrowserConsentYours =>
      'لا يُرسل أبدًا ما تتصفحه بنفسك إلى أي مكان.';

  @override
  String get appBrowserBots => 'البوتات المسموح لها باستخدامه';

  @override
  String get appBrowserBotsHelp =>
      'لا يمكن استخدام المتصفح على هذا الجهاز إلا للبوتات المفعلة هنا.';

  @override
  String get appBrowserNoBots => 'لا توجد بوتات بعد.';

  @override
  String get appBrowserSites => 'المواقع';

  @override
  String get appBrowserSitesHelp =>
      'المواقع التي اخترت لها «دائمًا» أو «أبدًا». عند إزالة موقع، يُطلب إذنك مجددًا في المرة القادمة.';

  @override
  String get appBrowserNoSites =>
      'لا توجد مواقع بعد. يسأل البوت في أول مرة يفتح فيها موقعًا.';

  @override
  String appBrowserRemoveSite(String site) {
    return 'إزالة $site';
  }

  @override
  String get appBrowserKinds => 'مواقع غير مفعلة افتراضيًا';

  @override
  String get appBrowserKindsHelp =>
      'تبقى هذه الأنواع من المواقع غير مفعلة ما لم تفعلها بنفسك. وحتى بعد تفعيل أحدها، يسأل البوت في كل مرة.';

  @override
  String get appBrowserKindBanking => 'البنوك والمدفوعات';

  @override
  String get appBrowserKindHealth => 'الصحة';

  @override
  String get appBrowserKindPasswords => 'تطبيقات إدارة كلمات المرور';

  @override
  String get appBrowserKindGovernment => 'الهوية الحكومية';

  @override
  String get appBrowserSignIn => 'تسجيل الدخول إلى موقع';

  @override
  String get appBrowserSignInHelp =>
      'افتح موقعًا وسجل الدخول بنفسك، ثم اسمح لبوتاتك باستخدامه. لا يُرسل أي شيء تفعله هناك إلى أي مكان.';

  @override
  String get appBrowserClearData => 'مسح بيانات التصفح';

  @override
  String get appBrowserClearDataHelp =>
      'يسجل خروج هذا المتصفح من كل المواقع ويمسح ما حفظته المواقع.';

  @override
  String get appBrowserClearDataConfirm =>
      'مسح بيانات تسجيل الدخول وبيانات المواقع في هذا المتصفح؟';

  @override
  String get appBrowserClearDataDone => 'تم مسح بيانات التصفح';

  @override
  String get appBrowserUnpair => 'إلغاء إقران هذا الجهاز';

  @override
  String get appBrowserUnpairConfirm =>
      'إلغاء إقران متصفح هذا الجهاز؟ لن تتمكن البوتات من استخدامه حتى تفعله مجددًا.';

  @override
  String appBrowserWorking(String bot) {
    return 'يعمل $bot الآن';
  }

  @override
  String get appBrowserTakeOver => 'تولي التحكم';

  @override
  String get appBrowserHandBack => 'إعادة التحكم';

  @override
  String get appBrowserYourTurn => 'دورك';

  @override
  String appBrowserPaused(String bot) {
    return 'توقف $bot مؤقتًا أثناء استخدامك للصفحة';
  }

  @override
  String get appBrowserAway => 'متوقف مؤقتًا: الدردشة غير مفتوحة';

  @override
  String appBrowserDone(String bot) {
    return 'انتهى $bot';
  }

  @override
  String appBrowserDoneFailed(String bot) {
    return 'توقف $bot قبل الانتهاء';
  }

  @override
  String get appBrowserDoneHint =>
      'الإجابة في دردشتك. تبقى هذه الصفحة مفتوحة إذا أردت التجول فيها.';

  @override
  String get appBrowserBackToChat => 'العودة إلى الدردشة';

  @override
  String get appBrowserStayHere => 'البقاء هنا';

  @override
  String get appBrowserAddress => 'عنوان الموقع';

  @override
  String get appBrowserBack => 'رجوع';

  @override
  String get appBrowserForward => 'للأمام';

  @override
  String get appBrowserReload => 'إعادة التحميل';

  @override
  String get appBrowserAllowSite => 'السماح لبوتاتي باستخدام هذا الموقع';

  @override
  String appBrowserSiteAdded(String site) {
    return 'تمت إضافة $site. يمكن لبوتاتك استخدامه هنا.';
  }

  @override
  String get appBrowserAddressRefused => 'لا يمكن فتح هذا العنوان هنا.';

  @override
  String get appBrowserSecure => 'اتصال آمن';

  @override
  String get appBrowserNotSecure => 'غير آمن';

  @override
  String get appBrowserCardLabel => 'المتصفح المدمج';

  @override
  String appBrowserSiteAskTitle(String bot, String site) {
    return 'يريد $bot فتح $site';
  }

  @override
  String get appBrowserSiteAskHelp =>
      'في Casama على هذا الجهاز، باستخدام بيانات تسجيل دخولك. يسمح له خيار «دائمًا» بفتح هذا الموقع من الآن فصاعدًا.';

  @override
  String get appBrowserSiteAskHelpMac =>
      'على جهاز Mac هذا، باستخدام بيانات تسجيل دخولك. يسمح له خيار «دائمًا» بفتح هذا الموقع من الآن فصاعدًا.';

  @override
  String get appBrowserSiteAskHelpLinux =>
      'على هذا الكمبيوتر، باستخدام بيانات تسجيل دخولك. يسمح له خيار «دائمًا» بفتح هذا الموقع من الآن فصاعدًا.';

  @override
  String get appBrowserSiteAskHelpWindows =>
      'على هذا الكمبيوتر الشخصي، باستخدام بيانات تسجيل دخولك. يسمح له خيار «دائمًا» بفتح هذا الموقع من الآن فصاعدًا.';

  @override
  String appBrowserSiteKindAsks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'banking': 'تتطلب مواقع البنوك والمدفوعات إذنًا في كل مرة.',
      'health': 'تتطلب مواقع الصحة إذنًا في كل مرة.',
      'passwords': 'تتطلب مواقع تطبيقات إدارة كلمات المرور إذنًا في كل مرة.',
      'government': 'تتطلب مواقع الهوية الحكومية إذنًا في كل مرة.',
      'other': 'تتطلب هذه المواقع إذنًا في كل مرة.',
    });
    return '$_temp0';
  }

  @override
  String get appBrowserOnce => 'مرة واحدة';

  @override
  String get appBrowserAlways => 'دائمًا';

  @override
  String get appBrowserNever => 'أبدًا';

  @override
  String appBrowserStepAskTitle(String bot) {
    return 'السماح للبوت $bot بتنفيذ هذا؟';
  }

  @override
  String get appBrowserStepAskHelp =>
      'في Casama على هذا الجهاز، باستخدام بيانات تسجيل دخولك.';

  @override
  String get appBrowserStepAskHelpMac =>
      'على جهاز Mac هذا، باستخدام بيانات تسجيل دخولك.';

  @override
  String get appBrowserStepAskHelpLinux =>
      'على هذا الكمبيوتر، باستخدام بيانات تسجيل دخولك.';

  @override
  String get appBrowserStepAskHelpWindows =>
      'على هذا الكمبيوتر الشخصي، باستخدام بيانات تسجيل دخولك.';

  @override
  String appBrowserStepClick(String name) {
    return 'الضغط على «$name»';
  }

  @override
  String appBrowserStepType(String name) {
    return 'الكتابة في «$name»';
  }

  @override
  String appBrowserStepPress(String name) {
    return 'الضغط على مفتاح في «$name»';
  }

  @override
  String appBrowserStepUpload(String name) {
    return 'رفع ملف إلى «$name»';
  }

  @override
  String appBrowserStepOn(String step, String name) {
    return '$step: «$name»';
  }

  @override
  String get appBrowserDontAllow => 'عدم السماح';

  @override
  String get appBrowserDeviceIos => 'iPhone';

  @override
  String get appBrowserDeviceAndroid => 'هاتف Android';

  @override
  String get toolOnThisPhone => 'على هذا الجهاز';

  @override
  String get appBrowserWorkspaceSwitch =>
      'البوتات في المتصفح المدمج لدى الأعضاء';

  @override
  String get appBrowserWorkspaceSwitchHelp =>
      'يمكن للأعضاء السماح للبوتات باستخدام متصفح داخل Casama على هواتفهم أو أجهزة الكمبيوتر الخاصة بهم، أثناء مشاهدتهم لها.';

  @override
  String appBrowserAwaySummary(String bot, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps خطوة',
      many: '$steps خطوة',
      few: '$steps خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا توجد خطوات',
    );
    return 'واصل $bot العمل أثناء غيابك · $_temp0';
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
    return 'يحتاج $bot إليك';
  }

  @override
  String get appBrowserNeedsYouBody => 'افتح Casama للمتابعة.';

  @override
  String appBrowserStillUsingTitle(String bot) {
    return 'لا يزال $bot يستخدم متصفحك';
  }

  @override
  String get appBrowserStillUsingBody => 'عد إلى Casama ليكمل المهمة.';

  @override
  String appBrowserFinishedTitle(String bot) {
    return 'انتهى $bot';
  }

  @override
  String appBrowserFinishedOnSiteTitle(String bot, String site) {
    return 'أنهى $bot مهمته على $site';
  }

  @override
  String get appBrowserFinishedBody => 'اضغط للعرض.';

  @override
  String get appBrowserKeepGoing => 'المتابعة عند مغادرتي التطبيق';

  @override
  String get appBrowserKeepGoingHelp =>
      'إنهاء مهام المتصفح في الخلفية مع إشعار هادئ (حتى 10 دقائق، ويتوقف مؤقتًا عند انخفاض البطارية).';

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
  String get vendorRenewalUsd => 'تكلفة التجديد (USD)';

  @override
  String get vendorRenewalMonths => 'عدد الأشهر التي يغطيها التجديد';

  @override
  String get vendorSeeSpend => 'عرض الإنفاق';

  @override
  String get costSpent => 'الإنفاق';

  @override
  String get costCharged => 'المحصل';

  @override
  String get costMargin => 'الهامش';

  @override
  String get costMarginNone => 'لم يتم تحصيل أي مبلغ';

  @override
  String get costNotRecorded => 'غير مسجل';

  @override
  String get costNotRecordedHint => 'يعرض معنى هذا والخدمات المعنية به';

  @override
  String get costNotRecordedHelp =>
      'تبلغ بعض الخدمات عن إجماليها الخاص. عندما يكون إجماليها أعلى مما سجله هذا الخادم، يظهر الفرق هنا. إنه إنفاق حقيقي لم يُربط بعد بأي ميزة أو مفتاح أو مساحة عمل.';

  @override
  String get costNotRecordedWhy => 'ما تبلغ عنه الخدمات زيادة على هذا';

  @override
  String get costNotRecordedNone => 'يطابق ما تبلغ عنه الخدمات';

  @override
  String get costNotRecordedAllMatch =>
      'إجمالي كل خدمة تبلغ عن إجماليها يطابق ما سجله هذا الخادم.';

  @override
  String get costNotRecordedNoList =>
      'قائمة الخدمات غير متاحة حاليًا. أعد المحاولة بعد قليل.';

  @override
  String get costNoVendorFigures => 'لم تبلغ أي خدمة عن إجمالي';

  @override
  String get costNoVendorFiguresHelp =>
      'لم تبلغ أي خدمة عن إجماليها الخاص لهذه الفترة، لذا لا يوجد ما يمكن المقارنة به.';

  @override
  String costNoFigureFrom(String names) {
    return 'لا يوجد إجمالي من: $names';
  }

  @override
  String costServicesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خدمة',
      many: '$count خدمة',
      few: '$count خدمات',
      two: 'خدمتان',
      one: 'خدمة واحدة',
      zero: 'لا توجد خدمات',
    );
    return '$_temp0';
  }

  @override
  String costTheySayWeRecorded(String theirs, String ours) {
    return 'حسب الخدمة $theirs · سجلنا $ours';
  }

  @override
  String costReported(String theirs, String ours, String gap) {
    return 'حسب الخدمة $theirs · سجلنا $ours · غير مسجل $gap';
  }

  @override
  String costReportedMatch(String theirs, String ours) {
    return 'حسب الخدمة $theirs · سجلنا $ours · لا شيء مفقود';
  }

  @override
  String get costNoVendorFigure =>
      'لم تقدم هذه الخدمة إجماليًا خاصًا بها لهذه الفترة.';

  @override
  String get costNoVendorFigureKind => 'لا تبلغ هذه الخدمة عن إجمالي خاص بها.';

  @override
  String costUpdated(String when) {
    return 'تم التحديث $when';
  }

  @override
  String costVsBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'مقارنة مع $days يوم سابق',
      many: 'مقارنة مع $days يومًا سابقًا',
      few: 'مقارنة مع $days أيام سابقة',
      two: 'مقارنة باليومين السابقين',
      one: 'مقارنة باليوم السابق',
      zero: 'مقارنة بالفترة السابقة',
    );
    return '$_temp0';
  }

  @override
  String get costChangeUnknown => 'لا توجد فترة سابقة للمقارنة';

  @override
  String get costChangeNew => 'جديد';

  @override
  String get costChangeNewSpoken => 'جديد في هذه الفترة';

  @override
  String get costChangeFlat => 'دون تغيير';

  @override
  String costChangeUp(String amount) {
    return 'زيادة $amount';
  }

  @override
  String costChangeDown(String amount) {
    return 'انخفاض $amount';
  }

  @override
  String costPoints(String count) {
    return '$count نقطة';
  }

  @override
  String get costOther => 'أخرى';

  @override
  String get costNotLabelled => 'بلا تصنيف';

  @override
  String get costNotLabelledHelp =>
      'سُجلت هذه التكاليف دون تصنيف لهذا التجميع، لذا لا يمكن تقسيمها أكثر. لكنها تظل جزءًا من الإجمالي.';

  @override
  String get costGroupService => 'الخدمة';

  @override
  String get costGroupKey => 'المفتاح';

  @override
  String get costGroupApp => 'التطبيقات وMCP';

  @override
  String get costGroupFeature => 'الميزة';

  @override
  String get costGroupModel => 'النموذج';

  @override
  String get costGroupWorkspace => 'مساحة العمل';

  @override
  String get costGroupBy => 'التجميع حسب';

  @override
  String get costFilters => 'عوامل التصفية';

  @override
  String get costNoFilters =>
      'لا يوجد. افتح صفًا واختر «عرض في الجدول» لتضييق العرض.';

  @override
  String costFilterChip(String group, String value) {
    return '$group: $value';
  }

  @override
  String costRemoveFilter(String name) {
    return 'إزالة عامل التصفية $name';
  }

  @override
  String get costIncludeFixed => 'تضمين الفواتير الثابتة';

  @override
  String get costIncludeFixedHelp =>
      'يضيف الاشتراكات والتجديدات إلى «الإنفاق»، موزعة بالتساوي على الأيام التي تغطيها.';

  @override
  String get costOptions => 'الفترة وعوامل التصفية';

  @override
  String get costPeriod => 'الفترة';

  @override
  String costPeriodDays(int days) {
    return '$days يومًا';
  }

  @override
  String get costPeriodCustom => 'مخصص';

  @override
  String costLastDays(int days) {
    return 'آخر $days يومًا';
  }

  @override
  String get costChangeDates => 'تغيير التواريخ';

  @override
  String get costDone => 'تم';

  @override
  String get costDaysUtc => 'الأيام بتوقيت UTC.';

  @override
  String get costDailySpend => 'الإنفاق اليومي';

  @override
  String costStackedBy(String group) {
    return 'مكدس حسب $group: الأكبر أولًا، ثم «أخرى».';
  }

  @override
  String costChartSemantics(
    int days,
    String total,
    String peakDay,
    String peakAmount,
  ) {
    return 'مخطط الإنفاق اليومي، عدد الأيام: $days، الإجمالي: $total. كان أعلى يوم $peakDay بمبلغ $peakAmount.';
  }

  @override
  String costChartSemanticsEmpty(int days) {
    return 'مخطط الإنفاق اليومي، عدد الأيام: $days، لا يوجد إنفاق.';
  }

  @override
  String get costSourceMetered => 'مقيس';

  @override
  String get costSourceCounted => 'محسوب';

  @override
  String get costSourceFixed => 'ثابت';

  @override
  String get costSourceEstimated => 'تقديري';

  @override
  String get costSourceMeteredHelp => 'تكلفة حقيقية مسجلة لكل استدعاء.';

  @override
  String get costSourceCountedHelp =>
      'عدد يحسبه هذا الخادم بنفسه مضروبًا في سعر الوحدة.';

  @override
  String get costSourceFixedHelp =>
      'فاتورة موزعة بالتساوي على الأيام التي تغطيها.';

  @override
  String get costSourceEstimatedHelp =>
      'محسوبة من طول النص. التكلفة الحقيقية لا تقل عن هذا.';

  @override
  String get costEstimated => 'تقديري';

  @override
  String get costColShare => 'النسبة';

  @override
  String get costColChange => 'التغير';

  @override
  String get costColCalls => 'الاستدعاءات';

  @override
  String get costColSource => 'المصدر';

  @override
  String get costColFailed => 'الفاشلة';

  @override
  String get costColFees => 'رسوم المزود';

  @override
  String get costColTokens => 'تكلفة الرموز المميزة';

  @override
  String get costTokenCost => 'تكلفة الرموز المميزة';

  @override
  String get costFailureRate => 'معدل الفشل';

  @override
  String costSortBy(String column) {
    return 'الترتيب حسب $column';
  }

  @override
  String costSortedAscending(String column) {
    return '$column، مرتب تصاعديًا';
  }

  @override
  String costSortedDescending(String column) {
    return '$column، مرتب تنازليًا';
  }

  @override
  String get costOpenRowHint => 'يفتح التفاصيل';

  @override
  String costSpokenSpent(String amount) {
    return 'الإنفاق $amount';
  }

  @override
  String costSpokenFees(String amount) {
    return 'رسوم المزود $amount';
  }

  @override
  String costSpokenShare(String share) {
    return '$share من الإجمالي';
  }

  @override
  String costSpokenCalls(String count) {
    return 'عدد الاستدعاءات $count';
  }

  @override
  String costSpokenFailed(String rate) {
    return 'نسبة الفشل $rate';
  }

  @override
  String costSpokenTokens(String amount) {
    return 'تكلفة الرموز المميزة التقديرية $amount';
  }

  @override
  String costSpokenCharged(String amount) {
    return 'المحصل $amount';
  }

  @override
  String costCallsCount(String count) {
    return 'الاستدعاءات: $count';
  }

  @override
  String costFailedShare(String rate) {
    return 'فشل $rate';
  }

  @override
  String costTokensEstimated(String amount) {
    return 'الرموز المميزة: $amount، تقديريًا';
  }

  @override
  String get costOpenBilling => 'فتح صفحة الفوترة';

  @override
  String get costByDay => 'حسب اليوم';

  @override
  String get costSplitBy => 'التقسيم حسب';

  @override
  String get costShowInTable => 'عرض في الجدول';

  @override
  String costShowInTableHelp(String name, String group) {
    return 'يحصر الجدول في $name ويجمعه حسب $group.';
  }

  @override
  String get costNothingRecorded => 'لم يُسجل شيء هنا في هذه الفترة.';

  @override
  String costLastUsed(String when) {
    return 'آخر استخدام $when';
  }

  @override
  String costMoreRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count عنصر آخر. اعرضها في الجدول.',
      many: 'و$count عنصرًا آخر. اعرضها في الجدول.',
      few: 'و$count عناصر أخرى. اعرضها في الجدول.',
      two: 'وعنصران آخران. اعرضهما في الجدول.',
      one: 'وعنصر آخر. اعرضه في الجدول.',
      zero: 'لا يوجد المزيد.',
    );
    return '$_temp0';
  }

  @override
  String get costKeyPurpose => 'الغرض';

  @override
  String get costKeyService => 'الخدمة';

  @override
  String get costKeySetting => 'الإعداد';

  @override
  String get costKeySetIn => 'مكان الضبط';

  @override
  String get costKeyVault => 'عنصر الخزنة';

  @override
  String get costKeyStatus => 'الحالة';

  @override
  String get costKeyConfigured => 'مضبوط';

  @override
  String get costKeyNotConfigured => 'غير مضبوط';

  @override
  String get costKeyLastUsed => 'آخر استخدام';

  @override
  String get costKeyNotUsed => 'ليس في هذه الفترة';

  @override
  String get costKeyCap => 'حد الإنفاق';

  @override
  String costKeyCapLeft(String left, String cap) {
    return 'المتبقي $left من $cap';
  }

  @override
  String costKeyCapUsed(String share) {
    return 'تم استخدام $share من الحد';
  }

  @override
  String get costKeyNoCap => 'لا يوجد';

  @override
  String costEmptyDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'لم يُنفق شيء خلال $days يوم',
      many: 'لم يُنفق شيء خلال $days يومًا',
      few: 'لم يُنفق شيء خلال $days أيام',
      two: 'لم يُنفق شيء في هذين اليومين',
      one: 'لم يُنفق شيء في هذا اليوم',
      zero: 'لم يُنفق شيء',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyRange => 'لم يُنفق شيء في هذه الأيام';

  @override
  String get costEmptyFiltered => 'لم يُنفق شيء يطابق عوامل التصفية هذه';

  @override
  String get costEmptyGroup => 'لا يوجد ما يُعرض لهذا التجميع';

  @override
  String get costAppsNote =>
      'التطبيقات وخوادم MCP: «الإنفاق» هو ما فوترته الجهة المزودة. و«تكلفة الرموز المميزة» تقدير لتكلفة نتائجها بالرموز المميزة للنموذج، وهي محسوبة بالفعل ضمن إنفاق النماذج.';

  @override
  String costFixedLeftOut(String amount) {
    return 'استُبعدت فواتير ثابتة بقيمة $amount لهذه الفترة. اختر «تضمين الفواتير الثابتة» لإضافتها.';
  }

  @override
  String costOwnKeys(String amount) {
    return 'دفعت مساحات العمل $amount باستخدام مفاتيحها الخاصة. هذا المبلغ ليس من أموال هذا الخادم، لذا لم يُحتسب.';
  }

  @override
  String get costOlderServerTitle => 'يحتاج هذا الخادم إلى تحديث';

  @override
  String get costOlderServer =>
      'تتوفر التكاليف حسب الخدمة والمفتاح والتطبيق في إصدار أحدث من الخادم. بعد تحديث الخادم، تحقق مجددًا.';

  @override
  String get costCheckAgain => 'التحقق مجددًا';

  @override
  String get costSpendCardTitle => 'الإنفاق، آخر 30 يومًا';

  @override
  String get costSpendCardOpen => 'التكاليف';

  @override
  String get costSpendCardHint => 'يفتح علامة تبويب «التكاليف»';

  @override
  String costSpendCardSemantics(String spent, String charged, String margin) {
    return 'الإنفاق في آخر 30 يومًا: الإنفاق $spent، المحصل $charged، الهامش $margin';
  }

  @override
  String get costSort => 'الترتيب حسب';

  @override
  String get costSortName => 'الاسم';

  @override
  String get costByWorkspace => 'حسب مساحة العمل';

  @override
  String get costTopTools => 'أبرز الأدوات';

  @override
  String get costToolList => 'قائمة الأدوات المرسلة إلى النموذج';

  @override
  String costMoreTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count أداة أخرى.',
      many: 'و$count أداة أخرى.',
      few: 'و$count أدوات أخرى.',
      two: 'وأداتان أخريان.',
      one: 'وأداة أخرى.',
      zero: 'لا توجد أدوات أخرى.',
    );
    return '$_temp0';
  }

  @override
  String get telegramUseCasama => 'استخدام بوت Casama على Telegram';

  @override
  String telegramUseCasamaHelp(String bot) {
    return 'تحدث مع $bot على Telegram. بضغطة واحدة، دون أي إعداد.';
  }

  @override
  String get telegramOtherWorkspace =>
      'حسابك على Telegram مرتبط في مساحة عمل أخرى. ربطه هنا ينقله إلى هذه المساحة.';

  @override
  String telegramLinkedTitle(String name) {
    return 'Telegram: $name';
  }

  @override
  String telegramGoesTo(String bot) {
    return 'تصل رسائلك هناك إلى $bot.';
  }

  @override
  String telegramGoesElsewhere(String other, String bot) {
    return 'تصل رسائلك هناك إلى $other. اضغط لإرسالها إلى $bot.';
  }

  @override
  String telegramNowGoesTo(String bot) {
    return 'تصل رسائل Telegram الآن إلى $bot.';
  }

  @override
  String get telegramFinish => 'الإكمال في Telegram';

  @override
  String get telegramFinishHelp =>
      'اضغط على «ابدأ» في Telegram. افعل ذلك على حسابك الخاص في Telegram فقط. تتغير هذه الشاشة بعد اكتمال الربط.';

  @override
  String get telegramOpenAgain => 'فتح Telegram مجددًا';

  @override
  String get telegramConnected => 'تم ربط Telegram';

  @override
  String telegramConnectedHelp(String name) {
    return 'مرتبط باسم $name. راسل البوت على Telegram في أي وقت، وتظهر الدردشة هنا أيضًا في «عام».';
  }

  @override
  String get telegramConnectedHelpPlain =>
      'راسل البوت على Telegram في أي وقت، وتظهر الدردشة هنا أيضًا في «عام».';

  @override
  String get telegramConnect => 'ربط Telegram';

  @override
  String get telegramDisconnect => 'إلغاء ربط Telegram';

  @override
  String get telegramDisconnectConfirm => 'إلغاء ربط Telegram؟';

  @override
  String get telegramDisconnectHelp =>
      'ستتوقف بوتاتك عن الرد على Telegram. يبقى سجل الدردشة هنا.';

  @override
  String get telegramPickBot => 'تصل رسائل Telegram إلى';

  @override
  String get telegramNeedsBot => 'أنشئ بوتًا أولًا، ثم اربط Telegram.';

  @override
  String get telegramNotOffered =>
      'لا يملك هذا الخادم بوت Telegram خاصًا به. يمكنك ربط بوتك الخاص من «تطبيقات الدردشة» في أي بوت.';

  @override
  String get chatAppsSettingsHelp =>
      'تحدث مع بوتاتك من تطبيقات الدردشة التي تستخدمها بالفعل. تصل الرسائل إلى دردشة «عام»، فيمكنك المتابعة من هنا.';

  @override
  String get chatAppsPerBot =>
      'يُضبط البريد الإلكتروني وبوتاتك الخاصة لكل بوت على حدة: افتح بوتًا، ثم «تطبيقات الدردشة».';

  @override
  String get chatAppsRowHelp => 'Telegram وDiscord وSlack والمزيد';

  @override
  String get chatAppsSlackHelp =>
      'يُضاف Slack لكل مساحة عمل في Slack، ولبوت واحد. اختر البوت، ثم «Add to Slack».';

  @override
  String get chatAppsSlackPickBot => 'إضافة Slack إلى';

  @override
  String get slackAnyoneInWorkspace => 'أي شخص في مساحة عمل Slack هذه';

  @override
  String get slackAnyoneInWorkspaceHelp =>
      'يمكن لكل من في مساحة العمل التحدث مع البوت، لا الأشخاص المدرجين فقط. لكن الموافقات لا تزال تتطلب شخصًا من القائمة.';

  @override
  String get discordUseCasama => 'استخدام بوت Casama على Discord';

  @override
  String discordUseCasamaHelp(String bot) {
    return 'تحدث مع $bot على Discord. سجل الدخول باستخدام Discord مرة واحدة، ثم راسل البوت أو استخدم /ask في أي مكان.';
  }

  @override
  String get discordOtherWorkspace =>
      'حسابك على Discord مرتبط في مساحة عمل أخرى. ربطه هنا ينقله إلى هذه المساحة.';

  @override
  String discordLinkedTitle(String name) {
    return 'Discord: $name';
  }

  @override
  String discordNowGoesTo(String bot) {
    return 'تصل رسائل Discord الآن إلى $bot.';
  }

  @override
  String get discordFinish => 'الإكمال في Discord';

  @override
  String get discordFinishHelp =>
      'سجل الدخول باستخدام Discord في متصفحك وامنح Casama الإذن. افعل ذلك بحسابك الخاص على Discord فقط. تتغير هذه الشاشة بعد اكتمال الربط.';

  @override
  String get discordOpenAgain => 'فتح تسجيل الدخول إلى Discord مجددًا';

  @override
  String get discordConnected => 'تم ربط Discord';

  @override
  String discordConnectedHelp(String name) {
    return 'مرتبط باسم $name. راسل بوت Casama على Discord أو استخدم /ask في أي مكان، وتظهر الدردشة هنا أيضًا في «عام».';
  }

  @override
  String get discordConnectedHelpPlain =>
      'راسل بوت Casama على Discord أو استخدم /ask في أي مكان، وتظهر الدردشة هنا أيضًا في «عام».';

  @override
  String get discordConnect => 'ربط Discord';

  @override
  String get discordDisconnect => 'إلغاء ربط Discord';

  @override
  String get discordDisconnectConfirm => 'إلغاء ربط Discord؟';

  @override
  String get discordDisconnectHelp =>
      'ستتوقف بوتاتك عن الرد على Discord. يبقى سجل الدردشة هنا.';

  @override
  String get discordPickBot => 'تصل رسائل Discord إلى';

  @override
  String get discordNeedsBot => 'أنشئ بوتًا أولًا، ثم اربط Discord.';

  @override
  String get discordNotOffered =>
      'لا يملك هذا الخادم تطبيق Discord خاصًا به. يمكنك ربط تطبيق Discord الخاص بك من «تطبيقات الدردشة» في أي بوت.';

  @override
  String get inactiveAccountsNote =>
      'إذا توقفت عن استخدام Casama: بعد 30 يومًا تتوقف إجراءاتك الروتينية وعمليات التتبع مؤقتًا حتى تعود. وبعد 6 أشهر تُحذف الملفات المحفوظة على أجهزة الكمبيوتر الخاصة بك، وبعد 12 شهرًا (أو 24 شهرًا إذا دفعت من قبل) يُحذف حسابك. نرسل إليك بريدًا إلكترونيًا قبل حذف أي شيء. لا تتأثر الحسابات المشتركة في خطة مدفوعة أبدًا.';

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
  String get inactivityModeOff => 'متوقف';

  @override
  String get inactivityModeReport => 'تقرير';

  @override
  String get inactivityModeOn => 'مفعل';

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
    return 'نشط $when';
  }

  @override
  String get inactivityStateResting => 'خامل';

  @override
  String get inactivityStateFilesSoon => 'حذف الملفات قريبًا';

  @override
  String get inactivityStateRemovalSoon => 'الحذف قريبًا';

  @override
  String get inactivityStateRemoving => 'قيد الحذف';

  @override
  String get inactivityKept => 'محفوظ';

  @override
  String get keepAccount => 'الإبقاء على هذا الحساب';

  @override
  String get keepAccountHelp =>
      'لا يصبح خاملًا ولا يُحذف أبدًا بسبب عدم الاستخدام';

  @override
  String get computerFilesRemoved => 'تم حذف الملفات المحفوظة';

  @override
  String computerFilesRemovedHelp(String date) {
    return 'لم يُستخدم هذا الكمبيوتر لمدة 6 أشهر، لذا حُذفت ملفاته المحفوظة في $date. سيبدأ من جديد.';
  }

  @override
  String get downloadSavedFiles => 'تنزيل الملفات المحفوظة';

  @override
  String get downloadSavedFilesHelp =>
      'ملف .tar.gz لمجلد المنزل الخاص به، دون تشغيله';

  @override
  String get liveActivity => 'النشاط المباشر';

  @override
  String get liveRowHelp => 'قائمة الانتظار والتسجيلات والتنزيلات لحظة حدوثها';

  @override
  String get liveRefresh => 'تحديث';

  @override
  String get liveTabActivity => 'النشاط';

  @override
  String get liveTabAlerts => 'التنبيهات';

  @override
  String get liveGroupAll => 'الكل';

  @override
  String get liveGroupWaitlist => 'قائمة الانتظار';

  @override
  String get liveGroupAccounts => 'الحسابات';

  @override
  String get liveGroupMoney => 'المال';

  @override
  String get liveGroupWebsite => 'الموقع';

  @override
  String get liveGroupGrowth => 'النمو';

  @override
  String get liveGroupSupport => 'الدعم';

  @override
  String get liveKindWaitlistJoined => 'انضمام إلى قائمة الانتظار';

  @override
  String get liveKindWaitlistAdmitted => 'قبول من قائمة الانتظار';

  @override
  String get liveKindSignup => 'حساب جديد';

  @override
  String get liveKindSignupRefused => 'رفض تسجيل';

  @override
  String get liveKindFirstChat => 'أول دردشة';

  @override
  String get liveKindMilestone =>
      'إنجازات أولى أخرى (بوت، كمبيوتر، مكالمة، روتين)';

  @override
  String get liveKindSubscription => 'اشتراك جديد';

  @override
  String get liveKindSubscriptionEnded => 'انتهاء اشتراك';

  @override
  String get liveKindPurchase => 'شراء رصيد';

  @override
  String get liveKindSupportTicket => 'تذكرة دعم';

  @override
  String get liveKindFeedback => 'ملاحظات';

  @override
  String get liveKindAccountDeleted => 'حذف حساب';

  @override
  String get liveKindDownloadClick => 'نقرة تنزيل';

  @override
  String get liveKindQrOpen => 'فتح رمز QR للتنزيل';

  @override
  String get liveKindStartClick => 'نقرة على «ابدأ مجانًا»';

  @override
  String get liveKindInviteOpen => 'فتح رابط دعوة';

  @override
  String get liveNow => 'الآن';

  @override
  String liveMinutesAgo(int minutes) {
    return '$minutes د';
  }

  @override
  String liveHoursAgo(int hours) {
    return '$hours س';
  }

  @override
  String get liveTestSent => 'تم إرسال تنبيه تجريبي إلى أجهزتك';

  @override
  String get liveTodayWaitlist => 'الانضمام اليوم';

  @override
  String get liveTodaySignups => 'حسابات اليوم';

  @override
  String get liveTodayDownloads => 'تنزيلات اليوم';

  @override
  String get liveTodayMoney => 'المال اليوم';

  @override
  String get liveRetry => 'إعادة المحاولة';

  @override
  String get liveEmpty => 'لا شيء بعد. يظهر النشاط الجديد هنا خلال ثوان.';

  @override
  String get liveOlder => 'عرض الأقدم';

  @override
  String get liveAlertsHelp =>
      'اختر ما يصل كإشعار إلى هواتفك وأجهزة Mac والمتصفحات. عند حدوث الكثير دفعة واحدة، يصلك ملخص واحد بدلًا من إشعار لكل حدث.';

  @override
  String get livePauseAll => 'إيقاف كل التنبيهات مؤقتًا';

  @override
  String get livePauseAllHelp => 'يظل النشاط ظاهرًا هنا';

  @override
  String get liveSendTest => 'إرسال تنبيه تجريبي';

  @override
  String get liveSendTestHelp => 'التحقق من وصول التنبيهات إلى هذا الجهاز';

  @override
  String get liveAlertsFooter =>
      'تنتظر التنبيهات خلال ساعات الهدوء («الإعدادات ← الإشعارات») ثم تصل في ملخص واحد. في المتصفح، اسمح بالإشعارات لهذا الموقع لتصلك هناك.';

  @override
  String get liveStatusOn => 'مباشر: يتحدث كل بضع ثوان';

  @override
  String get liveStatusPaused => 'مباشر. التنبيهات متوقفة مؤقتًا';

  @override
  String get liveGroupApp => 'التطبيق';

  @override
  String get liveKindAppFirstOpen => 'فتح التطبيق لأول مرة';

  @override
  String get liveKindAppReinstall => 'إعادة تثبيت التطبيق';

  @override
  String get liveKindSigninStarted => 'بدء تسجيل الدخول';

  @override
  String get liveKindTrialStarted => 'بدء فترة تجريبية';

  @override
  String get liveKindRenewal => 'تجديد اشتراك';

  @override
  String get liveKindRefund => 'استرداد مبلغ';

  @override
  String get liveKindDisputeOpened => 'فتح نزاع';

  @override
  String get liveKindPlanCancelFailed => 'تعذر إلغاء الخطة';

  @override
  String get liveKindStoreReview => 'مراجعة في المتجر';

  @override
  String get liveKindStoreCrashes => 'تقارير الأعطال في المتجر';

  @override
  String get liveKindDay2Return => 'عودة في اليوم الثاني';

  @override
  String get liveKindWeek1Return => 'عودة في الأسبوع الأول';

  @override
  String get liveKindDeviceGone => 'حذف التطبيق على الأرجح';

  @override
  String get liveKindPartnerInterest => 'صانع محتوى مهتم ببرنامج الشركاء';

  @override
  String get liveKindCreatorOpen => 'فتح رابط صانع محتوى';

  @override
  String get liveKindPartnerClaimed => 'استخدام رمز صانع محتوى';

  @override
  String get liveKindGiftOpen => 'فتح رابط هدية';

  @override
  String get liveKindCompRedeemed => 'استرداد خطة هدية';

  @override
  String get liveKindReferralRewarded => 'مكافأة دعوة';

  @override
  String get liveKindNewsletterConfirmed => 'اشتراك في النشرة الإخبارية';

  @override
  String get liveKindTestimonialSubmitted => 'شهادة بانتظار المراجعة';

  @override
  String get liveKindMultiAccountCluster => 'عدة حسابات على جهاز واحد';

  @override
  String get liveKindAbuseAutoAction => 'تعليق الحسابات الإضافية';

  @override
  String get liveDailyDigest => 'الملخص الصباحي';

  @override
  String get liveDailyDigestHelp =>
      'مسار التحويل والتنزيلات ليوم أمس، الساعة 9 بتوقيتك';

  @override
  String get liveFunnelClicks => 'النقرات';

  @override
  String get liveFunnelOpens => 'أول فتح';

  @override
  String get liveFunnelSignups => 'الحسابات';

  @override
  String get liveFunnelChats => 'أولى الدردشات';

  @override
  String get liveFunnelPaying => 'مدفوع';

  @override
  String liveFunnelRate(String label, int percent) {
    return '$label · $percent%';
  }

  @override
  String get liveByPerson => 'حسب الشخص';

  @override
  String get liveSearch => 'البحث بالبريد الإلكتروني أو البلد أو المصدر';

  @override
  String get liveNoMatches => 'لا شيء يطابق هذا البحث';

  @override
  String liveSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      many: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا توجد خطوات',
    );
    return '$_temp0';
  }

  @override
  String get liveLikely => 'مرجح';

  @override
  String get liveStepClick => 'نقر على التنزيل';

  @override
  String get liveStepOpen => 'فتح التطبيق';

  @override
  String get liveStepSignup => 'أنشأ حسابًا';

  @override
  String get liveStepChat => 'أول دردشة';

  @override
  String get liveStepPaying => 'مشترك مدفوع';

  @override
  String get liveJourneyTitle => 'ما حدث';

  @override
  String get liveJourneyVisitor => 'زائر';

  @override
  String get liveJourneyWho => 'من';

  @override
  String get liveJourneyFrom => 'من أين';

  @override
  String get liveJourneyDevice => 'الجهاز';

  @override
  String get liveJourneyTimeline => 'المخطط الزمني';

  @override
  String get liveJourneyNow => 'الآن';

  @override
  String get liveJourneySource => 'المصدر';

  @override
  String get liveJourneyCampaign => 'الحملة';

  @override
  String get liveJourneyLanding => 'الصفحة الأولى';

  @override
  String get liveJourneyClickedFrom => 'النقر على';

  @override
  String get liveJourneyPlatform => 'المنصة';

  @override
  String get liveJourneyStore => 'من';

  @override
  String get liveJourneyVersion => 'الإصدار';

  @override
  String get liveJourneyCountry => 'البلد';

  @override
  String get liveJourneyLikelyHelp =>
      'تمت المطابقة مع نقرة على الموقع حسب الجهاز والبلد والوقت، لا عبر رابط. اعتبرها تخمينًا جيدًا.';

  @override
  String get liveJourneyPlan => 'الخطة';

  @override
  String get liveJourneyMessages => 'الرسائل المرسلة';

  @override
  String get liveJourneyBots => 'البوتات';

  @override
  String get liveJourneyDevices => 'مسجل الدخول على';

  @override
  String get liveJourneyLastActive => 'آخر نشاط';

  @override
  String get liveJourneyJoined => 'إنشاء الحساب';

  @override
  String liveJourneyAfter(String gap) {
    return 'بعد $gap';
  }

  @override
  String get liveJourneyNone => 'لا يُعرف المزيد عن هذا بعد.';

  @override
  String get liveJourneyCopyEmail => 'نسخ البريد الإلكتروني';

  @override
  String get liveJourneyCopied => 'تم نسخ البريد الإلكتروني';

  @override
  String get liveJourneyOpenAdmin => 'الفتح في لوحة الإدارة';

  @override
  String get liveJourneyFullProfile => 'الملف الكامل والاستخدام';

  @override
  String get liveJourneyGone =>
      'مضى على هذا أكثر من 30 يومًا، لذا حُذفت تفاصيله.';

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
  String get planChangeTitle => 'تأكيد تغيير الخطة';

  @override
  String planChangeSwitchTo(String plan) {
    return 'التبديل إلى $plan';
  }

  @override
  String get planChangeChargedNow => 'المبلغ المحصل الآن';

  @override
  String planChangeTaxIncluded(String tax) {
    return 'يشمل ضريبة بقيمة $tax';
  }

  @override
  String get planChangeCredit => 'خصم مقابل المدة غير المستخدمة';

  @override
  String planChangeThen(String amount, String period) {
    return 'ثم $amount / $period (قبل الضريبة)';
  }

  @override
  String planChangeNextBilling(String date) {
    return 'الفوترة التالية في $date';
  }

  @override
  String get planChangeConfirmAndPay => 'تأكيد الدفع';

  @override
  String get planChangeHaveCode => 'هل لديك رمز؟';

  @override
  String get planChangeCodeLabel => 'رمز الخصم';

  @override
  String get planChangeCodeHint => 'إدخال الرمز';

  @override
  String get planChangeApply => 'تطبيق';

  @override
  String get planChangeRemove => 'إزالة';

  @override
  String get planChangeDiscountApplied => 'تم تطبيق الخصم';

  @override
  String planChangePercentEveryRenewal(String percent) {
    return 'خصم $percent%، على كل تجديد';
  }

  @override
  String planChangePercentForRenewals(String percent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خصم $percent%، لمدة $count تجديد',
      many: 'خصم $percent%، لمدة $count تجديدًا',
      few: 'خصم $percent%، لمدة $count تجديدات',
      two: 'خصم $percent%، لتجديدين',
      one: 'خصم $percent%، لتجديد واحد',
      zero: 'خصم $percent%، دون تجديدات',
    );
    return '$_temp0';
  }

  @override
  String planChangeAmountEveryRenewal(String amount) {
    return 'خصم $amount، على كل تجديد';
  }

  @override
  String planChangeAmountForRenewals(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خصم $amount، لمدة $count تجديد',
      many: 'خصم $amount، لمدة $count تجديدًا',
      few: 'خصم $amount، لمدة $count تجديدات',
      two: 'خصم $amount، لتجديدين',
      one: 'خصم $amount، لتجديد واحد',
      zero: 'خصم $amount، دون تجديدات',
    );
    return '$_temp0';
  }

  @override
  String planChangePercentUntilPlanChange(String percent) {
    return 'خصم $percent% على كل تجديد، وينتهي إذا غيرت خطتك مجددًا';
  }

  @override
  String planChangeAmountUntilPlanChange(String amount) {
    return 'خصم $amount على كل تجديد، وينتهي إذا غيرت خطتك مجددًا';
  }

  @override
  String get planChangeInvalidCode => 'لا يمكن استخدام هذا الرمز مع هذه الخطة.';

  @override
  String get planChangeCodeCostsMore =>
      'سيحل هذا الرمز محل خصمك الحالي وستكون التكلفة أعلى.';

  @override
  String get planChangeCodeEndsLasting => 'سينهي هذا الرمز خصمك الدائم الحالي.';

  @override
  String get planChangeCodeNotBetter => 'لديك بالفعل خصم مماثل أو أفضل.';

  @override
  String planChangeReplacesPercent(String percent) {
    return 'يحل محل خصمك الحالي البالغ $percent%';
  }

  @override
  String get planChangeReplacesDiscount => 'يحل محل خصمك الحالي';

  @override
  String get planChangePriceMoved =>
      'تغير الإجمالي منذ فتح هذه الصفحة. راجع المبلغ المحدث ثم أكد مجددًا.';

  @override
  String get planChangePeriodWeek => 'أسبوع';

  @override
  String get planChangePeriodMonth => 'شهر';

  @override
  String get planChangePeriodYear => 'سنة';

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
  String get partnerSection => 'شركاء Casama';

  @override
  String get partnerProgramTitle =>
      'تصنع مقاطع فيديو أو منشورات أو نشرة إخبارية؟';

  @override
  String get partnerProgramSubtitle =>
      'اربح 30% مما يدفعه الأشخاص الذين ترسلهم، لمدة عام';

  @override
  String get partnerYourCode => 'رمز صانع المحتوى الخاص بك';

  @override
  String get partnerPaused => 'متوقف مؤقتًا';

  @override
  String get partnerPortal => 'الأرباح والدفعات';

  @override
  String partnerShareText(String link, String code) {
    return 'جرب Casama، زملاء بالذكاء الاصطناعي يعملون لأجلك. استخدم رمزي $code عند التسجيل: $link';
  }

  @override
  String partnerSentBy(String name) {
    return 'وصلت إلى Casama عن طريق $name.';
  }

  @override
  String get partnerClaimed =>
      'تمت إضافة رمز صانع المحتوى. مرحبًا بك في Casama!';

  @override
  String partnerClaimedFrom(String name) {
    return 'شكرًا لدعمك $name. مرحبًا بك في Casama!';
  }

  @override
  String get partnerErrNotFound =>
      'رمز صانع المحتوى هذا غير موجود. تحقق منه وأعد المحاولة.';

  @override
  String get partnerErrOwnCode => 'هذا رمزك أنت. شاركه مع جمهورك بدلًا من ذلك.';

  @override
  String get partnerErrWindowClosed =>
      'لا يمكن إدخال رموز صناع المحتوى إلا في الأيام الأولى بعد التسجيل.';

  @override
  String get partnerErrAlreadyPaying =>
      'رموز صناع المحتوى مخصصة للحسابات الجديدة، قبل الدفعة الأولى.';

  @override
  String get partnerErrAlready => 'تم إدخال رمز صانع محتوى من قبل.';

  @override
  String get partnerErrReferred =>
      'انضممت عبر دعوة من صديق، لذا لا يمكن إضافة رمز صانع محتوى.';

  @override
  String get partnerErrOff => 'رموز صناع المحتوى غير متاحة على هذا الخادم.';

  @override
  String get referralHaveCodeAny => 'لديك رمز؟';

  @override
  String get referralCodeHintAny => 'رمز صديق أو صانع محتوى';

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
  String get testimonialStateLive => 'منشور';

  @override
  String get testimonialStateDraft => 'مسودة';

  @override
  String get testimonialStateHidden => 'مخفي';

  @override
  String get testimonialStateWithdrawn => 'مسحوب';

  @override
  String get testimonialPlaceSiteHome => 'الصفحة الرئيسية لموقع casama.ai';

  @override
  String get testimonialPlaceSitePricing => 'صفحة الأسعار في casama.ai';

  @override
  String get testimonialPlaceAppPaywall => 'الخطط في التطبيق';

  @override
  String get testimonialPlaceAppSignin => 'تسجيل الدخول في التطبيق';

  @override
  String get testimonialSourceEmail => 'البريد الإلكتروني';

  @override
  String get testimonialSourceInApp => 'داخل التطبيق';

  @override
  String get testimonialSourceOther => 'أخرى';

  @override
  String testimonialStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نجمة',
      many: '$count نجمة',
      few: '$count نجوم',
      two: 'نجمتان',
      one: 'نجمة واحدة',
      zero: 'بلا نجوم',
    );
    return '$_temp0';
  }

  @override
  String get testimonialsLabel => 'ماذا يقول الناس عن Casama';

  @override
  String get testimonialAskTitle => 'هل يعجبك Casama؟';

  @override
  String get testimonialAskSubtitle => 'أخبرنا بجملة واحدة.';

  @override
  String get testimonialAskHint => 'ما الذي يعجبك فيه؟';

  @override
  String testimonialAskConsent(String name) {
    return 'أوافق على اقتباس هذا على casama.ai وفي التطبيق باسم $name';
  }

  @override
  String get testimonialAskConsentAnonymous =>
      'أوافق على اقتباس هذا على casama.ai وفي التطبيق بصفتي أحد مستخدمي Casama';

  @override
  String get testimonialAskSend => 'إرسال';

  @override
  String get testimonialAskNotNow => 'ليس الآن';

  @override
  String get testimonialAskThanks => 'شكرًا لك! نقرأ كل رأي يصلنا.';

  @override
  String get communityTitle => 'المجتمع';

  @override
  String get communitySentence =>
      'مشروع Casama مفتوح المصدر. إذا كان مفيدًا لك، فإن منحه نجمة على GitHub يساعد الآخرين في العثور عليه.';

  @override
  String get communityStarOnGitHub => 'منح نجمة على GitHub';

  @override
  String get communityDiscord => 'Discord';

  @override
  String get communityDiscordHelp =>
      'تحدث مع الفريق ومع أشخاص آخرين يستخدمون Casama';

  @override
  String get starAskTitle => 'مشروع Casama على GitHub';

  @override
  String get starAskNotNow => 'ليس الآن';

  @override
  String get starAskHeadline => 'مشروع Casama مفتوح المصدر';

  @override
  String get starAskBody =>
      'كل سطر من التطبيقات منشور على GitHub ليقرأه أي شخص. إذا كان Casama مفيدًا لك، فإن منحه نجمة هناك يساعد الآخرين في العثور عليه.';

  @override
  String get starAskRepoLine => 'التطبيقات وحزم SDK وCLI وخادم MCP';

  @override
  String get starAskFootnote =>
      'يفتح GitHub. يتطلب منح النجمة حسابًا مجانيًا على GitHub.';

  @override
  String get cloudSignInTitle => 'تسجيل الدخول بحساب Casama';

  @override
  String get cloudSignInBody =>
      'يأتي الترخيص الشخصي المجاني من حسابك على Casama. لا يُرسل إلى هذا الخادم سوى الترخيص، وتبقى دردشاتك عليه.';

  @override
  String get cloudSignInEmail => 'البريد الإلكتروني';

  @override
  String get cloudSignInSendCode => 'إرسال الرمز';

  @override
  String get cloudSignInCode => 'الرمز من البريد الإلكتروني';

  @override
  String get cloudSignInVerify => 'تسجيل الدخول';

  @override
  String cloudSignInCodeSent(String email) {
    return 'أرسلنا رمزًا إلى $email. أدخله هنا.';
  }

  @override
  String get licenseSetupTitle => 'الحصول على الترخيص الشخصي المجاني';

  @override
  String get licenseSetupBody =>
      'يحتاج هذا الخادم إلى ترخيص قبل أن تعمل البوتات. الاستخدام الشخصي مجاني لشخص واحد: سجل الدخول بحساب Casama وسيتجدد الترخيص تلقائيًا عبر الإنترنت كل 30 يومًا.';

  @override
  String get licensePersonalButton => 'الحصول على الترخيص الشخصي المجاني';

  @override
  String get licensePersonalNote =>
      'شخصي: شخص واحد، للاستخدام الشخصي، على الكمبيوتر أو الخادم الخاص بك.';

  @override
  String get licenseBusinessTitle => 'أو إدخال مفتاح ترخيص الأعمال';

  @override
  String get licenseBusinessHint => 'الصق مفتاح الترخيص';

  @override
  String get licenseBusinessSave => 'استخدام هذا المفتاح';

  @override
  String licenseBusinessPrices(
    String monthlyPrice,
    String yearlyMonthlyPrice,
    String email,
  ) {
    return 'تستخدم Casama في العمل أو مع فريق؟ سعر إصدار الأعمال $monthlyPrice لكل مستخدم نشط شهريًا ($yearlyMonthlyPrice شهريًا عند الدفع السنوي). راسلنا على $email.';
  }

  @override
  String get licenseActivated => 'الترخيص نشط. يمكن لبوتاتك العمل.';

  @override
  String get licenseOtherServer => 'استخدام خادم آخر';

  @override
  String get licenseRenew => 'تجديد';

  @override
  String get licenseRenewTitle => 'تجديد ترخيص هذا الخادم';

  @override
  String licenseGraceBanner(String date) {
    return 'انتهى ترخيص هذا الخادم. تواصل البوتات العمل حتى $date، فجدده قبل ذلك.';
  }

  @override
  String get licenseGraceBannerSoon =>
      'انتهى ترخيص هذا الخادم. جدده قريبًا لتواصل البوتات العمل.';

  @override
  String get licenseExpiredBanner =>
      'انتهت صلاحية ترخيص هذا الخادم، لذا توقفت عمليات تشغيل البوتات الجديدة مؤقتًا. بياناتك آمنة: لا يزال بإمكانك تسجيل الدخول والقراءة والتصدير. جدد الترخيص لتشغيل البوتات مجددًا.';

  @override
  String get licenseErrorRequired =>
      'يحتاج هذا الخادم إلى ترخيص أولًا. احصل على الترخيص الشخصي المجاني أو أدخل مفتاح ترخيص الأعمال.';

  @override
  String licenseErrorSeats(String email) {
    return 'كل المقاعد في ترخيص هذا الخادم مشغولة. لإضافة المزيد من الأشخاص يلزم ترخيص الأعمال: راسلنا على $email.';
  }

  @override
  String get licenseErrorExpired =>
      'انتهت صلاحية ترخيص هذا الخادم، لذا توقفت عمليات تشغيل البوتات الجديدة مؤقتًا. بياناتك آمنة. جدد الترخيص لتشغيل البوتات مجددًا.';

  @override
  String get licenseEditionPersonal => 'شخصي';

  @override
  String get licenseEditionTrial => 'تجريبي';

  @override
  String get licenseEditionBusiness => 'للأعمال';

  @override
  String get licenseFeatureSso => 'SSO';

  @override
  String get licenseFeatureAuditExport => 'تصدير سجل التدقيق';

  @override
  String get licenseFeatureAuditForwarding => 'إعادة توجيه سجل التدقيق';

  @override
  String get licenseFeatureRoles => 'أدوار متقدمة';

  @override
  String get setupLicenseTitle => 'الترخيص الشخصي المجاني';

  @override
  String get setupLicenseBody =>
      'سجل الدخول بحساب Casama للحصول على الترخيص الشخصي المجاني لهذا الخادم: شخص واحد، للاستخدام الشخصي. يمكنك أيضًا القيام بذلك لاحقًا.';

  @override
  String get setupLicenseSignIn => 'تسجيل الدخول باستخدام Casama';

  @override
  String get setupLicenseReady => 'يأتي الترخيص الشخصي المجاني مع خادمك.';

  @override
  String setupLicenseReadyFor(String email) {
    return 'تم تسجيل الدخول باسم $email. يأتي الترخيص الشخصي المجاني مع خادمك.';
  }

  @override
  String get setupLicenseSkipped =>
      'لا يوجد ترخيص بعد. سيطلب خادمك ترخيصًا عند تشغيله.';

  @override
  String setupLicenseFailed(String error) {
    return 'تعذر إنشاء الترخيص الشخصي ($error). سيطلب خادمك ترخيصًا عند تشغيله.';
  }

  @override
  String get setupDockerMissingBodyWindows =>
      'يعمل خادم Casama داخل Docker Desktop، وهو تطبيق مجاني يستخدم WSL 2 لإبقائه منفصلًا عن بقية الكمبيوتر.';

  @override
  String get setupDockerStep1Windows =>
      'شغل برنامج التثبيت الذي يتم تنزيله وأبق خيار «Use WSL 2» مفعلًا.';

  @override
  String localUpdateAvailable(String version) {
    return 'تحديث للخادم جاهز: $version';
  }

  @override
  String get localUpdateButton => 'تحديث';

  @override
  String get localUpdateLater => 'لاحقًا';

  @override
  String localUpdateTitle(String version) {
    return 'تحديث خادمك إلى $version';
  }

  @override
  String get localUpdateBody =>
      'تُنسخ قاعدة البيانات احتياطيًا أولًا. إذا لم يبدأ الإصدار الجديد، يعود خادمك إلى الإصدار الحالي.';

  @override
  String localUpdateDone(String version) {
    return 'تم التحديث إلى $version.';
  }

  @override
  String get localUpdateRolledBack =>
      'لم يبدأ الإصدار الجديد، فعاد خادمك إلى الإصدار السابق. لم يُفقد أي شيء، وحُفظت نسخة احتياطية من قاعدة البيانات.';

  @override
  String localUpdateFailed(String detail) {
    return 'تعذر التحديث: $detail';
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
  String get shCloudScreenTitle => 'نماذج Casama Cloud';

  @override
  String get shCloudPitch =>
      'نماذج Casama، دون مفاتيح لإدارتها. تُدفع عبر خطة Casama Cloud.';

  @override
  String get shCloudTurnOn => 'تفعيل';

  @override
  String shCloudOnPaidBy(String workspace) {
    return 'مفعل · الدفع على $workspace';
  }

  @override
  String shCloudMemberState(String workspace) {
    return 'نماذج Casama Cloud، والدفع على $workspace';
  }

  @override
  String get shCloudMemberOff =>
      'غير مفعل. لا يستطيع تفعيله إلا مشرف هذا الخادم.';

  @override
  String get shCloudManage => 'إدارة';

  @override
  String get shCloudSignInBody =>
      'سجل الدخول بحساب Casama لاختيار من يدفع مقابل نماذج Casama Cloud. تبقى بوتاتك ودردشاتك وذاكرتك على هذا الخادم.';

  @override
  String shCloudSignedInAs(String email) {
    return 'تم تسجيل الدخول إلى Casama Cloud باسم $email';
  }

  @override
  String get shCloudOtherAccount => 'استخدام حساب آخر';

  @override
  String get shCloudContinue => 'متابعة';

  @override
  String get shCloudPayerTitle => 'من يدفع؟';

  @override
  String get shCloudPayerBody =>
      'تُدفع نماذج Casama Cloud عبر مساحة عمل على Casama Cloud تملكها أو تديرها. وتتشارك خطتها والاستخدام المشمول وحدها اليومي مع كل ما تستخدمه أيضًا.';

  @override
  String get shCloudPayerNone =>
      'لا تدير أي مساحة عمل على Casama Cloud بعد. أنشئ واحدة للدفع منها، وستبدأ فارغة.';

  @override
  String get shCloudCreateWorkspace => 'إنشاء مساحة عمل';

  @override
  String shCloudWorkspaceNamed(String name) {
    return 'مساحة عمل $name';
  }

  @override
  String get shCloudNoPlan => 'لا توجد خطة بعد';

  @override
  String shCloudCovered(String plan) {
    return 'تغطي خطة $plan لديك هذا.';
  }

  @override
  String get shCloudPlanTitle => 'اختيار خطة';

  @override
  String get shCloudPlanBody =>
      'تأتي نماذج Casama Cloud مع أي خطة على Casama Cloud: الاستخدام المشمول نفسه والحد اليومي نفسه وعمليات شحن الرصيد نفسها كما على Cloud. لا يوجد سعر منفصل للاستضافة الذاتية.';

  @override
  String get shCloudTryFirst => 'التجربة أولًا';

  @override
  String shCloudTryFirstBody(String amount) {
    return 'استخدام مجاني للتجربة: ما يعادل نحو $amount من الرسائل، مرة واحدة لكل حساب Casama. دون أي شراء.';
  }

  @override
  String get shCloudTrialUsed =>
      'تم استهلاك الاستخدام المجاني للتجربة على حساب Casama هذا. اختر خطة للمتابعة.';

  @override
  String get shCloudIntervalWeek => 'أسبوعي';

  @override
  String get shCloudIntervalMonth => 'شهري';

  @override
  String get shCloudIntervalYear => 'سنوي';

  @override
  String get shCloudWaitingForPlan =>
      'أكمل الدفع في متصفحك. تتابع هذه الشاشة تلقائيًا عند وصول الخطة.';

  @override
  String get shCloudWaitingTimedOut =>
      'لم تصل الخطة بعد. قد يستغرق ظهور الدفعة بضع دقائق.';

  @override
  String get shCloudCheckAgain => 'التحقق مجددًا';

  @override
  String get shCloudGiftCode => 'هل لديك رمز هدية؟';

  @override
  String get shCloudGiftCodeLabel => 'رمز الهدية';

  @override
  String get shCloudRedeem => 'استرداد';

  @override
  String get shCloudNoWayToBuy =>
      'لا يمكن شراء الخطط في هذا التطبيق. اشتر خطة من casama.ai بالحساب نفسه، ثم تحقق مجددًا هنا.';

  @override
  String get shCloudPurchasePending =>
      'عملية الشراء بانتظار الموافقة. يتابع هذا تلقائيًا عند إتمامها.';

  @override
  String get shCloudPurchaseFailed =>
      'لم تكتمل عملية الشراء. لم يتم تحصيل أي مبلغ.';

  @override
  String get shCloudConnecting => 'جارٍ ربط هذا الخادم مع Casama Cloud…';

  @override
  String get shCloudLoading => 'جارٍ التحميل…';

  @override
  String get shCloudReviewTitle => 'المراجعة قبل التفعيل';

  @override
  String get shCloudReviewPays => 'من يدفع';

  @override
  String shCloudReviewPaysLine(String plan, String workspace, String email) {
    return 'خطة $plan على $workspace ($email)';
  }

  @override
  String shCloudReviewTrialLine(String workspace, String email) {
    return 'استخدام مجاني للتجربة على $workspace ($email)';
  }

  @override
  String get shCloudReviewBots => 'البوتات التي ستنتقل';

  @override
  String get shCloudReviewAll => 'كل البوتات';

  @override
  String get shCloudReviewNoKey => 'البوتات التي ليس لديها مفتاح صالح فقط';

  @override
  String get shCloudReviewPick => 'اختيار البوتات';

  @override
  String get shCloudReviewNoBots =>
      'لا توجد بوتات على هذا الخادم بعد. يمكن للبوتات الجديدة استخدام Casama Cloud.';

  @override
  String get shCloudReviewDefault =>
      'تستخدم البوتات الجديدة Casama Cloud أيضًا';

  @override
  String shCloudFromTo(String from, String to) {
    return '$from ← $to';
  }

  @override
  String shCloudToCloud(String model) {
    return '$model (Casama Cloud)';
  }

  @override
  String get shCloudCloudModel => 'نموذج Casama Cloud';

  @override
  String get shCloudNoKeyYet => 'لا يوجد مفتاح صالح';

  @override
  String shCloudStepDown(String from) {
    return 'قد تكون الردود أقصر أو أقل دقة مما هي عليه مع $from. جرب بوتًا واحدًا أولًا.';
  }

  @override
  String get shCloudReviewJobs => 'الذاكرة والصور والصوت';

  @override
  String get shCloudJobMemory => 'البحث في الذاكرة';

  @override
  String get shCloudJobImages => 'الصور';

  @override
  String get shCloudJobTts => 'القراءة بصوت عالٍ';

  @override
  String get shCloudJobStt => 'الإملاء';

  @override
  String get shCloudJobOwnKey => 'مفتاحك الخاص';

  @override
  String get shCloudJobMemoryOptIn => 'استخدام Casama Cloud للذاكرة أيضًا';

  @override
  String get shCloudJobMemoryOptInHelp =>
      'تُعاد فهرسة الذاكرة في الخلفية، ويستمر البحث في العمل خلال ذلك.';

  @override
  String get shCloudJobLiveNote =>
      'تواصل المحادثات الصوتية المباشرة والمكالمات الهاتفية والفيديو استخدام مفاتيحك الخاصة.';

  @override
  String get shCloudWhatGoes => 'ما يُرسل إلى Casama Cloud';

  @override
  String get shCloudReviewPrivacy =>
      'تمر الرسائل الموجهة إلى النموذج عبر Casama Cloud ولا تُخزن. ويظهر الاستخدام (النموذج والرموز المميزة والتكلفة) في فاتورة Cloud. وتبقى البوتات والدردشات والذاكرة والملفات وأجهزة الكمبيوتر على هذا الخادم.';

  @override
  String get shCloudWhatGoesLink => 'ما يرسله هذا الخادم';

  @override
  String get shCloudFallback =>
      'استخدام مفتاحي الخاص إذا نفد استخدام Casama Cloud أو تعذر الوصول إليه';

  @override
  String get shCloudFallbackHelp => 'كل إجابة من مفتاحك الخاص تذكر ذلك.';

  @override
  String shCloudSeatsNote(int used, String plan, int seats) {
    final intl.NumberFormat usedNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String usedString = usedNumberFormat.format(used);
    final intl.NumberFormat seatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String seatsString = seatsNumberFormat.format(seats);

    return 'عدد مستخدمي هذا الخادم $usedString، وتغطي خطة $plan عدد $seatsString منهم. يُحاسب كل شخص إضافي بسعر الشخص الإضافي في Casama Cloud.';
  }

  @override
  String get shCloudApply => 'تفعيل Casama Cloud';

  @override
  String get shCloudPickOne =>
      'اختر بوتًا واحدًا على الأقل، أو اسمح للبوتات الجديدة باستخدامه.';

  @override
  String get shCloudPolicyTitle => 'من يمكنه استخدامه';

  @override
  String get shCloudPolicyEveryone => 'كل من على هذا الخادم';

  @override
  String get shCloudPolicyChosen => 'أشخاص محددون فقط';

  @override
  String shCloudPolicyChosenCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اختيار $countString شخص',
      many: 'تم اختيار $countString شخصًا',
      few: 'تم اختيار $countString أشخاص',
      two: 'تم اختيار شخصين',
      one: 'تم اختيار شخص واحد',
      zero: 'لم يُختر أحد بعد',
    );
    return '$_temp0';
  }

  @override
  String get shCloudDailyLimit => 'الحد اليومي لكل شخص';

  @override
  String get shCloudNoLimit => 'بلا حد';

  @override
  String shCloudDailyLimitValue(String amount) {
    return '$amount يوميًا';
  }

  @override
  String get shCloudPolicySaved => 'تم الحفظ';

  @override
  String get shCloudDoneTitle => 'تم تفعيل Casama Cloud';

  @override
  String shCloudDoneBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يستخدم $countString بوت Casama Cloud الآن.',
      many: 'يستخدم $countString بوتًا Casama Cloud الآن.',
      few: 'تستخدم $countString بوتات Casama Cloud الآن.',
      two: 'يستخدم بوتان Casama Cloud الآن.',
      one: 'يستخدم بوت واحد Casama Cloud الآن.',
      zero: 'تستخدم البوتات الجديدة Casama Cloud.',
    );
    return '$_temp0 يظهر الاستخدام في شاشة «الاستخدام» على هذا الخادم وفي فاتورة Cloud.';
  }

  @override
  String shCloudSayHi(String bot) {
    return 'إرسال تحية إلى $bot';
  }

  @override
  String get shCloudDone => 'تم';

  @override
  String get shCloudUsageTitle => 'الاستخدام';

  @override
  String shCloudIncludedLeft(String amount) {
    return 'المتبقي من الاستخدام المشمول هذا الشهر: $amount';
  }

  @override
  String shCloudToday(String spend, String cap) {
    return 'اليوم: $spend من $cap';
  }

  @override
  String shCloudTodayNoCap(String spend) {
    return 'اليوم: $spend';
  }

  @override
  String shCloudCredits(String amount) {
    return 'رصيد بقيمة $amount';
  }

  @override
  String shCloudTrialLeft(String amount) {
    return 'المتبقي من الاستخدام المجاني للتجربة: $amount';
  }

  @override
  String get shCloudPriceNote =>
      'بالسعر الذي يتقاضاه Casama Cloud. تظهر الاستدعاءات نفسها في فاتورة Cloud باسم هذا الخادم.';

  @override
  String shCloudYourToday(String spend, String limit) {
    return 'استخدامك اليوم: $spend من $limit';
  }

  @override
  String get shCloudWarnIncluded =>
      'استهلك Casama Cloud نسبة 80% من الاستخدام المشمول لهذا الشهر.';

  @override
  String get shCloudWarnDaily => 'استهلك Casama Cloud نسبة 80% من حد اليوم.';

  @override
  String get shCloudTopUp => 'شحن الرصيد';

  @override
  String get shCloudUseOwnKey => 'استخدام مفتاحي الخاص';

  @override
  String get shCloudStopOutOfCredits => 'نفد استخدام Casama Cloud لهذا الشهر.';

  @override
  String shCloudStopDailyCap(String time) {
    return 'تم استهلاك حد Casama Cloud لليوم. يُعاد ضبطه في $time.';
  }

  @override
  String get shCloudStopDailyCapSoon =>
      'تم استهلاك حد Casama Cloud لليوم. يُعاد ضبطه غدًا.';

  @override
  String shCloudStopPlanRequired(String workspace) {
    return 'يحتاج Casama Cloud إلى خطة على $workspace.';
  }

  @override
  String shCloudStopPlanEnded(String workspace) {
    return 'انتهت خطة Casama Cloud على $workspace.';
  }

  @override
  String shCloudStopSeats(String workspace) {
    return 'لا تغطي الخطة على $workspace كل من يستخدم Casama Cloud هنا.';
  }

  @override
  String get shCloudStopMemberLimit =>
      'وصلت إلى حد Casama Cloud لليوم على هذا الخادم.';

  @override
  String get shCloudStopMemberNotAllowed => 'لم يفعل المشرف Casama Cloud لك.';

  @override
  String get shCloudStopDisconnected => 'تم فصل Casama Cloud عن هذا الخادم.';

  @override
  String get shCloudStopUnreachable =>
      'يتعذر الوصول إلى Casama Cloud حاليًا. جارٍ إعادة المحاولة.';

  @override
  String get shCloudSeePlans => 'عرض الخطط';

  @override
  String get shCloudRenew => 'تجديد';

  @override
  String get shCloudAskAdmin => 'التواصل مع مشرف';

  @override
  String get shCloudAskAdminBody =>
      'لا يمكن تغيير إعدادات Casama Cloud إلا لمشرف هذا الخادم. اطلب ذلك من أحد المشرفين، وستتابع البوتات والإجراءات الروتينية تلقائيًا بعد حل المشكلة.';

  @override
  String get shCloudReconnect => 'إعادة الربط';

  @override
  String get shCloudFallbackActive =>
      'يجيب مفتاحك الخاص في هذه الأثناء، وتذكر كل إجابة ذلك.';

  @override
  String get shCloudUseOwnKeyTitle => 'استخدام مفتاحك الخاص في هذه الأثناء؟';

  @override
  String get shCloudUseOwnKeyBody =>
      'عندما يتعذر على Casama Cloud الإجابة، تجيب البوتات باستخدام مفتاحك الخاص، وكل إجابة من هذا النوع تذكر ذلك. يمكنك إيقاف ذلك في أي وقت من هذه الشاشة.';

  @override
  String get shCloudAddKeyFirst =>
      'أضف مفتاحًا خاصًا بك في شاشة «النماذج» أولًا.';

  @override
  String get shCloudRoutinesWait =>
      'تنتظر الإجراءات الروتينية وتتابع تلقائيًا بعد حل المشكلة.';

  @override
  String shCloudMemoryCatchingUp(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'جارٍ تحديث الذاكرة: $doneString من $totalString';
  }

  @override
  String get shCloudMemoryCatchingUpHelp =>
      'يعتمد البحث على مطابقة الكلمات في عناصر الذاكرة التي لم تُعد فهرستها بعد.';

  @override
  String shCloudMemberNotice(String workspace) {
    return 'تمر الرسائل الموجهة إلى النموذج الآن عبر Casama Cloud، والدفع على $workspace.';
  }

  @override
  String get shCloudGotIt => 'حسنًا';

  @override
  String shCloudChipPaidBy(String workspace) {
    return 'الدفع على $workspace';
  }

  @override
  String get shCloudPaidBy => 'الدفع على';

  @override
  String get shCloudChangePayer => 'تغيير';

  @override
  String get shCloudChangeBots => 'تغيير البوتات';

  @override
  String get shCloudFallbackSection => 'عندما يتعذر على Casama Cloud الإجابة';

  @override
  String get shCloudTurnOff => 'إيقاف';

  @override
  String get shCloudOffTitle => 'إيقاف Casama Cloud؟';

  @override
  String get shCloudOffBody =>
      'تعود هذه البوتات إلى مفتاحها السابق إذا كان لا يزال صالحًا، وإلا فإلى المفتاح الافتراضي لمساحة العمل. لا يتغير شيء آخر، ويمكنك تفعيله مجددًا في أي وقت.';

  @override
  String get shCloudOffBotsNone => 'لا توجد بوتات تستخدم Casama Cloud حاليًا.';

  @override
  String get shCloudOffDoneTitle => 'تم إيقاف Casama Cloud';

  @override
  String shCloudOffBackTo(String key) {
    return 'العودة إلى $key';
  }

  @override
  String get shCloudOffNeedsKey => 'يحتاج إلى مفتاح';

  @override
  String get shCloudAddKey => 'إضافة مفتاح';

  @override
  String get shCloudSignInAgain =>
      'انتهت جلسة تسجيل دخولك إلى Casama Cloud. سجل الدخول مجددًا للمتابعة.';

  @override
  String get cloudAccountSection => 'حساب Casama Cloud';

  @override
  String cloudAccountRow(String email) {
    return 'تم تسجيل الدخول باسم $email';
  }

  @override
  String get cloudAccountRowHelp =>
      'يُستخدم لترخيص هذا الخادم ولنماذج Casama Cloud';

  @override
  String get cloudAccountSignOut => 'تسجيل الخروج من Casama Cloud';

  @override
  String get cloudAccountSignOutBody =>
      'سينسى هذا الجهاز تسجيل دخولك إلى Casama Cloud. ويستمر عمل هذا الخادم وترخيصه ونماذج Casama Cloud.';

  @override
  String get cloudAccountDelete => 'حذف حساب Casama Cloud';

  @override
  String get cloudAccountDeleteHelp =>
      'يحذف حسابك على Casama Cloud. يبقى هذا الخادم وبياناته.';

  @override
  String cloudAccountDeleteConfirm(String email) {
    return 'اكتب $email لحذف حسابك على Casama Cloud. تُحذف معه مساحات العمل على Cloud التي تملكها وحدك، وتتوقف نماذج Casama Cloud على الخوادم التي تدفع تلك المساحات مقابلها. تُلغى الخطة التي اشتريتها عبر الويب تلقائيًا. أما الخطة المشتراة من App Store أو Google Play فلا تُلغى تلقائيًا: ألغها من ذلك المتجر.';
  }

  @override
  String cloudAccountDeleted(String date) {
    return 'تم حذف حسابك على Casama Cloud. ستُحذف بياناته نهائيًا في $date.';
  }

  @override
  String get wsMoveSettingsToCloud => 'النقل إلى Casama Cloud';

  @override
  String get wsMoveSettingsToServer => 'النقل إلى خادمي الخاص';

  @override
  String get wsMoveSettingsHelp =>
      'نقل بوتات مساحة العمل هذه ودردشاتها وذاكرتها وملفاتها إلى خادم آخر';

  @override
  String get wsMoveTitle => 'نقل مساحة العمل هذه';

  @override
  String get wsMoveIntro =>
      'ينتقل كل شيء: البوتات والدردشات والذاكرة والإجراءات الروتينية والملفات وأجهزة الكمبيوتر. بعد وصولها، تبقى هذه النسخة قابلة للقراءة لكنها تتوقف عن العمل.';

  @override
  String get wsMoveCloudOption => 'النقل إلى Casama Cloud';

  @override
  String get wsMoveCloudOptionHelp => 'سجل الدخول بحساب Casama واختر وجهتها.';

  @override
  String get wsMoveServerOption => 'النقل إلى خادمي الخاص';

  @override
  String get wsMoveServerOptionHelp =>
      'على ذلك الخادم، افتح «الإعدادات ← إحضار مساحة عمل إلى هنا» وانسخ رمز النقل.';

  @override
  String get wsMoveInstallServer => 'تثبيت خادم Casama';

  @override
  String get wsMoveInstallServerHelp =>
      'ليس لديك خادم بعد؟ شغل خادمًا على هذا الكمبيوتر أولًا.';

  @override
  String get wsMoveReceiveOption => 'إحضار مساحة عمل إلى هنا';

  @override
  String get wsMoveReceiveOptionHelp =>
      'احصل على رمز نقل إلى مساحة العمل هذه، لاستخدامه على الخادم الذي توجد عليه مساحة العمل الأخرى حاليًا.';

  @override
  String get wsMoveOwnerOnly => 'لا يمكن نقل مساحة العمل إلا لمالكها.';

  @override
  String get wsMoveCloudPickTitle => 'إلى أين تنتقل؟';

  @override
  String get wsMoveCloudNew => 'مساحة عمل جديدة';

  @override
  String wsMoveCloudNewHelp(String name) {
    return 'تبدأ فارغة على Casama Cloud، باسم $name.';
  }

  @override
  String get wsMoveCloudExistingHelp =>
      'توضع العناصر المنقولة بجانب الموجود هناك. وتُضاف «(moved)» إلى الأسماء المتعارضة.';

  @override
  String get wsMoveServerTitle => 'النقل إلى خادمك الخاص';

  @override
  String get wsMoveServerAddress => 'عنوان الخادم';

  @override
  String get wsMoveServerCode => 'رمز النقل';

  @override
  String get wsMoveCheckButton => 'التحقق';

  @override
  String get wsMoveReceiveTitle => 'إحضار مساحة عمل إلى هنا';

  @override
  String wsMoveReceiveBody(String time, String name) {
    return 'على الخادم الذي توجد عليه مساحة العمل الآن، افتح «الإعدادات ← النقل إلى خادمي الخاص» وأدخل هذا العنوان والرمز. يعمل الرمز مرة واحدة، حتى $time، وينقل كل شيء إلى $name.';
  }

  @override
  String get wsMoveReceiveAddress => 'عنوان هذا الخادم';

  @override
  String get wsMoveReceiveCode => 'رمز النقل';

  @override
  String get wsMoveCopy => 'نسخ';

  @override
  String get wsMoveCopied => 'تم النسخ';

  @override
  String get wsMoveCheckTitle => 'جاهز للنقل';

  @override
  String wsMoveCheckTo(String name) {
    return 'إلى $name';
  }

  @override
  String wsMoveCheckSize(String size, int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString دقيقة',
      many: '$minutesString دقيقة',
      few: '$minutesString دقائق',
      two: 'دقيقتين',
      one: 'دقيقة واحدة',
      zero: 'أقل من دقيقة',
    );
    return 'حجم النسخ $size، ويستغرق نحو $_temp0';
  }

  @override
  String wsMoveCheckPause(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString دقيقة تقريبًا',
      many: '$minutesString دقيقة تقريبًا',
      few: '$minutesString دقائق تقريبًا',
      two: 'دقيقتين تقريبًا',
      one: 'دقيقة واحدة تقريبًا',
      zero: 'أقل من دقيقة',
    );
    return 'قرب النهاية، تتوقف البوتات مؤقتًا لمدة $_temp0، ثم تواصل العمل هناك.';
  }

  @override
  String get wsMoveCheckLongPause => 'هذا توقف طويل. اختر وقتًا هادئًا.';

  @override
  String get wsMoveCheckComes => 'ما ينتقل معها';

  @override
  String wsMoveCountBots(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString بوت',
      many: '$nString بوتًا',
      few: '$nString بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا توجد بوتات',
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
      other: '$nString دردشة',
      many: '$nString دردشة',
      few: '$nString دردشات',
      two: 'دردشتان',
      one: 'دردشة واحدة',
      zero: 'لا توجد دردشات',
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
      other: '$nString عنصر في الذاكرة',
      many: '$nString عنصرًا في الذاكرة',
      few: '$nString عناصر في الذاكرة',
      two: 'عنصران في الذاكرة',
      one: 'عنصر واحد في الذاكرة',
      zero: 'لا توجد عناصر في الذاكرة',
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
      other: '$nString إجراء روتيني',
      many: '$nString إجراءً روتينيًا',
      few: '$nString إجراءات روتينية',
      two: 'روتينان',
      one: 'روتين واحد',
      zero: 'لا توجد إجراءات روتينية',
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
      other: '$nString ملف',
      many: '$nString ملفًا',
      few: '$nString ملفات',
      two: 'ملفان',
      one: 'ملف واحد',
      zero: 'لا توجد ملفات',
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
      other: '$nString جهاز كمبيوتر',
      many: '$nString جهاز كمبيوتر',
      few: '$nString أجهزة كمبيوتر',
      two: 'جهازا كمبيوتر',
      one: 'كمبيوتر واحد',
      zero: 'لا توجد أجهزة كمبيوتر',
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
      other: '$nString شخص',
      many: '$nString شخصًا',
      few: '$nString أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
      zero: 'لا يوجد أشخاص',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveCheckAfter => 'ما يحتاج إليك بعد ذلك';

  @override
  String wsMoveReconnect(String names) {
    return 'سجل الدخول إلى هذه التطبيقات مجددًا هناك: $names';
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
      other: 'يتلقى $nString شخص',
      many: 'يتلقى $nString شخصًا',
      few: 'يتلقى $nString أشخاص',
      two: 'يتلقى شخصان',
      one: 'يتلقى شخص واحد',
      zero: 'لا يتلقى أحد',
    );
    return '$_temp0 دعوة عبر البريد الإلكتروني';
  }

  @override
  String chatMovedAuthorInvited(String name) {
    return '$name (دعوة معلقة)';
  }

  @override
  String get wsMoveChatgptPlans =>
      'لا تنتقل خطط ChatGPT. سجل الدخول إلى ChatGPT مجددًا هناك.';

  @override
  String wsMoveComputersNote(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'يبدأ $nString جهاز كمبيوتر',
      many: 'يبدأ $nString جهاز كمبيوتر',
      few: 'تبدأ $nString أجهزة كمبيوتر',
      two: 'يبدأ جهازا كمبيوتر',
      one: 'يبدأ كمبيوتر واحد',
      zero: 'لا يبدأ أي كمبيوتر',
    );
    return '$_temp0 من جديد هناك، مع استعادة مجلد المنزل.';
  }

  @override
  String get wsMoveResetNote =>
      'تبدأ الموافقات والوصول الكامل والوصول إلى الجهاز من الإعدادات الافتراضية للخادم الجديد.';

  @override
  String get wsMoveBringKeys => 'نقل مفاتيحي';

  @override
  String wsMoveBringKeysHelp(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ينتقل $nString مفتاح',
      many: 'ينتقل $nString مفتاحًا',
      few: 'تنتقل $nString مفاتيح',
      two: 'ينتقل مفتاحان',
      one: 'ينتقل مفتاح واحد',
      zero: 'لا ينتقل أي مفتاح',
    );
    String _temp1 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قراءتها',
      many: 'قراءتها',
      few: 'قراءتها',
      two: 'قراءتهما',
      one: 'قراءته',
      zero: 'قراءتها',
    );
    return '$_temp0 أيضًا، بتشفير لا يتيح $_temp1 إلا للخادم الجديد.';
  }

  @override
  String get wsMoveNoKeysHelp =>
      'ستضيف مفاتيح النماذج وتطبيقات الدردشة مجددًا هناك.';

  @override
  String get wsMoveDoesntFit => 'لا تناسب الخطة هناك مساحة العمل هذه';

  @override
  String wsMoveNeedsPlan(String plan) {
    return 'تناسبها خطة $plan. اخترها على Casama Cloud، ثم تحقق مجددًا.';
  }

  @override
  String wsMoveOverLine(String what, String have, String limit) {
    return '$what: $have من $limit';
  }

  @override
  String get wsMoveOverPeople => 'الأشخاص';

  @override
  String get wsMoveOverBots => 'البوتات';

  @override
  String get wsMoveOverComputers => 'أجهزة الكمبيوتر';

  @override
  String get wsMoveOverStorage => 'التخزين';

  @override
  String get wsMoveUpdateSource =>
      'يلزم تحديث هذا الخادم أولًا، فهو أقدم من الخادم الذي تنتقل إليه.';

  @override
  String get wsMoveUpdateTarget =>
      'يحتاج الخادم الذي تنتقل إليه إلى تحديث أولًا.';

  @override
  String get wsMoveStart => 'بدء النقل';

  @override
  String get wsMoveCheckAgain => 'التحقق مجددًا';

  @override
  String get wsMoveProgressTitle => 'جارٍ النقل';

  @override
  String get wsMoveStepStarting => 'جارٍ التجهيز';

  @override
  String get wsMoveStepCopying => 'نسخ الملفات مع استمرار عمل كل شيء';

  @override
  String get wsMoveStepPausing => 'إيقاف البوتات مؤقتًا لنسخ آخر التغييرات';

  @override
  String get wsMoveStepFinishing => 'إرسال الدردشات والذاكرة والإعدادات';

  @override
  String get wsMoveStepImporting => 'يستقبل الخادم الجديد البيانات';

  @override
  String wsMoveProgressBytes(String done, String total) {
    return '$done من $total';
  }

  @override
  String get wsMoveProgressLeave =>
      'يمكنك إغلاق التطبيق. يستمر النقل، وسيصلك إشعار عند اكتماله.';

  @override
  String get wsMoveFailedTitle => 'توقف النقل';

  @override
  String get wsMoveFailedBody =>
      'لم يتغير شيء هنا: تواصل مساحة العمل هذه العمل.';

  @override
  String get wsMoveTryAgain => 'إعادة المحاولة';

  @override
  String get wsMoveNewCodeNeeded => 'لإعادة المحاولة، احصل على رمز نقل جديد.';

  @override
  String get wsMoveDoneTitle => 'تم النقل';

  @override
  String wsMoveDoneBody(String server) {
    return 'وصل كل شيء إلى $server.';
  }

  @override
  String get wsMoveDoneNeeds => 'بعض الأمور تحتاج إليك هناك:';

  @override
  String get wsMoveOpenThere => 'الفتح هناك';

  @override
  String wsMoveAfterReconnect(String name) {
    return 'تسجيل الدخول إلى $name مجددًا';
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
      other: 'تمت دعوة $nString شخص',
      many: 'تمت دعوة $nString شخصًا',
      few: 'تمت دعوة $nString أشخاص',
      two: 'تمت دعوة شخصين',
      one: 'تمت دعوة شخص واحد',
      zero: 'لم تتم دعوة أحد',
    );
    return '$_temp0 عبر البريد الإلكتروني';
  }

  @override
  String wsMoveAfterChatApp(String name) {
    return 'إعادة ربط $name';
  }

  @override
  String wsMoveAfterWebhook(String name) {
    return 'تزويد الجهة المرسلة إلى $name بعنوان webhook الجديد';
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
      other: '$nString يوم',
      many: '$nString يومًا',
      few: '$nString أيام',
      two: 'يومين',
      one: 'يوم واحد',
      zero: '$nString يوم',
    );
    return 'تُمرر رسائل webhook التي لا تزال تُرسل إلى هنا لمدة $_temp0.';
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
      other: '$nString بوت',
      many: '$nString بوتًا',
      few: '$nString بوتات',
      two: 'بوتين',
      one: 'بوت واحد',
      zero: 'أي بوت',
    );
    return 'مراجعة موافقات $_temp0';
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
      other: '$nString بوت',
      many: '$nString بوتًا',
      few: '$nString بوتات',
      two: 'بوتين',
      one: 'بوت واحد',
      zero: 'أي بوت',
    );
    return 'ربط نماذج Casama Cloud في الإعدادات، أو اختيار نموذج آخر، من أجل $_temp0';
  }

  @override
  String get wsMoveAfterKeys => 'إضافة مفاتيح النماذج هناك';

  @override
  String wsMoveAfterRenamed(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أعيدت تسمية $nString عنصر',
      many: 'أعيدت تسمية $nString عنصرًا',
      few: 'أعيدت تسمية $nString عناصر',
      two: 'أعيدت تسمية عنصرين',
      one: 'أعيدت تسمية عنصر واحد',
      zero: 'لم تُعد تسمية أي عنصر',
    );
    return '$_temp0 بإضافة «(moved)»';
  }

  @override
  String get wsMoveAfterReindex =>
      'يكتمل تحديث البحث في الذاكرة خلال بضع دقائق.';

  @override
  String get wsMoveAfterNothing => 'لا شيء آخر للقيام به.';

  @override
  String get wsMoveSubTitle => 'اشتراكاتك';

  @override
  String get wsMoveSubToCloud =>
      'تعمل البوتات على Casama Cloud ضمن خطة Cloud الخاصة بك. إذا دفعت مقابل ترخيص الأعمال لهذا الخادم، فألغه عندما لا تعود بحاجة إليه.';

  @override
  String get wsMoveSubFromCloud =>
      'تستمر خطة Casama Cloud في التجدد. ألغها بعد أن تستقر على خادمك الخاص.';

  @override
  String get wsMoveSubManage => 'إدارة الخطة';

  @override
  String get wsMovedTitle => 'تم نقل مساحة العمل هذه';

  @override
  String get wsMovedBodyCloud =>
      'أصبحت على Casama Cloud الآن. سجل الدخول هناك للمتابعة. هذه النسخة للقراءة فقط.';

  @override
  String wsMovedBodyServer(String host) {
    return 'أصبحت على $host الآن. سجل الدخول هناك للمتابعة. هذه النسخة للقراءة فقط.';
  }

  @override
  String get wsMovedSignInCloud => 'تسجيل الدخول إلى Casama Cloud';

  @override
  String wsMovedOpenServer(String host) {
    return 'فتح $host';
  }

  @override
  String get wsMovedViewOld => 'عرض النسخة القديمة';

  @override
  String get languageDevice => 'لغة الجهاز';

  @override
  String get shortcutQuickAsk => 'سؤال سريع';

  @override
  String shortcutAskBot(String name) {
    return 'سؤال $name';
  }

  @override
  String shortcutRunRoutine(String name) {
    return 'تشغيل $name';
  }

  @override
  String get settingsWordsWorkspace =>
      'مساحة العمل تبديل تغيير فريق مؤسسة منظمة دور';

  @override
  String get settingsWordsAboutYou =>
      'الملف الشخصي اسم صورة الصورة الرمزية ضمائر عني نبذة أسلوب الرد حقائق الذاكرة';

  @override
  String get settingsWordsPeople =>
      'أعضاء دعوة فريق مستخدمون مشرفون أدوار رابط الدعوة رمز انضمام إزالة';

  @override
  String get settingsWordsWorkspaceSettings =>
      'مساحة العمل اسم أيقونة شعار تشفير الذاكرة المدفوعات stripe بطاقة مدير كلمات المرور كلمات المرور بوت إلى بوت chrome إضافة المعرض الوصول الكامل أذونات موافقات سؤال تجاوز';

  @override
  String get settingsWordsSettingsDomains =>
      'نطاق موقع ويب مخصص dns شراء ربط مواقع';

  @override
  String get settingsWordsUsage => 'تكلفة إنفاق مال رصيد رموز مميزة حدود';

  @override
  String get settingsWordsBilling =>
      'خطة اشتراك ترقية pro plus max دفع فاتورة بطاقة أسعار';

  @override
  String get settingsWordsInviteFriends =>
      'إحالة مكافأة رصيد مشاركة دعوة أصدقاء';

  @override
  String get settingsWordsAdminConsole =>
      'المشرف لوحة الإدارة وحدة التحكم admin';

  @override
  String get settingsWordsAppearance =>
      'سمة الوضع الداكن الوضع الفاتح ليلي ألوان خطوط خط حجم النص خلفية خلفية الشاشة نمط أنماط تأثيرات حركة رسوم متحركة لمس اهتزاز ردود الفعل لوحة التتبع';

  @override
  String get settingsWordsQuietHours =>
      'عدم الإزعاج dnd نوم كتم صامت إشعارات جدول';

  @override
  String get settingsWordsPushPrefsTitle =>
      'إشعارات إشعارات فورية تنبيهات ردود أصوات';

  @override
  String get settingsWordsCallFullScreenTitle =>
      'مكالمات هاتف رنين شاشة القفل ملء الشاشة واردة رد';

  @override
  String get settingsWordsEmailTips =>
      'بريد إلكتروني نشرة إخبارية نصائح أخبار إلغاء الاشتراك';

  @override
  String get settingsWordsGalleryDigestEmails =>
      'بريد إلكتروني المعرض ملخص شهري اختيارات';

  @override
  String get settingsWordsNewsletterTitle =>
      'بريد إلكتروني نشرة إخبارية شهرية أخبار تحديثات اشتراك إلغاء الاشتراك';

  @override
  String get settingsWordsWakeWord =>
      'صوت مرحبًا hey دون استخدام اليدين ميكروفون مايك استماع';

  @override
  String get settingsWordsShowBotSteps => 'خطوات أدوات تفاصيل تقدم';

  @override
  String get settingsWordsShowReplyUsage =>
      'تكلفة رموز مميزة سعر استخدام لكل رد';

  @override
  String get settingsWordsCheckForUpdates =>
      'تحديث تحديثات إصدار ترقية تنزيل تلقائي';

  @override
  String get settingsWordsOpenAtLogin =>
      'بدء التشغيل تشغيل تسجيل الدخول إقلاع بدء تلقائي';

  @override
  String get settingsWordsIslandStartElsewhere =>
      'الأنشطة المباشرة dynamic island شاشة القفل أجهزة أخرى';

  @override
  String get settingsWordsShowBotsInNotch =>
      'notch النتوء شريط القائمة dynamic island';

  @override
  String get settingsWordsNotchOnHover => 'notch النتوء تمرير مؤشر الماوس فأرة';

  @override
  String get settingsWordsLanguage =>
      'لغة اللغة إقليمية الإنجليزية english عربي ترجمة';

  @override
  String get settingsWordsIntegrations =>
      'تطبيقات ربط الحسابات المرتبطة gmail google slack تقويم مكونات إضافية أدوات mcp';

  @override
  String get settingsWordsSkills => 'مهارات كتالوج قدرات تعليمات';

  @override
  String get settingsWordsCasamaLink =>
      'وصول عن بعد عنوان نفق استضافة ذاتية هاتف';

  @override
  String get settingsWordsServiceKeys => 'مفاتيح api بحث خرائط بيانات';

  @override
  String get settingsWordsModelsTitle =>
      'مفاتيح api openai anthropic openrouter gemini نماذج مزودون ollama نماذج محلية';

  @override
  String get settingsWordsModelKeys =>
      'مفاتيح api openai anthropic openrouter gemini نماذج مزودون ollama نماذج محلية';

  @override
  String get settingsWordsAccount =>
      'بريد إلكتروني تغيير البريد كلمة المرور تسجيل الخروج من كل الأجهزة تسجيل الدخول';

  @override
  String get settingsWordsTwoStepSignIn =>
      '2fa mfa التحقق بخطوتين المصادقة الثنائية تطبيق المصادقة totp otp أمان رمز';

  @override
  String get settingsWordsPairDevice =>
      'رمز qr مسح تسجيل الدخول إقران هاتف جهاز آخر';

  @override
  String get settingsWordsOtherDevices =>
      'تنزيل تطبيقات أجهزة ساعة سطح المكتب إضافة ويب تطبيق مرافق';

  @override
  String get settingsWordsPasskeys =>
      'مفتاح مرور face id touch id بصمة الإصبع بيومتري';

  @override
  String get settingsWordsWidgetsTitle =>
      'أدوات الشاشة الرئيسية شاشة القفل عناصر التحكم مركز التحكم نظرة سريعة تثبيت اختصار تطبيقات مصغرة';

  @override
  String get settingsWordsCardsSettingsTitle =>
      'بطاقات طقس وحدات مئوية فهرنهايت المدينة الأساسية موقع عملة أسهم أحمر أخضر مصادر البيانات';

  @override
  String get settingsWordsAppLock =>
      'قفل التطبيق رمز PIN رمز المرور face id touch id بصمة الإصبع بيومتري windows hello لقطات الشاشة خصوصية شاشة القفل';

  @override
  String get settingsWordsPrivacy =>
      'بيانات تصدير تنزيل حذف الحساب تحليلات تتبع سجل احتفاظ أشخاص محظورون حظر';

  @override
  String get settingsWordsSecrets =>
      'أسرار كلمات المرور بيانات تسجيل الدخول خزنة متغيرات البيئة';

  @override
  String get settingsWordsComputers =>
      'أجهزة كمبيوتر أجهزة docker بيئة معزولة sandbox سطح المكتب';

  @override
  String get settingsWordsDeviceConnections =>
      'أجهزة موقع صحة أماكن مجلدات مراقبة تطبيقات متصفحات chrome إضافة هاتف أذونات';

  @override
  String get settingsWordsUseThisComputer =>
      'تطبيق مرافق هذا الكمبيوتر mac ملفات محلية';

  @override
  String get settingsWordsHelpAndSupport =>
      'مساعدة دعم تواصل تذكرة خطأ إبلاغ ملاحظات مستندات مجتمع github نجمة مفتوح المصدر discord أفكار لوحة حالة';

  @override
  String get settingsWordsSignOut => 'تسجيل الخروج خروج logout';

  @override
  String get notifDoIt => 'تنفيذ';

  @override
  String get notifNotNow => 'ليس الآن';

  @override
  String get notifAllow => 'سماح';

  @override
  String get notifDeny => 'رفض';

  @override
  String get notifApprove => 'موافقة';

  @override
  String get notifReview => 'مراجعة';

  @override
  String get notifReply => 'رد';

  @override
  String get notifSend => 'إرسال';

  @override
  String get notifReplyPlaceholder => 'ردك…';

  @override
  String get notifChannelReplies => 'الردود';

  @override
  String get notifChannelRepliesDescription => 'رد بوت على شيء سألته عنه';

  @override
  String get notifChannelNeedsYou => 'بانتظارك';

  @override
  String get notifChannelNeedsYouDescription =>
      'الموافقات وكلمات المرور وطلبات تولي التحكم التي تنتظرها بوتاتك';

  @override
  String get notifChannelRoutines => 'الإجراءات الروتينية والملخصات';

  @override
  String get notifChannelRoutinesDescription =>
      'نتائج الإجراءات الروتينية وملخص الصباح';

  @override
  String get notifChannelSuggestions => 'الاقتراحات';

  @override
  String get notifChannelSuggestionsDescription =>
      'أشياء تعرض بوتاتك القيام بها من أجلك';

  @override
  String get notifChannelAccount => 'الحساب';

  @override
  String get notifChannelAccountDescription =>
      'الرصيد والمشاريع والخادم الخاص بك';

  @override
  String get notifCallChannel => 'المكالمات';

  @override
  String get notifCallLive => 'في مكالمة';

  @override
  String get notifCallMuted => 'مكتوم';

  @override
  String get notifCallReconnecting => 'جارٍ إعادة الاتصال';

  @override
  String get notifCallMute => 'كتم';

  @override
  String get notifCallUnmute => 'إلغاء الكتم';

  @override
  String get notifCallEnd => 'إنهاء المكالمة';

  @override
  String get notifFromYourWatch => 'من ساعتك';

  @override
  String get notifLiveOpen => 'فتح';

  @override
  String get notifLiveStop => 'إيقاف';

  @override
  String get notifLiveReview => 'مراجعة';

  @override
  String get notifLiveAllow => 'سماح';

  @override
  String get notifLiveDeny => 'رفض';

  @override
  String get notifLiveNeedsOk => 'بانتظار موافقتك';

  @override
  String get notifLiveNeedsYou => 'بانتظارك';

  @override
  String get notifLiveWorking => 'يعمل';

  @override
  String get notifLiveTakeOver => 'يطلب منك تولي التحكم';

  @override
  String get notifLiveFinished => 'انتهى';

  @override
  String get notifLiveProblem => 'توقف بسبب مشكلة';

  @override
  String get notifLiveBotWorking => 'بوت يعمل الآن';

  @override
  String get notifLiveBotsAtWork => 'بوتات تعمل';

  @override
  String get notifLiveStepOne => 'خطوة واحدة';

  @override
  String notifLiveSteps(int count) {
    return 'الخطوات: $count';
  }

  @override
  String get notifAlarmTitle => 'منبه Casama';

  @override
  String get notifAlarmStop => 'إيقاف';

  @override
  String get widgetIosNeedsYouDescription =>
      'اطلع على البوتات التي تنتظرك، وأجب عن الطلبات البسيطة.';

  @override
  String get widgetIosBotDescription => 'تابع ما يفعله أحد بوتاتك.';

  @override
  String get widgetIosAskDescription =>
      'اسأل بوتًا أو ابدأ مكالمة بضغطة واحدة، مع أفكار للتجربة.';

  @override
  String get widgetIosRoutinesDescription =>
      'اطلع على ما سيعمل تاليًا، وشغل روتينًا الآن.';

  @override
  String get widgetIosTodayDescription =>
      'اجمع يومك في مكان واحد: ما ينتظرك، وما سيعمل تاليًا، ورصيدك.';

  @override
  String get widgetIosBriefDescription => 'اقرأ ما أخبرك به بوتك هذا الصباح.';

  @override
  String get widgetIosLibraryDescription => 'افتح أحدث ما أنشأته بوتاتك.';

  @override
  String get widgetIosTasksDescription =>
      'اطلع على حالة لوحة المهام، مع ما ينتظرك أولًا.';

  @override
  String get widgetIosCreditsDescription =>
      'تحقق من مقدار ما استخدمته من رصيدك.';

  @override
  String get widgetIosInlineDescription => 'اطلع على أهم شيء، فوق الساعة.';

  @override
  String get widgetIosCanvasDescription =>
      'اعرض ما تضعه بوتاتك هنا: آية، أو عدًا تنازليًا، أو سلسلة إنجازات، أو قائمة، أو صورة.';

  @override
  String get widgetMacNeedsYouDescription => 'اطلع على البوتات التي تنتظرك.';

  @override
  String get widgetMacRoutinesDescription => 'اطلع على ما سيعمل تاليًا.';

  @override
  String get widgetAskCasama => 'سؤال Casama';

  @override
  String get widgetControlAskDescription =>
      'فتح «سؤال سريع» مع ظهور لوحة المفاتيح.';

  @override
  String get widgetTalkToBot => 'التحدث مع بوت';

  @override
  String widgetTalkToName(String name) {
    return 'التحدث مع $name';
  }

  @override
  String get widgetControlTalkDescription =>
      'بدء مكالمة صوتية مع البوت الذي تختاره.';

  @override
  String get widgetRunRoutine => 'تشغيل روتين';

  @override
  String get widgetControlRunDescription =>
      'تشغيل الروتين الذي تختاره، دون فتح Casama.';

  @override
  String widgetFallbackAskBot(String bot) {
    return 'اسأل $bot أي شيء';
  }

  @override
  String get widgetFallbackBrief => 'ملخص الصباح';

  @override
  String widgetFallbackFinished(String bot, String title) {
    return 'أنهى $bot: $title';
  }

  @override
  String widgetFallbackAsOf(String time) {
    return 'محدث في $time';
  }

  @override
  String get widgetFallbackNothingNext => 'لا شيء قادم';

  @override
  String widgetFallbackWantsTakeOver(String bot) {
    return 'يريد $bot منك تولي التحكم';
  }

  @override
  String get widgetFallbackDay => 'يوم';

  @override
  String get widgetFallbackDays => 'أيام';

  @override
  String get widgetSampleVerse => 'كفوا واعلموا أني أنا الله.';

  @override
  String get widgetSampleVerseRef => 'مز 46:10';

  @override
  String get widgetSampleVerseShort => 'كفوا واعلموا أني أنا الله. · مز 46:10';

  @override
  String get widgetSampleVerseTiny => 'كفوا واعلموا…';

  @override
  String get widgetSampleCanvasName => 'آية اليوم';

  @override
  String get widgetSampleNeedFlights => 'البحث عن رحلات طيران إلى لشبونة';

  @override
  String get widgetSampleNeedDentist => 'نقل موعد طبيب الأسنان إلى الجمعة؟';

  @override
  String get widgetSampleBotText =>
      'ثلاث رسائل بريد إلكتروني تحتاج إلى رد، وفاتورة Acme متأخرة يومين.';

  @override
  String get widgetSampleStep => 'يقرأ صندوق الوارد';

  @override
  String get widgetSampleRoutineInbox => 'ترتيب صندوق الوارد';

  @override
  String get widgetSampleRoutineBrief => 'ملخص الصباح';

  @override
  String get widgetSampleRoutineWeekly => 'التقرير الأسبوعي';

  @override
  String get widgetSampleWeekdays => 'أيام العمل';

  @override
  String get widgetSampleEveryDay => 'كل يوم';

  @override
  String get widgetSampleFridays => 'كل جمعة الساعة 4:00 م';

  @override
  String get widgetSampleBrief =>
      'ثلاث رسائل بريد إلكتروني تحتاج إلى رد، وفاتورة Acme متأخرة يومين. أمطار من الساعة 3 م، لذا اخرج مبكرًا لموعد الاصطحاب في 4:30. اجتماعك الأول الساعة 10:00 مع دانا.';

  @override
  String get widgetSamplePricing => 'صفحة أسعار الربع الرابع';

  @override
  String get widgetSampleLogoIdeas => 'أفكار للشعار';

  @override
  String get widgetSampleTripPlan => 'خطة الرحلة';

  @override
  String get widgetSampleLaunchPost => 'كتابة مسودة منشور الإطلاق';

  @override
  String get widgetSampleStarterInbox => 'لخص صندوق الوارد';

  @override
  String get widgetSampleStarterFriday => 'خطط ليوم الجمعة';

  @override
  String get widgetSampleWorking => 'يعمل · 2:14';

  @override
  String get widgetSampleCreditsLeft => 'المتبقي: 5.70 US\$';

  @override
  String get widgetSampleSpentToday => 'اليوم: 0.80 US\$';

  @override
  String get widgetSampleMorning =>
      'صباح الخير. لديك اجتماعان اليوم، أولهما الساعة 10:00 مع فريق التصميم. أمطار بعد الساعة 3، لذا خذ معطفًا. تم تأكيد رحلتك إلى لشبونة يوم الجمعة.';

  @override
  String get widgetSampleLisbonPlan => 'خطة رحلة لشبونة';

  @override
  String get widgetSampleAgo => 'ميلو · قبل ساعتين';

  @override
  String get widgetSampleLaunchEmail => 'كتابة مسودة بريد الإطلاق';

  @override
  String get widgetSampleInReviewBy => 'قيد المراجعة · آدا';

  @override
  String get widgetSampleNeedAndroid =>
      'يريد ميلو البحث عن أسعار رحلات الطيران إلى لشبونة';

  @override
  String get widgetSampleUpNextAt => 'التالي · 9:00';

  @override
  String get widgetSampleInMinutes => 'آدا · بعد 18 دقيقة';

  @override
  String get widgetSampleDate => 'الأربعاء، 18 نوفمبر';

  @override
  String get widgetSampleNeedsCount => 'بانتظارك · 1';

  @override
  String get widgetSampleSearchFlights =>
      'البحث عن أسعار رحلات الطيران إلى لشبونة';

  @override
  String get widgetSampleAskAda => 'اسأل آدا';

  @override
  String get widgetSampleAskMilo => 'اسأل ميلو';

  @override
  String get widgetSamplePlanDay => '☀️ خطط ليومي';

  @override
  String get widgetSampleWhatsNew => '✉️ ما الجديد في صندوق الوارد؟';

  @override
  String get widgetAndroidBotDescription => 'تابع ما يفعله البوت الآن';

  @override
  String get widgetAndroidTodayDescription =>
      'اجمع يومك كله مع بوتاتك في مكان واحد';

  @override
  String get widgetAndroidBriefDescription => 'اقرأ ملخص الصباح بنظرة سريعة';

  @override
  String get widgetAndroidLibraryDescription => 'افتح أحدث ما أنشأته بوتاتك';

  @override
  String get widgetAndroidTasksDescription => 'تابع حالة لوحة المهام';

  @override
  String get widgetAndroidCreditsDescription => 'تحقق من مقدار ما استخدمته';

  @override
  String get widgetAndroidCanvasDescription =>
      'اعرض ما تضعه بوتاتك هنا، من آية إلى عد تنازلي';

  @override
  String get widgetConfigBotTitle => 'اختيار بوت';

  @override
  String get widgetConfigRoutinesTitle => 'اختيار الإجراءات الروتينية';

  @override
  String get widgetConfigRoutinesHint =>
      'اختر حتى أربعة، من الإجراءات التي تشغلها يدويًا';

  @override
  String get widgetConfigAutomatic => 'تلقائي';

  @override
  String get widgetConfigAutomaticHint => 'عمليات التشغيل التالية لكل بوتاتك';

  @override
  String get widgetConfigDone => 'تم';

  @override
  String get widgetConfigSignedOutTitle => 'لا شيء للاختيار بعد';

  @override
  String get widgetConfigSignedOut =>
      'افتح Casama وسجل الدخول، ثم اختر من هنا.';

  @override
  String get widgetConfigCanvasTitle => 'اختيار لوحة';

  @override
  String get widgetConfigCanvasAutomaticHint => 'آخر لوحة عينها بوت';

  @override
  String get widgetConfigCanvasNone =>
      'لا توجد لوحات بعد. اطلب من بوت أن يضع شيئًا هنا.';

  @override
  String get iosUsageTracking =>
      'إذا سمحت بذلك، يخبر Casama شركة Meta عندما تثبت التطبيق أو تنشئ حسابًا أو تشترك بعد مشاهدة إعلان عن Casama على Facebook أو Instagram، لنعرف الإعلانات الفعالة. لا يعرض Casama إعلانات أبدًا، ولا يشارك دردشاتك أو ملفاتك أبدًا.';

  @override
  String get iosUsageContacts =>
      'يمكن لبوتاتك البحث عن الأشخاص الذين تعرفهم، فقط عند تفعيل «جهات الاتصال» في «ربط الجهاز».';

  @override
  String get iosUsagePhotoLibrary =>
      'يفتح Casama مكتبة الصور عندما تختار صورة لإرسالها إلى بوت أو لملفك الشخصي.';

  @override
  String get iosUsageLocationAlways =>
      'يتيح إعلام بوتاتك عند وصولك إلى أماكنك المسماة أو مغادرتها، حتى عندما يكون Casama مغلقًا. لا يُشارك سوى اسم المكان والوقت، ولا يُشارك مسارك أبدًا.';

  @override
  String get iosUsageLocationWhenInUse =>
      'يتيح حفظ الأماكن التي تسميها، مثل المنزل أو العمل، ويسمح لبوتاتك بتذكيرك بوقت الانطلاق إلى موعدك التالي. لا يُستخدم إلا إذا فعلت «الأماكن» في «ربط الجهاز».';

  @override
  String get iosUsageCamera =>
      'يستخدم Casama الكاميرا عندما تلتقط صورة لإرسالها إلى بوت أو لملفك الشخصي.';

  @override
  String get iosUsageCalendars =>
      'يمكن لبوتاتك الإجابة عن أسئلة حول جدولك وإضافة أحداث، فقط عند تفعيل «التقويم» في «ربط الجهاز».';

  @override
  String get iosUsageSpeech =>
      'عندما يتعذر الوصول إلى خدمة الإملاء في Casama، تحول ميزة التعرف على الكلام في جهازك ما تقوله إلى نص.';

  @override
  String get iosUsageAlarmKit =>
      'يمكن لبوتاتك ضبط منبهات ومؤقتات ترن حتى في الوضع الصامت، فقط عند منح إذن «المنبهات» في «ربط الجهاز».';

  @override
  String get iosUsageHomeKit =>
      'يمكن لبوتاتك التحقق من منزلك في HomeKit والتحكم فيه عند منح إذن «ملحقات المنزل» في «ربط الجهاز»، وتطلب أي تغييرات موافقتك أولًا دائمًا.';

  @override
  String get iosUsageMicrophone =>
      'يستخدم Casama الميكروفون للإملاء والمكالمات المباشرة مع بوتاتك. ولا يُرسل صوتك إلى مزودي الذكاء الاصطناعي للرد عليك إلا بعد موافقتك: Google Gemini للمكالمات، وOpenAI لتحويل الإملاء إلى نص.';

  @override
  String get iosUsageHealthUpdate =>
      'يقرأ Casama بيانات Apple Health فقط، ولا يكتب فيها أبدًا.';

  @override
  String get iosUsageFaceId =>
      'يستخدم Casama ميزة Face ID لفتح التطبيق عند تفعيل قفل التطبيق، ولتأكيد الإجراءات الخطرة.';

  @override
  String get iosUsageHealthShare =>
      'يمكن لبوتاتك الاطلاع على ملخصات يومية لنومك ونشاطك وتمارينك وقلبك من Apple Health، فقط عند تفعيل Apple Health في «ربط الجهاز». لا يكتب Casama في Apple Health أبدًا ولا يستخدمها للإعلانات أبدًا.';

  @override
  String get iosUsageWatchMicrophone =>
      'يسجل Casama صوتك عندما تسأل بوتًا عن شيء ويرسله إلى خادم Casama الخاص بك، حيث يحوله مزود ذكاء اصطناعي (OpenAI على Casama Cloud) إلى نص لبوتك.';

  @override
  String get macUsageContacts =>
      'يمكن لبوتاتك البحث عن الأشخاص الذين تعرفهم، فقط عند تفعيل «جهات الاتصال» في «ربط الجهاز».';

  @override
  String get macUsageSpeech =>
      'عندما يتعذر الوصول إلى خدمة الإملاء في Casama، تحول ميزة التعرف على الكلام في جهازك ما تقوله إلى نص.';

  @override
  String get macUsageMicrophone =>
      'يستخدم Casama الميكروفون للإملاء والمكالمات المباشرة مع بوتاتك. ولا يُرسل صوتك إلى مزودي الذكاء الاصطناعي للرد عليك إلا بعد موافقتك: Google Gemini للمكالمات، وOpenAI لتحويل الإملاء إلى نص.';

  @override
  String get macUsageAppleEvents =>
      'تقرأ ميزة «سؤال سريع» عنوان النافذة الأمامية وعلامة التبويب الحالية في متصفحك، فقط عند الضغط على الاختصار.';

  @override
  String get nativeNameFileProvider => 'أجهزة كمبيوتر Casama';

  @override
  String get nativeNameNotifications => 'إشعارات Casama';

  @override
  String get nativeNameSafari => 'Casama لمتصفح Safari';

  @override
  String get nativeNameAskCasama => 'سؤال Casama';

  @override
  String get nativeComputer => 'كمبيوتر';

  @override
  String get nativeSafariSignInIos =>
      'افتح Casama على هذا الجهاز <- «الإعدادات» <- «تسجيل الدخول على جهاز آخر»، أو الصق رابط تسجيل الدخول أدناه.';

  @override
  String get nativeSafariSignInMac =>
      'افتح Casama على جهاز Mac هذا <- «الإعدادات» <- «تسجيل الدخول على جهاز آخر»، أو الصق رابط تسجيل الدخول أدناه.';

  @override
  String get linuxDesktopComment => 'بوتات تنجز العمل، على كل شاشة تملكها';

  @override
  String get linuxDesktopKeywords => 'ذكاء اصطناعي;مساعد;بوت;دردشة;AI;agent;';

  @override
  String macMenuAbout(String appName) {
    return 'حول $appName';
  }

  @override
  String get macMenuPreferences => 'تفضيلات…';

  @override
  String get macMenuServices => 'الخدمات';

  @override
  String macMenuHide(String appName) {
    return 'إخفاء $appName';
  }

  @override
  String get macMenuHideOthers => 'إخفاء الآخرين';

  @override
  String get macMenuShowAll => 'إظهار الكل';

  @override
  String macMenuQuit(String appName) {
    return 'إنهاء $appName';
  }

  @override
  String get macMenuEdit => 'تحرير';

  @override
  String get macMenuUndo => 'تراجع';

  @override
  String get macMenuRedo => 'إعادة';

  @override
  String get macMenuCut => 'قص';

  @override
  String get macMenuCopy => 'نسخ';

  @override
  String get macMenuPaste => 'لصق';

  @override
  String get macMenuPasteAndMatchStyle => 'لصق ومطابقة النمط';

  @override
  String get macMenuDelete => 'حذف';

  @override
  String get macMenuSelectAll => 'تحديد الكل';

  @override
  String get macMenuFind => 'بحث';

  @override
  String get macMenuFindEllipsis => 'بحث…';

  @override
  String get macMenuFindAndReplace => 'بحث واستبدال…';

  @override
  String get macMenuFindNext => 'بحث عن التالي';

  @override
  String get macMenuFindPrevious => 'بحث عن السابق';

  @override
  String get macMenuUseSelectionForFind => 'استخدام التحديد للبحث';

  @override
  String get macMenuJumpToSelection => 'الانتقال إلى التحديد';

  @override
  String get macMenuSpellingAndGrammar => 'التدقيق الإملائي والنحوي';

  @override
  String get macMenuSpelling => 'التدقيق الإملائي';

  @override
  String get macMenuShowSpelling => 'إظهار التدقيق الإملائي والنحوي';

  @override
  String get macMenuCheckDocumentNow => 'تدقيق المستند الآن';

  @override
  String get macMenuCheckSpellingWhileTyping => 'تدقيق الإملاء أثناء الكتابة';

  @override
  String get macMenuCheckGrammar => 'تدقيق القواعد مع الإملاء';

  @override
  String get macMenuCorrectSpelling => 'تصحيح الإملاء تلقائيًا';

  @override
  String get macMenuSubstitutions => 'الاستبدالات';

  @override
  String get macMenuShowSubstitutions => 'إظهار الاستبدالات';

  @override
  String get macMenuSmartCopyPaste => 'النسخ/اللصق الذكي';

  @override
  String get macMenuSmartQuotes => 'علامات الاقتباس الذكية';

  @override
  String get macMenuSmartDashes => 'الشرطات الذكية';

  @override
  String get macMenuSmartLinks => 'الروابط الذكية';

  @override
  String get macMenuDataDetectors => 'كاشفات البيانات';

  @override
  String get macMenuTextReplacement => 'استبدال النص';

  @override
  String get macMenuTransformations => 'التحويلات';

  @override
  String get macMenuMakeUpperCase => 'تحويل إلى أحرف كبيرة';

  @override
  String get macMenuMakeLowerCase => 'تحويل إلى أحرف صغيرة';

  @override
  String get macMenuCapitalize => 'كتابة الأحرف الأولى بأحرف كبيرة';

  @override
  String get macMenuSpeech => 'الكلام';

  @override
  String get macMenuStartSpeaking => 'بدء التحدث';

  @override
  String get macMenuStopSpeaking => 'إيقاف التحدث';

  @override
  String get macMenuView => 'عرض';

  @override
  String get macMenuEnterFullScreen => 'الدخول إلى ملء الشاشة';

  @override
  String get macMenuWindow => 'نافذة';

  @override
  String get macMenuMinimize => 'تصغير';

  @override
  String get macMenuZoom => 'تكبير/تصغير';

  @override
  String get macMenuBringAllToFront => 'إحضار الكل إلى المقدمة';

  @override
  String get macMenuHelp => 'مساعدة';

  @override
  String get macMenuCheckForUpdates => 'التحقق من وجود تحديثات…';

  @override
  String get macMenuSettings => 'الإعدادات…';

  @override
  String get macMenuFile => 'ملف';

  @override
  String get macMenuNewChat => 'دردشة جديدة';

  @override
  String get macMenuNewBot => 'بوت جديد…';

  @override
  String get macMenuQuickAsk => 'سؤال سريع';

  @override
  String get macMenuSearch => 'بحث…';

  @override
  String get macMenuCloseWindow => 'إغلاق النافذة';

  @override
  String get macMenuGo => 'انتقال';

  @override
  String get macMenuBots => 'البوتات';

  @override
  String get macMenuInbox => 'صندوق الوارد';

  @override
  String get macMenuBoard => 'لوحة المهام';

  @override
  String get macMenuComputer => 'الكمبيوتر';

  @override
  String get macMenuPages => 'الصفحات';

  @override
  String get macMenuCasamaHelp => 'مساعدة Casama';

  @override
  String get macMenuSendFeedback => 'إرسال ملاحظات…';

  @override
  String get siriBot => 'بوت';

  @override
  String get siriRoutine => 'روتين';

  @override
  String get siriRoutines => 'الإجراءات الروتينية';

  @override
  String get siriCanvas => 'لوحة';

  @override
  String get siriAutomatic => 'تلقائي';

  @override
  String get siriAutomaticSubtitle => 'آخر ما عينه بوت';

  @override
  String get siriChooseCanvas => 'اختيار لوحة';

  @override
  String get siriChooseCanvasDescription =>
      'عرض آخر ما عينه بوت، أو لوحة واحدة.';

  @override
  String get siriChooseBot => 'اختيار بوت';

  @override
  String get siriChooseBotDescription => 'اختيار البوت الذي تعرضه هذه الأداة.';

  @override
  String get siriChooseRoutines => 'اختيار الإجراءات الروتينية';

  @override
  String get siriChooseRoutinesDescription =>
      'عرض عمليات التشغيل التالية، أو ما يصل إلى أربعة إجراءات روتينية تختارها.';

  @override
  String get siriOpenCasama => 'فتح Casama';

  @override
  String get siriWhere => 'الوجهة';

  @override
  String get siriTalkToBot => 'التحدث مع بوت';

  @override
  String get siriTalkToBotDescription =>
      'يبدأ مكالمة صوتية مع البوت الذي تختاره.';

  @override
  String get siriRunRoutine => 'تشغيل روتين';

  @override
  String get siriRunRoutineControlDescription =>
      'يشغل الروتين الذي تختاره، دون فتح Casama.';

  @override
  String get siriCallAction => 'إجراء المكالمة';

  @override
  String get siriAction => 'الإجراء';

  @override
  String get siriStopBot => 'إيقاف البوت';

  @override
  String get siriRun => 'عملية التشغيل';

  @override
  String get siriAnswerRequest => 'الرد على طلب بوت';

  @override
  String get siriRequest => 'الطلب';

  @override
  String get siriAllow => 'سماح';

  @override
  String get siriFromWidget => 'من أداة';

  @override
  String get siriRunRoutineNow => 'تشغيل روتين الآن';

  @override
  String get siriAcceptSuggestion => 'تنفيذ ما يقترحه بوت';

  @override
  String get siriSuggestion => 'الاقتراح';

  @override
  String get siriBotStatusDescription => 'حالة البوت وما يفعله';

  @override
  String get siriNextRoutineDescription => 'الروتين التالي وموعد تشغيله';

  @override
  String get siriAskCasama => 'سؤال Casama';

  @override
  String get siriAskVoiceDescription => 'سؤال بوت عن شيء بالصوت';

  @override
  String get siriWhatWaiting => 'ما ينتظر موافقتك';

  @override
  String get siriAsk => 'سؤال';

  @override
  String get siriShortNeedsYou => 'بانتظارك';

  @override
  String get siriOpeningToFinish => 'جارٍ فتح Casama لإكمال المهمة.';

  @override
  String get siriName => 'الاسم';

  @override
  String get siriTitle => 'العنوان';

  @override
  String get siriChat => 'دردشة';

  @override
  String get siriBotSubtitle =>
      'بوت في Casama، زميل بالذكاء الاصطناعي تتحدث معه';

  @override
  String siriRoutineSubtitle(String bot) {
    return 'روتين يشغله $bot في Casama';
  }

  @override
  String siriChatSubtitle(String bot) {
    return 'دردشة مع $bot في Casama';
  }

  @override
  String get siriBotInCasama => 'بوت في Casama';

  @override
  String siriRoutineDot(String bot) {
    return 'روتين · $bot';
  }

  @override
  String siriChatWith(String bot) {
    return 'الدردشة مع $bot';
  }

  @override
  String get siriKeywordBot => 'بوت';

  @override
  String get siriKeywordRoutine => 'روتين';

  @override
  String get siriKeywordChat => 'دردشة';

  @override
  String get siriAskBot => 'سؤال بوت';

  @override
  String get siriAskBotDescription =>
      'يرسل سؤالًا إلى أحد بوتات الذكاء الاصطناعي لديك في Casama في دردشة جديدة ويقرأ الرد. إذا لم تحدد بوتًا، يجيب آخر بوت تحدثت معه.';

  @override
  String get siriCategoryBots => 'البوتات';

  @override
  String get siriAskBotParamDescription =>
      'البوت الذي تريد سؤاله. اتركه فارغًا لسؤال آخر بوت تحدثت معه.';

  @override
  String get siriQuestion => 'السؤال';

  @override
  String get siriQuestionDescription => 'ما تريد سؤال البوت عنه، بكلماتك.';

  @override
  String get siriWhatShouldIAsk => 'ماذا أسأل؟';

  @override
  String siriSummaryAskBot(String bot, String question) {
    return 'اسأل $bot $question';
  }

  @override
  String get siriRestOnScreen => 'البقية على الشاشة.';

  @override
  String get siriRestOnScreenEllipsis => '… البقية على الشاشة.';

  @override
  String get siriRunRoutineDescription =>
      'يشغل الآن أحد الإجراءات الروتينية لبوتاتك في Casama. تصل النتيجة إلى التطبيق وكإشعار، كما يحدث عندما يعمل الروتين من تلقاء نفسه.';

  @override
  String get siriRoutineParamDescription => 'الروتين الذي تريد تشغيله الآن.';

  @override
  String siriSummaryRun(String routine) {
    return 'تشغيل $routine';
  }

  @override
  String get siriWhatNeedsMe => 'ما ينتظرني';

  @override
  String get siriWhatNeedsMeDescription =>
      'يخبرك بعدد الأمور التي تنتظرك في Casama: طلب بوت لموافقتك، أو تولي التحكم، أو اقتراح. أجب عنها في التطبيق.';

  @override
  String get siriOpenBot => 'فتح بوت';

  @override
  String get siriOpenBotDescription => 'يفتح دردشتك مع أحد بوتاتك في Casama.';

  @override
  String get siriOpenBotPersonDescription => 'يفتح دردشة بوت في Casama.';

  @override
  String get siriOpenChat => 'فتح دردشة';

  @override
  String get siriOpenChatDescription => 'يفتح إحدى دردشاتك مع بوت في Casama.';

  @override
  String get siriOpenRoutine => 'فتح بوت الروتين';

  @override
  String get siriOpenRoutineDescription =>
      'يفتح البوت الذي يشغل أحد إجراءاتك الروتينية في Casama.';

  @override
  String get siriTalkDescription =>
      'يفتح الوضع الصوتي مع أحد بوتاتك في Casama. متاح على زر الإجراءات.';

  @override
  String get siriAskGetReply => 'سؤال بوت والحصول على الرد';

  @override
  String get siriAskGetReplyDescription =>
      'يرسل سؤالًا إلى بوت في Casama ويعيد نص رده لاستخدامه في سلسلة إجراءات في الاختصارات.';

  @override
  String get siriGetLastReply => 'الحصول على آخر رد';

  @override
  String get siriGetLastReplyDescription =>
      'يعيد نص آخر رد من دردشة بوت في Casama.';

  @override
  String get siriStartComputer => 'تشغيل كمبيوتر';

  @override
  String get siriStartComputerDescription => 'يشغل كمبيوتر Casama بعد التأكيد.';

  @override
  String get siriComputerName => 'اسم الكمبيوتر';

  @override
  String get siriYourComputer => 'كمبيوتر Casama الخاص بك';

  @override
  String siriStartConfirm(String computer) {
    return 'تشغيل $computer؟';
  }

  @override
  String get siriOpenToStartComputer =>
      'افتح Casama لتشغيل الكمبيوتر الخاص بك.';

  @override
  String get siriFocusTitle => 'ضبط عامل تصفية التركيز في Casama';

  @override
  String get siriFocusDescription =>
      'عرض البوتات المختارة فقط، مع خيار تعليق رسائل المتابعة الاستباقية أثناء تفعيل وضع التركيز هذا.';

  @override
  String get siriFocusBots => 'البوتات المعروضة';

  @override
  String get siriFocusHold => 'تعليق رسائل المتابعة الاستباقية';

  @override
  String get siriFocusShowOne => 'عرض بوت واحد';

  @override
  String siriFocusShowMany(int count) {
    return 'عرض $count من البوتات';
  }

  @override
  String get siriFocusHoldCheckIns => 'تعليق رسائل المتابعة';

  @override
  String get siriFocusAllowCheckIns => 'السماح برسائل المتابعة';

  @override
  String get siriFocusAllBots => 'كل البوتات';

  @override
  String get siriFocusAllVisible => 'كل البوتات ظاهرة';

  @override
  String get siriToolAsk => 'سؤال بوت في Casama';

  @override
  String get siriToolAskDescription =>
      'اطرح سؤالًا على أحد بوتات الشخص في Casama وأعد رده.';

  @override
  String get siriCategoryAssistants => 'المساعدون';

  @override
  String get siriToolBotDescription => 'بوت Casama الذي سيُسأل.';

  @override
  String get siriToolQuestionDescription => 'ما سيُسأل عنه البوت.';

  @override
  String get siriToolRun => 'تشغيل روتين في Casama';

  @override
  String get siriToolRunDescription =>
      'شغل روتينًا محفوظًا في Casama بعد التأكيد مع الشخص.';

  @override
  String get siriCategoryAutomation => 'الأتمتة';

  @override
  String get siriToolRoutineDescription => 'الروتين المراد تشغيله.';

  @override
  String siriRunWithConfirm(String routine, String bot) {
    return 'تشغيل $routine مع $bot؟';
  }

  @override
  String get siriToolNeeds => 'ما ينتظرني في Casama';

  @override
  String get siriToolNeedsDescription =>
      'تحقق من عدد الموافقات أو طلبات تولي التحكم أو الاقتراحات التي تنتظر في Casama.';

  @override
  String get siriOpenToCheck => 'افتح Casama لمعرفة ما ينتظرك.';

  @override
  String get siriToolStop => 'إيقاف بوت في Casama';

  @override
  String get siriToolStopDescription =>
      'أوقف بوتًا ينفذ مهمة حاليًا في Casama.';

  @override
  String get siriToolStopBotDescription => 'البوت المراد إيقافه.';

  @override
  String siriStoppedBot(String bot) {
    return 'تم إيقاف $bot.';
  }

  @override
  String get siriToolCall => 'الاتصال ببوت في Casama';

  @override
  String get siriToolCallDescription =>
      'افتح Casama وابدأ مكالمة صوتية مباشرة مع البوت المختار.';

  @override
  String get siriCategoryCommunication => 'التواصل';

  @override
  String get siriToolCallBotDescription => 'البوت المراد الاتصال به.';

  @override
  String siriCalling(String bot) {
    return 'جارٍ الاتصال بالبوت $bot.';
  }

  @override
  String siriBotIn(String app) {
    return 'بوت في $app';
  }

  @override
  String get siriMe => 'أنا';

  @override
  String get siriABot => 'بوت';

  @override
  String get siriFavorited => 'مفضل';

  @override
  String siriSentTo(String bot) {
    return 'تم الإرسال إلى $bot';
  }

  @override
  String get siriMessage => 'رسالة';

  @override
  String get siriNone => 'لا شيء';

  @override
  String get siriErrorOneBot => 'يرسل Casama إلى بوت واحد في كل مرة. أي بوت؟';

  @override
  String get siriErrorTextOnly =>
      'يمكن إرسال النصوص فقط إلى البوت عبر Siri. أضف الملفات والصور والأماكن في Casama.';

  @override
  String get siriErrorNoBot => 'لم أتمكن من العثور على هذا البوت في Casama.';

  @override
  String get siriWhatShouldISend => 'ماذا أرسل؟';

  @override
  String get siriAskCasamaBot => 'سؤال بوت Casama';

  @override
  String siriAskName(String bot) {
    return 'سؤال $bot';
  }

  @override
  String get siriAskAboutThis => 'سؤال Casama عن هذا';

  @override
  String siriPhraseAsk(String app) {
    return 'اسأل $app';
  }

  @override
  String siriPhraseAskBotIn(String app) {
    return 'اسأل بوتًا في $app';
  }

  @override
  String siriPhraseAskNamed(String bot, String app) {
    return 'اسأل $bot في $app';
  }

  @override
  String siriPhraseTalkIn(String app) {
    return 'تحدث مع بوت في $app';
  }

  @override
  String siriPhraseTalkNamed(String bot, String app) {
    return 'تحدث مع $bot في $app';
  }

  @override
  String siriPhraseRunIn(String app) {
    return 'شغل روتينًا في $app';
  }

  @override
  String siriPhraseRunNamed(String routine, String app) {
    return 'شغل $routine في $app';
  }

  @override
  String siriPhraseNeedsIn(String app) {
    return 'ما الذي ينتظرني في $app';
  }

  @override
  String siriPhraseWaitingIn(String app) {
    return 'ما الذي ينتظر في $app';
  }

  @override
  String siriPhraseAskSomething(String app) {
    return 'اسأل $app عن شيء';
  }

  @override
  String siriPhraseRunMy(String routine, String app) {
    return 'شغل $routine الخاص بي في $app';
  }

  @override
  String get siriABotSubject => 'أحد البوتات';

  @override
  String siriBotNeedsOk(String bot) {
    return 'يحتاج $bot إلى موافقتك.';
  }

  @override
  String siriBotNeedsTakeOver(String bot) {
    return 'يحتاج $bot إلى أن تتولى التحكم.';
  }

  @override
  String siriBotHasSuggestion(String bot) {
    return 'لدى $bot اقتراح.';
  }

  @override
  String siriBotNeedsYouLine(String bot) {
    return 'يحتاج $bot إليك.';
  }

  @override
  String get siriOneThingNeedsYou => 'هناك أمر واحد بانتظارك.';

  @override
  String siriCountThingsNeedYou(int count) {
    return 'عدد الأمور التي تنتظرك: $count.';
  }

  @override
  String get siriUnlockPhone => 'افتح قفل هاتفك وأعد المحاولة.';

  @override
  String get siriGeminiOff =>
      'تم إيقاف Gemini لتطبيق Casama على هذا الهاتف («Casama ← الإعدادات ← الخصوصية»).';

  @override
  String get suggestionActionTurnOn => 'تفعيل';

  @override
  String suggestionActionRemindMe(String date) {
    return 'التذكير $date';
  }

  @override
  String get suggestionActionPickTime => 'اختيار وقت';

  @override
  String get suggestionActionPutAwayAll => 'وضع الكل جانبًا';

  @override
  String suggestionActionPutAwayAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وضع $count فكرة جانبًا',
      many: 'وضع $count فكرة جانبًا',
      few: 'وضع $count أفكار جانبًا',
      two: 'وضع الفكرتين جانبًا',
      one: 'وضع فكرة واحدة جانبًا',
      zero: 'وضع الأفكار جانبًا',
    );
    return '$_temp0';
  }

  @override
  String get suggestionActionOpen => 'فتح';

  @override
  String get suggestionActionGotIt => 'حسنًا';

  @override
  String get suggestionActionLater => 'لاحقًا';

  @override
  String get suggestionActionSomethingElse => 'شيء آخر';

  @override
  String get suggestionTurnedOn => 'تم التفعيل';

  @override
  String suggestionReminderSet(String date) {
    return 'تم ضبط التذكير في $date';
  }

  @override
  String get suggestionSnoozed => 'تم الحفظ لوقت لاحق';

  @override
  String get suggestionSnoozedExpired => 'وُضع جانبًا – تم تأجيله مرتين';

  @override
  String suggestionPutAwayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم وضع $count فكرة جانبًا',
      many: 'تم وضع $count فكرة جانبًا',
      few: 'تم وضع $count أفكار جانبًا',
      two: 'تم وضع فكرتين جانبًا',
      one: 'تم وضع فكرة واحدة جانبًا',
      zero: 'لم توضع أي فكرة جانبًا',
    );
    return '$_temp0';
  }

  @override
  String get suggestionUndo => 'تراجع';

  @override
  String get suggestionLaterTomorrow => 'صباح الغد';

  @override
  String get suggestionLaterEvening => 'هذا المساء';

  @override
  String get suggestionLaterNextWeek => 'الأسبوع القادم';

  @override
  String suggestionMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فكرة أخرى بالانتظار',
      many: '$count فكرة أخرى بالانتظار',
      few: '$count أفكار أخرى بالانتظار',
      two: 'فكرتان أخريان بالانتظار',
      one: 'فكرة أخرى بالانتظار',
      zero: 'لا أفكار أخرى بالانتظار',
    );
    return '$_temp0';
  }

  @override
  String botIdeasGrouped(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count فكرة',
      many: '$name · $count فكرة',
      few: '$name · $count أفكار',
      two: '$name · فكرتان',
      one: '$name · فكرة واحدة',
      zero: '$name · لا أفكار',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutine(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count نتيجة روتين اليوم',
      many: '$name · $count نتيجة روتين اليوم',
      few: '$name · $count نتائج روتين اليوم',
      two: '$name · نتيجتا روتين اليوم',
      one: '$name · نتيجة روتين واحدة اليوم',
      zero: '$name · لا نتائج روتين اليوم',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNotice(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count تحديث اليوم',
      many: '$name · $count تحديثًا اليوم',
      few: '$name · $count تحديثات اليوم',
      two: '$name · تحديثان اليوم',
      one: '$name · تحديث واحد اليوم',
      zero: '$name · لا تحديثات اليوم',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutinePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة روتين اليوم',
      many: '$count نتيجة روتين اليوم',
      few: '$count نتائج روتين اليوم',
      two: 'نتيجتا روتين اليوم',
      one: 'نتيجة روتين واحدة اليوم',
      zero: 'لا نتائج روتين اليوم',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNoticePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تحديث اليوم',
      many: '$count تحديثًا اليوم',
      few: '$count تحديثات اليوم',
      two: 'تحديثان اليوم',
      one: 'تحديث واحد اليوم',
      zero: 'لا تحديثات اليوم',
    );
    return '$_temp0';
  }

  @override
  String briefSinceYesterday(String summary) {
    return 'منذ أمس: $summary';
  }

  @override
  String briefSincePages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحة',
      many: '$count صفحة',
      few: '$count صفحات',
      two: 'صفحتان',
      one: 'صفحة واحدة',
      zero: 'لا صفحات',
    );
    return '$_temp0';
  }

  @override
  String briefSinceRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة روتين',
      many: '$count نتيجة روتين',
      few: '$count نتائج روتين',
      two: 'نتيجتا روتين',
      one: 'نتيجة روتين واحدة',
      zero: 'لا نتائج روتين',
    );
    return '$_temp0';
  }

  @override
  String briefSinceUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تحديث',
      many: '$count تحديثًا',
      few: '$count تحديثات',
      two: 'تحديثان',
      one: 'تحديث واحد',
      zero: 'لا تحديثات',
    );
    return '$_temp0';
  }

  @override
  String get notifTurnOn => 'تفعيل';

  @override
  String get notifOpen => 'فتح';

  @override
  String get notifGotIt => 'حسنًا';

  @override
  String get notifRemindMe => 'تذكير';

  @override
  String get notifLater => 'لاحقًا';

  @override
  String get notifBrowserChannel => 'مهام المتصفح';

  @override
  String notifBrowserUsing(String bot) {
    return 'يستخدم $bot متصفحك';
  }

  @override
  String notifBrowserUsingSite(String bot, String site) {
    return 'يستخدم $bot متصفحك · $site';
  }

  @override
  String get notifBrowserPausedBattery => 'متوقف مؤقتًا لتوفير البطارية';

  @override
  String get notifBrowserPaused => 'توقفت مهمة المتصفح مؤقتًا';

  @override
  String get notifBrowserCarryOn => 'افتح Casama للمتابعة.';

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
  String get watchTurnOn => 'تفعيل';

  @override
  String get watchGotIt => 'حسنًا';

  @override
  String get watchRemindMe => 'تذكير';

  @override
  String get watchLater => 'لاحقًا';

  @override
  String get watchOpen => 'فتح';

  @override
  String get costModeLabel => 'عرض التكلفة';

  @override
  String get costModePaid => 'مدفوع';

  @override
  String get costModeEstimated => 'تقديري';

  @override
  String get costPaid => 'المدفوع';

  @override
  String get costEstimatedTitle => 'التقديري';

  @override
  String get costMarginListPrices => 'الهامش بأسعار القائمة';

  @override
  String get costFreePlan => 'الخطة المجانية';

  @override
  String costFreePlanCalls(String count) {
    return 'الخطة المجانية · الاستدعاءات: $count';
  }

  @override
  String costCapUsage(String used, String limit, String unit) {
    return '$used / $limit $unit';
  }

  @override
  String get costShareOfOwnServers => 'حصة الخوادم الخاصة';

  @override
  String costIncludedCredit(String amount) {
    return 'مشمول $amount شهريًا';
  }

  @override
  String costAtListPrices(String amount) {
    return '$amount بأسعار القائمة';
  }

  @override
  String costEmptyPaidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'لم يُدفع شيء خلال $days يوم',
      many: 'لم يُدفع شيء خلال $days يومًا',
      few: 'لم يُدفع شيء خلال $days أيام',
      two: 'لم يُدفع شيء في هذين اليومين',
      one: 'لم يُدفع شيء في هذا اليوم',
      zero: 'لم يُدفع شيء',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyPaidRange => 'لم يُدفع شيء في هذه الأيام';

  @override
  String get costEmptyPaidFiltered => 'لم يُدفع شيء يطابق عوامل التصفية هذه';

  @override
  String costSpokenPaid(String amount) {
    return 'المدفوع $amount';
  }

  @override
  String costSpokenEstimated(String amount) {
    return 'التقديري $amount';
  }

  @override
  String costSpendCardPaidSemantics(
    String paid,
    String charged,
    String margin,
  ) {
    return 'الإنفاق في آخر 30 يومًا: المدفوع $paid، المحصل $charged، الهامش بأسعار القائمة $margin';
  }

  @override
  String get costTabConsumables => 'المستهلكات';

  @override
  String get costTabFixed => 'التكاليف الثابتة';

  @override
  String get costSectionLabel => 'نوع التكلفة';

  @override
  String get costCurrencyLabel => 'العملة';

  @override
  String get costCurrencyUsd => 'USD';

  @override
  String get costCurrencyPhp => 'PHP';

  @override
  String costFxRateNote(String rate, String date) {
    return 'محول من USD بسعر 1 USD = ₱$rate ($date).';
  }

  @override
  String costFxRateFallback(String rate) {
    return 'محول من USD بسعر 1 USD = ₱$rate (سعر تقديري).';
  }

  @override
  String get costFixedMonthlyTotal => 'الإجمالي الشهري';

  @override
  String get costFixedYearlyTotal => 'الإجمالي السنوي';

  @override
  String get costFixedSubscriptions => 'الاشتراكات';

  @override
  String get costFixedNextRenewal => 'التجديد التالي';

  @override
  String get costFixedSummary => 'الاشتراكات والتجديدات المتكررة';

  @override
  String get costFixedCycleMonthly => 'شهري';

  @override
  String get costFixedCycleQuarterly => 'ربع سنوي';

  @override
  String get costFixedCycleYearly => 'سنوي';

  @override
  String costFixedCycleMonths(int months) {
    return 'كل $months أشهر';
  }

  @override
  String costFixedPerMonth(String amount) {
    return '$amount/شهر';
  }

  @override
  String costFixedPerYear(String amount) {
    return '$amount/سنة';
  }

  @override
  String costFixedPerPeriod(String amount, int months) {
    return '$amount / $months أشهر';
  }

  @override
  String costFixedRenewsOn(String date) {
    return 'يتجدد في $date';
  }

  @override
  String get costFixedNoPrice => 'لم يُحدد السعر';

  @override
  String costFixedUnpricedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بلا سعر',
      many: '$count بلا سعر',
      few: '$count بلا سعر',
      two: 'اثنان بلا سعر',
      one: 'واحد بلا سعر',
      zero: 'لا شيء بلا سعر',
    );
    return '$_temp0';
  }

  @override
  String get costFixedColService => 'الخدمة';

  @override
  String get costFixedColPeriod => 'فترة الفوترة';

  @override
  String get costFixedColRenews => 'التجديد التالي';

  @override
  String get costFixedColAmount => 'المبلغ';

  @override
  String get costFixedEmpty =>
      'لم تُضبط أي اشتراكات ثابتة بعد. أضف أسعار التجديد في «المزودون».';

  @override
  String get costFixedNote =>
      'تُدار الاشتراكات الثابتة في «المزودون» وتُفصل عن الإنفاق اليومي على المستهلكات.';

  @override
  String get vendorBillingFree => 'خطة مجانية';

  @override
  String get vendorBillingMetered => 'مقيس';

  @override
  String get vendorBillingFreeHelp =>
      'يتوقف الاستخدام عند الحد، ويُحسب المدفوع منه \$0.';

  @override
  String get vendorBillingMeteredHelp => 'يُدفع الاستخدام بتكلفته المسجلة.';

  @override
  String get vendorIncludedUsd => 'الرصيد الشهري المشمول (USD)';

  @override
  String get vendorIncludedUsdHelp =>
      'يُحسب الاستخدام حتى هذا المبلغ في كل شهر ميلادي على أن المدفوع منه \$0.';

  @override
  String upgradePromptIncludedIn(String plan) {
    return 'مشمول في خطة $plan وما فوقها.';
  }

  @override
  String get upgradePromptBotsTitle => 'تحتاج إلى مزيد من البوتات؟';

  @override
  String upgradePromptBotsBody(int count) {
    return 'حد خطتك الحالية من البوتات: $count. يمكنك الترقية لإنشاء المزيد من البوتات لمشاريعك.';
  }

  @override
  String get upgradePromptComputersTitle => 'تحتاج إلى كمبيوتر سحابي آخر؟';

  @override
  String upgradePromptComputersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهاز',
      many: '$count جهازًا',
      few: '$count أجهزة',
      two: 'جهازان',
      one: 'كمبيوتر واحد',
      zero: 'لا يوجد',
    );
    return 'حد خطتك الحالية من أجهزة الكمبيوتر السحابية: $_temp0. يمكنك الترقية لتشغيل المزيد من أجهزة الكمبيوتر في الوقت نفسه.';
  }

  @override
  String get upgradePromptProactiveTitle => 'مزيد من البوتات الاستباقية';

  @override
  String upgradePromptProactiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بوت',
      many: '$count بوتًا',
      few: '$count بوتات',
      two: 'بوتان',
      one: 'بوت واحد',
      zero: 'لا يوجد',
    );
    return 'حد خطتك الحالية من البوتات الاستباقية التي ترسل رسائل متابعة تلقائيًا: $_temp0. يمكنك الترقية لتفعيل رسائل المتابعة لمزيد من البوتات.';
  }

  @override
  String get upgradePromptCheckinsTitle => 'رسائل متابعة أسرع';

  @override
  String upgradePromptCheckinsBody(int hours) {
    return 'عدد الساعات بين رسائل المتابعة في خطتك الحالية: $hours على الأقل. يمكنك الترقية لفحوصات أكثر تكرارًا.';
  }

  @override
  String get upgradePromptDomainsTitle => 'استخدام نطاق مخصص';

  @override
  String get upgradePromptDomainsFreeBody =>
      'اربط نطاقًا مخصصًا أو اشتره لمواقعك المنشورة.';

  @override
  String upgradePromptDomainsLimitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نطاق',
      many: '$count نطاقًا',
      few: '$count نطاقات',
      two: 'نطاقان',
      one: 'نطاق واحد',
      zero: 'لا يوجد',
    );
    return 'حد خطتك الحالية من النطاقات المخصصة: $_temp0. يمكنك الترقية لإضافة المزيد من النطاقات.';
  }

  @override
  String get upgradePromptEmailTitle => 'مزيد من بريد البوتات';

  @override
  String get upgradePromptEmailAddressBody =>
      'وصلت إلى حد خطتك من عناوين البريد الإلكتروني للبوتات. يمكنك الترقية لمنح المزيد من البوتات صندوق وارد خاصًا بها.';

  @override
  String get upgradePromptEmailOutboundTitle => 'مراسلة أشخاص جدد';

  @override
  String get upgradePromptEmailOutboundBody =>
      'في الخطة المجانية، يمكن للبوتات الرد على الرسائل الواردة. يمكنك الترقية للسماح للبوتات ببدء سلاسل بريد إلكتروني جديدة.';

  @override
  String get botEmailOutboundTitle => 'إرسال رسائل بريد إلكتروني جديدة';

  @override
  String get botEmailOutboundFreeSubtitle =>
      'الردود فقط في الخطة المجانية – الترقية لمراسلة أشخاص جدد';

  @override
  String get creditsLowSeePlans => 'الرصيد منخفض · عرض الخطط';

  @override
  String get paywallRolloverReassurance =>
      'ينتقل الرصيد غير المستخدم إلى الشهر التالي. يمكنك الإلغاء في أي وقت.';

  @override
  String get payFeedbackTitle => 'سؤال سريع';

  @override
  String get payFeedbackPrompt =>
      'ما الذي يجعل Casama يستحق الدفع بالنسبة إليك؟';

  @override
  String get payFeedbackHint => 'ميزة أو حد أو طريقة عمل يسعدك الدفع مقابلها…';

  @override
  String get suggestBrowserLookup =>
      'ابحث في متصفح عن أهم أخبار التقنية اليوم ولخص أفضل 3 قصص.';

  @override
  String get suggestMorningBrief =>
      'جهز ملخص الصباح لي غدًا الساعة 8 صباحًا مع أولوياتي والطقس.';

  @override
  String bundleCardTitle(String bot) {
    return 'خطة $bot';
  }

  @override
  String bundleCardSubtitle(String bot) {
    return 'لكي ينهي $bot المهمة وحده، يحتاج إلى:';
  }

  @override
  String get bundleStillNeedsYou => 'ما زال بانتظارك:';

  @override
  String bundleNeverNote(String bot) {
    return 'لا يستطيع $bot أبدًا تغيير كلمات المرور أو إعدادات التحقق بخطوتين، ولا الدفع دون أن يسألك.';
  }

  @override
  String get bundleAllowedUntil => 'مسموح حتى';

  @override
  String get bundleAllowAllAndStart => 'السماح بالكل والبدء';

  @override
  String bundleAllowSelected(int count) {
    return 'السماح بعدد $count والبدء';
  }

  @override
  String get bundleEditLimits => 'تعديل الحدود';

  @override
  String get bundleRecipientsHint => 'المستلمون (عناوين بريد مفصولة بفواصل)';

  @override
  String get bundleDomainsHint => 'النطاقات (مفصولة بفواصل، مثل acme.com)';

  @override
  String get bundleFixConnect => 'ربط';

  @override
  String get bundleFixKeepAwake => 'فحص الكمبيوتر';

  @override
  String get bundleFixPlans => 'عرض الخطط';

  @override
  String bundleHoursOption(int hours) {
    return 'بعد $hours س';
  }

  @override
  String get bundleActiveSection => 'أذونات مؤقتة';

  @override
  String bundleEndsAt(String time) {
    return 'الانتهاء: $time';
  }

  @override
  String get bundleEndNow => 'إنهاء الآن';

  @override
  String get bundleEndedNotice => 'انتهت الأذونات المؤقتة';

  @override
  String bundleLimitOnlyTo(String list) {
    return 'إلى $list فقط';
  }

  @override
  String bundleLimitDomains(String list) {
    return 'على $list';
  }

  @override
  String bundleLimitFolders(String list) {
    return 'في $list فقط';
  }

  @override
  String get bundleFoldersHint =>
      'المجلدات (مسارات أو معرفات مجلدات Drive مفصولة بفواصل)';

  @override
  String bundleSummaryTitle(int done, int total) {
    return 'الخطوات المنجزة دون تدخل: $done من $total';
  }

  @override
  String get bundleSummaryNothingWaited => 'لم يضطر أي شيء إلى انتظارك.';

  @override
  String get bundleSummaryWaitedHeader => 'خطوات انتظرتك';

  @override
  String bundleSummaryShowAll(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get bundleSummaryApproveFinish => 'موافقة وإنهاء';

  @override
  String get bundleSummaryApproved => 'تمت الموافقة. جارٍ الإنهاء الآن.';

  @override
  String previewCouldNotExtract(String name) {
    return 'تعذر استخراج $name';
  }

  @override
  String previewFilterFiles(int count) {
    return 'تصفية الملفات ($count)…';
  }

  @override
  String previewArchiveSummary(int count, String size) {
    return 'الملفات: $count · $size';
  }

  @override
  String get previewNoFilesHere => 'لا توجد ملفات هنا';

  @override
  String get previewGoToPage => 'الانتقال إلى صفحة';

  @override
  String get previewCancel => 'إلغاء';

  @override
  String get previewGo => 'انتقال';

  @override
  String get previewFindInDocument => 'بحث في المستند…';

  @override
  String get previewPrevMatch => 'التطابق السابق';

  @override
  String get previewNextMatch => 'التطابق التالي';

  @override
  String get previewCloseSearch => 'إغلاق البحث';

  @override
  String get previewTocTooltip => 'جدول المحتويات (T)';

  @override
  String get previewThumbnailsTooltip => 'مصغرات الصفحات';

  @override
  String get previewSearchShortcutTooltip => 'بحث (⌘F)';

  @override
  String get previewZoomOut => 'تصغير';

  @override
  String get previewZoomIn => 'تكبير';

  @override
  String get previewNightPaper => 'وضع الورق الليلي';

  @override
  String get previewContents => 'المحتويات';

  @override
  String get previewRotate90 => 'تدوير 90°';

  @override
  String get previewRotate => 'تدوير';

  @override
  String get previewRendered => 'المعروض';

  @override
  String get previewSource => 'المصدر';

  @override
  String previewCodeLines(int count, String lang) {
    return 'الأسطر: $count$lang';
  }

  @override
  String get previewSearchCode => 'بحث في التعليمات البرمجية';

  @override
  String get previewDisableWordWrap => 'إيقاف التفاف الأسطر';

  @override
  String get previewEnableWordWrap => 'تفعيل التفاف الأسطر';

  @override
  String get previewCopyAll => 'نسخ الكل';

  @override
  String get previewCopied => 'تم النسخ';

  @override
  String previewCopiedItem(String item) {
    return 'تم نسخ $item';
  }

  @override
  String get previewFilterLines => 'تصفية الأسطر…';

  @override
  String get previewRows => 'الصفوف';

  @override
  String get previewSchema => 'المخطط';

  @override
  String previewCouldNotOpenAttachment(String name) {
    return 'تعذر فتح المرفق $name';
  }

  @override
  String get previewMailFrom => 'من';

  @override
  String get previewMailTo => 'إلى';

  @override
  String get previewMailCc => 'نسخة إلى';

  @override
  String get previewMailDate => 'التاريخ';

  @override
  String get previewEmptyMessageBody => '(نص الرسالة فارغ)';

  @override
  String previewEventNumber(int number) {
    return 'الحدث $number';
  }

  @override
  String get previewStarts => 'البداية';

  @override
  String get previewEnds => 'النهاية';

  @override
  String get previewLocation => 'الموقع';

  @override
  String get previewOrganizer => 'المنظم';

  @override
  String get previewPhone => 'الهاتف';

  @override
  String get previewEmail => 'البريد الإلكتروني';

  @override
  String get previewWeb => 'الويب';

  @override
  String previewSearchTranscript(int count) {
    return 'بحث في النص (المقاطع: $count)…';
  }

  @override
  String get previewTranscriptCopied => 'تم نسخ النص';

  @override
  String get previewLineCopied => 'تم نسخ السطر';

  @override
  String get previewPause => 'إيقاف مؤقت';

  @override
  String get previewPlay => 'تشغيل';

  @override
  String get previewTypeSampleText => 'كتابة نص تجريبي';

  @override
  String previewPxSize(int size) {
    return '$size px';
  }

  @override
  String get previewPreparingVideo => 'جارٍ تجهيز معاينة الفيديو…';

  @override
  String get previewPreparingAudio => 'جارٍ تجهيز معاينة الصوت…';

  @override
  String get previewVideoTruncatedNotice =>
      'معاينة أول 5 دقائق (720p) – للملف الكامل استخدم «فتح» أو «حفظ»';

  @override
  String previewMediaReady(String name, String size) {
    return 'المعاينة جاهزة: $name · $size';
  }

  @override
  String get previewPlayMp4 => 'تشغيل معاينة MP4';

  @override
  String get previewPlayMp3 => 'تشغيل معاينة MP3';

  @override
  String get previewTypeLabel => 'النوع';

  @override
  String get previewSizeLabel => 'الحجم';

  @override
  String get previewCopy => 'نسخ';

  @override
  String previewLabelCopied(String label) {
    return 'تم نسخ $label';
  }

  @override
  String get previewPreparingPresentation => 'جارٍ تجهيز العرض التقديمي…';

  @override
  String get previewPrevSlide => 'الشريحة السابقة (←)';

  @override
  String get previewNextSlide => 'الشريحة التالية (→)';

  @override
  String get previewFilmstrip => 'شريط الشرائح (T)';

  @override
  String get previewSpeakerNotesTooltip => 'ملاحظات المتحدث (N)';

  @override
  String get previewSlides => 'الشرائح';

  @override
  String get previewAllPages => 'كل الصفحات';

  @override
  String previewSpeakerNotesTitle(int number) {
    return 'ملاحظات المتحدث · الشريحة $number';
  }

  @override
  String get previewCopyNotes => 'نسخ الملاحظات';

  @override
  String get previewNotesCopied => 'تم نسخ الملاحظات';

  @override
  String get previewNoSpeakerNotes => 'لا توجد ملاحظات للمتحدث في هذه الشريحة.';

  @override
  String previewSlideTitle(int number, String title) {
    return 'الشريحة $number$title';
  }

  @override
  String get previewCouldNotOpenSpreadsheet => 'تعذر فتح جدول البيانات';

  @override
  String get previewReturnToGrid => 'العودة إلى الجدول التفاعلي';

  @override
  String get previewFilterRows => 'تصفية الصفوف…';

  @override
  String get previewCopyCell => 'نسخ الخلية';

  @override
  String get previewNoMatchingRows => 'لا توجد صفوف مطابقة';

  @override
  String get previewEmptySheet => 'ورقة فارغة';

  @override
  String previewLoadMoreRows(int loaded, int total) {
    return 'تحميل المزيد من الصفوف ($loaded من $total)';
  }

  @override
  String previewSheetStatus(int rows, int cols) {
    return 'الصفوف: $rows · الأعمدة: $cols';
  }

  @override
  String get previewGrid => 'الشبكة';

  @override
  String get previewPrintPdf => 'طباعة PDF';

  @override
  String get previewSearchSheet => 'بحث في الورقة (⌘F)';

  @override
  String get previewDiff => 'الفروق';

  @override
  String get previewRaw => 'خام';

  @override
  String get previewTree => 'الشجرة';

  @override
  String get previewFilterKeys => 'تصفية المفاتيح…';

  @override
  String get previewNotebook => 'الدفتر';

  @override
  String get previewRawJson => 'JSON خام';

  @override
  String get previewCellCopied => 'تم نسخ الخلية';

  @override
  String previewBackTo(String name) {
    return 'العودة إلى $name';
  }

  @override
  String get previewFullScreen => 'ملء الشاشة (F)';

  @override
  String get previewExitFullScreen => 'الخروج من ملء الشاشة (Esc)';

  @override
  String approvalAccountLabel(String account) {
    return 'الحساب: $account';
  }

  @override
  String get accountsSectionTitle => 'الحسابات';

  @override
  String get botsWithAccessTitle => 'البوتات التي لديها وصول';

  @override
  String get accountDefaultBadge => 'افتراضي';

  @override
  String get accountRenameAction => 'إعادة تسمية';

  @override
  String get accountSetDefaultAction => 'تعيين كافتراضي';

  @override
  String get accountRenameTitle => 'إعادة تسمية الحساب';

  @override
  String get accountLabelField => 'تسمية الحساب';

  @override
  String get accountLabelOptionalField => 'تسمية الحساب (اختياري)';

  @override
  String get accountLabelHint => 'مثل: العمل، شخصي، الفريق';

  @override
  String addAnotherAppAccount(String app) {
    return 'إضافة حساب $app آخر';
  }

  @override
  String disconnectAccountTitle(String name) {
    return 'إلغاء ربط $name؟';
  }

  @override
  String disconnectAccountBody(String sharedNote, String otherNote) {
    return 'ستفقد البوتات الوصول إلى هذا الحساب.$sharedNote$otherNote';
  }

  @override
  String disconnectAllAccountsTitle(int count, String app) {
    return 'إلغاء ربط كل حسابات $app ($count)؟';
  }

  @override
  String disconnectAllAccountsBody(String app) {
    return 'ستفقد البوتات الوصول إلى كل حسابات $app المرتبطة.';
  }

  @override
  String disconnectAllAccountsButton(int count) {
    return 'إلغاء ربط كل الحسابات ($count)';
  }

  @override
  String get noConnectedAccountsForApp => 'لا توجد حسابات مرتبطة لهذا التطبيق.';

  @override
  String accountsSharedWithNote(String apps) {
    return 'الحسابات هنا مشتركة مع $apps.';
  }

  @override
  String botAccountAccessHelp(String app, String bot) {
    return 'اختيار حسابات $app التي يمكن أن يستخدمها $bot.';
  }

  @override
  String allAppAccountsToggle(String app) {
    return 'كل حسابات $app';
  }

  @override
  String accountIdentityConnected(String identity) {
    return 'تم ربط $identity';
  }

  @override
  String accountAlreadyConnectedMessage(String app) {
    return 'حساب $app مرتبط بالفعل.';
  }

  @override
  String get tryDifferentAccount => 'تجربة حساب آخر';

  @override
  String connectedCountBadge(int count) {
    return 'المرتبطة: $count';
  }

  @override
  String moreAccountsCount(int count) {
    return '+$count أخرى';
  }

  @override
  String get identityConfirmBody =>
      'هذا إجراء حساس، لذا يتحقق Casama معك أولًا. تابع فقط إذا كنت أنت من بدأه. لطلب رمز PIN هنا بدلًا من ذلك، يمكنك تعيينه من «قفل التطبيق».';

  @override
  String get identityConfirmTakeControlBody =>
      'أنت على وشك التحكم في هذا الكمبيوتر، بما في ذلك ملفاته والمواقع المسجل الدخول إليها. تابع فقط إذا كنت تقصد ذلك. لطلب رمز PIN هنا بدلًا من ذلك، يمكنك تعيينه من «قفل التطبيق».';

  @override
  String get identityConfirmContinue => 'متابعة';

  @override
  String get identityCheckTimedOut => 'لم يُنفذ أي شيء: انتهت مهلة التحقق.';

  @override
  String get updateCheckChecking => 'جارٍ البحث عن تحديثات…';

  @override
  String updateCheckUpToDate(String version) {
    return 'لديك أحدث إصدار من Casama ($version).';
  }

  @override
  String get updateCheckFailed =>
      'تعذر البحث عن تحديثات. تحقق من اتصالك ثم أعد المحاولة.';

  @override
  String get cardProductsView => 'عرض';

  @override
  String cardProductsViewAt(String store) {
    return 'عرض في $store';
  }

  @override
  String connectedAccountNumbered(int n) {
    return 'الحساب $n';
  }

  @override
  String get fullAppNeeded =>
      'يتطلب تطبيق Linux الكامل (AppImage أو tar.gz) من casama.ai';

  @override
  String get fullAppNeededShort => 'التطبيق الكامل';

  @override
  String get snapMicNotAllowed =>
      'لا يستطيع Casama استخدام الميكروفون بعد. اسمح بذلك من App Center ← Casama ← الأذونات، أو شغل الأمر: snap connect casama:audio-record';

  @override
  String get pinBot => 'تثبيت';

  @override
  String get unpinBot => 'إلغاء التثبيت';

  @override
  String get maxPinnedBots => 'يمكنك تثبيت 4 بوتات كحد أقصى.';

  @override
  String get navInbox => 'صندوق الوارد';

  @override
  String needsYouUpdatesSuffix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تحديث',
      many: '$n تحديثًا',
      few: '$n تحديثات',
      two: 'تحديثان',
      one: 'تحديث واحد',
      zero: 'لا توجد تحديثات',
    );
    return '· $_temp0';
  }

  @override
  String askBotPlaceholder(String name) {
    return 'اسأل $name';
  }

  @override
  String get mentionTip => 'اكتب @ للإشارة إلى بوت أو تطبيق آخر';

  @override
  String get topicsSheetTitle => 'المواضيع';

  @override
  String get workingEllipsis => 'جارٍ العمل…';

  @override
  String get settingsNotificationsTitle => 'الإشعارات ورسائل البريد';

  @override
  String get settingsNotificationsRow =>
      'ساعات الهدوء وتنبيهات الإشعارات وتحديثات البريد';

  @override
  String get settingsSecurityRow =>
      'الحساب وتسجيل الدخول بخطوتين ومفاتيح المرور وقفل التطبيق';

  @override
  String get settingsAdvancedRow =>
      'أجهزة الكمبيوتر والأسرار والمفاتيح والأجهزة وخيارات الدردشة';

  @override
  String get settingsAdvancedInfraSection => 'البنية التحتية والمفاتيح';

  @override
  String get settingsAdvancedDevicesSection => 'الأجهزة والواجهات';

  @override
  String get settingsAdvancedChatSection => 'سلوك الدردشة والتطبيق';

  @override
  String get settingsSandboxProviderTitle => 'مزود البيئة المعزولة';

  @override
  String get settingsSandboxProviderRow =>
      'اختيار مكان تشغيل أجهزة كمبيوتر البوتات أو استخدام مفتاح API الخاص بك';

  @override
  String get reachabilityOfflineTitle => 'تعذر الوصول إلى الخادم';

  @override
  String get reachabilityDockerTitle => 'لا يعمل Docker';

  @override
  String get reachabilityReconnecting => 'جارٍ إعادة الاتصال…';

  @override
  String get reachabilityBackOnline => 'عاد الاتصال';

  @override
  String get reachabilityOfflineHint => 'جارٍ إعادة المحاولة تلقائيًا';

  @override
  String get reachabilityDockerHint => 'افتح Docker لتشغيل خادمك';

  @override
  String get reachabilityServerOfflineHint =>
      'تأكد من أن الكمبيوتر المضيف ليس في وضع السكون';

  @override
  String get reachabilityRetry => 'إعادة المحاولة';

  @override
  String get liveTrayWaitingForYou => 'بانتظارك';

  @override
  String get liveTrayThinking => 'جارٍ التفكير…';

  @override
  String liveTrayReplyHint(String name) {
    return 'الرد على $name…';
  }

  @override
  String get liveTrayStop => 'إيقاف';

  @override
  String get liveTrayNoMessages => 'لا توجد رسائل بعد';

  @override
  String get liveTrayExpand => 'عرض الرسائل الأخيرة';

  @override
  String get liveTrayCollapse => 'إخفاء الرسائل الأخيرة';

  @override
  String liveTrayOpening(String target) {
    return 'جارٍ فتح $target';
  }

  @override
  String liveTrayClicking(String target) {
    return 'جارٍ النقر على $target';
  }

  @override
  String get liveTrayTyping => 'جارٍ الكتابة…';

  @override
  String get liveTrayReadingPage => 'جارٍ قراءة الصفحة';

  @override
  String liveTrayPressing(String key) {
    return 'جارٍ الضغط على $key';
  }

  @override
  String get liveTrayUsingDesktop => 'جارٍ استخدام سطح المكتب';

  @override
  String get appBrowserModeAuto => 'ذكي (موصى به)';

  @override
  String get appBrowserModeAutoHelp =>
      'يستخدم هذا الجهاز عندما تكون هنا على الكمبيوتر أو عندما يحتاجك موقع، ويستخدم كمبيوتر البوت للإجراءات الروتينية والمهام في الخلفية.';

  @override
  String get sidePanelBrowser => 'المتصفح';

  @override
  String get liveStatusWorking => 'يعمل';

  @override
  String get liveStatusInControl => 'تحت تحكمك';

  @override
  String get liveStatusInteractive => 'تفاعلي';

  @override
  String get appBrowserRequestMobileSite => 'طلب موقع الجوال';

  @override
  String get appBrowserRequestDesktopSite => 'طلب موقع سطح المكتب';

  @override
  String appBrowserRememberedFor(String host) {
    return 'محفوظ للموقع $host';
  }

  @override
  String get appBrowserPageZoom => 'تكبير الصفحة';

  @override
  String get appBrowserFindInPageItem => 'البحث في الصفحة';

  @override
  String get appBrowserFindInPage => 'البحث في الصفحة';

  @override
  String get appBrowserCopyLink => 'نسخ الرابط';

  @override
  String get appBrowserLinkCopied => 'تم نسخ الرابط';

  @override
  String get appBrowserSharePage => 'مشاركة الصفحة';

  @override
  String get appBrowserOpenInSystemBrowser => 'فتح في متصفح النظام';

  @override
  String appBrowserClearDataFor(String host) {
    return 'مسح بيانات $host…';
  }

  @override
  String appBrowserClearDataForTitle(String host) {
    return 'مسح بيانات $host';
  }

  @override
  String get appBrowserSettingsItem => 'إعدادات المتصفح';

  @override
  String get appBrowserClearBrowserData => 'مسح بيانات المتصفح';

  @override
  String get appBrowserClearCache => 'مسح ذاكرة التخزين المؤقت';

  @override
  String get appBrowserClearCacheHelp => 'يصلح الصفحات القديمة دون تسجيل خروجك';

  @override
  String get appBrowserClearCookies =>
      'مسح ملفات تعريف الارتباط وعمليات تسجيل الدخول';

  @override
  String get appBrowserClearCookiesHelp => 'يسجل خروجك من المواقع';

  @override
  String get appBrowserClearStorage => 'مسح تخزين المواقع';

  @override
  String get appBrowserClearStorageHelp =>
      'التخزين المحلي وIndexedDB وservice workers';

  @override
  String get appBrowserClearEverything => 'مسح كل شيء';

  @override
  String appBrowserClearEverythingHelp(String site) {
    return 'ذاكرة التخزين المؤقت وملفات تعريف الارتباط والتخزين: $site';
  }

  @override
  String get appBrowserOptions => 'خيارات المتصفح';

  @override
  String appBrowserExternalBlocked(String scheme) {
    return 'تم حظر فتح تطبيق خارجي ($scheme://)';
  }

  @override
  String get appBrowserOpenAnyway => 'فتح';

  @override
  String get appBrowserUserAgent => 'User-Agent';

  @override
  String get appBrowserCustomUserAgent => 'قيمة User-Agent مخصصة';

  @override
  String get appBrowserDefaultZoom => 'التكبير الافتراضي للصفحات';

  @override
  String get appBrowserPageAppearance => 'مظهر الصفحات';

  @override
  String get appBrowserFollowCasama => 'مطابقة Casama';

  @override
  String get appBrowserMediaAutoplay => 'التشغيل التلقائي للوسائط';

  @override
  String get appBrowserAutoplayRequireTap => 'عند النقر فقط';

  @override
  String get appBrowserAutoplayAllowMuted => 'السماح دون صوت';

  @override
  String get appBrowserDisplayIdentity => 'العرض والهوية';

  @override
  String get appBrowserDefaultSitesHelp =>
      'الإعداد الافتراضي لكل المواقع (يمكن تغييره لكل موقع من قائمة المتصفح)';

  @override
  String get appBrowserPrivacyContent => 'الخصوصية والمحتوى';

  @override
  String get appBrowserBlockExternal => 'حظر روابط التطبيقات الخارجية';

  @override
  String get appBrowserBlockExternalHelp =>
      'يمنع المواقع من تحويلك من Casama إلى تطبيقات أخرى';

  @override
  String get appBrowserBlockPopups => 'حظر النوافذ المنبثقة';

  @override
  String get appBrowserPopupsBlocked => 'النوافذ المنبثقة محظورة';

  @override
  String get appBrowserPopupsSameTab =>
      'تفتح النوافذ المنبثقة في علامة التبويب نفسها';

  @override
  String get appBrowserJavaScript => 'JavaScript';

  @override
  String get appBrowserJavaScriptHelp =>
      'مطلوب لكي تقرأ البوتات الصفحات وتتفاعل معها';

  @override
  String get appBrowserBlockThirdPartyCookies =>
      'حظر ملفات تعريف الارتباط التابعة لجهات خارجية';

  @override
  String get appBrowserBlockThirdPartyCookiesHelp =>
      'يحد من التتبع عبر المواقع';

  @override
  String get appBrowserSiteOverrides => 'إعدادات خاصة بالمواقع';

  @override
  String get appBrowserResetOverride => 'إعادة تعيين إعداد الموقع';

  @override
  String get sessionExpiredMessage =>
      'انتهت جلستك أو تحتاج إلى تسجيل الدخول من جديد.';

  @override
  String get outOfCreditsUnavailableTitle => 'الرصيد المجاني غير متاح';

  @override
  String get outOfCreditsUnavailableBody =>
      'يمكنك إضافة مفتاح نموذج خاص بك أو الترقية أو التواصل مع الدعم للمساعدة.';

  @override
  String get liveClearBrowserData => 'مسح بيانات المتصفح…';

  @override
  String get liveGoToUrl => 'الانتقال إلى عنوان URL';

  @override
  String get liveGoToUrlHelp => 'يفتح العنوان في متصفح الكمبيوتر.';

  @override
  String get routineTriggerListening => 'يستمع';

  @override
  String get routineTriggerSettingUp => 'جارٍ الإعداد…';

  @override
  String get routineTriggerRemoving => 'جارٍ الإزالة';

  @override
  String get routineConditionLabel => 'فقط عندما… (اختياري)';

  @override
  String get routineConditionHintVip => 'مثل: خطأ عاجل لدى عميل أو مرسل VIP';

  @override
  String get routineConditionHintInvoice =>
      'مثل: خطأ عاجل لدى عميل أو فاتورة تتجاوز \$500';

  @override
  String get routineCooldown => 'فترة الانتظار';

  @override
  String get routineTestTesting => 'جارٍ الاختبار…';

  @override
  String get routineTestTrigger => 'اختبار المشغل';

  @override
  String get routineTestMatched => 'تطابق حدث الاختبار – سيعمل هذا الروتين.';

  @override
  String routineTestSkipped(String reason) {
    return 'تم تخطي حدث الاختبار ($reason).';
  }

  @override
  String get routineRevealSecret => 'كشف السر';

  @override
  String get routineSecretCopiedOnce =>
      'تم نسخ سر التوقيع إلى الحافظة (يُعرض مرة واحدة).';

  @override
  String get routineRotateSecret => 'تغيير السر';

  @override
  String get routineSecretRotated => 'تم نسخ سر توقيع جديد إلى الحافظة.';

  @override
  String get routineRecentEvents => 'الأحداث الأخيرة';

  @override
  String get routineNoEvents => 'لم تصل أي أحداث بعد.';

  @override
  String get routineNudgeEvent =>
      'استجابة فورية دون أي عمليات تشغيل فارغة – التبديل إلى مشغل حدث؟';

  @override
  String get routineNudgeUse => 'استخدام الحدث';

  @override
  String get routineNoAppTriggers =>
      'اربط تطبيقًا (Gmail أو GitHub أو Slack أو Typeform أو HubSpot…) من «التطبيقات» لتشغيل الإجراءات الروتينية عند وقوع أحداث في التطبيقات لحظيًا.';

  @override
  String get routineAppEvent => 'حدث التطبيق';

  @override
  String get routineDeviceEvent => 'حدث الجهاز';

  @override
  String get routineTargetPlace => 'اسم المكان (مثل: المنزل، العمل)';

  @override
  String get routineTargetApp => 'اسم التطبيق';

  @override
  String get routineTargetFolder => 'اسم المجلد (مثل: التنزيلات)';

  @override
  String get routineTargetSite => 'اسم مضيف الموقع (مثل: github.com)';

  @override
  String get routineTargetGeneric => 'الهدف';

  @override
  String get routineFilePattern => 'نمط الملف (اختياري، مثل: *.pdf)';

  @override
  String get routineWebhookFormat => 'تنسيق Webhook';

  @override
  String get routineWebhookStandard => 'Standard Webhooks (موصى به)';

  @override
  String get routineWebhookBearer => 'رمز Bearer';

  @override
  String get sandboxByoTitle => 'استخدام مزود بيئة معزولة خاص بك';

  @override
  String get sandboxByoHelp =>
      'اختيار مكان تشغيل أجهزة كمبيوتر البوتات الجديدة. أجهزة الكمبيوتر التي تستخدم مفتاح API الخاص بك يحاسبك عليها ذلك المزود مباشرة، وتكلفتها \$0 من ساعات الكمبيوتر في Casama.';

  @override
  String get sandboxByoDisabled =>
      'عطل مشرف هذا الخادم حاليًا استخدام مزودي البيئات المعزولة الخاصين.';

  @override
  String get sandboxRunOn => 'تعمل أجهزة الكمبيوتر الجديدة على';

  @override
  String sandboxDefaultProvider(String provider) {
    return 'الافتراضي ($provider)';
  }

  @override
  String get sandboxHideManualKey => 'إخفاء حقول مفتاح API اليدوية';

  @override
  String sandboxConnectWithKey(String provider) {
    return 'أو الربط باستخدام مفتاح API من $provider بدلًا من ذلك';
  }

  @override
  String get sandboxTestConnection => 'اختبار الاتصال';

  @override
  String get sandboxSavedKeep => 'محفوظ – اتركه فارغًا للإبقاء عليه';

  @override
  String get sandboxAdminTitle => 'مزود البيئة المعزولة (أجهزة الكمبيوتر)';

  @override
  String get sandboxAdminAllowOwn =>
      'السماح لمساحات العمل باستخدام مفتاح API خاص بها للبيئة المعزولة';

  @override
  String get sandboxAdminDefaultProvider =>
      'المزود الافتراضي لأجهزة الكمبيوتر الجديدة';

  @override
  String get sandboxAdminDefaultDocker => 'الافتراضي (Docker / .env)';

  @override
  String get sandboxAdminSave => 'حفظ إعدادات البيئة المعزولة';

  @override
  String sandboxSignInWith(String provider) {
    return 'تسجيل الدخول باستخدام $provider';
  }

  @override
  String sandboxReauthHelp(String provider) {
    return 'انتهت صلاحية ربط $provider أو أُلغي. سجل الدخول باستخدام $provider مرة أخرى لاستئناف تشغيل أجهزة الكمبيوتر.';
  }

  @override
  String sandboxConnectedHelp(String provider) {
    return 'يجدد Casama وصولك إلى $provider تلقائيًا. لا حاجة إلى نسخ مفتاح API أو تغييره.';
  }

  @override
  String sandboxConnectHelp(String provider) {
    return 'اربط حسابك على $provider بنقرة واحدة دون نسخ مفتاح API. أنت من يختار الأذونات التي يحصل عليها Casama.';
  }

  @override
  String sandboxMissingScopes(String scopes) {
    return 'أذونات ناقصة: $scopes. أعد الربط مع إبقائها محددة لكي يتمكن Casama من تشغيل أجهزة الكمبيوتر وإيقافها.';
  }

  @override
  String sandboxWaitingSignIn(String provider) {
    return 'بانتظار تسجيل الدخول إلى $provider في متصفحك…';
  }

  @override
  String sandboxReconnectWith(String provider) {
    return 'إعادة الربط باستخدام $provider';
  }

  @override
  String get openLinkInCasama => 'فتح في Casama';

  @override
  String limitOfferDaily(String plan, String to, String from) {
    return 'خطة $plan: $to يوميًا بدلًا من $from';
  }

  @override
  String limitOfferSteps(String plan, int to, int from) {
    return 'خطة $plan: حتى $to خطوة في كل عملية تشغيل بدلًا من $from';
  }

  @override
  String limitOfferPerMonth(String price) {
    return '$price / شهر';
  }

  @override
  String limitOfferGet(String plan) {
    return 'الحصول على $plan';
  }

  @override
  String limitOfferTry(String plan, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'تجربة $plan مجانًا لمدة $days يوم',
      many: 'تجربة $plan مجانًا لمدة $days يومًا',
      few: 'تجربة $plan مجانًا لمدة $days أيام',
      two: 'تجربة $plan مجانًا ليومين',
      one: 'تجربة $plan مجانًا ليوم واحد',
      zero: 'تجربة $plan مجانًا',
    );
    return '$_temp0';
  }

  @override
  String get limitOfferSeeAll => 'عرض كل الخطط';

  @override
  String appBrowserOtherBotUsing(String bot) {
    return 'يستخدم $bot هذا المتصفح';
  }

  @override
  String appBrowserOtherBotNeedsYou(String bot) {
    return 'يحتاج $bot إليك في هذا المتصفح';
  }

  @override
  String appBrowserOtherBotWantsSite(String site) {
    return 'يريد فتح $site';
  }

  @override
  String appBrowserLastUsedBy(String bot) {
    return 'آخر من استخدمه: $bot';
  }

  @override
  String appBrowserLastUsedByOn(String bot, String site) {
    return 'آخر من استخدمه: $bot على $site';
  }

  @override
  String appBrowserOpenBotChat(String bot) {
    return 'فتح $bot';
  }

  @override
  String get appBrowserShowPage => 'إظهار الصفحة';

  @override
  String get screenHeldYouInControl => 'التحكم لديك الآن';

  @override
  String screenHeldHandsBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'يعود التحكم إلى البوت تلقائيًا خلال $minutes دقيقة',
      many: 'يعود التحكم إلى البوت تلقائيًا خلال $minutes دقيقة',
      few: 'يعود التحكم إلى البوت تلقائيًا خلال $minutes دقائق',
      two: 'يعود التحكم إلى البوت تلقائيًا خلال دقيقتين',
      one: 'يعود التحكم إلى البوت تلقائيًا خلال دقيقة واحدة',
      zero: 'يعود التحكم إلى البوت تلقائيًا الآن',
    );
    return '$_temp0';
  }

  @override
  String get screenHeldHandsBackSoon =>
      'يعود التحكم إلى البوت تلقائيًا خلال أقل من دقيقة';

  @override
  String computerInUseOtherChat(String name) {
    return 'يستخدم $name هذا الكمبيوتر لمحادثة أخرى';
  }

  @override
  String get computerErrorSnapshotMissing =>
      'تعذّر على الكمبيوتر استعادة آخر لقطة له. اضغط «إعادة المحاولة» لتشغيله من جديد.';

  @override
  String get computerErrorFileMissing =>
      'لم يُعثر على ملف يحتاج إليه هذا الكمبيوتر. اضغط «إعادة المحاولة» لتشغيله من جديد.';

  @override
  String get updatesManagedByMicrosoftStore =>
      'تتم إدارة التحديثات من خلال Microsoft Store.';

  @override
  String get linuxCloseConfirmTitle => 'إغلاق Casama؟';

  @override
  String get linuxCloseConfirmBody =>
      'لا يتوفر شريط نظام على سطح المكتب هذا، لذا سيؤدي إغلاق هذه النافذة إلى إنهاء Casama. ستواصل البوتات العاملة على خادمك عملها، لكنك لن ترى التحديثات المباشرة أو الطلبات حتى تعيد فتح Casama.';

  @override
  String get linuxCloseConfirmCancel => 'إبقاؤه مفتوحًا';

  @override
  String get inviteSheetTitle => 'إرسال دعوتك';

  @override
  String get inviteSheetSubtitle => 'اختر طريقة الإرسال.';

  @override
  String inviteSheetSubtitleNamed(String name) {
    return 'الدعوة موجهة إلى $name. اختر طريقة الإرسال.';
  }

  @override
  String get inviteCardHeadline => 'وصلتك دعوة إلى Casama';

  @override
  String inviteCardHeadlineNamed(String name) {
    return 'وصلتك دعوة إلى Casama يا $name';
  }

  @override
  String inviteCardPerkBonus(String amount) {
    return 'و$amount من الاستخدام المجاني بعد أول محادثة';
  }

  @override
  String get inviteCardPerkScarce => 'تخط قائمة الانتظار وادخل فورًا';

  @override
  String get inviteCardPerk => 'زملاء بالذكاء الاصطناعي ينجزون المهام عنك';

  @override
  String get inviteSendWhatsApp => 'WhatsApp';

  @override
  String get inviteSendTelegram => 'Telegram';

  @override
  String get inviteSendMessages => 'الرسائل';

  @override
  String get inviteSendEmail => 'البريد الإلكتروني';

  @override
  String get inviteSendMore => 'المزيد';

  @override
  String get inviteSendFailed =>
      'تعذر فتح هذا التطبيق. اختره من «المزيد» بدلًا من ذلك.';

  @override
  String get inviteEmailSubject => 'دعوتك إلى Casama';

  @override
  String get inviteStory => 'مشاركة في ستوري';

  @override
  String get inviteStoryHelp =>
      'صورة عليها رمز QR الخاص بك لنشرها في Stories وStatus';

  @override
  String get inviteQr => 'عرض رمز QR';

  @override
  String get inviteQrHelp => 'لصديق بجانبك';

  @override
  String get inviteContacts => 'من جهات الاتصال';

  @override
  String get inviteContactsHelp => 'اختر صديقًا. تبقى بياناته على هذا الجهاز.';

  @override
  String get inviteCopyLinkHelp => 'الصقه في أي مكان';

  @override
  String get inviteWatchFilm => 'مشاهدة فيلم Casama';

  @override
  String get inviteStoryHeadline => 'احتفظت لك بدعوة إلى Casama';

  @override
  String inviteStoryHeadlineNamed(String name) {
    return 'احتفظت لك بدعوة إلى Casama يا $name';
  }

  @override
  String get inviteStoryScan => 'امسح الرمز للانضمام';

  @override
  String get inviteStoryShare => 'مشاركة الصورة';

  @override
  String get inviteStoryPick => 'اسحب لاختيار صورة';

  @override
  String get inviteStoryFailed => 'تعذر إنشاء الصورة. أعد المحاولة.';

  @override
  String get inviteQrTitle => 'امسح الرمز للانضمام إلى Casama';

  @override
  String get inviteQrBody => 'دع صديقك يمسح هذا الرمز بكاميرا هاتفه.';

  @override
  String inviteQrCode(String code) {
    return 'الرمز $code';
  }

  @override
  String get inviteQrShare => 'مشاركة رمز QR';

  @override
  String get inviteQrClose => 'إغلاق';

  @override
  String inviteContactsTitle(String name) {
    return 'إرسال إلى $name';
  }

  @override
  String get inviteContactsTitlePlain => 'إرسال دعوتك';

  @override
  String get inviteContactsBody =>
      'يظهر اسمه في صفحة الدعوة. لا يغادر هذا الجهاز شيء غيره.';

  @override
  String get inviteContactsNone =>
      'ليس لجهة الاتصال هذه رقم هاتف أو بريد إلكتروني. اختر طريقة أخرى للإرسال.';

  @override
  String get inviteContactsDenied =>
      'لا يستطيع Casama رؤية جهات اتصالك. يمكنك السماح بذلك من الإعدادات.';

  @override
  String get inviteContactsOpenSettings => 'فتح الإعدادات';

  @override
  String get inviteStatJoined => 'انضموا';

  @override
  String get inviteStatQualified => 'مؤهلون';

  @override
  String get inviteStatEarned => 'المكتسب';

  @override
  String get inviteStatLeft => 'دعوات متبقية';

  @override
  String get settingsFilm => 'مشاهدة فيلم Casama';

  @override
  String get settingsWordsFilm =>
      'فيديو تعريفي فيلم جولة عرض توضيحي إعلان نبذة ما هو casama';

  @override
  String get madeWithCasama => 'أُنشئ باستخدام Casama';

  @override
  String get runReelOffer => 'مشاركة تسلسل مسجل';

  @override
  String runReelOfferHint(String bot) {
    return 'أنشئ فيديو قصيرًا لما فعله $bot على شاشته';
  }

  @override
  String runReelSubtitle(String bot) {
    return 'فيديو قصير مسرّع يعرض $bot أثناء العمل.';
  }

  @override
  String runReelPrivacy(String bot) {
    return 'يعرض هذا ما ظهر على شاشة $bot. راجعه قبل المشاركة.';
  }

  @override
  String runReelMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لحظة',
      many: '$count لحظة',
      few: '$count لحظات',
      two: 'لحظتان',
      one: 'لحظة واحدة',
      zero: 'لا توجد لحظات',
    );
    return '$_temp0';
  }

  @override
  String get runReelWide => 'أفقي';

  @override
  String get runReelTall => 'عمودي';

  @override
  String get runReelMake => 'إنشاء الفيديو';

  @override
  String get runReelSending => 'جارٍ إرسال الصور…';

  @override
  String get runReelRendering => 'جارٍ إنشاء الفيديو…';

  @override
  String get runReelReady => 'التسلسل المسجل جاهز';

  @override
  String get runReelShare => 'النسبة';

  @override
  String get runReelSave => 'حفظ';

  @override
  String runReelShareText(String bot, String link) {
    return 'شاهد $bot ينجز ذلك في Casama. احصل على حسابك: $link';
  }

  @override
  String runReelShareTextNoLink(String bot) {
    return 'شاهد $bot ينجز ذلك في Casama.';
  }

  @override
  String get runReelLimit =>
      'هذه كل التسلسلات المسجلة لهذا اليوم. يمكنك إنشاء المزيد غدًا.';

  @override
  String get runReelFailed => 'تعذر إنشاء الفيديو. أعد المحاولة بعد قليل.';

  @override
  String get runReelBusy =>
      'التسلسلات المسجلة مشغولة حاليًا. أعد المحاولة بعد دقيقة.';

  @override
  String get runReelOffline => 'أنت غير متصل بالإنترنت. اتصل ثم أعد المحاولة.';

  @override
  String get runReelUnavailable =>
      'لا يمكن إنشاء الفيديو هنا، لكن يمكنك مشاركة آخر صورة بدلًا منه.';

  @override
  String get runReelSharePicture => 'مشاركة الصورة';

  @override
  String get runReelTryAgain => 'إعادة المحاولة';

  @override
  String shareMomentTitle(String bot) {
    return 'مشاركة ما أنجزه $bot مع أحدهم؟';
  }

  @override
  String get shareMomentSiteBody => 'موقعك متاح الآن لمن يريد فتحه.';

  @override
  String shareMomentFileBody(String name) {
    return 'أصبح $name جاهزًا.';
  }

  @override
  String shareMomentRunBody(String bot, int minutes) {
    return 'عمل $bot على شاشته $minutes دقيقة. شارك تسلسلًا مسجلًا لما فعله.';
  }

  @override
  String get shareMomentShare => 'النسبة';

  @override
  String get shareMomentNotNow => 'ليس الآن';

  @override
  String shareMomentSiteText(String bot, String url) {
    return 'أنشأ لي $bot هذا في Casama: $url';
  }

  @override
  String shareMomentFileText(String bot) {
    return 'أنشأ لي $bot هذا في Casama.';
  }

  @override
  String shareMadeWithCasama(String link) {
    return 'أُنشئ باستخدام Casama: $link';
  }

  @override
  String get setappMembershipTitle => 'Casama على Setapp';

  @override
  String get setappMembershipRow => 'مشمول في عضويتك في Setapp';

  @override
  String get setappMembershipIntro =>
      'يأتي Casama ضمن عضويتك في Setapp، فلا شيء لتشتريه ولا خطة لتختارها هنا.';

  @override
  String get setappIncludedTitle => 'ما تشمله عضويتك';

  @override
  String get setappIncludedLocal =>
      'نماذج محلية: شغّل Ollama أو LM Studio أو vLLM على هذا Mac، بلا حد وبلا تكلفة.';

  @override
  String get setappIncludedKeys =>
      'مفاتيحك الخاصة: استخدم OpenAI أو Anthropic أو Gemini أو OpenRouter بأسعارها الخاصة.';

  @override
  String get setappIncludedSandbox =>
      'بيئاتك المعزولة الخاصة: شغّل أجهزة كمبيوتر البوتات على مزود تدفع له بالفعل.';

  @override
  String get setappIncludedServer =>
      'خادمك الخاص: ثبّت Casama على هذا Mac أو أي كمبيوتر تملكه بنقرة واحدة.';

  @override
  String get setappIncludedCloud =>
      'الحصة المجانية في Casama Cloud، لتجربة البوتات وأجهزة الكمبيوتر دون أي إعداد.';

  @override
  String get setappLimitTitle => 'استهلكت الحصة المجانية في Casama Cloud';

  @override
  String get setappLimitBody =>
      'عضويتك في Setapp تغطي التطبيق. نفدت الحصة المجانية في Casama Cloud حاليًا، وتتجدد تلقائيًا. للمتابعة فورًا، استخدم مفتاح نموذج أو نموذجًا محليًا أو خادمك الخاص.';

  @override
  String setappLimitBodyReason(String reason) {
    return '$reason عضويتك في Setapp تغطي التطبيق. للمتابعة فورًا، استخدم مفتاح نموذج أو نموذجًا محليًا أو خادمك الخاص.';
  }

  @override
  String get setappAddKey => 'إضافة مفتاح نموذج';

  @override
  String get setappOwnSandbox => 'استخدام بيئتك المعزولة';

  @override
  String get setappOwnServer => 'تشغيل خادمك الخاص';

  @override
  String upgradeBannerTryPlus(int days) {
    return 'جرّب Casama Plus مجانًا لمدة $days أيام';
  }

  @override
  String get upgradeBannerTryPlusBody =>
      'سعة يومية أكبر بـ 20 ضعفًا، و10 بوتات، و30 ساعة من وقت الكمبيوتر السحابي.';

  @override
  String get upgradeBannerPlus => 'الترقية إلى Casama Plus';

  @override
  String get upgradeBannerPlusBody =>
      'سعة يومية أكبر، وما يصل إلى 10 بوتات، ووقت للكمبيوتر السحابي.';

  @override
  String get paywallHeroLimitTitle => 'واصل العمل مع مساحة يومية أكبر';

  @override
  String paywallHeroLimitSubtitleTrial(String plan, int days) {
    return 'يرفع $plan حدّك اليومي ويشمل $days أيام مجانية لتجربته.';
  }

  @override
  String paywallHeroLimitSubtitle(String plan) {
    return 'يرفع $plan حدّك اليومي حتى تتمكن بوتاتك من إتمام المهام الأطول.';
  }

  @override
  String get paywallHeroOnboardingTitle => 'افتح فريق الذكاء الاصطناعي الكامل';

  @override
  String get paywallHeroOnboardingSubtitle =>
      'امنح بوتاتك كمبيوترها السحابي الخاص، وإجراءات روتينية يومية، ومساحة أكبر بـ 20 ضعفًا للعمل.';

  @override
  String paywallHeroFeatureTitle(String plan) {
    return 'افتح مع $plan';
  }

  @override
  String get paywallHeroDefaultTitle => 'مساحة أكبر لبوتاتك للعمل';

  @override
  String get paywallHeroDefaultSubtitle =>
      'حدود يومية أعلى، وأجهزة كمبيوتر سحابية مخصصة، وإجراءات روتينية استباقية تعمل أثناء غيابك.';

  @override
  String paywallFactDailyLimit(String amount) {
    return 'حد يومي $amount/يوم';
  }

  @override
  String paywallFactDailyLimitMultiple(int mult, String amount) {
    return 'حد يومي ${mult}x ($amount/يوم)';
  }

  @override
  String paywallFactTasks(int count) {
    return '~$count مهمة / شهر';
  }

  @override
  String paywallFactProactive(int count) {
    return '$count استباقي';
  }

  @override
  String get paywallDiffHeaderFeature => 'مضمّن';

  @override
  String get paywallDiffHeaderFree => 'مجاني';

  @override
  String get paywallDiffDailyLimit => 'الحد السحابي اليومي';

  @override
  String get paywallDiffBots => 'البوتات';

  @override
  String get paywallDiffComputer => 'كمبيوتر سحابي';

  @override
  String get paywallDiffCheckins => 'رسائل متابعة استباقية';

  @override
  String paywallEveryHours(int hours) {
    return 'كل $hours ساعات';
  }

  @override
  String get paywallTimelineTitle => 'كيف تعمل تجربتك المجانية';

  @override
  String get paywallTimelineTodayTitle => 'اليوم — 0\$ مستحقة';

  @override
  String paywallTimelineTodayBody(String plan) {
    return 'وصول فوري إلى $plan: حدود يومية أعلى، وبوتات أكثر، ووقت للكمبيوتر السحابي.';
  }

  @override
  String paywallTimelineMidTitle(int day) {
    return 'اليوم $day — بلا ضغط';
  }

  @override
  String get paywallTimelineMidBodyWeb =>
      'ألغِ في أي وقت بنقرة واحدة قبل انتهاء التجربة ولا تدفع شيئًا.';

  @override
  String get paywallTimelineMidBodyStore =>
      'ألغِ في أي وقت من إعدادات المتجر قبل التجديد.';

  @override
  String paywallTimelineEndTitle(int days) {
    return 'اليوم $days — تبدأ الخطة';
  }

  @override
  String paywallTimelineEndBody(String price) {
    return '$price ما لم تُلغِ قبل ذلك.';
  }

  @override
  String paywallTimelineTrialCapNote(String trialCap, String paidCap) {
    return 'تشمل التجربة حدًا سحابيًا قدره $trialCap/يوم؛ و$paidCap/يوم بعد الاشتراك.';
  }

  @override
  String get paywallTrustTrial =>
      '0\$ مستحقة اليوم · إلغاء في أي وقت · احتفظ ببوتاتك وسجلك';

  @override
  String get paywallTrustPaid =>
      'إلغاء في أي وقت · الرصيد غير المستخدم يرحّل · احتفظ بسجلك';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingGetStarted => 'اختر هدفي الأول';

  @override
  String get onboardingIntroSlide1Title => 'بوت بكمبيوتره الخاص';

  @override
  String get onboardingIntroSlide1Body =>
      'لا يكتفي Casama بالرد. تفتح بوتاتك مواقع حقيقية وتشغّل الأكواد وتبني الصفحات على كمبيوترها السحابي الخاص.';

  @override
  String get onboardingIntroChipBrowser => 'متصفح مباشر';

  @override
  String get onboardingIntroChipComputer => 'كمبيوتر سحابي';

  @override
  String get onboardingIntroChipDocs => 'مستندات وصفحات';

  @override
  String get onboardingIntroSlide2Title => 'متصل بأدواتك الحقيقية';

  @override
  String get onboardingIntroSlide2Body =>
      'اربط Gmail أو Calendar أو GitHub أو Slack أو Drive بنقرة واحدة لتتمكن بوتاتك من قراءة العمل الحقيقي وصياغته وتنظيمه.';

  @override
  String get onboardingIntroSlide3Title => 'يعمل أثناء غيابك';

  @override
  String get onboardingIntroSlide3Body =>
      'اضبط ملخصًا صباحيًا أو مراقبة أسعار أو فحصًا للبريد الوارد مرة واحدة. يشغّله فريقك وفق جدول وينبهك عندما يهم الأمر.';

  @override
  String get onboardingIntroChipBrief => 'ملخص صباحي';

  @override
  String get onboardingIntroChipPrice => 'مراقبة الأسعار';

  @override
  String get onboardingIntroChipInbox => 'فحص البريد الوارد';

  @override
  String get onboardingGoalTitle => 'بماذا يجب أن يساعدك بوتك الأول؟';

  @override
  String get onboardingGoalSubtitle =>
      'اختر واحدًا لنُعد لك مهام البداية. يمكنك تنفيذ كل ذلك في أي وقت.';

  @override
  String get onboardingGoalMorningTitle => 'إدارة يومي وبريدي الوارد';

  @override
  String get onboardingGoalMorningBody =>
      'ملخصات صباحية، وتجهيز التقويم، وملخصات البريد الإلكتروني';

  @override
  String get onboardingGoalResearchTitle => 'التصفح والبحث نيابةً عني';

  @override
  String get onboardingGoalResearchBody =>
      'مقارنة الخيارات، وفحص المواقع المباشرة، وتتبع الأسعار';

  @override
  String get onboardingGoalBuildTitle => 'بناء الصفحات والمستندات والأكواد';

  @override
  String get onboardingGoalBuildBody =>
      'إنشاء شرائح العرض والمواقع والنصوص البرمجية وملفات PDF';

  @override
  String get onboardingGoalOrganizeTitle => 'تنظيم حياتي اليومية';

  @override
  String get onboardingGoalOrganizeBody =>
      'التذكيرات، والسفر، والطرود، والمهام اليومية';

  @override
  String get postValueOfferTitle =>
      'أعجبك ذلك؟ امنح بوتك مساحة أكبر بـ 20 ضعفًا.';

  @override
  String postValueOfferSubtitle(int days) {
    return 'تشمل الخطة المجانية 0.25\$/يوم. جرّب Plus مجانًا لمدة $days أيام لفتح الفريق الكامل.';
  }

  @override
  String get postValueOfferSubtitleNoTrial =>
      'تشمل الخطة المجانية 0.25\$/يوم. قم بالترقية إلى Plus لفتح الفريق الكامل.';

  @override
  String get postValueOfferBullet1 =>
      'سعة يومية أعلى بـ 20 ضعفًا (5\$/يوم، و1\$/يوم أثناء التجربة)';

  @override
  String get postValueOfferBullet1NoTrial =>
      'سعة يومية أعلى بـ 20 ضعفًا (5\$/يوم مقابل 0.25\$/يوم في الخطة المجانية)';

  @override
  String get postValueOfferBullet2 =>
      '30 ساعة من الكمبيوتر السحابي والمتصفح المباشر كل شهر';

  @override
  String get postValueOfferBullet3 =>
      'ما يصل إلى 10 بوتات وإجراءات روتينية استباقية كل 3 ساعات';

  @override
  String postValueOfferPrimaryTrial(int days) {
    return 'ابدأ تجربة مجانية لمدة $days أيام';
  }

  @override
  String get postValueOfferPrimary => 'عرض خطط Plus';

  @override
  String get postValueOfferSecondary => 'المتابعة بالخطة المجانية';

  @override
  String get usagePillTryPlus => 'جرّب Plus';

  @override
  String get usagePillUpgrade => 'ترقية';

  @override
  String usagePillNearCap(int pct) {
    return '$pct% اليوم · جرّب Plus';
  }

  @override
  String usagePillNearCapNoTrial(int pct) {
    return '$pct% اليوم · ترقية';
  }

  @override
  String get firstReplyConnectNudge =>
      'اربط Gmail أو Calendar ليتمكن بوتك من العمل مع جدولك الحقيقي';

  @override
  String get firstReplyConnectAction => 'ربط تطبيق';

  @override
  String upgradePromptTryTier(String tier, int days) {
    return 'جرّب $tier مجانًا لمدة $days أيام';
  }

  @override
  String get onboardingIntroChipApprovals => 'يسأل قبل أن يتصرف';

  @override
  String get onboardingWatchOverview => 'مشاهدة نظرة عامة مدتها 60 ثانية';

  @override
  String onboardingWatchDemo(int seconds) {
    return 'مشاهدة عرض مدته $seconds ثانية';
  }

  @override
  String get notificationsPrimerContextualBody =>
      'سننبهك عندما ينهي بوتك مهمة أو ينفذ روتينًا أو يحتاج إلى موافقتك.';

  @override
  String get paywallContinueFree => 'المتابعة بالخطة المجانية';

  @override
  String get paywallHeroGoalMorningTitle =>
      'شغّل موجز الصباح وبريدك الوارد تلقائيًا';

  @override
  String get paywallHeroGoalResearchTitle =>
      'امنح بوتك 30 ساعة من التصفح المباشر';

  @override
  String get paywallHeroGoalBuildTitle => 'ابنِ وانشر بمساحة يومية أكبر 20 مرة';

  @override
  String get paywallHeroGoalOrganizeTitle => 'أبقِ أسبوعك بالكامل يسير بسلاسة';

  @override
  String get starterCapDailyRoutine => 'روتين';

  @override
  String get starterCapConnectsGmail => 'Gmail';

  @override
  String get starterCapGoogleCalendar => 'التقويم';

  @override
  String get starterCapLiveBrowser => 'متصفح مباشر';

  @override
  String get starterCapPriceWatch => 'مراقبة الأسعار';

  @override
  String get starterCapDeepResearch => 'الأبحاث';

  @override
  String get starterCapLiveWebsite => 'الموقع';

  @override
  String get starterCapSlidesPdf => 'الشرائح';

  @override
  String get starterCapConnectsGithub => 'GitHub';

  @override
  String get starterCapSmartReminders => 'جدولة';

  @override
  String get starterCrewsCardTitle => 'استكشاف الفرق الجاهزة';

  @override
  String get starterCrewsCardSubtitle =>
      'أضف بوتات جاهزة للعمل أو البحث أو الحياة اليومية';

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
  String get paywallCoreBestValue => 'أفضل قيمة';

  @override
  String paywallCoreSavePercent(int percent) {
    return 'وفّر $percent٪';
  }

  @override
  String get paywallCoreTrialToggleOn => 'تم تفعيل التجربة المجانية';

  @override
  String get paywallCoreTrialToggleOff => 'تفعيل التجربة المجانية';

  @override
  String get paywallCoreMorePlans => 'المزيد من الخطط';

  @override
  String get paywallCoreFewerPlans => 'خطط أقل';

  @override
  String get paywallCoreCancelAnytime => 'يمكنك الإلغاء في أي وقت.';

  @override
  String paywallCoreTrialFreeShort(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم مجانًا',
      many: '$days يومًا مجانًا',
      few: '$days أيام مجانًا',
      two: 'يومان مجانًا',
      one: 'يوم واحد مجانًا',
      zero: '$days يوم مجانًا',
    );
    return '$_temp0';
  }

  @override
  String paywallCorePricePerWeek(String price) {
    return '$price/أسبوع';
  }

  @override
  String paywallCorePricePerMonth(String price) {
    return '$price/شهر';
  }

  @override
  String paywallCorePricePerYear(String price) {
    return '$price/سنة';
  }

  @override
  String paywallCoreStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ابدأ التجربة المجانية لمدة $days يوم',
      many: 'ابدأ التجربة المجانية لمدة $days يومًا',
      few: 'ابدأ التجربة المجانية لمدة $days أيام',
      two: 'ابدأ التجربة المجانية لمدة يومين',
      one: 'ابدأ تجربة يوم واحد المجانية',
      zero: 'ابدأ التجربة المجانية لمدة $days يوم',
    );
    return '$_temp0';
  }

  @override
  String get paywallCoreStartTrialGeneric => 'ابدأ التجربة المجانية';

  @override
  String paywallCoreCtaTrialTerms(String zero, String price) {
    return '$zero اليوم، ثم $price. يمكنك الإلغاء في أي وقت.';
  }

  @override
  String paywallCoreCtaRenewingTerms(String price) {
    return '$price. يمكنك الإلغاء في أي وقت.';
  }

  @override
  String get paywallCoreTimelineToday => 'اليوم';

  @override
  String get paywallCoreTimelineTodayBody => 'تم فتح الوصول الكامل';

  @override
  String paywallCoreTimelineDay(int day) {
    return 'اليوم $day';
  }

  @override
  String paywallCoreTimelineBillingBody(String price) {
    return 'ستتم محاسبتك بمبلغ $price، ألغِ قبل ذلك كي لا تدفع شيئًا';
  }

  @override
  String get paywallCorePrivacy => 'الخصوصية';

  @override
  String get paywallCoreTerms => 'الشروط';

  @override
  String get paywallCoreDisclosureFreeTier =>
      'الميزات الأساسية مجانية. يلزم الدفع للميزات المميزة فقط.';

  @override
  String paywallCoreDisclosure(
    String charge,
    String price,
    String cancellation,
  ) {
    return '$charge يتجدد اشتراكك تلقائيًا بسعر $price ما لم يتم إلغاؤه قبل انتهاء الفترة التجريبية أو فترة الفوترة الحالية. يمكنك الإلغاء في أي وقت من $cancellation لتجنب الرسوم التالية. الأسعار اليومية أو ما يعادلها للمقارنة فقط؛ وسيتم تحصيل مبلغ الفوترة الكامل المذكور أعلاه.';
  }

  @override
  String paywallCoreDisclosureTrialCharge(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'تجربة مجانية لمدة $days يوم، ثم $price. لا يلزم الدفع خلال الفترة التجريبية المجانية.',
      many:
          'تجربة مجانية لمدة $days يومًا، ثم $price. لا يلزم الدفع خلال الفترة التجريبية المجانية.',
      few:
          'تجربة مجانية لمدة $days أيام، ثم $price. لا يلزم الدفع خلال الفترة التجريبية المجانية.',
      two:
          'تجربة مجانية لمدة يومين، ثم $price. لا يلزم الدفع خلال الفترة التجريبية المجانية.',
      one:
          'تجربة مجانية لمدة يوم واحد، ثم $price. لا يلزم الدفع خلال الفترة التجريبية المجانية.',
      zero:
          'تجربة مجانية لمدة $days يوم، ثم $price. لا يلزم الدفع خلال الفترة التجريبية المجانية.',
    );
    return '$_temp0';
  }

  @override
  String paywallCoreDisclosurePurchaseCharge(String price) {
    return 'سيتم تحصيل $price منك بدءًا من وقت الشراء.';
  }

  @override
  String paywallCoreCancelStore(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'إعدادات اشتراكك في App Store',
      'google_play': 'إعدادات اشتراكات Google Play',
      'other': 'إعدادات اشتراكك في المتجر',
    });
    return '$_temp0';
  }

  @override
  String get defaultAssistant => 'المساعد الافتراضي';

  @override
  String get defaultAssistantHelp =>
      'عيّن Casama كمساعد الذكاء الاصطناعي الافتراضي على Android.';

  @override
  String get defaultAssistantActive => 'Casama هو مساعدك الرقمي الافتراضي.';
}
