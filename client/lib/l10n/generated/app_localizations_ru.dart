// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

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
  String get tabTitleChat => 'Чат';

  @override
  String get tabTitleCall => 'Звонок';

  @override
  String get tabTitleProject => 'Проект';

  @override
  String get tabTitleGroupChat => 'Групповой чат';

  @override
  String get loading => 'Загрузка…';

  @override
  String get retry => 'Повторить';

  @override
  String get keepGoing => 'Продолжить';

  @override
  String get keepGoingMessage => 'Продолжи с того места, где остановился.';

  @override
  String get startOver => 'Начать заново';

  @override
  String get continueRunHint =>
      'Продолжит с места остановки с новым бюджетом, не начиная запрос заново.';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get edit => 'Изменить';

  @override
  String get close => 'Закрыть';

  @override
  String get create => 'Создать';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get somethingWentWrong => 'Что-то пошло не так';

  @override
  String get errorViewHint => 'Перезапустите приложение — это должно помочь.';

  @override
  String get signInTitle => 'Вход в Casama';

  @override
  String get signUpTitle => 'Создайте аккаунт';

  @override
  String get email => 'Эл. почта';

  @override
  String get password => 'Пароль';

  @override
  String get signIn => 'Войти';

  @override
  String get signUp => 'Создать аккаунт';

  @override
  String get haveAccount => 'Уже есть аккаунт? Войти';

  @override
  String get needAccount => 'Впервые здесь? Создайте аккаунт';

  @override
  String get magicLink => 'Отправить ссылку для входа';

  @override
  String get magicLinkSent => 'Проверьте почту — там ссылка для входа.';

  @override
  String get continueWithGoogle => 'Продолжить с Google';

  @override
  String get continueWithApple => 'Продолжить с Apple';

  @override
  String get continueWithEmail => 'Продолжить с эл. почтой';

  @override
  String get moreSignInOptions => 'Другие способы';

  @override
  String get usePasswordInstead => 'Войти по паролю';

  @override
  String get checkInboxTitle => 'Проверьте входящие';

  @override
  String checkInboxBody(String email) {
    return 'Мы отправили ссылку для входа и 6-значный код на $email. Перейдите по ссылке или введите код здесь.';
  }

  @override
  String get emailCodeLabel => '6-значный код';

  @override
  String get resendLink => 'Отправить ещё раз';

  @override
  String resendLinkIn(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'Отправить ещё раз через $secondsString с';
  }

  @override
  String get useDifferentEmail => 'Указать другую почту';

  @override
  String get authWrongPassword =>
      'Эл. почта и пароль не совпадают. Попробуйте ещё раз или войдите по ссылке из письма.';

  @override
  String get authEmailNotConfirmed =>
      'Сначала подтвердите эл. почту: откройте ссылку из письма, которое мы отправили.';

  @override
  String get authCodeInvalid =>
      'Неверный или устаревший код. Проверьте последнее письмо или запросите новый.';

  @override
  String get authTooManyTries =>
      'Слишком много попыток. Подождите минуту и попробуйте ещё раз.';

  @override
  String get authEmailCheckFailed =>
      'Сейчас не удалось отправить письмо. Обновите Casama, если доступно обновление, и попробуйте ещё раз.';

  @override
  String tooManyRequestsWait(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return 'Слишком много запросов сразу. Попробуйте ещё раз через $_temp0.';
  }

  @override
  String get tooManyRequestsReady => 'Можно попробовать ещё раз.';

  @override
  String computerInUseBy(String name) {
    return '$name сейчас использует этот компьютер';
  }

  @override
  String get authAccountExists =>
      'Аккаунт с этой эл. почтой уже существует. Войдите в него.';

  @override
  String get authSignupDisabled =>
      'Этот сервер не принимает новые регистрации.';

  @override
  String get useMagicLinkInstead => 'Отправить ссылку на почту';

  @override
  String get invalidEmail => 'Введите корректный адрес эл. почты';

  @override
  String get passwordTooShort => 'Минимум 6 символов';

  @override
  String get signOut => 'Выйти';

  @override
  String get onboardingTitle => 'Настройте рабочее пространство';

  @override
  String get createWorkspace => 'Создать рабочее пространство';

  @override
  String get workspaceName => 'Название рабочего пространства';

  @override
  String get joinWorkspace => 'Присоединиться по коду приглашения';

  @override
  String get inviteCode => 'Код приглашения';

  @override
  String get join => 'Присоединиться';

  @override
  String get addModelKeyTitle => 'Добавить ключ модели';

  @override
  String get addModelKeyBody =>
      'Боты используют ваш собственный ключ провайдера моделей. Он хранится в зашифрованном виде и больше не показывается.';

  @override
  String get provider => 'Провайдер';

  @override
  String get label => 'Метка';

  @override
  String get apiKey => 'API-ключ';

  @override
  String get baseUrl => 'Базовый URL';

  @override
  String get testKey => 'Проверить ключ';

  @override
  String keyOk(String model, int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'Ключ работает ($model, $msString мс)';
  }

  @override
  String keyFailed(String error) {
    return 'Ошибка проверки ключа: $error';
  }

  @override
  String get createFirstBot => 'Создайте первого бота';

  @override
  String get botName => 'Имя бота';

  @override
  String get model => 'Модель';

  @override
  String get persona => 'Инструкции';

  @override
  String get personaHint =>
      'Что делает бот и как ему работать. Роль заполнит это поле за вас — меняйте как угодно.';

  @override
  String get modelKey => 'Ключ модели';

  @override
  String get navComputer => 'Компьютер';

  @override
  String get navChats => 'Чаты';

  @override
  String get navTasks => 'Задачи';

  @override
  String get settingsConnectionsSection => 'Подключения';

  @override
  String get advanced => 'Дополнительно';

  @override
  String get settingsAdvancedSummary => 'Секреты, компьютеры, устройства';

  @override
  String get bots => 'Боты';

  @override
  String get newBot => 'Новый бот';

  @override
  String get noBots => 'Ботов пока нет';

  @override
  String get botStatusIdle => 'Свободен';

  @override
  String get botStatusWorking => 'Работает';

  @override
  String get botStatusWaiting => 'Ждёт вас';

  @override
  String sidebarMoreWorking(int count) {
    return 'Ещё в работе: $count';
  }

  @override
  String get botStatusDisabled => 'Отключён';

  @override
  String costToday(String cost) {
    return '$cost за сегодня';
  }

  @override
  String get newChat => 'Новый чат';

  @override
  String get conversations => 'Беседы';

  @override
  String messageHint(String bot) {
    return 'Написать $bot';
  }

  @override
  String messageHintWithApps(String bot) {
    return 'Написать $bot · @ — упомянуть приложение';
  }

  @override
  String get mentionSectionBots => 'Боты';

  @override
  String get mentionSectionApps => 'Приложения';

  @override
  String get mentionSectionAddToBot => 'Добавить этому боту';

  @override
  String get mentionSectionConnect => 'Подключить';

  @override
  String get mentionSectionStartGroup => 'Начать групповой чат';

  @override
  String get mentionBadgeBot => 'Бот';

  @override
  String get mentionBadgeApp => 'Приложение';

  @override
  String get mentionAddAction => 'Добавить';

  @override
  String get mentionConnectAction => 'Подключить';

  @override
  String get mentionMaxApps =>
      'В одном сообщении можно упомянуть до 3 приложений.';

  @override
  String get mentionRemovedApp => 'Удалённое приложение';

  @override
  String get send => 'Отправить';

  @override
  String get stop => 'Остановить';

  @override
  String get thinking => 'Думает…';

  @override
  String get chatTakingLonger => 'Дольше обычного…';

  @override
  String get chatDelayed =>
      'Чаты работают с задержкой. Нажмите, чтобы узнать статус';

  @override
  String get checkingItsWork => 'Проверяет свою работу…';

  @override
  String get mapFullScreen => 'На весь экран';

  @override
  String get mapTitle => 'Карта';

  @override
  String runFailed(String message) {
    return '$message';
  }

  @override
  String get runCancelled => 'Остановлено.';

  @override
  String emptyChat(String bot) {
    return 'Поздоровайтесь с $bot.';
  }

  @override
  String get toolRunning => 'Выполняется';

  @override
  String get toolFailedLabel => 'Не удалось';

  @override
  String get toolOutput => 'Вывод';

  @override
  String get remembered => 'Что-то запомнил';

  @override
  String skillLoaded(String name) {
    return 'Загружен навык «$name»';
  }

  @override
  String checkpointSaved(String label) {
    return 'Сохранена точка восстановления: $label';
  }

  @override
  String computerState(String state) {
    return 'Компьютер: $state';
  }

  @override
  String get activity => 'Активность';

  @override
  String get timelineTitle => 'Хронология запусков';

  @override
  String get allEvents => 'Все';

  @override
  String get filterTools => 'Инструменты';

  @override
  String get filterMessages => 'Сообщения';

  @override
  String get filterSystem => 'Система';

  @override
  String get restore => 'Восстановить';

  @override
  String get restoreConfirm =>
      'Вернуться к этой точке восстановления? Файлы, изменённые после неё, будут заменены.';

  @override
  String get restored => 'Файлы возвращены к точке восстановления.';

  @override
  String get noRuns => 'Запусков пока нет.';

  @override
  String get computerTitle => 'Компьютер';

  @override
  String get computerStart => 'Запустить';

  @override
  String get computerSleep => 'Усыпить';

  @override
  String get screen => 'Экран';

  @override
  String get terminal => 'Терминал';

  @override
  String get files => 'Файлы';

  @override
  String get noScreen =>
      'На экране пока пусто. Здесь появится страница браузера бота.';

  @override
  String get refresh => 'Обновить';

  @override
  String get upload => 'Загрузить';

  @override
  String get download => 'Скачать';

  @override
  String get emptyFolder => 'Эта папка пуста';

  @override
  String get noCheckpoints =>
      'Они сохраняются автоматически перед рискованными изменениями, чтобы вы могли всё отменить.';

  @override
  String get computerAsleep =>
      'Компьютер спит. Его файлы сохранены, и он проснётся, когда понадобится.';

  @override
  String get connectTerminal => 'Подключить';

  @override
  String get terminalDisconnected => 'Отключено.';

  @override
  String get terminalReconnecting =>
      'Сервер перезапускается, переподключаемся…';

  @override
  String get memory => 'Память';

  @override
  String get noMemories => 'Записей памяти пока нет.';

  @override
  String get noMemoriesMatch => 'Ничего не найдено в памяти.';

  @override
  String get clearSearch => 'Очистить';

  @override
  String get addMemory => 'Добавить запись памяти';

  @override
  String get addMemoryHelp =>
      'То, что бот всегда должен знать о вас или вашей работе.';

  @override
  String get addMemoryFactHint =>
      'Например: наш финансовый год начинается в апреле.';

  @override
  String get addMemoryPreferenceHint =>
      'Например: пиши сводки не длиннее пяти пунктов.';

  @override
  String get memoryAdded => 'Запись добавлена в память';

  @override
  String get pin => 'Закрепить';

  @override
  String get unpin => 'Открепить';

  @override
  String get deleteMemoryConfirm =>
      'Забыть это? Отменить действие не получится.';

  @override
  String get skills => 'Навыки';

  @override
  String get noSkills =>
      'Навыков пока нет. Навыки — это инструкции, которые боты загружают, когда они нужны.';

  @override
  String get newSkill => 'Новый навык';

  @override
  String get skillName => 'Название (строчные буквы, дефисы)';

  @override
  String get skillDescription => 'Краткое описание в одну строку';

  @override
  String get skillBody => 'Инструкции (Markdown)';

  @override
  String get enabled => 'Включено';

  @override
  String get settings => 'Настройки';

  @override
  String get workspace => 'Рабочее пространство';

  @override
  String get switchWorkspace => 'Сменить пространство';

  @override
  String get modelKeys => 'Ключи моделей';

  @override
  String get moreProviders => 'Другие провайдеры';

  @override
  String get integrationsAdvancedSummary => 'Composio, Pipedream, свои серверы';

  @override
  String get toolPermissions => 'Права инструментов';

  @override
  String get devicesAdvancedSummary =>
      'Срок хранения, приватные модели, боты с доступом';

  @override
  String get companionAdvancedSummary =>
      'Команды, локальные инструменты (MCP), агенты для кода';

  @override
  String get noKeys => 'Ключей моделей пока нет.';

  @override
  String get addKey => 'Добавить ключ';

  @override
  String get usage => 'Использование';

  @override
  String get language => 'Язык';

  @override
  String inviteSent(String email) {
    return 'Приглашение отправлено на $email.';
  }

  @override
  String get botProfile => 'Профиль бота';

  @override
  String get groupMembers => 'Боты в этом чате';

  @override
  String get groupMembersHelp =>
      'У каждого своя память и настройки. Нажмите на бота, чтобы открыть его профиль.';

  @override
  String get botAdvancedSummary =>
      'Мессенджеры, ссылки, правила, отслеживания, плагины, активность';

  @override
  String get botActivityRow => 'Каждый запуск, шаг за шагом';

  @override
  String get createBotAdvancedSummary => 'Ключ модели и модель';

  @override
  String get botProfileSection => 'Профиль';

  @override
  String get botBrain => 'Мозг';

  @override
  String get botAbilities => 'Умения';

  @override
  String get botSchedule => 'Расписание';

  @override
  String get chatComputerLive => 'Работает на своём компьютере';

  @override
  String get autonomy => 'Самостоятельность';

  @override
  String get autonomyAskAlways => 'Спрашивать перед действием';

  @override
  String get autonomyAskRisky => 'Спрашивать перед рискованными действиями';

  @override
  String get autonomyAutonomous => 'Действовать самостоятельно';

  @override
  String get saved => 'Сохранено.';

  @override
  String get justNow => 'только что';

  @override
  String minutesAgo(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString минуты назад',
      many: '$nString минут назад',
      few: '$nString минуты назад',
      one: '$nString минуту назад',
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
      other: '$nString часа назад',
      many: '$nString часов назад',
      few: '$nString часа назад',
      one: '$nString час назад',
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
      other: '$nString дня назад',
      many: '$nString дней назад',
      few: '$nString дня назад',
      one: '$nString день назад',
    );
    return '$_temp0';
  }

  @override
  String get aBot => 'Бот';

  @override
  String get addIntegration => 'Добавить интеграцию';

  @override
  String get addSecret => 'Добавить секрет';

  @override
  String get allowedHosts => 'Разрешённые хосты';

  @override
  String get allowedHostsHelp => 'Через запятую, например api.github.com';

  @override
  String get alwaysAllow => 'Всегда разрешать';

  @override
  String get approval => 'Одобрение';

  @override
  String get approvalAlreadyDecided =>
      'Решение по этому запросу уже принято, или срок его действия истёк.';

  @override
  String get approvals => 'Одобрения';

  @override
  String get approve => 'Одобрить';

  @override
  String get approved => 'Одобрено';

  @override
  String get authHeaderOptional => 'Заголовок Authorization (необязательно)';

  @override
  String get authSecretName =>
      'Название секрета для авторизации (необязательно)';

  @override
  String get authSecretNameHelp =>
      'Название секрета из раздела «Настройки › Секреты», передаётся как bearer-токен';

  @override
  String get baseUrlOptional => 'Базовый URL (необязательно)';

  @override
  String get blankBot => 'Чистый лист';

  @override
  String get defaultBotName => 'Chief';

  @override
  String get chooseModel => 'Выберите модель';

  @override
  String get createBotNeedsModel =>
      'Чтобы создать этого бота, сначала выберите модель выше.';

  @override
  String get createBotKeyRejected =>
      'Провайдер отклонил этот ключ. Проверьте его в «Настройки → Ключи моделей» или выберите другой.';

  @override
  String get createBotDiscardTitle => 'Удалить черновик бота?';

  @override
  String get createBotDiscardBody => 'Введённые данные будут потеряны.';

  @override
  String get searchModels => 'Поиск или ввод ID модели';

  @override
  String get recommendedModels => 'Рекомендуемые';

  @override
  String get allModels => 'Все модели';

  @override
  String useCustomModel(String id) {
    return 'Использовать «$id»';
  }

  @override
  String modelListFallback(String reason) {
    return 'Показаны предложенные модели. $reason Вы по-прежнему можете ввести любой ID модели.';
  }

  @override
  String get noModelsFound => 'Подходящих моделей нет.';

  @override
  String get addModelKeyFirst =>
      'Сначала добавьте ключ модели. Он нужен боту для работы; ключ хранится в зашифрованном виде и больше не показывается.';

  @override
  String get composioToolkits =>
      'Наборы инструментов (через запятую, например github, gmail)';

  @override
  String get copySecret => 'Скопировать секрет';

  @override
  String get cronExpression => 'Cron-выражение';

  @override
  String get cronHelp => 'минута час день месяц день_недели';

  @override
  String get denied => 'Отклонено';

  @override
  String get deny => 'Отклонить';

  @override
  String get everyHour => 'Каждый час';

  @override
  String get expired => 'Истекло';

  @override
  String get inbox => 'Входящие';

  @override
  String get integrationName => 'Название';

  @override
  String get integrationNameHelp => 'Строчные буквы, цифры и подчёркивания';

  @override
  String get integrationType => 'Тип';

  @override
  String get integrations => 'Интеграции';

  @override
  String get kindMcp => 'MCP-сервер';

  @override
  String get kindOpenapi => 'OpenAPI';

  @override
  String get markAllRead => 'Отметить всё прочитанным';

  @override
  String get newRoutine => 'Новый сценарий';

  @override
  String get noIntegrationsForBot =>
      'Сначала добавьте интеграции в настройках, а затем включите их здесь для этого бота.';

  @override
  String get noRoutines => 'Сценариев пока нет';

  @override
  String get noSecrets => 'Секретов пока нет';

  @override
  String get notifications => 'Уведомления';

  @override
  String get openInbox => 'Открыть «Входящие»';

  @override
  String get pipedreamApps => 'Приложения (через запятую)';

  @override
  String get pipedreamClientId => 'Client ID';

  @override
  String get pipedreamClientSecret => 'Client secret';

  @override
  String get pipedreamProject => 'ID проекта';

  @override
  String get riskHigh => 'Высокий риск';

  @override
  String get riskLow => 'Низкий риск';

  @override
  String get riskMedium => 'Средний риск';

  @override
  String get routineGithub => 'По событиям GitHub';

  @override
  String get routineInstructions => 'Инструкции';

  @override
  String get routineInstructionsHint => 'Что бот должен делать каждый раз?';

  @override
  String get routineName => 'Название';

  @override
  String get routineEditTitle => 'Изменить сценарий';

  @override
  String get routineEditSubtitle => 'Измените действия и время запуска.';

  @override
  String get routineRecentRuns => 'Недавние запуски';

  @override
  String get routineNoRuns => 'Ещё не запускался.';

  @override
  String get routineSaved => 'Сценарий сохранён';

  @override
  String get routineStarted => 'Сценарий запущен';

  @override
  String get routineWebhook => 'По вебхуку';

  @override
  String get routines => 'Сценарии';

  @override
  String get routineAdvancedSummary =>
      'Триггеры GitHub и вебхуков, cron, часовой пояс';

  @override
  String get routineRepeatDaily => 'Каждый день';

  @override
  String get routineRepeatWeekdays => 'По будням';

  @override
  String get routineRepeatWeekly => 'Каждую неделю';

  @override
  String get routineDay => 'День';

  @override
  String get routineTimeLabel => 'Время';

  @override
  String get routineRunsAt => 'Запускается в';

  @override
  String routineTimesIn(String timezone) {
    return 'Часовой пояс: $timezone';
  }

  @override
  String routineCustomSchedule(String schedule) {
    return 'Своё: $schedule';
  }

  @override
  String get routineOtherTriggers => 'Другие триггеры';

  @override
  String cronEveryMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Каждые $nString минуты',
      many: 'Каждые $nString минут',
      few: 'Каждые $nString минуты',
      one: 'Каждую $nString минуту',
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
      other: 'Каждые $nString часа',
      many: 'Каждые $nString часов',
      few: 'Каждые $nString часа',
      one: 'Каждый $nString час',
    );
    return '$_temp0';
  }

  @override
  String cronHourlyAt(String minute) {
    return 'Каждый час в :$minute';
  }

  @override
  String cronDailyAt(String time) {
    return 'Каждый день в $time';
  }

  @override
  String cronWeekdaysAt(String time) {
    return 'По будням в $time';
  }

  @override
  String cronWeekendsAt(String time) {
    return 'По выходным в $time';
  }

  @override
  String cronDaysAt(String days, String time) {
    return '$days в $time';
  }

  @override
  String cronMonthlyAt(int day, String time) {
    return '$day-го числа каждого месяца в $time';
  }

  @override
  String cronAnd(String items, String last) {
    return '$items и $last';
  }

  @override
  String cronDays(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'по воскресеньям',
      'mon': 'по понедельникам',
      'tue': 'по вторникам',
      'wed': 'по средам',
      'thu': 'по четвергам',
      'fri': 'по пятницам',
      'sat': 'по субботам',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String cronDay(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'Воскресенье',
      'mon': 'Понедельник',
      'tue': 'Вторник',
      'wed': 'Среда',
      'thu': 'Четверг',
      'fri': 'Пятница',
      'sat': 'Суббота',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String get headlessScreenTitle =>
      'Смотрите за работой бота в реальном времени';

  @override
  String get headlessScreenEmpty =>
      'Этот компьютер работает в режиме только браузера, чтобы меньше нагружать память. Веб-страницы появятся здесь, когда бот их откроет. Переключитесь на рабочий стол, чтобы видеть и контролировать также другие приложения.';

  @override
  String get headlessScreenChecking =>
      'Проверяем страницы каждые несколько секунд';

  @override
  String get headlessBrowserOnly => 'Только браузер';

  @override
  String get switchedToDesktopHere =>
      'Включён рабочий стол. Его экран появится здесь, когда запустится.';

  @override
  String get desktopBarLabel => 'Рабочий стол · расходует больше памяти';

  @override
  String get switchToBrowserOnly => 'Переключить на «Только браузер»';

  @override
  String get switchingToBrowserOnly => 'Переключение на «Только браузер»…';

  @override
  String get switchedToBrowserOnly =>
      'Включён режим «Только браузер». Теперь расходуется меньше памяти.';

  @override
  String get runNow => 'Запустить сейчас';

  @override
  String get secretName => 'Название';

  @override
  String get secretNameHelp => 'Заглавные буквы, например GITHUB_TOKEN';

  @override
  String get secretValue => 'Значение';

  @override
  String get secrets => 'Секреты';

  @override
  String get serverUrl => 'URL сервера';

  @override
  String get specUrl => 'URL спецификации OpenAPI';

  @override
  String get startFrom => 'Роль';

  @override
  String get storedEncrypted =>
      'Хранится в зашифрованном виде; больше не показывается';

  @override
  String get taskBlocked => 'Заблокировано';

  @override
  String get taskDoing => 'В работе';

  @override
  String get taskDone => 'Готово';

  @override
  String get taskTodo => 'Сделать';

  @override
  String get test => 'Проверить';

  @override
  String get timezone => 'Часовой пояс';

  @override
  String get triggerGithub => 'GitHub';

  @override
  String get triggerSchedule => 'Повторы';

  @override
  String get triggerWebhook => 'Вебхук';

  @override
  String get viewRun => 'Смотреть запуск';

  @override
  String get webhookCreated => 'Вебхук создан';

  @override
  String get webhookSecret => 'Секрет подписи';

  @override
  String get webhookShownOnce =>
      'Скопируйте секрет подписи сейчас. Он показывается только один раз.';

  @override
  String get webhookUrl => 'URL';

  @override
  String botWantsTo(String bot, String summary) {
    return '$bot: $summary';
  }

  @override
  String integrationFailed(String error) {
    return 'Ошибка подключения: $error';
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
      other: 'Подключено: $nString инструмента',
      many: 'Подключено: $nString инструментов',
      few: 'Подключено: $nString инструмента',
      one: 'Подключено: $nString инструмент',
    );
    return '$_temp0';
  }

  @override
  String nextRun(String when) {
    return 'Следующий: $when';
  }

  @override
  String onlySentTo(String hosts) {
    return 'Отправляется только на $hosts';
  }

  @override
  String requestedAgo(String when) {
    return 'запрошено $when';
  }

  @override
  String routineSchedule(String cron, String timezone) {
    return '$cron ($timezone)';
  }

  @override
  String templateIncludesRoutines(String names) {
    return 'Включает сценарии: $names.';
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
      other: '$nString инструмента',
      many: '$nString инструментов',
      few: '$nString инструмента',
      one: '$nString инструмент',
    );
    return '$_temp0';
  }

  @override
  String get botBackInControl => 'Бот снова управляет экраном';

  @override
  String get botComputer => 'Компьютер';

  @override
  String get botComputerDefault =>
      'Его личный компьютер, если он есть, иначе командный';

  @override
  String get botInControl => 'Бот у руля';

  @override
  String get computerName => 'Название';

  @override
  String get computers => 'Компьютеры';

  @override
  String get connectingLive => 'Подключение…';

  @override
  String get dismiss => 'Скрыть';

  @override
  String get renameTopic => 'Переименовать';

  @override
  String get library => 'Библиотека';

  @override
  String get navLibrary => 'Библиотека';

  @override
  String get librarySearchHint => 'Поиск по библиотеке';

  @override
  String get libraryFilterAll => 'Всё';

  @override
  String get libraryFilterPages => 'Сайты и игры';

  @override
  String get libraryFilterImages => 'Изображения';

  @override
  String get libraryFilterVideos => 'Видео';

  @override
  String get libraryFilterAudio => 'Аудио';

  @override
  String get libraryFilterDocuments => 'Документы';

  @override
  String get libraryFilterFiles => 'Файлы';

  @override
  String get creationKindPage => 'Страница';

  @override
  String get creationKindImage => 'Изображение';

  @override
  String get creationKindVideo => 'Видео';

  @override
  String get creationKindAudio => 'Аудио';

  @override
  String get creationKindDocument => 'Документ';

  @override
  String get creationKindFile => 'Файл';

  @override
  String get libraryPinned => 'Закреплённые';

  @override
  String get libraryToday => 'Сегодня';

  @override
  String get libraryYesterday => 'Вчера';

  @override
  String get libraryThisWeek => 'На этой неделе';

  @override
  String get libraryEarlier => 'Ранее';

  @override
  String get videoCantPlay =>
      'Это видео не воспроизводится на этом устройстве.';

  @override
  String get libraryEmptyTitle => 'Что сделаем первым?';

  @override
  String get libraryEmptyBody =>
      'Выберите идею — бот сразу начнёт. Всё, что создадут боты, автоматически попадает сюда.';

  @override
  String get libraryNoMatch => 'Ничего подходящего нет.';

  @override
  String get libraryStarterGame => 'Небольшая игра';

  @override
  String get libraryStarterGamePrompt =>
      'Сделай небольшую игру, в которую можно играть прямо в браузере.';

  @override
  String get libraryStarterLogo => 'Логотип';

  @override
  String get libraryStarterLogoPrompt =>
      'Придумай и нарисуй логотип для моего проекта.';

  @override
  String get libraryStarterSite => 'Одностраничный сайт';

  @override
  String get libraryStarterSitePrompt =>
      'Сделай одностраничный сайт для моего бизнеса.';

  @override
  String get libraryStarterVideo => 'Короткое видео';

  @override
  String get libraryStarterVideoPrompt => 'Сделай короткое видео про ';

  @override
  String get libraryStarterCard => 'Открытка ко дню рождения';

  @override
  String get libraryStarterCardPrompt => 'Сделай открытку ко дню рождения для ';

  @override
  String get libraryStarterReport => 'Отчёт';

  @override
  String get libraryStarterReportPrompt => 'Изучи тему и напиши отчёт про ';

  @override
  String get libraryStarterElse => 'Что-нибудь другое…';

  @override
  String get creationOpen => 'Открыть';

  @override
  String get creationPlay => 'Играть';

  @override
  String get creationView => 'Смотреть';

  @override
  String get creationChangeIt => 'Изменить';

  @override
  String creationChangeDraft(String title) {
    return 'О «$title»: ';
  }

  @override
  String creationMadeBy(String bot) {
    return 'Создал $bot';
  }

  @override
  String creationVersion(int n) {
    return 'версия $n';
  }

  @override
  String creationFromChat(String bot) {
    return 'Из чата с $bot';
  }

  @override
  String creationFromBot(String bot) {
    return 'Создал $bot';
  }

  @override
  String get creationFromHelp => 'Перейти к беседе';

  @override
  String get creationDetails => 'Подробности';

  @override
  String get creationAlongside => 'Создано вместе';

  @override
  String creationDeleted(String title) {
    return 'Удалено «$title»';
  }

  @override
  String get showInLibrary => 'Показать в библиотеке';

  @override
  String get pinInLibrary => 'Закрепить в библиотеке';

  @override
  String get libraryItemNotFound =>
      'Этого ещё нет в библиотеке. Попробуйте ещё раз через мгновение.';

  @override
  String creationPinned(String title) {
    return 'Закреплено: «$title»';
  }

  @override
  String creationUnpinned(String title) {
    return 'Откреплено: «$title»';
  }

  @override
  String pageCardUpdated(int version) {
    return 'Обновлено · версия $version';
  }

  @override
  String get madeHere => 'Создано здесь';

  @override
  String madeHereEmpty(String bot) {
    return '$bot пока ничего не создал.';
  }

  @override
  String get madeHereThisChat => 'В этом чате';

  @override
  String madeHereByBot(String bot) {
    return 'Создал $bot';
  }

  @override
  String madeHereElsewhere(String bot) {
    return 'Другие работы $bot';
  }

  @override
  String madeHereCount(String count) {
    return 'Создано здесь ($count)';
  }

  @override
  String get sidePanelComputer => 'Компьютер';

  @override
  String get madeForTicket => 'Создано для этого тикета';

  @override
  String get libraryCantChangePicked =>
      'Менять это может только тот, для кого это создано, или администраторы бота.';

  @override
  String libraryDeletedSeveral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count элемента',
      many: 'Удалено $count элементов',
      few: 'Удалено $count элемента',
      one: 'Удалён $count элемент',
    );
    return '$_temp0';
  }

  @override
  String librarySelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count',
      many: 'Выбрано $count',
      few: 'Выбрано $count',
      one: 'Выбран $count',
    );
    return '$_temp0';
  }

  @override
  String get librarySortNewest => 'Сначала новые';

  @override
  String get librarySortOpened => 'Недавно открытые';

  @override
  String get librarySortName => 'По названию';

  @override
  String get libraryScopeMine => 'Создано для меня';

  @override
  String get libraryScopeWorkspace => 'Всё рабочее пространство';

  @override
  String get libraryFilterSort => 'Сортировка и фильтры';

  @override
  String get creationWhoCanSee => 'Кто может видеть';

  @override
  String get libraryTile => 'Библиотека';

  @override
  String get libraryTileHelp => 'Что он создал';

  @override
  String get regenerateReply => 'Ответить заново';

  @override
  String get deleteMessage => 'Удалить сообщение';

  @override
  String get deleteMessageTitle => 'Удалить это сообщение?';

  @override
  String get deleteMessageBody =>
      'Оно исчезнет у всех в этом чате. Соседние сообщения останутся.';

  @override
  String get messageDeleted => 'Сообщение удалено';

  @override
  String get findInChat => 'Найти в чате';

  @override
  String get findInChatHint => 'Поиск в этом чате';

  @override
  String findInChatCount(int index, int count) {
    return '$index из $count';
  }

  @override
  String get findInChatNone => 'Совпадений нет';

  @override
  String get findPrevious => 'Предыдущее совпадение';

  @override
  String get findNext => 'Следующее совпадение';

  @override
  String get closeFind => 'Закрыть поиск';

  @override
  String get pinTopic => 'Закрепить';

  @override
  String get unpinTopic => 'Открепить';

  @override
  String get inAppAlertReview => 'Проверить';

  @override
  String get forBot => 'Для бота';

  @override
  String get handBack => 'Вернуть управление';

  @override
  String get handBackNote => 'Заметка для бота (необязательно)';

  @override
  String get handBackNoteHint => 'Например: я вошёл, продолжай';

  @override
  String get live => 'Эфир';

  @override
  String get liveView => 'Живой экран';

  @override
  String get liveViewHelp =>
      'Смотрите за работой компьютера в реальном времени и берите управление, когда нужно.';

  @override
  String get newComputer => 'Новый компьютер';

  @override
  String get newComputerHelp =>
      'Личный компьютер принадлежит одному боту. Его файлы хранятся отдельно от командного компьютера.';

  @override
  String get openLiveView => 'Открыть живой экран';

  @override
  String get liveExpand => 'На весь экран';

  @override
  String get liveCopy => 'Копировать';

  @override
  String get liveScreenshot => 'Снимок экрана';

  @override
  String get liveScreenshots => 'Снимки экрана';

  @override
  String get liveScreenshotsHelp =>
      'Живое видео не проходит через эту сеть, поэтому экран обновляется примерно раз в секунду.';

  @override
  String get liveReconnecting => 'Переподключение…';

  @override
  String get liveReconnectingHelp =>
      'Живое видео прервалось (возможно, сервер перезапускается). Переподключаемся; пока показываются снимки.';

  @override
  String get liveTryAgain => 'Повторить';

  @override
  String get liveDroppedHelp =>
      'Живое видео не вернулось, поэтому экран обновляется примерно раз в секунду. Нажмите «Повторить».';

  @override
  String get liveMore => 'Ещё';

  @override
  String get liveSaveScreenshot => 'Сохранить снимок';

  @override
  String get liveCopyFromComputer => 'Скопировать с компьютера';

  @override
  String get livePasteToComputer => 'Вставить на компьютер';

  @override
  String get liveRotateHint =>
      'Поверните телефон горизонтально, чтобы экран стал больше';

  @override
  String get liveWatching => 'Просмотр';

  @override
  String get liveCopied => 'Скопировано с компьютера.';

  @override
  String get liveNothingCopied =>
      'Ничего не скопировано. Сначала выделите что-нибудь на компьютере.';

  @override
  String get livePasteEmpty => 'Буфер обмена пуст.';

  @override
  String get liveMinimize => 'Назад на боковую панель';

  @override
  String get liveShownFullScreen => 'Живой экран открыт на весь экран.';

  @override
  String get liveStillWatching => 'Вы ещё смотрите?';

  @override
  String get liveStillWatchingHelp =>
      'Чтобы экономить энергию, компьютер засыпает, когда никто не смотрит.';

  @override
  String get liveKeepWatching => 'Смотреть дальше';

  @override
  String get livePausedToSavePower => 'Приостановлено для экономии энергии';

  @override
  String get livePausedToSavePowerHelp =>
      'Никто не смотрел, поэтому компьютер отдыхает. Нажмите «Продолжить», чтобы разбудить его.';

  @override
  String get liveResume => 'Продолжить';

  @override
  String get paused => 'На паузе';

  @override
  String get pausedUserInControl => 'На паузе: человек управляет экраном';

  @override
  String get letBotUseTerminal => 'Разрешить терминал и файлы';

  @override
  String get screenHandedBack => 'Управление возвращено';

  @override
  String get privateComputer => 'Личный компьютер';

  @override
  String get profileDesktop => 'Рабочий стол';

  @override
  String get profileHeadless => 'Без рабочего стола';

  @override
  String get rename => 'Переименовать';

  @override
  String get rightClickNextTap => 'Правый клик при следующем нажатии';

  @override
  String get screenshotMode =>
      'Снимки экрана (живое видео недоступно в этой сети)';

  @override
  String get showKeyboard => 'Клавиатура';

  @override
  String get someoneElseInControl => 'Экраном управляет кто-то другой';

  @override
  String get switchToDesktop => 'Переключить на рабочий стол';

  @override
  String get switchToHeadless => 'Переключить в режим без рабочего стола';

  @override
  String get switchProfileConfirm =>
      'Для переключения компьютер перезагрузится. Ваши файлы сохранятся, но все текущие задачи остановятся.';

  @override
  String get switchProfileButton => 'Переключить';

  @override
  String get switchingToDesktop => 'Переключение на рабочий стол…';

  @override
  String get switchingToHeadless => 'Переключение в режим без рабочего стола…';

  @override
  String get switchedToDesktop =>
      'Включён рабочий стол. Откройте живой экран, чтобы наблюдать за ним.';

  @override
  String get switchedToHeadless =>
      'Включён режим без рабочего стола. Теперь он расходует меньше памяти.';

  @override
  String get takeControl => 'Взять управление';

  @override
  String get takeoverCompleted => 'Управление возвращено';

  @override
  String get takeoverDismissed => 'Отклонено';

  @override
  String get takeoverPrivacy =>
      'Пока вы управляете экраном, бот на паузе — он не видит, что вы делаете и вводите.';

  @override
  String get liveShellOnTooltip =>
      'Разрешить боту пользоваться терминалом и файлами, пока вы управляете экраном';

  @override
  String get liveShellOffTooltip =>
      'Приостановить терминал и файлы бота, пока вы управляете экраном';

  @override
  String get liveShellOnNote =>
      'Бот может продолжать пользоваться терминалом и файлами, но не видит экран и не управляет им, пока вы не вернёте управление.';

  @override
  String get liveShellOffNote =>
      'Бот полностью на паузе, пока вы не вернёте управление.';

  @override
  String get teamComputer => 'Командный компьютер';

  @override
  String get withDesktop => 'С рабочим столом';

  @override
  String get withDesktopHelp =>
      'Добавляет экран для живого просмотра; расходует больше памяти';

  @override
  String get youAreInControl => 'Управление у вас';

  @override
  String botAsksForHelp(String reason) {
    return 'Бот спрашивает: $reason';
  }

  @override
  String botNeedsHelp(String bot) {
    return '$bot просит помощи';
  }

  @override
  String deleteComputerConfirm(String name) {
    return 'Удалить «$name»? Все его файлы, снимки и точки восстановления тоже будут удалены.';
  }

  @override
  String latencyMs(int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return '$msString мс';
  }

  @override
  String privateComputerOf(String bot) {
    return 'Компьютер $bot';
  }

  @override
  String get micPermissionNeeded =>
      'Разрешите доступ к микрофону для диктовки.';

  @override
  String get dictationEmpty => 'Речь не распознана. Попробуйте ещё раз.';

  @override
  String get startCall => 'Начать голосовой звонок';

  @override
  String get stopDictation => 'Остановить и расшифровать';

  @override
  String get dictate => 'Диктовать';

  @override
  String get dictateOnDevice => 'Диктовать на этом устройстве';

  @override
  String get stopListening => 'Остановить запись';

  @override
  String get dictationRetry => 'Повторить';

  @override
  String get dictationSayAgain => 'Скажите ещё раз';

  @override
  String get dictationFailed => 'Не удалось распознать речь.';

  @override
  String get dictationFailedUseDevice =>
      'Не удалось распознать речь. Скажите ещё раз — запись обработает ваше устройство.';

  @override
  String get dictationNoServiceUseDevice =>
      'Диктовка не настроена для этого рабочего пространства. Вместо этого может слушать ваше устройство.';

  @override
  String get dictationDeviceFailed =>
      'Системная диктовка на устройстве перестала работать, поэтому микрофон снова обрабатывает Casama.';

  @override
  String get dictationDevicePermission =>
      'Разрешите распознавание речи, чтобы диктовать на этом устройстве.';

  @override
  String get readAloud => 'Читать вслух';

  @override
  String get callConnecting => 'Соединение…';

  @override
  String get callLive => 'В эфире';

  @override
  String get callEnded => 'Звонок завершён';

  @override
  String get callEndedIdle => 'Звонок завершён после 2 минут тишины.';

  @override
  String get callFailed => 'Не удалось соединить звонок.';

  @override
  String get callListening => 'Слушает';

  @override
  String get callSpeaking => 'Говорит';

  @override
  String get callWorking => 'Работает над задачей';

  @override
  String get callMutedState => 'Микрофон выкл.';

  @override
  String get callCaptions => 'Субтитры';

  @override
  String get callSpeaker => 'Динамик';

  @override
  String get callEarpiece => 'Телефон';

  @override
  String get callBluetooth => 'Bluetooth';

  @override
  String get callHeadphones => 'Наушники';

  @override
  String get callAudioOutput => 'Воспроизводить звонок через';

  @override
  String toolDoing(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'Меняет фото',
      'memory_search': 'Ищет в памяти',
      'memory_write': 'Сохраняет в память',
      'memory': 'Обновляет память',
      'knowledge_search': 'Ищет в знаниях',
      'web_search': 'Ищет в интернете',
      'web': 'Читает веб-страницу',
      'browser_open': 'Открывает сайт',
      'browser_click': 'Нажимает на странице',
      'browser_type': 'Вводит текст на странице',
      'browser_press': 'Нажимает клавишу',
      'browser_scroll': 'Прокручивает страницу',
      'browser_look': 'Смотрит на страницу',
      'desktop_click': 'Нажимает на экране',
      'desktop_type': 'Вводит текст',
      'desktop_press': 'Нажимает клавиши',
      'desktop_launch': 'Открывает приложение',
      'desktop_look': 'Смотрит на экран',
      'shell': 'Работает на своём компьютере',
      'files_read': 'Читает файл',
      'files_write': 'Записывает файл',
      'files_list': 'Просматривает файлы',
      'files_search': 'Ищет файлы',
      'files_from_chat': 'Берёт файл из чата',
      'http': 'Обращается к сервису',
      'data_search': 'Ищет данные',
      'data_call': 'Получает данные',
      'skills_load': 'Готовит навык',
      'skills_create': 'Осваивает новый навык',
      'skills_update': 'Улучшает навык',
      'checkpoint': 'Сохраняет точку восстановления',
      'computer_restart': 'Перезапускает свой компьютер',
      'takeover': 'Просит вас взять управление',
      'delegate': 'Обращается к другому боту',
      'routines_list': 'Проверяет ваши сценарии',
      'routines_create': 'Настраивает сценарий',
      'routines_update': 'Обновляет сценарий',
      'routines_delete': 'Удаляет сценарий',
      'watchers_create': 'Настраивает отслеживание',
      'watchers_list': 'Проверяет ваши отслеживания',
      'watchers_delete': 'Удаляет отслеживание',
      'tasks_list': 'Проверяет ваши задачи',
      'tasks_create': 'Добавляет задачу',
      'tasks': 'Обновляет ваши задачи',
      'notify_user': 'Отправляет вам заметку',
      'usage_report': 'Проверяет использование',
      'device_read': 'Читает данные устройства',
      'device_access': 'Запрашивает доступ к устройству',
      'pages_publish': 'Публикует страницу',
      'pages': 'Обновляет страницу',
      'media': 'Создаёт изображение',
      'media_video': 'Создаёт видео',
      'bots_create': 'Создаёт нового бота',
      'bots_update': 'Обновляет бота',
      'bots_list': 'Проверяет ваших ботов',
      'bots_archive': 'Отправляет бота в архив',
      'channel_send': 'Отправляет сообщение',
      'links_ask': 'Обращается к боту контакта',
      'logins_list': 'Проверяет сохранённые логины',
      'replay_run': 'Повторяет запись шагов',
      'replay_save': 'Сохраняет запись шагов',
      'setup_apply': 'Предлагает настройку',
      'sidebar_organize': 'Организует боковую панель',
      'suggestions_add': 'Добавляет предложение',
      'teach_save_draft': 'Сохраняет черновик навыка',
      'welcome_name': 'Выбирает имя',
      'secrets_request': 'Запрашивает у вас секрет',
      'pages_list': 'Проверяет ваши страницы',
      'pages_share': 'Меняет доступ к странице',
      'projects_create': 'Начинает проект',
      'projects_status': 'Проверяет проект',
      'projects_update': 'Обновляет проект',
      'projects': 'Планирует проект',
      'payments': 'Просит провести оплату',
      'voice_call': 'Звонит в компанию',
      'voice_call_user': 'Звонит вам',
      'tools_load': 'Готовится',
      'ui_show': 'Показывает вам кое-что',
      'start_task': 'Запускает это в чате',
      'adult_sites_turn_on': 'Просит включить сайты 18+',
      'connections_attach': 'Начинает использовать приложение',
      'mail_send': 'Отправляет письмо',
      'mail_claim': 'Получает адрес электронной почты',
      'other': 'Работает над этим',
    });
    return '$_temp0';
  }

  @override
  String toolDid(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'Изменил фото',
      'memory_search': 'Искал в памяти',
      'memory_write': 'Сохранил в память',
      'memory': 'Обновил память',
      'knowledge_search': 'Искал в знаниях',
      'web_search': 'Искал в интернете',
      'web': 'Прочитал веб-страницу',
      'browser_open': 'Открыл сайт',
      'browser_click': 'Нажал на странице',
      'browser_type': 'Ввёл текст на странице',
      'browser_press': 'Нажал клавишу',
      'browser_scroll': 'Прокрутил страницу',
      'browser_look': 'Посмотрел на страницу',
      'desktop_click': 'Нажал на экране',
      'desktop_type': 'Ввёл текст',
      'desktop_press': 'Нажал клавиши',
      'desktop_launch': 'Открыл приложение',
      'desktop_look': 'Посмотрел на экран',
      'shell': 'Работал на своём компьютере',
      'files_read': 'Прочитал файл',
      'files_write': 'Записал файл',
      'files_list': 'Просмотрел файлы',
      'files_search': 'Поискал файлы',
      'files_from_chat': 'Взял файл из чата',
      'http': 'Обратился к сервису',
      'data_search': 'Поискал данные',
      'data_call': 'Получил данные',
      'skills_load': 'Использовал навык',
      'skills_create': 'Освоил новый навык',
      'skills_update': 'Улучшил навык',
      'checkpoint': 'Сохранил точку восстановления',
      'computer_restart': 'Перезапустил свой компьютер',
      'takeover': 'Попросил вас взять управление',
      'delegate': 'Обратился к другому боту',
      'routines_list': 'Проверил ваши сценарии',
      'routines_create': 'Настроил сценарий',
      'routines_update': 'Обновил сценарий',
      'routines_delete': 'Удалил сценарий',
      'watchers_create': 'Настроил отслеживание',
      'watchers_list': 'Проверил ваши отслеживания',
      'watchers_delete': 'Удалил отслеживание',
      'tasks_list': 'Проверил ваши задачи',
      'tasks_create': 'Добавил задачу',
      'tasks': 'Обновил ваши задачи',
      'notify_user': 'Отправил вам заметку',
      'usage_report': 'Проверил использование',
      'device_read': 'Прочитал данные устройства',
      'device_access': 'Запросил доступ к устройству',
      'pages_publish': 'Опубликовал страницу',
      'pages': 'Обновил страницу',
      'media': 'Создал изображение',
      'media_video': 'Создал видео',
      'bots_create': 'Создал нового бота',
      'bots_update': 'Обновил бота',
      'bots_list': 'Проверил ваших ботов',
      'bots_archive': 'Отправил бота в архив',
      'channel_send': 'Отправил сообщение',
      'links_ask': 'Спросил бота контакта',
      'logins_list': 'Проверил сохранённые логины',
      'replay_run': 'Повторил запись шагов',
      'replay_save': 'Сохранил запись шагов',
      'setup_apply': 'Предложил настройку',
      'sidebar_organize': 'Организовал боковую панель',
      'suggestions_add': 'Добавил предложение',
      'teach_save_draft': 'Сохранил черновик навыка',
      'welcome_name': 'Выбрал имя',
      'secrets_request': 'Запросил у вас секрет',
      'pages_list': 'Проверил ваши страницы',
      'pages_share': 'Изменил доступ к странице',
      'projects_create': 'Начал проект',
      'projects_status': 'Проверил проект',
      'projects_update': 'Обновил проект',
      'projects': 'Спланировал проект',
      'payments': 'Попросил провести оплату',
      'voice_call': 'Позвонил в компанию',
      'voice_call_user': 'Позвонил вам',
      'tools_load': 'Подготовился',
      'ui_show': 'Показал вам кое-что',
      'start_task': 'Запустил в чате',
      'adult_sites_turn_on': 'Попросил включить сайты 18+',
      'connections_attach': 'Начал использовать приложение',
      'mail_send': 'Отправил письмо',
      'mail_claim': 'Получил адрес электронной почты',
      'other': 'Готово',
    });
    return '$_temp0';
  }

  @override
  String toolUsingApp(String app) {
    return 'Использует $app';
  }

  @override
  String toolUsedApp(String app) {
    return 'Использовал $app';
  }

  @override
  String get toolDetails => 'Подробности';

  @override
  String approvalAsking(String bot) {
    return '$bot сначала спрашивает';
  }

  @override
  String get approvalLookClosely =>
      'Проверьте внимательно, прежде чем разрешить';

  @override
  String approvalAttachConnection(String app) {
    return 'Начать использовать $app — приложение уже подключено в этом рабочем пространстве';
  }

  @override
  String approvalDontAskAgain(String bot) {
    return 'Разрешить $bot делать это без вопросов';
  }

  @override
  String get pageShareToPublic => 'Открыть сможет любой, у кого есть ссылка';

  @override
  String get pageShareToWorkspace =>
      'Открыть сможет каждый в этом рабочем пространстве';

  @override
  String get pageShareToPrivate => 'Открыть сможете только вы';

  @override
  String approvalAllowedLine(String what) {
    return 'Разрешено: $what';
  }

  @override
  String approvalDeclinedLine(String what) {
    return 'Отклонено: $what';
  }

  @override
  String approvalExpiredLine(String what) {
    return 'Время ответа истекло: $what';
  }

  @override
  String approvalStepFailed(String what) {
    return 'Разрешено, но не получилось: $what';
  }

  @override
  String approvalStepFailedWhy(String what, String reason) {
    return 'Разрешено, но не получилось: $what. $reason';
  }

  @override
  String get callToolFailed => 'Не сработало';

  @override
  String get callToolNeedsOk => 'Ждёт вашего одобрения, чтобы продолжить';

  @override
  String get callToolAllow => 'Разрешить';

  @override
  String get callToolNotNow => 'Не сейчас';

  @override
  String get callToolAllowed => 'Разрешено. Результат появится в чате';

  @override
  String get callToolDeclined => 'Вы выбрали «Не сейчас»';

  @override
  String get callToolBackground => 'Ещё работает. Результат появится в чате';

  @override
  String get callToolInChat => 'Результат появится в чате';

  @override
  String callToolSeconds(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString с';
  }

  @override
  String get callNeedsKeyTitle => 'Для звонков нужен ключ Google AI';

  @override
  String get callNeedsKeyBody =>
      'Голосовые звонки работают через Gemini Live от Google, поэтому этому рабочему пространству нужен ключ Google AI. Он используется только для звонков: чтение вслух, диктовка, изображения и видео работают через OpenRouter. В AI Studio Google выдаёт такой ключ бесплатно: создайте его там и добавьте в разделе «Ключи моделей» — звонки сразу заработают. Добавлять ключи могут только владельцы и администраторы рабочего пространства.';

  @override
  String get callAddKey => 'Добавить ключ Google AI';

  @override
  String get callGetFreeKey => 'Получить бесплатный ключ от Google';

  @override
  String get callMicUnmute => 'Вкл. микр.';

  @override
  String get videoUnmute => 'Включить звук';

  @override
  String get callMicMute => 'Выкл. микр.';

  @override
  String get videoMute => 'Выключить звук';

  @override
  String get hangUp => 'Завершить';

  @override
  String callWith(String bot) {
    return 'Звонок с $bot';
  }

  @override
  String callSwitchTitle(String from, String to) {
    return 'Завершить звонок с $from и позвонить $to?';
  }

  @override
  String get callSwitchBody =>
      'Одновременно можно говорить только в одном звонке. Текущий сначала сохранится в своём чате.';

  @override
  String get callSwitchConfirm => 'Завершить и позвонить';

  @override
  String get callVoiceConsentTitle => 'Ваш голос передаётся в Google';

  @override
  String get callVoiceConsentBody =>
      'Во время живого звонка Casama передаёт ваш голос и всё, что вы говорите, напрямую в Google Gemini Live — он слушает и озвучивает ответы вашего бота. В Casama Cloud слова из звонка также проходят через OpenRouter в DeepSeek (для ответов) и в TypeSafe, Perplexity и OpenAI (для проверки безопасности и действий) при равной защите данных и никогда не используются для обучения ИИ. Ничего не отправляется, пока вы не согласитесь. Вы можете отключить это в любой момент в разделе «Настройки › Приватность».';

  @override
  String get callVoiceConsentAgree => 'Согласиться и позвонить';

  @override
  String get callVoiceConsentNotNow => 'Не сейчас';

  @override
  String get callEndedLost =>
      'Звонок завершился, потому что соединение пропало слишком надолго.';

  @override
  String get callMinimize => 'Свернуть';

  @override
  String get callEndCall => 'Завершить звонок';

  @override
  String get callEndAndAnswer => 'Завершить и ответить';

  @override
  String get callReconnecting => 'Переподключение…';

  @override
  String callMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '$count минута',
      zero: 'меньше минуты',
    );
    return '$_temp0';
  }

  @override
  String callBubbleLabel(String bot, String time) {
    return 'Звонок с $bot, $time, нажмите, чтобы вернуться';
  }

  @override
  String callReturnBar(String bot) {
    return 'Звонок с $bot, нажмите, чтобы вернуться';
  }

  @override
  String get callOpen => 'Открыть звонок';

  @override
  String get callOnHold => 'На удержании';

  @override
  String get callNotificationLive => 'Идёт звонок';

  @override
  String get callNotificationMuted => 'Без звука';

  @override
  String get callNotificationChannel => 'Звонки';

  @override
  String callTabTitle(String time) {
    return 'Звонок · $time';
  }

  @override
  String get callMenuShow => 'Показать звонок';

  @override
  String get callJobWorking => 'Работает над этим';

  @override
  String callJobStrip(String task) {
    return 'Работает: $task';
  }

  @override
  String callJobNeedsYou(String task) {
    return 'Ждёт вас: $task';
  }

  @override
  String get callTileWatching => 'Живой экран';

  @override
  String get callTileDone => 'Готово';

  @override
  String get callTileNeedsYou => 'Ждёт вас';

  @override
  String callTileLabel(String state) {
    return 'Экран бота: $state. Нажмите, чтобы открыть полностью';
  }

  @override
  String get callTileHide => 'Скрыть экран';

  @override
  String get screenCardLive => 'эфир';

  @override
  String screenCardLabel(String bot, String state) {
    return 'Экран $bot, $state';
  }

  @override
  String get screenCardOpen => 'Открыть на весь экран';

  @override
  String get screenCardYouHave => 'Экран у вас';

  @override
  String screenCardHeldBy(String name) {
    return 'Экран у $name';
  }

  @override
  String get screenCardMore => 'Ещё';

  @override
  String screenCardIntro(String bot) {
    return 'Экран $bot. Нажмите, чтобы смотреть, потяните, чтобы переместить.';
  }

  @override
  String get screenCardHideForNow => 'Скрыть пока';

  @override
  String get screenCardDontShow => 'Не показывать автоматически';

  @override
  String get screenCardTurnedOff =>
      'Карточка экрана выключена. Включить её обратно можно в настройках.';

  @override
  String get screenCardOfferOff =>
      'Часто скрываете карточку экрана? Её можно выключить.';

  @override
  String get screenCardTurnOff => 'Выключить';

  @override
  String screenCardNeedsYou(String bot) {
    return '$bot ждёт вас на экране';
  }

  @override
  String callRecapTitle(String length) {
    return 'Звонок · $length';
  }

  @override
  String get callRecapStarted => 'Начато во время звонка';

  @override
  String get callRecapTaskDone => 'Готово';

  @override
  String get callRecapTaskFailed => 'Не завершено';

  @override
  String get callRecapTaskStopped => 'Остановлено';

  @override
  String get callRecapTaskRunning => 'Ещё работает';

  @override
  String get callRecapOpenRun => 'Посмотреть, что он сделал';

  @override
  String get summarizeCalls => 'Сводки по звонкам';

  @override
  String get summarizeCallsHelp =>
      'После каждого звонка в карточке появляется краткий итог и следующие шаги. Расходует немного ресурсов лёгкой модели бота.';

  @override
  String callCardVoice(String length) {
    return 'Звонок · $length';
  }

  @override
  String callCardPhone(String length) {
    return 'Телефонный звонок · $length';
  }

  @override
  String callCardDropped(String length) {
    return 'Звонок прервался · $length';
  }

  @override
  String callCardMissed(String name) {
    return 'Пропущенный звонок от $name';
  }

  @override
  String callCardLive(String name) {
    return 'На звонке с $name';
  }

  @override
  String get callCardLiveElsewhere => 'На звонке на другом устройстве';

  @override
  String get callCardReturn => 'Вернуться к звонку';

  @override
  String callCardBotHungUp(String name) {
    return '$name положил трубку';
  }

  @override
  String get callCardEndedQuiet => 'Завершился после долгой паузы';

  @override
  String get callCardEndedLimit => 'Звонок завершился по лимиту времени';

  @override
  String get callCardWritingSummary => 'Составляет сводку…';

  @override
  String callCardSummaryBy(String name) {
    return 'Сводка от $name';
  }

  @override
  String get callCardNextSteps => 'Следующие шаги';

  @override
  String get callCardDoIt => 'Сделать';

  @override
  String get callCardDismissStep => 'Скрыть';

  @override
  String get callCardStepStarted => 'Запущено';

  @override
  String get callCardStepFailed => 'Не удалось запустить. Попробуйте ещё раз.';

  @override
  String get callCardDoneOnCall => 'Сделано во время звонка';

  @override
  String callCardMore(int count) {
    return 'Ещё $count';
  }

  @override
  String callCardTranscript(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Расшифровка · $count реплики',
      many: 'Расшифровка · $count реплик',
      few: 'Расшифровка · $count реплики',
      one: 'Расшифровка · $count реплика',
    );
    return '$_temp0';
  }

  @override
  String get callCardTranscriptTitle => 'Расшифровка';

  @override
  String get callCardSearchTranscript => 'Поиск по расшифровке';

  @override
  String get callCardNoMatches => 'Совпадений нет';

  @override
  String get callCardYou => 'Вы';

  @override
  String get callCardCallBack => 'Перезвонить';

  @override
  String get callCardCopy => 'Копировать';

  @override
  String get callCardCopied => 'Скопировано';

  @override
  String get callCardShare => 'Поделиться';

  @override
  String get callCardMoreActions => 'Ещё';

  @override
  String get callCardDelete => 'Удалить звонок';

  @override
  String get callCardDeleteTitle => 'Удалить этот звонок?';

  @override
  String get callCardDeleteBody =>
      'Карточка звонка и расшифровка исчезнут из этого чата. Результаты запущенных им задач сохранятся.';

  @override
  String get callCardDeleted => 'Звонок удалён';

  @override
  String get callCardDeleteFailed => 'Не удалось удалить звонок';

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

    return 'Ответ начался через $msString мс';
  }

  @override
  String get voiceSettings => 'Голос';

  @override
  String get voiceSettingsHelp =>
      'Голос для чтения вслух и инструменты бота во время звонка';

  @override
  String get callTools => 'Инструменты на звонках';

  @override
  String get callToolsHelp =>
      'Во время звонка уже доступны память, поиск в интернете, заметки для вас, сценарии и тикеты, а крупные задачи передаются в чат. Добавьте инструменты подключённых приложений, которые бот сможет использовать в реальном времени; каждый из них немного увеличивает стоимость звонка.';

  @override
  String get callToolsNone =>
      'У этого бота пока не включены подключённые приложения. Включите их в его интеграциях, а затем выберите здесь нужные инструменты.';

  @override
  String get openIntegrations => 'Открыть интеграции';

  @override
  String callToolsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $countString инструмента подключённого приложения',
      many: 'Добавлено $countString инструментов подключённого приложения',
      few: 'Добавлено $countString инструмента подключённого приложения',
      one: 'Добавлен $countString инструмент подключённого приложения',
      zero: 'Только встроенные голосовые инструменты',
    );
    return '$_temp0';
  }

  @override
  String get voiceId => 'ID голоса (необязательно)';

  @override
  String get voiceIdHelp =>
      'Название голоса Gemini, например Kore или Puck; если пусто — используется Kore';

  @override
  String get useThisComputer => 'Использовать этот компьютер для ботов';

  @override
  String get companionDesktopOnly =>
      'В качестве компьютера для бота может работать только десктопное приложение (macOS, Windows, Linux).';

  @override
  String get companionIntro =>
      'Разрешите выбранным ботам работать на этом компьютере: выполнять команды, менять файлы в выбранных папках, открывать сайты и приложения. Всё, что они делают, видно на экране и можно остановить. Выключено, пока вы не одобрите каждую возможность.';

  @override
  String get thisComputer => 'Этот компьютер';

  @override
  String get companionOnline =>
      'Включено: разрешённые боты могут использовать этот компьютер';

  @override
  String get companionError => 'Нет связи с Casama; переподключаемся';

  @override
  String get companionOff => 'Выкл.';

  @override
  String get companionCapabilities => 'Что могут делать боты';

  @override
  String get companionCapabilitiesHelp =>
      'Одобрите каждую возможность. Перед рискованными действиями бот всё равно спросит, независимо от уровня самостоятельности.';

  @override
  String get capShell => 'Выполнять команды (внутри общих папок)';

  @override
  String get capFiles => 'Читать и менять файлы в общих папках';

  @override
  String get capBrowser => 'Пользоваться браузером (отдельным от вашего)';

  @override
  String get capDesktop => 'Пользоваться приложениями на рабочем столе';

  @override
  String get sharedFolders => 'Общие папки';

  @override
  String get sharedFoldersHelp => 'Боты видят только эти папки.';

  @override
  String get addFolder => 'Добавить папку';

  @override
  String get botsAllowed => 'Разрешённые боты';

  @override
  String get botsAllowedHelp =>
      'Разрешённые боты смогут работать и на этом компьютере. У каждого остаётся свой компьютер, и он использует его, пока задаче не понадобится этот.';

  @override
  String get worksOnTitle => 'Где работает';

  @override
  String worksOnSubtitle(String bot) {
    return 'Где $bot выполняет команды, работает с файлами и открывает сайты для вас.';
  }

  @override
  String get worksOnAuto => 'Автоматически';

  @override
  String worksOnAutoHelp(String bot) {
    return '$bot выбирает для каждого шага: свой компьютер, если задаче не нужен ваш.';
  }

  @override
  String get worksOnBot => 'Только компьютер бота';

  @override
  String get worksOnBotHelp => 'Ваш компьютер вообще не используется.';

  @override
  String get worksOnMine => 'Только мой компьютер';

  @override
  String get worksOnMineHelp =>
      'Всё происходит на вашем компьютере, поэтому он должен быть включён.';

  @override
  String worksOnMineHelpNamed(String computer) {
    return 'Всё происходит на $computer, поэтому он должен быть включён.';
  }

  @override
  String worksOnLine(String mode) {
    return 'Где работает: $mode';
  }

  @override
  String placesTitle(String bot) {
    return 'Где работает $bot';
  }

  @override
  String get placesSubtitle =>
      'Выберите компьютер, который хотите здесь видеть. Настройка «Где работает» определяет, где бот выполняет задачи.';

  @override
  String placesBarLabel(String computer, String mode) {
    return 'Показан: $computer. Работает на: $mode. Изменить';
  }

  @override
  String get placeYoursOnline => 'Ваш компьютер · В сети';

  @override
  String get placeYoursOffline => 'Ваш компьютер · Не в сети';

  @override
  String get placeTeamComputer => 'Командный компьютер';

  @override
  String placeBotsOwn(String bot) {
    return 'Свой компьютер $bot';
  }

  @override
  String actionOnComputer(String action, String computer) {
    return '$action на $computer';
  }

  @override
  String get botYourComputer => 'Ваш компьютер';

  @override
  String botYourComputerLine(String computer, String mode) {
    return '$computer · $mode';
  }

  @override
  String get botYourComputerNone => 'Запрещено на всех ваших компьютерах';

  @override
  String botYourComputerHow(String bot) {
    return 'Чтобы разрешить $bot работать и на вашем компьютере, откройте на нём Casama и включите его в «Настройки → Использовать этот компьютер для ботов → Разрешённые боты». Его собственный компьютер сохранится в любом случае.';
  }

  @override
  String get routineWhere => 'Где выполняется';

  @override
  String get routineWhereHelp =>
      'Где этот сценарий выполняет команды и работает с файлами.';

  @override
  String get routineWhereBot => 'Компьютер бота';

  @override
  String get routineWhereBotHelp =>
      'Запускается независимо от того, включён ли ваш компьютер.';

  @override
  String get routineWhereMine => 'Мой компьютер, когда он включён';

  @override
  String get routineWhereMineHelp =>
      'Для работы с вашими файлами и приложениями. В истории запуска будет отмечено, если компьютер был выключен.';

  @override
  String get routineUsesComputer => 'Использует компьютер';

  @override
  String get routineUsesComputerOn =>
      'Может сохранять файлы, выполнять команды и открывать страницы.';

  @override
  String get routineUsesComputerOff =>
      'Читает только ваши приложения, интернет и память. Быстрее и не будит компьютер.';

  @override
  String get computerBotsAllowed => 'Разрешённые боты';

  @override
  String get unpairComputer =>
      'Перестать использовать этот компьютер и отвязать его';

  @override
  String botActingHere(String bot, String action) {
    return '$bot работает на этом компьютере: $action';
  }

  @override
  String get quickAsk => 'Быстрый вопрос';

  @override
  String get quickAskHint => 'Спросите бота о чём угодно…';

  @override
  String get bot => 'Бот';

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
  String get cloudModelsTitle => 'Облачные модели';

  @override
  String get cloudModelsHelp =>
      'Применяется ко всем облачным серверам за несколько секунд.';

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
  String get connectionsTitle => 'Подключения приложений';

  @override
  String get connectionsServerComposio => 'Аккаунт Composio от Casama';

  @override
  String get connectionsServerComposioHelp =>
      'Приложения без собственного входа подключаются в один клик через аккаунт Composio этого сервера.';

  @override
  String get connectionsOwnAccounts => 'Личные аккаунты пользователей';

  @override
  String get connectionsOwnAccountsHelp =>
      'Каждый использует свой Composio, Pipedream или Zapier.';

  @override
  String get connectionsNoComposioKey =>
      'Добавьте COMPOSIO_API_KEY на этот сервер, чтобы использовать аккаунт Casama.';

  @override
  String get connectionsGoogleTitle => 'Приложения Google';

  @override
  String get connectionsGoogleComposio => 'Через Composio';

  @override
  String get connectionsGoogleComposioHelp =>
      'Gmail, Календарь, Диск и другие работают сразу.';

  @override
  String get connectionsGoogleDirect => 'Собственные серверы Google';

  @override
  String get connectionsGoogleDirectHelp =>
      'Нужно участие в программе Google Workspace Developer Preview.';

  @override
  String get notInstanceOwner =>
      'Консоль администратора доступна только владельцу сервера.';

  @override
  String get runs24h => 'Запуски (24 ч)';

  @override
  String get failedRuns24h => 'Ошибки запусков (24 ч)';

  @override
  String get cost24h => 'Расход (24 ч)';

  @override
  String get computersRunning => 'Компьютеров запущено';

  @override
  String get devicesOnline => 'Личных компьютеров в сети';

  @override
  String get editQuotas => 'Изменить квоты';

  @override
  String get maxBots => 'Лимит ботов';

  @override
  String get monthlyUsd => 'Месячный лимит расходов (USD)';

  @override
  String updateAvailable(String latest, String current) {
    return 'Доступна Casama $latest (у вас $current)';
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
      other: '$nString рабочего пространства',
      many: '$nString рабочих пространств',
      few: '$nString рабочих пространства',
      one: '$nString рабочее пространство',
    );
    return '$_temp0';
  }

  @override
  String lastSignIn(String when) {
    return 'последний вход $when';
  }

  @override
  String quotasFor(String name) {
    return 'Квоты для $name';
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
      other: '$nString участника',
      many: '$nString участников',
      few: '$nString участника',
      one: '$nString участник',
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
      other: '$nString бота',
      many: '$nString ботов',
      few: '$nString бота',
      one: '$nString бот',
    );
    return '$_temp0';
  }

  @override
  String cost30d(String usd) {
    return '$usd за 30 дней';
  }

  @override
  String get connectingToServer => 'Подключение к Casama…';

  @override
  String get cannotReachServer => 'Нет связи с вашим сервером Casama';

  @override
  String get connectionFailed =>
      'Не удалось связаться с вашим сервером Casama. Проверьте подключение и попробуйте ещё раз.';

  @override
  String get serverNotResponding =>
      'Ваш сервер Casama сейчас не отвечает. Попробуйте ещё раз через мгновение.';

  @override
  String cannotReachServerHelp(String url) {
    return 'Проверьте подключение к интернету и убедитесь, что сервер по адресу $url запущен.';
  }

  @override
  String get serverUnreachableBody =>
      'Убедитесь, что вы в сети. Если интернет есть, сервер может перезапускаться — мы продолжим пробовать.';

  @override
  String retryingIn(int seconds) {
    return 'Повторная попытка через $seconds с';
  }

  @override
  String get retryingNow => 'Пробуем…';

  @override
  String get upgradeTitle => 'Улучшить тариф';

  @override
  String get upgrade => 'Улучшить тариф';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get seePlans => 'Смотреть тарифы';

  @override
  String get billing => 'Оплата';

  @override
  String get billingOffSelfHosted =>
      'На этом сервере оплата отключена. Он работает по собственной лицензии: личное использование бесплатно для одного человека, а командам нужна лицензия «Бизнес».';

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get restoreStarted => 'Проверяем ваши покупки…';

  @override
  String get plans => 'Тарифы';

  @override
  String get currentPlan => 'Текущий тариф';

  @override
  String subscribeFor(String price) {
    return 'Подписаться за $price';
  }

  @override
  String get subscribeOnWeb => 'Оформить подписку в веб-версии';

  @override
  String get credits => 'Кредиты';

  @override
  String get creditHistory => 'История кредитов';

  @override
  String get creditReasonPurchase => 'Кредиты куплены';

  @override
  String get creditReasonGrant => 'Кредиты начислены';

  @override
  String get creditReasonRefund => 'Возврат';

  @override
  String get creditReasonAdjustment => 'Корректировка';

  @override
  String get creditReasonExpire => 'Срок кредитов истёк';

  @override
  String limitBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString бота',
      many: '$countString ботов',
      few: '$countString бота',
      one: '$countString бот',
    );
    return '$_temp0';
  }

  @override
  String get limitBotsUnlimited => 'Без ограничений по ботам';

  @override
  String get unlimitedValue => 'Без ограничений';

  @override
  String trialDaysFree(int n) {
    return '$n дн. бесплатно';
  }

  @override
  String get extraPeople => 'Дополнительные участники';

  @override
  String extraPeopleHelp(String price, int seats) {
    return '$price за человека в месяц, сверх $seats мест в вашем тарифе.';
  }

  @override
  String get extraPeopleSaved =>
      'Количество дополнительных участников обновлено';

  @override
  String limitComputerHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString ч компьютера в месяц';
  }

  @override
  String limitCredits(String amount) {
    return '$amount кредитов в месяц';
  }

  @override
  String get viaWeb => 'Оплата через сайт';

  @override
  String get viaAppStore => 'Оплата через App Store';

  @override
  String get viaGooglePlay => 'Оплата через Google Play';

  @override
  String get yourPlan => 'Ваш тариф';

  @override
  String planEndsOn(String date) {
    return 'Действует до $date';
  }

  @override
  String planRenewsOn(String date) {
    return 'Продлевается $date';
  }

  @override
  String creditsBalance(String amount) {
    return 'Кредиты: $amount';
  }

  @override
  String get manageSubscription => 'Управление подпиской';

  @override
  String get compViaCasama => 'Бесплатно от Casama';

  @override
  String compFreeUntil(String date) {
    return 'Бесплатно до $date';
  }

  @override
  String testPurchaseLimits(String credits, String daily) {
    return 'Тестовая покупка. Действуют лимиты тестировщика: $credits кредитов в месяц и $daily в день.';
  }

  @override
  String compKeepPlan(String plan) {
    return 'Оставить $plan';
  }

  @override
  String get haveGiftCode => 'Есть подарочный код?';

  @override
  String get redeemCodeTitle => 'Активировать подарочный код';

  @override
  String get redeemCodeIntro =>
      'Введите полученный код. Тариф подключится к выбранному рабочему пространству — платить не нужно.';

  @override
  String get redeemCodeLabel => 'Подарочный код';

  @override
  String get redeemCodeChecking => 'Проверяем…';

  @override
  String redeemCodeGives(String plan, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяца тарифа $plan бесплатно',
      many: '$months месяцев тарифа $plan бесплатно',
      few: '$months месяца тарифа $plan бесплатно',
      one: '$months месяц тарифа $plan бесплатно',
    );
    return '$_temp0';
  }

  @override
  String get redeemCodeInvalid =>
      'Такого кода нет или его больше нельзя использовать.';

  @override
  String get redeemCodeWorkspace => 'Рабочее пространство';

  @override
  String get redeemCodeSubmit => 'Активировать';

  @override
  String get redeemCodeFinePrint =>
      'Один подарочный код на человека. Когда срок закончится, рабочее пространство перейдёт на тариф «Бесплатный», если вы не выберете другой тариф.';

  @override
  String redeemCodeDoneTitle(String plan) {
    return 'Тариф $plan ваш';
  }

  @override
  String redeemCodeDoneBody(String plan, String date) {
    return 'В вашем рабочем пространстве бесплатно действует тариф $plan до $date. Откройте Casama на любом устройстве, чтобы пользоваться им.';
  }

  @override
  String get redeemCodeAppsTitle => 'Скачайте приложения Casama';

  @override
  String redeemCodeAppsBody(String plan) {
    return 'Casama лучше всего работает в приложениях для iPhone, Android, Mac, Windows и Linux. Войдите в этот аккаунт — ваш тариф $plan уже там.';
  }

  @override
  String get redeemCodeDownloadApps => 'Скачать приложения';

  @override
  String get redeemCodeStartWeb => 'Начать в веб-версии';

  @override
  String get redeemCodeStartNow => 'Начать общение';

  @override
  String get redeemCodeOtherDevices => 'Установить Casama на другие устройства';

  @override
  String get redeemCodeOpenBilling => 'Открыть оплату';

  @override
  String get redeemCodeNoWorkspace =>
      'Подарочный код действует для рабочего пространства, которым вы владеете. Сначала создайте его, а затем снова откройте ссылку.';

  @override
  String get redeemCodeUnavailable => 'Недоступно в этой версии приложения.';

  @override
  String usageComputerHours(String hours) {
    return 'Облачные компьютеры: $hours ч';
  }

  @override
  String usageLiveViewMinutes(String minutes) {
    return 'Живой экран: $minutes мин';
  }

  @override
  String get thisMonth => 'В этом месяце';

  @override
  String get noBillableUsage => 'Платного использования пока нет.';

  @override
  String get linkCloud => 'Casama Link';

  @override
  String get linkCloudHelp =>
      'Подключите Casama на своём сервере к этому рабочему пространству. Публичный адрес и уведомления бесплатны; облачные компьютеры и кредиты моделей оплачиваются здесь.';

  @override
  String get linkCloudNewKey => 'Новый ключ Casama Link';

  @override
  String get linkCloudKeyCreated => 'Ключ создан';

  @override
  String get linkCloudKeyOnce =>
      'Скопируйте его сейчас — он показывается только один раз. Укажите его на сервере в CASAMA_CLOUD_URL.';

  @override
  String get copy => 'Копировать';

  @override
  String get revoke => 'Отозвать';

  @override
  String get instanceName => 'Название сервера';

  @override
  String get server => 'Сервер';

  @override
  String get serverAddress => 'Адрес сервера';

  @override
  String get serverAddressInvalid =>
      'Введите адрес сервера, например https://casama.example.com или http://192.168.1.20:8080.';

  @override
  String get serverResetToDefault => 'Сбросить на Casama Cloud';

  @override
  String get connect => 'Подключить';

  @override
  String get changeServer => 'Указать другой сервер';

  @override
  String serverIs(String host) {
    return 'Сервер: $host';
  }

  @override
  String get continueWithSso => 'Продолжить через SSO';

  @override
  String get workEmail => 'Рабочая эл. почта';

  @override
  String get privacy => 'Приватность';

  @override
  String get exportMyData => 'Экспортировать мои данные';

  @override
  String get exportMyDataHelp =>
      'Боты, чаты, запуски, память и настройки. Без секретов.';

  @override
  String exportReady(String kb) {
    return 'Экспорт готов ($kb КБ)';
  }

  @override
  String get runHistoryRetention => 'Хранить историю запусков';

  @override
  String get runHistoryRetentionHelp =>
      'Более старые события запусков удаляются автоматически.';

  @override
  String days(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дня',
      many: '$countString дней',
      few: '$countString дня',
      one: '$countString день',
    );
    return '$_temp0';
  }

  @override
  String get deleteAccount => 'Удалить мой аккаунт';

  @override
  String get deleteAccountHelp => 'Удалит ваши данные после короткой отсрочки.';

  @override
  String get deleteAccountQuestion => 'Удалить аккаунт?';

  @override
  String deleteAccountConfirm(String email) {
    return 'Рабочие пространства, где вы единственный владелец, будут удалены вместе с аккаунтом, включая их ботов и компьютеры. Тариф, оформленный в веб-версии, отменится автоматически. Тариф, купленный в App Store или Google Play, не отменится: отмените его в соответствующем магазине. Для подтверждения введите $email.';
  }

  @override
  String get accountDeleted => 'Удаление аккаунта запланировано';

  @override
  String accountDeletedBody(String date) {
    return 'Вы вышли из аккаунта. Ваши данные будут окончательно удалены $date.';
  }

  @override
  String toolSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString шага',
      many: '$countString шагов',
      few: '$countString шага',
      one: '$countString шаг',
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
      other: 'Показать $countString предыдущего шага',
      many: 'Показать $countString предыдущих шагов',
      few: 'Показать $countString предыдущих шага',
      one: 'Показать $countString предыдущий шаг',
    );
    return '$_temp0';
  }

  @override
  String get copied => 'Скопировано';

  @override
  String get jumpToLatest => 'К последнему';

  @override
  String get chatViewFullTable => 'Вся таблица';

  @override
  String get chatShowMore => 'Показать больше';

  @override
  String get chatShowLess => 'Свернуть';

  @override
  String get chatTableTitle => 'Таблица';

  @override
  String chatEmptySubtitle(String bot) {
    return 'Спросите $bot о чём угодно или выберите идею ниже.';
  }

  @override
  String get suggestPlanDay => 'Помоги спланировать день';

  @override
  String get suggestWriteMessage => 'Помоги написать сообщение';

  @override
  String get suggestExplain => 'Найди информацию и объясни просто';

  @override
  String get suggestCapabilities => 'С чем ты можешь мне помочь?';

  @override
  String connectedAppSummary(String app) {
    return 'Подключено: $app';
  }

  @override
  String serverNotChecked(String host) {
    return 'Casama не проверяла этот сервер. Подключайтесь, только если доверяете $host.';
  }

  @override
  String get serverNotCheckedShort =>
      'Casama не проверяла этот сервер. Подключайтесь, только если доверяете его владельцу.';

  @override
  String get serverAddressLabel => 'Адрес сервера';

  @override
  String get serverAddressHelp =>
      'Вставьте адрес сервера. Если в нём есть ключ, он сохранится в зашифрованном виде и не попадёт в чат.';

  @override
  String get serverChecking => 'Проверяем сервер…';

  @override
  String serverSignInOn(String host) {
    return 'Вы войдёте на $host.';
  }

  @override
  String get serverUseKey => 'Использовать ключ';

  @override
  String get serverUseSignIn => 'Войти через аккаунт';

  @override
  String serverSignInUnavailable(String name) {
    return '$name не поддерживает вход через браузер с этого сервера Casama. Используйте ключ.';
  }

  @override
  String get serverNoSignIn => 'Этот сервер работает без входа в аккаунт.';

  @override
  String get serverHeaderLabel => 'Название заголовка (необязательно)';

  @override
  String get serverToolsTitle => 'Доступные инструменты';

  @override
  String get serverToolsHelp =>
      'Отключите ненужные. Боты всё равно спрашивают перед рискованными действиями.';

  @override
  String addedInChatBy(String bot) {
    return 'Добавил в чате $bot';
  }

  @override
  String serverNeedsThisComputer(String name) {
    return '$name работает на вашем компьютере. Откройте на нём Casama и включите «Использовать этот компьютер», чтобы добавить.';
  }

  @override
  String get connectAppsTitle => 'Подключите свои приложения';

  @override
  String get moreApps => 'Ещё';

  @override
  String addAppTile(String app) {
    return 'Добавить $app этому боту';
  }

  @override
  String appAddedToBot(String app, String bot) {
    return '$app добавлено боту $bot';
  }

  @override
  String get connectAppsHint =>
      'Разрешите мне читать и действовать в инструментах, которыми вы уже пользуетесь.';

  @override
  String connectAppTile(String app) {
    return 'Подключить $app';
  }

  @override
  String get showComputer => 'Показать компьютер';

  @override
  String get hideComputer => 'Скрыть компьютер';

  @override
  String get moreActions => 'Ещё';

  @override
  String get noConversations => 'Бесед пока нет';

  @override
  String get untitledChat => 'Новая беседа';

  @override
  String get listening => 'Слушает…';

  @override
  String get orLabel => 'или';

  @override
  String get notificationsPrimerBubble => 'Ничего не пропустите!';

  @override
  String get notificationsPrimerTitle => 'Включите уведомления';

  @override
  String get notificationsPrimerBody =>
      'Боты сообщат вам, когда понадобится ваше решение или задача будет готова.';

  @override
  String get notificationsPrimerBlockedBody =>
      'Chrome блокирует уведомления для этого сайта. Разрешите их через значок замка в адресной строке и снова нажмите «Включить».';

  @override
  String get notificationsTurnOn => 'Включить';

  @override
  String get autoUpdates => 'Обновлять автоматически';

  @override
  String get autoUpdatesHelp =>
      'Устанавливает новые версии при выходе из приложения.';

  @override
  String get upToDate => 'У вас актуальная версия Casama';

  @override
  String get noReleasesToCheck =>
      'Для этого компьютера ещё не выходило релизов, поэтому текущую версию не с чем сравнить.';

  @override
  String get updateBannerTitle => 'Готова новая версия Casama';

  @override
  String get updateNewVersion => 'Доступно обновление';

  @override
  String get updateDownloaded => 'Новая версия Casama загружена';

  @override
  String get updateRestart => 'Перезапустить';

  @override
  String get updateWebUpdated => 'Casama обновилась';

  @override
  String get updateReload => 'Обновить';

  @override
  String updateReady(String version) {
    return 'Доступна Casama $version';
  }

  @override
  String appVersion(String version) {
    return 'Версия $version';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Что нового в Casama $version';
  }

  @override
  String get whatsNewGotIt => 'Понятно';

  @override
  String get whatsNewSubtitle => 'Вот что изменилось с прошлого обновления.';

  @override
  String get whatsNew162Updates =>
      'Casama сообщит, когда будет готова новая версия, а веб-приложение обновится само, пока вас нет.';

  @override
  String get whatsNew010Calls =>
      'Звоните ботам и обсуждайте задачи голосом. Они отвечают вслух и с субтитрами.';

  @override
  String get whatsNew010Looks =>
      'Настройте Casama под себя: темы, цветовые схемы, шрифты и фоны в «Настройки → Оформление» и в галерее.';

  @override
  String get whatsNew010AboutYou =>
      'Расскажите ботам о себе один раз в разделе «Настройки → О вас»: как к вам обращаться и какие ответы вы предпочитаете.';

  @override
  String get whatsNew010SignIn =>
      'Входите с помощью ключа доступа, Apple, Google или кода из письма.';

  @override
  String get openAtLogin => 'Открывать при входе в систему';

  @override
  String get openAtLoginHelp =>
      'Чтобы всегда работал быстрый вызов по горячей клавише.';

  @override
  String get signInTagline =>
      'Коллеги, которые продолжают работать после того, как вы закроете приложение.';

  @override
  String get signInTagline2 => 'Познакомьтесь со своей ИИ-командой.';

  @override
  String get signInTagline3 => 'ИИ, который не просто болтает, а делает дело.';

  @override
  String get signInTagline4 =>
      'Толковые коллеги, которые спрашивают, прежде чем действовать.';

  @override
  String get signInTagline5 => 'Поручите задачу — вернитесь к результату.';

  @override
  String get noBotsHelp =>
      'Бот — это коллега с собственным компьютером. Создайте первого, чтобы начать общение.';

  @override
  String get newBotSubtitle => 'Коллега с собственным компьютером и памятью.';

  @override
  String get newBotStartTitle => 'Что должен делать ваш бот?';

  @override
  String get newBotDescribeHint =>
      'Опишите одним предложением, например: «Следит за входящими и готовит черновики ответов»';

  @override
  String get newBotOrPersona => 'Или начните с роли';

  @override
  String get newBotImport => 'Импорт бота';

  @override
  String get newBotImportHelp =>
      'Из файла, папки агента или вставленной настройки';

  @override
  String get newBotStartBlank => 'Начать с нуля';

  @override
  String get newBotStartBlankHelp =>
      'Дайте ему имя, а что делать — расскажете позже';

  @override
  String get newBotDrafting => 'Готовим вашего бота…';

  @override
  String get newBotDraftOffline =>
      'Не удалось подготовить черновик, поэтому ваши слова стали его инструкциями.';

  @override
  String get newBotCustomize => 'Настроить';

  @override
  String get newBotCustomizeHelp => 'Инструкции, модель и ключ';

  @override
  String get newBotCustomizeHelpCloud => 'Инструкции';

  @override
  String newBotCreateNamed(String name) {
    return 'Создать $name';
  }

  @override
  String get newBotChangeLook => 'Сменить стиль';

  @override
  String get newBotLookTitle => 'Выберите стиль';

  @override
  String get newBotEditName => 'Изменить имя';

  @override
  String get newBotBlankSummary =>
      'Расскажите, что делать, в первом сообщении или добавьте инструкции в разделе «Настроить».';

  @override
  String get newBotInstructionsHelp =>
      'Что он делает, как работает и как общается. Это можно изменить в любой момент.';

  @override
  String newBotMeetTitle(String name) {
    return 'Знакомьтесь: $name';
  }

  @override
  String get appearance => 'Оформление';

  @override
  String get modelKeysHelp =>
      'OpenRouter, OpenAI, Anthropic, Google, xAI или другой совместимый провайдер';

  @override
  String get signOutConfirm =>
      'Войти снова можно в любой момент, а ваши боты продолжат работать.';

  @override
  String get roleOwner => 'Владелец';

  @override
  String get roleAdmin => 'Администратор';

  @override
  String get roleMember => 'Участник';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get createWorkspaceBody =>
      'В рабочем пространстве хранятся ваши боты, их компьютеры и люди, с которыми вы работаете.';

  @override
  String get workspaceNameHint => 'Моя команда';

  @override
  String get orJoinWithCode => 'или присоединитесь по коду приглашения';

  @override
  String get getOpenRouterKey => 'Получить ключ OpenRouter';

  @override
  String get createFirstBotBody =>
      'Дайте ему имя и выберите модель. И то и другое можно изменить позже.';

  @override
  String stepOf(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get providerHintOpenRouter =>
      'рекомендуется: чат, изображения, видео, голос';

  @override
  String get providerHintGoogle => 'только для звонков';

  @override
  String get providerHintCompatible => 'Любой API, совместимый с OpenAI';

  @override
  String get providerHintSearch => 'поиск в интернете';

  @override
  String get noRoutinesHelp =>
      'Сценарий — это задача, которую бот выполняет сам позже: один раз в выбранное время, по расписанию или по вебхуку.';

  @override
  String get routineOnce => 'Один раз';

  @override
  String lastRun(String when) {
    return 'Прошлый: $when';
  }

  @override
  String get routineOff => 'Выкл.';

  @override
  String get routineEnds => 'Завершение';

  @override
  String get routineEndsNever => 'Никогда';

  @override
  String get routineEndsOnDate => 'В выбранную дату';

  @override
  String get routineEndsAfterRuns => 'После нескольких запусков';

  @override
  String get routineEndDate => 'Последний день';

  @override
  String get routineRunCountLabel => 'Запуски';

  @override
  String routineRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n запуска',
      many: '$n запусков',
      few: '$n запуска',
      one: '$n запуск',
    );
    return '$_temp0';
  }

  @override
  String routineEndsAt(String when) {
    return 'Завершается $when';
  }

  @override
  String routineRunsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Осталось $n запуска',
      many: 'Осталось $n запусков',
      few: 'Осталось $n запуска',
      one: 'Остался $n запуск',
      zero: 'Запусков не осталось',
    );
    return '$_temp0';
  }

  @override
  String get routineChangeEnd => 'Когда завершить';

  @override
  String get routineEndTitle => 'Когда завершить';

  @override
  String get routineEndSubtitle =>
      'Тогда сценарий отключится сам. Новое количество запусков отсчитывается с этого момента.';

  @override
  String deleteRoutineTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get deleteRoutineBody =>
      'Он больше не будет запускаться. Уже отправленные результаты останутся в чате.';

  @override
  String get triggerOnce => 'Один раз';

  @override
  String inMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Через $nString мин';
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
      other: 'Через $nString часа',
      many: 'Через $nString часов',
      few: 'Через $nString часа',
      one: 'Через $nString час',
    );
    return '$_temp0';
  }

  @override
  String routineTomorrowAt(String time) {
    return 'Завтра в $time';
  }

  @override
  String get integrationNeedsName => 'Укажите название хотя бы с одной буквой.';

  @override
  String integrationNeedsField(String field) {
    return 'Заполните поле «$field», чтобы сохранить.';
  }

  @override
  String integrationSavedAs(String name) {
    return 'Сохранено как $name';
  }

  @override
  String get integrationUrlInvalid =>
      'Укажите полный адрес, начиная с https://';

  @override
  String get openFile => 'Открыть';

  @override
  String get saveFile => 'Сохранить';

  @override
  String get shareFile => 'Поделиться';

  @override
  String savedFile(String name) {
    return 'Файл $name сохранён';
  }

  @override
  String noAppToOpen(String name) {
    return 'На этом устройстве нет приложения для открытия $name. Сохраните файл.';
  }

  @override
  String get previewUnavailable =>
      'Предпросмотр для этого типа файлов недоступен. Откройте или сохраните файл для просмотра.';

  @override
  String get openInSystemPlayer => 'Открыть в видеоплеере';

  @override
  String get playMedia => 'Воспроизвести';

  @override
  String get fullScreen => 'На весь экран';

  @override
  String get exitFullScreen => 'Выйти из полноэкранного режима';

  @override
  String pdfPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count страницы',
      many: '$count страниц',
      few: '$count страницы',
      one: '$count страница',
    );
    return '$_temp0';
  }

  @override
  String get openInBrowser => 'Открыть в браузере';

  @override
  String get convertingToPdf => 'Подготовка предпросмотра…';

  @override
  String tableFirstRows(int count) {
    return 'Показаны первые $count строк';
  }

  @override
  String get imageCouldNotLoad => 'Не удалось загрузить изображение';

  @override
  String get mediaKindImage => 'Изображение';

  @override
  String get mediaKindVideo => 'Видео';

  @override
  String get mediaKindAudio => 'Аудио';

  @override
  String get mediaKindPdf => 'PDF';

  @override
  String get openFileInChat => 'Открыть файл';

  @override
  String get attach => 'Прикрепить';

  @override
  String get attachFiles => 'Файлы';

  @override
  String get attachPhotos => 'Фотографии';

  @override
  String get attachCamera => 'Снять фото';

  @override
  String get attachScan => 'Сканировать документ';

  @override
  String get scanFailed =>
      'Не удалось отсканировать документ. Попробуйте ещё раз.';

  @override
  String get dropToAttach => 'Перетащите файлы, чтобы прикрепить';

  @override
  String uploadFailed(String name) {
    return 'Не удалось загрузить $name';
  }

  @override
  String attachFailed(String name, String reason) {
    return 'Не удалось прикрепить $name: $reason';
  }

  @override
  String attachFailedTitle(String name) {
    return 'Не удалось прикрепить $name';
  }

  @override
  String get sendWithoutIt => 'Отправить без него';

  @override
  String get sendWithoutThem => 'Отправить без них';

  @override
  String get removeAttachment => 'Удалить';

  @override
  String get editPhoto => 'Изменить фото';

  @override
  String get retryUpload => 'Повторить';

  @override
  String get uploadingAttachments => 'Загрузка…';

  @override
  String get notSent => 'Не отправлено';

  @override
  String get deleteChat => 'Удалить чат';

  @override
  String get deleteChatTitle => 'Удалить этот чат?';

  @override
  String deleteChatBody(String bot) {
    return 'Его сообщения удалятся для всех, кто их видит. Всё, что $bot создал здесь, останется в библиотеке, записи об использовании сохранятся, а запомненные факты останутся в его памяти.';
  }

  @override
  String deleteChatAlsoCreations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Также удалить $count созданного здесь элемента',
      many: 'Также удалить $count созданных здесь элементов',
      few: 'Также удалить $count созданных здесь элемента',
      one: 'Также удалить $count созданный здесь элемент',
    );
    return '$_temp0';
  }

  @override
  String get deleteChatAlsoCreationsHelp =>
      'Если выключено — они останутся в библиотеке.';

  @override
  String get chatDeleted => 'Чат удалён';

  @override
  String get deleteAllChats => 'Удалить все чаты';

  @override
  String get deleteAllChatsRow =>
      'Начать заново с чистой историей. Память сохранится.';

  @override
  String deleteAllChatsTitle(String bot) {
    return 'Удалить все чаты с $bot?';
  }

  @override
  String deleteAllChatsBody(String bot) {
    return 'Все чаты с $bot, которые вы можете удалить, исчезнут вместе с сообщениями, фото и файлами. Групповые чаты останутся. Записи об использовании и память $bot также сохранятся.';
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
      other: '$nString чата удалено.',
      many: '$nString чатов удалено.',
      few: '$nString чата удалено.',
      one: '$nString чат удалён.',
      zero: 'Нет чатов для удаления.',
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
      other: '$nString чата сохранены, так как бот ещё работает в них.',
      many: '$nString чатов сохранены, так как бот ещё работает в них.',
      few: '$nString чата сохранены, так как бот ещё работает в них.',
      one: '$nString чат сохранён, так как бот ещё работает в нём.',
    );
    return '$_temp0';
  }

  @override
  String groupEmptySubtitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'В этом чате $n бота. У каждого своя память и настройки.',
      many: 'В этом чате $n ботов. У каждого своя память и настройки.',
      few: 'В этом чате $n бота. У каждого своя память и настройки.',
      one: 'В этом чате $n бот. У каждого своя память и настройки.',
    );
    return '$_temp0';
  }

  @override
  String get groupTipMention =>
      'Введите @ и имя, чтобы обратиться к одному боту напрямую.';

  @override
  String groupTipEveryone(String lead) {
    return '@everyone: $lead отвечает первым и распределяет части, если задачу можно разбить; иначе каждый бот отвечает по очереди, а последний подводит итог.';
  }

  @override
  String groupTipNoMention(String lead) {
    return 'Без упоминания отвечает бот, говоривший последним (сначала $lead).';
  }

  @override
  String get messageNotSent =>
      'Файлы не загрузились, поэтому сообщение не отправлено. Оно осталось в поле ввода.';

  @override
  String get chatSendsWhenDone => 'Отправится, когда этот ответ завершится';

  @override
  String get noComputerForFiles =>
      'У этого бота нет компьютера для хранения файлов.';

  @override
  String fileTooLarge(String name) {
    return 'Файл $name больше 25 МБ и не помещается во вложение. Отправьте ссылку на него через Google Диск, Dropbox, iCloud или другое облачное хранилище.';
  }

  @override
  String tooManyAttachments(int count) {
    return 'Вы можете прикрепить до $count файлов к одному сообщению.';
  }

  @override
  String get secretsHelp =>
      'Боты подставляют секрет в запросы по его названию. Он отправляется только на разрешённые хосты, и модель его не видит.';

  @override
  String deleteSecretTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get deleteSecretBody =>
      'Боты, которые используют этот секрет, потеряют доступ к этому сервису.';

  @override
  String get hide => 'Скрыть';

  @override
  String get show => 'Показать';

  @override
  String get deleteMemoryTitle => 'Удалить эту запись памяти?';

  @override
  String get noMemoriesHelp =>
      'Во время общения бот сохраняет важное: факты, предпочтения и итоги прошлой работы.';

  @override
  String get memoryHelp =>
      'Закреплённые записи памяти всегда находятся в контексте бота. Исправляйте неточности — удалённые записи пропадают навсегда.';

  @override
  String get memoryFact => 'Факт';

  @override
  String get memoryPreference => 'Предпочтение';

  @override
  String get memorySummary => 'Сводка';

  @override
  String get memoryEpisode => 'Эпизод';

  @override
  String get pinned => 'Закреплено';

  @override
  String get editMemory => 'Изменить запись памяти';

  @override
  String get editMemoryHelp =>
      'Бот использует это, когда информация снова понадобится.';

  @override
  String get modelKeysIntro =>
      'Боты думают с помощью ваших ключей провайдеров моделей. Ключи хранятся в зашифрованном виде и больше не показываются.';

  @override
  String get casamaCloudKeyHint => 'Оплачивается из ваших кредитов';

  @override
  String get casamaCloudIncluded => 'Включено';

  @override
  String get casamaCloudModelLocked => 'Эту модель выбирает Casama.';

  @override
  String get serverVoiceSetUp =>
      'Этот сервер обеспечивает голос, поэтому добавлять ключ не нужно. Но сначала используется собственный ключ рабочего пространства.';

  @override
  String modelKeysFor(String workspace) {
    return 'Ключи принадлежат одному рабочему пространству. Эти — для «$workspace».';
  }

  @override
  String get yourKeys => 'Ваши ключи';

  @override
  String get keyWorking => 'Работает';

  @override
  String get keyFailing => 'Не работает';

  @override
  String get keyUntested => 'Не проверен';

  @override
  String get skillsHelp =>
      'Навык — это набор инструкций, который бот загружает под подходящую задачу, например ваш стиль отчётов.';

  @override
  String get skillsForAllBots => 'Все боты';

  @override
  String skillsOnlyForBot(String bot) {
    return 'Только для $bot';
  }

  @override
  String get skillsRemovedBot => 'Удалённый бот';

  @override
  String deleteSkillTitle(String name) {
    return 'Удалить навык «$name»?';
  }

  @override
  String get editSkill => 'Изменить навык';

  @override
  String get deleteSkill => 'Удалить навык';

  @override
  String get skillDescriptionHelp =>
      'Боты читают это описание, чтобы понять, когда применять навык.';

  @override
  String get skillBodyHint => '# Шаги\n1. …';

  @override
  String get computersHelp =>
      'Каждый бот работает на компьютере: общем командном или личном. Файлы на нём сохраняются между чатами.';

  @override
  String get computersEmptyTitle => 'Компьютеров пока нет';

  @override
  String get thisDevice => 'Это устройство';

  @override
  String get personalComputerConnected => 'Подключён';

  @override
  String get personalComputerOffline => 'Не в сети';

  @override
  String computerCpus(num n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n CPU',
      many: '$n CPU',
      few: '$n CPU',
      one: '$n CPU',
    );
    return '$_temp0';
  }

  @override
  String computerMemory(Object size) {
    return '$size RAM';
  }

  @override
  String computerDisk(Object size) {
    return 'диск $size';
  }

  @override
  String computerLastUsed(Object when) {
    return 'Последнее использование: $when';
  }

  @override
  String computerLastSeen(Object when) {
    return 'Последний раз в сети: $when';
  }

  @override
  String get computerSaved => 'Сохранён';

  @override
  String get computerSavedHelp => 'Его файлы сохраняются, пока он остановлен';

  @override
  String computerCanUse(Object list) {
    return 'Могут использовать боты: $list';
  }

  @override
  String get computerCanUseNothing => 'Боты пока не могут его использовать';

  @override
  String get computerCapShell => 'Терминал';

  @override
  String get computerCapFiles => 'Файлы';

  @override
  String get computerCapBrowser => 'Браузер';

  @override
  String get computerCapDesktop => 'Экран';

  @override
  String get computerCapMcp => 'Локальные инструменты';

  @override
  String get computerCapMessages => 'Сообщения';

  @override
  String personalComputerOfflineNamed(String name) {
    return '$name не в сети. Откройте на нём Casama и включите «Использовать этот компьютер для ботов». Ваш компьютер никогда не расходует часы компьютера из тарифа.';
  }

  @override
  String get yourComputerOffline => 'Ваш компьютер не в сети';

  @override
  String get howToFix => 'Как исправить';

  @override
  String get computerHoursUsedTitle => 'Часы компьютера закончились';

  @override
  String get personalScreenNote =>
      'Это ваш компьютер, поэтому вместо живого экрана каждые несколько секунд показывается новый снимок.';

  @override
  String get renameComputer => 'Переименовать компьютер';

  @override
  String deleteComputerTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get privacyIntro =>
      'Ваши чаты, память и файлы принадлежат вам. Вы можете экспортировать их в любой момент или удалить аккаунт.';

  @override
  String get yourData => 'Ваши данные';

  @override
  String get shareAnalytics => 'Делиться данными использования';

  @override
  String get shareAnalyticsHelp =>
      'Статистика использования и отчёты о сбоях. Ваши сообщения и файлы никогда не отправляются.';

  @override
  String get measureAds => 'Помогать оценивать нашу рекламу';

  @override
  String get measureAdsHelp =>
      'Позволяет Casama сообщать Meta, когда человек, видевший нашу рекламу, регистрируется или оформляет подписку. Сама Casama рекламу не показывает.';

  @override
  String get measureAdsNeedsUsageData =>
      'Чтобы использовать это, включите «Делиться данными использования».';

  @override
  String get trackingTile => 'Разрешить отслеживание';

  @override
  String get trackingAllowed =>
      'Разрешено. Meta SDK работает на этом устройстве, и Casama может сообщать Meta, когда вы регистрируетесь или оформляете подписку после просмотра нашей рекламы. Изменить можно в приложении «Настройки».';

  @override
  String get trackingNotAllowed =>
      'Запрещено. С этого устройства в Meta ничего не передаётся. Изменить можно в приложении «Настройки».';

  @override
  String get trackingNotAsked =>
      'Casama ещё не спрашивала. Пока вы не разрешите, с этого устройства в Meta ничего не передаётся.';

  @override
  String get trackingOpenSettings => 'Открыть настройки';

  @override
  String get workspaceAnalytics =>
      'Данные использования для этого рабочего пространства';

  @override
  String get workspaceAnalyticsHelp =>
      'Данные использования для этого рабочего пространства. Отчёты о сбоях остаются включёнными.';

  @override
  String get dangerZone => 'Опасная зона';

  @override
  String get quotasHelp => 'Оставьте поле пустым, если лимит не нужен.';

  @override
  String get serviceOff => 'Выкл.';

  @override
  String get serviceDown => 'Не работает';

  @override
  String get serviceNotChecked => 'Не проверено';

  @override
  String get serviceOk => 'ОК';

  @override
  String get sendInvite => 'Отправить приглашение';

  @override
  String get thinking0 => 'Модель';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get autonomyAskAlwaysHelp =>
      'Советуется с вами перед каждым действием, которое что-то меняет.';

  @override
  String get autonomyAskRiskyHelp =>
      'Работает сам, но спрашивает перед любым рискованным шагом — например, удалением файлов или оплатой.';

  @override
  String get autonomyAutonomousHelp =>
      'Действует без вопросов. Подходит для проверенных сценариев.';

  @override
  String get usageSubtitle => 'Расходы на модели в этом месяце';

  @override
  String get skillsRowHelp =>
      'Инструкции, которые боты загружают под конкретную задачу';

  @override
  String get integrationsRowHelp => 'MCP-серверы и подключённые приложения';

  @override
  String get secretsRowHelp =>
      'Токены и пароли, отправляемые только туда, куда вы разрешите';

  @override
  String get computersRowHelp => 'Командный компьютер и личные компьютеры';

  @override
  String get companionRowHelp =>
      'Разрешите ботам использовать приложения и файлы этого устройства';

  @override
  String get privacyRowHelp => 'Экспорт ваших данных или удаление аккаунта';

  @override
  String get adminRowHelp => 'Users, workspaces, quotas and services';

  @override
  String get noIntegrationsTitle => 'Интеграций пока нет';

  @override
  String get integrationsHelp =>
      'Интеграции дают ботам больше инструментов: MCP-сервер, источник OpenAPI, Composio или Pipedream. Каждый инструмент называется по своей интеграции.';

  @override
  String get botIntegrationsHelp =>
      'Включите интеграции, которыми может пользоваться этот бот. Его инструменты появятся при следующем запуске.';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get noRunsHelp =>
      'Каждый раз, когда бот работает — из чата, сценария или по вебхуку — здесь появляется запуск с действиями и стоимостью.';

  @override
  String get runCompleted => 'Готово';

  @override
  String get runWaiting => 'Ожидает';

  @override
  String get runWorking => 'Работает';

  @override
  String get triggerChat => 'Чат';

  @override
  String get triggerRoutine => 'Сценарий';

  @override
  String get noEventsForFilter => 'Событий этого типа в этом запуске нет.';

  @override
  String get runStatusFailed => 'Ошибка';

  @override
  String get runStatusStopped => 'Остановлен';

  @override
  String get quickAskIntro =>
      'Отправьте быстрый запрос — начнётся новый чат с выбранным ботом.';

  @override
  String quickAskIntroBot(String name) {
    return 'Отправьте быстрый запрос — начнётся новый чат с $name.';
  }

  @override
  String quickAskHintBot(String bot) {
    return 'Что сделать $bot?';
  }

  @override
  String get stateProvisioning => 'Настройка';

  @override
  String get stateStarting => 'Запуск';

  @override
  String get computerRestoringFiles => 'Восстанавливаем файлы…';

  @override
  String get stateRunning => 'Работает';

  @override
  String get stateIdle => 'Свободен';

  @override
  String get stateSleeping => 'Спит';

  @override
  String get stateStopped => 'Остановлен';

  @override
  String get stateError => 'Ошибка';

  @override
  String get terminalHelp =>
      'Оболочка на этом компьютере. Боты пользуются ею же, так что вы можете видеть и поправлять их действия.';

  @override
  String get up => 'Вверх';

  @override
  String get emptyFolderHelp =>
      'Здесь появляются файлы, созданные ботами или загруженные вами.';

  @override
  String deleteFileTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get botComputerAuto => 'Автоматически';

  @override
  String get botComputerHelp =>
      'Собственный компьютер бота: здесь он выполняет команды, открывает сайты и хранит свои файлы.';

  @override
  String get billingOffTitle => 'Оплаты здесь нет';

  @override
  String revokeKeyTitle(String name) {
    return 'Отозвать ключ для «$name»?';
  }

  @override
  String get revokeKeyBody =>
      'Этот сервер сразу перестанет использовать облачные компьютеры и кредиты.';

  @override
  String get handBackHelp =>
      'Бот продолжит с того места, где вы остановились. Если нужно, подскажите ему, что вы сделали.';

  @override
  String get serverHelp =>
      'Используйте собственный сервер Casama. Введите адрес, настроенный вами или вашим администратором.';

  @override
  String get ssoHelp =>
      'Введите рабочую эл. почту — мы перенаправим вас на страницу входа вашей компании.';

  @override
  String get colorScheme => 'Цветовая схема';

  @override
  String get searchThemes => 'Поиск схем';

  @override
  String get noThemesFound => 'Подходящих схем нет.';

  @override
  String get noAppsMatch =>
      'Подходящих приложений нет. Можно добавить собственный сервер в «Дополнительно».';

  @override
  String appsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложения',
      many: '$count приложений',
      few: '$count приложения',
      one: '$count приложение',
    );
    return '$_temp0';
  }

  @override
  String get familyAll => 'Все';

  @override
  String get familyPurple => 'Фиолетовая';

  @override
  String get familyBlue => 'Синяя';

  @override
  String get familyTeal => 'Бирюзовая';

  @override
  String get familyGreen => 'Зелёная';

  @override
  String get familyWarm => 'Тёплая';

  @override
  String get familyRed => 'Красная и розовая';

  @override
  String get familyNeutral => 'Нейтральная';

  @override
  String get background => 'Фон';

  @override
  String get backgroundPattern => 'Узор';

  @override
  String get backgroundColors => 'Цвета';

  @override
  String get backgroundThemeColors => 'Тема';

  @override
  String get patternStrength => 'Яркость узора';

  @override
  String get wallpaperEverywhere => 'Показывать на всех экранах';

  @override
  String get wallpaperEverywhereHelp =>
      'Выключите, чтобы оставить только за чатами.';

  @override
  String get resetBackground => 'Сбросить по умолчанию';

  @override
  String get copyMessage => 'Копировать';

  @override
  String get selectText => 'Выбрать текст';

  @override
  String get shareMessage => 'Поделиться';

  @override
  String get messageCopied => 'Скопировано';

  @override
  String get botUiBroken => 'Не удалось показать эту часть ответа.';

  @override
  String get botUiSent => 'Отправлено';

  @override
  String get botUiConnected => 'Подключено';

  @override
  String get draftNewEmail => 'Новое письмо';

  @override
  String get draftNewMessage => 'Новое сообщение';

  @override
  String get draftNewPost => 'Новый пост';

  @override
  String get draftReadyToSend => 'Готово к отправке';

  @override
  String get draftReadyToPost => 'Готово к публикации';

  @override
  String get draftEdited => 'Изменено';

  @override
  String get draftSendEmail => 'Отправить письмо';

  @override
  String get draftSend => 'Отправить';

  @override
  String get draftPost => 'Опубликовать';

  @override
  String get draftDiscard => 'Удалить черновик';

  @override
  String get draftEdit => 'Изменить';

  @override
  String get draftDoneEditing => 'Готово';

  @override
  String get draftFrom => 'От';

  @override
  String get draftTo => 'Кому';

  @override
  String get draftCc => 'Копия';

  @override
  String get draftBcc => 'Скрытая копия';

  @override
  String get draftSubject => 'Тема';

  @override
  String get botCardNewEvent => 'Новое событие';

  @override
  String get botCardEvent => 'Событие';

  @override
  String get botCardReadyToAdd => 'Готово к добавлению';

  @override
  String get botCardAddToCalendar => 'Добавить в календарь';

  @override
  String get botCardChange => 'Изменить';

  @override
  String get botCardSkip => 'Пропустить';

  @override
  String get botCardAllDay => 'Весь день';

  @override
  String botCardMore(int count) {
    return 'ещё +$count';
  }

  @override
  String get botCardAgenda => 'Расписание';

  @override
  String get botCardMessages => 'Сообщения';

  @override
  String botCardUnread(int count) {
    return 'Непрочитано: $count';
  }

  @override
  String get botCardReply => 'Ответить';

  @override
  String botCardReplyTo(String name) {
    return 'Ответить $name';
  }

  @override
  String get botCardTasks => 'Задачи';

  @override
  String botCardDoneOf(int done, int total) {
    return 'Выполнено $done из $total';
  }

  @override
  String get botCardSaveChanges => 'Сохранить изменения';

  @override
  String get botCardChoose => 'Выбрать';

  @override
  String botCardChose(String title) {
    return '$title';
  }

  @override
  String get botCardWhichPerson => 'Кого вы имеете в виду?';

  @override
  String get botCardNoneOfThese => 'Никого из них';

  @override
  String get botCardReminder => 'Напоминание';

  @override
  String get botCardRoutine => 'Сценарий';

  @override
  String get botCardWatcher => 'Отслеживание';

  @override
  String get botCardScheduled => 'Настроено';

  @override
  String botCardNext(String when) {
    return 'Следующий: $when';
  }

  @override
  String get botCardCancelIt => 'Отменить';

  @override
  String get botIcon => 'Значок';

  @override
  String get botIconInitials => 'Инициалы';

  @override
  String get errorDetailsTitle => 'Что пошло не так';

  @override
  String get exportLabel => 'Экспорт';

  @override
  String get openTimeline => 'Открыть хронологию запусков';

  @override
  String get details => 'Подробности';

  @override
  String get themes => 'Темы';

  @override
  String get myThemes => 'Ваши темы';

  @override
  String get saveTheme => 'Сохранить текущую тему';

  @override
  String get themeName => 'Название темы';

  @override
  String get importTheme => 'Импортировать тему';

  @override
  String get themeCode => 'Код темы';

  @override
  String get themeCodeHelp =>
      'Вставьте код, которым с вами поделились. Он начинается с casama-theme:';

  @override
  String get invalidThemeCode => 'Это не код темы Casama.';

  @override
  String themeImported(String name) {
    return 'Тема «$name» добавлена в ваши темы';
  }

  @override
  String get themeCodeCopied =>
      'Код темы скопирован. Его можно вставить в «Оформление → Импортировать тему».';

  @override
  String get shareTheme => 'Поделиться кодом';

  @override
  String deleteThemeTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get fonts => 'Шрифты';

  @override
  String get headingFont => 'Заголовки';

  @override
  String get bodyFont => 'Текст';

  @override
  String get fontsHelp =>
      'Google Sans и Noto Serif уже встроены в приложение и работают офлайн. Другие Google Fonts загрузятся при первом выборе.';

  @override
  String get searchFonts => 'Поиск по всем Google Fonts';

  @override
  String get suggestedFonts => 'Рекомендуемые';

  @override
  String get allFonts => 'Все Google Fonts';

  @override
  String get noFontsFound => 'Шрифта с таким названием нет';

  @override
  String get resetFonts => 'Вернуть стандартные';

  @override
  String get fontSample => 'Ваши боты работают вместе с вами.';

  @override
  String get backgroundPhoto => 'Фото';

  @override
  String get yourPhoto => 'Ваше фото';

  @override
  String get browsePhotos => 'Выбрать фото';

  @override
  String get removePhoto => 'Удалить фото';

  @override
  String get photoBlur => 'Размытие';

  @override
  String get photoDim => 'Затемнение';

  @override
  String photoBy(String name) {
    return 'Фото: $name на Unsplash';
  }

  @override
  String get searchPhotos => 'Поиск фото';

  @override
  String get photosUnavailable => 'Не удалось загрузить фотографии.';

  @override
  String get noPhotos => 'Фотографии не найдены';

  @override
  String get photoHelp =>
      'Фото ложится под узоры. Размытие и затемнение сохраняют читаемость текста.';

  @override
  String get periodToday => 'Сегодня';

  @override
  String get periodWeek => 'На этой неделе';

  @override
  String get periodYear => 'В этом году';

  @override
  String get totalSpend => 'Расходы';

  @override
  String get tokensIn => 'Входные токены';

  @override
  String get tokensOut => 'Выходные токены';

  @override
  String get runsLabel => 'Запуски';

  @override
  String get spendByDay => 'Расходы по дням';

  @override
  String get byBot => 'По ботам';

  @override
  String get byModel => 'По моделям';

  @override
  String get everythingMetered => 'Всё учитываемое';

  @override
  String get bySource => 'По источникам';

  @override
  String get byPerson => 'По участникам';

  @override
  String get usageAllBots => 'Все боты';

  @override
  String get usageAllModels => 'Все модели';

  @override
  String get usageAllSources => 'Все источники';

  @override
  String get usageEveryone => 'Все';

  @override
  String get usageJustMe => 'Только я';

  @override
  String get usageClearFilters => 'Очистить';

  @override
  String get usageFilterBot => 'Фильтр по боту';

  @override
  String get usageFilterModel => 'Фильтр по модели';

  @override
  String get usageFilterSource => 'Фильтр по источнику';

  @override
  String get usageFilterPerson => 'Фильтр по участнику';

  @override
  String get usageSourceChat => 'Чаты';

  @override
  String get usageSourceChatApp => 'Мессенджеры';

  @override
  String get usageSourceRoutine => 'Сценарии';

  @override
  String get usageSourceApi => 'API и другие агенты';

  @override
  String get usageSourceOther => 'Другое';

  @override
  String get usageNoPerson => 'Автоматически';

  @override
  String get usageUnnamedPerson => 'Участник без имени';

  @override
  String usageRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n запуска',
      many: '$n запусков',
      few: '$n запуска',
      one: '$n запуск',
    );
    return '$_temp0';
  }

  @override
  String get exportCsv => 'Экспорт CSV';

  @override
  String get exportJson => 'Экспорт JSON';

  @override
  String get askBotAboutUsage => 'Спросить бота об этом';

  @override
  String get noUsageYet => 'За этот период использования пока не было.';

  @override
  String get otherModel => 'Компьютеры и другое';

  @override
  String get deletedBot => 'Не привязано к боту';

  @override
  String get usageHelp =>
      'Стоимость — оценка по числу токенов и опубликованным ценам. Точная сумма указана в счёте вашего провайдера моделей.';

  @override
  String usageAskPrompt(String period, String summary) {
    return 'Вот мои данные об использовании Casama за период «$period». Помоги понять, на что уходят деньги и как тратить меньше. Можешь также проверить актуальные цифры своим инструментом использования.\n\n$summary';
  }

  @override
  String get kindTokensIn => 'Ввод модели';

  @override
  String get kindTokensOut => 'Вывод модели';

  @override
  String get kindComputer => 'Время облачного компьютера';

  @override
  String get kindModels => 'ИИ-модели';

  @override
  String get creditsThisMonth => 'Кредиты в этом месяце';

  @override
  String creditsUsedPercent(int percent) {
    return 'Использовано $percent %';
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
      other: 'Примерно $nString запуска при вашей обычной стоимости',
      many: 'Примерно $nString запусков при вашей обычной стоимости',
      few: 'Примерно $nString запуска при вашей обычной стоимости',
      one: 'Примерно $nString запуск при вашей обычной стоимости',
      zero: 'Меньше одного запуска при вашей обычной стоимости',
    );
    return '$_temp0';
  }

  @override
  String get creditsOut =>
      'Кредиты закончились. Пополните баланс, чтобы боты продолжали работу.';

  @override
  String creditsExplainerPlan(String price, String amount) {
    return '1 кредит = $price. Ваш тариф добавляет $amount каждый месяц; неиспользованные кредиты переносятся ещё на один месяц.';
  }

  @override
  String creditsExplainerPacks(String price) {
    return '1 кредит = $price. Пакеты кредитов из App Store или Google Play бессрочны; пакеты кредитов, купленные в веб-версии, действуют 12 месяцев.';
  }

  @override
  String get creditsDailyLabel => 'Лимит на сегодня';

  @override
  String creditsDailyOf(String used, String cap) {
    return '$used из $cap';
  }

  @override
  String get creditsDailyExplainer =>
      'Сколько ваш тариф может потратить за день на модели Casama, голос и приложения, независимо от остатка кредитов.';

  @override
  String get creditsDailyReached =>
      'Дневной лимит исчерпан, поэтому боты на паузе. Улучшите тариф, чтобы увеличить лимит.';

  @override
  String creditsDailyResetsHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Сбросится примерно через $n часа.',
      many: 'Сбросится примерно через $n часов.',
      few: 'Сбросится примерно через $n часа.',
      one: 'Сбросится примерно через $n час.',
    );
    return '$_temp0';
  }

  @override
  String get creditsDailyResetsSoon => 'Сбросится меньше чем через час.';

  @override
  String get creditsHoursLabel => 'Часы компьютера';

  @override
  String creditsHoursOf(String used, String limit) {
    return '$used из $limit ч';
  }

  @override
  String creditsHoursExplainer(String date) {
    return 'Время работы компьютеров ваших ботов в этом месяце. Когда часы закончатся, чат продолжит работать — остановится только компьютер. Сбросится $date.';
  }

  @override
  String creditsHoursReached(String date) {
    return 'Часы компьютера в этом месяце закончились, поэтому компьютер не запускается. Чат продолжает работать. Сбросится $date. Улучшите тариф, чтобы получить больше часов.';
  }

  @override
  String get kindStream => 'Живой экран';

  @override
  String get kindTts => 'Чтение вслух';

  @override
  String get computerMissingTitle => 'Компьютер не найден';

  @override
  String get computerMissingHelp =>
      'Возможно, он был удалён или список устарел. Обновите, чтобы проверить ещё раз.';

  @override
  String get computerMissingBotHelp =>
      'Возможно, компьютер этого бота был удалён или список устарел. Обновите или выберите другой компьютер для этого бота.';

  @override
  String get computerChoose => 'Выберите компьютер';

  @override
  String get personaWork => 'Работа';

  @override
  String get personaResearch => 'Исследования';

  @override
  String get personaBuild => 'Разработка';

  @override
  String get personaCreate => 'Творчество';

  @override
  String get personaLife => 'Жизнь';

  @override
  String get personaOther => 'Другое';

  @override
  String get blankBotHelp =>
      'Начните с нуля и напишите собственные инструкции.';

  @override
  String get browse => 'Обзор';

  @override
  String get browseAllPersonas => 'Смотреть все';

  @override
  String get botIdentity => 'Имя и значок';

  @override
  String get serviceKeys => 'Ключи сервисов';

  @override
  String get noServiceKeys => 'Ключей сервисов пока нет.';

  @override
  String get serviceKeysHelp => 'Ваши ключи поиска, карт и данных';

  @override
  String get serviceKeysIntro =>
      'Casama сама запускает модели, голос и генерацию изображений. Добавляйте сюда ключ, только если хотите использовать свой сервис поиска, карт или данных. Ключи хранятся в зашифрованном виде и больше не показываются.';

  @override
  String get choosePersona => 'Выберите роль';

  @override
  String get choosePersonaHelp =>
      'У каждой роли есть инструкции, стиль, а иногда и навыки со сценариями. Потом можно изменить всё что угодно.';

  @override
  String get searchPersonas => 'Поиск ролей';

  @override
  String get noPersonasFound => 'Подходящей роли не найдено';

  @override
  String get previewPersona => 'Предпросмотр';

  @override
  String get personaInstructions => 'Инструкции';

  @override
  String get personaTryAsking => 'Попробуйте спросить';

  @override
  String usePersona(String name) {
    return 'Выбрать «$name»';
  }

  @override
  String get loadPersona => 'Загрузить роль';

  @override
  String get replaceInstructionsTitle => 'Заменить инструкции?';

  @override
  String replaceInstructionsBody(String name) {
    return 'Текущие инструкции бота будут заменены на инструкции роли «$name». Навыки и сценарии останутся как есть.';
  }

  @override
  String get replace => 'Заменить';

  @override
  String get appsTitle => 'Приложения';

  @override
  String get appsSubtitle =>
      'Дайте ботам инструменты, которыми ваша команда уже пользуется.';

  @override
  String get connectedTab => 'Подключённые';

  @override
  String get browseTab => 'Обзор';

  @override
  String get searchApps => 'Поиск приложений';

  @override
  String get popularApps => 'Популярные';

  @override
  String get allApps => 'Все приложения';

  @override
  String get appCatDeveloper => 'Разработка';

  @override
  String get appCatProductivity => 'Продуктивность';

  @override
  String get appCatGoogle => 'Google';

  @override
  String get appCatPayments => 'Платежи';

  @override
  String get appCatDesign => 'Дизайн';

  @override
  String get appCatSales => 'Продажи и поддержка';

  @override
  String get appCatData => 'Данные и поиск';

  @override
  String get appCatAutomation => 'Автоматизация';

  @override
  String get authOneClick => 'В один клик';

  @override
  String get authApiKey => 'API-ключ';

  @override
  String get authNone => 'Без входа';

  @override
  String get authAdminSetup => 'Нужна настройка';

  @override
  String get connectedBadge => 'Подключено';

  @override
  String get whatBotsCanDo => 'Что могут ваши боты';

  @override
  String continueWith(String app) {
    return 'Продолжить с $app';
  }

  @override
  String get signInTab => 'Войти';

  @override
  String get connectNoSignIn => 'Это приложение работает без входа.';

  @override
  String finishSignIn(String app) {
    return 'Завершите вход в $app';
  }

  @override
  String finishSignInHelp(String app) {
    return 'Приложение $app открылось в браузере. Одобрите доступ там, и здесь всё обновится само.';
  }

  @override
  String get reopenSignIn => 'Снова открыть страницу входа';

  @override
  String appConnected(String app) {
    return 'Приложение $app подключено';
  }

  @override
  String appAlreadyConnected(String app) {
    return 'Приложение $app уже подключено в этом рабочем пространстве. Используйте это подключение или добавьте другой аккаунт.';
  }

  @override
  String get useConnection => 'Использовать';

  @override
  String get addAnotherAccount => 'Добавить другой аккаунт';

  @override
  String appToolsReady(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString инструмента готовы для ваших ботов.',
      many: '$countString инструментов готовы для ваших ботов.',
      few: '$countString инструмента готовы для ваших ботов.',
      one: '$countString инструмент готов для ваших ботов.',
      zero: 'Готово к работе.',
    );
    return '$_temp0';
  }

  @override
  String get whichBots => 'Какие боты могут его использовать?';

  @override
  String get whichBotsHelp =>
      'Перед любым рискованным действием боты всё равно спросят вас.';

  @override
  String get doneLabel => 'Готово';

  @override
  String openApp(String app) {
    return 'Открыть $app';
  }

  @override
  String get pasteLabel => 'Вставить';

  @override
  String get connectingLabel => 'Подключение…';

  @override
  String get connectFailedTitle => 'Не удалось подключиться';

  @override
  String adminSetupNeeded(String app) {
    return 'One-click sign-in for $app needs a one-time setup by whoever runs this Casama server.';
  }

  @override
  String connectThroughHub(String app) {
    return 'Или подключите $app через один из этих сервисов. Войдите один раз и попросите бота использовать $app.';
  }

  @override
  String adminSetupRedirect(String uri) {
    return 'Register this redirect address with the app: $uri';
  }

  @override
  String get privacyNote =>
      'Данные входа хранятся в зашифрованном виде и больше не показываются. Отключить можно в любой момент.';

  @override
  String get composioHelp => 'Сотни приложений с автоматическим входом.';

  @override
  String get pipedreamHelp => 'Тысячи приложений через Pipedream Connect.';

  @override
  String get customServer => 'Свой сервер';

  @override
  String get customServerHelp =>
      'Любой MCP-сервер или спецификация OpenAPI. Для разработчиков.';

  @override
  String usedByBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Использует $countString бота',
      many: 'Используют $countString ботов',
      few: 'Используют $countString бота',
      one: 'Использует $countString бот',
      zero: 'Пока не выдано ни одному боту',
    );
    return '$_temp0';
  }

  @override
  String get statusReady => 'Готово';

  @override
  String get statusNeedsAttention => 'Требует внимания';

  @override
  String get statusChecking => 'Проверка';

  @override
  String get toolsHelp =>
      'Инструменты только для чтения срабатывают сами. Инструменты, которые что-то меняют, сначала спрашивают, если бот прочитал что-то из ненадёжного источника, а отмеченные как «Спрашивает всегда» ждут вашего ответа каждый раз.';

  @override
  String get botsWithAccess => 'Боты с доступом';

  @override
  String get reconnect => 'Переподключить';

  @override
  String get disconnect => 'Отключить';

  @override
  String disconnectTitle(String app) {
    return 'Отключить $app?';
  }

  @override
  String get disconnectBody =>
      'Боты сразу потеряют доступ к его инструментам, а сохранённый вход будет удалён.';

  @override
  String get testConnection => 'Проверить подключение';

  @override
  String get signedInOAuth => 'Вход через ваш аккаунт';

  @override
  String get signedInKey => 'Подключено через API-ключ';

  @override
  String get signedInNone => 'Вход не требуется';

  @override
  String get noConnectionsTitle => 'Подключите первое приложение';

  @override
  String get noConnections =>
      'Stripe, Linear, Notion, Gmail и другие. Большинство подключается в один клик.';

  @override
  String get browseApps => 'Смотреть приложения';

  @override
  String providerSetupTitle(String provider) {
    return 'Подключить $provider';
  }

  @override
  String providerSetupHelp(String provider) {
    return '$provider сам выполняет вход в приложения, чтобы вам не приходилось работать с их ключами.';
  }

  @override
  String get getFreeKey => 'Получить бесплатный ключ';

  @override
  String connectedThroughHub(String provider) {
    return 'Через $provider';
  }

  @override
  String providerAppsTitle(String provider) {
    return 'Приложения через $provider';
  }

  @override
  String get addAnApp => 'Добавить приложение';

  @override
  String searchProviderApps(String provider) {
    return 'Поиск приложений $provider';
  }

  @override
  String get accountConnected => 'Вход выполнен';

  @override
  String get accountPending => 'Ожидает входа';

  @override
  String get accountError => 'Проблема со входом';

  @override
  String get providerReconnectHint =>
      'Войдите напрямую через Casama, чтобы снизить стоимость обращений к приложениям';

  @override
  String get noProviderAccounts =>
      'Приложений пока нет. Добавьте одно и войдите в него.';

  @override
  String get projectId => 'ID проекта';

  @override
  String get toolRiskLow => 'Только чтение';

  @override
  String get toolRiskMedium => 'Вносит изменения';

  @override
  String get toolRiskHigh => 'Спрашивает всегда';

  @override
  String get askWhichBot => 'Какому боту посмотреть на это?';

  @override
  String get computerWake => 'Разбудить';

  @override
  String get computerAsleepTitle => 'Компьютер спит';

  @override
  String get computerAsleepFilesHelp =>
      'Разбудите его, чтобы просмотреть и загрузить файлы.';

  @override
  String get computerFilesTimedOut =>
      'Файлы загружались слишком долго. Убедитесь, что компьютер включён, и попробуйте ещё раз.';

  @override
  String get computerGoingToSleep => 'Засыпает';

  @override
  String get liveViewWakesHelp =>
      'Этот компьютер спит. Открытие живого экрана разбудит его; через некоторое время бездействия он снова заснёт.';

  @override
  String get wakeAndWatch => 'Разбудить и смотреть вживую';

  @override
  String get chatGptPlan => 'Тариф ChatGPT';

  @override
  String get continueWithChatGpt => 'Продолжить с ChatGPT';

  @override
  String get chatGptConnectHelp =>
      'Запускайте ботов на вашем тарифе ChatGPT вместо API-ключа. Их запросы к моделям идут в счёт лимитов тарифа, и пользоваться им можете только вы.';

  @override
  String get chatGptDesktopOnly =>
      'Чтобы подключить тариф ChatGPT, откройте десктопное приложение или выполните в CLI команду «casama credential chatgpt».';

  @override
  String get chatGptWaiting => 'Завершите вход в ChatGPT в браузере…';

  @override
  String chatGptConnected(String account) {
    return 'Подключён ваш тариф ChatGPT ($account).';
  }

  @override
  String get chatGptPlanUsageOff =>
      'Вы вошли, но использование тарифа не разрешено. Переподключитесь и разрешите его или добавьте API-ключ.';

  @override
  String get orAddApiKey => 'Или добавьте API-ключ';

  @override
  String get planOnlyYou => 'Пользоваться можете только вы';

  @override
  String get planOtherMember => 'Тариф другого участника';

  @override
  String get planConnected => 'Подключено';

  @override
  String get planUsageOff => 'Использование тарифа выключено';

  @override
  String get planNeedsReconnect => 'Войти ещё раз';

  @override
  String get useNextModelAtLimit =>
      'Использовать следующую модель бота при лимите тарифа';

  @override
  String get useNextModelAtLimitHelp =>
      'Если выключено: запуск останавливается при достижении лимита ChatGPT. Если включено: продолжается на следующей модели бота, что может стоить денег.';

  @override
  String get manageUsage => 'Управление использованием';

  @override
  String get removeKey => 'Удалить';

  @override
  String removeKeyConfirm(String label) {
    return 'Удалить «$label»? Боты, использующие этот ключ, остановятся, пока не получат другой.';
  }

  @override
  String get removeKeyChatGptNote => 'Ваш вход в ChatGPT также будет отозван.';

  @override
  String modelFallbackNotice(String message) {
    return 'Переключено на следующую модель: $message';
  }

  @override
  String get twoStepSignIn => 'Двухэтапный вход';

  @override
  String get twoStepHelp =>
      'Запрашивать код из приложения-аутентификатора при каждом входе.';

  @override
  String get signInWithPasskey => 'Войти с ключом доступа';

  @override
  String get account => 'Аккаунт';

  @override
  String get accountRow => 'Эл. почта, пароль и выход на всех устройствах';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get newPasswordAgain => 'Новый пароль ещё раз';

  @override
  String get passwordsDontMatch => 'Пароли не совпадают';

  @override
  String get newPasswordTitle => 'Задайте новый пароль';

  @override
  String get newPasswordBody =>
      'Вы вошли в аккаунт. Придумайте новый пароль для входа по эл. почте.';

  @override
  String get savePassword => 'Сохранить пароль';

  @override
  String get passwordSaved => 'Пароль сохранён.';

  @override
  String get passwordTitle => 'Пароль';

  @override
  String get passwordRow =>
      'Установить или изменить пароль для входа по эл. почте';

  @override
  String get passwordHelp =>
      'Минимум 6 символов. Вы по-прежнему сможете входить через Google, Apple, ключ доступа или по ссылке из письма.';

  @override
  String passwordCodeSent(String email) {
    return 'Для безопасности аккаунта введите код, который мы только что отправили на $email.';
  }

  @override
  String get changeEmailTitle => 'Изменить эл. почту';

  @override
  String get changeEmailHelp =>
      'Мы отправим ссылку подтверждения на ваш текущий адрес и на новый. Адрес изменится после подтверждения обоих писем.';

  @override
  String get newEmail => 'Новая эл. почта';

  @override
  String get changeEmailSend => 'Отправить подтверждение';

  @override
  String get changeEmailRow => 'Изменить эл. почту для входа';

  @override
  String changeEmailSent(String email) {
    return 'Проверьте оба ящика — входящие на старом и новом адресах. Адрес $email станет основным, как только вы перейдёте по обеим ссылкам.';
  }

  @override
  String changeEmailPending(String email) {
    return 'Ожидает подтверждения: $email';
  }

  @override
  String get signOutEverywhere => 'Выйти везде';

  @override
  String get signOutEverywhereHelp =>
      'Каждый телефон, компьютер и браузер, включая этот';

  @override
  String get signOutEverywhereConfirm =>
      'Выйти на всех устройствах, включая это? Используйте, если потеряли устройство или подозреваете чужой доступ.';

  @override
  String get passkeySuggestTitle => 'Хотите входить быстрее в следующий раз?';

  @override
  String get passkeySuggestBody =>
      'Добавьте ключ доступа и входите по Face ID, отпечатку пальца или блокировке экрана. Без пароля и писем.';

  @override
  String get passkeys => 'Ключи доступа';

  @override
  String get passkeysRow =>
      'Вход по Face ID, отпечатку пальца или блокировке экрана';

  @override
  String get passkeysHelp =>
      'Ключ доступа позволяет входить по Face ID, отпечатку или блокировке экрана без пароля и писем. На каждом телефоне, компьютере или в менеджере паролей хранится свой ключ.';

  @override
  String get passkeyAdd => 'Добавить ключ доступа';

  @override
  String get passkeyAddAnother => 'Добавить ещё ключ доступа';

  @override
  String get passkeyAdded =>
      'Ключ доступа добавлен. В следующий раз входите с его помощью.';

  @override
  String get passkeyRename => 'Переименовать';

  @override
  String get passkeyRenameTitle => 'Переименовать ключ доступа';

  @override
  String get passkeyNameLabel => 'Название';

  @override
  String get passkeyRemove => 'Удалить';

  @override
  String passkeyRemoveConfirm(String name) {
    return 'Удалить «$name»? Вы больше не сможете входить с этим ключом.';
  }

  @override
  String passkeyAddedWhen(String when) {
    return 'Добавлено: $when';
  }

  @override
  String passkeyLastUsed(String when) {
    return 'Последнее использование: $when';
  }

  @override
  String get twoStepSetUp => 'Настроить приложение-аутентификатор';

  @override
  String get twoStepAddAnother => 'Добавить ещё аутентификатор';

  @override
  String get twoStepScan =>
      'Отсканируйте этот код в приложении-аутентификаторе (например, 1Password, Google Authenticator или Authy) или введите ключ настройки вручную, а затем укажите 6-значный код.';

  @override
  String get twoStepKey => 'Ключ настройки';

  @override
  String get twoStepCode => '6-значный код';

  @override
  String get twoStepVerify => 'Подтвердить';

  @override
  String get twoStepNowOn => 'Двухэтапный вход включён.';

  @override
  String get twoStepAuthenticators => 'Приложения-аутентификаторы';

  @override
  String get twoStepRename => 'Переименовать';

  @override
  String get twoStepRenameTitle => 'Переименовать аутентификатор';

  @override
  String get twoStepNameLabel => 'Название';

  @override
  String get twoStepNameHint => 'Например: рабочий телефон';

  @override
  String get twoStepRemove => 'Удалить';

  @override
  String get twoStepRemoveConfirm =>
      'Удалить это приложение-аутентификатор? Если оно единственное, для входа снова понадобится только пароль.';

  @override
  String get twoStepPromptTitle => 'Введите код';

  @override
  String get twoStepPromptBody =>
      'Откройте приложение-аутентификатор и введите 6-значный код, чтобы завершить вход.';

  @override
  String get twoStepPromptAccount => 'Вход в аккаунт';

  @override
  String get casamaCloudName => 'Casama Cloud';

  @override
  String get newPasswordFor => 'Новый пароль для';

  @override
  String get connectAiAppAccount => 'Получит доступ к';

  @override
  String joinAsAccount(String email, String server) {
    return 'Вы присоединитесь как $email на сервере $server.';
  }

  @override
  String get requireTwoStep =>
      'Требовать двухэтапный вход для владельцев и администраторов';

  @override
  String get requireTwoStepHelp =>
      'Владельцы и администраторы должны использовать его. Сначала включите свой.';

  @override
  String get twoStepNeededForAdmin =>
      'В этом рабочем пространстве владельцам и администраторам нужен двухэтапный вход. Настройте его или войдите заново с кодом, чтобы открыть настройки администратора.';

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
  String get suspendWorkspace => 'Приостановить';

  @override
  String get unsuspendWorkspace => 'Снять приостановку';

  @override
  String get suspendReason => 'Причина';

  @override
  String get suspendWorkspaceHelp =>
      'Его компьютеры и боты остановятся. Ничего не удаляется, и приостановку можно снять в любой момент.';

  @override
  String workspaceSuspended(String reason) {
    return 'Приостановлено: $reason';
  }

  @override
  String get workspaceSuspendedBanner =>
      'Это рабочее пространство приостановлено: боты не работают, а компьютеры не запускаются. Свяжитесь с администратором этого сервера.';

  @override
  String get workspaceSuspendedBannerCloud =>
      'Это рабочее пространство приостановлено за нарушение условий использования Casama. Боты не работают, а компьютеры не запускаются, но ничего не удалено.';

  @override
  String get suspendNotifyOwners =>
      'Отправить письмо владельцам рабочего пространства';

  @override
  String get suspendNotifyOwnersHelp =>
      'Им придёт письмо о приостановке и о том, как связаться с поддержкой. Сама причина останется внутренней.';

  @override
  String get abuseKind_mining_pool => 'Блокировка майнинга криптовалют';

  @override
  String get abuseKind_blocked_port => 'Блокировка почтового порта';

  @override
  String get abuseKind_egress_flood => 'Избыточный трафик';

  @override
  String get abuseKind_signup_blocked => 'Отказ в регистрации';

  @override
  String get abuseKind_email_link_blocked =>
      'Отказ в отправке письма для входа';

  @override
  String get abuseKind_suspended => 'Рабочее пространство приостановлено';

  @override
  String get abuseKind_unsuspended => 'Приостановка снята';

  @override
  String get kindLocalMcp => 'На компьютере';

  @override
  String get capMcp => 'Локальные инструменты (MCP)';

  @override
  String get localMcpServers => 'Локальные инструменты (MCP)';

  @override
  String get localMcpHelp =>
      'MCP-серверы на этом компьютере или в вашей сети, которыми могут пользоваться ваши боты — например, T3 Code, Claude Code, Codex или графические редакторы. Их токены и данные входа остаются на этом компьютере.';

  @override
  String get localMcpAdd => 'Добавить локальный MCP-сервер';

  @override
  String get localMcpEmpty => 'Локальных MCP-серверов пока нет.';

  @override
  String get localMcpName => 'Название';

  @override
  String get localMcpStdio => 'Команда';

  @override
  String get localMcpLoopback => 'Адрес';

  @override
  String get localMcpCommand => 'Команда';

  @override
  String get localMcpCommandHint => 'npx -y @example/mcp-server';

  @override
  String get localMcpUrl => 'Адрес';

  @override
  String get localMcpFolder => 'Рабочая папка (необязательно)';

  @override
  String get localMcpEnv =>
      'Переменные среды (по одной KEY=value в строке, хранятся на этом компьютере)';

  @override
  String get localMcpNeedsCapability =>
      'Включите «Локальные инструменты (MCP)» выше, чтобы боты могли ими пользоваться.';

  @override
  String get localMcpBadUrl =>
      'Укажите адрес http:// на этом компьютере или в вашей сети, например http://127.0.0.1:3845/mcp, или адрес https://.';

  @override
  String get localMcpBadFolder => 'Выберите папку внутри одной из общих папок.';

  @override
  String get codingAgents => 'Агенты для кода';

  @override
  String get codingAgentsHelp =>
      'Боты могут передавать задачи по программированию этим агентам на этом компьютере. Агенты входят под вашими аккаунтами и работают в общих папках.';

  @override
  String codingAgentsFound(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Найдено $nString агента для кода',
      many: 'Найдены $nString агентов для кода',
      few: 'Найдены $nString агента для кода',
      one: 'Найден $nString агент для кода',
      zero: 'Агенты для кода не найдены',
    );
    return '$_temp0';
  }

  @override
  String get localMcpNotSaved =>
      'Этот сервер ещё не сохранён в рабочем пространстве. Удалите его и добавьте снова.';

  @override
  String get localMcpSignInKind => 'Вход';

  @override
  String get localMcpAuthNone => 'Нет';

  @override
  String get localMcpAuthToken => 'Токен';

  @override
  String get localMcpAuthHeader => 'Заголовок';

  @override
  String get localMcpAuthOAuth => 'Браузер';

  @override
  String get localMcpToken => 'Токен (хранится на этом компьютере)';

  @override
  String get localMcpHeaderName => 'Название заголовка';

  @override
  String get localMcpHeaderValue =>
      'Значение заголовка (хранится на этом компьютере)';

  @override
  String get localMcpOAuthHelp =>
      'Casama откроет браузер, чтобы вы вошли на этот сервер. Данные входа останутся на этом компьютере.';

  @override
  String get localMcpNetworkWarning =>
      'Этот сервер находится не на этом компьютере. Боты с доступом к этому компьютеру смогут к нему обращаться.';

  @override
  String get localMcpSignIn => 'Войти';

  @override
  String get localMcpNeedsSignIn => 'Требуется вход';

  @override
  String get localMcpEdit => 'Изменить локальный MCP-сервер';

  @override
  String get localMcpImport => 'Добавить из других приложений';

  @override
  String get localMcpImportHelp =>
      'MCP-серверы, уже настроенные в T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex или Windsurf на этом компьютере.';

  @override
  String get localMcpImportNone =>
      'В других приложениях на этом компьютере MCP-серверы не найдены.';

  @override
  String get localMcpImportAdded => 'Уже добавлен';

  @override
  String get localMcpImportRemote =>
      'Находится в интернете, поэтому обычно добавляется в разделе «Подключения». Добавляйте сюда, только если доступ к нему есть лишь с этого компьютера.';

  @override
  String get mcpQuestionDecline => 'Отклонить';

  @override
  String get mcpQuestionSend => 'Отправить';

  @override
  String get cardMcpQuestion => 'Вопрос';

  @override
  String get cardMcpSignIn => 'Вход';

  @override
  String get mcpSignInHereHelp =>
      'Войдите, чтобы боты снова могли им пользоваться.';

  @override
  String localMcpSignedIn(String name) {
    return 'Выполнен вход в $name';
  }

  @override
  String localMcpImportFrom(String source) {
    return 'Из $source';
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
      other: 'Добавить $nString сервера',
      many: 'Добавить $nString серверов',
      few: 'Добавить $nString сервера',
      one: 'Добавить $nString сервер',
      zero: 'Добавить',
    );
    return '$_temp0';
  }

  @override
  String localMcpMissingValue(String name) {
    return '$name (хранится на этом компьютере)';
  }

  @override
  String mcpSignInTitle(String name) {
    return 'Для работы $name нужен ваш вход';
  }

  @override
  String mcpSignInElsewhereHelp(String device) {
    return 'Откройте Casama на $device и войдите там.';
  }

  @override
  String get mcpSignInElsewhereUnknownHelp =>
      'Откройте Casama на компьютере, где работает этот инструмент, и войдите там.';

  @override
  String mcpQuestionTitle(String connection) {
    return '$connection спрашивает';
  }

  @override
  String mcpQuestionAnswered(String connection) {
    return 'Ответ отправлен в $connection';
  }

  @override
  String mcpQuestionDeclined(String connection) {
    return 'Вопрос от $connection отклонён';
  }

  @override
  String mcpQuestionClosed(String connection) {
    return 'Вопрос от $connection закрыт';
  }

  @override
  String get codingAgentsNone =>
      'Агенты для кода не найдены. Установите консольный агент Claude Code, Codex или Cursor, чтобы передавать им задачи по коду.';

  @override
  String get codingAgentsNeedShell =>
      'Агенты для кода запускаются как команды, поэтому им нужно разрешение на выполнение команд.';

  @override
  String get allowCommands => 'Включить';

  @override
  String get codingAgentAllow => 'Разрешить';

  @override
  String get codingAgentAllowed => 'Разрешено';

  @override
  String get codingAgentsAllowHelp =>
      'Агент с кнопкой «Разрешить» ещё не запускался на этом компьютере. Разрешите его один раз, и боты смогут передавать ему задачи.';

  @override
  String get ownAgentsAdd => 'Добавить своего';

  @override
  String get ownAgentYours => 'Ваш';

  @override
  String get ownAgentNotFound => 'Не найден на этом компьютере';

  @override
  String get ownAgentsHelp =>
      'Ваши собственные агенты работают только на этом компьютере, в чатах, запущенных от вашего имени. Никто другой в рабочем пространстве не может их видеть или менять.';

  @override
  String get ownAgentFormTitle => 'Добавить своего агента';

  @override
  String get ownAgentEditTitle => 'Изменить агента';

  @override
  String get ownAgentName => 'Название';

  @override
  String get ownAgentBin => 'Имя команды';

  @override
  String get ownAgentCommand => 'Команда';

  @override
  String ownAgentCommandHelp(String task, String folder, String result_file) {
    return 'Вставьте $task туда, где должна быть задача; Casama экранирует её автоматически. Каждая команда начинается с имени команды. Также можно использовать $folder, а если агент пишет ответ в файл — $result_file.';
  }

  @override
  String get ownAgentResult => 'Чтение ответа';

  @override
  String get ownAgentResultTail => 'Конец вывода';

  @override
  String get ownAgentResultJson => 'Строка JSON с полем result';

  @override
  String get ownAgentResultStream => 'Поток строк JSON';

  @override
  String get ownAgentResultField => 'Поле JSON';

  @override
  String get ownAgentResultFile => 'Записано в файл';

  @override
  String get ownAgentResultFieldName => 'Название поля';

  @override
  String get ownAgentTimeLimit => 'Лимит времени (минуты)';

  @override
  String get ownAgentTest => 'Проверить';

  @override
  String get ownAgentTestHelp =>
      'Проверка просит агента ответить только словом pong на этом компьютере и показывает вывод.';

  @override
  String ownAgentTestPassed(String reply) {
    return 'Ответ: $reply';
  }

  @override
  String ownAgentTestFailed(int code) {
    return 'Ответ не совпал с ожидаемым (код $code).';
  }

  @override
  String get ownAgentTestTimedOut => 'Не уложился в отведённое время.';

  @override
  String ownAgentBadCommand(String task) {
    return 'Укажите название, имя команды и команду с $task.';
  }

  @override
  String get board => 'Доска';

  @override
  String get newTicket => 'Новый тикет';

  @override
  String get newTicketSubtitle => 'Задача для одного из ваших ботов на доске.';

  @override
  String get allProjects => 'Все проекты';

  @override
  String get manageProjects => 'Управление проектами';

  @override
  String get filterByProject => 'Фильтр по проекту';

  @override
  String get moveTo => 'Переместить в';

  @override
  String get noMatchingTickets => 'Подходящих тикетов нет';

  @override
  String get noMatchingTicketsHelp =>
      'Ни один тикет не подходит под эти фильтры.';

  @override
  String get clearFilters => 'Сбросить фильтры';

  @override
  String get ticketTitle => 'Заголовок';

  @override
  String get ticketDetails => 'Подробности';

  @override
  String get taskInReview => 'На проверке';

  @override
  String get priority => 'Приоритет';

  @override
  String get priorityUrgent => 'Срочный';

  @override
  String get priorityHigh => 'Высокий';

  @override
  String get priorityMedium => 'Средний';

  @override
  String get priorityLow => 'Низкий';

  @override
  String get priorityNone => 'Без приоритета';

  @override
  String get filterAll => 'Все';

  @override
  String get filterMine => 'Мои';

  @override
  String get filterBots => 'Боты';

  @override
  String get assignee => 'Исполнитель';

  @override
  String get unassigned => 'Не назначен';

  @override
  String get assignToMe => 'Я';

  @override
  String get reviewRequired => 'Требует проверки';

  @override
  String get reviewRequiredHelp =>
      'Бот переводит задачу в статус проверки вместо завершения.';

  @override
  String get comments => 'Комментарии';

  @override
  String get addComment => 'Добавить комментарий';

  @override
  String get sendComment => 'Отправить';

  @override
  String get openThread => 'Открыть ветку бота';

  @override
  String get deleteTicket => 'Удалить тикет';

  @override
  String get ticketResult => 'Результат';

  @override
  String get noCommentsYet =>
      'Комментариев пока нет. Оставьте заметку для бота или команды.';

  @override
  String get noTickets => 'Дайте ботам задачу';

  @override
  String get noTicketsHelp =>
      'Поручите одно дело или целую цель — вы сможете следить за ходом работы прямо здесь.';

  @override
  String get tasksStartTicket => 'Добавить тикет';

  @override
  String get tasksStartTicketHelp =>
      'Одна задача. Назначьте её боту, и он приступит к работе.';

  @override
  String get tasksStartProject => 'Начать проект';

  @override
  String get tasksStartProjectHelp =>
      'Крупная цель. Бот разобьёт её на тикеты и будет ждать вашего одобрения.';

  @override
  String get tasksExamples => 'Или начните с одного из примеров';

  @override
  String get tasksExampleResearch => 'Изучить трёх моих главных конкурентов';

  @override
  String get tasksExampleDraft => 'Подготовить анонс запуска';

  @override
  String get tasksExampleTidy => 'Навести порядок в моих файлах';

  @override
  String get ticketStatus => 'Статус';

  @override
  String get spaces => 'Рабочие пространства';

  @override
  String get newWorkspace => 'Новое рабочее пространство';

  @override
  String get newWorkspaceSubtitle =>
      'Отдельное пространство для команды со своими ботами, чатами и участниками.';

  @override
  String get joinWorkspaceHelp =>
      'Вставьте ссылку-приглашение, которую вам отправили.';

  @override
  String get inviteLinkField => 'Ссылка-приглашение';

  @override
  String get workspaceIcon => 'Значок';

  @override
  String get workspaceColor => 'Цвет';

  @override
  String get workspaceSettings => 'Настройки пространства';

  @override
  String get workspaceSettingsHelp =>
      'Название, значок, цвет и ссылки-приглашения';

  @override
  String get inviteLinks => 'Ссылки-приглашения';

  @override
  String get inviteLinksHelp =>
      'Перейдя по ссылке, любой сможет присоединиться после входа, пока срок не истечёт, не закончатся использования или вы не отзовёте её.';

  @override
  String get createInviteLink => 'Создать ссылку';

  @override
  String get linkExpires => 'Срок действия';

  @override
  String get linkNever => 'Бессрочно';

  @override
  String linkDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Через $daysString дня',
      many: 'Через $daysString дней',
      few: 'Через $daysString дня',
      one: 'Через $daysString день',
    );
    return '$_temp0';
  }

  @override
  String get linkMaxUses => 'Использования';

  @override
  String get linkUnlimited => 'Без ограничений';

  @override
  String linkUses(String uses) {
    return 'Использовано: $uses';
  }

  @override
  String get linkRevoked => 'Отозвана';

  @override
  String get revokeLink => 'Отозвать';

  @override
  String get linkCopied => 'Ссылка-приглашение скопирована.';

  @override
  String get inviteRole => 'Роль';

  @override
  String get shareLinkLabel => 'Поделиться';

  @override
  String get botFolder => 'Папка';

  @override
  String get noFolder => 'Без папки';

  @override
  String get newFolder => 'Новая папка…';

  @override
  String get folderName => 'Название папки';

  @override
  String get archiveBot => 'Архивировать бота';

  @override
  String archiveBotTitle(String name) {
    return 'Архивировать $name?';
  }

  @override
  String get archiveBotBody =>
      'Он исчезнет с боковой панели и остановится. Чаты и история сохранятся, и вы сможете вернуть его из раздела «Архивные боты».';

  @override
  String get archive => 'В архив';

  @override
  String get archivedBots => 'Архивные боты';

  @override
  String get unarchive => 'Вернуть';

  @override
  String botArchived(String name) {
    return '$name отправлен в архив.';
  }

  @override
  String get deleteBot => 'Удалить бота';

  @override
  String deleteBotTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String deleteBotBody(String name) {
    return 'Все чаты с $name удалятся навсегда вместе с сообщениями, фото и файлами, а сам $name остановится и исчезнет с боковой панели. Групповые чаты и записи об использовании сохранятся. Настройки и память перейдут в «Архивные боты».';
  }

  @override
  String botDeleted(String name) {
    return '$name удалён.';
  }

  @override
  String get settingsHistory => 'История настроек';

  @override
  String get settingsHistoryHelp =>
      'Все изменения настроек этого бота и кто их внёс';

  @override
  String get noHistory => 'Изменений пока нет.';

  @override
  String get restoreSettings => 'Восстановить эти настройки';

  @override
  String restoreSettingsBody(String fields) {
    return 'Вернуть поля «$fields» к состоянию до этого изменения? Текущие настройки останутся в истории.';
  }

  @override
  String changedByBot(String name) {
    return 'Изменил $name';
  }

  @override
  String get changedByPerson => 'Изменил человек';

  @override
  String get changedBySystem => 'Изменила Casama';

  @override
  String get fieldName => 'имя';

  @override
  String get fieldInstructions => 'инструкции';

  @override
  String get fieldModel => 'модель';

  @override
  String get fieldAutonomy => 'самостоятельность';

  @override
  String get fieldBudget => 'бюджет';

  @override
  String get fieldComputer => 'компьютер';

  @override
  String get fieldArchived => 'в архиве';

  @override
  String secretRequestTitle(String bot, String service) {
    return 'Боту $bot нужен ключ для $service';
  }

  @override
  String secretRequestHosts(String hosts) {
    return 'Только для $hosts';
  }

  @override
  String get secretRequestHelp =>
      'Попадает сразу в хранилище. Бот его не видит.';

  @override
  String secretSaved(String name) {
    return 'Сохранено: $name';
  }

  @override
  String get secretDeclined => 'Отклонено';

  @override
  String secretWhat(String service) {
    return 'Ключ $service';
  }

  @override
  String totpWhat(String service) {
    return 'Код входа в $service';
  }

  @override
  String takeoverHandedBackLine(String what) {
    return 'Управление возвращено: $what';
  }

  @override
  String takeoverLoginSharedLine(String host) {
    return 'Вы передали логин для $host';
  }

  @override
  String get shareLogin => 'Передать логин';

  @override
  String get shareLoginUsername => 'Эл. почта или имя пользователя';

  @override
  String get shareLoginPassword => 'Пароль';

  @override
  String get shareLoginRemember => 'Запомнить на следующий раз';

  @override
  String shareLoginHelp(String host, String bot) {
    return 'Используется только на $host. $bot никогда не видит ваш пароль.';
  }

  @override
  String get shareLoginSave => 'Сохранить и войти';

  @override
  String loginRequestTitle(String bot, String host) {
    return '$bot просит вас войти на $host';
  }

  @override
  String get signInOnPage => 'Войти на странице';

  @override
  String loginOnPageLine(String host) {
    return 'Выполняется вход на $host на странице';
  }

  @override
  String get loginOnPageHelp =>
      'Войдите на странице и нажмите «Вернуть управление».';

  @override
  String get back => 'Назад';

  @override
  String deviceAccessNotShared(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Доступ к календарю не предоставлен',
      'reminders': 'Доступ к напоминаниям не предоставлен',
      'contacts': 'Доступ к контактам не предоставлен',
      'places': 'Доступ к местам не предоставлен',
      'photos': 'Доступ к фото не предоставлен',
      'health': 'Доступ к данным о здоровье не предоставлен',
      'notifications': 'Доступ к уведомлениям не предоставлен',
      'activity': 'Доступ к активности на компьютере не предоставлен',
      'browserTab': 'Доступ к текущей вкладке браузера не предоставлен',
      'browserHistory': 'Доступ к истории и закладкам браузера не предоставлен',
      'alarm': 'Доступ к будильникам не предоставлен',
      'home': 'Доступ к аксессуарам «Дома» не предоставлен',
      'other': 'Доступ к данным устройства не предоставлен',
    });
    return '$_temp0';
  }

  @override
  String get decline => 'Отклонить';

  @override
  String get signInCode => 'Код для входа';

  @override
  String get secretKindValue => 'Ключ или пароль';

  @override
  String get totpSeedLabel =>
      'Ключ настройки, ссылка otpauth:// или текущий код';

  @override
  String get totpSeedHelp =>
      'Ключ настройки из раздела двухэтапного входа на сайте позволит боту самому генерировать следующие коды (сам ключ он не видит). Либо введите текущий код — он сразу передаётся боту.';

  @override
  String get scanQrCode => 'Сканировать QR-код';

  @override
  String totpRequestTitle(String bot, String service) {
    return 'Боту $bot нужен код входа в $service';
  }

  @override
  String get search => 'Поиск';

  @override
  String get searchHint => 'Поиск по чатам, памяти, навыкам, тикетам и файлам';

  @override
  String get searchEmptyPrompt => 'Введите хотя бы 2 символа.';

  @override
  String searchNoResults(String query) {
    return 'По запросу «$query» ничего не найдено.';
  }

  @override
  String get searchMessages => 'Сообщения';

  @override
  String get searchChats => 'Чаты';

  @override
  String get searchTickets => 'Тикеты';

  @override
  String get searchFiles => 'Файлы';

  @override
  String get searchFilesAsleep =>
      'Поиск не охватывает файлы на спящих компьютерах. Запустите компьютер, чтобы искать и по ним.';

  @override
  String get searchSearching => 'Поиск…';

  @override
  String get searchJumpHint => 'Найти или перейти…';

  @override
  String get searchRecent => 'Недавние';

  @override
  String get searchClearRecent => 'Очистить';

  @override
  String get searchRemoveRecent => 'Удалить из недавних запросов';

  @override
  String get searchJumpBackIn => 'Вернуться к недавнему';

  @override
  String get searchNeedsYou => 'Ждёт вас';

  @override
  String searchWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дела ждут вас',
      many: '$n дел ждут вас',
      few: '$n дела ждут вас',
      one: '$n дело ждёт вас',
    );
    return '$_temp0';
  }

  @override
  String get searchGoTo => 'Перейти';

  @override
  String get searchTopHits => 'Лучшие совпадения';

  @override
  String get searchScopeAll => 'Все';

  @override
  String get searchMemories => 'Записи памяти';

  @override
  String get searchKeepTyping =>
      'Продолжайте печатать, чтобы искать по сообщениям, памяти и файлам.';

  @override
  String searchAskBot(String bot, String query) {
    return 'Спросить $bot про «$query»';
  }

  @override
  String get searchAskBotHelp => 'Начнёт новый чат с этим вопросом';

  @override
  String get searchKeysHint => '↑ ↓ для выбора   ↵ открыть   esc закрыть';

  @override
  String get searchClear => 'Очистить поиск';

  @override
  String get installFor => 'Установить для';

  @override
  String get wholeWorkspace => 'Всё рабочее пространство';

  @override
  String get skillCatalog => 'Каталог навыков';

  @override
  String get searchSkills => 'Поиск навыков';

  @override
  String get all => 'Все';

  @override
  String skillFiles(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString файла',
      many: '$countString файлов',
      few: '$countString файла',
      one: '$countString файл',
    );
    return '$_temp0';
  }

  @override
  String get install => 'Установить';

  @override
  String skillInstalled(String name) {
    return 'Установлен навык «$name».';
  }

  @override
  String get noResults => 'Ничего не найдено.';

  @override
  String get importFromGitHub => 'Импорт из GitHub';

  @override
  String get importFromGitHubHelp =>
      'Вставьте ссылку на папку с файлом SKILL.md. Перед установкой вы увидите каждый файл. Для закрытых репозиториев используется секрет GITHUB_TOKEN, разрешённый для api.github.com.';

  @override
  String get preview => 'Предпросмотр';

  @override
  String get skillScriptsNote =>
      'Скрипты из навыка запускаются только на компьютере бота, но не на сервере.';

  @override
  String get binaryFile => '(бинарный файл)';

  @override
  String skillUpdate(String name) {
    return 'Обновить «$name»';
  }

  @override
  String get checkingForUpdates => 'Проверяем обновления…';

  @override
  String get skillUpToDate => 'Уже установлена последняя версия.';

  @override
  String get update => 'Обновить';

  @override
  String get filesAdded => 'Добавлено';

  @override
  String get filesChanged => 'Изменено';

  @override
  String get filesRemoved => 'Удалено';

  @override
  String get fromCatalog => 'Из каталога';

  @override
  String get savedByBot => 'Сохранено ботом';

  @override
  String get checkForUpdates => 'Проверить обновления';

  @override
  String get attachSkill => 'Прикрепить навык';

  @override
  String get rerunSetup => 'Запустить настройку снова';

  @override
  String get rerunSetupHelp =>
      'Ответьте на вопросы настройки ещё раз и просмотрите новое предложение';

  @override
  String get trace => 'Трассировка';

  @override
  String get openTrace => 'Открыть трассировку';

  @override
  String get editMessage => 'Изменить';

  @override
  String get editMessageHelp =>
      'Отправка запустит беседу заново с этого места. Исходная версия сохранится; переключаться можно стрелками.';

  @override
  String get previousVersion => 'Предыдущая версия';

  @override
  String get nextVersion => 'Следующая версия';

  @override
  String get quietHours => 'Тихие часы';

  @override
  String get quietHoursHelp =>
      'Уведомления подождут до конца тихих часов, но «Входящие» продолжат пополняться. Запросы на одобрение для открытого вами чата всё равно будут приходить.';

  @override
  String quietHoursRange(String start, String end) {
    return 'С $start до $end';
  }

  @override
  String get off => 'Выкл.';

  @override
  String get botNotifications => 'Уведомления от этого бота';

  @override
  String get botNotificationsHelp => 'Соблюдает ли этот бот ваши тихие часы';

  @override
  String get botMayCall => 'Может звонить мне';

  @override
  String get botMayCallHelp =>
      'Этот бот сможет позвонить вам, когда случится что-то срочное. Если выключено — пришлёт уведомление.';

  @override
  String get quietDefault => 'Следовать моим тихим часам';

  @override
  String get quietAlways => 'Всегда уведомлять меня';

  @override
  String get quietCustom => 'Собственные тихие часы';

  @override
  String get from => 'С';

  @override
  String get until => 'До';

  @override
  String get shareAsTemplate => 'Поделиться как шаблоном';

  @override
  String get shareAsTemplateRow =>
      'Файл или ссылка с его инструкциями, навыками и сценариями';

  @override
  String get shareAsTemplateHelp =>
      'Включает инструкции, навыки, сценарии и используемые сервисы. Без ключей и секретов.';

  @override
  String get copyLink => 'Копировать ссылку';

  @override
  String get includeMemories => 'Включить память';

  @override
  String get includeMemoriesHelp =>
      'Всё, что он узнал о вас. Делитесь осторожно.';

  @override
  String get saveAsFile => 'Сохранить как файл';

  @override
  String get notABotTemplate => 'Этот файл не является шаблоном бота Casama.';

  @override
  String get importBot => 'Импорт бота';

  @override
  String botImported(String name) {
    return '$name готов.';
  }

  @override
  String botImportedConnect(String name, String services) {
    return '$name готов. Подключите $services в «Интеграциях», чтобы он мог ими пользоваться.';
  }

  @override
  String get whatComesWithIt => 'Что входит';

  @override
  String get connectAfterImport => 'Подключите после импорта';

  @override
  String get importRoutines => 'Запланировать его сценарии';

  @override
  String importMemories(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранить $countString записи памяти',
      many: 'Сохранить $countString записей памяти',
      few: 'Сохранить $countString записи памяти',
      one: 'Сохранить $countString запись памяти',
    );
    return '$_temp0';
  }

  @override
  String get startingRoutine => 'Запускаем сценарий…';

  @override
  String get offlineSaved => 'Нет сети. Показаны сохранённые сообщения.';

  @override
  String get loadEarlierMessages => 'Ранние сообщения';

  @override
  String get chatLoadFailedTitle => 'Чат не загрузился';

  @override
  String get chatLoadFailedBody =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get projects => 'Проекты';

  @override
  String get newProject => 'Новый проект';

  @override
  String get noProjects => 'Проектов пока нет';

  @override
  String get projectsHelp =>
      'В проекте собрано всё по одной задаче: чат, план, список дел, файлы и всё созданное для неё. Работайте вместе с ботом или позвольте ему самому составить план и взяться за дело.';

  @override
  String get newProjectHelp =>
      'Собирает всё по одной задаче: чат, план, список дел, файлы и всё созданное для неё.';

  @override
  String get startPlanning => 'Начать планирование';

  @override
  String get projectTitle => 'Название';

  @override
  String get projectGoal => 'Цель';

  @override
  String get projectDoneWhen => 'Когда готово';

  @override
  String get projectLead => 'Ведущий бот';

  @override
  String get projectBudget => 'Бюджет';

  @override
  String get projectGoalHint =>
      'Что должно получиться в итоге? Например, лендинг на моём домене…';

  @override
  String get projectDoneHint => 'Необязательно. Как вы поймёте, что всё готово';

  @override
  String get projectBudgetHint =>
      'Необязательно. Работа встанет на паузу, когда бюджет закончится';

  @override
  String get projectThread => 'Чат проекта';

  @override
  String get approvePlan => 'Одобрить план';

  @override
  String get pause => 'Пауза';

  @override
  String get resume => 'Продолжить';

  @override
  String get milestones => 'Этапы';

  @override
  String get needsSignoff => 'ждёт вашего подтверждения';

  @override
  String get signOff => 'Подтвердить';

  @override
  String get projectPlan => 'План';

  @override
  String get tickets => 'Тикеты';

  @override
  String get projectTimeline => 'Хронология';

  @override
  String get projectPlanning => 'Планирование';

  @override
  String get projectActive => 'Активен';

  @override
  String get projectPaused => 'На паузе';

  @override
  String get projectBlocked => 'Заблокирован';

  @override
  String get projectDone => 'Готов';

  @override
  String get projectCancelled => 'Отменён';

  @override
  String get projectName => 'Название';

  @override
  String get projectNameHint => 'Space Dodger, весенняя рассылка…';

  @override
  String get createProject => 'Создать проект';

  @override
  String projectWorksAlone(String bot) {
    return 'Разрешить $bot работать самостоятельно';
  }

  @override
  String get projectWorksAloneHelp =>
      'Он подготовит план на ваше одобрение, а затем будет работать сессиями, пока цель не будет достигнута. Без вашего одобрения ничего не начнётся.';

  @override
  String get projectWorksAloneOn =>
      'Работает сессиями, пока цель не достигнута.';

  @override
  String get projectWorksAloneOff => 'Вы работаете вместе в чате проекта.';

  @override
  String get projectMade => 'Создано в этом проекте';

  @override
  String projectMadeEmpty(String bot) {
    return 'Пока пусто. Всё, что $bot сделает в чате этого проекта, появится здесь.';
  }

  @override
  String get projectSeeAll => 'Смотреть все';

  @override
  String get projectTodos => 'Задачи';

  @override
  String get projectFiles => 'Файлы';

  @override
  String projectFilesHelp(String folder, String bot) {
    return '$folder на компьютере $bot';
  }

  @override
  String get projectMarkDone => 'Отметить готовым';

  @override
  String get projectReopen => 'Открыть снова';

  @override
  String get projectCover => 'Обложка';

  @override
  String get projectCoverNone => 'Нет';

  @override
  String projectCoverName(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'sailboat': 'Парусник',
      'mountain': 'Гора',
      'seedling': 'Росток',
      'compass': 'Компас',
      'lantern': 'Фонарь',
      'telescope': 'Телескоп',
      'map': 'Карта',
      'chess': 'Шахматы',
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
      other: '$countString элемента',
      many: '$countString элементов',
      few: '$countString элемента',
      one: '$countString элемент',
      zero: 'Пока ничего',
    );
    return '$_temp0';
  }

  @override
  String get creationProjectLabel => 'Проект';

  @override
  String get creationMoveToProject => 'Переместить в проект';

  @override
  String get creationNoProject => 'Без проекта';

  @override
  String get makeProject => 'Сделать проектом';

  @override
  String get makeProjectTitle => 'Превратить эту тему в проект';

  @override
  String makeProjectHelp(String bot) {
    return 'Всё, что $bot создал в этой теме, попадёт в проект — как и всё, что он создаст здесь дальше.';
  }

  @override
  String get openProject => 'Открыть проект';

  @override
  String get theBot => 'бот';

  @override
  String get forYou => 'Для вас';

  @override
  String get inboxNeedsYou => 'Ждёт вас';

  @override
  String inboxNeedsYouCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Ждёт вас ($nString)';
  }

  @override
  String get inboxBriefs => 'Сводки';

  @override
  String get inboxUpdates => 'Обновления';

  @override
  String get inboxEmptyHelp =>
      'Здесь появляются запросы, утренние сводки, уведомления и новые страницы от ваших ботов.';

  @override
  String get inboxNeedsYouEmpty => 'Пока ничего не ждёт вашего внимания';

  @override
  String get inboxNeedsYouEmptyHelp =>
      'Когда боту понадобится ваше решение, помощь или у него появится идея, это покажется здесь.';

  @override
  String get noBriefs => 'Утренних сводок пока нет';

  @override
  String botPublishedPage(String bot, String title) {
    return '$bot опубликовал «$title»';
  }

  @override
  String get forYouEmpty => 'Сейчас для вас ничего нет';

  @override
  String get forYouEmptyHelp =>
      'Включите регулярные проверки в настройках бота, чтобы получать утреннюю сводку и предложения в течение дня.';

  @override
  String morningBriefFrom(String name) {
    return 'Утренняя сводка от $name';
  }

  @override
  String get suggestions => 'Предложения';

  @override
  String suggestedBy(String name) {
    return 'Предложил $name';
  }

  @override
  String get dismissSuggestion => 'Скрыть это предложение?';

  @override
  String dismissSuggestionHelp(String bot) {
    return 'Выберите, может ли $bot снова к нему вернуться.';
  }

  @override
  String get justThisOnce => 'Только в этот раз';

  @override
  String justThisOnceHelp(String bot) {
    return 'Скрыть пока. Если это останется важным позже, $bot может предложить снова.';
  }

  @override
  String get dontSuggestAgain => 'Больше не предлагать';

  @override
  String dontSuggestAgainHelp(String bot) {
    return 'Исчезнет навсегда. $bot запомнит, что вы этого не хотите.';
  }

  @override
  String wontSuggestAgain(String bot) {
    return 'Понятно. $bot больше не будет это предлагать.';
  }

  @override
  String get doIt => 'Сделать';

  @override
  String get checkins => 'Регулярные проверки';

  @override
  String get checkinsHelp =>
      'Утренняя сводка и просмотр каждые несколько часов на случай, если что-то ждёт вас. По умолчанию выключено.';

  @override
  String get briefTime => 'Утренняя сводка в';

  @override
  String get scanEvery => 'Проверять каждые';

  @override
  String hours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString часа',
      many: '$countString часов',
      few: '$countString часа',
      one: '$countString час',
    );
    return '$_temp0';
  }

  @override
  String get dailyCap => 'Дневной лимит';

  @override
  String get on => 'Вкл.';

  @override
  String get actionRules => 'Правила действий';

  @override
  String get actionRulesRow => 'Что можно делать без вопросов';

  @override
  String get actionRulesHelp =>
      'Правила задаются для каждого действия: разрешить, разрешить с лимитами, сначала спросить или передать вам для завершения. Побеждает самое точное правило; без правила решает уровень самостоятельности бота. Боты не могут менять свои правила.';

  @override
  String get addRule => 'Добавить правило';

  @override
  String get addRuleHelp => 'Выберите действие бота и как ему поступать.';

  @override
  String get noRules =>
      'Правил пока нет. Всё решает уровень самостоятельности бота.';

  @override
  String get otherTools => 'Конкретные инструменты';

  @override
  String get workspaceRule => 'Правило пространства';

  @override
  String get catSend => 'отправляет сообщения';

  @override
  String get catPay => 'проводит оплату';

  @override
  String get catDelete => 'удаляет данные';

  @override
  String get catPublish => 'публикует материалы';

  @override
  String get catShare => 'делится и приглашает';

  @override
  String get catSignIn => 'выполняет вход';

  @override
  String get whenTheBot => 'Когда бот';

  @override
  String get itShould => 'Он должен';

  @override
  String get ruleAllow => 'Выполнить сразу';

  @override
  String get ruleAllowLimits => 'Выполнить в пределах лимитов';

  @override
  String get ruleAsk => 'Сначала спросить меня';

  @override
  String get ruleHandOff => 'Передать мне для завершения';

  @override
  String get ruleDomains => 'Только для этих доменов (через запятую)';

  @override
  String get ruleMaxAmount => 'Не больше этой суммы';

  @override
  String get ruleForWorkspace => 'Для каждого бота в рабочем пространстве';

  @override
  String get watchers => 'Отслеживания';

  @override
  String get watchersRow => 'За чем он следит';

  @override
  String get noWatchers => 'Ни за чем не следит';

  @override
  String get watchersHelp =>
      'Напишите боту «сообщи мне, когда…», и он будет следить за страницей, ответом, результатом или временем. Проверки ничего не стоят, пока ничего не изменилось.';

  @override
  String get watcherActive => 'Следит';

  @override
  String get watcherPaused => 'На паузе';

  @override
  String get watcherDone => 'Готово';

  @override
  String get watcherExpired => 'Истекло';

  @override
  String firedTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'сработало $countString раза',
      many: 'сработало $countString раз',
      few: 'сработало $countString раза',
      one: 'сработало $countString раз',
      zero: 'ещё не срабатывало',
    );
    return '$_temp0';
  }

  @override
  String get connectAiApp => 'Подключить ИИ-приложение';

  @override
  String connectAiAppAsk(String app) {
    return '$app запрашивает доступ к Casama';
  }

  @override
  String get connectAiAppHelpShort =>
      'Оно сможет видеть ваших ботов, давать им задачи и читать результаты в выбранном рабочем пространстве от вашего имени. Одобрения и правила ботов продолжают действовать.';

  @override
  String get connectAiAppSendsTo => 'После разрешения вы вернётесь на';

  @override
  String get connectAiAppUnknown =>
      'Casama не знает этот адрес. Кто угодно может назвать приложение как угодно — разрешайте, только если сами запустили подключение и доверяете этому сайту.';

  @override
  String get connectAiAppDone => 'Готово. Можете вернуться в ИИ-приложение.';

  @override
  String get refuse => 'Отклонить';

  @override
  String get allow => 'Разрешить';

  @override
  String get connectAiApps => 'Подключить ИИ-приложения';

  @override
  String get connectAiAppsHelp =>
      'Приложения с поддержкой MCP подключаются по этому адресу и входят в аккаунт или используют API-ключ. Они действуют от имени того, кто их подключил.';

  @override
  String get connectedAiApps => 'Подключённые ИИ-приложения';

  @override
  String get connectedAiAppsHelp =>
      'Приложения, подключённые вами через вход. Отключите любое — и оно сразу потеряет доступ к этому рабочему пространству.';

  @override
  String get connectedAiAppsAdminHelp =>
      'Приложения, которые участники этого рабочего пространства подключили через вход. Отключите любое — и доступ закроется сразу.';

  @override
  String get noConnectedAiApps => 'ИИ-приложения пока не подключены.';

  @override
  String mcpConnectionUsed(String when) {
    return 'Использовалось: $when';
  }

  @override
  String mcpConnectionConnected(String when) {
    return 'Подключено: $when';
  }

  @override
  String mcpConnectionBy(String person, String when) {
    return '$person · $when';
  }

  @override
  String get disconnectAiAppBody =>
      'Оно сразу перестанет работать в этом рабочем пространстве. Чтобы пользоваться снова, подключите его заново из приложения.';

  @override
  String get mcpApprovals => 'Разрешить одобрения из ИИ-приложений';

  @override
  String get mcpApprovalsHelp =>
      'Подключённые приложения смогут одобрять действия ваших ботов.';

  @override
  String get newApiKey => 'Новый API-ключ';

  @override
  String get apiKeyName => 'Название';

  @override
  String get newGroupChat => 'Новый групповой чат';

  @override
  String groupFromMentionTitle(String names) {
    return 'Начать групповой чат с $names?';
  }

  @override
  String groupFromMentionBody(String bot, String names) {
    return 'Этот чат только с $bot, поэтому $names здесь ничего не прочтут. В групповом чате будете вы, $bot и $names, и это сообщение отправится туда.';
  }

  @override
  String get groupFromMentionStart => 'Начать групповой чат';

  @override
  String get groupFromMentionSendHere => 'Отправить сюда';

  @override
  String get groupChats => 'Групповые чаты';

  @override
  String groupWhoAnswers(String names) {
    return 'Ответит $names';
  }

  @override
  String get groupEveryoneAnswers => 'Ответят все';

  @override
  String get groupMentionHint => '@упомяните бота или @everyone';

  @override
  String routineRan(String name) {
    return 'Сценарий «$name» запущен';
  }

  @override
  String groupBotCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString бота',
      many: '$countString ботов',
      few: '$countString бота',
      one: '$countString бот',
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
      other: '$countString дела ждут вас',
      many: '$countString дел ждут вас',
      few: '$countString дела ждут вас',
      one: '$countString дело ждёт вас',
    );
    return '$_temp0';
  }

  @override
  String get newGroupChatHelp =>
      'Соберите от 2 до 10 ботов в одном чате. @Имя обращается к одному боту; @everyone просит ведущего составить план и распределить задачи.';

  @override
  String get groupCreate => 'Создать групповой чат';

  @override
  String get groupCrewEmpty => 'Выберите ботов ниже, чтобы собрать группу.';

  @override
  String get groupLeadShort => 'Ведущий';

  @override
  String get groupMakeLead => 'Сделать ведущим';

  @override
  String groupRemoveBot(String name) {
    return 'Убрать $name';
  }

  @override
  String groupPickMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выберите ещё $count бота',
      many: 'Выберите ещё $count ботов',
      few: 'Выберите ещё $count ботов',
      one: 'Выберите ещё $count бота',
    );
    return '$_temp0';
  }

  @override
  String get groupFull => 'Это 10 ботов — максимум для одной группы.';

  @override
  String get groupLeadHint =>
      'Ведущий планирует работу при @everyone. Нажмите на другого бота наверху, чтобы сделать его ведущим.';

  @override
  String groupLeadIs(String name) {
    return 'Ведущий — $name: он планирует работу при @everyone. Нажмите на другого бота наверху, чтобы сделать его ведущим.';
  }

  @override
  String groupPickOneMoreLead(String name) {
    return 'Выберите ещё 1 бота. Ведущий — $name; нажмите на другого бота наверху, чтобы сменить ведущего.';
  }

  @override
  String get groupNeedTwoBots =>
      'Для группового чата нужно минимум два бота. Сначала создайте ещё одного.';

  @override
  String get groupSearchBots => 'Поиск ботов';

  @override
  String get groupNoMatch => 'Ботов с таким именем нет.';

  @override
  String get groupTitle => 'Название (необязательно)';

  @override
  String get groupPickBots => 'Боты';

  @override
  String get groupLead => 'Ведущий в группе';

  @override
  String get mentionEveryone => 'everyone';

  @override
  String get pages => 'Страницы';

  @override
  String get pagesRow => 'Опубликованные им отчёты и дашборды';

  @override
  String get noPages => 'Страниц пока нет';

  @override
  String get pagesHelp =>
      'Попросите бота сделать отчёт, дашборд или трекер, и он сможет опубликовать их как страницу. Страницы открываются в браузере и остаются закрытыми, пока вы ими не поделитесь.';

  @override
  String get pagePrivate => 'Только я';

  @override
  String get pageWorkspace => 'Рабочее пространство';

  @override
  String get pagePublic => 'Все, у кого есть ссылка';

  @override
  String get pageRefreshes => 'Обновляется по расписанию';

  @override
  String get pageCardOpen => 'Страница · Нажмите, чтобы открыть';

  @override
  String get exportPdf => 'Экспорт в PDF';

  @override
  String get pageMakePublicTitle => 'Сделать страницу общедоступной?';

  @override
  String get pageMakePublicBody =>
      'Открыть её сможет любой, у кого есть ссылка, включая данные на ней. Доступ можно закрыть в любой момент — ссылка перестанет работать.';

  @override
  String get pageMakePublic => 'Открыть доступ';

  @override
  String get pagePublicLinkTitle => 'Публичная ссылка';

  @override
  String get pagePublicLinkBody =>
      'Скопировано. Страница не индексируется поисковиками.';

  @override
  String deletePageTitle(String title) {
    return 'Удалить «$title»?';
  }

  @override
  String get openPages => 'Открыть в «Страницах»';

  @override
  String get discard => 'Отменить изменения';

  @override
  String get discardChangesTitle => 'Отменить изменения?';

  @override
  String get discardChangesBody => 'Правки не сохранены.';

  @override
  String get keepEditing => 'Продолжить редактирование';

  @override
  String get teachTask => 'Научить задаче';

  @override
  String get teachWhichBot => 'Какого бота научить?';

  @override
  String get teachRecording => 'Идёт запись';

  @override
  String get teachRecordingPaused => 'Запись остановлена';

  @override
  String get teachRecordingHelp =>
      'Выполните задачу как обычно. Каждый шаг сохраняется вместе с тем, что на экране; поля паролей не записываются никогда.';

  @override
  String get teachStop => 'Остановить';

  @override
  String get teachMarkSecret => 'Отметить как секрет';

  @override
  String get teachMarkSecretHelp =>
      'То, что вы только что ввели, удаляется из записи и становится секретным полем, которое бот будет запрашивать у вас.';

  @override
  String get teachDraftTitle => 'Новый навык';

  @override
  String get teachDrafting => 'Составляем навык по вашей записи…';

  @override
  String teachSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString шага',
      many: '$countString шагов',
      few: '$countString шага',
      one: '$countString шаг',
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
      other: '$countString шага',
      many: '$countString шагов',
      few: '$countString шага',
      one: '$countString шаг',
    );
    return 'Что вы показали ($_temp0)';
  }

  @override
  String get teachReviewHelp =>
      'Проверьте шаги, входные данные и проверки успеха, а затем сохраните. Навык можно сразу опробовать.';

  @override
  String get teachDraftFailed =>
      'Боту не удалось составить черновик. Напишите шаги сами по записи ниже или удалите её.';

  @override
  String get teachAlreadySaved => 'Этот навык сохранён';

  @override
  String get teachSaveAndTry => 'Сохранить и попробовать';

  @override
  String teachSaved(String name) {
    return 'Сохранено: $name';
  }

  @override
  String get teachDiscardTitle => 'Удалить эту запись?';

  @override
  String get teachDiscardBody =>
      'Все записанные шаги, состояния и снимки экрана будут удалены.';

  @override
  String teachStepClick(int x, int y) {
    return 'Нажать на $x, $y';
  }

  @override
  String teachStepType(String text) {
    return 'Ввести «$text»';
  }

  @override
  String teachStepSecret(String name) {
    return 'Ввести секрет $name';
  }

  @override
  String teachStepKey(String key) {
    return 'Нажать $key';
  }

  @override
  String get teachStepScroll => 'Прокрутить';

  @override
  String get plugins => 'Плагины';

  @override
  String get pluginsRow => 'Навыки и инструменты из пакетов плагинов';

  @override
  String get noPlugins => 'Плагинов пока нет';

  @override
  String get pluginsHelp =>
      'Плагины — это пакеты Agent Plugins 1.0 на GitHub. Они добавляют навыки и инструменты MCP; их серверы работают на компьютере этого бота и никогда не запускаются на серверах Casama.';

  @override
  String get addPlugin => 'Добавить плагин';

  @override
  String get addPluginHelp =>
      'Вставьте ссылку GitHub на папку плагина. Перед установкой вы увидите всё, что он добавляет.';

  @override
  String get pluginAdds => 'Добавляет';

  @override
  String pluginStdio(String command) {
    return 'Работает на компьютере бота: $command';
  }

  @override
  String pluginRemote(String url) {
    return 'Подключается к $url';
  }

  @override
  String pluginTalksTo(String hosts) {
    return 'Обращается к: $hosts';
  }

  @override
  String get pluginSkill => 'Навык';

  @override
  String get pluginHosts => 'Сеть';

  @override
  String get pluginServerError => 'Не удалось запустить';

  @override
  String get pluginRunsOnComputer => 'Работает на компьютере бота';

  @override
  String get pluginWhereToolsRun => 'Где работают его инструменты';

  @override
  String get pluginWhereToolsRunHelp =>
      'На вашем компьютере инструменты могут использовать всё, что там есть, и доступны только вам в ваших чатах. Серверы в интернете не затрагиваются.';

  @override
  String get pluginPlaceBot => 'Компьютер бота';

  @override
  String pluginPlaceMine(String name) {
    return 'Мой компьютер: $name';
  }

  @override
  String pluginRunsOnDevice(String name) {
    return 'Работает на $name';
  }

  @override
  String get pluginRunsOnDeviceHelp =>
      'Его инструменты работают только в чатах с владельцем этого компьютера';

  @override
  String get pluginRunsOnDeviceOffline =>
      'Не в сети: инструменты снова заработают, когда там будет открыто приложение Casama';

  @override
  String get pluginUpToDate => 'Уже актуальная версия';

  @override
  String get checkForUpdate => 'Проверить обновления';

  @override
  String get uninstall => 'Удалить';

  @override
  String uninstallPluginTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get uninstallPluginBody =>
      'Его навыки, инструменты, файлы и сохранённые секреты будут удалены у этого бота.';

  @override
  String updatePluginTitle(String name) {
    return 'Обновить $name';
  }

  @override
  String pluginDiffSkillsAdded(String names) {
    return 'Новые навыки: $names';
  }

  @override
  String pluginDiffSkillsChanged(String names) {
    return 'Изменённые навыки: $names';
  }

  @override
  String pluginDiffSkillsRemoved(String names) {
    return 'Удалённые навыки: $names';
  }

  @override
  String pluginDiffServersAdded(String names) {
    return 'Новые серверы инструментов: $names';
  }

  @override
  String pluginDiffServersChanged(String names) {
    return 'Изменённые серверы инструментов: $names';
  }

  @override
  String pluginDiffServersRemoved(String names) {
    return 'Удалённые серверы инструментов: $names';
  }

  @override
  String pluginDiffHosts(String hosts) {
    return 'Обращается к новым хостам: $hosts';
  }

  @override
  String get pluginDiffNone => 'Без изменений в составе.';

  @override
  String get next => 'Далее';

  @override
  String get botNameLabel => 'Имя';

  @override
  String get importAgent => 'Импортировать агента';

  @override
  String get importAgentHelp =>
      'Перенесите бота из OpenClaw или Hermes Agent либо вставьте настройки из Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark или Instinct: роль, навыки, расписания и память. Перед созданием вы всё проверите. Ключи и файлы настроек не читаются.';

  @override
  String get importAgentPickFolder => 'Выбрать его папку';

  @override
  String get importAgentPickZip => 'Загрузить ZIP-архив его папки';

  @override
  String get importPasteChoice => 'Вставить настройки бота';

  @override
  String get importPasteChoiceHelp =>
      'Из Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark, Instinct или другого приложения';

  @override
  String get importPasteTitle => 'Вставить настройки бота';

  @override
  String get importPasteHelp =>
      'Отправьте боту запрос ниже и вставьте его полный ответ. Перед созданием нового бота вы сможете всё проверить.';

  @override
  String get importPasteSource => 'Где сейчас ваш бот?';

  @override
  String get importPasteOther => 'В другом месте';

  @override
  String get importPasteStep1 => '1. Отправьте боту этот запрос';

  @override
  String get importPasteReply => '2. Вставьте его ответ';

  @override
  String get importPasteSafety =>
      'Строки, похожие на ключи, пароли или номера карт, удаляются. После импорта снова войдите в его приложения.';

  @override
  String get importPasteSubtitle => 'Вставленные настройки';

  @override
  String get agentImportReviewHelp =>
      'Снимите галочки со всего лишнего. Пока вы не нажмёте «Импортировать», ничего не создастся.';

  @override
  String get agentImportNoPersona => 'Файл роли не найден.';

  @override
  String agentImportSkills(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString навыка',
      many: '$countString навыков',
      few: '$countString навыка',
      one: '$countString навык',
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
      other: '$countString сценария',
      many: '$countString сценариев',
      few: '$countString сценария',
      one: '$countString сценарий',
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
      other: '$countString записи памяти',
      many: '$countString записей памяти',
      few: '$countString записи памяти',
      one: '$countString запись памяти',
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
      other: '$countString другого файла',
      many: '$countString других файлов',
      few: '$countString других файла',
      one: '$countString другой файл',
    );
    return 'Скопировать $_temp0 в ~/imported/ на его компьютере';
  }

  @override
  String agentImportSkipped(String files) {
    return 'Не импортировано: $files';
  }

  @override
  String agentImportedWithFiles(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Импортирован $name, на его компьютер скопировано файлов: $countString';
  }

  @override
  String agentImportedFilesLater(String name) {
    return 'Импортирован $name. Остальные файлы пока не удалось скопировать; подключите ему компьютер и повторите импорт, чтобы их перенести.';
  }

  @override
  String get importMemoryTitle => 'Импорт памяти из ChatGPT или Claude';

  @override
  String get importMemoryHelp =>
      'Скопируйте этот запрос в ChatGPT или Claude, затем вставьте ответ ниже.';

  @override
  String get importMemoryPick => 'Оставьте верное; с лишнего снимите галочки.';

  @override
  String get importMemoryPaste => 'Его ответ';

  @override
  String get importMemoryNone => 'В этом ответе не найдено записей памяти.';

  @override
  String memoriesImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $countString записи памяти',
      many: 'Добавлено $countString записей памяти',
      few: 'Добавлены $countString записи памяти',
      one: 'Добавлена $countString запись памяти',
    );
    return '$_temp0';
  }

  @override
  String get routinesAsFiles => 'Сценарии и навыки в виде файлов';

  @override
  String get routinesAsFilesHelp =>
      'Каждый сценарий и навык в виде файла Markdown: экспортируйте, редактируйте где угодно, импортируйте обратно или храните в репозитории GitHub.';

  @override
  String get exportFiles => 'Экспортировать файлы';

  @override
  String get importFiles => 'Импортировать файлы';

  @override
  String get importFilesApply => 'Применить';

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

    return 'новых: $createdString, изменено: $updatedString, без изменений: $unchangedString';
  }

  @override
  String filesImported(int created, int updated) {
    final intl.NumberFormat createdNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String createdString = createdNumberFormat.format(created);
    final intl.NumberFormat updatedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    return 'Импортировано: новых — $createdString, изменено — $updatedString';
  }

  @override
  String get gitSync => 'Синхронизация с Git';

  @override
  String get gitSyncOff => 'Выкл.';

  @override
  String get gitSyncHelp =>
      'Изменения в Casama фиксируются в репозитории, а пуши в него обновляют Casama после проверки. При конфликте изменений Casama сохраняет свою версию и открывает pull request. Требуется секрет GITHUB_TOKEN с доступом к api.github.com.';

  @override
  String get gitSyncNeedsToken => 'Требуется секрет GITHUB_TOKEN';

  @override
  String gitSyncedWhen(String when) {
    return 'Синхронизировано: $when';
  }

  @override
  String get gitSyncPr => 'Pull request ждёт вас';

  @override
  String get syncNow => 'Синхронизировать сейчас';

  @override
  String get syncQueued => 'Синхронизация начнётся в течение минуты';

  @override
  String get gitBranch => 'Ветка';

  @override
  String get gitFolder => 'Папка в репозитории (необязательно)';

  @override
  String get gitSyncOn => 'Синхронизация включена';

  @override
  String get gitSyncRemove => 'Остановить синхронизацию';

  @override
  String get gitWebhookTitle => 'Добавьте этот вебхук в репозиторий';

  @override
  String get gitWebhookHelp =>
      'В настройках репозитория добавьте вебхук для событий push с этим адресом и секретом (тип содержимого application/json). Секрет показывается только сейчас.';

  @override
  String get gitWebhookUrl => 'Payload URL';

  @override
  String get gitWebhookSecret => 'Секрет';

  @override
  String get knowledge => 'Знания';

  @override
  String get knowledgeRow =>
      'Документы, по которым бот ищет и на которые ссылается';

  @override
  String get noKnowledge => 'Знаний пока нет';

  @override
  String get knowledgeHelp =>
      'Добавьте файлы, сайт или репозиторий GitHub. Бот ищет по ним, когда это нужно, и указывает, из какого документа взят ответ.';

  @override
  String get addKnowledge => 'Добавить знания';

  @override
  String get addKnowledgeHelp =>
      'Файлы PDF, Word, Markdown, HTML, CSV или текстовые файлы; сайт (один домен, с учётом robots.txt); или документы репозитория. Сайты и репозитории обновляются ежедневно.';

  @override
  String get knowledgeFiles => 'Файлы';

  @override
  String get knowledgeWebsite => 'Веб-сайт';

  @override
  String get knowledgePickFiles => 'Выбрать файлы';

  @override
  String get knowledgeWebsiteUrl => 'Адрес сайта';

  @override
  String get knowledgeRepoUrl => 'Ссылка на GitHub';

  @override
  String get knowledgeShareAll => 'Открыть для всех ботов в пространстве';

  @override
  String get knowledgeShared => 'Всё рабочее пространство';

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
      other: '$docsString документа',
      many: '$docsString документов',
      few: '$docsString документа',
      one: '$docsString документ',
    );
    return '$_temp0, фрагментов: $chunksString';
  }

  @override
  String get knowledgeError => 'Не удалось прочитать';

  @override
  String get knowledgeSyncing => 'Чтение…';

  @override
  String get knowledgePending => 'Ожидает чтения';

  @override
  String get add => 'Добавить';

  @override
  String skillIdeaFrom(String bot, String name) {
    return '$bot предлагает навык: $name';
  }

  @override
  String skillEditFrom(String bot, String name) {
    return '$bot предлагает улучшить $name';
  }

  @override
  String skillUsesTools(String tools) {
    return 'Использует: $tools';
  }

  @override
  String get saveSkill => 'Сохранить навык';

  @override
  String get applyEdit => 'Применить изменение';

  @override
  String skillSaved(String name) {
    return 'Сохранено: $name';
  }

  @override
  String skillUpdated(String name) {
    return 'Обновлено: $name';
  }

  @override
  String get skillStats => 'Статистика';

  @override
  String get skillNotUsedYet => 'Ещё не использовался';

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

    return 'Использовано раз: $usesString · успешно: $rateString % · ошибок: $failuresString · исправлений: $correctionsString';
  }

  @override
  String skillLastFailure(String date) {
    return 'Последняя ошибка: $date';
  }

  @override
  String get skillHistory => 'Предыдущие версии';

  @override
  String get replays => 'Записи шагов';

  @override
  String get replaysRow => 'Записанные шаги, которые выполняются без раздумий';

  @override
  String get noReplays => 'Записей шагов пока нет';

  @override
  String get replaysHelp =>
      'Запись шагов — это сохранённая последовательность действий в браузере или на рабочем столе, которую бот повторяет как есть: быстрее и дешевле. Если шаг перестанет срабатывать, бот возьмёт задачу на себя и сможет обновить запись. Сохраните её после записи в режиме «Научить задаче» или попросите бота сохранить то, что он только что сделал.';

  @override
  String replaySteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString шага',
      many: '$countString шагов',
      few: '$countString шага',
      one: '$countString шаг',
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
      other: 'запущена $runsString раза',
      many: 'запущена $runsString раз',
      few: 'запущена $runsString раза',
      one: 'запущена $runsString раз',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failures,
      locale: localeName,
      other: '$failuresString раза потребовалась помощь',
      many: '$failuresString раз потребовалась помощь',
      few: '$failuresString раза потребовалась помощь',
      one: '$failuresString раз потребовалась помощь',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String runReplay(String name) {
    return 'Запустить «$name»';
  }

  @override
  String get runReplayHelp => 'Проверьте подставленные значения и запустите.';

  @override
  String get run => 'Запустить';

  @override
  String get saveAsReplay => 'Также сохранить как запись шагов';

  @override
  String replaySaved(String name) {
    return 'Запись шагов «$name» сохранена';
  }

  @override
  String get passwordManagers => 'Менеджеры паролей';

  @override
  String get passwordManagersRow =>
      'Логины из 1Password или Bitwarden для ботов';

  @override
  String get noPasswordManagers => 'Менеджеры паролей не подключены';

  @override
  String get passwordManagersHelp =>
      'Боты могут входить на сайты с логинами из выбранных вами хранилищ. Они никогда не видят пароль — он подставляется в браузер только на сайтах этого логина.';

  @override
  String get connectPasswordManager => 'Подключить менеджер паролей';

  @override
  String get pmWorkspace => 'Всё рабочее пространство';

  @override
  String get pmJustMe => 'Только я';

  @override
  String get pmNoVaults => 'Хранилища пока не выбраны';

  @override
  String pmVaults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString хранилища',
      many: '$countString хранилищ',
      few: '$countString хранилища',
      one: '$countString хранилище',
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
      other: '$countString логина',
      many: '$countString логинов',
      few: '$countString логина',
      one: '$countString логин',
    );
    return '$_temp0';
  }

  @override
  String get pmOnePasswordHelp =>
      'Использует сервер 1Password Connect с токеном сервисного аккаунта.';

  @override
  String get pmBitwardenHelp =>
      'Использует Vault Management API от Bitwarden (bw serve) для коллекций вашей организации.';

  @override
  String get pmConnectUrl => 'Адрес сервера Connect';

  @override
  String get pmConnectToken => 'Токен Connect';

  @override
  String get pmBwUrl => 'Адрес bw serve';

  @override
  String get pmBwToken => 'Токен доступа (необязательно)';

  @override
  String get pmForWorkspace => 'Для всего рабочего пространства';

  @override
  String get pmChooseVaults => 'Хранилища, доступные ботам';

  @override
  String get pmChooseVaultsHelp =>
      'Ботам доступны только логины из отмеченных вами хранилищ или коллекций.';

  @override
  String get welcomeGettingReady => 'Подготавливаем ваше пространство…';

  @override
  String get setUpManually => 'Настроить вручную';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get inviteLinkCopied =>
      'Ссылка-приглашение скопирована. Отправьте её коллегам.';

  @override
  String get inviteFriends => 'Пригласить друзей';

  @override
  String inviteFriendsRow(String amount) {
    return 'Получайте $amount бесплатного использования за каждого зарегистрировавшегося друга';
  }

  @override
  String get inviteFriendsRowPlain => 'Поделитесь Casama с друзьями';

  @override
  String inviteFriendsHeadline(String amount) {
    return 'Подарите Casama и получите $amount';
  }

  @override
  String get inviteFriendsHeadlinePlain => 'Поделиться Casama с друзьями';

  @override
  String inviteFriendsHelp(String amount) {
    return 'Отправьте ссылку другу. Когда он зарегистрируется и завершит первый чат, вы получите $amount бесплатного использования.';
  }

  @override
  String get inviteFriendsHelpPlain =>
      'Отправьте ссылку другу — он сможет зарегистрироваться сразу.';

  @override
  String get inviteFriendsYourCode =>
      'Ваш код приглашения. Нажмите, чтобы скопировать.';

  @override
  String get inviteFriendsShare => 'Поделиться ссылкой';

  @override
  String get inviteFriendsCopyLink => 'Копировать ссылку';

  @override
  String get inviteFriendsCopied => 'Скопировано. Отправьте другу.';

  @override
  String inviteFriendsShareText(String link, String code) {
    return 'Присоединяйтесь ко мне в Casama, где ИИ-коллеги выполняют задачи за вас: $link (код приглашения $code)';
  }

  @override
  String get inviteFriendsProgress => 'Ваши приглашения';

  @override
  String get inviteFriendsJoined => 'Друзья, которые зарегистрировались';

  @override
  String inviteFriendsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ещё не завершили первый чат',
      many: '$countString ещё не завершили первый чат',
      few: '$countString ещё не завершили первый чат',
      one: '$countString ещё не завершил первый чат',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsEarned => 'Заработано бесплатного использования';

  @override
  String inviteFriendsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $countString друга могут принести вам бонус',
      many: 'Ещё $countString друзей могут принести вам бонус',
      few: 'Ещё $countString друга могут принести вам бонус',
      one: 'Ещё $countString друг может принести вам бонус',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsCapReached =>
      'Вы получили максимум бонусов за приглашения. Спасибо!';

  @override
  String get inviteFriendsHow => 'Как это работает';

  @override
  String get inviteFriendsStep1 => 'Поделитесь ссылкой или кодом с другом';

  @override
  String get inviteFriendsStep2 =>
      'Он регистрируется и вводит ваш код в течение недели';

  @override
  String inviteFriendsStep3(String amount) {
    return 'Когда он завершит первый чат, вы получите $amount бесплатного использования';
  }

  @override
  String get inviteFriendsStep3Plain =>
      'Он сразу начнёт работу со своими ИИ-коллегами';

  @override
  String get inviteFriendsUnavailable =>
      'Приглашения недоступны на этом сервере.';

  @override
  String get referralHaveCode => 'Есть код от друга?';

  @override
  String get referralCodeHint => 'Код приглашения';

  @override
  String get referralUse => 'Применить';

  @override
  String get referralRedeemed =>
      'Код приглашения добавлен. Добро пожаловать в Casama!';

  @override
  String referralRedeemedFrom(String name) {
    return 'Вы зарегистрировались по приглашению $name. Добро пожаловать в Casama!';
  }

  @override
  String referralJoinedThrough(String name) {
    return 'Вы зарегистрировались по приглашению $name.';
  }

  @override
  String get referralJoinedThroughFriend =>
      'Вы зарегистрировались по приглашению друга.';

  @override
  String referralInvitedBy(String name) {
    return 'Вас приглашает $name';
  }

  @override
  String get referralInvitedByFriend => 'Вас пригласил друг';

  @override
  String get referralWelcomeTitle => 'Добро пожаловать в Casama';

  @override
  String get referralWelcomeHelp =>
      'ИИ-коллеги, которые работают на вас на собственных компьютерах. Примите приглашение, чтобы ваш друг получил бонус.';

  @override
  String get referralAccept => 'Принять приглашение';

  @override
  String get referralGetStarted => 'Начать';

  @override
  String get referralInvalid => 'Это приглашение не работает';

  @override
  String get referralInvalidHelp =>
      'Возможно, в коде опечатка. Вы всё равно можете зарегистрироваться и пользоваться Casama.';

  @override
  String inviteFriendsHeadlineBoth(String amount) {
    return 'Подарите $amount, получите $amount';
  }

  @override
  String inviteFriendsHelpBoth(String amount) {
    return 'Отправьте ссылку другу. Когда он зарегистрируется с вашим кодом и завершит первый чат, вы оба получите по $amount бесплатного использования.';
  }

  @override
  String inviteFriendsHelpTwo(String reward, String welcome) {
    return 'Отправьте ссылку другу. Когда он зарегистрируется с вашим кодом и завершит первый чат, вы получите $reward бесплатного использования, а он — $welcome.';
  }

  @override
  String inviteFriendsStep3Both(String amount) {
    return 'Когда он завершит первый чат, вы оба получите по $amount бесплатного использования';
  }

  @override
  String inviteFriendsStep3Two(String reward, String welcome) {
    return 'Когда он завершит первый чат, вы получите $reward, а он — $welcome';
  }

  @override
  String inviteFriendsShareTextBonus(String link, String code, String amount) {
    return 'Присоединяйтесь к Casama, где ИИ-коллеги выполняют задачи за вас. Зарегистрируйтесь по моему коду приглашения $code и получите $amount бесплатного использования: $link';
  }

  @override
  String referralHaveCodeHelp(String amount) {
    return 'Введите его в течение недели после регистрации и получите $amount бесплатного использования после первого чата.';
  }

  @override
  String referralWelcomeEarned(String amount) {
    return 'Ваш приветственный бонус $amount уже в вашем рабочем пространстве.';
  }

  @override
  String referralWelcomePending(String amount) {
    return 'Ваш приветственный бонус $amount начислится после первого чата.';
  }

  @override
  String referralWelcomeHelpBonus(String amount) {
    return 'ИИ-коллеги, которые работают на вас на собственных компьютерах. Примите приглашение и получите $amount бесплатного использования после первого чата.';
  }

  @override
  String referralRedeemedBonus(String amount) {
    return 'Вы с нами! Ваш приветственный бонус $amount начислится после первого чата.';
  }

  @override
  String get connectManaged => 'Войти через Composio';

  @override
  String connectManagedHelp(String app) {
    return 'Casama подключает $app через Composio, который берёт на себя вход. Отключить можно в любой момент.';
  }

  @override
  String get sharing => 'Доступ';

  @override
  String get sharingRow => 'Кто может писать, редактировать и управлять';

  @override
  String get sharingHelp =>
      'Все участники рабочего пространства могут писать боту, если вы не сделаете его личным. Добавленные люди смогут общаться с ним, менять настройки или управлять доступом. Когда бот работает для кого-то, он использует только личный компьютер и подключения этого человека.';

  @override
  String get sharingPrivate => 'Личный';

  @override
  String get sharingPrivateOn => 'Видят только вы и люди ниже';

  @override
  String get sharingPrivateOff =>
      'Общаться с ним могут все в рабочем пространстве';

  @override
  String get sharingPeople => 'Люди';

  @override
  String get sharingOnlyCreator => 'Только создатель';

  @override
  String get sharingEveryoneChats =>
      'Общаться могут все; добавьте тех, кто может редактировать';

  @override
  String sharingEveryoneRole(String role) {
    return 'Все с ролью «$role»';
  }

  @override
  String get accessChat => 'Может общаться';

  @override
  String get accessEdit => 'Может редактировать';

  @override
  String get accessAdmin => 'Может управлять';

  @override
  String get sharingSaved => 'Настройки доступа сохранены';

  @override
  String get triggerCalendar => 'Встречи';

  @override
  String routineCalendar(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Около подходящих встреч ($minutesString мин)',
      many: 'Около подходящих встреч ($minutesString мин)',
      few: 'Около подходящих встреч ($minutesString мин)',
      one: 'Около подходящих встреч ($minutesString мин)',
      zero: 'В начале подходящих встреч',
    );
    return '$_temp0';
  }

  @override
  String get calendarTriggerNeedsCalendar =>
      'Сначала подключите Google Календарь или Outlook.';

  @override
  String get calendarTriggerCalendar => 'Календарь';

  @override
  String calendarOffset(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString мин',
      many: '$minutesString мин',
      few: '$minutesString мин',
      one: '$minutesString мин',
      zero: 'В начале',
    );
    return '$_temp0';
  }

  @override
  String get calendarOutsideGuests =>
      'Только встречи с людьми вне моей компании';

  @override
  String get calendarVideoLink => 'Только встречи со ссылкой на видеозвонок';

  @override
  String get calendarTitleMatch =>
      'Только названия, содержащие (необязательно)';

  @override
  String get fullAccess => 'Полный доступ';

  @override
  String get fullAccessHelp =>
      'Боты действуют без вопросов — и на своих компьютерах, и на вашем Mac. Оплата, смена паролей и ваши правила «Сначала спросить» по-прежнему требуют вашего одобрения.';

  @override
  String get fullAccessConfirmTitle => 'Включить полный доступ?';

  @override
  String get fullAccessConfirmBody =>
      'Каждый бот в этом рабочем пространстве сможет отправлять сообщения, удалять файлы, выполнять команды на вашем Mac и добавлять подключения без вашего одобрения. Оплата и смена паролей по-прежнему требуют вашего одобрения.';

  @override
  String get fullAccessTurnOn => 'Включить';

  @override
  String get botToBot => 'Боты могут общаться друг с другом';

  @override
  String get botToBotHelp =>
      'Боты могут @упоминать, писать друг другу и передавать задачи.';

  @override
  String get capMessages => 'Сообщения (iMessage)';

  @override
  String get chatApps => 'Мессенджеры';

  @override
  String get chatAppsRow =>
      'Telegram, эл. почта, SMS, Slack, WhatsApp и другие';

  @override
  String get whatsappAgentTitle => 'WhatsApp (личный агент)';

  @override
  String whatsappAgentSubtitle(String bot) {
    return 'Общайтесь с $bot в своём WhatsApp через API-ключ агента';
  }

  @override
  String get whatsappAgentConnect => 'Подключить WhatsApp';

  @override
  String get whatsappAgentConnectTitle => 'Подключить WhatsApp';

  @override
  String get whatsappAgentConnectHelp =>
      'Создайте личного агента в WhatsApp и вставьте его API-ключ. Писать ему сможете только вы.';

  @override
  String get whatsappAgentStep1 =>
      '1. Откройте WhatsApp → Настройки → Агенты → Добавить агента, задайте имя и нажмите «Добавить».';

  @override
  String get whatsappAgentStep2 =>
      '2. Откройте чат с агентом, нажмите «Информация о чате» → «API-ключ» и скопируйте ключ.';

  @override
  String get whatsappAgentStep3 =>
      '3. Вставьте API-ключ ниже и нажмите «Подключить».';

  @override
  String get whatsappAgentPrivacyNote =>
      'Доступно в странах, где поддерживается. Чатами со сторонними агентами управляет Meta, и они не защищены сквозным шифрованием.';

  @override
  String get whatsappAgentLearnMore => 'Справка WhatsApp';

  @override
  String get whatsappAgentModeAgent => 'Личный агент (API-ключ)';

  @override
  String get whatsappAgentModeCloud => 'Business Cloud API (webhook)';

  @override
  String get whatsappAgentConnectedTitle => 'Почти готово';

  @override
  String whatsappAgentConnectedBody(String bot) {
    return 'Отправьте сообщение новому агенту в WhatsApp, чтобы начать общение с $bot.';
  }

  @override
  String get whatsappAgentStatusConnected => 'Подключён';

  @override
  String get whatsappAgentStatusWaiting =>
      'Ждём ваше первое сообщение в WhatsApp';

  @override
  String get whatsappAgentStatusInvalidKey => 'API-ключ перестал работать';

  @override
  String get whatsappAgentStatusConflict =>
      'Другое приложение использует этот API-ключ';

  @override
  String get whatsappAgentStatusPaused => 'На паузе';

  @override
  String get whatsappAgentUpdateKey => 'Обновить API-ключ';

  @override
  String get whatsappAgentUpdateKeyHelp =>
      'Если вы создали новый ключ или переустановили WhatsApp, вставьте новый API-ключ из раздела «Информация о чате» → «API-ключ».';

  @override
  String get whatsappAgentKeyUpdated => 'API-ключ WhatsApp обновлён';

  @override
  String get botEmail => 'Адрес эл. почты';

  @override
  String get botEmailRow => 'Выдать боту собственный адрес';

  @override
  String botEmailClaimTitle(String name) {
    return 'Выдать $name адрес эл. почты';
  }

  @override
  String get botEmailClaimHelp =>
      'Люди смогут писать ему, и он ответит по почте. Пересылайте туда всё что угодно: счета, брони, рассылки.';

  @override
  String get botEmailNameHint => 'ada';

  @override
  String get botEmailNameFixed => 'Имя нельзя будет изменить позже.';

  @override
  String get botEmailNameLabel => 'Имя';

  @override
  String botEmailWillBe(String address) {
    return 'Адрес вашего бота: $address.';
  }

  @override
  String get botEmailClaim => 'Создать адрес';

  @override
  String get botEmailTaken => 'Это имя уже занято. Попробуйте одно из этих:';

  @override
  String get botEmailClaimed => 'У вашего бота появился адрес';

  @override
  String get botEmailClaimedHelp =>
      'Приветственное письмо уже в пути. Ответьте на него или перешлите что угодно.';

  @override
  String get botEmailCopy => 'Копировать';

  @override
  String get botEmailCopied => 'Скопировано';

  @override
  String get botEmailContacts => 'Добавить в контакты';

  @override
  String botEmailWrite(String name) {
    return 'Написать $name';
  }

  @override
  String get botEmailPaused =>
      'На паузе. Почта по-прежнему принимается и хранится, но бот не отвечает.';

  @override
  String get botEmailPause => 'Пауза';

  @override
  String get botEmailResume => 'Возобновить';

  @override
  String get botEmailSenders => 'Разрешённые отправители';

  @override
  String get botEmailSendersHelp =>
      'Отвечает только этим людям. Письма от незнакомых сохраняются, но ничего не запускают.';

  @override
  String get botEmailEditSenders => 'Изменить в «Мессенджерах»';

  @override
  String get botEmailMove => 'Передать другому боту';

  @override
  String get botEmailMoveHelp => 'Адрес и его письма перейдут другому боту.';

  @override
  String get botEmailRelease => 'Освободить адрес';

  @override
  String get botEmailReleaseHelp =>
      'Приём писем прекратится навсегда. Это имя больше никому не выдадут.';

  @override
  String botEmailReleaseConfirm(String address) {
    return 'Освободить $address? Приём писем прекратится сразу, и это имя больше никому не выдадут.';
  }

  @override
  String get botEmailReleaseNow => 'Освободить';

  @override
  String get botEmailMoved => 'Перенесено';

  @override
  String botEmailNewBotRow(String name) {
    return 'Выдать $name адрес эл. почты';
  }

  @override
  String get botEmailInbox => 'Входящие';

  @override
  String get botEmailInboxRow =>
      'Сохранённые письма, незнакомые отправители и файлы';

  @override
  String get botEmailEmpty => 'Писем пока нет';

  @override
  String get botEmailStrangers => 'Незнакомые';

  @override
  String get botEmailAll => 'Все письма';

  @override
  String get botEmailUnconfirmed => 'Не удалось подтвердить отправителя';

  @override
  String get botEmailAllow => 'Разрешить';

  @override
  String get botEmailBlock => 'Заблокировать';

  @override
  String get botEmailBlocked =>
      'Заблокирован. Новые письма отсюда отклоняются.';

  @override
  String get botEmailUnblock => 'Разблокировать';

  @override
  String get botEmailOpenChat => 'Открыть чат';

  @override
  String get botEmailFiles => 'Файлы';

  @override
  String get botEmailNewSenders => 'Сообщать о новых отправителях';

  @override
  String get botEmailNewSendersHelp =>
      'Не чаще раза в день. Выключено, пока вы не включите.';

  @override
  String get botEmailTryTitle => 'Что можно попробовать';

  @override
  String get botEmailTryForward => 'Переслать счёт или бронь';

  @override
  String get botEmailTryForwardHelp =>
      'Перешлите любое письмо на адрес выше. Он прочитает его и ответит здесь.';

  @override
  String get botEmailTryReceipts => 'Сохранять мои чеки';

  @override
  String botEmailTryReceiptsHelp(String address) {
    return 'Создаёт сценарий, который сохраняет письма, отправленные на $address.';
  }

  @override
  String get botEmailTryDigest => 'Один дайджест в неделю';

  @override
  String botEmailTryDigestHelp(String address) {
    return 'Создаёт сценарий, который собирает рассылки с $address в еженедельную сводку.';
  }

  @override
  String get botEmailTryCopied => 'Адрес скопирован';

  @override
  String get botEmailTryMade => 'Сценарий создан';

  @override
  String get botEmailReceiptsName => 'Сохранять мои чеки';

  @override
  String get botEmailReceiptsInstructions =>
      'Сохрани чек из этого письма: за что, сколько и когда. Ничего не пиши, если всё выглядит нормально.';

  @override
  String get botEmailDigestName => 'Еженедельный дайджест рассылок';

  @override
  String get botEmailDigestInstructions =>
      'Собери рассылки за эту неделю и пришли одну короткую сводку: только важные заголовки, ничего лишнего.';

  @override
  String get botEmailTriggerTag => 'Тег адреса';

  @override
  String get botEmailTriggerTagHelp =>
      'Только письма с этим тегом, например shop для ada+shop@. Только для адресов эл. почты.';

  @override
  String get botEmailTriggerUnconfirmed =>
      'Принимать письма и от неподтверждённых отправителей';

  @override
  String get botEmailTriggerAutomatic =>
      'Принимать также автоматические письма';

  @override
  String botEmailStorage(String used, String limit) {
    return '$used из $limit';
  }

  @override
  String botEmailStorageUsed(String used) {
    return 'Занято $used';
  }

  @override
  String get botEmailStorageFull =>
      'Почтовый ящик переполнен, новые письма отклоняются. Удалите старые письма, чтобы освободить место.';

  @override
  String get botEmailSelect => 'Выбрать';

  @override
  String get botEmailSelectDone => 'Готово';

  @override
  String get botEmailDelete => 'Удалить';

  @override
  String botEmailDeleteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Удалить $n письма',
      many: 'Удалить $n писем',
      few: 'Удалить $n письма',
      one: 'Удалить $n письмо',
    );
    return '$_temp0';
  }

  @override
  String botEmailDeleteTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Удалить $n письма?',
      many: 'Удалить $n писем?',
      few: 'Удалить $n письма?',
      one: 'Удалить $n письмо?',
    );
    return '$_temp0';
  }

  @override
  String get botEmailDeleteBody =>
      'Их текст и файлы удалятся навсегда. Копии, уже попавшие в чат, останутся там.';

  @override
  String get botEmailDeleteOlder => 'Удалить старые письма';

  @override
  String get botEmailOlder30Days => 'Старше 30 дней';

  @override
  String get botEmailOlder6Months => 'Старше 6 месяцев';

  @override
  String get botEmailOlderYear => 'Старше года';

  @override
  String botEmailDeleteOlderConfirm(String age) {
    String _temp0 = intl.Intl.selectLogic(age, {
      'days30': 'Удалить все письма старше 30 дней?',
      'months6': 'Удалить все письма старше 6 месяцев?',
      'other': 'Удалить все письма старше года?',
    });
    return '$_temp0';
  }

  @override
  String botEmailDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Удалено $n письма',
      many: 'Удалено $n писем',
      few: 'Удалено $n письма',
      one: 'Удалено $n письмо',
      zero: 'Нечего удалять',
    );
    return '$_temp0';
  }

  @override
  String botEmailPerkAddresses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n почтового адреса бота',
      many: '$n почтовых адресов бота',
      few: '$n почтовых адреса бота',
      one: '$n почтовый адрес бота',
    );
    return '$_temp0';
  }

  @override
  String get botEmailPerkWritesNew => 'Боты пишут новым людям по эл. почте';

  @override
  String get botEmailPerkRepliesOnly => 'Боты отвечают вам по эл. почте';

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
  String get chatAppsAdd => 'Подключить мессенджер';

  @override
  String get chatAppsEmpty => 'Мессенджеров пока нет';

  @override
  String get chatAppsHelp =>
      'Позвольте людям писать этому боту из Telegram, по эл. почте, SMS, Slack, WhatsApp, Messenger, Feishu или iMessage. Он отвечает только тем, кто в списке разрешённых; остальные фиксируются здесь.';

  @override
  String get chatAppsAddHelp =>
      'Вставьте учётные данные из настроек разработчика в приложении. Они хранятся в зашифрованном виде и больше не показываются.';

  @override
  String get chatAppsKind => 'Приложение';

  @override
  String get chatAppsSenders => 'Разрешённые отправители';

  @override
  String get chatAppsSendersHelp =>
      'По одному в строке: адреса эл. почты (или *@company.com), номера телефонов или ID пользователей. Не знаете ID? Оставьте пустым, напишите боту и скопируйте ID из «Активности».';

  @override
  String get chatAppsMac => 'Mac';

  @override
  String get chatAppsNoMac =>
      'Сначала включите «Использовать этот компьютер для ботов» с разрешённым доступом к «Сообщениям» в десктопном приложении на вашем Mac.';

  @override
  String chatAppsConnected(String name) {
    return '$name подключён';
  }

  @override
  String get chatAppsTelegramDone =>
      'Telegram уже отправляет сообщения сюда. Напишите боту, чтобы проверить.';

  @override
  String get chatAppsPasteUrl =>
      'Вставьте этот адрес в настройки вебхуков приложения.';

  @override
  String get chatAppsWebhookUrl => 'Адрес вебхука';

  @override
  String get chatAppsVerifyToken => 'Токен проверки';

  @override
  String chatAppsAllowed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString разрешённого отправителя',
      many: '$countString разрешённых отправителей',
      few: '$countString разрешённых отправителя',
      one: '$countString разрешённый отправитель',
      zero: 'Нет разрешённых отправителей',
    );
    return '$_temp0';
  }

  @override
  String get chatAppsActivity => 'Активность';

  @override
  String get chatAppsNoActivity => 'Сообщений пока нет.';

  @override
  String get chatAppsIgnored => 'Проигнорировано: нет в списке разрешённых';

  @override
  String get chatAppsAllow => 'Разрешить';

  @override
  String chatAppsSenderAllowed(String sender) {
    return '$sender теперь может писать этому боту';
  }

  @override
  String get chatAppsRoutine => 'Запущен сценарий';

  @override
  String get chatAppsFailed => 'Не удалось отправить';

  @override
  String get chatAppsSent => 'Отправлено';

  @override
  String get chatAppsAnswered => 'Ответил';

  @override
  String get chatAppsRemove => 'Отключить';

  @override
  String get chBotToken => 'Токен бота';

  @override
  String get chAddress => 'Адрес эл. почты';

  @override
  String get chApiKey => 'API-ключ';

  @override
  String get chSigningSecret => 'Секрет подписи';

  @override
  String get chPhoneNumber => 'Номер телефона';

  @override
  String get chAccountSid => 'Account SID';

  @override
  String get chAuthToken => 'Токен авторизации';

  @override
  String get chPhoneNumberId => 'ID номера телефона';

  @override
  String get chAccessToken => 'Токен доступа';

  @override
  String get chAppSecret => 'Секрет приложения';

  @override
  String get chPageToken => 'Токен доступа к странице';

  @override
  String get chAppId => 'ID приложения';

  @override
  String get chEncryptKey => 'Ключ шифрования';

  @override
  String get chVerificationToken => 'Токен проверки';

  @override
  String get chPublicKey => 'Публичный ключ';

  @override
  String get chTrackerUser => 'ID пользователя бота в трекере';

  @override
  String get chSiteUrl => 'Адрес сайта (https://…)';

  @override
  String get chAccountEmail => 'Эл. почта аккаунта';

  @override
  String get routineMessage => 'Когда приходит подходящее сообщение';

  @override
  String get triggerMessage => 'Сообщения';

  @override
  String get messageTriggerHelp =>
      'Запускается, когда письмо или сообщение этому боту соответствует условиям. Сначала подключите приложение в «Мессенджерах».';

  @override
  String get messageTriggerAnyApp => 'Любое приложение';

  @override
  String get messageTriggerSender => 'От (адрес, номер или *@company.com)';

  @override
  String get messageTriggerSubject => 'Тема содержит';

  @override
  String get messageTriggerWords => 'Сообщение содержит';

  @override
  String callIncoming(String name) {
    return 'Звонит $name';
  }

  @override
  String get callAnswer => 'Ответить';

  @override
  String get callDecline => 'Отклонить';

  @override
  String get callFullScreenTitle => 'Звонки на экране блокировки';

  @override
  String get callFullScreenOff =>
      'Выкл.: звонок бота показывается только как уведомление. Нажмите, чтобы звонки открывались на весь экран.';

  @override
  String get encryption => 'Шифровать содержимое';

  @override
  String get encryptionHelp =>
      'Сообщения, память, тикеты, страницы и знания шифруются перед сохранением собственным ключом этого рабочего пространства. После этого поиск работает по заголовкам и смыслу, а не по точным словам в зашифрованном тексте.';

  @override
  String get encryptionOff => 'Выкл.';

  @override
  String get encryptionUnavailable =>
      'Недоступно: на этом сервере не настроен ключ шифрования';

  @override
  String get encryptionEncrypting =>
      'Включается: шифруем уже сохранённые данные';

  @override
  String get encryptionOnServer => 'Включено, с ключом сервера';

  @override
  String get encryptionOnKms => 'Включено, с AWS KMS';

  @override
  String get encryptionDecrypting =>
      'Выключается: расшифровываем сохранённые данные';

  @override
  String get encryptionConfirm =>
      'Содержимое будет зашифровано ключом этого рабочего пространства. Если рабочее пространство удалят, ключ уничтожится, и восстановить данные не получится. Поиск по точному совпадению слов в зашифрованном тексте перестанет работать.';

  @override
  String get encryptionTurnOn => 'Включить';

  @override
  String get encryptionRotate => 'Сменить ключ';

  @override
  String get encryptionKeyManaged =>
      'Casama создаёт и хранит ключ этого рабочего пространства за вас, защищённый ключом самого сервера. Сохранять или копировать ничего не нужно.';

  @override
  String get encryptionRotateTitle => 'Обновить ключ?';

  @override
  String get encryptionRotateBody =>
      'Ключ рабочего пространства будет повторно зашифрован текущим ключом сервера. Ваши данные останутся доступными, и перешифровывать их не придётся. Делайте это после смены ключа сервера или по расписанию.';

  @override
  String get encryptionRotateHelp =>
      'Повторно шифрует ключ рабочего пространства текущим ключом сервера';

  @override
  String encryptionRotatedWhen(String when) {
    return 'Последняя смена: $when';
  }

  @override
  String get memoryBackend => 'Где хранится память';

  @override
  String get memoryBuiltIn => 'Встроенное хранилище';

  @override
  String get memoryBackendHelp => 'Долговременная память ботов';

  @override
  String get memoryBackendSheetHelp =>
      'Храните память ботов в Honcho или Supermemory на вашем собственном аккаунте. Экран памяти, экспорт и удаление работают так же.';

  @override
  String get memoryHonchoWorkspace => 'Рабочее пространство Honcho';

  @override
  String get memoryHonchoWorkspaceHelp =>
      'Оставьте пустым, чтобы использовать созданное для этого пространства Casama';

  @override
  String get memoryBaseUrl => 'Адрес сервера (необязательно)';

  @override
  String get memoryBaseUrlHelp =>
      'Только для Honcho или Supermemory, развёрнутых на своём сервере';

  @override
  String get memoryCopyExisting => 'Перенести текущие записи памяти';

  @override
  String get memoryUseBuiltIn => 'Снова использовать встроенную память';

  @override
  String get providerHintData =>
      'платные данные (места, адреса эл. почты, SEO)';

  @override
  String get kindA2a => 'ИИ-агент (A2A)';

  @override
  String get a2aAgentUrl => 'Адрес агента или URL карточки агента';

  @override
  String get a2aAgentToken => 'Токен доступа (необязательно)';

  @override
  String get a2a => 'Agent-to-Agent (A2A)';

  @override
  String get a2aHelp =>
      'Сторонние агенты смогут давать задачи ботам, которых вы опубликуете.';

  @override
  String get chromeExtensionSwitch => 'Casama для Chrome';

  @override
  String get chromeExtensionSwitchHelp =>
      'Участники смогут пользоваться расширением браузера в этом рабочем пространстве.';

  @override
  String get chromeActSwitch => 'Боты в браузерах участников';

  @override
  String get chromeActSwitchHelp =>
      'Участники могут разрешать ботам открывать страницы и действовать в их Chrome — в отдельной группе вкладок, которую можно остановить.';

  @override
  String get a2aPublish => 'Опубликовать как A2A-агента';

  @override
  String get a2aPublishHelp =>
      'Сторонние агенты с API-ключом рабочего пространства смогут давать этому боту задачи.';

  @override
  String get a2aWorkspaceOff =>
      'Сначала включите Agent-to-Agent в настройках рабочего пространства.';

  @override
  String get a2aCardUrl => 'Карточка агента';

  @override
  String get phoneCalls => 'Телефонные звонки';

  @override
  String get phoneCallsHelp =>
      'Позвольте ботам звонить в компании от вашего имени через ваш аккаунт Twilio. Перед каждым звонком бот спрашивает вас заранее, как и в обычных одобрениях.';

  @override
  String get twilioSid => 'Account SID';

  @override
  String get twilioToken => 'Токен авторизации';

  @override
  String get twilioFrom => 'Звонки идут с номера';

  @override
  String get phoneCallsPersonal => 'Разрешить звонки на личные номера';

  @override
  String get phoneCallsCap => 'Звонков в день';

  @override
  String get phoneCallsOff => 'Не подключено';

  @override
  String get outCall => 'Позвонить';

  @override
  String get outCallRinging => 'Гудки…';

  @override
  String get outCallLive => 'Идёт звонок';

  @override
  String outCallEnded(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'Завершился через $secondsString с';
  }

  @override
  String get outCallEndedByYou => 'Вы завершили звонок';

  @override
  String get outCallTakenOver => 'Вы перехватили звонок';

  @override
  String get outCallFailed => 'Звонок не прошёл';

  @override
  String get outCallNothingYet => 'Пока ничего не сказано.';

  @override
  String get outCallTakeOver => 'Взять управление';

  @override
  String get outCallEnd => 'Завершить звонок';

  @override
  String get outCallYourPhone => 'Ваш номер телефона';

  @override
  String get outCallYourPhoneHelp =>
      'В международном формате, например +14155550123. Оставьте пустым, чтобы использовать сохранённый.';

  @override
  String get payments => 'Платежи';

  @override
  String get paymentsHelp =>
      'Позвольте ботам оплачивать покупки одноразовыми виртуальными картами, которые вы каждый раз одобряете. Подключите свой аккаунт Stripe Issuing.';

  @override
  String paymentsOn(String spent, String cap) {
    return 'Потрачено в этом месяце: $spent из $cap';
  }

  @override
  String get paymentsSheetHelp =>
      'Каждую карту вы одобряете на указанную сумму; она действует один раз у конкретного продавца в течение часа и никогда не работает для ценных бумаг, криптовалюты, подарочных карт и переводов.';

  @override
  String get paymentsStripeKey => 'Секретный ключ Stripe (с Issuing)';

  @override
  String get paymentsWebhookSecret => 'Секрет подписи вебхука';

  @override
  String get paymentsWebhook => 'Направьте сюда вебхук Stripe';

  @override
  String get paymentsCardholder => 'Имя на картах';

  @override
  String get paymentsAddress => 'Платёжный адрес';

  @override
  String get paymentsCity => 'Город';

  @override
  String get paymentsState => 'Область или регион';

  @override
  String get paymentsZip => 'Почтовый индекс';

  @override
  String get paymentsCountry => 'Страна (код из 2 букв)';

  @override
  String get paymentsCap => 'Лимит рабочего пространства в месяц (USD)';

  @override
  String get paymentsBotCap => 'Лимит на бота в месяц (USD)';

  @override
  String get links => 'Связанные боты';

  @override
  String get linksRow => 'Связаться с ботом доверенного контакта';

  @override
  String get linksHelp =>
      'Ваш бот может спросить бота связанного контакта, например, о свободном времени для ужина. Каждый бот отвечает по правилам своего человека и делится только нужным; переписку видите вы оба.';

  @override
  String get linksEmpty => 'Связанных ботов пока нет';

  @override
  String get linksInvite => 'Пригласить контакт';

  @override
  String get linksContactName => 'Имя контакта';

  @override
  String get linksInviteReady => 'Отправить приглашение';

  @override
  String get linksInviteHelp =>
      'Отправьте приглашение контакту. Он примет его в Casama с одним из своих ботов. Ссылка сработает один раз и действует 7 дней.';

  @override
  String get linksAccept => 'Принять приглашение';

  @override
  String get linksAcceptHelp =>
      'Вставьте приглашение, которое прислал ваш контакт.';

  @override
  String get linksInviteText => 'Приглашение';

  @override
  String linksActive(String bot) {
    return 'Связан с $bot';
  }

  @override
  String get linksPending => 'Ожидаем, пока контакт примет приглашение';

  @override
  String get linksRevoked => 'Отвязано';

  @override
  String get linksExchanges => 'Обмены';

  @override
  String get linksNoExchanges => 'Запросов пока не было.';

  @override
  String get linksNoAnswer => 'Нет ответа';

  @override
  String get linksWorking => 'Работает…';

  @override
  String get linksRevoke => 'Отвязать';

  @override
  String get wakeWord => 'Голосовая активация';

  @override
  String get wakeWordRow => 'Произнесите фразу, чтобы начать звонок с ботом';

  @override
  String wakeWordOnRow(String phrase) {
    return 'Жду фразу «$phrase»';
  }

  @override
  String get wakeWordHelp =>
      'Пока Casama открыта, устройство ждёт вашу фразу и сразу запускает голосовой звонок с выбранным ботом.';

  @override
  String get wakeWordListen => 'Слушать фразу активации';

  @override
  String get wakeWordPhrase => 'Фраза';

  @override
  String get wakeWordPhraseHelp =>
      'Два или три слова, например «привет casama»';

  @override
  String get wakeWordBot => 'Позвонить этому боту';

  @override
  String get wakeWordDownloading => 'Загрузка локальной модели на устройство…';

  @override
  String get wakeWordTest => 'Проверить фразу';

  @override
  String get wakeWordTesting => 'Слушаю… произнесите вашу фразу';

  @override
  String get wakeWordHeard => 'Услышал!';

  @override
  String get wakeWordStopTest => 'Остановить';

  @override
  String get wakeWordPrivacy =>
      'Распознавание идёт локально на устройстве с помощью открытой модели (около 18 МБ, скачивается один раз). Ничего никуда не отправляется, пока не начнётся звонок.';

  @override
  String get secretStore => 'Где хранятся секреты';

  @override
  String get secretStoreVault => 'Хранилище этого сервера';

  @override
  String get secretStoreHelp =>
      'Храните именованные секреты ботов в своём проекте Infisical. Casama хранит только название каждого секрета и список мест, где его можно использовать.';

  @override
  String get secretStoreSite => 'Адрес Infisical';

  @override
  String get secretStoreProject => 'ID проекта';

  @override
  String get secretStoreEnv => 'Среда';

  @override
  String get secretStoreClientId => 'Client ID машинной учётной записи';

  @override
  String get secretStoreClientSecret => 'Client secret';

  @override
  String get secretStoreMove => 'Перенести текущие секреты в Infisical';

  @override
  String get secretStoreBack => 'Снова использовать хранилище этого сервера';

  @override
  String get localServer => 'Запустить Casama на этом компьютере';

  @override
  String get setupTitleMac => 'Настройка Casama на этом Mac';

  @override
  String get setupTitle => 'Настройка Casama на этом компьютере';

  @override
  String get setupEntryMac => 'Запускать на этом Mac';

  @override
  String get setupEntry => 'Запустить на этом компьютере';

  @override
  String get setupEntryHelp =>
      'Ваш собственный сервер на этом компьютере. Бесплатно для личного использования.';

  @override
  String get setupStepDocker => 'Docker';

  @override
  String get setupStepServer => 'Сервер';

  @override
  String get setupStepAccount => 'Аккаунт';

  @override
  String get setupStepModel => 'ИИ-модель';

  @override
  String get setupStepPhone => 'Телефон';

  @override
  String get setupDockerChecking => 'Проверяем Docker…';

  @override
  String get setupDockerMissingTitle => 'Сначала установите Docker';

  @override
  String get setupDockerMissingBodyMac =>
      'Сервер Casama работает внутри Docker Desktop — бесплатного приложения, которое изолирует его от остальной системы на вашем Mac.';

  @override
  String get setupDockerMissingBodyLinux =>
      'Сервер Casama работает внутри Docker, который изолирует его от остальной системы на вашем компьютере.';

  @override
  String get setupDockerGetMac => 'Скачать Docker Desktop';

  @override
  String get setupDockerGetLinux => 'Открыть инструкцию по установке Docker';

  @override
  String get setupDockerStep1 =>
      'Откройте скачавшийся файл и перетащите Docker в «Программы».';

  @override
  String get setupDockerStep2 => 'Откройте Docker и примите условия.';

  @override
  String get setupDockerStep3 =>
      'Вернитесь сюда. Эта страница продолжится сама.';

  @override
  String get setupDockerWaiting => 'Ожидаем Docker…';

  @override
  String get setupDockerStoppedTitle => 'Docker должен быть запущен';

  @override
  String get setupDockerStoppedBodyMac =>
      'Docker установлен, но не запущен. Как только он запустится (это может занять минуту), страница продолжится сама.';

  @override
  String get setupDockerStoppedBodyLinux =>
      'Docker установлен, но не запущен. Запустите его этой командой, и страница продолжится сама.';

  @override
  String get setupDockerOpen => 'Открыть Docker';

  @override
  String get setupDockerOpening => 'Запускаем Docker…';

  @override
  String get setupDockerPermissionTitle => 'Docker нужны ваши права';

  @override
  String get setupDockerPermissionBody =>
      'Docker запущен, но у вашего пользователя нет прав на работу с ним. Выполните эту команду, а затем выйдите из системы и войдите снова.';

  @override
  String get setupDockerComposeTitle => 'В Docker отсутствует Compose';

  @override
  String get setupDockerComposeBody =>
      'В этом Docker нет Compose v2. В Docker Desktop он встроен; в Linux установите пакет docker-compose-plugin.';

  @override
  String get setupStepSkipped => 'Пропущено';

  @override
  String get setupArtDocker => 'Сначала подготовим среду для вашего сервера.';

  @override
  String get setupArtServer => 'Строим ваш дом. Это самый долгий шаг.';

  @override
  String get setupArtAccount => 'Ваш сервер запущен!';

  @override
  String get setupArtModel => 'Теперь дадим ему мозг.';

  @override
  String get setupArtPhone => 'Последний шаг: возьмите его с собой.';

  @override
  String get setupDockerSlowTitle => 'Занимает больше времени?';

  @override
  String get setupDockerSlowMenuBar =>
      'Посмотрите на значок кита в строке меню. Когда он перестанет двигаться, Docker готов.';

  @override
  String get setupDockerSlowTerms =>
      'Если Docker показывает окно с условиями использования, примите их сначала. Входить в аккаунт Docker необязательно.';

  @override
  String get setupDockerSlowRestart =>
      'Всё ещё зависло? Закройте Docker через его меню и нажмите «Проверить снова».';

  @override
  String get setupDockerSlowInstalled =>
      'Уже установили? Откройте Docker один раз из «Программ», чтобы он завершил настройку.';

  @override
  String get setupDockerSlowOther =>
      'Используете OrbStack или Colima? Запустите их. Casama работает с любым Docker, который отвечает на docker info.';

  @override
  String get setupDockerSlowTerminal =>
      'Выполните docker info в терминале, чтобы увидеть ответ Docker.';

  @override
  String setupDockerSlowSaw(String detail) {
    return 'Ответ Docker: $detail';
  }

  @override
  String get setupDockerRecheck => 'Проверить снова';

  @override
  String get setupDockerGuide => 'Руководство по устранению неполадок';

  @override
  String setupDiskLow(String gb, String need) {
    return 'Свободно только $gb ГБ на диске. Серверу нужно около $need ГБ.';
  }

  @override
  String get setupServerTitle => 'Скачайте и запустите свой сервер';

  @override
  String get setupServerBody =>
      'Первая загрузка около 2,5 ГБ займёт 5–10 минут, а после настройки потребуется около 10 ГБ на диске. Вы можете продолжать пользоваться компьютером.';

  @override
  String setupServerBodySized(String download, String disk) {
    return 'Загрузка $download ГБ, затем около $disk ГБ на диске после настройки. В первый раз это занимает 5–10 минут. Вы можете продолжать пользоваться компьютером.';
  }

  @override
  String get setupServerBodyNothing =>
      'Всё необходимое уже есть на этом компьютере, поэтому запуск займёт пару минут.';

  @override
  String get setupServerStart => 'Запустить';

  @override
  String get setupServerStageDownload => 'Скачивание сервера';

  @override
  String get setupServerStagePrepare => 'Подготовка';

  @override
  String get setupServerStageParts => 'Скачивание компонентов';

  @override
  String setupServerDownloaded(int megabytes) {
    return 'Скачано $megabytes МБ';
  }

  @override
  String get setupServerStagePartsNote => 'Самый долгий шаг';

  @override
  String setupServerPartsCount(int done, int total) {
    return 'Скачано $done из $total';
  }

  @override
  String get setupServerStageStart => 'Запуск';

  @override
  String get setupServerStageWait => 'Ожидание ответа';

  @override
  String get setupServerKeepOpen =>
      'Не закрывайте Casama, пока всё не завершится.';

  @override
  String get setupServerFailed => 'Сервер не запустился.';

  @override
  String get setupServerConnecting => 'Готово. Подключение…';

  @override
  String get setupShowDetails => 'Показать подробности';

  @override
  String get setupHideDetails => 'Скрыть подробности';

  @override
  String get setupAccountTitle => 'Создайте аккаунт';

  @override
  String get setupAccountBody =>
      'Этот аккаунт хранится только на этом компьютере и владеет этим сервером. Письма не отправляются.';

  @override
  String get setupAccountName => 'Ваше имя';

  @override
  String get setupAccountNameMissing => 'Введите ваше имя';

  @override
  String get setupAccountCreate => 'Создать аккаунт';

  @override
  String get setupAccountHave => 'У меня уже есть здесь аккаунт';

  @override
  String get setupAccountNew => 'Создать новый аккаунт';

  @override
  String get setupAccountSignInTitle => 'Войдите на свой сервер';

  @override
  String get setupAccountSignInBody =>
      'Используйте аккаунт, созданный на этом сервере.';

  @override
  String get setupAccountClosed =>
      'У этого сервера уже есть владелец. Войдите в этот аккаунт.';

  @override
  String get setupAccountPreparing => 'Подготавливаем ваше пространство…';

  @override
  String get setupModelTitle => 'Подключите ботам модель';

  @override
  String get setupModelBody =>
      'Ботам нужна ИИ-модель для работы. Войдите через тариф ChatGPT или вставьте ключ от OpenRouter, Google или другого провайдера.';

  @override
  String get setupSkip => 'Пропустить пока';

  @override
  String get setupPhoneTitle => 'Подключите телефон';

  @override
  String get setupPhoneBody =>
      'Casama Link даёт этому компьютеру приватный адрес, чтобы телефон мог подключаться к нему отовсюду. Вы одобряете его один раз через бесплатный аккаунт Casama Cloud. Ваши чаты остаются на этом компьютере.';

  @override
  String get setupPhoneTurnOn => 'Выдать этому компьютеру адрес';

  @override
  String get setupPhoneScanTitle => 'Отсканируйте камерой телефона';

  @override
  String get setupPhoneScanBody =>
      'Откроет Casama на телефоне и выполнит вход. Если Casama ещё не установлена на телефоне, открывшаяся страница подскажет, где её скачать.';

  @override
  String get setupPhoneWaiting => 'Ждём ваш телефон…';

  @override
  String get setupPhoneConnected => 'Телефон подключён';

  @override
  String get setupPhoneConnectedBody =>
      'Вход на телефоне выполнен. Покажите новый код, чтобы добавить ещё одно устройство.';

  @override
  String get setupPhoneOwnerOnly =>
      'Выдать адрес может только владелец этого сервера.';

  @override
  String get setupFinish => 'Готово';

  @override
  String get setupCardTitle => 'Завершите настройку';

  @override
  String get setupCardModel => 'Добавьте ИИ-модель, чтобы боты могли отвечать.';

  @override
  String get setupCardPhone => 'Подключите телефон к этому компьютеру.';

  @override
  String get setupCardOpen => 'Продолжить настройку';

  @override
  String get desktopUsers => 'Пользователей экрана одновременно';

  @override
  String get desktopUsersHelp =>
      'Боты на этом командном компьютере делят один экран. Остальные ждут очереди (продолжая работать в терминале, с файлами и браузером), пока экран занят.';

  @override
  String desktopUsersCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString бота',
      many: '$countString ботов',
      few: '$countString бота',
      one: '$countString бот',
    );
    return '$_temp0';
  }

  @override
  String deviceAccessAsk(String kind, String bot) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': '$bot хочет получить доступ к вашему календарю',
      'reminders': '$bot хочет получить доступ к вашим напоминаниям',
      'contacts': '$bot хочет получить доступ к вашим контактам',
      'places': '$bot хочет получить доступ к вашим местам',
      'photos': '$bot хочет получить доступ к вашим фото',
      'health': '$bot хочет получить доступ к данным о здоровье',
      'notifications': '$bot хочет получить доступ к вашим уведомлениям',
      'activity': '$bot хочет получить доступ к активности на компьютере',
      'browserTab': '$bot хочет получить доступ к текущей вкладке браузера',
      'browserHistory':
          '$bot хочет получить доступ к истории и закладкам браузера',
      'alarm': '$bot хочет получить доступ к вашим будильникам',
      'home': '$bot хочет получить доступ к аксессуарам «Дома»',
      'other': '$bot хочет получить доступ к данным устройства',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessHelp =>
      'Только в ваших собственных чатах. Отключить можно в любой момент в «Настройки → Подключения устройства».';

  @override
  String deviceAccessGranted(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Разрешён доступ к вашему календарю',
      'reminders': 'Разрешён доступ к вашим напоминаниям',
      'contacts': 'Разрешён доступ к вашим контактам',
      'places': 'Разрешён доступ к вашим местам',
      'photos': 'Разрешён доступ к вашим фото',
      'health': 'Разрешён доступ к данным о здоровье',
      'notifications': 'Разрешён доступ к вашим уведомлениям',
      'activity': 'Разрешён доступ к активности на компьютере',
      'browserTab': 'Разрешён доступ к текущей вкладке браузера',
      'browserHistory': 'Разрешён доступ к истории и закладкам браузера',
      'alarm': 'Разрешён доступ к вашим будильникам',
      'home': 'Разрешён доступ к аксессуарам «Дома»',
      'other': 'Разрешён доступ к данным устройства',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessSkipped => 'Доступ не предоставлен';

  @override
  String get deviceKindCalendar => 'календарь';

  @override
  String get deviceKindReminders => 'напоминания';

  @override
  String get deviceKindContacts => 'контакты';

  @override
  String get deviceKindPlaces => 'места';

  @override
  String get deviceKindPhotos => 'фото';

  @override
  String get deviceKindHealth => 'данные о здоровье';

  @override
  String get deviceKindNotifications => 'уведомления';

  @override
  String get deviceKindActivity => 'активность на компьютере';

  @override
  String get deviceKindBrowserTab => 'текущая вкладка браузера';

  @override
  String get deviceKindBrowserHistory => 'история и закладки браузера';

  @override
  String get deviceKindAlarm => 'будильники';

  @override
  String get deviceKindHome => 'аксессуары «Дома»';

  @override
  String get deviceBrowserAsks => 'Что боты могут запрашивать у браузера';

  @override
  String get deviceBrowserAsksHelp =>
      'Casama для Chrome отвечает в реальном времени и ничего не сохраняет. Включить или выключить это можно в настройках расширения.';

  @override
  String deviceBrowserAskRevoke(String bot) {
    return 'Запретить $bot спрашивать';
  }

  @override
  String get deviceConnections => 'Подключения устройства';

  @override
  String get deviceConnectionsHelp =>
      'Делитесь данными с этого устройства с вашими ботами. Каждый тип выключен, пока вы его не разрешите, и читать его могут только выбранные вами боты в ваших личных чатах.';

  @override
  String get deviceConnectionsNone =>
      'Это устройство пока не может делиться данными. Откройте Casama на телефоне и выберите, чем хотите поделиться.';

  @override
  String get deviceKeepFor => 'Хранить';

  @override
  String get deviceKeepLiveOnly => 'Только в реальном времени';

  @override
  String deviceKeepDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дня',
      many: '$countString дней',
      few: '$countString дня',
      one: '$countString день',
    );
    return '$_temp0';
  }

  @override
  String get devicePrivateModel => 'Только приватные модели';

  @override
  String get devicePrivateModelHelp =>
      'Читать смогут только боты на локальной модели';

  @override
  String get deviceNoBots =>
      'Ботов пока нет. Бот спросит, когда ему это понадобится, или разрешите ему заранее.';

  @override
  String get deviceAllowBot => 'Разрешить боту';

  @override
  String deviceAllowBotAsk(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Какому боту разрешить чтение календаря?',
      'reminders': 'Какому боту разрешить чтение напоминаний?',
      'contacts': 'Какому боту разрешить чтение контактов?',
      'places': 'Какому боту разрешить чтение мест?',
      'photos': 'Какому боту разрешить чтение фото?',
      'health': 'Какому боту разрешить чтение данных о здоровье?',
      'notifications': 'Какому боту разрешить чтение уведомлений?',
      'activity': 'Какому боту разрешить чтение активности на компьютере?',
      'browserTab': 'Какому боту разрешить чтение текущей вкладки браузера?',
      'browserHistory':
          'Какому боту разрешить чтение истории и закладок браузера?',
      'alarm': 'Какому боту разрешить чтение будильников?',
      'home': 'Какому боту разрешить чтение аксессуаров «Дома»?',
      'other': 'Какому боту разрешить чтение данных устройства?',
    });
    return '$_temp0';
  }

  @override
  String get devicePermissionDenied =>
      'У Casama нет разрешения. Выдайте его в системных настройках и попробуйте ещё раз.';

  @override
  String get deviceOtherDevices => 'Другие ваши устройства';

  @override
  String get deviceForget => 'Забыть это устройство';

  @override
  String get deviceBrowsers => 'Браузеры для ботов';

  @override
  String get deviceBrowsersHelp =>
      'Подключено через Casama для Chrome. Разрешённые боты работают там в отдельной группе вкладок от вашего имени.';

  @override
  String deviceBrowserBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бота',
      many: '$count ботов',
      few: '$count бота',
      one: '$count бот',
      zero: 'Ботов пока нет',
    );
    return '$_temp0';
  }

  @override
  String get deviceBrowserOnline => 'В сети';

  @override
  String get deviceBrowserOffline => 'Не в сети';

  @override
  String get deviceBrowserUnpair => 'Отвязать этот браузер';

  @override
  String get deviceBrowserAllBots => 'Все боты';

  @override
  String get deviceChromeNotPaired => 'Casama для Chrome: не подключено';

  @override
  String get deviceChromeHowToPair =>
      'Установите Casama для Chrome, войдите в аккаунт и откройте «Ещё → Разрешить ботам этот браузер».';

  @override
  String get deviceConnectionsRowHelp =>
      'Календарь, контакты и другое с этого устройства';

  @override
  String get healthExtraCycle => 'Отслеживание цикла';

  @override
  String get healthExtraGlucose => 'Глюкоза в крови';

  @override
  String get healthExtraBloodPressure => 'Артериальное давление';

  @override
  String get appleHealth => 'Apple Health';

  @override
  String get appleHealthAbout =>
      'Читает ежедневные сводки сна, активности, тренировок и пульса из Apple Health (HealthKit), только когда включено. Casama ничего не записывает в Apple Health.';

  @override
  String get healthNotMedical =>
      'Только ежедневные сводки (сон, активность, тренировки, пульс). Боты сравнивают показатели с вашими обычными и не дают медицинских советов.';

  @override
  String get healthNeedsEncryption =>
      'Для данных о здоровье нужно шифрование при хранении. Включите его в рабочем пространстве, которым вы владеете, и попробуйте ещё раз.';

  @override
  String get placeAddHere => 'Добавить, где я сейчас';

  @override
  String get placeName => 'Назовите это место (Дом, Работа, Спортзал)';

  @override
  String get placeNoLocation =>
      'Геолокация недоступна. Разрешите Casama доступ к местоположению и попробуйте ещё раз.';

  @override
  String get placesHelp =>
      'Боты узнают, когда вы приходите в эти места или уходите из них. Передаётся только название места и время — маршрут никогда не передаётся.';

  @override
  String get watchedAppsHelp =>
      'Передаются только уведомления от этих приложений. Одноразовые коды скрываются до отправки с телефона.';

  @override
  String get watchedAppAdd => 'Добавить приложение (название или ID пакета)';

  @override
  String get providerHintMaps => 'время в пути для напоминаний о выходе';

  @override
  String routineDevice(String event, String detail) {
    return 'На телефоне: $event $detail';
  }

  @override
  String get ctxSelection => 'Выбранный текст';

  @override
  String get ctxAddScreenshot => 'Добавить снимок экрана';

  @override
  String get ctxScreenshotAdded => 'Снимок экрана добавлен';

  @override
  String get ctxScreenshotFailed =>
      'Не удалось сделать снимок экрана. Разрешите запись экрана для Casama в системных настройках.';

  @override
  String get watchedFolders => 'Отслеживаемые папки';

  @override
  String get watchedFoldersHelp =>
      'Новый файл в одной из этих папок может запускать сценарий (например, раскладывать новые PDF в «Загрузках»). Передаётся только имя файла; сам файл боты читают только при работе на этом компьютере.';

  @override
  String get whyTitle => 'Почему я это вижу?';

  @override
  String whyData(String data) {
    return 'Использовано: $data';
  }

  @override
  String whyUrgency(String urgency) {
    return 'Срочность: $urgency';
  }

  @override
  String get heldMeeting =>
      'Ожидало, пока вы были на встрече, и пришло вместе со сводкой.';

  @override
  String get heldFocus =>
      'Ожидало, пока было включено Фокусирование, и пришло вместе со сводкой.';

  @override
  String get heldDriving =>
      'Ожидало, пока вы были за рулём, и пришло вместе со сводкой.';

  @override
  String get heldCap =>
      'Бот уже отправил 5 сообщений за сегодня, поэтому это сообщение дождалось сводки.';

  @override
  String get heldLow =>
      'Это было не срочно, поэтому сообщение дождалось сводки, чтобы не тревожить телефон.';

  @override
  String get lessLikeThis => 'Меньше такого';

  @override
  String get lessLikeThisDone => 'Понятно, меньше такого';

  @override
  String get widgetStatusWorking => 'Работает…';

  @override
  String get widgetStatusOff => 'Выключено';

  @override
  String get adminNoWorkspaces => 'No workspaces yet';

  @override
  String get suspendedByInstanceOwner => 'Приостановлено владельцем сервера';

  @override
  String get previewHi => 'Привет!';

  @override
  String get previewAsk => 'Поможешь навести порядок в заметках?';

  @override
  String get previewOnIt => 'Уже делаю';

  @override
  String get previewDone => 'Готово! Они разложены по трём папкам.';

  @override
  String get previewMessage => 'Сообщение';

  @override
  String get fontPreviewGreeting => 'Доброе утро';

  @override
  String get photosFromUnsplash => 'Фото с Unsplash';

  @override
  String get showBotSteps => 'Показывать шаги бота';

  @override
  String get showBotStepsHelp => 'Команды и технические ошибки в каждом чате.';

  @override
  String get showScreenCard => 'Показывать экран бота во время работы';

  @override
  String get showScreenCardHelp =>
      'Небольшая живая карточка в чате. Нажмите, чтобы открыть на весь экран.';

  @override
  String get showReplyUsage => 'Показывать расход под ответами';

  @override
  String get showReplyUsageHelp => 'Стоимость каждого ответа строкой под ним.';

  @override
  String get openLinksInApp => 'Открывать ссылки в приложении';

  @override
  String get openLinksInAppHelp =>
      'Веб-ссылки открываются во встроенном браузере Casama. Если выключено — в браузере по умолчанию.';

  @override
  String replyUsageTokens(String count) {
    return 'Токенов: $count';
  }

  @override
  String replyUsageOnYourKeys(String amount) {
    return '$amount на ваших ключах';
  }

  @override
  String get replyUsageOnPlan => 'По вашему тарифу ChatGPT';

  @override
  String replyUsageSoFar(String amount) {
    return 'Пока $amount';
  }

  @override
  String get replyUsageTooltip => 'Сколько стоил этот ответ';

  @override
  String get replyUsageTitle => 'Сколько стоил этот ответ';

  @override
  String get replyUsageFromCredits => 'Из ваших кредитов';

  @override
  String get replyUsageYourKeys => 'На ваших собственных ключах';

  @override
  String get replyUsageTotal => 'Итого';

  @override
  String get replyUsageTime => 'Время';

  @override
  String get replyUsageSpeed => 'Скорость';

  @override
  String replyUsageTps(String rate) {
    return '$rate ток/с';
  }

  @override
  String get replyUsageTokensLabel => 'Токены';

  @override
  String get replyUsageSteps => 'Шаги';

  @override
  String replyUsageHelpers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Включает $n запуска помощника',
      many: 'Включает $n запусков помощника',
      few: 'Включает $n запуска помощника',
      one: 'Включает $n запуск помощника',
    );
    return '$_temp0';
  }

  @override
  String get replyUsageNothing => 'Для этого ответа расход не учитывался.';

  @override
  String replyUsageCreditsValue(String price) {
    return '1 кредит = $price. Ваши собственные ключи и тарифы оплачиваются напрямую у их провайдера, а не в Casama.';
  }

  @override
  String get replyUsageOpenRun => 'Открыть запуск';

  @override
  String get replyUsageLoadFailed =>
      'Не удалось загрузить данные об использовании для этого ответа.';

  @override
  String get replyUsageOurCost => 'Наша себестоимость';

  @override
  String get replyUsageMargin => 'Маржа';

  @override
  String replyUsageItemCost(String amount) {
    return 'Наша себестоимость $amount';
  }

  @override
  String get replyUsageAdminNote =>
      'Себестоимость и маржа показаны вам, потому что вы управляете этим сервером. Больше их никто не видит.';

  @override
  String get kindSpeechToText => 'Голос в текст';

  @override
  String get kindVoice => 'Голосовые звонки';

  @override
  String get kindImages => 'Изображения';

  @override
  String get kindVideo => 'Видео';

  @override
  String get kindSearch => 'Поиск в интернете';

  @override
  String get kindData => 'Запросы данных';

  @override
  String get kindPhone => 'Телефонные звонки';

  @override
  String get kindApps => 'Действия в приложениях';

  @override
  String get activityReady => 'Готовится…';

  @override
  String get activitySearching => 'Ищет в интернете…';

  @override
  String get activityBrowsing => 'Открывает веб-страницы…';

  @override
  String get activityComputer => 'Работает на своём компьютере…';

  @override
  String get activityFiles => 'Просматривает файлы…';

  @override
  String get activityImage => 'Создаёт изображение…';

  @override
  String get activityVideo => 'Создаёт видео…';

  @override
  String get activityMemory => 'Проверяет память…';

  @override
  String get activityApps => 'Использует ваши приложения…';

  @override
  String get activityScheduling => 'Настраивает расписание…';

  @override
  String get activityWorking => 'Работает над этим…';

  @override
  String get activityWaitingForScreen =>
      'Ждёт, пока вы вернёте управление экраном…';

  @override
  String get runFailedPlain =>
      'Что-то пошло не так. Попробуйте ещё раз или откройте «Подробности», чтобы узнать причину.';

  @override
  String get newKeyTitle => 'Скопируйте новый ключ';

  @override
  String get newKeyHelp =>
      'Он показывается только сейчас. Вставьте его в подключаемое приложение и нажмите «Готово».';

  @override
  String get copyKey => 'Копировать ключ';

  @override
  String get keyCopied => 'Ключ скопирован';

  @override
  String revokeApiKeyTitle(String name) {
    return 'Отозвать «$name»?';
  }

  @override
  String get revokeApiKeyBody =>
      'Приложения с этим ключом сразу потеряют доступ. Отменить это нельзя; чтобы подключиться снова, создайте новый ключ.';

  @override
  String unlinkTitle(String name) {
    return 'Отвязать «$name»?';
  }

  @override
  String get unlinkBody =>
      'Боты сразу перестанут общаться друг с другом. Для повторной привязки понадобится новое приглашение.';

  @override
  String get alreadyMember => 'Вы уже в этом рабочем пространстве.';

  @override
  String get askAdminToInvite =>
      'Приглашать людей могут только владельцы и администраторы. Попросите у одного из них ссылку-приглашение.';

  @override
  String get askBeforeJoining => 'Спрашивать меня перед вступлением';

  @override
  String get askBeforeJoiningHelp =>
      'Администратор одобряет каждого, кто переходит по ссылке.';

  @override
  String get askToJoin => 'Подать заявку на вступление';

  @override
  String get customLinks => 'Особые ссылки';

  @override
  String get customLinksHelp =>
      'Ссылки со своей ролью, сроком действия или числом использований.';

  @override
  String get emailAddresses => 'Адреса эл. почты';

  @override
  String get emailAddressesHelp =>
      'Вставьте один или несколько через запятую или с новой строки.';

  @override
  String get getCode => 'Получить код';

  @override
  String get getNewCode => 'Получить новый код';

  @override
  String get getStarted => 'Начать';

  @override
  String get welcomeCta => 'Поехали';

  @override
  String get inviteAsAdmin => 'Пригласить как администраторов';

  @override
  String get inviteByEmail => 'Пригласить по эл. почте';

  @override
  String get inviteExpired => 'Истекло';

  @override
  String inviteExpires(String when) {
    return 'Истекает $when';
  }

  @override
  String get inviteInvalid => 'Это приглашение не работает';

  @override
  String get inviteInvalidHelp =>
      'Возможно, срок действия истёк, закончились использования или ссылка отключена. Попросите новую.';

  @override
  String get inviteLink => 'Ссылка-приглашение';

  @override
  String get inviteLinkApprovalHelp =>
      'Любой с этой ссылкой сможет подать заявку. Вы одобряете участников ниже.';

  @override
  String get inviteLinkHelp =>
      'Любой с этой ссылкой сможет присоединиться как участник. Поделитесь ею в чате или по почте.';

  @override
  String get inviteLinkOrCode => 'Ссылка или код приглашения';

  @override
  String inviteOtherServer(String host) {
    return 'Это приглашение для $host, а приложение подключено к другому серверу.';
  }

  @override
  String get inviteRenewed =>
      'Приглашение действует ещё 7 дней. Отправьте новую ссылку.';

  @override
  String inviteSentTo(String email) {
    return 'Войдите с $email, чтобы принять.';
  }

  @override
  String inviteShareText(String workspace, String url) {
    return 'Присоединяйтесь к $workspace в Casama: $url';
  }

  @override
  String invitedBy(String name) {
    return 'Вас приглашает $name';
  }

  @override
  String get invitedToJoin => 'Вас приглашают присоединиться';

  @override
  String invitesSent(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправлено $countString приглашения.',
      many: 'Отправлено $countString приглашений.',
      few: 'Отправлено $countString приглашения.',
      one: 'Отправлено $countString приглашение.',
    );
    return '$_temp0';
  }

  @override
  String get joinAsAdmin => 'Вы присоединитесь как администратор';

  @override
  String get joinAsMember => 'Вы присоединитесь как участник';

  @override
  String get joinByDomain => 'Вход по домену эл. почты';

  @override
  String get joinByDomainHelp =>
      'Подтверждённые адреса присоединяются без приглашения.';

  @override
  String joinByDomainSwitch(String domain) {
    return 'Любой с подтверждённой почтой @$domain может присоединиться';
  }

  @override
  String get joinByDomainUnavailable =>
      'Доступно при входе с подтверждённой рабочей почтой (не gmail.com и подобных).';

  @override
  String get joinNeedsApproval =>
      'Администратор одобряет новых участников перед входом.';

  @override
  String get joinRequestSent => 'Заявка отправлена';

  @override
  String joinRequestSentHelp(String name) {
    return 'Администратор «$name» рассмотрит её. Когда вас добавят, придёт уведомление.';
  }

  @override
  String get joinWithLinkOrCode => 'Присоединиться по ссылке или коду';

  @override
  String get spacesInvite => 'Пригласить людей';

  @override
  String spacesInviteTo(String name) {
    return 'В «$name»';
  }

  @override
  String get spacesNew => 'Новое рабочее пространство';

  @override
  String get spacesNewHint => 'Свои боты, участники и оплата';

  @override
  String get spacesJoin => 'Присоединиться к пространству';

  @override
  String get spacesJoinHint => 'По ссылке или коду приглашения';

  @override
  String joinWorkspaceNamed(String name) {
    return 'Присоединиться к «$name»';
  }

  @override
  String get joinedBotsHelp =>
      'Эти боты готовы помочь. Поздоровайтесь с любым, чтобы начать.';

  @override
  String get joinedNoBots =>
      'Ботов здесь пока нет. Создайте первого или сначала осмотритесь.';

  @override
  String memberCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString участника',
      many: '$countString участников',
      few: '$countString участника',
      one: '$countString участник',
    );
    return '$_temp0';
  }

  @override
  String get members => 'Участники';

  @override
  String openToDomain(String domain) {
    return 'Открыто для @$domain';
  }

  @override
  String openWorkspace(String name) {
    return 'Открыть «$name»';
  }

  @override
  String get pendingInvites => 'Непринятые приглашения';

  @override
  String get people => 'Люди';

  @override
  String get workspaceAdvancedSummary =>
      'Секреты, память, шифрование, платежи, MCP';

  @override
  String get peopleAdvancedSummary =>
      'Код приглашения, домен эл. почты, особые ссылки';

  @override
  String get inviteLinkToCopy => 'Ссылка-приглашение готова к копированию';

  @override
  String linkMade(String when) {
    return 'Создано: $when';
  }

  @override
  String get billingAdvancedSummary =>
      'Списания по серверам, серверы и ключи Casama Link';

  @override
  String get billingChargesSummary => 'Списания по серверам';

  @override
  String get billingUsageRow => 'Что использовали боты и сколько это стоило';

  @override
  String billingUsageSoFar(String amount) {
    return 'В этом месяце: $amount';
  }

  @override
  String get usageAdvancedSummary => 'Количество токенов, экспорт в JSON';

  @override
  String get peopleHelp => 'Приглашайте людей и решайте, кто получает доступ.';

  @override
  String get peopleRow =>
      'Приглашать людей, одобрять заявки, смотреть участников';

  @override
  String get qrCode => 'QR-код';

  @override
  String get remove => 'Удалить';

  @override
  String get resendInvite => 'Отправить ещё раз';

  @override
  String get resetLink => 'Сбросить ссылку';

  @override
  String get resetLinkHelp =>
      'Текущая ссылка сразу перестанет работать, и появится новая. Те, кто уже внутри, останутся.';

  @override
  String get revokeInvite => 'Отозвать приглашение';

  @override
  String scanToJoin(String name) {
    return 'Сканируйте, чтобы войти в «$name»';
  }

  @override
  String sendInvitesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Отправить приглашения ($countString)';
  }

  @override
  String get sendInvitesYourself => 'Отправьте эти приглашения сами';

  @override
  String get sendInvitesYourselfHelp =>
      'На этом сервере не настроена эл. почта. Отправьте каждому его ссылку — по ней он войдёт с указанным адресом.';

  @override
  String get signInToJoin => 'Войти, чтобы присоединиться';

  @override
  String get startOwnWorkspace => 'Создать своё рабочее пространство';

  @override
  String switchToServer(String host) {
    return 'Переключиться на $host';
  }

  @override
  String get waitingToJoin => 'Ожидает подтверждения';

  @override
  String welcomeToWorkspace(String name) {
    return 'Добро пожаловать в «$name»';
  }

  @override
  String get workspacesYouCanJoin => 'Доступные рабочие пространства';

  @override
  String get yourTeamIsHere => 'Ваша команда уже здесь';

  @override
  String yourTeamIsHereHelp(String domain) {
    return 'Люди из $domain уже пользуются этими рабочими пространствами. Присоединитесь к одному из них или создайте своё.';
  }

  @override
  String get inviteCodeCardHelp =>
      'Легко продиктовать или ввести вручную. Действует 48 часов. Вводится в разделе «Присоединиться по ссылке или коду».';

  @override
  String get inviteSomeoneNew =>
      'Пригласить нового человека в рабочее пространство';

  @override
  String oauthNeedsHttps(String app, String address) {
    return '$app разрешает вход только по защищённому адресу (https), а этот сервер Casama работает по $address. Настройте https для Casama, чтобы использовать этот вход.';
  }

  @override
  String get aboutYou => 'О вас';

  @override
  String get aboutYouRow => 'Как боты обращаются к вам и что знают о вас';

  @override
  String get aboutYouIntro =>
      'Боты читают это, чтобы называть вас по имени и отвечать так, как вам удобно. Это видите только вы.';

  @override
  String get photoChange => 'Изменить фото профиля';

  @override
  String get photoTake => 'Снять фото';

  @override
  String get photoChoose => 'Выбрать фото';

  @override
  String get photoUseGoogle => 'Взять фото из Google';

  @override
  String get photoRemove => 'Удалить фото';

  @override
  String get photoUnreadable =>
      'Этот файл не подходит для фото в Casama. Попробуйте JPEG или PNG.';

  @override
  String get whatToCallYou => 'Как ботам к вам обращаться?';

  @override
  String get pronounsOptional => 'Местоимения (необязательно)';

  @override
  String get aboutMe => 'Обо мне';

  @override
  String get aboutMeHint =>
      'Чем вы занимаетесь, близкие люди, ваши интересы. Всё, что поможет в работе.';

  @override
  String get replyStyle => 'Как мне удобнее получать ответы';

  @override
  String get replyStyleHint =>
      'Например: короткие ответы, без эмодзи, объяснять простым языком';

  @override
  String get replyStylePresetShort => 'Кратко и по делу';

  @override
  String get replyStylePresetWarm => 'Тепло и непринуждённо';

  @override
  String get replyStylePresetDetailed => 'Подробно';

  @override
  String get replyStylePresetPlain => 'Без списков';

  @override
  String get replyStyleDefaultNote =>
      'Боты отвечают коротко. Нужно больше? Выберите «Подробно» или напишите свой вариант.';

  @override
  String get learnAboutMe => 'Запоминать факты обо мне из чатов';

  @override
  String get learnAboutMeHelp =>
      'Боты сохраняют факты о вас. Их можно изменить в любой момент.';

  @override
  String get adultSites => 'Сайты для взрослых';

  @override
  String get adultSitesHelp =>
      'Боты смогут открывать сайты для взрослых по вашей просьбе. Только 18+.';

  @override
  String get adultSitesConfirmTitle => 'Включить сайты для взрослых?';

  @override
  String get adultSitesConfirmBody =>
      'Вы подтверждаете, что вам исполнилось 18 лет. По вашей просьбе боты смогут открывать сайты для взрослых и передавать их содержимое текстом. Работает только при запросе из веб-версии или десктопного приложения Casama и никогда — в общих чатах.';

  @override
  String get adultSitesConfirm => 'Мне исполнилось 18 лет';

  @override
  String get adultSitesApprovalDetail =>
      'Разрешая, вы подтверждаете, что вам 18 лет или больше, и включаете сайты для взрослых в своём аккаунте. Отключить можно в разделе «О вас».';

  @override
  String useInThisSpace(String workspace) {
    return 'Использовать мои сведения в «$workspace»';
  }

  @override
  String get useInThisSpaceHelp =>
      'Если выключено — здесь используются только ваше имя и стиль ответов.';

  @override
  String get learnedAboutYou => 'Что запомнили боты';

  @override
  String get noLearnedFacts =>
      'Пока пусто. Факты, которые боты узнают о вас в чатах, появятся здесь.';

  @override
  String get addFact => 'Добавить факт';

  @override
  String get editFact => 'Изменить факт';

  @override
  String get deleteFactTitle => 'Удалить этот факт?';

  @override
  String get deleteFactConfirm => 'Ваши боты больше не будут его знать.';

  @override
  String get importToProfile => 'Импорт из ChatGPT или Claude';

  @override
  String get savedToProfile => 'Сохранено в ваш профиль';

  @override
  String get undo => 'Отменить';

  @override
  String get suggestedLookApplied => 'Новая тема применена';

  @override
  String get suggestedLookUnavailable => 'В этом приложении нет такой темы';

  @override
  String get removedFromProfile => 'Удалено из вашего профиля';

  @override
  String factsImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $countString факта',
      many: 'Добавлено $countString фактов',
      few: 'Добавлено $countString факта',
      one: 'Добавлен $countString факт',
    );
    return '$_temp0';
  }

  @override
  String get nameCardHelp =>
      'Боты будут использовать его во всех рабочих пространствах. Изменить можно позже в «Настройки → О вас».';

  @override
  String get nameStepBubble => 'Приятно познакомиться!';

  @override
  String get heardFromTitle => 'Откуда вы о нас узнали?';

  @override
  String get heardFromHelp =>
      'Один ответ поможет нам понять, что работает лучше. Можно пропустить.';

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
  String get heardFromFriend => 'От друга';

  @override
  String get heardFromSearch => 'Поиск';

  @override
  String get heardFromAiAssistant => 'От ИИ-помощника';

  @override
  String get heardFromOther => 'Другое';

  @override
  String get heardFromSkip => 'Пропустить';

  @override
  String get nameStepHint => 'Ваше имя';

  @override
  String get skillCatalogSubtitle =>
      'Готовые навыки, которые боты загружают под подходящую задачу.';

  @override
  String get skillCategoryWork => 'Работа';

  @override
  String get skillCategoryWriting => 'Тексты';

  @override
  String get skillCategoryResearch => 'Исследования';

  @override
  String get skillCategoryData => 'Данные';

  @override
  String get skillCategoryMoney => 'Деньги';

  @override
  String get skillCategoryBuild => 'Разработка';

  @override
  String get skillCategoryLife => 'Жизнь';

  @override
  String skillCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString навыка',
      many: '$countString навыков',
      few: '$countString навыка',
      one: '$countString навык',
    );
    return '$_temp0';
  }

  @override
  String get skillInstalledBadge => 'Установлен';

  @override
  String skillInstalledFor(String names) {
    return 'Установлен для $names';
  }

  @override
  String installSkillFor(String name) {
    return 'Установить «$name» для';
  }

  @override
  String skillUseHint(String name) {
    return 'Боты сами подключают его при необходимости, или введите /$name в чате.';
  }

  @override
  String get skillInstructions => 'Инструкции';

  @override
  String get skillAlreadyEverywhere => 'Установлено везде, где возможно.';

  @override
  String get gallery => 'Галерея';

  @override
  String get galleryEmpty => 'В галерее ничего подходящего нет.';

  @override
  String get galleryOffline =>
      'Галерея сейчас недоступна. Встроенные стили и навыки по-прежнему здесь.';

  @override
  String get galleryUse => 'Выбрать';

  @override
  String get galleryInstall => 'Установить';

  @override
  String get galleryReport => 'Пожаловаться';

  @override
  String get galleryShare => 'Опубликовать в галерее';

  @override
  String galleryBy(String name) {
    return 'Автор: $name';
  }

  @override
  String get galleryFeatured => 'Подборка';

  @override
  String get galleryAll => 'Все';

  @override
  String get galleryThemes => 'Темы';

  @override
  String get gallerySchemes => 'Цвета';

  @override
  String get galleryWallpapers => 'Фоны';

  @override
  String get gallerySkills => 'Навыки';

  @override
  String get fromGallery => 'Галерея';

  @override
  String galleryApplied(String name) {
    return 'Используется «$name»';
  }

  @override
  String get gallerySeeAll => 'Смотреть все';

  @override
  String get galleryInUse => 'Используется';

  @override
  String galleryInstalled(String name) {
    return 'Установлено: $name';
  }

  @override
  String get galleryPreviewDark => 'Предпросмотр в тёмной теме';

  @override
  String get galleryPreviewLight => 'Предпросмотр в светлой теме';

  @override
  String get galleryClearSearch => 'Очистить поиск';

  @override
  String get galleryOfflineTitle => 'Галерея не в сети';

  @override
  String galleryNoMatches(String query) {
    return 'По запросу «$query» ничего не найдено';
  }

  @override
  String get galleryInstructions => 'Инструкции';

  @override
  String galleryPatternOn(String pattern, String palette) {
    return '$pattern на «$palette»';
  }

  @override
  String get galleryImage => 'Изображение';

  @override
  String get galleryMeshGradient => 'сетчатый градиент';

  @override
  String get galleryOwnDoodles => 'Свои узоры';

  @override
  String get galleryLightAndDark => 'Светлая и тёмная';

  @override
  String get galleryContribute =>
      'Сделали удачный стиль? Поделитесь им, чтобы его могли найти все в Casama.';

  @override
  String get galleryTypeTheme => 'Тема';

  @override
  String get galleryTypeScheme => 'Цветовая схема';

  @override
  String get galleryTypeWallpaper => 'Фон';

  @override
  String get galleryTypeSkill => 'Навык';

  @override
  String get galleryBehindChats => 'Фон для чатов';

  @override
  String celebrateNewBot(String name) {
    return 'Поздоровайтесь с $name!';
  }

  @override
  String celebrateNewSpace(String name) {
    return 'Пространство «$name» готово!';
  }

  @override
  String get celebrateJoined => 'Вы внутри! Добро пожаловать в пространство.';

  @override
  String celebrateNewRoutine(String name) {
    return 'Сценарий «$name» настроен.';
  }

  @override
  String get fewerEffects => 'Меньше эффектов';

  @override
  String get fewerEffectsHelp =>
      'Без анимаций поздравлений, подпрыгивающих вкладок и анимированных ботов.';

  @override
  String get haptics => 'Тактильный отклик';

  @override
  String get trackpadHaptics => 'Отклик трекпада';

  @override
  String get hapticsHelp =>
      'Лёгкая вибрация при событиях или когда бот ждёт вашего внимания.';

  @override
  String get watchHaptics => 'Тактильный отклик';

  @override
  String get settingsAppSection => 'Приложение';

  @override
  String get settingsSecuritySection => 'Вход и безопасность';

  @override
  String get customize => 'Настроить';

  @override
  String get customizeColors => 'Цвета';

  @override
  String get appearanceCustomLook => 'Своя тема';

  @override
  String get appearanceCustomHelp =>
      'Ваши настройки. Сохраните как тему, чтобы не потерять.';

  @override
  String get appearanceFromGallery => 'Из галереи';

  @override
  String appearanceShowAll(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Показать все ($countString)';
  }

  @override
  String appearanceSwitched(String name) {
    return 'Включено: «$name»';
  }

  @override
  String appearanceSaved(String name) {
    return 'Тема «$name» сохранена';
  }

  @override
  String get appearanceAboutTheme => 'Об этой теме';

  @override
  String settingsOnDevServer(String host) {
    return 'Настройки · сервер разработки $host';
  }

  @override
  String chatPreviewYou(String text) {
    return 'Вы: $text';
  }

  @override
  String get chatPreviewPhoto => 'Фото';

  @override
  String get chatPreviewVideo => 'Видео';

  @override
  String get chatPreviewVoice => 'Голосовое сообщение';

  @override
  String get chatPreviewNone => 'Сообщений пока нет';

  @override
  String get chatTimeYesterday => 'Вчера';

  @override
  String get chatDayToday => 'Сегодня';

  @override
  String chatDayAndTime(String day, String time) {
    return '$day · $time';
  }

  @override
  String messageSentAt(String day, String time) {
    return '$day в $time';
  }

  @override
  String get anyPriority => 'Любой приоритет';

  @override
  String get readingAloud => 'Чтение вслух';

  @override
  String get readAloudPreparing => 'Подготовка…';

  @override
  String get readAloudPaused => 'На паузе';

  @override
  String get stopReading => 'Остановить чтение';

  @override
  String get readAloudSpeed => 'Скорость';

  @override
  String readAloudTimeLeft(String time) {
    return 'Осталось $time';
  }

  @override
  String get readAloudShowMessage => 'Показать читаемое сообщение';

  @override
  String mentionOpenProfile(String name) {
    return '$name, открыть профиль';
  }

  @override
  String get paywallSubtitle =>
      'Больше ботов, больше времени компьютера и свежие кредиты каждый месяц — чтобы боты не останавливались.';

  @override
  String get paywallPerkBots => 'Боты';

  @override
  String get paywallPerkBotsBody => 'Целая команда, где у каждого своя задача.';

  @override
  String get paywallPerkComputers => 'Время компьютера';

  @override
  String get paywallPerkComputersBody =>
      'У каждого бота свой компьютер для браузера, кода и сборки.';

  @override
  String get paywallPerkCredits => 'Кредиты на месяц';

  @override
  String get paywallPerkCreditsBody => 'Для моделей, поиска и инструментов.';

  @override
  String get paywallPerkSeats => 'Рабочие места';

  @override
  String get paywallPerkSeatsBody =>
      'Пригласите команду в одно рабочее пространство.';

  @override
  String paywallHours(String hours) {
    return '$hours ч';
  }

  @override
  String get paywallWeekly => 'Еженедельно';

  @override
  String get paywallMonthly => 'Ежемесячно';

  @override
  String get paywallYearly => 'Ежегодно';

  @override
  String get paywallPerMonth => '/ мес.';

  @override
  String get paywallPerYear => '/ год';

  @override
  String get paywallContinue => 'Продолжить';

  @override
  String get paywallContinueCheckout => 'Перейти к оплате';

  @override
  String get paywallRestore => 'Восстановить';

  @override
  String get paywallFineStore =>
      'Продлевается автоматически. Отмена в любой момент в настройках магазина.';

  @override
  String get paywallFineWeb =>
      'Продлевается автоматически. Отмена в любой момент в разделе «Оплата».';

  @override
  String paywallStoreDisclosure(String price, String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store':
          '$price, с автоматическим продлением до отмены. Оплата списывается с вашего Аккаунта Apple. Отмените в любой момент в настройках Аккаунта Apple не позднее чем за 24 часа до продления.',
      'google_play':
          '$price, с автоматическим продлением до отмены. Оплата списывается с вашего аккаунта Google Play. Отмените в любой момент в настройках аккаунта Google Play не позднее чем за 24 часа до продления.',
      'other':
          '$price, с автоматическим продлением до отмены. Оплата списывается с вашего аккаунта магазина. Отмените в любой момент в настройках аккаунта магазина не позднее чем за 24 часа до продления.',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreDisclosureTrial(int days, String price, String store) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Бесплатно $days дня, затем $price, с автоматическим продлением до отмены.',
      many:
          'Бесплатно $days дней, затем $price, с автоматическим продлением до отмены.',
      few:
          'Бесплатно $days дня, затем $price, с автоматическим продлением до отмены.',
      one:
          'Бесплатно $days день, затем $price, с автоматическим продлением до отмены.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Бесплатно $days дня, затем $price, с автоматическим продлением до отмены.',
      many:
          'Бесплатно $days дней, затем $price, с автоматическим продлением до отмены.',
      few:
          'Бесплатно $days дня, затем $price, с автоматическим продлением до отмены.',
      one:
          'Бесплатно $days день, затем $price, с автоматическим продлением до отмены.',
    );
    String _temp2 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Бесплатно $days дня, затем $price, с автоматическим продлением до отмены.',
      many:
          'Бесплатно $days дней, затем $price, с автоматическим продлением до отмены.',
      few:
          'Бесплатно $days дня, затем $price, с автоматическим продлением до отмены.',
      one:
          'Бесплатно $days день, затем $price, с автоматическим продлением до отмены.',
    );
    String _temp3 = intl.Intl.selectLogic(store, {
      'app_store':
          '$_temp0 Оплата списывается с вашего Аккаунта Apple по окончании пробного периода. Отмените в настройках Аккаунта Apple не позднее чем за 24 часа до его окончания, и деньги не спишутся.',
      'google_play':
          '$_temp1 Оплата списывается с вашего аккаунта Google Play по окончании пробного периода. Отмените в настройках аккаунта Google Play не позднее чем за 24 часа до его окончания, и деньги не спишутся.',
      'other':
          '$_temp2 Оплата списывается с вашего аккаунта магазина по окончании пробного периода. Отмените в настройках аккаунта магазина не позднее чем за 24 часа до его окончания, и деньги не спишутся.',
    });
    return '$_temp3';
  }

  @override
  String get paywallStartFreeTrial => 'Начать бесплатный пробный период';

  @override
  String paywallTrialThenYearly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня бесплатно, затем $price/год',
      many: '$days дней бесплатно, затем $price/год',
      few: '$days дня бесплатно, затем $price/год',
      one: '$days день бесплатно, затем $price/год',
    );
    return '$_temp0';
  }

  @override
  String paywallTrialThenMonthly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня бесплатно, затем $price/мес.',
      many: '$days дней бесплатно, затем $price/мес.',
      few: '$days дня бесплатно, затем $price/мес.',
      one: '$days день бесплатно, затем $price/мес.',
    );
    return '$_temp0';
  }

  @override
  String paywallDisclosureWeb(String price) {
    return '$price, с автоматическим продлением до отмены. Отмените в любой момент в разделе «Оплата»; тариф сохранится до конца периода.';
  }

  @override
  String paywallDisclosureWebTrial(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Бесплатно $days дня, затем $price, с автоматическим продлением до отмены.',
      many:
          'Бесплатно $days дней, затем $price, с автоматическим продлением до отмены.',
      few:
          'Бесплатно $days дня, затем $price, с автоматическим продлением до отмены.',
      one:
          'Бесплатно $days день, затем $price, с автоматическим продлением до отмены.',
    );
    return '$_temp0 Отмените в разделе «Оплата» до окончания пробного периода, и деньги не спишутся.';
  }

  @override
  String paywallPriceWithPeriod(String price, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'week': '$price в неделю',
      'year': '$price в год',
      'other': '$price в месяц',
    });
    return '$_temp0';
  }

  @override
  String get termsOfUse => 'Условия использования';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get aiConsentTitle => 'Разрешить передачу данных ИИ-провайдерам?';

  @override
  String get aiConsentBody =>
      'Чтобы отвечать вам и выполнять задачи, Casama отправляет перечисленные ниже данные сторонним ИИ-провайдерам. Ничего не отправляется, пока вы не нажмёте «Разрешить и продолжить».';

  @override
  String get aiConsentUpdatedNotice =>
      'Мы обновили список ИИ-провайдеров и сведения о передаче данных.';

  @override
  String get aiConsentWhatTitle => 'Какие данные отправляются';

  @override
  String get aiConsentWhat =>
      'Сообщения в чатах, прикреплённые файлы и фото, голос во время звонков, диктовка и голосовые сообщения, память ботов, веб-страницы, которые боты открывают для вас (на облачном компьютере или в браузере приложения), данные из подключённых приложений и включённые вами подключения устройства (Календарь, Контакты, сводки Apple Health, Места, Будильники или Дом). Пароли, ключи и номера платёжных карт не отправляются никогда.';

  @override
  String get aiConsentWhoTitle => 'Кто их получает';

  @override
  String get aiConsentWho =>
      'В Casama Cloud: OpenRouter маршрутизирует запросы к DeepSeek (чаты и сводки), Google (изображения, чтение вслух и видео), OpenAI (диктовка, голосовые сообщения и поиск по памяти), а также к TypeSafe, Perplexity и OpenAI (проверки безопасности и действий). Живые голосовые звонки идут напрямую в Google Gemini Live. Поисковые запросы в интернете отправляются в Parallel, Serper или DeepSeek. Если вы добавили свой API-ключ, данные идут напрямую этому провайдеру.';

  @override
  String get aiConsentWhyTitle => 'Защита данных и ваш контроль';

  @override
  String get aiConsentWhy =>
      'Провайдеры используют эти данные только для формирования ответа вашего бота — никогда для обучения ИИ-моделей или показа рекламы — и обеспечивают уровень защиты, описанный в нашей Политике конфиденциальности. Отозвать разрешение можно в любой момент в разделе «Настройки › Приватность › ИИ-провайдеры».';

  @override
  String get aiConsentAgree => 'Разрешить и продолжить';

  @override
  String get aiConsentDecline => 'Отклонить и выйти';

  @override
  String get dictationConsentTitle => 'Отправлять аудио диктовки в OpenAI?';

  @override
  String get dictationConsentBody =>
      'Для точной расшифровки речи Casama отправляет вашу голосовую запись в OpenAI (через OpenRouter) исключительно для преобразования в текст — без обучения ИИ и с соблюдением нашей Политики конфиденциальности. Ничего не отправляется, пока вы не согласитесь. Отозвать согласие можно в любой момент в разделе «Настройки › Приватность».';

  @override
  String get dictationConsentAgree => 'Согласиться и диктовать';

  @override
  String get dictationConsentNotNow => 'Не сейчас';

  @override
  String deviceAiConsentTitle(String kind) {
    return 'Делиться данными «$kind» с ИИ-ботами?';
  }

  @override
  String deviceAiConsentBody(String kind, String summary) {
    return 'Когда вы разрешаете боту читать «$kind» ($summary), эти данные могут отправляться сторонним ИИ-провайдерам Casama Cloud — OpenRouter и DeepSeek (а также TypeSafe, Perplexity и OpenAI для проверки безопасности) — исключительно для ответа на ваш запрос, никогда для обучения ИИ или рекламы, с равной защитой данных. В любой момент можно ограничить доступ только приватными моделями или выключить его.';
  }

  @override
  String get deviceAiConsentAgree => 'Разрешить и продолжить';

  @override
  String get deviceAiConsentNotNow => 'Не сейчас';

  @override
  String get deviceSummaryCalendar => 'ежедневные сводки событий';

  @override
  String get deviceSummaryContacts =>
      'имена, номера телефонов и адреса эл. почты';

  @override
  String get deviceSummaryHealth =>
      'ежедневные сводки сна, активности, тренировок и пульса из Apple Health — исходные замеры остаются на устройстве, и Casama никогда не записывает данные в Apple Health';

  @override
  String get deviceSummaryPlaces =>
      'время прибытия и ухода из сохранённых мест';

  @override
  String get deviceSummaryAlarms => 'ваши будильники и таймеры';

  @override
  String get deviceSummaryHome =>
      'состояние дома HomeKit и одобряемые вами действия';

  @override
  String get deviceSummaryGeneric => 'выбранные вами данные устройства';

  @override
  String get watchAiConsentTitle => 'Разрешить ИИ-провайдеров?';

  @override
  String get watchAiConsentBody =>
      'Чтобы отвечать, Casama отправляет ваш голос и сообщения в OpenRouter (OpenAI для распознавания речи, DeepSeek для ответов, а также TypeSafe, Perplexity и OpenAI для проверки безопасности) с равной защитой данных и никогда для обучения ИИ. Управляйте в настройках на iPhone.';

  @override
  String get watchAiConsentAgree => 'Разрешить';

  @override
  String get watchAiConsentDecline => 'Отклонить';

  @override
  String get aiConsentTile => 'ИИ-провайдеры';

  @override
  String get aiConsentTileOn =>
      'Разрешено. Данные, которыми вы делитесь с ботами, передаются внешним ИИ-провайдерам для подготовки ответов.';

  @override
  String get aiConsentWithdrawQuestion =>
      'Отключить передачу данных ИИ-провайдерам?';

  @override
  String get aiConsentWithdrawBody =>
      'Без них боты не смогут отвечать. Casama снова спросит вас перед следующей отправкой.';

  @override
  String get aiConsentWithdraw => 'Отключить передачу данных';

  @override
  String get planChanged => 'Тариф изменён';

  @override
  String get purchasesRestored => 'Покупки восстановлены';

  @override
  String get creditsAdded => 'Кредиты добавлены';

  @override
  String get purchasePending =>
      'Ожидаем подтверждения покупки. Как только она пройдёт, всё добавится.';

  @override
  String get purchaseFailed => 'Покупка не прошла — деньги с вас не списались.';

  @override
  String get purchaseVerifyFailed =>
      'Пока не удалось подтвердить покупку. Мы повторим проверку автоматически; если покупка не появится в ближайшее время, нажмите «Восстановить покупки».';

  @override
  String paywallTitleFor(String plan) {
    return 'Расширьте команду с тарифом $plan';
  }

  @override
  String paywallWelcomePlan(String plan) {
    return 'Добро пожаловать на тариф $plan!';
  }

  @override
  String paywallMonthsFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n месяца бесплатно',
      many: '$n месяцев бесплатно',
      few: '$n месяца бесплатно',
      one: '$n месяц бесплатно',
    );
    return '$_temp0';
  }

  @override
  String paywallSwitchTo(String plan) {
    return 'Перейти на $plan';
  }

  @override
  String subscribedThroughStoreNote(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'Вы оформили подписку через App Store. Чтобы сменить тариф, используйте App Store на устройстве, с которого оформляли подписку.',
      'google_play': 'Вы оформили подписку через Google Play. Чтобы сменить тариф, используйте Google Play на устройстве, с которого оформляли подписку.',
      'other': 'Вы оформили подписку через магазин приложений. Чтобы сменить тариф, используйте этот магазин на устройстве, с которого оформляли подписку.',
    });
    return '$_temp0';
  }

  @override
  String get subscribedOnWebNote =>
      'Ваша подписка оформлена в веб-версии. Здесь можно сменить тариф через веб-оплату или управлять подпиской.';

  @override
  String get subscribedOutsideAppNote =>
      'Ваша подписка оплачивается вне этого приложения, поэтому изменить её здесь нельзя.';

  @override
  String get outOfCreditsTitle => 'Кредиты закончились';

  @override
  String get outOfCreditsPaidBody =>
      'Ваши боты на паузе, пока вы не добавите кредиты. Пакеты кредитов из App Store или Google Play бессрочны; пакеты кредитов, купленные в веб-версии, действуют 12 месяцев.';

  @override
  String get outOfCreditsFreeBody =>
      'Улучшите тариф, чтобы получать больше кредитов каждый месяц, больше ботов и больше времени компьютера.';

  @override
  String get addCredits => 'Добавить кредиты';

  @override
  String get seePlansButton => 'Смотреть тарифы';

  @override
  String get paywallAskAdmin =>
      'Менять тариф могут только владельцы и администраторы рабочего пространства. Попросите одного из них улучшить тариф.';

  @override
  String get upgradeToPro => 'Перейти на Pro';

  @override
  String get upgradeToProBody =>
      'Больше ботов, времени компьютера и кредитов каждый месяц.';

  @override
  String get manageTab => 'Управление';

  @override
  String get vitalsCpu => 'ЦП';

  @override
  String get vitalsMemory => 'Память';

  @override
  String get vitalsDisk => 'Диск';

  @override
  String get fixItTitle => 'Что-то работает не так?';

  @override
  String get fixItSubtitle =>
      'Попробуйте по порядку. Каждый следующий шаг действует глубже.';

  @override
  String get fixRestart => 'Перезапустить';

  @override
  String get fixRestartHelp => 'Около 20 секунд · ничего не потеряется';

  @override
  String get fixResetSystem => 'Сбросить систему';

  @override
  String get fixResetSystemHelp => 'Чистая система · ваши файлы останутся';

  @override
  String get fixErase => 'Стереть всё';

  @override
  String get fixEraseHelp => 'Как новый · можно отменить в течение 7 дней';

  @override
  String get fixResetAction => 'Сбросить…';

  @override
  String get fixEraseAction => 'Стереть…';

  @override
  String get computerRestarting => 'Перезапуск…';

  @override
  String get computerRestarted => 'Перезапущен. Все ваши файлы на месте.';

  @override
  String get computerUpdateTitle => 'Доступно обновление';

  @override
  String get computerUpdateBody =>
      'Готовы новые инструменты и исправления. Обновление перезапустит этот компьютер: ваши файлы сохранятся, а открытые окна и программы закроются.';

  @override
  String get computerUpdateBotWorking =>
      'На этом компьютере сейчас работает бот. Обновление прервёт его задачу.';

  @override
  String get computerUpdateNow => 'Обновить сейчас';

  @override
  String get computerUpdateLater => 'Позже';

  @override
  String get computerUpdateConfirmTitle => 'Обновить этот компьютер?';

  @override
  String get computerUpdateMenu => 'Обновить компьютер';

  @override
  String get computerUpdating => 'Обновление…';

  @override
  String get computerUpdated => 'Обновлён. Все ваши файлы на месте.';

  @override
  String get computerUpdateBusyTitle => 'Команда ещё выполняется';

  @override
  String get computerUpdateBusyBody =>
      'Обновление сейчас прервёт её. Дождитесь завершения или обновите всё равно.';

  @override
  String get computerUpdateAnyway => 'Всё равно обновить';

  @override
  String resetSheetTitle(String name) {
    return 'Сброс «$name»';
  }

  @override
  String resetSheetBusy(String bots) {
    return '$bots не смогут пользоваться им около минуты.';
  }

  @override
  String get resetSheetBusyNone => 'Им нельзя будет пользоваться около минуты.';

  @override
  String get resetOptionSystem => 'Сбросить систему, сохранить мои файлы';

  @override
  String get resetOptionSystemHelp =>
      'Чинит сбитые установки, настройки и зависшие программы.';

  @override
  String get resetOptionErase => 'Стереть всё';

  @override
  String get resetOptionEraseHelp => 'Откат к совершенно новому компьютеру.';

  @override
  String get resetKept => 'Сохранится';

  @override
  String get resetRemoved => 'Удалится';

  @override
  String get resetKeptFiles => 'Ваши файлы в папке workspace';

  @override
  String get resetKeptSettings => 'Имя, настройки и боты';

  @override
  String get resetKeptRestorePoints => 'Точки восстановления';

  @override
  String get resetRemovedApps => 'Установленные вами приложения и инструменты';

  @override
  String get resetRemovedPrograms => 'Запущенные программы';

  @override
  String get resetRemovedCaches => 'Кэш и настройки домашней папки';

  @override
  String get resetRemovedFiles => 'Все файлы, включая папку workspace';

  @override
  String get resetSavePoint => 'Сначала сохранить точку восстановления';

  @override
  String get resetSavePointHelp =>
      'Чтобы можно было всё отменить в течение 7 дней';

  @override
  String eraseTypeName(String name) {
    return 'Для подтверждения введите $name';
  }

  @override
  String get resetConfirmSystem => 'Сбросить систему';

  @override
  String get resetConfirmErase => 'Стереть всё';

  @override
  String get resetStepSaving => 'Сохраняем точку восстановления';

  @override
  String get resetStepWipingSystem => 'Удаляем приложения и настройки';

  @override
  String get resetStepWipingErase => 'Стираем все файлы';

  @override
  String get resetStepRestarting => 'Запускаем чистую систему';

  @override
  String resettingStatus(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Сброс… $stepString из $totalString';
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

    return 'Удаление… $stepString из $totalString';
  }

  @override
  String get resetLeaveHint =>
      'Можете закрыть этот экран — процесс продолжится сам.';

  @override
  String get resetDone => 'Чистая система готова';

  @override
  String get eraseDone => 'Компьютер очищен';

  @override
  String get resetFailed => 'Сброс не завершился';

  @override
  String get resetUndoHint =>
      'Отмена вернёт всё как было. Точка восстановления хранится 7 дней.';

  @override
  String get restoredPrevious => 'Всё возвращено как было';

  @override
  String get usageThisMonth => 'В этом месяце';

  @override
  String usageDuration(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$hoursString ч $minutesString мин';
  }

  @override
  String get usageCostNote =>
      'Списывается только пока он включён. В спящем режиме — бесплатно.';

  @override
  String get usageNone => 'В этом месяце ещё не использовался';

  @override
  String get sleepTimerTitle => 'Засыпает через';

  @override
  String sleepTimerMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString мин';
  }

  @override
  String get sleepTimerHour => '1 час';

  @override
  String get sleepTimerHelp =>
      'Никогда не засыпает, пока работает бот или экран используете вы. Более долгое ожидание держит компьютер включённым дольше и стоит дороже.';

  @override
  String sleepTimerSaved(String label) {
    return 'Засыпает через $label бездействия';
  }

  @override
  String get storageTitle => 'Хранилище';

  @override
  String storageOf(String total) {
    return 'из $total';
  }

  @override
  String get storageFiles => 'Ваши файлы';

  @override
  String get storageApps => 'Приложения и инструменты';

  @override
  String get storageCaches => 'Кэш';

  @override
  String get storageBrowser => 'Браузер';

  @override
  String get storageOther => 'Другое';

  @override
  String get storageFree => 'Свободно';

  @override
  String storageFreeUp(String size) {
    return 'Освободить $size';
  }

  @override
  String get storageNothingToClean => 'Кэш уже пуст';

  @override
  String storageFreed(String size) {
    return 'Освобождено $size';
  }

  @override
  String get storageAsleep =>
      'Разбудите компьютер, чтобы увидеть, что занимает место.';

  @override
  String get processesTitle => 'Запущено сейчас';

  @override
  String get processesNone => 'Кроме самого компьютера ничего не запущено.';

  @override
  String get processesAsleep => 'Пока он спит, ничего не работает.';

  @override
  String get processStop => 'Остановить';

  @override
  String processStopTitle(String name) {
    return 'Остановить «$name»?';
  }

  @override
  String get processStopMessage => 'Всё несохранённое будет потеряно.';

  @override
  String processStopped(String name) {
    return 'Остановлено: $name';
  }

  @override
  String processLine(String duration, String cpu, String memory) {
    return '$duration · $cpu % ЦП · $memory';
  }

  @override
  String get usedByTitle => 'Используется ботами';

  @override
  String get usedByNone => 'Ни один бот ещё не использует этот компьютер.';

  @override
  String botLastActive(String when) {
    return 'Активен: $when';
  }

  @override
  String get botNeverActive => 'Ещё не запускался';

  @override
  String get restorePointsTitle => 'Точки восстановления';

  @override
  String get restorePointsNone =>
      'Пока нет. Боты сохраняют их перед рискованными изменениями.';

  @override
  String get restorePointSaveNow => 'Сохранить точку восстановления сейчас';

  @override
  String get restorePointSaveTitle => 'Сохранить точку восстановления';

  @override
  String get restorePointDefaultLabel => 'Сохранено вручную';

  @override
  String get restorePointSaved => 'Точка восстановления сохранена';

  @override
  String restorePointsShowAll(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Показать все ($nString)';
  }

  @override
  String get historyTitle => 'История';

  @override
  String get historyNone => 'Пока ничего не происходило.';

  @override
  String get historyStarted => 'Проснулся';

  @override
  String get historySlept => 'Уснул';

  @override
  String get historySleptIdle => 'Уснул (без активности)';

  @override
  String get historyRestarted => 'Перезапущен';

  @override
  String get historyReset => 'Сброс системы';

  @override
  String get historyErased => 'Всё стёрто';

  @override
  String get historyCheckpointCreated => 'Сохранена точка восстановления';

  @override
  String get historyCheckpointRestored => 'Восстановлена точка восстановления';

  @override
  String historyStorageCleaned(String size) {
    return 'Освобождено $size';
  }

  @override
  String get historyStorageCleanedPlain => 'Освобождено место';

  @override
  String historyProcessStopped(String name) {
    return 'Остановлен процесс $name';
  }

  @override
  String get historyUpdated => 'Настройки изменены';

  @override
  String get historyYou => 'вы';

  @override
  String get yourDataTitle => 'Ваши данные';

  @override
  String get downloadAllFiles => 'Скачать все файлы';

  @override
  String get downloadAllFilesHelp => 'Архив .zip со всем из папки workspace';

  @override
  String get downloadNothing => 'Файлов для скачивания пока нет.';

  @override
  String get deleteComputerHelp => 'Удаляет его и его точки восстановления';

  @override
  String get manageComputer => 'Управление';

  @override
  String get restartComputer => 'Перезапустить';

  @override
  String get resetComputerMenu => 'Сброс…';

  @override
  String get moreFixes => 'Ещё варианты';

  @override
  String durationMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString мин';
  }

  @override
  String durationHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString ч';
  }

  @override
  String durationDays(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString дн.';
  }

  @override
  String get remoteUpdateTitle => 'Пора обновить Casama';

  @override
  String get remoteUpdateBody =>
      'Эта версия Casama больше не поддерживается. Обновите её, чтобы продолжить.';

  @override
  String get remoteUpdateNoLink =>
      'Эта версия Casama больше не поддерживается. Обновите её там, откуда устанавливали.';

  @override
  String get remoteMaintenanceTitle => 'На Casama идут технические работы';

  @override
  String get openLink => 'Открыть';

  @override
  String get routineIdeas => 'Идеи';

  @override
  String get routineIdeasHelp => 'Начните с идеи, а потом меняйте что угодно.';

  @override
  String get pluginDirectory => 'Проверенные плагины';

  @override
  String get pluginDirectoryHelp =>
      'Проверено Casama и закреплено на проверенной версии.';

  @override
  String get pluginOrPaste => 'Или добавьте по ссылке на GitHub';

  @override
  String byAuthor(String name) {
    return 'Автор: $name';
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
  String get paywallBillingPeriod => 'Период оплаты';

  @override
  String get paywallNotSoldTitle => 'На этом сервере нет тарифов';

  @override
  String get paywallNotSoldBody =>
      'Этот сервер не продаёт тарифы, поэтому улучшать здесь нечего.';

  @override
  String get paywallPlansFailedTitle => 'Тарифы не загрузились';

  @override
  String get paywallPlansFailedBody =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String paywallStoreEmptyTitle(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'App Store не показывает тарифы',
      'google_play': 'Google Play не показывает тарифы',
      'other': 'Магазин не показывает тарифы',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreEmptyBody(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'Убедитесь, что вы вошли в App Store на этом устройстве, и попробуйте ещё раз.',
      'google_play': 'Убедитесь, что вы вошли в Google Play на этом устройстве, и попробуйте ещё раз.',
      'other': 'Убедитесь, что вы вошли в магазин приложений на этом устройстве, и попробуйте ещё раз.',
    });
    return '$_temp0';
  }

  @override
  String paywallSaveUpTo(int pct) {
    return 'Скидка до $pct %';
  }

  @override
  String get paywallMostPopular => 'Популярный выбор';

  @override
  String get paywallTaglinePlus => 'Для вас и нескольких ботов';

  @override
  String get paywallTaglinePro => 'Для занятых ботов и небольшой команды';

  @override
  String get paywallTaglineMax =>
      'Для команд, у которых боты работают весь день';

  @override
  String get paywallPerMonthShort => '/мес.';

  @override
  String paywallBilledYearly(String price) {
    return '$price при оплате за год';
  }

  @override
  String paywallWorksOutTo(String price) {
    return 'Выходит $price/мес.';
  }

  @override
  String get paywallBilledMonthly => 'Оплата раз в месяц';

  @override
  String get paywallBilledWeekly => 'Оплата раз в неделю';

  @override
  String get paywallPerWeekShort => '/нед.';

  @override
  String paywallPerWeekWorksOut(String price) {
    return 'Это $price в неделю';
  }

  @override
  String get paywallBilledYearlyPlain => 'Оплата раз в год';

  @override
  String get paywallPerYearShort => '/год';

  @override
  String paywallStartTrial(int n) {
    return 'Начать $n-дневный бесплатный пробный период';
  }

  @override
  String paywallGetPlan(String plan) {
    return 'Подписаться на $plan';
  }

  @override
  String paywallPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека',
      many: '$count человек',
      few: '$count человека',
      one: '$count человек',
    );
    return '$_temp0';
  }

  @override
  String paywallFactHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString ч компьютера';
  }

  @override
  String paywallFactRuns(int runs, String credits) {
    final intl.NumberFormat runsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runsString = runsNumberFormat.format(runs);

    return 'Около $runsString ответов в месяц ($credits)';
  }

  @override
  String get billingChangePlan => 'Сменить тариф';

  @override
  String get billingChangePlanBody =>
      'Сравните все тарифы, помесячно или за год.';

  @override
  String paywallWhatYouGet(String plan) {
    return 'Что даёт тариф $plan';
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
  String get updatesRow => 'Обновления';

  @override
  String get updatesRowSubtitle => 'Новости из вашего рабочего пространства';

  @override
  String get updatesEmpty => 'Обновлений пока нет';

  @override
  String get updatesEmptyHelp =>
      'Здесь появляются уведомления рабочего пространства и новые страницы. Сообщения от ботов — в их чатах.';

  @override
  String chatsNeedsYou(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дела ждут вас',
      many: '$n дел ждут вас',
      few: '$n дела ждут вас',
      one: '$n дело ждёт вас',
    );
    return '$_temp0';
  }

  @override
  String suggestionInTopic(String title) {
    return 'В работе: $title';
  }

  @override
  String suggestionClosed(String title) {
    return 'Не сейчас: $title';
  }

  @override
  String openTopic(String title) {
    return 'Открыть «$title»';
  }

  @override
  String get newTopic => 'Новая тема';

  @override
  String get topics => 'Темы';

  @override
  String get olderTopics => 'Старые';

  @override
  String get generalChat => 'Общее';

  @override
  String get allTopics => 'Все темы';

  @override
  String get cardSecrets => 'Секреты';

  @override
  String get cardApproval => 'Одобрение';

  @override
  String get cardTakeover => 'Взять управление';

  @override
  String get cardDevice => 'Доступ к устройству';

  @override
  String get cardSuggestion => 'Предложение';

  @override
  String get formBack => 'Назад';

  @override
  String get formNext => 'Далее';

  @override
  String get formSkip => 'Пропустить';

  @override
  String formStep(int n, int total) {
    return 'Вопрос $n из $total';
  }

  @override
  String get cardSuggestions => 'Предложения';

  @override
  String suggestionsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Нашлось $n дела, на которые стоит взглянуть',
      many: 'Нашлось $n дел, на которые стоит взглянуть',
      few: 'Нашлись $n дела, на которые стоит взглянуть',
      one: 'Нашлось $n дело, на которое стоит взглянуть',
    );
    return '$_temp0';
  }

  @override
  String suggestionStarted(String when) {
    return 'Запущено: $when';
  }

  @override
  String get suggestionStartedPlain => 'Запущено';

  @override
  String get suggestionPutAway => 'Убрать';

  @override
  String get suggestionExpired => 'Истекло';

  @override
  String suggestionExpiredTitle(String title) {
    return 'Истекло: $title';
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
      other: 'Истекает через $nString минуты',
      many: 'Истекает через $nString минут',
      few: 'Истекает через $nString минуты',
      one: 'Истекает через $nString минуту',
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
      other: 'Истекает через $nString часа',
      many: 'Истекает через $nString часов',
      few: 'Истекает через $nString часа',
      one: 'Истекает через $nString час',
    );
    return '$_temp0';
  }

  @override
  String suggestionsHandled(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Обработано $n предложения',
      many: 'Обработано $n предложений',
      few: 'Обработано $n предложения',
      one: 'Обработано $n предложение',
    );
    return '$_temp0';
  }

  @override
  String get casamaLink => 'Casama Link';

  @override
  String get linkRow => 'Использовать этот сервер с телефона';

  @override
  String get linkIntro =>
      'Выдайте этому серверу адрес, по которому телефон сможет подключаться отовсюду. Без домена и настройки роутера.';

  @override
  String get linkIntroDetails =>
      'Это свяжет сервер с бесплатным аккаунтом Casama Cloud. Трафик с телефона пойдёт через Cloudflare напрямую к этому компьютеру, минуя серверы Casama.';

  @override
  String get linkTurnOn => 'Открыть на телефоне';

  @override
  String get linkSignupsNote =>
      'Пока функция включена, новые регистрации закрыты. Войти смогут только те, у кого уже есть аккаунт.';

  @override
  String get linkStepSignIn => 'Привязать этот сервер';

  @override
  String get linkSignInBody =>
      'Одобрите этот код на странице, которая только что открылась в браузере. Убедитесь, что код на ней совпадает.';

  @override
  String get linkSignInOpen => 'Снова открыть страницу';

  @override
  String get linkStepAddress => 'Получить адрес';

  @override
  String get linkStepRestart => 'Перезапустить сервер';

  @override
  String get linkStepConnect => 'Подключить';

  @override
  String get linkStateOnline => 'В сети';

  @override
  String get linkStateStarting => 'Запускается';

  @override
  String get linkStateOffline => 'Не в сети';

  @override
  String get linkStateAttention => 'Требует внимания';

  @override
  String get linkStateOff => 'Выкл.';

  @override
  String get linkAddress => 'Адрес';

  @override
  String get linkLocalAddress => 'На этом компьютере';

  @override
  String get linkShowCode => 'Показать код входа';

  @override
  String get linkCheck => 'Проверить снова';

  @override
  String get linkTurnOff => 'Выключить';

  @override
  String get linkTurnOffConfirm =>
      'Отключить удалённый доступ? Адрес перестанет работать, и телефоны потеряют связь с сервером, пока вы не включите его снова. При повторном включении адрес сохранится.';

  @override
  String get linkTurningOff => 'Выключение';

  @override
  String get linkNeedsOwner =>
      'Включить это может только владелец этого сервера.';

  @override
  String get linkTwoStepTip =>
      'Теперь этот сервер доступен из интернета. Включите двухэтапный вход, чтобы одного пароля было недостаточно.';

  @override
  String get linkProblemNotLinked =>
      'Этот сервер не привязан к Casama Cloud. Включите снова, чтобы привязать.';

  @override
  String get linkProblemCloudUnreachable =>
      'Casama Cloud сейчас недоступен. Если адрес уже работал, он продолжает работать.';

  @override
  String get linkProblemKeyRejected =>
      'Casama Cloud больше не принимает ключ этого сервера. Включите снова, чтобы привязать.';

  @override
  String get linkProblemSuspended =>
      'Casama Cloud отключил удалённый доступ для этого сервера.';

  @override
  String get linkProblemRemoved =>
      'Этот сервер удалили из рабочего пространства в Casama Cloud. Включите его снова, чтобы привязать.';

  @override
  String get linkProblemPlanLimit =>
      'Ваш тариф Casama Cloud позволяет подключить меньше серверов. Удалите один из них или улучшите тариф.';

  @override
  String get linkProblemUnknownServer =>
      'У Casama Cloud больше нет адреса для этого сервера. Включите снова.';

  @override
  String get linkProblemAddressChanged =>
      'Адрес этого сервера изменился. Включите снова, чтобы использовать новый.';

  @override
  String get connectProblemConnectorMissing =>
      'Коннектор не запущен. Убедитесь, что Docker работает, и проверьте ещё раз.';

  @override
  String get connectProblemConnectorBlocked =>
      'Эта сеть блокирует подключение. Обычно причина в VPN или строгом фаерволе (исходящий порт 7844).';

  @override
  String get linkProblemAddressUnanswered =>
      'Всё подключено, но адрес пока не отвечает. Новому адресу может понадобиться минута.';

  @override
  String get linkServers => 'Связанные серверы';

  @override
  String linkServersHelp(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Ваш тариф подключает $limit сервера.',
      many: 'Ваш тариф подключает $limit серверов.',
      few: 'Ваш тариф подключает $limit сервера.',
      one: 'Ваш тариф подключает $limit сервер.',
    );
    return '$_temp0';
  }

  @override
  String get linkServersNone =>
      'Связанных серверов пока нет. На своём сервере откройте «Настройки», затем «Casama Link».';

  @override
  String linkServerRemoveConfirm(String name) {
    return 'Удалить «$name»? Его адрес перестанет работать. Позже сервер можно будет привязать снова.';
  }

  @override
  String get linkStatusActive => 'Есть адрес';

  @override
  String get linkStatusParked => 'Давно не в сети';

  @override
  String get linkStatusSuspended => 'Приостановлен';

  @override
  String get pairDevice => 'Войти на другом устройстве';

  @override
  String get pairDeviceRow => 'Показать код для сканирования телефоном';

  @override
  String get otherDevicesTitle => 'Установить Casama на другие устройства';

  @override
  String get otherDevicesRowApple =>
      'iPhone, iPad, Mac, Apple Watch, Safari и веб-версия';

  @override
  String get otherDevicesRowAll =>
      'Телефон, часы, компьютер, браузер и веб-версия';

  @override
  String get otherDevicesIntro =>
      'Ваши чаты, боты, одобрения и библиотека синхронизируются на всех устройствах.';

  @override
  String get otherDevicesScanQr =>
      'Сканируйте телефоном, чтобы открыть casama.ai/download';

  @override
  String get otherDevicesAllDownloads => 'Все загрузки';

  @override
  String get otherDevicesItemMacTitle => 'Mac';

  @override
  String get otherDevicesItemMacSubtitle =>
      'Нативное приложение Mac для компьютера';

  @override
  String get otherDevicesItemIosTitle => 'iPhone и iPad';

  @override
  String get otherDevicesItemIosSubtitle => 'Чаты, звонки и одобрения в пути';

  @override
  String get otherDevicesItemIosWatchTitle => 'iPhone, iPad и Apple Watch';

  @override
  String get otherDevicesItemIosAppStoreSubtitle => 'Доступно в App Store';

  @override
  String get otherDevicesItemIosDownloadSubtitle =>
      'Доступно на casama.ai/download';

  @override
  String get otherDevicesItemIosMacTitle => 'iPhone, iPad и Mac';

  @override
  String get otherDevicesItemIosMacSubtitle =>
      'Приложения для телефона, часов и Mac';

  @override
  String get otherDevicesItemAppleWatchTitle => 'Apple Watch';

  @override
  String get otherDevicesItemAppleWatchSubtitle =>
      'Голосовые вопросы, одобрения и расширения на запястье';

  @override
  String get otherDevicesItemSafariTitle => 'Расширение для Safari';

  @override
  String get otherDevicesItemSafariSubtitle =>
      'Спрашивайте про любую вкладку прямо в Safari';

  @override
  String get otherDevicesItemWebTitle => 'Веб-приложение';

  @override
  String get otherDevicesItemWebSubtitle =>
      'Откройте рабочее пространство на app.casama.ai';

  @override
  String get otherDevicesItemWearOsTitle => 'Часы Wear OS';

  @override
  String get otherDevicesItemWearOsSubtitle =>
      'Голос, карточки и одобрения на запястье';

  @override
  String get otherDevicesItemAndroidTitle => 'Android и Wear OS';

  @override
  String get otherDevicesItemAndroidSubtitle =>
      'Телефон, планшет и часы в Google Play';

  @override
  String get otherDevicesItemWindowsTitle => 'Windows';

  @override
  String get otherDevicesItemWindowsSubtitle =>
      'Скачайте Casama из Microsoft Store';

  @override
  String get otherDevicesItemLinuxTitle => 'Linux';

  @override
  String get otherDevicesItemLinuxSubtitle => 'AppImage, tarball и Snap';

  @override
  String get otherDevicesItemChromeTitle => 'Расширение для Chrome';

  @override
  String get otherDevicesItemChromeSubtitle =>
      'Боковая панель для Chrome, Brave, Arc и Vivaldi';

  @override
  String get otherDevicesItemEdgeTitle => 'Расширение для Edge';

  @override
  String get otherDevicesItemEdgeSubtitle =>
      'Спрашивайте про любую вкладку прямо из Edge';

  @override
  String get otherDevicesItemEdgeFirefoxTitle =>
      'Расширения для Edge и Firefox';

  @override
  String get otherDevicesItemEdgeFirefoxSubtitle =>
      'Доступно в Edge Add-ons и Firefox Add-ons';

  @override
  String get otherDevicesItemFirefoxTitle => 'Дополнение для Firefox';

  @override
  String get otherDevicesItemFirefoxSubtitle =>
      'Боковая панель для Firefox на компьютере и Android';

  @override
  String get webGetAppRailLabel => 'Скачать приложение';

  @override
  String get webGetAppSidebarMac => 'Скачать приложение для Mac';

  @override
  String get webGetAppSidebarWindows => 'Скачать приложение для Windows';

  @override
  String get webGetAppSidebarLinux => 'Скачать приложение для Linux';

  @override
  String webGetAppSheetTitle(String os) {
    return 'Скачать Casama для $os';
  }

  @override
  String get webGetAppSheetSubtitle =>
      'Те же боты, чаты, файлы и сценарии — быстрее и всегда под рукой.';

  @override
  String get webGetAppPerkDock =>
      'Живёт в Dock и присылает системные уведомления';

  @override
  String get webGetAppPerkBrowser => 'Быстрый офлайн-кэш и встроенный браузер';

  @override
  String get webGetAppPerkComputer =>
      'Подключите свой компьютер или разверните сервер в один клик';

  @override
  String get webGetAppDownloadMac => 'Скачать для Mac';

  @override
  String get webGetAppDownloadWindows => 'Скачать из Microsoft Store';

  @override
  String get webGetAppDownloadLinux => 'Скачать для Linux';

  @override
  String get webGetAppDownloadAndroid => 'Скачать в Google Play';

  @override
  String get webGetAppDownloadIosStore => 'Скачать в App Store';

  @override
  String get webGetAppDownloadIosBeta =>
      'Присоединиться к бета-версии для iPhone (TestFlight)';

  @override
  String get webGetAppSecondaryHomebrew => 'Или установить через Homebrew';

  @override
  String get webGetAppSecondaryWindowsInstaller => 'Прямой установщик';

  @override
  String get webGetAppSecondarySnap => 'Установить из Snap Store';

  @override
  String get webGetAppPhoneQrTitle => 'И на телефоне';

  @override
  String get webGetAppPhoneQrBody =>
      'Отсканируйте код, чтобы установить Casama на Android или iPhone и одобрять шаги одним касанием.';

  @override
  String get webGetAppAllPlatforms =>
      'Все устройства и расширения для браузеров';

  @override
  String get webGetAppHideSidebar => 'Скрыть из боковой панели';

  @override
  String webNativeCardTitle(String os) {
    return 'Скачать Casama для $os';
  }

  @override
  String get webNativeCardDesktopBody =>
      'Системные уведомления, доступ из Dock, быстрая работа офлайн и встроенный браузер.';

  @override
  String get webNativeCardMobileBody =>
      'Push-уведомления об утренних сводках, одобрения в одно касание и голосовые звонки.';

  @override
  String webNativeCardPrimary(String os) {
    return 'Скачать приложение для $os';
  }

  @override
  String get webNativeCardAllDevices => 'Все устройства';

  @override
  String get webOpenInAppLabel => 'Открыть в приложении Casama';

  @override
  String webNotificationsNativeFallback(String os) {
    return 'Или скачайте Casama для $os, чтобы получать надёжные уведомления';
  }

  @override
  String get pairDeviceHelp =>
      'Отсканируйте камерой телефона. Или в Casama на телефоне: «Войти → Сканировать код».';

  @override
  String get pairDeviceWarning =>
      'Любой, кто отсканирует код, войдёт в ваш аккаунт. Код одноразовый и действует несколько минут.';

  @override
  String pairDeviceServer(String host) {
    return 'Вход на $host';
  }

  @override
  String get pairDeviceNewCode => 'Новый код';

  @override
  String get pairDeviceExpired => 'Срок кода истёк.';

  @override
  String get pairDeviceNotReachable =>
      'Этот сервер отвечает только на этом компьютере, поэтому телефон пока не сможет к нему подключиться.';

  @override
  String get pairDeviceNotReachableOther =>
      'Адрес этого сервера работает только в его сети. Попросите администратора дать внешний адрес.';

  @override
  String get pairDeviceCopyLink => 'Копировать ссылку';

  @override
  String get pairDeviceLinkCopied =>
      'Ссылка скопирована. Вставьте её в Casama для Chrome или на другом устройстве.';

  @override
  String get pairDeviceConnectChrome => 'Подключить Chrome';

  @override
  String get pairDeviceChromeDone => 'Вход в Casama для Chrome выполнен.';

  @override
  String get pairDeviceChromeFinish =>
      'Завершите вход в открывшейся вкладке Casama для Chrome.';

  @override
  String get pairDeviceChromeMissing =>
      'Casama для Chrome не установлена в этом браузере.';

  @override
  String pairDeviceChromeFailed(String error) {
    return 'Не удалось войти в Casama для Chrome. $error';
  }

  @override
  String get scanToSignIn => 'Сканировать код с компьютера';

  @override
  String get scanToSignInTitle => 'Отсканируйте код';

  @override
  String get scanToSignInHelp =>
      'На компьютере, где вы уже вошли, откройте «Настройки → Войти на другом устройстве».';

  @override
  String pairSignInTo(String host) {
    return 'Войти на $host?';
  }

  @override
  String get pairSignInBody =>
      'Этот код выполнит вход на устройстве в показавший его аккаунт.';

  @override
  String pairSwitchServerBody(String current, String host) {
    return 'Сейчас на этом устройстве используется $current. Вход на $host переключит его туда.';
  }

  @override
  String get pairSigningIn => 'Вход';

  @override
  String get pairCodeInvalid =>
      'Этот код больше недействителен. Покажите новый и отсканируйте ещё раз.';

  @override
  String get pairLinkInvalid => 'Это не код входа Casama.';

  @override
  String get linkServerTitle => 'Привязать сервер';

  @override
  String linkServerBody(String name) {
    return '$name запрашивает подключение к вашему аккаунту Casama Cloud.';
  }

  @override
  String get linkServerCode => 'Код на сервере';

  @override
  String get linkServerCheck =>
      'Привязывайте, только если сами запустили это на своём сервере и на нём показан этот же код.';

  @override
  String get linkServerWhat =>
      'Сервер получит публичный адрес и сможет отправлять вам уведомления. Тратить ваши кредиты он не сможет.';

  @override
  String get linkServerApprove => 'Привязать';

  @override
  String get linkServerDone => 'Привязано';

  @override
  String linkServerDoneBody(String name) {
    return 'Вернитесь в $name. Он продолжит сам.';
  }

  @override
  String get linkServerInvalid =>
      'Этот код больше недействителен. Начните заново на своём сервере.';

  @override
  String get linkServerEnterCode => 'Код, который показывает ваш сервер';

  @override
  String get linkServerFind => 'Найти';

  @override
  String get linkServerNeedAdmin =>
      'Привязывать сервер могут только владельцы и администраторы рабочего пространства.';

  @override
  String get localDockerStopped =>
      'Docker не запущен, поэтому ваш сервер остановлен';

  @override
  String get localDockerStoppedBody =>
      'Ваш сервер Casama работает в Docker на этом компьютере. Откройте Docker — когда сервер запустится (это может занять минуту), Casama переподключится сама.';

  @override
  String get serverOfflineTitle => 'Ваш сервер не в сети';

  @override
  String get serverOfflineBody =>
      'Включён ли компьютер, на котором он работает? Подключение восстановится само.';

  @override
  String get signUpsClosed =>
      'Этот сервер не принимает новые аккаунты. Войдите в уже существующий здесь аккаунт.';

  @override
  String get signUpsByInvitation =>
      'Регистрация здесь по приглашению. Используйте адрес эл. почты, на который вас пригласили.';

  @override
  String get linkPrivateNotifications => 'Приватные уведомления';

  @override
  String get linkPrivateNotificationsHelp =>
      'Уведомления идут на телефон через Casama Cloud. Если эта настройка включена, в них нет текста — только «Новое событие», а детали приложение загружает с этого сервера.';

  @override
  String get linkInvites => 'Разрешить регистрацию приглашённым';

  @override
  String get linkInvitesHelp =>
      'Выкл.: никто не может создать новый аккаунт. Вкл.: могут те, кого вы пригласили по эл. почте. Изменение перезапустит сервер.';

  @override
  String get stayAwakeTitle => 'Не давать компьютеру засыпать';

  @override
  String get stayAwakeOff => 'Выкл.';

  @override
  String get stayAwakePluggedIn => 'От сети';

  @override
  String get stayAwakeLidClosed => 'Крышка закрыта';

  @override
  String get stayAwakeHelpOff =>
      'Боты и ваш телефон могут подключаться к этому компьютеру, только пока он не спит. «От сети» не даёт ему засыпать самому, а «Крышка закрыта» оставляет его в работе и при закрытой крышке.';

  @override
  String get stayAwakeNotNeeded =>
      'Запускается, когда включено «Использовать этот компьютер для ботов» или ваш сервер Casama.';

  @override
  String get stayAwakeHoldingPlugged =>
      'Вкл.: компьютер не уснёт, пока подключён к питанию. Экран всё равно может погаснуть.';

  @override
  String get stayAwakeHoldingLid =>
      'Вкл.: компьютер продолжает работать при закрытой крышке, пока подключён к питанию. Отключите питание, и он уснёт как обычно. Поставьте его туда, где он будет охлаждаться.';

  @override
  String get stayAwakePaused =>
      'Приостановлено при работе от батареи. Продолжится, когда вы подключите питание.';

  @override
  String get stayAwakeNeedsApproval =>
      'Чтобы компьютер работал при закрытой крышке, разрешите Casama в разделе «Системные настройки» → «Основные» → «Объекты входа». До тех пор он не спит только при открытой крышке.';

  @override
  String get stayAwakeOpenLoginItems => 'Открыть «Объекты входа»';

  @override
  String get stayAwakeHelperMissing =>
      'Эта копия Casama не может работать при закрытой крышке. Для этого используйте версию, скачанную с casama.ai. При открытой крышке компьютер не спит.';

  @override
  String get stayAwakeFailed =>
      'Не удалось изменить настройки сна этого компьютера, поэтому он всё равно может уснуть.';

  @override
  String get linkLiveView => 'Живой экран вне дома';

  @override
  String get linkLiveViewIncluded =>
      'Включено в ваш тариф. Вне этого компьютера экран бота транслируется вживую через ретранслятор Casama Cloud.';

  @override
  String get linkLiveViewPlan =>
      'Доступно с тарифа Plus на Casama Cloud. Вне этого компьютера экран бота обновляется примерно раз в секунду. На этом компьютере он всегда в реальном времени.';

  @override
  String get liveAwayNeedsPlan =>
      'Вне компьютера сервера живое видео доступно с тарифа Plus на Casama Cloud. До тех пор экран обновляется примерно раз в секунду.';

  @override
  String get chatShareExport => 'Поделиться или экспортировать';

  @override
  String get chatShareExportHelp =>
      'Сохранить этот чат как файл или создать ссылку только для чтения.';

  @override
  String get chatExportMarkdown => 'Экспорт в Markdown';

  @override
  String get chatExportMarkdownHelp =>
      'Текстовый файл, который легко открыть где угодно';

  @override
  String get chatExportJson => 'Экспорт в JSON';

  @override
  String get chatExportJsonHelp => 'Для других приложений и скриптов';

  @override
  String get chatShareLink => 'Ссылка только для чтения';

  @override
  String get chatShareLinkHelp =>
      'Любой, у кого есть ссылка, сможет читать этот чат';

  @override
  String get chatStopSharing => 'Закрыть доступ по ссылке';

  @override
  String get chatStopSharingHelp => 'Ссылка перестанет работать';

  @override
  String get chatMakePublicTitle => 'Поделиться этим чатом по ссылке?';

  @override
  String get chatMakePublicBody =>
      'Любой с этой ссылкой сможет читать чат так же, как видите его вы. Прикреплённые файлы показаны только по названию и не передаются. Доступ можно закрыть в любой момент.';

  @override
  String get chatMakePublic => 'Создать ссылку';

  @override
  String get chatLinkTitle => 'Ссылка только для чтения';

  @override
  String get chatLinkBody =>
      'Скопировано. Ссылка не индексируется поисковиками. Создание новой ссылки отключит эту.';

  @override
  String get chatSharingStopped => 'Ссылка больше не работает';

  @override
  String get creationDuplicate => 'Дублировать';

  @override
  String creationDuplicated(String title) {
    return 'Создана копия: «$title»';
  }

  @override
  String get slackInstall => 'Добавить в Slack';

  @override
  String slackInstallHelp(String bot) {
    return 'Подключите рабочее пространство Slack в один шаг. $bot будет отвечать там на @упоминания и личные сообщения.';
  }

  @override
  String get slackInstallFinish =>
      'Завершите настройку в Slack и вернитесь сюда.';

  @override
  String get helpAndSupport => 'Помощь и поддержка';

  @override
  String get helpAndSupportRow =>
      'Спросить Справку Casama, написать нам, руководства';

  @override
  String get casamaHelp => 'Справка Casama';

  @override
  String get casamaHelpPitch =>
      'Мгновенные ответы из руководств и по вашему аккаунту. Живой человек на расстоянии одного нажатия.';

  @override
  String get supportIntro =>
      'Вопросы, проблема с покупкой или что-то не работает? Напишите нам.';

  @override
  String supportSelfHosted(String host) {
    return 'Ваше рабочее пространство работает на $host. По вопросам входа, аккаунтов и тарифов обратитесь к владельцу этого сервера. Мы можем помочь с самим приложением.';
  }

  @override
  String get supportTalkToPerson => 'Поговорить с человеком';

  @override
  String get contactSupport => 'Связаться с поддержкой';

  @override
  String contactSupportRow(String email) {
    return 'Напишите нашей команде на $email';
  }

  @override
  String get sendFeedback => 'Оставить отзыв';

  @override
  String get sendFeedbackRow =>
      'Идеи, что нравится и что мешает. Мы читаем всё.';

  @override
  String get feedbackHelp =>
      'Расскажите, чего вам не хватает в Casama, что нравится или что пошло не так.';

  @override
  String get feedbackKindPrompt => 'О чём отзыв?';

  @override
  String get feedbackKindIdea => 'Идея';

  @override
  String get feedbackKindLike => 'Нравится';

  @override
  String get feedbackKindDislike => 'Не нравится';

  @override
  String get feedbackKindConfusing => 'Непонятно';

  @override
  String get feedbackMessageLabel => 'Ваш отзыв';

  @override
  String get feedbackMessageHint =>
      'Например: хотелось бы закреплять чат наверху.';

  @override
  String get feedbackContactOk => 'Со мной можно связаться по этому вопросу';

  @override
  String get feedbackContactOkHelp =>
      'Мы можем написать на почту, чтобы уточнить детали или сообщить о результате.';

  @override
  String get feedbackNote =>
      'Вместе с отзывом отправляются версия приложения и ваш тариф. Если проблема с аккаунтом или покупкой, обратитесь в поддержку.';

  @override
  String get feedbackThanks => 'Спасибо! Мы читаем каждый отзыв.';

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
  String get supportIdeasBoard => 'Доска идей';

  @override
  String get supportIdeasBoardHelp =>
      'Смотрите, о чём просят другие, и голосуйте за нужные функции';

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
      'Расскажите, что произошло. Мы ответим по эл. почте.';

  @override
  String get contactSupportHelpMail =>
      'Расскажите, что произошло. Откроется ваше почтовое приложение с заполненными деталями.';

  @override
  String get supportSend => 'Отправить';

  @override
  String get supportWriteEmail => 'Открыть почту';

  @override
  String get supportTopicPrompt => 'О чём вопрос?';

  @override
  String get supportTopicBilling => 'Оплата и покупки';

  @override
  String get supportTopicBroken => 'Что-то не работает';

  @override
  String get supportTopicAccount => 'Аккаунт и вход';

  @override
  String get supportTopicQuestion => 'Вопрос или идея';

  @override
  String get supportTopicOther => 'Другое';

  @override
  String get supportMessageLabel => 'Ваше сообщение';

  @override
  String get supportMessageHint => 'Что произошло и чего вы ожидали?';

  @override
  String get supportMessageMore =>
      'Добавьте пару предложений: что вы делали и что пошло не так.';

  @override
  String get supportIncludeChat => 'Приложить мою переписку со Справкой Casama';

  @override
  String get supportIncludeChatHelp => 'Чтобы не объяснять всё заново.';

  @override
  String get supportDetailsNote =>
      'Мы добавим версию приложения, а также ID вашего рабочего пространства и аккаунта — так нам проще вас найти. Чаты не отправляются.';

  @override
  String get supportSentTitle => 'Сообщение отправлено';

  @override
  String supportSentBody(String email, String reference) {
    return 'Мы ответим на $email. Номер вашего обращения: $reference.';
  }

  @override
  String supportNoMailApp(String email) {
    return 'Почтовое приложение не найдено, поэтому мы скопировали ваше сообщение. Вставьте его в письмо на адрес $email.';
  }

  @override
  String get supportGuides => 'Руководства и частые вопросы';

  @override
  String get supportGuidesHelp => 'Пошаговые инструкции по всему в Casama';

  @override
  String get introVideoTitle => 'Посмотрите, как работает Casama';

  @override
  String get introVideoSubtitle => 'Ролик на 1,5 минуты';

  @override
  String get supportIntroVideo => 'Посмотреть вводный ролик';

  @override
  String get introVideoFailed =>
      'Не удалось воспроизвести ролик. Проверьте подключение и повторите попытку.';

  @override
  String get introVideoOnYoutube => 'Смотреть на YouTube';

  @override
  String get introVideoReplay => 'Повтор';

  @override
  String get supportIntroVideoHelp =>
      'Узнайте, что умеет Casama, за 1,5 минуты';

  @override
  String get supportRate => 'Оценить Casama';

  @override
  String get supportRateHelp =>
      'Поделитесь мнением на странице в магазине приложений';

  @override
  String get supportIds => 'Идентификаторы для поддержки';

  @override
  String get supportIdsHelp =>
      'Поддержка может запросить их. Они помогают найти ваш аккаунт и покупки и не дают никому доступа.';

  @override
  String supportWorkspaceId(String name) {
    return 'ID рабочего пространства · $name';
  }

  @override
  String get supportWorkspaceIdHelp =>
      'Это также ваш ID покупки в App Store и Google Play';

  @override
  String get supportAccountId => 'ID аккаунта';

  @override
  String get supportCopyAll => 'Скопировать все сведения';

  @override
  String get supportCopyAllHelp =>
      'Версия приложения, платформа и идентификаторы для вставки в сообщение';

  @override
  String get supportNewChat => 'Новый разговор';

  @override
  String get supportAskHint => 'Спросите что угодно о Casama';

  @override
  String get supportAiNote =>
      'Справка Casama работает на базе ИИ и может ошибаться. Она видит ваш тариф и ошибки ботов, но не ваши чаты.';

  @override
  String get supportGreeting =>
      'Привет! Я Справка Casama. Спрашивайте меня о Casama, вашем тарифе или проблеме, с которой вы столкнулись. Если я не смогу помочь, передам вопрос нашей команде поддержки.';

  @override
  String get supportStarterPurchase => 'Моя покупка не прошла';

  @override
  String get supportStarterCancel => 'Как отменить мой тариф?';

  @override
  String get supportStarterBot => 'Мой бот не отвечает';

  @override
  String get supportStarterHowTo => 'Что умеют мои боты?';

  @override
  String get supportAskPerson => 'Спросить человека';

  @override
  String get supportHandoffTitle => 'Отправить это нашей команде поддержки?';

  @override
  String get supportHandoffButton => 'Проверить и отправить';

  @override
  String get supportThinking => 'Разбираюсь…';

  @override
  String get supportAssistantError =>
      'Справка Casama не смогла ответить. Повторите попытку или спросите человека.';

  @override
  String get supportAssistantLimit =>
      'Справка Casama сейчас не может отвечать дальше. Помочь сможет человек.';

  @override
  String get purchaseHelp => 'Проблемы с покупкой? Получить помощь';

  @override
  String get adminReports => 'Reports';

  @override
  String get adminSupport => 'Support';

  @override
  String get report => 'Пожаловаться';

  @override
  String get reportAndBlock => 'Пожаловаться и заблокировать';

  @override
  String get reportReply => 'Пожаловаться на ответ';

  @override
  String get reportBot => 'Пожаловаться на бота';

  @override
  String get reportBotRow =>
      'В его названии, описании или ответах есть что-то недопустимое';

  @override
  String get reportPerson => 'Пожаловаться на пользователя';

  @override
  String get reportGalleryItem => 'Пожаловаться на элемент галереи';

  @override
  String get reportGalleryRequest => 'Пожаловаться на запрос';

  @override
  String get reportWorkspace => 'Пожаловаться на рабочее пространство';

  @override
  String get reportHelp =>
      'Расскажите администраторам этого сервера, что не так. Они проверяют каждую жалобу.';

  @override
  String get reportPersonHelp =>
      'Расскажите администраторам этого сервера, что произошло. Мы также заблокируем этого человека для вас.';

  @override
  String get reportNote => 'Что ещё им стоит знать (необязательно)';

  @override
  String reportAlsoBlock(String name) {
    return 'Также заблокировать $name';
  }

  @override
  String get reportSent => 'Спасибо. Ваша жалоба отправлена на проверку.';

  @override
  String get reportReasonSpam => 'Спам или мошенничество';

  @override
  String get reportReasonSexual => 'Сексуальный контент';

  @override
  String get reportReasonViolence => 'Насилие или угрозы';

  @override
  String get reportReasonHarassment => 'Травля или ненависть';

  @override
  String get reportReasonIllegal => 'Незаконное или опасное содержимое';

  @override
  String get reportReasonImpersonation => 'Выдача себя за другого человека';

  @override
  String get reportReasonOther => 'Другое';

  @override
  String get thisPerson => 'этого человека';

  @override
  String blockPerson(String name) {
    return 'Заблокировать $name';
  }

  @override
  String blocked(String name) {
    return 'Пользователь $name заблокирован';
  }

  @override
  String get blockHelp =>
      'Заблокированные пользователи не смогут приглашать вас в рабочее пространство, и вы не будете получать от них сообщений.';

  @override
  String get blockedPeople => 'Заблокированные пользователи';

  @override
  String get blockedPeopleRow =>
      'Люди, которые не могут приглашать вас или связываться с вами';

  @override
  String get noBlockedPeople => 'Никто не заблокирован';

  @override
  String get unblock => 'Разблокировать';

  @override
  String get emailTips => 'Советы и новости по почте';

  @override
  String get emailTipsHelp =>
      'Советы для начала работы и редкие новости. Письма о вашем тарифе и аккаунте приходят всегда.';

  @override
  String get reportsInApp => 'Жалобы из приложения';

  @override
  String get reportsNone =>
      'Открытых жалоб нет. Здесь появляются жалобы, отправленные людьми из приложения.';

  @override
  String get reportsPublicLinks => 'Жалобы на публичные ссылки';

  @override
  String get reportsNoLinks => 'На публичные ссылки жалоб не поступало.';

  @override
  String reportsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count жалоб',
      many: '$count жалоб',
      few: '$count жалобы',
      one: '$count жалоба',
    );
    return '$_temp0';
  }

  @override
  String get reportsTakeDown => 'Снять публикацию';

  @override
  String get reportsRestore => 'Восстановить';

  @override
  String get reportKindReply => 'Ответ бота';

  @override
  String get reportKindBot => 'Бот';

  @override
  String get reportKindPerson => 'Пользователь';

  @override
  String get reportKindGallery => 'Элемент галереи';

  @override
  String get reportKindWorkspace => 'Рабочее пространство';

  @override
  String get reportMarkActioned => 'Разобрались';

  @override
  String reportSuspendWorkspace(String name) {
    return 'Приостановить рабочее пространство $name';
  }

  @override
  String get reportDismiss => 'Отклонить: нарушений нет';

  @override
  String get supportWebTitle => 'Справка Casama на сайте';

  @override
  String get supportWebOn => 'Вкл.';

  @override
  String get supportWebOff => 'Выкл.';

  @override
  String supportWebPaused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count IP-адресов на паузе',
      many: '$count IP-адресов на паузе',
      few: '$count IP-адреса на паузе',
      one: '$count IP-адрес на паузе',
    );
    return '$_temp0';
  }

  @override
  String supportWebGaps(int count) {
    return 'Показать неотвеченные вопросы ($count)';
  }

  @override
  String get ticketsOpen => 'Открытые';

  @override
  String get ticketsClosed => 'Закрытые';

  @override
  String get ticketsAll => 'Все';

  @override
  String get ticketsNone => 'Здесь пока нет сообщений.';

  @override
  String get ticketClose => 'Закрыть';

  @override
  String get ticketReopen => 'Открыть снова';

  @override
  String get serviceStatus => 'Статус';

  @override
  String get supportStatus => 'Статус Casama Cloud';

  @override
  String get supportStatusHelp => 'Проверить, не возникли ли сбои прямо сейчас';

  @override
  String get galleryChatSuggestionLabel => 'Из галереи';

  @override
  String get galleryChatAdd => 'Добавить';

  @override
  String galleryChatAdded(String name) {
    return 'Добавлено: $name';
  }

  @override
  String galleryChatReads(String things) {
    return 'Читает: $things';
  }

  @override
  String get galleryChatRunsCode => 'Запускает код';

  @override
  String get galleryChatComputer => 'Использует компьютер';

  @override
  String galleryChatNeeds(String apps) {
    return 'Нужны: $apps';
  }

  @override
  String get galleryChatDraftLabel => 'Черновик навыка';

  @override
  String get galleryChatShowInstructions => 'Показать инструкции';

  @override
  String get galleryChatHideInstructions => 'Скрыть инструкции';

  @override
  String get galleryChatSaveSkill => 'Сохранить в мои навыки';

  @override
  String get galleryChatSaved => 'Сохранено';

  @override
  String get galleryChatSavedSkill => 'Сохранено в ваши навыки';

  @override
  String get galleryChatSubmit => 'Отправить в галерею';

  @override
  String galleryChatSubmitTitle(String name) {
    return 'Отправить «$name» в галерею?';
  }

  @override
  String get galleryChatSubmitBody =>
      'Сначала это проверит модератор. После публикации найти и использовать элемент сможет любой. В качестве автора указывается ваше отображаемое имя, но никогда не ваш email.';

  @override
  String get galleryChatSent => 'Отправлено';

  @override
  String get galleryChatSubmitted => 'Отправлено в галерею на проверку';

  @override
  String get galleryChatSubmissionsOff =>
      'Этот сервер не принимает публикации в галерею.';

  @override
  String get galleryPicksTitle => 'Подборка для вас';

  @override
  String get galleryPicksHelp =>
      'Начните с подходящего набора навыков, приложений и сценариев. Позже вы сможете изменить что угодно.';

  @override
  String get galleryPicksAdd => 'Добавить этот набор';

  @override
  String get galleryPicksSkip => 'Пропустить пока';

  @override
  String galleryPicksAddNamed(String name) {
    return 'Добавить «$name»';
  }

  @override
  String get galleryPicksBestMatch => 'Лучшее совпадение';

  @override
  String get galleryPicksInside => 'Что внутри';

  @override
  String galleryPicksBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ботов',
      many: '$count ботов',
      few: '$count бота',
      one: '$count бот',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count навыков',
      many: '$count навыков',
      few: '$count навыка',
      one: '$count навык',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сценариев',
      many: '$count сценариев',
      few: '$count сценария',
      one: '$count сценарий',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложений',
      many: '$count приложений',
      few: '$count приложения',
      one: '$count приложение',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksPlugins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count плагинов',
      many: '$count плагинов',
      few: '$count плагина',
      one: '$count плагин',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стилей',
      many: '$count стилей',
      few: '$count стиля',
      one: '$count стиль',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksAdded(String name) {
    return 'Добавлено: $name';
  }

  @override
  String galleryPicksAddedNeedsApps(String name, String apps) {
    return 'Добавлено: $name. Чтобы завершить настройку, подключите $apps в разделе «Приложения».';
  }

  @override
  String galleryPicksPending(String name) {
    return 'Перед добавлением «$name» его проверит администратор.';
  }

  @override
  String get galleryPolicyTitle => 'Галерея';

  @override
  String get galleryPolicyRow =>
      'Что участники здесь могут добавлять из галереи';

  @override
  String get galleryPolicyMode => 'Кто может добавлять';

  @override
  String get galleryPolicyOpen => 'Открыто';

  @override
  String get galleryPolicyOpenHelp =>
      'Любой участник может добавить всё, что не заблокировано.';

  @override
  String get galleryPolicyApproval => 'Сначала спросить';

  @override
  String get galleryPolicyApprovalHelp =>
      'При добавлении того, что вы выберете ниже, сначала запрашивается разрешение у администратора.';

  @override
  String get galleryPolicyAllowlist => 'Только разрешённое';

  @override
  String get galleryPolicyAllowlistHelp =>
      'Люди могут добавлять только то, что есть в списке разрешённых.';

  @override
  String get galleryPolicyApprovalFor => 'Сначала спрашивать для';

  @override
  String get galleryPolicyRunsCode => 'Элементов, запускающих код';

  @override
  String get galleryPolicyApps => 'Элементов, подключающих приложения';

  @override
  String get galleryPolicyAll => 'Всего';

  @override
  String get galleryPolicyAllowed => 'Разрешённые';

  @override
  String get galleryPolicyAllowedHelp =>
      'Добавляются без запроса. При выборе «Только разрешённое» люди смогут добавлять только их.';

  @override
  String get galleryPolicyBlocked => 'Заблокированные';

  @override
  String get galleryPolicyBlockedHelp => 'Никто здесь не может их добавлять.';

  @override
  String get galleryPolicyAddItem => 'Добавить из галереи';

  @override
  String get galleryPolicyNone => 'Пока ничего';

  @override
  String get galleryPolicySearch => 'Поиск в галерее';

  @override
  String get galleryPolicyNoResults => 'В галерее ничего не найдено.';

  @override
  String get galleryPolicySaved => 'Правила галереи сохранены';

  @override
  String galleryPolicyRemove(String name) {
    return 'Удалить $name';
  }

  @override
  String get galleryPolicyAdminsOnly =>
      'Менять это могут только администраторы и владельцы.';

  @override
  String get galleryPolicyWaiting => 'Ожидает одобрения';

  @override
  String galleryPolicyRequestedBy(String name) {
    return 'Запрос от $name';
  }

  @override
  String get galleryPolicyApprove => 'Одобрить';

  @override
  String get galleryPolicyDecline => 'Отклонить';

  @override
  String galleryPolicyApproved(String name) {
    return 'Одобрено и добавлено: «$name»';
  }

  @override
  String galleryPolicyDeclined(String name) {
    return '«$name» отклонён';
  }

  @override
  String galleryPolicyApproveFailed(String name, String error) {
    return 'Одобрено, но не удалось добавить «$name». $error';
  }

  @override
  String get galleryDigestEmails => 'Ежемесячная подборка галереи';

  @override
  String get galleryDigestHelp =>
      'До шести новых навыков, приложений и сценариев, которые подходят под ваши задачи — раз в месяц.';

  @override
  String get newsletterTitle => 'Ежемесячное письмо от Casama';

  @override
  String get newsletterHelp =>
      'Что нового и что дальше — не чаще раза в месяц.';

  @override
  String get newsletterSignUp =>
      'Присылать мне ежемесячное письмо от Casama: что нового и что дальше, не чаще раза в месяц.';

  @override
  String get newsletterCardTitle => 'Получать ежемесячное письмо Casama?';

  @override
  String get newsletterCardBody =>
      'Что нового и что дальше — не чаще раза в месяц. Отписаться можно в любой момент.';

  @override
  String get newsletterCardYes => 'Да, присылать';

  @override
  String get newsletterCardNo => 'Нет, спасибо';

  @override
  String get newsletterCardDone =>
      'Вы в списке. Отключить можно в любой момент в настройках.';

  @override
  String get galleryKindApp => 'Приложение';

  @override
  String get galleryKindApps => 'Приложения';

  @override
  String get galleryKindBot => 'Стартовый бот';

  @override
  String get galleryKindBots => 'Стартовые боты';

  @override
  String get galleryKindRoutine => 'Сценарий';

  @override
  String get galleryKindRoutines => 'Сценарии';

  @override
  String get galleryKindPlugin => 'Плагин';

  @override
  String get galleryKindPlugins => 'Плагины';

  @override
  String get galleryKindSet => 'Стартовый набор';

  @override
  String get galleryKindSets => 'Стартовые наборы';

  @override
  String get galleryTabBrowse => 'Обзор';

  @override
  String get galleryTabInstalled => 'Установленные';

  @override
  String get gallerySearchEverything => 'Поиск по всему';

  @override
  String get galleryNewBadge => 'Новое';

  @override
  String get galleryRowPicks => 'Подборка';

  @override
  String get galleryRowNew => 'Новинки';

  @override
  String get galleryRowTrending => 'Популярное на этой неделе';

  @override
  String get galleryRowMostUsed => 'Чаще всего используют';

  @override
  String get galleryRowWorksWith => 'Работает с тем, что у вас есть';

  @override
  String get galleryRowSets => 'Стартовые наборы';

  @override
  String get galleryRowSeasonal => 'По сезону';

  @override
  String get galleryFilterFree => 'Бесплатные';

  @override
  String get galleryFilterPlan => 'Использует кредиты';

  @override
  String get galleryFilterSelfHosted => 'Работает на своём сервере';

  @override
  String get galleryFilterComputer => 'Нужен компьютер';

  @override
  String get galleryNoFilterMatches => 'Ничего не подходит под эти фильтры';

  @override
  String get galleryClearFilters => 'Сбросить фильтры';

  @override
  String get galleryRequestThis => 'Запросить это';

  @override
  String get galleryAskCasama => 'Попросить Casama сделать это';

  @override
  String galleryAskPrompt(String query) {
    return 'Сделай что-нибудь для такого запроса: $query';
  }

  @override
  String get galleryAccessTitle => 'К чему имеет доступ';

  @override
  String galleryAccessReads(String things) {
    return 'Читает: $things';
  }

  @override
  String get galleryAccessRunsCode => 'Запускает код';

  @override
  String get galleryAccessComputer => 'Использует компьютер';

  @override
  String get galleryAccessNothing =>
      'Не читает и не меняет ничего из ваших данных';

  @override
  String get galleryCreditsNone => 'Не тратит кредиты';

  @override
  String get galleryCreditsLow => 'Тратит мало кредитов';

  @override
  String get galleryCreditsMedium => 'Тратит умеренно кредитов';

  @override
  String get galleryCreditsHigh => 'Тратит много кредитов';

  @override
  String get galleryTryIt => 'Попробовать';

  @override
  String galleryUsedBy(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Используют $shown человек',
      many: 'Используют $shown человек',
      few: 'Используют $shown человека',
      one: 'Использует $shown человек',
    );
    return '$_temp0';
  }

  @override
  String galleryRunsFinish(int percent) {
    return '$percent % запусков завершаются успешно';
  }

  @override
  String get galleryAbout => 'Подробнее';

  @override
  String get galleryMadeByCasama => 'Создано Casama';

  @override
  String get galleryMadeByCommunity => 'Создано сообществом';

  @override
  String get galleryMadeReviewed => 'Проверено';

  @override
  String get galleryReviewedHelp => 'Тесты для этой версии пройдены';

  @override
  String galleryMoreFrom(String name) {
    return 'Ещё от $name';
  }

  @override
  String galleryVersion(int version) {
    return 'Версия $version';
  }

  @override
  String galleryUpdatedOn(String date) {
    return 'Обновлено $date';
  }

  @override
  String galleryRemixOf(String name) {
    return 'Ремикс «$name»';
  }

  @override
  String galleryChangesTitle(String name) {
    return 'Что изменилось в «$name»';
  }

  @override
  String get galleryBreaking => 'Работает иначе';

  @override
  String galleryAuthorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента в галерее',
      many: '$count элементов в галерее',
      few: '$count элемента в галерее',
      one: '$count элемент в галерее',
    );
    return '$_temp0';
  }

  @override
  String get galleryAuthorEmpty =>
      'У этого автора пока нет публикаций в галерее.';

  @override
  String get galleryInstalledWorkspace => 'В этом рабочем пространстве';

  @override
  String get galleryInstalledDevice => 'Стиль на этом устройстве';

  @override
  String get galleryInstalledEmptyTitle => 'Пока ничего не добавлено';

  @override
  String get galleryInstalledEmpty =>
      'Навыки, приложения, сценарии и стили, которые вы добавляете из галереи, появляются здесь вместе с обновлениями.';

  @override
  String get galleryInstalledError =>
      'Не удалось загрузить установленные элементы.';

  @override
  String galleryUpdatesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count обновлений',
      many: '$count обновлений',
      few: '$count обновления',
      one: '$count обновление',
    );
    return '$_temp0';
  }

  @override
  String get galleryUpdate => 'Обновить';

  @override
  String galleryUpdated(String name) {
    return 'Обновлено: $name';
  }

  @override
  String galleryUpdateFromTo(int from, int to) {
    return 'Версия $from → $to';
  }

  @override
  String galleryUpdateAskTitle(String name) {
    return 'Обновить «$name»?';
  }

  @override
  String get galleryUpdateAccessHelp =>
      'Новая версия может делать больше, чем текущая:';

  @override
  String get galleryUpdateBreakingHelp =>
      'Новая версия работает иначе — проверьте её после обновления.';

  @override
  String galleryUpdateNowReads(String things) {
    return 'Теперь читает: $things';
  }

  @override
  String galleryUpdateNowWrites(String action) {
    return 'Теперь может: $action';
  }

  @override
  String get galleryUpdateNowRunsCode => 'Теперь запускает код';

  @override
  String get galleryUpdateNowComputer => 'Теперь использует компьютер';

  @override
  String get galleryRemove => 'Удалить';

  @override
  String galleryRemoveTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get galleryRemoveHelp =>
      'Удаляется из этого рабочего пространства. Вы всегда сможете добавить снова из галереи.';

  @override
  String galleryRemoved(String name) {
    return 'Удалено: $name';
  }

  @override
  String get galleryRetired => 'Больше нет в галерее';

  @override
  String get galleryRetiredReplaced => 'Больше нет в галерее; есть замена';

  @override
  String get gallerySeeReplacement => 'Посмотреть замену';

  @override
  String get galleryForgetLook => 'Убрать из этого списка';

  @override
  String galleryWizardTitle(String name) {
    return 'Добавить «$name»';
  }

  @override
  String get galleryWizardAdd => 'Добавить';

  @override
  String get galleryWizardRequired => 'Заполните это поле';

  @override
  String galleryWizardSetIncludes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Включает $count элементов',
      many: 'Включает $count элементов',
      few: 'Включает $count элемента',
      one: 'Включает $count элемент',
    );
    return '$_temp0';
  }

  @override
  String get galleryWizardNeeds => 'Что для этого нужно';

  @override
  String galleryWizardNeedsSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count навыков, добавлены для вас',
      many: '$count навыков, добавлены для вас',
      few: '$count навыка, добавлены для вас',
      one: '$count навык, добавлен для вас',
    );
    return '$_temp0';
  }

  @override
  String galleryWizardNeedsApps(String apps) {
    return 'Приложения для подключения: $apps';
  }

  @override
  String get galleryWizardBot => 'Какому боту добавить';

  @override
  String get galleryWizardPickBot => 'Выберите бота';

  @override
  String get galleryWizardSetBotHelp =>
      'Куда попадут сценарии набора. Без бота они не будут добавлены.';

  @override
  String get galleryWizardSetNotAdded => 'Не добавлено';

  @override
  String get galleryWizardNeedsTitle => 'Подключите ваши приложения';

  @override
  String galleryWizardNeedsHelp(String name) {
    return '«$name» заработает, как только они будут подключены.';
  }

  @override
  String get galleryWizardSkillAdded => 'Добавлено';

  @override
  String get galleryWizardConnected => 'Подключено';

  @override
  String get galleryWizardConnect => 'Подключить';

  @override
  String galleryWizardConnectInApps(String name) {
    return 'Подключите $name в разделе Настройки → Приложения.';
  }

  @override
  String get galleryWizardContinue => 'Продолжить';

  @override
  String get galleryWizardSkip => 'Позже';

  @override
  String galleryWizardDoneTitle(String name) {
    return '«$name» готов к работе';
  }

  @override
  String get galleryWizardDoneHelp =>
      'Вы найдёте его среди остальных своих элементов.';

  @override
  String galleryWizardDoneMissing(String apps) {
    return 'Для полноценной работы нужно подключить эти приложения: $apps';
  }

  @override
  String get galleryWizardPendingTitle => 'Ожидает одобрения';

  @override
  String get galleryWizardPendingHelp =>
      'В вашем рабочем пространстве сначала требуется разрешение администратора. Элемент появится после одобрения.';

  @override
  String get galleryRequestsTitle => 'Запросы';

  @override
  String get galleryRequestsHelp =>
      'Идеи для галереи. Голосуйте за то, что вам нужно — авторы берут в работу самые популярные.';

  @override
  String get galleryRequestsLinkHelp =>
      'Попросите то, чего здесь ещё нет, или проголосуйте';

  @override
  String get galleryRequestsTop => 'Популярные';

  @override
  String get galleryRequestsNew => 'Новые';

  @override
  String get galleryRequestsEmpty => 'Запросов пока нет. Станьте первым.';

  @override
  String get galleryRequestsError => 'Не удалось загрузить запросы.';

  @override
  String get galleryRequestNew => 'Новый запрос';

  @override
  String get galleryRequestNewHelp =>
      'Опишите, что вы хотели бы, чтобы кто-нибудь сделал. Похожие запросы объединяются.';

  @override
  String get galleryRequestKind => 'Тип';

  @override
  String get galleryRequestTitleLabel => 'Что это должно делать?';

  @override
  String get galleryRequestTitleLength => 'Введите от 4 до 80 символов.';

  @override
  String get galleryRequestDetails => 'Подробности (необязательно)';

  @override
  String get galleryRequestSend => 'Отправить запрос';

  @override
  String get galleryRequestSent => 'Запрос отправлен';

  @override
  String galleryRequestSimilar(String title) {
    return 'Запрос «$title» уже был, поэтому ваш голос засчитан за него';
  }

  @override
  String get galleryRequestMine => 'Ваш';

  @override
  String get galleryRequestVote => 'Голосовать';

  @override
  String get galleryRequestOpen => 'Открыт';

  @override
  String get galleryRequestPlanned => 'В планах';

  @override
  String get galleryRequestDone => 'Готово';

  @override
  String get galleryRequestDeclined => 'Отклонён';

  @override
  String get gallerySubmitStart => 'Отправить в галерею';

  @override
  String get gallerySubmissionsLinkHelp =>
      'Поделитесь стилем, навыком, сценарием или ботом, которые вы создали';

  @override
  String get gallerySubmitPick => 'Чем вы хотите поделиться?';

  @override
  String get gallerySubmitPickHelp =>
      'Выберите то, что создали сами. Перед появлением в галерее элемент проходит проверку.';

  @override
  String get galleryLooksMine => 'Ваш стиль';

  @override
  String get gallerySubmitCurrentScheme => 'Текущая цветовая схема';

  @override
  String get gallerySubmitCurrentWallpaper => 'Текущие обои';

  @override
  String get gallerySubmitMyWallpaper => 'Мои обои';

  @override
  String gallerySubmitKindTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'app': 'Отправить приложение',
      'bot': 'Отправить стартового бота',
      'routine': 'Отправить сценарий',
      'plugin': 'Отправить плагин',
      'set': 'Отправить стартовый набор',
      'theme': 'Отправить тему',
      'scheme': 'Отправить цветовую схему',
      'wallpaper': 'Отправить обои',
      'other': 'Отправить навык',
    });
    return '$_temp0';
  }

  @override
  String get gallerySubmitHelp =>
      'Автором указывается ваше отображаемое имя. Ваш email никогда не раскрывается.';

  @override
  String get gallerySubmitName => 'Название';

  @override
  String get gallerySubmitNameLength => 'Введите от 1 до 60 символов.';

  @override
  String get gallerySubmitTags => 'Теги';

  @override
  String get gallerySubmitTagsHelp => 'До шести, через запятую';

  @override
  String get gallerySubmitLicense => 'Лицензия';

  @override
  String gallerySubmitRemix(String name) {
    return 'Со ссылкой на оригинал: $name';
  }

  @override
  String get gallerySubmitRemixUnnamed => 'Со ссылкой на оригинал из галереи';

  @override
  String get gallerySubmitSend => 'Отправить';

  @override
  String get gallerySubmitted => 'Отправлено на проверку';

  @override
  String get gallerySubmissionsTitle => 'Мои отправки';

  @override
  String get gallerySubmissionsHelp =>
      'Что вы отправили в галерею и на каком этапе сейчас проверка.';

  @override
  String get gallerySubmissionsSent => 'Отправлено';

  @override
  String get gallerySubmissionsEmpty => 'Пока ничего не отправлено.';

  @override
  String get gallerySubmissionsError => 'Не удалось загрузить ваши отправки.';

  @override
  String get gallerySubmissionOpen => 'На проверке';

  @override
  String get gallerySubmissionMerged => 'В галерее';

  @override
  String get gallerySubmissionClosed => 'Не принято';

  @override
  String get gallerySubmissionFailed => 'Не удалось отправить';

  @override
  String get galleryMyItems => 'Ваши элементы в галерее';

  @override
  String galleryReportsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count открытых жалоб',
      many: '$count открытых жалоб',
      few: '$count открытые жалобы',
      one: '$count открытая жалоба',
    );
    return '$_temp0';
  }

  @override
  String get islandBot => 'Бот';

  @override
  String get islandNeedsOk => 'Ждёт вашего одобрения';

  @override
  String get islandTakeOver => 'Просит вас взять управление';

  @override
  String get islandWriting => 'Пишет ответ';

  @override
  String get islandWorking => 'Работает';

  @override
  String get islandFinished => 'Готово';

  @override
  String get islandStoppedProblem => 'Остановлен из-за проблемы';

  @override
  String get islandOnThisMac => 'На этом Mac';

  @override
  String get islandStale => 'Откройте Casama для обновления';

  @override
  String get islandOpen => 'Открыть';

  @override
  String get islandStop => 'Остановить';

  @override
  String get islandAllow => 'Разрешить';

  @override
  String get islandDeny => 'Отклонить';

  @override
  String get islandReview => 'Проверить';

  @override
  String get islandNothing => 'Сейчас ни один бот не работает';

  @override
  String get islandQuickAsk => 'Быстрый вопрос…';

  @override
  String get islandOpenCasama => 'Открыть Casama';

  @override
  String get islandSettings => 'Настройки…';

  @override
  String get islandQuit => 'Выйти из Casama';

  @override
  String get islandAskHint => 'Спросить бота…';

  @override
  String get islandNeedsYou => 'Ждёт вас';

  @override
  String get islandDropHere => 'Перетащите, чтобы спросить бота';

  @override
  String get siriSignedOut => 'Сначала войдите в Casama.';

  @override
  String get siriOpenToFinish => 'Откройте Casama, чтобы завершить.';

  @override
  String get siriTooMany =>
      'Слишком много запросов за минуту. Откройте Casama, чтобы продолжить.';

  @override
  String get siriNoCredits =>
      'У вас закончились кредиты. Откройте Casama, чтобы пополнить их.';

  @override
  String get siriOffline => 'Casama сейчас не может подключиться к интернету.';

  @override
  String siriNeedsYou(String bot) {
    return '$bot сначала нужно ваше согласие. Откройте Casama, чтобы проверить запрос.';
  }

  @override
  String siriBotFailed(String bot) {
    return 'У бота $bot возникла проблема. Откройте Casama, чтобы узнать подробности.';
  }

  @override
  String siriRepliedHidden(String bot) {
    return '$bot ответил. Откройте Casama, чтобы прочитать.';
  }

  @override
  String siriStillWorking(String bot) {
    return '$bot ещё работает над этим. Вы получите уведомление, когда всё будет готово.';
  }

  @override
  String siriAnsweredBy(String bot) {
    return '$bot ответил.';
  }

  @override
  String siriRoutineStarted(String routine) {
    return 'Запущен сценарий «$routine».';
  }

  @override
  String get siriNothingNeedsYou => 'Сейчас ничего не ждёт вашего внимания.';

  @override
  String siriThingsNeedYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вас ждут $count запросов.',
      many: 'Вас ждут $count запросов.',
      few: 'Вас ждут $count запроса.',
      one: 'Вас ждёт $count запрос.',
    );
    return '$_temp0';
  }

  @override
  String siriNeedsYouBots(String bots) {
    return 'Ждут вас: $bots.';
  }

  @override
  String get siriComputersUnavailable =>
      'Компьютеры недоступны для этого аккаунта.';

  @override
  String get siriNoComputers => 'В этом рабочем пространстве нет компьютеров.';

  @override
  String siriStartingComputer(String computer) {
    return 'Запускаю $computer.';
  }

  @override
  String get siriComputerFailed => 'Сейчас не удалось запустить компьютер.';

  @override
  String get siriWhichBotToStop => 'Какого бота остановить?';

  @override
  String get siriBotNotRunning => 'Этот бот сейчас не работает.';

  @override
  String get siriStopped => 'Остановлено.';

  @override
  String get siriStopFailed => 'Сейчас не удалось остановить бота.';

  @override
  String get focusFilterShowingAll => 'Фильтр фокусирования · Показаны все';

  @override
  String focusFilterShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Фильтр фокусирования · показано $count',
      many: 'Фильтр фокусирования · показано $count',
      few: 'Фильтр фокусирования · показано $count',
      one: 'Фильтр фокусирования · показан $count',
    );
    return '$_temp0';
  }

  @override
  String get under13Title => 'Casama предназначен для людей от 13 лет';

  @override
  String get under13Body =>
      'Этот аккаунт не может использовать Casama согласно указанной возрастной категории. Вы можете выйти или экспортировать данные из другого аккаунта.';

  @override
  String get siriSpotlightSetting => 'Показывать в Spotlight и Siri';

  @override
  String get siriSpotlightSettingHelp =>
      'Имена ботов, названия сценариев и заголовки чатов появляются в Spotlight и Siri на этом устройстве. Текст переписки никогда не показывается. Отключено, пока включена блокировка приложения.';

  @override
  String get geminiSetting => 'Разрешить Gemini использовать Casama';

  @override
  String get geminiSettingHelp =>
      'Когда вы просите Gemini обратиться к Casama, он может спрашивать ваших ботов, проверять, что ждёт вас, и запускать ваши сценарии на этом телефоне. Он никогда ничего не одобряет сам — запросы открываются здесь. Ответы остаются скрытыми в приватном рабочем пространстве, при включённом скрытии текста ответов или при включённой блокировке приложения.';

  @override
  String get geminiOff =>
      'Gemini для Casama на этом телефоне выключен. Включите его в Casama: Настройки → Конфиденциальность.';

  @override
  String get islandBotWorking => 'Бот работает';

  @override
  String get islandOnThisComputer => 'на этом компьютере';

  @override
  String get islandOnACall => 'На звонке';

  @override
  String get islandStartElsewhere => 'Боты, запущенные в другом месте';

  @override
  String get islandStartElsewhereHelp =>
      'Показывать на экране блокировки этого телефона то, что вы запустили на другом устройстве, например на Mac.';

  @override
  String get islandBotsAtWork => 'Боты в работе';

  @override
  String islandSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шагов',
      many: '$count шагов',
      few: '$count шага',
      one: '$count шаг',
    );
    return '$_temp0';
  }

  @override
  String get showBotsInNotch => 'Показывать ботов в области камеры';

  @override
  String get showBotsInNotchHelp =>
      'Что делают ваши боты — вокруг выреза камеры. Значок в строке меню показывает это в любом случае.';

  @override
  String get notchOnHover => 'Открывать панель при наведении';

  @override
  String get notchOnHoverHelp => 'Выкл.: нажимайте на вырез, чтобы открыть.';

  @override
  String get sitePublishToWeb => 'Опубликовать в интернете';

  @override
  String get sitePublishToWebHelp => 'Назначить собственный веб-адрес.';

  @override
  String get siteAddressName => 'Имя адреса';

  @override
  String get siteAddressRules =>
      'От 3 до 40 строчных букв, цифр и дефисов; должно начинаться и заканчиваться буквой или цифрой.';

  @override
  String get siteAddressChecking => 'Проверка…';

  @override
  String get siteAddressAvailable => 'Свободно';

  @override
  String get siteAddressTaken => 'Это имя недоступно.';

  @override
  String get siteAnyoneCanOpen =>
      'Открыть сможет любой, у кого есть этот адрес.';

  @override
  String get sitePublish => 'Опубликовать';

  @override
  String get siteOnTheWeb => 'В сети';

  @override
  String get siteSearchEngines => 'Разрешить индексацию поисковыми системами';

  @override
  String get siteSearchEnginesHelp =>
      'Добавляет страницу в поиск Google и других поисковых систем.';

  @override
  String get siteSearchEnginesPaid => 'Нужен платный тариф.';

  @override
  String get siteUseOwnDomain => 'Подключить свой домен';

  @override
  String get siteUnpublish => 'Снять с публикации';

  @override
  String get siteUnpublishTitle => 'Снять этот сайт с публикации?';

  @override
  String get siteUnpublishBody =>
      'Он перестанет открываться по своим веб-адресам, но останется в вашей библиотеке.';

  @override
  String get siteHostLive => 'Работает';

  @override
  String get siteHostWaitingForDns => 'Ожидает DNS';

  @override
  String get siteHostGettingCertificate => 'Получает сертификат';

  @override
  String get siteHostNeedsAttention => 'Требует внимания';

  @override
  String get siteHostPaused => 'На паузе';

  @override
  String get siteHostSuspended => 'Приостановлен';

  @override
  String get settingsDomains => 'Домены';

  @override
  String get settingsDomainsHelp =>
      'Открывайте свои сайты на собственном домене.';

  @override
  String get settingsSearchHint => 'Поиск по настройкам';

  @override
  String settingsSearchNone(String query) {
    return 'По запросу «$query» настроек не найдено.';
  }

  @override
  String get domainsEmpty =>
      'Подключите свой домен, например bakery.com, и ваш сайт будет открываться по этому адресу.';

  @override
  String get domainsConnectOwn => 'Подключить свой домен';

  @override
  String get domainStateLive => 'Работает';

  @override
  String get domainStateWaitingDns => 'Ожидает DNS';

  @override
  String get domainStateWaitingCert => 'Получает сертификат';

  @override
  String get domainStatePaused => 'На паузе';

  @override
  String get domainStateNeedsAttention => 'Требует внимания';

  @override
  String get domainNoSite => 'Сайта пока нет';

  @override
  String get domainConnectField => 'Ваш домен';

  @override
  String get domainConnectHelp =>
      'Введите в виде bakery.com, www.bakery.com или shop.bakery.com.';

  @override
  String get domainConnectSite => 'Какой сайт показывать';

  @override
  String get domainSiteNone => 'Нет';

  @override
  String get domainSiteNoneHelp =>
      'Пока вы не выберете сайт, домен ничего не показывает.';

  @override
  String get domainConnect => 'Подключить';

  @override
  String get domainClaimTitle => 'Подтвердите, что домен ваш';

  @override
  String get domainClaimBody =>
      'Этот домен уже подключён в другом рабочем пространстве. Добавьте эту запись, чтобы подтвердить право собственности, а затем снова нажмите «Подключить».';

  @override
  String get domainRecordType => 'Тип';

  @override
  String get domainRecordName => 'Имя';

  @override
  String get domainRecordValue => 'Значение';

  @override
  String get domainSite => 'Сайт';

  @override
  String get domainPickSite => 'Выберите сайт';

  @override
  String get domainHosts => 'Адреса';

  @override
  String get domainPrimary => 'Основной';

  @override
  String get domainPrimaryHelp =>
      'Посетители попадают сюда; остальные адреса перенаправляют на него.';

  @override
  String get domainMakePrimary => 'Сделать основным';

  @override
  String get domainRecordsTitle => 'Записи для добавления';

  @override
  String get domainRecordsAtCloudflare =>
      'Добавьте их в Cloudflare. Отключите проксирование (только DNS).';

  @override
  String domainRecordsAt(String provider) {
    return 'Добавьте их в настройках DNS у $provider.';
  }

  @override
  String get domainRecordsGeneric =>
      'Добавьте их там, где управляете DNS домена — обычно у регистратора, где вы его купили.';

  @override
  String get domainRecordsNone => 'Добавлять ничего не нужно. Всё готово.';

  @override
  String get domainRecordOptional => 'Необязательно';

  @override
  String domainRecordForward(String from, String to) {
    return 'Включите переадресацию с $from на $to у компании, где вы купили домен.';
  }

  @override
  String get domainRecordFound => 'Найдено';

  @override
  String get domainRecordNotFound => 'Пока не найдено';

  @override
  String get domainCheckAgain => 'Проверить снова';

  @override
  String get domainCheckTooSoon =>
      'Мы только что проверяли. Повторите попытку через несколько секунд.';

  @override
  String get domainChecksItself =>
      'Мы также проверяем автоматически, поэтому вы можете закрыть этот экран.';

  @override
  String get domainHistory => 'История';

  @override
  String get domainEventConnected => 'Подключён';

  @override
  String get domainEventProved => 'Записи найдены';

  @override
  String get domainEventLive => 'Работает';

  @override
  String get domainEventNeedsDns => 'Всё ещё ждёт DNS';

  @override
  String get domainEventFailed => 'Не удалось завершить настройку';

  @override
  String get domainEventDisconnected =>
      'Записи удалены, поэтому домен был отключён';

  @override
  String get domainEventPaused => 'На паузе: ваш тариф не покрывает это';

  @override
  String get domainEventResumed => 'Снова работает';

  @override
  String get domainEventRemoved => 'Отключён';

  @override
  String get domainEventClaim => 'Запрошено подтверждение владения';

  @override
  String get domainEventClaimAttempt =>
      'Другое рабочее пространство попыталось подключить его';

  @override
  String get domainEventOverLimit => 'Превышен лимит вашего тарифа';

  @override
  String get domainEventSuspended => 'Приостановлен';

  @override
  String get domainEventOther => 'Обновлён';

  @override
  String domainDisconnectTitle(String name) {
    return 'Отключить $name?';
  }

  @override
  String get domainDisconnectBody =>
      'Ваш сайт перестанет открываться по этому домену. После этого вы сможете удалить его записи у своего DNS-провайдера.';

  @override
  String get domainsFind => 'Найти домен';

  @override
  String get domainsEmptyBuy =>
      'Купите домен для своего сайта или подключите уже имеющийся.';

  @override
  String get domainFindField => 'Имя или несколько слов';

  @override
  String get domainFindHint => 'пекарня';

  @override
  String get domainFindHelp => 'Цены указаны за год и без учёта налогов.';

  @override
  String get domainFindNone =>
      'Подходящих имён не найдено. Попробуйте другие слова.';

  @override
  String get domainFindNotOffered =>
      'Покупка домена в этом приложении недоступна. Но вы всё равно можете подключить собственный домен.';

  @override
  String domainPricePerYear(String price) {
    return '$price в год плюс налог';
  }

  @override
  String domainRenewsAt(String price) {
    return 'Продление за $price';
  }

  @override
  String get domainReasonTaken => 'Занят';

  @override
  String get domainReasonPremium => 'Премиум-имя, здесь не продаётся';

  @override
  String get domainReasonNotSold => 'Здесь не продаётся';

  @override
  String get domainBuy => 'Купить';

  @override
  String domainBuyTitle(String name) {
    return 'Купить $name';
  }

  @override
  String domainBuyPrice(String price, String renew) {
    return '$price за первый год, затем $renew в год, плюс налог.';
  }

  @override
  String get domainBuyFinal =>
      'После регистрации домена покупка становится окончательной. Если зарегистрировать домен не удастся, мы вернём вам полную сумму.';

  @override
  String get domainBuyTerms => 'Принимаю условия регистрации доменов';

  @override
  String get domainBuyReadTerms => 'Прочитать условия';

  @override
  String get domainRenewAuto => 'Продлевать автоматически';

  @override
  String get domainRenewAutoHelp =>
      'Списывает средства с сохранённого способа оплаты примерно за две недели до истечения срока.';

  @override
  String get domainBuySite => 'Какой сайт показывать';

  @override
  String get domainBuyPayInBrowser =>
      'Завершите оплату в браузере. Этот экран обновится автоматически.';

  @override
  String get domainContactTitle => 'Контактные данные';

  @override
  String get domainContactHelp =>
      'Человек или компания, на которых регистрируется домен. Регистраторы скрывают эти сведения.';

  @override
  String get domainContactFirstName => 'Имя';

  @override
  String get domainContactLastName => 'Фамилия';

  @override
  String get domainContactOrganization => 'Компания (необязательно)';

  @override
  String get domainContactAddress1 => 'Адрес';

  @override
  String get domainContactAddress2 => 'Адрес, строка 2 (необязательно)';

  @override
  String get domainContactCity => 'Город';

  @override
  String get domainContactState => 'Штат, край или область';

  @override
  String get domainContactZip => 'Почтовый индекс';

  @override
  String get domainContactCountry => 'Код страны';

  @override
  String get domainContactCountryHint => 'US';

  @override
  String get domainContactPhone => 'Телефон';

  @override
  String get domainContactPhoneHint => '+1 415 555 0100';

  @override
  String get domainContactEmail => 'Эл. почта';

  @override
  String get domainContactRequired => 'Обязательное поле';

  @override
  String get domainContactCountryInvalid =>
      'Используйте двухбуквенный код, например US';

  @override
  String get domainContactPhoneInvalid =>
      'Используйте международный формат, например +1 415 555 0100';

  @override
  String get domainContactEmailInvalid => 'Введите корректный email';

  @override
  String get domainContactSave => 'Сохранить';

  @override
  String get domainContactSaved => 'Контактные данные сохранены.';

  @override
  String get domainContactChangeNote =>
      'Изменения применяются ко всем доменам, купленным в этом рабочем пространстве. Новый адрес почты нужно будет подтвердить заново.';

  @override
  String get domainOrderTitle => 'Ваш заказ';

  @override
  String get domainOrderWaitingPayment => 'Ожидаем оплату в браузере.';

  @override
  String domainOrderRegistering(String name) {
    return 'Регистрируем $name…';
  }

  @override
  String domainOrderSettingUp(String name) {
    return 'Настраиваем $name…';
  }

  @override
  String domainOrderRefunding(String name) {
    return 'Не удалось зарегистрировать $name. Возвращаем средства…';
  }

  @override
  String domainOrderRefunded(String name) {
    return 'Не удалось зарегистрировать $name, поэтому мы вернули вам всю сумму.';
  }

  @override
  String get domainOrderAbandoned =>
      'Этот заказ не был оплачен, поэтому деньги не списались.';

  @override
  String get domainOrderNeedsAttention =>
      'Что-то пошло не так с этим заказом. Мы уже получили уведомление и всё исправим.';

  @override
  String domainOrderDone(String name) {
    return '$name теперь ваш.';
  }

  @override
  String get domainOrderLeave =>
      'Можете закрыть этот экран. Мы сообщим, когда всё будет готово.';

  @override
  String get domainOrderBack => 'Назад к доменам';

  @override
  String domainRenewsOn(String date) {
    return 'Продлится $date';
  }

  @override
  String domainExpiresOn(String date) {
    return 'Истекает $date';
  }

  @override
  String domainRenewPrice(String price) {
    return '$price в год плюс налог';
  }

  @override
  String get domainRenewNow => 'Продлить сейчас';

  @override
  String get domainRenewPayInBrowser =>
      'Завершите оплату в браузере. Новая дата появится здесь после оплаты.';

  @override
  String get domainRenewCharged =>
      'Продлено. Новая дата появится здесь через минуту.';

  @override
  String get domainRegistration => 'Регистрация';

  @override
  String domainExpired(String date) {
    return 'Срок истёк $date. Продлите домен в течение 25 дней после этой даты, чтобы сохранить его.';
  }

  @override
  String get domainLapsed =>
      'Срок этого домена истёк. Напишите в поддержку, чтобы узнать о восстановлении, но оно не гарантируется.';

  @override
  String get domainSuspendedLine =>
      'Этот домен приостановлен. Напишите в поддержку, чтобы узнать причину.';

  @override
  String get domainVerifyTitle => 'Подтвердите почту регистранта';

  @override
  String get domainVerifyBody =>
      'Регистратор отправил письмо на адрес регистранта. Откройте его и подтвердите, иначе домен перестанет работать.';

  @override
  String get domainVerifySendAgain => 'Отправить ещё раз';

  @override
  String get domainVerifySent =>
      'Отправлено. Проверьте входящие на почте регистранта.';

  @override
  String get domainDnsRecords => 'Записи DNS';

  @override
  String get domainDnsRecordsHelp => 'Почта, поддомены и проверка сайта';

  @override
  String get domainMoveOut => 'Перенести к другому регистратору';

  @override
  String domainMoveOutAfter(String date) {
    return 'Перенос станет доступен после $date';
  }

  @override
  String get domainMoveOutHelp =>
      'Получить код переноса для другого регистратора';

  @override
  String domainMoveOutTitle(String name) {
    return 'Перенести $name?';
  }

  @override
  String domainMoveOutBody(String name) {
    return 'Это снимет блокировку с домена и один раз покажет код переноса. Введите $name для подтверждения.';
  }

  @override
  String get domainMoveOutConfirm => 'Получить код переноса';

  @override
  String domainMoveOutLocked(String date) {
    return 'Перенос станет доступен после $date.';
  }

  @override
  String get domainTransferCodeTitle => 'Код переноса';

  @override
  String get domainTransferCodeBody =>
      'Передайте этот код новому регистратору. Он показывается только один раз, поэтому скопируйте его сейчас.';

  @override
  String get domainTransferCode => 'Код';

  @override
  String get domainUnlocked => 'Разблокирован для переноса';

  @override
  String get domainLockAgain => 'Заблокировать снова';

  @override
  String get domainLocked => 'Снова заблокирован.';

  @override
  String get domainReauthTitle => 'Войдите снова';

  @override
  String get domainReauthSendCode => 'Отправить код на почту';

  @override
  String domainReauthCodeSent(String email) {
    return 'Мы отправили код на $email.';
  }

  @override
  String get domainReauthCode => 'Код из письма';

  @override
  String get domainReauthSignIn => 'Войти';

  @override
  String get domainReauthSignOut =>
      'Выйдите и войдите заново, а затем попробуйте ещё раз.';

  @override
  String get dnsRecordsEmpty => 'Записей пока нет.';

  @override
  String get dnsRecordAdd => 'Добавить запись';

  @override
  String get dnsRecordEdit => 'Изменить запись';

  @override
  String get dnsRecordManaged => 'Используется вашим сайтом Casama';

  @override
  String get dnsRecordType => 'Тип';

  @override
  String get dnsRecordHost => 'Имя';

  @override
  String dnsRecordHostHelp(String name) {
    return 'Оставьте пустым для самого $name или введите www, shop…';
  }

  @override
  String get dnsRecordAnswer => 'Значение';

  @override
  String get dnsRecordTtl => 'TTL (в секундах)';

  @override
  String get dnsRecordPriority => 'Приоритет';

  @override
  String get dnsRecordSave => 'Сохранить';

  @override
  String get dnsRecordDeleteTitle => 'Удалить эту запись?';

  @override
  String dnsRecordDeleteBody(String type, String host, String answer) {
    return '$type $host → $answer';
  }

  @override
  String get dnsRecordTtlInvalid => 'От 300 секунд и больше';

  @override
  String get dnsRecordAnswerRequired => 'Обязательное поле';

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
  String get deleteAccountDomains =>
      'Домены, купленные в ваших рабочих пространствах';

  @override
  String get deleteAccountDomainsBody =>
      'Эти домены останутся зарегистрированными до конца оплаченного срока. Автопродление остановится, а их сайты перестанут работать.';

  @override
  String get whatsNew010Sites =>
      'Опубликуйте страницу в сети по собственному адресу и подключите к ней свой домен.';

  @override
  String get inAppAlertOpen => 'Открыть';

  @override
  String get pushPrefsTitle => 'Уведомления';

  @override
  String get pushPrefsHelp =>
      'Выберите, что будет приходить со звуком на ваши устройства. Всё остальное по-прежнему попадает во «Входящие».';

  @override
  String get pushAllOn => 'Все включены';

  @override
  String pushKindOff(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'replies': 'Ответы выкл.',
      'needsYou': 'Ждёт вас выкл.',
      'routines': 'Сценарии и сводки выкл.',
      'suggestions': 'Предложения и проверки выкл.',
      'other': 'Аккаунт выкл.',
    });
    return '$_temp0';
  }

  @override
  String pushSomeOff(int count) {
    return 'Выключено категорий: $count';
  }

  @override
  String get pushReplies => 'Ответы';

  @override
  String get pushRepliesHelp =>
      'Когда бот отвечает на ваш вопрос, если вы вышли из чата.';

  @override
  String get pushNeedsYou => 'Ждёт вас';

  @override
  String get pushNeedsYouHelp =>
      'Одобрения, пароли и передача управления, которых ждут ваши боты.';

  @override
  String get pushNeedsYouOffWarning =>
      'Выкл.: ваши боты будут ждать, пока вы не откроете приложение.';

  @override
  String get pushRoutines => 'Сценарии и сводки';

  @override
  String get pushRoutinesHelp => 'Результаты сценариев и ваша утренняя сводка.';

  @override
  String get pushSuggestions => 'Предложения и проверки';

  @override
  String get pushSuggestionsHelp =>
      'То, что ваши боты предлагают сделать для вас.';

  @override
  String get pushAccount => 'Аккаунт';

  @override
  String get pushAccountHelp =>
      'Заканчивающиеся кредиты, проекты и ваш сервер.';

  @override
  String get pushHideReplyText => 'Скрывать текст ответов';

  @override
  String get pushHideReplyTextHelp =>
      'В уведомлениях будет сказано, что бот ответил, но без текста сообщения.';

  @override
  String get reactToMessage => 'Отреагировать';

  @override
  String get moreReactions => 'Другие реакции';

  @override
  String get reactionsTitle => 'Реакции';

  @override
  String get reactionsAll => 'Все';

  @override
  String get reactionsYou => 'Вы';

  @override
  String get reactionsTapToRemove => 'Нажмите, чтобы убрать';

  @override
  String get reactionsNone => 'Реакций пока нет.';

  @override
  String get reactionsLoadFailed => 'Не удалось загрузить, кто отреагировал.';

  @override
  String get searchEmoji => 'Поиск эмодзи';

  @override
  String reactionChip(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count реакций',
      many: '$count реакций',
      few: '$count реакции',
      one: '$count реакция',
    );
    return '$emoji, $_temp0';
  }

  @override
  String reactionChipMine(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count реакций',
      many: '$count реакций',
      few: '$count реакции',
      one: '$count реакция',
    );
    return '$emoji, $_temp0, включая вашу';
  }

  @override
  String reactionQuick(String emoji) {
    return 'Поставить реакцию $emoji';
  }

  @override
  String reactionRemove(String emoji) {
    return 'Убрать вашу реакцию $emoji';
  }

  @override
  String get packsShelfTitle => 'Наборы';

  @override
  String get packsShelfHelp =>
      'Боты, навыки и сценарии, которые работают вместе и добавляются за один раз.';

  @override
  String get packReviewed => 'Проверено';

  @override
  String get packNotReviewed => 'Не проверялось Casama';

  @override
  String packCountBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ботов',
      many: '$count ботов',
      few: '$count бота',
      one: '$count бот',
    );
    return '$_temp0';
  }

  @override
  String packCountSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count навыков',
      many: '$count навыков',
      few: '$count навыка',
      one: '$count навык',
    );
    return '$_temp0';
  }

  @override
  String packCountRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сценариев',
      many: '$count сценариев',
      few: '$count сценария',
      one: '$count сценарий',
    );
    return '$_temp0';
  }

  @override
  String packCountApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложений',
      many: '$count приложений',
      few: '$count приложения',
      one: '$count приложение',
    );
    return '$_temp0';
  }

  @override
  String packCountLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стилей',
      many: '$count стилей',
      few: '$count стиля',
      one: '$count стиль',
    );
    return '$_temp0';
  }

  @override
  String packCountTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count инструментов',
      many: '$count инструментов',
      few: '$count инструмента',
      one: '$count инструмент',
    );
    return '$_temp0';
  }

  @override
  String packCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элементов',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String get packStarterSet => 'Стартовый набор';

  @override
  String get packAddFromLink => 'Добавить набор по ссылке';

  @override
  String get packAddFromLinkHelp =>
      'Вставьте ссылку на набор на GitHub и сначала посмотрите, что он добавит.';

  @override
  String get packAddFromFile => 'Добавить из файла';

  @override
  String get packAddFromFileHelp => 'Выберите .zip-файл набора.';

  @override
  String get packLinkLabel => 'Ссылка на GitHub';

  @override
  String get packFileUnreadable => 'Этот файл не является .zip-архивом набора.';

  @override
  String get packFileTooBig => 'Этот файл слишком большой для набора.';

  @override
  String packSource(String where, String commit) {
    return '$where ($commit)';
  }

  @override
  String get packFromFile => 'Из файла';

  @override
  String get packFromShare => 'Поделились с вами';

  @override
  String get packAlreadyHere =>
      'В этом рабочем пространстве уже есть такой набор.';

  @override
  String get packOpenInstalled => 'Открыть установленные наборы';

  @override
  String get packAdd => 'Добавить набор';

  @override
  String packWizardTitle(String name) {
    return 'Добавить «$name»';
  }

  @override
  String get packWhatsInside => 'Что внутри';

  @override
  String get packWhatsInsideHelp => 'Снимите галочки с того, что вам не нужно.';

  @override
  String get packSectionBots => 'Боты';

  @override
  String get packSectionSkills => 'Навыки';

  @override
  String get packSectionRoutines => 'Сценарии';

  @override
  String get packSectionApps => 'Приложения';

  @override
  String get packSectionLooks => 'Стили';

  @override
  String get packSectionIncludes => 'Из галереи';

  @override
  String get packSectionTools => 'Инструменты';

  @override
  String get packSkillRunsScripts => 'Запускает скрипты на компьютере бота';

  @override
  String get packSkillForWorkspace => 'Для всего рабочего пространства';

  @override
  String packRoutineRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Запускается примерно $count раза в неделю',
      many: 'Запускается примерно $count раз в неделю',
      few: 'Запускается примерно $count раза в неделю',
      one: 'Запускается примерно $count раз в неделю',
      zero: 'Запускается время от времени',
    );
    return '$_temp0';
  }

  @override
  String packAppHost(String host) {
    return 'Обращается к $host';
  }

  @override
  String packToolRemote(String url) {
    return 'Подключается к $url';
  }

  @override
  String get packIncludeMissing => 'Не найдено в галерее';

  @override
  String get packLookHelp =>
      'После добавления можно сразу использовать на этом устройстве.';

  @override
  String get packNothingTicked => 'Отметьте хотя бы один элемент.';

  @override
  String get packQuestions => 'Несколько вопросов';

  @override
  String get packQuestionsHelp =>
      'Набор подставит эти ответы в своих ботов и сценарии.';

  @override
  String get packSecretsTitle => 'Ключи и настройки';

  @override
  String get packSecretsHelp => 'Они нужны инструментам набора для работы.';

  @override
  String get packReachTitle => 'К чему имеет доступ';

  @override
  String get packReachHelp => 'Определено Casama по файлам набора.';

  @override
  String get packReachRunsCode => 'Запускает код';

  @override
  String get packReachComputer => 'Использует компьютер бота';

  @override
  String packReachHosts(String hosts) {
    return 'Обращается к $hosts';
  }

  @override
  String get packReachNoHosts => 'Не обращается к другим сайтам';

  @override
  String packReachSecrets(String names) {
    return 'Использует ключи: $names';
  }

  @override
  String packReachRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Примерно $count запуска по расписанию в неделю',
      many: 'Примерно $count запусков по расписанию в неделю',
      few: 'Примерно $count запуска по расписанию в неделю',
      one: 'Примерно $count запуск по расписанию в неделю',
      zero: 'Нет запусков по расписанию',
    );
    return '$_temp0';
  }

  @override
  String get packUnreviewedWarning =>
      'Casama не проверял этот набор. Добавляйте его, только если доверяете источнику. Его сценарии изначально выключены.';

  @override
  String get packPickBotTitle => 'Какому боту добавить?';

  @override
  String get packPickBotHelp =>
      'В этом наборе нет своего бота. Выберите бота для его сценариев и инструментов.';

  @override
  String packDoneTitle(String name) {
    return '«$name» добавлен';
  }

  @override
  String get packDoneHelp => 'Вот что было добавлено.';

  @override
  String get packPendingHelp =>
      'Мы отправили запрос администратору. Набор добавится после одобрения.';

  @override
  String get packStatusInstalled => 'Добавлено';

  @override
  String get packStatusPending => 'Ожидает администратора';

  @override
  String get packStatusSkipped => 'Пропущено';

  @override
  String get packStatusFailed => 'Не сработало';

  @override
  String get packStatusDevice => 'На этом устройстве';

  @override
  String get packConnectTitle => 'Подключите его приложения';

  @override
  String get packConnectHelp =>
      'Его боты заработают в полную силу после подключения этих приложений.';

  @override
  String get packLooksTitle => 'Использовать стиль на этом устройстве?';

  @override
  String get packUseLook => 'Использовать';

  @override
  String get packLookInUse => 'Используется';

  @override
  String get packInstalledTitle => 'Этот набор уже добавлен';

  @override
  String get packsInstalledTitle => 'Установленные наборы';

  @override
  String get packsInstalledRow =>
      'Наборы, добавленные этим рабочим пространством, и их обновления';

  @override
  String get packsInstalledEmpty =>
      'Наборов пока нет. Найдите подходящий на полке «Наборы» или добавьте по ссылке.';

  @override
  String get packEditedBadge => 'Изменено вами';

  @override
  String get packRemove => 'Удалить';

  @override
  String get packUpToDate => 'Установлена последняя версия набора.';

  @override
  String get packCantCheck =>
      'Этот набор добавлен из файла или по ссылке, поэтому проверять обновления для него нельзя.';

  @override
  String packUpdateTitle(String name) {
    return 'Обновить «$name»';
  }

  @override
  String packDiffAdded(String names) {
    return 'Новое: $names';
  }

  @override
  String packDiffRemoved(String names) {
    return 'Удалено: $names';
  }

  @override
  String packDiffChanged(String name) {
    return 'Изменено: $name';
  }

  @override
  String packDiffHosts(String hosts) {
    return 'Новые сайты, к которым обращается: $hosts';
  }

  @override
  String packDiffSecrets(String names) {
    return 'Новые ключи, которые нужны: $names';
  }

  @override
  String packDiffSchedules(String names) {
    return 'Новые расписания: $names';
  }

  @override
  String packDiffRuns(String from, String to) {
    return 'Запусков по расписанию в неделю: $from → $to';
  }

  @override
  String get packDiffNone => 'Ничего заметного не изменилось.';

  @override
  String get packEditedTitle => 'Что вы изменили';

  @override
  String get packEditedHelp =>
      'Ваша версия сохраняется, если вы сами её не переключите.';

  @override
  String get packTakeTheirs => 'Взять версию из набора';

  @override
  String get packReachGrewTitle => 'Доступ стал шире';

  @override
  String get packReachGrewHelp =>
      'Новая версия может обращаться к большему, чем текущая.';

  @override
  String get packReachConfirm => 'Я проверил новый доступ';

  @override
  String packUpdated(String name) {
    return '«$name» обновлён.';
  }

  @override
  String packRemoveTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get packRemoveBody =>
      'Его инструменты и ключи будут удалены, а также навыки и сценарии, которые вы не меняли. Подключения к приложениям останутся.';

  @override
  String get packRemoveBots => 'Также удалить ботов, созданных этим набором';

  @override
  String packRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Набор удалён. $count элемента остались, так как вы их изменили.',
      many: 'Набор удалён. $count элементов остались, так как вы их изменили.',
      few: 'Набор удалён. $count элемента остались, так как вы их изменили.',
      one: 'Набор удалён. $count элемент остался, так как вы его изменили.',
      zero: 'Набор удалён.',
    );
    return '$_temp0';
  }

  @override
  String get sharePackTitle => 'Поделиться как набором';

  @override
  String get sharePackRow => 'Упаковать ботов и навыки для другого человека';

  @override
  String get sharePackHelp =>
      'Ключи, чаты, память, раздел «О вас» и выбор модели никогда не включаются.';

  @override
  String get sharePackBots => 'Боты';

  @override
  String get sharePackBotsHelp =>
      'Выберите до 5. Каждый передаётся со своими инструкциями, навыками и сценариями.';

  @override
  String get sharePackSkills => 'Навыки рабочего пространства';

  @override
  String get sharePackName => 'Название';

  @override
  String get sharePackSummary => 'Короткое описание в одну строку';

  @override
  String get sharePackLook => 'Включить тему оформления с этого устройства';

  @override
  String get sharePackCheck => 'Проверить и поделиться';

  @override
  String get sharePackFindingsTitle => 'Некоторые строки похожи на ключи';

  @override
  String get sharePackFindingsHelp =>
      'Проверьте их перед отправкой. Вернитесь, чтобы исправить, или поделитесь, если всё безопасно.';

  @override
  String sharePackFinding(String path, int line, String what) {
    return '$path, строка $line: $what';
  }

  @override
  String get sharePackGoBack => 'Назад';

  @override
  String get sharePackAnyway => 'Всё равно поделиться';

  @override
  String get sharePackLinkTitle => 'Ссылка на ваш набор';

  @override
  String sharePackLinkHelp(String date) {
    return 'Любой, кто вошёл в Casama, сможет открыть её до $date.';
  }

  @override
  String get sharePackShare => 'Поделиться';

  @override
  String get sharePackSaveFile => 'Сохранить как файл';

  @override
  String get sharePackLinkCopied => 'Ссылка скопирована.';

  @override
  String get sharePackStop => 'Прекратить доступ по ссылке';

  @override
  String get sharePackStopped => 'Ссылка больше не работает.';

  @override
  String pluginFromPack(String pack) {
    return 'Из набора «$pack»';
  }

  @override
  String get pluginFromPackHelp =>
      'Обновить или удалить его можно вместе с набором в разделе Галерея → Установленные наборы.';

  @override
  String get pluginSettings => 'Настройки';

  @override
  String get pluginEditSettings => 'Изменить настройки';

  @override
  String get pluginSettingsSaved => 'Настройки сохранены.';

  @override
  String get galleryPolicyKeyHelp =>
      'Можно также ввести репозиторий (repo/owner:name) или набор (pack/name).';

  @override
  String galleryPolicyUseKey(String key) {
    return 'Добавить $key';
  }

  @override
  String galleryApprovalPack(String name) {
    return 'Набор: $name';
  }

  @override
  String get reportPackShare => 'Пожаловаться на этот набор';

  @override
  String get appLock => 'Блокировка приложения';

  @override
  String get appLockRow => 'Запрашивать разблокировку при открытии Casama';

  @override
  String get appLockHelp =>
      'Casama просит разблокировать вход при запуске и после перерыва. Пока защита включена, данные входа хранятся в связке ключей этого устройства.';

  @override
  String get appLockSwitch => 'Блокировать Casama';

  @override
  String get appLockLocked => 'Casama заблокирован';

  @override
  String get appLockUnlock => 'Разблокировать';

  @override
  String get appLockUnlockWithPasskey =>
      'Разблокировать с помощью ключа доступа';

  @override
  String get appLockUnlockReason => 'Разблокировать Casama';

  @override
  String get appLockTurnOnReason => 'Включить блокировку приложения';

  @override
  String get appLockConfirmReason => 'Подтвердите, что это вы';

  @override
  String get appLockConfirmTitle => 'Подтвердите, что это вы';

  @override
  String get approvalConfirmTitle => 'Разрешить?';

  @override
  String get approvalConfirmBody =>
      'Это действие повышенного риска. Разрешить боту продолжить?';

  @override
  String get approvalConfirmAllow => 'Разрешить';

  @override
  String appLockUnlockWith(String method) {
    return 'Используйте $method.';
  }

  @override
  String get appLockDeviceIos => 'Face ID, Touch ID или код-пароль';

  @override
  String get appLockDeviceAndroid =>
      'отпечаток пальца, распознавание лица или блокировку экрана';

  @override
  String get appLockDeviceMac => 'Touch ID или пароль вашего Mac';

  @override
  String get appLockDeviceWindows => 'Windows Hello';

  @override
  String get appLockDeviceOther => 'блокировку экрана вашего устройства';

  @override
  String appLockMethodDevice(String method) {
    return 'Разблокируется через $method';
  }

  @override
  String get appLockMethodPin => 'Разблокируется 6-значным PIN-кодом';

  @override
  String get appLockMethodPasskey => 'Разблокируется ключом доступа';

  @override
  String get appLockPinHint => 'Введите PIN-код';

  @override
  String appLockPinWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Неверный PIN-код. Осталось $count попытки.',
      many: 'Неверный PIN-код. Осталось $count попыток.',
      few: 'Неверный PIN-код. Осталось $count попытки.',
      one: 'Неверный PIN-код. Осталась $count попытка.',
      zero: 'Неверный PIN-код.',
    );
    return '$_temp0';
  }

  @override
  String get appLockPinStopped =>
      'Слишком много неверных попыток. Выйдите и снова войдите в аккаунт, чтобы открыть Casama.';

  @override
  String get appLockFailed => 'Не получилось. Попробуйте ещё раз.';

  @override
  String get appLockUnavailable =>
      'Это устройство сейчас не может разблокировать Casama. Выйдите и снова войдите в аккаунт.';

  @override
  String get appLockSignOutConfirm =>
      'При выходе блокировка приложения на этом устройстве отключится. Войдите снова, чтобы открыть Casama.';

  @override
  String get appLockCallRinging =>
      'Идёт входящий звонок. Разблокируйте, чтобы ответить.';

  @override
  String get appLockRequiredTitle => 'Включите блокировку приложения';

  @override
  String appLockRequiredBody(String workspace) {
    return 'В $workspace блокировка приложения обязательна на каждом устройстве, где открыт Casama.';
  }

  @override
  String get appLockRequiredNoWay =>
      'Этот браузер не может использовать ключи доступа с этим сервером, поэтому заблокировать Casama здесь нельзя. Откройте Casama в приложении на телефоне или компьютере.';

  @override
  String appLockRequiredBy(String workspace) {
    return 'Вкл. Обязательно для $workspace';
  }

  @override
  String get appLockTurnOn => 'Включить';

  @override
  String get appLockTurnedOn => 'Блокировка приложения включена';

  @override
  String get appLockNoWayHere =>
      'Этот браузер не может использовать ключи доступа с данным сервером, поэтому заблокировать Casama здесь нельзя.';

  @override
  String get appLockNotChecked => 'Не удалось подтвердить вашу личность.';

  @override
  String get appLockPinSetupTitle => 'Задайте PIN-код';

  @override
  String get appLockPinAgainTitle => 'Введите PIN-код ещё раз';

  @override
  String get appLockPinSetupBody =>
      '6 цифр. Он понадобится для входа в Casama.';

  @override
  String get appLockPinNext => 'Продолжить';

  @override
  String get appLockPinMismatch => 'PIN-коды не совпали. Задайте код заново.';

  @override
  String get appLockPinNotSaved =>
      'Не удалось сохранить PIN-код на этом устройстве.';

  @override
  String get appLockPinChanged => 'PIN-код изменён';

  @override
  String get appLockChangePin => 'Изменить PIN-код';

  @override
  String get appLockAfter => 'Блокировать через';

  @override
  String get appLockAfterHelp =>
      'Время в фоне, в свёрнутом виде или за окнами других приложений на компьютере.';

  @override
  String get appLockAfterImmediately => 'Сразу';

  @override
  String get appLockAfterOneMinute => '1 минута';

  @override
  String get appLockAfterFiveMinutes => '5 минут';

  @override
  String get appLockAfterFifteenMinutes => '15 минут';

  @override
  String get appLockAfterOneHour => '1 час';

  @override
  String get appLockBlockScreenshots => 'Блокировать снимки экрана';

  @override
  String get appLockBlockScreenshotsHelp =>
      'На скриншотах, записях экрана и при демонстрации экрана Casama не будет виден.';

  @override
  String get appLockLockNow => 'Заблокировать сейчас';

  @override
  String get appLockPrivacySection => 'Дополнительная приватность';

  @override
  String get appLockAskBeforeRisky => 'Подтверждать рискованные действия';

  @override
  String get appLockAskBeforeRiskyHelp =>
      'Повторно разблокировать перед удалением аккаунта, созданием ключей, изменением оплаты, экспортом данных, одобрением рискованных запросов и переходом к управлению компьютером.';

  @override
  String get requireAppLock => 'Требовать блокировку приложения';

  @override
  String get requireAppLockHelp =>
      'Участники должны включать блокировку Casama на каждом устройстве. В браузере для этого нужен ключ доступа.';

  @override
  String get requireAppLockOwnFirst =>
      'Сначала включите блокировку приложения на этом устройстве.';

  @override
  String get permLocation => 'Геолокация';

  @override
  String get permLocationAlways => 'Геолокация в фоне';

  @override
  String get permCamera => 'Камера';

  @override
  String get permMicrophone => 'Микрофон';

  @override
  String get permSpeech => 'Распознавание речи';

  @override
  String get permPhotos => 'Фото';

  @override
  String get permContacts => 'Контакты';

  @override
  String get permCalendar => 'Календари';

  @override
  String get permHealth => 'Здоровье';

  @override
  String get permNotifications => 'Уведомления';

  @override
  String get permNotificationAccess => 'Доступ к уведомлениям';

  @override
  String get permAccessibility => 'Универсальный доступ';

  @override
  String get permScreenRecording => 'Запись экрана';

  @override
  String get permAutomation => 'Автоматизация';

  @override
  String get permFullDisk => 'Полный доступ к диску';

  @override
  String get permSharedFolders => 'Общие папки';

  @override
  String get permLocalTools => 'Локальные инструменты';

  @override
  String get cardPermissions => 'Разрешения';

  @override
  String permissionsTitle(String device) {
    return 'Включите эти разрешения для $device';
  }

  @override
  String get permStateOn => 'Вкл.';

  @override
  String get permStateOff => 'Выкл.';

  @override
  String get permStateNotAsked => 'Ещё не запрашивалось';

  @override
  String get permStateLimited => 'Ограничено';

  @override
  String get permStateUnknown => 'Неизвестно';

  @override
  String get permStateUnavailable => 'Недоступно на этом устройстве';

  @override
  String get permStateUpdate => 'Обновите Casama, чтобы включить это здесь';

  @override
  String get permTurnOn => 'Включить';

  @override
  String get permOpenSettings => 'Открыть настройки';

  @override
  String get permOpenHealth => 'Открыть «Здоровье»';

  @override
  String get permHealthIosHow =>
      'В приложении «Здоровье» нажмите на своё фото, затем «Приложения», выберите Casama и включите данные, которые разрешено читать вашим ботам.';

  @override
  String get permChoose => 'Выбрать';

  @override
  String get permRestart => 'Перезапустить Casama';

  @override
  String get permRestartToFinish => 'Перезапустите Casama, чтобы завершить';

  @override
  String permOpenedOn(String device) {
    return 'Открыто на $device';
  }

  @override
  String permSentTo(String device) {
    return 'Отправлено на $device: нажмите на уведомление там';
  }

  @override
  String permOffline(String device) {
    return 'Устройство $device не в сети';
  }

  @override
  String permRestarting(String device) {
    return 'Перезапускаем Casama на $device';
  }

  @override
  String permOnlyOwner(String device) {
    return 'Включать эти настройки может только владелец $device';
  }

  @override
  String get permNotNowLine => 'Не сейчас';

  @override
  String get permContinue => 'Продолжить';

  @override
  String get permContinueMessage => 'Всё включено, продолжай.';

  @override
  String get permContinuedLine => 'Включено';

  @override
  String get permissionsScreenTitle => 'Разрешения';

  @override
  String get permissionsScreenHelp =>
      'Что боты могут использовать на этом устройстве. Ничего не запрашивается, пока вы не нажмёте.';

  @override
  String get permissionsRowHelp =>
      'Геолокация, экран, микрофон и другое на этом устройстве';

  @override
  String permOtherDevice(String device) {
    return 'Это было предназначено для $device. Откройте Casama там, чтобы включить.';
  }

  @override
  String get permAnotherDevice => 'другое устройство';

  @override
  String get permissionsNone => 'На этом устройстве нечего включать.';

  @override
  String get widgetNeedsYou => 'Ждёт вас';

  @override
  String get widgetAllClear => 'Всё чисто';

  @override
  String get widgetAllow => 'Разрешить';

  @override
  String get widgetDeny => 'Отклонить';

  @override
  String get widgetReview => 'Проверить';

  @override
  String get widgetOpen => 'Открыть';

  @override
  String get widgetDoIt => 'Сделать';

  @override
  String get widgetRunNow => 'Запустить';

  @override
  String get widgetStarted => 'Запущено';

  @override
  String get widgetStop => 'Стоп';

  @override
  String get widgetAsk => 'Спросить';

  @override
  String widgetAskBot(String bot) {
    return 'Спросить $bot';
  }

  @override
  String get widgetTalk => 'Позвонить';

  @override
  String get widgetTry => 'Попробуйте';

  @override
  String get widgetUpNext => 'Далее';

  @override
  String get widgetNoRoutines => 'Сценариев пока нет';

  @override
  String get widgetWorking => 'Работает';

  @override
  String get widgetWaiting => 'Ждёт вас';

  @override
  String get widgetIdle => 'Свободен';

  @override
  String widgetRepliedAt(String time) {
    return 'Ответ в $time';
  }

  @override
  String get widgetBrief => 'Сводка';

  @override
  String widgetBriefAt(String time) {
    return 'Сводка в $time';
  }

  @override
  String get widgetNoBrief => 'Сводки ещё нет';

  @override
  String get widgetToday => 'Сегодня';

  @override
  String get widgetCredits => 'Кредиты';

  @override
  String widgetCreditsLeft(String amount) {
    return 'Осталось $amount';
  }

  @override
  String widgetSpentToday(String amount) {
    return '$amount сегодня';
  }

  @override
  String widgetUsedPct(String n) {
    return 'Потрачено $n %';
  }

  @override
  String widgetResetsAt(String time) {
    return 'Сброс в $time';
  }

  @override
  String get widgetFinished => 'Готово';

  @override
  String get widgetLibrary => 'Библиотека';

  @override
  String get widgetNoCreations => 'Пока ничего нет';

  @override
  String get widgetTasks => 'Задачи';

  @override
  String get widgetTodo => 'Сделать';

  @override
  String get widgetInProgress => 'В работе';

  @override
  String get widgetInReview => 'На проверке';

  @override
  String get widgetBlocked => 'Заблокировано';

  @override
  String get widgetSignIn => 'Откройте Casama для входа';

  @override
  String get widgetNoBots => 'Познакомьтесь с первым ботом';

  @override
  String widgetAsOf(String time) {
    return 'на $time';
  }

  @override
  String get widgetUpdateServer =>
      'Обновите свой сервер Casama, чтобы использовать этот виджет';

  @override
  String widgetNeedsOkFrom(String bot) {
    return '$bot ждёт одобрения';
  }

  @override
  String widgetSuggests(String bot) {
    return '$bot предлагает';
  }

  @override
  String widgetTakeOver(String bot) {
    return '$bot просит вас взять управление';
  }

  @override
  String widgetNextBrief(String time) {
    return 'Следующая сводка: $time';
  }

  @override
  String get widgetNothingNext => 'Ничего не запланировано';

  @override
  String get widgetsTitle => 'Виджеты';

  @override
  String get widgetsRow => 'Ваши боты на экране «Домой» и экране блокировки';

  @override
  String get widgetsIntro =>
      'Виджеты показывают, что делают ваши боты и что ждёт вашего ответа, без открытия Casama.';

  @override
  String get widgetNameBot => 'Бот';

  @override
  String get widgetNameRoutines => 'Сценарии';

  @override
  String get widgetDescNeedsYou => 'Смотрите, какие боты ждут вашего ответа';

  @override
  String get widgetDescBot => 'Следите за работой одного бота';

  @override
  String get widgetDescAsk => 'Спрашивайте бота или звоните ему в одно касание';

  @override
  String get widgetDescRoutines =>
      'Смотрите ближайшие сценарии и запускайте их сразу';

  @override
  String get widgetDescToday =>
      'Смотрите весь свой день в одном большом виджете';

  @override
  String get widgetDescBrief => 'Читайте свою утреннюю сводку';

  @override
  String get widgetDescLibrary => 'Смотрите, что ваши боты создали недавно';

  @override
  String get widgetDescTasks => 'Следите за состоянием доски задач';

  @override
  String get widgetDescCredits => 'Следите за остатком кредитов';

  @override
  String get widgetsAddToHome => 'Добавить на экран «Домой»';

  @override
  String get widgetsPinUnsupported =>
      'Ваш лаунчер не позволяет добавлять виджеты отсюда. Коснитесь пустого места на экране «Домой» и удерживайте, нажмите «Виджеты» и выберите Casama.';

  @override
  String get widgetsHowToAdd => 'Как добавить';

  @override
  String get widgetsHowToIos =>
      'Коснитесь пустого места на экране «Домой» и удерживайте, нажмите «Изменить», затем «Добавить виджет» и выберите Casama.';

  @override
  String get widgetsHowToMac =>
      'Нажмите на дату и время в строке меню, выберите «Изменить виджеты» и найдите Casama. Или нажмите правой кнопкой по рабочему столу и выберите «Изменить виджеты».';

  @override
  String get widgetsLockScreen => 'Экран блокировки и элементы управления';

  @override
  String get widgetsLockScreenHelp =>
      'Коснитесь экрана блокировки и удерживайте, нажмите «Настроить», выберите «Экран блокировки» и нажмите на область под часами, чтобы добавить «Ждёт вас», «Далее», «Бот» или «Кредиты». Содержимое запросов скрыто до разблокировки.';

  @override
  String get widgetsControlsHelp =>
      'Откройте «Пункт управления», коснитесь экрана и удерживайте, нажмите «Добавить элемент управления» и выберите «Спросить Casama», «Позвонить боту» или «Запустить сценарий». Их также можно добавить в углы экрана блокировки и на кнопку действия.';

  @override
  String get widgetsShowDetails => 'Показывать подробности в виджетах';

  @override
  String get widgetsShowDetailsHelp =>
      'При включённой блокировке приложения виджеты показывают только числа и имена ботов, а нажатие кнопок открывает Casama. Включите этот параметр, чтобы видеть также запросы, сообщения и названия сценариев.';

  @override
  String get widgetsShowDetailsNoLock =>
      'Имеет значение только при включённой блокировке приложения. Без неё виджеты всегда показывают подробности.';

  @override
  String widgetsShowDetailsRequired(String workspace) {
    return 'В $workspace блокировка приложения обязательна, поэтому виджеты скрывают подробности.';
  }

  @override
  String get widgetsPinBot => 'Закрепить бота на экране «Домой»';

  @override
  String get widgetsPinBotHelp =>
      'Добавляет бота на экран «Домой» отдельной иконкой. Нажмите на неё, чтобы открыть чат.';

  @override
  String get widgetsPin => 'Закрепить';

  @override
  String get widgetNudgeNeedsYou =>
      'Отвечайте на запросы прямо с экрана «Домой» с помощью виджета «Ждёт вас».';

  @override
  String get widgetNudgeRoutines =>
      'Запускайте сценарии с экрана «Домой» с помощью виджета «Сценарии».';

  @override
  String get widgetNameCanvas => 'Холст';

  @override
  String get widgetDescCanvas =>
      'Показывает то, что туда поместили боты — например, цитату дня или обратный отсчёт';

  @override
  String get canvasEmpty => 'Попросите бота что-нибудь сюда добавить';

  @override
  String get canvasTry =>
      'Попробуйте: «Выводи цитату дня на мой экран блокировки»';

  @override
  String get canvasAutomatic => 'Автоматически';

  @override
  String canvasIn(String time) {
    return 'через $time';
  }

  @override
  String canvasSince(String time) {
    return 'прошло $time';
  }

  @override
  String get canvasNow => 'Сейчас';

  @override
  String canvasLeft(String n) {
    return 'Осталось $n';
  }

  @override
  String get canvasLeftUnit => 'осталось';

  @override
  String canvasDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дня',
      many: 'дней',
      few: 'дня',
      one: 'день',
    );
    return '$_temp0';
  }

  @override
  String get canvasCardLabel => 'Виджеты';

  @override
  String canvasPreviewAsk(String bot) {
    return '$bot хочет показать это в ваших виджетах';
  }

  @override
  String canvasPreviewAskHelp(String bot) {
    return 'После вашего согласия $bot сможет менять это без запроса. Вы можете отключить это в любой момент в разделе Настройки → Виджеты.';
  }

  @override
  String canvasPreviewSet(String bot) {
    return '$bot разместил это в ваших виджетах';
  }

  @override
  String get canvasShow => 'Показывать в виджетах';

  @override
  String get canvasShowing => 'Показывается в ваших виджетах';

  @override
  String canvasNotShown(String bot) {
    return 'Не показывается. $bot сможет спросить снова в другой день.';
  }

  @override
  String get canvasGone => 'Больше не показывается в ваших виджетах';

  @override
  String get canvasNotPlaced => 'Добавьте виджет «Холст», чтобы увидеть это.';

  @override
  String get canvasHowToIos =>
      'Коснитесь экрана «Домой» или экрана блокировки и удерживайте, нажмите «Изменить», затем «Добавить виджет», выберите Casama и затем «Холст».';

  @override
  String get canvasHowToMac =>
      'Нажмите правой кнопкой по рабочему столу, выберите «Изменить виджеты», найдите Casama и выберите «Холст».';

  @override
  String get canvasHowToElsewhere =>
      'Добавьте виджет «Холст» от Casama на телефоне или Mac, чтобы увидеть его там.';

  @override
  String get canvasAdded => 'Виджет «Холст» добавлен';

  @override
  String get canvasLockScreen => 'На экране блокировки';

  @override
  String get widgetsFromBots => 'От ваших ботов';

  @override
  String get widgetsFromBotsEmpty =>
      'Пока ничего нет. Попросите бота о чём-нибудь вроде: «Выводи цитату дня на мой экран блокировки».';

  @override
  String canvasSetAt(String time) {
    return 'Обновлено $time';
  }

  @override
  String canvasOnDevices(String devices) {
    return 'Показывается на: $devices';
  }

  @override
  String get canvasNoWidget => 'Виджет «Холст» ещё не добавлен';

  @override
  String get canvasPausedLine => 'На паузе';

  @override
  String get canvasWaitingLine => 'Ждёт вашего подтверждения';

  @override
  String get canvasHideLocked => 'Скрывать на заблокированном телефоне';

  @override
  String get canvasPause => 'Пауза';

  @override
  String get canvasResume => 'Возобновить';

  @override
  String get canvasClear => 'Очистить';

  @override
  String canvasClearTitle(String name) {
    return 'Очистить «$name»?';
  }

  @override
  String canvasClearMessage(String bot) {
    return 'Содержимое исчезнет из ваших виджетов. $bot сможет снова что-нибудь туда добавить.';
  }

  @override
  String get canvasAllowedBots => 'Боты в виджетах';

  @override
  String get canvasMayShow => 'Может показывать содержимое в виджетах';

  @override
  String canvasStopTitle(String bot) {
    return 'Остановить $bot?';
  }

  @override
  String canvasStopMessage(String bot) {
    return 'То, что $bot показывает в ваших виджетах, будет удалено, и ему придётся запросить разрешение заново.';
  }

  @override
  String get canvasStop => 'Остановить';

  @override
  String get canvasDeviceIos => 'iPhone';

  @override
  String get canvasDeviceAndroid => 'Телефон Android';

  @override
  String get canvasDeviceMac => 'Mac';

  @override
  String get widgetNudgeAction => 'Показать';

  @override
  String get widgetLowRisk => 'Низкий риск';

  @override
  String get widgetThisMonth => 'За этот месяц';

  @override
  String get watchNow => 'Сейчас';

  @override
  String get watchAsk => 'Спросить';

  @override
  String watchAskBot(String bot) {
    return 'Спросить $bot';
  }

  @override
  String get watchBots => 'Боты';

  @override
  String get watchUpNext => 'Далее';

  @override
  String get watchBrief => 'Сводка';

  @override
  String get watchSettings => 'Настройки';

  @override
  String get watchChat => 'Чат';

  @override
  String get watchTalk => 'Позвонить';

  @override
  String get watchCredits => 'Кредиты';

  @override
  String get watchNeedsYou => 'Ждёт вас';

  @override
  String get watchNeedsYouOne => '1 ждёт вас';

  @override
  String watchNeedsYouMany(String count) {
    return 'Ждут вас: $count';
  }

  @override
  String get watchNeedsOk => 'Ждёт одобрения';

  @override
  String watchNeedsOkFrom(String bot) {
    return '$bot ждёт одобрения';
  }

  @override
  String watchSuggests(String bot) {
    return '$bot предлагает';
  }

  @override
  String get watchTakeOver => 'Просит взять управление';

  @override
  String get watchAllClear => 'Всё чисто';

  @override
  String get watchNothingWaiting => 'Ничего не ждёт';

  @override
  String get watchAllow => 'Разрешить';

  @override
  String get watchDeny => 'Отклонить';

  @override
  String get watchHoldToAllow => 'Удерживайте';

  @override
  String get watchHoldHint => 'Разрешить? Нажмите дважды, чтобы разрешить.';

  @override
  String get watchReview => 'Проверить';

  @override
  String get watchReviewOnIphone => 'Проверить на iPhone';

  @override
  String get watchReviewOnPhone => 'Проверить на телефоне';

  @override
  String get watchWhyHighRisk => 'Высокий риск: ответьте на телефоне';

  @override
  String get watchWhyPayment => 'Оплата подтверждается на телефоне';

  @override
  String get watchWhySetting => 'По вашим настройкам — только на телефоне';

  @override
  String get watchWhyWorkspace =>
      'По правилам рабочего пространства — только на телефоне';

  @override
  String get watchWhyNotYours =>
      'Разрешить может только тот, кто начал этот чат';

  @override
  String get watchHighRisk => 'Высокий риск';

  @override
  String get watchMediumRisk => 'Средний риск';

  @override
  String get watchLowRisk => 'Низкий риск';

  @override
  String get watchAllowed => 'Разрешено';

  @override
  String get watchDenied => 'Запрещено';

  @override
  String get watchDone => 'Готово';

  @override
  String get watchAlreadyAnswered => 'Ответ уже дан';

  @override
  String get watchLockToAllow =>
      'Установите код-пароль на часы, чтобы разрешать с них';

  @override
  String get watchDoIt => 'Сделать';

  @override
  String get watchNotNow => 'Не сейчас';

  @override
  String get watchOpenOnIphone => 'Открыть на iPhone';

  @override
  String get watchOpenOnPhone => 'Открыть на телефоне';

  @override
  String get watchSentToPhone => 'Отправлено на телефон';

  @override
  String get watchWorking => 'Работает';

  @override
  String watchIsWorking(String bot) {
    return '$bot работает';
  }

  @override
  String get watchWaitingForYou => 'Ждёт вас';

  @override
  String watchRepliedAt(String time) {
    return 'Ответ в $time';
  }

  @override
  String get watchIdle => 'Свободен';

  @override
  String get watchOff => 'Выкл.';

  @override
  String watchStepCount(String count) {
    return 'Шаг $count';
  }

  @override
  String get watchStop => 'Стоп';

  @override
  String get watchStopped => 'Остановлено';

  @override
  String get watchFinished => 'Завершено';

  @override
  String get watchProblem => 'Остановлен из-за проблемы';

  @override
  String get watchCouldntFinish => 'Не удалось завершить';

  @override
  String get watchListening => 'Слушаю…';

  @override
  String get watchTapToStop => 'Нажмите, чтобы остановить';

  @override
  String get watchTypeInstead => 'Набрать текстом';

  @override
  String get watchSending => 'Отправка…';

  @override
  String get watchHeard => 'Услышано';

  @override
  String get watchUndo => 'Отменить';

  @override
  String get watchKeptOffline => 'Сохранено. Отправится, когда появится сеть';

  @override
  String watchKeptOld(String time) {
    return 'Отправить то, что вы спросили в $time?';
  }

  @override
  String get watchSend => 'Отправить';

  @override
  String get watchDiscard => 'Удалить';

  @override
  String get watchMicDenied =>
      'Разрешите микрофон в настройках, чтобы спрашивать голосом';

  @override
  String get watchNoDictation =>
      'На этом сервере нет голосового ввода. Используйте ввод текста';

  @override
  String get watchDidntCatch => 'Не расслышал. Попробуйте ещё раз';

  @override
  String get watchReply => 'Ответить';

  @override
  String get watchReadAloud => 'Прочитать вслух';

  @override
  String get watchStopReading => 'Остановить чтение';

  @override
  String get watchContinuesOnIphone => 'Продолжение на iPhone';

  @override
  String get watchContinuesOnPhone => 'Продолжение на телефоне';

  @override
  String get watchReplyReady => 'Ответ готов';

  @override
  String get watchYou => 'Вы';

  @override
  String get watchQuickYes => 'Да';

  @override
  String get watchQuickNo => 'Нет';

  @override
  String get watchQuickTellMore => 'Расскажи подробнее';

  @override
  String get watchQuickNotNow => 'Не сейчас';

  @override
  String get watchRunNow => 'Запустить';

  @override
  String get watchStarted => 'Запущено';

  @override
  String watchInMinutes(String minutes) {
    return 'через $minutes мин';
  }

  @override
  String get watchNoRoutines => 'Сценариев пока нет';

  @override
  String watchBriefAt(String time) {
    return 'Сводка в $time';
  }

  @override
  String watchBriefTomorrow(String time) {
    return 'Сводка завтра в $time';
  }

  @override
  String get watchNoBrief => 'Сводка не настроена';

  @override
  String get watchNoBots => 'Ботов пока нет. Создайте бота на телефоне';

  @override
  String get watchSigningIn => 'Входим в аккаунт';

  @override
  String watchSignedInAs(String name) {
    return 'Вы вошли как $name';
  }

  @override
  String get watchOpenPhoneToFinishIphone =>
      'Откройте Casama на iPhone, чтобы завершить';

  @override
  String get watchOpenPhoneToFinish =>
      'Откройте Casama на телефоне, чтобы завершить';

  @override
  String get watchUseCode => 'Войти по коду';

  @override
  String get watchCodeHelp =>
      'Введите код в Casama на телефоне или компьютере: Настройки → Часы';

  @override
  String get watchNewCode => 'Новый код';

  @override
  String get watchSignedOut => 'На часах выполнен выход';

  @override
  String get watchOpenToSignIn => 'Откройте Casama для входа';

  @override
  String watchAsOf(String time) {
    return 'на $time';
  }

  @override
  String get watchOffline => 'Нет сети';

  @override
  String get watchCouldntReach => 'Не удалось связаться с Casama';

  @override
  String get watchTryAgain => 'Повторить';

  @override
  String get watchServerTooOld =>
      'Обновите ваш сервер Casama, чтобы использовать часы';

  @override
  String get watchOutOfCredits => 'Закончились кредиты';

  @override
  String get watchDailyLimitReached => 'Достигнут дневной лимит';

  @override
  String get watchPlanLimitReached => 'Достигнут лимит тарифа';

  @override
  String get watchTalkOnPhone => 'Начинаю звонок на вашем телефоне';

  @override
  String get watchSignOut => 'Выйти с этих часов';

  @override
  String get watchHideDetails => 'Скрывать детали, когда рука опущена';

  @override
  String get watchReadRepliesAloud => 'Читать ответы вслух';

  @override
  String get watchAskUses => 'Бот для «Спросить»';

  @override
  String get watchWorkspace => 'Рабочее пространство';

  @override
  String get watchSignedInAsLabel => 'Аккаунт';

  @override
  String get watchCompNeedsYou => 'Ждёт вас';

  @override
  String get watchCompAsk => 'Спросить бота';

  @override
  String get watchCompBot => 'Бот';

  @override
  String get watchCompUpNext => 'Далее';

  @override
  String get watchCompCasama => 'Casama';

  @override
  String get watchCompDescNeedsYou =>
      'Сколько запросов ждёт ответа и какой первый';

  @override
  String get watchCompDescAsk => 'Задайте вопрос боту голосом в одно касание';

  @override
  String get watchCompDescBot => 'Состояние бота и чем он сейчас занят';

  @override
  String get watchCompDescUpNext => 'Ближайший сценарий и время его запуска';

  @override
  String get watchCompDescCredits => 'Кредиты, потраченные за этот период';

  @override
  String get watchNeedYouShort => 'ждут вас';

  @override
  String get watchControlAsk => 'Спросить Casama';

  @override
  String get watchControlTalk => 'Позвонить боту';

  @override
  String get watchControlRun => 'Запустить сценарий';

  @override
  String watchSiriNeeds(String count, String text) {
    return 'Ждут вас: $count. Первый: $text';
  }

  @override
  String get watchPhoneTitle => 'Часы';

  @override
  String get watchPhoneIntro =>
      'Отвечайте ботам, спрашивайте голосом и следите за их работой прямо с запястья.';

  @override
  String get watchPhoneWatches => 'Подключённые часы';

  @override
  String get watchPhoneNone =>
      'Часы ещё не подключены. Откройте Casama на часах, и вход выполнится сам.';

  @override
  String watchPhoneLastUsed(String time) {
    return 'Последнее использование: $time';
  }

  @override
  String get watchPhoneNeverUsed => 'Ещё не использовались';

  @override
  String get watchPhoneRemove => 'Удалить';

  @override
  String watchPhoneRemoveTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get watchPhoneRemoveBody =>
      'Вход на них сразу сбросится. Вы сможете войти снова позже.';

  @override
  String get watchPhoneUseCode => 'Войти на часах по коду';

  @override
  String get watchPhoneCodeHint => 'Код на ваших часах';

  @override
  String watchPhoneCodeAsk(String name) {
    return 'Войти на $name?';
  }

  @override
  String watchPhoneCodeAskBody(String workspace) {
    return 'На них будет выполнен вход в «$workspace» под вашим аккаунтом. Подтверждайте только код, который видите на своих часах.';
  }

  @override
  String get watchPhoneCodeAllow => 'Войти';

  @override
  String get watchPhoneCodeWrong => 'Код не подошёл. Проверьте его на часах';

  @override
  String get watchPhoneCodeTaken =>
      'На этих часах всё ещё открыт другой аккаунт. Удалите их там в разделе Настройки → Часы, затем получите новый код';

  @override
  String watchPhoneElsewhere(String workspace) {
    return 'Вход в «$workspace»';
  }

  @override
  String get watchPhoneElsewhereUnknown => 'Вход в другом рабочем пространстве';

  @override
  String watchPhoneSignedIn(String name) {
    return 'На $name выполнен вход';
  }

  @override
  String get watchPhoneAllowTitle => 'Одобрение с часов';

  @override
  String get watchPhoneAllowMedium => 'Низкий и средний риск';

  @override
  String get watchPhoneAllowMediumBody =>
      'Низкий риск — в одно касание, средний — с удержанием. Высокий риск и оплата всегда подтверждаются на телефоне.';

  @override
  String get watchPhoneAllowLow => 'Только низкий риск';

  @override
  String get watchPhoneAllowNone => 'Никогда';

  @override
  String get watchPhoneDetails => 'Показывать подробности на часах';

  @override
  String get watchPhoneDetailsBody =>
      'Выкл.: часы показывают только счётчики и имена ботов, без текста их сообщений.';

  @override
  String get watchPhoneQuickReplies => 'Быстрые ответы';

  @override
  String get watchPhoneQuickRepliesBody =>
      'Короткие ответы, которые можно отправить прямо из уведомления. До шести штук.';

  @override
  String get watchPhoneQuickAdd => 'Добавить быстрый ответ';

  @override
  String get watchPhoneQuickReset => 'Использовать встроенные ответы';

  @override
  String get watchPhoneHowTo => 'Добавьте Casama на циферблат';

  @override
  String get watchPhoneHowToApple =>
      'Коснитесь циферблата и удерживайте, нажмите «Править», затем выберите Casama для расширения. Поверните колёсико Digital Crown на циферблате, чтобы найти Casama в Смарт-стопке.';

  @override
  String get watchPhoneHowToWear =>
      'Коснитесь циферблата и удерживайте, чтобы добавить расширение Casama. Проведите влево от циферблата и нажмите «+», чтобы добавить карточку Casama.';

  @override
  String watchPhoneSigningInBanner(String name) {
    return 'Входим на $name…';
  }

  @override
  String get watchPhoneLockAsk => 'Выполнить вход на часах?';

  @override
  String get watchPhoneNudge =>
      'Casama есть и на часах. Отвечайте ботам прямо с запястья.';

  @override
  String get watchPhoneHandoffTitle => 'С ваших часов';

  @override
  String get watchPhoneRow => 'Ваши боты на Apple Watch или часах с Wear OS';

  @override
  String get watchPhoneAllowLowBody =>
      'Низкий риск — в одно касание. Всё остальное подтверждается на телефоне.';

  @override
  String get watchPhoneAllowNoneBody =>
      'С часов можно только запрещать. Разрешать нужно на телефоне.';

  @override
  String get watchPhoneDetailsLockOff =>
      'Отключено, так как включена блокировка приложения и часы не показывают текст ваших чатов. Включите, чтобы видеть подробности.';

  @override
  String get watchPhoneQuickHint => 'Короткий ответ';

  @override
  String get watchPhoneQuickTooLong => 'До 40 символов';

  @override
  String get watchPhoneQuickMoveUp => 'Переместить вверх';

  @override
  String get watchPhoneQuickMoveDown => 'Переместить вниз';

  @override
  String get watchPhoneQuickDelete => 'Удалить этот ответ';

  @override
  String get watchPhoneCodeBody =>
      'На часах откройте Casama и выберите «Войти по коду».';

  @override
  String get watchPhoneAppleWatch => 'Apple Watch';

  @override
  String get watchPhoneWearOs => 'Wear OS';

  @override
  String get watchCompDescWorking => 'Кто работает и что именно делает';

  @override
  String get watchCompDescBrief => 'Утренняя сводка';

  @override
  String get watchCodeWaiting => 'Ожидаем ввод кода…';

  @override
  String watchCodeA11y(String code) {
    return 'Код входа $code';
  }

  @override
  String get watchChooseBot => 'Выберите бота';

  @override
  String get watchChannelRequests => 'Запросы';

  @override
  String get watchChannelReplies => 'Ответы';

  @override
  String get watchChannelRuns => 'Работающие боты';

  @override
  String get watchChannelOther => 'Другое';

  @override
  String get watchOtherWorkspace =>
      'Это из другого рабочего пространства. Ответьте на телефоне';

  @override
  String get watchReplySent => 'Отправлено';

  @override
  String get watchReplyNotSent => 'Не удалось отправить ответ';

  @override
  String watchAskDropped(String time) {
    return 'Не удалось отправить запрос от $time';
  }

  @override
  String get watchNeedsHttps =>
      'Часы могут связываться с вашим сервером только по HTTPS или в домашней сети';

  @override
  String get watchSignIn => 'Войти';

  @override
  String get watchNotOnWatch =>
      'На этих часах нельзя ответить на этот запрос. Откройте его на телефоне';

  @override
  String watchMoreOnPhone(String count) {
    return 'Ещё $count на телефоне';
  }

  @override
  String get watchShareCrashReports => 'Отправлять отчёты о сбоях';

  @override
  String get showList => 'Показать список';

  @override
  String get hideList => 'Скрыть список';

  @override
  String get panePickLibrary =>
      'Выберите элемент из библиотеки, чтобы открыть его здесь.';

  @override
  String get panePickSetting => 'Выберите параметр, чтобы увидеть его здесь.';

  @override
  String get trackpad => 'Трекпад';

  @override
  String get trackpadHint =>
      'Один палец перемещает указатель, два — прокручивают, касание — нажимает.';

  @override
  String get trackpadTakeControl =>
      'Возьмите управление, чтобы пользоваться трекпадом.';

  @override
  String get foldScreenTitle => 'Складной экран';

  @override
  String get foldRowHelp => 'Как Casama видит экраны этого устройства';

  @override
  String get foldScreenHelp =>
      'Как сейчас раскрыто устройство и где проходит сгиб, по данным Casama. Раскройте, закройте или сложите устройство, чтобы увидеть изменения. Скопируйте данные, если экран отображается некорректно.';

  @override
  String get foldPose => 'Положение';

  @override
  String get foldWindow => 'Окно';

  @override
  String get foldInsets => 'Безопасная область';

  @override
  String get foldStrip => 'Боковая панель';

  @override
  String get foldFold => 'Сгиб';

  @override
  String get foldHinge => 'Шарнир';

  @override
  String get foldSystemSays => 'Что сообщает система';

  @override
  String get inviteGateLine =>
      'Доступ в Casama Cloud пока только по приглашениям.';

  @override
  String get inviteGateSelfHost =>
      'Запускать Casama на своём сервере может любой желающий.';

  @override
  String get joinTheWaitlist => 'Записаться в список ожидания';

  @override
  String get iHaveAnInvite => 'У меня есть приглашение';

  @override
  String get waitlistSubtitle =>
      'Мы открываем доступ постепенно. Когда подойдёт ваша очередь, вам придёт одно письмо.';

  @override
  String get waitlistNote => 'Какую задачу вы поручили бы боту первой?';

  @override
  String get waitlistNoteHint => 'Необязательно';

  @override
  String get waitlistSelfHosting => 'Я запускаю Casama на своём сервере';

  @override
  String get waitlistNewsletter =>
      'Также присылать мне ежемесячное письмо Casama (не чаще раза в месяц)';

  @override
  String get waitlistAppleRelay =>
      'Это приватный адрес, который Apple создала для вас. Оставьте его, если будете входить с Apple — Apple пересылает наши письма в ваши входящие.';

  @override
  String get waitlistJoinedTitle => 'Вы в списке ожидания.';

  @override
  String get waitlistJoinedBody =>
      'Мы открываем доступ постепенно. Когда подойдёт ваша очередь, придёт одно письмо — и больше ничего, если вы не подписывались на ежемесячную рассылку. Знаете кого-то, кто уже пользуется Casama? По его приглашению вы попадёте сразу.';

  @override
  String get waitlistJoinedCode => 'Есть код приглашения? Введите его здесь.';

  @override
  String get waitlistJoinedSelfHost =>
      'Не хотите ждать? Casama — проект с открытым исходным кодом. Запустите его на своём компьютере уже сегодня.';

  @override
  String get waitlistRunItYourself => 'Запустить самостоятельно';

  @override
  String get inviteSubtitle =>
      'Введите код приглашения или вставьте ссылку-приглашение.';

  @override
  String get inviteCodeLabel => 'Код приглашения';

  @override
  String get inviteNotFound =>
      'Этот код не подходит ни к одному приглашению. Проверьте его и попробуйте ещё раз.';

  @override
  String inviteFromName(String name) {
    return '$name приглашает вас в Casama';
  }

  @override
  String get inviteFromFriend => 'Друг приглашает вас в Casama';

  @override
  String inviteFromCampaign(String label) {
    return 'Ваше приглашение: $label';
  }

  @override
  String get inviteFromCasama => 'Ваше приглашение в Casama';

  @override
  String get inviteChooseSignIn =>
      'Теперь выберите способ входа. Используйте адрес, который хотите привязать к аккаунту.';

  @override
  String get inviteGoneHelp =>
      'Эти приглашения уже разобрали. Оставьте свой email — мы поставим вас в начало списка ожидания.';

  @override
  String get inviteEmailHelp =>
      'Мы откроем доступ для этого адреса и отправим на него ссылку для входа.';

  @override
  String inviteCheckInbox(String email) {
    return 'Доступ открыт. Проверьте $email: там ссылка для входа или введите код из письма здесь.';
  }

  @override
  String get inviteWaitlistedTitle => 'Вы в списке ожидания';

  @override
  String get inviteWaitlisted =>
      'Эти приглашения уже разобрали, но вы в начале очереди.';

  @override
  String get inviteUseEmailHere =>
      'На этом устройстве нажмите «Продолжить через email». Вход через Apple и Google по приглашению работает в приложениях для iPhone, Mac и Android.';

  @override
  String get inviteDifferentCode => 'Ввести другой код';

  @override
  String get inviteRefusedHelp =>
      'Запишитесь в список ожидания — мы напишем, когда подойдёт ваша очередь, или введите код приглашения, если он у вас есть.';

  @override
  String get inviteRefusedWaitlisted =>
      'Доступ в Casama Cloud пока только по приглашениям. Мы напишем, когда подойдёт ваша очередь. Есть код приглашения? Используйте его сейчас.';

  @override
  String inviteFriendsInvitesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count приглашения',
      many: 'Осталось $count приглашений',
      few: 'Осталось $count приглашения',
      one: 'Осталось $count приглашение',
      zero: 'Приглашений не осталось',
    );
    return '$_temp0';
  }

  @override
  String inviteFriendsInvitesUsed(int used, int total) {
    return 'Использовано $used из $total. Каждое приглашение позволяет другу создать аккаунт.';
  }

  @override
  String get inviteFriendsInvitesLocked =>
      'Ваши приглашения откроются после первого завершённого чата.';

  @override
  String get inviteWaitingTitle => 'Ждут вашего приглашения';

  @override
  String get inviteWaitingUses =>
      'Чтобы впустить человека, потребуется одно ваше приглашение.';

  @override
  String get inviteWaitingNoneLeft =>
      'Вы получите приглашение обратно, когда приглашённый друг завершит свой первый чат.';

  @override
  String get inviteWaitingLetIn => 'Впустить';

  @override
  String inviteWaitingLetInLabel(String email) {
    return 'Впустить $email';
  }

  @override
  String get inviteWaitingDone =>
      'Через несколько минут они получат письмо для регистрации.';

  @override
  String inviteShareSaved(int count, String link) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У меня $count приглашения в Casama — делюсь с вами одним.',
      many: 'У меня $count приглашений в Casama — делюсь с вами одним.',
      few: 'У меня $count приглашения в Casama — делюсь с вами одним.',
      one: 'У меня $count приглашение в Casama — делюсь с вами одним.',
    );
    return '$_temp0 Сейчас вход в Casama только по приглашениям, и эта ссылка сразу откроет вам доступ: $link';
  }

  @override
  String inviteShareSavedBonus(int count, String link, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У меня $count приглашения в Casama — делюсь с вами одним.',
      many: 'У меня $count приглашений в Casama — делюсь с вами одним.',
      few: 'У меня $count приглашения в Casama — делюсь с вами одним.',
      one: 'У меня $count приглашение в Casama — делюсь с вами одним.',
    );
    return '$_temp0 Сейчас вход в Casama только по приглашениям. Эта ссылка сразу откроет вам доступ, а после первого чата вы получите $amount бесплатного использования: $link';
  }

  @override
  String inviteShareNamed(String name, String text) {
    return '$name, $text';
  }

  @override
  String get inviteNameTitle => 'Для кого оно?';

  @override
  String get inviteNameHelp =>
      'Укажите имя получателя, и страница приглашения поприветствует его лично. Можно оставить пустым.';

  @override
  String get inviteNameHint => 'Имя';

  @override
  String get inviteNameShare => 'Поделиться приглашением';

  @override
  String get inviteAskTitle => 'Кому ещё это пригодится?';

  @override
  String inviteAskBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'У вас есть $count приглашения в Casama. Каждое сразу откроет другу доступ.',
      many:
          'У вас есть $count приглашений в Casama. Каждое сразу откроет другу доступ.',
      few:
          'У вас есть $count приглашения в Casama. Каждое сразу откроет другу доступ.',
      one:
          'У вас есть $count приглашение в Casama. Каждое сразу откроет другу доступ.',
    );
    return '$_temp0';
  }

  @override
  String inviteAskRewardBoth(String amount) {
    return 'Вы оба получите по $amount бесплатного использования после первого чата приглашённого.';
  }

  @override
  String inviteAskReward(String amount) {
    return 'Вы получите $amount бесплатного использования после первого чата приглашённого.';
  }

  @override
  String get inviteAskSend => 'Отправить приглашение';

  @override
  String get inviteAskNotNow => 'Не сейчас';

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
      other: '$count сохранённых обновления кредитов',
      many: '$count сохранённых обновлений кредитов',
      few: '$count сохранённых обновления кредитов',
      one: '$count сохранённое обновление кредитов',
    );
    return '$_temp0';
  }

  @override
  String savedResetExpiry(String date) {
    return 'Использовать до $date';
  }

  @override
  String get savedResetUse => 'Использовать обновление кредитов';

  @override
  String get savedResetConfirmTitle => 'Использовать это обновление кредитов?';

  @override
  String get savedResetConfirmDaily =>
      'Снимает сегодняшний лимит, чтобы ваши боты снова могли работать сегодня. Это нельзя отменить.';

  @override
  String get savedResetConfirmComputer =>
      'Возвращает часы компьютера за этот месяц. Это нельзя отменить.';

  @override
  String get savedResetOwnerRequired =>
      'Использовать его может только владелец рабочего пространства.';

  @override
  String get savedResetPaused => 'Пока на паузе. Загляните позже.';

  @override
  String get savedResetPeriodLimit =>
      'В этом периоде вы уже использовали обновление кредитов. Это можно будет применить в следующем периоде.';

  @override
  String get savedResetNothingToRefill =>
      'Пополнять пока нечего. Приберегите его на случай, когда кредитов останется мало.';

  @override
  String get savedResetNoBillingPeriod =>
      'Станет доступно после завершения настройки вашего тарифа.';

  @override
  String get savedResetUnavailable => 'Сейчас недоступно.';

  @override
  String savedResetDone(String amount) {
    return 'Обновление использовано: добавлено $amount';
  }

  @override
  String get savedResetDoneNoCredits => 'Обновление кредитов использовано';

  @override
  String savedResetConfirm(String amount) {
    return 'Пополняет $amount включённых кредитов этого периода. Это нельзя отменить.';
  }

  @override
  String get adminResets => 'Resets';

  @override
  String get resetsEnabled => 'Включить сохранённые обновления кредитов';

  @override
  String get resetsOffNote =>
      'Выкл.: никто не получает сохранённых обновлений кредитов.';

  @override
  String get resetsDecrease => 'Уменьшить';

  @override
  String get resetsIncrease => 'Увеличить';

  @override
  String get resetsSettings => 'Настройки';

  @override
  String get resetsCampaigns => 'Кампании';

  @override
  String get resetsStatLive => 'Активна';

  @override
  String get resetsStatGiven => 'Выдано';

  @override
  String get resetsStatUsed => 'Использовано';

  @override
  String get resetsStatRefilled => 'Пополнено';

  @override
  String get resetsFilterActive => 'Активные';

  @override
  String get resetsFilterEnded => 'Завершённые';

  @override
  String get resetsFilterAll => 'Все';

  @override
  String get resetsStateDraft => 'Черновик';

  @override
  String get resetsStateScheduled => 'Запланирована';

  @override
  String get resetsStateLive => 'Идёт';

  @override
  String get resetsStatePaused => 'На паузе';

  @override
  String get resetsStateEnded => 'Завершена';

  @override
  String get resetsStateCancelled => 'Отменена';

  @override
  String resetsBudgetUsed(String used, String budget) {
    return '$used из бюджета $budget';
  }

  @override
  String resetsGivenN(String count) {
    return 'Выдано: $count';
  }

  @override
  String resetsUsedN(String count) {
    return 'Использовано: $count';
  }

  @override
  String resetsStartsEnds(String start, String end) {
    return 'Начало: $start · Конец: $end';
  }

  @override
  String get resetsToday => 'сегодня';

  @override
  String get resetsTomorrow => 'завтра';

  @override
  String get resetsYesterday => 'вчера';

  @override
  String get resetsAudienceEveryone => 'Все рабочие пространства';

  @override
  String resetsAudienceWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рабочего пространства',
      many: '$count рабочих пространств',
      few: '$count рабочих пространства',
      one: '$count рабочее пространство',
    );
    return '$_temp0';
  }

  @override
  String resetsAudienceJoinedBefore(String date) {
    return 'Зарегистрировались до $date';
  }

  @override
  String resetsAudienceLimited(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Достигли лимита за последние $days дня',
      many: 'Достигли лимита за последние $days дней',
      few: 'Достигли лимита за последние $days дня',
      one: 'Достигли лимита за последний $days день',
    );
    return '$_temp0';
  }

  @override
  String get resetsCancelCampaign => 'Отменить кампанию';

  @override
  String get resetsCancelConfirm => 'Отменить эту кампанию?';

  @override
  String get resetsCancelConfirmBody =>
      'Она перестанет выдавать сохранённые обновления кредитов. Это нельзя отменить.';

  @override
  String get resetsDeleteConfirm => 'Удалить эту кампанию?';

  @override
  String get resetsDeleteConfirmBody => 'Черновик будет удалён навсегда.';

  @override
  String get resetsNoCampaigns =>
      'Кампаний пока нет. Создайте первую, чтобы выдать сохранённые обновления кредитов сразу множеству рабочих пространств.';

  @override
  String get resetsNoMatches => 'Здесь нет кампаний.';

  @override
  String get resetsEditCampaign => 'Изменить кампанию';

  @override
  String get resetsSectionBasics => 'Основное';

  @override
  String get resetsSectionAudience => 'Аудитория';

  @override
  String get resetsSectionTiming => 'Сроки';

  @override
  String get resetsSectionRefill => 'Пополнение';

  @override
  String get resetsSectionWhat => 'Что обновляется';

  @override
  String get resetsSectionNotify => 'Уведомления';

  @override
  String get resetsPreviewLabel => 'Что видят люди';

  @override
  String get resetsMonthly => 'Ежемесячно';

  @override
  String get resetsYearly => 'Ежегодно';

  @override
  String get resetsPlanPlus => 'Plus';

  @override
  String get resetsPlanPro => 'Pro';

  @override
  String get resetsPlanMax => 'Max';

  @override
  String get resetsPlansLabel => 'Тарифы';

  @override
  String get resetsPlansHint =>
      'Не отмечайте ни одного, чтобы включить все тарифы.';

  @override
  String get resetsWorkspacesLabel => 'Рабочие пространства';

  @override
  String get resetsWorkspacesHint =>
      'Оставьте пустым, чтобы включить все рабочие пространства.';

  @override
  String get resetsSearchWorkspaces => 'Поиск рабочих пространств по названию';

  @override
  String get resetsNoWorkspaceMatch => 'Подходящих рабочих пространств нет.';

  @override
  String resetsOnlyWorkspace(String name) {
    return 'Только $name';
  }

  @override
  String get resetsJoinedBefore => 'Дата регистрации до';

  @override
  String get resetsLimitedDaysLabel => 'Достигли лимита за последние N дней';

  @override
  String get resetsStartsLabel => 'Начинается';

  @override
  String get resetsEndsLabel => 'Истекает';

  @override
  String resetsPercentValue(int percent) {
    return 'Пополнить $percent % от включённых кредитов';
  }

  @override
  String get resetsCapLabel => 'Максимум за одно применение';

  @override
  String get resetsBudgetLabel => 'Общий бюджет';

  @override
  String get resetsOptional => 'Необязательно';

  @override
  String resetsEstimate(int count, String credits, String cost) {
    return 'Охват: около $count рабочих пространств · $credits в кредитах · примерная стоимость $cost';
  }

  @override
  String get resetsEstimating => 'Рассчитываем охват…';

  @override
  String get resetsEstimateNeedsFields =>
      'Заполните поля, чтобы увидеть охват.';

  @override
  String get resetsLockedNote =>
      'Эта кампания уже запущена: можно менять только сообщение, срок действия, бюджет и напоминание.';

  @override
  String get resetsRequired => 'Обязательное поле.';

  @override
  String get resetsTooLong => 'Максимум 120 символов.';

  @override
  String get resetsDaysInvalid => 'Введите от 1 до 365 дней.';

  @override
  String get resetsMoneyInvalid => 'Введите 0 или больше.';

  @override
  String get resetsExpiryBeforeStart =>
      'Выберите дату окончания позже даты начала.';

  @override
  String resetsGivenTo(String name) {
    return 'Сохранённое обновление кредитов выдано «$name»';
  }

  @override
  String get resetsCampaignSaved => 'Кампания сохранена';

  @override
  String get resetsDefaultMessage =>
      'Сохранённое обновление кредитов от нас. Используйте его, когда упрётесь в лимит.';

  @override
  String resetsGiveName(String name) {
    return 'Сохранённое обновление кредитов для «$name»';
  }

  @override
  String get resetsOneWorkspace => 'Одно рабочее пространство';

  @override
  String get resetsPickWorkspace =>
      'Выберите рабочее пространство, чтобы увидеть его сохранённые обновления кредитов.';

  @override
  String get resetsAllHistory => 'Вся история';

  @override
  String get resetsAllWorkspaces => 'Все рабочие пространства';

  @override
  String get resetsNoEvents => 'Пока ничего нет.';

  @override
  String get resetsEventGiven => 'Выдано сохранённое обновление кредитов';

  @override
  String get resetsEventUsed => 'Использовано сохранённое обновление кредитов';

  @override
  String get resetsEventRevoked => 'Отозвано';

  @override
  String get resetsEventUndone => 'Пополнение отменено';

  @override
  String get resetsEventExpired => 'Истекло неиспользованным';

  @override
  String get resetsEventCreated => 'Кампания создана';

  @override
  String get resetsEventEdited => 'Кампания изменена';

  @override
  String get resetsEventStarted => 'Кампания запущена';

  @override
  String get resetsEventEnded => 'Кампания завершена';

  @override
  String get resetsEventScheduled => 'Кампания запланирована';

  @override
  String get resetsEventPaused => 'Кампания приостановлена';

  @override
  String get resetsEventResumed => 'Кампания возобновлена';

  @override
  String get resetsEventCancelled => 'Кампания отменена';

  @override
  String get resetsEventDeleted => 'Кампания удалена';

  @override
  String get resetsEventSettings => 'Настройки изменены';

  @override
  String get resetsRevokeConfirm =>
      'Отозвать это сохранённое обновление кредитов?';

  @override
  String get resetsRevokeConfirmBody =>
      'Рабочее пространство лишится его до того, как успеет применить.';

  @override
  String get resetsUndoConfirm => 'Отменить это пополнение?';

  @override
  String get resetsUndoConfirmBody =>
      'Начисленные кредиты снова будут списаны.';

  @override
  String get resetsPerPeriod =>
      'Использований на рабочее пространство за период';

  @override
  String get resetsMaxHeld => 'Максимум сохранённых обновлений кредитов';

  @override
  String get resetsNotifyOwners => 'Уведомлять владельцев сервера';

  @override
  String get resetsNewCampaign => 'Новая кампания';

  @override
  String get resetsName => 'Название';

  @override
  String get resetsMessage => 'Сообщение для людей';

  @override
  String get resetsPlans => 'Коды тарифов через запятую (пусто — все)';

  @override
  String get resetsWorkspaces =>
      'ID рабочих пространств через запятую (пусто — все)';

  @override
  String get resetsBefore => 'Создано до (дата и время, необязательно)';

  @override
  String get resetsLimitedDays =>
      'Достигли лимита за последние N дней (необязательно)';

  @override
  String get resetsStart => 'Начало (дата и время)';

  @override
  String get resetsExpiry => 'Истекает (дата и время)';

  @override
  String get resetsPercent => 'Доля включённых кредитов для пополнения (%)';

  @override
  String get resetsCap =>
      'Максимум долларов за одно применение (необязательно)';

  @override
  String get resetsBudget => 'Общий бюджет кредитов в долларах (необязательно)';

  @override
  String get resetsDaily => 'Сбросить сегодняшний лимит модели';

  @override
  String get resetsComputer => 'Пополнить часы компьютера за этот месяц';

  @override
  String get resetsArrival => 'Уведомлять при выдаче';

  @override
  String get resetsReminder => 'Напоминать до истечения срока';

  @override
  String get resetsPreviewSave => 'Предпросмотр и сохранение';

  @override
  String get resetsSchedule => 'Запланировать';

  @override
  String get resetsPause => 'Пауза';

  @override
  String get resetsResume => 'Возобновить';

  @override
  String resetsPreviewMessage(int count, String credits, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count рабочего пространства. Максимум пополнения: $credits. Примерная стоимость: $cost.',
      many:
          '$count рабочих пространств. Максимум пополнения: $credits. Примерная стоимость: $cost.',
      few:
          '$count рабочих пространства. Максимум пополнения: $credits. Примерная стоимость: $cost.',
      one:
          '$count рабочее пространство. Максимум пополнения: $credits. Примерная стоимость: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get resetsWorkspace =>
      'ID рабочего пространства (пусто — вся история)';

  @override
  String get resetsHistory => 'Загрузить историю';

  @override
  String get resetsGive => 'Выдать сохранённое обновление кредитов';

  @override
  String get resetsCopyCsv => 'Копировать CSV';

  @override
  String get resetsRevoke => 'Отозвать';

  @override
  String get resetsUndo => 'Отменить неиспользованное пополнение';

  @override
  String get adminVendors => 'Vendors';

  @override
  String get vendorNeedsAttention => 'Внешние сервисы требуют внимания';

  @override
  String get vendorNotSetUp => 'Не настроено';

  @override
  String get vendorCheckNow => 'Проверить сейчас';

  @override
  String get vendorLimit => 'Лимит или предоплаченная сумма';

  @override
  String get vendorWarnAt => 'Предупреждать при';

  @override
  String get vendorExpiry => 'Истекает';

  @override
  String vendorMonthlyRenewals(String amount) {
    return 'Продления: $amount в месяц';
  }

  @override
  String vendorRunsOutIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'При таком темпе закончится примерно через $days дня',
      many: 'При таком темпе закончится примерно через $days дней',
      few: 'При таком темпе закончится примерно через $days дня',
      one: 'При таком темпе закончится примерно через $days день',
      zero: 'При таком темпе закончится сегодня',
    );
    return '$_temp0';
  }

  @override
  String vendorHistoryShowAll(int count) {
    return 'Показать все ($count)';
  }

  @override
  String get vendorHistory => 'Недавние показания';

  @override
  String get vendorSave => 'Сохранить';

  @override
  String get vendorEnabled => 'Отслеживание включено';

  @override
  String get vendorUnknown => 'Неизвестно';

  @override
  String get vendorLow => 'Мало';

  @override
  String get vendorOut => 'Закончилось';

  @override
  String get vendorOk => 'В норме';

  @override
  String get vendorNoReading => 'Данных пока нет';

  @override
  String vendorSummaryAttention(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count требуют внимания',
      many: '$count требуют внимания',
      few: '$count требуют внимания',
      one: '$count требует внимания',
    );
    return '$_temp0';
  }

  @override
  String vendorSummaryOk(int count) {
    return 'В норме: $count';
  }

  @override
  String vendorSummaryIdle(int count) {
    return 'Не настроено: $count';
  }

  @override
  String get vendorNoVendors => 'Пока нет сервисов для отслеживания.';

  @override
  String get vendorCheckAll => 'Проверить все';

  @override
  String vendorCheckingProgress(int done, int total) {
    return 'Проверяем $done из $total';
  }

  @override
  String vendorCheckedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Проверено $count сервиса',
      many: 'Проверено $count сервисов',
      few: 'Проверено $count сервиса',
      one: 'Проверен $count сервис',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count проверки не удались',
      many: '$count проверок не удались',
      few: '$count проверки не удались',
      one: '$count проверка не удалась',
    );
    return '$_temp0';
  }

  @override
  String get vendorGroupAttention => 'Требуют внимания';

  @override
  String get vendorGroupHealthy => 'Работают нормально';

  @override
  String get vendorGroupIdle => 'Не настроены или выключены';

  @override
  String vendorShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать ещё $count',
      many: 'Показать ещё $count',
      few: 'Показать ещё $count',
      one: 'Показать ещё $count',
    );
    return '$_temp0';
  }

  @override
  String get vendorShowLess => 'Скрыть';

  @override
  String get vendorOff => 'Выкл.';

  @override
  String vendorPillPercent(String status, int percent) {
    return '$status · $percent %';
  }

  @override
  String vendorUsedOf(String used, String limit, String unit) {
    return '$used / $limit $unit';
  }

  @override
  String vendorLeft(String amount) {
    return 'Осталось $amount';
  }

  @override
  String vendorWarnBelowCaption(String amount) {
    return 'Предупреждать ниже $amount';
  }

  @override
  String vendorResetsWhen(String when) {
    return 'Сброс $when';
  }

  @override
  String vendorRenewsOn(String date) {
    return 'Продление $date';
  }

  @override
  String vendorExpiredOn(String date) {
    return 'Истекло $date';
  }

  @override
  String vendorInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count минуты',
      many: 'через $count минут',
      few: 'через $count минуты',
      one: 'через $count минуту',
    );
    return '$_temp0';
  }

  @override
  String vendorInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count часа',
      many: 'через $count часов',
      few: 'через $count часа',
      one: 'через $count час',
    );
    return '$_temp0';
  }

  @override
  String vendorInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count дня',
      many: 'через $count дней',
      few: 'через $count дня',
      one: 'через $count день',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckedAgo(String when) {
    return 'Проверено $when';
  }

  @override
  String get vendorSourceApi => 'От сервиса';

  @override
  String get vendorSourceOwnCount => 'Подсчитано Casama';

  @override
  String get vendorSourceManual => 'Введено вручную';

  @override
  String vendorReadingError(String error) {
    return 'Последняя проверка не удалась: $error';
  }

  @override
  String get vendorNotSetUpHint =>
      'Добавьте его ключ на сервере, чтобы начать проверку.';

  @override
  String get vendorOffHint => 'Отслеживание выключено.';

  @override
  String get vendorPickOne => 'Выберите сервис, чтобы увидеть подробности.';

  @override
  String get vendorSectionStatus => 'Статус';

  @override
  String get vendorSectionActions => 'Действия';

  @override
  String get vendorSectionAlerts => 'Оповещения';

  @override
  String get vendorSectionPlan => 'Тариф';

  @override
  String vendorWarnAtValue(int percent) {
    return 'Предупреждать при $percent %';
  }

  @override
  String get vendorWarnAtHelp => 'Здесь шкала становится янтарной.';

  @override
  String get vendorPeriod => 'Период';

  @override
  String get vendorPeriodNone => 'Не задано';

  @override
  String get vendorPeriodDay => 'Ежедневно';

  @override
  String get vendorPeriodMonth => 'Ежемесячно';

  @override
  String get vendorPeriodBilling => 'Каждый расчётный период';

  @override
  String get vendorPeriodPrepaid => 'Предоплата';

  @override
  String get vendorDateNotSet => 'Не задано';

  @override
  String get vendorClearDate => 'Очистить дату';

  @override
  String get vendorLimitInvalid => 'Введите число больше 0.';

  @override
  String get vendorAmountInvalid => 'Введите 0 или больше.';

  @override
  String get vendorMonthsInvalid => 'Введите от 1 до 120 месяцев.';

  @override
  String get vendorWarnAtInvalid => 'Укажите значение от 1 % до 100 %.';

  @override
  String get vendorSaved => 'Настройки сохранены';

  @override
  String get vendorCheckDone => 'Проверено';

  @override
  String get vendorHistoryEmpty => 'Данных пока нет.';

  @override
  String get vendorCheckFailed => 'Не удалось проверить';

  @override
  String get vendorResets => 'Сбрасывается';

  @override
  String get vendorSource => 'Источник';

  @override
  String get vendorBilling => 'Оплата и пополнение';

  @override
  String get vendorBalanceWarning => 'Предупреждать, если остаток ниже';

  @override
  String get vendorPeriodStart => 'Начало периода';

  @override
  String get vendorInvalidSettings =>
      'Введите положительный лимит, порог предупреждения от 0 до 1 и корректные даты.';

  @override
  String get card24hRange => 'Диапазон за 24 ч';

  @override
  String get card52wRange => 'Диапазон за 52 недели';

  @override
  String get cardAgain => 'Повторить';

  @override
  String get cardAgoSuffix => 'назад';

  @override
  String get cardAirQuality => 'Качество воздуха';

  @override
  String get cardAqiAdviceBad =>
      'Всем стоит сократить длительные или тяжёлые нагрузки на улице и держать окна закрытыми.';

  @override
  String get cardAqiAdviceGood => 'Отличный день для прогулки.';

  @override
  String get cardAqiAdviceModerate =>
      'Для большинства воздух нормальный; очень чувствительным людям стоит не перегружаться.';

  @override
  String get cardAqiAdviceSensitive =>
      'Детям, пожилым людям и всем с астмой стоит ограничить длительную активность на улице.';

  @override
  String get cardAqiGood => 'Хорошее';

  @override
  String get cardAqiHazardous => 'Опасное';

  @override
  String get cardAqiModerate => 'Умеренное';

  @override
  String get cardAqiSensitive => 'Вредно для уязвимых групп';

  @override
  String get cardAqiUnhealthy => 'Вредное';

  @override
  String get cardAqiVeryUnhealthy => 'Очень вредное';

  @override
  String get cardBaggage => 'Багаж';

  @override
  String get cardCalcAmount => 'Сумма';

  @override
  String get cardCalcBill => 'Счёт';

  @override
  String get cardCalcDiscount => 'Скидка';

  @override
  String get cardCalcDiscountTitle => 'Скидка';

  @override
  String get cardCalcGross => 'С налогом';

  @override
  String get cardCalcGrowth => 'Прирост';

  @override
  String get cardCalcInterest => 'Проценты';

  @override
  String get cardCalcLoan => 'Кредит';

  @override
  String get cardCalcMonthly => 'В месяц';

  @override
  String get cardCalcMonthlyPayment => 'Ежемесячный платёж';

  @override
  String get cardCalcNet => 'До налога';

  @override
  String get cardCalcPeople => 'Человек';

  @override
  String get cardCalcPerPerson => 'С каждого человека';

  @override
  String get cardCalcPrice => 'Цена';

  @override
  String get cardCalcPrincipal => 'Основная сумма';

  @override
  String get cardCalcRate => 'Годовая ставка';

  @override
  String get cardCalcSavings => 'Экономия';

  @override
  String get cardCalcStart => 'Начальная сумма';

  @override
  String get cardCalcTax => 'Налог';

  @override
  String get cardCalcTaxIncluded => 'Налог включён';

  @override
  String get cardCalcTaxRate => 'Ставка налога';

  @override
  String get cardCalcTip => 'Чаевые';

  @override
  String get cardCalcTipAmount => 'Чаевые';

  @override
  String get cardCalcTipSplit => 'Чаевые и разделение счёта';

  @override
  String get cardCalcTotal => 'Итого';

  @override
  String get cardCalcTotalInterest => 'Всего процентов';

  @override
  String get cardCalcTotalPaid => 'Всего выплачено';

  @override
  String get cardCalcUnits => 'Конвертер единиц';

  @override
  String get cardCalcValue => 'Значение';

  @override
  String get cardCalcVat => 'Налог';

  @override
  String get cardCalcYears => 'Лет';

  @override
  String get cardCalcYouPay => 'Вы платите';

  @override
  String get cardCalcYouPutIn => 'Вы вложили';

  @override
  String get cardCalcYouSave => 'Вы экономите';

  @override
  String get cardCall => 'Позвонить';

  @override
  String get cardCaloriesWord => 'Калории';

  @override
  String get cardComparison => 'Сравнение';

  @override
  String get cardCondClear => 'Ясно';

  @override
  String get cardCondCloudy => 'Облачно';

  @override
  String get cardCondDrizzle => 'Морось';

  @override
  String get cardCondFog => 'Туман';

  @override
  String get cardCondHail => 'Град';

  @override
  String get cardCondHeavyRain => 'Сильный дождь';

  @override
  String get cardCondHeavySnow => 'Сильный снег';

  @override
  String get cardCondLightRain => 'Небольшой дождь';

  @override
  String get cardCondLightSnow => 'Небольшой снег';

  @override
  String get cardCondMostlyClear => 'Преимущественно ясно';

  @override
  String get cardCondPartlyCloudy => 'Переменная облачность';

  @override
  String get cardCondRain => 'Дождь';

  @override
  String get cardCondShowers => 'Ливни';

  @override
  String get cardCondSleet => 'Мокрый снег';

  @override
  String get cardCondSnow => 'Снег';

  @override
  String get cardCondThunder => 'Грозы';

  @override
  String get cardCons => 'Минусы';

  @override
  String get cardCopied => 'Скопировано';

  @override
  String get cardCopy => 'Копировать как текст';

  @override
  String get cardCouldntUpdate => 'Не удалось обновить';

  @override
  String get cardCurrency => 'Валюта';

  @override
  String get cardDayLength => 'Продолжительность дня';

  @override
  String get cardDayRange => 'Диапазон за день';

  @override
  String get cardDays => 'дней';

  @override
  String get cardDelay => 'Задержка';

  @override
  String get cardDictionary => 'Словарь';

  @override
  String get cardEmail => 'Эл. почта';

  @override
  String get cardFlightCancelled => 'Отменён';

  @override
  String get cardFlightDiverted => 'Перенаправлен';

  @override
  String get cardFlightInAir => 'В воздухе';

  @override
  String get cardFlightIncident => 'Происшествие';

  @override
  String get cardFlightLanded => 'Приземлился';

  @override
  String get cardFlightScheduled => 'По расписанию';

  @override
  String cardStaysFromNight(String price) {
    return 'от $price за ночь';
  }

  @override
  String get cardStaysANight => 'за ночь';

  @override
  String cardStaysNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ночи',
      many: '$n ночей',
      few: '$n ночи',
      one: '$n ночь',
    );
    return '$_temp0';
  }

  @override
  String cardStaysGuests(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n гостя',
      many: '$n гостей',
      few: '$n гостя',
      one: '$n гость',
    );
    return '$_temp0';
  }

  @override
  String cardStaysRooms(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n номера',
      many: '$n номеров',
      few: '$n номера',
      one: '$n номер',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysSortBest => 'Лучшие';

  @override
  String get cardStaysSortCheapest => 'Дешевле';

  @override
  String get cardStaysSortTopRated => 'С высоким рейтингом';

  @override
  String get cardStaysSortClosest => 'Ближе';

  @override
  String get cardStaysFilterFreeCancel => 'Бесплатная отмена';

  @override
  String get cardStaysFilterBreakfast => 'Завтрак';

  @override
  String get cardStaysFilterPayAtHotel => 'Оплата в отеле';

  @override
  String get cardStaysFilterStars => 'От 4 звёзд';

  @override
  String get cardStaysFilterRated => 'Оценка 8+';

  @override
  String get cardStaysList => 'Список';

  @override
  String get cardStaysMap => 'Карта';

  @override
  String get cardStaysEdit => 'Изменить';

  @override
  String cardStaysRating(String value, String max) {
    return '$value из $max';
  }

  @override
  String cardStaysKm(String km) {
    return '$km км от центра';
  }

  @override
  String cardStaysStars(int n) {
    return '$n ★';
  }

  @override
  String cardStaysTotalNights(String price, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$price за $n ночи',
      many: '$price за $n ночей',
      few: '$price за $n ночи',
      one: '$price за $n ночь',
    );
    return '$_temp0';
  }

  @override
  String cardStaysMoreSites(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+ ещё $n сайта',
      many: '+ ещё $n сайтов',
      few: '+ ещё $n сайта',
      one: '+ ещё $n сайт',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysViewDeal => 'Открыть предложение';

  @override
  String get cardStaysView => 'Открыть';

  @override
  String cardStaysShowAll(int n) {
    return 'Показать все $n';
  }

  @override
  String get cardStaysShowFewer => 'Свернуть';

  @override
  String get cardStaysNone => 'Ничего не подходит под эти фильтры.';

  @override
  String get cardStaysNoMap => 'Ни у одного из этих мест нет точки на карте.';

  @override
  String get cardStaysNoDeals => 'Нет цен на эти даты.';

  @override
  String get cardStaysCheck => 'Цена проверяется на сайте бронирования.';

  @override
  String cardStaysCompare(int n) {
    return 'Сравнить ($n)';
  }

  @override
  String get cardStaysCompareHint => 'Отметьте до 4 для сравнения';

  @override
  String get cardStaysComparePick => 'Выбрать для сравнения';

  @override
  String get cardStaysCompareTitle => 'Сравнить';

  @override
  String get cardStaysRowNight => 'Цена за ночь';

  @override
  String get cardStaysRowTotal => 'Итого';

  @override
  String get cardStaysRowRating => 'Рейтинг';

  @override
  String get cardStaysRowStars => 'Звёзды';

  @override
  String get cardStaysRowDistance => 'Расстояние';

  @override
  String get cardStaysYes => 'Да';

  @override
  String get cardStaysNo => 'Нет';

  @override
  String get cardStaysTermFreeCancel => 'Бесплатная отмена';

  @override
  String get cardStaysTermBreakfast => 'Завтрак включён';

  @override
  String get cardStaysTermNoBreakfast => 'Без завтрака';

  @override
  String get cardStaysTermPayAtHotel => 'Оплата в отеле';

  @override
  String get cardStaysTermNonRefundable => 'Без возврата';

  @override
  String get cardStaysDetailsTitle => 'Вариант проживания';

  @override
  String get cardStaysCheapest => 'Самый дешёвый';

  @override
  String get cardStaysAmenities => 'Удобства';

  @override
  String cardStaysCheckIn(String time) {
    return 'Заезд $time';
  }

  @override
  String cardStaysCheckOut(String time) {
    return 'Выезд $time';
  }

  @override
  String get cardStaysNearby => 'Рядом';

  @override
  String get cardStaysHotelSite => 'Сайт отеля';

  @override
  String get cardStaysBook => 'Забронировать для меня';

  @override
  String cardStaysBookLabel(String name, String site) {
    return 'Забронировать $name на $site';
  }

  @override
  String cardStaysPhoto(int n, int total) {
    return 'Фото $n из $total';
  }

  @override
  String cardStaysTrendTitle(String place) {
    return '$place · цена по месяцам';
  }

  @override
  String cardStaysTrendClass(int n) {
    return '$n★';
  }

  @override
  String cardStaysTrendCheapest(String month, String price) {
    return 'Дешевле всего: $month, около $price за ночь';
  }

  @override
  String get cardStaysTrendNote => 'Это прогноз, а не текущие цены.';

  @override
  String get cardStaysTrendPick => 'Выбрать даты';

  @override
  String get cardStaysSearchTitle => 'Найти жильё';

  @override
  String get cardStaysSearchWhere => 'Куда';

  @override
  String get cardStaysSearchWhereHint => 'Город, район или отель';

  @override
  String get cardStaysSearchDates => 'Выбрать даты';

  @override
  String get cardStaysSearchAdults => 'Взрослые';

  @override
  String get cardStaysSearchRooms => 'Номера';

  @override
  String get cardStaysSearchBudget => 'Бюджет за ночь (необязательно)';

  @override
  String get cardStaysSearchNotNow => 'Не сейчас';

  @override
  String get cardStaysSearchGo => 'Найти жильё';

  @override
  String get cardStaysSearchSent => 'Ищем';

  @override
  String cardStaysSearchLabel(String where, String dates) {
    return 'Жильё: $where, $dates';
  }

  @override
  String cardStaysFewer(String label) {
    return 'Меньше: $label';
  }

  @override
  String cardStaysMore(String label) {
    return 'Больше: $label';
  }

  @override
  String get cardStaysAmenityPool => 'Бассейн';

  @override
  String get cardStaysAmenityParking => 'Парковка';

  @override
  String get cardStaysAmenityPets => 'Можно с животными';

  @override
  String get cardStaysAmenityGym => 'Тренажёрный зал';

  @override
  String get cardStaysAmenitySpa => 'Спа';

  @override
  String get cardStaysAmenityKitchen => 'Кухня';

  @override
  String get cardStaysAmenityWifi => 'Wi‑Fi';

  @override
  String get cardStaysAmenityAirCon => 'Кондиционер';

  @override
  String get cardProductsTitle => 'Товары';

  @override
  String cardProductsFrom(String price) {
    return 'от $price';
  }

  @override
  String cardProductsUnder(String price) {
    return 'до $price';
  }

  @override
  String get cardProductsSortBest => 'Лучшие';

  @override
  String get cardProductsSortCheapest => 'Дешевле';

  @override
  String get cardProductsSortTopRated => 'С высоким рейтингом';

  @override
  String get cardProductsOnSale => 'Со скидкой';

  @override
  String get cardProductsRated => 'Оценка 4+';

  @override
  String cardProductsOff(int pct) {
    return '−$pct %';
  }

  @override
  String get cardProductsOtherStores => 'и другие магазины';

  @override
  String cardProductsShowAll(int n) {
    return 'Показать все $n';
  }

  @override
  String get cardProductsShowFewer => 'Свернуть';

  @override
  String get cardProductsShowMore => 'Показать ещё';

  @override
  String get cardProductsNone => 'Ничего не подходит под эти фильтры.';

  @override
  String get cardProductsCheck => 'Цена проверяется в магазине.';

  @override
  String get cardProductsBuy => 'Купить';

  @override
  String get cardProductsCompareStores => 'Сравнить магазины';

  @override
  String cardProductsCompareLabel(String title) {
    return 'Сравнить магазины для $title';
  }

  @override
  String get cardProductsBuyForMe => 'Купить для меня';

  @override
  String cardProductsBuyLabel(String title, String store) {
    return 'Купить $title в $store';
  }

  @override
  String get cardProductsRowPrice => 'Цена';

  @override
  String get cardProductsRowStore => 'Магазин';

  @override
  String get cardProductsRowRating => 'Рейтинг';

  @override
  String get cardProductsRowDelivery => 'Доставка';

  @override
  String cardProductsDelivery(String text) {
    return 'Доставка: $text';
  }

  @override
  String cardProductsBy(String brand) {
    return 'от $brand';
  }

  @override
  String get cardProductsOffers => 'Магазины';

  @override
  String get cardProductsLowest => 'Лучшая итоговая цена';

  @override
  String cardProductsTotal(String price) {
    return 'Итого $price';
  }

  @override
  String get cardProductsOutOfStock => 'Нет в наличии';

  @override
  String get cardProductsFeatures => 'О товаре';

  @override
  String get cardProductsReviews => 'Отзывы покупателей';

  @override
  String get cardCheckoutTitle => 'Проверьте, прежде чем я оплачу';

  @override
  String get cardCheckoutTotal => 'Итого';

  @override
  String cardCheckoutQty(int n) {
    return '× $n';
  }

  @override
  String get cardCheckoutOpen => 'Открыть страницу';

  @override
  String get cardCheckoutCancel => 'Отмена';

  @override
  String get cardCheckoutChange => 'Изменить';

  @override
  String get cardCheckoutConfirm => 'Подтвердить и оплатить';

  @override
  String get cardCheckoutCancelLabel => 'Отменить это';

  @override
  String get cardCheckoutChangeLabel => 'Изменить детали';

  @override
  String cardCheckoutConfirmLabel(String total, String seller) {
    return 'Подтверждаю оплату $total в $seller';
  }

  @override
  String cardCheckoutConfirmNoSellerLabel(String total) {
    return 'Подтверждаю оплату $total';
  }

  @override
  String get cardCheckoutConfirmed => 'Подтверждено';

  @override
  String get cardCheckoutChanging => 'Меняется';

  @override
  String get cardCheckoutCancelled => 'Отменено';

  @override
  String get cardBookingTitle => 'Ваше бронирование';

  @override
  String cardBookingWith(String site) {
    return 'Забронировано через $site';
  }

  @override
  String get cardBookingCheckIn => 'Заезд';

  @override
  String get cardBookingCheckOut => 'Выезд';

  @override
  String get cardBookingConfirmation => 'Номер подтверждения';

  @override
  String get cardBookingCopy => 'Скопировать номер подтверждения';

  @override
  String get cardBookingPaid => 'Оплачено';

  @override
  String get cardBookingPayAtHotel => 'Оплата в отеле';

  @override
  String cardBookingCancelBy(String date) {
    return 'Бесплатная отмена до $date';
  }

  @override
  String get cardBookingDirections => 'Маршрут';

  @override
  String get cardBookingManage => 'Управление бронированием';

  @override
  String get cardBookingCalendar => 'Добавить в календарь';

  @override
  String cardBookingCalendarLabel(String name) {
    return 'Добавить «$name» в мой календарь';
  }

  @override
  String cardOrderNumber(String id) {
    return 'Заказ $id';
  }

  @override
  String cardOrderPlaced(String date) {
    return 'Оформлен $date';
  }

  @override
  String get cardOrderStepOrdered => 'Оформлен';

  @override
  String get cardOrderStepShipped => 'Отправлен';

  @override
  String get cardOrderStepOut => 'Передан курьеру';

  @override
  String get cardOrderStepDelivered => 'Доставлен';

  @override
  String get cardOrderCancelled => 'Отменён';

  @override
  String get cardOrderReturned => 'Возвращён';

  @override
  String cardOrderArrives(String date) {
    return 'Прибудет $date';
  }

  @override
  String get cardOrderTracking => 'Трек-номер';

  @override
  String get cardOrderCopy => 'Скопировать трек-номер';

  @override
  String get cardOrderTrack => 'Отследить';

  @override
  String cardOrderTrackLabel(String number) {
    return 'Отследить $number';
  }

  @override
  String get cardOrderPage => 'Страница заказа';

  @override
  String get cardFaresBest => 'Лучшие';

  @override
  String get cardFaresCheapest => 'Дешевле';

  @override
  String get cardFaresFastest => 'Быстрее';

  @override
  String get cardFaresDirectOnly => 'Только прямые';

  @override
  String get cardFaresDirect => 'Прямой';

  @override
  String cardFaresStops(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n пересадки',
      many: '$n пересадок',
      few: '$n пересадки',
      one: '$n пересадка',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresBook => 'Забронировать';

  @override
  String cardFaresFromPrice(String price) {
    return 'от $price';
  }

  @override
  String cardFaresTravellers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n пассажира',
      many: '$n пассажиров',
      few: '$n пассажира',
      one: '$n пассажир',
    );
    return '$_temp0';
  }

  @override
  String cardFaresNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ночи',
      many: '$n ночей',
      few: '$n ночи',
      one: '$n ночь',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresEconomy => 'Эконом';

  @override
  String get cardFaresPremium => 'Премиум-эконом';

  @override
  String get cardFaresBusiness => 'Бизнес';

  @override
  String get cardFaresFirst => 'Первый класс';

  @override
  String cardFaresTypical(String low, String high) {
    return 'Обычно $low–$high для этого маршрута';
  }

  @override
  String get cardFaresLevelLow => 'Сейчас низкие';

  @override
  String get cardFaresLevelTypical => 'Сейчас обычные';

  @override
  String get cardFaresLevelHigh => 'Сейчас высокие';

  @override
  String cardFaresShowAll(int n) {
    return 'Показать все $n';
  }

  @override
  String get cardFaresShowFewer => 'Свернуть';

  @override
  String get cardFaresNoDirect => 'Прямых рейсов по этому запросу нет.';

  @override
  String get cardFaresOutboundOnly =>
      'Цены указаны за весь перелёт; обратный рейс выберите в Google Авиабилетах.';

  @override
  String get cardFaresSeeAll => 'Смотреть все в Google Авиабилетах';

  @override
  String get cardFaresCheck =>
      'Цены указаны за всех пассажиров и перепроверяются на сайте бронирования.';

  @override
  String cardFaresBags(int cabin, int checked) {
    return 'Ручная кладь: $cabin, багаж: $checked';
  }

  @override
  String get cardFaresAffiliate =>
      'Casama может получать комиссию при бронировании по этим ссылкам. На цену для вас это не влияет.';

  @override
  String cardFaresCompare(String site) {
    return 'Сравнить на $site';
  }

  @override
  String get cardFaresWatch => 'Отслеживать цену';

  @override
  String cardFaresWatching(String date) {
    return 'Отслеживается · до $date';
  }

  @override
  String cardFaresWatchingBelow(String price, String date) {
    return 'Отслеживается до $price или ниже · до $date';
  }

  @override
  String get cardFaresWatchStop => 'Остановить';

  @override
  String get cardFaresWatchTitle => 'Отслеживать эту цену';

  @override
  String get cardFaresWatchBody =>
      'Casama проверяет эту цену несколько раз в день и присылает уведомление, если она снизится. Отслеживание остановится само, когда пройдёт дата, или через 60 дней.';

  @override
  String get cardFaresWatchTarget =>
      'Сообщить, когда станет ниже (необязательно)';

  @override
  String get cardFaresWatchAnyDrop =>
      'Оставьте пустым для любого заметного снижения';

  @override
  String get cardFaresWatchStart => 'Отслеживать';

  @override
  String get cardFaresWatchStarted =>
      'Отслеживаем эту цену. Вы получите уведомление, когда она снизится.';

  @override
  String get cardFaresWatchStopped => 'Отслеживание этой цены остановлено.';

  @override
  String get cardFaresWatchFull =>
      'Вы уже отслеживаете 10 цен. Сначала остановите одно отслеживание в разделе Настройки → Карточки.';

  @override
  String get cardFaresWatchFailed =>
      'Не удалось изменить отслеживание цены. Попробуйте ещё раз.';

  @override
  String get cardFaresFlagSeparate => 'Раздельные билеты';

  @override
  String get cardFaresFlagOvernight => 'Ночная пересадка';

  @override
  String get cardFaresFlagAirport => 'Смена аэропорта';

  @override
  String get cardFaresFlagShort => 'Короткая пересадка';

  @override
  String get cardFaresFlagLong => 'Долгая пересадка';

  @override
  String get cardFaresNoteSeparate =>
      'Разные авиакомпании на одном направлении, поэтому это могут быть отдельные билеты. При опоздании на пересадку следующий рейс может не компенсироваться. Уточните на сайте бронирования.';

  @override
  String get cardFaresNoteOvernight => 'Пересадка выпадает на ночь.';

  @override
  String get cardFaresNoteAirport =>
      'Следующий рейс вылетает из другого аэропорта.';

  @override
  String get cardFaresNoteShort => 'Пересадка длится меньше часа.';

  @override
  String get cardFaresNoteLong => 'Пересадка длится больше 8 часов.';

  @override
  String get cardFaresOutbound => 'Туда';

  @override
  String get cardFaresReturn => 'Обратно';

  @override
  String cardFaresEmissions(int kg) {
    return 'Около $kg кг CO₂ на пассажира';
  }

  @override
  String cardFaresLayover(String time, String place) {
    return 'Пересадка $time в $place';
  }

  @override
  String cardFaresLeaveFrom(String place) {
    return 'следующий вылет из $place';
  }

  @override
  String get cardFaresViewFailed => 'Не удалось загрузить эти тарифы.';

  @override
  String get cardFaresTryAgain => 'Повторить';

  @override
  String get cardFaresMorning => 'Утро';

  @override
  String get cardFaresAfternoon => 'День';

  @override
  String get cardFaresEvening => 'Вечер';

  @override
  String get cardFaresNight => 'Ночь';

  @override
  String get cardFaresTime => 'Время';

  @override
  String get cardFaresAirlines => 'Авиакомпании';

  @override
  String get cardFaresBagIncluded => 'Багаж включён';

  @override
  String get cardFaresNoMatch => 'Нет рейсов под эти фильтры.';

  @override
  String get cardFaresOpenInChat => 'Открыть в чате';

  @override
  String cardFaresOpenLabel(String route, String date) {
    return 'Показать рейсы $route на $date';
  }

  @override
  String get cardFaresEdit => 'Изменить поиск';

  @override
  String get cardFaresDetails => 'Подробнее';

  @override
  String get cardFaresSinceStart => 'с начала отслеживания';

  @override
  String get cardFareCalOneWay => 'В одну сторону';

  @override
  String cardFareCalReturn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Обратно через $n ночи',
      many: 'Обратно через $n ночей',
      few: 'Обратно через $n ночи',
      one: 'Обратно через $n ночь',
    );
    return '$_temp0';
  }

  @override
  String get cardFareCalLow => 'Низкие';

  @override
  String get cardFareCalUsual => 'Обычные';

  @override
  String get cardFareCalHigh => 'Высокие';

  @override
  String cardFareCalCheapest(String day, String price) {
    return 'Дешевле всего: $day · $price';
  }

  @override
  String get cardFareCalSeeFares => 'Посмотреть цены';

  @override
  String cardFareCalDay(String day, String price) {
    return '$day: $price';
  }

  @override
  String cardFareCalNoPrice(String day) {
    return '$day: нет цены';
  }

  @override
  String cardFareExploreAnywhere(String from) {
    return 'Из $from · куда угодно';
  }

  @override
  String cardFareExploreAbroad(String from) {
    return 'Из $from · за границу';
  }

  @override
  String cardFareExploreDomestic(String from) {
    return 'От $from · внутри страны';
  }

  @override
  String cardFareExploreCountry(String from, String country) {
    return '$from → $country';
  }

  @override
  String cardFareExploreUnder(String price) {
    return 'до $price';
  }

  @override
  String get cardFlightSearchTitle => 'Найти авиабилеты';

  @override
  String get cardFlightSearchReturn => 'Туда и обратно';

  @override
  String get cardFlightSearchOneWay => 'В одну сторону';

  @override
  String get cardFlightSearchFrom => 'Откуда';

  @override
  String get cardFlightSearchTo => 'Куда';

  @override
  String get cardFlightSearchPlaceHint => 'Город или аэропорт';

  @override
  String get cardFlightSearchAnywhere => 'Куда угодно';

  @override
  String get cardFlightSearchSwap => 'Поменять местами';

  @override
  String get cardFlightSearchPickDates => 'Выбрать даты';

  @override
  String get cardFlightSearchPickDate => 'Выбрать дату';

  @override
  String get cardFlightSearchWholeMonth => 'Весь месяц';

  @override
  String get cardFlightSearchNights => 'Ночей в поездке';

  @override
  String get cardFlightSearchAdults => 'Взрослые';

  @override
  String get cardFlightSearchChildren => 'Дети (от 2 до 11 лет)';

  @override
  String get cardFlightSearchInfants => 'Младенцы (до 2 лет)';

  @override
  String get cardFlightSearchNotNow => 'Не сейчас';

  @override
  String get cardFlightSearchSent => 'Ищем…';

  @override
  String cardFlightSearchLabel(String route, String dates) {
    return 'Рейсы $route, $dates';
  }

  @override
  String get cardFareTrendNow => 'Сейчас дешевле всего';

  @override
  String cardFareTrendHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'За последние $n дня',
      many: 'За последние $n дней',
      few: 'За последние $n дня',
      one: 'За последний $n день',
    );
    return '$_temp0';
  }

  @override
  String cardFareTrendSeen(String low, String high) {
    return 'от $low до $high';
  }

  @override
  String get cardFareTrendNote =>
      'Это история цен, а не прогноз. Они могут измениться в любой момент.';

  @override
  String get cardFareWatchesTitle => 'Отслеживание цен';

  @override
  String get cardFareWatchesNone =>
      'Вы пока не отслеживаете ни одного направления. Нажмите «Отслеживать цену» на карточке рейсов, чтобы начать.';

  @override
  String get cardFareWatchesNoPrice => 'Цены пока нет';

  @override
  String cardFareWatchesTarget(String price) {
    return 'Цель: $price';
  }

  @override
  String get cardFareWatchesAnyDrop => 'Любое заметное снижение';

  @override
  String cardFareWatchesLow(String price) {
    return 'минимум $price';
  }

  @override
  String cardFareWatchesEnds(String date) {
    return 'до $date';
  }

  @override
  String get cardsFareWatches => 'Отслеживание цен';

  @override
  String get cardsFareWatchesNone =>
      'Нет отслеживаний цен. Нажмите «Отслеживать цену» на карточке авиабилетов, чтобы получать уведомление при снижении цены.';

  @override
  String cardsFareWatchLine(String price, String date) {
    return 'Сейчас $price · до $date';
  }

  @override
  String get cardFromBot => 'Написано ботом; здесь могут быть ошибки';

  @override
  String get cardFullRecipe => 'Полный рецепт';

  @override
  String get cardGate => 'Выход';

  @override
  String get cardGo => 'Запустить';

  @override
  String get cardHeads => 'Орёл';

  @override
  String get cardHolidays => 'Государственные праздники';

  @override
  String get cardHoursShort => 'ч';

  @override
  String get cardHumidity => 'Влажность';

  @override
  String get cardItsTime => 'Время вышло!';

  @override
  String get cardJustNow => 'только что';

  @override
  String get cardLast24h => 'За последние 24 ч';

  @override
  String get cardLast30Days => 'За последние 30 дней';

  @override
  String get cardListen => 'Слушать';

  @override
  String get cardLiveNow => 'Прямо сейчас';

  @override
  String get cardLongWeekend => 'Длинные выходные';

  @override
  String get cardLostShort => 'П';

  @override
  String get cardMarket24h => 'Круглосуточно';

  @override
  String get cardMarketCap => 'Капитализация';

  @override
  String get cardMarketClosed => 'Закрыт';

  @override
  String get cardMarketOpen => 'Открыт';

  @override
  String get cardMarketPost => 'После закрытия';

  @override
  String get cardMarketPre => 'До открытия';

  @override
  String get cardMessage => 'Сообщение';

  @override
  String get cardMinutesShort => 'мин';

  @override
  String get cardMoonFirstQuarter => 'Первая четверть';

  @override
  String get cardMoonFull => 'Полнолуние';

  @override
  String get cardMoonLastQuarter => 'Последняя четверть';

  @override
  String get cardMoonNew => 'Новолуние';

  @override
  String get cardMoonWaningCrescent => 'Убывающий серп';

  @override
  String get cardMoonWaningGibbous => 'Убывающая луна';

  @override
  String get cardMoonWaxingCrescent => 'Растущий серп';

  @override
  String get cardMoonWaxingGibbous => 'Растущая луна';

  @override
  String get cardMore => 'Ещё';

  @override
  String get cardNext24h => 'Следующие 24 ч';

  @override
  String get cardNoAlerts => 'Предупреждений нет';

  @override
  String get cardNoAlertsLong =>
      'Сейчас здесь нет действующих предупреждений о погоде.';

  @override
  String get cardNoChart => 'Нет графика за этот период';

  @override
  String get cardNoGames => 'Матчей нет';

  @override
  String get cardNoHolidays =>
      'В этом году больше нет государственных праздников.';

  @override
  String get cardNoQuakes =>
      'За последнее время землетрясений такой силы не было.';

  @override
  String get cardNoStorms => 'Активных нет';

  @override
  String get cardNoStormsLong => 'Сейчас активных тропических штормов нет.';

  @override
  String get cardNotAdvice => 'Не является финансовой рекомендацией';

  @override
  String get cardNow => 'Сейчас';

  @override
  String get cardNutritionFacts => 'Пищевая ценность';

  @override
  String get cardOpen => 'Открыть';

  @override
  String get cardOpenSource => 'Открыть исходный код';

  @override
  String get cardParcel => 'Посылка';

  @override
  String get cardParcelDelivered => 'Доставлена';

  @override
  String get cardParcelInTransit => 'В пути';

  @override
  String get cardParcelOrdered => 'Создана накладная';

  @override
  String get cardParcelOut => 'Передана курьеру';

  @override
  String get cardParcelProblem => 'Проблема';

  @override
  String get cardParcelNoLive =>
      'Отслеживание в реальном времени для этого номера недоступно. Актуальный статус — на странице перевозчика.';

  @override
  String cardParcelTrackOn(String site) {
    return 'Отследить на $site';
  }

  @override
  String get cardPin => 'Закрепить в виджетах';

  @override
  String get cardPinFailed => 'Не удалось закрепить эту карточку';

  @override
  String get cardPinned => 'Закреплено в ваших виджетах';

  @override
  String get cardPinnedWaiting =>
      'Закреплено. Разрешите этому боту показывать данные в виджетах, чтобы увидеть карточку там';

  @override
  String get cardPlayedShort => 'И';

  @override
  String get cardPointsShort => 'О';

  @override
  String get cardPrevClose => 'Пред. закрытие';

  @override
  String get cardPros => 'Плюсы';

  @override
  String get cardProsCons => 'Плюсы и минусы';

  @override
  String get cardQuiz => 'Викторина';

  @override
  String get cardRain => 'Дождь';

  @override
  String get cardRainChance => 'Вероятность дождя';

  @override
  String get cardRandom => 'Случайный выбор';

  @override
  String get cardReadMore => 'Читать далее';

  @override
  String get cardReferenceRates =>
      'Справочные курсы центрального банка, публикуются ежедневно';

  @override
  String get cardRefresh => 'Обновить';

  @override
  String get cardReport => 'Сообщить об ошибке в данных';

  @override
  String get cardReported => 'Спасибо, мы проверим';

  @override
  String get cardSameTime => 'одновременно';

  @override
  String get cardScores => 'Счёт';

  @override
  String get cardSecondsShort => 'с';

  @override
  String get cardServings => 'Порции';

  @override
  String get cardShareImage => 'Поделиться картинкой';

  @override
  String cardShowMore(int count) {
    return 'Показать ещё $count';
  }

  @override
  String get cardShowLess => 'Свернуть';

  @override
  String cardSourcesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n источника',
      many: '$n источников',
      few: '$n источника',
      one: '1 источник',
    );
    return '$_temp0';
  }

  @override
  String get cardSourcesTitle => 'Источники';

  @override
  String get cardViewFullTable => 'Открыть всю таблицу';

  @override
  String get cardCopyTable => 'Копировать таблицу';

  @override
  String get cardStandings => 'Турнирная таблица';

  @override
  String get cardStorms => 'Тропические штормы';

  @override
  String get cardSunMoon => 'Солнце и луна';

  @override
  String get cardSunrise => 'Восход';

  @override
  String get cardSunset => 'Закат';

  @override
  String get cardSwap => 'Поменять';

  @override
  String get cardSynonyms => 'Похожие:';

  @override
  String get cardTails => 'Решка';

  @override
  String get cardTeam => 'Команда';

  @override
  String get cardTerminal => 'Терминал';

  @override
  String get cardTimeIn => 'Время в каждом месте';

  @override
  String get cardTimeline => 'Хронология';

  @override
  String get cardToday => 'Сегодня';

  @override
  String get cardTomorrow => 'Завтра';

  @override
  String get cardTranslation => 'Перевод';

  @override
  String get cardTsunami => 'Цунами';

  @override
  String get cardUnpin => 'Убрать из виджетов';

  @override
  String get cardUnpinned => 'Убрано из ваших виджетов';

  @override
  String get cardUv => 'УФ';

  @override
  String get cardUvExtreme => 'экстремальный';

  @override
  String get cardUvHigh => 'высокий';

  @override
  String get cardUvLow => 'низкий';

  @override
  String get cardUvModerate => 'умеренный';

  @override
  String get cardUvVeryHigh => 'очень высокий';

  @override
  String get cardVolume => 'Объём';

  @override
  String get cardWatchlist => 'Избранное';

  @override
  String get cardWeather => 'Погода';

  @override
  String get cardWeatherAlerts => 'Оповещения о погоде';

  @override
  String get cardWebsite => 'Сайт';

  @override
  String get cardWind => 'Ветер';

  @override
  String get cardWonShort => 'В';

  @override
  String get cardWorldClock => 'Мировое время';

  @override
  String get cardYesterday => 'Вчера';

  @override
  String get cardQuakesWorld => 'Самые сильные землетрясения сегодня';

  @override
  String cardMinutesAgo(int n) {
    return '$n мин назад';
  }

  @override
  String cardHoursAgo(int n) {
    return '$n ч назад';
  }

  @override
  String cardStale(String ago) {
    return 'Не удалось обновить · данные $ago';
  }

  @override
  String cardUpdated(String ago) {
    return 'Обновлено $ago';
  }

  @override
  String cardDelayed(int minutes) {
    return 'Задержка $minutes мин';
  }

  @override
  String cardHighLow(String high, String low) {
    return 'Макс. $high  Мин. $low';
  }

  @override
  String cardFeelsLike(String temp) {
    return 'Ощущается $temp';
  }

  @override
  String cardNextDays(int n) {
    return '$n дн.';
  }

  @override
  String cardUntil(String when) {
    return 'До $when';
  }

  @override
  String cardAlertCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Действуют $n предупреждения',
      many: 'Действуют $n предупреждений',
      few: 'Действуют $n предупреждения',
      one: 'Действует $n предупреждение',
    );
    return '$_temp0';
  }

  @override
  String cardAqiMainPollutant(String pollutant) {
    return 'В основном $pollutant';
  }

  @override
  String cardPollenKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'alder': 'Пыльца ольхи',
      'birch': 'Пыльца берёзы',
      'grass': 'Пыльца злаков',
      'mugwort': 'Пыльца полыни',
      'olive': 'Пыльца оливы',
      'ragweed': 'Пыльца амброзии',
      'other': 'Пыльца',
    });
    return '$_temp0';
  }

  @override
  String cardDuration(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String cardGoldenHour(String time) {
    return 'Золотой час с $time';
  }

  @override
  String cardMoonLit(int pct) {
    return 'Освещена на $pct %';
  }

  @override
  String cardMoonrise(String time) {
    return 'Восход в $time';
  }

  @override
  String cardMoonset(String time) {
    return 'Заход в $time';
  }

  @override
  String cardRangeChange(String range) {
    return 'Изменение за $range';
  }

  @override
  String cardUpDown(int up, int down) {
    return '$up выросли · $down упали';
  }

  @override
  String cardRatesOf(String date) {
    return 'Курсы на $date';
  }

  @override
  String cardAtTime(String when) {
    return 'На $when';
  }

  @override
  String cardInDays(int n) {
    return 'через $n дн.';
  }

  @override
  String cardPercentThere(int pct) {
    return '$pct % пройдено';
  }

  @override
  String cardQuakesNear(String place) {
    return 'Землетрясения рядом с $place';
  }

  @override
  String cardQuakeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n землетрясения',
      many: '$n землетрясений',
      few: '$n землетрясения',
      one: '$n землетрясение',
      zero: 'Нет',
    );
    return '$_temp0';
  }

  @override
  String cardDepth(String depth) {
    return 'глубина $depth';
  }

  @override
  String cardAway(String distance) {
    return 'в $distance';
  }

  @override
  String cardStormCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n активных',
      many: '$n активных',
      few: '$n активных',
      one: '$n активный',
    );
    return '$_temp0';
  }

  @override
  String cardAlertLevel(String level) {
    return 'Уровень тревоги: $level';
  }

  @override
  String cardGameCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n матча',
      many: '$n матчей',
      few: '$n матча',
      one: '$n матч',
    );
    return '$_temp0';
  }

  @override
  String cardLiveCount(int n) {
    return 'В эфире: $n';
  }

  @override
  String cardMinutes(int n) {
    return '$n мин';
  }

  @override
  String cardExpected(String date) {
    return 'Ожидается $date';
  }

  @override
  String cardCalories(int n) {
    return '$n ккал';
  }

  @override
  String cardStepsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n шага',
      many: '$n шагов',
      few: '$n шага',
      one: '$n шаг',
    );
    return '$_temp0';
  }

  @override
  String cardWins(int n) {
    return 'Победы: $n';
  }

  @override
  String cardServingSize(String size) {
    return 'Порция: $size';
  }

  @override
  String cardChecksPassed(int passed, int total) {
    return 'Пройдено проверок: $passed из $total';
  }

  @override
  String cardTotal(int n) {
    return 'Сумма: $n';
  }

  @override
  String cardCalcAfterYears(int n) {
    return 'Через $n л.';
  }

  @override
  String get cardsSettingsTitle => 'Карточки';

  @override
  String get cardsSettingsRow =>
      'Домашний город, единицы измерения и источники данных';

  @override
  String get cardsSettingsIntro =>
      'Боты показывают погоду, цены, курсы, время и другие сведения на наглядных карточках со свежими данными. Домашний город используется, когда вы спрашиваете, не называя место.';

  @override
  String get cardsSettingsSaveFailed =>
      'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get cardsHomeCity => 'Домашний город';

  @override
  String get cardsHomeClear => 'Очистить';

  @override
  String get cardsHomeNone =>
      'Не выбран. Пока вы не выберете город, боты используют главный город вашего часового пояса.';

  @override
  String get cardsHomeSearch => 'Найдите свой город';

  @override
  String get cardsHomePrivacy =>
      'Хранится только город, без вашего адреса; сервисам погоды передаются лишь округлённые координаты.';

  @override
  String get cardsUnits => 'Единицы измерения';

  @override
  String get cardsTemperature => 'Температура';

  @override
  String get cardsWind => 'Ветер';

  @override
  String get cardsRain => 'Осадки';

  @override
  String get cardsDistance => 'Расстояние';

  @override
  String get cardsPrices => 'Цены';

  @override
  String get cardsRedUp => 'Красный — рост';

  @override
  String get cardsRedUpHint =>
      'Показывать рост красным, а падение — зелёным, как принято на рынках Китая, Японии и Кореи.';

  @override
  String get cardsSources => 'Источники данных';

  @override
  String get cardsSourcesIntro =>
      'На карточках указано, откуда и когда получены данные. Их предоставляют следующие сервисы:';

  @override
  String get cardFewerServings => 'Меньше порций';

  @override
  String get cardMoreServings => 'Больше порций';

  @override
  String get cropTitle => 'Перемещение и масштаб';

  @override
  String get cropDone => 'Готово';

  @override
  String get cropPosition => 'Положение картинки';

  @override
  String get cropMoveUp => 'Сдвинуть вверх';

  @override
  String get cropMoveDown => 'Сдвинуть вниз';

  @override
  String get cropMoveLeft => 'Сдвинуть влево';

  @override
  String get cropMoveRight => 'Сдвинуть вправо';

  @override
  String get cropRotate => 'Повернуть';

  @override
  String get cropMirror => 'Отразить';

  @override
  String get cropReset => 'Сбросить';

  @override
  String get cropZoom => 'Масштаб';

  @override
  String get cropZoomIn => 'Увеличить';

  @override
  String get cropZoomOut => 'Уменьшить';

  @override
  String get cropSoft =>
      'Сильное приближение: картинка может выглядеть размытой';

  @override
  String get cropAnimatedStill =>
      'Анимированные картинки остаются неподвижными';

  @override
  String get cropBackground => 'Фон';

  @override
  String get cropBackgroundNone => 'Нет';

  @override
  String cropBackgroundBot(String name) {
    return 'Цвет $name';
  }

  @override
  String get cropBackgroundWhite => 'Белый';

  @override
  String get cropBackgroundBlack => 'Чёрный';

  @override
  String get cropUnreadable =>
      'Эту картинку не удалось открыть здесь. Попробуйте JPEG или PNG.';

  @override
  String cropTooBig(String size) {
    return 'Размер файла — $size, это больше лимита в 40 МБ.';
  }

  @override
  String get botPicture => 'Картинка';

  @override
  String botPictureTitle(String name) {
    return 'Картинка $name';
  }

  @override
  String botPictureChange(String name) {
    return 'Изменить картинку $name';
  }

  @override
  String get botPicturePaste => 'Вставить картинку';

  @override
  String get botPictureDraw => 'Создать с ИИ';

  @override
  String get botPictureDrawHelp => 'Casama нарисует два варианта на выбор';

  @override
  String get botPictureRecrop => 'Обрезать заново';

  @override
  String get botPictureMascot => 'Выбрать маскота';

  @override
  String get botPictureRemove => 'Удалить картинку';

  @override
  String get botPictureRecent => 'Недавние';

  @override
  String get botPictureUpdated => 'Картинка обновлена';

  @override
  String get botPictureRemoved => 'Картинка удалена';

  @override
  String get botPictureFailed => 'Не удалось сохранить картинку';

  @override
  String botPictureDrop(String name) {
    return 'Перетащите, чтобы сделать картинкой $name';
  }

  @override
  String botPictureUseAs(String name) {
    return 'Сделать картинкой $name';
  }

  @override
  String get botPictureUseAsBot => 'Сделать картинкой бота';

  @override
  String get botPictureWhichBot => 'Какому боту поставить эту картинку?';

  @override
  String botDrawTitle(String name) {
    return 'Картинка для $name';
  }

  @override
  String get botDrawIntro =>
      'Выберите стиль, при желании добавьте пару слов — и Casama нарисует две картинки на выбор.';

  @override
  String get botDrawDescribe => 'Опишите её (необязательно)';

  @override
  String get botDrawHint => 'Дружелюбная сова в очках для чтения';

  @override
  String get botDrawMake => 'Создать 2';

  @override
  String get botDrawMore => 'Создать ещё 2';

  @override
  String get botDrawPick => 'Нажмите на одну, чтобы выбрать';

  @override
  String get botDrawCost =>
      'Каждая картинка расходует кредиты на изображения, как и любые другие изображения, создаваемые Casama.';

  @override
  String get botDrawWorking => 'Рисую…';

  @override
  String get botDrawStyleCloud => 'Casama Cloud';

  @override
  String get botDrawStyleSoft3d => 'Мягкий 3D';

  @override
  String get botDrawStyleWatercolor => 'Акварель';

  @override
  String get botDrawStyleFlat => 'Плоская иконка';

  @override
  String get botDrawStylePixel => 'Пиксель-арт';

  @override
  String get botDrawStyleLine => 'Штриховой рисунок';

  @override
  String get botDrawStylePhoto => 'Фото';

  @override
  String get sharePictureStays =>
      'Его картинка останется в этом рабочем пространстве: копия получит прежнего маскота или инициалы.';

  @override
  String savedResetRefills(String amount) {
    return 'Пополняет кредиты на $amount';
  }

  @override
  String get savedResetClearsDaily => 'Снимает сегодняшний лимит';

  @override
  String get savedResetGivesHours => 'Возвращает часы компьютера';

  @override
  String savedResetDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count дня',
      many: 'Осталось $count дней',
      few: 'Осталось $count дня',
      one: 'Остался $count день',
      zero: 'Истекает сегодня',
    );
    return '$_temp0';
  }

  @override
  String get modelsTitle => 'Модели';

  @override
  String get modelsRowHelp => 'Модели Casama или свои ключи';

  @override
  String get modelsIntro =>
      'Выберите, будет ли Casama запускать ваших ботов, или подключите собственные ключи моделей. Ключи хранятся в зашифрованном виде и больше не показываются.';

  @override
  String get whoRunsYourBots => 'Кто запускает ваших ботов';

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
      'Входит в ваш тариф; использует кредиты рабочего пространства';

  @override
  String get whoRunsCasamaOffHelp => 'Приостановлено на вашем текущем тарифе';

  @override
  String get whoRunsOwn => 'Ваш провайдер';

  @override
  String get whoRunsOwnHelp =>
      'Оплачивается напрямую вашему провайдеру; не тратит кредиты Casama';

  @override
  String get whoRunsCasamaShort => 'Модели Casama, входят в ваш тариф';

  @override
  String get whoRunsCasamaCost => 'Использует кредиты';

  @override
  String get whoRunsOwnShort => 'Свои ключи, оплата через вашего провайдера';

  @override
  String get whoRunsOwnCost => 'Без кредитов Casama';

  @override
  String get whoRunsOwnNeedsKey =>
      'Чтобы использовать своего провайдера, сначала добавьте от него ключ чата в разделе «Добавить ключ» ниже.';

  @override
  String get whoRunsOwnNeedsModel =>
      'Выберите модель для этого ключа ниже, чтобы переключиться.';

  @override
  String get whoRunsAdminOnly =>
      'Только администраторы рабочего пространства могут менять, кто запускает ваших ботов.';

  @override
  String get botModelSource => 'Источник модели';

  @override
  String get botModelSourceWorkspace =>
      'По умолчанию для рабочего пространства';

  @override
  String get botModelSourceCasama => 'Casama';

  @override
  String get botModelSourceOwn => 'Один из ваших ключей';

  @override
  String get useCasamaFallback =>
      'Если мой провайдер не ответит, использовать модели Casama';

  @override
  String get useCasamaFallbackHelp =>
      'Когда ваш ключ упирается в лимит запросов или квоту, автоматически переключаться на модели Casama за счёт кредитов рабочего пространства.';

  @override
  String get keyCoversOpenRouter =>
      'Чат, изображения, видео, чтение вслух, голосовые сообщения и диктовка';

  @override
  String get keyCoversGoogle => 'Чат и голосовые звонки';

  @override
  String get keyCoversOpenAi => 'Чат и поиск по памяти';

  @override
  String get keyCoversChat => 'Чат';

  @override
  String get ownProviderPrivacyNote =>
      'При использовании вашего провайдера к данным, которые отправляют боты, применяются условия этого провайдера. Настройка Casama об отказе от обучения действует только с ключом Casama.';

  @override
  String get creditsOwnProviderNote =>
      'Модели вашего провайдера не расходуют кредиты.';

  @override
  String get routineWaitingForModel => 'Ожидает модель';

  @override
  String get ownProviderRequiredTitle =>
      'Подключите модель, чтобы продолжить общение';

  @override
  String get ownProviderRequiredBody =>
      'Модели Casama сейчас недоступны на этом тарифе. Добавьте собственный ключ модели или улучшите тариф.';

  @override
  String get modelNoToolsWarning =>
      'Эта модель не поддерживает инструменты, поэтому бот сможет отвечать только текстом.';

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
  String get appBrowserTitle => 'Браузер на этом телефоне';

  @override
  String get appBrowserTitleMac => 'Браузер на этом Mac';

  @override
  String get appBrowserTitleLinux => 'Браузер на этом компьютере';

  @override
  String get appBrowserTitleWindows => 'Браузер на этом ПК';

  @override
  String get appBrowserHelp =>
      'Небольшой браузер внутри Casama, которым разрешённые боты могут пользоваться под вашим наблюдением, пока на этом телефоне открыт их чат. Ваши данные входа остаются на телефоне.';

  @override
  String get appBrowserHelpMac =>
      'Небольшой браузер внутри Casama, которым разрешённые боты могут пользоваться под вашим наблюдением, пока на этом Mac открыт Casama. Ваши данные входа остаются на этом Mac.';

  @override
  String get appBrowserHelpLinux =>
      'Небольшой браузер внутри Casama, которым разрешённые боты могут пользоваться под вашим наблюдением, пока на этом компьютере открыт Casama. Ваши данные входа остаются на этом компьютере.';

  @override
  String get appBrowserHelpWindows =>
      'Небольшой браузер внутри Casama, которым разрешённые боты могут пользоваться под вашим наблюдением, пока на этом ПК открыт Casama. Ваши данные входа остаются на этом ПК.';

  @override
  String get appBrowserSwitchHelp =>
      'Разрешённые вами боты могут открывать здесь страницы, пока их чат открыт на этом телефоне.';

  @override
  String get appBrowserSwitchHelpMac =>
      'Разрешённые вами боты могут открывать здесь страницы, пока Casama открыт на этом Mac.';

  @override
  String get appBrowserSwitchHelpLinux =>
      'Разрешённые вами боты могут открывать здесь страницы, пока Casama открыт на этом компьютере.';

  @override
  String get appBrowserSwitchHelpWindows =>
      'Разрешённые вами боты могут открывать здесь страницы, пока Casama открыт на этом ПК.';

  @override
  String get appBrowserOn => 'Вкл.';

  @override
  String get appBrowserOff => 'Выкл.';

  @override
  String appBrowserSwitchedOff(String reason) {
    return 'Выключено: $reason';
  }

  @override
  String get appBrowserReasonOff => 'пока недоступно.';

  @override
  String get appBrowserReasonNotTester => 'пока только для тестировщиков.';

  @override
  String get appBrowserReasonSystemOff => 'на этом устройстве пока недоступно.';

  @override
  String get appBrowserReasonWorkspaceOff =>
      'администратор отключил его для этого рабочего пространства.';

  @override
  String get appBrowserReasonUnavailable =>
      'на этом сервере нет подключений устройств.';

  @override
  String get appBrowserReasonUnsupported =>
      'браузер на этом устройстве не поддерживает эту функцию.';

  @override
  String get appBrowserReasonNeedsMacos14 => 'нужна macOS 14 или новее.';

  @override
  String appBrowserReasonNeedsWebkitgtk(String command) {
    return 'Установите WebKitGTK, чтобы использовать браузер здесь: $command';
  }

  @override
  String get appBrowserReasonNeedsWebview2 =>
      'Установите или обновите Microsoft Edge WebView2, чтобы использовать браузер здесь.';

  @override
  String get appBrowserGetWebview2 => 'Скачать WebView2';

  @override
  String get appBrowserReasonNoToken =>
      'Связь настроена в прежней установке. Включите снова, чтобы привязать это устройство.';

  @override
  String get appBrowserAllBots => 'Все ваши боты';

  @override
  String get appBrowserAllBotsHelp =>
      'Этим браузером сможет пользоваться каждый бот, с которым вы общаетесь. Отключите, чтобы выбрать отдельных ботов.';

  @override
  String get appBrowserModeHeader => 'Когда боту нужен браузер';

  @override
  String get appBrowserModeAlways => 'Всегда это устройство';

  @override
  String get appBrowserModeAlwaysHelp =>
      'Боты открывают здесь каждую страницу, пока у вас открыт их чат. Их компьютер используется, только если вы сами попросите.';

  @override
  String get appBrowserOpenTooltip => 'Открыть браузер';

  @override
  String get appBrowserBotsBrowseHere => 'Боты работают в этом браузере';

  @override
  String get appBrowserBotsBrowseHereHelp =>
      'Каждая страница из ваших чатов открывается в этом браузере на ваших глазах';

  @override
  String get appBrowserModeAsk => 'Спрашивать, когда это полезно';

  @override
  String get appBrowserModeAskHelp =>
      'Предлагать выбор, когда сайту нужен ваш вход или он блокирует компьютер бота.';

  @override
  String get appBrowserModeComputer => 'Всегда компьютер бота';

  @override
  String get appBrowserModeComputerHelp =>
      'Никогда не предлагать браузер этого устройства, если вы сами не попросите об этом в чате.';

  @override
  String get appBrowserModeDevice => 'Предпочитать это устройство';

  @override
  String get appBrowserModeDeviceHelp =>
      'Использовать браузер этого устройства для входа на сайты и заблокированных страниц без вопросов.';

  @override
  String get appBrowserNeverAsk => 'Компьютер бота (не спрашивать)';

  @override
  String get appBrowserDeviceMac => 'Mac';

  @override
  String get appBrowserDeviceLinux => 'Компьютер на Linux';

  @override
  String get appBrowserDeviceWindows => 'ПК на Windows';

  @override
  String get adminAppBrowserMacos => 'Mac (macOS 14+)';

  @override
  String get adminAppBrowserLinux => 'Linux (WebKitGTK 4.1+)';

  @override
  String get adminAppBrowserWindows => 'Windows (WebView2 120+)';

  @override
  String get browserWaiting =>
      'Жду вас. Не закрывайте этот чат, чтобы продолжить в браузере.';

  @override
  String browserWaitingSite(String site) {
    return 'Жду вас. Не закрывайте этот чат, чтобы продолжить на $site в браузере.';
  }

  @override
  String get browserWaitEnded => 'Ожидание вашего браузера остановлено.';

  @override
  String get browserHandBackWaiting =>
      'Ваш черёд в браузере. Выполните действие на странице, затем нажмите «Вернуть управление».';

  @override
  String browserHandBackWaitingSite(String site) {
    return 'Ваш черёд на $site. Выполните действие на странице, затем нажмите «Вернуть управление».';
  }

  @override
  String get browserHandBackEnded =>
      'Ожидание возврата управления браузером остановлено.';

  @override
  String get browserChoiceCardLabel => 'Выбор браузера';

  @override
  String browserChoiceTitle(String bot, String site) {
    return 'Где $bot открыть $site?';
  }

  @override
  String get browserChoiceSubtitleSignIn => 'На этом сайте нужен ваш вход.';

  @override
  String browserChoiceSubtitleBlocked(String bot) {
    return 'Этот сайт не пустил компьютер $bot.';
  }

  @override
  String get browserChoiceOnPhone => 'На этом телефоне';

  @override
  String get browserChoiceOnMac => 'На этом Mac';

  @override
  String get browserChoiceOnLinux => 'На этом компьютере';

  @override
  String get browserChoiceOnWindows => 'На этом ПК';

  @override
  String get browserChoiceOnDeviceHelp =>
      'Вы наблюдаете за действиями и можете войти сами. Прочитанное передаётся ИИ.';

  @override
  String get browserChoiceInChrome => 'В вашем Chrome';

  @override
  String get browserChoiceInChromeHelp =>
      'Входы на ваши сайты там уже выполнены.';

  @override
  String browserChoiceOnComputer(String bot) {
    return 'На компьютере $bot';
  }

  @override
  String get browserChoiceOnComputerHelp =>
      'Продолжает работать, если вы уйдёте.';

  @override
  String browserChoiceRemember(String site) {
    return 'Запомнить для $site';
  }

  @override
  String browserChoicePickedPhone(String site) {
    return 'Открыто $site на этом телефоне';
  }

  @override
  String browserChoicePickedMac(String site) {
    return 'Открыто $site на этом Mac';
  }

  @override
  String browserChoicePickedLinux(String site) {
    return 'Открыто $site на этом компьютере';
  }

  @override
  String browserChoicePickedWindows(String site) {
    return 'Открыто $site на этом ПК';
  }

  @override
  String browserChoicePickedChrome(String site) {
    return 'Открыто $site в вашем Chrome';
  }

  @override
  String browserChoicePickedComputer(String site, String bot) {
    return 'Открыто $site на компьютере $bot';
  }

  @override
  String browserChoiceExpired(String bot) {
    return 'Ответ не получен вовремя; осталось на компьютере $bot';
  }

  @override
  String get appBrowserConsentTitle =>
      'Разрешить ботам пользоваться браузером в Casama?';

  @override
  String get appBrowserConsentPages =>
      'Страницы, которые бот читает здесь, отправляются в Casama и ИИ-модели бота — так же, как и страницы на его собственном компьютере.';

  @override
  String get appBrowserConsentSignIns =>
      'Ваши данные входа остаются на этом устройстве. Боты никогда не видят пароли, номера карт и коды — вы вводите их сами.';

  @override
  String get appBrowserConsentWatch =>
      'Браузер работает только пока у вас здесь открыт чат с ботом. Вы можете наблюдать, взять управление или остановить его в любой момент.';

  @override
  String get appBrowserConsentYours =>
      'То, что вы просматриваете сами, никуда не отправляется.';

  @override
  String get appBrowserBots => 'Боты, которым можно';

  @override
  String get appBrowserBotsHelp =>
      'Пользоваться браузером на этом устройстве могут только боты, включённые здесь.';

  @override
  String get appBrowserNoBots => 'Ботов пока нет.';

  @override
  String get appBrowserSites => 'Сайты';

  @override
  String get appBrowserSitesHelp =>
      'Сайты, для которых вы выбрали «Всегда» или «Никогда». Удалите сайт, чтобы в следующий раз бот спросил снова.';

  @override
  String get appBrowserNoSites =>
      'Сайтов пока нет. Бот спросит при первом открытии сайта.';

  @override
  String appBrowserRemoveSite(String site) {
    return 'Удалить $site';
  }

  @override
  String get appBrowserKinds => 'Сайты, которые остаются выключенными';

  @override
  String get appBrowserKindsHelp =>
      'Эти категории сайтов остаются отключёнными, пока вы сами их не включите. Даже когда категория включена, бот спрашивает каждый раз.';

  @override
  String get appBrowserKindBanking => 'Банки и платежи';

  @override
  String get appBrowserKindHealth => 'Здоровье';

  @override
  String get appBrowserKindPasswords => 'Менеджеры паролей';

  @override
  String get appBrowserKindGovernment => 'Государственные сервисы и документы';

  @override
  String get appBrowserSignIn => 'Войти на сайт';

  @override
  String get appBrowserSignInHelp =>
      'Откройте сайт, войдите сами и разрешите своим ботам им пользоваться. Ваши действия на сайте никуда не отправляются.';

  @override
  String get appBrowserClearData => 'Очистить данные браузера';

  @override
  String get appBrowserClearDataHelp =>
      'Выходит из всех сайтов в этом браузере и удаляет сохранённые ими данные.';

  @override
  String get appBrowserClearDataConfirm =>
      'Очистить входы и данные сайтов в этом браузере?';

  @override
  String get appBrowserClearDataDone => 'Данные браузера очищены';

  @override
  String get appBrowserUnpair => 'Отвязать это устройство';

  @override
  String get appBrowserUnpairConfirm =>
      'Отвязать браузер этого устройства? Боты не смогут им пользоваться, пока вы не включите его снова.';

  @override
  String appBrowserWorking(String bot) {
    return '$bot работает';
  }

  @override
  String get appBrowserTakeOver => 'Взять управление';

  @override
  String get appBrowserHandBack => 'Вернуть управление';

  @override
  String get appBrowserYourTurn => 'Ваш черёд';

  @override
  String appBrowserPaused(String bot) {
    return '$bot на паузе, пока вы пользуетесь страницей';
  }

  @override
  String get appBrowserAway => 'На паузе: чат не открыт';

  @override
  String appBrowserDone(String bot) {
    return '$bot закончил';
  }

  @override
  String appBrowserDoneFailed(String bot) {
    return '$bot остановился, не завершив';
  }

  @override
  String get appBrowserDoneHint =>
      'Ответ уже в вашем чате. Эта страница остаётся открытой, если захотите её посмотреть.';

  @override
  String get appBrowserBackToChat => 'Назад в чат';

  @override
  String get appBrowserStayHere => 'Остаться здесь';

  @override
  String get appBrowserAddress => 'Адрес сайта';

  @override
  String get appBrowserBack => 'Назад';

  @override
  String get appBrowserForward => 'Вперёд';

  @override
  String get appBrowserReload => 'Обновить';

  @override
  String get appBrowserAllowSite => 'Разрешить моим ботам этот сайт';

  @override
  String appBrowserSiteAdded(String site) {
    return 'Сайт $site добавлен. Ваши боты могут использовать его здесь.';
  }

  @override
  String get appBrowserAddressRefused => 'Этот адрес здесь открыть нельзя.';

  @override
  String get appBrowserSecure => 'Защищённое соединение';

  @override
  String get appBrowserNotSecure => 'Незащищённое соединение';

  @override
  String get appBrowserCardLabel => 'Встроенный браузер';

  @override
  String appBrowserSiteAskTitle(String bot, String site) {
    return '$bot хочет открыть $site';
  }

  @override
  String get appBrowserSiteAskHelp =>
      'В Casama на этом устройстве, с вашими входами. «Всегда» разрешает открывать этот сайт и дальше.';

  @override
  String get appBrowserSiteAskHelpMac =>
      'На этом Mac, с вашими входами. «Всегда» разрешает открывать этот сайт и дальше.';

  @override
  String get appBrowserSiteAskHelpLinux =>
      'На этом компьютере, с вашими входами. «Всегда» разрешает открывать этот сайт и дальше.';

  @override
  String get appBrowserSiteAskHelpWindows =>
      'На этом ПК, с вашими входами. «Всегда» разрешает открывать этот сайт и дальше.';

  @override
  String appBrowserSiteKindAsks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'banking':
          'Для сайтов банков и платежей разрешение запрашивается каждый раз.',
      'health': 'Для сайтов о здоровье разрешение запрашивается каждый раз.',
      'passwords':
          'Для сайтов менеджеров паролей разрешение запрашивается каждый раз.',
      'government': 'Для сайтов госуслуг и документов разрешение запрашивается каждый раз.',
      'other': 'Для этих сайтов разрешение запрашивается каждый раз.',
    });
    return '$_temp0';
  }

  @override
  String get appBrowserOnce => 'Один раз';

  @override
  String get appBrowserAlways => 'Всегда';

  @override
  String get appBrowserNever => 'Никогда';

  @override
  String appBrowserStepAskTitle(String bot) {
    return 'Разрешить $bot это действие?';
  }

  @override
  String get appBrowserStepAskHelp =>
      'В Casama на этом устройстве, с вашими входами.';

  @override
  String get appBrowserStepAskHelpMac => 'На этом Mac, с вашими входами.';

  @override
  String get appBrowserStepAskHelpLinux =>
      'На этом компьютере, с вашими входами.';

  @override
  String get appBrowserStepAskHelpWindows => 'На этом ПК, с вашими входами.';

  @override
  String appBrowserStepClick(String name) {
    return 'Нажать «$name»';
  }

  @override
  String appBrowserStepType(String name) {
    return 'Ввести текст в «$name»';
  }

  @override
  String appBrowserStepPress(String name) {
    return 'Нажать клавишу в «$name»';
  }

  @override
  String appBrowserStepUpload(String name) {
    return 'Загрузить файл в «$name»';
  }

  @override
  String appBrowserStepOn(String step, String name) {
    return '$step: «$name»';
  }

  @override
  String get appBrowserDontAllow => 'Не разрешать';

  @override
  String get appBrowserDeviceIos => 'iPhone';

  @override
  String get appBrowserDeviceAndroid => 'Телефон Android';

  @override
  String get toolOnThisPhone => 'на этом устройстве';

  @override
  String get appBrowserWorkspaceSwitch =>
      'Боты во встроенных браузерах участников';

  @override
  String get appBrowserWorkspaceSwitchHelp =>
      'Участники могут разрешать ботам пользоваться браузером внутри Casama на своём телефоне или компьютере под своим наблюдением.';

  @override
  String appBrowserAwaySummary(String bot, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps шага',
      many: '$steps шагов',
      few: '$steps шага',
      one: '$steps шаг',
    );
    return '$bot продолжал работу в ваше отсутствие · $_temp0';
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
    return '$bot ждёт вас';
  }

  @override
  String get appBrowserNeedsYouBody => 'Откройте Casama, чтобы продолжить.';

  @override
  String appBrowserStillUsingTitle(String bot) {
    return '$bot всё ещё использует ваш браузер';
  }

  @override
  String get appBrowserStillUsingBody => 'Вернитесь, чтобы он мог закончить.';

  @override
  String appBrowserFinishedTitle(String bot) {
    return '$bot закончил';
  }

  @override
  String appBrowserFinishedOnSiteTitle(String bot, String site) {
    return '$bot закончил на $site';
  }

  @override
  String get appBrowserFinishedBody => 'Нажмите, чтобы посмотреть.';

  @override
  String get appBrowserKeepGoing =>
      'Продолжать в фоне при выходе из приложения';

  @override
  String get appBrowserKeepGoingHelp =>
      'Завершать задачи в браузере в фоне с тихим уведомлением (до 10 мин, ставится на паузу при низком заряде).';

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
  String get vendorRenewalUsd => 'Стоимость продления (USD)';

  @override
  String get vendorRenewalMonths => 'Месяцев в продлении';

  @override
  String get vendorSeeSpend => 'Смотреть расходы';

  @override
  String get costSpent => 'Потрачено';

  @override
  String get costCharged => 'Списано';

  @override
  String get costMargin => 'Маржа';

  @override
  String get costMarginNone => 'Ничего не списано';

  @override
  String get costNotRecorded => 'Не учтено';

  @override
  String get costNotRecordedHint =>
      'Показывает, что это значит и каких сервисов касается';

  @override
  String get costNotRecordedHelp =>
      'Некоторые сервисы сообщают собственную итоговую сумму. Когда она больше того, что зафиксировал этот сервер, здесь видна разница. Это реальные расходы, которые пока не привязаны ни к функции, ни к ключу, ни к рабочему пространству.';

  @override
  String get costNotRecordedWhy => 'Что сервисы сообщают сверх этого';

  @override
  String get costNotRecordedNone => 'Совпадает с данными сервисов';

  @override
  String get costNotRecordedAllMatch =>
      'Все сервисы, передающие итог, совпадают с тем, что зафиксировал этот сервер.';

  @override
  String get costNotRecordedNoList =>
      'Список сервисов сейчас недоступен. Попробуйте ещё раз через минуту.';

  @override
  String get costNoVendorFigures => 'Ни один сервис не передал итог';

  @override
  String get costNoVendorFiguresHelp =>
      'За этот период ни один сервис не передал собственную сумму, поэтому сравнивать не с чем.';

  @override
  String costNoFigureFrom(String names) {
    return 'Нет итога от: $names';
  }

  @override
  String costServicesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сервиса',
      many: '$count сервисов',
      few: '$count сервиса',
      one: '$count сервис',
    );
    return '$_temp0';
  }

  @override
  String costTheySayWeRecorded(String theirs, String ours) {
    return 'По их данным: $theirs · у нас: $ours';
  }

  @override
  String costReported(String theirs, String ours, String gap) {
    return 'По их данным: $theirs · у нас: $ours · не учтено $gap';
  }

  @override
  String costReportedMatch(String theirs, String ours) {
    return 'По их данным: $theirs · у нас: $ours · всё учтено';
  }

  @override
  String get costNoVendorFigure =>
      'Этот сервис не передал собственный итог за этот период.';

  @override
  String get costNoVendorFigureKind =>
      'Этот сервис не передаёт собственный итог.';

  @override
  String costUpdated(String when) {
    return 'Обновлено $when';
  }

  @override
  String costVsBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'к предыдущим $days дням',
      many: 'к предыдущим $days дням',
      few: 'к предыдущим $days дням',
      one: 'к предыдущему $days дню',
    );
    return '$_temp0';
  }

  @override
  String get costChangeUnknown => 'нет более раннего периода для сравнения';

  @override
  String get costChangeNew => 'Новое';

  @override
  String get costChangeNewSpoken => 'появилось в этом периоде';

  @override
  String get costChangeFlat => 'без изменений';

  @override
  String costChangeUp(String amount) {
    return 'больше на $amount';
  }

  @override
  String costChangeDown(String amount) {
    return 'меньше на $amount';
  }

  @override
  String costPoints(String count) {
    return '$count п.п.';
  }

  @override
  String get costOther => 'Другое';

  @override
  String get costNotLabelled => 'Без метки';

  @override
  String get costNotLabelledHelp =>
      'Эти расходы были записаны без метки для этой группировки, поэтому их нельзя разбить детальнее. Они по-прежнему входят в общий итог.';

  @override
  String get costGroupService => 'Сервис';

  @override
  String get costGroupKey => 'Ключ';

  @override
  String get costGroupApp => 'Приложения и MCP';

  @override
  String get costGroupFeature => 'Функция';

  @override
  String get costGroupModel => 'Модель';

  @override
  String get costGroupWorkspace => 'Рабочее пространство';

  @override
  String get costGroupBy => 'Группировать';

  @override
  String get costFilters => 'Фильтры';

  @override
  String get costNoFilters =>
      'Нет. Откройте строку и нажмите «Показать в таблице», чтобы сузить выборку.';

  @override
  String costFilterChip(String group, String value) {
    return '$group: $value';
  }

  @override
  String costRemoveFilter(String name) {
    return 'Убрать фильтр $name';
  }

  @override
  String get costIncludeFixed => 'Учитывать регулярные счета';

  @override
  String get costIncludeFixedHelp =>
      'Добавляет подписки и продления в «Потрачено», равномерно распределяя их по дням действия.';

  @override
  String get costOptions => 'Период и фильтры';

  @override
  String get costPeriod => 'Период';

  @override
  String costPeriodDays(int days) {
    return '$days дн.';
  }

  @override
  String get costPeriodCustom => 'Свой период';

  @override
  String costLastDays(int days) {
    return 'Последние $days дн.';
  }

  @override
  String get costChangeDates => 'Изменить даты';

  @override
  String get costDone => 'Готово';

  @override
  String get costDaysUtc => 'Дни указаны по UTC.';

  @override
  String get costDailySpend => 'Расходы по дням';

  @override
  String costStackedBy(String group) {
    return 'С разбивкой по «$group»: самые крупные, затем «Другое».';
  }

  @override
  String costChartSemantics(
    int days,
    String total,
    String peakDay,
    String peakAmount,
  ) {
    return 'График расходов по дням, $days дн., всего $total. Максимум был $peakDay: $peakAmount.';
  }

  @override
  String costChartSemanticsEmpty(int days) {
    return 'График расходов по дням, $days дн., расходов не было.';
  }

  @override
  String get costSourceMetered => 'По факту';

  @override
  String get costSourceCounted => 'Подсчитано';

  @override
  String get costSourceFixed => 'Фиксировано';

  @override
  String get costSourceEstimated => 'Оценка';

  @override
  String get costSourceMeteredHelp =>
      'Реальная стоимость, зафиксированная для каждого вызова.';

  @override
  String get costSourceCountedHelp =>
      'Собственный счётчик этого сервера, умноженный на цену единицы.';

  @override
  String get costSourceFixedHelp =>
      'Счёт, равномерно распределённый по дням его действия.';

  @override
  String get costSourceEstimatedHelp =>
      'Рассчитано по длине текста. Реальная стоимость не меньше этой.';

  @override
  String get costEstimated => 'оценочно';

  @override
  String get costColShare => 'Доля';

  @override
  String get costColChange => 'Изменение';

  @override
  String get costColCalls => 'Вызовы';

  @override
  String get costColSource => 'Источник';

  @override
  String get costColFailed => 'Ошибки';

  @override
  String get costColFees => 'Комиссии провайдеров';

  @override
  String get costColTokens => 'Стоимость токенов';

  @override
  String get costTokenCost => 'Стоимость токенов';

  @override
  String get costFailureRate => 'Доля сбоев';

  @override
  String costSortBy(String column) {
    return 'Сортировка: $column';
  }

  @override
  String costSortedAscending(String column) {
    return '$column, по возрастанию';
  }

  @override
  String costSortedDescending(String column) {
    return '$column, по убыванию';
  }

  @override
  String get costOpenRowHint => 'Открывает подробности';

  @override
  String costSpokenSpent(String amount) {
    return 'потрачено $amount';
  }

  @override
  String costSpokenFees(String amount) {
    return 'комиссии провайдеров $amount';
  }

  @override
  String costSpokenShare(String share) {
    return '$share от общей суммы';
  }

  @override
  String costSpokenCalls(String count) {
    return 'вызовов: $count';
  }

  @override
  String costSpokenFailed(String rate) {
    return 'ошибок: $rate';
  }

  @override
  String costSpokenTokens(String amount) {
    return 'оценочная стоимость токенов $amount';
  }

  @override
  String costSpokenCharged(String amount) {
    return 'списано $amount';
  }

  @override
  String costCallsCount(String count) {
    return 'вызовов: $count';
  }

  @override
  String costFailedShare(String rate) {
    return 'ошибок: $rate';
  }

  @override
  String costTokensEstimated(String amount) {
    return '$amount токенов (оценка)';
  }

  @override
  String get costOpenBilling => 'Открыть страницу оплаты';

  @override
  String get costByDay => 'По дням';

  @override
  String get costSplitBy => 'Разбить по';

  @override
  String get costShowInTable => 'Показать в таблице';

  @override
  String costShowInTableHelp(String name, String group) {
    return 'Сужает таблицу до $name и группирует по «$group».';
  }

  @override
  String get costNothingRecorded =>
      'За этот период здесь ничего не зафиксировано.';

  @override
  String costLastUsed(String when) {
    return 'последнее использование: $when';
  }

  @override
  String costMoreRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'И ещё $count. Показать в таблице.',
      many: 'И ещё $count. Показать в таблице.',
      few: 'И ещё $count. Показать в таблице.',
      one: 'И ещё $count. Показать в таблице.',
    );
    return '$_temp0';
  }

  @override
  String get costKeyPurpose => 'Назначение';

  @override
  String get costKeyService => 'Сервис';

  @override
  String get costKeySetting => 'Параметр';

  @override
  String get costKeySetIn => 'Где задан';

  @override
  String get costKeyVault => 'Элемент в хранилище';

  @override
  String get costKeyStatus => 'Статус';

  @override
  String get costKeyConfigured => 'Задан';

  @override
  String get costKeyNotConfigured => 'Не задан';

  @override
  String get costKeyLastUsed => 'Последнее использование';

  @override
  String get costKeyNotUsed => 'Не использовался в этом периоде';

  @override
  String get costKeyCap => 'Лимит расходов';

  @override
  String costKeyCapLeft(String left, String cap) {
    return 'осталось $left из $cap';
  }

  @override
  String costKeyCapUsed(String share) {
    return 'использовано $share от лимита';
  }

  @override
  String get costKeyNoCap => 'Нет';

  @override
  String costEmptyDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'За эти $days дня ничего не потрачено',
      many: 'За эти $days дней ничего не потрачено',
      few: 'За эти $days дня ничего не потрачено',
      one: 'За этот $days день ничего не потрачено',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyRange => 'За эти дни ничего не потрачено';

  @override
  String get costEmptyFiltered => 'Нет расходов, подходящих под эти фильтры';

  @override
  String get costEmptyGroup => 'По этой группировке нечего показать';

  @override
  String get costAppsNote =>
      'Приложения и MCP-серверы: «Потрачено» — это сумма, выставленная провайдером. «Стоимость токенов» — оценка того, во сколько обошлись их результаты в токенах модели; она уже включена в расходы на модели.';

  @override
  String costFixedLeftOut(String amount) {
    return 'Регулярные счета за этот период на сумму $amount не учтены. Включите «Учитывать регулярные счета», чтобы добавить их.';
  }

  @override
  String costOwnKeys(String amount) {
    return 'Рабочие пространства оплатили $amount по своим ключам. Это не деньги этого сервера, поэтому они не учитываются.';
  }

  @override
  String get costOlderServerTitle => 'Этот сервер нужно обновить';

  @override
  String get costOlderServer =>
      'Расходы по сервисам, ключам и приложениям доступны в более новой версии сервера. Обновите сервер и проверьте снова.';

  @override
  String get costCheckAgain => 'Проверить снова';

  @override
  String get costSpendCardTitle => 'Расходы за последние 30 дней';

  @override
  String get costSpendCardOpen => 'Расходы';

  @override
  String get costSpendCardHint => 'Открывает вкладку «Расходы»';

  @override
  String costSpendCardSemantics(String spent, String charged, String margin) {
    return 'Расходы за последние 30 дней: потрачено $spent, списано $charged, маржа $margin';
  }

  @override
  String get costSort => 'Сортировка';

  @override
  String get costSortName => 'Название';

  @override
  String get costByWorkspace => 'По рабочему пространству';

  @override
  String get costTopTools => 'Основные инструменты';

  @override
  String get costToolList => 'Список инструментов, передаваемый модели';

  @override
  String costMoreTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'И ещё $count инструмента.',
      many: 'И ещё $count инструментов.',
      few: 'И ещё $count инструмента.',
      one: 'И ещё $count инструмент.',
    );
    return '$_temp0';
  }

  @override
  String get telegramUseCasama => 'Использовать Telegram-бота Casama';

  @override
  String telegramUseCasamaHelp(String bot) {
    return 'Общайтесь с $bot в Telegram. Одно нажатие — и ничего настраивать не нужно.';
  }

  @override
  String get telegramOtherWorkspace =>
      'Ваш Telegram подключён в другом рабочем пространстве. Подключение здесь перенесёт его.';

  @override
  String telegramLinkedTitle(String name) {
    return 'Telegram: $name';
  }

  @override
  String telegramGoesTo(String bot) {
    return 'Ваши сообщения там приходят боту $bot.';
  }

  @override
  String telegramGoesElsewhere(String other, String bot) {
    return 'Ваши сообщения там сейчас идут боту $other. Нажмите, чтобы направить их боту $bot.';
  }

  @override
  String telegramNowGoesTo(String bot) {
    return 'Теперь сообщения из Telegram идут боту $bot.';
  }

  @override
  String get telegramFinish => 'Завершить в Telegram';

  @override
  String get telegramFinishHelp =>
      'Нажмите «Запустить» в Telegram. Делайте это только со своим аккаунтом Telegram. Страница обновится после подключения.';

  @override
  String get telegramOpenAgain => 'Открыть Telegram снова';

  @override
  String get telegramConnected => 'Telegram подключён';

  @override
  String telegramConnectedHelp(String name) {
    return 'Подключено как $name. Пишите боту в Telegram в любое время; переписка также видна здесь в разделе «Общее».';
  }

  @override
  String get telegramConnectedHelpPlain =>
      'Пишите боту в Telegram в любое время; переписка также видна здесь в разделе «Общее».';

  @override
  String get telegramConnect => 'Подключить Telegram';

  @override
  String get telegramDisconnect => 'Отключить Telegram';

  @override
  String get telegramDisconnectConfirm => 'Отключить Telegram?';

  @override
  String get telegramDisconnectHelp =>
      'Ваши боты перестанут отвечать в Telegram. История чата останется здесь.';

  @override
  String get telegramPickBot => 'Сообщения из Telegram идут боту';

  @override
  String get telegramNeedsBot =>
      'Сначала создайте бота, затем подключите Telegram.';

  @override
  String get telegramNotOffered =>
      'У этого сервера нет собственного Telegram-бота. Вы можете подключить своего бота в разделе «Мессенджеры» в настройках бота.';

  @override
  String get chatAppsSettingsHelp =>
      'Общайтесь с ботами в мессенджерах, которыми уже пользуетесь. Сообщения попадают в ваш чат «Общее», чтобы можно было продолжить здесь.';

  @override
  String get chatAppsPerBot =>
      'Email и ваши собственные боты настраиваются для каждого бота отдельно: откройте бота, затем «Мессенджеры».';

  @override
  String get chatAppsRowHelp => 'Telegram, Discord, Slack и другие';

  @override
  String get chatAppsSlackHelp =>
      'Slack добавляется для одного рабочего пространства Slack и одного бота. Выберите бота и нажмите «Добавить в Slack».';

  @override
  String get chatAppsSlackPickBot => 'Добавить Slack для';

  @override
  String get slackAnyoneInWorkspace =>
      'Любой участник этого рабочего пространства Slack';

  @override
  String get slackAnyoneInWorkspaceHelp =>
      'Общаться с ботом сможет каждый в рабочем пространстве, а не только указанные люди. Для одобрений всё равно нужен человек из списка.';

  @override
  String get discordUseCasama => 'Использовать Discord-бота Casama';

  @override
  String discordUseCasamaHelp(String bot) {
    return 'Общайтесь с $bot в Discord. Войдите в Discord один раз, а затем пишите боту или используйте /ask где угодно.';
  }

  @override
  String get discordOtherWorkspace =>
      'Ваш Discord подключён в другом рабочем пространстве. Подключение здесь перенесёт его.';

  @override
  String discordLinkedTitle(String name) {
    return 'Discord: $name';
  }

  @override
  String discordNowGoesTo(String bot) {
    return 'Теперь сообщения из Discord идут боту $bot.';
  }

  @override
  String get discordFinish => 'Завершить в Discord';

  @override
  String get discordFinishHelp =>
      'Войдите в Discord в браузере и разрешите доступ Casama. Делайте это только со своим аккаунтом Discord. Страница обновится после подключения.';

  @override
  String get discordOpenAgain => 'Открыть вход в Discord снова';

  @override
  String get discordConnected => 'Discord подключён';

  @override
  String discordConnectedHelp(String name) {
    return 'Подключено как $name. Пишите боту Casama в Discord или используйте /ask где угодно; переписка также видна здесь в разделе «Общее».';
  }

  @override
  String get discordConnectedHelpPlain =>
      'Пишите боту Casama в Discord или используйте /ask где угодно; переписка также видна здесь в разделе «Общее».';

  @override
  String get discordConnect => 'Подключить Discord';

  @override
  String get discordDisconnect => 'Отключить Discord';

  @override
  String get discordDisconnectConfirm => 'Отключить Discord?';

  @override
  String get discordDisconnectHelp =>
      'Ваши боты перестанут отвечать в Discord. История чата останется здесь.';

  @override
  String get discordPickBot => 'Сообщения из Discord идут боту';

  @override
  String get discordNeedsBot =>
      'Сначала создайте бота, затем подключите Discord.';

  @override
  String get discordNotOffered =>
      'У этого сервера нет собственного приложения Discord. Вы можете подключить своё приложение Discord в разделе «Мессенджеры» в настройках бота.';

  @override
  String get inactiveAccountsNote =>
      'Если вы перестанете пользоваться Casama: через 30 дней ваши сценарии и отслеживания поставятся на паузу, пока вы не вернётесь. Через 6 месяцев сохранённые файлы ваших компьютеров будут удалены, а через 12 месяцев (или 24, если вы когда-либо оплачивали) будет удалён аккаунт. Перед любым удалением мы напишем вам на почту. Аккаунты на платном тарифе никогда не затрагиваются.';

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
  String get inactivityModeOff => 'Выкл.';

  @override
  String get inactivityModeReport => 'Отчёт';

  @override
  String get inactivityModeOn => 'Вкл.';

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
    return 'активность: $when';
  }

  @override
  String get inactivityStateResting => 'В покое';

  @override
  String get inactivityStateFilesSoon => 'Файлы скоро будут удалены';

  @override
  String get inactivityStateRemovalSoon => 'Скоро будет удалён';

  @override
  String get inactivityStateRemoving => 'Удаляется';

  @override
  String get inactivityKept => 'Сохранён';

  @override
  String get keepAccount => 'Сохранить этот аккаунт';

  @override
  String get keepAccountHelp =>
      'Никогда не приостанавливается и не удаляется за неактивность';

  @override
  String get computerFilesRemoved => 'Сохранённые файлы удалены';

  @override
  String computerFilesRemovedHelp(String date) {
    return 'Этот компьютер не использовался 6 месяцев, поэтому $date его сохранённые файлы были удалены. Он начнёт работу с чистого листа.';
  }

  @override
  String get downloadSavedFiles => 'Скачать сохранённые файлы';

  @override
  String get downloadSavedFilesHelp =>
      'Архив .tar.gz его домашней папки, без запуска компьютера';

  @override
  String get liveActivity => 'Live Activities';

  @override
  String get liveRowHelp =>
      'Список ожидания, регистрации и скачивания в реальном времени';

  @override
  String get liveRefresh => 'Обновить';

  @override
  String get liveTabActivity => 'События';

  @override
  String get liveTabAlerts => 'Оповещения';

  @override
  String get liveGroupAll => 'Все';

  @override
  String get liveGroupWaitlist => 'Список ожидания';

  @override
  String get liveGroupAccounts => 'Аккаунты';

  @override
  String get liveGroupMoney => 'Деньги';

  @override
  String get liveGroupWebsite => 'Сайт';

  @override
  String get liveGroupGrowth => 'Рост';

  @override
  String get liveGroupSupport => 'Поддержка';

  @override
  String get liveKindWaitlistJoined => 'Записался в список ожидания';

  @override
  String get liveKindWaitlistAdmitted => 'Доступ открыт из списка ожидания';

  @override
  String get liveKindSignup => 'Новый аккаунт';

  @override
  String get liveKindSignupRefused => 'Регистрация отклонена';

  @override
  String get liveKindFirstChat => 'Первый чат';

  @override
  String get liveKindMilestone =>
      'Другие первые шаги (бот, компьютер, звонок, сценарий)';

  @override
  String get liveKindSubscription => 'Новая подписка';

  @override
  String get liveKindSubscriptionEnded => 'Подписка завершилась';

  @override
  String get liveKindPurchase => 'Куплены кредиты';

  @override
  String get liveKindSupportTicket => 'Тикет в поддержку';

  @override
  String get liveKindFeedback => 'Отзыв';

  @override
  String get liveKindAccountDeleted => 'Аккаунт удалён';

  @override
  String get liveKindDownloadClick => 'Нажатие «Скачать»';

  @override
  String get liveKindQrOpen => 'Открыт QR-код для скачивания';

  @override
  String get liveKindStartClick => 'Нажатие «Начать бесплатно»';

  @override
  String get liveKindInviteOpen => 'Открыта ссылка-приглашение';

  @override
  String get liveNow => 'сейчас';

  @override
  String liveMinutesAgo(int minutes) {
    return '$minutes мин';
  }

  @override
  String liveHoursAgo(int hours) {
    return '$hours ч';
  }

  @override
  String get liveTestSent =>
      'Тестовое оповещение отправлено на ваши устройства';

  @override
  String get liveTodayWaitlist => 'Записались сегодня';

  @override
  String get liveTodaySignups => 'Аккаунтов сегодня';

  @override
  String get liveTodayDownloads => 'Скачиваний сегодня';

  @override
  String get liveTodayMoney => 'Выручка сегодня';

  @override
  String get liveRetry => 'Повторить';

  @override
  String get liveEmpty =>
      'Пока ничего нет. Новые события появляются здесь за считаные секунды.';

  @override
  String get liveOlder => 'Показать более ранние';

  @override
  String get liveAlertsHelp =>
      'Выберите, какие уведомления приходят на ваши телефоны, Mac и в браузеры. Когда происходит сразу много событий, вы получите одну сводку вместо отдельных пушей.';

  @override
  String get livePauseAll => 'Приостановить все оповещения';

  @override
  String get livePauseAllHelp => 'События всё равно отображаются здесь';

  @override
  String get liveSendTest => 'Отправить тестовое оповещение';

  @override
  String get liveSendTestHelp =>
      'Проверить, доходят ли оповещения до этого устройства';

  @override
  String get liveAlertsFooter =>
      'В тихие часы (Настройки → Уведомления) оповещения ждут и приходят затем одной сводкой. В браузере разрешите уведомления для этого сайта, чтобы получать их там.';

  @override
  String get liveStatusOn => 'В эфире: обновляется каждые несколько секунд';

  @override
  String get liveStatusPaused => 'В эфире. Оповещения на паузе';

  @override
  String get liveGroupApp => 'Приложение';

  @override
  String get liveKindAppFirstOpen => 'Приложение открыто впервые';

  @override
  String get liveKindAppReinstall => 'Приложение переустановлено';

  @override
  String get liveKindSigninStarted => 'Начат вход в аккаунт';

  @override
  String get liveKindTrialStarted => 'Начат пробный период';

  @override
  String get liveKindRenewal => 'Подписка продлена';

  @override
  String get liveKindRefund => 'Возврат средств';

  @override
  String get liveKindDisputeOpened => 'Открыт спор';

  @override
  String get liveKindPlanCancelFailed => 'Тариф не отменён';

  @override
  String get liveKindStoreReview => 'Отзыв в магазине';

  @override
  String get liveKindStoreCrashes => 'Отчёты о сбоях из магазина';

  @override
  String get liveKindDay2Return => 'Вернулся на 2-й день';

  @override
  String get liveKindWeek1Return => 'Вернулся на 1-й неделе';

  @override
  String get liveKindDeviceGone => 'Приложение, вероятно, удалено';

  @override
  String get liveKindPartnerInterest => 'Автор заинтересовался партнёрством';

  @override
  String get liveKindCreatorOpen => 'Открыта ссылка автора';

  @override
  String get liveKindPartnerClaimed => 'Использован код автора';

  @override
  String get liveKindGiftOpen => 'Открыта подарочная ссылка';

  @override
  String get liveKindCompRedeemed => 'Активирован подарочный тариф';

  @override
  String get liveKindReferralRewarded => 'Приглашение принесло оплату';

  @override
  String get liveKindNewsletterConfirmed => 'Подписка на рассылку';

  @override
  String get liveKindTestimonialSubmitted => 'Отзыв на проверку';

  @override
  String get liveKindMultiAccountCluster =>
      'Несколько аккаунтов на одном устройстве';

  @override
  String get liveKindAbuseAutoAction =>
      'Дополнительные аккаунты приостановлены';

  @override
  String get liveDailyDigest => 'Утренняя сводка';

  @override
  String get liveDailyDigestHelp =>
      'Вчерашняя воронка и скачивания — в 9:00 по вашему времени';

  @override
  String get liveFunnelClicks => 'Клики';

  @override
  String get liveFunnelOpens => 'Первые запуски';

  @override
  String get liveFunnelSignups => 'Аккаунты';

  @override
  String get liveFunnelChats => 'Первые чаты';

  @override
  String get liveFunnelPaying => 'Оплаты';

  @override
  String liveFunnelRate(String label, int percent) {
    return '$label · $percent %';
  }

  @override
  String get liveByPerson => 'По человеку';

  @override
  String get liveSearch => 'Поиск по email, стране, источнику';

  @override
  String get liveNoMatches => 'По этому запросу ничего не найдено';

  @override
  String liveSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шага',
      many: '$count шагов',
      few: '$count шага',
      one: '$count шаг',
    );
    return '$_temp0';
  }

  @override
  String get liveLikely => 'вероятно';

  @override
  String get liveStepClick => 'Нажал «Скачать»';

  @override
  String get liveStepOpen => 'Открыл приложение';

  @override
  String get liveStepSignup => 'Создал аккаунт';

  @override
  String get liveStepChat => 'Первый чат';

  @override
  String get liveStepPaying => 'Оплачивает';

  @override
  String get liveJourneyTitle => 'Что произошло';

  @override
  String get liveJourneyVisitor => 'Посетитель';

  @override
  String get liveJourneyWho => 'Кто';

  @override
  String get liveJourneyFrom => 'Откуда';

  @override
  String get liveJourneyDevice => 'Устройство';

  @override
  String get liveJourneyTimeline => 'Хронология';

  @override
  String get liveJourneyNow => 'Сейчас';

  @override
  String get liveJourneySource => 'Источник';

  @override
  String get liveJourneyCampaign => 'Кампания';

  @override
  String get liveJourneyLanding => 'Первая страница';

  @override
  String get liveJourneyClickedFrom => 'Нажато на';

  @override
  String get liveJourneyPlatform => 'Платформа';

  @override
  String get liveJourneyStore => 'Откуда';

  @override
  String get liveJourneyVersion => 'Версия';

  @override
  String get liveJourneyCountry => 'Страна';

  @override
  String get liveJourneyLikelyHelp =>
      'Сопоставлено с кликом на сайте по устройству, стране и времени, а не по ссылке. Воспринимайте как вероятное совпадение.';

  @override
  String get liveJourneyPlan => 'Тариф';

  @override
  String get liveJourneyMessages => 'Отправлено сообщений';

  @override
  String get liveJourneyBots => 'Боты';

  @override
  String get liveJourneyDevices => 'Выполнен вход на';

  @override
  String get liveJourneyLastActive => 'Последняя активность';

  @override
  String get liveJourneyJoined => 'Аккаунт создан';

  @override
  String liveJourneyAfter(String gap) {
    return 'через $gap';
  }

  @override
  String get liveJourneyNone =>
      'Об этом посетителе пока больше ничего не известно.';

  @override
  String get liveJourneyCopyEmail => 'Копировать email';

  @override
  String get liveJourneyCopied => 'Email скопирован';

  @override
  String get liveJourneyOpenAdmin => 'Открыть в админке';

  @override
  String get liveJourneyFullProfile => 'Полный профиль и использование';

  @override
  String get liveJourneyGone =>
      'Эта запись старше 30 дней, поэтому подробности удалены.';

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
  String get planChangeTitle => 'Подтвердите смену тарифа';

  @override
  String planChangeSwitchTo(String plan) {
    return 'Переход на $plan';
  }

  @override
  String get planChangeChargedNow => 'Списание сейчас';

  @override
  String planChangeTaxIncluded(String tax) {
    return 'Включая налог $tax';
  }

  @override
  String get planChangeCredit => 'Зачёт неиспользованного времени';

  @override
  String planChangeThen(String amount, String period) {
    return 'Далее $amount / $period (до налога)';
  }

  @override
  String planChangeNextBilling(String date) {
    return 'Следующее списание: $date';
  }

  @override
  String get planChangeConfirmAndPay => 'Подтвердить и оплатить';

  @override
  String get planChangeHaveCode => 'Есть промокод?';

  @override
  String get planChangeCodeLabel => 'Промокод';

  @override
  String get planChangeCodeHint => 'Введите код';

  @override
  String get planChangeApply => 'Применить';

  @override
  String get planChangeRemove => 'Убрать';

  @override
  String get planChangeDiscountApplied => 'Скидка применена';

  @override
  String planChangePercentEveryRenewal(String percent) {
    return 'Скидка $percent % при каждом продлении';
  }

  @override
  String planChangePercentForRenewals(String percent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скидка $percent % на $count продления',
      many: 'Скидка $percent % на $count продлений',
      few: 'Скидка $percent % на $count продления',
      one: 'Скидка $percent % на $count продление',
    );
    return '$_temp0';
  }

  @override
  String planChangeAmountEveryRenewal(String amount) {
    return 'Скидка $amount при каждом продлении';
  }

  @override
  String planChangeAmountForRenewals(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скидка $amount на $count продления',
      many: 'Скидка $amount на $count продлений',
      few: 'Скидка $amount на $count продления',
      one: 'Скидка $amount на $count продление',
    );
    return '$_temp0';
  }

  @override
  String planChangePercentUntilPlanChange(String percent) {
    return 'Скидка $percent % при каждом продлении; действует до следующей смены тарифа';
  }

  @override
  String planChangeAmountUntilPlanChange(String amount) {
    return 'Скидка $amount при каждом продлении; действует до следующей смены тарифа';
  }

  @override
  String get planChangeInvalidCode =>
      'Этот код нельзя применить к этому тарифу.';

  @override
  String get planChangeCodeCostsMore =>
      'Этот код заменит вашу текущую скидку и обойдётся дороже.';

  @override
  String get planChangeCodeEndsLasting =>
      'Этот код отменит вашу текущую постоянную скидку.';

  @override
  String get planChangeCodeNotBetter =>
      'У вас уже есть такая же или более выгодная скидка.';

  @override
  String planChangeReplacesPercent(String percent) {
    return 'Заменяет вашу текущую скидку $percent %';
  }

  @override
  String get planChangeReplacesDiscount => 'Заменяет вашу текущую скидку';

  @override
  String get planChangePriceMoved =>
      'Итоговая сумма изменилась с момента открытия окна. Проверьте обновлённую сумму и подтвердите снова.';

  @override
  String get planChangePeriodWeek => 'неделя';

  @override
  String get planChangePeriodMonth => 'месяц';

  @override
  String get planChangePeriodYear => 'год';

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
  String get partnerSection => 'Партнёрство Casama';

  @override
  String get partnerProgramTitle => 'Снимаете видео, ведёте блог или рассылку?';

  @override
  String get partnerProgramSubtitle =>
      'Получайте 30 % от платежей людей, которых вы привели, в течение года';

  @override
  String get partnerYourCode => 'Ваш код автора';

  @override
  String get partnerPaused => 'На паузе';

  @override
  String get partnerPortal => 'Доходы и выплаты';

  @override
  String partnerShareText(String link, String code) {
    return 'Попробуйте Casama — ИИ-коллеги, которые работают за вас. Используйте мой код $code при регистрации: $link';
  }

  @override
  String partnerSentBy(String name) {
    return 'Вас приглашает в Casama $name.';
  }

  @override
  String get partnerClaimed =>
      'Код автора добавлен. Добро пожаловать в Casama!';

  @override
  String partnerClaimedFrom(String name) {
    return 'Спасибо за поддержку $name. Добро пожаловать в Casama!';
  }

  @override
  String get partnerErrNotFound =>
      'Такого кода автора не существует. Проверьте его и попробуйте ещё раз.';

  @override
  String get partnerErrOwnCode =>
      'Это ваш собственный код. Поделитесь им со своей аудиторией.';

  @override
  String get partnerErrWindowClosed =>
      'Код автора можно ввести только в первые дни после регистрации.';

  @override
  String get partnerErrAlreadyPaying =>
      'Коды авторов предназначены для новых аккаунтов — до первой оплаты.';

  @override
  String get partnerErrAlready => 'Вы уже ввели код автора.';

  @override
  String get partnerErrReferred =>
      'Вы зарегистрировались по приглашению друга, поэтому код автора добавить нельзя.';

  @override
  String get partnerErrOff => 'На этом сервере коды авторов недоступны.';

  @override
  String get referralHaveCodeAny => 'Есть код?';

  @override
  String get referralCodeHintAny => 'Код друга или автора';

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
  String get testimonialStateLive => 'Опубликован';

  @override
  String get testimonialStateDraft => 'Черновик';

  @override
  String get testimonialStateHidden => 'Скрыт';

  @override
  String get testimonialStateWithdrawn => 'Отозван';

  @override
  String get testimonialPlaceSiteHome => 'главная casama.ai';

  @override
  String get testimonialPlaceSitePricing => 'тарифы на casama.ai';

  @override
  String get testimonialPlaceAppPaywall => 'Тарифы в приложении';

  @override
  String get testimonialPlaceAppSignin => 'Вход в приложении';

  @override
  String get testimonialSourceEmail => 'Эл. почта';

  @override
  String get testimonialSourceInApp => 'В приложении';

  @override
  String get testimonialSourceOther => 'Другое';

  @override
  String testimonialStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звезды',
      many: '$count звёзд',
      few: '$count звезды',
      one: '$count звезда',
    );
    return '$_temp0';
  }

  @override
  String get testimonialsLabel => 'Что говорят о Casama';

  @override
  String get testimonialAskTitle => 'Нравится Casama?';

  @override
  String get testimonialAskSubtitle => 'Расскажите в одном предложении.';

  @override
  String get testimonialAskHint => 'Что вам в нём нравится?';

  @override
  String testimonialAskConsent(String name) {
    return 'Разрешаю цитировать этот отзыв на casama.ai и в приложении от имени $name';
  }

  @override
  String get testimonialAskConsentAnonymous =>
      'Разрешаю цитировать этот отзыв на casama.ai и в приложении как отзыв пользователя Casama';

  @override
  String get testimonialAskSend => 'Отправить';

  @override
  String get testimonialAskNotNow => 'Не сейчас';

  @override
  String get testimonialAskThanks => 'Спасибо! Мы читаем каждый отзыв.';

  @override
  String get communityTitle => 'Сообщество';

  @override
  String get communitySentence =>
      'Casama — проект с открытым исходным кодом. Если он вам полезен, звёздочка на GitHub поможет другим людям найти его.';

  @override
  String get communityStarOnGitHub => 'Поставить звезду на GitHub';

  @override
  String get communityDiscord => 'Discord';

  @override
  String get communityDiscordHelp =>
      'Пообщайтесь с командой и другими пользователями Casama';

  @override
  String get starAskTitle => 'Casama на GitHub';

  @override
  String get starAskNotNow => 'Не сейчас';

  @override
  String get starAskHeadline => 'У Casama открытый исходный код';

  @override
  String get starAskBody =>
      'Каждая строка кода приложений открыта на GitHub для всех. Если Casama вам полезен, звёздочка там поможет другим найти его.';

  @override
  String get starAskRepoLine => 'Приложения, SDK, CLI и MCP-сервер';

  @override
  String get starAskFootnote =>
      'Открывает GitHub. Чтобы поставить звезду, нужен бесплатный аккаунт GitHub.';

  @override
  String get cloudSignInTitle => 'Войдите со своим аккаунтом Casama';

  @override
  String get cloudSignInBody =>
      'Бесплатная лицензия «Персональная» предоставляется через ваш аккаунт Casama. На этот сервер передаётся только лицензия; ваши чаты остаются на нём.';

  @override
  String get cloudSignInEmail => 'Эл. почта';

  @override
  String get cloudSignInSendCode => 'Отправить код';

  @override
  String get cloudSignInCode => 'Код из письма';

  @override
  String get cloudSignInVerify => 'Войти';

  @override
  String cloudSignInCodeSent(String email) {
    return 'Мы отправили код на $email. Введите его здесь.';
  }

  @override
  String get licenseSetupTitle => 'Получите бесплатную лицензию «Персональная»';

  @override
  String get licenseSetupBody =>
      'Этому серверу нужна лицензия, чтобы боты могли работать. Личное использование бесплатно для одного человека: войдите в аккаунт Casama, и лицензия будет продлеваться онлайн каждые 30 дней.';

  @override
  String get licensePersonalButton => 'Получить лицензию «Персональная»';

  @override
  String get licensePersonalNote =>
      'Персональная: один человек, для личного использования, на вашем компьютере или сервере.';

  @override
  String get licenseBusinessTitle => 'Или введите ключ «Бизнес»';

  @override
  String get licenseBusinessHint => 'Вставьте ваш лицензионный ключ';

  @override
  String get licenseBusinessSave => 'Использовать этот ключ';

  @override
  String licenseBusinessPrices(
    String monthlyPrice,
    String yearlyMonthlyPrice,
    String email,
  ) {
    return 'Используете Casama на работе или в команде? Лицензия «Бизнес» стоит $monthlyPrice за активного пользователя в месяц ($yearlyMonthlyPrice при оплате за год). Напишите на $email.';
  }

  @override
  String get licenseActivated => 'Лицензия активна. Ваши боты могут работать.';

  @override
  String get licenseOtherServer => 'Другой сервер';

  @override
  String get licenseRenew => 'Продлить';

  @override
  String get licenseRenewTitle => 'Продлите лицензию этого сервера';

  @override
  String licenseGraceBanner(String date) {
    return 'Срок лицензии этого сервера истёк. Боты продолжат работать до $date; продлите до этого дня.';
  }

  @override
  String get licenseGraceBannerSoon =>
      'Срок лицензии этого сервера истёк. Продлите её в ближайшее время, чтобы боты продолжали работать.';

  @override
  String get licenseExpiredBanner =>
      'Срок лицензии этого сервера истёк, поэтому новые запуски ботов приостановлены. Ваши данные в безопасности: вы по-прежнему можете входить, читать и экспортировать их. Продлите лицензию, чтобы снова запускать ботов.';

  @override
  String get licenseErrorRequired =>
      'Этому серверу сначала нужна лицензия. Получите бесплатную лицензию «Персональная» или введите ключ «Бизнес».';

  @override
  String licenseErrorSeats(String email) {
    return 'Все рабочие места по лицензии этого сервера заняты. Для большего числа людей нужна лицензия «Бизнес»: напишите на $email.';
  }

  @override
  String get licenseErrorExpired =>
      'Срок лицензии этого сервера истёк, поэтому новые запуски ботов приостановлены. Ваши данные в безопасности. Продлите лицензию, чтобы снова запускать ботов.';

  @override
  String get licenseEditionPersonal => 'Персональная';

  @override
  String get licenseEditionTrial => 'Пробная';

  @override
  String get licenseEditionBusiness => 'Бизнес';

  @override
  String get licenseFeatureSso => 'SSO';

  @override
  String get licenseFeatureAuditExport => 'Экспорт журнала аудита';

  @override
  String get licenseFeatureAuditForwarding => 'Пересылка журнала аудита';

  @override
  String get licenseFeatureRoles => 'Расширенные роли';

  @override
  String get setupLicenseTitle => 'Бесплатная лицензия «Персональная»';

  @override
  String get setupLicenseBody =>
      'Войдите со своим аккаунтом Casama, чтобы получить бесплатную лицензию «Персональная» для этого сервера: один человек, для личного использования. Сделать это можно и позже.';

  @override
  String get setupLicenseSignIn => 'Войти через Casama';

  @override
  String get setupLicenseReady =>
      'Вместе с сервером идёт бесплатная лицензия «Персональная».';

  @override
  String setupLicenseReadyFor(String email) {
    return 'Вы вошли как $email. Вместе с сервером идёт бесплатная лицензия «Персональная».';
  }

  @override
  String get setupLicenseSkipped =>
      'Лицензии пока нет. Ваш сервер запросит её при запуске.';

  @override
  String setupLicenseFailed(String error) {
    return 'Не удалось создать лицензию «Персональная» ($error). Ваш сервер запросит её при запуске.';
  }

  @override
  String get setupDockerMissingBodyWindows =>
      'Сервер Casama работает внутри Docker Desktop — бесплатного приложения, которое использует WSL 2, чтобы изолировать его от остальной системы вашего ПК.';

  @override
  String get setupDockerStep1Windows =>
      'Запустите скачанный установщик и не снимайте галочку «Use WSL 2».';

  @override
  String localUpdateAvailable(String version) {
    return 'Готово обновление сервера: $version';
  }

  @override
  String get localUpdateButton => 'Обновить';

  @override
  String get localUpdateLater => 'Позже';

  @override
  String localUpdateTitle(String version) {
    return 'Обновить ваш сервер до $version';
  }

  @override
  String get localUpdateBody =>
      'Сначала создаётся резервная копия базы данных. Если новая версия не запустится, сервер вернётся к текущей.';

  @override
  String localUpdateDone(String version) {
    return 'Обновлено до $version.';
  }

  @override
  String get localUpdateRolledBack =>
      'Новая версия не запустилась, поэтому сервер вернулся к прежней версии. Ничего не потеряно, и резервная копия базы данных сохранена.';

  @override
  String localUpdateFailed(String detail) {
    return 'Не удалось обновиться: $detail';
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
  String get shCloudScreenTitle => 'Модели Casama Cloud';

  @override
  String get shCloudPitch =>
      'Модели Casama без настройки ключей. Оплачиваются тарифом Casama Cloud.';

  @override
  String get shCloudTurnOn => 'Включить';

  @override
  String shCloudOnPaidBy(String workspace) {
    return 'Вкл. · оплачивает $workspace';
  }

  @override
  String shCloudMemberState(String workspace) {
    return 'Casama Cloud, оплачивает $workspace';
  }

  @override
  String get shCloudMemberOff =>
      'Выключено. Включить может только администратор этого сервера.';

  @override
  String get shCloudManage => 'Управлять';

  @override
  String get shCloudSignInBody =>
      'Войдите со своим аккаунтом Casama, чтобы выбрать, кто оплачивает модели Casama Cloud. Ваши боты, чаты и память остаются на этом сервере.';

  @override
  String shCloudSignedInAs(String email) {
    return 'Вы вошли в Casama Cloud как $email';
  }

  @override
  String get shCloudOtherAccount => 'Другой аккаунт';

  @override
  String get shCloudContinue => 'Продолжить';

  @override
  String get shCloudPayerTitle => 'Кто платит?';

  @override
  String get shCloudPayerBody =>
      'Модели Casama Cloud оплачиваются из рабочего пространства Casama Cloud, которым вы владеете или управляете. Его тариф, включённое использование и дневной лимит общие для всего, что в нём используется.';

  @override
  String get shCloudPayerNone =>
      'Вы пока не управляете ни одним рабочим пространством Casama Cloud. Создайте его для оплаты — оно начнётся пустым.';

  @override
  String get shCloudCreateWorkspace => 'Создать';

  @override
  String shCloudWorkspaceNamed(String name) {
    return 'Рабочее пространство $name';
  }

  @override
  String get shCloudNoPlan => 'Тариф ещё не выбран';

  @override
  String shCloudCovered(String plan) {
    return 'Ваш тариф $plan покрывает это.';
  }

  @override
  String get shCloudPlanTitle => 'Выберите тариф';

  @override
  String get shCloudPlanBody =>
      'Модели Casama Cloud включены в любой тариф Casama Cloud: то же включённое использование, дневной лимит и пополнения, что и в облаке. Отдельной платы за свой сервер нет.';

  @override
  String get shCloudTryFirst => 'Сначала попробовать';

  @override
  String shCloudTryFirstBody(String amount) {
    return 'Бесплатное использование на пробу: сообщения примерно на $amount, один раз на аккаунт Casama. Платить ничего не нужно.';
  }

  @override
  String get shCloudTrialUsed =>
      'Бесплатное использование на пробу на этом аккаунте Casama закончилось. Выберите тариф, чтобы продолжить.';

  @override
  String get shCloudIntervalWeek => 'Еженедельно';

  @override
  String get shCloudIntervalMonth => 'Ежемесячно';

  @override
  String get shCloudIntervalYear => 'Ежегодно';

  @override
  String get shCloudWaitingForPlan =>
      'Завершите оплату в браузере. Этот экран продолжится сам, как только тариф активируется.';

  @override
  String get shCloudWaitingTimedOut =>
      'Тариф ещё не появился. Платёж может отображаться несколько минут.';

  @override
  String get shCloudCheckAgain => 'Проверить снова';

  @override
  String get shCloudGiftCode => 'Есть подарочный код?';

  @override
  String get shCloudGiftCodeLabel => 'Подарочный код';

  @override
  String get shCloudRedeem => 'Активировать';

  @override
  String get shCloudNoWayToBuy =>
      'Тарифы нельзя купить в этом приложении. Купите тариф на casama.ai с того же аккаунта и затем проверьте снова здесь.';

  @override
  String get shCloudPurchasePending =>
      'Ваша покупка ждёт одобрения. Настройка продолжится после подтверждения оплаты.';

  @override
  String get shCloudPurchaseFailed => 'Покупка не прошла. Средства не списаны.';

  @override
  String get shCloudConnecting => 'Подключаем этот сервер к Casama Cloud…';

  @override
  String get shCloudLoading => 'Загрузка…';

  @override
  String get shCloudReviewTitle => 'Проверьте перед включением';

  @override
  String get shCloudReviewPays => 'Кто платит';

  @override
  String shCloudReviewPaysLine(String plan, String workspace, String email) {
    return '$plan в «$workspace» ($email)';
  }

  @override
  String shCloudReviewTrialLine(String workspace, String email) {
    return 'Бесплатное использование на пробу в «$workspace» ($email)';
  }

  @override
  String get shCloudReviewBots => 'Какие боты переключатся';

  @override
  String get shCloudReviewAll => 'Все боты';

  @override
  String get shCloudReviewNoKey => 'Только боты без рабочего ключа';

  @override
  String get shCloudReviewPick => 'Выбрать ботов';

  @override
  String get shCloudReviewNoBots =>
      'На этом сервере пока нет ботов. Новые боты смогут использовать Casama Cloud.';

  @override
  String get shCloudReviewDefault => 'Новые боты также используют Casama Cloud';

  @override
  String shCloudFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String shCloudToCloud(String model) {
    return '$model (Casama Cloud)';
  }

  @override
  String get shCloudCloudModel => 'Модель Casama Cloud';

  @override
  String get shCloudNoKeyYet => 'Нет рабочего ключа';

  @override
  String shCloudStepDown(String from) {
    return 'Ответы могут быть короче или менее точными, чем с $from. Попробуйте сначала на одном боте.';
  }

  @override
  String get shCloudReviewJobs => 'Память, изображения и голос';

  @override
  String get shCloudJobMemory => 'Поиск по памяти';

  @override
  String get shCloudJobImages => 'Изображения';

  @override
  String get shCloudJobTts => 'Чтение вслух';

  @override
  String get shCloudJobStt => 'Диктовка';

  @override
  String get shCloudJobOwnKey => 'Свой ключ';

  @override
  String get shCloudJobMemoryOptIn => 'Использовать Casama Cloud и для памяти';

  @override
  String get shCloudJobMemoryOptInHelp =>
      'Память переиндексируется в фоне; поиск продолжает работать всё это время.';

  @override
  String get shCloudJobLiveNote =>
      'Живой голос, телефонные звонки и видео по-прежнему используют ваши собственные ключи.';

  @override
  String get shCloudWhatGoes => 'Что передаётся в Casama Cloud';

  @override
  String get shCloudReviewPrivacy =>
      'Сообщения к модели проходят через Casama Cloud и не сохраняются. Использование (модель, токены, стоимость) отображается в вашем счёте Cloud. Боты, чаты, память, файлы и компьютеры остаются на этом сервере.';

  @override
  String get shCloudWhatGoesLink => 'Что отправляет этот сервер';

  @override
  String get shCloudFallback =>
      'Если Casama Cloud закончится или недоступен, использовать мой ключ';

  @override
  String get shCloudFallbackHelp =>
      'На каждом ответе с вашего собственного ключа будет указано это.';

  @override
  String shCloudSeatsNote(int used, String plan, int seats) {
    final intl.NumberFormat usedNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String usedString = usedNumberFormat.format(used);
    final intl.NumberFormat seatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String seatsString = seatsNumberFormat.format(seats);

    return 'Пользователей на этом сервере: $usedString, а тариф $plan покрывает $seatsString. Каждый дополнительный человек оплачивается по цене Casama Cloud за дополнительного участника.';
  }

  @override
  String get shCloudApply => 'Включить Casama Cloud';

  @override
  String get shCloudPickOne =>
      'Выберите хотя бы одного бота или разрешите использование для новых ботов.';

  @override
  String get shCloudPolicyTitle => 'Кто может пользоваться';

  @override
  String get shCloudPolicyEveryone => 'Все на этом сервере';

  @override
  String get shCloudPolicyChosen => 'Только выбранные люди';

  @override
  String shCloudPolicyChosenCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $countString человека',
      many: 'Выбрано $countString человек',
      few: 'Выбрано $countString человека',
      one: 'Выбран $countString человек',
      zero: 'Пока никто не выбран',
    );
    return '$_temp0';
  }

  @override
  String get shCloudDailyLimit => 'Дневной лимит на человека';

  @override
  String get shCloudNoLimit => 'Без лимита';

  @override
  String shCloudDailyLimitValue(String amount) {
    return '$amount в день';
  }

  @override
  String get shCloudPolicySaved => 'Сохранено';

  @override
  String get shCloudDoneTitle => 'Casama Cloud включён';

  @override
  String shCloudDoneBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString бота теперь используют Casama Cloud.',
      many: '$countString ботов теперь используют Casama Cloud.',
      few: '$countString бота теперь используют Casama Cloud.',
      one: '$countString бот теперь использует Casama Cloud.',
      zero: 'Новые боты используют Casama Cloud.',
    );
    return '$_temp0 Использование видно в разделе «Использование» этого сервера и в вашем счёте Cloud.';
  }

  @override
  String shCloudSayHi(String bot) {
    return 'Написать $bot';
  }

  @override
  String get shCloudDone => 'Готово';

  @override
  String get shCloudUsageTitle => 'Использование';

  @override
  String shCloudIncludedLeft(String amount) {
    return 'В этом месяце осталось $amount включённого использования';
  }

  @override
  String shCloudToday(String spend, String cap) {
    return 'Сегодня: $spend из $cap';
  }

  @override
  String shCloudTodayNoCap(String spend) {
    return 'Сегодня: $spend';
  }

  @override
  String shCloudCredits(String amount) {
    return '$amount в кредитах';
  }

  @override
  String shCloudTrialLeft(String amount) {
    return 'Осталось $amount бесплатного использования на пробу';
  }

  @override
  String get shCloudPriceNote =>
      'По ценам Casama Cloud. Эти же вызовы видны в вашем счёте Cloud под именем этого сервера.';

  @override
  String shCloudYourToday(String spend, String limit) {
    return 'Вы сегодня: $spend из $limit';
  }

  @override
  String get shCloudWarnIncluded =>
      'В Casama Cloud использовано 80 % включённого использования за этот месяц.';

  @override
  String get shCloudWarnDaily =>
      'В Casama Cloud использовано 80 % дневного лимита.';

  @override
  String get shCloudTopUp => 'Пополнить';

  @override
  String get shCloudUseOwnKey => 'Использовать свой ключ';

  @override
  String get shCloudStopOutOfCredits =>
      'Включённое использование Casama Cloud на этот месяц закончилось.';

  @override
  String shCloudStopDailyCap(String time) {
    return 'Сегодняшний лимит Casama Cloud исчерпан. Он обновится в $time.';
  }

  @override
  String get shCloudStopDailyCapSoon =>
      'Сегодняшний лимит Casama Cloud исчерпан. Он обновится завтра.';

  @override
  String shCloudStopPlanRequired(String workspace) {
    return 'Для Casama Cloud нужен тариф в «$workspace».';
  }

  @override
  String shCloudStopPlanEnded(String workspace) {
    return 'Действие тарифа Casama Cloud в «$workspace» закончилось.';
  }

  @override
  String shCloudStopSeats(String workspace) {
    return 'Тариф в «$workspace» не покрывает всех, кто использует здесь Casama Cloud.';
  }

  @override
  String get shCloudStopMemberLimit =>
      'Вы достигли сегодняшнего лимита Casama Cloud на этом сервере.';

  @override
  String get shCloudStopMemberNotAllowed =>
      'Ваш администратор ещё не включил Casama Cloud для вас.';

  @override
  String get shCloudStopDisconnected =>
      'Casama Cloud был отключён от этого сервера.';

  @override
  String get shCloudStopUnreachable =>
      'Сейчас не удаётся связаться с Casama Cloud. Пробуем снова.';

  @override
  String get shCloudSeePlans => 'Посмотреть тарифы';

  @override
  String get shCloudRenew => 'Продлить';

  @override
  String get shCloudAskAdmin => 'Обратиться к администратору';

  @override
  String get shCloudAskAdminBody =>
      'Настраивать Casama Cloud может только администратор этого сервера. Обратитесь к нему; боты и сценарии продолжат работу сами, как только всё починится.';

  @override
  String get shCloudReconnect => 'Подключить снова';

  @override
  String get shCloudFallbackActive =>
      'Пока отвечает ваш собственный ключ — это указывается под каждым ответом.';

  @override
  String get shCloudUseOwnKeyTitle => 'Временно использовать свой ключ?';

  @override
  String get shCloudUseOwnKeyBody =>
      'Пока Casama Cloud не может отвечать, боты используют ваш собственный ключ — на каждом таком ответе есть пометка. Отключить можно в любой момент на этом экране.';

  @override
  String get shCloudAddKeyFirst =>
      'Сначала добавьте свой ключ на экране «Модели».';

  @override
  String get shCloudRoutinesWait =>
      'Сценарии подождут и продолжат работу сами, как только связь восстановится.';

  @override
  String shCloudMemoryCatchingUp(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Память догоняет: $doneString из $totalString';
  }

  @override
  String get shCloudMemoryCatchingUpHelp =>
      'Для записей памяти, которые ещё не переиндексированы, используется поиск по словам.';

  @override
  String shCloudMemberNotice(String workspace) {
    return 'Сообщения к модели теперь проходят через Casama Cloud, оплачивает «$workspace».';
  }

  @override
  String get shCloudGotIt => 'Понятно';

  @override
  String shCloudChipPaidBy(String workspace) {
    return 'Оплачивает «$workspace»';
  }

  @override
  String get shCloudPaidBy => 'Оплачивает';

  @override
  String get shCloudChangePayer => 'Изменить';

  @override
  String get shCloudChangeBots => 'Выбрать ботов';

  @override
  String get shCloudFallbackSection => 'Когда Casama Cloud не отвечает';

  @override
  String get shCloudTurnOff => 'Выключить';

  @override
  String get shCloudOffTitle => 'Выключить Casama Cloud?';

  @override
  String get shCloudOffBody =>
      'Эти боты вернутся к своему прежнему ключу, если он ещё работает, иначе — к ключу по умолчанию рабочего пространства. Больше ничего не изменится, и вы сможете снова включить Casama Cloud в любой момент.';

  @override
  String get shCloudOffBotsNone =>
      'Сейчас ни один бот не использует Casama Cloud.';

  @override
  String get shCloudOffDoneTitle => 'Casama Cloud выключен';

  @override
  String shCloudOffBackTo(String key) {
    return 'Назад к $key';
  }

  @override
  String get shCloudOffNeedsKey => 'Нужен ключ';

  @override
  String get shCloudAddKey => 'Добавить ключ';

  @override
  String get shCloudSignInAgain =>
      'Сессия Casama Cloud завершилась. Войдите снова, чтобы продолжить.';

  @override
  String get cloudAccountSection => 'Аккаунт Casama Cloud';

  @override
  String cloudAccountRow(String email) {
    return 'Вы вошли как $email';
  }

  @override
  String get cloudAccountRowHelp =>
      'Используется для лицензии этого сервера и моделей Casama Cloud';

  @override
  String get cloudAccountSignOut => 'Выйти из Casama Cloud';

  @override
  String get cloudAccountSignOutBody =>
      'Это устройство забудет ваш вход в Casama Cloud. Сервер, его лицензия и модели Casama Cloud продолжат работать.';

  @override
  String get cloudAccountDelete => 'Удалить аккаунт Casama Cloud';

  @override
  String get cloudAccountDeleteHelp =>
      'Удаляет ваш аккаунт в Casama Cloud. Этот сервер и его данные останутся.';

  @override
  String cloudAccountDeleteConfirm(String email) {
    return 'Введите $email, чтобы удалить ваш аккаунт Casama Cloud. Облачные рабочие пространства, принадлежащие только вам, удалятся вместе с ним, а модели Casama Cloud остановятся на серверах, которые они оплачивают. Тариф, купленный в веб-версии, отменяется автоматически. Тариф, купленный в App Store или Google Play, не отменяется — отмените его в соответствующем магазине.';
  }

  @override
  String cloudAccountDeleted(String date) {
    return 'Ваш аккаунт Casama Cloud удалён. Его данные будут окончательно стёрты $date.';
  }

  @override
  String get wsMoveSettingsToCloud => 'Перенести в Casama Cloud';

  @override
  String get wsMoveSettingsToServer => 'Перенести на свой сервер';

  @override
  String get wsMoveSettingsHelp =>
      'Перенесите ботов, чаты, память и файлы этого рабочего пространства на другой сервер';

  @override
  String get wsMoveTitle => 'Перенести рабочее пространство';

  @override
  String get wsMoveIntro =>
      'Переезжает всё: боты, чаты, память, сценарии, файлы и компьютеры. После переезда эта копия останется доступной только для чтения и перестанет работать.';

  @override
  String get wsMoveCloudOption => 'Перенести в Casama Cloud';

  @override
  String get wsMoveCloudOptionHelp =>
      'Войдите со своим аккаунтом Casama и выберите, куда перенести.';

  @override
  String get wsMoveServerOption => 'Перенести на свой сервер';

  @override
  String get wsMoveServerOptionHelp =>
      'На том сервере откройте Настройки › Перенести рабочее пространство сюда и скопируйте код переноса.';

  @override
  String get wsMoveInstallServer => 'Установить сервер Casama';

  @override
  String get wsMoveInstallServerHelp =>
      'Ещё нет сервера? Сначала запустите его на этом компьютере.';

  @override
  String get wsMoveReceiveOption => 'Перенести рабочее пространство сюда';

  @override
  String get wsMoveReceiveOptionHelp =>
      'Получите код переноса для этого рабочего пространства, чтобы ввести его на сервере, где сейчас находится нужное пространство.';

  @override
  String get wsMoveOwnerOnly =>
      'Перенести рабочее пространство может только его владелец.';

  @override
  String get wsMoveCloudPickTitle => 'Куда перенести?';

  @override
  String get wsMoveCloudNew => 'Новое рабочее пространство';

  @override
  String wsMoveCloudNewHelp(String name) {
    return 'Создаётся пустым в Casama Cloud под названием «$name».';
  }

  @override
  String get wsMoveCloudExistingHelp =>
      'Перенесённые элементы размещаются рядом с существующими. Совпадающие названия получают суффикс «(moved)».';

  @override
  String get wsMoveServerTitle => 'Перенести на свой сервер';

  @override
  String get wsMoveServerAddress => 'Адрес сервера';

  @override
  String get wsMoveServerCode => 'Код переноса';

  @override
  String get wsMoveCheckButton => 'Проверить';

  @override
  String get wsMoveReceiveTitle => 'Перенести рабочее пространство сюда';

  @override
  String wsMoveReceiveBody(String time, String name) {
    return 'На сервере, где сейчас находится рабочее пространство, откройте Настройки › Перенести на свой сервер и введите этот адрес и код. Код действует один раз до $time и переносит всё в «$name».';
  }

  @override
  String get wsMoveReceiveAddress => 'Адрес этого сервера';

  @override
  String get wsMoveReceiveCode => 'Код переноса';

  @override
  String get wsMoveCopy => 'Копировать';

  @override
  String get wsMoveCopied => 'Скопировано';

  @override
  String get wsMoveCheckTitle => 'Готово к переносу';

  @override
  String wsMoveCheckTo(String name) {
    return 'В «$name»';
  }

  @override
  String wsMoveCheckSize(String size, int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString минуты',
      many: '$minutesString минут',
      few: '$minutesString минуты',
      one: '$minutesString минута',
    );
    return 'Для копирования: $size, примерно $_temp0';
  }

  @override
  String wsMoveCheckPause(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString минуты',
      many: '$minutesString минут',
      few: '$minutesString минуты',
      one: '$minutesString минуту',
    );
    return 'Ближе к концу боты остановятся примерно на $_temp0, затем продолжат там.';
  }

  @override
  String get wsMoveCheckLongPause =>
      'Это долгая пауза. Выберите спокойное время.';

  @override
  String get wsMoveCheckComes => 'Что переносится';

  @override
  String wsMoveCountBots(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString бота',
      many: '$nString ботов',
      few: '$nString бота',
      one: '$nString бот',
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
      other: '$nString чата',
      many: '$nString чатов',
      few: '$nString чата',
      one: '$nString чат',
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
      other: '$nString записи памяти',
      many: '$nString записей памяти',
      few: '$nString записи памяти',
      one: '$nString запись памяти',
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
      other: '$nString сценария',
      many: '$nString сценариев',
      few: '$nString сценария',
      one: '$nString сценарий',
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
      other: '$nString файла',
      many: '$nString файлов',
      few: '$nString файла',
      one: '$nString файл',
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
      other: '$nString компьютера',
      many: '$nString компьютеров',
      few: '$nString компьютера',
      one: '$nString компьютер',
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
      other: '$nString человека',
      many: '$nString человек',
      few: '$nString человека',
      one: '$nString человек',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveCheckAfter => 'Что нужно сделать потом';

  @override
  String wsMoveReconnect(String names) {
    return 'Войдите заново в эти приложения на новом месте: $names';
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
      other: '$nString человека получат',
      many: '$nString человек получат',
      few: '$nString человека получат',
      one: '$nString человек получит',
    );
    return '$_temp0 приглашение на почту';
  }

  @override
  String chatMovedAuthorInvited(String name) {
    return '$name (приглашён)';
  }

  @override
  String get wsMoveChatgptPlans =>
      'Тарифы ChatGPT остаются на старом месте. Войдите в ChatGPT там заново.';

  @override
  String wsMoveComputersNote(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString компьютера запустятся',
      many: '$nString компьютеров запустятся',
      few: '$nString компьютера запустятся',
      one: '$nString компьютер запустится',
    );
    return '$_temp0 там заново, с восстановленной домашней папкой.';
  }

  @override
  String get wsMoveResetNote =>
      'Одобрения, полный доступ и доступ к устройству начнутся со значений по умолчанию нового сервера.';

  @override
  String get wsMoveBringKeys => 'Перенести мои ключи';

  @override
  String wsMoveBringKeysHelp(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString ключа переносятся',
      many: '$nString ключей переносятся',
      few: '$nString ключа переносятся',
      one: '$nString ключ переносится',
    );
    String _temp1 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'их',
      many: 'их',
      few: 'их',
      one: 'его',
    );
    return '$_temp0 в запечатанном виде, чтобы прочитать $_temp1 мог только новый сервер.';
  }

  @override
  String get wsMoveNoKeysHelp =>
      'Ключи моделей и мессенджеров нужно будет добавить там заново.';

  @override
  String get wsMoveDoesntFit =>
      'Это рабочее пространство не помещается в тамошний тариф';

  @override
  String wsMoveNeedsPlan(String plan) {
    return 'Подходит $plan. Выберите его в Casama Cloud и проверьте снова.';
  }

  @override
  String wsMoveOverLine(String what, String have, String limit) {
    return '$what: $have из $limit';
  }

  @override
  String get wsMoveOverPeople => 'Люди';

  @override
  String get wsMoveOverBots => 'Боты';

  @override
  String get wsMoveOverComputers => 'Компьютеры';

  @override
  String get wsMoveOverStorage => 'Хранилище';

  @override
  String get wsMoveUpdateSource =>
      'Сначала обновите этот сервер. Он старше того, куда вы переносите.';

  @override
  String get wsMoveUpdateTarget =>
      'Сервер, куда вы переносите, нужно сначала обновить.';

  @override
  String get wsMoveStart => 'Начать перенос';

  @override
  String get wsMoveCheckAgain => 'Проверить снова';

  @override
  String get wsMoveProgressTitle => 'Перенос';

  @override
  String get wsMoveStepStarting => 'Подготовка';

  @override
  String get wsMoveStepCopying =>
      'Копируем файлы, пока всё продолжает работать';

  @override
  String get wsMoveStepPausing =>
      'Приостанавливаем ботов, чтобы скопировать последние изменения';

  @override
  String get wsMoveStepFinishing => 'Отправляем чаты, память и настройки';

  @override
  String get wsMoveStepImporting => 'Новый сервер принимает данные';

  @override
  String wsMoveProgressBytes(String done, String total) {
    return '$done из $total';
  }

  @override
  String get wsMoveProgressLeave =>
      'Можете закрыть приложение. Перенос продолжится, а по завершении придёт уведомление.';

  @override
  String get wsMoveFailedTitle => 'Перенос остановлен';

  @override
  String get wsMoveFailedBody =>
      'Здесь ничего не изменилось: это рабочее пространство продолжает работать.';

  @override
  String get wsMoveTryAgain => 'Повторить';

  @override
  String get wsMoveNewCodeNeeded =>
      'Чтобы попробовать ещё раз, получите новый код переноса.';

  @override
  String get wsMoveDoneTitle => 'Перенесено';

  @override
  String wsMoveDoneBody(String server) {
    return 'Всё доставлено на $server.';
  }

  @override
  String get wsMoveDoneNeeds => 'Там потребуется кое-что сделать:';

  @override
  String get wsMoveOpenThere => 'Открыть там';

  @override
  String wsMoveAfterReconnect(String name) {
    return 'Войдите в $name снова';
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
      other: '$nString человека получили',
      many: '$nString человек получили',
      few: '$nString человека получили',
      one: '$nString человек получил',
    );
    return '$_temp0 приглашение по почте';
  }

  @override
  String wsMoveAfterChatApp(String name) {
    return 'Переподключите $name';
  }

  @override
  String wsMoveAfterWebhook(String name) {
    return 'Укажите новый адрес вебхука у отправителя «$name»';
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
      other: '$nString дня',
      many: '$nString дней',
      few: '$nString дней',
      one: '$nString дня',
    );
    return 'Вебхуки, всё ещё приходящие сюда, пересылаются в течение $_temp0.';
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
      other: '$nString бота',
      many: '$nString ботов',
      few: '$nString ботов',
      one: '$nString бота',
    );
    return 'Проверьте одобрения для $_temp0';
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
      other: '$nString бота',
      many: '$nString ботов',
      few: '$nString ботов',
      one: '$nString бота',
    );
    return 'Подключите модели Casama Cloud в настройках или выберите другую модель для $_temp0';
  }

  @override
  String get wsMoveAfterKeys => 'Добавьте туда свои ключи моделей';

  @override
  String wsMoveAfterRenamed(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString элемента переименованы с суффиксом «(moved)»',
      many: '$nString элементов переименованы с суффиксом «(moved)»',
      few: '$nString элемента переименованы с суффиксом «(moved)»',
      one: '$nString элемент переименован с суффиксом «(moved)»',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveAfterReindex =>
      'Поиск по памяти обновится через несколько минут.';

  @override
  String get wsMoveAfterNothing => 'Больше делать ничего не нужно.';

  @override
  String get wsMoveSubTitle => 'Ваши подписки';

  @override
  String get wsMoveSubToCloud =>
      'Боты в Casama Cloud работают по вашему тарифу Cloud. Если вы оплачивали лицензию «Бизнес» для этого сервера, отмените её, когда она перестанет быть нужна.';

  @override
  String get wsMoveSubFromCloud =>
      'Ваш тариф Casama Cloud продолжает продлеваться. Отмените его, когда обоснуетесь на собственном сервере.';

  @override
  String get wsMoveSubManage => 'Управление тарифом';

  @override
  String get wsMovedTitle => 'Это рабочее пространство перенесено';

  @override
  String get wsMovedBodyCloud =>
      'Теперь оно в Casama Cloud. Войдите туда, чтобы продолжить. Эта копия доступна только для чтения.';

  @override
  String wsMovedBodyServer(String host) {
    return 'Теперь оно на $host. Войдите туда, чтобы продолжить. Эта копия доступна только для чтения.';
  }

  @override
  String get wsMovedSignInCloud => 'Войти в Casama Cloud';

  @override
  String wsMovedOpenServer(String host) {
    return 'Открыть $host';
  }

  @override
  String get wsMovedViewOld => 'Посмотреть старую копию';

  @override
  String get languageDevice => 'Язык устройства';

  @override
  String get shortcutQuickAsk => 'Быстрый вопрос';

  @override
  String shortcutAskBot(String name) {
    return 'Спросить $name';
  }

  @override
  String shortcutRunRoutine(String name) {
    return 'Запустить $name';
  }

  @override
  String get settingsWordsWorkspace =>
      'рабочее пространство переключить сменить команда организация роль workspace switch change team organization org role';

  @override
  String get settingsWordsAboutYou =>
      'профиль имя фото аватар местоимения обо мне стиль ответов факты память profile name photo picture avatar pronouns about me reply style facts memory';

  @override
  String get settingsWordsPeople =>
      'участники пригласить команда пользователи администраторы роли ссылка код приглашения зарегистрироваться удалить members invite team users admins roles link code join remove';

  @override
  String get settingsWordsWorkspaceSettings =>
      'рабочее пространство название иконка логотип шифрование память платежи карта менеджеры паролей бот к боту расширение chrome галерея полный доступ разрешения одобрения спрашивать обход workspace name icon logo encryption memory payments stripe card password managers chrome extension gallery full access permissions approvals ask bypass';

  @override
  String get settingsWordsSettingsDomains =>
      'домен веб-сайт свой dns купить подключить сайты domain website custom dns buy connect sites';

  @override
  String get settingsWordsUsage =>
      'стоимость расходы траты деньги кредиты токены лимиты cost spend spending money credits tokens limits';

  @override
  String get settingsWordsBilling =>
      'тариф подписка улучшить тариф перейти на pro plus max оплата счёт карта цены plan subscription upgrade pro plus max payment invoice card pricing';

  @override
  String get settingsWordsInviteFriends =>
      'реферал приглашение бонус награда поделиться кредиты referral credit reward share';

  @override
  String get settingsWordsAdminConsole =>
      'консоль администратора админка admin console';

  @override
  String get settingsWordsAppearance =>
      'тема тёмная светлая ночной режим цвета шрифты размер текста фон обои стиль эффекты движение анимации тактильный отклик вибрация трекпад theme dark mode light night colors fonts font text size background wallpaper look style effects motion animations haptics vibration feedback trackpad';

  @override
  String get settingsWordsQuietHours =>
      'не беспокоить без звука тишина уведомления расписание тихие часы do not disturb dnd sleep mute silence notifications schedule';

  @override
  String get settingsWordsPushPrefsTitle =>
      'уведомления пуши оповещения ответы звуки notifications push alerts replies sounds';

  @override
  String get settingsWordsCallFullScreenTitle =>
      'звонки телефон звонит экран блокировки на весь экран входящий ответить calls phone ring ringing lock screen full screen incoming answer';

  @override
  String get settingsWordsEmailTips =>
      'почта email рассылка советы новости отписаться newsletter tips news unsubscribe';

  @override
  String get settingsWordsGalleryDigestEmails =>
      'почта email галерея дайджест подборка на месяц gallery digest monthly picks';

  @override
  String get settingsWordsNewsletterTitle =>
      'почта email рассылка ежемесячные новости обновления оформить подписку подписаться отписаться newsletter monthly news updates subscribe unsubscribe';

  @override
  String get settingsWordsWakeWord =>
      'голос привет без рук микрофон слушать voice hey hands free microphone mic listen';

  @override
  String get settingsWordsShowBotSteps =>
      'шаги инструменты подробности прогресс steps tools details progress';

  @override
  String get settingsWordsShowReplyUsage =>
      'стоимость токены цена использование за ответ cost tokens price usage per reply';

  @override
  String get settingsWordsCheckForUpdates =>
      'обновление обновления версия улучшить тариф скачать автоматически update updates version upgrade download automatic';

  @override
  String get settingsWordsOpenAtLogin =>
      'автозапуск запуск вход загрузка системы запускать автоматически startup launch login boot start automatically';

  @override
  String get settingsWordsIslandStartElsewhere =>
      'live activities dynamic island экран блокировки другие устройства lock screen other devices';

  @override
  String get settingsWordsShowBotsInNotch =>
      'вырез челка строка меню dynamic island notch menu bar';

  @override
  String get settingsWordsNotchOnHover =>
      'вырез наведение мышь notch hover mouse';

  @override
  String get settingsWordsLanguage =>
      'язык локаль английский перевод русский language locale english translation';

  @override
  String get settingsWordsIntegrations =>
      'приложения подключить подключения gmail google slack календарь плагины инструменты mcp apps connect connections calendar plugins tools';

  @override
  String get settingsWordsSkills =>
      'навыки каталог способности инструкции skills catalog abilities instructions';

  @override
  String get settingsWordsCasamaLink =>
      'удалённый доступ адрес туннель свой сервер телефон remote access address tunnel self host phone';

  @override
  String get settingsWordsServiceKeys =>
      'api ключи поиск карты данные api keys search maps data';

  @override
  String get settingsWordsModelsTitle =>
      'api ключи openai anthropic openrouter gemini модели провайдеры ollama локальные модели api keys models providers local';

  @override
  String get settingsWordsModelKeys =>
      'api ключи openai anthropic openrouter gemini модели провайдеры ollama локальные модели api keys models providers local';

  @override
  String get settingsWordsAccount =>
      'почта email сменить email пароль выйти везде вход change password sign out everywhere login';

  @override
  String get settingsWordsTwoStepSignIn =>
      '2fa mfa двухфакторная аутентификация аутентификатор totp otp код безопасности two factor authenticator security code';

  @override
  String get settingsWordsPairDevice =>
      'qr код сканировать вход привязать телефон другое устройство code scan sign in pair phone another device';

  @override
  String get settingsWordsOtherDevices =>
      'скачать приложения устройства часы компьютер расширение веб компаньон download apps devices watch desktop extension web companion';

  @override
  String get settingsWordsPasskeys =>
      'ключ доступа face id touch id отпечаток биометрия passkey fingerprint biometric';

  @override
  String get settingsWordsWidgetsTitle =>
      'виджеты экран домой экран блокировки пункты управления быстрый доступ закрепить ярлык widgets home screen lock control center glance pin shortcut';

  @override
  String get settingsWordsCardsSettingsTitle =>
      'карточки погода единицы цельсий фаренгейт домашний город местоположение валюта акции красный зелёный источники данных cards weather units celsius fahrenheit home city location currency stocks red green data sources';

  @override
  String get settingsWordsAppLock =>
      'блокировка приложения пин код пароль face id touch id отпечаток биометрия windows hello скриншоты приватность экран блокировки app lock pin passcode fingerprint biometric screenshots privacy lock screen';

  @override
  String get settingsWordsPrivacy =>
      'данные экспорт скачать удалить аккаунт аналитика отслеживание история хранение заблокированные пользователи блокировка data export download delete account analytics tracking history retention blocked people block';

  @override
  String get settingsWordsSecrets =>
      'секреты пароли учётные данные хранилище переменные окружения secrets passwords credentials vault environment variables';

  @override
  String get settingsWordsComputers =>
      'компьютеры машины docker песочница рабочий стол computers machines sandbox desktop';

  @override
  String get settingsWordsDeviceConnections =>
      'устройства геолокация здоровье места папки отслеживаемые приложения браузеры расширение chrome телефон разрешения devices location health places folders watched apps browsers extension phone permissions';

  @override
  String get settingsWordsUseThisComputer =>
      'компаньон этот компьютер mac локальные файлы companion this computer local files';

  @override
  String get settingsWordsHelpAndSupport =>
      'помощь справка поддержка контакты тикет баг репорт отзыв документация сообщество github звезда открытый код discord идеи статус help support contact ticket bug report feedback docs community star open source ideas board status';

  @override
  String get settingsWordsSignOut => 'выйти выход log out logout sign out';

  @override
  String get notifDoIt => 'Сделать';

  @override
  String get notifNotNow => 'Не сейчас';

  @override
  String get notifAllow => 'Разрешить';

  @override
  String get notifDeny => 'Отклонить';

  @override
  String get notifApprove => 'Одобрить';

  @override
  String get notifReview => 'Проверить';

  @override
  String get notifReply => 'Ответить';

  @override
  String get notifSend => 'Отправить';

  @override
  String get notifReplyPlaceholder => 'Ответить…';

  @override
  String get notifChannelReplies => 'Ответы';

  @override
  String get notifChannelRepliesDescription =>
      'Когда бот ответил на ваш вопрос';

  @override
  String get notifChannelNeedsYou => 'Ждёт вас';

  @override
  String get notifChannelNeedsYouDescription =>
      'Одобрения, пароли и передача управления, которых ждут ваши боты';

  @override
  String get notifChannelRoutines => 'Сценарии и сводки';

  @override
  String get notifChannelRoutinesDescription =>
      'Результаты сценариев и утренняя сводка';

  @override
  String get notifChannelSuggestions => 'Предложения';

  @override
  String get notifChannelSuggestionsDescription =>
      'То, что ваши боты предлагают сделать для вас';

  @override
  String get notifChannelAccount => 'Аккаунт';

  @override
  String get notifChannelAccountDescription => 'Кредиты, проекты и ваш сервер';

  @override
  String get notifCallChannel => 'Звонки';

  @override
  String get notifCallLive => 'На звонке';

  @override
  String get notifCallMuted => 'Звук выключен';

  @override
  String get notifCallReconnecting => 'Повторное подключение';

  @override
  String get notifCallMute => 'Выкл. звук';

  @override
  String get notifCallUnmute => 'Вкл. звук';

  @override
  String get notifCallEnd => 'Завершить звонок';

  @override
  String get notifFromYourWatch => 'С ваших часов';

  @override
  String get notifLiveOpen => 'Открыть';

  @override
  String get notifLiveStop => 'Стоп';

  @override
  String get notifLiveReview => 'Проверить';

  @override
  String get notifLiveAllow => 'Разрешить';

  @override
  String get notifLiveDeny => 'Отклонить';

  @override
  String get notifLiveNeedsOk => 'Ждёт одобрения';

  @override
  String get notifLiveNeedsYou => 'Ждёт вас';

  @override
  String get notifLiveWorking => 'Работает';

  @override
  String get notifLiveTakeOver => 'Просит взять управление';

  @override
  String get notifLiveFinished => 'Готово';

  @override
  String get notifLiveProblem => 'Остановлен из-за проблемы';

  @override
  String get notifLiveBotWorking => 'Бот работает';

  @override
  String get notifLiveBotsAtWork => 'Боты в работе';

  @override
  String get notifLiveStepOne => '1 шаг';

  @override
  String notifLiveSteps(int count) {
    return 'Шагов: $count';
  }

  @override
  String get notifAlarmTitle => 'Будильник Casama';

  @override
  String get notifAlarmStop => 'Стоп';

  @override
  String get widgetIosNeedsYouDescription =>
      'Смотрите, какие боты ждут вашего ответа, и быстро отвечайте на простые запросы.';

  @override
  String get widgetIosBotDescription =>
      'Следите за тем, что сейчас делает один из ваших ботов.';

  @override
  String get widgetIosAskDescription =>
      'Задайте вопрос боту или начните звонок в одно касание, с идеями для старта.';

  @override
  String get widgetIosRoutinesDescription =>
      'Смотрите, что запустится дальше, и запускайте сценарий сразу.';

  @override
  String get widgetIosTodayDescription =>
      'Весь ваш день в одном месте: что ждёт вас, что дальше по расписанию и остаток кредитов.';

  @override
  String get widgetIosBriefDescription =>
      'Читайте, что ваш бот прислал вам сегодня утром.';

  @override
  String get widgetIosLibraryDescription =>
      'Открывайте то, что недавно создали ваши боты.';

  @override
  String get widgetIosTasksDescription =>
      'Следите за доской задач — на первом месте то, что ждёт вас.';

  @override
  String get widgetIosCreditsDescription =>
      'Проверяйте, сколько кредитов уже использовано.';

  @override
  String get widgetIosInlineDescription =>
      'Самое важное в одной строке прямо над часами.';

  @override
  String get widgetIosCanvasDescription =>
      'Показывайте то, что туда добавили боты: цитату, отсчёт, серию, список или картинку.';

  @override
  String get widgetMacNeedsYouDescription =>
      'Смотрите, какие боты ждут вашего ответа.';

  @override
  String get widgetMacRoutinesDescription => 'Смотрите, что запустится дальше.';

  @override
  String get widgetAskCasama => 'Спросить Casama';

  @override
  String get widgetControlAskDescription =>
      'Открыть «Быстрый вопрос» сразу с клавиатурой.';

  @override
  String get widgetTalkToBot => 'Позвонить боту';

  @override
  String widgetTalkToName(String name) {
    return 'Позвонить $name';
  }

  @override
  String get widgetControlTalkDescription =>
      'Начать голосовой звонок с выбранным ботом.';

  @override
  String get widgetRunRoutine => 'Запустить сценарий';

  @override
  String get widgetControlRunDescription =>
      'Запустить выбранный сценарий, не открывая Casama.';

  @override
  String widgetFallbackAskBot(String bot) {
    return 'Спросить $bot о чём угодно';
  }

  @override
  String get widgetFallbackBrief => 'Утренняя сводка';

  @override
  String widgetFallbackFinished(String bot, String title) {
    return '$bot завершил «$title»';
  }

  @override
  String widgetFallbackAsOf(String time) {
    return 'На $time';
  }

  @override
  String get widgetFallbackNothingNext => 'Ничего не запланировано';

  @override
  String widgetFallbackWantsTakeOver(String bot) {
    return '$bot просит взять управление';
  }

  @override
  String get widgetFallbackDay => 'день';

  @override
  String get widgetFallbackDays => 'дн.';

  @override
  String get widgetSampleVerse => 'Остановитесь и познайте, что Я — Бог.';

  @override
  String get widgetSampleVerseRef => 'Пс. 45:11';

  @override
  String get widgetSampleVerseShort =>
      'Остановитесь и познайте, что Я — Бог. · Пс. 45:11';

  @override
  String get widgetSampleVerseTiny => 'Остановитесь и познайте…';

  @override
  String get widgetSampleCanvasName => 'Стих дня';

  @override
  String get widgetSampleNeedFlights => 'Найти авиабилеты в Лиссабон';

  @override
  String get widgetSampleNeedDentist => 'Перенести стоматолога на пятницу?';

  @override
  String get widgetSampleBotText =>
      'Три письма ждут ответа, а счёт Acme просрочен на два дня.';

  @override
  String get widgetSampleStep => 'Читает ваши входящие';

  @override
  String get widgetSampleRoutineInbox => 'Разбор входящих';

  @override
  String get widgetSampleRoutineBrief => 'Утренняя сводка';

  @override
  String get widgetSampleRoutineWeekly => 'Еженедельный отчёт';

  @override
  String get widgetSampleWeekdays => 'По будням';

  @override
  String get widgetSampleEveryDay => 'Каждый день';

  @override
  String get widgetSampleFridays => 'По пятницам в 16:00';

  @override
  String get widgetSampleBrief =>
      'Три письма ждут ответа, а счёт Acme просрочен на два дня. С 15:00 дождь, так что выезжайте пораньше, чтобы успеть забрать к 16:30. Первая встреча в 10:00 с Даной.';

  @override
  String get widgetSamplePricing => 'Страница с тарифами за 4 квартал';

  @override
  String get widgetSampleLogoIdeas => 'Идеи логотипа';

  @override
  String get widgetSampleTripPlan => 'План поездки';

  @override
  String get widgetSampleLaunchPost => 'Написать черновик поста о запуске';

  @override
  String get widgetSampleStarterInbox => 'Сделай сводку по входящим';

  @override
  String get widgetSampleStarterFriday => 'Спланируй мою пятницу';

  @override
  String get widgetSampleWorking => 'Работает · 2:14';

  @override
  String get widgetSampleCreditsLeft => 'Осталось 5,70 \$';

  @override
  String get widgetSampleSpentToday => '0,80 \$ сегодня';

  @override
  String get widgetSampleMorning =>
      'Доброе утро. Сегодня две встречи, первая в 10:00 с командой дизайна. После 15:00 будет дождь — возьмите плащ. Ваш рейс в Лиссабон на пятницу подтверждён.';

  @override
  String get widgetSampleLisbonPlan => 'План поездки в Лиссабон';

  @override
  String get widgetSampleAgo => 'Milo · 2 ч назад';

  @override
  String get widgetSampleLaunchEmail => 'Подготовить письмо о запуске';

  @override
  String get widgetSampleInReviewBy => 'На проверке · Ada';

  @override
  String get widgetSampleNeedAndroid =>
      'Milo хочет поискать цены на билеты в Лиссабон';

  @override
  String get widgetSampleUpNextAt => 'Далее · 9:00';

  @override
  String get widgetSampleInMinutes => 'Ada · через 18 мин';

  @override
  String get widgetSampleDate => 'Среда, 18 ноября';

  @override
  String get widgetSampleNeedsCount => 'Ждёт вас · 1';

  @override
  String get widgetSampleSearchFlights => 'Найти цены на рейсы в Лиссабон';

  @override
  String get widgetSampleAskAda => 'Спросить Ada';

  @override
  String get widgetSampleAskMilo => 'Спросить Milo';

  @override
  String get widgetSamplePlanDay => '☀️ Спланируй мой день';

  @override
  String get widgetSampleWhatsNew => '✉️ Что нового во входящих?';

  @override
  String get widgetAndroidBotDescription =>
      'Следите за тем, что бот делает прямо сейчас';

  @override
  String get widgetAndroidTodayDescription =>
      'Держите весь свой день с ботами в одном месте';

  @override
  String get widgetAndroidBriefDescription =>
      'Читайте утреннюю сводку одним взглядом';

  @override
  String get widgetAndroidLibraryDescription =>
      'Открывайте то, что боты сделали недавно';

  @override
  String get widgetAndroidTasksDescription =>
      'Следите за состоянием вашей доски задач';

  @override
  String get widgetAndroidCreditsDescription =>
      'Проверяйте, сколько уже использовано';

  @override
  String get widgetAndroidCanvasDescription =>
      'Показывайте то, что туда добавили боты: от цитаты до отсчёта';

  @override
  String get widgetConfigBotTitle => 'Выберите бота';

  @override
  String get widgetConfigRoutinesTitle => 'Выберите сценарии';

  @override
  String get widgetConfigRoutinesHint =>
      'Выберите до четырёх — для запуска вручную';

  @override
  String get widgetConfigAutomatic => 'Автоматически';

  @override
  String get widgetConfigAutomaticHint =>
      'Ближайшие запуски среди всех ваших ботов';

  @override
  String get widgetConfigDone => 'Готово';

  @override
  String get widgetConfigSignedOutTitle => 'Пока нечего выбрать';

  @override
  String get widgetConfigSignedOut =>
      'Откройте Casama и войдите, затем выберите здесь.';

  @override
  String get widgetConfigCanvasTitle => 'Выберите холст';

  @override
  String get widgetConfigCanvasAutomaticHint =>
      'Тот, что бот обновил последним';

  @override
  String get widgetConfigCanvasNone =>
      'Холстов пока нет. Попросите бота что-нибудь сюда добавить.';

  @override
  String get iosUsageTracking =>
      'Если вы разрешите, Casama будет сообщать Meta об установке, регистрации или подписке после просмотра рекламы Casama в Facebook или Instagram, чтобы оценивать эффективность рекламы. Casama никогда не показывает рекламу и никогда не делится вашими чатами или файлами.';

  @override
  String get iosUsageContacts =>
      'Ваши боты смогут находить ваших знакомых только если вы включите «Контакты» в разделе «Подключения устройства».';

  @override
  String get iosUsagePhotoLibrary =>
      'Casama открывает вашу библиотеку фото, когда вы выбираете снимок для отправки боту или для профиля.';

  @override
  String get iosUsageLocationAlways =>
      'Сообщает ботам, когда вы приходите в сохранённые места или уходите из них, даже если Casama закрыт. Передаётся только название места и время — никогда не ваш маршрут.';

  @override
  String get iosUsageLocationWhenInUse =>
      'Сохраняйте места со своими названиями, например «Дом» или «Работа», чтобы боты напоминали, когда пора выходить на следующую встречу. Используется только если вы включите «Места» в разделе «Подключения устройства».';

  @override
  String get iosUsageCamera =>
      'Casama использует камеру, когда вы делаете фото для отправки боту или для профиля.';

  @override
  String get iosUsageCalendars =>
      'Ваши боты смогут отвечать на вопросы о расписании и добавлять события только если вы включите «Календарь» в разделе «Подключения устройства».';

  @override
  String get iosUsageSpeech =>
      'Когда сервис диктовки Casama недоступен, встроенное распознавание речи вашего устройства переводит сказанное в текст.';

  @override
  String get iosUsageAlarmKit =>
      'Ваши боты смогут ставить будильники и таймеры, которые звонят даже в беззвучном режиме, только если вы разрешите «Будильники» в разделе «Подключения устройства».';

  @override
  String get iosUsageHomeKit =>
      'Ваши боты смогут проверять и настраивать ваш дом в HomeKit, если вы разрешите «Дом» в разделе «Подключения устройства». Любое изменение сначала требует вашего одобрения.';

  @override
  String get iosUsageMicrophone =>
      'Casama использует микрофон для диктовки и звонков с вашими ботами. Только после вашего согласия ваш голос передаётся ИИ-провайдерам для ответа: Google Gemini — для звонков, OpenAI — для преобразования речи в текст.';

  @override
  String get iosUsageHealthUpdate =>
      'Casama только читает данные Apple Здоровья и никогда в них не записывает.';

  @override
  String get iosUsageFaceId =>
      'Casama использует Face ID для разблокировки при включённой блокировке приложения и для подтверждения рискованных действий.';

  @override
  String get iosUsageHealthShare =>
      'Ваши боты смогут видеть ежедневные сводки о сне, активности, тренировках и пульсе из Apple Здоровья только если вы включите «Apple Здоровье» в разделе «Подключения устройства». Casama никогда не записывает в Apple Здоровье и не использует эти данные для рекламы.';

  @override
  String get iosUsageWatchMicrophone =>
      'Casama записывает ваш голос, когда вы задаёте боту вопрос, и отправляет его на ваш сервер Casama, где ИИ-провайдер (OpenAI на Casama Cloud) преобразует речь в текст для вашего бота.';

  @override
  String get macUsageContacts =>
      'Ваши боты смогут находить ваших знакомых только если вы включите «Контакты» в разделе «Подключения устройства».';

  @override
  String get macUsageSpeech =>
      'Когда сервис диктовки Casama недоступен, встроенное распознавание речи вашего устройства переводит сказанное в текст.';

  @override
  String get macUsageMicrophone =>
      'Casama использует микрофон для диктовки и звонков с вашими ботами. Только после вашего согласия ваш голос передаётся ИИ-провайдерам для ответа: Google Gemini — для звонков, OpenAI — для преобразования речи в текст.';

  @override
  String get macUsageAppleEvents =>
      '«Быстрый вопрос» считывает заголовок активного окна и текущую вкладку браузера только при нажатии горячей клавиши.';

  @override
  String get nativeNameFileProvider => 'Компьютеры Casama';

  @override
  String get nativeNameNotifications => 'Уведомления Casama';

  @override
  String get nativeNameSafari => 'Casama для Safari';

  @override
  String get nativeNameAskCasama => 'Спросить Casama';

  @override
  String get nativeComputer => 'Компьютер';

  @override
  String get nativeSafariSignInIos =>
      'Откройте Casama на этом устройстве -> Настройки -> Войти на другом устройстве или вставьте ссылку для входа ниже.';

  @override
  String get nativeSafariSignInMac =>
      'Откройте Casama на этом Mac -> Настройки -> Войти на другом устройстве или вставьте ссылку для входа ниже.';

  @override
  String get linuxDesktopComment =>
      'Боты, которые выполняют задачи на каждом вашем экране';

  @override
  String get linuxDesktopKeywords =>
      'ИИ;помощник;бот;чат;AI;assistant;bot;chat;';

  @override
  String macMenuAbout(String appName) {
    return 'О программе $appName';
  }

  @override
  String get macMenuPreferences => 'Настройки…';

  @override
  String get macMenuServices => 'Службы';

  @override
  String macMenuHide(String appName) {
    return 'Скрыть $appName';
  }

  @override
  String get macMenuHideOthers => 'Скрыть остальные';

  @override
  String get macMenuShowAll => 'Показать все';

  @override
  String macMenuQuit(String appName) {
    return 'Завершить $appName';
  }

  @override
  String get macMenuEdit => 'Правка';

  @override
  String get macMenuUndo => 'Отменить';

  @override
  String get macMenuRedo => 'Повторить';

  @override
  String get macMenuCut => 'Вырезать';

  @override
  String get macMenuCopy => 'Скопировать';

  @override
  String get macMenuPaste => 'Вставить';

  @override
  String get macMenuPasteAndMatchStyle => 'Вставить и согласовать стиль';

  @override
  String get macMenuDelete => 'Удалить';

  @override
  String get macMenuSelectAll => 'Выбрать всё';

  @override
  String get macMenuFind => 'Найти';

  @override
  String get macMenuFindEllipsis => 'Найти…';

  @override
  String get macMenuFindAndReplace => 'Найти и заменить…';

  @override
  String get macMenuFindNext => 'Найти далее';

  @override
  String get macMenuFindPrevious => 'Найти ранее';

  @override
  String get macMenuUseSelectionForFind => 'Использовать выделенное для поиска';

  @override
  String get macMenuJumpToSelection => 'Перейти к выделенному';

  @override
  String get macMenuSpellingAndGrammar => 'Правописание и грамматика';

  @override
  String get macMenuSpelling => 'Правописание';

  @override
  String get macMenuShowSpelling => 'Показать правописание и грамматику';

  @override
  String get macMenuCheckDocumentNow => 'Проверить документ';

  @override
  String get macMenuCheckSpellingWhileTyping =>
      'Проверять правописание при вводе';

  @override
  String get macMenuCheckGrammar => 'Проверять грамматику и правописание';

  @override
  String get macMenuCorrectSpelling => 'Исправлять ошибки автоматически';

  @override
  String get macMenuSubstitutions => 'Замены';

  @override
  String get macMenuShowSubstitutions => 'Показать замены';

  @override
  String get macMenuSmartCopyPaste => 'Смарт-копирование/вставка';

  @override
  String get macMenuSmartQuotes => 'Смарт-кавычки';

  @override
  String get macMenuSmartDashes => 'Смарт-тире';

  @override
  String get macMenuSmartLinks => 'Смарт-ссылки';

  @override
  String get macMenuDataDetectors => 'Детекторы данных';

  @override
  String get macMenuTextReplacement => 'Замена текста';

  @override
  String get macMenuTransformations => 'Преобразования';

  @override
  String get macMenuMakeUpperCase => 'В верхний регистр';

  @override
  String get macMenuMakeLowerCase => 'В нижний регистр';

  @override
  String get macMenuCapitalize => 'С прописной буквы';

  @override
  String get macMenuSpeech => 'Речь';

  @override
  String get macMenuStartSpeaking => 'Начать чтение';

  @override
  String get macMenuStopSpeaking => 'Остановить чтение';

  @override
  String get macMenuView => 'Вид';

  @override
  String get macMenuEnterFullScreen => 'Перейти в полноэкранный режим';

  @override
  String get macMenuWindow => 'Окно';

  @override
  String get macMenuMinimize => 'Свернуть';

  @override
  String get macMenuZoom => 'Изменить масштаб';

  @override
  String get macMenuBringAllToFront => 'Все окна на передний план';

  @override
  String get macMenuHelp => 'Справка';

  @override
  String get macMenuCheckForUpdates => 'Проверить наличие обновлений…';

  @override
  String get macMenuSettings => 'Настройки…';

  @override
  String get macMenuFile => 'Файл';

  @override
  String get macMenuNewChat => 'Новый чат';

  @override
  String get macMenuNewBot => 'Новый бот…';

  @override
  String get macMenuQuickAsk => 'Быстрый вопрос';

  @override
  String get macMenuSearch => 'Поиск…';

  @override
  String get macMenuCloseWindow => 'Закрыть окно';

  @override
  String get macMenuGo => 'Переход';

  @override
  String get macMenuBots => 'Боты';

  @override
  String get macMenuInbox => 'Входящие';

  @override
  String get macMenuBoard => 'Доска';

  @override
  String get macMenuComputer => 'Компьютер';

  @override
  String get macMenuPages => 'Страницы';

  @override
  String get macMenuCasamaHelp => 'Справка Casama';

  @override
  String get macMenuSendFeedback => 'Отправить отзыв…';

  @override
  String get siriBot => 'Бот';

  @override
  String get siriRoutine => 'Сценарий';

  @override
  String get siriRoutines => 'Сценарии';

  @override
  String get siriCanvas => 'Холст';

  @override
  String get siriAutomatic => 'Автоматически';

  @override
  String get siriAutomaticSubtitle => 'Что бот обновил последним';

  @override
  String get siriChooseCanvas => 'Выбрать холст';

  @override
  String get siriChooseCanvasDescription =>
      'Показывает то, что бот обновил последним, или один выбранный холст.';

  @override
  String get siriChooseBot => 'Выбрать бота';

  @override
  String get siriChooseBotDescription => 'Выберите бота для этого виджета.';

  @override
  String get siriChooseRoutines => 'Выбрать сценарии';

  @override
  String get siriChooseRoutinesDescription =>
      'Показывает следующие запуски или до четырёх выбранных вами сценариев.';

  @override
  String get siriOpenCasama => 'Открыть Casama';

  @override
  String get siriWhere => 'Куда';

  @override
  String get siriTalkToBot => 'Позвонить боту';

  @override
  String get siriTalkToBotDescription =>
      'Начинает голосовой звонок с выбранным ботом.';

  @override
  String get siriRunRoutine => 'Запустить сценарий';

  @override
  String get siriRunRoutineControlDescription =>
      'Запускает выбранный сценарий без открытия Casama.';

  @override
  String get siriCallAction => 'Действие в звонке';

  @override
  String get siriAction => 'Действие';

  @override
  String get siriStopBot => 'Остановить бота';

  @override
  String get siriRun => 'Запуск';

  @override
  String get siriAnswerRequest => 'Ответить на запрос бота';

  @override
  String get siriRequest => 'Запрос';

  @override
  String get siriAllow => 'Разрешить';

  @override
  String get siriFromWidget => 'Из виджета';

  @override
  String get siriRunRoutineNow => 'Запустить сценарий сейчас';

  @override
  String get siriAcceptSuggestion => 'Выполнить предложение бота';

  @override
  String get siriSuggestion => 'Предложение';

  @override
  String get siriBotStatusDescription => 'Состояние бота и чем он занимается';

  @override
  String get siriNextRoutineDescription =>
      'Следующий сценарий и время его запуска';

  @override
  String get siriAskCasama => 'Спросить Casama';

  @override
  String get siriAskVoiceDescription => 'Спросить бота голосом';

  @override
  String get siriWhatWaiting => 'Что ждёт вашего одобрения';

  @override
  String get siriAsk => 'Спросить';

  @override
  String get siriShortNeedsYou => 'Ждёт вас';

  @override
  String get siriOpeningToFinish => 'Открываю Casama, чтобы завершить.';

  @override
  String get siriName => 'Имя';

  @override
  String get siriTitle => 'Название';

  @override
  String get siriChat => 'Чат';

  @override
  String get siriBotSubtitle =>
      'Бот в Casama — ИИ-коллега, с которым можно общаться';

  @override
  String siriRoutineSubtitle(String bot) {
    return 'Сценарий, который $bot запускает в Casama';
  }

  @override
  String siriChatSubtitle(String bot) {
    return 'Чат с $bot в Casama';
  }

  @override
  String get siriBotInCasama => 'Бот в Casama';

  @override
  String siriRoutineDot(String bot) {
    return 'Сценарий · $bot';
  }

  @override
  String siriChatWith(String bot) {
    return 'Чат с $bot';
  }

  @override
  String get siriKeywordBot => 'бот';

  @override
  String get siriKeywordRoutine => 'сценарий';

  @override
  String get siriKeywordChat => 'чат';

  @override
  String get siriAskBot => 'Спросить бота';

  @override
  String get siriAskBotDescription =>
      'Отправляет вопрос одному из ваших ботов Casama в новом чате и зачитывает ответ. Если бот не указан, отвечает последний бот, с которым вы общались.';

  @override
  String get siriCategoryBots => 'Боты';

  @override
  String get siriAskBotParamDescription =>
      'Какого бота спросить. Оставьте пустым для последнего бота.';

  @override
  String get siriQuestion => 'Вопрос';

  @override
  String get siriQuestionDescription => 'Что спросить у бота своими словами.';

  @override
  String get siriWhatShouldIAsk => 'Что спросить?';

  @override
  String siriSummaryAskBot(String bot, String question) {
    return 'Спросить $bot: $question';
  }

  @override
  String get siriRestOnScreen => 'Остальное — на экране.';

  @override
  String get siriRestOnScreenEllipsis => '… Остальное — на экране.';

  @override
  String get siriRunRoutineDescription =>
      'Запускает один из сценариев ваших ботов Casama прямо сейчас. Результат придёт в приложение и в уведомлении, как при обычном запуске.';

  @override
  String get siriRoutineParamDescription => 'Какой сценарий запустить сейчас.';

  @override
  String siriSummaryRun(String routine) {
    return 'Запустить «$routine»';
  }

  @override
  String get siriWhatNeedsMe => 'Что ждёт меня';

  @override
  String get siriWhatNeedsMeDescription =>
      'Сообщает, сколько всего в Casama ждёт вас: запросов бота на одобрение, передач управления или предложений. Ответьте на них в приложении.';

  @override
  String get siriOpenBot => 'Открыть бота';

  @override
  String get siriOpenBotDescription =>
      'Открывает ваш чат с одним из ботов Casama.';

  @override
  String get siriOpenBotPersonDescription => 'Открывает чат с ботом Casama.';

  @override
  String get siriOpenChat => 'Открыть чат';

  @override
  String get siriOpenChatDescription =>
      'Открывает один из ваших чатов с ботом Casama.';

  @override
  String get siriOpenRoutine => 'Открыть бота сценария';

  @override
  String get siriOpenRoutineDescription =>
      'Открывает бота, который запускает один из ваших сценариев Casama.';

  @override
  String get siriTalkDescription =>
      'Открывает голосовой режим с одним из ваших ботов Casama. Работает на кнопке действия.';

  @override
  String get siriAskGetReply => 'Спросить бота и получить ответ';

  @override
  String get siriAskGetReplyDescription =>
      'Отправляет вопрос боту Casama и возвращает текст ответа для использования в Быстрых командах.';

  @override
  String get siriGetLastReply => 'Получить последний ответ';

  @override
  String get siriGetLastReplyDescription =>
      'Возвращает текст последнего ответа из чата с ботом Casama.';

  @override
  String get siriStartComputer => 'Запустить компьютер';

  @override
  String get siriStartComputerDescription =>
      'Запускает компьютер Casama после подтверждения.';

  @override
  String get siriComputerName => 'Имя компьютера';

  @override
  String get siriYourComputer => 'ваш компьютер Casama';

  @override
  String siriStartConfirm(String computer) {
    return 'Запустить $computer?';
  }

  @override
  String get siriOpenToStartComputer =>
      'Откройте Casama, чтобы запустить компьютер.';

  @override
  String get siriFocusTitle => 'Настроить фильтр фокусирования Casama';

  @override
  String get siriFocusDescription =>
      'Показывать только выбранных ботов и при необходимости приостанавливать регулярные проверки, пока включено это фокусирование.';

  @override
  String get siriFocusBots => 'Какие боты показывать';

  @override
  String get siriFocusHold => 'Приостанавливать регулярные проверки';

  @override
  String get siriFocusShowOne => 'Показывать 1 бота';

  @override
  String siriFocusShowMany(int count) {
    return 'Показывать ботов: $count';
  }

  @override
  String get siriFocusHoldCheckIns => 'Проверки на паузе';

  @override
  String get siriFocusAllowCheckIns => 'Разрешить проверки';

  @override
  String get siriFocusAllBots => 'Все боты';

  @override
  String get siriFocusAllVisible => 'Показаны все боты';

  @override
  String get siriToolAsk => 'Спросить бота Casama';

  @override
  String get siriToolAskDescription =>
      'Задать вопрос одному из ботов Casama и вернуть ответ.';

  @override
  String get siriCategoryAssistants => 'Ассистенты';

  @override
  String get siriToolBotDescription => 'Какого бота Casama спросить.';

  @override
  String get siriToolQuestionDescription => 'Что спросить у бота.';

  @override
  String get siriToolRun => 'Запустить сценарий Casama';

  @override
  String get siriToolRunDescription =>
      'Запустить сохранённый сценарий Casama после подтверждения.';

  @override
  String get siriCategoryAutomation => 'Автоматизация';

  @override
  String get siriToolRoutineDescription => 'Какой сценарий запустить.';

  @override
  String siriRunWithConfirm(String routine, String bot) {
    return 'Запустить «$routine» с ботом $bot?';
  }

  @override
  String get siriToolNeeds => 'Что ждёт меня в Casama';

  @override
  String get siriToolNeedsDescription =>
      'Проверить, сколько одобрений, передач управления или предложений ждут в Casama.';

  @override
  String get siriOpenToCheck =>
      'Откройте Casama, чтобы посмотреть, что ждёт вас.';

  @override
  String get siriToolStop => 'Остановить бота Casama';

  @override
  String get siriToolStopDescription =>
      'Остановить бота, который сейчас выполняет задачу в Casama.';

  @override
  String get siriToolStopBotDescription => 'Какого бота остановить.';

  @override
  String siriStoppedBot(String bot) {
    return '$bot остановлен.';
  }

  @override
  String get siriToolCall => 'Позвонить боту Casama';

  @override
  String get siriToolCallDescription =>
      'Открыть Casama и начать голосовой звонок с выбранным ботом.';

  @override
  String get siriCategoryCommunication => 'Связь';

  @override
  String get siriToolCallBotDescription => 'Какому боту позвонить.';

  @override
  String siriCalling(String bot) {
    return 'Звоню $bot.';
  }

  @override
  String siriBotIn(String app) {
    return 'Бот в $app';
  }

  @override
  String get siriMe => 'Я';

  @override
  String get siriABot => 'бот';

  @override
  String get siriFavorited => 'В избранном';

  @override
  String siriSentTo(String bot) {
    return 'Отправлено $bot';
  }

  @override
  String get siriMessage => 'Сообщение';

  @override
  String get siriNone => 'Нет';

  @override
  String get siriErrorOneBot =>
      'Casama отправляет сообщения одному боту за раз. Какому боту?';

  @override
  String get siriErrorTextOnly =>
      'Siri может отправлять боту только текст. Файлы, фото и места добавляйте в Casama.';

  @override
  String get siriErrorNoBot => 'Не удалось найти этого бота в Casama.';

  @override
  String get siriWhatShouldISend => 'Что отправить?';

  @override
  String get siriAskCasamaBot => 'Спросить бота Casama';

  @override
  String siriAskName(String bot) {
    return 'Спросить $bot';
  }

  @override
  String get siriAskAboutThis => 'Спросить Casama об этом';

  @override
  String siriPhraseAsk(String app) {
    return 'Спросить $app';
  }

  @override
  String siriPhraseAskBotIn(String app) {
    return 'Спросить бота в $app';
  }

  @override
  String siriPhraseAskNamed(String bot, String app) {
    return 'Спросить $bot в $app';
  }

  @override
  String siriPhraseTalkIn(String app) {
    return 'Поговорить с ботом в $app';
  }

  @override
  String siriPhraseTalkNamed(String bot, String app) {
    return 'Поговорить с $bot в $app';
  }

  @override
  String siriPhraseRunIn(String app) {
    return 'Запустить сценарий в $app';
  }

  @override
  String siriPhraseRunNamed(String routine, String app) {
    return 'Запустить «$routine» в $app';
  }

  @override
  String siriPhraseNeedsIn(String app) {
    return 'Что ждёт меня в $app';
  }

  @override
  String siriPhraseWaitingIn(String app) {
    return 'Что ожидает в $app';
  }

  @override
  String siriPhraseAskSomething(String app) {
    return 'Спросить что-нибудь у $app';
  }

  @override
  String siriPhraseRunMy(String routine, String app) {
    return 'Запустить мой сценарий «$routine» в $app';
  }

  @override
  String get siriABotSubject => 'Бот';

  @override
  String siriBotNeedsOk(String bot) {
    return '$bot ждёт вашего одобрения.';
  }

  @override
  String siriBotNeedsTakeOver(String bot) {
    return '$bot просит вас взять управление.';
  }

  @override
  String siriBotHasSuggestion(String bot) {
    return 'У $bot есть предложение.';
  }

  @override
  String siriBotNeedsYouLine(String bot) {
    return '$bot ждёт вас.';
  }

  @override
  String get siriOneThingNeedsYou => 'Вас ждёт один запрос.';

  @override
  String siriCountThingsNeedYou(int count) {
    return 'Вас ждут запросов: $count.';
  }

  @override
  String get siriUnlockPhone => 'Разблокируйте телефон и попробуйте ещё раз.';

  @override
  String get siriGeminiOff =>
      'Gemini для Casama на этом телефоне выключен (Casama → Настройки → Конфиденциальность).';

  @override
  String get suggestionActionTurnOn => 'Включить';

  @override
  String suggestionActionRemindMe(String date) {
    return 'Напомнить $date';
  }

  @override
  String get suggestionActionPickTime => 'Выбрать время';

  @override
  String get suggestionActionPutAwayAll => 'Убрать все';

  @override
  String suggestionActionPutAwayAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Убрать $count идеи',
      many: 'Убрать все $count идей',
      few: 'Убрать $count идеи',
      one: 'Убрать $count идею',
    );
    return '$_temp0';
  }

  @override
  String get suggestionActionOpen => 'Открыть';

  @override
  String get suggestionActionGotIt => 'Понятно';

  @override
  String get suggestionActionLater => 'Позже';

  @override
  String get suggestionActionSomethingElse => 'Другой ответ';

  @override
  String get suggestionTurnedOn => 'Включено';

  @override
  String suggestionReminderSet(String date) {
    return 'Напоминание на $date';
  }

  @override
  String get suggestionSnoozed => 'Отложено на потом';

  @override
  String get suggestionSnoozedExpired => 'Убрано — отложено дважды';

  @override
  String suggestionPutAwayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Убраны $count идеи',
      many: 'Убрано $count идей',
      few: 'Убраны $count идеи',
      one: 'Убрана $count идея',
    );
    return '$_temp0';
  }

  @override
  String get suggestionUndo => 'Отменить';

  @override
  String get suggestionLaterTomorrow => 'Завтра утром';

  @override
  String get suggestionLaterEvening => 'Сегодня вечером';

  @override
  String get suggestionLaterNextWeek => 'На следующей неделе';

  @override
  String suggestionMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ждут ещё $count идеи',
      many: 'Ждут ещё $count идей',
      few: 'Ждут ещё $count идеи',
      one: 'Ждёт ещё $count идея',
    );
    return '$_temp0';
  }

  @override
  String botIdeasGrouped(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count идеи',
      many: '$name · $count идей',
      few: '$name · $count идеи',
      one: '$name · $count идея',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutine(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count результата сценария сегодня',
      many: '$name · $count результатов сценариев сегодня',
      few: '$name · $count результата сценария сегодня',
      one: '$name · $count результат сценария сегодня',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNotice(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count обновления сегодня',
      many: '$name · $count обновлений сегодня',
      few: '$name · $count обновления сегодня',
      one: '$name · $count обновление сегодня',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutinePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результата сценария сегодня',
      many: '$count результатов сценариев сегодня',
      few: '$count результата сценария сегодня',
      one: '$count результат сценария сегодня',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNoticePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count обновления сегодня',
      many: '$count обновлений сегодня',
      few: '$count обновления сегодня',
      one: '$count обновление сегодня',
    );
    return '$_temp0';
  }

  @override
  String briefSinceYesterday(String summary) {
    return 'Со вчерашнего дня: $summary';
  }

  @override
  String briefSincePages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count страницы',
      many: '$count страниц',
      few: '$count страницы',
      one: '$count страница',
    );
    return '$_temp0';
  }

  @override
  String briefSinceRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результата сценария',
      many: '$count результатов сценариев',
      few: '$count результата сценария',
      one: '$count результат сценария',
    );
    return '$_temp0';
  }

  @override
  String briefSinceUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count обновления',
      many: '$count обновлений',
      few: '$count обновления',
      one: '$count обновление',
    );
    return '$_temp0';
  }

  @override
  String get notifTurnOn => 'Включить';

  @override
  String get notifOpen => 'Открыть';

  @override
  String get notifGotIt => 'Понятно';

  @override
  String get notifRemindMe => 'Напомнить';

  @override
  String get notifLater => 'Позже';

  @override
  String get notifBrowserChannel => 'Задачи в браузере';

  @override
  String notifBrowserUsing(String bot) {
    return '$bot использует ваш браузер';
  }

  @override
  String notifBrowserUsingSite(String bot, String site) {
    return '$bot использует ваш браузер · $site';
  }

  @override
  String get notifBrowserPausedBattery => 'На паузе ради экономии заряда';

  @override
  String get notifBrowserPaused => 'Задача в браузере на паузе';

  @override
  String get notifBrowserCarryOn => 'Откройте Casama, чтобы продолжить.';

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
  String get watchTurnOn => 'Включить';

  @override
  String get watchGotIt => 'Понятно';

  @override
  String get watchRemindMe => 'Напомнить';

  @override
  String get watchLater => 'Позже';

  @override
  String get watchOpen => 'Открыть';

  @override
  String get costModeLabel => 'Вид расходов';

  @override
  String get costModePaid => 'Оплачено';

  @override
  String get costModeEstimated => 'Оценка';

  @override
  String get costPaid => 'Оплачено';

  @override
  String get costEstimatedTitle => 'Оценка';

  @override
  String get costMarginListPrices => 'Маржа по прайсу';

  @override
  String get costFreePlan => 'Бесплатный';

  @override
  String costFreePlanCalls(String count) {
    return 'Бесплатный · вызовов: $count';
  }

  @override
  String costCapUsage(String used, String limit, String unit) {
    return '$used / $limit $unit';
  }

  @override
  String get costShareOfOwnServers => 'Доля собственных серверов';

  @override
  String costIncludedCredit(String amount) {
    return 'Включено: $amount/мес';
  }

  @override
  String costAtListPrices(String amount) {
    return '$amount по прайсу';
  }

  @override
  String costEmptyPaidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'За эти $days дня ничего не оплачено',
      many: 'За эти $days дней ничего не оплачено',
      few: 'За эти $days дня ничего не оплачено',
      one: 'За этот $days день ничего не оплачено',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyPaidRange => 'За эти дни ничего не оплачено';

  @override
  String get costEmptyPaidFiltered => 'Нет оплат, подходящих под эти фильтры';

  @override
  String costSpokenPaid(String amount) {
    return 'оплачено $amount';
  }

  @override
  String costSpokenEstimated(String amount) {
    return 'оценка $amount';
  }

  @override
  String costSpendCardPaidSemantics(
    String paid,
    String charged,
    String margin,
  ) {
    return 'Расходы за последние 30 дней: оплачено $paid, списано $charged, маржа по прайсу $margin';
  }

  @override
  String get costTabConsumables => 'Расходуемые';

  @override
  String get costTabFixed => 'Фиксированные расходы';

  @override
  String get costSectionLabel => 'Тип расходов';

  @override
  String get costCurrencyLabel => 'Валюта';

  @override
  String get costCurrencyUsd => 'USD';

  @override
  String get costCurrencyPhp => 'PHP';

  @override
  String costFxRateNote(String rate, String date) {
    return 'Пересчитано из USD по курсу 1 USD = ₱$rate ($date).';
  }

  @override
  String costFxRateFallback(String rate) {
    return 'Пересчитано из USD по курсу 1 USD = ₱$rate (ориентировочный курс).';
  }

  @override
  String get costFixedMonthlyTotal => 'Всего за месяц';

  @override
  String get costFixedYearlyTotal => 'Всего за год';

  @override
  String get costFixedSubscriptions => 'Подписки';

  @override
  String get costFixedNextRenewal => 'Следующее продление';

  @override
  String get costFixedSummary => 'Регулярные подписки и продления';

  @override
  String get costFixedCycleMonthly => 'Ежемесячно';

  @override
  String get costFixedCycleQuarterly => 'Ежеквартально';

  @override
  String get costFixedCycleYearly => 'Ежегодно';

  @override
  String costFixedCycleMonths(int months) {
    return 'Каждые $months мес.';
  }

  @override
  String costFixedPerMonth(String amount) {
    return '$amount/мес';
  }

  @override
  String costFixedPerYear(String amount) {
    return '$amount/год';
  }

  @override
  String costFixedPerPeriod(String amount, int months) {
    return '$amount / $months мес.';
  }

  @override
  String costFixedRenewsOn(String date) {
    return 'Продление $date';
  }

  @override
  String get costFixedNoPrice => 'Цена не задана';

  @override
  String costFixedUnpricedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count без цены',
      many: '$count без цены',
      few: '$count без цены',
      one: '$count без цены',
    );
    return '$_temp0';
  }

  @override
  String get costFixedColService => 'Сервис';

  @override
  String get costFixedColPeriod => 'Расчётный период';

  @override
  String get costFixedColRenews => 'Следующее продление';

  @override
  String get costFixedColAmount => 'Сумма';

  @override
  String get costFixedEmpty =>
      'Фиксированные подписки ещё не настроены. Добавьте цены продления в разделе «Поставщики».';

  @override
  String get costFixedNote =>
      'Фиксированные подписки настраиваются в разделе «Поставщики» и учитываются отдельно от ежедневных расходуемых трат.';

  @override
  String get vendorBillingFree => 'Бесплатный';

  @override
  String get vendorBillingMetered => 'По факту';

  @override
  String get vendorBillingFreeHelp =>
      'Использование останавливается на лимите и считается как 0 \$ оплачено.';

  @override
  String get vendorBillingMeteredHelp =>
      'Использование оплачивается по зафиксированной стоимости.';

  @override
  String get vendorIncludedUsd => 'Включённый кредит в месяц (USD)';

  @override
  String get vendorIncludedUsdHelp =>
      'Использование до этой суммы в календарный месяц считается как 0 \$ оплачено.';

  @override
  String upgradePromptIncludedIn(String plan) {
    return 'Доступно на тарифе $plan и выше.';
  }

  @override
  String get upgradePromptBotsTitle => 'Нужно больше ботов?';

  @override
  String upgradePromptBotsBody(int count) {
    return 'Ваш текущий тариф включает до $count ботов. Улучшите тариф, чтобы создавать больше ботов для ваших проектов.';
  }

  @override
  String get upgradePromptComputersTitle =>
      'Нужен ещё один облачный компьютер?';

  @override
  String upgradePromptComputersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count облачного компьютера',
      many: '$count облачных компьютеров',
      few: '$count облачных компьютера',
      one: '$count облачный компьютер',
    );
    return 'Ваш текущий тариф включает $_temp0. Улучшите тариф, чтобы запускать больше компьютеров одновременно.';
  }

  @override
  String get upgradePromptProactiveTitle => 'Больше проактивных ботов';

  @override
  String upgradePromptProactiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count боту',
      many: '$count ботам',
      few: '$count ботам',
      one: '$count боту',
    );
    return 'Ваш текущий тариф позволяет $_temp0 делать регулярные проверки самостоятельно. Улучшите тариф, чтобы включить проверки для большего числа ботов.';
  }

  @override
  String get upgradePromptCheckinsTitle => 'Более частые проверки';

  @override
  String upgradePromptCheckinsBody(int hours) {
    return 'На вашем текущем тарифе проверки выполняются не чаще раза в $hours ч. Улучшите тариф для более частых проверок.';
  }

  @override
  String get upgradePromptDomainsTitle => 'Подключите свой домен';

  @override
  String get upgradePromptDomainsFreeBody =>
      'Подключите или купите собственный домен для ваших опубликованных сайтов.';

  @override
  String upgradePromptDomainsLimitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count своего домена',
      many: '$count своих доменов',
      few: '$count своих домена',
      one: '$count свой домен',
    );
    return 'Ваш текущий тариф включает $_temp0. Улучшите тариф, чтобы добавить больше доменов.';
  }

  @override
  String get upgradePromptEmailTitle => 'Больше адресов почты для ботов';

  @override
  String get upgradePromptEmailAddressBody =>
      'Вы достигли лимита адресов почты ботов для вашего тарифа. Улучшите тариф, чтобы дать большему числу ботов свои входящие.';

  @override
  String get upgradePromptEmailOutboundTitle => 'Писать новым адресатам';

  @override
  String get upgradePromptEmailOutboundBody =>
      'На тарифе «Бесплатный» боты могут отвечать на входящие письма. Улучшите тариф, чтобы разрешить ботам начинать новые переписки.';

  @override
  String get botEmailOutboundTitle => 'Отправлять новые письма';

  @override
  String get botEmailOutboundFreeSubtitle =>
      'На тарифе Бесплатный — только ответы. Улучшите тариф, чтобы писать новым людям';

  @override
  String get creditsLowSeePlans => 'Мало кредитов · Тарифы';

  @override
  String get paywallRolloverReassurance =>
      'Неиспользованные кредиты переносятся на следующий месяц. Отмена в любой момент.';

  @override
  String get payFeedbackTitle => 'Короткий вопрос';

  @override
  String get payFeedbackPrompt =>
      'Что сделало бы Casama достойной оплаты лично для вас?';

  @override
  String get payFeedbackHint =>
      'Функция, лимит или сценарий, за которые вы бы с радостью платили…';

  @override
  String get suggestBrowserLookup =>
      'Найди главные новости технологий за сегодня в браузере и перескажи 3 лучшие статьи.';

  @override
  String get suggestMorningBrief =>
      'Настрой мою утреннюю сводку на завтра на 8:00 с моими приоритетами и погодой.';

  @override
  String bundleCardTitle(String bot) {
    return 'План $bot';
  }

  @override
  String bundleCardSubtitle(String bot) {
    return 'Чтобы справиться самостоятельно, боту $bot нужно:';
  }

  @override
  String get bundleStillNeedsYou => 'Всё ещё нужно ваше участие:';

  @override
  String bundleNeverNote(String bot) {
    return '$bot никогда не сможет менять пароли, настройки двухфакторного входа или платить без спроса.';
  }

  @override
  String get bundleAllowedUntil => 'Разрешено до';

  @override
  String get bundleAllowAllAndStart => 'Разрешить всё и начать';

  @override
  String bundleAllowSelected(int count) {
    return 'Разрешить ($count) и начать';
  }

  @override
  String get bundleEditLimits => 'Изменить ограничения';

  @override
  String get bundleRecipientsHint =>
      'Получатели (адреса эл. почты через запятую)';

  @override
  String get bundleDomainsHint => 'Домены (через запятую, например acme.com)';

  @override
  String get bundleFixConnect => 'Подключить';

  @override
  String get bundleFixKeepAwake => 'Проверить компьютер';

  @override
  String get bundleFixPlans => 'Посмотреть тарифы';

  @override
  String bundleHoursOption(int hours) {
    return 'Через $hours ч';
  }

  @override
  String get bundleActiveSection => 'Временные разрешения';

  @override
  String bundleEndsAt(String time) {
    return 'Завершается в $time';
  }

  @override
  String get bundleEndNow => 'Завершить сейчас';

  @override
  String get bundleEndedNotice => 'Временные разрешения завершены';

  @override
  String bundleLimitOnlyTo(String list) {
    return 'только для $list';
  }

  @override
  String bundleLimitDomains(String list) {
    return 'на $list';
  }

  @override
  String bundleLimitFolders(String list) {
    return 'только в $list';
  }

  @override
  String get bundleFoldersHint =>
      'Папки (пути или ID папок Диска через запятую)';

  @override
  String bundleSummaryTitle(int done, int total) {
    return 'Выполнено самостоятельно: $done из $total шагов';
  }

  @override
  String get bundleSummaryNothingWaited =>
      'Ничего не потребовало вашего ожидания.';

  @override
  String get bundleSummaryWaitedHeader => 'Ожидало вас';

  @override
  String bundleSummaryShowAll(int count) {
    return 'Показать все ($count)';
  }

  @override
  String get bundleSummaryApproveFinish => 'Одобрить и завершить';

  @override
  String get bundleSummaryApproved => 'Одобрено. Завершаем.';

  @override
  String previewCouldNotExtract(String name) {
    return 'Не удалось извлечь $name';
  }

  @override
  String previewFilterFiles(int count) {
    return 'Фильтр по $count файлам…';
  }

  @override
  String previewArchiveSummary(int count, String size) {
    return 'Файлов: $count · $size';
  }

  @override
  String get previewNoFilesHere => 'Здесь нет файлов';

  @override
  String get previewGoToPage => 'Перейти к странице';

  @override
  String get previewCancel => 'Отмена';

  @override
  String get previewGo => 'Перейти';

  @override
  String get previewFindInDocument => 'Найти в документе…';

  @override
  String get previewPrevMatch => 'Предыдущее совпадение';

  @override
  String get previewNextMatch => 'Следующее совпадение';

  @override
  String get previewCloseSearch => 'Закрыть поиск';

  @override
  String get previewTocTooltip => 'Оглавление (T)';

  @override
  String get previewThumbnailsTooltip => 'Миниатюры страниц';

  @override
  String get previewSearchShortcutTooltip => 'Поиск (⌘F)';

  @override
  String get previewZoomOut => 'Уменьшить';

  @override
  String get previewZoomIn => 'Увеличить';

  @override
  String get previewNightPaper => 'Режим ночной бумаги';

  @override
  String get previewContents => 'Содержание';

  @override
  String get previewRotate90 => 'Повернуть на 90°';

  @override
  String get previewRotate => 'Повернуть';

  @override
  String get previewRendered => 'Просмотр';

  @override
  String get previewSource => 'Исходный код';

  @override
  String previewCodeLines(int count, String lang) {
    return 'Строк: $count$lang';
  }

  @override
  String get previewSearchCode => 'Поиск в коде';

  @override
  String get previewDisableWordWrap => 'Отключить перенос строк';

  @override
  String get previewEnableWordWrap => 'Включить перенос строк';

  @override
  String get previewCopyAll => 'Копировать всё';

  @override
  String get previewCopied => 'Скопировано';

  @override
  String previewCopiedItem(String item) {
    return 'Скопировано: $item';
  }

  @override
  String get previewFilterLines => 'Фильтр строк…';

  @override
  String get previewRows => 'Строки';

  @override
  String get previewSchema => 'Схема';

  @override
  String previewCouldNotOpenAttachment(String name) {
    return 'Не удалось открыть вложение $name';
  }

  @override
  String get previewMailFrom => 'От';

  @override
  String get previewMailTo => 'Кому';

  @override
  String get previewMailCc => 'Копия';

  @override
  String get previewMailDate => 'Дата';

  @override
  String get previewEmptyMessageBody => '(Пустое сообщение)';

  @override
  String previewEventNumber(int number) {
    return 'Событие $number';
  }

  @override
  String get previewStarts => 'Начало';

  @override
  String get previewEnds => 'Окончание';

  @override
  String get previewLocation => 'Место';

  @override
  String get previewOrganizer => 'Организатор';

  @override
  String get previewPhone => 'Телефон';

  @override
  String get previewEmail => 'Эл. почта';

  @override
  String get previewWeb => 'Сайт';

  @override
  String previewSearchTranscript(int count) {
    return 'Поиск в расшифровке (реплик: $count)…';
  }

  @override
  String get previewTranscriptCopied => 'Расшифровка скопирована';

  @override
  String get previewLineCopied => 'Строка скопирована';

  @override
  String get previewPause => 'Пауза';

  @override
  String get previewPlay => 'Воспроизвести';

  @override
  String get previewTypeSampleText => 'Введите текст для примера';

  @override
  String previewPxSize(int size) {
    return '$size px';
  }

  @override
  String get previewPreparingVideo => 'Подготовка предпросмотра видео…';

  @override
  String get previewPreparingAudio => 'Подготовка предпросмотра аудио…';

  @override
  String get previewVideoTruncatedNotice =>
      'Предпросмотр первых 5 мин (720p) — откройте или сохраните файл целиком';

  @override
  String previewMediaReady(String name, String size) {
    return '$name · $size предпросмотр готов';
  }

  @override
  String get previewPlayMp4 => 'Воспроизвести предпросмотр MP4';

  @override
  String get previewPlayMp3 => 'Воспроизвести предпросмотр MP3';

  @override
  String get previewTypeLabel => 'Тип';

  @override
  String get previewSizeLabel => 'Размер';

  @override
  String get previewCopy => 'Копировать';

  @override
  String previewLabelCopied(String label) {
    return 'Скопировано: $label';
  }

  @override
  String get previewPreparingPresentation => 'Подготовка презентации…';

  @override
  String get previewPrevSlide => 'Предыдущий слайд (←)';

  @override
  String get previewNextSlide => 'Следующий слайд (→)';

  @override
  String get previewFilmstrip => 'Лента слайдов (T)';

  @override
  String get previewSpeakerNotesTooltip => 'Заметки докладчика (N)';

  @override
  String get previewSlides => 'Слайды';

  @override
  String get previewAllPages => 'Все страницы';

  @override
  String previewSpeakerNotesTitle(int number) {
    return 'Заметки докладчика · Слайд $number';
  }

  @override
  String get previewCopyNotes => 'Копировать заметки';

  @override
  String get previewNotesCopied => 'Заметки скопированы';

  @override
  String get previewNoSpeakerNotes => 'На этом слайде нет заметок докладчика.';

  @override
  String previewSlideTitle(int number, String title) {
    return 'Слайд $number$title';
  }

  @override
  String get previewCouldNotOpenSpreadsheet => 'Не удалось открыть таблицу';

  @override
  String get previewReturnToGrid => 'Вернуться к интерактивной сетке';

  @override
  String get previewFilterRows => 'Фильтр строк…';

  @override
  String get previewCopyCell => 'Копировать ячейку';

  @override
  String get previewNoMatchingRows => 'Нет подходящих строк';

  @override
  String get previewEmptySheet => 'Пустой лист';

  @override
  String previewLoadMoreRows(int loaded, int total) {
    return 'Загрузить ещё строки ($loaded из $total)';
  }

  @override
  String previewSheetStatus(int rows, int cols) {
    return 'Строк: $rows · Столбцов: $cols';
  }

  @override
  String get previewGrid => 'Сетка';

  @override
  String get previewPrintPdf => 'Сохранить в PDF';

  @override
  String get previewSearchSheet => 'Поиск по листу (⌘F)';

  @override
  String get previewDiff => 'Отличия';

  @override
  String get previewRaw => 'Исходник';

  @override
  String get previewTree => 'Дерево';

  @override
  String get previewFilterKeys => 'Фильтр ключей…';

  @override
  String get previewNotebook => 'Блокнот';

  @override
  String get previewRawJson => 'Исходный JSON';

  @override
  String get previewCellCopied => 'Ячейка скопирована';

  @override
  String previewBackTo(String name) {
    return 'Назад к $name';
  }

  @override
  String get previewFullScreen => 'Во весь экран (F)';

  @override
  String get previewExitFullScreen => 'Выйти из полноэкранного режима (Esc)';

  @override
  String approvalAccountLabel(String account) {
    return 'Аккаунт: $account';
  }

  @override
  String get accountsSectionTitle => 'Аккаунты';

  @override
  String get botsWithAccessTitle => 'Боты с доступом';

  @override
  String get accountDefaultBadge => 'По умолчанию';

  @override
  String get accountRenameAction => 'Переименовать';

  @override
  String get accountSetDefaultAction => 'Назначить по умолчанию';

  @override
  String get accountRenameTitle => 'Переименовать аккаунт';

  @override
  String get accountLabelField => 'Метка аккаунта';

  @override
  String get accountLabelOptionalField => 'Метка аккаунта (необязательно)';

  @override
  String get accountLabelHint => 'Например: Работа, Личный, Команда';

  @override
  String addAnotherAppAccount(String app) {
    return 'Добавить ещё аккаунт $app';
  }

  @override
  String disconnectAccountTitle(String name) {
    return 'Отключить $name?';
  }

  @override
  String disconnectAccountBody(String sharedNote, String otherNote) {
    return 'Боты потеряют доступ к этому аккаунту.$sharedNote$otherNote';
  }

  @override
  String disconnectAllAccountsTitle(int count, String app) {
    return 'Отключить все $count аккаунтов $app?';
  }

  @override
  String disconnectAllAccountsBody(String app) {
    return 'Боты потеряют доступ ко всем подключённым аккаунтам $app.';
  }

  @override
  String disconnectAllAccountsButton(int count) {
    return 'Отключить все аккаунты ($count)';
  }

  @override
  String get noConnectedAccountsForApp =>
      'Нет подключённых аккаунтов для этого приложения.';

  @override
  String accountsSharedWithNote(String apps) {
    return 'Аккаунты здесь общие с $apps.';
  }

  @override
  String botAccountAccessHelp(String app, String bot) {
    return 'Выберите, какими аккаунтами $app может пользоваться $bot.';
  }

  @override
  String allAppAccountsToggle(String app) {
    return 'Все аккаунты $app';
  }

  @override
  String accountIdentityConnected(String identity) {
    return '$identity подключён';
  }

  @override
  String accountAlreadyConnectedMessage(String app) {
    return 'Аккаунт $app уже подключён.';
  }

  @override
  String get tryDifferentAccount => 'Попробовать другой аккаунт';

  @override
  String connectedCountBadge(int count) {
    return 'Подключено: $count';
  }

  @override
  String moreAccountsCount(int count) {
    return 'Ещё +$count';
  }

  @override
  String get identityConfirmBody =>
      'Это важное действие, поэтому Casama сначала уточняет у вас. Продолжайте, только если вы его запустили. Чтобы вместо этого вводить PIN-код, задайте его в разделе «Блокировка приложения».';

  @override
  String get identityConfirmTakeControlBody =>
      'Вы собираетесь управлять этим компьютером, включая открытые в браузере сайты и файлы. Продолжайте, только если действительно хотите этого. Чтобы вместо этого вводить PIN-код, задайте его в разделе «Блокировка приложения».';

  @override
  String get identityConfirmContinue => 'Продолжить';

  @override
  String get identityCheckTimedOut =>
      'Ничего не выполнено: время проверки истекло.';

  @override
  String get updateCheckChecking => 'Проверка обновлений…';

  @override
  String updateCheckUpToDate(String version) {
    return 'У вас актуальная версия Casama ($version).';
  }

  @override
  String get updateCheckFailed =>
      'Не удалось проверить обновления. Проверьте подключение и повторите попытку.';

  @override
  String get cardProductsView => 'Открыть';

  @override
  String cardProductsViewAt(String store) {
    return 'Открыть $store';
  }

  @override
  String connectedAccountNumbered(int n) {
    return 'Аккаунт $n';
  }

  @override
  String get fullAppNeeded =>
      'Нужно полное приложение для Linux (AppImage или tar.gz) с casama.ai';

  @override
  String get fullAppNeededShort => 'полное приложение';

  @override
  String get snapMicNotAllowed =>
      'Casama пока не может использовать микрофон. Разрешите доступ в «Центр приложений» → Casama → «Разрешения» или выполните: snap connect casama:audio-record';

  @override
  String get pinBot => 'Закрепить';

  @override
  String get unpinBot => 'Открепить';

  @override
  String get maxPinnedBots => 'Можно закрепить до 4 ботов.';

  @override
  String get navInbox => 'Входящие';

  @override
  String needsYouUpdatesSuffix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n обновлений',
      many: '$n обновлений',
      few: '$n обновления',
      one: '$n обновление',
    );
    return '· $_temp0';
  }

  @override
  String askBotPlaceholder(String name) {
    return 'Спросить $name';
  }

  @override
  String get mentionTip =>
      'Введите @, чтобы упомянуть другого бота или приложение';

  @override
  String get topicsSheetTitle => 'Темы';

  @override
  String get workingEllipsis => 'Работает…';

  @override
  String get settingsNotificationsTitle => 'Уведомления и письма';

  @override
  String get settingsNotificationsRow =>
      'Тихие часы, push-уведомления и письма на почту';

  @override
  String get settingsSecurityRow =>
      'Аккаунт, двухфакторный вход, ключи доступа и блокировка приложения';

  @override
  String get settingsAdvancedRow =>
      'Компьютеры, секреты, ключи, устройства и настройки чата';

  @override
  String get settingsAdvancedInfraSection => 'Инфраструктура и ключи';

  @override
  String get settingsAdvancedDevicesSection => 'Устройства и интерфейсы';

  @override
  String get settingsAdvancedChatSection => 'Чат и поведение приложения';

  @override
  String get settingsSandboxProviderTitle => 'Провайдер песочницы';

  @override
  String get settingsSandboxProviderRow =>
      'Выберите, где работают компьютеры ботов, или используйте свой API-ключ';

  @override
  String get reachabilityOfflineTitle => 'Нет связи с сервером';

  @override
  String get reachabilityDockerTitle => 'Docker не запущен';

  @override
  String get reachabilityReconnecting => 'Переподключение…';

  @override
  String get reachabilityBackOnline => 'Снова в сети';

  @override
  String get reachabilityOfflineHint => 'Автоматическая повторная попытка';

  @override
  String get reachabilityDockerHint =>
      'Откройте Docker, чтобы запустить сервер';

  @override
  String get reachabilityServerOfflineHint =>
      'Убедитесь, что компьютер с сервером не спит';

  @override
  String get reachabilityRetry => 'Повторить';

  @override
  String get liveTrayWaitingForYou => 'Ждёт вас';

  @override
  String get liveTrayThinking => 'Думает…';

  @override
  String liveTrayReplyHint(String name) {
    return 'Ответить $name…';
  }

  @override
  String get liveTrayStop => 'Остановить';

  @override
  String get liveTrayNoMessages => 'Сообщений пока нет';

  @override
  String get liveTrayExpand => 'Показать последние сообщения';

  @override
  String get liveTrayCollapse => 'Скрыть последние сообщения';

  @override
  String liveTrayOpening(String target) {
    return 'Открывает $target';
  }

  @override
  String liveTrayClicking(String target) {
    return 'Нажимает $target';
  }

  @override
  String get liveTrayTyping => 'Печатает…';

  @override
  String get liveTrayReadingPage => 'Читает страницу';

  @override
  String liveTrayPressing(String key) {
    return 'Нажимает $key';
  }

  @override
  String get liveTrayUsingDesktop => 'Использует рабочий стол';

  @override
  String get appBrowserModeAuto => 'Умный (рекомендуется)';

  @override
  String get appBrowserModeAutoHelp =>
      'Использует это устройство, когда вы за компьютером или сайту нужно ваше участие; использует компьютер бота для сценариев и фоновых задач.';

  @override
  String get sidePanelBrowser => 'Браузер';

  @override
  String get liveStatusWorking => 'Работает';

  @override
  String get liveStatusInControl => 'Вы управляете';

  @override
  String get liveStatusInteractive => 'Интерактивный';

  @override
  String get appBrowserRequestMobileSite => 'Мобильная версия сайта';

  @override
  String get appBrowserRequestDesktopSite => 'Полная версия сайта';

  @override
  String appBrowserRememberedFor(String host) {
    return 'Запомнено для $host';
  }

  @override
  String get appBrowserPageZoom => 'Масштаб страницы';

  @override
  String get appBrowserFindInPageItem => 'Найти на странице';

  @override
  String get appBrowserFindInPage => 'Найти на странице';

  @override
  String get appBrowserCopyLink => 'Копировать ссылку';

  @override
  String get appBrowserLinkCopied => 'Ссылка скопирована';

  @override
  String get appBrowserSharePage => 'Поделиться страницей';

  @override
  String get appBrowserOpenInSystemBrowser => 'Открыть в системном браузере';

  @override
  String appBrowserClearDataFor(String host) {
    return 'Очистить данные для $host…';
  }

  @override
  String appBrowserClearDataForTitle(String host) {
    return 'Очистить данные для $host';
  }

  @override
  String get appBrowserSettingsItem => 'Настройки браузера';

  @override
  String get appBrowserClearBrowserData => 'Очистить данные браузера';

  @override
  String get appBrowserClearCache => 'Очистить кэш';

  @override
  String get appBrowserClearCacheHelp =>
      'Обновляет устаревшие страницы, сохраняя ваш вход в аккаунты';

  @override
  String get appBrowserClearCookies => 'Очистить cookie и входы';

  @override
  String get appBrowserClearCookiesHelp => 'Выполняет выход со всех сайтов';

  @override
  String get appBrowserClearStorage => 'Очистить хранилище сайтов';

  @override
  String get appBrowserClearStorageHelp =>
      'Локальное хранилище, IndexedDB и service workers';

  @override
  String get appBrowserClearEverything => 'Очистить всё';

  @override
  String appBrowserClearEverythingHelp(String site) {
    return 'Кэш, cookie и хранилище для $site';
  }

  @override
  String get appBrowserOptions => 'Параметры браузера';

  @override
  String appBrowserExternalBlocked(String scheme) {
    return 'Заблокировано открытие внешнего приложения ($scheme://)';
  }

  @override
  String get appBrowserOpenAnyway => 'Открыть';

  @override
  String get appBrowserUserAgent => 'User-Agent';

  @override
  String get appBrowserCustomUserAgent => 'Свой User-Agent';

  @override
  String get appBrowserDefaultZoom => 'Масштаб страницы по умолчанию';

  @override
  String get appBrowserPageAppearance => 'Вид страницы';

  @override
  String get appBrowserFollowCasama => 'Как в Casama';

  @override
  String get appBrowserMediaAutoplay => 'Автовоспроизведение медиа';

  @override
  String get appBrowserAutoplayRequireTap => 'Требовать нажатие';

  @override
  String get appBrowserAutoplayAllowMuted => 'Разрешать без звука';

  @override
  String get appBrowserDisplayIdentity => 'Отображение и идентификация';

  @override
  String get appBrowserDefaultSitesHelp =>
      'По умолчанию для всех сайтов (можно также переключать для каждого сайта в меню браузера)';

  @override
  String get appBrowserPrivacyContent => 'Приватность и контент';

  @override
  String get appBrowserBlockExternal =>
      'Блокировать переходы во внешние приложения';

  @override
  String get appBrowserBlockExternalHelp =>
      'Не даёт сайтам перенаправлять из Casama в другие приложения';

  @override
  String get appBrowserBlockPopups => 'Блокировать всплывающие окна';

  @override
  String get appBrowserPopupsBlocked => 'Всплывающие окна заблокированы';

  @override
  String get appBrowserPopupsSameTab =>
      'Всплывающие окна открываются в той же вкладке';

  @override
  String get appBrowserJavaScript => 'JavaScript';

  @override
  String get appBrowserJavaScriptHelp =>
      'Нужен ботам для чтения страниц и работы с ними';

  @override
  String get appBrowserBlockThirdPartyCookies => 'Блокировать сторонние cookie';

  @override
  String get appBrowserBlockThirdPartyCookiesHelp =>
      'Ограничивает межсайтовое отслеживание';

  @override
  String get appBrowserSiteOverrides => 'Исключения для сайтов';

  @override
  String get appBrowserResetOverride => 'Сбросить исключение';

  @override
  String get sessionExpiredMessage =>
      'Сессия истекла или требует повторного входа.';

  @override
  String get outOfCreditsUnavailableTitle => 'Бесплатные кредиты недоступны';

  @override
  String get outOfCreditsUnavailableBody =>
      'Вы можете добавить свой ключ модели, улучшить тариф или обратиться в поддержку.';

  @override
  String get liveClearBrowserData => 'Очистить данные браузера…';

  @override
  String get liveGoToUrl => 'Перейти по URL';

  @override
  String get liveGoToUrlHelp => 'Открывает адрес в браузере на компьютере.';

  @override
  String get routineTriggerListening => 'Слушает';

  @override
  String get routineTriggerSettingUp => 'Настройка…';

  @override
  String get routineTriggerRemoving => 'Удаление';

  @override
  String get routineConditionLabel => 'Только когда… (необязательно)';

  @override
  String get routineConditionHintVip =>
      'Например: срочный баг у клиента или VIP-отправитель';

  @override
  String get routineConditionHintInvoice =>
      'Например: срочный баг у клиента или счёт свыше 500 \$';

  @override
  String get routineCooldown => 'Пауза между запусками';

  @override
  String get routineTestTesting => 'Проверка…';

  @override
  String get routineTestTrigger => 'Проверить триггер';

  @override
  String get routineTestMatched =>
      'Тестовое событие подошло — этот сценарий бы сработал.';

  @override
  String routineTestSkipped(String reason) {
    return 'Тестовое событие пропущено ($reason).';
  }

  @override
  String get routineRevealSecret => 'Показать секрет';

  @override
  String get routineSecretCopiedOnce =>
      'Секрет подписи скопирован в буфер обмена (показывается один раз).';

  @override
  String get routineRotateSecret => 'Обновить секрет';

  @override
  String get routineSecretRotated =>
      'Новый секрет подписи скопирован в буфер обмена.';

  @override
  String get routineRecentEvents => 'Недавние события';

  @override
  String get routineNoEvents => 'Событий пока нет.';

  @override
  String get routineNudgeEvent =>
      'Реагируйте мгновенно без пустых запусков — переключить на триггер по событию?';

  @override
  String get routineNudgeUse => 'Использовать событие';

  @override
  String get routineNoAppTriggers =>
      'Подключите приложение (Gmail, GitHub, Slack, Typeform, HubSpot…) в «Приложениях», чтобы запускать сценарии по событиям в реальном времени.';

  @override
  String get routineAppEvent => 'Событие приложения';

  @override
  String get routineDeviceEvent => 'Событие устройства';

  @override
  String get routineTargetPlace => 'Название места (например: Дом, Работа)';

  @override
  String get routineTargetApp => 'Название приложения';

  @override
  String get routineTargetFolder => 'Имя папки (например: Загрузки)';

  @override
  String get routineTargetSite => 'Домен сайта (например: github.com)';

  @override
  String get routineTargetGeneric => 'Цель';

  @override
  String get routineFilePattern =>
      'Шаблон файла (необязательно, например *.pdf)';

  @override
  String get routineWebhookFormat => 'Формат вебхука';

  @override
  String get routineWebhookStandard => 'Standard Webhooks (рекомендуется)';

  @override
  String get routineWebhookBearer => 'Bearer-токен';

  @override
  String get sandboxByoTitle => 'Подключите своего провайдера песочницы';

  @override
  String get sandboxByoHelp =>
      'Выберите, где работают новые компьютеры ботов. Компьютеры со своим API-ключом оплачиваются напрямую этому провайдеру и стоят 0 \$ по часам компьютера Casama.';

  @override
  String get sandboxByoDisabled =>
      'Использование собственных провайдеров песочницы сейчас отключено администратором этого сервера.';

  @override
  String get sandboxRunOn => 'Новые компьютеры работают на';

  @override
  String sandboxDefaultProvider(String provider) {
    return 'По умолчанию ($provider)';
  }

  @override
  String get sandboxHideManualKey => 'Скрыть поля для ручного ввода API-ключа';

  @override
  String sandboxConnectWithKey(String provider) {
    return 'Или подключитесь с помощью API-ключа $provider';
  }

  @override
  String get sandboxTestConnection => 'Проверить подключение';

  @override
  String get sandboxSavedKeep => 'Сохранено — оставьте пустым, чтобы не менять';

  @override
  String get sandboxAdminTitle => 'Провайдер песочницы (Компьютеры)';

  @override
  String get sandboxAdminAllowOwn =>
      'Разрешить рабочим пространствам использовать свой API-ключ песочницы';

  @override
  String get sandboxAdminDefaultProvider =>
      'Провайдер по умолчанию для новых компьютеров';

  @override
  String get sandboxAdminDefaultDocker => 'По умолчанию (Docker / .env)';

  @override
  String get sandboxAdminSave => 'Сохранить настройки песочницы';

  @override
  String sandboxSignInWith(String provider) {
    return 'Войти через $provider';
  }

  @override
  String sandboxReauthHelp(String provider) {
    return 'Подключение к $provider истекло или было отключено. Войдите через $provider снова, чтобы продолжить работу компьютеров.';
  }

  @override
  String sandboxConnectedHelp(String provider) {
    return 'Casama обновляет ваш доступ к $provider автоматически. Копировать или обновлять API-ключ не нужно.';
  }

  @override
  String sandboxConnectHelp(String provider) {
    return 'Подключите аккаунт $provider в один клик без копирования API-ключа. Вы сами выбираете разрешения для Casama.';
  }

  @override
  String sandboxMissingScopes(String scopes) {
    return 'Не хватает разрешений: $scopes. Переподключитесь и оставьте их отмеченными, чтобы Casama могла запускать и останавливать компьютеры.';
  }

  @override
  String sandboxWaitingSignIn(String provider) {
    return 'Ожидание входа в $provider в браузере…';
  }

  @override
  String sandboxReconnectWith(String provider) {
    return 'Переподключиться к $provider';
  }

  @override
  String get openLinkInCasama => 'Открыть в Casama';

  @override
  String limitOfferDaily(String plan, String to, String from) {
    return '$plan: $to в день вместо $from';
  }

  @override
  String limitOfferSteps(String plan, int to, int from) {
    return '$plan: $to шагов за запуск вместо $from';
  }

  @override
  String limitOfferPerMonth(String price) {
    return '$price / месяц';
  }

  @override
  String limitOfferGet(String plan) {
    return 'Выбрать $plan';
  }

  @override
  String limitOfferTry(String plan, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Попробуйте $plan бесплатно на $days дней',
      many: 'Попробуйте $plan бесплатно на $days дней',
      few: 'Попробуйте $plan бесплатно на $days дня',
      one: 'Попробуйте $plan бесплатно на $days день',
    );
    return '$_temp0';
  }

  @override
  String get limitOfferSeeAll => 'Все тарифы';

  @override
  String appBrowserOtherBotUsing(String bot) {
    return '$bot использует этот браузер';
  }

  @override
  String appBrowserOtherBotNeedsYou(String bot) {
    return 'Боту $bot нужно ваше участие в этом браузере';
  }

  @override
  String appBrowserOtherBotWantsSite(String site) {
    return 'Хочет открыть $site';
  }

  @override
  String appBrowserLastUsedBy(String bot) {
    return 'Последним пользовался $bot';
  }

  @override
  String appBrowserLastUsedByOn(String bot, String site) {
    return 'Последним пользовался $bot на $site';
  }

  @override
  String appBrowserOpenBotChat(String bot) {
    return 'Открыть $bot';
  }

  @override
  String get appBrowserShowPage => 'Показать страницу';

  @override
  String get screenHeldYouInControl => 'Вы управляете';

  @override
  String screenHeldHandsBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Вернёт управление через $minutes минут',
      many: 'Вернёт управление через $minutes минут',
      few: 'Вернёт управление через $minutes минуты',
      one: 'Вернёт управление через $minutes минуту',
    );
    return '$_temp0';
  }

  @override
  String get screenHeldHandsBackSoon =>
      'Вернёт управление меньше чем через минуту';

  @override
  String computerInUseOtherChat(String name) {
    return '$name использует этот компьютер для другого чата';
  }

  @override
  String get computerErrorSnapshotMissing =>
      'Компьютеру не удалось восстановить последний снимок. «Повторить» запустит его с нуля.';

  @override
  String get computerErrorFileMissing =>
      'Не найден файл, нужный этому компьютеру. «Повторить» запустит его с нуля.';

  @override
  String get updatesManagedByMicrosoftStore =>
      'Обновлениями управляет Microsoft Store.';

  @override
  String get linuxCloseConfirmTitle => 'Закрыть Casama?';

  @override
  String get linuxCloseConfirmBody =>
      'На этом рабочем столе нет системного трея, поэтому закрытие окна завершит работу Casama. Боты на вашем сервере продолжат работать, но вы не увидите живых обновлений и запросов, пока не откроете Casama снова.';

  @override
  String get linuxCloseConfirmCancel => 'Не закрывать';

  @override
  String get inviteSheetTitle => 'Отправьте приглашение';

  @override
  String get inviteSheetSubtitle => 'Выберите способ отправки.';

  @override
  String inviteSheetSubtitleNamed(String name) {
    return 'Для $name. Выберите способ отправки.';
  }

  @override
  String get inviteCardHeadline => 'Вас пригласили в Casama';

  @override
  String inviteCardHeadlineNamed(String name) {
    return '$name, вас пригласили в Casama';
  }

  @override
  String inviteCardPerkBonus(String amount) {
    return 'И $amount бесплатного использования после первого чата';
  }

  @override
  String get inviteCardPerkScarce =>
      'Пропустите список ожидания и заходите сразу';

  @override
  String get inviteCardPerk => 'ИИ-коллеги, которые доводят дела до конца';

  @override
  String get inviteSendWhatsApp => 'WhatsApp';

  @override
  String get inviteSendTelegram => 'Telegram';

  @override
  String get inviteSendMessages => 'Сообщения';

  @override
  String get inviteSendEmail => 'Эл. почта';

  @override
  String get inviteSendMore => 'Ещё';

  @override
  String get inviteSendFailed =>
      'Не удалось открыть это приложение. Выберите его в «Ещё».';

  @override
  String get inviteEmailSubject => 'Ваше приглашение в Casama';

  @override
  String get inviteStory => 'Поделиться в сторис';

  @override
  String get inviteStoryHelp =>
      'Картинка с вашим QR-кодом для сторис и статусов';

  @override
  String get inviteQr => 'Показать QR-код';

  @override
  String get inviteQrHelp => 'Для друга, который сейчас рядом с вами';

  @override
  String get inviteContacts => 'Из контактов';

  @override
  String get inviteContactsHelp =>
      'Выберите друга. Его данные останутся на этом устройстве.';

  @override
  String get inviteCopyLinkHelp => 'Вставьте куда угодно';

  @override
  String get inviteWatchFilm => 'Смотреть ролик о Casama';

  @override
  String get inviteStoryHeadline => 'Для вас есть приглашение в Casama';

  @override
  String inviteStoryHeadlineNamed(String name) {
    return '$name, для вас есть приглашение в Casama';
  }

  @override
  String get inviteStoryScan => 'Отсканируйте, чтобы зарегистрироваться';

  @override
  String get inviteStoryShare => 'Поделиться картинкой';

  @override
  String get inviteStoryPick => 'Смахните, чтобы выбрать картинку';

  @override
  String get inviteStoryFailed =>
      'Не удалось создать картинку. Повторите попытку.';

  @override
  String get inviteQrTitle => 'Отсканируйте, чтобы войти в Casama';

  @override
  String get inviteQrBody => 'Пусть ваш друг отсканирует код камерой телефона.';

  @override
  String inviteQrCode(String code) {
    return 'Код $code';
  }

  @override
  String get inviteQrShare => 'Поделиться QR-кодом';

  @override
  String get inviteQrClose => 'Закрыть';

  @override
  String inviteContactsTitle(String name) {
    return 'Отправить пользователю $name';
  }

  @override
  String get inviteContactsTitlePlain => 'Отправьте приглашение';

  @override
  String get inviteContactsBody =>
      'Имя попадёт на страницу приглашения. Больше ничего не покинет это устройство.';

  @override
  String get inviteContactsNone =>
      'У этого контакта нет номера телефона или эл. почты. Выберите другой способ отправки.';

  @override
  String get inviteContactsDenied =>
      'У Casama нет доступа к вашим контактам. Вы можете разрешить его в «Настройках».';

  @override
  String get inviteContactsOpenSettings => 'Открыть «Настройки»';

  @override
  String get inviteStatJoined => 'Зарегистрировались';

  @override
  String get inviteStatQualified => 'Подтверждены';

  @override
  String get inviteStatEarned => 'Начислено';

  @override
  String get inviteStatLeft => 'Осталось приглашений';

  @override
  String get settingsFilm => 'Смотреть ролик о Casama';

  @override
  String get settingsWordsFilm =>
      'вступление видео фильм тур демо трейлер о что такое casama';

  @override
  String get madeWithCasama => 'Сделано в Casama';

  @override
  String get runReelOffer => 'Поделиться записью шагов';

  @override
  String runReelOfferHint(String bot) {
    return 'Создайте короткое видео о том, что $bot делал на своём экране';
  }

  @override
  String runReelSubtitle(String bot) {
    return 'Короткое ускоренное видео с работой $bot.';
  }

  @override
  String runReelPrivacy(String bot) {
    return 'Здесь видно, что было на экране $bot. Проверьте перед отправкой.';
  }

  @override
  String runReelMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count моментов',
      many: '$count моментов',
      few: '$count момента',
      one: '$count момент',
    );
    return '$_temp0';
  }

  @override
  String get runReelWide => 'Широкое';

  @override
  String get runReelTall => 'Вертикальное';

  @override
  String get runReelMake => 'Создать видео';

  @override
  String get runReelSending => 'Отправка изображений…';

  @override
  String get runReelRendering => 'Создание видео…';

  @override
  String get runReelReady => 'Ваша запись шагов готова';

  @override
  String get runReelShare => 'Поделиться';

  @override
  String get runReelSave => 'Сохранить';

  @override
  String runReelShareText(String bot, String link) {
    return 'Смотрите, как $bot делает это в Casama. Попробуйте сами: $link';
  }

  @override
  String runReelShareTextNoLink(String bot) {
    return 'Смотрите, как $bot делает это в Casama.';
  }

  @override
  String get runReelLimit =>
      'Дневной лимит записей шагов исчерпан. Новые можно будет создать завтра.';

  @override
  String get runReelFailed =>
      'Не удалось создать видео. Повторите попытку чуть позже.';

  @override
  String get runReelBusy =>
      'Сервис записей шагов сейчас занят. Повторите попытку через минуту.';

  @override
  String get runReelOffline =>
      'Вы не в сети. Подключитесь и повторите попытку.';

  @override
  String get runReelUnavailable =>
      'Видео здесь создать нельзя, поэтому можно поделиться последним снимком.';

  @override
  String get runReelSharePicture => 'Поделиться снимком';

  @override
  String get runReelTryAgain => 'Повторить';

  @override
  String shareMomentTitle(String bot) {
    return 'Показать, что сделал $bot?';
  }

  @override
  String get shareMomentSiteBody =>
      'Ваш сайт опубликован и открыт всем по ссылке.';

  @override
  String shareMomentFileBody(String name) {
    return 'Файл $name готов.';
  }

  @override
  String shareMomentRunBody(String bot, int minutes) {
    return '$bot работал на своём экране $minutes мин. Поделитесь записью шагов.';
  }

  @override
  String get shareMomentShare => 'Поделиться';

  @override
  String get shareMomentNotNow => 'Не сейчас';

  @override
  String shareMomentSiteText(String bot, String url) {
    return '$bot сделал это для меня в Casama: $url';
  }

  @override
  String shareMomentFileText(String bot) {
    return '$bot сделал это для меня в Casama.';
  }

  @override
  String shareMadeWithCasama(String link) {
    return 'Сделано в Casama: $link';
  }

  @override
  String get setappMembershipTitle => 'Casama в Setapp';

  @override
  String get setappMembershipRow => 'Входит в вашу подписку Setapp';

  @override
  String get setappMembershipIntro =>
      'Casama входит в вашу подписку Setapp, поэтому здесь ничего не нужно покупать или выбирать тариф.';

  @override
  String get setappIncludedTitle => 'Что входит в вашу подписку';

  @override
  String get setappIncludedLocal =>
      'Локальные модели: запускайте Ollama, LM Studio или vLLM на этом Mac без ограничений и доплат.';

  @override
  String get setappIncludedKeys =>
      'Свои ключи: используйте OpenAI, Anthropic, Gemini или OpenRouter по их собственным ценам.';

  @override
  String get setappIncludedSandbox =>
      'Свои песочницы: запускайте компьютеры ботов у провайдера, за которого уже платите.';

  @override
  String get setappIncludedServer =>
      'Свой сервер: установите Casama на этот Mac или любой ваш компьютер в один клик.';

  @override
  String get setappIncludedCloud =>
      'Бесплатная квота Casama Cloud, чтобы попробовать ботов и компьютеры без лишней настройки.';

  @override
  String get setappLimitTitle => 'Бесплатная квота Casama Cloud исчерпана';

  @override
  String get setappLimitBody =>
      'Ваша подписка Setapp покрывает само приложение. Бесплатная квота Casama Cloud сейчас израсходована и пополнится сама. Чтобы продолжить сразу, используйте ключ модели, локальную модель или свой сервер.';

  @override
  String setappLimitBodyReason(String reason) {
    return '$reason Ваша подписка Setapp покрывает само приложение. Чтобы продолжить сразу, используйте ключ модели, локальную модель или свой сервер.';
  }

  @override
  String get setappAddKey => 'Добавить ключ модели';

  @override
  String get setappOwnSandbox => 'Использовать свою песочницу';

  @override
  String get setappOwnServer => 'Запустить свой сервер';

  @override
  String upgradeBannerTryPlus(int days) {
    return 'Попробуйте Casama Plus бесплатно $days дней';
  }

  @override
  String get upgradeBannerTryPlusBody =>
      'В 20 раз больше дневной лимит, 10 ботов и 30 часов работы облачного компьютера.';

  @override
  String get upgradeBannerPlus => 'Улучшить до Casama Plus';

  @override
  String get upgradeBannerPlusBody =>
      'Больше дневной лимит, до 10 ботов и время работы облачного компьютера.';

  @override
  String get paywallHeroLimitTitle => 'Продолжайте с большим дневным запасом';

  @override
  String paywallHeroLimitSubtitleTrial(String plan, int days) {
    return '$plan увеличивает ваш дневной лимит и включает $days бесплатных дней для знакомства.';
  }

  @override
  String paywallHeroLimitSubtitle(String plan) {
    return '$plan увеличивает ваш дневной лимит, чтобы боты могли завершать более длинные задачи.';
  }

  @override
  String get paywallHeroOnboardingTitle => 'Откройте всю свою команду ИИ';

  @override
  String get paywallHeroOnboardingSubtitle =>
      'Дайте своим ботам собственный облачный компьютер, ежедневные сценарии и в 20 раз больше места для работы.';

  @override
  String paywallHeroFeatureTitle(String plan) {
    return 'Открыть с $plan';
  }

  @override
  String get paywallHeroDefaultTitle =>
      'Больше пространства для работы ваших ботов';

  @override
  String get paywallHeroDefaultSubtitle =>
      'Более высокие дневные лимиты, выделенные облачные компьютеры и проактивные сценарии, работающие пока вас нет.';

  @override
  String paywallFactDailyLimit(String amount) {
    return 'Дневной лимит $amount/день';
  }

  @override
  String paywallFactDailyLimitMultiple(int mult, String amount) {
    return 'Дневной лимит ${mult}x ($amount/день)';
  }

  @override
  String paywallFactTasks(int count) {
    return '~$count задач / месяц';
  }

  @override
  String paywallFactProactive(int count) {
    return '$count проактивных';
  }

  @override
  String get paywallDiffHeaderFeature => 'Включено';

  @override
  String get paywallDiffHeaderFree => 'Бесплатный';

  @override
  String get paywallDiffDailyLimit => 'Дневной облачный лимит';

  @override
  String get paywallDiffBots => 'Боты';

  @override
  String get paywallDiffComputer => 'Облачный компьютер';

  @override
  String get paywallDiffCheckins => 'Проактивные проверки';

  @override
  String paywallEveryHours(int hours) {
    return 'Каждые $hours ч';
  }

  @override
  String get paywallTimelineTitle => 'Как работает бесплатный пробный период';

  @override
  String get paywallTimelineTodayTitle => 'Сегодня — к оплате \$0';

  @override
  String paywallTimelineTodayBody(String plan) {
    return 'Мгновенный доступ к $plan: выше дневные лимиты, больше ботов и время облачного компьютера.';
  }

  @override
  String paywallTimelineMidTitle(int day) {
    return 'День $day — Без обязательств';
  }

  @override
  String get paywallTimelineMidBodyWeb =>
      'Отмените в любой момент в 1 нажатие до конца пробного периода и ничего не платите.';

  @override
  String get paywallTimelineMidBodyStore =>
      'Отмените в любой момент в настройках магазина до продления.';

  @override
  String paywallTimelineEndTitle(int days) {
    return 'День $days — Начало тарифа';
  }

  @override
  String paywallTimelineEndBody(String price) {
    return '$price, если не отмените заранее.';
  }

  @override
  String paywallTimelineTrialCapNote(String trialCap, String paidCap) {
    return 'Пробный период включает облачный лимит $trialCap/день; после подписки — $paidCap/день.';
  }

  @override
  String get paywallTrustTrial =>
      '\$0 к оплате сегодня · Отмена в любой момент · Боты и история сохраняются';

  @override
  String get paywallTrustPaid =>
      'Отмена в любой момент · Неиспользованные кредиты переносятся · История сохраняется';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingGetStarted => 'Выбрать первую цель';

  @override
  String get onboardingIntroSlide1Title => 'Бот со своим компьютером';

  @override
  String get onboardingIntroSlide1Body =>
      'Casama не просто отвечает. Ваши боты открывают настоящие сайты, запускают код и создают страницы на собственном облачном компьютере.';

  @override
  String get onboardingIntroChipBrowser => 'Живой браузер';

  @override
  String get onboardingIntroChipComputer => 'Облачный компьютер';

  @override
  String get onboardingIntroChipDocs => 'Документы и страницы';

  @override
  String get onboardingIntroSlide2Title =>
      'Подключён к вашим реальным инструментам';

  @override
  String get onboardingIntroSlide2Body =>
      'Подключите Gmail, Calendar, GitHub, Slack или Drive в одно касание, чтобы боты могли читать, готовить черновики и организовывать реальную работу.';

  @override
  String get onboardingIntroSlide3Title => 'Работает, пока вас нет';

  @override
  String get onboardingIntroSlide3Body =>
      'Настройте утреннюю сводку, отслеживание цен или проверку почты один раз. Команда запустит всё по расписанию и напишет, когда это важно.';

  @override
  String get onboardingIntroChipBrief => 'Утренняя сводка';

  @override
  String get onboardingIntroChipPrice => 'Отслеживание цен';

  @override
  String get onboardingIntroChipInbox => 'Проверка почты';

  @override
  String get onboardingGoalTitle => 'С чем должен помочь ваш первый бот?';

  @override
  String get onboardingGoalSubtitle =>
      'Выберите один вариант, чтобы мы настроили стартовые задачи. Всё остальное доступно в любой момент.';

  @override
  String get onboardingGoalMorningTitle => 'Управлять днём и почтой';

  @override
  String get onboardingGoalMorningBody =>
      'Утренние сводки, подготовка календаря и дайджесты писем';

  @override
  String get onboardingGoalResearchTitle => 'Искать и исследовать за меня';

  @override
  String get onboardingGoalResearchBody =>
      'Сравнение вариантов, проверка живых сайтов и отслеживание цен';

  @override
  String get onboardingGoalBuildTitle => 'Создавать страницы, документы и код';

  @override
  String get onboardingGoalBuildBody =>
      'Создание презентаций, сайтов, скриптов и PDF';

  @override
  String get onboardingGoalOrganizeTitle => 'Держать дела в порядке';

  @override
  String get onboardingGoalOrganizeBody =>
      'Напоминания, поездки, посылки и ежедневные задачи';

  @override
  String get postValueOfferTitle =>
      'Понравилось? Дайте боту в 20 раз больше возможностей.';

  @override
  String postValueOfferSubtitle(int days) {
    return 'Бесплатный тариф включает \$0,25/день. Попробуйте Plus бесплатно $days дней, чтобы открыть всю команду.';
  }

  @override
  String get postValueOfferSubtitleNoTrial =>
      'Бесплатный тариф включает \$0,25/день. Улучшите до Plus, чтобы открыть всю команду.';

  @override
  String get postValueOfferBullet1 =>
      'В 20 раз выше дневная ёмкость (\$5/день, \$1/день во время пробного периода)';

  @override
  String get postValueOfferBullet1NoTrial =>
      'В 20 раз выше дневная ёмкость (\$5/день против \$0,25/день на бесплатном)';

  @override
  String get postValueOfferBullet2 =>
      '30 часов облачного компьютера и живого браузера каждый месяц';

  @override
  String get postValueOfferBullet3 =>
      'До 10 ботов и проактивные сценарии каждые 3 часа';

  @override
  String postValueOfferPrimaryTrial(int days) {
    return 'Начать $days-дневный пробный период';
  }

  @override
  String get postValueOfferPrimary => 'Смотреть тарифы Plus';

  @override
  String get postValueOfferSecondary => 'Продолжить на бесплатном';

  @override
  String get usagePillTryPlus => 'Попробовать Plus';

  @override
  String get usagePillUpgrade => 'Улучшить';

  @override
  String usagePillNearCap(int pct) {
    return '$pct% сегодня · Попробовать Plus';
  }

  @override
  String usagePillNearCapNoTrial(int pct) {
    return '$pct% сегодня · Улучшить';
  }

  @override
  String get firstReplyConnectNudge =>
      'Подключите Gmail или Calendar, чтобы бот работал с вашим реальным расписанием';

  @override
  String get firstReplyConnectAction => 'Подключить';

  @override
  String upgradePromptTryTier(String tier, int days) {
    return 'Попробуйте $tier бесплатно $days дней';
  }

  @override
  String get onboardingIntroChipApprovals => 'Спрашивает перед действием';

  @override
  String get onboardingWatchOverview => 'Смотреть обзор (60 с)';

  @override
  String onboardingWatchDemo(int seconds) {
    return 'Смотреть демо ($seconds с)';
  }

  @override
  String get notificationsPrimerContextualBody =>
      'Мы напомним, когда ваш бот закончит задачу, запустит сценарий или будет ждать вашего одобрения.';

  @override
  String get paywallContinueFree => 'Продолжить с Free';

  @override
  String get paywallHeroGoalMorningTitle =>
      'Автоматизируйте утреннюю сводку и входящие';

  @override
  String get paywallHeroGoalResearchTitle =>
      'Дайте боту 30 часов живого браузера';

  @override
  String get paywallHeroGoalBuildTitle =>
      'Создавайте и публикуйте с 20× большим дневным лимитом';

  @override
  String get paywallHeroGoalOrganizeTitle =>
      'Держите всю неделю под полным контролем';

  @override
  String get starterCapDailyRoutine => 'Сценарий';

  @override
  String get starterCapConnectsGmail => 'Gmail';

  @override
  String get starterCapGoogleCalendar => 'Календарь';

  @override
  String get starterCapLiveBrowser => 'Живой браузер';

  @override
  String get starterCapPriceWatch => 'Отслеживание цен';

  @override
  String get starterCapDeepResearch => 'Исследования';

  @override
  String get starterCapLiveWebsite => 'Веб-сайт';

  @override
  String get starterCapSlidesPdf => 'Слайды';

  @override
  String get starterCapConnectsGithub => 'GitHub';

  @override
  String get starterCapSmartReminders => 'Запланировать';

  @override
  String get starterCrewsCardTitle => 'Посмотреть стартовые наборы';

  @override
  String get starterCrewsCardSubtitle =>
      'Добавьте готовых ботов для работы, исследований и жизни';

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
  String get paywallCoreBestValue => 'Лучшая цена';

  @override
  String paywallCoreSavePercent(int percent) {
    return 'Экономия $percent%';
  }

  @override
  String get paywallCoreTrialToggleOn => 'Бесплатный пробный период включён';

  @override
  String get paywallCoreTrialToggleOff => 'Включить бесплатный пробный период';

  @override
  String get paywallCoreMorePlans => 'Больше планов';

  @override
  String get paywallCoreFewerPlans => 'Меньше планов';

  @override
  String get paywallCoreCancelAnytime => 'Отменить можно в любое время.';

  @override
  String paywallCoreTrialFreeShort(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня бесплатно',
      many: '$days дней бесплатно',
      few: '$days дня бесплатно',
      one: '$days день бесплатно',
    );
    return '$_temp0';
  }

  @override
  String paywallCorePricePerWeek(String price) {
    return '$price/нед.';
  }

  @override
  String paywallCorePricePerMonth(String price) {
    return '$price/мес.';
  }

  @override
  String paywallCorePricePerYear(String price) {
    return '$price/год';
  }

  @override
  String paywallCoreStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Начать бесплатный период: $days дня',
      many: 'Начать бесплатный период: $days дней',
      few: 'Начать бесплатный период: $days дня',
      one: 'Начать бесплатный период: $days день',
    );
    return '$_temp0';
  }

  @override
  String get paywallCoreStartTrialGeneric => 'Начать бесплатный пробный период';

  @override
  String paywallCoreCtaTrialTerms(String zero, String price) {
    return 'Сегодня $zero, затем $price. Отмена в любой момент.';
  }

  @override
  String paywallCoreCtaRenewingTerms(String price) {
    return '$price. Отмена в любой момент.';
  }

  @override
  String get paywallCoreTimelineToday => 'Сегодня';

  @override
  String get paywallCoreTimelineTodayBody => 'Полный доступ открыт';

  @override
  String paywallCoreTimelineDay(int day) {
    return 'День $day';
  }

  @override
  String paywallCoreTimelineBillingBody(String price) {
    return 'Спишется $price, отмените заранее, чтобы ничего не платить';
  }

  @override
  String get paywallCorePrivacy => 'Конфиденциальность';

  @override
  String get paywallCoreTerms => 'Условия';

  @override
  String get paywallCoreDisclosureFreeTier =>
      'Основные функции бесплатны. Оплата требуется только за премиум-функции.';

  @override
  String paywallCoreDisclosure(
    String charge,
    String price,
    String cancellation,
  ) {
    return '$charge Подписка автоматически продлевается за $price, если её не отменить до окончания пробного периода или текущего расчётного периода. Отмените подписку в любое время через $cancellation, чтобы избежать следующего списания. Цена за день или другие эквивалентные цены приведены только для сравнения; будет списана полная сумма, указанная выше.';
  }

  @override
  String paywallCoreDisclosureTrialCharge(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Бесплатный пробный период: $days дня, затем $price. Во время бесплатного пробного периода оплата не взимается.',
      many:
          'Бесплатный пробный период: $days дней, затем $price. Во время бесплатного пробного периода оплата не взимается.',
      few:
          'Бесплатный пробный период: $days дня, затем $price. Во время бесплатного пробного периода оплата не взимается.',
      one:
          'Бесплатный пробный период: $days день, затем $price. Во время бесплатного пробного периода оплата не взимается.',
    );
    return '$_temp0';
  }

  @override
  String paywallCoreDisclosurePurchaseCharge(String price) {
    return 'С момента покупки с вас будет списано $price.';
  }

  @override
  String paywallCoreCancelStore(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'настройки подписок App Store',
      'google_play': 'настройки подписок Google Play',
      'other': 'настройки подписок магазина',
    });
    return '$_temp0';
  }

  @override
  String get defaultAssistant => 'Ассистент по умолчанию';

  @override
  String get defaultAssistantHelp =>
      'Назначьте Casama ИИ-ассистентом по умолчанию на Android.';

  @override
  String get defaultAssistantActive =>
      'Casama — ваш цифровой ассистент по умолчанию.';
}
