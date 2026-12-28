// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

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
  String get tabTitleChat => 'Czat';

  @override
  String get tabTitleCall => 'Rozmowa';

  @override
  String get tabTitleProject => 'Projekt';

  @override
  String get tabTitleGroupChat => 'Czat grupowy';

  @override
  String get loading => 'Wczytywanie…';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get keepGoing => 'Kontynuuj';

  @override
  String get keepGoingMessage => 'Kontynuuj od miejsca, w którym przerwano.';

  @override
  String get startOver => 'Zacznij od nowa';

  @override
  String get continueRunHint =>
      'Wznawia zadanie od miejsca przerwania z nowym limitem, zamiast zaczynać je od nowa.';

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'Zapisz';

  @override
  String get delete => 'Usuń';

  @override
  String get edit => 'Edytuj';

  @override
  String get close => 'Zamknij';

  @override
  String get create => 'Utwórz';

  @override
  String get continueLabel => 'Dalej';

  @override
  String get somethingWentWrong => 'Coś poszło nie tak';

  @override
  String get errorViewHint => 'Ponowne uruchomienie aplikacji powinno pomóc.';

  @override
  String get signInTitle => 'Zaloguj się do Casama';

  @override
  String get signUpTitle => 'Załóż konto';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Hasło';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get signUp => 'Załóż konto';

  @override
  String get haveAccount => 'Masz już konto? Zaloguj się';

  @override
  String get needAccount => 'Nie masz konta? Załóż je';

  @override
  String get magicLink => 'Wyślij mi link do logowania';

  @override
  String get magicLinkSent =>
      'Sprawdź swoją pocztę – wysłaliśmy link do logowania.';

  @override
  String get continueWithGoogle => 'Kontynuuj z Google';

  @override
  String get continueWithApple => 'Kontynuuj z Apple';

  @override
  String get continueWithEmail => 'Kontynuuj przez e-mail';

  @override
  String get moreSignInOptions => 'Więcej opcji';

  @override
  String get usePasswordInstead => 'Użyj hasła';

  @override
  String get checkInboxTitle => 'Sprawdź skrzynkę odbiorczą';

  @override
  String checkInboxBody(String email) {
    return 'Wysłaliśmy link do logowania oraz 6-cyfrowy kod na adres $email. Kliknij link lub wpisz kod tutaj.';
  }

  @override
  String get emailCodeLabel => '6-cyfrowy kod';

  @override
  String get resendLink => 'Wyślij ponownie';

  @override
  String resendLinkIn(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'Wyślij ponownie za $secondsString s';
  }

  @override
  String get useDifferentEmail => 'Użyj innego adresu e-mail';

  @override
  String get authWrongPassword =>
      'Ten e-mail i hasło nie pasują do siebie. Spróbuj ponownie albo zaloguj się linkiem z wiadomości.';

  @override
  String get authEmailNotConfirmed =>
      'Najpierw potwierdź swój adres e-mail: otwórz link, który do ciebie wysłaliśmy.';

  @override
  String get authCodeInvalid =>
      'Ten kod jest nieprawidłowy lub wygasł. Sprawdź najnowszą wiadomość albo wyślij nowy.';

  @override
  String get authTooManyTries =>
      'Za dużo prób. Odczekaj chwilę i spróbuj ponownie.';

  @override
  String get authEmailCheckFailed =>
      'Nie udało się teraz wysłać tej wiadomości. Zaktualizuj Casama, jeśli czeka aktualizacja, i spróbuj ponownie.';

  @override
  String tooManyRequestsWait(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '1 sekundę',
    );
    return 'Za dużo żądań naraz. Spróbuj ponownie za $_temp0.';
  }

  @override
  String get tooManyRequestsReady => 'Możesz już spróbować ponownie.';

  @override
  String computerInUseBy(String name) {
    return '$name korzysta teraz z tego komputera';
  }

  @override
  String get authAccountExists =>
      'Konto z tym adresem e-mail już istnieje. Zaloguj się.';

  @override
  String get authSignupDisabled =>
      'Ten serwer nie przyjmuje teraz nowych rejestracji.';

  @override
  String get useMagicLinkInstead => 'Wyślij mi link zamiast hasła';

  @override
  String get invalidEmail => 'Wpisz prawidłowy adres e-mail';

  @override
  String get passwordTooShort => 'Użyj co najmniej 6 znaków';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get onboardingTitle => 'Skonfiguruj swoją przestrzeń roboczą';

  @override
  String get createWorkspace => 'Utwórz przestrzeń roboczą';

  @override
  String get workspaceName => 'Nazwa przestrzeni roboczej';

  @override
  String get joinWorkspace => 'Dołącz za pomocą kodu zaproszenia';

  @override
  String get inviteCode => 'Kod zaproszenia';

  @override
  String get join => 'Dołącz';

  @override
  String get addModelKeyTitle => 'Dodaj klucz modelu';

  @override
  String get addModelKeyBody =>
      'Boty korzystają z twojego własnego klucza dostawcy modeli. Przechowujemy go w postaci zaszyfrowanej i nigdy więcej go nie pokazujemy.';

  @override
  String get provider => 'Dostawca';

  @override
  String get label => 'Etykieta';

  @override
  String get apiKey => 'Klucz API';

  @override
  String get baseUrl => 'Bazowy adres URL';

  @override
  String get testKey => 'Przetestuj klucz';

  @override
  String keyOk(String model, int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'Klucz działa ($model, $msString ms)';
  }

  @override
  String keyFailed(String error) {
    return 'Test klucza nie powiódł się: $error';
  }

  @override
  String get createFirstBot => 'Utwórz pierwszego bota';

  @override
  String get botName => 'Nazwa bota';

  @override
  String get model => 'Model';

  @override
  String get persona => 'Instrukcje';

  @override
  String get personaHint =>
      'Co ten bot robi i jak ma działać. Osobowość uzupełnia to pole – możesz je dowolnie zmienić.';

  @override
  String get modelKey => 'Klucz modelu';

  @override
  String get navComputer => 'Komputer';

  @override
  String get navChats => 'Czaty';

  @override
  String get navTasks => 'Zadania';

  @override
  String get settingsConnectionsSection => 'Połączenia';

  @override
  String get advanced => 'Zaawansowane';

  @override
  String get settingsAdvancedSummary => 'Sekrety, komputery, urządzenia';

  @override
  String get bots => 'Boty';

  @override
  String get newBot => 'Nowy bot';

  @override
  String get noBots => 'Nie ma jeszcze botów';

  @override
  String get botStatusIdle => 'Bezczynny';

  @override
  String get botStatusWorking => 'Pracuje';

  @override
  String get botStatusWaiting => 'Czeka na ciebie';

  @override
  String sidebarMoreWorking(int count) {
    return 'Jeszcze $count pracuje';
  }

  @override
  String get botStatusDisabled => 'Wyłączony';

  @override
  String costToday(String cost) {
    return '$cost dzisiaj';
  }

  @override
  String get newChat => 'Nowy czat';

  @override
  String get conversations => 'Rozmowy';

  @override
  String messageHint(String bot) {
    return 'Napisz do $bot';
  }

  @override
  String messageHintWithApps(String bot) {
    return 'Napisz do $bot · wpisz @, aby oznaczyć aplikację';
  }

  @override
  String get mentionSectionBots => 'Boty';

  @override
  String get mentionSectionApps => 'Aplikacje';

  @override
  String get mentionSectionAddToBot => 'Dodaj do tego bota';

  @override
  String get mentionSectionConnect => 'Połącz';

  @override
  String get mentionSectionStartGroup => 'Rozpocznij czat grupowy';

  @override
  String get mentionBadgeBot => 'Bot';

  @override
  String get mentionBadgeApp => 'Aplikacja';

  @override
  String get mentionAddAction => 'Dodaj';

  @override
  String get mentionConnectAction => 'Połącz';

  @override
  String get mentionMaxApps =>
      'W jednej wiadomości możesz oznaczyć maksymalnie 3 aplikacje.';

  @override
  String get mentionRemovedApp => 'Usunięta aplikacja';

  @override
  String get send => 'Wyślij';

  @override
  String get stop => 'Zatrzymaj';

  @override
  String get thinking => 'Myśli…';

  @override
  String get chatTakingLonger => 'Trwa to dłużej niż zwykle…';

  @override
  String get chatDelayed => 'Czaty są opóźnione. Dotknij, by zobaczyć status';

  @override
  String get checkingItsWork => 'Sprawdza swoją pracę…';

  @override
  String get mapFullScreen => 'Pełny ekran';

  @override
  String get mapTitle => 'Mapa';

  @override
  String runFailed(String message) {
    return '$message';
  }

  @override
  String get runCancelled => 'Zatrzymano.';

  @override
  String emptyChat(String bot) {
    return 'Przywitaj się z $bot.';
  }

  @override
  String get toolRunning => 'Działa';

  @override
  String get toolFailedLabel => 'Niepowodzenie';

  @override
  String get toolOutput => 'Wynik';

  @override
  String get remembered => 'Zapisano w pamięci';

  @override
  String skillLoaded(String name) {
    return 'Załadowano umiejętność $name';
  }

  @override
  String checkpointSaved(String label) {
    return 'Zapisano punkt przywracania: $label';
  }

  @override
  String computerState(String state) {
    return 'Komputer: $state';
  }

  @override
  String get activity => 'Aktywność';

  @override
  String get timelineTitle => 'Oś czasu uruchomień';

  @override
  String get allEvents => 'Wszystkie';

  @override
  String get filterTools => 'Narzędzia';

  @override
  String get filterMessages => 'Wiadomości';

  @override
  String get filterSystem => 'Systemowe';

  @override
  String get restore => 'Przywróć';

  @override
  String get restoreConfirm =>
      'Wrócić do tego punktu przywracania? Pliki zmienione od tamtej pory zostaną zastąpione.';

  @override
  String get restored => 'Przywrócono punkt przywracania.';

  @override
  String get noRuns => 'Nie ma jeszcze uruchomień.';

  @override
  String get computerTitle => 'Komputer';

  @override
  String get computerStart => 'Uruchom';

  @override
  String get computerSleep => 'Uśpij';

  @override
  String get screen => 'Ekran';

  @override
  String get terminal => 'Terminal';

  @override
  String get files => 'Pliki';

  @override
  String get noScreen =>
      'Na ekranie jeszcze nic nie ma. Pojawi się tu strona z przeglądarki bota.';

  @override
  String get refresh => 'Odśwież';

  @override
  String get upload => 'Prześlij';

  @override
  String get download => 'Pobierz';

  @override
  String get emptyFolder => 'Ten folder jest pusty';

  @override
  String get noCheckpoints =>
      'Zapisują się automatycznie przed ryzykownymi zmianami, żeby można było je cofnąć.';

  @override
  String get computerAsleep =>
      'Komputer jest uśpiony. Jego pliki są bezpieczne i wybudzi się, gdy będzie potrzebny.';

  @override
  String get connectTerminal => 'Połącz';

  @override
  String get terminalDisconnected => 'Rozłączono.';

  @override
  String get terminalReconnecting => 'Serwer uruchamia się ponownie, łączenie…';

  @override
  String get memory => 'Pamięć';

  @override
  String get noMemories => 'Nic jeszcze nie zapamiętano.';

  @override
  String get noMemoriesMatch => 'Brak pasujących zapisów w pamięci.';

  @override
  String get clearSearch => 'Wyczyść';

  @override
  String get addMemory => 'Dodaj zapis w pamięci';

  @override
  String get addMemoryHelp =>
      'Coś, co bot powinien zawsze wiedzieć o tobie lub twojej pracy.';

  @override
  String get addMemoryFactHint =>
      'Na przykład: Nasz rok podatkowy zaczyna się w kwietniu.';

  @override
  String get addMemoryPreferenceHint =>
      'Na przykład: Podsumowania zamykaj w pięciu punktach.';

  @override
  String get memoryAdded => 'Dodano zapis w pamięci';

  @override
  String get pin => 'Przypnij';

  @override
  String get unpin => 'Odepnij';

  @override
  String get deleteMemoryConfirm =>
      'Zapomnieć o tym? Tej operacji nie można cofnąć.';

  @override
  String get skills => 'Umiejętności';

  @override
  String get noSkills =>
      'Nie ma jeszcze umiejętności. Umiejętności to instrukcje, które boty ładują, gdy są potrzebne.';

  @override
  String get newSkill => 'Nowa umiejętność';

  @override
  String get skillName => 'Nazwa (małe litery, myślniki)';

  @override
  String get skillDescription => 'Jednowierszowy opis';

  @override
  String get skillBody => 'Instrukcje (Markdown)';

  @override
  String get enabled => 'Włączona';

  @override
  String get settings => 'Ustawienia';

  @override
  String get workspace => 'Przestrzeń robocza';

  @override
  String get switchWorkspace => 'Zmień przestrzeń roboczą';

  @override
  String get modelKeys => 'Klucze modeli';

  @override
  String get moreProviders => 'Więcej dostawców';

  @override
  String get integrationsAdvancedSummary =>
      'Composio, Pipedream, własne serwery';

  @override
  String get toolPermissions => 'Uprawnienia narzędzi';

  @override
  String get devicesAdvancedSummary =>
      'Czas przechowywania, prywatne modele, boty z dostępem';

  @override
  String get companionAdvancedSummary =>
      'Polecenia, lokalne narzędzia (MCP), agenci kodujący';

  @override
  String get noKeys => 'Nie ma jeszcze kluczy modeli.';

  @override
  String get addKey => 'Dodaj klucz';

  @override
  String get usage => 'Użycie';

  @override
  String get language => 'Język';

  @override
  String inviteSent(String email) {
    return 'Wysłano zaproszenie na adres $email.';
  }

  @override
  String get botProfile => 'Profil bota';

  @override
  String get groupMembers => 'Boty na tym czacie';

  @override
  String get groupMembersHelp =>
      'Każdy ma własną pamięć i ustawienia. Stuknij wybranego, żeby otworzyć jego profil.';

  @override
  String get botAdvancedSummary =>
      'Aplikacje do czatu, linki, zasady, obserwacje, wtyczki, aktywność';

  @override
  String get botActivityRow => 'Każde uruchomienie, krok po kroku';

  @override
  String get createBotAdvancedSummary => 'Klucz modelu i model';

  @override
  String get botProfileSection => 'Profil';

  @override
  String get botBrain => 'Mózg';

  @override
  String get botAbilities => 'Zdolności';

  @override
  String get botSchedule => 'Harmonogram';

  @override
  String get chatComputerLive => 'Pracuje na swoim komputerze';

  @override
  String get autonomy => 'Autonomia';

  @override
  String get autonomyAskAlways => 'Pytaj przed działaniem';

  @override
  String get autonomyAskRisky => 'Pytaj przed ryzykownym działaniem';

  @override
  String get autonomyAutonomous => 'Działaj samodzielnie';

  @override
  String get saved => 'Zapisano.';

  @override
  String get justNow => 'przed chwilą';

  @override
  String minutesAgo(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString minuty temu',
      many: '$nString minut temu',
      few: '$nString minuty temu',
      one: '1 minutę temu',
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
      other: '$nString godziny temu',
      many: '$nString godzin temu',
      few: '$nString godziny temu',
      one: '1 godzinę temu',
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
      other: '$nString dnia temu',
      many: '$nString dni temu',
      few: '$nString dni temu',
      one: 'wczoraj',
    );
    return '$_temp0';
  }

  @override
  String get aBot => 'Bot';

  @override
  String get addIntegration => 'Dodaj integrację';

  @override
  String get addSecret => 'Dodaj sekret';

  @override
  String get allowedHosts => 'Dozwolone hosty';

  @override
  String get allowedHostsHelp =>
      'Oddzielone przecinkami, na przykład api.github.com';

  @override
  String get alwaysAllow => 'Zawsze zezwalaj';

  @override
  String get approval => 'Zatwierdzenie';

  @override
  String get approvalAlreadyDecided =>
      'Ta prośba została już rozpatrzona albo wygasła.';

  @override
  String get approvals => 'Zatwierdzenia';

  @override
  String get approve => 'Zatwierdź';

  @override
  String get approved => 'Zatwierdzono';

  @override
  String get authHeaderOptional => 'Nagłówek Authorization (opcjonalnie)';

  @override
  String get authSecretName => 'Nazwa sekretu uwierzytelniania (opcjonalnie)';

  @override
  String get authSecretNameHelp =>
      'Nazwa sekretu z Ustawienia › Sekrety, wysyłana jako bearer token';

  @override
  String get baseUrlOptional => 'Bazowy adres URL (opcjonalnie)';

  @override
  String get blankBot => 'Pusty';

  @override
  String get defaultBotName => 'Chief';

  @override
  String get chooseModel => 'Wybierz model';

  @override
  String get createBotNeedsModel =>
      'Wybierz model powyżej, żeby utworzyć tego bota.';

  @override
  String get createBotKeyRejected =>
      'Dostawca odrzucił ten klucz. Sprawdź go w Ustawienia → Klucze modeli albo wybierz inny klucz.';

  @override
  String get createBotDiscardTitle => 'Odrzucić tego bota?';

  @override
  String get createBotDiscardBody => 'Wszystko, co tu wpisano, przepadnie.';

  @override
  String get searchModels => 'Szukaj modeli lub wpisz identyfikator modelu';

  @override
  String get recommendedModels => 'Polecane';

  @override
  String get allModels => 'Wszystkie modele';

  @override
  String useCustomModel(String id) {
    return 'Użyj „$id”';
  }

  @override
  String modelListFallback(String reason) {
    return 'Pokazuję sugerowane modele. $reason Nadal możesz wpisać dowolny identyfikator modelu.';
  }

  @override
  String get noModelsFound => 'Brak pasujących modeli.';

  @override
  String get addModelKeyFirst =>
      'Najpierw dodaj klucz modelu. Twój bot używa go do myślenia; klucz jest przechowywany w postaci zaszyfrowanej i nigdy więcej go nie pokazujemy.';

  @override
  String get composioToolkits =>
      'Zestawy narzędzi (oddzielone przecinkami, na przykład github, gmail)';

  @override
  String get copySecret => 'Skopiuj sekret';

  @override
  String get cronExpression => 'Wyrażenie cron';

  @override
  String get cronHelp => 'minuta godzina dzień miesiąc dzień_tygodnia';

  @override
  String get denied => 'Odrzucono';

  @override
  String get deny => 'Odrzuć';

  @override
  String get everyHour => 'Co godzinę';

  @override
  String get expired => 'Wygasło';

  @override
  String get inbox => 'Skrzynka';

  @override
  String get integrationName => 'Nazwa';

  @override
  String get integrationNameHelp => 'Małe litery, cyfry i podkreślenia';

  @override
  String get integrationType => 'Typ';

  @override
  String get integrations => 'Integracje';

  @override
  String get kindMcp => 'Serwer MCP';

  @override
  String get kindOpenapi => 'OpenAPI';

  @override
  String get markAllRead => 'Oznacz wszystkie jako przeczytane';

  @override
  String get newRoutine => 'Nowa rutyna';

  @override
  String get noIntegrationsForBot =>
      'Najpierw dodaj integracje w Ustawieniach, a potem włącz je tutaj dla tego bota.';

  @override
  String get noRoutines => 'Nie ma jeszcze rutyn';

  @override
  String get noSecrets => 'Nie ma jeszcze sekretów';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get openInbox => 'Otwórz Skrzynkę';

  @override
  String get pipedreamApps => 'Aplikacje (oddzielone przecinkami)';

  @override
  String get pipedreamClientId => 'Client ID';

  @override
  String get pipedreamClientSecret => 'Client secret';

  @override
  String get pipedreamProject => 'ID projektu';

  @override
  String get riskHigh => 'Wysokie ryzyko';

  @override
  String get riskLow => 'Niskie ryzyko';

  @override
  String get riskMedium => 'Średnie ryzyko';

  @override
  String get routineGithub => 'Przy zdarzeniach GitHub';

  @override
  String get routineInstructions => 'Instrukcje';

  @override
  String get routineInstructionsHint =>
      'Co bot powinien robić za każdym razem?';

  @override
  String get routineName => 'Nazwa';

  @override
  String get routineEditTitle => 'Edytuj rutynę';

  @override
  String get routineEditSubtitle => 'Zmień to, co robi i kiedy się uruchamia.';

  @override
  String get routineRecentRuns => 'Ostatnie uruchomienia';

  @override
  String get routineNoRuns => 'Jeszcze się nie uruchomiła.';

  @override
  String get routineSaved => 'Zapisano rutynę';

  @override
  String get routineStarted => 'Uruchomiono rutynę';

  @override
  String get routineWebhook => 'Po webhooku';

  @override
  String get routines => 'Rutyny';

  @override
  String get routineAdvancedSummary =>
      'Wyzwalacze GitHub i webhookowe, cron, strefa czasowa';

  @override
  String get routineRepeatDaily => 'Codziennie';

  @override
  String get routineRepeatWeekdays => 'W dni robocze';

  @override
  String get routineRepeatWeekly => 'Co tydzień';

  @override
  String get routineDay => 'Dzień';

  @override
  String get routineTimeLabel => 'Godzina';

  @override
  String get routineRunsAt => 'Uruchamia się o';

  @override
  String routineTimesIn(String timezone) {
    return 'Godziny według strefy: $timezone';
  }

  @override
  String routineCustomSchedule(String schedule) {
    return 'Własny harmonogram: $schedule';
  }

  @override
  String get routineOtherTriggers => 'Inne wyzwalacze';

  @override
  String cronEveryMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Co $nString minuty',
      many: 'Co $nString minut',
      few: 'Co $nString minuty',
      one: 'Co minutę',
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
      other: 'Co $nString godziny',
      many: 'Co $nString godzin',
      few: 'Co $nString godziny',
      one: 'Co godzinę',
    );
    return '$_temp0';
  }

  @override
  String cronHourlyAt(String minute) {
    return 'Co godzinę o :$minute';
  }

  @override
  String cronDailyAt(String time) {
    return 'Codziennie o $time';
  }

  @override
  String cronWeekdaysAt(String time) {
    return 'W dni robocze o $time';
  }

  @override
  String cronWeekendsAt(String time) {
    return 'W weekendy o $time';
  }

  @override
  String cronDaysAt(String days, String time) {
    return '$days o $time';
  }

  @override
  String cronMonthlyAt(int day, String time) {
    return '$day. dnia każdego miesiąca o $time';
  }

  @override
  String cronAnd(String items, String last) {
    return '$items i $last';
  }

  @override
  String cronDays(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'w niedziele',
      'mon': 'w poniedziałki',
      'tue': 'we wtorki',
      'wed': 'w środy',
      'thu': 'w czwartki',
      'fri': 'w piątki',
      'sat': 'w soboty',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String cronDay(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'niedziela',
      'mon': 'poniedziałek',
      'tue': 'wtorek',
      'wed': 'środa',
      'thu': 'czwartek',
      'fri': 'piątek',
      'sat': 'sobota',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String get headlessScreenTitle => 'Oglądaj pracę bota na żywo';

  @override
  String get headlessScreenEmpty =>
      'Ten komputer działa w trybie samej przeglądarki, żeby zużywać mniej zasobów. Zobaczysz tu otwierane przez niego strony. Przełącz na pulpit, żeby oglądać też aplikacje i przejmować kontrolę.';

  @override
  String get headlessScreenChecking => 'Sprawdzanie stron co kilka sekund';

  @override
  String get headlessBrowserOnly => 'Tylko przeglądarka';

  @override
  String get switchedToDesktopHere =>
      'Przełączono na pulpit. Ekran pojawi się tutaj, gdy tylko będzie gotowy.';

  @override
  String get desktopBarLabel => 'Pulpit · zużywa więcej pamięci';

  @override
  String get switchToBrowserOnly => 'Przełącz na samą przeglądarkę';

  @override
  String get switchingToBrowserOnly => 'Przełączanie na samą przeglądarkę…';

  @override
  String get switchedToBrowserOnly =>
      'Przełączono na samą przeglądarkę. Zużywa teraz mniej pamięci.';

  @override
  String get runNow => 'Uruchom teraz';

  @override
  String get secretName => 'Nazwa';

  @override
  String get secretNameHelp => 'Wielkie litery, na przykład GITHUB_TOKEN';

  @override
  String get secretValue => 'Wartość';

  @override
  String get secrets => 'Sekrety';

  @override
  String get serverUrl => 'Adres URL serwera';

  @override
  String get specUrl => 'Adres URL specyfikacji OpenAPI';

  @override
  String get startFrom => 'Osobowość';

  @override
  String get storedEncrypted =>
      'Zaszyfrowane – nigdy więcej nie będzie widoczne';

  @override
  String get taskBlocked => 'Zablokowane';

  @override
  String get taskDoing => 'W trakcie';

  @override
  String get taskDone => 'Gotowe';

  @override
  String get taskTodo => 'Do zrobienia';

  @override
  String get test => 'Testuj';

  @override
  String get timezone => 'Strefa czasowa';

  @override
  String get triggerGithub => 'GitHub';

  @override
  String get triggerSchedule => 'Powtarzanie';

  @override
  String get triggerWebhook => 'Webhook';

  @override
  String get viewRun => 'Zobacz uruchomienie';

  @override
  String get webhookCreated => 'Utworzono webhook';

  @override
  String get webhookSecret => 'Sekret podpisu';

  @override
  String get webhookShownOnce =>
      'Skopiuj teraz sekret podpisu. Wyświetlamy go tylko raz.';

  @override
  String get webhookUrl => 'URL';

  @override
  String botWantsTo(String bot, String summary) {
    return '$bot: $summary';
  }

  @override
  String integrationFailed(String error) {
    return 'Połączenie nie powiodło się: $error';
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
      other: 'Połączono, $nString narzędzia',
      many: 'Połączono, $nString narzędzi',
      few: 'Połączono, $nString narzędzia',
      one: 'Połączono, 1 narzędzie',
    );
    return '$_temp0';
  }

  @override
  String nextRun(String when) {
    return 'Następne: $when';
  }

  @override
  String onlySentTo(String hosts) {
    return 'Wysyłane tylko do: $hosts';
  }

  @override
  String requestedAgo(String when) {
    return 'poproszono $when';
  }

  @override
  String routineSchedule(String cron, String timezone) {
    return '$cron ($timezone)';
  }

  @override
  String templateIncludesRoutines(String names) {
    return 'Zawiera rutyny: $names.';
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
      other: '$nString narzędzia',
      many: '$nString narzędzi',
      few: '$nString narzędzia',
      one: '1 narzędzie',
    );
    return '$_temp0';
  }

  @override
  String get botBackInControl => 'Bot znów ma kontrolę';

  @override
  String get botComputer => 'Komputer';

  @override
  String get botComputerDefault =>
      'Jego prywatny komputer, jeśli go ma, albo komputer zespołu';

  @override
  String get botInControl => 'Bot ma kontrolę';

  @override
  String get computerName => 'Nazwa';

  @override
  String get computers => 'Komputery';

  @override
  String get connectingLive => 'Łączenie…';

  @override
  String get dismiss => 'Zamknij';

  @override
  String get renameTopic => 'Zmień nazwę';

  @override
  String get library => 'Biblioteka';

  @override
  String get navLibrary => 'Biblioteka';

  @override
  String get librarySearchHint => 'Szukaj w Bibliotece';

  @override
  String get libraryFilterAll => 'Wszystko';

  @override
  String get libraryFilterPages => 'Witryny i gry';

  @override
  String get libraryFilterImages => 'Obrazy';

  @override
  String get libraryFilterVideos => 'Wideo';

  @override
  String get libraryFilterAudio => 'Audio';

  @override
  String get libraryFilterDocuments => 'Dokumenty';

  @override
  String get libraryFilterFiles => 'Pliki';

  @override
  String get creationKindPage => 'Strona';

  @override
  String get creationKindImage => 'Obraz';

  @override
  String get creationKindVideo => 'Wideo';

  @override
  String get creationKindAudio => 'Audio';

  @override
  String get creationKindDocument => 'Dokument';

  @override
  String get creationKindFile => 'Plik';

  @override
  String get libraryPinned => 'Przypięte';

  @override
  String get libraryToday => 'Dzisiaj';

  @override
  String get libraryYesterday => 'Wczoraj';

  @override
  String get libraryThisWeek => 'Ten tydzień';

  @override
  String get libraryEarlier => 'Wcześniej';

  @override
  String get videoCantPlay =>
      'Tego filmu nie można odtworzyć na tym urządzeniu.';

  @override
  String get libraryEmptyTitle => 'Co zrobimy na początek?';

  @override
  String get libraryEmptyBody =>
      'Wybierz propozycję, a twój bot od razu się nią zajmie. Wszystko, co stworzą boty, trafia tutaj automatycznie.';

  @override
  String get libraryNoMatch => 'Nic tu nie pasuje.';

  @override
  String get libraryStarterGame => 'Mała gra';

  @override
  String get libraryStarterGamePrompt =>
      'Zrób dla mnie małą grę, w którą mogę zagrać w przeglądarce.';

  @override
  String get libraryStarterLogo => 'Logo';

  @override
  String get libraryStarterLogoPrompt =>
      'Zaprojektuj logo dla mojego projektu.';

  @override
  String get libraryStarterSite => 'Jednostronicowa witryna';

  @override
  String get libraryStarterSitePrompt =>
      'Zrób jednostronicową stronę internetową dla mojej firmy.';

  @override
  String get libraryStarterVideo => 'Krótkie wideo';

  @override
  String get libraryStarterVideoPrompt => 'Zrób krótkie wideo przedstawiające ';

  @override
  String get libraryStarterCard => 'Kartka urodzinowa';

  @override
  String get libraryStarterCardPrompt => 'Zrób kartkę urodzinową dla ';

  @override
  String get libraryStarterReport => 'Raport';

  @override
  String get libraryStarterReportPrompt =>
      'Zbadaj temat i napisz raport na temat: ';

  @override
  String get libraryStarterElse => 'Coś innego…';

  @override
  String get creationOpen => 'Otwórz';

  @override
  String get creationPlay => 'Odtwórz';

  @override
  String get creationView => 'Wyświetl';

  @override
  String get creationChangeIt => 'Zmień to';

  @override
  String creationChangeDraft(String title) {
    return 'W sprawie „$title”: ';
  }

  @override
  String creationMadeBy(String bot) {
    return 'Utworzone przez: $bot';
  }

  @override
  String creationVersion(int n) {
    return 'wersja $n';
  }

  @override
  String creationFromChat(String bot) {
    return 'Z czatu z $bot';
  }

  @override
  String creationFromBot(String bot) {
    return 'Utworzone przez: $bot';
  }

  @override
  String get creationFromHelp => 'Przejdź do rozmowy';

  @override
  String get creationDetails => 'Szczegóły';

  @override
  String get creationAlongside => 'Powiązane elementy';

  @override
  String creationDeleted(String title) {
    return 'Usunięto „$title”';
  }

  @override
  String get showInLibrary => 'Pokaż w Bibliotece';

  @override
  String get pinInLibrary => 'Przypnij w Bibliotece';

  @override
  String get libraryItemNotFound =>
      'Tego elementu jeszcze nie ma w Bibliotece. Spróbuj ponownie za chwilę.';

  @override
  String creationPinned(String title) {
    return 'Przypięto „$title”';
  }

  @override
  String creationUnpinned(String title) {
    return 'Odpięto „$title”';
  }

  @override
  String pageCardUpdated(int version) {
    return 'Zaktualizowano · wersja $version';
  }

  @override
  String get madeHere => 'Stworzone tutaj';

  @override
  String madeHereEmpty(String bot) {
    return '$bot nie ma jeszcze żadnych prac.';
  }

  @override
  String get madeHereThisChat => 'Na tym czacie';

  @override
  String madeHereByBot(String bot) {
    return 'Utworzone przez: $bot';
  }

  @override
  String madeHereElsewhere(String bot) {
    return 'Inne prace: $bot';
  }

  @override
  String madeHereCount(String count) {
    return 'Stworzone tutaj ($count)';
  }

  @override
  String get sidePanelComputer => 'Komputer';

  @override
  String get madeForTicket => 'Stworzone do tego zgłoszenia';

  @override
  String get libraryCantChangePicked =>
      'Zmiany może wprowadzać tylko osoba, dla której to powstało, lub opiekunowie bota.';

  @override
  String libraryDeletedSeveral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count elementu',
      many: 'Usunięto $count elementów',
      few: 'Usunięto $count elementy',
      one: 'Usunięto 1 element',
    );
    return '$_temp0';
  }

  @override
  String librarySelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybrano $count',
      many: 'Wybrano $count',
      few: 'Wybrano $count',
      one: 'Wybrano 1',
    );
    return '$_temp0';
  }

  @override
  String get librarySortNewest => 'Najnowsze';

  @override
  String get librarySortOpened => 'Ostatnio otwierane';

  @override
  String get librarySortName => 'Nazwa';

  @override
  String get libraryScopeMine => 'Zrobione dla mnie';

  @override
  String get libraryScopeWorkspace => 'Cała przestrzeń robocza';

  @override
  String get libraryFilterSort => 'Sortowanie i filtry';

  @override
  String get creationWhoCanSee => 'Kto może to zobaczyć';

  @override
  String get libraryTile => 'Biblioteka';

  @override
  String get libraryTileHelp => 'Co stworzył';

  @override
  String get regenerateReply => 'Wygeneruj ponownie';

  @override
  String get deleteMessage => 'Usuń wiadomość';

  @override
  String get deleteMessageTitle => 'Usunąć tę wiadomość?';

  @override
  String get deleteMessageBody =>
      'Zniknie dla wszystkich uczestników tego czatu. Wiadomości wokół niej pozostaną.';

  @override
  String get messageDeleted => 'Usunięto wiadomość';

  @override
  String get findInChat => 'Znajdź na czacie';

  @override
  String get findInChatHint => 'Znajdź na tym czacie';

  @override
  String findInChatCount(int index, int count) {
    return '$index z $count';
  }

  @override
  String get findInChatNone => 'Brak wyników';

  @override
  String get findPrevious => 'Poprzednie dopasowanie';

  @override
  String get findNext => 'Następne dopasowanie';

  @override
  String get closeFind => 'Zamknij wyszukiwanie';

  @override
  String get pinTopic => 'Przypnij';

  @override
  String get unpinTopic => 'Odepnij';

  @override
  String get inAppAlertReview => 'Sprawdź';

  @override
  String get forBot => 'Dla bota';

  @override
  String get handBack => 'Oddaj kontrolę';

  @override
  String get handBackNote => 'Notatka dla bota (opcjonalnie)';

  @override
  String get handBackNoteHint =>
      'Na przykład: Zalogowano, możesz działać dalej';

  @override
  String get live => 'Na żywo';

  @override
  String get liveView => 'Podgląd na żywo';

  @override
  String get liveViewHelp =>
      'Oglądaj ten komputer na żywo i przejmij kontrolę, kiedy trzeba.';

  @override
  String get newComputer => 'Nowy komputer';

  @override
  String get newComputerHelp =>
      'Prywatny komputer należy do jednego bota. Jego pliki są oddzielone od komputera zespołu.';

  @override
  String get openLiveView => 'Otwórz podgląd na żywo';

  @override
  String get liveExpand => 'Pełny ekran';

  @override
  String get liveCopy => 'Kopiuj';

  @override
  String get liveScreenshot => 'Zrzut ekranu';

  @override
  String get liveScreenshots => 'Zrzuty ekranu';

  @override
  String get liveScreenshotsHelp =>
      'Obraz na żywo nie przechodzi przez tę sieć, więc ekran odświeża się mniej więcej co sekundę.';

  @override
  String get liveReconnecting => 'Ponowne łączenie…';

  @override
  String get liveReconnectingHelp =>
      'Połączenie z podglądem na żywo zostało przerwane (serwer może się restartować). Próbujemy ponownie; w tym czasie pokazujemy zrzuty ekranu.';

  @override
  String get liveTryAgain => 'Spróbuj ponownie';

  @override
  String get liveDroppedHelp =>
      'Nie udało się przywrócić obrazu na żywo, więc ekran odświeża się mniej więcej co sekundę. Stuknij Spróbuj ponownie.';

  @override
  String get liveMore => 'Więcej';

  @override
  String get liveSaveScreenshot => 'Zapisz zrzut ekranu';

  @override
  String get liveCopyFromComputer => 'Skopiuj z komputera';

  @override
  String get livePasteToComputer => 'Wklej na komputer';

  @override
  String get liveRotateHint => 'Obróć telefon poziomo, żeby mieć większy ekran';

  @override
  String get liveWatching => 'Podgląd';

  @override
  String get liveCopied => 'Skopiowano z komputera.';

  @override
  String get liveNothingCopied =>
      'Nic nie skopiowano. Najpierw zaznacz coś na komputerze.';

  @override
  String get livePasteEmpty => 'Twój schowek jest pusty.';

  @override
  String get liveMinimize => 'Wróć do panelu bocznego';

  @override
  String get liveShownFullScreen =>
      'Podgląd na żywo jest otwarty na pełnym ekranie.';

  @override
  String get liveStillWatching => 'Nadal oglądasz?';

  @override
  String get liveStillWatchingHelp =>
      'Komputer usypia, gdy nikt nie patrzy, żeby oszczędzać energię.';

  @override
  String get liveKeepWatching => 'Oglądaj dalej';

  @override
  String get livePausedToSavePower => 'Wstrzymano dla oszczędności energii';

  @override
  String get livePausedToSavePowerHelp =>
      'Nikt nie oglądał, więc komputer odpoczywa. Wznowienie znów go wybudzi.';

  @override
  String get liveResume => 'Wznów';

  @override
  String get paused => 'Wstrzymano';

  @override
  String get pausedUserInControl =>
      'Wstrzymano: ktoś przejął kontrolę nad ekranem';

  @override
  String get letBotUseTerminal => 'Pozwól mu używać terminala i plików';

  @override
  String get screenHandedBack => 'Oddano kontrolę nad ekranem';

  @override
  String get privateComputer => 'Prywatny komputer';

  @override
  String get profileDesktop => 'Pulpit';

  @override
  String get profileHeadless => 'Bez pulpitu';

  @override
  String get rename => 'Zmień nazwę';

  @override
  String get rightClickNextTap => 'Prawy przycisk przy następnym stuknięciu';

  @override
  String get screenshotMode =>
      'Zrzuty ekranu (obraz na żywo jest niedostępny w tej sieci)';

  @override
  String get showKeyboard => 'Klawiatura';

  @override
  String get someoneElseInControl => 'Ktoś inny ma kontrolę';

  @override
  String get switchToDesktop => 'Przełącz na pulpit';

  @override
  String get switchToHeadless => 'Przełącz na tryb bez pulpitu';

  @override
  String get switchProfileConfirm =>
      'Komputer uruchomi się ponownie, żeby przełączyć tryb. Twoje pliki zostaną zachowane, ale wszystko, co teraz działa, zatrzyma się.';

  @override
  String get switchProfileButton => 'Przełącz';

  @override
  String get switchingToDesktop => 'Przełączanie na pulpit…';

  @override
  String get switchingToHeadless => 'Przełączanie na tryb bez pulpitu…';

  @override
  String get switchedToDesktop =>
      'Przełączono na pulpit. Otwórz podgląd na żywo, żeby obserwować ekran.';

  @override
  String get switchedToHeadless =>
      'Przełączono na tryb bez pulpitu. Komputer zużywa teraz mniej pamięci.';

  @override
  String get takeControl => 'Przejmij kontrolę';

  @override
  String get takeoverCompleted => 'Oddano kontrolę';

  @override
  String get takeoverDismissed => 'Odrzucono';

  @override
  String get takeoverPrivacy =>
      'Kiedy masz kontrolę, bot jest wstrzymany i nic, co wpiszesz lub zobaczysz, nie trafia do niego.';

  @override
  String get liveShellOnTooltip =>
      'Pozwól botowi dalej korzystać z terminala i plików, gdy masz kontrolę';

  @override
  String get liveShellOffTooltip =>
      'Wstrzymaj też terminal i pliki bota, gdy masz kontrolę';

  @override
  String get liveShellOnNote =>
      'Bot może dalej korzystać z terminala i plików. Nadal nie widzi ekranu ani nie może go używać, dopóki nie oddasz kontroli.';

  @override
  String get liveShellOffNote =>
      'Bot jest całkowicie wstrzymany, dopóki nie oddasz kontroli.';

  @override
  String get teamComputer => 'Komputer zespołu';

  @override
  String get withDesktop => 'Z pulpitem';

  @override
  String get withDesktopHelp =>
      'Dodaje ekran do oglądania na żywo; zużywa więcej pamięci';

  @override
  String get youAreInControl => 'Masz kontrolę';

  @override
  String botAsksForHelp(String reason) {
    return 'Bot prosi: $reason';
  }

  @override
  String botNeedsHelp(String bot) {
    return '$bot potrzebuje twojej pomocy';
  }

  @override
  String deleteComputerConfirm(String name) {
    return 'Usunąć $name? Jego pliki, migawki i punkty przywracania też zostaną usunięte.';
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
    return 'Komputer: $bot';
  }

  @override
  String get micPermissionNeeded =>
      'Zezwól na dostęp do mikrofonu, żeby dyktować.';

  @override
  String get dictationEmpty => 'Nie wykryto mowy. Spróbuj ponownie.';

  @override
  String get startCall => 'Rozpocznij rozmowę głosową';

  @override
  String get stopDictation => 'Zatrzymaj i zapisz jako tekst';

  @override
  String get dictate => 'Dyktuj';

  @override
  String get dictateOnDevice => 'Dyktuj na tym urządzeniu';

  @override
  String get stopListening => 'Zatrzymaj słuchanie';

  @override
  String get dictationRetry => 'Spróbuj ponownie';

  @override
  String get dictationSayAgain => 'Powiedz jeszcze raz';

  @override
  String get dictationFailed => 'Nie udało się zamienić tego na tekst.';

  @override
  String get dictationFailedUseDevice =>
      'Nie udało się zamienić tego na tekst. Powiedz jeszcze raz, a posłucha samo urządzenie.';

  @override
  String get dictationNoServiceUseDevice =>
      'Dyktowanie nie jest skonfigurowane dla tej przestrzeni roboczej. Zamiast tego może słuchać twoje urządzenie.';

  @override
  String get dictationDeviceFailed =>
      'Dyktowanie na urządzeniu przestało działać, więc mikrofon wrócił do Casama.';

  @override
  String get dictationDevicePermission =>
      'Zezwól na rozpoznawanie mowy, żeby dyktować na tym urządzeniu.';

  @override
  String get readAloud => 'Przeczytaj na głos';

  @override
  String get callConnecting => 'Łączenie…';

  @override
  String get callLive => 'Na żywo';

  @override
  String get callEnded => 'Rozmowa zakończona';

  @override
  String get callEndedIdle => 'Zakończono rozmowę głosową po 2 minutach ciszy.';

  @override
  String get callFailed => 'Nie udało się połączyć rozmowy głosowej.';

  @override
  String get callListening => 'Słucha';

  @override
  String get callSpeaking => 'Mówi';

  @override
  String get callWorking => 'Pracuje nad tym';

  @override
  String get callMutedState => 'Wyciszono';

  @override
  String get callCaptions => 'Napisy';

  @override
  String get callSpeaker => 'Głośnik';

  @override
  String get callEarpiece => 'Telefon';

  @override
  String get callBluetooth => 'Bluetooth';

  @override
  String get callHeadphones => 'Słuchawki';

  @override
  String get callAudioOutput => 'Odtwarzaj rozmowę głosową przez';

  @override
  String toolDoing(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'Zmienia swoje zdjęcie',
      'memory_search': 'Przeszukuje zapisy w pamięci',
      'memory_write': 'Zapisuje to w pamięci',
      'memory': 'Aktualizuje swoją pamięć',
      'knowledge_search': 'Przeszukuje bazę wiedzy',
      'web_search': 'Przeszukuje sieć',
      'web': 'Czyta stronę internetową',
      'browser_open': 'Otwiera stronę internetową',
      'browser_click': 'Klika na stronie',
      'browser_type': 'Wpisuje tekst na stronie',
      'browser_press': 'Naciska klawisz',
      'browser_scroll': 'Przewija stronę',
      'browser_look': 'Przegląda stronę',
      'desktop_click': 'Klika na ekranie',
      'desktop_type': 'Pisze',
      'desktop_press': 'Naciska klawisze',
      'desktop_launch': 'Otwiera aplikację',
      'desktop_look': 'Spogląda na ekran',
      'shell': 'Pracuje na swoim komputerze',
      'files_read': 'Czyta plik',
      'files_write': 'Zapisuje plik',
      'files_list': 'Przegląda pliki',
      'files_search': 'Przeszukuje pliki',
      'files_from_chat': 'Pobiera plik z czatu',
      'http': 'Łączy się z usługą',
      'data_search': 'Szuka danych',
      'data_call': 'Pobiera dane',
      'skills_load': 'Przygotowuje umiejętność',
      'skills_create': 'Uczy się nowej umiejętności',
      'skills_update': 'Ulepsza umiejętność',
      'checkpoint': 'Zapisuje punkt przywracania',
      'computer_restart': 'Restartuje swój komputer',
      'takeover': 'Prosi o przejęcie kontroli',
      'delegate': 'Pyta pomocnika',
      'routines_list': 'Sprawdza twoje rutyny',
      'routines_create': 'Konfiguruje rutynę',
      'routines_update': 'Aktualizuje rutynę',
      'routines_delete': 'Usuwa rutynę',
      'watchers_create': 'Konfiguruje obserwację',
      'watchers_list': 'Sprawdza twoje obserwacje',
      'watchers_delete': 'Usuwa obserwację',
      'tasks_list': 'Sprawdza twoje zadania',
      'tasks_create': 'Dodaje zadanie',
      'tasks': 'Aktualizuje twoje zadania',
      'notify_user': 'Wysyła ci wiadomość',
      'usage_report': 'Sprawdza użycie',
      'device_read': 'Odczytuje dane urządzenia',
      'device_access': 'Prosi o dostęp do urządzenia',
      'pages_publish': 'Publikuje stronę',
      'pages': 'Aktualizuje stronę',
      'media': 'Tworzy obraz',
      'media_video': 'Tworzy wideo',
      'bots_create': 'Tworzy nowego bota',
      'bots_update': 'Aktualizuje bota',
      'bots_list': 'Sprawdza twoje boty',
      'bots_archive': 'Archiwizuje bota',
      'channel_send': 'Wysyła wiadomość',
      'links_ask': 'Pyta asystenta kontaktu',
      'logins_list': 'Sprawdza zapisane logowania',
      'replay_run': 'Powtarza zapisane kroki',
      'replay_save': 'Zapisuje te kroki',
      'setup_apply': 'Sugeruje konfigurację',
      'sidebar_organize': 'Porządkuje pasek boczny',
      'suggestions_add': 'Dodaje sugestię',
      'teach_save_draft': 'Zapisuje szkic umiejętności',
      'welcome_name': 'Wybiera nazwę',
      'secrets_request': 'Prosi cię o sekret',
      'pages_list': 'Sprawdza twoje strony',
      'pages_share': 'Zmienia dostęp do strony',
      'projects_create': 'Rozpoczyna projekt',
      'projects_status': 'Sprawdza projekt',
      'projects_update': 'Aktualizuje projekt',
      'projects': 'Planuje projekt',
      'payments': 'Prosi o zgodę na płatność',
      'voice_call': 'Dzwoni do firmy',
      'voice_call_user': 'Dzwoni do ciebie',
      'tools_load': 'Przygotowuje się',
      'ui_show': 'Pokazuje ci coś',
      'start_task': 'Zaczyna to na czacie',
      'adult_sites_turn_on': 'Prosi o włączenie witryn dla dorosłych',
      'connections_attach': 'Zaczyna używać aplikacji',
      'mail_send': 'Wysyła e-mail',
      'mail_claim': 'Pobiera adres e-mail',
      'other': 'Pracuje nad tym',
    });
    return '$_temp0';
  }

  @override
  String toolDid(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'Zmieniono zdjęcie',
      'memory_search': 'Przeszukano zapisy w pamięci',
      'memory_write': 'Zapisano w pamięci',
      'memory': 'Zaktualizowano pamięć',
      'knowledge_search': 'Przeszukano bazę wiedzy',
      'web_search': 'Przeszukano sieć',
      'web': 'Przeczytano stronę internetową',
      'browser_open': 'Otwarto stronę internetową',
      'browser_click': 'Kliknięto na stronie',
      'browser_type': 'Wpisano tekst na stronie',
      'browser_press': 'Naciśnięto klawisz',
      'browser_scroll': 'Przewinięto stronę',
      'browser_look': 'Obejrzano stronę',
      'desktop_click': 'Kliknięto na ekranie',
      'desktop_type': 'Wpisano tekst',
      'desktop_press': 'Naciśnięto klawisze',
      'desktop_launch': 'Otwarto aplikację',
      'desktop_look': 'Sprawdzono ekran',
      'shell': 'Wykonano pracę na komputerze',
      'files_read': 'Przeczytano plik',
      'files_write': 'Zapisano plik',
      'files_list': 'Przejrzano pliki',
      'files_search': 'Przeszukano pliki',
      'files_from_chat': 'Pobrano plik z czatu',
      'http': 'Połączono z usługą',
      'data_search': 'Poszukano danych',
      'data_call': 'Pobrano dane',
      'skills_load': 'Użyto umiejętności',
      'skills_create': 'Nauczono się nowej umiejętności',
      'skills_update': 'Ulepszono umiejętność',
      'checkpoint': 'Zapisano punkt przywracania',
      'computer_restart': 'Zrestartowano komputer',
      'takeover': 'Poproszono o przejęcie kontroli',
      'delegate': 'Zapytano pomocnika',
      'routines_list': 'Sprawdzono rutyny',
      'routines_create': 'Skonfigurowano rutynę',
      'routines_update': 'Zaktualizowano rutynę',
      'routines_delete': 'Usunięto rutynę',
      'watchers_create': 'Skonfigurowano obserwację',
      'watchers_list': 'Sprawdzono obserwacje',
      'watchers_delete': 'Usunięto obserwację',
      'tasks_list': 'Sprawdzono zadania',
      'tasks_create': 'Dodano zadanie',
      'tasks': 'Zaktualizowano zadania',
      'notify_user': 'Wysłano ci wiadomość',
      'usage_report': 'Sprawdzono użycie',
      'device_read': 'Odczytano dane urządzenia',
      'device_access': 'Poproszono o dostęp do urządzenia',
      'pages_publish': 'Opublikowano stronę',
      'pages': 'Zaktualizowano stronę',
      'media': 'Utworzono obraz',
      'media_video': 'Utworzono wideo',
      'bots_create': 'Utworzono nowego bota',
      'bots_update': 'Zaktualizowano bota',
      'bots_list': 'Sprawdzono boty',
      'bots_archive': 'Zarchiwizowano bota',
      'channel_send': 'Wysłano wiadomość',
      'links_ask': 'Zapytano asystenta kontaktu',
      'logins_list': 'Sprawdzono zapisane logowania',
      'replay_run': 'Powtórzono zapisane kroki',
      'replay_save': 'Zapisano te kroki',
      'setup_apply': 'Zaproponowano konfigurację',
      'sidebar_organize': 'Uporządkowano pasek boczny',
      'suggestions_add': 'Dodano sugestię',
      'teach_save_draft': 'Zapisano szkic umiejętności',
      'welcome_name': 'Wybrano nazwę',
      'secrets_request': 'Poproszono cię o sekret',
      'pages_list': 'Sprawdzono strony',
      'pages_share': 'Zmieniono dostęp do strony',
      'projects_create': 'Rozpoczęto projekt',
      'projects_status': 'Sprawdzono projekt',
      'projects_update': 'Zaktualizowano projekt',
      'projects': 'Zaplanowano projekt',
      'payments': 'Poproszono o zgodę na płatność',
      'voice_call': 'Zadzwoniono do firmy',
      'voice_call_user': 'Zadzwoniono do ciebie',
      'tools_load': 'Gotowe do pracy',
      'ui_show': 'Pokazano ci coś',
      'start_task': 'Rozpoczęto na czacie',
      'adult_sites_turn_on': 'Poproszono o włączenie witryn dla dorosłych',
      'connections_attach': 'Rozpoczęto używanie aplikacji',
      'mail_send': 'Wysłano e-mail',
      'mail_claim': 'Pobrano adres e-mail',
      'other': 'Gotowe',
    });
    return '$_temp0';
  }

  @override
  String toolUsingApp(String app) {
    return 'Używa $app';
  }

  @override
  String toolUsedApp(String app) {
    return 'Użyto $app';
  }

  @override
  String get toolDetails => 'Szczegóły';

  @override
  String approvalAsking(String bot) {
    return '$bot najpierw pyta o zgodę';
  }

  @override
  String get approvalLookClosely => 'Przyjrzyj się uważnie, zanim zezwolisz';

  @override
  String approvalAttachConnection(String app) {
    return 'Zacznij używać aplikacji $app, która jest już połączona w tej przestrzeni roboczej';
  }

  @override
  String approvalDontAskAgain(String bot) {
    return 'Pozwól $bot robić to bez pytania';
  }

  @override
  String get pageShareToPublic => 'Każdy z linkiem będzie mógł to otworzyć';

  @override
  String get pageShareToWorkspace =>
      'Każdy w tej przestrzeni roboczej będzie mógł to otworzyć';

  @override
  String get pageShareToPrivate =>
      'Tylko ty będziesz mieć możliwość otwarcia tego';

  @override
  String approvalAllowedLine(String what) {
    return 'Zezwolono: $what';
  }

  @override
  String approvalDeclinedLine(String what) {
    return 'Odrzucono: $what';
  }

  @override
  String approvalExpiredLine(String what) {
    return 'Nie odpowiedziano na czas: $what';
  }

  @override
  String approvalStepFailed(String what) {
    return 'Zezwolono, ale to nie zadziałało: $what';
  }

  @override
  String approvalStepFailedWhy(String what, String reason) {
    return 'Zezwolono, ale to nie zadziałało: $what. $reason';
  }

  @override
  String get callToolFailed => 'To nie zadziałało';

  @override
  String get callToolNeedsOk => 'Potrzebuje twojej zgody, żeby przejść dalej';

  @override
  String get callToolAllow => 'Zezwól';

  @override
  String get callToolNotNow => 'Nie teraz';

  @override
  String get callToolAllowed => 'Zezwolono. Wynik pojawi się na czacie';

  @override
  String get callToolDeclined => 'Wybrano „Nie teraz”';

  @override
  String get callToolBackground => 'Nadal pracuje. Wynik pojawi się na czacie';

  @override
  String get callToolInChat => 'Wynik pojawi się na czacie';

  @override
  String callToolSeconds(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString s';
  }

  @override
  String get callNeedsKeyTitle => 'Rozmowy wymagają klucza Google AI';

  @override
  String get callNeedsKeyBody =>
      'Rozmowy na żywo działają na Google Gemini Live, więc ta przestrzeń robocza potrzebuje klucza Google AI. Służy on tylko do rozmów: czytanie na głos, dyktowanie, obrazy i wideo działają przez OpenRouter. Google udostępnia darmowy klucz w AI Studio: utwórz go tam, a potem dodaj w Kluczach modeli i rozmowy od razu zaczną działać. Klucze mogą dodawać tylko właściciele i administratorzy przestrzeni roboczej.';

  @override
  String get callAddKey => 'Dodaj klucz Google AI';

  @override
  String get callGetFreeKey => 'Pobierz darmowy klucz od Google';

  @override
  String get callMicUnmute => 'Włącz mikr.';

  @override
  String get videoUnmute => 'Włącz dźwięk';

  @override
  String get callMicMute => 'Wycisz';

  @override
  String get videoMute => 'Wycisz dźwięk';

  @override
  String get hangUp => 'Rozłącz';

  @override
  String callWith(String bot) {
    return 'Rozmowa z $bot';
  }

  @override
  String callSwitchTitle(String from, String to) {
    return 'Zakończyć rozmowę głosową z $from i zadzwonić do $to?';
  }

  @override
  String get callSwitchBody =>
      'Możesz prowadzić tylko jedną rozmowę naraz. Bieżąca zostanie najpierw zapisana na swoim czacie.';

  @override
  String get callSwitchConfirm => 'Zakończ i zadzwoń';

  @override
  String get callVoiceConsentTitle => 'Twój głos trafia do Google';

  @override
  String get callVoiceConsentBody =>
      'Podczas rozmowy na żywo Casama wysyła twój głos i to, co mówisz, bezpośrednio do Google Gemini Live, które słucha i wypowiada odpowiedzi twojego bota. W Casama Cloud słowa z rozmowy trafiają też przez OpenRouter do DeepSeek (do generowania odpowiedzi) oraz do TypeSafe, Perplexity i OpenAI (do kontroli bezpieczeństwa i sprawdzania działań), na zasadach równorzędnej ochrony danych i nigdy do trenowania AI. Nic nie jest wysyłane, dopóki nie wyrazisz zgody. Możesz to zatrzymać w dowolnej chwili w Ustawieniach › Prywatność.';

  @override
  String get callVoiceConsentAgree => 'Zgadzam się, zadzwoń';

  @override
  String get callVoiceConsentNotNow => 'Nie teraz';

  @override
  String get callEndedLost =>
      'Rozmowa głosowa zakończyła się, ponieważ połączenie było zerwane zbyt długo.';

  @override
  String get callMinimize => 'Minimalizuj';

  @override
  String get callEndCall => 'Zakończ rozmowę';

  @override
  String get callEndAndAnswer => 'Zakończ i odbierz';

  @override
  String get callReconnecting => 'Ponowne łączenie…';

  @override
  String callMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '1 minuta',
      zero: 'poniżej minuty',
    );
    return '$_temp0';
  }

  @override
  String callBubbleLabel(String bot, String time) {
    return 'Rozmowa z $bot, $time, stuknij, aby wrócić';
  }

  @override
  String callReturnBar(String bot) {
    return 'Trwa rozmowa z $bot, stuknij, aby wrócić';
  }

  @override
  String get callOpen => 'Otwórz rozmowę';

  @override
  String get callOnHold => 'Wstrzymana';

  @override
  String get callNotificationLive => 'Trwa rozmowa';

  @override
  String get callNotificationMuted => 'Wyciszono';

  @override
  String get callNotificationChannel => 'Rozmowy';

  @override
  String callTabTitle(String time) {
    return 'Trwa rozmowa · $time';
  }

  @override
  String get callMenuShow => 'Pokaż rozmowę';

  @override
  String get callJobWorking => 'Pracuje nad tym';

  @override
  String callJobStrip(String task) {
    return 'Pracuje nad: $task';
  }

  @override
  String callJobNeedsYou(String task) {
    return 'Czeka na ciebie: $task';
  }

  @override
  String get callTileWatching => 'Podgląd na żywo';

  @override
  String get callTileDone => 'Gotowe';

  @override
  String get callTileNeedsYou => 'Czeka na ciebie';

  @override
  String callTileLabel(String state) {
    return 'Ekran bota, $state. Stuknij, aby powiększyć';
  }

  @override
  String get callTileHide => 'Ukryj ekran';

  @override
  String get screenCardLive => 'na żywo';

  @override
  String screenCardLabel(String bot, String state) {
    return 'Ekran $bot, $state';
  }

  @override
  String get screenCardOpen => 'Otwórz pełny ekran';

  @override
  String get screenCardYouHave => 'Sterujesz ekranem';

  @override
  String screenCardHeldBy(String name) {
    return '$name steruje ekranem';
  }

  @override
  String get screenCardMore => 'Więcej opcji';

  @override
  String screenCardIntro(String bot) {
    return 'Ekran $bot. Stuknij, aby oglądać, przeciągnij, aby przesunąć.';
  }

  @override
  String get screenCardHideForNow => 'Ukryj na razie';

  @override
  String get screenCardDontShow => 'Nie pokazuj automatycznie';

  @override
  String get screenCardTurnedOff =>
      'Karta ekranu jest wyłączona. Włącz ją ponownie w Ustawieniach.';

  @override
  String get screenCardOfferOff =>
      'Często ukrywasz kartę ekranu? Możesz ją wyłączyć.';

  @override
  String get screenCardTurnOff => 'Wyłącz';

  @override
  String screenCardNeedsYou(String bot) {
    return '$bot potrzebuje cię na ekranie';
  }

  @override
  String callRecapTitle(String length) {
    return 'Rozmowa · $length';
  }

  @override
  String get callRecapStarted => 'Rozpoczęto podczas rozmowy głosowej';

  @override
  String get callRecapTaskDone => 'Gotowe';

  @override
  String get callRecapTaskFailed => 'Nie dokończono';

  @override
  String get callRecapTaskStopped => 'Zatrzymano';

  @override
  String get callRecapTaskRunning => 'Nadal pracuje';

  @override
  String get callRecapOpenRun => 'Zobacz, co zrobił';

  @override
  String get summarizeCalls => 'Podsumowuj rozmowy';

  @override
  String get summarizeCallsHelp =>
      'Po każdej rozmowie jej karta pokazuje, czego dotyczyła i co dalej. Zużywa trochę zasobów małego modelu bota.';

  @override
  String callCardVoice(String length) {
    return 'Rozmowa głosowa · $length';
  }

  @override
  String callCardPhone(String length) {
    return 'Rozmowa telefoniczna · $length';
  }

  @override
  String callCardDropped(String length) {
    return 'Połączenie przerwane · $length';
  }

  @override
  String callCardMissed(String name) {
    return 'Nieodebrane połączenie od $name';
  }

  @override
  String callCardLive(String name) {
    return 'Trwa rozmowa z $name';
  }

  @override
  String get callCardLiveElsewhere => 'Trwa rozmowa na innym urządzeniu';

  @override
  String get callCardReturn => 'Wróć do rozmowy';

  @override
  String callCardBotHungUp(String name) {
    return '$name kończy połączenie';
  }

  @override
  String get callCardEndedQuiet => 'Zakończono po dłuższym okresie ciszy';

  @override
  String get callCardEndedLimit =>
      'Zakończono po osiągnięciu limitu rozmowy głosowej';

  @override
  String get callCardWritingSummary => 'Pisze podsumowanie…';

  @override
  String callCardSummaryBy(String name) {
    return 'Podsumowanie: $name';
  }

  @override
  String get callCardNextSteps => 'Następne kroki';

  @override
  String get callCardDoIt => 'Zrób to';

  @override
  String get callCardDismissStep => 'Odrzuć';

  @override
  String get callCardStepStarted => 'Rozpoczęto';

  @override
  String get callCardStepFailed =>
      'Nie udało się tego uruchomić. Spróbuj ponownie.';

  @override
  String get callCardDoneOnCall => 'Zrobiono podczas rozmowy głosowej';

  @override
  String callCardMore(int count) {
    return 'jeszcze $count';
  }

  @override
  String callCardTranscript(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Transkrypcja · $count wypowiedzi',
      many: 'Transkrypcja · $count wypowiedzi',
      few: 'Transkrypcja · $count wypowiedzi',
      one: 'Transkrypcja · 1 wypowiedź',
    );
    return '$_temp0';
  }

  @override
  String get callCardTranscriptTitle => 'Transkrypcja';

  @override
  String get callCardSearchTranscript => 'Szukaj w transkrypcji';

  @override
  String get callCardNoMatches => 'Brak wyników';

  @override
  String get callCardYou => 'Ty';

  @override
  String get callCardCallBack => 'Oddzwoń';

  @override
  String get callCardCopy => 'Kopiuj';

  @override
  String get callCardCopied => 'Skopiowano';

  @override
  String get callCardShare => 'Udostępnij';

  @override
  String get callCardMoreActions => 'Więcej';

  @override
  String get callCardDelete => 'Usuń rozmowę';

  @override
  String get callCardDeleteTitle => 'Usunąć tę rozmowę głosową?';

  @override
  String get callCardDeleteBody =>
      'Jej karta i transkrypcja znikną z tego czatu. Zadania, które rozpoczęła, zachowają swoje wyniki.';

  @override
  String get callCardDeleted => 'Usunięto rozmowę';

  @override
  String get callCardDeleteFailed => 'Nie udało się usunąć rozmowy głosowej';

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

    return 'Odpowiedź zaczęła się po $msString ms';
  }

  @override
  String get voiceSettings => 'Głos';

  @override
  String get voiceSettingsHelp =>
      'Głos do czytania na głos oraz narzędzia bota podczas rozmów';

  @override
  String get callTools => 'Narzędzia podczas rozmów';

  @override
  String get callToolsHelp =>
      'Rozmowy obejmują już pamięć, wyszukiwanie w sieci, wiadomości do ciebie, rutyny i zgłoszenia, a większe zadania przekazują na czat. Dodaj narzędzia połączonych aplikacji, z których bot ma korzystać na żywo; każde z nich nieznacznie zwiększa koszt rozmowy.';

  @override
  String get callToolsNone =>
      'Ten bot nie ma jeszcze włączonych połączonych aplikacji. Włącz jedną w jego Integracjach, a potem wybierz tutaj jej narzędzia.';

  @override
  String get openIntegrations => 'Otwórz Integracje';

  @override
  String callToolsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodano $countString narzędzia połączonych aplikacji',
      many: 'Dodano $countString narzędzi połączonych aplikacji',
      few: 'Dodano $countString narzędzia połączonych aplikacji',
      one: 'Dodano 1 narzędzie połączonej aplikacji',
      zero: 'Tylko wbudowane narzędzia głosowe',
    );
    return '$_temp0';
  }

  @override
  String get voiceId => 'ID głosu (opcjonalnie)';

  @override
  String get voiceIdHelp =>
      'Nazwa głosu Gemini, na przykład Kore lub Puck; puste pole używa Kore';

  @override
  String get useThisComputer => 'Użyj tego komputera dla botów';

  @override
  String get companionDesktopOnly =>
      'Tylko aplikacja na komputer (macOS, Windows, Linux) może działać jako komputer bota.';

  @override
  String get companionIntro =>
      'Pozwól wybranym botom pracować na tym komputerze: uruchamiać polecenia, edytować pliki we wskazanych folderach, przeglądać sieć i korzystać z aplikacji. Wszystko, co robią, widać na ekranie i można to zatrzymać. Wyłączone, dopóki nie zatwierdzisz każdej funkcji.';

  @override
  String get thisComputer => 'Ten komputer';

  @override
  String get companionOnline =>
      'Włączone: dopuszczone boty mogą korzystać z tego komputera';

  @override
  String get companionError =>
      'Nie można połączyć się z Casama; ponawianie próby';

  @override
  String get companionOff => 'Wyłączone';

  @override
  String get companionCapabilities => 'Co boty mogą robić';

  @override
  String get companionCapabilitiesHelp =>
      'Zatwierdź każdą funkcję. Przy działaniach wysokiego ryzyka bot zawsze pyta, niezależnie od swojej autonomii.';

  @override
  String get capShell => 'Uruchamiać polecenia (w udostępnionych folderach)';

  @override
  String get capFiles =>
      'Odczytywać i edytować pliki w udostępnionych folderach';

  @override
  String get capBrowser =>
      'Korzystać z przeglądarki (własnej, oddzielnej od twojej)';

  @override
  String get capDesktop => 'Korzystać z aplikacji na komputerze';

  @override
  String get sharedFolders => 'Udostępnione foldery';

  @override
  String get sharedFoldersHelp => 'Boty mają dostęp tylko do tych folderów.';

  @override
  String get addFolder => 'Dodaj folder';

  @override
  String get botsAllowed => 'Dopuszczone boty';

  @override
  String get botsAllowedHelp =>
      'Dopuszczone boty mogą też pracować na tym komputerze. Każdy zachowuje własny komputer i używa go, chyba że zadanie wymaga tego tutaj.';

  @override
  String get worksOnTitle => 'Działa na';

  @override
  String worksOnSubtitle(String bot) {
    return 'Gdzie $bot uruchamia polecenia, korzysta z plików i przegląda sieć dla ciebie.';
  }

  @override
  String get worksOnAuto => 'Automatycznie';

  @override
  String worksOnAutoHelp(String bot) {
    return '$bot wybiera dla każdego kroku: własny komputer, chyba że zadanie wymaga twojego.';
  }

  @override
  String get worksOnBot => 'Tylko komputer bota';

  @override
  String get worksOnBotHelp => 'Twój komputer w ogóle nie jest używany.';

  @override
  String get worksOnMine => 'Tylko mój komputer';

  @override
  String get worksOnMineHelp =>
      'Wszystko dzieje się na twoim komputerze, więc musi być włączony.';

  @override
  String worksOnMineHelpNamed(String computer) {
    return 'Wszystko dzieje się na $computer, więc musi być włączony.';
  }

  @override
  String worksOnLine(String mode) {
    return 'Działa na: $mode';
  }

  @override
  String placesTitle(String bot) {
    return 'Gdzie pracuje $bot';
  }

  @override
  String get placesSubtitle =>
      'Wybierz komputer do podglądu tutaj. Opcja „Działa na” decyduje, gdzie bot wykonuje swoją pracę.';

  @override
  String placesBarLabel(String computer, String mode) {
    return 'Widoczny: $computer. Działa na: $mode. Zmień';
  }

  @override
  String get placeYoursOnline => 'Twój komputer · Online';

  @override
  String get placeYoursOffline => 'Twój komputer · Offline';

  @override
  String get placeTeamComputer => 'Komputer zespołu';

  @override
  String placeBotsOwn(String bot) {
    return 'Własny komputer: $bot';
  }

  @override
  String actionOnComputer(String action, String computer) {
    return '$action na $computer';
  }

  @override
  String get botYourComputer => 'Twój komputer';

  @override
  String botYourComputerLine(String computer, String mode) {
    return '$computer · $mode';
  }

  @override
  String get botYourComputerNone =>
      'Brak dostępu do żadnego z twoich komputerów';

  @override
  String botYourComputerHow(String bot) {
    return 'Żeby pozwolić $bot pracować też na twoim komputerze, otwórz Casama na tym komputerze i włącz tę opcję w Ustawienia → Użyj tego komputera dla botów → Dopuszczone boty. Własny komputer zachowuje tak czy inaczej.';
  }

  @override
  String get routineWhere => 'Gdzie działa';

  @override
  String get routineWhereHelp =>
      'Gdzie ta rutyna uruchamia polecenia i korzysta z plików.';

  @override
  String get routineWhereBot => 'Komputer bota';

  @override
  String get routineWhereBotHelp =>
      'Działa niezależnie od tego, czy twój komputer jest włączony.';

  @override
  String get routineWhereMine => 'Mój komputer, gdy jest włączony';

  @override
  String get routineWhereMineHelp =>
      'Do pracy na twoich plikach i aplikacjach. Uruchomienie zgłosi, jeśli komputer był wyłączony.';

  @override
  String get routineUsesComputer => 'Używa komputera';

  @override
  String get routineUsesComputerOn =>
      'Może zapisywać pliki, uruchamiać polecenia i przeglądać strony.';

  @override
  String get routineUsesComputerOff =>
      'Odczytuje tylko aplikacje, sieć i pamięć. Działa szybciej i nigdy nie wybudza komputera.';

  @override
  String get computerBotsAllowed => 'Dopuszczone boty';

  @override
  String get unpairComputer => 'Przestań używać tego komputera i rozłącz go';

  @override
  String botActingHere(String bot, String action) {
    return '$bot pracuje na tym komputerze: $action';
  }

  @override
  String get quickAsk => 'Szybkie pytanie';

  @override
  String get quickAskHint => 'Zapytaj bota o cokolwiek…';

  @override
  String get bot => 'Bot';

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
  String get cloudModelsTitle => 'Modele w chmurze';

  @override
  String get cloudModelsHelp =>
      'Działa na każdym serwerze Cloud w ciągu kilku sekund.';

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
  String get connectionsTitle => 'Połączenia aplikacji';

  @override
  String get connectionsServerComposio => 'Konto Composio Casama';

  @override
  String get connectionsServerComposioHelp =>
      'Aplikacje bez własnego logowania łączą się jednym kliknięciem przez konto Composio tego serwera.';

  @override
  String get connectionsOwnAccounts => 'Własne konta użytkowników';

  @override
  String get connectionsOwnAccountsHelp =>
      'Każda osoba korzysta z własnego konta Composio, Pipedream lub Zapier.';

  @override
  String get connectionsNoComposioKey =>
      'Dodaj COMPOSIO_API_KEY na tym serwerze, żeby korzystać z konta Casama.';

  @override
  String get connectionsGoogleTitle => 'Aplikacje Google';

  @override
  String get connectionsGoogleComposio => 'Przez Composio';

  @override
  String get connectionsGoogleComposioHelp =>
      'Gmail, Kalendarz, Dysk i inne działają od razu.';

  @override
  String get connectionsGoogleDirect => 'Własne serwery Google';

  @override
  String get connectionsGoogleDirectHelp =>
      'Wymaga rejestracji w Google Workspace Developer Preview.';

  @override
  String get notInstanceOwner =>
      'Tylko właściciel instancji może otworzyć konsolę administratora.';

  @override
  String get runs24h => 'Uruchomienia (24 godz.)';

  @override
  String get failedRuns24h => 'Nieudane uruchomienia (24 godz.)';

  @override
  String get cost24h => 'Wydatki (24 godz.)';

  @override
  String get computersRunning => 'Działające komputery';

  @override
  String get devicesOnline => 'Komputery osobiste online';

  @override
  String get editQuotas => 'Edytuj limity';

  @override
  String get maxBots => 'Limit botów';

  @override
  String get monthlyUsd => 'Miesięczny limit wydatków (USD)';

  @override
  String updateAvailable(String latest, String current) {
    return 'Dostępna jest wersja Casama $latest (używasz $current)';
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
      other: '$nString przestrzeni roboczej',
      many: '$nString przestrzeni roboczych',
      few: '$nString przestrzenie robocze',
      one: '1 przestrzeń robocza',
    );
    return '$_temp0';
  }

  @override
  String lastSignIn(String when) {
    return 'zalogowano $when';
  }

  @override
  String quotasFor(String name) {
    return 'Limity dla: $name';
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
      other: '$nString osoby',
      many: '$nString osób',
      few: '$nString osoby',
      one: '1 osoba',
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
      other: '$nString bota',
      many: '$nString botów',
      few: '$nString boty',
      one: '1 bot',
    );
    return '$_temp0';
  }

  @override
  String cost30d(String usd) {
    return '$usd w ciągu 30 dni';
  }

  @override
  String get connectingToServer => 'Łączenie z Casama…';

  @override
  String get cannotReachServer => 'Nie można połączyć się z serwerem Casama';

  @override
  String get connectionFailed =>
      'Nie udało się połączyć z serwerem Casama. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get serverNotResponding =>
      'Twój serwer Casama teraz nie odpowiada. Spróbuj ponownie za chwilę.';

  @override
  String cannotReachServerHelp(String url) {
    return 'Sprawdź połączenie albo upewnij się, że serwer pod adresem $url działa.';
  }

  @override
  String get serverUnreachableBody =>
      'Sprawdź, czy masz połączenie z siecią. Jeśli tak, serwer może się właśnie uruchamiać ponownie – będziemy próbować dalej.';

  @override
  String retryingIn(int seconds) {
    return 'Ponowna próba za $seconds s';
  }

  @override
  String get retryingNow => 'Próbowanie…';

  @override
  String get upgradeTitle => 'Ulepsz swój plan';

  @override
  String get upgrade => 'Ulepsz';

  @override
  String get notNow => 'Nie teraz';

  @override
  String get seePlans => 'Zobacz plany';

  @override
  String get billing => 'Rozliczenia';

  @override
  String get billingOffSelfHosted =>
      'Rozliczenia na tym serwerze są wyłączone. Działa na własnej licencji: użytek osobisty dla jednej osoby jest bezpłatny, a zespoły korzystają z wersji firmowej.';

  @override
  String get restorePurchases => 'Przywróć zakupy';

  @override
  String get restoreStarted => 'Sprawdzanie zakupów…';

  @override
  String get plans => 'Plany';

  @override
  String get currentPlan => 'Obecny plan';

  @override
  String subscribeFor(String price) {
    return 'Subskrybuj za $price';
  }

  @override
  String get subscribeOnWeb => 'Subskrybuj w sieci';

  @override
  String get credits => 'Kredyty';

  @override
  String get creditHistory => 'Historia kredytów';

  @override
  String get creditReasonPurchase => 'Kupiono kredyty';

  @override
  String get creditReasonGrant => 'Dodano kredyty';

  @override
  String get creditReasonRefund => 'Zwrot';

  @override
  String get creditReasonAdjustment => 'Korekta';

  @override
  String get creditReasonExpire => 'Kredyty wygasły';

  @override
  String limitBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bota',
      many: '$countString botów',
      few: '$countString boty',
      one: '1 bot',
    );
    return '$_temp0';
  }

  @override
  String get limitBotsUnlimited => 'Nielimitowane boty';

  @override
  String get unlimitedValue => 'Bez limitu';

  @override
  String trialDaysFree(int n) {
    return '$n dni za darmo';
  }

  @override
  String get extraPeople => 'Dodatkowe osoby';

  @override
  String extraPeopleHelp(String price, int seats) {
    return '$price za osobę miesięcznie, ponad $seats wliczone w twój plan.';
  }

  @override
  String get extraPeopleSaved => 'Zaktualizowano liczbę dodatkowych osób';

  @override
  String limitComputerHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString godz. komputera miesięcznie';
  }

  @override
  String limitCredits(String amount) {
    return '$amount kredytów miesięcznie';
  }

  @override
  String get viaWeb => 'Rozliczane w przeglądarce';

  @override
  String get viaAppStore => 'Rozliczane przez App Store';

  @override
  String get viaGooglePlay => 'Rozliczane przez Google Play';

  @override
  String get yourPlan => 'Twój plan';

  @override
  String planEndsOn(String date) {
    return 'Kończy się $date';
  }

  @override
  String planRenewsOn(String date) {
    return 'Odnawia się $date';
  }

  @override
  String creditsBalance(String amount) {
    return 'Kredyty: $amount';
  }

  @override
  String get manageSubscription => 'Zarządzaj subskrypcją';

  @override
  String get compViaCasama => 'Bezpłatnie od Casama';

  @override
  String compFreeUntil(String date) {
    return 'Bezpłatnie do $date';
  }

  @override
  String testPurchaseLimits(String credits, String daily) {
    return 'Zakup testowy. Obowiązują limity testera: $credits kredytów miesięcznie i $daily dziennie.';
  }

  @override
  String compKeepPlan(String plan) {
    return 'Zachowaj plan $plan';
  }

  @override
  String get haveGiftCode => 'Masz kod podarunkowy?';

  @override
  String get redeemCodeTitle => 'Zrealizuj kod podarunkowy';

  @override
  String get redeemCodeIntro =>
      'Wpisz otrzymany kod. Plan trafi do wybranej przestrzeni roboczej bez żadnych opłat.';

  @override
  String get redeemCodeLabel => 'Kod podarunkowy';

  @override
  String get redeemCodeChecking => 'Sprawdzanie…';

  @override
  String redeemCodeGives(String plan, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months miesiąca planu $plan za darmo',
      many: '$months miesięcy planu $plan za darmo',
      few: '$months miesiące planu $plan za darmo',
      one: '1 miesiąc planu $plan za darmo',
    );
    return '$_temp0';
  }

  @override
  String get redeemCodeInvalid =>
      'Ten kod nie istnieje lub nie można go już użyć.';

  @override
  String get redeemCodeWorkspace => 'Przestrzeń robocza';

  @override
  String get redeemCodeSubmit => 'Zrealizuj';

  @override
  String get redeemCodeFinePrint =>
      'Jeden kod podarunkowy na osobę. Gdy się skończy, przestrzeń robocza przechodzi na plan Darmowy, chyba że wybierzesz inny plan.';

  @override
  String redeemCodeDoneTitle(String plan) {
    return 'Plan $plan jest twój';
  }

  @override
  String redeemCodeDoneBody(String plan, String date) {
    return 'Twoja przestrzeń robocza ma plan $plan za darmo do $date. Otwórz Casama na dowolnym urządzeniu, żeby z niego korzystać.';
  }

  @override
  String get redeemCodeAppsTitle => 'Pobierz aplikacje Casama';

  @override
  String redeemCodeAppsBody(String plan) {
    return 'Casama działa najlepiej w natywnych aplikacjach na iPhone, Android, Mac, Windows i Linux. Zaloguj się tym kontem, a twój plan $plan już tam będzie.';
  }

  @override
  String get redeemCodeDownloadApps => 'Pobierz aplikacje';

  @override
  String get redeemCodeStartWeb => 'Zacznij w przeglądarce';

  @override
  String get redeemCodeStartNow => 'Zacznij rozmawiać';

  @override
  String get redeemCodeOtherDevices => 'Pobierz Casama na inne urządzenia';

  @override
  String get redeemCodeOpenBilling => 'Otwórz Rozliczenia';

  @override
  String get redeemCodeNoWorkspace =>
      'Kod podarunkowy trafia do przestrzeni roboczej, której jesteś właścicielem. Najpierw ją utwórz, a potem otwórz ten link ponownie.';

  @override
  String get redeemCodeUnavailable =>
      'To nie jest dostępne w tej wersji aplikacji.';

  @override
  String usageComputerHours(String hours) {
    return 'Komputery w chmurze: $hours godz.';
  }

  @override
  String usageLiveViewMinutes(String minutes) {
    return 'Podgląd na żywo: $minutes min';
  }

  @override
  String get thisMonth => 'Ten miesiąc';

  @override
  String get noBillableUsage => 'Nie ma jeszcze rozliczanego użycia.';

  @override
  String get linkCloud => 'Casama Link';

  @override
  String get linkCloudHelp =>
      'Połącz Casama na własnym serwerze z tą przestrzenią roboczą. Publiczny adres i powiadomienia są bezpłatne; komputery w chmurze i kredyty modeli są rozliczane tutaj.';

  @override
  String get linkCloudNewKey => 'Nowy klucz Casama Link';

  @override
  String get linkCloudKeyCreated => 'Utworzono klucz';

  @override
  String get linkCloudKeyOnce =>
      'Skopiuj go teraz; wyświetlamy go tylko raz. Ustaw go na swoim serwerze za pomocą CASAMA_CLOUD_URL.';

  @override
  String get copy => 'Kopiuj';

  @override
  String get revoke => 'Unieważnij';

  @override
  String get instanceName => 'Nazwa serwera';

  @override
  String get server => 'Serwer';

  @override
  String get serverAddress => 'Adres serwera';

  @override
  String get serverAddressInvalid =>
      'Wpisz adres serwera, np. https://casama.example.com lub http://192.168.1.20:8080.';

  @override
  String get serverResetToDefault => 'Przywróć Casama Cloud';

  @override
  String get connect => 'Połącz';

  @override
  String get changeServer => 'Użyj innego serwera';

  @override
  String serverIs(String host) {
    return 'Serwer: $host';
  }

  @override
  String get continueWithSso => 'Kontynuuj przez SSO';

  @override
  String get workEmail => 'Służbowy e-mail';

  @override
  String get privacy => 'Prywatność';

  @override
  String get exportMyData => 'Eksportuj moje dane';

  @override
  String get exportMyDataHelp =>
      'Boty, czaty, uruchomienia, pamięć i ustawienia. Bez sekretów.';

  @override
  String exportReady(String kb) {
    return 'Eksport gotowy ($kb KB)';
  }

  @override
  String get runHistoryRetention => 'Przechowuj historię uruchomień przez';

  @override
  String get runHistoryRetentionHelp =>
      'Starsze zdarzenia uruchomień są usuwane automatycznie.';

  @override
  String days(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dnia',
      many: '$countString dni',
      few: '$countString dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get deleteAccount => 'Usuń moje konto';

  @override
  String get deleteAccountHelp =>
      'Usuwa twoje dane po krótkim okresie przejściowym.';

  @override
  String get deleteAccountQuestion => 'Usunąć konto?';

  @override
  String deleteAccountConfirm(String email) {
    return 'Przestrzenie robocze, w których jesteś jedynym właścicielem, zostaną usunięte razem z kontem, w tym ich boty i komputery. Plan kupiony w sieci zostanie anulowany automatycznie. Plan kupiony w App Store lub Google Play nie zostanie anulowany: anuluj go w tym sklepie. Wpisz $email, żeby potwierdzić.';
  }

  @override
  String get accountDeleted => 'Konto zaplanowane do usunięcia';

  @override
  String accountDeletedBody(String date) {
    return 'Wylogowano cię. Twoje dane zostaną usunięte $date.';
  }

  @override
  String toolSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kroku',
      many: '$countString kroków',
      few: '$countString kroki',
      one: '1 krok',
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
      other: 'Pokaż $countString wcześniejszego kroku',
      many: 'Pokaż $countString wcześniejszych kroków',
      few: 'Pokaż $countString wcześniejsze kroki',
      one: 'Pokaż 1 wcześniejszy krok',
    );
    return '$_temp0';
  }

  @override
  String get copied => 'Skopiowano';

  @override
  String get jumpToLatest => 'Skocz do najnowszych';

  @override
  String get chatViewFullTable => 'Zobacz całą tabelę';

  @override
  String get chatShowMore => 'Pokaż więcej';

  @override
  String get chatShowLess => 'Pokaż mniej';

  @override
  String get chatTableTitle => 'Tabela';

  @override
  String chatEmptySubtitle(String bot) {
    return 'Zapytaj $bot o cokolwiek albo stuknij pomysł poniżej.';
  }

  @override
  String get suggestPlanDay => 'Pomóż mi zaplanować dzień';

  @override
  String get suggestWriteMessage => 'Pomóż mi napisać wiadomość';

  @override
  String get suggestExplain => 'Sprawdź coś i wyjaśnij to prosto';

  @override
  String get suggestCapabilities => 'W czym możesz mi pomóc?';

  @override
  String connectedAppSummary(String app) {
    return 'Połączono $app';
  }

  @override
  String serverNotChecked(String host) {
    return 'Casama nie sprawdziło tego serwera. Połącz się z nim tylko wtedy, gdy ufasz $host.';
  }

  @override
  String get serverNotCheckedShort =>
      'Casama nie sprawdziło tego serwera. Połącz się z nim tylko wtedy, gdy ufasz jego administratorowi.';

  @override
  String get serverAddressLabel => 'Adres serwera';

  @override
  String get serverAddressHelp =>
      'Wklej adres serwera. Jeśli zawiera klucz, zapiszemy go w postaci zaszyfrowanej i nie pojawi się na czacie.';

  @override
  String get serverChecking => 'Sprawdzanie serwera…';

  @override
  String serverSignInOn(String host) {
    return 'Zalogujesz się w $host.';
  }

  @override
  String get serverUseKey => 'Użyj klucza zamiast tego';

  @override
  String get serverUseSignIn => 'Zaloguj się zamiast tego';

  @override
  String serverSignInUnavailable(String name) {
    return '$name nie obsługuje logowania w przeglądarce z tego serwera Casama. Użyj klucza.';
  }

  @override
  String get serverNoSignIn => 'Ten serwer działa bez logowania.';

  @override
  String get serverHeaderLabel => 'Nazwa nagłówka (opcjonalnie)';

  @override
  String get serverToolsTitle => 'Narzędzia, których może używać';

  @override
  String get serverToolsHelp =>
      'Wyłącz te, których nie chcesz. Boty i tak pytają przed ryzykownymi krokami.';

  @override
  String addedInChatBy(String bot) {
    return 'Dodane na czacie przez $bot';
  }

  @override
  String serverNeedsThisComputer(String name) {
    return '$name działa na twoim własnym komputerze. Otwórz Casama na tym komputerze i włącz „Użyj tego komputera”, żeby go dodać.';
  }

  @override
  String get connectAppsTitle => 'Połącz swoje aplikacje';

  @override
  String get moreApps => 'Więcej';

  @override
  String addAppTile(String app) {
    return 'Dodaj $app do tego bota';
  }

  @override
  String appAddedToBot(String app, String bot) {
    return 'Dodano $app do $bot';
  }

  @override
  String get connectAppsHint =>
      'Pozwól mi czytać i działać w narzędziach, z których już korzystasz.';

  @override
  String connectAppTile(String app) {
    return 'Połącz $app';
  }

  @override
  String get showComputer => 'Pokaż komputer';

  @override
  String get hideComputer => 'Ukryj komputer';

  @override
  String get moreActions => 'Więcej';

  @override
  String get noConversations => 'Nie ma jeszcze rozmów';

  @override
  String get untitledChat => 'Nowa rozmowa';

  @override
  String get listening => 'Słucha…';

  @override
  String get orLabel => 'lub';

  @override
  String get notificationsPrimerBubble => 'Nic ci nie umknie!';

  @override
  String get notificationsPrimerTitle => 'Włącz powiadomienia';

  @override
  String get notificationsPrimerBody =>
      'Twoje boty dadzą ci znać, gdy będą potrzebować twojej decyzji albo gdy ich praca będzie gotowa.';

  @override
  String get notificationsPrimerBlockedBody =>
      'Chrome blokuje powiadomienia dla tej witryny. Zezwól na nie z ikony kłódki na pasku adresu, a potem kliknij ponownie „Włącz”.';

  @override
  String get notificationsTurnOn => 'Włącz';

  @override
  String get autoUpdates => 'Aktualizuj automatycznie';

  @override
  String get autoUpdatesHelp =>
      'Instaluje nowe wersje po zamknięciu aplikacji.';

  @override
  String get upToDate => 'Casama jest aktualne';

  @override
  String get noReleasesToCheck =>
      'Dla tego komputera nie opublikowano jeszcze żadnej wersji, więc nie ma z czym porównać obecnej.';

  @override
  String get updateBannerTitle => 'Nowa wersja Casama jest gotowa';

  @override
  String get updateNewVersion => 'Dostępna aktualizacja';

  @override
  String get updateDownloaded => 'Nowa wersja Casama została pobrana';

  @override
  String get updateRestart => 'Uruchom ponownie';

  @override
  String get updateWebUpdated => 'Casama została zaktualizowana';

  @override
  String get updateReload => 'Odśwież';

  @override
  String updateReady(String version) {
    return 'Dostępne jest Casama $version';
  }

  @override
  String appVersion(String version) {
    return 'Wersja $version';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Co nowego w Casama $version';
  }

  @override
  String get whatsNewGotIt => 'Rozumiem';

  @override
  String get whatsNewSubtitle =>
      'Oto co zmieniło się od ostatniej aktualizacji.';

  @override
  String get whatsNew162Updates =>
      'Casama da ci znać, gdy nowa wersja będzie gotowa, a aplikacja internetowa zaktualizuje się sama, kiedy cię nie będzie.';

  @override
  String get whatsNew010Calls =>
      'Dzwoń do swoich botów i omawiaj z nimi sprawy. Odpowiadają na głos, z napisami.';

  @override
  String get whatsNew010Looks =>
      'Dopasuj Casama do siebie: motywy, schematy kolorów, czcionki i tapety w Ustawieniach → Wygląd, a jeszcze więcej w galerii.';

  @override
  String get whatsNew010AboutYou =>
      'Opowiedz botom o sobie raz, w Ustawienia → O tobie: jak się do ciebie zwracać i jakie odpowiedzi wolisz.';

  @override
  String get whatsNew010SignIn =>
      'Loguj się kluczem dostępu, kontem Apple, Google albo kodem z wiadomości e-mail.';

  @override
  String get openAtLogin => 'Otwieraj przy logowaniu';

  @override
  String get openAtLoginHelp => 'Gotowe na skrót do szybkiego pytania.';

  @override
  String get signInTagline =>
      'Współpracownicy, którzy pracują dalej po zamknięciu aplikacji.';

  @override
  String get signInTagline2 => 'Poznaj swoją ekipę AI.';

  @override
  String get signInTagline3 =>
      'AI, które nie tylko rozmawia, ale też załatwia sprawy.';

  @override
  String get signInTagline4 =>
      'Sprawni współpracownicy, którzy pytają przed działaniem.';

  @override
  String get signInTagline5 => 'Przekaż zadanie. Wróć do gotowego wyniku.';

  @override
  String get noBotsHelp =>
      'Bot to współpracownik z własnym komputerem. Utwórz pierwszego, żeby zacząć czatować.';

  @override
  String get newBotSubtitle =>
      'Współpracownik z własnym komputerem i pamięcią.';

  @override
  String get newBotStartTitle => 'Co ma robić twój bot?';

  @override
  String get newBotDescribeHint =>
      'Opisz go jednym zdaniem, np. „Pilnuje mojej skrzynki odbiorczej i szkicuje odpowiedzi”';

  @override
  String get newBotOrPersona => 'Albo zacznij od osobowości';

  @override
  String get newBotImport => 'Importuj bota';

  @override
  String get newBotImportHelp =>
      'Z pliku, folderu agenta lub wklejonej konfiguracji';

  @override
  String get newBotStartBlank => 'Zacznij od zera';

  @override
  String get newBotStartBlankHelp =>
      'Nadaj mu nazwę, a co ma robić, powiesz później';

  @override
  String get newBotDrafting => 'Przygotowuję szkic twojego bota…';

  @override
  String get newBotDraftOffline =>
      'Nie udało się teraz przygotować szkicu, więc twoje słowa stały się jego instrukcjami.';

  @override
  String get newBotCustomize => 'Dostosuj';

  @override
  String get newBotCustomizeHelp => 'Instrukcje, model i klucz';

  @override
  String get newBotCustomizeHelpCloud => 'Instrukcje';

  @override
  String newBotCreateNamed(String name) {
    return 'Utwórz $name';
  }

  @override
  String get newBotChangeLook => 'Zmień styl';

  @override
  String get newBotLookTitle => 'Wybierz styl';

  @override
  String get newBotEditName => 'Edytuj nazwę';

  @override
  String get newBotBlankSummary =>
      'Powiedz mu, co ma robić, w pierwszej wiadomości albo dodaj instrukcje w sekcji Dostosuj.';

  @override
  String get newBotInstructionsHelp =>
      'Co robi, jak działa i jak się wypowiada. Możesz to zmienić w każdej chwili.';

  @override
  String newBotMeetTitle(String name) {
    return 'Poznaj $name';
  }

  @override
  String get appearance => 'Wygląd';

  @override
  String get modelKeysHelp =>
      'OpenRouter, OpenAI, Anthropic, Google, xAI lub inny zgodny dostawca';

  @override
  String get signOutConfirm =>
      'Możesz zalogować się ponownie w dowolnym momencie; twoje boty pracują dalej.';

  @override
  String get roleOwner => 'Właściciel';

  @override
  String get roleAdmin => 'Administrator';

  @override
  String get roleMember => 'Członek';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get createWorkspaceBody =>
      'Przestrzeń robocza mieści twoje boty, ich komputery oraz osoby, z którymi współpracujesz.';

  @override
  String get workspaceNameHint => 'Mój zespół';

  @override
  String get orJoinWithCode => 'albo dołącz za pomocą kodu zaproszenia';

  @override
  String get getOpenRouterKey => 'Pobierz klucz OpenRouter';

  @override
  String get createFirstBotBody =>
      'Nadaj mu nazwę i wybierz model. Oba możesz zmienić później.';

  @override
  String stepOf(int step, int total) {
    return 'Krok $step z $total';
  }

  @override
  String get providerHintOpenRouter => 'polecane: czat, obrazy, wideo, głos';

  @override
  String get providerHintGoogle => 'tylko rozmowy na żywo';

  @override
  String get providerHintCompatible => 'Dowolne API zgodne z OpenAI';

  @override
  String get providerHintSearch => 'wyszukiwanie w sieci';

  @override
  String get noRoutinesHelp =>
      'Rutyna to zadanie, które bot wykonuje sam później: raz o wybranej porze, cyklicznie albo po otrzymaniu webhooka.';

  @override
  String get routineOnce => 'Raz';

  @override
  String lastRun(String when) {
    return 'Ostatnie: $when';
  }

  @override
  String get routineOff => 'Wył.';

  @override
  String get routineEnds => 'Kończy się';

  @override
  String get routineEndsNever => 'Nigdy';

  @override
  String get routineEndsOnDate => 'W wybranym dniu';

  @override
  String get routineEndsAfterRuns => 'Po określonej liczbie uruchomień';

  @override
  String get routineEndDate => 'Ostatni dzień';

  @override
  String get routineRunCountLabel => 'Uruchomienia';

  @override
  String routineRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n uruchomienia',
      many: '$n uruchomień',
      few: '$n uruchomienia',
      one: '1 uruchomienie',
    );
    return '$_temp0';
  }

  @override
  String routineEndsAt(String when) {
    return 'Kończy się $when';
  }

  @override
  String routineRunsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zostało $n uruchomienia',
      many: 'Zostało $n uruchomień',
      few: 'Zostały $n uruchomienia',
      one: 'Zostało 1 uruchomienie',
      zero: 'Brak pozostałych uruchomień',
    );
    return '$_temp0';
  }

  @override
  String get routineChangeEnd => 'Kiedy się kończy';

  @override
  String get routineEndTitle => 'Kiedy się kończy';

  @override
  String get routineEndSubtitle =>
      'Wtedy wyłączy się automatycznie. Nowa liczba uruchomień liczy się od teraz.';

  @override
  String deleteRoutineTitle(String name) {
    return 'Usunąć „$name”?';
  }

  @override
  String get deleteRoutineBody =>
      'Nie uruchomi się już ponownie. Wyniki opublikowane wcześniej zostaną w rozmowie.';

  @override
  String get triggerOnce => 'Raz';

  @override
  String inMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Za $nString min';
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
      other: 'Za $nString godziny',
      many: 'Za $nString godzin',
      few: 'Za $nString godziny',
      one: 'Za 1 godzinę',
    );
    return '$_temp0';
  }

  @override
  String routineTomorrowAt(String time) {
    return 'Jutro, $time';
  }

  @override
  String get integrationNeedsName =>
      'Nadaj nazwę zawierającą co najmniej jedną literę.';

  @override
  String integrationNeedsField(String field) {
    return 'Wypełnij pole $field, żeby zapisać.';
  }

  @override
  String integrationSavedAs(String name) {
    return 'Zapisano jako $name';
  }

  @override
  String get integrationUrlInvalid =>
      'Użyj pełnego adresu zaczynającego się od https://';

  @override
  String get openFile => 'Otwórz';

  @override
  String get saveFile => 'Zapisz';

  @override
  String get shareFile => 'Udostępnij';

  @override
  String savedFile(String name) {
    return 'Zapisano $name';
  }

  @override
  String noAppToOpen(String name) {
    return 'Żadna aplikacja na tym urządzeniu nie otwiera pliku $name. Zamiast tego zapisz go.';
  }

  @override
  String get previewUnavailable =>
      'Brak podglądu dla tego typu pliku. Otwórz go lub zapisz, żeby zobaczyć zawartość.';

  @override
  String get openInSystemPlayer => 'Otwórz w odtwarzaczu wideo';

  @override
  String get playMedia => 'Odtwórz';

  @override
  String get fullScreen => 'Pełny ekran';

  @override
  String get exitFullScreen => 'Wyjdź z pełnego ekranu';

  @override
  String pdfPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count strony',
      many: '$count stron',
      few: '$count strony',
      one: '1 strona',
    );
    return '$_temp0';
  }

  @override
  String get openInBrowser => 'Otwórz w przeglądarce';

  @override
  String get convertingToPdf => 'Przygotowywanie podglądu…';

  @override
  String tableFirstRows(int count) {
    return 'Wyświetlanie pierwszych $count wierszy';
  }

  @override
  String get imageCouldNotLoad => 'Nie udało się wczytać tego zdjęcia';

  @override
  String get mediaKindImage => 'Obraz';

  @override
  String get mediaKindVideo => 'Wideo';

  @override
  String get mediaKindAudio => 'Audio';

  @override
  String get mediaKindPdf => 'PDF';

  @override
  String get openFileInChat => 'Otwórz plik';

  @override
  String get attach => 'Załącz';

  @override
  String get attachFiles => 'Pliki';

  @override
  String get attachPhotos => 'Biblioteka zdjęć';

  @override
  String get attachCamera => 'Zrób zdjęcie';

  @override
  String get attachScan => 'Skanuj dokument';

  @override
  String get scanFailed =>
      'Nie udało się zeskanować dokumentu. Spróbuj ponownie.';

  @override
  String get dropToAttach => 'Upuść pliki, żeby je załączyć';

  @override
  String uploadFailed(String name) {
    return 'Nie udało się przesłać pliku $name';
  }

  @override
  String attachFailed(String name, String reason) {
    return 'Nie udało się załączyć pliku $name: $reason';
  }

  @override
  String attachFailedTitle(String name) {
    return 'Nie udało się załączyć $name';
  }

  @override
  String get sendWithoutIt => 'Wyślij bez niego';

  @override
  String get sendWithoutThem => 'Wyślij bez nich';

  @override
  String get removeAttachment => 'Usuń';

  @override
  String get editPhoto => 'Edytuj zdjęcie';

  @override
  String get retryUpload => 'Spróbuj ponownie';

  @override
  String get uploadingAttachments => 'Przesyłanie…';

  @override
  String get notSent => 'Nie wysłano';

  @override
  String get deleteChat => 'Usuń czat';

  @override
  String get deleteChatTitle => 'Usunąć ten czat?';

  @override
  String deleteChatBody(String bot) {
    return 'Wiadomości zostaną usunięte dla wszystkich, którzy widzą ten czat. Prace $bot pozostaną w Bibliotece, rejestry użycia zostaną zachowane, a zapisy w pamięci $bot z tego czatu pozostaną.';
  }

  @override
  String deleteChatAlsoCreations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usuń też $count elementu stworzonego tutaj',
      many: 'Usuń też $count elementów stworzonych tutaj',
      few: 'Usuń też $count elementy stworzone tutaj',
      one: 'Usuń też 1 element stworzony tutaj',
    );
    return '$_temp0';
  }

  @override
  String get deleteChatAlsoCreationsHelp =>
      'Wyłączone: pozostaną w Bibliotece.';

  @override
  String get chatDeleted => 'Usunięto czat';

  @override
  String get deleteAllChats => 'Usuń wszystkie czaty';

  @override
  String get deleteAllChatsRow =>
      'Zacznij od nowa z czystą historią. Pamięć pozostanie.';

  @override
  String deleteAllChatsTitle(String bot) {
    return 'Usunąć wszystkie czaty z $bot?';
  }

  @override
  String deleteAllChatsBody(String bot) {
    return 'Wszystkie czaty z $bot, które możesz usunąć, znikną wraz z wiadomościami, zdjęciami i plikami. Czaty grupowe zostaną. Rejestry użycia zostaną zachowane, a zapisy w pamięci $bot pozostaną nienaruszone.';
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
      other: 'Usunięto $nString czatu.',
      many: 'Usunięto $nString czatów.',
      few: 'Usunięto $nString czaty.',
      one: 'Usunięto 1 czat.',
      zero: 'Brak czatów do usunięcia.',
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
      other: 'Zachowano $nString czatu, ponieważ bot nadal w nim pracuje.',
      many: 'Zachowano $nString czatów, ponieważ bot nadal w nich pracuje.',
      few: 'Zachowano $nString czaty, ponieważ bot nadal w nich pracuje.',
      one: 'Zachowano 1 czat, ponieważ bot nadal w nim pracuje.',
    );
    return '$_temp0';
  }

  @override
  String groupEmptySubtitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Na tym czacie jest $n bota. Każdy ma własną pamięć i ustawienia.',
      many: 'Na tym czacie jest $n botów. Każdy ma własną pamięć i ustawienia.',
      few: 'Na tym czacie są $n boty. Każdy ma własną pamięć i ustawienia.',
      one: 'Na tym czacie jest 1 bot. Każdy ma własną pamięć i ustawienia.',
    );
    return '$_temp0';
  }

  @override
  String get groupTipMention =>
      'Wpisz @ i nazwę, żeby zapytać konkretnego bota bezpośrednio.';

  @override
  String groupTipEveryone(String lead) {
    return '@everyone: $lead odpowiada jako pierwszy i rozdziela zadania, jeśli pracę da się podzielić; w przeciwnym razie boty odpowiadają po kolei, a ostatni podsumowuje.';
  }

  @override
  String groupTipNoMention(String lead) {
    return 'Bez oznaczenia odpowiada bot, który mówił jako ostatni (na początku $lead).';
  }

  @override
  String get messageNotSent =>
      'Twoje pliki nie zostały przesłane, więc wiadomość nie została wysłana. Czeka z powrotem w polu wpisywania.';

  @override
  String get chatSendsWhenDone => 'Wyśle się po zakończeniu tej odpowiedzi';

  @override
  String get noComputerForFiles =>
      'Ten bot nie ma komputera do przechowywania plików.';

  @override
  String fileTooLarge(String name) {
    return 'Plik $name ma ponad 25 MB i jest za duży na załącznik. Wyślij do niego link z Google Drive, Dropboxa, iCloud lub innej chmury.';
  }

  @override
  String tooManyAttachments(int count) {
    return 'Do jednej wiadomości możesz dołączyć maksymalnie $count plików.';
  }

  @override
  String get secretsHelp =>
      'Boty wstawiają sekret do żądań po jego nazwie. Jest wysyłany tylko do dozwolonych przez ciebie hostów, a model nigdy go nie widzi.';

  @override
  String deleteSecretTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get deleteSecretBody =>
      'Boty, które go używają, stracą dostęp do tej usługi.';

  @override
  String get hide => 'Ukryj';

  @override
  String get show => 'Pokaż';

  @override
  String get deleteMemoryTitle => 'Usunąć ten zapis w pamięci?';

  @override
  String get noMemoriesHelp =>
      'W trakcie rozmowy bot zapisuje to, co ważne: fakty, preferencje oraz podsumowania wcześniejszych prac.';

  @override
  String get memoryHelp =>
      'Przypięte zapisy w pamięci są zawsze w kontekście bota. Popraw wszystko, co jest błędne; usunięte zapisy znikają na dobre.';

  @override
  String get memoryFact => 'Fakt';

  @override
  String get memoryPreference => 'Preferencja';

  @override
  String get memorySummary => 'Podsumowanie';

  @override
  String get memoryEpisode => 'Zdarzenie';

  @override
  String get pinned => 'Przypięte';

  @override
  String get editMemory => 'Edytuj zapis w pamięci';

  @override
  String get editMemoryHelp =>
      'Bot użyje tego następnym razem, gdy będzie to potrzebne.';

  @override
  String get modelKeysIntro =>
      'Boty myślą dzięki twoim kluczom dostawców modeli. Klucze są przechowywane w postaci zaszyfrowanej i nigdy więcej ich nie pokazujemy.';

  @override
  String get casamaCloudKeyHint => 'Opłacane z twoich kredytów';

  @override
  String get casamaCloudIncluded => 'Wliczone';

  @override
  String get casamaCloudModelLocked => 'Casama wybiera ten model.';

  @override
  String get serverVoiceSetUp =>
      'Ten serwer zapewnia obsługę głosu, więc nie trzeba dodawać klucza. W pierwszej kolejności używany jest własny klucz przestrzeni roboczej.';

  @override
  String modelKeysFor(String workspace) {
    return 'Klucze należą do jednej przestrzeni roboczej. Te są dla: $workspace.';
  }

  @override
  String get yourKeys => 'Twoje klucze';

  @override
  String get keyWorking => 'Działa';

  @override
  String get keyFailing => 'Nie działa';

  @override
  String get keyUntested => 'Nie przetestowano';

  @override
  String get skillsHelp =>
      'Umiejętność to zestaw instrukcji, które bot ładuje, gdy wymaga tego zadanie – na przykład twój firmowy styl raportów.';

  @override
  String get skillsForAllBots => 'Wszystkie boty';

  @override
  String skillsOnlyForBot(String bot) {
    return 'Tylko dla $bot';
  }

  @override
  String get skillsRemovedBot => 'Usunięty bot';

  @override
  String deleteSkillTitle(String name) {
    return 'Usunąć umiejętność „$name”?';
  }

  @override
  String get editSkill => 'Edytuj umiejętność';

  @override
  String get deleteSkill => 'Usuń umiejętność';

  @override
  String get skillDescriptionHelp =>
      'Boty czytają to, żeby zdecydować, kiedy użyć tej umiejętności.';

  @override
  String get skillBodyHint => '# Kroki\n1. …';

  @override
  String get computersHelp =>
      'Każdy bot pracuje na komputerze: wspólnym komputerze zespołu albo prywatnym. Pliki zostają na nim między czatami.';

  @override
  String get computersEmptyTitle => 'Nie ma jeszcze komputerów';

  @override
  String get thisDevice => 'To urządzenie';

  @override
  String get personalComputerConnected => 'Połączony';

  @override
  String get personalComputerOffline => 'Offline';

  @override
  String computerCpus(num n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n CPU',
      many: '$n CPU',
      few: '$n CPU',
      one: '1 CPU',
    );
    return '$_temp0';
  }

  @override
  String computerMemory(Object size) {
    return '$size RAM';
  }

  @override
  String computerDisk(Object size) {
    return '$size dysku';
  }

  @override
  String computerLastUsed(Object when) {
    return 'Ostatnio użyty $when';
  }

  @override
  String computerLastSeen(Object when) {
    return 'Ostatnio widziany $when';
  }

  @override
  String get computerSaved => 'Zapisano';

  @override
  String get computerSavedHelp =>
      'Jego pliki pozostają zachowane, gdy jest zatrzymany';

  @override
  String computerCanUse(Object list) {
    return 'Boty mogą używać: $list';
  }

  @override
  String get computerCanUseNothing => 'Boty nie mogą go jeszcze używać';

  @override
  String get computerCapShell => 'Terminal';

  @override
  String get computerCapFiles => 'Pliki';

  @override
  String get computerCapBrowser => 'Przeglądarka';

  @override
  String get computerCapDesktop => 'Ekran';

  @override
  String get computerCapMcp => 'Lokalne narzędzia';

  @override
  String get computerCapMessages => 'Wiadomości';

  @override
  String personalComputerOfflineNamed(String name) {
    return '$name jest offline. Otwórz na nim Casama i włącz „Użyj tego komputera dla botów”. Twój własny komputer nigdy nie zużywa godzin komputera z planu.';
  }

  @override
  String get yourComputerOffline => 'Twój komputer jest offline';

  @override
  String get howToFix => 'Jak to naprawić';

  @override
  String get computerHoursUsedTitle => 'Godziny komputera wykorzystane';

  @override
  String get personalScreenNote =>
      'To twój własny komputer, więc zamiast podglądu na żywo widzisz nowy zrzut ekranu co kilka sekund.';

  @override
  String get renameComputer => 'Zmień nazwę komputera';

  @override
  String deleteComputerTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get privacyIntro =>
      'Twoje czaty, pamięć i pliki należą do ciebie. Możesz je wyeksportować w dowolnym momencie albo usunąć konto.';

  @override
  String get yourData => 'Twoje dane';

  @override
  String get shareAnalytics => 'Udostępniaj dane o użyciu';

  @override
  String get shareAnalyticsHelp =>
      'Raporty o użyciu i awariach. Nigdy twoje wiadomości ani pliki.';

  @override
  String get measureAds => 'Pomóż mierzyć nasze reklamy';

  @override
  String get measureAdsHelp =>
      'Pozwala Casama poinformować Meta, gdy osoba, która widziała naszą reklamę, dołączy lub zacznie subskrybować. Casama nigdy nie wyświetla reklam.';

  @override
  String get measureAdsNeedsUsageData =>
      'Włącz „Udostępniaj dane o użyciu”, żeby z tego korzystać.';

  @override
  String get trackingTile => 'Pozwól na śledzenie';

  @override
  String get trackingAllowed =>
      'Dozwolone. Pakiet SDK Meta działa na tym urządzeniu i Casama może poinformować Meta, gdy dołączysz lub zasubskrybujesz po zobaczeniu naszej reklamy. Zmień to w aplikacji Ustawienia.';

  @override
  String get trackingNotAllowed =>
      'Niedozwolone. Z tego urządzenia nic nie trafia do Meta. Zmień to w aplikacji Ustawienia.';

  @override
  String get trackingNotAsked =>
      'Aplikacja Casama jeszcze nie zapytała o zgodę. Dopóki jej nie wyrazisz, z tego urządzenia nic nie trafia do Meta.';

  @override
  String get trackingOpenSettings => 'Otwórz Ustawienia';

  @override
  String get workspaceAnalytics => 'Dane o użyciu tej przestrzeni roboczej';

  @override
  String get workspaceAnalyticsHelp =>
      'Dane o użyciu dla tej przestrzeni roboczej. Raporty o awariach pozostają włączone.';

  @override
  String get dangerZone => 'Strefa zagrożenia';

  @override
  String get quotasHelp => 'Zostaw pole puste, żeby nie ustawiać limitu.';

  @override
  String get serviceOff => 'Wył.';

  @override
  String get serviceDown => 'Nie działa';

  @override
  String get serviceNotChecked => 'Nie sprawdzono';

  @override
  String get serviceOk => 'OK';

  @override
  String get sendInvite => 'Wyślij zaproszenie';

  @override
  String get thinking0 => 'Model';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get autonomyAskAlwaysHelp =>
      'Pyta cię przed każdym działaniem, które coś zmienia.';

  @override
  String get autonomyAskRiskyHelp =>
      'Pracuje samodzielnie, ale pyta przed wszystkim, co ryzykowne – jak usuwanie plików czy wydawanie pieniędzy.';

  @override
  String get autonomyAutonomousHelp =>
      'Działa bez pytania. Najlepsze do rutyn, którym ufasz.';

  @override
  String get usageSubtitle => 'Wydatki na modele w tym miesiącu';

  @override
  String get skillsRowHelp =>
      'Instrukcje, które boty ładują, gdy wymaga tego zadanie';

  @override
  String get integrationsRowHelp => 'Serwery MCP i połączone aplikacje';

  @override
  String get secretsRowHelp =>
      'Tokeny i hasła, wysyłane tylko tam, gdzie pozwolisz';

  @override
  String get computersRowHelp => 'Komputer zespołu i prywatne';

  @override
  String get companionRowHelp =>
      'Pozwól botom korzystać z aplikacji i plików tego urządzenia';

  @override
  String get privacyRowHelp => 'Eksportuj swoje dane lub usuń konto';

  @override
  String get adminRowHelp => 'Users, workspaces, quotas and services';

  @override
  String get noIntegrationsTitle => 'Nie ma jeszcze integracji';

  @override
  String get integrationsHelp =>
      'Integracje dają botom więcej narzędzi: serwer MCP, źródło OpenAPI, Composio lub Pipedream. Nazwa każdego narzędzia pochodzi od jego integracji.';

  @override
  String get botIntegrationsHelp =>
      'Włącz integracje, z których ten bot może korzystać. Jego narzędzia pojawią się przy następnym uruchomieniu.';

  @override
  String get openSettings => 'Otwórz Ustawienia';

  @override
  String get noRunsHelp =>
      'Za każdym razem, gdy ten bot pracuje – z czatu, rutyny czy webhooka – uruchomienie pojawia się tutaj wraz z opisem działań i kosztem.';

  @override
  String get runCompleted => 'Gotowe';

  @override
  String get runWaiting => 'Czeka';

  @override
  String get runWorking => 'Pracuje';

  @override
  String get triggerChat => 'Czat';

  @override
  String get triggerRoutine => 'Rutyna';

  @override
  String get noEventsForFilter =>
      'Brak zdarzeń tego rodzaju w tym uruchomieniu.';

  @override
  String get runStatusFailed => 'Niepowodzenie';

  @override
  String get runStatusStopped => 'Zatrzymano';

  @override
  String get quickAskIntro =>
      'Wyślij szybkie zapytanie. Rozpocznie nowy czat z wybranym botem.';

  @override
  String quickAskIntroBot(String name) {
    return 'Wyślij szybkie zapytanie. Rozpocznie nowy czat z $name.';
  }

  @override
  String quickAskHintBot(String bot) {
    return 'Co ma zrobić $bot?';
  }

  @override
  String get stateProvisioning => 'Konfigurowanie';

  @override
  String get stateStarting => 'Uruchamianie';

  @override
  String get computerRestoringFiles => 'Przywracanie plików…';

  @override
  String get stateRunning => 'Działa';

  @override
  String get stateIdle => 'Bezczynny';

  @override
  String get stateSleeping => 'Uśpiony';

  @override
  String get stateStopped => 'Zatrzymany';

  @override
  String get stateError => 'Błąd';

  @override
  String get terminalHelp =>
      'Powłoka na tym komputerze. Boty korzystają z tej samej, więc widzisz, co zrobiły, i możesz to poprawić.';

  @override
  String get up => 'W górę';

  @override
  String get emptyFolderHelp =>
      'Tutaj pojawiają się pliki utworzone przez boty oraz te, które prześlesz.';

  @override
  String deleteFileTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get botComputerAuto => 'Automatycznie';

  @override
  String get botComputerHelp =>
      'Własny komputer bota: miejsce, gdzie uruchamia polecenia, przegląda sieć i trzyma swoje pliki.';

  @override
  String get billingOffTitle => 'Tu nie ma rozliczeń';

  @override
  String revokeKeyTitle(String name) {
    return 'Unieważnić klucz dla $name?';
  }

  @override
  String get revokeKeyBody =>
      'Ten serwer natychmiast przestanie korzystać z komputerów w chmurze i kredytów.';

  @override
  String get handBackHelp =>
      'Bot przejmuje pracę od miejsca, w którym przerwano. Napisz mu, co udało się zrobić, jeśli to pomoże.';

  @override
  String get serverHelp =>
      'Użyj własnego serwera Casama. Wpisz adres skonfigurowany przez ciebie lub administratora.';

  @override
  String get ssoHelp =>
      'Wpisz swój służbowy adres e-mail, a przekierujemy cię na stronę logowania twojej firmy.';

  @override
  String get colorScheme => 'Schemat kolorów';

  @override
  String get searchThemes => 'Szukaj schematów';

  @override
  String get noThemesFound => 'Brak pasujących schematów.';

  @override
  String get noAppsMatch =>
      'Brak pasujących aplikacji. Możesz dodać własny serwer w Zaawansowanych.';

  @override
  String appsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikacji',
      many: '$count aplikacji',
      few: '$count aplikacje',
      one: '1 aplikacja',
    );
    return '$_temp0';
  }

  @override
  String get familyAll => 'Wszystkie';

  @override
  String get familyPurple => 'Fioletowe';

  @override
  String get familyBlue => 'Niebieskie';

  @override
  String get familyTeal => 'Morskie';

  @override
  String get familyGreen => 'Zielone';

  @override
  String get familyWarm => 'Ciepłe';

  @override
  String get familyRed => 'Czerwone i różowe';

  @override
  String get familyNeutral => 'Neutralne';

  @override
  String get background => 'Tło';

  @override
  String get backgroundPattern => 'Wzór';

  @override
  String get backgroundColors => 'Kolory';

  @override
  String get backgroundThemeColors => 'Motyw';

  @override
  String get patternStrength => 'Wyrazistość wzoru';

  @override
  String get wallpaperEverywhere => 'Pokaż na każdym ekranie';

  @override
  String get wallpaperEverywhereHelp =>
      'Wyłącz, żeby zostawić tło tylko za czatami.';

  @override
  String get resetBackground => 'Przywróć domyślne';

  @override
  String get copyMessage => 'Kopiuj';

  @override
  String get selectText => 'Zaznacz tekst';

  @override
  String get shareMessage => 'Udostępnij';

  @override
  String get messageCopied => 'Skopiowano';

  @override
  String get botUiBroken => 'Nie udało się wyświetlić tej części odpowiedzi.';

  @override
  String get botUiSent => 'Wysłano';

  @override
  String get botUiConnected => 'Połączono';

  @override
  String get draftNewEmail => 'Nowy e-mail';

  @override
  String get draftNewMessage => 'Nowa wiadomość';

  @override
  String get draftNewPost => 'Nowy wpis';

  @override
  String get draftReadyToSend => 'Gotowe do wysłania';

  @override
  String get draftReadyToPost => 'Gotowe do publikacji';

  @override
  String get draftEdited => 'Edytowano';

  @override
  String get draftSendEmail => 'Wyślij e-mail';

  @override
  String get draftSend => 'Wyślij';

  @override
  String get draftPost => 'Opublikuj';

  @override
  String get draftDiscard => 'Odrzuć';

  @override
  String get draftEdit => 'Edytuj';

  @override
  String get draftDoneEditing => 'Gotowe';

  @override
  String get draftFrom => 'Od';

  @override
  String get draftTo => 'Do';

  @override
  String get draftCc => 'DW';

  @override
  String get draftBcc => 'UDW';

  @override
  String get draftSubject => 'Temat';

  @override
  String get botCardNewEvent => 'Nowe wydarzenie';

  @override
  String get botCardEvent => 'Wydarzenie';

  @override
  String get botCardReadyToAdd => 'Gotowe do dodania';

  @override
  String get botCardAddToCalendar => 'Dodaj do kalendarza';

  @override
  String get botCardChange => 'Zmień';

  @override
  String get botCardSkip => 'Pomiń';

  @override
  String get botCardAllDay => 'Cały dzień';

  @override
  String botCardMore(int count) {
    return '+$count więcej';
  }

  @override
  String get botCardAgenda => 'Plan dnia';

  @override
  String get botCardMessages => 'Wiadomości';

  @override
  String botCardUnread(int count) {
    return '$count nieprzeczytanych';
  }

  @override
  String get botCardReply => 'Odpowiedz';

  @override
  String botCardReplyTo(String name) {
    return 'Odpowiedz do: $name';
  }

  @override
  String get botCardTasks => 'Zadania';

  @override
  String botCardDoneOf(int done, int total) {
    return 'Gotowe: $done z $total';
  }

  @override
  String get botCardSaveChanges => 'Zapisz zmiany';

  @override
  String get botCardChoose => 'Wybierz';

  @override
  String botCardChose(String title) {
    return '$title';
  }

  @override
  String get botCardWhichPerson => 'Kogo masz na myśli?';

  @override
  String get botCardNoneOfThese => 'Żadne z powyższych';

  @override
  String get botCardReminder => 'Przypomnienie';

  @override
  String get botCardRoutine => 'Rutyna';

  @override
  String get botCardWatcher => 'Obserwuje';

  @override
  String get botCardScheduled => 'Ustawiono';

  @override
  String botCardNext(String when) {
    return 'Następne: $when';
  }

  @override
  String get botCardCancelIt => 'Anuluj';

  @override
  String get botIcon => 'Ikona';

  @override
  String get botIconInitials => 'Inicjały';

  @override
  String get errorDetailsTitle => 'Co poszło nie tak';

  @override
  String get exportLabel => 'Eksportuj';

  @override
  String get openTimeline => 'Otwórz oś czasu uruchomień';

  @override
  String get details => 'Szczegóły';

  @override
  String get themes => 'Motywy';

  @override
  String get myThemes => 'Twoje motywy';

  @override
  String get saveTheme => 'Zapisz obecny motyw';

  @override
  String get themeName => 'Nazwa motywu';

  @override
  String get importTheme => 'Importuj motyw';

  @override
  String get themeCode => 'Kod motywu';

  @override
  String get themeCodeHelp =>
      'Wklej kod udostępniony przez kogoś. Zaczyna się od casama-theme:';

  @override
  String get invalidThemeCode => 'To nie jest kod motywu Casama.';

  @override
  String themeImported(String name) {
    return 'Dodano $name do twoich motywów';
  }

  @override
  String get themeCodeCopied =>
      'Skopiowano kod motywu. Każdy może go wkleić w Wygląd → Importuj motyw.';

  @override
  String get shareTheme => 'Udostępnij kod';

  @override
  String deleteThemeTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get fonts => 'Czcionki';

  @override
  String get headingFont => 'Nagłówki';

  @override
  String get bodyFont => 'Tekst';

  @override
  String get fontsHelp =>
      'Google Sans i Noto Serif są wbudowane w aplikację i działają offline. Pozostałe Google Fonts pobierają się przy pierwszym wyborze.';

  @override
  String get searchFonts => 'Szukaj we wszystkich Google Fonts';

  @override
  String get suggestedFonts => 'Sugerowane';

  @override
  String get allFonts => 'Wszystkie Google Fonts';

  @override
  String get noFontsFound => 'Nie znaleziono takiej czcionki';

  @override
  String get resetFonts => 'Przywróć domyślne';

  @override
  String get fontSample => 'Twoje boty pracują razem z tobą.';

  @override
  String get backgroundPhoto => 'Zdjęcie';

  @override
  String get yourPhoto => 'Twoje zdjęcie';

  @override
  String get browsePhotos => 'Przeglądaj zdjęcia';

  @override
  String get removePhoto => 'Usuń zdjęcie';

  @override
  String get photoBlur => 'Rozmycie';

  @override
  String get photoDim => 'Przyciemnienie';

  @override
  String photoBy(String name) {
    return 'Zdjęcie: $name na Unsplash';
  }

  @override
  String get searchPhotos => 'Szukaj zdjęć';

  @override
  String get photosUnavailable => 'Nie udało się wczytać zdjęć.';

  @override
  String get noPhotos => 'Nie znaleziono zdjęć';

  @override
  String get photoHelp =>
      'Zdjęcie trafia pod rysunki w tle. Rozmycie i przyciemnienie poprawiają czytelność tekstu.';

  @override
  String get periodToday => 'Dzisiaj';

  @override
  String get periodWeek => 'Ten tydzień';

  @override
  String get periodYear => 'Ten rok';

  @override
  String get totalSpend => 'Wydatki';

  @override
  String get tokensIn => 'Tokeny wejściowe';

  @override
  String get tokensOut => 'Tokeny wyjściowe';

  @override
  String get runsLabel => 'Uruchomienia';

  @override
  String get spendByDay => 'Wydatki dziennie';

  @override
  String get byBot => 'Według bota';

  @override
  String get byModel => 'Według modelu';

  @override
  String get everythingMetered => 'Wszystko wliczone';

  @override
  String get bySource => 'Według źródła';

  @override
  String get byPerson => 'Według osoby';

  @override
  String get usageAllBots => 'Wszystkie boty';

  @override
  String get usageAllModels => 'Wszystkie modele';

  @override
  String get usageAllSources => 'Wszystkie źródła';

  @override
  String get usageEveryone => 'Wszyscy';

  @override
  String get usageJustMe => 'Tylko ja';

  @override
  String get usageClearFilters => 'Wyczyść';

  @override
  String get usageFilterBot => 'Filtruj według bota';

  @override
  String get usageFilterModel => 'Filtruj według modelu';

  @override
  String get usageFilterSource => 'Filtruj według źródła';

  @override
  String get usageFilterPerson => 'Filtruj według osoby';

  @override
  String get usageSourceChat => 'Czaty';

  @override
  String get usageSourceChatApp => 'Aplikacje do czatu';

  @override
  String get usageSourceRoutine => 'Rutyny';

  @override
  String get usageSourceApi => 'API i inni agenci';

  @override
  String get usageSourceOther => 'Inne';

  @override
  String get usageNoPerson => 'Automatycznie';

  @override
  String get usageUnnamedPerson => 'Nienazwany członek';

  @override
  String usageRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n uruchomienia',
      many: '$n uruchomień',
      few: '$n uruchomienia',
      one: '1 uruchomienie',
    );
    return '$_temp0';
  }

  @override
  String get exportCsv => 'Eksportuj CSV';

  @override
  String get exportJson => 'Eksportuj JSON';

  @override
  String get askBotAboutUsage => 'Zapytaj o to bota';

  @override
  String get noUsageYet => 'Brak użycia w tym okresie.';

  @override
  String get otherModel => 'Komputery i inne';

  @override
  String get deletedBot => 'Nieprzypisane do bota';

  @override
  String get usageHelp =>
      'Koszty to szacunki na podstawie liczby tokenów i cenników. Ostateczny jest rachunek od dostawcy modelu.';

  @override
  String usageAskPrompt(String period, String summary) {
    return 'Oto moje użycie Casama za okres: $period. Pomóż mi zrozumieć, na co idą pieniądze i jak mogę wydawać mniej. Możesz też sprawdzić aktualne liczby swoim narzędziem do użycia.\n\n$summary';
  }

  @override
  String get kindTokensIn => 'Dane wejściowe modelu';

  @override
  String get kindTokensOut => 'Dane wyjściowe modelu';

  @override
  String get kindComputer => 'Czas komputera w chmurze';

  @override
  String get kindModels => 'Modele AI';

  @override
  String get creditsThisMonth => 'Kredyty w tym miesiącu';

  @override
  String creditsUsedPercent(int percent) {
    return 'Wykorzystano $percent%';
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
      other: 'Jeszcze ok. $nString uruchomienia przy twoim zwykłym koszcie',
      many: 'Jeszcze ok. $nString uruchomień przy twoim zwykłym koszcie',
      few: 'Jeszcze ok. $nString uruchomień przy twoim zwykłym koszcie',
      one: 'Jeszcze ok. 1 uruchomienia przy twoim zwykłym koszcie',
      zero: 'Mniej niż jedno uruchomienie przy twoim zwykłym koszcie',
    );
    return '$_temp0';
  }

  @override
  String get creditsOut =>
      'Skończyły się kredyty. Dodaj ich więcej, żeby boty mogły dalej pracować.';

  @override
  String creditsExplainerPlan(String price, String amount) {
    return '1 kredyt = $price. Twój plan dodaje co miesiąc $amount; niewykorzystane kredyty przechodzą na kolejny miesiąc.';
  }

  @override
  String creditsExplainerPacks(String price) {
    return '1 kredyt = $price. Pakiety kredytów z App Store lub Google Play nigdy nie wygasają; pakiety kredytów kupione w sieci są ważne przez 12 miesięcy.';
  }

  @override
  String get creditsDailyLabel => 'Dzisiejszy limit';

  @override
  String creditsDailyOf(String used, String cap) {
    return '$used z $cap';
  }

  @override
  String get creditsDailyExplainer =>
      'Ile twój plan może wydać każdego dnia na modele Casama, głos i aplikacje, niezależnie od pozostałych kredytów.';

  @override
  String get creditsDailyReached =>
      'Dzisiejszy limit został osiągnięty, więc boty są wstrzymane. Ulepsz plan, żeby zwiększyć limit dzienny.';

  @override
  String creditsDailyResetsHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Resetuje się za około $n godziny.',
      many: 'Resetuje się za około $n godzin.',
      few: 'Resetuje się za około $n godziny.',
      one: 'Resetuje się za około 1 godzinę.',
    );
    return '$_temp0';
  }

  @override
  String get creditsDailyResetsSoon => 'Resetuje się za mniej niż godzinę.';

  @override
  String get creditsHoursLabel => 'Godziny komputera';

  @override
  String creditsHoursOf(String used, String limit) {
    return '$used z $limit godz.';
  }

  @override
  String creditsHoursExplainer(String date) {
    return 'Czas działania komputerów twoich botów w tym miesiącu. Gdy się skończy, czat nadal działa; zatrzymuje się tylko komputer. Resetuje się $date.';
  }

  @override
  String creditsHoursReached(String date) {
    return 'Godziny komputera na ten miesiąc zostały wykorzystane, więc komputer nie może się uruchomić. Czat nadal działa. Resetuje się $date. Ulepsz plan, żeby zyskać więcej godzin.';
  }

  @override
  String get kindStream => 'Podgląd na żywo';

  @override
  String get kindTts => 'Czytanie na głos';

  @override
  String get computerMissingTitle => 'Nie znaleziono komputera';

  @override
  String get computerMissingHelp =>
      'Mógł zostać usunięty albo lista jest nieaktualna. Odśwież, żeby sprawdzić ponownie.';

  @override
  String get computerMissingBotHelp =>
      'Komputer tego bota mógł zostać usunięty albo lista jest nieaktualna. Odśwież lub wybierz inny komputer dla tego bota.';

  @override
  String get computerChoose => 'Wybierz komputer';

  @override
  String get personaWork => 'Praca';

  @override
  String get personaResearch => 'Badania';

  @override
  String get personaBuild => 'Tworzenie';

  @override
  String get personaCreate => 'Kreacja';

  @override
  String get personaLife => 'Życie';

  @override
  String get personaOther => 'Inne';

  @override
  String get blankBotHelp => 'Zacznij od zera i napisz własne instrukcje.';

  @override
  String get browse => 'Przeglądaj';

  @override
  String get browseAllPersonas => 'Przeglądaj wszystkie';

  @override
  String get botIdentity => 'Nazwa i ikona';

  @override
  String get serviceKeys => 'Klucze usług';

  @override
  String get noServiceKeys => 'Nie ma jeszcze kluczy usług.';

  @override
  String get serviceKeysHelp =>
      'Twoje własne klucze do wyszukiwania, map lub danych';

  @override
  String get serviceKeysIntro =>
      'Casama uruchamia za ciebie modele, głos i obrazy. Dodaj tu klucz tylko wtedy, gdy chcesz używać własnej usługi wyszukiwania, map lub danych. Klucze są przechowywane w postaci zaszyfrowanej i nigdy więcej ich nie pokazujemy.';

  @override
  String get choosePersona => 'Wybierz osobowość';

  @override
  String get choosePersonaHelp =>
      'Każda ma instrukcje, styl, a czasem też umiejętności i rutyny. Wszystko możesz potem zmienić.';

  @override
  String get searchPersonas => 'Szukaj osobowości';

  @override
  String get noPersonasFound => 'Żadna osobowość do tego nie pasuje';

  @override
  String get previewPersona => 'Podgląd';

  @override
  String get personaInstructions => 'Instrukcje';

  @override
  String get personaTryAsking => 'Spróbuj zapytać';

  @override
  String usePersona(String name) {
    return 'Użyj: $name';
  }

  @override
  String get loadPersona => 'Załaduj osobowość';

  @override
  String get replaceInstructionsTitle => 'Zastąpić instrukcje?';

  @override
  String replaceInstructionsBody(String name) {
    return 'Obecne instrukcje bota zostaną zastąpione instrukcjami $name. Umiejętności i rutyny pozostaną bez zmian.';
  }

  @override
  String get replace => 'Zastąp';

  @override
  String get appsTitle => 'Aplikacje';

  @override
  String get appsSubtitle =>
      'Daj swoim botom narzędzia, których twój zespół już używa.';

  @override
  String get connectedTab => 'Połączone';

  @override
  String get browseTab => 'Przeglądaj';

  @override
  String get searchApps => 'Szukaj aplikacji';

  @override
  String get popularApps => 'Popularne';

  @override
  String get allApps => 'Wszystkie aplikacje';

  @override
  String get appCatDeveloper => 'Programistyczne';

  @override
  String get appCatProductivity => 'Produktywność';

  @override
  String get appCatGoogle => 'Google';

  @override
  String get appCatPayments => 'Płatności';

  @override
  String get appCatDesign => 'Projektowanie';

  @override
  String get appCatSales => 'Sprzedaż i wsparcie';

  @override
  String get appCatData => 'Dane i wyszukiwanie';

  @override
  String get appCatAutomation => 'Automatyzacja';

  @override
  String get authOneClick => 'Jedno kliknięcie';

  @override
  String get authApiKey => 'Klucz API';

  @override
  String get authNone => 'Bez logowania';

  @override
  String get authAdminSetup => 'Wymaga konfiguracji';

  @override
  String get connectedBadge => 'Połączono';

  @override
  String get whatBotsCanDo => 'Co potrafią twoje boty';

  @override
  String continueWith(String app) {
    return 'Kontynuuj z $app';
  }

  @override
  String get signInTab => 'Logowanie';

  @override
  String get connectNoSignIn => 'Ta aplikacja działa bez logowania.';

  @override
  String finishSignIn(String app) {
    return 'Dokończ logowanie do $app';
  }

  @override
  String finishSignInHelp(String app) {
    return 'Aplikacja $app otworzyła się w przeglądarce. Zatwierdź tam dostęp, a ten ekran zaktualizuje się sam.';
  }

  @override
  String get reopenSignIn => 'Otwórz stronę logowania ponownie';

  @override
  String appConnected(String app) {
    return 'Połączono z $app';
  }

  @override
  String appAlreadyConnected(String app) {
    return 'Aplikacja $app jest już połączona w tej przestrzeni roboczej. Użyj tego połączenia albo dodaj kolejne konto.';
  }

  @override
  String get useConnection => 'Użyj go';

  @override
  String get addAnotherAccount => 'Dodaj kolejne konto';

  @override
  String appToolsReady(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString narzędzia jest gotowego dla twoich botów.',
      many: '$countString narzędzi jest gotowych dla twoich botów.',
      few: '$countString narzędzia są gotowe dla twoich botów.',
      one: '1 narzędzie jest gotowe dla twoich botów.',
      zero: 'Gotowe do użycia.',
    );
    return '$_temp0';
  }

  @override
  String get whichBots => 'Które boty mogą z tego korzystać?';

  @override
  String get whichBotsHelp =>
      'Boty nadal pytają cię przed wszystkim, co ryzykowne.';

  @override
  String get doneLabel => 'Gotowe';

  @override
  String openApp(String app) {
    return 'Otwórz $app';
  }

  @override
  String get pasteLabel => 'Wklej';

  @override
  String get connectingLabel => 'Łączenie…';

  @override
  String get connectFailedTitle => 'Nie udało się połączyć';

  @override
  String adminSetupNeeded(String app) {
    return 'One-click sign-in for $app needs a one-time setup by whoever runs this Casama server.';
  }

  @override
  String connectThroughHub(String app) {
    return 'Lub połącz $app przez jedną z tych usług. Zaloguj się raz, a potem poproś bota o użycie $app.';
  }

  @override
  String adminSetupRedirect(String uri) {
    return 'Register this redirect address with the app: $uri';
  }

  @override
  String get privacyNote =>
      'Dane logowania są przechowywane w postaci zaszyfrowanej i nigdy nie są ponownie pokazywane. Możesz je odłączyć w każdej chwili.';

  @override
  String get composioHelp => 'Setki aplikacji z gotową obsługą logowania.';

  @override
  String get pipedreamHelp => 'Tysiące aplikacji przez Pipedream Connect.';

  @override
  String get customServer => 'Własny serwer';

  @override
  String get customServerHelp =>
      'Dowolny serwer MCP lub specyfikacja OpenAPI. Dla programistów.';

  @override
  String usedByBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Używane przez $countString bota',
      many: 'Używane przez $countString botów',
      few: 'Używane przez $countString boty',
      one: 'Używane przez 1 bota',
      zero: 'Jeszcze nie udostępniono żadnemu botowi',
    );
    return '$_temp0';
  }

  @override
  String get statusReady => 'Gotowe';

  @override
  String get statusNeedsAttention => 'Wymaga uwagi';

  @override
  String get statusChecking => 'Sprawdzanie';

  @override
  String get toolsHelp =>
      'Narzędzia tylko do odczytu działają samodzielnie. Narzędzia wprowadzające zmiany pytają najpierw, gdy bot wczyta coś niezaufanego, a te oznaczone jako „Zawsze pyta” czekają na ciebie za każdym razem.';

  @override
  String get botsWithAccess => 'Boty z dostępem';

  @override
  String get reconnect => 'Połącz ponownie';

  @override
  String get disconnect => 'Odłącz';

  @override
  String disconnectTitle(String app) {
    return 'Odłączyć $app?';
  }

  @override
  String get disconnectBody =>
      'Boty od razu stracą jej narzędzia, a zapisane logowanie zostanie usunięte.';

  @override
  String get testConnection => 'Testuj połączenie';

  @override
  String get signedInOAuth => 'Zalogowano twoim kontem';

  @override
  String get signedInKey => 'Połączono kluczem API';

  @override
  String get signedInNone => 'Bez logowania';

  @override
  String get noConnectionsTitle => 'Połącz pierwszą aplikację';

  @override
  String get noConnections =>
      'Stripe, Linear, Notion, Gmail i wiele innych. Większość działa po jednym kliknięciu.';

  @override
  String get browseApps => 'Przeglądaj aplikacje';

  @override
  String providerSetupTitle(String provider) {
    return 'Połącz $provider';
  }

  @override
  String providerSetupHelp(String provider) {
    return '$provider loguje się do aplikacji za ciebie, więc nigdy nie musisz zarządzać ich kluczami.';
  }

  @override
  String get getFreeKey => 'Pobierz darmowy klucz';

  @override
  String connectedThroughHub(String provider) {
    return 'Przez $provider';
  }

  @override
  String providerAppsTitle(String provider) {
    return 'Aplikacje przez $provider';
  }

  @override
  String get addAnApp => 'Dodaj aplikację';

  @override
  String searchProviderApps(String provider) {
    return 'Szukaj w aplikacjach $provider';
  }

  @override
  String get accountConnected => 'Zalogowano';

  @override
  String get accountPending => 'Oczekiwanie na logowanie';

  @override
  String get accountError => 'Problem z logowaniem';

  @override
  String get providerReconnectHint =>
      'Zaloguj się bezpośrednio przez Casama, żeby obniżyć koszty wywołań aplikacji';

  @override
  String get noProviderAccounts =>
      'Nie ma jeszcze aplikacji. Dodaj jedną i się do niej zaloguj.';

  @override
  String get projectId => 'ID projektu';

  @override
  String get toolRiskLow => 'Tylko odczyt';

  @override
  String get toolRiskMedium => 'Wprowadza zmiany';

  @override
  String get toolRiskHigh => 'Zawsze pyta';

  @override
  String get askWhichBot => 'Który bot ma się temu przyjrzeć?';

  @override
  String get computerWake => 'Wybudź';

  @override
  String get computerAsleepTitle => 'Komputer jest uśpiony';

  @override
  String get computerAsleepFilesHelp =>
      'Wybudź go, żeby zobaczyć i przesyłać jego pliki.';

  @override
  String get computerFilesTimedOut =>
      'Wczytywanie plików trwało zbyt długo. Sprawdź, czy komputer jest włączony, i spróbuj ponownie.';

  @override
  String get computerGoingToSleep => 'Przechodzi w stan uśpienia';

  @override
  String get liveViewWakesHelp =>
      'Ten komputer jest uśpiony. Otwarcie podglądu na żywo go wybudza; po dłuższej chwili bezczynności znów zasypia.';

  @override
  String get wakeAndWatch => 'Wybudź i oglądaj na żywo';

  @override
  String get chatGptPlan => 'Plan ChatGPT';

  @override
  String get continueWithChatGpt => 'Kontynuuj z ChatGPT';

  @override
  String get chatGptConnectHelp =>
      'Uruchamiaj swoje boty w ramach swojego planu ChatGPT zamiast klucza API. Ich wywołania modeli wliczają się do limitów planu i tylko ty możesz z nich korzystać.';

  @override
  String get chatGptDesktopOnly =>
      'Żeby połączyć swój plan ChatGPT, otwórz aplikację na komputer albo uruchom „casama credential chatgpt” w wierszu poleceń.';

  @override
  String get chatGptWaiting => 'Dokończ logowanie w ChatGPT w przeglądarce…';

  @override
  String chatGptConnected(String account) {
    return 'Połączono z twoim planem ChatGPT ($account).';
  }

  @override
  String get chatGptPlanUsageOff =>
      'Logowanie się powiodło, ale nie zezwolono na użycie planu. Połącz ponownie i zezwól na nie albo dodaj klucz API.';

  @override
  String get orAddApiKey => 'Albo dodaj klucz API';

  @override
  String get planOnlyYou => 'Tylko ty możesz z tego korzystać';

  @override
  String get planOtherMember => 'Plan innego członka';

  @override
  String get planConnected => 'Połączono';

  @override
  String get planUsageOff => 'Użycie planu wyłączone';

  @override
  String get planNeedsReconnect => 'Zaloguj się ponownie';

  @override
  String get useNextModelAtLimit =>
      'Użyj kolejnego modelu bota po osiągnięciu limitu mojego planu';

  @override
  String get useNextModelAtLimitHelp =>
      'Wyłączone: uruchomienie zatrzymuje się po osiągnięciu limitu ChatGPT. Włączone: trwa dalej na kolejnym modelu bota, co może wiązać się z opłatą.';

  @override
  String get manageUsage => 'Zarządzaj użyciem';

  @override
  String get removeKey => 'Usuń';

  @override
  String removeKeyConfirm(String label) {
    return 'Usunąć $label? Boty, które z niego korzystają, przestaną działać, dopóki nie dasz im innego klucza.';
  }

  @override
  String get removeKeyChatGptNote =>
      'Twoje logowanie w ChatGPT również zostanie odwołane.';

  @override
  String modelFallbackNotice(String message) {
    return 'Przełączono na kolejny model: $message';
  }

  @override
  String get twoStepSignIn => 'Logowanie dwuetapowe';

  @override
  String get twoStepHelp =>
      'Pytaj o kod z aplikacji uwierzytelniającej przy każdym logowaniu.';

  @override
  String get signInWithPasskey => 'Zaloguj się kluczem dostępu';

  @override
  String get account => 'Konto';

  @override
  String get accountRow => 'E-mail, hasło i wylogowanie wszędzie';

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get newPassword => 'Nowe hasło';

  @override
  String get newPasswordAgain => 'Powtórz nowe hasło';

  @override
  String get passwordsDontMatch => 'Hasła nie pasują do siebie';

  @override
  String get newPasswordTitle => 'Wybierz nowe hasło';

  @override
  String get newPasswordBody =>
      'Masz już otwartą sesję. Wybierz nowe hasło do logowania przez e-mail.';

  @override
  String get savePassword => 'Zapisz hasło';

  @override
  String get passwordSaved => 'Hasło zapisano.';

  @override
  String get passwordTitle => 'Hasło';

  @override
  String get passwordRow => 'Ustaw lub zmień hasło do logowania przez e-mail';

  @override
  String get passwordHelp =>
      'Użyj co najmniej 6 znaków. Nadal możesz logować się przez Google, Apple, klucz dostępu lub link w e-mailu.';

  @override
  String passwordCodeSent(String email) {
    return 'Dla bezpieczeństwa konta wpisz kod, który wysłaliśmy na adres $email.';
  }

  @override
  String get changeEmailTitle => 'Zmień e-mail';

  @override
  String get changeEmailHelp =>
      'Wyślemy link potwierdzający na twój obecny i nowy adres. Zmiana nastąpi po potwierdzeniu obu.';

  @override
  String get newEmail => 'Nowy e-mail';

  @override
  String get changeEmailSend => 'Wyślij potwierdzenie';

  @override
  String get changeEmailRow => 'Zmień e-mail, którym się logujesz';

  @override
  String changeEmailSent(String email) {
    return 'Sprawdź obie skrzynki odbiorcze. $email stanie się twoim adresem e-mail po potwierdzeniu obu linków.';
  }

  @override
  String changeEmailPending(String email) {
    return 'Oczekiwanie na potwierdzenie: $email';
  }

  @override
  String get signOutEverywhere => 'Wyloguj wszędzie';

  @override
  String get signOutEverywhereHelp =>
      'Każdy telefon, komputer i przeglądarka, włącznie z tym';

  @override
  String get signOutEverywhereConfirm =>
      'Wylogować ze wszystkich urządzeń, także z tego? Przyda się, gdy urządzenie zaginęło lub ktoś inny może być zalogowany na twoim koncie.';

  @override
  String get passkeySuggestTitle => 'Logować się szybciej następnym razem?';

  @override
  String get passkeySuggestBody =>
      'Dodaj klucz dostępu i loguj się za pomocą Face ID, odcisku palca lub blokady ekranu. Bez hasła i e-maila.';

  @override
  String get passkeys => 'Klucze dostępu';

  @override
  String get passkeysRow =>
      'Loguj się za pomocą Face ID, odcisku palca lub blokady ekranu';

  @override
  String get passkeysHelp =>
      'Klucz dostępu loguje cię za pomocą Face ID, odcisku palca lub blokady ekranu, bez hasła i e-maila. Każdy telefon, komputer czy menedżer haseł przechowuje własny.';

  @override
  String get passkeyAdd => 'Dodaj klucz dostępu';

  @override
  String get passkeyAddAnother => 'Dodaj kolejny klucz dostępu';

  @override
  String get passkeyAdded =>
      'Dodano klucz dostępu. Następnym razem zaloguj się nim.';

  @override
  String get passkeyRename => 'Zmień nazwę';

  @override
  String get passkeyRenameTitle => 'Zmień nazwę klucza dostępu';

  @override
  String get passkeyNameLabel => 'Nazwa';

  @override
  String get passkeyRemove => 'Usuń';

  @override
  String passkeyRemoveConfirm(String name) {
    return 'Usunąć „$name”? Nie będzie już można logować się tym kluczem.';
  }

  @override
  String passkeyAddedWhen(String when) {
    return 'Dodano: $when';
  }

  @override
  String passkeyLastUsed(String when) {
    return 'Ostatnio użyty: $when';
  }

  @override
  String get twoStepSetUp => 'Skonfiguruj aplikację uwierzytelniającą';

  @override
  String get twoStepAddAnother => 'Dodaj kolejny uwierzytelniacz';

  @override
  String get twoStepScan =>
      'Zeskanuj ten kod w aplikacji uwierzytelniającej (np. 1Password, Google Authenticator lub Authy) albo wpisz klucz konfiguracji, a potem podaj 6-cyfrowy kod.';

  @override
  String get twoStepKey => 'Klucz konfiguracji';

  @override
  String get twoStepCode => '6-cyfrowy kod';

  @override
  String get twoStepVerify => 'Zweryfikuj';

  @override
  String get twoStepNowOn => 'Logowanie dwuetapowe jest włączone.';

  @override
  String get twoStepAuthenticators => 'Aplikacje uwierzytelniające';

  @override
  String get twoStepRename => 'Zmień nazwę';

  @override
  String get twoStepRenameTitle => 'Zmień nazwę uwierzytelniacza';

  @override
  String get twoStepNameLabel => 'Nazwa';

  @override
  String get twoStepNameHint => 'Na przykład: Telefon służbowy';

  @override
  String get twoStepRemove => 'Usuń';

  @override
  String get twoStepRemoveConfirm =>
      'Usunąć tę aplikację uwierzytelniającą? Jeśli to twoja jedyna, zalogujesz się samym hasłem.';

  @override
  String get twoStepPromptTitle => 'Wpisz kod';

  @override
  String get twoStepPromptBody =>
      'Otwórz aplikację uwierzytelniającą i wpisz 6-cyfrowy kod, żeby dokończyć logowanie.';

  @override
  String get twoStepPromptAccount => 'Logowanie jako';

  @override
  String get casamaCloudName => 'Casama Cloud';

  @override
  String get newPasswordFor => 'Nowe hasło dla';

  @override
  String get connectAiAppAccount => 'Uzyskuje dostęp do';

  @override
  String joinAsAccount(String email, String server) {
    return 'Dołączysz jako $email na serwerze $server.';
  }

  @override
  String get requireTwoStep =>
      'Wymagaj logowania dwuetapowego dla właścicieli i administratorów';

  @override
  String get requireTwoStepHelp =>
      'Właściciele i administratorzy muszą go używać. Najpierw włącz je u siebie.';

  @override
  String get twoStepNeededForAdmin =>
      'Ta przestrzeń robocza wymaga logowania dwuetapowego dla właścicieli i administratorów. Skonfiguruj je albo zaloguj się ponownie z kodem, żeby korzystać z ustawień administratora.';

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
  String get suspendWorkspace => 'Zawieś';

  @override
  String get unsuspendWorkspace => 'Cofnij zawieszenie';

  @override
  String get suspendReason => 'Powód';

  @override
  String get suspendWorkspaceHelp =>
      'Jej komputery zatrzymają się, a boty przestaną działać. Nic nie zostanie usunięte i możesz cofnąć zawieszenie w każdej chwili.';

  @override
  String workspaceSuspended(String reason) {
    return 'Zawieszono: $reason';
  }

  @override
  String get workspaceSuspendedBanner =>
      'Ta przestrzeń robocza jest zawieszona, więc boty nie mogą działać, a komputery się nie uruchamiają. Skontaktuj się z administratorem tego serwera.';

  @override
  String get workspaceSuspendedBannerCloud =>
      'Ta przestrzeń robocza została zawieszona z powodu naruszenia warunków korzystania z Casama. Boty nie mogą działać i komputery się nie uruchamiają, ale nic nie zostało usunięte.';

  @override
  String get suspendNotifyOwners =>
      'Wyślij e-mail do właścicieli przestrzeni roboczej';

  @override
  String get suspendNotifyOwnersHelp =>
      'Dowiedzą się o zawieszeniu i o tym, jak skontaktować się z pomocą techniczną. Powód pozostaje wewnętrzny.';

  @override
  String get abuseKind_mining_pool => 'Zablokowano kopanie kryptowalut';

  @override
  String get abuseKind_blocked_port => 'Port poczty zablokowany';

  @override
  String get abuseKind_egress_flood => 'Przeciążenie ruchem';

  @override
  String get abuseKind_signup_blocked => 'Odrzucono rejestrację';

  @override
  String get abuseKind_email_link_blocked => 'Odrzucono e-mail logowania';

  @override
  String get abuseKind_suspended => 'Przestrzeń robocza zawieszona';

  @override
  String get abuseKind_unsuspended => 'Cofnięto zawieszenie';

  @override
  String get kindLocalMcp => 'Na komputerze';

  @override
  String get capMcp => 'Narzędzia lokalne (MCP)';

  @override
  String get localMcpServers => 'Narzędzia lokalne (MCP)';

  @override
  String get localMcpHelp =>
      'Serwery MCP na tym komputerze lub w twojej sieci, z których mogą korzystać boty – np. T3 Code, Claude Code, Codex czy aplikacje graficzne. Ich tokeny i logowania zostają na tym komputerze.';

  @override
  String get localMcpAdd => 'Dodaj lokalny serwer MCP';

  @override
  String get localMcpEmpty => 'Nie ma jeszcze lokalnych serwerów MCP.';

  @override
  String get localMcpName => 'Nazwa';

  @override
  String get localMcpStdio => 'Polecenie';

  @override
  String get localMcpLoopback => 'Adres';

  @override
  String get localMcpCommand => 'Polecenie';

  @override
  String get localMcpCommandHint => 'npx -y @example/mcp-server';

  @override
  String get localMcpUrl => 'Adres';

  @override
  String get localMcpFolder => 'Folder roboczy (opcjonalnie)';

  @override
  String get localMcpEnv =>
      'Zmienne środowiskowe (jedna para KEY=value w wierszu, przechowywane na tym komputerze)';

  @override
  String get localMcpNeedsCapability =>
      'Włącz powyżej „Narzędzia lokalne (MCP)”, żeby boty mogły z nich korzystać.';

  @override
  String get localMcpBadUrl =>
      'Użyj adresu http:// na tym komputerze lub we własnej sieci, np. http://127.0.0.1:3845/mcp, albo adresu https://.';

  @override
  String get localMcpBadFolder =>
      'Wybierz folder wewnątrz jednego z udostępnionych folderów.';

  @override
  String get codingAgents => 'Agenci kodujący';

  @override
  String get codingAgentsHelp =>
      'Boty mogą przekazywać zadania programistyczne tym agentom na tym komputerze. Korzystają z twoich własnych logowań i pracują w udostępnionych folderach.';

  @override
  String codingAgentsFound(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Znaleziono $nString agenta kodującego',
      many: 'Znaleziono $nString agentów kodujących',
      few: 'Znaleziono $nString agentów kodujących',
      one: 'Znaleziono 1 agenta kodującego',
      zero: 'Nie znaleziono agentów kodujących',
    );
    return '$_temp0';
  }

  @override
  String get localMcpNotSaved =>
      'Ten serwer nie jest jeszcze zapisany w przestrzeni roboczej. Usuń go i dodaj ponownie.';

  @override
  String get localMcpSignInKind => 'Logowanie';

  @override
  String get localMcpAuthNone => 'Brak';

  @override
  String get localMcpAuthToken => 'Token';

  @override
  String get localMcpAuthHeader => 'Nagłówek';

  @override
  String get localMcpAuthOAuth => 'Przeglądarka';

  @override
  String get localMcpToken => 'Token (przechowywany na tym komputerze)';

  @override
  String get localMcpHeaderName => 'Nazwa nagłówka';

  @override
  String get localMcpHeaderValue =>
      'Wartość nagłówka (przechowywana na tym komputerze)';

  @override
  String get localMcpOAuthHelp =>
      'Casama otwiera przeglądarkę, żeby umożliwić ci zalogowanie się do tego serwera. Logowanie zostaje na tym komputerze.';

  @override
  String get localMcpNetworkWarning =>
      'Ten serwer nie działa na tym komputerze. Boty mające dostęp do tego komputera mogą się z nim łączyć.';

  @override
  String get localMcpSignIn => 'Zaloguj się';

  @override
  String get localMcpNeedsSignIn => 'Wymaga logowania';

  @override
  String get localMcpEdit => 'Edytuj lokalny serwer MCP';

  @override
  String get localMcpImport => 'Dodaj z innych aplikacji';

  @override
  String get localMcpImportHelp =>
      'Serwery MCP skonfigurowane już w T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex lub Windsurf na tym komputerze.';

  @override
  String get localMcpImportNone =>
      'Nie znaleziono serwerów MCP w innych aplikacjach na tym komputerze.';

  @override
  String get localMcpImportAdded => 'Już dodano';

  @override
  String get localMcpImportRemote =>
      'Dostępny w internecie, więc zwykle dodawany w Połączeniach. Dodaj go tutaj tylko wtedy, gdy ma do niego dostęp wyłącznie ten komputer.';

  @override
  String get mcpQuestionDecline => 'Odrzuć';

  @override
  String get mcpQuestionSend => 'Wyślij';

  @override
  String get cardMcpQuestion => 'Pytanie';

  @override
  String get cardMcpSignIn => 'Logowanie';

  @override
  String get mcpSignInHereHelp =>
      'Zaloguj się, żeby twoje boty znów mogły z niego korzystać.';

  @override
  String localMcpSignedIn(String name) {
    return 'Zalogowano do $name';
  }

  @override
  String localMcpImportFrom(String source) {
    return 'Z: $source';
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
      other: 'Dodaj $nString serwera',
      many: 'Dodaj $nString serwerów',
      few: 'Dodaj $nString serwery',
      one: 'Dodaj 1 serwer',
      zero: 'Dodaj',
    );
    return '$_temp0';
  }

  @override
  String localMcpMissingValue(String name) {
    return '$name (przechowywane na tym komputerze)';
  }

  @override
  String mcpSignInTitle(String name) {
    return '$name wymaga twojego logowania';
  }

  @override
  String mcpSignInElsewhereHelp(String device) {
    return 'Otwórz Casama na urządzeniu $device i zaloguj się tam.';
  }

  @override
  String get mcpSignInElsewhereUnknownHelp =>
      'Otwórz Casama na komputerze, na którym działa to narzędzie, i zaloguj się tam.';

  @override
  String mcpQuestionTitle(String connection) {
    return '$connection pyta';
  }

  @override
  String mcpQuestionAnswered(String connection) {
    return 'Odpowiedziano: $connection';
  }

  @override
  String mcpQuestionDeclined(String connection) {
    return 'Odrzucono pytanie od $connection';
  }

  @override
  String mcpQuestionClosed(String connection) {
    return 'Pytanie od $connection zamknięte';
  }

  @override
  String get codingAgentsNone =>
      'Nie znaleziono agentów kodujących. Zainstaluj Claude Code, Codex lub narzędzie wiersza poleceń Cursor, żeby przekazywać im zadania programistyczne.';

  @override
  String get codingAgentsNeedShell =>
      'Agenci kodujący działają jako polecenia, więc wymagają włączonej opcji „Uruchamiać polecenia”.';

  @override
  String get allowCommands => 'Włącz';

  @override
  String get codingAgentAllow => 'Zezwól';

  @override
  String get codingAgentAllowed => 'Dozwolony';

  @override
  String get codingAgentsAllowHelp =>
      'Agent z przyciskiem „Zezwól” nie był jeszcze uruchamiany na tym komputerze. Zezwól raz, a boty będą mogły przekazywać mu zadania.';

  @override
  String get ownAgentsAdd => 'Dodaj własnego';

  @override
  String get ownAgentYours => 'Twój';

  @override
  String get ownAgentNotFound => 'Nie znaleziono na tym komputerze';

  @override
  String get ownAgentsHelp =>
      'Twoi własni agenci działają tylko na tym komputerze, na czatach działających w twoim imieniu. Nikt inny w przestrzeni roboczej ich nie widzi ani nie może ich zmieniać.';

  @override
  String get ownAgentFormTitle => 'Dodaj własnego agenta';

  @override
  String get ownAgentEditTitle => 'Edytuj swojego agenta';

  @override
  String get ownAgentName => 'Nazwa';

  @override
  String get ownAgentBin => 'Nazwa polecenia';

  @override
  String get ownAgentCommand => 'Polecenie';

  @override
  String ownAgentCommandHelp(String task, String folder, String result_file) {
    return 'Wstaw $task w miejscu zadania; Casama automatycznie ujmie je w cudzysłów. Każde polecenie zaczyna się od nazwy polecenia. Możesz też użyć $folder oraz $result_file, gdy agent zapisuje odpowiedź do pliku.';
  }

  @override
  String get ownAgentResult => 'Odczytywanie odpowiedzi';

  @override
  String get ownAgentResultTail => 'Końcówka wyjścia';

  @override
  String get ownAgentResultJson => 'Wiersz JSON z polem result';

  @override
  String get ownAgentResultStream => 'Strumień wierszy JSON';

  @override
  String get ownAgentResultField => 'Pole JSON';

  @override
  String get ownAgentResultFile => 'Zapisano do pliku';

  @override
  String get ownAgentResultFieldName => 'Nazwa pola';

  @override
  String get ownAgentTimeLimit => 'Limit czasu (minuty)';

  @override
  String get ownAgentTest => 'Testuj';

  @override
  String get ownAgentTestHelp =>
      'Test prosi agenta o odpowiedź jednym słowem „pong” na tym komputerze i pokazuje, co wypisał.';

  @override
  String ownAgentTestPassed(String reply) {
    return 'Odpowiedź: $reply';
  }

  @override
  String ownAgentTestFailed(int code) {
    return 'Nie odpowiedział zgodnie z oczekiwaniami (kod wyjścia $code).';
  }

  @override
  String get ownAgentTestTimedOut => 'Nie zdążył skończyć na czas.';

  @override
  String ownAgentBadCommand(String task) {
    return 'Wpisz nazwę, nazwę polecenia oraz polecenie z $task.';
  }

  @override
  String get board => 'Tablica';

  @override
  String get newTicket => 'Nowe zgłoszenie';

  @override
  String get newTicketSubtitle =>
      'Zadanie dla jednego z twoich botów, śledzone na tablicy.';

  @override
  String get allProjects => 'Wszystkie projekty';

  @override
  String get manageProjects => 'Zarządzaj projektami';

  @override
  String get filterByProject => 'Filtruj według projektu';

  @override
  String get moveTo => 'Przenieś do';

  @override
  String get noMatchingTickets => 'Brak pasujących zgłoszeń';

  @override
  String get noMatchingTicketsHelp =>
      'Żadne zgłoszenia nie pasują do tych filtrów.';

  @override
  String get clearFilters => 'Wyczyść filtry';

  @override
  String get ticketTitle => 'Tytuł';

  @override
  String get ticketDetails => 'Szczegóły';

  @override
  String get taskInReview => 'Do sprawdzenia';

  @override
  String get priority => 'Priorytet';

  @override
  String get priorityUrgent => 'Pilny';

  @override
  String get priorityHigh => 'Wysoki';

  @override
  String get priorityMedium => 'Średni';

  @override
  String get priorityLow => 'Niski';

  @override
  String get priorityNone => 'Brak priorytetu';

  @override
  String get filterAll => 'Wszystkie';

  @override
  String get filterMine => 'Moje';

  @override
  String get filterBots => 'Boty';

  @override
  String get assignee => 'Przypisano do';

  @override
  String get unassigned => 'Nieprzypisane';

  @override
  String get assignToMe => 'Ja';

  @override
  String get reviewRequired => 'Wymaga sprawdzenia';

  @override
  String get reviewRequiredHelp =>
      'Bot kończy ze statusem „Do sprawdzenia” zamiast „Gotowe”.';

  @override
  String get comments => 'Komentarze';

  @override
  String get addComment => 'Dodaj komentarz';

  @override
  String get sendComment => 'Wyślij';

  @override
  String get openThread => 'Otwórz wątek bota';

  @override
  String get deleteTicket => 'Usuń zgłoszenie';

  @override
  String get ticketResult => 'Wynik';

  @override
  String get noCommentsYet =>
      'Nie ma jeszcze komentarzy. Zostaw notatkę dla bota lub zespołu.';

  @override
  String get noTickets => 'Daj swoim botom coś do zrobienia';

  @override
  String get noTicketsHelp =>
      'Przekaż jedno zadanie albo cały cel. Postępy możesz śledzić tutaj.';

  @override
  String get tasksStartTicket => 'Dodaj zgłoszenie';

  @override
  String get tasksStartTicketHelp =>
      'Jedno zadanie. Przypisz je botowi, a od razu ruszy.';

  @override
  String get tasksStartProject => 'Rozpocznij projekt';

  @override
  String get tasksStartProjectHelp =>
      'Większy cel. Bot rozpisze go na zgłoszenia i poczeka na twoją zgodę.';

  @override
  String get tasksExamples => 'Albo zacznij od jednego z tych';

  @override
  String get tasksExampleResearch =>
      'Przeanalizuj moich trzech głównych konkurentów';

  @override
  String get tasksExampleDraft => 'Przygotuj szkic ogłoszenia premiery';

  @override
  String get tasksExampleTidy => 'Uporządkuj moje pliki';

  @override
  String get ticketStatus => 'Status';

  @override
  String get spaces => 'Przestrzenie robocze';

  @override
  String get newWorkspace => 'Nowa przestrzeń robocza';

  @override
  String get newWorkspaceSubtitle =>
      'Osobne miejsce dla zespołu, z własnymi botami, czatami i ludźmi.';

  @override
  String get joinWorkspaceHelp => 'Wklej otrzymany link z zaproszeniem.';

  @override
  String get inviteLinkField => 'Link z zaproszeniem';

  @override
  String get workspaceIcon => 'Ikona';

  @override
  String get workspaceColor => 'Kolor';

  @override
  String get workspaceSettings => 'Ustawienia przestrzeni roboczej';

  @override
  String get workspaceSettingsHelp =>
      'Nazwa, ikona, kolor i linki z zaproszeniem';

  @override
  String get inviteLinks => 'Linki z zaproszeniem';

  @override
  String get inviteLinksHelp =>
      'Każdy z linkiem może dołączyć po zalogowaniu, dopóki link nie wygaśnie, nie skończą się użycia albo go nie unieważnisz.';

  @override
  String get createInviteLink => 'Utwórz link';

  @override
  String get linkExpires => 'Wygasa';

  @override
  String get linkNever => 'Nigdy';

  @override
  String linkDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Za $daysString dnia',
      many: 'Za $daysString dni',
      few: 'Za $daysString dni',
      one: 'Za 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get linkMaxUses => 'Użycia';

  @override
  String get linkUnlimited => 'Bez limitu';

  @override
  String linkUses(String uses) {
    return 'Użyto: $uses';
  }

  @override
  String get linkRevoked => 'Unieważniony';

  @override
  String get revokeLink => 'Unieważnij';

  @override
  String get linkCopied => 'Skopiowano link z zaproszeniem.';

  @override
  String get inviteRole => 'Rola';

  @override
  String get shareLinkLabel => 'Udostępnij';

  @override
  String get botFolder => 'Folder';

  @override
  String get noFolder => 'Brak folderu';

  @override
  String get newFolder => 'Nowy folder…';

  @override
  String get folderName => 'Nazwa folderu';

  @override
  String get archiveBot => 'Archiwizuj bota';

  @override
  String archiveBotTitle(String name) {
    return 'Zarchiwizować $name?';
  }

  @override
  String get archiveBotBody =>
      'Zniknie z paska bocznego i przestanie działać. Jego czaty i historia zostają, a zawsze możesz przywrócić go z Zarchiwizowanych botów.';

  @override
  String get archive => 'Archiwizuj';

  @override
  String get archivedBots => 'Zarchiwizowane boty';

  @override
  String get unarchive => 'Przywróć';

  @override
  String botArchived(String name) {
    return 'Zarchiwizowano $name.';
  }

  @override
  String get deleteBot => 'Usuń bota';

  @override
  String deleteBotTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String deleteBotBody(String name) {
    return 'Wszystkie czaty z $name zostaną usunięte na dobre razem z wiadomościami, zdjęciami i plikami, a $name przestanie działać i zniknie z paska bocznego. Czaty grupowe i rejestry użycia pozostaną. Ustawienia i pamięć trafią do Zarchiwizowanych botów.';
  }

  @override
  String botDeleted(String name) {
    return 'Usunięto $name.';
  }

  @override
  String get settingsHistory => 'Historia ustawień';

  @override
  String get settingsHistoryHelp =>
      'Każda zmiana ustawień tego bota i kto ją wprowadził';

  @override
  String get noHistory => 'Nie ma jeszcze zmian.';

  @override
  String get restoreSettings => 'Przywróć te ustawienia';

  @override
  String restoreSettingsBody(String fields) {
    return 'Przywrócić $fields do stanu sprzed tej zmiany? Obecne ustawienia zostaną w historii.';
  }

  @override
  String changedByBot(String name) {
    return 'Zmienione przez: $name';
  }

  @override
  String get changedByPerson => 'Zmienione przez użytkownika';

  @override
  String get changedBySystem => 'Zmienione przez Casama';

  @override
  String get fieldName => 'nazwa';

  @override
  String get fieldInstructions => 'instrukcje';

  @override
  String get fieldModel => 'model';

  @override
  String get fieldAutonomy => 'autonomia';

  @override
  String get fieldBudget => 'budżet';

  @override
  String get fieldComputer => 'komputer';

  @override
  String get fieldArchived => 'archiwizacja';

  @override
  String secretRequestTitle(String bot, String service) {
    return '$bot potrzebuje klucza usługi $service';
  }

  @override
  String secretRequestHosts(String hosts) {
    return 'Tylko dla $hosts';
  }

  @override
  String get secretRequestHelp =>
      'Trafia prosto do sejfu. Bot nigdy go nie widzi.';

  @override
  String secretSaved(String name) {
    return 'Zapisano $name';
  }

  @override
  String get secretDeclined => 'Odrzucono';

  @override
  String secretWhat(String service) {
    return 'klucz usługi $service';
  }

  @override
  String totpWhat(String service) {
    return 'kod logowania usługi $service';
  }

  @override
  String takeoverHandedBackLine(String what) {
    return 'Oddano kontrolę: $what';
  }

  @override
  String takeoverLoginSharedLine(String host) {
    return 'Udostępniono logowanie dla $host';
  }

  @override
  String get shareLogin => 'Udostępnij logowanie';

  @override
  String get shareLoginUsername => 'E-mail lub nazwa użytkownika';

  @override
  String get shareLoginPassword => 'Hasło';

  @override
  String get shareLoginRemember => 'Zapamiętaj na przyszłość';

  @override
  String shareLoginHelp(String host, String bot) {
    return 'Używane tylko na $host. $bot nigdy nie widzi twojego hasła.';
  }

  @override
  String get shareLoginSave => 'Zapisz i zaloguj się';

  @override
  String loginRequestTitle(String bot, String host) {
    return '$bot czeka, aż zalogujesz się w $host';
  }

  @override
  String get signInOnPage => 'Zaloguj się na stronie';

  @override
  String loginOnPageLine(String host) {
    return 'Logowanie do $host na stronie';
  }

  @override
  String get loginOnPageHelp =>
      'Zaloguj się na stronie, a potem kliknij „Oddaj kontrolę”.';

  @override
  String get back => 'Wstecz';

  @override
  String deviceAccessNotShared(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Nie udostępniono: twój kalendarz',
      'reminders': 'Nie udostępniono: twoje przypomnienia',
      'contacts': 'Nie udostępniono: twoje kontakty',
      'places': 'Nie udostępniono: twoje miejsca',
      'photos': 'Nie udostępniono: twoje zdjęcia',
      'health': 'Nie udostępniono: twoje dane zdrowotne',
      'notifications': 'Nie udostępniono: twoje powiadomienia',
      'activity': 'Nie udostępniono: aktywność na twoim komputerze',
      'browserTab': 'Nie udostępniono: bieżąca karta przeglądarki',
      'browserHistory': 'Nie udostępniono: historia i zakładki przeglądarki',
      'alarm': 'Nie udostępniono: twoje alarmy',
      'home': 'Nie udostępniono: akcesoria w aplikacji Dom',
      'other': 'Nie udostępniono: dane z twojego urządzenia',
    });
    return '$_temp0';
  }

  @override
  String get decline => 'Odrzuć';

  @override
  String get signInCode => 'Kod logowania';

  @override
  String get secretKindValue => 'Klucz lub hasło';

  @override
  String get totpSeedLabel =>
      'Klucz konfiguracji, link otpauth:// lub kod widoczny teraz';

  @override
  String get totpSeedHelp =>
      'Klucz konfiguracji z weryfikacji dwuetapowej witryny pozwala botowi generować kolejne kody (nigdy nie widzi samego klucza). Albo wpisz kod widoczny teraz – trafi prosto do bota.';

  @override
  String get scanQrCode => 'Zeskanuj kod QR';

  @override
  String totpRequestTitle(String bot, String service) {
    return '$bot potrzebuje kodu logowania do usługi $service';
  }

  @override
  String get search => 'Szukaj';

  @override
  String get searchHint =>
      'Szukaj w czatach, pamięci, umiejętnościach, zgłoszeniach i plikach';

  @override
  String get searchEmptyPrompt => 'Wpisz co najmniej 2 znaki.';

  @override
  String searchNoResults(String query) {
    return 'Nic nie znaleziono dla „$query”.';
  }

  @override
  String get searchMessages => 'Wiadomości';

  @override
  String get searchChats => 'Czaty';

  @override
  String get searchTickets => 'Zgłoszenia';

  @override
  String get searchFiles => 'Pliki';

  @override
  String get searchFilesAsleep =>
      'Pliki na uśpionych komputerach nie są przeszukiwane. Uruchom komputer, żeby uwzględnić jego pliki.';

  @override
  String get searchSearching => 'Wyszukiwanie…';

  @override
  String get searchJumpHint => 'Szukaj lub przejdź do…';

  @override
  String get searchRecent => 'Ostatnie';

  @override
  String get searchClearRecent => 'Wyczyść';

  @override
  String get searchRemoveRecent => 'Usuń z ostatnich wyszukiwań';

  @override
  String get searchJumpBackIn => 'Wróć do';

  @override
  String get searchNeedsYou => 'Czeka na ciebie';

  @override
  String searchWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rzeczy czeka na ciebie',
      many: '$n rzeczy czeka na ciebie',
      few: '$n rzeczy czekają na ciebie',
      one: '1 rzecz czeka na ciebie',
    );
    return '$_temp0';
  }

  @override
  String get searchGoTo => 'Przejdź do';

  @override
  String get searchTopHits => 'Najlepsze trafienia';

  @override
  String get searchScopeAll => 'Wszystko';

  @override
  String get searchMemories => 'Pamięć';

  @override
  String get searchKeepTyping =>
      'Pisz dalej, żeby przeszukać wiadomości, pamięć i pliki.';

  @override
  String searchAskBot(String bot, String query) {
    return 'Zapytaj $bot o „$query”';
  }

  @override
  String get searchAskBotHelp => 'Rozpoczyna nowy czat z tym pytaniem';

  @override
  String get searchKeysHint => '↑ ↓ nawiguj   ↵ otwórz   esc zamknij';

  @override
  String get searchClear => 'Wyczyść wyszukiwanie';

  @override
  String get installFor => 'Zainstaluj dla';

  @override
  String get wholeWorkspace => 'Cała przestrzeń robocza';

  @override
  String get skillCatalog => 'Katalog umiejętności';

  @override
  String get searchSkills => 'Szukaj umiejętności';

  @override
  String get all => 'Wszystkie';

  @override
  String skillFiles(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pliku',
      many: '$countString plików',
      few: '$countString pliki',
      one: '1 plik',
    );
    return '$_temp0';
  }

  @override
  String get install => 'Zainstaluj';

  @override
  String skillInstalled(String name) {
    return 'Zainstalowano $name.';
  }

  @override
  String get noResults => 'Brak wyników.';

  @override
  String get importFromGitHub => 'Importuj z GitHub';

  @override
  String get importFromGitHubHelp =>
      'Wklej link do folderu z plikiem SKILL.md. Zobaczysz wszystkie pliki, zanim cokolwiek zostanie zainstalowane. Prywatne repozytoria używają sekretu GITHUB_TOKEN dozwolonego dla api.github.com.';

  @override
  String get preview => 'Podgląd';

  @override
  String get skillScriptsNote =>
      'Skrypty z umiejętności uruchamiają się wyłącznie na komputerze bota, nigdy na serwerze.';

  @override
  String get binaryFile => '(plik binarny)';

  @override
  String skillUpdate(String name) {
    return 'Zaktualizuj $name';
  }

  @override
  String get checkingForUpdates => 'Sprawdzanie aktualizacji…';

  @override
  String get skillUpToDate => 'Już aktualne.';

  @override
  String get update => 'Aktualizuj';

  @override
  String get filesAdded => 'Dodane';

  @override
  String get filesChanged => 'Zmienione';

  @override
  String get filesRemoved => 'Usunięte';

  @override
  String get fromCatalog => 'Z katalogu';

  @override
  String get savedByBot => 'Zapisane przez bota';

  @override
  String get checkForUpdates => 'Sprawdź aktualizacje';

  @override
  String get attachSkill => 'Dołącz umiejętność';

  @override
  String get rerunSetup => 'Uruchom konfigurację ponownie';

  @override
  String get rerunSetupHelp =>
      'Odpowiedz ponownie na pytania konfiguracyjne i przejrzyj nową propozycję';

  @override
  String get trace => 'Ślad';

  @override
  String get openTrace => 'Otwórz ślad';

  @override
  String get editMessage => 'Edytuj';

  @override
  String get editMessageHelp =>
      'Wysłanie ponownie uruchomi rozmowę od tego miejsca. Pierwotna wersja zostaje; przełączaj się strzałkami.';

  @override
  String get previousVersion => 'Poprzednia wersja';

  @override
  String get nextVersion => 'Następna wersja';

  @override
  String get quietHours => 'Cisza nocna';

  @override
  String get quietHoursHelp =>
      'Powiadomienia czekają do końca ciszy nocnej; Skrzynka nadal się zapełnia. Zatwierdzenia na czacie, w którym akurat jesteś, nadal przychodzą.';

  @override
  String quietHoursRange(String start, String end) {
    return 'Od $start do $end';
  }

  @override
  String get off => 'Wył.';

  @override
  String get botNotifications => 'Powiadomienia od tego bota';

  @override
  String get botNotificationsHelp =>
      'Czy ten bot przestrzega twojej ciszy nocnej';

  @override
  String get botMayCall => 'Może do mnie dzwonić';

  @override
  String get botMayCallHelp =>
      'Ten bot może do ciebie zadzwonić, gdy sprawa jest warta rozmowy. Wyłączone: zamiast tego wyśle powiadomienie.';

  @override
  String get quietDefault => 'Przestrzegaj mojej ciszy nocnej';

  @override
  String get quietAlways => 'Zawsze mnie powiadamiaj';

  @override
  String get quietCustom => 'Własna cisza nocna';

  @override
  String get from => 'Od';

  @override
  String get until => 'Do';

  @override
  String get shareAsTemplate => 'Udostępnij jako szablon';

  @override
  String get shareAsTemplateRow =>
      'Plik lub link z instrukcjami, umiejętnościami i rutynami';

  @override
  String get shareAsTemplateHelp =>
      'Zawiera instrukcje, umiejętności, rutyny i usługi, z których korzysta. Nigdy kluczy ani sekretów.';

  @override
  String get copyLink => 'Kopiuj link';

  @override
  String get includeMemories => 'Dołącz pamięć';

  @override
  String get includeMemoriesHelp =>
      'To, czego nauczył się o tobie. Udostępniaj ostrożnie.';

  @override
  String get saveAsFile => 'Zapisz jako plik';

  @override
  String get notABotTemplate => 'Ten plik nie jest szablonem bota Casama.';

  @override
  String get importBot => 'Importuj bota';

  @override
  String botImported(String name) {
    return '$name gotowy do pracy.';
  }

  @override
  String botImportedConnect(String name, String services) {
    return '$name gotowy do pracy. Połącz $services w Integracjach, żeby mógł z nich korzystać.';
  }

  @override
  String get whatComesWithIt => 'Co zawiera';

  @override
  String get connectAfterImport => 'Połącz po imporcie';

  @override
  String get importRoutines => 'Zaplanuj jego rutyny';

  @override
  String importMemories(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zachowaj $countString zapisu w pamięci',
      many: 'Zachowaj $countString zapisów w pamięci',
      few: 'Zachowaj $countString zapisy w pamięci',
      one: 'Zachowaj 1 zapis w pamięci',
    );
    return '$_temp0';
  }

  @override
  String get startingRoutine => 'Uruchamianie rutyny…';

  @override
  String get offlineSaved => 'Offline. Wyświetlanie zapisanych wiadomości.';

  @override
  String get loadEarlierMessages => 'Wcześniejsze wiadomości';

  @override
  String get chatLoadFailedTitle => 'Nie udało się wczytać tego czatu';

  @override
  String get chatLoadFailedBody => 'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get projects => 'Projekty';

  @override
  String get newProject => 'Nowy projekt';

  @override
  String get noProjects => 'Nie ma jeszcze projektów';

  @override
  String get projectsHelp =>
      'Projekt łączy jedną sprawę w całość: czat, plan, zadania do zrobienia, pliki i wszystko, co powstało w jego ramach. Pracuj nad nim z botem albo pozwól botowi zaplanować go i wykonać samodzielnie.';

  @override
  String get newProjectHelp =>
      'Łączy jedną sprawę w całość: czat, plan, zadania do zrobienia, pliki i wszystko, co powstało w jego ramach.';

  @override
  String get startPlanning => 'Rozpocznij planowanie';

  @override
  String get projectTitle => 'Tytuł';

  @override
  String get projectGoal => 'Cel';

  @override
  String get projectDoneWhen => 'Gotowe, gdy';

  @override
  String get projectLead => 'Bot prowadzący';

  @override
  String get projectBudget => 'Budżet';

  @override
  String get projectGoalHint =>
      'Co powinno powstać na koniec? Strona powitalna na mojej domenie…';

  @override
  String get projectDoneHint => 'Opcjonalnie. Po czym poznasz, że to koniec';

  @override
  String get projectBudgetHint =>
      'Opcjonalnie. Praca zatrzymuje się po wyczerpaniu budżetu';

  @override
  String get projectThread => 'Czat projektu';

  @override
  String get approvePlan => 'Zatwierdź plan';

  @override
  String get pause => 'Wstrzymaj';

  @override
  String get resume => 'Wznów';

  @override
  String get milestones => 'Kamienie milowe';

  @override
  String get needsSignoff => 'czeka na twoje zatwierdzenie';

  @override
  String get signOff => 'Zatwierdź';

  @override
  String get projectPlan => 'Plan';

  @override
  String get tickets => 'Zgłoszenia';

  @override
  String get projectTimeline => 'Oś czasu';

  @override
  String get projectPlanning => 'Planowanie';

  @override
  String get projectActive => 'Aktywny';

  @override
  String get projectPaused => 'Wstrzymany';

  @override
  String get projectBlocked => 'Zablokowany';

  @override
  String get projectDone => 'Ukończony';

  @override
  String get projectCancelled => 'Anulowany';

  @override
  String get projectName => 'Nazwa';

  @override
  String get projectNameHint => 'Space Dodger, wiosenny newsletter…';

  @override
  String get createProject => 'Utwórz projekt';

  @override
  String projectWorksAlone(String bot) {
    return 'Pozwól $bot pracować nad tym samodzielnie';
  }

  @override
  String get projectWorksAloneHelp =>
      'Przygotuje plan do zatwierdzenia przez ciebie, a potem będzie pracować w sesjach aż do osiągnięcia celu. Nic nie ruszy, zanim nie zatwierdzisz.';

  @override
  String get projectWorksAloneOn => 'Pracuje w sesjach aż do osiągnięcia celu.';

  @override
  String get projectWorksAloneOff => 'Pracujecie nad tym razem na jego czacie.';

  @override
  String get projectMade => 'Stworzone w tym projekcie';

  @override
  String projectMadeEmpty(String bot) {
    return 'Jeszcze nic. Wszystko, co $bot stworzy na czacie tego projektu, pojawi się tutaj.';
  }

  @override
  String get projectSeeAll => 'Zobacz wszystko';

  @override
  String get projectTodos => 'Do zrobienia';

  @override
  String get projectFiles => 'Pliki';

  @override
  String projectFilesHelp(String folder, String bot) {
    return '$folder na komputerze $bot';
  }

  @override
  String get projectMarkDone => 'Oznacz jako ukończone';

  @override
  String get projectReopen => 'Otwórz ponownie';

  @override
  String get projectCover => 'Okładka';

  @override
  String get projectCoverNone => 'Brak';

  @override
  String projectCoverName(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'sailboat': 'Żaglówka',
      'mountain': 'Góra',
      'seedling': 'Sadzonka',
      'compass': 'Kompas',
      'lantern': 'Latarnia',
      'telescope': 'Teleskop',
      'map': 'Mapa',
      'chess': 'Szachy',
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
      other: '$countString elementu',
      many: '$countString elementów',
      few: '$countString elementy',
      one: '1 element',
      zero: 'Jeszcze nic',
    );
    return '$_temp0';
  }

  @override
  String get creationProjectLabel => 'Projekt';

  @override
  String get creationMoveToProject => 'Przenieś do projektu';

  @override
  String get creationNoProject => 'Bez projektu';

  @override
  String get makeProject => 'Zamień w projekt';

  @override
  String get makeProjectTitle => 'Zamień ten temat w projekt';

  @override
  String makeProjectHelp(String bot) {
    return 'Prace $bot z tego tematu trafią do projektu, tak samo jak wszystko, co stworzy tu później.';
  }

  @override
  String get openProject => 'Otwórz projekt';

  @override
  String get theBot => 'bot';

  @override
  String get forYou => 'Dla ciebie';

  @override
  String get inboxNeedsYou => 'Czeka na ciebie';

  @override
  String inboxNeedsYouCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Czeka na ciebie ($nString)';
  }

  @override
  String get inboxBriefs => 'Podsumowania';

  @override
  String get inboxUpdates => 'Aktualizacje';

  @override
  String get inboxEmptyHelp =>
      'Prośby, poranne podsumowania, powiadomienia i nowe strony od twoich botów pojawiają się tutaj.';

  @override
  String get inboxNeedsYouEmpty => 'Nic nie czeka teraz na ciebie';

  @override
  String get inboxNeedsYouEmptyHelp =>
      'Gdy bot będzie potrzebować decyzji, twojej pomocy albo będzie mieć pomysł, pojawi się tutaj.';

  @override
  String get noBriefs => 'Nie ma jeszcze porannych podsumowań';

  @override
  String botPublishedPage(String bot, String title) {
    return '$bot publikuje: $title';
  }

  @override
  String get forYouEmpty => 'Na razie nic dla ciebie';

  @override
  String get forYouEmptyHelp =>
      'Włącz wiadomości od bota w jego ustawieniach, żeby dostawać poranne podsumowanie i sugestie w ciągu dnia.';

  @override
  String morningBriefFrom(String name) {
    return 'Poranne podsumowanie od: $name';
  }

  @override
  String get suggestions => 'Sugestie';

  @override
  String suggestedBy(String name) {
    return 'Sugestia od: $name';
  }

  @override
  String get dismissSuggestion => 'Odrzucić tę sugestię?';

  @override
  String dismissSuggestionHelp(String bot) {
    return 'Wybierz, czy $bot może wrócić do tego później.';
  }

  @override
  String get justThisOnce => 'Tylko tym razem';

  @override
  String justThisOnceHelp(String bot) {
    return 'Ukryj na razie. Jeśli później nadal będzie to ważne, $bot może zasugerować to ponownie.';
  }

  @override
  String get dontSuggestAgain => 'Nie sugeruj tego więcej';

  @override
  String dontSuggestAgainHelp(String bot) {
    return 'Zniesione na stałe. $bot zapamięta, że wolisz tego nie dostawać.';
  }

  @override
  String wontSuggestAgain(String bot) {
    return 'Rozumiem. $bot nie zasugeruje tego ponownie.';
  }

  @override
  String get doIt => 'Zrób to';

  @override
  String get checkins => 'Wiadomości od bota';

  @override
  String get checkinsHelp =>
      'Poranne podsumowanie i sprawdzanie co kilka godzin, czy coś wymaga twojej uwagi. Domyślnie wyłączone.';

  @override
  String get briefTime => 'Poranne podsumowanie o';

  @override
  String get scanEvery => 'Sprawdzaj co';

  @override
  String hours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString godziny',
      many: '$countString godzin',
      few: '$countString godziny',
      one: '1 godzinę',
    );
    return '$_temp0';
  }

  @override
  String get dailyCap => 'Limit dzienny';

  @override
  String get on => 'Wł.';

  @override
  String get actionRules => 'Zasady działań';

  @override
  String get actionRulesRow => 'Co może robić bez pytania';

  @override
  String get actionRulesHelp =>
      'Zasady określają działanie dla każdej czynności: zezwól, zezwól w granicach limitów, najpierw pytaj albo przekaż ci do dokończenia. Wygrywa najbardziej szczegółowa zasada; bez zasady decyduje autonomia bota. Boty nie mogą zmieniać własnych zasad.';

  @override
  String get addRule => 'Dodaj zasadę';

  @override
  String get addRuleHelp => 'Wybierz, co bot robi i jak ma sobie z tym radzić.';

  @override
  String get noRules => 'Nie ma jeszcze zasad. Decyduje poziom autonomii bota.';

  @override
  String get otherTools => 'Konkretne narzędzia';

  @override
  String get workspaceRule => 'Zasada przestrzeni roboczej';

  @override
  String get catSend => 'Wysyłanie wiadomości';

  @override
  String get catPay => 'Płatności';

  @override
  String get catDelete => 'Usuwanie';

  @override
  String get catPublish => 'Publikowanie';

  @override
  String get catShare => 'Udostępnianie i zaproszenia';

  @override
  String get catSignIn => 'Logowanie';

  @override
  String get whenTheBot => 'Kiedy bot wykonuje';

  @override
  String get itShould => 'Co ma robić';

  @override
  String get ruleAllow => 'Zezwalaj';

  @override
  String get ruleAllowLimits => 'Działaj w ramach limitów';

  @override
  String get ruleAsk => 'Najpierw pytaj mnie';

  @override
  String get ruleHandOff => 'Przekaż mi do dokończenia';

  @override
  String get ruleDomains => 'Tylko do tych domen (oddzielone przecinkami)';

  @override
  String get ruleMaxAmount => 'Maksymalnie do tej kwoty';

  @override
  String get ruleForWorkspace => 'Dla każdego bota w przestrzeni roboczej';

  @override
  String get watchers => 'Obserwacje';

  @override
  String get watchersRow => 'Czego pilnuje';

  @override
  String get noWatchers => 'Niczego nie obserwuje';

  @override
  String get watchersHelp =>
      'Poproś bota „daj znać, kiedy…”, a będzie obserwować stronę, odpowiedź, wynik lub godzinę. Sprawdzanie nic nie kosztuje, dopóki coś się nie zmieni.';

  @override
  String get watcherActive => 'Obserwuje';

  @override
  String get watcherPaused => 'Wstrzymano';

  @override
  String get watcherDone => 'Gotowe';

  @override
  String get watcherExpired => 'Wygasła';

  @override
  String firedTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'uruchomiono $countString razu',
      many: 'uruchomiono $countString razy',
      few: 'uruchomiono $countString razy',
      one: 'uruchomiono 1 raz',
      zero: 'jeszcze nie uruchomiono',
    );
    return '$_temp0';
  }

  @override
  String get connectAiApp => 'Połącz aplikację AI';

  @override
  String connectAiAppAsk(String app) {
    return '$app chce używać Casama';
  }

  @override
  String get connectAiAppHelpShort =>
      'Może wyświetlać listę twoich botów, zlecać im zadania i odczytywać wyniki w wybranej przestrzeni roboczej, w twoim imieniu. Zatwierdzenia i zasady twoich botów nadal obowiązują.';

  @override
  String get connectAiAppSendsTo => 'Po wyrażeniu zgody wrócisz do';

  @override
  String get connectAiAppUnknown =>
      'Casama nie rozpoznaje tego adresu. Każdy może nadać aplikacji dowolną nazwę, więc zezwól na dostęp tylko wtedy, gdy to ty łączysz tę usługę i ufasz tej witrynie.';

  @override
  String get connectAiAppDone => 'Gotowe. Możesz wrócić do aplikacji AI.';

  @override
  String get refuse => 'Odmów';

  @override
  String get allow => 'Zezwól';

  @override
  String get connectAiApps => 'Połącz aplikacje AI';

  @override
  String get connectAiAppsHelp =>
      'Aplikacje obsługujące MCP łączą się z tym adresem i logują albo używają klucza API. Działają w imieniu osoby, która je połączyła.';

  @override
  String get connectedAiApps => 'Połączone aplikacje AI';

  @override
  String get connectedAiAppsHelp =>
      'Aplikacje połączone przez logowanie. Odłączona aplikacja natychmiast traci dostęp do tej przestrzeni roboczej.';

  @override
  String get connectedAiAppsAdminHelp =>
      'Aplikacje, które osoby z tej przestrzeni roboczej połączyły przez logowanie. Odłączona aplikacja natychmiast traci dostęp.';

  @override
  String get noConnectedAiApps => 'Nie połączono jeszcze żadnych aplikacji AI.';

  @override
  String mcpConnectionUsed(String when) {
    return 'Użyto $when';
  }

  @override
  String mcpConnectionConnected(String when) {
    return 'Połączono $when';
  }

  @override
  String mcpConnectionBy(String person, String when) {
    return '$person · $when';
  }

  @override
  String get disconnectAiAppBody =>
      'Natychmiast przestanie działać w tej przestrzeni roboczej. Żeby używać jej ponownie, połącz ją jeszcze raz z poziomu aplikacji.';

  @override
  String get mcpApprovals => 'Zezwól na zatwierdzenia z aplikacji AI';

  @override
  String get mcpApprovalsHelp =>
      'Połączone aplikacje mogą zatwierdzać działania twoich botów.';

  @override
  String get newApiKey => 'Nowy klucz API';

  @override
  String get apiKeyName => 'Nazwa';

  @override
  String get newGroupChat => 'Nowy czat grupowy';

  @override
  String groupFromMentionTitle(String names) {
    return 'Rozpocząć czat grupowy z: $names?';
  }

  @override
  String groupFromMentionBody(String bot, String names) {
    return 'Ten czat jest tylko z $bot, więc $names nie przeczyta tego tutaj. Na czacie grupowym będziesz ty, $bot i $names, a ta wiadomość trafi tam.';
  }

  @override
  String get groupFromMentionStart => 'Rozpocznij czat grupowy';

  @override
  String get groupFromMentionSendHere => 'Wyślij tutaj';

  @override
  String get groupChats => 'Czaty grupowe';

  @override
  String groupWhoAnswers(String names) {
    return 'Odpowie: $names';
  }

  @override
  String get groupEveryoneAnswers => 'Odpowiedzą wszyscy';

  @override
  String get groupMentionHint => 'Oznacz bota przez @ lub @everyone';

  @override
  String routineRan(String name) {
    return 'Uruchomiono rutynę „$name”';
  }

  @override
  String groupBotCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bota',
      many: '$countString botów',
      few: '$countString boty',
      one: '1 bot',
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
      other: '$countString rzeczy czeka na ciebie',
      many: '$countString rzeczy czeka na ciebie',
      few: '$countString rzeczy czekają na ciebie',
      one: '1 rzecz czeka na ciebie',
    );
    return '$_temp0';
  }

  @override
  String get newGroupChatHelp =>
      'Zbierz od 2 do 10 botów na jednym czacie. @Nazwa pyta jednego bota; @everyone prosi prowadzącego o zaplanowanie i podział pracy.';

  @override
  String get groupCreate => 'Utwórz czat grupowy';

  @override
  String get groupCrewEmpty => 'Wybierz poniżej boty, żeby utworzyć grupę.';

  @override
  String get groupLeadShort => 'Prowadzący';

  @override
  String get groupMakeLead => 'Ustaw jako prowadzącego';

  @override
  String groupRemoveBot(String name) {
    return 'Usuń $name';
  }

  @override
  String groupPickMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybierz jeszcze $count bota',
      many: 'Wybierz jeszcze $count botów',
      few: 'Wybierz jeszcze $count boty',
      one: 'Wybierz jeszcze 1 bota',
    );
    return '$_temp0';
  }

  @override
  String get groupFull => 'To już 10 botów – maksimum dla jednej grupy.';

  @override
  String get groupLeadHint =>
      'Prowadzący planuje pracę, gdy użyjesz @everyone. Stuknij innego bota u góry, żeby przekazać mu prowadzenie.';

  @override
  String groupLeadIs(String name) {
    return 'Prowadzi $name: planuje pracę, gdy użyjesz @everyone. Stuknij innego bota u góry, żeby zmienić prowadzącego.';
  }

  @override
  String groupPickOneMoreLead(String name) {
    return 'Wybierz jeszcze 1 bota. Prowadzi $name; stuknij innego bota u góry, żeby zmienić prowadzącego.';
  }

  @override
  String get groupNeedTwoBots =>
      'Czat grupowy wymaga co najmniej dwóch botów. Najpierw utwórz kolejnego bota.';

  @override
  String get groupSearchBots => 'Szukaj botów';

  @override
  String get groupNoMatch => 'Żaden bot nie pasuje do tej nazwy.';

  @override
  String get groupTitle => 'Nazwa (opcjonalnie)';

  @override
  String get groupPickBots => 'Boty';

  @override
  String get groupLead => 'Prowadzi grupę';

  @override
  String get mentionEveryone => 'everyone';

  @override
  String get pages => 'Strony';

  @override
  String get pagesRow => 'Opublikowane raporty i pulpity';

  @override
  String get noPages => 'Nie ma jeszcze stron';

  @override
  String get pagesHelp =>
      'Poproś bota o raport, pulpit lub tracker, a opublikuje go jako stronę. Strony otwierają się w przeglądarce i pozostają prywatne, dopóki ich nie udostępnisz.';

  @override
  String get pagePrivate => 'Tylko ja';

  @override
  String get pageWorkspace => 'Przestrzeń robocza';

  @override
  String get pagePublic => 'Każdy z linkiem';

  @override
  String get pageRefreshes => 'Odświeża się według harmonogramu';

  @override
  String get pageCardOpen => 'Strona · Stuknij, aby otworzyć';

  @override
  String get exportPdf => 'Eksportuj PDF';

  @override
  String get pageMakePublicTitle => 'Upublicznić tę stronę?';

  @override
  String get pageMakePublicBody =>
      'Każdy z linkiem będzie mógł ją otworzyć, razem z danymi na niej. Możesz cofnąć to w każdej chwili; link przestanie wtedy działać.';

  @override
  String get pageMakePublic => 'Upublicznij';

  @override
  String get pagePublicLinkTitle => 'Link publiczny';

  @override
  String get pagePublicLinkBody =>
      'Skopiowano. Nie pojawia się w wyszukiwarkach.';

  @override
  String deletePageTitle(String title) {
    return 'Usunąć „$title”?';
  }

  @override
  String get openPages => 'Otwórz w Stronach';

  @override
  String get discard => 'Odrzuć';

  @override
  String get discardChangesTitle => 'Odrzucić zmiany?';

  @override
  String get discardChangesBody => 'Twoje zmiany nie zostały zapisane.';

  @override
  String get keepEditing => 'Edytuj dalej';

  @override
  String get teachTask => 'Naucz zadania';

  @override
  String get teachWhichBot => 'Który bot ma się tego nauczyć?';

  @override
  String get teachRecording => 'Nagrywanie';

  @override
  String get teachRecordingPaused => 'Nagrywanie zatrzymane';

  @override
  String get teachRecordingHelp =>
      'Wykonaj zadanie tak jak zwykle. Każdy krok zapisuje się z tym, co widać na ekranie; pola haseł nigdy nie są zapisywane.';

  @override
  String get teachStop => 'Zatrzymaj';

  @override
  String get teachMarkSecret => 'Oznacz jako sekret';

  @override
  String get teachMarkSecretHelp =>
      'Wpisany przed chwilą tekst znika z nagrania i staje się sekretem, o który bot pyta.';

  @override
  String get teachDraftTitle => 'Nowa umiejętność';

  @override
  String get teachDrafting => 'Tworzenie umiejętności na podstawie nagrania…';

  @override
  String teachSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kroku',
      many: '$countString kroków',
      few: '$countString kroki',
      one: '1 krok',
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
      other: '$countString kroku',
      many: '$countString kroków',
      few: '$countString kroki',
      one: '1 krok',
    );
    return 'Pokazane czynności ($_temp0)';
  }

  @override
  String get teachReviewHelp =>
      'Sprawdź kroki, dane wejściowe i warunki powodzenia, a potem zapisz. Możesz przetestować od razu.';

  @override
  String get teachDraftFailed =>
      'Bot nie zdołał napisać szkicu. Opisz kroki samodzielnie na podstawie nagrania poniżej albo je odrzuć.';

  @override
  String get teachAlreadySaved => 'Ta umiejętność jest zapisana';

  @override
  String get teachSaveAndTry => 'Zapisz i wypróbuj';

  @override
  String teachSaved(String name) {
    return 'Zapisano $name';
  }

  @override
  String get teachDiscardTitle => 'Odrzucić to nagranie?';

  @override
  String get teachDiscardBody =>
      'Każdy zapisany krok, migawka i zrzut ekranu zostaną usunięte.';

  @override
  String teachStepClick(int x, int y) {
    return 'Kliknij w $x, $y';
  }

  @override
  String teachStepType(String text) {
    return 'Wpisz „$text”';
  }

  @override
  String teachStepSecret(String name) {
    return 'Wpisz sekret $name';
  }

  @override
  String teachStepKey(String key) {
    return 'Naciśnij $key';
  }

  @override
  String get teachStepScroll => 'Przewiń';

  @override
  String get plugins => 'Wtyczki';

  @override
  String get pluginsRow => 'Umiejętności i narzędzia z pakietów wtyczek';

  @override
  String get noPlugins => 'Nie ma jeszcze wtyczek';

  @override
  String get pluginsHelp =>
      'Wtyczki to pakiety Agent Plugins 1.0 na GitHubie. Mogą dodawać umiejętności i narzędzia MCP; ich serwery działają na komputerze tego bota, nigdy na serwerach Casama.';

  @override
  String get addPlugin => 'Dodaj wtyczkę';

  @override
  String get addPluginHelp =>
      'Wklej link GitHub do folderu wtyczki. Zobaczysz, co dodaje, zanim cokolwiek zostanie zainstalowane.';

  @override
  String get pluginAdds => 'Dodaje';

  @override
  String pluginStdio(String command) {
    return 'Uruchamia się na komputerze bota: $command';
  }

  @override
  String pluginRemote(String url) {
    return 'Łączy się z $url';
  }

  @override
  String pluginTalksTo(String hosts) {
    return 'Łączy się z: $hosts';
  }

  @override
  String get pluginSkill => 'Umiejętność';

  @override
  String get pluginHosts => 'Sieć';

  @override
  String get pluginServerError => 'Nie udało się uruchomić';

  @override
  String get pluginRunsOnComputer => 'Działa na komputerze bota';

  @override
  String get pluginWhereToolsRun => 'Gdzie działają jej narzędzia';

  @override
  String get pluginWhereToolsRunHelp =>
      'Na twoim własnym komputerze narzędzia mają dostęp do tego, co się na nim znajduje, i tylko ty możesz z nich korzystać na swoich czatach. Nie dotyczy to serwerów w internecie.';

  @override
  String get pluginPlaceBot => 'Komputer bota';

  @override
  String pluginPlaceMine(String name) {
    return 'Mój komputer: $name';
  }

  @override
  String pluginRunsOnDevice(String name) {
    return 'Działa na $name';
  }

  @override
  String get pluginRunsOnDeviceHelp =>
      'Jej narzędzia działają tylko na czatach z osobą, do której należy ten komputer';

  @override
  String get pluginRunsOnDeviceOffline =>
      'Offline: jej narzędzia znów zadziałają, gdy otworzysz tam aplikację Casama';

  @override
  String get pluginUpToDate => 'Już aktualne';

  @override
  String get checkForUpdate => 'Sprawdź aktualizacje';

  @override
  String get uninstall => 'Odinstaluj';

  @override
  String uninstallPluginTitle(String name) {
    return 'Odinstalować $name?';
  }

  @override
  String get uninstallPluginBody =>
      'Jej umiejętności, narzędzia, pliki i zapisane sekrety zostaną usunięte z tego bota.';

  @override
  String updatePluginTitle(String name) {
    return 'Zaktualizuj $name';
  }

  @override
  String pluginDiffSkillsAdded(String names) {
    return 'Nowe umiejętności: $names';
  }

  @override
  String pluginDiffSkillsChanged(String names) {
    return 'Zmienione umiejętności: $names';
  }

  @override
  String pluginDiffSkillsRemoved(String names) {
    return 'Usunięte umiejętności: $names';
  }

  @override
  String pluginDiffServersAdded(String names) {
    return 'Nowe serwery narzędzi: $names';
  }

  @override
  String pluginDiffServersChanged(String names) {
    return 'Zmienione serwery narzędzi: $names';
  }

  @override
  String pluginDiffServersRemoved(String names) {
    return 'Usunięte serwery narzędzi: $names';
  }

  @override
  String pluginDiffHosts(String hosts) {
    return 'Łączy się z nowymi hostami: $hosts';
  }

  @override
  String get pluginDiffNone => 'Brak zmian w tym, co dodaje.';

  @override
  String get next => 'Dalej';

  @override
  String get botNameLabel => 'Nazwa';

  @override
  String get importAgent => 'Importuj agenta';

  @override
  String get importAgentHelp =>
      'Przenieś bota z OpenClaw lub Hermes Agent albo wklej konfigurację z Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark lub Instinct: jego osobowość, umiejętności, harmonogramy i pamięć. Wszystko sprawdzisz przed utworzeniem. Pliki z kluczami i ustawieniami nigdy nie są odczytywane.';

  @override
  String get importAgentPickFolder => 'Wybierz jego folder';

  @override
  String get importAgentPickZip => 'Prześlij plik ZIP jego folderu';

  @override
  String get importPasteChoice => 'Wklej konfigurację bota';

  @override
  String get importPasteChoiceHelp =>
      'Z Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark, Instinct lub innej aplikacji';

  @override
  String get importPasteTitle => 'Wklej konfigurację bota';

  @override
  String get importPasteHelp =>
      'Wyślij swojemu botowi poniższy prompt, a potem wklej jego całą odpowiedź. Wszystko przejrzysz, zanim powstanie nowy bot.';

  @override
  String get importPasteSource => 'Gdzie jest teraz twój bot?';

  @override
  String get importPasteOther => 'Gdzieś indziej';

  @override
  String get importPasteStep1 => '1. Wyślij botowi ten prompt';

  @override
  String get importPasteReply => '2. Wklej jego odpowiedź';

  @override
  String get importPasteSafety =>
      'Wiersze wyglądające na klucze, hasła lub numery kart są usuwane. Po imporcie zaloguj się ponownie do jego aplikacji.';

  @override
  String get importPasteSubtitle => 'Wklejona konfiguracja';

  @override
  String get agentImportReviewHelp =>
      'Odznacz wszystko, czego nie chcesz. Nic nie powstanie, dopóki nie zaimportujesz.';

  @override
  String get agentImportNoPersona => 'Nie znaleziono pliku osobowości.';

  @override
  String agentImportSkills(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString umiejętności',
      many: '$countString umiejętności',
      few: '$countString umiejętności',
      one: '1 umiejętność',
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
      other: '$countString rutyny',
      many: '$countString rutyn',
      few: '$countString rutyny',
      one: '1 rutyna',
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
      other: '$countString zapisu w pamięci',
      many: '$countString zapisów w pamięci',
      few: '$countString zapisy w pamięci',
      one: '1 zapis w pamięci',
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
      other: '$countString innego pliku',
      many: '$countString innych plików',
      few: '$countString inne pliki',
      one: '1 inny plik',
    );
    return 'Skopiuj $_temp0 do ~/imported/ na jego komputerze';
  }

  @override
  String agentImportSkipped(String files) {
    return 'Nie zaimportowano: $files';
  }

  @override
  String agentImportedWithFiles(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Zaimportowano $name i skopiowano pliki ($countString) na jego komputer';
  }

  @override
  String agentImportedFilesLater(String name) {
    return 'Zaimportowano $name. Pozostałych plików nie udało się jeszcze skopiować; przypisz mu komputer i zaimportuj ponownie, żeby je skopiować.';
  }

  @override
  String get importMemoryTitle => 'Importuj pamięć z ChatGPT lub Claude';

  @override
  String get importMemoryHelp =>
      'Skopiuj ten prompt do ChatGPT lub Claude, a potem wklej odpowiedź poniżej.';

  @override
  String get importMemoryPick => 'Zostaw to, co się zgadza; odznacz resztę.';

  @override
  String get importMemoryPaste => 'Jego odpowiedź';

  @override
  String get importMemoryNone =>
      'Nie znaleziono zapisów w pamięci w tej odpowiedzi.';

  @override
  String memoriesImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zapisu w pamięci',
      many: '$countString zapisów w pamięci',
      few: '$countString zapisy w pamięci',
      one: '1 zapis w pamięci',
    );
    return 'Dodano $_temp0';
  }

  @override
  String get routinesAsFiles => 'Rutyny i umiejętności jako pliki';

  @override
  String get routinesAsFilesHelp =>
      'Każda rutyna i umiejętność jako plik Markdown: eksportuj je, edytuj dowolnym narzędziem, importuj z powrotem lub trzymaj w repozytorium GitHub.';

  @override
  String get exportFiles => 'Eksportuj jako pliki';

  @override
  String get importFiles => 'Importuj pliki';

  @override
  String get importFilesApply => 'Zastosuj';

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

    return 'Nowe: $createdString, zmienione: $updatedString, bez zmian: $unchangedString';
  }

  @override
  String filesImported(int created, int updated) {
    final intl.NumberFormat createdNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String createdString = createdNumberFormat.format(created);
    final intl.NumberFormat updatedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    return 'Zaimportowano: $createdString nowych, $updatedString zmienionych';
  }

  @override
  String get gitSync => 'Synchronizacja z Git';

  @override
  String get gitSyncOff => 'Wył.';

  @override
  String get gitSyncHelp =>
      'Zmiany w Casama są zapisywane jako commity w repozytorium, a wypchnięcia do niego aktualizują Casama po sprawdzeniu. Jeśli plik zmienił się w obu miejscach, Casama zachowuje swoją wersję i otwiera pull request. Wymaga sekretu GITHUB_TOKEN dozwolonego dla api.github.com.';

  @override
  String get gitSyncNeedsToken => 'Wymaga sekretu GITHUB_TOKEN';

  @override
  String gitSyncedWhen(String when) {
    return 'Zsynchronizowano: $when';
  }

  @override
  String get gitSyncPr => 'Pull request czeka na ciebie';

  @override
  String get syncNow => 'Synchronizuj teraz';

  @override
  String get syncQueued => 'Synchronizacja w ciągu minuty';

  @override
  String get gitBranch => 'Gałąź';

  @override
  String get gitFolder => 'Folder w repozytorium (opcjonalnie)';

  @override
  String get gitSyncOn => 'Synchronizacja włączona';

  @override
  String get gitSyncRemove => 'Zatrzymaj synchronizację';

  @override
  String get gitWebhookTitle => 'Dodaj ten webhook do repozytorium';

  @override
  String get gitWebhookHelp =>
      'W ustawieniach repozytorium dodaj webhook dla zdarzeń push z tym adresem i sekretem (typ zawartości application/json). Sekret jest widoczny tylko teraz.';

  @override
  String get gitWebhookUrl => 'Payload URL';

  @override
  String get gitWebhookSecret => 'Sekret';

  @override
  String get knowledge => 'Wiedza';

  @override
  String get knowledgeRow => 'Dokumenty, które może przeszukiwać i cytować';

  @override
  String get noKnowledge => 'Nie ma jeszcze wiedzy';

  @override
  String get knowledgeHelp =>
      'Dodaj pliki, witrynę lub repozytorium GitHub. Przeszukuje je, gdy są potrzebne, i podaje, z którego dokumentu pochodzi odpowiedź.';

  @override
  String get addKnowledge => 'Dodaj wiedzę';

  @override
  String get addKnowledgeHelp =>
      'Pliki PDF, Word, Markdown, HTML, CSV lub tekstowe; witrynę (jedna domena, zgodnie z jej robots.txt); albo dokumenty z repozytorium. Witryny i repozytoria odświeżają się codziennie.';

  @override
  String get knowledgeFiles => 'Pliki';

  @override
  String get knowledgeWebsite => 'Witryna';

  @override
  String get knowledgePickFiles => 'Wybierz pliki';

  @override
  String get knowledgeWebsiteUrl => 'Adres witryny';

  @override
  String get knowledgeRepoUrl => 'Link GitHub';

  @override
  String get knowledgeShareAll =>
      'Udostępnij każdemu botowi w przestrzeni roboczej';

  @override
  String get knowledgeShared => 'Cała przestrzeń robocza';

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
      other: '$docsString dokumentu',
      many: '$docsString dokumentów',
      few: '$docsString dokumenty',
      one: '1 dokument',
    );
    return '$_temp0, fragmentów: $chunksString';
  }

  @override
  String get knowledgeError => 'Nie udało się odczytać';

  @override
  String get knowledgeSyncing => 'Czytanie…';

  @override
  String get knowledgePending => 'Oczekuje na odczytanie';

  @override
  String get add => 'Dodaj';

  @override
  String skillIdeaFrom(String bot, String name) {
    return '$bot sugeruje umiejętność: $name';
  }

  @override
  String skillEditFrom(String bot, String name) {
    return '$bot sugeruje ulepszenie: $name';
  }

  @override
  String skillUsesTools(String tools) {
    return 'Używa: $tools';
  }

  @override
  String get saveSkill => 'Zapisz umiejętność';

  @override
  String get applyEdit => 'Zastosuj zmianę';

  @override
  String skillSaved(String name) {
    return 'Zapisano $name';
  }

  @override
  String skillUpdated(String name) {
    return 'Zaktualizowano $name';
  }

  @override
  String get skillStats => 'Jak sobie radzi';

  @override
  String get skillNotUsedYet => 'Jeszcze nieużywana';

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

    return 'Użyto $usesString razy · $rateString% udanych · $failuresString błędów · $correctionsString poprawek';
  }

  @override
  String skillLastFailure(String date) {
    return 'Ostatni problem: $date';
  }

  @override
  String get skillHistory => 'Wcześniejsze wersje';

  @override
  String get replays => 'Sekwencje';

  @override
  String get replaysRow => 'Nagrane kroki wykonywane automatycznie';

  @override
  String get noReplays => 'Nie ma jeszcze sekwencji';

  @override
  String get replaysHelp =>
      'Sekwencja to nagrany zestaw kroków w przeglądarce lub na pulpicie, który bot powtarza bez zmian – szybciej i taniej. Jeśli któryś krok przestanie działać, bot przejmuje zadanie od tego miejsca i może zaktualizować sekwencję. Zapisz ją z nagrania nauki albo poproś bota o zapisanie tego, co właśnie zrobił.';

  @override
  String replaySteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kroku',
      many: '$countString kroków',
      few: '$countString kroki',
      one: '1 krok',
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
      other: 'uruchomiono $runsString razu',
      many: 'uruchomiono $runsString razy',
      few: 'uruchomiono $runsString razy',
      one: 'uruchomiono 1 raz',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failures,
      locale: localeName,
      other: '$failuresString wymagało pomocy',
      many: '$failuresString wymagało pomocy',
      few: '$failuresString wymagały pomocy',
      one: '1 wymagało pomocy',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String runReplay(String name) {
    return 'Uruchom $name';
  }

  @override
  String get runReplayHelp => 'Sprawdź wypełnione wartości, a potem uruchom.';

  @override
  String get run => 'Uruchom';

  @override
  String get saveAsReplay => 'Zapisz też jako sekwencję';

  @override
  String replaySaved(String name) {
    return 'Zapisano sekwencję $name';
  }

  @override
  String get passwordManagers => 'Menedżery haseł';

  @override
  String get passwordManagersRow =>
      'Logowania z 1Password lub Bitwarden dla botów';

  @override
  String get noPasswordManagers => 'Nie połączono żadnego menedżera haseł';

  @override
  String get passwordManagersHelp =>
      'Boty mogą logować się za pomocą danych z wybranych przez ciebie sejfów. Nigdy nie widzą hasła: wpisuje się ono w przeglądarce wyłącznie w witrynach powiązanych z danym logowaniem.';

  @override
  String get connectPasswordManager => 'Połącz menedżer haseł';

  @override
  String get pmWorkspace => 'Cała przestrzeń robocza';

  @override
  String get pmJustMe => 'Tylko ja';

  @override
  String get pmNoVaults => 'Nie wybrano jeszcze sejfów';

  @override
  String pmVaults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sejfu',
      many: '$countString sejfów',
      few: '$countString sejfy',
      one: '1 sejf',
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
      other: '$countString loginu',
      many: '$countString loginów',
      few: '$countString loginy',
      one: '1 login',
    );
    return '$_temp0';
  }

  @override
  String get pmOnePasswordHelp =>
      'Korzysta z serwera 1Password Connect z tokenem konta usługi.';

  @override
  String get pmBitwardenHelp =>
      'Korzysta z Vault Management API Bitwardena (bw serve) dla kolekcji twojej organizacji.';

  @override
  String get pmConnectUrl => 'Adres serwera Connect';

  @override
  String get pmConnectToken => 'Token Connect';

  @override
  String get pmBwUrl => 'Adres bw serve';

  @override
  String get pmBwToken => 'Token dostępu (opcjonalnie)';

  @override
  String get pmForWorkspace => 'Dla całej przestrzeni roboczej';

  @override
  String get pmChooseVaults => 'Sejfy dostępne dla botów';

  @override
  String get pmChooseVaultsHelp =>
      'Dla botów dostępne są tylko logowania z zaznaczonych przez ciebie sejfów lub kolekcji.';

  @override
  String get welcomeGettingReady => 'Przygotowywanie twojego miejsca…';

  @override
  String get setUpManually => 'Skonfiguruj ręcznie';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get inviteLinkCopied =>
      'Skopiowano link z zaproszeniem. Wyślij go osobom, z którymi współpracujesz.';

  @override
  String get inviteFriends => 'Zaproś znajomych';

  @override
  String inviteFriendsRow(String amount) {
    return 'Zyskaj $amount darmowego użycia za każdego znajomego, który dołączy';
  }

  @override
  String get inviteFriendsRowPlain => 'Udostępnij Casama znajomym';

  @override
  String inviteFriendsHeadline(String amount) {
    return 'Podaruj Casama, zyskaj $amount';
  }

  @override
  String get inviteFriendsHeadlinePlain => 'Udostępnij Casama znajomym';

  @override
  String inviteFriendsHelp(String amount) {
    return 'Wyślij swój link znajomemu. Gdy założy konto i ukończy swój pierwszy czat, otrzymasz $amount darmowego użycia.';
  }

  @override
  String get inviteFriendsHelpPlain =>
      'Wyślij swój link znajomemu. Może założyć konto od razu.';

  @override
  String get inviteFriendsYourCode =>
      'Twój kod zaproszenia. Stuknij, aby skopiować.';

  @override
  String get inviteFriendsShare => 'Udostępnij link';

  @override
  String get inviteFriendsCopyLink => 'Kopiuj link';

  @override
  String get inviteFriendsCopied => 'Skopiowano. Wyślij go znajomemu.';

  @override
  String inviteFriendsShareText(String link, String code) {
    return 'Dołącz do mnie na Casama, gdzie współpracownicy AI załatwiają sprawy za ciebie: $link (kod zaproszenia $code)';
  }

  @override
  String get inviteFriendsProgress => 'Twoje zaproszenia';

  @override
  String get inviteFriendsJoined => 'Znajomi, którzy dołączyli';

  @override
  String inviteFriendsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString osoby nie ukończyło jeszcze pierwszego czatu',
      many: '$countString osób nie ukończyło jeszcze pierwszego czatu',
      few: '$countString osoby nie ukończyły jeszcze pierwszego czatu',
      one: '1 osoba nie ukończyła jeszcze pierwszego czatu',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsEarned => 'Zdobyte darmowe użycie';

  @override
  String inviteFriendsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $countString znajomego może dać ci nagrodę',
      many: 'Jeszcze $countString znajomych może dać ci nagrodę',
      few: 'Jeszcze $countString znajomych może dać ci nagrodę',
      one: 'Jeszcze 1 znajomy może dać ci nagrodę',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsCapReached =>
      'Osiągnięto maksymalną nagrodę z zaproszeń. Dziękujemy!';

  @override
  String get inviteFriendsHow => 'Jak to działa';

  @override
  String get inviteFriendsStep1 => 'Udostępnij link lub kod znajomemu';

  @override
  String get inviteFriendsStep2 =>
      'Założy konto i wpisze twój kod w ciągu tygodnia';

  @override
  String inviteFriendsStep3(String amount) {
    return 'Gdy ukończy pierwszy czat, otrzymasz $amount darmowego użycia';
  }

  @override
  String get inviteFriendsStep3Plain =>
      'Zacznie działać ze swoimi współpracownikami AI';

  @override
  String get inviteFriendsUnavailable =>
      'Zaproszenia nie są dostępne na tym serwerze.';

  @override
  String get referralHaveCode => 'Masz kod od znajomego?';

  @override
  String get referralCodeHint => 'Kod zaproszenia';

  @override
  String get referralUse => 'Użyj';

  @override
  String get referralRedeemed => 'Dodano kod zaproszenia. Witaj w Casama!';

  @override
  String referralRedeemedFrom(String name) {
    return 'Dołączasz z zaproszenia od $name. Witaj w Casama!';
  }

  @override
  String referralJoinedThrough(String name) {
    return 'Dołączasz z zaproszenia od $name.';
  }

  @override
  String get referralJoinedThroughFriend =>
      'Dołączasz z zaproszenia od znajomego.';

  @override
  String referralInvitedBy(String name) {
    return 'Masz zaproszenie od $name';
  }

  @override
  String get referralInvitedByFriend => 'Masz zaproszenie od znajomego';

  @override
  String get referralWelcomeTitle => 'Witaj w Casama';

  @override
  String get referralWelcomeHelp =>
      'Współpracownicy AI, którzy pracują dla ciebie na własnych komputerach. Przyjmij zaproszenie, żeby znajomy otrzymał bonus.';

  @override
  String get referralAccept => 'Przyjmij zaproszenie';

  @override
  String get referralGetStarted => 'Rozpocznij';

  @override
  String get referralInvalid => 'To zaproszenie nie działa';

  @override
  String get referralInvalidHelp =>
      'Kod mógł zostać błędnie wpisany. Nadal możesz założyć konto i korzystać z Casama.';

  @override
  String inviteFriendsHeadlineBoth(String amount) {
    return 'Podaruj $amount, zyskaj $amount';
  }

  @override
  String inviteFriendsHelpBoth(String amount) {
    return 'Wyślij swój link znajomemu. Gdy założy konto z twoim kodem i ukończy pierwszy czat, każde z was otrzyma $amount darmowego użycia.';
  }

  @override
  String inviteFriendsHelpTwo(String reward, String welcome) {
    return 'Wyślij swój link znajomemu. Gdy założy konto z twoim kodem i ukończy pierwszy czat, otrzymasz $reward darmowego użycia, a znajomy dostanie $welcome.';
  }

  @override
  String inviteFriendsStep3Both(String amount) {
    return 'Gdy ukończy pierwszy czat, każde z was otrzyma $amount darmowego użycia';
  }

  @override
  String inviteFriendsStep3Two(String reward, String welcome) {
    return 'Gdy ukończy pierwszy czat, ty dostaniesz $reward, a znajomy dostanie $welcome';
  }

  @override
  String inviteFriendsShareTextBonus(String link, String code, String amount) {
    return 'Dołącz do mnie na Casama, gdzie współpracownicy AI załatwiają sprawy za ciebie. Załóż konto z moim kodem zaproszenia $code, a otrzymasz $amount darmowego użycia: $link';
  }

  @override
  String referralHaveCodeHelp(String amount) {
    return 'Wpisz go w ciągu tygodnia od założenia konta, a po pierwszym czacie dostaniesz $amount darmowego użycia.';
  }

  @override
  String referralWelcomeEarned(String amount) {
    return 'Twój bonus powitalny $amount jest w twojej przestrzeni roboczej.';
  }

  @override
  String referralWelcomePending(String amount) {
    return 'Twój bonus powitalny $amount pojawi się po pierwszym czacie.';
  }

  @override
  String referralWelcomeHelpBonus(String amount) {
    return 'Współpracownicy AI, którzy pracują dla ciebie na własnych komputerach. Przyjmij zaproszenie i zyskaj $amount darmowego użycia po pierwszym czacie.';
  }

  @override
  String referralRedeemedBonus(String amount) {
    return 'Wszystko gotowe! Twój bonus powitalny $amount pojawi się po pierwszym czacie.';
  }

  @override
  String get connectManaged => 'Zaloguj się przez Composio';

  @override
  String connectManagedHelp(String app) {
    return 'Casama łączy $app przez Composio, które obsługuje logowanie. Możesz odłączyć się w dowolnej chwili.';
  }

  @override
  String get sharing => 'Udostępnianie';

  @override
  String get sharingRow =>
      'Kto może z nim czatować, edytować go lub nim zarządzać';

  @override
  String get sharingHelp =>
      'Każdy w przestrzeni roboczej może czatować z botem, chyba że ustawisz go jako prywatnego. Dodane osoby mogą z nim czatować, edytować jego ustawienia albo zarządzać dostępem. Bot pracujący dla danej osoby korzysta wyłącznie z jej własnego komputera i połączeń.';

  @override
  String get sharingPrivate => 'Prywatny';

  @override
  String get sharingPrivateOn => 'Widoczny tylko dla ciebie i osób poniżej';

  @override
  String get sharingPrivateOff =>
      'Każdy w przestrzeni roboczej może z nim czatować';

  @override
  String get sharingPeople => 'Osoby';

  @override
  String get sharingOnlyCreator => 'Tylko twórca';

  @override
  String get sharingEveryoneChats =>
      'Każdy może czatować; dodaj osoby, które mogą go edytować';

  @override
  String sharingEveryoneRole(String role) {
    return 'Każdy z rolą $role';
  }

  @override
  String get accessChat => 'Może czatować';

  @override
  String get accessEdit => 'Może edytować';

  @override
  String get accessAdmin => 'Może zarządzać';

  @override
  String get sharingSaved => 'Zapisano udostępnianie';

  @override
  String get triggerCalendar => 'Spotkania';

  @override
  String routineCalendar(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'W okolicach pasujących spotkań ($minutesString min)',
      many: 'W okolicach pasujących spotkań ($minutesString min)',
      few: 'W okolicach pasujących spotkań ($minutesString min)',
      one: 'W okolicach pasujących spotkań ($minutesString min)',
      zero: 'Na początku pasujących spotkań',
    );
    return '$_temp0';
  }

  @override
  String get calendarTriggerNeedsCalendar =>
      'Najpierw połącz Kalendarz Google lub Outlooka.';

  @override
  String get calendarTriggerCalendar => 'Kalendarz';

  @override
  String calendarOffset(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString min',
      many: '$minutesString min',
      few: '$minutesString min',
      one: '$minutesString min',
      zero: 'Na początku',
    );
    return '$_temp0';
  }

  @override
  String get calendarOutsideGuests =>
      'Tylko spotkania z osobami spoza mojej firmy';

  @override
  String get calendarVideoLink => 'Tylko spotkania z linkiem wideo';

  @override
  String get calendarTitleMatch => 'Tylko tytuły zawierające (opcjonalnie)';

  @override
  String get fullAccess => 'Pełny dostęp';

  @override
  String get fullAccessHelp =>
      'Boty działają bez pytania o zgodę, na swoich komputerach i na twoim Macu. Płatności, zmiany haseł i twoje własne reguły „Najpierw pytaj” nadal wymagają zgody.';

  @override
  String get fullAccessConfirmTitle => 'Włączyć pełny dostęp?';

  @override
  String get fullAccessConfirmBody =>
      'Każdy bot w tej przestrzeni roboczej będzie mógł wysyłać wiadomości, usuwać pliki, uruchamiać polecenia na twoim Macu i dodawać połączenia bez uprzedniego pytania o zgodę. Płatności i zmiany haseł nadal wymagają twojej zgody.';

  @override
  String get fullAccessTurnOn => 'Włącz';

  @override
  String get botToBot => 'Boty mogą rozmawiać ze sobą';

  @override
  String get botToBotHelp =>
      'Boty mogą oznaczać się przez @, pisać do siebie i przekazywać sobie zadania.';

  @override
  String get capMessages => 'Wiadomości (iMessage)';

  @override
  String get chatApps => 'Aplikacje do czatu';

  @override
  String get chatAppsRow => 'Telegram, e-mail, SMS, Slack, WhatsApp i inne';

  @override
  String get whatsappAgentTitle => 'WhatsApp (agent osobisty)';

  @override
  String whatsappAgentSubtitle(String bot) {
    return 'Rozmawiaj z $bot z własnego konta WhatsApp, używając klucza API agenta';
  }

  @override
  String get whatsappAgentConnect => 'Połącz WhatsApp';

  @override
  String get whatsappAgentConnectTitle => 'Połącz WhatsApp';

  @override
  String get whatsappAgentConnectHelp =>
      'Utwórz w WhatsApp agenta osobistego i wklej jego klucz API. Tylko ty możesz do niego pisać.';

  @override
  String get whatsappAgentStep1 =>
      '1. Otwórz WhatsApp → Ustawienia → Agenci → Dodaj agenta, nadaj mu nazwę i stuknij Dodaj.';

  @override
  String get whatsappAgentStep2 =>
      '2. Otwórz czat agenta, stuknij Informacje o czacie → Klucz API i skopiuj klucz.';

  @override
  String get whatsappAgentStep3 =>
      '3. Wklej klucz API poniżej i stuknij Połącz.';

  @override
  String get whatsappAgentPrivacyNote =>
      'Dostępne w obsługiwanych krajach. Czaty z agentami innych firm są zarządzane przez Meta i nie mają szyfrowania end-to-end.';

  @override
  String get whatsappAgentLearnMore => 'Pomoc WhatsApp';

  @override
  String get whatsappAgentModeAgent => 'Agent osobisty (klucz API)';

  @override
  String get whatsappAgentModeCloud => 'Business Cloud API (webhook)';

  @override
  String get whatsappAgentConnectedTitle => 'Prawie gotowe';

  @override
  String whatsappAgentConnectedBody(String bot) {
    return 'Wyślij wiadomość do nowego agenta w WhatsApp, żeby zacząć rozmowę z $bot.';
  }

  @override
  String get whatsappAgentStatusConnected => 'Podłączono';

  @override
  String get whatsappAgentStatusWaiting =>
      'Czekamy na twoją pierwszą wiadomość w WhatsApp';

  @override
  String get whatsappAgentStatusInvalidKey => 'Klucz API przestał działać';

  @override
  String get whatsappAgentStatusConflict =>
      'Inna aplikacja używa tego klucza API';

  @override
  String get whatsappAgentStatusPaused => 'Wstrzymany';

  @override
  String get whatsappAgentUpdateKey => 'Zaktualizuj klucz API';

  @override
  String get whatsappAgentUpdateKeyHelp =>
      'Jeśli wygenerujesz nowy klucz albo zainstalujesz WhatsApp od nowa, wklej nowy klucz API z Informacje o czacie → Klucz API.';

  @override
  String get whatsappAgentKeyUpdated => 'Zaktualizowano klucz API WhatsApp';

  @override
  String get botEmail => 'Adres e-mail';

  @override
  String get botEmailRow => 'Nadaj temu botowi własny adres';

  @override
  String botEmailClaimTitle(String name) {
    return 'Nadaj $name adres e-mail';
  }

  @override
  String get botEmailClaimHelp =>
      'Ludzie mogą pisać na ten adres, a bot odpowiada e-mailem. Przekazuj mu wszystko: rachunki, rezerwacje, newslettery.';

  @override
  String get botEmailNameHint => 'ada';

  @override
  String get botEmailNameFixed => 'Nazwy nie można później zmienić.';

  @override
  String get botEmailNameLabel => 'Nazwa';

  @override
  String botEmailWillBe(String address) {
    return 'Adres twojego bota: $address.';
  }

  @override
  String get botEmailClaim => 'Utwórz adres';

  @override
  String get botEmailTaken => 'Ta nazwa jest zajęta. Wybierz jedną z tych:';

  @override
  String get botEmailClaimed => 'Twój bot ma już adres';

  @override
  String get botEmailClaimedHelp =>
      'Powitalny e-mail jest już w drodze do ciebie. Odpowiedz na niego albo prześlij dalej dowolną wiadomość.';

  @override
  String get botEmailCopy => 'Kopiuj';

  @override
  String get botEmailCopied => 'Skopiowano';

  @override
  String get botEmailContacts => 'Dodaj do kontaktów';

  @override
  String botEmailWrite(String name) {
    return 'Napisz do $name';
  }

  @override
  String get botEmailPaused =>
      'Wstrzymano. Nadal odbiera i przechowuje pocztę, ale nie odpowiada.';

  @override
  String get botEmailPause => 'Wstrzymaj';

  @override
  String get botEmailResume => 'Wznów';

  @override
  String get botEmailSenders => 'Dozwoleni nadawcy';

  @override
  String get botEmailSendersHelp =>
      'Tylko te osoby dostają odpowiedzi. Poczta od nieznajomych jest zachowywana, ale niczego nie uruchamia.';

  @override
  String get botEmailEditSenders => 'Edytuj w Aplikacjach do czatu';

  @override
  String get botEmailMove => 'Przenieś do innego bota';

  @override
  String get botEmailMoveHelp =>
      'Adres i jego poczta przeniosą się do drugiego bota.';

  @override
  String get botEmailRelease => 'Zwolnij adres';

  @override
  String get botEmailReleaseHelp =>
      'Przestaje odbierać na stałe. Ta nazwa nigdy nie zostanie przyznana ponownie.';

  @override
  String botEmailReleaseConfirm(String address) {
    return 'Zwolnić adres $address? Natychmiast przestanie odbierać wiadomości, a nazwa nigdy nie zostanie użyta ponownie.';
  }

  @override
  String get botEmailReleaseNow => 'Zwolnij';

  @override
  String get botEmailMoved => 'Przeniesiono';

  @override
  String botEmailNewBotRow(String name) {
    return 'Nadaj $name adres e-mail';
  }

  @override
  String get botEmailInbox => 'Skrzynka';

  @override
  String get botEmailInboxRow => 'Zachowana poczta, nieznajomi i pliki';

  @override
  String get botEmailEmpty => 'Nie ma jeszcze poczty';

  @override
  String get botEmailStrangers => 'Nieznajomi';

  @override
  String get botEmailAll => 'Cała poczta';

  @override
  String get botEmailUnconfirmed => 'Nie udało się potwierdzić tego nadawcy';

  @override
  String get botEmailAllow => 'Zezwól';

  @override
  String get botEmailBlock => 'Zablokuj';

  @override
  String get botEmailBlocked =>
      'Zablokowano. Nowe wiadomości z tego adresu będą odrzucane.';

  @override
  String get botEmailUnblock => 'Odblokuj';

  @override
  String get botEmailOpenChat => 'Otwórz czat';

  @override
  String get botEmailFiles => 'Pliki';

  @override
  String get botEmailNewSenders => 'Informuj mnie o nowych nadawcach';

  @override
  String get botEmailNewSendersHelp =>
      'Najwyżej raz dziennie. Wyłączone, dopóki nie włączysz.';

  @override
  String get botEmailTryTitle => 'Rzeczy do wypróbowania';

  @override
  String get botEmailTryForward => 'Prześlij dalej rachunek albo rezerwację';

  @override
  String get botEmailTryForwardHelp =>
      'Prześlij dalej cokolwiek na powyższy adres. Przeczyta to i odpowie tutaj.';

  @override
  String get botEmailTryReceipts => 'Pilnuj moich paragonów';

  @override
  String botEmailTryReceiptsHelp(String address) {
    return 'Tworzy rutynę, która porządkuje pocztę wysłaną na $address.';
  }

  @override
  String get botEmailTryDigest => 'Jeden przegląd tygodniowo';

  @override
  String botEmailTryDigestHelp(String address) {
    return 'Tworzy rutynę, która zbiera newslettery z $address w cotygodniowe podsumowanie.';
  }

  @override
  String get botEmailTryCopied => 'Skopiowano adres';

  @override
  String get botEmailTryMade => 'Utworzono rutynę';

  @override
  String get botEmailReceiptsName => 'Pilnuj moich paragonów';

  @override
  String get botEmailReceiptsInstructions =>
      'Zapisz paragon z tej wiadomości: za co był, ile wynosił i kiedy. Nic nie pisz, chyba że coś wygląda nie tak.';

  @override
  String get botEmailDigestName => 'Cotygodniowy przegląd newsletterów';

  @override
  String get botEmailDigestInstructions =>
      'Zbierz newslettery z tego tygodnia i wyślij jedno krótkie podsumowanie: tylko najważniejsze nagłówki, nic więcej.';

  @override
  String get botEmailTriggerTag => 'Tag adresu';

  @override
  String get botEmailTriggerTagHelp =>
      'Tylko wiadomości z tym tagiem, np. zakupy dla ada+zakupy@. Dotyczy tylko adresów e-mail.';

  @override
  String get botEmailTriggerUnconfirmed =>
      'Odbieraj też od niepotwierdzonych nadawców';

  @override
  String get botEmailTriggerAutomatic => 'Odbieraj też wiadomości automatyczne';

  @override
  String botEmailStorage(String used, String limit) {
    return '$used z $limit';
  }

  @override
  String botEmailStorageUsed(String used) {
    return 'Wykorzystano $used';
  }

  @override
  String get botEmailStorageFull =>
      'Skrzynka jest pełna, więc nowe wiadomości są odrzucane. Usuń stare wiadomości, żeby zwolnić miejsce.';

  @override
  String get botEmailSelect => 'Zaznacz';

  @override
  String get botEmailSelectDone => 'Gotowe';

  @override
  String get botEmailDelete => 'Usuń';

  @override
  String botEmailDeleteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Usuń $n wiadomości',
      many: 'Usuń $n wiadomości',
      few: 'Usuń $n wiadomości',
      one: 'Usuń 1 wiadomość',
    );
    return '$_temp0';
  }

  @override
  String botEmailDeleteTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Usunąć $n wiadomości?',
      many: 'Usunąć $n wiadomości?',
      few: 'Usunąć $n wiadomości?',
      one: 'Usunąć tę wiadomość?',
    );
    return '$_temp0';
  }

  @override
  String get botEmailDeleteBody =>
      'Ich treść i pliki znikną na dobre. Kopie już obecne na czacie pozostaną.';

  @override
  String get botEmailDeleteOlder => 'Usuń starszą pocztę';

  @override
  String get botEmailOlder30Days => 'Starsze niż 30 dni';

  @override
  String get botEmailOlder6Months => 'Starsze niż 6 miesięcy';

  @override
  String get botEmailOlderYear => 'Starsze niż rok';

  @override
  String botEmailDeleteOlderConfirm(String age) {
    String _temp0 = intl.Intl.selectLogic(age, {
      'days30': 'Usunąć wszystkie wiadomości starsze niż 30 dni?',
      'months6': 'Usunąć wszystkie wiadomości starsze niż 6 miesięcy?',
      'other': 'Usunąć wszystkie wiadomości starsze niż rok?',
    });
    return '$_temp0';
  }

  @override
  String botEmailDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Usunięto $n wiadomości',
      many: 'Usunięto $n wiadomości',
      few: 'Usunięto $n wiadomości',
      one: 'Usunięto 1 wiadomość',
      zero: 'Nie ma nic do usunięcia',
    );
    return '$_temp0';
  }

  @override
  String botEmailPerkAddresses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n adresu e-mail bota',
      many: '$n adresów e-mail botów',
      few: '$n adresy e-mail botów',
      one: '1 adres e-mail bota',
    );
    return '$_temp0';
  }

  @override
  String get botEmailPerkWritesNew => 'Boty piszą do nowych osób przez e-mail';

  @override
  String get botEmailPerkRepliesOnly => 'Boty odpowiadają ci przez e-mail';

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
  String get chatAppsAdd => 'Połącz aplikację do czatu';

  @override
  String get chatAppsEmpty => 'Nie ma jeszcze aplikacji do czatu';

  @override
  String get chatAppsHelp =>
      'Pozwól pisać do tego bota z Telegrama, e-maila, SMS-a, Slacka, WhatsAppa, Messengera, Feishu lub iMessage. Odpowiada tylko osobom z listy dozwolonych; pozostałe trafiają do dziennika tutaj.';

  @override
  String get chatAppsAddHelp =>
      'Wklej dane logowania z ustawień deweloperskich aplikacji. Przechowujemy je w postaci zaszyfrowanej i nigdy więcej ich nie pokazujemy.';

  @override
  String get chatAppsKind => 'Aplikacja';

  @override
  String get chatAppsSenders => 'Dozwoleni nadawcy';

  @override
  String get chatAppsSendersHelp =>
      'Po jednym w wierszu: adresy e-mail (lub *@firma.pl), numery telefonów albo ID użytkowników. Nie znasz ID? Zostaw puste, napisz do bota i skopiuj ID z Aktywności.';

  @override
  String get chatAppsMac => 'Mac';

  @override
  String get chatAppsNoMac =>
      'Najpierw włącz „Użyj tego komputera dla botów” z włączoną obsługą Wiadomości w aplikacji na komputer na swoim Macu.';

  @override
  String chatAppsConnected(String name) {
    return 'Połączono z $name';
  }

  @override
  String get chatAppsTelegramDone =>
      'Telegram już wysyła tu wiadomości. Napisz do swojego bota, żeby to sprawdzić.';

  @override
  String get chatAppsPasteUrl =>
      'Wklej ten adres w ustawieniach webhooka aplikacji.';

  @override
  String get chatAppsWebhookUrl => 'Adres webhooka';

  @override
  String get chatAppsVerifyToken => 'Token weryfikacji';

  @override
  String chatAppsAllowed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dozwolonego nadawcy',
      many: '$countString dozwolonych nadawców',
      few: '$countString dozwolonych nadawców',
      one: '1 dozwolony nadawca',
      zero: 'Brak dozwolonych nadawców',
    );
    return '$_temp0';
  }

  @override
  String get chatAppsActivity => 'Aktywność';

  @override
  String get chatAppsNoActivity => 'Nie ma jeszcze wiadomości.';

  @override
  String get chatAppsIgnored => 'Zignorowano: spoza listy dozwolonych';

  @override
  String get chatAppsAllow => 'Zezwól';

  @override
  String chatAppsSenderAllowed(String sender) {
    return '$sender może teraz pisać do tego bota';
  }

  @override
  String get chatAppsRoutine => 'Uruchomiono rutynę';

  @override
  String get chatAppsFailed => 'Nie udało się wysłać';

  @override
  String get chatAppsSent => 'Wysłano';

  @override
  String get chatAppsAnswered => 'Odpowiedziano';

  @override
  String get chatAppsRemove => 'Odłącz';

  @override
  String get chBotToken => 'Token bota';

  @override
  String get chAddress => 'Adres e-mail';

  @override
  String get chApiKey => 'Klucz API';

  @override
  String get chSigningSecret => 'Sekret podpisu';

  @override
  String get chPhoneNumber => 'Numer telefonu';

  @override
  String get chAccountSid => 'Account SID';

  @override
  String get chAuthToken => 'Token uwierzytelniania';

  @override
  String get chPhoneNumberId => 'ID numeru telefonu';

  @override
  String get chAccessToken => 'Token dostępu';

  @override
  String get chAppSecret => 'Sekret aplikacji';

  @override
  String get chPageToken => 'Token dostępu do strony';

  @override
  String get chAppId => 'ID aplikacji';

  @override
  String get chEncryptKey => 'Klucz szyfrowania';

  @override
  String get chVerificationToken => 'Token weryfikacji';

  @override
  String get chPublicKey => 'Klucz publiczny';

  @override
  String get chTrackerUser => 'ID użytkownika bota w systemie zadań';

  @override
  String get chSiteUrl => 'Adres witryny (https://…)';

  @override
  String get chAccountEmail => 'E-mail konta';

  @override
  String get routineMessage => 'Gdy nadejdzie pasująca wiadomość';

  @override
  String get triggerMessage => 'Wiadomości';

  @override
  String get messageTriggerHelp =>
      'Uruchamia się, gdy wiadomość e-mail lub z czatu do tego bota spełni warunek. Najpierw połącz aplikację w Aplikacjach do czatu.';

  @override
  String get messageTriggerAnyApp => 'Dowolna aplikacja';

  @override
  String get messageTriggerSender => 'Od (adres, numer lub *@firma.pl)';

  @override
  String get messageTriggerSubject => 'Temat zawiera';

  @override
  String get messageTriggerWords => 'Wiadomość zawiera';

  @override
  String callIncoming(String name) {
    return '$name dzwoni';
  }

  @override
  String get callAnswer => 'Odbierz';

  @override
  String get callDecline => 'Odrzuć';

  @override
  String get callFullScreenTitle => 'Rozmowy na ekranie blokady';

  @override
  String get callFullScreenOff =>
      'Wyłączone: rozmowa od bota pojawia się tylko jako powiadomienie. Stuknij, żeby dzwoniła na pełnym ekranie.';

  @override
  String get encryption => 'Szyfruj zawartość';

  @override
  String get encryptionHelp =>
      'Wiadomości, pamięć, zgłoszenia, strony i wiedza są szyfrowane przed zapisaniem własnym kluczem tej przestrzeni roboczej. Wyszukiwanie dopasowuje wtedy tytuły i znaczenie, a nie dokładne słowa w zaszyfrowanym tekście.';

  @override
  String get encryptionOff => 'Wył.';

  @override
  String get encryptionUnavailable =>
      'Niedostępne: ten serwer nie ma skonfigurowanego klucza szyfrowania';

  @override
  String get encryptionEncrypting =>
      'Włączanie: szyfrowanie już zapisanych danych';

  @override
  String get encryptionOnServer => 'Włączone, z kluczem serwera';

  @override
  String get encryptionOnKms => 'Włączone, z AWS KMS';

  @override
  String get encryptionDecrypting =>
      'Wyłączanie: odszyfrowywanie zapisanych danych';

  @override
  String get encryptionConfirm =>
      'Zawartość zostanie zaszyfrowana kluczem tej przestrzeni roboczej. Jeśli przestrzeń robocza zostanie usunięta, jej klucz ulegnie zniszczeniu i danych nie będzie można odzyskać. Wyszukiwanie dokładnych słów przestanie dopasowywać zaszyfrowany tekst.';

  @override
  String get encryptionTurnOn => 'Włącz';

  @override
  String get encryptionRotate => 'Obróć klucz';

  @override
  String get encryptionKeyManaged =>
      'Casama tworzy i przechowuje za ciebie klucz tej przestrzeni roboczej, zabezpieczony własnym kluczem serwera. Nie trzeba niczego zapisywać ani kopiować.';

  @override
  String get encryptionRotateTitle => 'Obrócić klucz?';

  @override
  String get encryptionRotateBody =>
      'Klucz przestrzeni roboczej jest ponownie zabezpieczany bieżącym kluczem serwera. Zawartość pozostaje czytelna i nic nie wymaga ponownego szyfrowania. Zrób to po zmianie klucza serwera albo okresowo.';

  @override
  String get encryptionRotateHelp =>
      'Ponownie zabezpiecza klucz przestrzeni roboczej bieżącym kluczem serwera';

  @override
  String encryptionRotatedWhen(String when) {
    return 'Ostatnio obrócono: $when';
  }

  @override
  String get memoryBackend => 'Gdzie przechowywana jest pamięć';

  @override
  String get memoryBuiltIn => 'Wbudowana';

  @override
  String get memoryBackendHelp => 'Pamięć długoterminowa botów';

  @override
  String get memoryBackendSheetHelp =>
      'Przechowuj pamięć swoich botów w Honcho lub Supermemory na własnym koncie. Ekran pamięci, eksport i usuwanie działają tak samo.';

  @override
  String get memoryHonchoWorkspace => 'Przestrzeń robocza Honcho';

  @override
  String get memoryHonchoWorkspaceHelp =>
      'Zostaw puste, żeby użyć przestrzeni Honcho utworzonej dla tej przestrzeni roboczej Casama';

  @override
  String get memoryBaseUrl => 'Adres serwera (opcjonalnie)';

  @override
  String get memoryBaseUrlHelp =>
      'Tylko dla Honcho lub Supermemory na własnym serwerze';

  @override
  String get memoryCopyExisting => 'Skopiuj obecną pamięć';

  @override
  String get memoryUseBuiltIn => 'Użyj ponownie wbudowanej pamięci';

  @override
  String get providerHintData => 'płatne dane (miejsca, e-maile, SEO)';

  @override
  String get kindA2a => 'Agent AI (A2A)';

  @override
  String get a2aAgentUrl => 'Adres agenta lub URL wizytówki agenta';

  @override
  String get a2aAgentToken => 'Token dostępu (opcjonalnie)';

  @override
  String get a2a => 'Agent-to-Agent (A2A)';

  @override
  String get a2aHelp =>
      'Zewnętrzni agenci mogą zlecać zadania opublikowanym przez ciebie botom.';

  @override
  String get chromeExtensionSwitch => 'Casama dla Chrome';

  @override
  String get chromeExtensionSwitchHelp =>
      'Członkowie mogą używać rozszerzenia przeglądarki z tą przestrzenią roboczą.';

  @override
  String get chromeActSwitch => 'Boty w przeglądarkach członków';

  @override
  String get chromeActSwitchHelp =>
      'Członkowie mogą pozwalać botom otwierać strony i działać we własnym Chrome, w grupie kart, którą mogą zatrzymać.';

  @override
  String get a2aPublish => 'Opublikuj jako agenta A2A';

  @override
  String get a2aPublishHelp =>
      'Zewnętrzni agenci z kluczem API przestrzeni roboczej mogą zlecać temu botowi zadania.';

  @override
  String get a2aWorkspaceOff =>
      'Najpierw włącz Agent-to-Agent w ustawieniach przestrzeni roboczej.';

  @override
  String get a2aCardUrl => 'Wizytówka agenta';

  @override
  String get phoneCalls => 'Połączenia telefoniczne';

  @override
  String get phoneCallsHelp =>
      'Pozwól botom dzwonić do firm za ciebie przez twoje konto Twilio. Każde połączenie pyta o twoją zgodę zgodnie ze zwykłymi zatwierdzeniami.';

  @override
  String get twilioSid => 'Account SID';

  @override
  String get twilioToken => 'Token uwierzytelniania';

  @override
  String get twilioFrom => 'Połączenia wychodzą z';

  @override
  String get phoneCallsPersonal => 'Zezwól na dzwonienie na numery prywatne';

  @override
  String get phoneCallsCap => 'Połączenia dziennie';

  @override
  String get phoneCallsOff => 'Nie połączono';

  @override
  String get outCall => 'Zadzwoń';

  @override
  String get outCallRinging => 'Dzwonienie…';

  @override
  String get outCallLive => 'Trwa rozmowa';

  @override
  String outCallEnded(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'Zakończono po $secondsString s';
  }

  @override
  String get outCallEndedByYou => 'Rozmowa zakończona przez ciebie';

  @override
  String get outCallTakenOver => 'Rozmowa przejęta przez ciebie';

  @override
  String get outCallFailed => 'Nie udało się połączyć';

  @override
  String get outCallNothingYet => 'Jeszcze nic nie powiedziano.';

  @override
  String get outCallTakeOver => 'Przejmij kontrolę';

  @override
  String get outCallEnd => 'Zakończ rozmowę';

  @override
  String get outCallYourPhone => 'Twój numer telefonu';

  @override
  String get outCallYourPhoneHelp =>
      'Format międzynarodowy, np. +48600123456. Zostaw puste, żeby użyć zapisanego.';

  @override
  String get payments => 'Płatności';

  @override
  String get paymentsHelp =>
      'Pozwól botom płacić u sprzedawców jednorazowymi kartami wirtualnymi, które zatwierdzasz za każdym razem. Podłącz własne konto Stripe Issuing.';

  @override
  String paymentsOn(String spent, String cap) {
    return 'Wydano w tym miesiącu $spent z $cap';
  }

  @override
  String get paymentsSheetHelp =>
      'Każdą kartę zatwierdzasz ty, widząc kwotę. Działa jeden raz u danego sprzedawcy przez godzinę i nigdy nie zadziała przy papierach wartościowych, kryptowalutach, kartach podarunkowych ani przelewach.';

  @override
  String get paymentsStripeKey => 'Tajny klucz Stripe (z Issuing)';

  @override
  String get paymentsWebhookSecret => 'Sekret podpisu webhooka';

  @override
  String get paymentsWebhook => 'Skieruj tutaj webhook Stripe';

  @override
  String get paymentsCardholder => 'Imię i nazwisko na kartach';

  @override
  String get paymentsAddress => 'Adres rozliczeniowy';

  @override
  String get paymentsCity => 'Miasto';

  @override
  String get paymentsState => 'Województwo lub region';

  @override
  String get paymentsZip => 'Kod pocztowy';

  @override
  String get paymentsCountry => 'Kraj (2 litery)';

  @override
  String get paymentsCap => 'Miesięczny limit przestrzeni roboczej (USD)';

  @override
  String get paymentsBotCap => 'Miesięczny limit na bota (USD)';

  @override
  String get links => 'Połączone boty';

  @override
  String get linksRow => 'Połącz z botem zaufanego kontaktu';

  @override
  String get linksHelp =>
      'Twój bot może poprosić bota połączonego kontaktu na przykład o termin kolacji. Każdy bot odpowiada według zasad swojego właściciela i udostępnia tylko to, co potrzebne; oboje widzicie każdą wymianę wiadomości.';

  @override
  String get linksEmpty => 'Nie ma jeszcze połączonych botów';

  @override
  String get linksInvite => 'Zaproś kontakt';

  @override
  String get linksContactName => 'Nazwa kontaktu';

  @override
  String get linksInviteReady => 'Wyślij to zaproszenie';

  @override
  String get linksInviteHelp =>
      'Wyślij je swojemu kontaktowi. Przyjmie je w Casama jednym ze swoich botów. Działa raz, przez 7 dni.';

  @override
  String get linksAccept => 'Przyjmij zaproszenie';

  @override
  String get linksAcceptHelp => 'Wklej zaproszenie otrzymane od kontaktu.';

  @override
  String get linksInviteText => 'Zaproszenie';

  @override
  String linksActive(String bot) {
    return 'Połączony z: $bot';
  }

  @override
  String get linksPending => 'Oczekiwanie, aż kontakt przyjmie';

  @override
  String get linksRevoked => 'Odłączono';

  @override
  String get linksExchanges => 'Wymiany';

  @override
  String get linksNoExchanges => 'O nic jeszcze nie pytano.';

  @override
  String get linksNoAnswer => 'Brak odpowiedzi';

  @override
  String get linksWorking => 'Pracuje…';

  @override
  String get linksRevoke => 'Odłącz';

  @override
  String get wakeWord => 'Słowo wybudzające';

  @override
  String get wakeWordRow =>
      'Wypowiedz frazę, żeby rozpocząć rozmowę głosową z botem';

  @override
  String wakeWordOnRow(String phrase) {
    return 'Nasłuchiwanie: „$phrase”';
  }

  @override
  String get wakeWordHelp =>
      'Gdy Casama jest otwarte, to urządzenie nasłuchuje twojej frazy i rozpoczyna rozmowę głosową na żywo z wybranym botem.';

  @override
  String get wakeWordListen => 'Nasłuchuj słowa wybudzającego';

  @override
  String get wakeWordPhrase => 'Fraza';

  @override
  String get wakeWordPhraseHelp =>
      'Dwa lub trzy słowa, na przykład „hej casama”';

  @override
  String get wakeWordBot => 'Zadzwoń do tego bota';

  @override
  String get wakeWordDownloading => 'Pobieranie modelu na urządzenie…';

  @override
  String get wakeWordTest => 'Przetestuj frazę';

  @override
  String get wakeWordTesting => 'Nasłuchiwanie… wypowiedz swoją frazę';

  @override
  String get wakeWordHeard => 'Usłyszano!';

  @override
  String get wakeWordStopTest => 'Zatrzymaj';

  @override
  String get wakeWordPrivacy =>
      'Nasłuchiwanie działa na tym urządzeniu za pomocą modelu open-source (około 18 MB, pobieranego raz). Nic nie jest nigdzie wysyłane, dopóki nie rozpocznie się rozmowa głosowa.';

  @override
  String get secretStore => 'Gdzie przechowywane są sekrety';

  @override
  String get secretStoreVault => 'Sejf tego serwera';

  @override
  String get secretStoreHelp =>
      'Przechowuj nazwane sekrety botów we własnym projekcie Infisical. Casama przechowuje tylko nazwę każdego sekretu i informację, gdzie może być używany.';

  @override
  String get secretStoreSite => 'Adres Infisical';

  @override
  String get secretStoreProject => 'ID projektu';

  @override
  String get secretStoreEnv => 'Środowisko';

  @override
  String get secretStoreClientId => 'Client ID tożsamości maszynowej';

  @override
  String get secretStoreClientSecret => 'Client secret';

  @override
  String get secretStoreMove => 'Przenieś obecne sekrety do Infisical';

  @override
  String get secretStoreBack => 'Użyj ponownie sejfu tego serwera';

  @override
  String get localServer => 'Uruchom Casama na tym komputerze';

  @override
  String get setupTitleMac => 'Skonfiguruj Casama na tym Macu';

  @override
  String get setupTitle => 'Skonfiguruj Casama na tym komputerze';

  @override
  String get setupEntryMac => 'Uruchom na tym Macu';

  @override
  String get setupEntry => 'Uruchom na tym komputerze';

  @override
  String get setupEntryHelp =>
      'Twój własny prywatny serwer na tym komputerze. Bezpłatny do użytku osobistego.';

  @override
  String get setupStepDocker => 'Docker';

  @override
  String get setupStepServer => 'Serwer';

  @override
  String get setupStepAccount => 'Konto';

  @override
  String get setupStepModel => 'Model AI';

  @override
  String get setupStepPhone => 'Telefon';

  @override
  String get setupDockerChecking => 'Sprawdzanie Dockera…';

  @override
  String get setupDockerMissingTitle => 'Najpierw zainstaluj Dockera';

  @override
  String get setupDockerMissingBodyMac =>
      'Serwer Casama działa wewnątrz Docker Desktop – bezpłatnej aplikacji, która oddziela go od reszty twojego Maca.';

  @override
  String get setupDockerMissingBodyLinux =>
      'Serwer Casama działa wewnątrz Dockera, który oddziela go od reszty twojego komputera.';

  @override
  String get setupDockerGetMac => 'Pobierz Docker Desktop';

  @override
  String get setupDockerGetLinux => 'Otwórz instrukcję instalacji Dockera';

  @override
  String get setupDockerStep1 =>
      'Otwórz pobrany plik i przeciągnij Dockera do folderu Aplikacje.';

  @override
  String get setupDockerStep2 => 'Otwórz Dockera i zaakceptuj jego warunki.';

  @override
  String get setupDockerStep3 =>
      'Wróć tutaj. Ta strona przejdzie dalej automatycznie.';

  @override
  String get setupDockerWaiting => 'Oczekiwanie na Dockera…';

  @override
  String get setupDockerStoppedTitle => 'Docker musi być uruchomiony';

  @override
  String get setupDockerStoppedBodyMac =>
      'Docker jest zainstalowany, ale nie jest otwarty. Gdy się uruchomi – co może zająć minutę – ta strona przejdzie dalej automatycznie.';

  @override
  String get setupDockerStoppedBodyLinux =>
      'Docker jest zainstalowany, ale nie działa. Uruchom go tym poleceniem, a ta strona przejdzie dalej automatycznie.';

  @override
  String get setupDockerOpen => 'Otwórz Dockera';

  @override
  String get setupDockerOpening => 'Uruchamianie Dockera…';

  @override
  String get setupDockerPermissionTitle =>
      'Docker potrzebuje twojego uprawnienia';

  @override
  String get setupDockerPermissionBody =>
      'Docker działa, ale twój użytkownik nie ma uprawnień do korzystania z niego. Uruchom to polecenie, a potem wyloguj się i zaloguj ponownie.';

  @override
  String get setupDockerComposeTitle => 'Dockerowi brakuje Compose';

  @override
  String get setupDockerComposeBody =>
      'Ten Docker nie ma Compose v2. Docker Desktop ma go w zestawie; w systemie Linux zainstaluj pakiet docker-compose-plugin.';

  @override
  String get setupStepSkipped => 'Pominięto';

  @override
  String get setupArtDocker =>
      'Najpierw pudełko, w którym mieszka twój serwer.';

  @override
  String get setupArtServer => 'Budowanie twojego domu. To najdłuższa część.';

  @override
  String get setupArtAccount => 'Twój serwer już działa!';

  @override
  String get setupArtModel => 'Teraz daj mu mózg.';

  @override
  String get setupArtPhone => 'Ostatni krok: zabierz go ze sobą.';

  @override
  String get setupDockerSlowTitle => 'Trwa to trochę dłużej?';

  @override
  String get setupDockerSlowMenuBar =>
      'Poszukaj wieloryba na pasku menu. Docker będzie gotowy, gdy przestanie się ruszać.';

  @override
  String get setupDockerSlowTerms =>
      'Jeśli Docker pokaże okno z prośbą o akceptację warunków, dokończ to najpierw. Logowanie do Dockera jest opcjonalne.';

  @override
  String get setupDockerSlowRestart =>
      'Nadal stoi? Zamknij Dockera z jego menu, a potem kliknij „Sprawdź ponownie”.';

  @override
  String get setupDockerSlowInstalled =>
      'Już zainstalowano? Otwórz Dockera raz z folderu Aplikacje, żeby mógł się skonfigurować.';

  @override
  String get setupDockerSlowOther =>
      'Używasz OrbStack lub Colima zamiast tego? Uruchom go. Casama działa z każdym Dockerem, który odpowiada na docker info.';

  @override
  String get setupDockerSlowTerminal =>
      'Uruchom docker info w terminalu, żeby zobaczyć, co mówi Docker.';

  @override
  String setupDockerSlowSaw(String detail) {
    return 'Docker odpowiedział: $detail';
  }

  @override
  String get setupDockerRecheck => 'Sprawdź ponownie';

  @override
  String get setupDockerGuide => 'Poradnik rozwiązywania problemów';

  @override
  String setupDiskLow(String gb, String need) {
    return 'Wolne jest tylko $gb GB miejsca na dysku. Serwer potrzebuje około $need GB.';
  }

  @override
  String get setupServerTitle => 'Pobierz i uruchom swój serwer';

  @override
  String get setupServerBody =>
      'Pobranie około 2,5 GB trwa za pierwszym razem od 5 do 10 minut i zajmuje około 10 GB na dysku po konfiguracji. Możesz dalej korzystać z komputera.';

  @override
  String setupServerBodySized(String download, String disk) {
    return 'Pobranie $download GB, a potem około $disk GB na dysku po konfiguracji. Za pierwszym razem zajmuje to 5–10 minut. Możesz dalej korzystać z komputera.';
  }

  @override
  String get setupServerBodyNothing =>
      'Wszystko, czego potrzebuje, jest już na tym komputerze, więc uruchomi się w minutę lub dwie.';

  @override
  String get setupServerStart => 'Uruchom';

  @override
  String get setupServerStageDownload => 'Pobieranie serwera';

  @override
  String get setupServerStagePrepare => 'Przygotowywanie';

  @override
  String get setupServerStageParts => 'Pobieranie składników';

  @override
  String setupServerDownloaded(int megabytes) {
    return 'Do tej pory: $megabytes MB';
  }

  @override
  String get setupServerStagePartsNote => 'Najdłuższy krok';

  @override
  String setupServerPartsCount(int done, int total) {
    return 'Pobrano $done z $total';
  }

  @override
  String get setupServerStageStart => 'Uruchamianie';

  @override
  String get setupServerStageWait => 'Oczekiwanie na odpowiedź';

  @override
  String get setupServerKeepOpen =>
      'Nie zamykaj Casama, dopóki to się nie zakończy.';

  @override
  String get setupServerFailed => 'Serwer nie uruchomił się.';

  @override
  String get setupServerConnecting => 'Gotowe. Łączenie…';

  @override
  String get setupShowDetails => 'Pokaż szczegóły';

  @override
  String get setupHideDetails => 'Ukryj szczegóły';

  @override
  String get setupAccountTitle => 'Załóż konto';

  @override
  String get setupAccountBody =>
      'To konto istnieje tylko na tym komputerze i jest właścicielem tego serwera. Nie wysyłamy żadnego e-maila.';

  @override
  String get setupAccountName => 'Twoje imię';

  @override
  String get setupAccountNameMissing => 'Wpisz swoje imię';

  @override
  String get setupAccountCreate => 'Załóż konto';

  @override
  String get setupAccountHave => 'Mam już tutaj konto';

  @override
  String get setupAccountNew => 'Załóż nowe konto zamiast tego';

  @override
  String get setupAccountSignInTitle => 'Zaloguj się na swój serwer';

  @override
  String get setupAccountSignInBody =>
      'Użyj konta utworzonego na tym serwerze.';

  @override
  String get setupAccountClosed =>
      'Ten serwer ma już swojego właściciela. Zaloguj się na to konto.';

  @override
  String get setupAccountPreparing => 'Przygotowywanie twojego miejsca…';

  @override
  String get setupModelTitle => 'Daj botom model';

  @override
  String get setupModelBody =>
      'Boty potrzebują modelu AI do myślenia. Zaloguj się, używając planu ChatGPT, albo wklej klucz z OpenRouter, Google lub od innego dostawcy.';

  @override
  String get setupSkip => 'Pomiń na razie';

  @override
  String get setupPhoneTitle => 'Połącz telefon';

  @override
  String get setupPhoneBody =>
      'Casama Link daje temu komputerowi prywatny adres, dzięki czemu telefon ma do niego dostęp z dowolnego miejsca. Zatwierdzasz to jednorazowo w darmowym koncie Casama Cloud. Twoje czaty zostają na tym komputerze.';

  @override
  String get setupPhoneTurnOn => 'Nadaj temu komputerowi adres';

  @override
  String get setupPhoneScanTitle => 'Zeskanuj to aparatem telefonu';

  @override
  String get setupPhoneScanBody =>
      'Otwiera Casama na telefonie i loguje cię. Jeśli na telefonie nie ma jeszcze Casama, otwarta strona pokaże, skąd je pobrać.';

  @override
  String get setupPhoneWaiting => 'Oczekiwanie na telefon…';

  @override
  String get setupPhoneConnected => 'Telefon połączony';

  @override
  String get setupPhoneConnectedBody =>
      'Twój telefon jest zalogowany. Wyświetl nowy kod, żeby dodać kolejne urządzenie.';

  @override
  String get setupPhoneOwnerOnly =>
      'Tylko właściciel tego serwera może nadać mu adres.';

  @override
  String get setupFinish => 'Zakończ';

  @override
  String get setupCardTitle => 'Dokończ konfigurację';

  @override
  String get setupCardModel =>
      'Dodaj model AI, żeby twoje boty mogły odpowiadać.';

  @override
  String get setupCardPhone => 'Połącz telefon z tym komputerem.';

  @override
  String get setupCardOpen => 'Kontynuuj konfigurację';

  @override
  String get desktopUsers => 'Użytkownicy pulpitu jednocześnie';

  @override
  String get desktopUsersHelp =>
      'Boty na tym komputerze zespołu dzielą jeden ekran. Pozostałe czekają (i dalej pracują w powłoce, na plikach oraz w przeglądarce), gdy ekran jest zajęty.';

  @override
  String desktopUsersCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bota',
      many: '$countString botów',
      few: '$countString boty',
      one: '1 bot',
    );
    return '$_temp0';
  }

  @override
  String deviceAccessAsk(String kind, String bot) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': '$bot prosi o dostęp do twojego kalendarza',
      'reminders': '$bot prosi o dostęp do twoich przypomnień',
      'contacts': '$bot prosi o dostęp do twoich kontaktów',
      'places': '$bot prosi o dostęp do twoich miejsc',
      'photos': '$bot prosi o dostęp do twoich zdjęć',
      'health': '$bot prosi o dostęp do twoich danych zdrowotnych',
      'notifications': '$bot prosi o dostęp do twoich powiadomień',
      'activity': '$bot prosi o dostęp do aktywności na twoim komputerze',
      'browserTab': '$bot prosi o dostęp do bieżącej karty przeglądarki',
      'browserHistory':
          '$bot prosi o dostęp do historii i zakładek przeglądarki',
      'alarm': '$bot prosi o dostęp do twoich alarmów',
      'home': '$bot prosi o dostęp do akcesoriów w aplikacji Dom',
      'other': '$bot prosi o dostęp do danych z twojego urządzenia',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessHelp =>
      'Tylko na twoich czatach. Możesz wyłączyć to w dowolnym momencie w Ustawienia → Połączenia urządzenia.';

  @override
  String deviceAccessGranted(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Zezwolono na dostęp do twojego kalendarza',
      'reminders': 'Zezwolono na dostęp do twoich przypomnień',
      'contacts': 'Zezwolono na dostęp do twoich kontaktów',
      'places': 'Zezwolono na dostęp do twoich miejsc',
      'photos': 'Zezwolono na dostęp do twoich zdjęć',
      'health': 'Zezwolono na dostęp do twoich danych zdrowotnych',
      'notifications': 'Zezwolono na dostęp do twoich powiadomień',
      'activity': 'Zezwolono na dostęp do aktywności na twoim komputerze',
      'browserTab': 'Zezwolono na dostęp do bieżącej karty przeglądarki',
      'browserHistory':
          'Zezwolono na dostęp do historii i zakładek przeglądarki',
      'alarm': 'Zezwolono na dostęp do twoich alarmów',
      'home': 'Zezwolono na dostęp do akcesoriów w aplikacji Dom',
      'other': 'Zezwolono na dostęp do danych z twojego urządzenia',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessSkipped => 'Nie udostępniono';

  @override
  String get deviceKindCalendar => 'kalendarz';

  @override
  String get deviceKindReminders => 'przypomnienia';

  @override
  String get deviceKindContacts => 'kontakty';

  @override
  String get deviceKindPlaces => 'miejsca';

  @override
  String get deviceKindPhotos => 'zdjęcia';

  @override
  String get deviceKindHealth => 'dane zdrowotne';

  @override
  String get deviceKindNotifications => 'powiadomienia';

  @override
  String get deviceKindActivity => 'aktywność na komputerze';

  @override
  String get deviceKindBrowserTab => 'bieżąca karta przeglądarki';

  @override
  String get deviceKindBrowserHistory => 'historia i zakładki przeglądarki';

  @override
  String get deviceKindAlarm => 'alarmy';

  @override
  String get deviceKindHome => 'akcesoria w aplikacji Dom';

  @override
  String get deviceBrowserAsks => 'O co boty mogą pytać twoją przeglądarkę';

  @override
  String get deviceBrowserAsksHelp =>
      'Casama dla Chrome odpowiada na nie na żywo i nic nie jest zapisywane. Włączaj lub wyłączaj je w ustawieniach rozszerzenia.';

  @override
  String deviceBrowserAskRevoke(String bot) {
    return 'Przestań pozwalać $bot pytać';
  }

  @override
  String get deviceConnections => 'Połączenia urządzenia';

  @override
  String get deviceConnectionsHelp =>
      'Udostępniaj swoim botom dane z tego urządzenia. Każdy rodzaj danych jest wyłączony, dopóki go nie włączysz, i mogą go czytać tylko dopuszczone boty, wyłącznie na twoich czatach.';

  @override
  String get deviceConnectionsNone =>
      'To urządzenie nie może jeszcze udostępniać danych. Otwórz Casama na telefonie i włącz to, co chcesz udostępniać.';

  @override
  String get deviceKeepFor => 'Przechowuj przez';

  @override
  String get deviceKeepLiveOnly => 'Tylko na żywo';

  @override
  String deviceKeepDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dnia',
      many: '$countString dni',
      few: '$countString dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get devicePrivateModel => 'Tylko prywatne modele';

  @override
  String get devicePrivateModelHelp =>
      'Mogą je czytać tylko boty na modelu lokalnym';

  @override
  String get deviceNoBots =>
      'Nie ma jeszcze botów. Bot pyta, gdy tego potrzebuje, albo możesz dopuścić jednego teraz.';

  @override
  String get deviceAllowBot => 'Dopuść bota';

  @override
  String deviceAllowBotAsk(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Który bot może czytać twój kalendarz?',
      'reminders': 'Który bot może czytać twoje przypomnienia?',
      'contacts': 'Który bot może czytać twoje kontakty?',
      'places': 'Który bot może czytać twoje miejsca?',
      'photos': 'Który bot może czytać twoje zdjęcia?',
      'health': 'Który bot może czytać twoje dane zdrowotne?',
      'notifications': 'Który bot może czytać twoje powiadomienia?',
      'activity': 'Który bot może czytać aktywność na twoim komputerze?',
      'browserTab': 'Który bot może czytać bieżącą kartę przeglądarki?',
      'browserHistory':
          'Który bot może czytać historię i zakładki przeglądarki?',
      'alarm': 'Który bot może czytać twoje alarmy?',
      'home': 'Który bot może czytać akcesoria w aplikacji Dom?',
      'other': 'Który bot może czytać dane z twojego urządzenia?',
    });
    return '$_temp0';
  }

  @override
  String get devicePermissionDenied =>
      'Casama nie ma uprawnień. Zezwól na nie w ustawieniach systemowych, a potem spróbuj ponownie.';

  @override
  String get deviceOtherDevices => 'Twoje inne urządzenia';

  @override
  String get deviceForget => 'Zapomnij to urządzenie';

  @override
  String get deviceBrowsers => 'Przeglądarki dostępne dla botów';

  @override
  String get deviceBrowsersHelp =>
      'Powiązane w Casama dla Chrome. Dopuszczone boty pracują tam we własnej grupie kart, zalogowane jako ty.';

  @override
  String deviceBrowserBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bota',
      many: '$count botów',
      few: '$count boty',
      one: '1 bot',
      zero: 'Nie ma jeszcze botów',
    );
    return '$_temp0';
  }

  @override
  String get deviceBrowserOnline => 'Online';

  @override
  String get deviceBrowserOffline => 'Offline';

  @override
  String get deviceBrowserUnpair => 'Rozłącz tę przeglądarkę';

  @override
  String get deviceBrowserAllBots => 'Wszystkie boty';

  @override
  String get deviceChromeNotPaired => 'Casama dla Chrome: niepowiązane';

  @override
  String get deviceChromeHowToPair =>
      'Zainstaluj Casama dla Chrome, zaloguj się, a potem otwórz Więcej → „Pozwól botom używać tej przeglądarki”.';

  @override
  String get deviceConnectionsRowHelp =>
      'Kalendarz, kontakty i inne z tego urządzenia';

  @override
  String get healthExtraCycle => 'Śledzenie cyklu';

  @override
  String get healthExtraGlucose => 'Poziom glukozy';

  @override
  String get healthExtraBloodPressure => 'Ciśnienie krwi';

  @override
  String get appleHealth => 'Apple Zdrowie';

  @override
  String get appleHealthAbout =>
      'Odczytuje codzienne podsumowania snu, aktywności, treningów i tętna z Apple Zdrowie (HealthKit) tylko wtedy, gdy ta opcja jest włączona. Casama nigdy nie zapisuje danych w Apple Zdrowie.';

  @override
  String get healthNotMedical =>
      'Tylko codzienne podsumowania (sen, aktywność, treningi, tętno). Boty opisują, jak wyglądają na tle twojej normy, i nigdy nie udzielają porad medycznych.';

  @override
  String get healthNeedsEncryption =>
      'Dane zdrowotne wymagają szyfrowania w spoczynku. Włącz je w przestrzeni roboczej, której jesteś właścicielem, i spróbuj ponownie.';

  @override
  String get placeAddHere => 'Dodaj miejsce, w którym jestem teraz';

  @override
  String get placeName => 'Nazwij to miejsce (Dom, Praca, Siłownia)';

  @override
  String get placeNoLocation =>
      'Twoja lokalizacja jest niedostępna. Zezwól Casama na dostęp do lokalizacji i spróbuj ponownie.';

  @override
  String get placesHelp =>
      'Boty dostają sygnał, gdy pojawiasz się w tych miejscach lub je opuszczasz. Udostępniana jest tylko nazwa miejsca i godzina – nigdy trasa.';

  @override
  String get watchedAppsHelp =>
      'Udostępniane są tylko powiadomienia z tych aplikacji. Kody jednorazowe są ukrywane, zanim cokolwiek opuści telefon.';

  @override
  String get watchedAppAdd => 'Dodaj aplikację (nazwa lub ID pakietu)';

  @override
  String get providerHintMaps => 'czasy przejazdu dla wyjścia teraz';

  @override
  String routineDevice(String event, String detail) {
    return 'Na telefonie: $event $detail';
  }

  @override
  String get ctxSelection => 'Zaznaczony tekst';

  @override
  String get ctxAddScreenshot => 'Dodaj zrzut ekranu';

  @override
  String get ctxScreenshotAdded => 'Dodano zrzut ekranu';

  @override
  String get ctxScreenshotFailed =>
      'Nie udało się zrobić zrzutu ekranu. Zezwól Casama na nagrywanie ekranu w ustawieniach systemowych.';

  @override
  String get watchedFolders => 'Obserwowane foldery';

  @override
  String get watchedFoldersHelp =>
      'Nowy plik w jednym z tych folderów może uruchomić rutynę (na przykład porządkowanie nowych PDF-ów w Pobranych). Udostępniana jest tylko nazwa; boty czytają plik wyłącznie wtedy, gdy pracują na tym komputerze.';

  @override
  String get whyTitle => 'Dlaczego to widzę?';

  @override
  String whyData(String data) {
    return 'Użyto: $data';
  }

  @override
  String whyUrgency(String urgency) {
    return 'Pilność: $urgency';
  }

  @override
  String get heldMeeting =>
      'Zaczekało podczas spotkania i przyszło z twoim podsumowaniem.';

  @override
  String get heldFocus =>
      'Zaczekało przy włączonym trybie Skupienie i przyszło z twoim podsumowaniem.';

  @override
  String get heldDriving =>
      'Zaczekało podczas jazdy i przyszło z twoim podsumowaniem.';

  @override
  String get heldCap =>
      'Bot wysłał dziś już 5 wiadomości, więc ta zaczekała na twoje podsumowanie.';

  @override
  String get heldLow =>
      'Nie było to pilne, więc zaczekało na twoje podsumowanie, żeby nie wibrować na telefonie.';

  @override
  String get lessLikeThis => 'Mniej takich';

  @override
  String get lessLikeThisDone => 'Rozumiem, mniej takich';

  @override
  String get widgetStatusWorking => 'Pracuje…';

  @override
  String get widgetStatusOff => 'Wyłączone';

  @override
  String get adminNoWorkspaces => 'No workspaces yet';

  @override
  String get suspendedByInstanceOwner =>
      'Zawieszono przez właściciela instancji';

  @override
  String get previewHi => 'Cześć!';

  @override
  String get previewAsk => 'Uporządkujesz moje notatki?';

  @override
  String get previewOnIt => 'Już się robi';

  @override
  String get previewDone => 'Gotowe! Są teraz w trzech folderach.';

  @override
  String get previewMessage => 'Wiadomość';

  @override
  String get fontPreviewGreeting => 'Dzień dobry';

  @override
  String get photosFromUnsplash => 'Zdjęcia z Unsplash';

  @override
  String get showBotSteps => 'Pokaż kroki bota';

  @override
  String get showBotStepsHelp =>
      'Polecenia i błędy techniczne na każdym czacie.';

  @override
  String get showScreenCard => 'Pokaż ekran bota podczas pracy';

  @override
  String get showScreenCardHelp =>
      'Mała karta na żywo na czacie. Stuknij, żeby zobaczyć na pełnym ekranie.';

  @override
  String get showReplyUsage => 'Pokazuj użycie pod odpowiedziami';

  @override
  String get showReplyUsageHelp => 'Koszt każdej odpowiedzi w wierszu pod nią.';

  @override
  String get openLinksInApp => 'Otwieraj linki w aplikacji';

  @override
  String get openLinksInAppHelp =>
      'Linki otwierają się w przeglądarce wewnątrz Casama. Wyłączone: otwierają się w domyślnej przeglądarce.';

  @override
  String replyUsageTokens(String count) {
    return 'Tokeny: $count';
  }

  @override
  String replyUsageOnYourKeys(String amount) {
    return '$amount na własnych kluczach';
  }

  @override
  String get replyUsageOnPlan => 'W twoim planie ChatGPT';

  @override
  String replyUsageSoFar(String amount) {
    return 'Dotąd: $amount';
  }

  @override
  String get replyUsageTooltip => 'Koszt tej odpowiedzi';

  @override
  String get replyUsageTitle => 'Koszt tej odpowiedzi';

  @override
  String get replyUsageFromCredits => 'Z twoich kredytów';

  @override
  String get replyUsageYourKeys => 'Na własnych kluczach';

  @override
  String get replyUsageTotal => 'Suma';

  @override
  String get replyUsageTime => 'Czas';

  @override
  String get replyUsageSpeed => 'Prędkość';

  @override
  String replyUsageTps(String rate) {
    return '$rate tok./s';
  }

  @override
  String get replyUsageTokensLabel => 'Tokeny';

  @override
  String get replyUsageSteps => 'Kroki';

  @override
  String replyUsageHelpers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zawiera $n uruchomienia pomocniczego',
      many: 'Zawiera $n uruchomień pomocniczych',
      few: 'Zawiera $n uruchomienia pomocnicze',
      one: 'Zawiera 1 uruchomienie pomocnicze',
    );
    return '$_temp0';
  }

  @override
  String get replyUsageNothing => 'Dla tej odpowiedzi nie naliczono użycia.';

  @override
  String replyUsageCreditsValue(String price) {
    return '1 kredyt = $price. Twoje własne klucze i plany są rozliczane przez ich dostawcę, a nie przez Casama.';
  }

  @override
  String get replyUsageOpenRun => 'Otwórz uruchomienie';

  @override
  String get replyUsageLoadFailed =>
      'Nie udało się wczytać użycia dla tej odpowiedzi.';

  @override
  String get replyUsageOurCost => 'Nasz koszt';

  @override
  String get replyUsageMargin => 'Marża';

  @override
  String replyUsageItemCost(String amount) {
    return 'Nasz koszt: $amount';
  }

  @override
  String get replyUsageAdminNote =>
      'Nasz koszt i marża są widoczne, ponieważ prowadzisz ten serwer. Nikt inny ich nie widzi.';

  @override
  String get kindSpeechToText => 'Mowa na tekst';

  @override
  String get kindVoice => 'Rozmowy głosowe';

  @override
  String get kindImages => 'Obrazy';

  @override
  String get kindVideo => 'Wideo';

  @override
  String get kindSearch => 'Wyszukiwania w sieci';

  @override
  String get kindData => 'Wyszukiwania danych';

  @override
  String get kindPhone => 'Połączenia telefoniczne';

  @override
  String get kindApps => 'Działania w aplikacjach';

  @override
  String get activityReady => 'Przygotowywanie…';

  @override
  String get activitySearching => 'Przeszukuje sieć…';

  @override
  String get activityBrowsing => 'Przegląda sieć…';

  @override
  String get activityComputer => 'Pracuje na komputerze…';

  @override
  String get activityFiles => 'Przegląda pliki…';

  @override
  String get activityImage => 'Tworzy obraz…';

  @override
  String get activityVideo => 'Tworzy wideo…';

  @override
  String get activityMemory => 'Sprawdza, co wie…';

  @override
  String get activityApps => 'Używa twoich aplikacji…';

  @override
  String get activityScheduling => 'Ustawia harmonogram…';

  @override
  String get activityWorking => 'Pracuje nad tym…';

  @override
  String get activityWaitingForScreen =>
      'Czeka, aż oddasz kontrolę nad ekranem…';

  @override
  String get runFailedPlain =>
      'Coś poszło nie tak. Spróbuj ponownie albo otwórz Szczegóły, żeby zobaczyć dlaczego.';

  @override
  String get newKeyTitle => 'Skopiuj swój nowy klucz';

  @override
  String get newKeyHelp =>
      'Pokazujemy go tylko raz. Wklej go do aplikacji, którą łączysz, a potem stuknij „Gotowe”.';

  @override
  String get copyKey => 'Kopiuj klucz';

  @override
  String get keyCopied => 'Skopiowano klucz';

  @override
  String revokeApiKeyTitle(String name) {
    return 'Unieważnić „$name”?';
  }

  @override
  String get revokeApiKeyBody =>
      'Aplikacje używające tego klucza natychmiast stracą połączenie. Tego nie można cofnąć; żeby połączyć się ponownie, utwórz nowy klucz.';

  @override
  String unlinkTitle(String name) {
    return 'Odłączyć „$name”?';
  }

  @override
  String get unlinkBody =>
      'Boty natychmiast przestaną ze sobą rozmawiać. Ponowne połączenie wymaga nowego zaproszenia.';

  @override
  String get alreadyMember => 'Należysz już do tej przestrzeni roboczej.';

  @override
  String get askAdminToInvite =>
      'Tylko właściciele i administratorzy mogą zapraszać osoby. Poproś jednego z nich o link z zaproszeniem.';

  @override
  String get askBeforeJoining => 'Pytaj mnie, zanim inni dołączą';

  @override
  String get askBeforeJoiningHelp =>
      'Administrator zatwierdza każdą osobę korzystającą z linku.';

  @override
  String get askToJoin => 'Poproś o dołączenie';

  @override
  String get customLinks => 'Własne linki';

  @override
  String get customLinksHelp =>
      'Linki z własną rolą, terminem ważności lub liczbą użyć.';

  @override
  String get emailAddresses => 'Adresy e-mail';

  @override
  String get emailAddressesHelp =>
      'Wklej jeden lub więcej, oddzielone przecinkami lub nowymi wierszami.';

  @override
  String get getCode => 'Pobierz kod';

  @override
  String get getNewCode => 'Pobierz nowy kod';

  @override
  String get getStarted => 'Rozpocznij';

  @override
  String get welcomeCta => 'Zaczynamy';

  @override
  String get inviteAsAdmin => 'Zaproś jako administratorów';

  @override
  String get inviteByEmail => 'Zaproś przez e-mail';

  @override
  String get inviteExpired => 'Wygasło';

  @override
  String inviteExpires(String when) {
    return 'Wygasa: $when';
  }

  @override
  String get inviteInvalid => 'To zaproszenie nie działa';

  @override
  String get inviteInvalidHelp =>
      'Mogło wygasnąć, zostać wykorzystane albo wyłączone. Poproś o nowe.';

  @override
  String get inviteLink => 'Link z zaproszeniem';

  @override
  String get inviteLinkApprovalHelp =>
      'Każdy z tym linkiem może poprosić o dołączenie. Zatwierdzasz je poniżej.';

  @override
  String get inviteLinkHelp =>
      'Każdy z tym linkiem może dołączyć jako członek. Udostępnij go na czacie lub e-mailem.';

  @override
  String get inviteLinkOrCode => 'Link lub kod zaproszenia';

  @override
  String inviteOtherServer(String host) {
    return 'To zaproszenie dotyczy serwera $host, a ta aplikacja jest połączona z innym serwerem.';
  }

  @override
  String get inviteRenewed =>
      'Zaproszenie działa przez kolejne 7 dni. Wyślij im nowy link.';

  @override
  String inviteSentTo(String email) {
    return 'Zaloguj się przez $email, żeby przyjąć.';
  }

  @override
  String inviteShareText(String workspace, String url) {
    return 'Dołącz do $workspace w Casama: $url';
  }

  @override
  String invitedBy(String name) {
    return '$name zaprasza cię do dołączenia';
  }

  @override
  String get invitedToJoin => 'Masz zaproszenie do dołączenia';

  @override
  String invitesSent(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wysłano $countString zaproszenia.',
      many: 'Wysłano $countString zaproszeń.',
      few: 'Wysłano $countString zaproszenia.',
      one: 'Wysłano zaproszenie.',
    );
    return '$_temp0';
  }

  @override
  String get joinAsAdmin => 'Dołączysz jako administrator';

  @override
  String get joinAsMember => 'Dołączysz jako członek';

  @override
  String get joinByDomain => 'Dołącz według domeny e-mail';

  @override
  String get joinByDomainHelp =>
      'Zweryfikowane adresy dołączają bez zaproszenia.';

  @override
  String joinByDomainSwitch(String domain) {
    return 'Każdy ze zweryfikowanym adresem @$domain może dołączyć';
  }

  @override
  String get joinByDomainUnavailable =>
      'Dostępne po zalogowaniu zweryfikowanym służbowym adresem e-mail (nie gmail.com itp.).';

  @override
  String get joinNeedsApproval =>
      'Administrator zatwierdza nowe osoby przed ich dołączeniem.';

  @override
  String get joinRequestSent => 'Prośba wysłana';

  @override
  String joinRequestSentHelp(String name) {
    return 'Administrator $name przyjrzy się jej. Dostaniesz powiadomienie, gdy dołączysz.';
  }

  @override
  String get joinWithLinkOrCode => 'Dołącz za pomocą linku lub kodu';

  @override
  String get spacesInvite => 'Zaproś osoby';

  @override
  String spacesInviteTo(String name) {
    return 'Do: $name';
  }

  @override
  String get spacesNew => 'Nowa przestrzeń robocza';

  @override
  String get spacesNewHint => 'Własne boty, osoby i rozliczenia';

  @override
  String get spacesJoin => 'Dołącz do przestrzeni roboczej';

  @override
  String get spacesJoinHint => 'Z linkiem lub kodem zaproszenia';

  @override
  String joinWorkspaceNamed(String name) {
    return 'Dołącz do $name';
  }

  @override
  String get joinedBotsHelp =>
      'Te boty są tu po to, żeby pomagać. Przywitaj się z jednym z nich na początek.';

  @override
  String get joinedNoBots =>
      'Nie ma tu jeszcze żadnych botów. Utwórz pierwszego albo najpierw się rozejrzyj.';

  @override
  String memberCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString osoby',
      many: '$countString osób',
      few: '$countString osoby',
      one: '1 osoba',
    );
    return '$_temp0';
  }

  @override
  String get members => 'Członkowie';

  @override
  String openToDomain(String domain) {
    return 'Otwarte dla @$domain';
  }

  @override
  String openWorkspace(String name) {
    return 'Otwórz $name';
  }

  @override
  String get pendingInvites => 'Nieprzyjęte jeszcze zaproszenia';

  @override
  String get people => 'Osoby';

  @override
  String get workspaceAdvancedSummary =>
      'Sekrety, pamięć, szyfrowanie, płatności, MCP';

  @override
  String get peopleAdvancedSummary =>
      'Kod zaproszenia, domena e-mail, własne linki';

  @override
  String get inviteLinkToCopy => 'Link z zaproszeniem, gotowy do skopiowania';

  @override
  String linkMade(String when) {
    return 'Utworzono: $when';
  }

  @override
  String get billingAdvancedSummary =>
      'Opłaty według serwera, serwery Casama Link i klucze';

  @override
  String get billingChargesSummary => 'Opłaty według serwera';

  @override
  String get billingUsageRow => 'Czego używały boty i ile to kosztowało';

  @override
  String billingUsageSoFar(String amount) {
    return 'Do tej pory w tym miesiącu: $amount';
  }

  @override
  String get usageAdvancedSummary => 'Liczba tokenów, eksport JSON';

  @override
  String get peopleHelp => 'Zapraszaj osoby i decyduj, kto ma dostęp.';

  @override
  String get peopleRow =>
      'Zapraszaj osoby, zatwierdzaj prośby, przeglądaj członków';

  @override
  String get qrCode => 'Kod QR';

  @override
  String get remove => 'Usuń';

  @override
  String get resendInvite => 'Wyślij ponownie';

  @override
  String get resetLink => 'Zresetuj link';

  @override
  String get resetLinkHelp =>
      'Obecny link przestaje działać od razu, a ty dostajesz nowy. Osoby już w zespole zostają w nim.';

  @override
  String get revokeInvite => 'Anuluj zaproszenie';

  @override
  String scanToJoin(String name) {
    return 'Zeskanuj, żeby dołączyć do $name';
  }

  @override
  String sendInvitesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Wyślij zaproszenia ($countString)';
  }

  @override
  String get sendInvitesYourself => 'Wyślij te zaproszenia samodzielnie';

  @override
  String get sendInvitesYourselfHelp =>
      'Poczta nie jest skonfigurowana na tym serwerze. Wyślij każdej osobie jej link, a zaloguje się tym adresem, żeby dołączyć.';

  @override
  String get signInToJoin => 'Zaloguj się, żeby dołączyć';

  @override
  String get startOwnWorkspace =>
      'Zamiast tego załóż własną przestrzeń roboczą';

  @override
  String switchToServer(String host) {
    return 'Przełącz na $host';
  }

  @override
  String get waitingToJoin => 'Oczekuje na dołączenie';

  @override
  String welcomeToWorkspace(String name) {
    return 'Witaj w $name';
  }

  @override
  String get workspacesYouCanJoin =>
      'Przestrzenie robocze, do których możesz dołączyć';

  @override
  String get yourTeamIsHere => 'Twój zespół już tu jest';

  @override
  String yourTeamIsHereHelp(String domain) {
    return 'Osoby z domeny $domain korzystają z tych przestrzeni roboczych. Dołącz do jednej albo utwórz własną.';
  }

  @override
  String get inviteCodeCardHelp =>
      'Łatwy do podyktowania lub wpisania. Działa przez 48 godzin. Wpisuje się go w „Dołącz za pomocą linku lub kodu”.';

  @override
  String get inviteSomeoneNew => 'Zaproś kogoś nowego do przestrzeni roboczej';

  @override
  String oauthNeedsHttps(String app, String address) {
    return '$app loguje się wyłącznie przez bezpieczny adres (https), a ten serwer Casama działa pod adresem $address. Udostępnij Casama przez https, żeby korzystać z logowania.';
  }

  @override
  String get aboutYou => 'O tobie';

  @override
  String get aboutYouRow =>
      'Jak boty się do ciebie zwracają i co o tobie wiedzą';

  @override
  String get aboutYouIntro =>
      'Twoje boty czytają to, żeby zwracać się do ciebie po imieniu i odpowiadać tak, jak lubisz. Widzisz to tylko ty.';

  @override
  String get photoChange => 'Zmień zdjęcie profilowe';

  @override
  String get photoTake => 'Zrób zdjęcie';

  @override
  String get photoChoose => 'Wybierz zdjęcie';

  @override
  String get photoUseGoogle => 'Użyj mojego zdjęcia z Google';

  @override
  String get photoRemove => 'Usuń zdjęcie';

  @override
  String get photoUnreadable =>
      'Ten plik nie jest zdjęciem obsługiwanym przez Casama. Wybierz JPEG lub PNG.';

  @override
  String get whatToCallYou => 'Jak boty mają się do ciebie zwracać?';

  @override
  String get pronounsOptional => 'Zaimki (opcjonalnie)';

  @override
  String get aboutMe => 'O mnie';

  @override
  String get aboutMeHint =>
      'Twoja praca, bliscy, zainteresowania. Wszystko, co pomoże.';

  @override
  String get replyStyle => 'Jakie odpowiedzi lubię';

  @override
  String get replyStyleHint =>
      'Na przykład: krótkie odpowiedzi, bez emoji, tłumacz prostym językiem';

  @override
  String get replyStylePresetShort => 'Krótko i na temat';

  @override
  String get replyStylePresetWarm => 'Ciepło i swobodnie';

  @override
  String get replyStylePresetDetailed => 'Szczegółowo';

  @override
  String get replyStylePresetPlain => 'Bez wypunktowań';

  @override
  String get replyStyleDefaultNote =>
      'Boty odpowiadają krótko. Chcesz więcej? Wybierz Szczegółowo albo napisz własny styl.';

  @override
  String get learnAboutMe => 'Ucz się o mnie z czatów';

  @override
  String get learnAboutMeHelp =>
      'Boty zapisują fakty o tobie. Możesz je edytować w dowolnym momencie.';

  @override
  String get adultSites => 'Witryny dla dorosłych';

  @override
  String get adultSitesHelp =>
      'Boty mogą otwierać strony dla dorosłych na twoją prośbę. Tylko dla osób od 18 lat.';

  @override
  String get adultSitesConfirmTitle => 'Włączyć witryny dla dorosłych?';

  @override
  String get adultSitesConfirmBody =>
      'Potwierdzasz, że masz ukończone 18 lat. Na twoją prośbę boty mogą otwierać witryny dla dorosłych i wypisywać tekstem, co się na nich znajduje. Działa to, gdy prosisz z poziomu Casama w przeglądarce lub w aplikacji na komputer, ale nigdy we wspólnych czatach.';

  @override
  String get adultSitesConfirm => 'Mam ukończone 18 lat';

  @override
  String get adultSitesApprovalDetail =>
      'Zezwolenie oznacza, że potwierdzasz ukończenie 18 lat i włączasz witryny dla dorosłych na swoim koncie. Możesz to wyłączyć w sekcji „O tobie”.';

  @override
  String useInThisSpace(String workspace) {
    return 'Używaj udostępnionych przeze mnie danych w $workspace';
  }

  @override
  String get useInThisSpaceHelp =>
      'Wyłączone: używane są tylko twoje imię i styl odpowiedzi.';

  @override
  String get learnedAboutYou => 'Czego nauczyły się boty';

  @override
  String get noLearnedFacts =>
      'Jeszcze nic. Fakty, których boty dowiadują się o tobie na czacie, pojawiają się tutaj.';

  @override
  String get addFact => 'Dodaj fakt';

  @override
  String get editFact => 'Edytuj fakt';

  @override
  String get deleteFactTitle => 'Usunąć ten fakt?';

  @override
  String get deleteFactConfirm => 'Twoje boty przestaną o tym pamiętać.';

  @override
  String get importToProfile => 'Importuj z ChatGPT lub Claude';

  @override
  String get savedToProfile => 'Zapisano w twoim profilu';

  @override
  String get undo => 'Cofnij';

  @override
  String get suggestedLookApplied => 'Zastosowano nowy motyw';

  @override
  String get suggestedLookUnavailable => 'Ta aplikacja nie ma tego motywu';

  @override
  String get removedFromProfile => 'Usunięto z twojego profilu';

  @override
  String factsImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodano $countString faktu',
      many: 'Dodano $countString faktów',
      few: 'Dodano $countString fakty',
      one: 'Dodano 1 fakt',
    );
    return '$_temp0';
  }

  @override
  String get nameCardHelp =>
      'Twoje boty będą go używać w każdej przestrzeni roboczej. Możesz to zmienić później w Ustawieniach → O tobie.';

  @override
  String get nameStepBubble => 'Miło cię poznać!';

  @override
  String get heardFromTitle => 'Skąd o nas wiesz?';

  @override
  String get heardFromHelp =>
      'Jedno stuknięcie pomaga nam sprawdzić, co działa. Możesz pominąć.';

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
  String get heardFromFriend => 'Od znajomego';

  @override
  String get heardFromSearch => 'Z wyszukiwarki';

  @override
  String get heardFromAiAssistant => 'Od asystenta AI';

  @override
  String get heardFromOther => 'Inne';

  @override
  String get heardFromSkip => 'Pomiń';

  @override
  String get nameStepHint => 'Twoje imię';

  @override
  String get skillCatalogSubtitle =>
      'Gotowe umiejętności, które boty ładują, gdy wymaga tego zadanie.';

  @override
  String get skillCategoryWork => 'Praca';

  @override
  String get skillCategoryWriting => 'Pisanie';

  @override
  String get skillCategoryResearch => 'Badania';

  @override
  String get skillCategoryData => 'Dane';

  @override
  String get skillCategoryMoney => 'Pieniądze';

  @override
  String get skillCategoryBuild => 'Tworzenie';

  @override
  String get skillCategoryLife => 'Życie';

  @override
  String skillCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString umiejętności',
      many: '$countString umiejętności',
      few: '$countString umiejętności',
      one: '1 umiejętność',
    );
    return '$_temp0';
  }

  @override
  String get skillInstalledBadge => 'Zainstalowano';

  @override
  String skillInstalledFor(String names) {
    return 'Zainstalowano dla: $names';
  }

  @override
  String installSkillFor(String name) {
    return 'Zainstaluj $name dla';
  }

  @override
  String skillUseHint(String name) {
    return 'Boty ładują ją same, gdy pasuje do zadania, albo wpisz /$name na czacie, żeby jej użyć.';
  }

  @override
  String get skillInstructions => 'Instrukcje';

  @override
  String get skillAlreadyEverywhere => 'Zainstalowano wszędzie, gdzie się da.';

  @override
  String get gallery => 'Galeria';

  @override
  String get galleryEmpty => 'Nic w galerii nie pasuje.';

  @override
  String get galleryOffline =>
      'Galeria jest teraz nieosiągalna. Wbudowane style i umiejętności nadal tu są.';

  @override
  String get galleryUse => 'Użyj';

  @override
  String get galleryInstall => 'Zainstaluj';

  @override
  String get galleryReport => 'Zgłoś';

  @override
  String get galleryShare => 'Udostępnij w Galerii';

  @override
  String galleryBy(String name) {
    return 'Autor: $name';
  }

  @override
  String get galleryFeatured => 'Wyróżnione';

  @override
  String get galleryAll => 'Wszystkie';

  @override
  String get galleryThemes => 'Motywy';

  @override
  String get gallerySchemes => 'Kolory';

  @override
  String get galleryWallpapers => 'Tapety';

  @override
  String get gallerySkills => 'Umiejętności';

  @override
  String get fromGallery => 'Galeria';

  @override
  String galleryApplied(String name) {
    return 'W użyciu: $name';
  }

  @override
  String get gallerySeeAll => 'Zobacz wszystko';

  @override
  String get galleryInUse => 'W użyciu';

  @override
  String galleryInstalled(String name) {
    return 'Zainstalowano $name';
  }

  @override
  String get galleryPreviewDark => 'Podgląd w ciemnym motywie';

  @override
  String get galleryPreviewLight => 'Podgląd w jasnym motywie';

  @override
  String get galleryClearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get galleryOfflineTitle => 'Galeria jest offline';

  @override
  String galleryNoMatches(String query) {
    return 'Nic nie pasuje do „$query”';
  }

  @override
  String get galleryInstructions => 'Instrukcje';

  @override
  String galleryPatternOn(String pattern, String palette) {
    return '$pattern na palecie $palette';
  }

  @override
  String get galleryImage => 'Obraz';

  @override
  String get galleryMeshGradient => 'gradient siatkowy';

  @override
  String get galleryOwnDoodles => 'Własne rysunki';

  @override
  String get galleryLightAndDark => 'Jasny i ciemny';

  @override
  String get galleryContribute =>
      'Udało ci się stworzyć fajny styl? Udostępnij go, a wszyscy w Casama będą mogli go tu znaleźć.';

  @override
  String get galleryTypeTheme => 'Motyw';

  @override
  String get galleryTypeScheme => 'Schemat kolorów';

  @override
  String get galleryTypeWallpaper => 'Tapeta';

  @override
  String get galleryTypeSkill => 'Umiejętność';

  @override
  String get galleryBehindChats => 'Za twoimi czatami';

  @override
  String celebrateNewBot(String name) {
    return 'Przywitaj się z $name!';
  }

  @override
  String celebrateNewSpace(String name) {
    return '$name gotowe!';
  }

  @override
  String get celebrateJoined => 'Jesteś w środku! Witaj w przestrzeni.';

  @override
  String celebrateNewRoutine(String name) {
    return '$name gotowe.';
  }

  @override
  String get fewerEffects => 'Mniej efektów';

  @override
  String get fewerEffectsHelp =>
      'Bez świętowania, podskakujących kart i animowanych botów.';

  @override
  String get haptics => 'Haptyka';

  @override
  String get trackpadHaptics => 'Haptyka gładzika';

  @override
  String get hapticsHelp =>
      'Delikatne wibracje, gdy coś się wydarzy albo bot cię potrzebuje.';

  @override
  String get watchHaptics => 'Haptyka';

  @override
  String get settingsAppSection => 'Aplikacja';

  @override
  String get settingsSecuritySection => 'Logowanie i bezpieczeństwo';

  @override
  String get customize => 'Dostosuj';

  @override
  String get customizeColors => 'Kolory';

  @override
  String get appearanceCustomLook => 'Własny motyw';

  @override
  String get appearanceCustomHelp =>
      'Twoje własne zmiany. Zapisz je jako motyw, żeby je zachować.';

  @override
  String get appearanceFromGallery => 'Z Galerii';

  @override
  String appearanceShowAll(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pokaż wszystkie ($countString)';
  }

  @override
  String appearanceSwitched(String name) {
    return 'Przełączono na $name';
  }

  @override
  String appearanceSaved(String name) {
    return 'Zapisano $name w twoich motywach';
  }

  @override
  String get appearanceAboutTheme => 'O tym motywie';

  @override
  String settingsOnDevServer(String host) {
    return 'Ustawienia · serwer deweloperski $host';
  }

  @override
  String chatPreviewYou(String text) {
    return 'Ty: $text';
  }

  @override
  String get chatPreviewPhoto => 'Zdjęcie';

  @override
  String get chatPreviewVideo => 'Wideo';

  @override
  String get chatPreviewVoice => 'Notatka głosowa';

  @override
  String get chatPreviewNone => 'Nie ma jeszcze wiadomości';

  @override
  String get chatTimeYesterday => 'Wczoraj';

  @override
  String get chatDayToday => 'Dzisiaj';

  @override
  String chatDayAndTime(String day, String time) {
    return '$day · $time';
  }

  @override
  String messageSentAt(String day, String time) {
    return '$day o $time';
  }

  @override
  String get anyPriority => 'Dowolny priorytet';

  @override
  String get readingAloud => 'Czytanie na głos';

  @override
  String get readAloudPreparing => 'Przygotowywanie…';

  @override
  String get readAloudPaused => 'Wstrzymano';

  @override
  String get stopReading => 'Zatrzymaj czytanie';

  @override
  String get readAloudSpeed => 'Prędkość odtwarzania';

  @override
  String readAloudTimeLeft(String time) {
    return 'Pozostało $time';
  }

  @override
  String get readAloudShowMessage => 'Pokaż czytaną wiadomość';

  @override
  String mentionOpenProfile(String name) {
    return '$name, otwórz profil';
  }

  @override
  String get paywallSubtitle =>
      'Więcej botów, więcej czasu komputera i świeże kredyty co miesiąc, żeby twoje boty mogły dalej pracować.';

  @override
  String get paywallPerkBots => 'Boty';

  @override
  String get paywallPerkBotsBody => 'Cała ekipa, każdy z własnym zadaniem.';

  @override
  String get paywallPerkComputers => 'Czas komputera';

  @override
  String get paywallPerkComputersBody =>
      'Boty dostają własne komputery do przeglądania, kodowania i budowania.';

  @override
  String get paywallPerkCredits => 'Kredyty miesięcznie';

  @override
  String get paywallPerkCreditsBody => 'Do modeli, wyszukiwania i narzędzi.';

  @override
  String get paywallPerkSeats => 'Stanowiska';

  @override
  String get paywallPerkSeatsBody =>
      'Zaproś swój zespół do tej samej przestrzeni roboczej.';

  @override
  String paywallHours(String hours) {
    return '$hours godz.';
  }

  @override
  String get paywallWeekly => 'Tygodniowo';

  @override
  String get paywallMonthly => 'Miesięcznie';

  @override
  String get paywallYearly => 'Rocznie';

  @override
  String get paywallPerMonth => '/ miesiąc';

  @override
  String get paywallPerYear => '/ rok';

  @override
  String get paywallContinue => 'Dalej';

  @override
  String get paywallContinueCheckout => 'Przejdź do płatności';

  @override
  String get paywallRestore => 'Przywróć';

  @override
  String get paywallFineStore =>
      'Odnawia się automatycznie. Możesz anulować w dowolnym momencie w ustawieniach sklepu.';

  @override
  String get paywallFineWeb =>
      'Odnawia się automatycznie. Możesz anulować w dowolnym momencie w Rozliczeniach.';

  @override
  String paywallStoreDisclosure(String price, String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store':
          '$price, z automatycznym odnawianiem do momentu anulowania. Płatność zostanie pobrana z twojego konta Apple. Możesz anulować w dowolnym momencie w ustawieniach konta Apple, co najmniej 24 godziny przed odnowieniem.',
      'google_play':
          '$price, z automatycznym odnawianiem do momentu anulowania. Płatność zostanie pobrana z twojego konta Google Play. Możesz anulować w dowolnym momencie w ustawieniach konta Google Play, co najmniej 24 godziny przed odnowieniem.',
      'other':
          '$price, z automatycznym odnawianiem do momentu anulowania. Płatność zostanie pobrana z twojego konta sklepu. Możesz anulować w dowolnym momencie w ustawieniach konta sklepu, co najmniej 24 godziny przed odnowieniem.',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreDisclosureTrial(int days, String price, String store) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dnia za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      many:
          '$days dni za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      few:
          '$days dni za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      one:
          '1 dzień za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dnia za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      many:
          '$days dni za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      few:
          '$days dni za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      one:
          '1 dzień za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
    );
    String _temp2 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dnia za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      many:
          '$days dni za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      few:
          '$days dni za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      one:
          '1 dzień za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
    );
    String _temp3 = intl.Intl.selectLogic(store, {
      'app_store':
          '$_temp0 Płatność zostanie pobrana z twojego konta Apple po zakończeniu bezpłatnego okresu próbnego. Anuluj w ustawieniach konta Apple co najmniej 24 godziny przed jego końcem, a opłata nie zostanie pobrana.',
      'google_play':
          '$_temp1 Płatność zostanie pobrana z twojego konta Google Play po zakończeniu bezpłatnego okresu próbnego. Anuluj w ustawieniach konta Google Play co najmniej 24 godziny przed jego końcem, a opłata nie zostanie pobrana.',
      'other':
          '$_temp2 Płatność zostanie pobrana z twojego konta sklepu po zakończeniu bezpłatnego okresu próbnego. Anuluj w ustawieniach konta sklepu co najmniej 24 godziny przed jego końcem, a opłata nie zostanie pobrana.',
    });
    return '$_temp3';
  }

  @override
  String get paywallStartFreeTrial => 'Rozpocznij bezpłatny okres próbny';

  @override
  String paywallTrialThenYearly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia za darmo, potem $price/rok',
      many: '$days dni za darmo, potem $price/rok',
      few: '$days dni za darmo, potem $price/rok',
      one: '1 dzień za darmo, potem $price/rok',
    );
    return '$_temp0';
  }

  @override
  String paywallTrialThenMonthly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia za darmo, potem $price/mies.',
      many: '$days dni za darmo, potem $price/mies.',
      few: '$days dni za darmo, potem $price/mies.',
      one: '1 dzień za darmo, potem $price/mies.',
    );
    return '$_temp0';
  }

  @override
  String paywallDisclosureWeb(String price) {
    return '$price, z automatycznym odnawianiem do momentu anulowania. Możesz anulować w dowolnym momencie w Rozliczeniach; zachowasz plan do końca okresu rozliczeniowego.';
  }

  @override
  String paywallDisclosureWebTrial(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dnia za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      many:
          '$days dni za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      few:
          '$days dni za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
      one:
          '1 dzień za darmo, a potem $price, z automatycznym odnawianiem do momentu anulowania.',
    );
    return '$_temp0 Anuluj w Rozliczeniach przed końcem bezpłatnego okresu próbnego, a opłata nie zostanie pobrana.';
  }

  @override
  String paywallPriceWithPeriod(String price, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'week': '$price tygodniowo',
      'year': '$price rocznie',
      'other': '$price miesięcznie',
    });
    return '$_temp0';
  }

  @override
  String get termsOfUse => 'Warunki korzystania';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get aiConsentTitle => 'Zezwolić na udostępnianie danych dostawcom AI?';

  @override
  String get aiConsentBody =>
      'Żeby odpowiadać ci i wykonywać zadania, Casama wysyła poniższe dane zewnętrznym dostawcom AI. Nic nie jest wysyłane, dopóki nie stukniesz „Zezwól i kontynuuj”.';

  @override
  String get aiConsentUpdatedNotice =>
      'Zaktualizowaliśmy naszych dostawców AI i informacje o danych.';

  @override
  String get aiConsentWhatTitle => 'Jakie dane są wysyłane';

  @override
  String get aiConsentWhat =>
      'Twoje wiadomości na czacie, załączone pliki i zdjęcia, głos podczas rozmów na żywo, dyktowania i wiadomości głosowych, zapisy w pamięci botów, strony internetowe otwierane przez boty (na ich komputerze w chmurze lub w przeglądarce tej aplikacji), dane z połączonych aplikacji oraz włączone przez ciebie połączenia urządzenia (Kalendarz, Kontakty, podsumowania Apple Zdrowie, Miejsca, Alarmy lub Dom). Hasła, klucze i numery kart płatniczych nigdy nie są wysyłane.';

  @override
  String get aiConsentWhoTitle => 'Kto je otrzymuje';

  @override
  String get aiConsentWho =>
      'W Casama Cloud: OpenRouter kieruje zapytania do DeepSeek (czat i podsumowania), Google (obrazy, czytanie na głos i wideo), OpenAI (dyktowanie, wiadomości głosowe i przeszukiwanie pamięci) oraz TypeSafe, Perplexity i OpenAI (kontrola bezpieczeństwa i działań). Rozmowy głosowe na żywo trafiają bezpośrednio do Google Gemini Live. Zapytania wyszukiwania w sieci trafiają do Parallel, Serper lub DeepSeek. Jeśli dodasz własny klucz API, dane trafiają bezpośrednio do tego dostawcy.';

  @override
  String get aiConsentWhyTitle => 'Ochrona danych i twoja kontrola';

  @override
  String get aiConsentWhy =>
      'Dostawcy używają tych danych wyłącznie do przygotowania odpowiedzi twojego bota – nigdy do trenowania modeli AI ani wyświetlania reklam – i zapewniają taką samą lub równorzędną ochronę jak opisana w naszej Polityce prywatności. Zgodę możesz wycofać w dowolnym momencie w Ustawieniach › Prywatność › Dostawcy AI.';

  @override
  String get aiConsentAgree => 'Zezwól i kontynuuj';

  @override
  String get aiConsentDecline => 'Odrzuć i wyloguj się';

  @override
  String get dictationConsentTitle => 'Wysyłać nagranie dyktowania do OpenAI?';

  @override
  String get dictationConsentBody =>
      'Aby dokładnie zamienić mowę na tekst, Casama wysyła nagranie twojego głosu do OpenAI (przez OpenRouter) wyłącznie po to, żeby zamienić je na tekst – nigdy do trenowania AI, z zachowaniem ochrony danych opisanej w naszej Polityce prywatności. Nic nie jest wysyłane, dopóki nie wyrazisz zgody. Możesz wycofać ją w dowolnym momencie w Ustawienia › Prywatność.';

  @override
  String get dictationConsentAgree => 'Zgadzam się i dyktuję';

  @override
  String get dictationConsentNotNow => 'Nie teraz';

  @override
  String deviceAiConsentTitle(String kind) {
    return 'Udostępniać $kind botom AI?';
  }

  @override
  String deviceAiConsentBody(String kind, String summary) {
    return 'Gdy pozwolisz botowi odczytywać $kind ($summary), dane te mogą być wysyłane do zewnętrznych dostawców AI Casama Cloud – OpenRouter i DeepSeek (oraz TypeSafe, Perplexity i OpenAI do kontroli bezpieczeństwa) – wyłącznie po to, żeby odpowiedzieć na twoją prośbę, nigdy do trenowania AI ani reklam, na zasadach równorzędnej ochrony danych. Możesz ograniczyć to tylko do modeli prywatnych albo wyłączyć w dowolnym momencie.';
  }

  @override
  String get deviceAiConsentAgree => 'Zezwól i kontynuuj';

  @override
  String get deviceAiConsentNotNow => 'Nie teraz';

  @override
  String get deviceSummaryCalendar => 'codzienne podsumowania wydarzeń';

  @override
  String get deviceSummaryContacts =>
      'imiona i nazwiska, numery telefonów oraz adresy e-mail';

  @override
  String get deviceSummaryHealth =>
      'codzienne podsumowania snu, aktywności, treningów i tętna z Apple Zdrowie – surowe próbki zostają na urządzeniu i Casama nigdy nie zapisuje nic w Apple Zdrowie';

  @override
  String get deviceSummaryPlaces =>
      'godziny przybycia i opuszczenia nazwanych miejsc';

  @override
  String get deviceSummaryAlarms => 'twoje alarmy i minutniki';

  @override
  String get deviceSummaryHome =>
      'stan domu HomeKit i działania, które zatwierdzasz';

  @override
  String get deviceSummaryGeneric => 'wybrane przez ciebie dane z urządzenia';

  @override
  String get watchAiConsentTitle => 'Zezwolić dostawcom AI?';

  @override
  String get watchAiConsentBody =>
      'Aby odpowiadać, Casama wysyła twój głos i wiadomości do OpenRouter (OpenAI do zamiany mowy na tekst, DeepSeek do odpowiedzi oraz TypeSafe, Perplexity i OpenAI do kontroli bezpieczeństwa) z zachowaniem równej ochrony danych i nigdy do trenowania AI. Zarządzaj tym w Ustawieniach na urządzeniu iPhone.';

  @override
  String get watchAiConsentAgree => 'Zezwól';

  @override
  String get watchAiConsentDecline => 'Odrzuć';

  @override
  String get aiConsentTile => 'Dostawcy AI';

  @override
  String get aiConsentTileOn =>
      'Dozwolone. To, co udostępniasz botom, trafia do zewnętrznych dostawców AI, żeby tworzyć odpowiedzi.';

  @override
  String get aiConsentWithdrawQuestion =>
      'Zatrzymać przekazywanie danych dostawcom AI?';

  @override
  String get aiConsentWithdrawBody =>
      'Bez nich boty nie mogą odpowiadać. Casama zapyta ponownie, zanim wyśle cokolwiek dalej.';

  @override
  String get aiConsentWithdraw => 'Zatrzymaj przekazywanie';

  @override
  String get planChanged => 'Zmieniono plan';

  @override
  String get purchasesRestored => 'Przywrócono zakupy';

  @override
  String get creditsAdded => 'Dodano kredyty';

  @override
  String get purchasePending =>
      'Oczekiwanie na zatwierdzenie zakupu. Zostanie dodany od razu po zatwierdzeniu.';

  @override
  String get purchaseFailed =>
      'Zakup nie doszedł do skutku i opłata nie została pobrana.';

  @override
  String get purchaseVerifyFailed =>
      'Nie udało się jeszcze potwierdzić zakupu. Ponawiamy próbę automatycznie; jeśli wkrótce się nie pojawi, stuknij „Przywróć zakupy”.';

  @override
  String paywallTitleFor(String plan) {
    return 'Rozwiń swoją ekipę z planem $plan';
  }

  @override
  String paywallWelcomePlan(String plan) {
    return 'Witamy w planie $plan!';
  }

  @override
  String paywallMonthsFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n miesiąca za darmo',
      many: '$n miesięcy za darmo',
      few: '$n miesiące za darmo',
      one: '1 miesiąc za darmo',
    );
    return '$_temp0';
  }

  @override
  String paywallSwitchTo(String plan) {
    return 'Przejdź na plan $plan';
  }

  @override
  String subscribedThroughStoreNote(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'Subskrybujesz przez App Store. Żeby zmienić plan, użyj App Store na urządzeniu, z którego subskrybujesz.',
      'google_play': 'Subskrybujesz przez Google Play. Żeby zmienić plan, użyj Google Play na urządzeniu, z którego subskrybujesz.',
      'other': 'Subskrybujesz przez sklep z aplikacjami. Żeby zmienić plan, użyj tego sklepu na urządzeniu, z którego subskrybujesz.',
    });
    return '$_temp0';
  }

  @override
  String get subscribedOnWebNote =>
      'Subskrybujesz w sieci. Zmień plan tutaj przez płatność w przeglądarce albo zarządzaj subskrypcją.';

  @override
  String get subscribedOutsideAppNote =>
      'Twoja subskrypcja jest rozliczana poza tą aplikacją, więc nie można jej tu zmienić.';

  @override
  String get outOfCreditsTitle => 'Skończyły ci się kredyty';

  @override
  String get outOfCreditsPaidBody =>
      'Twoje boty są wstrzymane, dopóki nie dodasz kredytów. Pakiety kredytów z App Store lub Google Play nigdy nie wygasają; pakiety kredytów kupione w sieci są ważne przez 12 miesięcy.';

  @override
  String get outOfCreditsFreeBody =>
      'Ulepsz plan, żeby zyskać więcej kredytów co miesiąc, więcej botów i więcej czasu komputera.';

  @override
  String get addCredits => 'Dodaj kredyty';

  @override
  String get seePlansButton => 'Zobacz plany';

  @override
  String get paywallAskAdmin =>
      'Tylko właściciele i administratorzy przestrzeni roboczej mogą zmienić plan. Poproś jednego z nich o ulepszenie.';

  @override
  String get upgradeToPro => 'Przejdź na Pro';

  @override
  String get upgradeToProBody =>
      'Więcej botów, czasu komputera i miesięcznych kredytów.';

  @override
  String get manageTab => 'Zarządzaj';

  @override
  String get vitalsCpu => 'CPU';

  @override
  String get vitalsMemory => 'Pamięć';

  @override
  String get vitalsDisk => 'Dysk';

  @override
  String get fixItTitle => 'Coś nie działa jak powinno?';

  @override
  String get fixItSubtitle =>
      'Wypróbuj te kroki po kolei. Każdy idzie o krok dalej.';

  @override
  String get fixRestart => 'Uruchom ponownie';

  @override
  String get fixRestartHelp => 'Około 20 sekund · nic nie ginie';

  @override
  String get fixResetSystem => 'Zresetuj system';

  @override
  String get fixResetSystemHelp => 'Świeży system · twoje pliki zostają';

  @override
  String get fixErase => 'Wymaż wszystko';

  @override
  String get fixEraseHelp => 'Jak nowy · można cofnąć przez 7 dni';

  @override
  String get fixResetAction => 'Resetuj…';

  @override
  String get fixEraseAction => 'Wymaż…';

  @override
  String get computerRestarting => 'Ponowne uruchamianie…';

  @override
  String get computerRestarted =>
      'Uruchomiono ponownie. Wszystkie twoje pliki są na miejscu.';

  @override
  String get computerUpdateTitle => 'Dostępna aktualizacja';

  @override
  String get computerUpdateBody =>
      'Nowe narzędzia i poprawki są gotowe. Aktualizacja uruchomi ten komputer ponownie: twoje pliki zostaną, ale otwarte okna i działające programy zamkną się.';

  @override
  String get computerUpdateBotWorking =>
      'Na tym komputerze pracuje teraz bot. Aktualizacja przerwie to, co robi.';

  @override
  String get computerUpdateNow => 'Aktualizuj teraz';

  @override
  String get computerUpdateLater => 'Później';

  @override
  String get computerUpdateConfirmTitle => 'Zaktualizować ten komputer?';

  @override
  String get computerUpdateMenu => 'Aktualizuj komputer';

  @override
  String get computerUpdating => 'Aktualizowanie…';

  @override
  String get computerUpdated =>
      'Zaktualizowano. Wszystkie twoje pliki są na miejscu.';

  @override
  String get computerUpdateBusyTitle => 'Polecenie nadal działa';

  @override
  String get computerUpdateBusyBody =>
      'Aktualizacja teraz je przerwie. Zaczekaj, aż skończy, albo zaktualizuj mimo to.';

  @override
  String get computerUpdateAnyway => 'Aktualizuj mimo to';

  @override
  String resetSheetTitle(String name) {
    return 'Resetuj $name';
  }

  @override
  String resetSheetBusy(String bots) {
    return '$bots nie mogą z niego korzystać przez około minutę.';
  }

  @override
  String get resetSheetBusyNone => 'Nie będzie dostępny przez około minutę.';

  @override
  String get resetOptionSystem => 'Zresetuj system, zachowaj moje pliki';

  @override
  String get resetOptionSystemHelp =>
      'Naprawia uszkodzone instalacje, ustawienia i zawieszone programy.';

  @override
  String get resetOptionErase => 'Wymaż wszystko';

  @override
  String get resetOptionEraseHelp => 'Powrót do zupełnie nowego komputera.';

  @override
  String get resetKept => 'Zachowane';

  @override
  String get resetRemoved => 'Usunięte';

  @override
  String get resetKeptFiles => 'Twoje pliki w folderze workspace';

  @override
  String get resetKeptSettings => 'Nazwa, ustawienia i boty';

  @override
  String get resetKeptRestorePoints => 'Punkty przywracania';

  @override
  String get resetRemovedApps => 'Zainstalowane aplikacje i narzędzia';

  @override
  String get resetRemovedPrograms => 'Działające programy';

  @override
  String get resetRemovedCaches =>
      'Pamięć podręczna i ustawienia folderu domowego';

  @override
  String get resetRemovedFiles => 'Wszystkie pliki, także z folderu workspace';

  @override
  String get resetSavePoint => 'Najpierw zapisz punkt przywracania';

  @override
  String get resetSavePointHelp => 'Żeby można było to cofnąć przez 7 dni';

  @override
  String eraseTypeName(String name) {
    return 'Wpisz $name, żeby potwierdzić';
  }

  @override
  String get resetConfirmSystem => 'Zresetuj system';

  @override
  String get resetConfirmErase => 'Wymaż wszystko';

  @override
  String get resetStepSaving => 'Zapisywanie punktu przywracania';

  @override
  String get resetStepWipingSystem => 'Usuwanie aplikacji i ustawień';

  @override
  String get resetStepWipingErase => 'Wymazywanie wszystkich plików';

  @override
  String get resetStepRestarting => 'Uruchamianie świeżego systemu';

  @override
  String resettingStatus(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Resetowanie… $stepString z $totalString';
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

    return 'Wymazywanie… $stepString z $totalString';
  }

  @override
  String get resetLeaveHint =>
      'Możesz opuścić ten ekran. Proces toczy się dalej sam.';

  @override
  String get resetDone => 'Świeży system jest gotowy';

  @override
  String get eraseDone => 'Wyczyszczono komputer';

  @override
  String get resetFailed => 'Resetowanie nie zostało ukończone';

  @override
  String get resetUndoHint =>
      'Cofnij przywraca wszystko do poprzedniego stanu. Punkt przywracania zostaje przez 7 dni.';

  @override
  String get restoredPrevious => 'Przywrócono poprzedni stan';

  @override
  String get usageThisMonth => 'Ten miesiąc';

  @override
  String usageDuration(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$hoursString godz. $minutesString min';
  }

  @override
  String get usageCostNote =>
      'Naliczane tylko wtedy, gdy działa. Uśpienie nic nie kosztuje.';

  @override
  String get usageNone => 'Nie używano jeszcze w tym miesiącu';

  @override
  String get sleepTimerTitle => 'Usypia po';

  @override
  String sleepTimerMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString min';
  }

  @override
  String get sleepTimerHour => '1 godzina';

  @override
  String get sleepTimerHelp =>
      'Nigdy, gdy bot pracuje albo gdy ty go używasz. Dłuższy czas utrzymuje go dłużej włączonym, co kosztuje więcej.';

  @override
  String sleepTimerSaved(String label) {
    return 'Usypia po $label bez aktywności';
  }

  @override
  String get storageTitle => 'Pamięć masowa';

  @override
  String storageOf(String total) {
    return 'z $total';
  }

  @override
  String get storageFiles => 'Twoje pliki';

  @override
  String get storageApps => 'Aplikacje i narzędzia';

  @override
  String get storageCaches => 'Pamięć podręczna';

  @override
  String get storageBrowser => 'Przeglądarka';

  @override
  String get storageOther => 'Inne';

  @override
  String get storageFree => 'Wolne';

  @override
  String storageFreeUp(String size) {
    return 'Zwolnij $size';
  }

  @override
  String get storageNothingToClean =>
      'Brak pamięci podręcznej do wyczyszczenia';

  @override
  String storageFreed(String size) {
    return 'Zwolniono $size';
  }

  @override
  String get storageAsleep =>
      'Wybudź komputer, żeby zobaczyć, co zajmuje miejsce.';

  @override
  String get processesTitle => 'Uruchomione teraz';

  @override
  String get processesNone => 'Poza samym komputerem nic nie działa.';

  @override
  String get processesAsleep => 'Nic nie działa, gdy jest uśpiony.';

  @override
  String get processStop => 'Zatrzymaj';

  @override
  String processStopTitle(String name) {
    return 'Zatrzymać $name?';
  }

  @override
  String get processStopMessage => 'Wszystko, czego nie zapisano, przepadnie.';

  @override
  String processStopped(String name) {
    return 'Zatrzymano $name';
  }

  @override
  String processLine(String duration, String cpu, String memory) {
    return '$duration · $cpu% CPU · $memory';
  }

  @override
  String get usedByTitle => 'Używany przez';

  @override
  String get usedByNone => 'Żaden bot nie korzysta jeszcze z tego komputera.';

  @override
  String botLastActive(String when) {
    return 'Aktywny $when';
  }

  @override
  String get botNeverActive => 'Jeszcze nieaktywny';

  @override
  String get restorePointsTitle => 'Punkty przywracania';

  @override
  String get restorePointsNone =>
      'Jeszcze brak. Boty zapisują je przed ryzykownymi zmianami.';

  @override
  String get restorePointSaveNow => 'Zapisz punkt przywracania teraz';

  @override
  String get restorePointSaveTitle => 'Zapisz punkt przywracania';

  @override
  String get restorePointDefaultLabel => 'Zapisano ręcznie';

  @override
  String get restorePointSaved => 'Zapisano punkt przywracania';

  @override
  String restorePointsShowAll(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Pokaż wszystkie ($nString)';
  }

  @override
  String get historyTitle => 'Historia';

  @override
  String get historyNone => 'Jeszcze nic się nie wydarzyło.';

  @override
  String get historyStarted => 'Wybudzono';

  @override
  String get historySlept => 'Uśpiono';

  @override
  String get historySleptIdle => 'Uśpiono (brak aktywności)';

  @override
  String get historyRestarted => 'Uruchomiono ponownie';

  @override
  String get historyReset => 'Zresetowano system';

  @override
  String get historyErased => 'Wymazano wszystko';

  @override
  String get historyCheckpointCreated => 'Zapisano punkt przywracania';

  @override
  String get historyCheckpointRestored => 'Przywrócono punkt przywracania';

  @override
  String historyStorageCleaned(String size) {
    return 'Zwolniono $size';
  }

  @override
  String get historyStorageCleanedPlain => 'Zwolniono miejsce';

  @override
  String historyProcessStopped(String name) {
    return 'Zatrzymano $name';
  }

  @override
  String get historyUpdated => 'Zmieniono ustawienia';

  @override
  String get historyYou => 'ty';

  @override
  String get yourDataTitle => 'Twoje dane';

  @override
  String get downloadAllFiles => 'Pobierz wszystkie pliki';

  @override
  String get downloadAllFilesHelp =>
      'Plik .zip ze wszystkim z folderu workspace';

  @override
  String get downloadNothing => 'Nie ma jeszcze plików do pobrania.';

  @override
  String get deleteComputerHelp => 'Usuwa komputer i jego punkty przywracania';

  @override
  String get manageComputer => 'Zarządzaj';

  @override
  String get restartComputer => 'Uruchom ponownie';

  @override
  String get resetComputerMenu => 'Resetuj…';

  @override
  String get moreFixes => 'Więcej rozwiązań';

  @override
  String durationMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString min';
  }

  @override
  String durationHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString godz.';
  }

  @override
  String durationDays(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString d.';
  }

  @override
  String get remoteUpdateTitle => 'Czas zaktualizować Casama';

  @override
  String get remoteUpdateBody =>
      'Ta wersja Casama nie jest już obsługiwana. Zaktualizuj ją, żeby działać dalej.';

  @override
  String get remoteUpdateNoLink =>
      'Ta wersja Casama nie jest już obsługiwana. Zaktualizuj ją z miejsca, z którego ją zainstalowano.';

  @override
  String get remoteMaintenanceTitle => 'Przerwa techniczna w Casama';

  @override
  String get openLink => 'Otwórz';

  @override
  String get routineIdeas => 'Pomysły';

  @override
  String get routineIdeasHelp =>
      'Zacznij od pomysłu, a potem zmień dowolną rzecz.';

  @override
  String get pluginDirectory => 'Sprawdzone wtyczki';

  @override
  String get pluginDirectoryHelp =>
      'Sprawdzone przez Casama i przypięte do sprawdzonej wersji.';

  @override
  String get pluginOrPaste => 'Albo dodaj z linku GitHub';

  @override
  String byAuthor(String name) {
    return 'Autor: $name';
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
  String get paywallBillingPeriod => 'Okres rozliczeniowy';

  @override
  String get paywallNotSoldTitle => 'Brak planów na tym serwerze';

  @override
  String get paywallNotSoldBody =>
      'Ten serwer nie sprzedaje planów, więc nie ma tu czego ulepszać.';

  @override
  String get paywallPlansFailedTitle => 'Nie udało się wczytać planów';

  @override
  String get paywallPlansFailedBody => 'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String paywallStoreEmptyTitle(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'App Store nie wyświetla planów',
      'google_play': 'Google Play nie wyświetla planów',
      'other': 'Sklep nie wyświetla planów',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreEmptyBody(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'Upewnij się, że masz zalogowane konto w App Store na tym urządzeniu, i spróbuj ponownie.',
      'google_play': 'Upewnij się, że masz zalogowane konto w Google Play na tym urządzeniu, i spróbuj ponownie.',
      'other': 'Upewnij się, że masz zalogowane konto w sklepie na tym urządzeniu, i spróbuj ponownie.',
    });
    return '$_temp0';
  }

  @override
  String paywallSaveUpTo(int pct) {
    return 'Oszczędź do $pct%';
  }

  @override
  String get paywallMostPopular => 'Najpopularniejszy';

  @override
  String get paywallTaglinePlus => 'Dla ciebie i kilku botów';

  @override
  String get paywallTaglinePro => 'Dla aktywnej ekipy i małego zespołu';

  @override
  String get paywallTaglineMax =>
      'Dla zespołów z botami pracującymi cały dzień';

  @override
  String get paywallPerMonthShort => '/mies.';

  @override
  String paywallBilledYearly(String price) {
    return '$price rozliczane rocznie';
  }

  @override
  String paywallWorksOutTo(String price) {
    return 'Wychodzi $price/mies.';
  }

  @override
  String get paywallBilledMonthly => 'Rozliczane miesięcznie';

  @override
  String get paywallBilledWeekly => 'Rozliczane tygodniowo';

  @override
  String get paywallPerWeekShort => '/tydz.';

  @override
  String paywallPerWeekWorksOut(String price) {
    return 'To $price tygodniowo';
  }

  @override
  String get paywallBilledYearlyPlain => 'Rozliczane rocznie';

  @override
  String get paywallPerYearShort => '/rok';

  @override
  String paywallStartTrial(int n) {
    return 'Rozpocznij $n-dniowy bezpłatny okres próbny';
  }

  @override
  String paywallGetPlan(String plan) {
    return 'Subskrybuj plan $plan';
  }

  @override
  String paywallPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoby',
      many: '$count osób',
      few: '$count osoby',
      one: '1 osoba',
    );
    return '$_temp0';
  }

  @override
  String paywallFactHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString godz. komputera';
  }

  @override
  String paywallFactRuns(int runs, String credits) {
    final intl.NumberFormat runsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runsString = runsNumberFormat.format(runs);

    return 'Około $runsString odpowiedzi miesięcznie ($credits)';
  }

  @override
  String get billingChangePlan => 'Zmień plan';

  @override
  String get billingChangePlanBody =>
      'Porównaj wszystkie plany, miesięczne i roczne.';

  @override
  String paywallWhatYouGet(String plan) {
    return 'Co daje plan $plan';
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
  String get updatesRow => 'Aktualizacje';

  @override
  String get updatesRowSubtitle => 'Nowości z przestrzeni roboczej';

  @override
  String get updatesEmpty => 'Brak aktualizacji';

  @override
  String get updatesEmptyHelp =>
      'Komunikaty z przestrzeni roboczej i nowe strony pojawiają się tutaj. To, co wysyłają ci boty, znajdziesz na ich czatach.';

  @override
  String chatsNeedsYou(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rzeczy czeka na ciebie',
      many: '$n rzeczy czeka na ciebie',
      few: '$n rzeczy czekają na ciebie',
      one: '1 rzecz czeka na ciebie',
    );
    return '$_temp0';
  }

  @override
  String suggestionInTopic(String title) {
    return 'W trakcie: $title';
  }

  @override
  String suggestionClosed(String title) {
    return 'Nie teraz: $title';
  }

  @override
  String openTopic(String title) {
    return 'Otwórz $title';
  }

  @override
  String get newTopic => 'Nowy temat';

  @override
  String get topics => 'Tematy';

  @override
  String get olderTopics => 'Starsze';

  @override
  String get generalChat => 'Ogólny';

  @override
  String get allTopics => 'Wszystkie tematy';

  @override
  String get cardSecrets => 'Sekrety';

  @override
  String get cardApproval => 'Zatwierdzenie';

  @override
  String get cardTakeover => 'Przejmij kontrolę';

  @override
  String get cardDevice => 'Dostęp do urządzenia';

  @override
  String get cardSuggestion => 'Sugestia';

  @override
  String get formBack => 'Wstecz';

  @override
  String get formNext => 'Dalej';

  @override
  String get formSkip => 'Pomiń';

  @override
  String formStep(int n, int total) {
    return 'Pytanie $n z $total';
  }

  @override
  String get cardSuggestions => 'Sugestie';

  @override
  String suggestionsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Znaleziono $n rzeczy wartej uwagi',
      many: 'Znaleziono $n rzeczy wartych uwagi',
      few: 'Znaleziono $n rzeczy warte uwagi',
      one: 'Znaleziono 1 rzecz wartą uwagi',
    );
    return '$_temp0';
  }

  @override
  String suggestionStarted(String when) {
    return 'Rozpoczęto $when';
  }

  @override
  String get suggestionStartedPlain => 'Rozpoczęto';

  @override
  String get suggestionPutAway => 'Odłóż';

  @override
  String get suggestionExpired => 'Wygasła';

  @override
  String suggestionExpiredTitle(String title) {
    return 'Wygasła: $title';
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
      other: 'Wygasa za $nString minuty',
      many: 'Wygasa za $nString minut',
      few: 'Wygasa za $nString minuty',
      one: 'Wygasa za 1 minutę',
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
      other: 'Wygasa za $nString godziny',
      many: 'Wygasa za $nString godzin',
      few: 'Wygasa za $nString godziny',
      one: 'Wygasa za 1 godzinę',
    );
    return '$_temp0';
  }

  @override
  String suggestionsHandled(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Załatwiono $n sugestii',
      many: 'Załatwiono $n sugestii',
      few: 'Załatwiono $n sugestie',
      one: 'Załatwiono 1 sugestię',
    );
    return '$_temp0';
  }

  @override
  String get casamaLink => 'Casama Link';

  @override
  String get linkRow => 'Używaj tego serwera na telefonie';

  @override
  String get linkIntro =>
      'Nadaj temu serwerowi adres dostępny z telefonu z dowolnego miejsca. Bez domeny i ustawień routera.';

  @override
  String get linkIntroDetails =>
      'Łączy ten serwer z bezpłatnym kontem Casama Cloud. Ruch z telefonu przechodzi przez Cloudflare prosto do tego komputera, nigdy przez serwery Casama.';

  @override
  String get linkTurnOn => 'Używaj na telefonie';

  @override
  String get linkSignupsNote =>
      'Nowe rejestracje są zamknięte, gdy ta opcja jest włączona. Zalogować się mogą tylko osoby, które już mają tu konto.';

  @override
  String get linkStepSignIn => 'Połącz ten serwer';

  @override
  String get linkSignInBody =>
      'Zatwierdź ten kod na stronie, która właśnie otworzyła się w przeglądarce. Sprawdź, czy strona pokazuje ten sam kod.';

  @override
  String get linkSignInOpen => 'Otwórz stronę ponownie';

  @override
  String get linkStepAddress => 'Uzyskaj adres';

  @override
  String get linkStepRestart => 'Uruchom serwer ponownie';

  @override
  String get linkStepConnect => 'Połącz';

  @override
  String get linkStateOnline => 'Online';

  @override
  String get linkStateStarting => 'Uruchamianie';

  @override
  String get linkStateOffline => 'Offline';

  @override
  String get linkStateAttention => 'Wymaga uwagi';

  @override
  String get linkStateOff => 'Wył.';

  @override
  String get linkAddress => 'Adres';

  @override
  String get linkLocalAddress => 'Na tym komputerze';

  @override
  String get linkShowCode => 'Pokaż kod logowania';

  @override
  String get linkCheck => 'Sprawdź ponownie';

  @override
  String get linkTurnOff => 'Wyłącz';

  @override
  String get linkTurnOffConfirm =>
      'Wyłączyć zdalny dostęp? Adres przestanie działać, a telefony stracą połączenie z tym serwerem, dopóki nie włączysz go ponownie. Otrzyma ten sam adres z powrotem.';

  @override
  String get linkTurningOff => 'Wyłączanie';

  @override
  String get linkNeedsOwner => 'Tylko właściciel tego serwera może to włączyć.';

  @override
  String get linkTwoStepTip =>
      'Ten serwer jest teraz dostępny z internetu. Logowanie dwuetapowe oznacza, że samo odgadnięte hasło nie wystarczy.';

  @override
  String get linkProblemNotLinked =>
      'Ten serwer nie jest połączony z Casama Cloud. Włącz ponownie, żeby go połączyć.';

  @override
  String get linkProblemCloudUnreachable =>
      'Nie można teraz połączyć się z Casama Cloud. Jeśli adres działał wcześniej, nadal działa.';

  @override
  String get linkProblemKeyRejected =>
      'Casama Cloud nie akceptuje już klucza tego serwera. Włącz ponownie, żeby go połączyć.';

  @override
  String get linkProblemSuspended =>
      'Casama Cloud wyłączyło zdalny dostęp dla tego serwera.';

  @override
  String get linkProblemRemoved =>
      'Ten serwer został usunięty ze swojej przestrzeni roboczej w Casama Cloud. Włącz ponownie, żeby go połączyć.';

  @override
  String get linkProblemPlanLimit =>
      'Twój plan Casama Cloud obsługuje mniej serwerów. Usuń jeden tam albo ulepsz plan.';

  @override
  String get linkProblemUnknownServer =>
      'Casama Cloud nie ma już adresu tego serwera. Włącz go ponownie.';

  @override
  String get linkProblemAddressChanged =>
      'Adres tego serwera zmienił się. Włącz ponownie, żeby użyć nowego.';

  @override
  String get connectProblemConnectorMissing =>
      'Łącznik nie działa. Sprawdź, czy Docker jest uruchomiony, a potem sprawdź ponownie.';

  @override
  String get connectProblemConnectorBlocked =>
      'Ta sieć blokuje połączenie. Zwykle przyczyną jest VPN lub restrykcyjna zapora (port wychodzący 7844).';

  @override
  String get linkProblemAddressUnanswered =>
      'Wszystko jest połączone, ale adres jeszcze nie odpowiada. Nowy adres może potrzebować chwili.';

  @override
  String get linkServers => 'Połączone serwery';

  @override
  String linkServersHelp(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Twój plan łączy $limit serwera.',
      many: 'Twój plan łączy $limit serwerów.',
      few: 'Twój plan łączy $limit serwery.',
      one: 'Twój plan łączy 1 serwer.',
    );
    return '$_temp0';
  }

  @override
  String get linkServersNone =>
      'Nie połączono jeszcze żadnych serwerów. Na własnym serwerze otwórz Ustawienia, a potem Casama Link.';

  @override
  String linkServerRemoveConfirm(String name) {
    return 'Usunąć $name? Jego adres przestanie działać. Serwer będzie można połączyć ponownie później.';
  }

  @override
  String get linkStatusActive => 'Ma adres';

  @override
  String get linkStatusParked => 'Ostatnio nieaktywny';

  @override
  String get linkStatusSuspended => 'Zawieszony';

  @override
  String get pairDevice => 'Zaloguj się na innym urządzeniu';

  @override
  String get pairDeviceRow => 'Wyświetl kod do zeskanowania telefonem';

  @override
  String get otherDevicesTitle => 'Pobierz Casama na inne urządzenia';

  @override
  String get otherDevicesRowApple =>
      'iPhone, iPad, Mac, Apple Watch, Safari i przeglądarka';

  @override
  String get otherDevicesRowAll =>
      'Telefon, zegarek, komputer, przeglądarka i sieć';

  @override
  String get otherDevicesIntro =>
      'Twoje czaty, boty, zatwierdzenia i Biblioteka pozostają zsynchronizowane na wszystkich urządzeniach.';

  @override
  String get otherDevicesScanQr =>
      'Zeskanuj telefonem, żeby otworzyć casama.ai/download';

  @override
  String get otherDevicesAllDownloads => 'Wszystkie pliki do pobrania';

  @override
  String get otherDevicesItemMacTitle => 'Mac';

  @override
  String get otherDevicesItemMacSubtitle => 'Natywna aplikacja na Maca';

  @override
  String get otherDevicesItemIosTitle => 'iPhone i iPad';

  @override
  String get otherDevicesItemIosSubtitle =>
      'Czaty, rozmowy głosowe i zatwierdzenia w drodze';

  @override
  String get otherDevicesItemIosWatchTitle => 'iPhone, iPad i Apple Watch';

  @override
  String get otherDevicesItemIosAppStoreSubtitle => 'Dostępne w App Store';

  @override
  String get otherDevicesItemIosDownloadSubtitle =>
      'Dostępne na casama.ai/download';

  @override
  String get otherDevicesItemIosMacTitle => 'iPhone, iPad i Mac';

  @override
  String get otherDevicesItemIosMacSubtitle =>
      'Aplikacje mobilne, na zegarek i Maca';

  @override
  String get otherDevicesItemAppleWatchTitle => 'Apple Watch';

  @override
  String get otherDevicesItemAppleWatchSubtitle =>
      'Pytania głosowe, zatwierdzenia i komplikacje na nadgarstku';

  @override
  String get otherDevicesItemSafariTitle => 'Rozszerzenie Safari';

  @override
  String get otherDevicesItemSafariSubtitle =>
      'Pytaj o dowolną kartę prosto w Safari';

  @override
  String get otherDevicesItemWebTitle => 'Aplikacja przeglądarkowa';

  @override
  String get otherDevicesItemWebSubtitle =>
      'Otwórz swoją przestrzeń roboczą pod adresem app.casama.ai';

  @override
  String get otherDevicesItemWearOsTitle => 'Zegarek Wear OS';

  @override
  String get otherDevicesItemWearOsSubtitle =>
      'Głos, kafelki i zatwierdzenia na nadgarstku';

  @override
  String get otherDevicesItemAndroidTitle => 'Android i Wear OS';

  @override
  String get otherDevicesItemAndroidSubtitle =>
      'Telefon, tablet i zegarek w Google Play';

  @override
  String get otherDevicesItemWindowsTitle => 'Windows';

  @override
  String get otherDevicesItemWindowsSubtitle =>
      'Pobierz Casama z Microsoft Store';

  @override
  String get otherDevicesItemLinuxTitle => 'Linux';

  @override
  String get otherDevicesItemLinuxSubtitle => 'AppImage, tarball i Snap';

  @override
  String get otherDevicesItemChromeTitle => 'Rozszerzenie Chrome';

  @override
  String get otherDevicesItemChromeSubtitle =>
      'Panel boczny dla Chrome, Brave, Arc i Vivaldi';

  @override
  String get otherDevicesItemEdgeTitle => 'Rozszerzenie Edge';

  @override
  String get otherDevicesItemEdgeSubtitle =>
      'Pytaj o dowolną kartę prosto z Edge';

  @override
  String get otherDevicesItemEdgeFirefoxTitle => 'Rozszerzenia Edge i Firefox';

  @override
  String get otherDevicesItemEdgeFirefoxSubtitle =>
      'Dostępne w Edge Add-ons i Firefox Add-ons';

  @override
  String get otherDevicesItemFirefoxTitle => 'Dodatek Firefox';

  @override
  String get otherDevicesItemFirefoxSubtitle =>
      'Pasek boczny dla Firefoksa na komputerze i Androidzie';

  @override
  String get webGetAppRailLabel => 'Pobierz aplikację';

  @override
  String get webGetAppSidebarMac => 'Pobierz aplikację na Mac';

  @override
  String get webGetAppSidebarWindows => 'Pobierz aplikację na Windows';

  @override
  String get webGetAppSidebarLinux => 'Pobierz aplikację na Linux';

  @override
  String webGetAppSheetTitle(String os) {
    return 'Pobierz Casama na $os';
  }

  @override
  String get webGetAppSheetSubtitle =>
      'Te same boty, czaty, pliki i rutyny – szybciej i zawsze pod ręką.';

  @override
  String get webGetAppPerkDock =>
      'Zostaje w docku i wysyła natywne powiadomienia';

  @override
  String get webGetAppPerkBrowser =>
      'Szybsza pamięć podręczna offline i wbudowana przeglądarka';

  @override
  String get webGetAppPerkComputer =>
      'Sparuj własny komputer lub uruchom na własnym serwerze jednym kliknięciem';

  @override
  String get webGetAppDownloadMac => 'Pobierz dla Mac';

  @override
  String get webGetAppDownloadWindows => 'Pobierz z Microsoft Store';

  @override
  String get webGetAppDownloadLinux => 'Pobierz dla Linux';

  @override
  String get webGetAppDownloadAndroid => 'Pobierz z Google Play';

  @override
  String get webGetAppDownloadIosStore => 'Pobierz z App Store';

  @override
  String get webGetAppDownloadIosBeta =>
      'Dołącz do bety na iPhone (TestFlight)';

  @override
  String get webGetAppSecondaryHomebrew => 'Albo zainstaluj przez Homebrew';

  @override
  String get webGetAppSecondaryWindowsInstaller => 'Instalator bezpośredni';

  @override
  String get webGetAppSecondarySnap => 'Zainstaluj ze Snap Store';

  @override
  String get webGetAppPhoneQrTitle => 'Także na telefonie';

  @override
  String get webGetAppPhoneQrBody =>
      'Zeskanuj kod, by pobrać aplikację na Android lub iPhone i zatwierdzać kroki jednym stuknięciem.';

  @override
  String get webGetAppAllPlatforms =>
      'Wszystkie urządzenia i rozszerzenia przeglądarki';

  @override
  String get webGetAppHideSidebar => 'Ukryj z paska bocznego';

  @override
  String webNativeCardTitle(String os) {
    return 'Pobierz Casama na $os';
  }

  @override
  String get webNativeCardDesktopBody =>
      'Natywne powiadomienia, dostęp z docka, szybkie działanie offline i wbudowana przeglądarka.';

  @override
  String get webNativeCardMobileBody =>
      'Powiadomienia push o porannych podsumowaniach, zatwierdzenia jednym stuknięciem i rozmowy głosowe.';

  @override
  String webNativeCardPrimary(String os) {
    return 'Pobierz aplikację na $os';
  }

  @override
  String get webNativeCardAllDevices => 'Wszystkie urządzenia';

  @override
  String get webOpenInAppLabel => 'Otwórz w aplikacji Casama';

  @override
  String webNotificationsNativeFallback(String os) {
    return 'Albo pobierz Casama na $os, żeby alerty dochodziły niezawodnie';
  }

  @override
  String get pairDeviceHelp =>
      'Zeskanuj to aparatem telefonu. Albo w Casama na telefonie: Zaloguj się, a potem Skanuj kod.';

  @override
  String get pairDeviceWarning =>
      'Każdy, kto go zeskanuje, zaloguje się na twoje konto. Działa raz, przez kilka minut.';

  @override
  String pairDeviceServer(String host) {
    return 'Loguje do: $host';
  }

  @override
  String get pairDeviceNewCode => 'Nowy kod';

  @override
  String get pairDeviceExpired => 'Ten kod wygasł.';

  @override
  String get pairDeviceNotReachable =>
      'Ten serwer odpowiada tylko na tym komputerze, więc telefon jeszcze nie ma do niego dostępu.';

  @override
  String get pairDeviceNotReachableOther =>
      'Adres tego serwera działa tylko w jego własnej sieci. Poproś administratora o adres dostępny z zewnątrz.';

  @override
  String get pairDeviceCopyLink => 'Kopiuj link';

  @override
  String get pairDeviceLinkCopied =>
      'Skopiowano link. Wklej go w Casama dla Chrome lub na innym urządzeniu.';

  @override
  String get pairDeviceConnectChrome => 'Połącz Chrome';

  @override
  String get pairDeviceChromeDone => 'Casama dla Chrome jest zalogowane.';

  @override
  String get pairDeviceChromeFinish =>
      'Dokończ w otwartej karcie Casama dla Chrome.';

  @override
  String get pairDeviceChromeMissing =>
      'Casama dla Chrome nie jest zainstalowane w tej przeglądarce.';

  @override
  String pairDeviceChromeFailed(String error) {
    return 'Casama dla Chrome nie mogło się zalogować. $error';
  }

  @override
  String get scanToSignIn => 'Zeskanuj kod z komputera';

  @override
  String get scanToSignInTitle => 'Zeskanuj kod';

  @override
  String get scanToSignInHelp =>
      'Na komputerze, gdzie jesteś połączony z kontem, otwórz Ustawienia, a potem „Zaloguj się na innym urządzeniu”.';

  @override
  String pairSignInTo(String host) {
    return 'Zalogować się do $host?';
  }

  @override
  String get pairSignInBody =>
      'Ten kod loguje urządzenie do konta, które go wyświetliło.';

  @override
  String pairSwitchServerBody(String current, String host) {
    return 'To urządzenie używa teraz $current. Zalogowanie do $host przełączy je.';
  }

  @override
  String get pairSigningIn => 'Logowanie';

  @override
  String get pairCodeInvalid =>
      'Ten kod nie jest już ważny. Wyświetl nowy i zeskanuj ponownie.';

  @override
  String get pairLinkInvalid => 'To nie jest kod logowania Casama.';

  @override
  String get linkServerTitle => 'Połącz serwer';

  @override
  String linkServerBody(String name) {
    return '$name chce połączyć się z twoim kontem Casama Cloud.';
  }

  @override
  String get linkServerCode => 'Kod na serwerze';

  @override
  String get linkServerCheck =>
      'Połącz go tylko wtedy, gdy proces został rozpoczęty na twoim własnym serwerze i pokazuje ten sam kod.';

  @override
  String get linkServerWhat =>
      'Otrzyma publiczny adres i będzie mógł wysyłać ci powiadomienia. Nie może wydawać twoich kredytów.';

  @override
  String get linkServerApprove => 'Połącz';

  @override
  String get linkServerDone => 'Połączono';

  @override
  String linkServerDoneBody(String name) {
    return 'Wróć do $name. Działa dalej samodzielnie.';
  }

  @override
  String get linkServerInvalid =>
      'Ten kod nie jest już ważny. Zacznij od nowa na swoim serwerze.';

  @override
  String get linkServerEnterCode => 'Kod wyświetlany przez twój serwer';

  @override
  String get linkServerFind => 'Znajdź';

  @override
  String get linkServerNeedAdmin =>
      'Tylko właściciele i administratorzy przestrzeni roboczej mogą połączyć serwer.';

  @override
  String get localDockerStopped =>
      'Docker nie działa, więc twój serwer jest zatrzymany';

  @override
  String get localDockerStoppedBody =>
      'Twój serwer Casama działa w Dockerze na tym komputerze. Otwórz Dockera, a Casama połączy się ponownie automatycznie, gdy serwer wróci – może to potrwać minutę.';

  @override
  String get serverOfflineTitle => 'Twój serwer jest offline';

  @override
  String get serverOfflineBody =>
      'Czy komputer, na którym działa, jest włączony i wybudzony? Połączy się automatycznie.';

  @override
  String get signUpsClosed =>
      'Ten serwer nie przyjmuje nowych kont. Zaloguj się na konto, które już tu masz.';

  @override
  String get signUpsByInvitation =>
      'Nowe konta tutaj wymagają zaproszenia. Użyj adresu e-mail, na który przyszło zaproszenie.';

  @override
  String get linkPrivateNotifications => 'Prywatne powiadomienia';

  @override
  String get linkPrivateNotificationsHelp =>
      'Powiadomienia trafiają na twój telefon przez Casama Cloud. Z tą opcją nie zawierają treści i mówią tylko „Nowa aktywność”; aplikacja pobiera resztę z tego serwera.';

  @override
  String get linkInvites => 'Pozwól zaproszonym osobom zakładać konto';

  @override
  String get linkInvitesHelp =>
      'Wyłączone: nikt nie może założyć nowego konta. Włączone: mogą to robić osoby zaproszone e-mailem. Zmiana uruchamia serwer ponownie.';

  @override
  String get stayAwakeTitle => 'Nie usypiaj tego komputera';

  @override
  String get stayAwakeOff => 'Wył.';

  @override
  String get stayAwakePluggedIn => 'Na zasilaniu';

  @override
  String get stayAwakeLidClosed => 'Klapa zamknięta';

  @override
  String get stayAwakeHelpOff =>
      'Boty i Twój telefon mają dostęp do tego komputera tylko wtedy, gdy jest wybudzony. „Na zasilaniu” nie pozwala mu samemu zasnąć, a „Klapa zamknięta” utrzymuje go w pracy także przy zamkniętej klapie.';

  @override
  String get stayAwakeNotNeeded =>
      'Włącza się, gdy działa „Użyj tego komputera dla botów” lub Twój serwer Casama.';

  @override
  String get stayAwakeHoldingPlugged =>
      'Włączone: ten komputer nie uśnie, dopóki jest podłączony do zasilania. Ekran nadal może się wyłączyć.';

  @override
  String get stayAwakeHoldingLid =>
      'Włączone: ten komputer pracuje przy zamkniętej klapie, dopóki jest podłączony do zasilania. Po odłączeniu zasilania uśnie jak zwykle. Postaw go w miejscu, gdzie będzie mu chłodno.';

  @override
  String get stayAwakePaused =>
      'Wstrzymane na baterii. Wznowi się po podłączeniu zasilania.';

  @override
  String get stayAwakeNeedsApproval =>
      'Aby komputer pracował przy zamkniętej klapie, zezwól Casama w Ustawieniach systemowych → Ogólne → Elementy logowania. Do tego czasu nie śpi tylko przy otwartej klapie.';

  @override
  String get stayAwakeOpenLoginItems => 'Otwórz Elementy logowania';

  @override
  String get stayAwakeHelperMissing =>
      'Ta kopia Casama nie może pracować przy zamkniętej klapie. Użyj do tego wersji pobranej z casama.ai. Przy otwartej klapie nie śpi.';

  @override
  String get stayAwakeFailed =>
      'Nie udało się zmienić ustawień uśpienia tego komputera, więc może on nadal zasypiać.';

  @override
  String get linkLiveView => 'Podgląd na żywo poza domem';

  @override
  String get linkLiveViewIncluded =>
      'Wliczone w twój plan. Poza tym komputerem ekran bota odtwarza się na żywo przez przekaźnik Casama Cloud.';

  @override
  String get linkLiveViewPlan =>
      'Dostępne od planu Plus wzwyż w Casama Cloud. Poza tym komputerem ekran bota odświeża się mniej więcej co sekundę. Na tym komputerze zawsze jest na żywo.';

  @override
  String get liveAwayNeedsPlan =>
      'Poza komputerem serwera wideo na żywo wymaga planu Plus lub wyższego w Casama Cloud. Do tego czasu ekran odświeża się mniej więcej co sekundę.';

  @override
  String get chatShareExport => 'Udostępnij lub eksportuj';

  @override
  String get chatShareExportHelp =>
      'Zapisz ten czat jako plik albo utwórz do niego link tylko do odczytu.';

  @override
  String get chatExportMarkdown => 'Eksportuj jako Markdown';

  @override
  String get chatExportMarkdownHelp => 'Plik tekstowy, który każdy otworzy';

  @override
  String get chatExportJson => 'Eksportuj jako JSON';

  @override
  String get chatExportJsonHelp => 'Dla innych aplikacji i skryptów';

  @override
  String get chatShareLink => 'Udostępnij link tylko do odczytu';

  @override
  String get chatShareLinkHelp => 'Każdy z linkiem może przeczytać ten czat';

  @override
  String get chatStopSharing => 'Przestań udostępniać link';

  @override
  String get chatStopSharingHelp => 'Link przestanie działać';

  @override
  String get chatMakePublicTitle => 'Udostępnić ten czat linkiem?';

  @override
  String get chatMakePublicBody =>
      'Każdy z linkiem może przeczytać ten czat tak, jak go widzisz. Załączone pliki są wymienione po nazwie, ale nie są udostępniane. Możesz to zatrzymać w dowolnym momencie.';

  @override
  String get chatMakePublic => 'Utwórz link';

  @override
  String get chatLinkTitle => 'Link tylko do odczytu';

  @override
  String get chatLinkBody =>
      'Skopiowano. Nie pojawia się w wyszukiwarkach. Utworzenie nowego linku wyłączy ten.';

  @override
  String get chatSharingStopped => 'Link już nie działa';

  @override
  String get creationDuplicate => 'Duplikuj';

  @override
  String creationDuplicated(String title) {
    return 'Utworzono kopię: „$title”';
  }

  @override
  String get slackInstall => 'Dodaj do Slacka';

  @override
  String slackInstallHelp(String bot) {
    return 'Połącz przestrzeń roboczą Slack w jednym kroku. $bot odpowiada tam na oznaczenia @ i wiadomości prywatne.';
  }

  @override
  String get slackInstallFinish => 'Dokończ w Slacku, a potem wróć tutaj.';

  @override
  String get helpAndSupport => 'Pomoc i wsparcie';

  @override
  String get helpAndSupportRow =>
      'Zapytaj Pomoc Casama, napisz do nas, poradniki';

  @override
  String get casamaHelp => 'Pomoc Casama';

  @override
  String get casamaHelpPitch =>
      'Natychmiastowe odpowiedzi z naszych poradników i twojego konta. Człowiek jest o jedno stuknięcie stąd.';

  @override
  String get supportIntro =>
      'Pytania, problem z zakupem albo coś nie działa? Napisz do nas.';

  @override
  String supportSelfHosted(String host) {
    return 'Twoja przestrzeń robocza działa na $host. W sprawach logowania, kont i planów zapytaj administratora tego serwera. My możemy pomóc w sprawach samej aplikacji.';
  }

  @override
  String get supportTalkToPerson => 'Porozmawiaj z człowiekiem';

  @override
  String get contactSupport => 'Skontaktuj się z pomocą';

  @override
  String contactSupportRow(String email) {
    return 'Napisz do naszego zespołu na $email';
  }

  @override
  String get sendFeedback => 'Prześlij opinię';

  @override
  String get sendFeedbackRow =>
      'Pomysły, pochwały i uwagi. Czytamy każdą wiadomość.';

  @override
  String get feedbackHelp =>
      'Napisz nam, co Casama mogłoby robić, co ci się podoba albo co ci przeszkadza.';

  @override
  String get feedbackKindPrompt => 'Jakiego rodzaju to opinia?';

  @override
  String get feedbackKindIdea => 'Pomysł';

  @override
  String get feedbackKindLike => 'Podoba mi się';

  @override
  String get feedbackKindDislike => 'Nie podoba mi się';

  @override
  String get feedbackKindConfusing => 'Niejasne';

  @override
  String get feedbackMessageLabel => 'Twoja opinia';

  @override
  String get feedbackMessageHint =>
      'Na przykład: Fajnie byłoby móc przypiąć czat na górze.';

  @override
  String get feedbackContactOk =>
      'Casama może się ze mną skontaktować w tej sprawie';

  @override
  String get feedbackContactOkHelp =>
      'Możemy wysłać ci pytanie e-mailem albo dać znać, gdy będzie gotowe.';

  @override
  String get feedbackNote =>
      'Wersja aplikacji i plan są wysyłane razem z wiadomością. Problem z kontem lub zakupem? Użyj „Skontaktuj się z pomocą”.';

  @override
  String get feedbackThanks => 'Dziękujemy! Czytamy każdą opinię.';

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
  String get supportIdeasBoard => 'Tablica pomysłów';

  @override
  String get supportIdeasBoardHelp =>
      'Zobacz, o co prosili inni, i zagłosuj na kolejne funkcje';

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
      'Powiedz nam, co się dzieje. Odpowiemy e-mailem.';

  @override
  String get contactSupportHelpMail =>
      'Powiedz nam, co się dzieje. Otworzy się twoja aplikacja pocztowa z uzupełnionymi danymi.';

  @override
  String get supportSend => 'Wyślij';

  @override
  String get supportWriteEmail => 'Otwórz pocztę';

  @override
  String get supportTopicPrompt => 'Czego dotyczy sprawa?';

  @override
  String get supportTopicBilling => 'Rozliczenia i zakupy';

  @override
  String get supportTopicBroken => 'Coś nie działa';

  @override
  String get supportTopicAccount => 'Konto i logowanie';

  @override
  String get supportTopicQuestion => 'Pytanie lub pomysł';

  @override
  String get supportTopicOther => 'Coś innego';

  @override
  String get supportMessageLabel => 'Twoja wiadomość';

  @override
  String get supportMessageHint => 'Co się stało i jaki miał być efekt?';

  @override
  String get supportMessageMore =>
      'Dopisz jedno lub dwa zdania: co próbujesz zrobić i co poszło nie tak.';

  @override
  String get supportIncludeChat => 'Dołącz moją rozmowę z Pomocą Casama';

  @override
  String get supportIncludeChatHelp => 'Żeby nie tłumaczyć tego dwa razy.';

  @override
  String get supportDetailsNote =>
      'Dodajemy wersję aplikacji oraz ID przestrzeni roboczej i konta, żebyśmy mogli znaleźć twoje konto. Nigdy twoich czatów.';

  @override
  String get supportSentTitle => 'Wysłano wiadomość';

  @override
  String supportSentBody(String email, String reference) {
    return 'Odpowiemy na adres $email. Numer zgłoszenia to $reference.';
  }

  @override
  String supportNoMailApp(String email) {
    return 'Nie znaleziono aplikacji pocztowej, więc skopiowano twoją wiadomość. Wklej ją do e-maila na adres $email.';
  }

  @override
  String get supportGuides => 'Poradniki i FAQ';

  @override
  String get supportGuidesHelp => 'Pomoc krok po kroku do wszystkiego w Casama';

  @override
  String get introVideoTitle => 'Zobacz, jak działa Casama';

  @override
  String get introVideoSubtitle => '1,5-minutowy film';

  @override
  String get supportIntroVideo => 'Obejrzyj film wprowadzający';

  @override
  String get introVideoFailed =>
      'Nie udało się odtworzyć filmu. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get introVideoOnYoutube => 'Obejrzyj w YouTube';

  @override
  String get introVideoReplay => 'Odtwórz ponownie';

  @override
  String get supportIntroVideoHelp => 'Zobacz w 1,5 minuty, co potrafi Casama';

  @override
  String get supportRate => 'Oceń Casama';

  @override
  String get supportRateHelp => 'Napisz na stronie sklepu, co sądzisz';

  @override
  String get supportIds => 'Identyfikatory pomocy technicznej';

  @override
  String get supportIdsHelp =>
      'Pomoc techniczna może o nie poprosić. Pozwalają znaleźć twoje konto i zakupy, ale nikomu nie dają dostępu.';

  @override
  String supportWorkspaceId(String name) {
    return 'ID przestrzeni roboczej · $name';
  }

  @override
  String get supportWorkspaceIdHelp =>
      'To także twój identyfikator zakupu w App Store i Google Play';

  @override
  String get supportAccountId => 'ID konta';

  @override
  String get supportCopyAll => 'Skopiuj wszystkie dane';

  @override
  String get supportCopyAllHelp =>
      'Wersja aplikacji, platforma i identyfikatory do wklejenia w wiadomości';

  @override
  String get supportNewChat => 'Nowa rozmowa';

  @override
  String get supportAskHint => 'Zapytaj o cokolwiek związanego z Casama';

  @override
  String get supportAiNote =>
      'Pomoc Casama to AI i może się mylić. Widzi twój plan oraz błędy botów, ale nie twoje czaty.';

  @override
  String get supportGreeting =>
      'Cześć! Jestem Pomoc Casama. Zapytaj mnie o Casama, swój plan lub problem, który masz. Jeśli tego nie rozwiążę, przekażę sprawę naszemu zespołowi wsparcia.';

  @override
  String get supportStarterPurchase => 'Mój zakup nie przeszedł';

  @override
  String get supportStarterCancel => 'Jak anulować mój plan?';

  @override
  String get supportStarterBot => 'Mój bot nie odpowiada';

  @override
  String get supportStarterHowTo => 'Co potrafią moje boty?';

  @override
  String get supportAskPerson => 'Zapytaj człowieka';

  @override
  String get supportHandoffTitle => 'Wysłać to do naszego zespołu wsparcia?';

  @override
  String get supportHandoffButton => 'Sprawdź i wyślij';

  @override
  String get supportThinking => 'Sprawdzam…';

  @override
  String get supportAssistantError =>
      'Pomoc Casama nie mogła odpowiedzieć. Spróbuj ponownie albo zapytaj człowieka.';

  @override
  String get supportAssistantLimit =>
      'Pomoc Casama nie może teraz odpowiedzieć na więcej pytań. Może ci pomóc człowiek.';

  @override
  String get purchaseHelp => 'Problem z zakupem? Uzyskaj pomoc';

  @override
  String get adminReports => 'Reports';

  @override
  String get adminSupport => 'Support';

  @override
  String get report => 'Zgłoś';

  @override
  String get reportAndBlock => 'Zgłoś i zablokuj';

  @override
  String get reportReply => 'Zgłoś odpowiedź';

  @override
  String get reportBot => 'Zgłoś bota';

  @override
  String get reportBotRow =>
      'Coś w nazwie, opisie lub odpowiedziach jest nie w porządku';

  @override
  String get reportPerson => 'Zgłoś osobę';

  @override
  String get reportGalleryItem => 'Zgłoś element z galerii';

  @override
  String get reportGalleryRequest => 'Zgłoś prośbę';

  @override
  String get reportWorkspace => 'Zgłoś przestrzeń roboczą';

  @override
  String get reportHelp =>
      'Powiedz osobom prowadzącym ten serwer, co jest nie tak. Sprawdzają każde zgłoszenie.';

  @override
  String get reportPersonHelp =>
      'Powiedz osobom prowadzącym ten serwer, co się stało. Zablokujemy też tę osobę dla ciebie.';

  @override
  String get reportNote => 'Coś jeszcze, o czym warto wiedzieć (opcjonalnie)';

  @override
  String reportAlsoBlock(String name) {
    return 'Zablokuj też: $name';
  }

  @override
  String get reportSent =>
      'Dziękujemy. Zgłoszenie zostało wysłane do sprawdzenia.';

  @override
  String get reportReasonSpam => 'Spam lub oszustwo';

  @override
  String get reportReasonSexual => 'Treści seksualne';

  @override
  String get reportReasonViolence => 'Przemoc lub groźby';

  @override
  String get reportReasonHarassment => 'Nękanie lub mowa nienawiści';

  @override
  String get reportReasonIllegal => 'Treści nielegalne lub niebezpieczne';

  @override
  String get reportReasonImpersonation => 'Podszywanie się pod kogoś';

  @override
  String get reportReasonOther => 'Coś innego';

  @override
  String get thisPerson => 'ta osoba';

  @override
  String blockPerson(String name) {
    return 'Zablokuj: $name';
  }

  @override
  String blocked(String name) {
    return 'Zablokowano: $name';
  }

  @override
  String get blockHelp =>
      'Zablokowane osoby nie mogą zapraszać cię do przestrzeni roboczych ani się z tobą kontaktować.';

  @override
  String get blockedPeople => 'Zablokowane osoby';

  @override
  String get blockedPeopleRow =>
      'Osoby, które nie mogą cię zapraszać ani do ciebie pisać';

  @override
  String get noBlockedPeople => 'Nikt nie jest zablokowany';

  @override
  String get unblock => 'Odblokuj';

  @override
  String get emailTips => 'Wskazówki i nowości e-mailem';

  @override
  String get emailTipsHelp =>
      'Wskazówki na start i okazjonalne nowości. Wiadomości o twoim planie i koncie przychodzą zawsze.';

  @override
  String get reportsInApp => 'Zgłoszone w aplikacji';

  @override
  String get reportsNone =>
      'Brak otwartych zgłoszeń. Tutaj pojawiają się zgłoszenia wysłane z aplikacji.';

  @override
  String get reportsPublicLinks => 'Zgłoszone linki publiczne';

  @override
  String get reportsNoLinks => 'Nie zgłoszono żadnych linków publicznych.';

  @override
  String reportsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zgłoszenia',
      many: '$count zgłoszeń',
      few: '$count zgłoszenia',
      one: '$count zgłoszenie',
    );
    return '$_temp0';
  }

  @override
  String get reportsTakeDown => 'Zdejmij';

  @override
  String get reportsRestore => 'Przywróć';

  @override
  String get reportKindReply => 'Odpowiedź bota';

  @override
  String get reportKindBot => 'Bot';

  @override
  String get reportKindPerson => 'Osoba';

  @override
  String get reportKindGallery => 'Element z galerii';

  @override
  String get reportKindWorkspace => 'Przestrzeń robocza';

  @override
  String get reportMarkActioned => 'Załatwione';

  @override
  String reportSuspendWorkspace(String name) {
    return 'Zawieś przestrzeń roboczą $name';
  }

  @override
  String get reportDismiss => 'Odrzuć: nic złego';

  @override
  String get supportWebTitle => 'Pomoc Casama w witrynie';

  @override
  String get supportWebOn => 'Wł.';

  @override
  String get supportWebOff => 'Wył.';

  @override
  String supportWebPaused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wstrzymano $count adresu IP',
      many: 'Wstrzymano $count adresów IP',
      few: 'Wstrzymano $count adresy IP',
      one: 'Wstrzymano $count adres IP',
    );
    return '$_temp0';
  }

  @override
  String supportWebGaps(int count) {
    return 'Pokaż pytania bez odpowiedzi ($count)';
  }

  @override
  String get ticketsOpen => 'Otwarte';

  @override
  String get ticketsClosed => 'Zamknięte';

  @override
  String get ticketsAll => 'Wszystkie';

  @override
  String get ticketsNone => 'Brak wiadomości.';

  @override
  String get ticketClose => 'Zamknij';

  @override
  String get ticketReopen => 'Otwórz ponownie';

  @override
  String get serviceStatus => 'Status';

  @override
  String get supportStatus => 'Status Casama Cloud';

  @override
  String get supportStatusHelp => 'Sprawdź, czy coś ma teraz awarię';

  @override
  String get galleryChatSuggestionLabel => 'Z galerii';

  @override
  String get galleryChatAdd => 'Dodaj';

  @override
  String galleryChatAdded(String name) {
    return 'Dodano: $name';
  }

  @override
  String galleryChatReads(String things) {
    return 'Odczytuje: $things';
  }

  @override
  String get galleryChatRunsCode => 'Uruchamia kod';

  @override
  String get galleryChatComputer => 'Korzysta z komputera';

  @override
  String galleryChatNeeds(String apps) {
    return 'Wymaga: $apps';
  }

  @override
  String get galleryChatDraftLabel => 'Szkic umiejętności';

  @override
  String get galleryChatShowInstructions => 'Pokaż instrukcje';

  @override
  String get galleryChatHideInstructions => 'Ukryj instrukcje';

  @override
  String get galleryChatSaveSkill => 'Zapisz w moich umiejętnościach';

  @override
  String get galleryChatSaved => 'Zapisano';

  @override
  String get galleryChatSavedSkill => 'Zapisano w twoich umiejętnościach';

  @override
  String get galleryChatSubmit => 'Prześlij do galerii';

  @override
  String galleryChatSubmitTitle(String name) {
    return 'Przesłać „$name” do galerii?';
  }

  @override
  String get galleryChatSubmitBody =>
      'Najpierw sprawdza to opiekun galerii. Po dodaniu każdy może to znaleźć i używać. Jako autor wyświetla się twoja nazwa, nigdy e-mail.';

  @override
  String get galleryChatSent => 'Wysłano';

  @override
  String get galleryChatSubmitted => 'Wysłano do galerii do sprawdzenia';

  @override
  String get galleryChatSubmissionsOff =>
      'Ten serwer nie przyjmuje zgłoszeń do galerii.';

  @override
  String get galleryPicksTitle => 'Wybrane dla ciebie';

  @override
  String get galleryPicksHelp =>
      'Zacznij od zestawu dopasowanych umiejętności, aplikacji i rutyn. Wszystko możesz zmienić później.';

  @override
  String get galleryPicksAdd => 'Dodaj ten zestaw';

  @override
  String get galleryPicksSkip => 'Pomiń na razie';

  @override
  String galleryPicksAddNamed(String name) {
    return 'Dodaj: $name';
  }

  @override
  String get galleryPicksBestMatch => 'Najlepiej dopasowane';

  @override
  String get galleryPicksInside => 'Co jest w środku';

  @override
  String galleryPicksBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bota',
      many: '$count botów',
      few: '$count boty',
      one: '$count bot',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count umiejętności',
      many: '$count umiejętności',
      few: '$count umiejętności',
      one: '$count umiejętność',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rutyny',
      many: '$count rutyn',
      few: '$count rutyny',
      one: '$count rutyna',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikacji',
      many: '$count aplikacji',
      few: '$count aplikacje',
      one: '$count aplikacja',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksPlugins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wtyczki',
      many: '$count wtyczek',
      few: '$count wtyczki',
      one: '$count wtyczka',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stylu',
      many: '$count stylów',
      few: '$count style',
      one: '$count styl',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksAdded(String name) {
    return 'Dodano: $name';
  }

  @override
  String galleryPicksAddedNeedsApps(String name, String apps) {
    return 'Dodano: $name. Połącz $apps w sekcji Aplikacje, żeby dokończyć.';
  }

  @override
  String galleryPicksPending(String name) {
    return 'Zanim element $name zostanie dodany, sprawdzi go administrator.';
  }

  @override
  String get galleryPolicyTitle => 'Galeria';

  @override
  String get galleryPolicyRow => 'Co można tutaj dodawać z galerii';

  @override
  String get galleryPolicyMode => 'Kto może dodawać';

  @override
  String get galleryPolicyOpen => 'Otwarte';

  @override
  String get galleryPolicyOpenHelp =>
      'Każdy tutaj może dodać wszystko, co nie jest zablokowane.';

  @override
  String get galleryPolicyApproval => 'Najpierw pytaj';

  @override
  String get galleryPolicyApprovalHelp =>
      'Dodanie elementów wybranych poniżej wymaga najpierw zgody administratora.';

  @override
  String get galleryPolicyAllowlist => 'Tylko dozwolone';

  @override
  String get galleryPolicyAllowlistHelp =>
      'Można dodawać tylko to, co jest na liście dozwolonych.';

  @override
  String get galleryPolicyApprovalFor => 'Najpierw pytaj przy';

  @override
  String get galleryPolicyRunsCode => 'Elementy uruchamiające kod';

  @override
  String get galleryPolicyApps => 'Elementy łączące aplikacje';

  @override
  String get galleryPolicyAll => 'Wszystko';

  @override
  String get galleryPolicyAllowed => 'Dozwolone';

  @override
  String get galleryPolicyAllowedHelp =>
      'Dodawane bez pytania. Przy ustawieniu Tylko dozwolone to jedyne rzeczy, które można dodać.';

  @override
  String get galleryPolicyBlocked => 'Zablokowane';

  @override
  String get galleryPolicyBlockedHelp => 'Nikt tutaj nie może ich dodać.';

  @override
  String get galleryPolicyAddItem => 'Dodaj z galerii';

  @override
  String get galleryPolicyNone => 'Jeszcze nic';

  @override
  String get galleryPolicySearch => 'Szukaj w galerii';

  @override
  String get galleryPolicyNoResults => 'Nic w galerii nie pasuje.';

  @override
  String get galleryPolicySaved => 'Zapisano zasady galerii';

  @override
  String galleryPolicyRemove(String name) {
    return 'Usuń: $name';
  }

  @override
  String get galleryPolicyAdminsOnly =>
      'Tylko administratorzy i właściciele mogą to zmienić.';

  @override
  String get galleryPolicyWaiting => 'Oczekuje na zatwierdzenie';

  @override
  String galleryPolicyRequestedBy(String name) {
    return '$name prosi o zgodę';
  }

  @override
  String get galleryPolicyApprove => 'Zatwierdź';

  @override
  String get galleryPolicyDecline => 'Odrzuć';

  @override
  String galleryPolicyApproved(String name) {
    return 'Zatwierdzono i dodano: $name';
  }

  @override
  String galleryPolicyDeclined(String name) {
    return 'Odrzucono: $name';
  }

  @override
  String galleryPolicyApproveFailed(String name, String error) {
    return 'Zatwierdzono, ale nie udało się dodać elementu $name. $error';
  }

  @override
  String get galleryDigestEmails => 'Miesięczne wybory z galerii';

  @override
  String get galleryDigestHelp =>
      'Raz w miesiącu do sześciu nowych umiejętności, aplikacji i rutyn dopasowanych do tego, z czego korzystasz.';

  @override
  String get newsletterTitle => 'Miesięczny e-mail od Casama';

  @override
  String get newsletterHelp => 'Co nowego i co dalej, najwyżej raz w miesiącu.';

  @override
  String get newsletterSignUp =>
      'Chcę dostawać miesięczny e-mail od Casama: co nowego i co dalej, najwyżej raz w miesiącu.';

  @override
  String get newsletterCardTitle => 'Otrzymywać miesięczny e-mail od Casama?';

  @override
  String get newsletterCardBody =>
      'Co nowego i co dalej, najwyżej raz w miesiącu. Możesz zrezygnować w każdej chwili.';

  @override
  String get newsletterCardYes => 'Tak, poproszę';

  @override
  String get newsletterCardNo => 'Nie, dziękuję';

  @override
  String get newsletterCardDone =>
      'Jesteś na liście. Możesz to wyłączyć w każdej chwili w Ustawieniach.';

  @override
  String get galleryKindApp => 'Aplikacja';

  @override
  String get galleryKindApps => 'Aplikacje';

  @override
  String get galleryKindBot => 'Bot startowy';

  @override
  String get galleryKindBots => 'Boty startowe';

  @override
  String get galleryKindRoutine => 'Rutyna';

  @override
  String get galleryKindRoutines => 'Rutyny';

  @override
  String get galleryKindPlugin => 'Wtyczka';

  @override
  String get galleryKindPlugins => 'Wtyczki';

  @override
  String get galleryKindSet => 'Zestaw startowy';

  @override
  String get galleryKindSets => 'Zestawy startowe';

  @override
  String get galleryTabBrowse => 'Przeglądaj';

  @override
  String get galleryTabInstalled => 'Zainstalowane';

  @override
  String get gallerySearchEverything => 'Szukaj wszędzie';

  @override
  String get galleryNewBadge => 'Nowe';

  @override
  String get galleryRowPicks => 'Polecane';

  @override
  String get galleryRowNew => 'Nowe';

  @override
  String get galleryRowTrending => 'Popularne w tym tygodniu';

  @override
  String get galleryRowMostUsed => 'Najczęściej używane';

  @override
  String get galleryRowWorksWith => 'Działa z tym, co już masz';

  @override
  String get galleryRowSets => 'Zestawy startowe';

  @override
  String get galleryRowSeasonal => 'Na czasie';

  @override
  String get galleryFilterFree => 'Bezpłatne';

  @override
  String get galleryFilterPlan => 'Zużywa kredyty';

  @override
  String get galleryFilterSelfHosted => 'Działa na własnym serwerze';

  @override
  String get galleryFilterComputer => 'Wymaga komputera';

  @override
  String get galleryNoFilterMatches => 'Nic nie pasuje do tych filtrów';

  @override
  String get galleryClearFilters => 'Wyczyść filtry';

  @override
  String get galleryRequestThis => 'Poproś o to';

  @override
  String get galleryAskCasama => 'Poproś Casama o stworzenie';

  @override
  String galleryAskPrompt(String query) {
    return 'Stwórz dla mnie coś do tego: $query';
  }

  @override
  String get galleryAccessTitle => 'Do czego ma dostęp';

  @override
  String galleryAccessReads(String things) {
    return 'Odczytuje: $things';
  }

  @override
  String get galleryAccessRunsCode => 'Uruchamia kod';

  @override
  String get galleryAccessComputer => 'Korzysta z komputera';

  @override
  String get galleryAccessNothing =>
      'Niczego u ciebie nie odczytuje ani nie zmienia';

  @override
  String get galleryCreditsNone => 'Nie zużywa kredytów';

  @override
  String get galleryCreditsLow => 'Zużywa mało kredytów';

  @override
  String get galleryCreditsMedium => 'Zużywa trochę kredytów';

  @override
  String get galleryCreditsHigh => 'Zużywa dużo kredytów';

  @override
  String get galleryTryIt => 'Wypróbuj';

  @override
  String galleryUsedBy(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Używa $shown osób',
      many: 'Używa $shown osób',
      few: 'Używają $shown osoby',
      one: 'Używa $shown osoba',
    );
    return '$_temp0';
  }

  @override
  String galleryRunsFinish(int percent) {
    return '$percent% uruchomień kończy się powodzeniem';
  }

  @override
  String get galleryAbout => 'Informacje';

  @override
  String get galleryMadeByCasama => 'Od Casama';

  @override
  String get galleryMadeByCommunity => 'Od społeczności';

  @override
  String get galleryMadeReviewed => 'Sprawdzone';

  @override
  String get galleryReviewedHelp => 'Testy przeszły dla tej wersji';

  @override
  String galleryMoreFrom(String name) {
    return 'Więcej od: $name';
  }

  @override
  String galleryVersion(int version) {
    return 'Wersja $version';
  }

  @override
  String galleryUpdatedOn(String date) {
    return 'Zaktualizowano: $date';
  }

  @override
  String galleryRemixOf(String name) {
    return 'Na bazie $name';
  }

  @override
  String galleryChangesTitle(String name) {
    return 'Co się zmieniło w $name';
  }

  @override
  String get galleryBreaking => 'Działa inaczej';

  @override
  String galleryAuthorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu w galerii',
      many: '$count elementów w galerii',
      few: '$count elementy w galerii',
      one: '$count element w galerii',
    );
    return '$_temp0';
  }

  @override
  String get galleryAuthorEmpty =>
      'W galerii nie ma jeszcze nic od tego autora.';

  @override
  String get galleryInstalledWorkspace => 'W tej przestrzeni roboczej';

  @override
  String get galleryInstalledDevice => 'Style na tym urządzeniu';

  @override
  String get galleryInstalledEmptyTitle => 'Jeszcze nic nie dodano';

  @override
  String get galleryInstalledEmpty =>
      'Dodane z galerii umiejętności, aplikacje, rutyny i style pojawiają się tutaj razem z aktualizacjami.';

  @override
  String get galleryInstalledError =>
      'Nie udało się wczytać zainstalowanych elementów.';

  @override
  String galleryUpdatesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktualizacji',
      many: '$count aktualizacji',
      few: '$count aktualizacje',
      one: '$count aktualizacja',
    );
    return '$_temp0';
  }

  @override
  String get galleryUpdate => 'Aktualizuj';

  @override
  String galleryUpdated(String name) {
    return 'Zaktualizowano: $name';
  }

  @override
  String galleryUpdateFromTo(int from, int to) {
    return 'Wersja $from → $to';
  }

  @override
  String galleryUpdateAskTitle(String name) {
    return 'Zaktualizować element $name?';
  }

  @override
  String get galleryUpdateAccessHelp =>
      'Nowa wersja może robić więcej niż obecna:';

  @override
  String get galleryUpdateBreakingHelp =>
      'Nowa wersja działa inaczej, więc sprawdź ją po aktualizacji.';

  @override
  String galleryUpdateNowReads(String things) {
    return 'Teraz odczytuje: $things';
  }

  @override
  String galleryUpdateNowWrites(String action) {
    return 'Teraz potrafi: $action';
  }

  @override
  String get galleryUpdateNowRunsCode => 'Teraz uruchamia kod';

  @override
  String get galleryUpdateNowComputer => 'Teraz korzysta z komputera';

  @override
  String get galleryRemove => 'Usuń';

  @override
  String galleryRemoveTitle(String name) {
    return 'Usunąć element $name?';
  }

  @override
  String get galleryRemoveHelp =>
      'Zostanie usunięty z tej przestrzeni roboczej. Możesz dodać go ponownie z galerii.';

  @override
  String galleryRemoved(String name) {
    return 'Usunięto: $name';
  }

  @override
  String get galleryRetired => 'Nie ma już w galerii';

  @override
  String get galleryRetiredReplaced => 'Nie ma już w galerii; jest zamiennik';

  @override
  String get gallerySeeReplacement => 'Zobacz zamiennik';

  @override
  String get galleryForgetLook => 'Usuń z tej listy';

  @override
  String galleryWizardTitle(String name) {
    return 'Dodaj: $name';
  }

  @override
  String get galleryWizardAdd => 'Dodaj';

  @override
  String get galleryWizardRequired => 'Wypełnij to pole';

  @override
  String galleryWizardSetIncludes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zawiera $count elementu',
      many: 'Zawiera $count elementów',
      few: 'Zawiera $count elementy',
      one: 'Zawiera $count element',
    );
    return '$_temp0';
  }

  @override
  String get galleryWizardNeeds => 'Czego potrzebuje';

  @override
  String galleryWizardNeedsSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count umiejętności, dodanej automatycznie',
      many: '$count umiejętności, dodanych automatycznie',
      few: '$count umiejętności, dodane automatycznie',
      one: '$count umiejętność, dodana automatycznie',
    );
    return '$_temp0';
  }

  @override
  String galleryWizardNeedsApps(String apps) {
    return 'Aplikacje do połączenia: $apps';
  }

  @override
  String get galleryWizardBot => 'Do którego bota dodać';

  @override
  String get galleryWizardPickBot => 'Wybierz bota';

  @override
  String get galleryWizardSetBotHelp =>
      'Tutaj trafią rutyny z zestawu. Bez bota zostaną pominięte.';

  @override
  String get galleryWizardSetNotAdded => 'Nie dodano';

  @override
  String get galleryWizardNeedsTitle => 'Połącz swoje aplikacje';

  @override
  String galleryWizardNeedsHelp(String name) {
    return '$name zadziała, gdy je połączysz.';
  }

  @override
  String get galleryWizardSkillAdded => 'Dodano';

  @override
  String get galleryWizardConnected => 'Połączono';

  @override
  String get galleryWizardConnect => 'Połącz';

  @override
  String galleryWizardConnectInApps(String name) {
    return 'Połącz $name w Ustawienia → Aplikacje.';
  }

  @override
  String get galleryWizardContinue => 'Dalej';

  @override
  String get galleryWizardSkip => 'Później';

  @override
  String galleryWizardDoneTitle(String name) {
    return 'Gotowe: $name';
  }

  @override
  String get galleryWizardDoneHelp =>
      'Znajdziesz to razem z resztą swoich rzeczy.';

  @override
  String galleryWizardDoneMissing(String apps) {
    return 'Do pełnego działania potrzebuje połączenia z tymi aplikacjami: $apps';
  }

  @override
  String get galleryWizardPendingTitle => 'Oczekuje na zatwierdzenie';

  @override
  String get galleryWizardPendingHelp =>
      'Twoja przestrzeń robocza najpierw pyta administratora. Element zostanie dodany po zatwierdzeniu.';

  @override
  String get galleryRequestsTitle => 'Prośby';

  @override
  String get galleryRequestsHelp =>
      'Pomysły do galerii. Głosuj na te, których potrzebujesz; twórcy wybierają spośród najpopularniejszych.';

  @override
  String get galleryRequestsLinkHelp =>
      'Poproś o coś, czego jeszcze tu nie ma, albo zagłosuj';

  @override
  String get galleryRequestsTop => 'Najpopularniejsze';

  @override
  String get galleryRequestsNew => 'Nowe';

  @override
  String get galleryRequestsEmpty =>
      'Nie ma jeszcze żadnych próśb. Dodaj coś od siebie.';

  @override
  String get galleryRequestsError => 'Nie udało się wczytać próśb.';

  @override
  String get galleryRequestNew => 'Nowa prośba';

  @override
  String get galleryRequestNewHelp =>
      'Napisz, co warto stworzyć. Podobne prośby są łączone.';

  @override
  String get galleryRequestKind => 'Rodzaj';

  @override
  String get galleryRequestTitleLabel => 'Co ma robić?';

  @override
  String get galleryRequestTitleLength => 'Użyj od 4 do 80 znaków.';

  @override
  String get galleryRequestDetails => 'Szczegóły (opcjonalnie)';

  @override
  String get galleryRequestSend => 'Wyślij prośbę';

  @override
  String get galleryRequestSent => 'Wysłano prośbę';

  @override
  String galleryRequestSimilar(String title) {
    return 'Ktoś już poprosił o „$title”, więc twój głos trafił tam';
  }

  @override
  String get galleryRequestMine => 'Twoje';

  @override
  String get galleryRequestVote => 'Zagłosuj';

  @override
  String get galleryRequestOpen => 'Otwarte';

  @override
  String get galleryRequestPlanned => 'Planowane';

  @override
  String get galleryRequestDone => 'Gotowe';

  @override
  String get galleryRequestDeclined => 'Odrzucone';

  @override
  String get gallerySubmitStart => 'Prześlij do galerii';

  @override
  String get gallerySubmissionsLinkHelp =>
      'Udostępnij własny styl, umiejętność, rutynę lub bota';

  @override
  String get gallerySubmitPick => 'Co chcesz udostępnić?';

  @override
  String get gallerySubmitPickHelp =>
      'Wybierz coś swojego autorstwa. Sprawdzamy zgłoszenia, zanim trafią do galerii.';

  @override
  String get galleryLooksMine => 'Twoje style';

  @override
  String get gallerySubmitCurrentScheme => 'Używany zestaw kolorów';

  @override
  String get gallerySubmitCurrentWallpaper => 'Używana tapeta';

  @override
  String get gallerySubmitMyWallpaper => 'Moja tapeta';

  @override
  String gallerySubmitKindTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'app': 'Prześlij aplikację',
      'bot': 'Prześlij bota startowego',
      'routine': 'Prześlij rutynę',
      'plugin': 'Prześlij wtyczkę',
      'set': 'Prześlij zestaw startowy',
      'theme': 'Prześlij motyw',
      'scheme': 'Prześlij zestaw kolorów',
      'wallpaper': 'Prześlij tapetę',
      'other': 'Prześlij umiejętność',
    });
    return '$_temp0';
  }

  @override
  String get gallerySubmitHelp =>
      'Jako autor widoczna jest twoja nazwa. Twój e-mail nigdy nie jest udostępniany.';

  @override
  String get gallerySubmitName => 'Nazwa';

  @override
  String get gallerySubmitNameLength => 'Użyj od 1 do 60 znaków.';

  @override
  String get gallerySubmitTags => 'Tagi';

  @override
  String get gallerySubmitTagsHelp => 'Do sześciu, oddzielonych przecinkami';

  @override
  String get gallerySubmitLicense => 'Licencja';

  @override
  String gallerySubmitRemix(String name) {
    return 'Wskazuje oryginał: $name';
  }

  @override
  String get gallerySubmitRemixUnnamed =>
      'Wskazuje oryginalny element z galerii';

  @override
  String get gallerySubmitSend => 'Prześlij';

  @override
  String get gallerySubmitted => 'Wysłano do sprawdzenia';

  @override
  String get gallerySubmissionsTitle => 'Moje zgłoszenia';

  @override
  String get gallerySubmissionsHelp =>
      'Elementy wysłane przez ciebie do galerii i ich status.';

  @override
  String get gallerySubmissionsSent => 'Wysłane';

  @override
  String get gallerySubmissionsEmpty => 'Jeszcze nic nie wysłano.';

  @override
  String get gallerySubmissionsError =>
      'Nie udało się wczytać twoich zgłoszeń.';

  @override
  String get gallerySubmissionOpen => 'W trakcie sprawdzania';

  @override
  String get gallerySubmissionMerged => 'W galerii';

  @override
  String get gallerySubmissionClosed => 'Nie przyjęto';

  @override
  String get gallerySubmissionFailed => 'Nie udało się wysłać';

  @override
  String get galleryMyItems => 'Twoje elementy w galerii';

  @override
  String galleryReportsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count otwartego zgłoszenia',
      many: '$count otwartych zgłoszeń',
      few: '$count otwarte zgłoszenia',
      one: '$count otwarte zgłoszenie',
    );
    return '$_temp0';
  }

  @override
  String get islandBot => 'Bot';

  @override
  String get islandNeedsOk => 'Wymaga zgody';

  @override
  String get islandTakeOver => 'Prosi o przejęcie kontroli';

  @override
  String get islandWriting => 'Pisze odpowiedź';

  @override
  String get islandWorking => 'Pracuje';

  @override
  String get islandFinished => 'Zakończono';

  @override
  String get islandStoppedProblem => 'Zatrzymano z problemem';

  @override
  String get islandOnThisMac => 'Na tym Macu';

  @override
  String get islandStale => 'Otwórz Casama, żeby zobaczyć najnowszy stan';

  @override
  String get islandOpen => 'Otwórz';

  @override
  String get islandStop => 'Zatrzymaj';

  @override
  String get islandAllow => 'Zezwól';

  @override
  String get islandDeny => 'Odmów';

  @override
  String get islandReview => 'Sprawdź';

  @override
  String get islandNothing => 'Żaden bot teraz nie pracuje';

  @override
  String get islandQuickAsk => 'Szybkie pytanie…';

  @override
  String get islandOpenCasama => 'Otwórz Casama';

  @override
  String get islandSettings => 'Ustawienia…';

  @override
  String get islandQuit => 'Zakończ Casama';

  @override
  String get islandAskHint => 'Zapytaj bota…';

  @override
  String get islandNeedsYou => 'Czeka na ciebie';

  @override
  String get islandDropHere => 'Upuść, żeby zapytać bota';

  @override
  String get siriSignedOut => 'Najpierw zaloguj się do Casama.';

  @override
  String get siriOpenToFinish => 'Otwórz Casama, żeby dokończyć.';

  @override
  String get siriTooMany =>
      'Za dużo zapytań w minutę. Otwórz Casama, żeby kontynuować.';

  @override
  String get siriNoCredits =>
      'Skończyły ci się kredyty. Otwórz Casama, żeby dokupić więcej.';

  @override
  String get siriOffline => 'Casama nie ma teraz dostępu do internetu.';

  @override
  String siriNeedsYou(String bot) {
    return '$bot potrzebuje najpierw twojej zgody. Otwórz Casama, żeby to sprawdzić.';
  }

  @override
  String siriBotFailed(String bot) {
    return 'U bota $bot wystąpił problem. Otwórz Casama, żeby zobaczyć szczegóły.';
  }

  @override
  String siriRepliedHidden(String bot) {
    return 'Masz odpowiedź od bota $bot. Otwórz Casama, żeby ją przeczytać.';
  }

  @override
  String siriStillWorking(String bot) {
    return '$bot nadal nad tym pracuje. Gdy skończy, otrzymasz powiadomienie.';
  }

  @override
  String siriAnsweredBy(String bot) {
    return 'Bot $bot odpowiedział.';
  }

  @override
  String siriRoutineStarted(String routine) {
    return 'Uruchomiono rutynę: $routine.';
  }

  @override
  String get siriNothingNeedsYou => 'Nic teraz na ciebie nie czeka.';

  @override
  String siriThingsNeedYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sprawy czeka na ciebie.',
      many: '$count spraw czeka na ciebie.',
      few: '$count sprawy czekają na ciebie.',
      one: '$count sprawa czeka na ciebie.',
    );
    return '$_temp0';
  }

  @override
  String siriNeedsYouBots(String bots) {
    return 'Czekają na ciebie: $bots.';
  }

  @override
  String get siriComputersUnavailable =>
      'Komputery nie są dostępne dla tego konta.';

  @override
  String get siriNoComputers =>
      'Nie masz komputerów w tej przestrzeni roboczej.';

  @override
  String siriStartingComputer(String computer) {
    return 'Uruchamiam komputer $computer.';
  }

  @override
  String get siriComputerFailed => 'Nie udało się teraz uruchomić komputera.';

  @override
  String get siriWhichBotToStop => 'Którego bota zatrzymać?';

  @override
  String get siriBotNotRunning => 'Ten bot teraz nie działa.';

  @override
  String get siriStopped => 'Zatrzymano.';

  @override
  String get siriStopFailed => 'Nie udało się teraz zatrzymać bota.';

  @override
  String get focusFilterShowingAll => 'Filtr trybu skupienia · Wszystkie';

  @override
  String focusFilterShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Filtr skupienia · pokazano $count',
      many: 'Filtr skupienia · pokazano $count',
      few: 'Filtr skupienia · pokazano $count',
      one: 'Filtr skupienia · pokazano $count',
    );
    return '$_temp0';
  }

  @override
  String get under13Title => 'Casama jest dla osób od 13. roku życia';

  @override
  String get under13Body =>
      'Na podstawie zadeklarowanego przedziału wiekowego to konto nie może korzystać z Casama. Możesz się wylogować albo wyeksportować swoje dane z innego konta.';

  @override
  String get siriSpotlightSetting => 'Pokazuj w Spotlight i Siri';

  @override
  String get siriSpotlightSettingHelp =>
      'Nazwy botów, nazwy rutyn i tytuły czatów pojawiają się w Spotlight i Siri na tym urządzeniu. Nigdy treść rozmów. Wyłączone, gdy blokada aplikacji jest włączona.';

  @override
  String get geminiSetting => 'Pozwól Gemini korzystać z Casama';

  @override
  String get geminiSettingHelp =>
      'Gdy poprosisz Gemini o użycie Casama, może pytać twoje boty, sprawdzać, co czeka na ciebie, i uruchamiać rutyny na tym telefonie. Nigdy niczego samo nie zatwierdza: prośby otwierają się tutaj. Odpowiedzi zostają ukryte w prywatnej przestrzeni roboczej, przy włączonym ukrywaniu treści odpowiedzi lub z blokadą aplikacji.';

  @override
  String get geminiOff =>
      'Gemini jest wyłączone dla Casama na tym telefonie. Włącz je w Casama: Ustawienia, Prywatność.';

  @override
  String get islandBotWorking => 'Bot pracuje';

  @override
  String get islandOnThisComputer => 'na tym komputerze';

  @override
  String get islandOnACall => 'W trakcie rozmowy';

  @override
  String get islandStartElsewhere => 'Boty uruchamiane na innych urządzeniach';

  @override
  String get islandStartElsewhereHelp =>
      'Pokazuj też na ekranie blokady tego telefonu zadania uruchomione na innym urządzeniu, np. na Macu.';

  @override
  String get islandBotsAtWork => 'Boty przy pracy';

  @override
  String islandSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kroku',
      many: '$count kroków',
      few: '$count kroki',
      one: '$count krok',
    );
    return '$_temp0';
  }

  @override
  String get showBotsInNotch => 'Pokazuj boty we wcięciu ekranu';

  @override
  String get showBotsInNotchHelp =>
      'Co robią twoje boty – wokół kamery. Ikona na pasku menu pokazuje to tak czy inaczej.';

  @override
  String get notchOnHover => 'Otwieraj wcięcie po najechaniu kursorem';

  @override
  String get notchOnHoverHelp =>
      'Wyłączone: kliknij wcięcie, żeby je otworzyć.';

  @override
  String get sitePublishToWeb => 'Opublikuj w sieci';

  @override
  String get sitePublishToWebHelp => 'Nadaj własny adres internetowy.';

  @override
  String get siteAddressName => 'Nazwa adresu';

  @override
  String get siteAddressRules =>
      'Od 3 do 40 małych liter, cyfr i łączników, zaczynających i kończących się literą lub cyfrą.';

  @override
  String get siteAddressChecking => 'Sprawdzanie…';

  @override
  String get siteAddressAvailable => 'Dostępny';

  @override
  String get siteAddressTaken => 'Ta nazwa jest zajęta.';

  @override
  String get siteAnyoneCanOpen =>
      'Każdy, kto ma adres, będzie mógł to otworzyć.';

  @override
  String get sitePublish => 'Opublikuj';

  @override
  String get siteOnTheWeb => 'W sieci';

  @override
  String get siteSearchEngines => 'Pozwól wyszukiwarkom indeksować';

  @override
  String get siteSearchEnginesHelp =>
      'Pozwala wyświetlać witrynę w Google i innych wyszukiwarkach.';

  @override
  String get siteSearchEnginesPaid => 'Wymaga płatnego planu.';

  @override
  String get siteUseOwnDomain => 'Użyj własnej domeny';

  @override
  String get siteUnpublish => 'Cofnij publikację';

  @override
  String get siteUnpublishTitle => 'Cofnąć publikację tej witryny?';

  @override
  String get siteUnpublishBody =>
      'Przestanie otwierać się pod swoimi adresami internetowymi, ale zostanie w Bibliotece.';

  @override
  String get siteHostLive => 'Działa';

  @override
  String get siteHostWaitingForDns => 'Oczekiwanie na DNS';

  @override
  String get siteHostGettingCertificate => 'Pobieranie certyfikatu';

  @override
  String get siteHostNeedsAttention => 'Wymaga uwagi';

  @override
  String get siteHostPaused => 'Wstrzymana';

  @override
  String get siteHostSuspended => 'Zawieszona';

  @override
  String get settingsDomains => 'Domeny';

  @override
  String get settingsDomainsHelp =>
      'Udostępniaj swoje witryny pod własną domeną.';

  @override
  String get settingsSearchHint => 'Szukaj w ustawieniach';

  @override
  String settingsSearchNone(String query) {
    return 'Żadne ustawienia nie pasują do „$query”.';
  }

  @override
  String get domainsEmpty =>
      'Podłącz własną domenę, np. piekarnia.pl, a twoja witryna otworzy się pod tym adresem.';

  @override
  String get domainsConnectOwn => 'Podłącz własną domenę';

  @override
  String get domainStateLive => 'Działa';

  @override
  String get domainStateWaitingDns => 'Oczekiwanie na DNS';

  @override
  String get domainStateWaitingCert => 'Pobieranie certyfikatu';

  @override
  String get domainStatePaused => 'Wstrzymana';

  @override
  String get domainStateNeedsAttention => 'Wymaga uwagi';

  @override
  String get domainNoSite => 'Nie wybrano witryny';

  @override
  String get domainConnectField => 'Twoja domena';

  @override
  String get domainConnectHelp =>
      'Wpisz na przykład piekarnia.pl, www.piekarnia.pl albo sklep.piekarnia.pl.';

  @override
  String get domainConnectSite => 'Witryna do wyświetlenia';

  @override
  String get domainSiteNone => 'Brak';

  @override
  String get domainSiteNoneHelp =>
      'Domena niczego nie wyświetli, dopóki nie wybierzesz witryny.';

  @override
  String get domainConnect => 'Podłącz';

  @override
  String get domainClaimTitle => 'Potwierdź, że należy do ciebie';

  @override
  String get domainClaimBody =>
      'Inna przestrzeń robocza podłączyła już tę domenę. Dodaj ten rekord, żeby potwierdzić, że jest twoja, a potem ponownie naciśnij Podłącz.';

  @override
  String get domainRecordType => 'Typ';

  @override
  String get domainRecordName => 'Nazwa';

  @override
  String get domainRecordValue => 'Wartość';

  @override
  String get domainSite => 'Witryna';

  @override
  String get domainPickSite => 'Wybierz witrynę';

  @override
  String get domainHosts => 'Adresy';

  @override
  String get domainPrimary => 'Główny';

  @override
  String get domainPrimaryHelp =>
      'Tutaj trafiają odwiedzający; pozostałe adresy przekierowują właśnie tu.';

  @override
  String get domainMakePrimary => 'Ustaw jako główny';

  @override
  String get domainRecordsTitle => 'Rekordy do dodania';

  @override
  String get domainRecordsAtCloudflare =>
      'Dodaj je w Cloudflare. Ustaw rekordy jako Tylko DNS.';

  @override
  String domainRecordsAt(String provider) {
    return 'Dodaj je w ustawieniach DNS u dostawcy $provider.';
  }

  @override
  String get domainRecordsGeneric =>
      'Dodaj je tam, gdzie zarządzasz DNS swojej domeny – zwykle u rejestratora, od którego domena została kupiona.';

  @override
  String get domainRecordsNone => 'Nie trzeba nic dodawać. Wszystko gotowe.';

  @override
  String get domainRecordOptional => 'Opcjonalny';

  @override
  String domainRecordForward(String from, String to) {
    return 'Włącz przekierowanie z $from na $to u dostawcy, od którego pochodzi domena.';
  }

  @override
  String get domainRecordFound => 'Znaleziono';

  @override
  String get domainRecordNotFound => 'Jeszcze nie znaleziono';

  @override
  String get domainCheckAgain => 'Sprawdź ponownie';

  @override
  String get domainCheckTooSoon =>
      'Dopiero co sprawdzaliśmy. Spróbuj ponownie za kilka sekund.';

  @override
  String get domainChecksItself =>
      'Sprawdzamy też automatycznie, więc możesz opuścić ten ekran.';

  @override
  String get domainHistory => 'Historia';

  @override
  String get domainEventConnected => 'Podłączono';

  @override
  String get domainEventProved => 'Znaleziono rekordy';

  @override
  String get domainEventLive => 'Działa';

  @override
  String get domainEventNeedsDns => 'Wciąż trwa oczekiwanie na DNS';

  @override
  String get domainEventFailed => 'Nie udało się dokończyć konfiguracji';

  @override
  String get domainEventDisconnected =>
      'Usunięto rekordy, więc odłączono domenę';

  @override
  String get domainEventPaused => 'Wstrzymano: twój plan tego nie obejmuje';

  @override
  String get domainEventResumed => 'Znowu działa';

  @override
  String get domainEventRemoved => 'Odłączono';

  @override
  String get domainEventClaim => 'Poproszono o potwierdzenie własności';

  @override
  String get domainEventClaimAttempt =>
      'Inna przestrzeń robocza próbowała ją podłączyć';

  @override
  String get domainEventOverLimit => 'Przekroczono limit planu';

  @override
  String get domainEventSuspended => 'Zawieszono';

  @override
  String get domainEventOther => 'Zaktualizowano';

  @override
  String domainDisconnectTitle(String name) {
    return 'Odłączyć domenę $name?';
  }

  @override
  String get domainDisconnectBody =>
      'Twoja witryna przestanie otwierać się pod tą domeną. Potem możesz usunąć jej rekordy u dostawcy DNS.';

  @override
  String get domainsFind => 'Znajdź domenę';

  @override
  String get domainsEmptyBuy =>
      'Kup domenę dla swojej witryny albo podłącz taką, którą już masz.';

  @override
  String get domainFindField => 'Nazwa lub kilka słów';

  @override
  String get domainFindHint => 'piekarnia';

  @override
  String get domainFindHelp => 'Ceny za rok, przed doliczeniem podatku.';

  @override
  String get domainFindNone => 'Nie znaleziono nazw. Spróbuj innych słów.';

  @override
  String get domainFindNotOffered =>
      'Kupno domeny nie jest dostępne w tej aplikacji. Nadal możesz podłączyć własną domenę.';

  @override
  String domainPricePerYear(String price) {
    return '$price rocznie plus podatek';
  }

  @override
  String domainRenewsAt(String price) {
    return 'Odnowienie za $price';
  }

  @override
  String get domainReasonTaken => 'Zajęta';

  @override
  String get domainReasonPremium => 'Nazwa premium, nie jest tu sprzedawana';

  @override
  String get domainReasonNotSold => 'Niedostępna tutaj';

  @override
  String get domainBuy => 'Kup';

  @override
  String domainBuyTitle(String name) {
    return 'Kup $name';
  }

  @override
  String domainBuyPrice(String price, String renew) {
    return '$price za pierwszy rok, potem $renew rocznie plus podatek.';
  }

  @override
  String get domainBuyFinal =>
      'Po zarejestrowaniu domeny zakup jest ostateczny. Jeśli nie uda się jej zarejestrować, otrzymasz pełny zwrot.';

  @override
  String get domainBuyTerms => 'Akceptuję warunki rejestracji domeny';

  @override
  String get domainBuyReadTerms => 'Przeczytaj warunki';

  @override
  String get domainRenewAuto => 'Odnawiaj automatycznie';

  @override
  String get domainRenewAutoHelp =>
      'Obciąża zapisaną metodę płatności około dwa tygodnie przed wygaśnięciem.';

  @override
  String get domainBuySite => 'Witryna do wyświetlenia';

  @override
  String get domainBuyPayInBrowser =>
      'Dokończ płatność w przeglądarce. Ten ekran zaktualizuje się na bieżąco.';

  @override
  String get domainContactTitle => 'Dane kontaktowe';

  @override
  String get domainContactHelp =>
      'Osoba lub firma, na którą rejestrowana jest domena. Rejestratorzy zachowują te dane jako prywatne.';

  @override
  String get domainContactFirstName => 'Imię';

  @override
  String get domainContactLastName => 'Nazwisko';

  @override
  String get domainContactOrganization => 'Firma (opcjonalnie)';

  @override
  String get domainContactAddress1 => 'Adres';

  @override
  String get domainContactAddress2 => 'Adres, linia 2 (opcjonalnie)';

  @override
  String get domainContactCity => 'Miasto';

  @override
  String get domainContactState => 'Województwo lub region';

  @override
  String get domainContactZip => 'Kod pocztowy';

  @override
  String get domainContactCountry => 'Kod kraju';

  @override
  String get domainContactCountryHint => 'PL';

  @override
  String get domainContactPhone => 'Telefon';

  @override
  String get domainContactPhoneHint => '+48 601 234 567';

  @override
  String get domainContactEmail => 'E-mail';

  @override
  String get domainContactRequired => 'Wymagane';

  @override
  String get domainContactCountryInvalid => 'Użyj dwuliterowego kodu, np. PL';

  @override
  String get domainContactPhoneInvalid =>
      'Użyj formatu międzynarodowego, np. +48 601 234 567';

  @override
  String get domainContactEmailInvalid => 'Wpisz poprawny adres e-mail';

  @override
  String get domainContactSave => 'Zapisz';

  @override
  String get domainContactSaved => 'Zapisano dane kontaktowe.';

  @override
  String get domainContactChangeNote =>
      'Zmiany dotyczą każdej domeny kupionej przez tę przestrzeń roboczą. Nowy adres e-mail trzeba będzie potwierdzić ponownie.';

  @override
  String get domainOrderTitle => 'Twoje zamówienie';

  @override
  String get domainOrderWaitingPayment =>
      'Oczekiwanie na płatność w przeglądarce.';

  @override
  String domainOrderRegistering(String name) {
    return 'Rejestrowanie $name…';
  }

  @override
  String domainOrderSettingUp(String name) {
    return 'Konfigurowanie $name…';
  }

  @override
  String domainOrderRefunding(String name) {
    return 'Nie udało się zarejestrować $name. Zwracamy pieniądze…';
  }

  @override
  String domainOrderRefunded(String name) {
    return 'Nie udało się zarejestrować $name, więc zwróciliśmy całą kwotę.';
  }

  @override
  String get domainOrderAbandoned =>
      'Ta płatność nie została opłacona, więc nic nie pobrano.';

  @override
  String get domainOrderNeedsAttention =>
      'Coś poszło nie tak z tym zamówieniem. Wiemy już o tym i zajmiemy się sprawą.';

  @override
  String domainOrderDone(String name) {
    return 'Domena $name należy do ciebie.';
  }

  @override
  String get domainOrderLeave =>
      'Możesz opuścić ten ekran. Damy ci znać, gdy wszystko będzie gotowe.';

  @override
  String get domainOrderBack => 'Wróć do domen';

  @override
  String domainRenewsOn(String date) {
    return 'Odnowienie: $date';
  }

  @override
  String domainExpiresOn(String date) {
    return 'Wygasa: $date';
  }

  @override
  String domainRenewPrice(String price) {
    return '$price rocznie plus podatek';
  }

  @override
  String get domainRenewNow => 'Odnów teraz';

  @override
  String get domainRenewPayInBrowser =>
      'Dokończ płatność w przeglądarce. Nowa data pojawi się tutaj po opłaceniu.';

  @override
  String get domainRenewCharged =>
      'Odnowiono. Nowa data pojawi się tutaj za chwilę.';

  @override
  String get domainRegistration => 'Rejestracja';

  @override
  String domainExpired(String date) {
    return 'Wygasła $date. Odnów w ciągu 25 dni od tej daty, żeby ją zachować.';
  }

  @override
  String get domainLapsed =>
      'Ta domena wygasła. Napisz do pomocy technicznej, żeby zapytać o jej przywrócenie; nie jest to gwarantowane.';

  @override
  String get domainSuspendedLine =>
      'Ta domena została zawieszona. Napisz do pomocy technicznej, żeby dowiedzieć się dlaczego.';

  @override
  String get domainVerifyTitle => 'Potwierdź e-mail rejestrującego';

  @override
  String get domainVerifyBody =>
      'Rejestrator wysłał e-mail na adres rejestrującego. Otwórz go i potwierdź, inaczej domena przestanie działać.';

  @override
  String get domainVerifySendAgain => 'Wyślij ponownie';

  @override
  String get domainVerifySent =>
      'Wysłano. Sprawdź skrzynkę odbiorczą rejestrującego.';

  @override
  String get domainDnsRecords => 'Rekordy DNS';

  @override
  String get domainDnsRecordsHelp => 'Poczta, subdomeny i weryfikacja witryny';

  @override
  String get domainMoveOut => 'Przenieś do innego rejestratora';

  @override
  String domainMoveOutAfter(String date) {
    return 'Można przenieść po $date';
  }

  @override
  String get domainMoveOutHelp =>
      'Uzyskaj kod transferu do innego rejestratora';

  @override
  String domainMoveOutTitle(String name) {
    return 'Przenieść $name?';
  }

  @override
  String domainMoveOutBody(String name) {
    return 'To odblokuje domenę i jednorazowo pokaże jej kod transferu. Wpisz $name, żeby potwierdzić.';
  }

  @override
  String get domainMoveOutConfirm => 'Pobierz kod transferu';

  @override
  String domainMoveOutLocked(String date) {
    return 'Można przenieść po $date.';
  }

  @override
  String get domainTransferCodeTitle => 'Kod transferu';

  @override
  String get domainTransferCodeBody =>
      'Podaj ten kod nowemu rejestratorowi. Pokazuje się tylko ten jeden raz, więc skopiuj go teraz.';

  @override
  String get domainTransferCode => 'Kod';

  @override
  String get domainUnlocked => 'Odblokowano do przeniesienia';

  @override
  String get domainLockAgain => 'Zablokuj ponownie';

  @override
  String get domainLocked => 'Zablokowano ponownie.';

  @override
  String get domainReauthTitle => 'Zaloguj się ponownie';

  @override
  String get domainReauthSendCode => 'Wyślij kod e-mailem';

  @override
  String domainReauthCodeSent(String email) {
    return 'Wysłaliśmy kod na $email.';
  }

  @override
  String get domainReauthCode => 'Kod z wiadomości e-mail';

  @override
  String get domainReauthSignIn => 'Zaloguj się';

  @override
  String get domainReauthSignOut =>
      'Wyloguj się i zaloguj ponownie, a potem spróbuj jeszcze raz.';

  @override
  String get dnsRecordsEmpty => 'Brak rekordów.';

  @override
  String get dnsRecordAdd => 'Dodaj rekord';

  @override
  String get dnsRecordEdit => 'Edytuj rekord';

  @override
  String get dnsRecordManaged => 'Używany przez twoją witrynę Casama';

  @override
  String get dnsRecordType => 'Typ';

  @override
  String get dnsRecordHost => 'Nazwa';

  @override
  String dnsRecordHostHelp(String name) {
    return 'Zostaw puste dla samego $name albo wpisz www, sklep…';
  }

  @override
  String get dnsRecordAnswer => 'Wartość';

  @override
  String get dnsRecordTtl => 'TTL (sekundy)';

  @override
  String get dnsRecordPriority => 'Priorytet';

  @override
  String get dnsRecordSave => 'Zapisz';

  @override
  String get dnsRecordDeleteTitle => 'Usunąć ten rekord?';

  @override
  String dnsRecordDeleteBody(String type, String host, String answer) {
    return '$type $host → $answer';
  }

  @override
  String get dnsRecordTtlInvalid => '300 sekund lub więcej';

  @override
  String get dnsRecordAnswerRequired => 'Wymagane';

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
      'Kupione domeny w twoich przestrzeniach roboczych';

  @override
  String get deleteAccountDomainsBody =>
      'Te domeny pozostaną zarejestrowane aż do wygaśnięcia. Nie odnowią się, a ich witryny przestaną działać.';

  @override
  String get whatsNew010Sites =>
      'Opublikuj stronę w sieci pod własnym adresem i podłącz do niej własną domenę.';

  @override
  String get inAppAlertOpen => 'Otwórz';

  @override
  String get pushPrefsTitle => 'Powiadomienia';

  @override
  String get pushPrefsHelp =>
      'Wybierz, co ma dawać sygnał na twoich urządzeniach. Wszystko nadal trafia do twojej Skrzynki.';

  @override
  String get pushAllOn => 'Wszystkie włączone';

  @override
  String pushKindOff(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'replies': 'Odpowiedzi: wyłączone',
      'needsYou': 'Czeka na ciebie: wyłączone',
      'routines': 'Rutyny i podsumowania: wyłączone',
      'suggestions': 'Sugestie i wiadomości od botów: wyłączone',
      'other': 'Konto: wyłączone',
    });
    return '$_temp0';
  }

  @override
  String pushSomeOff(int count) {
    return 'Wyłączono rodzaje: $count';
  }

  @override
  String get pushReplies => 'Odpowiedzi';

  @override
  String get pushRepliesHelp =>
      'Gdy bot odpowie na twoje pytanie po opuszczeniu czatu.';

  @override
  String get pushNeedsYou => 'Czeka na ciebie';

  @override
  String get pushNeedsYouHelp =>
      'Zatwierdzenia, hasła i prośby o przejęcie kontroli, na które czekają boty.';

  @override
  String get pushNeedsYouOffWarning =>
      'Wyłączone: twoje boty będą czekać, aż otworzysz aplikację.';

  @override
  String get pushRoutines => 'Rutyny i podsumowania';

  @override
  String get pushRoutinesHelp => 'Wyniki rutyn i twoje poranne podsumowanie.';

  @override
  String get pushSuggestions => 'Sugestie i wiadomości od bota';

  @override
  String get pushSuggestionsHelp =>
      'Rzeczy, które boty proponują zrobić dla ciebie.';

  @override
  String get pushAccount => 'Konto';

  @override
  String get pushAccountHelp => 'Kończące się kredyty, projekty i twój serwer.';

  @override
  String get pushHideReplyText => 'Ukryj treść odpowiedzi';

  @override
  String get pushHideReplyTextHelp =>
      'Powiadomienia mówią, że bot odpowiedział, bez pokazywania treści.';

  @override
  String get reactToMessage => 'Zareaguj';

  @override
  String get moreReactions => 'Więcej reakcji';

  @override
  String get reactionsTitle => 'Reakcje';

  @override
  String get reactionsAll => 'Wszystkie';

  @override
  String get reactionsYou => 'Twoje';

  @override
  String get reactionsTapToRemove => 'Naciśnij, żeby usunąć';

  @override
  String get reactionsNone => 'Brak reakcji.';

  @override
  String get reactionsLoadFailed => 'Nie udało się wczytać, kto zareagował.';

  @override
  String get searchEmoji => 'Szukaj emoji';

  @override
  String reactionChip(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reakcji',
      many: '$count reakcji',
      few: '$count reakcje',
      one: '$count reakcja',
    );
    return '$emoji, $_temp0';
  }

  @override
  String reactionChipMine(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reakcji',
      many: '$count reakcji',
      few: '$count reakcje',
      one: '$count reakcja',
    );
    return '$emoji, $_temp0, w tym twoja';
  }

  @override
  String reactionQuick(String emoji) {
    return 'Zareaguj $emoji';
  }

  @override
  String reactionRemove(String emoji) {
    return 'Usuń swoją reakcję $emoji';
  }

  @override
  String get packsShelfTitle => 'Paczki';

  @override
  String get packsShelfHelp =>
      'Boty, umiejętności i rutyny działające razem, dodawane jednym ruchem.';

  @override
  String get packReviewed => 'Sprawdzone';

  @override
  String get packNotReviewed => 'Niesprawdzone przez Casama';

  @override
  String packCountBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bota',
      many: '$count botów',
      few: '$count boty',
      one: '$count bot',
    );
    return '$_temp0';
  }

  @override
  String packCountSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count umiejętności',
      many: '$count umiejętności',
      few: '$count umiejętności',
      one: '$count umiejętność',
    );
    return '$_temp0';
  }

  @override
  String packCountRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rutyny',
      many: '$count rutyn',
      few: '$count rutyny',
      one: '$count rutyna',
    );
    return '$_temp0';
  }

  @override
  String packCountApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikacji',
      many: '$count aplikacji',
      few: '$count aplikacje',
      one: '$count aplikacja',
    );
    return '$_temp0';
  }

  @override
  String packCountLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stylu',
      many: '$count stylów',
      few: '$count style',
      one: '$count styl',
    );
    return '$_temp0';
  }

  @override
  String packCountTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count narzędzia',
      many: '$count narzędzi',
      few: '$count narzędzia',
      one: '$count narzędzie',
    );
    return '$_temp0';
  }

  @override
  String packCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String get packStarterSet => 'Zestaw startowy';

  @override
  String get packAddFromLink => 'Dodaj paczkę z linku';

  @override
  String get packAddFromLinkHelp =>
      'Wklej link z GitHuba do paczki i najpierw sprawdź, co dodaje.';

  @override
  String get packAddFromFile => 'Dodaj z pliku';

  @override
  String get packAddFromFileHelp => 'Wybierz plik .zip paczki.';

  @override
  String get packLinkLabel => 'Link GitHub';

  @override
  String get packFileUnreadable => 'Ten plik nie jest archiwum .zip paczki.';

  @override
  String get packFileTooBig => 'Ten plik jest za duży na paczkę.';

  @override
  String packSource(String where, String commit) {
    return '$where w wersji $commit';
  }

  @override
  String get packFromFile => 'Z pliku';

  @override
  String get packFromShare => 'Udostępniono tobie';

  @override
  String get packAlreadyHere => 'Ta przestrzeń robocza ma już tę paczkę.';

  @override
  String get packOpenInstalled => 'Zobacz zainstalowane paczki';

  @override
  String get packAdd => 'Dodaj paczkę';

  @override
  String packWizardTitle(String name) {
    return 'Dodaj: $name';
  }

  @override
  String get packWhatsInside => 'Co jest w środku';

  @override
  String get packWhatsInsideHelp => 'Odznacz wszystko, czego nie chcesz.';

  @override
  String get packSectionBots => 'Boty';

  @override
  String get packSectionSkills => 'Umiejętności';

  @override
  String get packSectionRoutines => 'Rutyny';

  @override
  String get packSectionApps => 'Aplikacje';

  @override
  String get packSectionLooks => 'Style';

  @override
  String get packSectionIncludes => 'Z galerii';

  @override
  String get packSectionTools => 'Narzędzia';

  @override
  String get packSkillRunsScripts => 'Uruchamia skrypty na komputerze bota';

  @override
  String get packSkillForWorkspace => 'Dla całej przestrzeni roboczej';

  @override
  String packRoutineRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Działa mniej więcej $count raza w tygodniu',
      many: 'Działa mniej więcej $count razy w tygodniu',
      few: 'Działa mniej więcej $count razy w tygodniu',
      one: 'Działa mniej więcej $count raz w tygodniu',
      zero: 'Działa od czasu do czasu',
    );
    return '$_temp0';
  }

  @override
  String packAppHost(String host) {
    return 'Komunikuje się z $host';
  }

  @override
  String packToolRemote(String url) {
    return 'Łączy się z $url';
  }

  @override
  String get packIncludeMissing => 'Nie znaleziono w galerii';

  @override
  String get packLookHelp =>
      'Po dodaniu możesz z niego korzystać na tym urządzeniu.';

  @override
  String get packNothingTicked =>
      'Zaznacz przynajmniej jeden element do dodania.';

  @override
  String get packQuestions => 'Kilka pytań';

  @override
  String get packQuestionsHelp => 'Paczka wpisuje je do swoich botów i rutyn.';

  @override
  String get packSecretsTitle => 'Klucze i ustawienia';

  @override
  String get packSecretsHelp => 'Narzędzia paczki potrzebują ich do działania.';

  @override
  String get packReachTitle => 'Do czego ma dostęp';

  @override
  String get packReachHelp =>
      'Określone przez Casama na podstawie plików paczki.';

  @override
  String get packReachRunsCode => 'Uruchamia kod';

  @override
  String get packReachComputer => 'Korzysta z komputera bota';

  @override
  String packReachHosts(String hosts) {
    return 'Komunikuje się z $hosts';
  }

  @override
  String get packReachNoHosts => 'Nie komunikuje się z innymi witrynami';

  @override
  String packReachSecrets(String names) {
    return 'Używa kluczy: $names';
  }

  @override
  String packReachRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Około $count zaplanowanego uruchomienia w tygodniu',
      many: 'Około $count zaplanowanych uruchomień w tygodniu',
      few: 'Około $count zaplanowane uruchomienia w tygodniu',
      one: 'Około $count zaplanowane uruchomienie w tygodniu',
      zero: 'Brak zaplanowanych uruchomień',
    );
    return '$_temp0';
  }

  @override
  String get packUnreviewedWarning =>
      'Casama nie sprawdzało tej paczki. Dodaj ją tylko wtedy, gdy ufasz jej źródłu. Jej rutyny są domyślnie wyłączone.';

  @override
  String get packPickBotTitle => 'Który bot ma to dostać?';

  @override
  String get packPickBotHelp =>
      'Ta paczka nie zawiera bota. Wybierz jednego dla jej rutyn i narzędzi.';

  @override
  String packDoneTitle(String name) {
    return 'Dodano $name';
  }

  @override
  String get packDoneHelp => 'Oto, co zostało dodane.';

  @override
  String get packPendingHelp =>
      'Poprosiliśmy administratora. Paczka zostanie dodana po zatwierdzeniu.';

  @override
  String get packStatusInstalled => 'Dodano';

  @override
  String get packStatusPending => 'Oczekiwanie na administratora';

  @override
  String get packStatusSkipped => 'Pominięto';

  @override
  String get packStatusFailed => 'Nie zadziałało';

  @override
  String get packStatusDevice => 'Na tym urządzeniu';

  @override
  String get packConnectTitle => 'Połącz jej aplikacje';

  @override
  String get packConnectHelp =>
      'Jej boty zadziałają w pełni po połączeniu tych aplikacji.';

  @override
  String get packLooksTitle => 'Użyć stylu na tym urządzeniu?';

  @override
  String get packUseLook => 'Użyj';

  @override
  String get packLookInUse => 'W użyciu';

  @override
  String get packInstalledTitle => 'Ta paczka już tu jest';

  @override
  String get packsInstalledTitle => 'Zainstalowane paczki';

  @override
  String get packsInstalledRow =>
      'Paczki dodane przez tę przestrzeń roboczą wraz z aktualizacjami';

  @override
  String get packsInstalledEmpty =>
      'Nie ma jeszcze żadnych paczek. Znajdź jedną na półce Paczki albo dodaj z linku.';

  @override
  String get packEditedBadge => 'Zmienione przez ciebie';

  @override
  String get packRemove => 'Usuń';

  @override
  String get packUpToDate => 'Ta paczka jest aktualna.';

  @override
  String get packCantCheck =>
      'Ta paczka pochodzi z pliku lub linku i nie może sprawdzać aktualizacji.';

  @override
  String packUpdateTitle(String name) {
    return 'Aktualizuj paczkę $name';
  }

  @override
  String packDiffAdded(String names) {
    return 'Nowe: $names';
  }

  @override
  String packDiffRemoved(String names) {
    return 'Usunięte: $names';
  }

  @override
  String packDiffChanged(String name) {
    return 'Zmienione: $name';
  }

  @override
  String packDiffHosts(String hosts) {
    return 'Nowe witryny, z którymi się komunikuje: $hosts';
  }

  @override
  String packDiffSecrets(String names) {
    return 'Nowe klucze, których potrzebuje: $names';
  }

  @override
  String packDiffSchedules(String names) {
    return 'Nowe harmonogramy: $names';
  }

  @override
  String packDiffRuns(String from, String to) {
    return 'Zaplanowane uruchomienia tygodniowo: $from → $to';
  }

  @override
  String get packDiffNone => 'Nic zauważalnego się nie zmieniło.';

  @override
  String get packEditedTitle => 'Elementy zmienione przez ciebie';

  @override
  String get packEditedHelp =>
      'Twoja wersja zostaje, dopóki jej nie przełączysz.';

  @override
  String get packTakeTheirs => 'Użyj wersji z paczki';

  @override
  String get packReachGrewTitle => 'Sięga dalej';

  @override
  String get packReachGrewHelp =>
      'Nowa wersja może sięgać dalej niż ta, którą masz.';

  @override
  String get packReachConfirm => 'Sprawdzone: wiem, do czego teraz ma dostęp';

  @override
  String packUpdated(String name) {
    return 'Zaktualizowano paczkę $name.';
  }

  @override
  String packRemoveTitle(String name) {
    return 'Usunąć paczkę $name?';
  }

  @override
  String get packRemoveBody =>
      'Jej narzędzia i klucze zostaną usunięte, a także umiejętności i rutyny bez twoich zmian. Połączenia aplikacji zostaną.';

  @override
  String get packRemoveBots => 'Usuń też boty utworzone przez tę paczkę';

  @override
  String packRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto paczkę. $count elementu zostało, bo ma twoje zmiany.',
      many: 'Usunięto paczkę. $count elementów zostało, bo mają twoje zmiany.',
      few: 'Usunięto paczkę. $count elementy zostały, bo mają twoje zmiany.',
      one: 'Usunięto paczkę. $count element został, bo ma twoje zmiany.',
      zero: 'Usunięto paczkę.',
    );
    return '$_temp0';
  }

  @override
  String get sharePackTitle => 'Udostępnij jako paczkę';

  @override
  String get sharePackRow => 'Spakuj boty i umiejętności dla kogoś innego';

  @override
  String get sharePackHelp =>
      'Klucze, czaty, zapisy w pamięci, sekcja O tobie i wybór modelu nigdy nie są dołączane.';

  @override
  String get sharePackBots => 'Boty';

  @override
  String get sharePackBotsHelp =>
      'Wybierz do 5. Każdy zabiera swoje instrukcje, umiejętności i rutyny.';

  @override
  String get sharePackSkills => 'Umiejętności przestrzeni roboczej';

  @override
  String get sharePackName => 'Nazwa';

  @override
  String get sharePackSummary => 'Jedno zdanie opisu';

  @override
  String get sharePackLook => 'Dołącz motyw tego urządzenia';

  @override
  String get sharePackCheck => 'Sprawdź i udostępnij';

  @override
  String get sharePackFindingsTitle => 'Niektóre linijki wyglądają jak klucze';

  @override
  String get sharePackFindingsHelp =>
      'Sprawdź je przed udostępnieniem. Wróć, żeby je poprawić, albo udostępnij, jeśli są bezpieczne.';

  @override
  String sharePackFinding(String path, int line, String what) {
    return '$path, wiersz $line: $what';
  }

  @override
  String get sharePackGoBack => 'Wróć';

  @override
  String get sharePackAnyway => 'Udostępnij mimo to';

  @override
  String get sharePackLinkTitle => 'Twój link do paczki';

  @override
  String sharePackLinkHelp(String date) {
    return 'Każdy zalogowany w Casama może go otworzyć do $date.';
  }

  @override
  String get sharePackShare => 'Udostępnij';

  @override
  String get sharePackSaveFile => 'Zapisz jako plik';

  @override
  String get sharePackLinkCopied => 'Skopiowano link.';

  @override
  String get sharePackStop => 'Zatrzymaj udostępnianie';

  @override
  String get sharePackStopped => 'Link przestał działać.';

  @override
  String pluginFromPack(String pack) {
    return 'Z paczki $pack';
  }

  @override
  String get pluginFromPackHelp =>
      'Aktualizuj lub usuwaj razem z paczką w Galeria → Zainstalowane paczki.';

  @override
  String get pluginSettings => 'Ustawienia';

  @override
  String get pluginEditSettings => 'Edytuj ustawienia';

  @override
  String get pluginSettingsSaved => 'Zapisano ustawienia.';

  @override
  String get galleryPolicyKeyHelp =>
      'Możesz też wpisać repozytorium (repo/właściciel:nazwa) albo paczkę (pack/nazwa).';

  @override
  String galleryPolicyUseKey(String key) {
    return 'Dodaj $key';
  }

  @override
  String galleryApprovalPack(String name) {
    return 'Paczka: $name';
  }

  @override
  String get reportPackShare => 'Zgłoś tę paczkę';

  @override
  String get appLock => 'Blokada aplikacji';

  @override
  String get appLockRow => 'Pytaj o odblokowanie Casama przy otwarciu';

  @override
  String get appLockHelp =>
      'Casama prosi o odblokowanie przy otwarciu i po dłuższej przerwie. Gdy jest włączona, twoje logowanie jest zapisane w pęku kluczy tego urządzenia.';

  @override
  String get appLockSwitch => 'Zablokuj Casama';

  @override
  String get appLockLocked => 'Casama jest zablokowana';

  @override
  String get appLockUnlock => 'Odblokuj';

  @override
  String get appLockUnlockWithPasskey => 'Odblokuj kluczem dostępu';

  @override
  String get appLockUnlockReason => 'Odblokuj Casama';

  @override
  String get appLockTurnOnReason => 'Włącz blokadę aplikacji';

  @override
  String get appLockConfirmReason => 'Potwierdź, że to ty';

  @override
  String get appLockConfirmTitle => 'Potwierdź, że to ty';

  @override
  String get approvalConfirmTitle => 'Zezwolić na to?';

  @override
  String get approvalConfirmBody =>
      'To prośba wysokiego ryzyka. Pozwolić botowi przejść dalej?';

  @override
  String get approvalConfirmAllow => 'Zezwól';

  @override
  String appLockUnlockWith(String method) {
    return 'Użyj metody: $method.';
  }

  @override
  String get appLockDeviceIos => 'Face ID, Touch ID lub kodu';

  @override
  String get appLockDeviceAndroid => 'odcisku palca, twarzy lub blokady ekranu';

  @override
  String get appLockDeviceMac => 'Touch ID lub hasła Maca';

  @override
  String get appLockDeviceWindows => 'Windows Hello';

  @override
  String get appLockDeviceOther => 'blokady ekranu tego urządzenia';

  @override
  String appLockMethodDevice(String method) {
    return 'Odblokowanie: $method';
  }

  @override
  String get appLockMethodPin => 'Odblokowanie 6-cyfrowym kodem PIN';

  @override
  String get appLockMethodPasskey => 'Odblokowanie kluczem dostępu';

  @override
  String get appLockPinHint => 'Wpisz kod PIN';

  @override
  String appLockPinWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Błędny PIN. Zostało $count próby.',
      many: 'Błędny PIN. Zostało $count prób.',
      few: 'Błędny PIN. Zostały $count próby.',
      one: 'Błędny PIN. Została $count próba.',
      zero: 'Błędny PIN.',
    );
    return '$_temp0';
  }

  @override
  String get appLockPinStopped =>
      'Za dużo błędnych kodów PIN. Wyloguj się, a potem zaloguj ponownie, żeby otworzyć Casama.';

  @override
  String get appLockFailed => 'Nie udało się. Spróbuj ponownie.';

  @override
  String get appLockUnavailable =>
      'To urządzenie nie może teraz odblokować Casama. Wyloguj się, a potem zaloguj ponownie, żeby wrócić.';

  @override
  String get appLockSignOutConfirm =>
      'Wylogowanie wyłącza blokadę aplikacji na tym urządzeniu. Zaloguj się ponownie, żeby otworzyć Casama.';

  @override
  String get appLockCallRinging =>
      'Dzwoni rozmowa głosowa. Odblokuj, żeby odebrać.';

  @override
  String get appLockRequiredTitle => 'Włącz blokadę aplikacji';

  @override
  String appLockRequiredBody(String workspace) {
    return 'Przestrzeń $workspace wymaga blokady aplikacji na każdym urządzeniu, na którym otwierasz Casama.';
  }

  @override
  String get appLockRequiredNoWay =>
      'Ta przeglądarka nie obsługuje kluczy dostępu z tym serwerem, więc nie może zablokować Casama. Otwórz Casama w aplikacji na telefonie lub komputerze.';

  @override
  String appLockRequiredBy(String workspace) {
    return 'Włączona. Wymaga tego $workspace';
  }

  @override
  String get appLockTurnOn => 'Włącz';

  @override
  String get appLockTurnedOn => 'Blokada aplikacji jest włączona';

  @override
  String get appLockNoWayHere =>
      'Ta przeglądarka nie obsługuje kluczy dostępu z tym serwerem, więc nie można tu zablokować Casama.';

  @override
  String get appLockNotChecked => 'Nie udało się potwierdzić, że to ty.';

  @override
  String get appLockPinSetupTitle => 'Wybierz kod PIN';

  @override
  String get appLockPinAgainTitle => 'Wpisz PIN ponownie';

  @override
  String get appLockPinSetupBody =>
      '6 cyfr. Będziesz go wpisywać przy otwieraniu Casama.';

  @override
  String get appLockPinNext => 'Dalej';

  @override
  String get appLockPinMismatch =>
      'Kody PIN się nie zgadzają. Wybierz kod jeszcze raz.';

  @override
  String get appLockPinNotSaved =>
      'Nie udało się zapisać kodu PIN na tym urządzeniu.';

  @override
  String get appLockPinChanged => 'Zmieniono kod PIN';

  @override
  String get appLockChangePin => 'Zmień kod PIN';

  @override
  String get appLockAfter => 'Blokuj po';

  @override
  String get appLockAfterHelp =>
      'Czas w tle, po zminimalizowaniu lub za innymi aplikacjami na komputerze.';

  @override
  String get appLockAfterImmediately => 'Natychmiast';

  @override
  String get appLockAfterOneMinute => '1 minuta';

  @override
  String get appLockAfterFiveMinutes => '5 minut';

  @override
  String get appLockAfterFifteenMinutes => '15 minut';

  @override
  String get appLockAfterOneHour => '1 godzina';

  @override
  String get appLockBlockScreenshots => 'Blokuj zrzuty ekranu';

  @override
  String get appLockBlockScreenshotsHelp =>
      'Zrzuty ekranu, nagrania ekranu i udostępnianie ekranu nie pokazują nic z Casama.';

  @override
  String get appLockLockNow => 'Zablokuj teraz';

  @override
  String get appLockPrivacySection => 'Więcej prywatności';

  @override
  String get appLockAskBeforeRisky => 'Potwierdzaj ryzykowne działania';

  @override
  String get appLockAskBeforeRiskyHelp =>
      'Odblokuj ponownie przed usunięciem konta, utworzeniem kluczy, zmianą rozliczeń, eksportem danych, zatwierdzaniem ryzykownych próśb i przejęciem komputera.';

  @override
  String get requireAppLock => 'Wymagaj blokady aplikacji';

  @override
  String get requireAppLockHelp =>
      'Członkowie muszą zablokować Casama na każdym urządzeniu przed otwarciem. W przeglądarce wymaga to klucza dostępu.';

  @override
  String get requireAppLockOwnFirst =>
      'Najpierw włącz blokadę aplikacji na tym urządzeniu.';

  @override
  String get permLocation => 'Lokalizacja';

  @override
  String get permLocationAlways => 'Lokalizacja w tle';

  @override
  String get permCamera => 'Aparat';

  @override
  String get permMicrophone => 'Mikrofon';

  @override
  String get permSpeech => 'Rozpoznawanie mowy';

  @override
  String get permPhotos => 'Zdjęcia';

  @override
  String get permContacts => 'Kontakty';

  @override
  String get permCalendar => 'Kalendarze';

  @override
  String get permHealth => 'Zdrowie';

  @override
  String get permNotifications => 'Powiadomienia';

  @override
  String get permNotificationAccess => 'Dostęp do powiadomień';

  @override
  String get permAccessibility => 'Dostępność';

  @override
  String get permScreenRecording => 'Nagrywanie ekranu';

  @override
  String get permAutomation => 'Automatyzacja';

  @override
  String get permFullDisk => 'Pełny dostęp do dysku';

  @override
  String get permSharedFolders => 'Foldery udostępnione';

  @override
  String get permLocalTools => 'Narzędzia lokalne';

  @override
  String get cardPermissions => 'Uprawnienia';

  @override
  String permissionsTitle(String device) {
    return 'Włącz te uprawnienia na: $device';
  }

  @override
  String get permStateOn => 'Wł.';

  @override
  String get permStateOff => 'Wył.';

  @override
  String get permStateNotAsked => 'Jeszcze nie pytano';

  @override
  String get permStateLimited => 'Ograniczone';

  @override
  String get permStateUnknown => 'Nieznane';

  @override
  String get permStateUnavailable => 'Niedostępne na tym urządzeniu';

  @override
  String get permStateUpdate => 'Zaktualizuj Casama, żeby włączyć to tutaj';

  @override
  String get permTurnOn => 'Włącz';

  @override
  String get permOpenSettings => 'Otwórz ustawienia';

  @override
  String get permOpenHealth => 'Otwórz Zdrowie';

  @override
  String get permHealthIosHow =>
      'W aplikacji Zdrowie naciśnij swoje zdjęcie, potem Aplikacje, a następnie Casama i włącz to, co boty mogą odczytywać.';

  @override
  String get permChoose => 'Wybierz';

  @override
  String get permRestart => 'Uruchom ponownie Casama';

  @override
  String get permRestartToFinish => 'Uruchom ponownie Casama, żeby dokończyć';

  @override
  String permOpenedOn(String device) {
    return 'Otwarto na: $device';
  }

  @override
  String permSentTo(String device) {
    return 'Wysłano na $device: naciśnij tamtejsze powiadomienie';
  }

  @override
  String permOffline(String device) {
    return '$device jest offline';
  }

  @override
  String permRestarting(String device) {
    return 'Ponowne uruchamianie Casama na: $device';
  }

  @override
  String permOnlyOwner(String device) {
    return 'Tylko właściciel urządzenia $device może to włączyć';
  }

  @override
  String get permNotNowLine => 'Nie teraz';

  @override
  String get permContinue => 'Dalej';

  @override
  String get permContinueMessage => 'Są już włączone, działaj dalej.';

  @override
  String get permContinuedLine => 'Włączono';

  @override
  String get permissionsScreenTitle => 'Uprawnienia';

  @override
  String get permissionsScreenHelp =>
      'Z czego boty mogą korzystać na tym urządzeniu. O nic nie pytamy, dopóki nie naciśniesz.';

  @override
  String get permissionsRowHelp =>
      'Lokalizacja, ekran, mikrofon i inne funkcje na tym urządzeniu';

  @override
  String permOtherDevice(String device) {
    return 'To dotyczyło urządzenia $device. Otwórz tam Casama, żeby to włączyć.';
  }

  @override
  String get permAnotherDevice => 'inne urządzenie';

  @override
  String get permissionsNone => 'Nie ma tu nic do włączenia.';

  @override
  String get widgetNeedsYou => 'Czeka na ciebie';

  @override
  String get widgetAllClear => 'Wszystko załatwione';

  @override
  String get widgetAllow => 'Zezwól';

  @override
  String get widgetDeny => 'Odmów';

  @override
  String get widgetReview => 'Sprawdź';

  @override
  String get widgetOpen => 'Otwórz';

  @override
  String get widgetDoIt => 'Zrób to';

  @override
  String get widgetRunNow => 'Uruchom teraz';

  @override
  String get widgetStarted => 'Uruchomiono';

  @override
  String get widgetStop => 'Zatrzymaj';

  @override
  String get widgetAsk => 'Zapytaj';

  @override
  String widgetAskBot(String bot) {
    return 'Zapytaj: $bot';
  }

  @override
  String get widgetTalk => 'Rozmowa';

  @override
  String get widgetTry => 'Wypróbuj';

  @override
  String get widgetUpNext => 'Wkrótce';

  @override
  String get widgetNoRoutines => 'Brak rutyn';

  @override
  String get widgetWorking => 'Pracuje';

  @override
  String get widgetWaiting => 'Czeka na ciebie';

  @override
  String get widgetIdle => 'Bezczynny';

  @override
  String widgetRepliedAt(String time) {
    return 'Odpowiedź: $time';
  }

  @override
  String get widgetBrief => 'Podsumowanie';

  @override
  String widgetBriefAt(String time) {
    return 'Podsumowanie o $time';
  }

  @override
  String get widgetNoBrief => 'Brak podsumowania';

  @override
  String get widgetToday => 'Dzisiaj';

  @override
  String get widgetCredits => 'Kredyty';

  @override
  String widgetCreditsLeft(String amount) {
    return 'Zostało $amount';
  }

  @override
  String widgetSpentToday(String amount) {
    return '$amount dzisiaj';
  }

  @override
  String widgetUsedPct(String n) {
    return 'Wykorzystano $n%';
  }

  @override
  String widgetResetsAt(String time) {
    return 'Odnowienie o $time';
  }

  @override
  String get widgetFinished => 'Ukończono';

  @override
  String get widgetLibrary => 'Biblioteka';

  @override
  String get widgetNoCreations => 'Nic jeszcze nie powstało';

  @override
  String get widgetTasks => 'Zadania';

  @override
  String get widgetTodo => 'Do zrobienia';

  @override
  String get widgetInProgress => 'W trakcie';

  @override
  String get widgetInReview => 'Do sprawdzenia';

  @override
  String get widgetBlocked => 'Zablokowane';

  @override
  String get widgetSignIn => 'Otwórz Casama, żeby się zalogować';

  @override
  String get widgetNoBots => 'Poznaj swojego pierwszego bota';

  @override
  String widgetAsOf(String time) {
    return 'stan na $time';
  }

  @override
  String get widgetUpdateServer =>
      'Zaktualizuj swój serwer Casama, żeby używać tego widżetu';

  @override
  String widgetNeedsOkFrom(String bot) {
    return '$bot potrzebuje twojej zgody';
  }

  @override
  String widgetSuggests(String bot) {
    return '$bot sugeruje';
  }

  @override
  String widgetTakeOver(String bot) {
    return '$bot prosi o przejęcie kontroli';
  }

  @override
  String widgetNextBrief(String time) {
    return 'Następne podsumowanie: $time';
  }

  @override
  String get widgetNothingNext => 'Nic nie zaplanowano';

  @override
  String get widgetsTitle => 'Widżety';

  @override
  String get widgetsRow => 'Twoje boty na ekranie głównym i ekranie blokady';

  @override
  String get widgetsIntro =>
      'Widżety pokazują, co robią twoje boty i co czeka na ciebie, bez otwierania Casama.';

  @override
  String get widgetNameBot => 'Bot';

  @override
  String get widgetNameRoutines => 'Rutyny';

  @override
  String get widgetDescNeedsYou => 'Sprawdź, które boty czekają na ciebie';

  @override
  String get widgetDescBot => 'Zobacz, co robi jeden bot';

  @override
  String get widgetDescAsk =>
      'Zapytaj lub porozmawiaj z botem jednym naciśnięciem';

  @override
  String get widgetDescRoutines =>
      'Zobacz, co działa wkrótce, i uruchom od razu';

  @override
  String get widgetDescToday => 'Zobacz cały dzień na jednym dużym widżecie';

  @override
  String get widgetDescBrief => 'Przeczytaj poranne podsumowanie';

  @override
  String get widgetDescLibrary => 'Zobacz, co ostatnio stworzyły boty';

  @override
  String get widgetDescTasks => 'Sprawdź stan tablicy zadań';

  @override
  String get widgetDescCredits => 'Miej oko na swoje kredyty';

  @override
  String get widgetsAddToHome => 'Dodaj do ekranu głównego';

  @override
  String get widgetsPinUnsupported =>
      'Twój ekran główny nie obsługuje dodawania widżetów stąd. Przytrzymaj puste miejsce na ekranie głównym, naciśnij Widżety i wybierz Casama.';

  @override
  String get widgetsHowToAdd => 'Jak dodać';

  @override
  String get widgetsHowToIos =>
      'Przytrzymaj puste miejsce na ekranie głównym, naciśnij Edycja, potem Dodaj widżet i wybierz Casama.';

  @override
  String get widgetsHowToMac =>
      'Kliknij datę i godzinę na pasku menu, potem Edytuj widżety i wybierz Casama. Albo kliknij prawym przyciskiem biurko i wybierz Edytuj widżety.';

  @override
  String get widgetsLockScreen => 'Ekran blokady i narzędzia sterowania';

  @override
  String get widgetsLockScreenHelp =>
      'Przytrzymaj ekran blokady, naciśnij Dostosuj, potem Ekran blokady i naciśnij miejsce pod zegarem, żeby dodać widżet Czeka na ciebie, Wkrótce, Bot albo Kredyty. Prośby pozostają ukryte do czasu odblokowania.';

  @override
  String get widgetsControlsHelp =>
      'Otwórz Centrum sterowania, przytrzymaj tło, naciśnij Dodaj narzędzie i wybierz Zapytaj Casama, Porozmawiaj z botem albo Uruchom rutynę. Pasują też do rogów ekranu blokady i przycisku czynności.';

  @override
  String get widgetsShowDetails => 'Pokazuj szczegóły w widżetach';

  @override
  String get widgetsShowDetailsHelp =>
      'Gdy blokada aplikacji jest włączona, widżety pokazują tylko liczby i nazwy botów, a ich przyciski otwierają Casama. Włącz to, żeby pokazywać też prośby, wiadomości i nazwy rutyn.';

  @override
  String get widgetsShowDetailsNoLock =>
      'Ma znaczenie tylko przy włączonej blokadzie aplikacji. Bez niej widżety pokazują szczegóły.';

  @override
  String widgetsShowDetailsRequired(String workspace) {
    return 'Przestrzeń $workspace wymaga blokady aplikacji, więc widżety ukrywają szczegóły.';
  }

  @override
  String get widgetsPinBot => 'Przypnij bota do ekranu głównego';

  @override
  String get widgetsPinBotHelp =>
      'Umieszcza bota na ekranie głównym jako osobną ikonę. Naciśnij ją, żeby porozmawiać.';

  @override
  String get widgetsPin => 'Przypnij';

  @override
  String get widgetNudgeNeedsYou =>
      'Odpowiadaj na prośby z ekranu głównego dzięki widżetowi Czeka na ciebie.';

  @override
  String get widgetNudgeRoutines =>
      'Uruchamiaj rutyny z ekranu głównego dzięki widżetowi Rutyny.';

  @override
  String get widgetNameCanvas => 'Tablica';

  @override
  String get widgetDescCanvas =>
      'Pokazuje to, co umieszczą tam boty – np. cytat dnia albo odliczanie';

  @override
  String get canvasEmpty => 'Poproś bota, żeby coś tu umieścił';

  @override
  String get canvasTry => 'Spróbuj: umieść cytat dnia na ekranie blokady';

  @override
  String get canvasAutomatic => 'Automatycznie';

  @override
  String canvasIn(String time) {
    return 'za $time';
  }

  @override
  String canvasSince(String time) {
    return '$time temu';
  }

  @override
  String get canvasNow => 'Teraz';

  @override
  String canvasLeft(String n) {
    return 'Zostało $n';
  }

  @override
  String get canvasLeftUnit => 'zostało';

  @override
  String canvasDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dnia',
      many: 'dni',
      few: 'dni',
      one: 'dzień',
    );
    return '$_temp0';
  }

  @override
  String get canvasCardLabel => 'Widżety';

  @override
  String canvasPreviewAsk(String bot) {
    return '$bot chce pokazać to na twoich widżetach';
  }

  @override
  String canvasPreviewAskHelp(String bot) {
    return 'Gdy wyrazisz zgodę, $bot może je zmieniać bez pytania. Możesz to zatrzymać w każdej chwili w Ustawienia → Widżety.';
  }

  @override
  String canvasPreviewSet(String bot) {
    return 'Bot $bot umieścił to na twoich widżetach';
  }

  @override
  String get canvasShow => 'Pokazuj na moich widżetach';

  @override
  String get canvasShowing => 'Widoczne na twoich widżetach';

  @override
  String canvasNotShown(String bot) {
    return 'Nie pokazano. $bot może zapytać ponownie innego dnia.';
  }

  @override
  String get canvasGone => 'Nie jest już na twoich widżetach';

  @override
  String get canvasNotPlaced => 'Dodaj widżet Tablica, żeby to zobaczyć.';

  @override
  String get canvasHowToIos =>
      'Przytrzymaj ekran główny lub ekran blokady, naciśnij Edycja, potem Dodaj widżet i wybierz Casama, a następnie Tablica.';

  @override
  String get canvasHowToMac =>
      'Kliknij prawym przyciskiem biurko, wybierz Edytuj widżety i wybierz Casama, a następnie Tablica.';

  @override
  String get canvasHowToElsewhere =>
      'Dodaj widżet Tablica aplikacji Casama na telefonie lub Macu, żeby zobaczyć go tam.';

  @override
  String get canvasAdded => 'Dodano widżet Tablica';

  @override
  String get canvasLockScreen => 'Na ekranie blokady';

  @override
  String get widgetsFromBots => 'Od twoich botów';

  @override
  String get widgetsFromBotsEmpty =>
      'Jeszcze nic. Poproś bota na przykład: „Umieść cytat dnia na ekranie blokady”.';

  @override
  String canvasSetAt(String time) {
    return 'Ustawiono $time';
  }

  @override
  String canvasOnDevices(String devices) {
    return 'Widoczne na: $devices';
  }

  @override
  String get canvasNoWidget => 'Nie dodano jeszcze widżetu Tablica';

  @override
  String get canvasPausedLine => 'Wstrzymana';

  @override
  String get canvasWaitingLine => 'Czeka na twoje tak';

  @override
  String get canvasHideLocked => 'Ukryj na zablokowanym telefonie';

  @override
  String get canvasPause => 'Wstrzymaj';

  @override
  String get canvasResume => 'Wznów';

  @override
  String get canvasClear => 'Wyczyść';

  @override
  String canvasClearTitle(String name) {
    return 'Wyczyścić tablicę $name?';
  }

  @override
  String canvasClearMessage(String bot) {
    return 'Zniknie z twoich widżetów. $bot może umieścić tam coś ponownie.';
  }

  @override
  String get canvasAllowedBots => 'Boty na twoich widżetach';

  @override
  String get canvasMayShow => 'Może pokazywać rzeczy na twoich widżetach';

  @override
  String canvasStopTitle(String bot) {
    return 'Zatrzymać bota $bot?';
  }

  @override
  String canvasStopMessage(String bot) {
    return 'To, co $bot pokazuje na twoich widżetach, zostanie wyczyszczone i musi zapytać ponownie.';
  }

  @override
  String get canvasStop => 'Zatrzymaj';

  @override
  String get canvasDeviceIos => 'iPhone';

  @override
  String get canvasDeviceAndroid => 'Telefon z Androidem';

  @override
  String get canvasDeviceMac => 'Mac';

  @override
  String get widgetNudgeAction => 'Pokaż';

  @override
  String get widgetLowRisk => 'Niskie ryzyko';

  @override
  String get widgetThisMonth => 'Ten miesiąc';

  @override
  String get watchNow => 'Teraz';

  @override
  String get watchAsk => 'Zapytaj';

  @override
  String watchAskBot(String bot) {
    return 'Zapytaj: $bot';
  }

  @override
  String get watchBots => 'Boty';

  @override
  String get watchUpNext => 'Wkrótce';

  @override
  String get watchBrief => 'Podsumowanie';

  @override
  String get watchSettings => 'Ustawienia';

  @override
  String get watchChat => 'Czat';

  @override
  String get watchTalk => 'Rozmowa';

  @override
  String get watchCredits => 'Kredyty';

  @override
  String get watchNeedsYou => 'Wymaga uwagi';

  @override
  String get watchNeedsYouOne => '1 czeka na ciebie';

  @override
  String watchNeedsYouMany(String count) {
    return 'Czeka na ciebie: $count';
  }

  @override
  String get watchNeedsOk => 'Wymaga zgody';

  @override
  String watchNeedsOkFrom(String bot) {
    return '$bot wymaga zgody';
  }

  @override
  String watchSuggests(String bot) {
    return '$bot sugeruje';
  }

  @override
  String get watchTakeOver => 'Prosi o przejęcie kontroli';

  @override
  String get watchAllClear => 'Wszystko załatwione';

  @override
  String get watchNothingWaiting => 'Nic nie czeka';

  @override
  String get watchAllow => 'Zezwól';

  @override
  String get watchDeny => 'Odmów';

  @override
  String get watchHoldToAllow => 'Przytrzymaj, żeby zezwolić';

  @override
  String get watchHoldHint => 'Zezwolić? Naciśnij dwukrotnie, żeby zezwolić.';

  @override
  String get watchReview => 'Sprawdź';

  @override
  String get watchReviewOnIphone => 'Sprawdź na telefonie iPhone';

  @override
  String get watchReviewOnPhone => 'Sprawdź na telefonie';

  @override
  String get watchWhyHighRisk => 'Wysokie ryzyko: odpowiedz na telefonie';

  @override
  String get watchWhyPayment => 'Na płatności odpowiada się na telefonie';

  @override
  String get watchWhySetting => 'Twoje ustawienia zostawiają to na telefonie';

  @override
  String get watchWhyWorkspace =>
      'Twoja przestrzeń robocza zostawia to na telefonie';

  @override
  String get watchWhyNotYours =>
      'Zezwolić może tylko osoba, która rozpoczęła ten czat';

  @override
  String get watchHighRisk => 'Wysokie ryzyko';

  @override
  String get watchMediumRisk => 'Średnie ryzyko';

  @override
  String get watchLowRisk => 'Niskie ryzyko';

  @override
  String get watchAllowed => 'Zezwolono';

  @override
  String get watchDenied => 'Odmówiono';

  @override
  String get watchDone => 'Gotowe';

  @override
  String get watchAlreadyAnswered => 'Już odpowiedziano';

  @override
  String get watchLockToAllow => 'Ustaw kod na zegarku, żeby z niego zezwalać';

  @override
  String get watchDoIt => 'Zrób to';

  @override
  String get watchNotNow => 'Nie teraz';

  @override
  String get watchOpenOnIphone => 'Otwórz na telefonie iPhone';

  @override
  String get watchOpenOnPhone => 'Otwórz na telefonie';

  @override
  String get watchSentToPhone => 'Wysłano na telefon';

  @override
  String get watchWorking => 'Pracuje';

  @override
  String watchIsWorking(String bot) {
    return '$bot pracuje';
  }

  @override
  String get watchWaitingForYou => 'Czeka na ciebie';

  @override
  String watchRepliedAt(String time) {
    return 'Odpowiedź: $time';
  }

  @override
  String get watchIdle => 'Bezczynny';

  @override
  String get watchOff => 'Wył.';

  @override
  String watchStepCount(String count) {
    return 'Krok $count';
  }

  @override
  String get watchStop => 'Zatrzymaj';

  @override
  String get watchStopped => 'Zatrzymano';

  @override
  String get watchFinished => 'Zakończono';

  @override
  String get watchProblem => 'Zatrzymano z problemem';

  @override
  String get watchCouldntFinish => 'Nie udało się dokończyć';

  @override
  String get watchListening => 'Słucham…';

  @override
  String get watchTapToStop => 'Naciśnij, żeby zatrzymać';

  @override
  String get watchTypeInstead => 'Wpisz zamiast mówić';

  @override
  String get watchSending => 'Wysyłanie…';

  @override
  String get watchHeard => 'Usłyszano';

  @override
  String get watchUndo => 'Cofnij';

  @override
  String get watchKeptOffline => 'Zapisano. Wyśle się po powrocie online';

  @override
  String watchKeptOld(String time) {
    return 'Wysłać pytanie z $time?';
  }

  @override
  String get watchSend => 'Wyślij';

  @override
  String get watchDiscard => 'Odrzuć';

  @override
  String get watchMicDenied =>
      'Włącz mikrofon w Ustawieniach, żeby pytać głosem';

  @override
  String get watchNoDictation =>
      'Ten serwer nie ma usługi głosowej. Użyj Wpisz';

  @override
  String get watchDidntCatch => 'Nie udało się zrozumieć. Spróbuj ponownie';

  @override
  String get watchReply => 'Odpowiedz';

  @override
  String get watchReadAloud => 'Czytaj na głos';

  @override
  String get watchStopReading => 'Zatrzymaj czytanie';

  @override
  String get watchContinuesOnIphone => 'Ciąg dalszy na telefonie iPhone';

  @override
  String get watchContinuesOnPhone => 'Ciąg dalszy na telefonie';

  @override
  String get watchReplyReady => 'Odpowiedź gotowa';

  @override
  String get watchYou => 'Ty';

  @override
  String get watchQuickYes => 'Tak';

  @override
  String get watchQuickNo => 'Nie';

  @override
  String get watchQuickTellMore => 'Powiedz więcej';

  @override
  String get watchQuickNotNow => 'Nie teraz';

  @override
  String get watchRunNow => 'Uruchom teraz';

  @override
  String get watchStarted => 'Uruchomiono';

  @override
  String watchInMinutes(String minutes) {
    return 'za $minutes min';
  }

  @override
  String get watchNoRoutines => 'Brak rutyn';

  @override
  String watchBriefAt(String time) {
    return 'Podsumowanie o $time';
  }

  @override
  String watchBriefTomorrow(String time) {
    return 'Podsumowanie jutro o $time';
  }

  @override
  String get watchNoBrief => 'Nie ustawiono podsumowania';

  @override
  String get watchNoBots => 'Brak botów. Utwórz pierwszego na telefonie';

  @override
  String get watchSigningIn => 'Logowanie';

  @override
  String watchSignedInAs(String name) {
    return 'Zalogowano: $name';
  }

  @override
  String get watchOpenPhoneToFinishIphone =>
      'Otwórz Casama na telefonie iPhone, żeby dokończyć';

  @override
  String get watchOpenPhoneToFinish =>
      'Otwórz Casama na telefonie, żeby dokończyć';

  @override
  String get watchUseCode => 'Zaloguj się kodem';

  @override
  String get watchCodeHelp =>
      'Wpisz go w Casama na telefonie lub komputerze: Ustawienia → Zegarek';

  @override
  String get watchNewCode => 'Nowy kod';

  @override
  String get watchSignedOut => 'Zegarek jest wylogowany';

  @override
  String get watchOpenToSignIn => 'Otwórz Casama, żeby się zalogować';

  @override
  String watchAsOf(String time) {
    return 'stan na $time';
  }

  @override
  String get watchOffline => 'Offline';

  @override
  String get watchCouldntReach => 'Brak połączenia z Casama';

  @override
  String get watchTryAgain => 'Spróbuj ponownie';

  @override
  String get watchServerTooOld =>
      'Zaktualizuj swój serwer Casama, żeby używać zegarka';

  @override
  String get watchOutOfCredits => 'Brak kredytów';

  @override
  String get watchDailyLimitReached => 'Osiągnięto limit dzienny';

  @override
  String get watchPlanLimitReached => 'Osiągnięto limit planu';

  @override
  String get watchTalkOnPhone => 'Rozpoczynanie rozmowy na telefonie';

  @override
  String get watchSignOut => 'Wyloguj się z tego zegarka';

  @override
  String get watchHideDetails => 'Ukryj szczegóły przy opuszczonym nadgarstku';

  @override
  String get watchReadRepliesAloud => 'Czytaj odpowiedzi na głos';

  @override
  String get watchAskUses => 'Bot dla Zapytaj';

  @override
  String get watchWorkspace => 'Przestrzeń robocza';

  @override
  String get watchSignedInAsLabel => 'Zalogowano jako';

  @override
  String get watchCompNeedsYou => 'Wymaga uwagi';

  @override
  String get watchCompAsk => 'Zapytaj bota';

  @override
  String get watchCompBot => 'Bot';

  @override
  String get watchCompUpNext => 'Wkrótce';

  @override
  String get watchCompCasama => 'Casama';

  @override
  String get watchCompDescNeedsYou => 'Ile próśb czeka oraz pierwsza z nich';

  @override
  String get watchCompDescAsk => 'Zapytaj bota głosem jednym naciśnięciem';

  @override
  String get watchCompDescBot => 'Status bota i nad czym teraz pracuje';

  @override
  String get watchCompDescUpNext => 'Następna rutyna i kiedy ruszy';

  @override
  String get watchCompDescCredits => 'Kredyty zużyte w tym okresie';

  @override
  String get watchNeedYouShort => 'czeka';

  @override
  String get watchControlAsk => 'Zapytaj Casama';

  @override
  String get watchControlTalk => 'Porozmawiaj z botem';

  @override
  String get watchControlRun => 'Uruchom rutynę';

  @override
  String watchSiriNeeds(String count, String text) {
    return 'Czeka na ciebie: $count. Pierwsze: $text';
  }

  @override
  String get watchPhoneTitle => 'Zegarek';

  @override
  String get watchPhoneIntro =>
      'Odpowiadaj botom, pytaj głosem i sprawdzaj, kto pracuje, prosto z nadgarstka.';

  @override
  String get watchPhoneWatches => 'Zalogowane zegarki';

  @override
  String get watchPhoneNone =>
      'Nie zalogowano jeszcze żadnego zegarka. Otwórz Casama na zegarku, a zaloguje się sam.';

  @override
  String watchPhoneLastUsed(String time) {
    return 'Ostatnio użyto $time';
  }

  @override
  String get watchPhoneNeverUsed => 'Jeszcze nieużywany';

  @override
  String get watchPhoneRemove => 'Usuń';

  @override
  String watchPhoneRemoveTitle(String name) {
    return 'Usunąć zegarek $name?';
  }

  @override
  String get watchPhoneRemoveBody =>
      'Wyloguje się od razu. Możesz go zalogować ponownie później.';

  @override
  String get watchPhoneUseCode => 'Zaloguj zegarek kodem';

  @override
  String get watchPhoneCodeHint => 'Kod z zegarka';

  @override
  String watchPhoneCodeAsk(String name) {
    return 'Zalogować $name?';
  }

  @override
  String watchPhoneCodeAskBody(String workspace) {
    return 'Zostanie zalogowany w przestrzeni $workspace na twoje konto. Zezwalaj tylko na kod widoczny na własnym zegarku.';
  }

  @override
  String get watchPhoneCodeAllow => 'Zaloguj';

  @override
  String get watchPhoneCodeWrong =>
      'Ten kod nie zadziałał. Sprawdź go na zegarku';

  @override
  String get watchPhoneCodeTaken =>
      'Ten zegarek jest nadal zalogowany na innym koncie. Usuń go tam w Ustawienia → Zegarek, a potem wygeneruj nowy kod';

  @override
  String watchPhoneElsewhere(String workspace) {
    return 'Zalogowany w: $workspace';
  }

  @override
  String get watchPhoneElsewhereUnknown =>
      'Zalogowany w innej przestrzeni roboczej';

  @override
  String watchPhoneSignedIn(String name) {
    return 'Zalogowano: $name';
  }

  @override
  String get watchPhoneAllowTitle => 'Zezwalanie z zegarka';

  @override
  String get watchPhoneAllowMedium => 'Niskie i średnie ryzyko';

  @override
  String get watchPhoneAllowMediumBody =>
      'Niskie ryzyko jednym naciśnięciem, średnie po przytrzymaniu. Wysokie ryzyko i płatności zawsze wymagają telefonu.';

  @override
  String get watchPhoneAllowLow => 'Tylko niskie ryzyko';

  @override
  String get watchPhoneAllowNone => 'Nigdy';

  @override
  String get watchPhoneDetails => 'Pokazuj szczegóły na zegarku';

  @override
  String get watchPhoneDetailsBody =>
      'Wyłączone: zegarek pokazuje liczby i nazwy botów, ale nie treść wiadomości.';

  @override
  String get watchPhoneQuickReplies => 'Szybkie odpowiedzi';

  @override
  String get watchPhoneQuickRepliesBody =>
      'Krótkie odpowiedzi do wysłania z powiadomienia. Do sześciu.';

  @override
  String get watchPhoneQuickAdd => 'Dodaj szybką odpowiedź';

  @override
  String get watchPhoneQuickReset => 'Przywróć wbudowane odpowiedzi';

  @override
  String get watchPhoneHowTo => 'Dodaj Casama do tarczy zegarka';

  @override
  String get watchPhoneHowToApple =>
      'Dotknij i przytrzymaj tarczę zegarka, stuknij Edytuj, a potem wybierz Casama jako komplikację. Przekręć Digital Crown na tarczy, żeby znaleźć Casama w Inteligentnym stosie.';

  @override
  String get watchPhoneHowToWear =>
      'Przytrzymaj tarczę zegarka, żeby dodać komplikację Casama. Przesuń palcem w lewo od tarczy i naciśnij +, żeby dodać kafelek Casama.';

  @override
  String watchPhoneSigningInBanner(String name) {
    return 'Logowanie: $name…';
  }

  @override
  String get watchPhoneLockAsk => 'Zalogować zegarek?';

  @override
  String get watchPhoneNudge =>
      'Casama jest też na zegarku. Odpowiadaj botom z nadgarstka.';

  @override
  String get watchPhoneHandoffTitle => 'Z zegarka';

  @override
  String get watchPhoneRow => 'Twoje boty na zegarku Apple Watch lub Wear OS';

  @override
  String get watchPhoneAllowLowBody =>
      'Niskie ryzyko jednym naciśnięciem. Wszystko inne wymaga telefonu.';

  @override
  String get watchPhoneAllowNoneBody =>
      'Zegarek może tylko odmawiać. Zezwalaj na telefonie.';

  @override
  String get watchPhoneDetailsLockOff =>
      'Wyłączone, bo włączono blokadę aplikacji – zegarek nie pokazuje słów z czatów. Włącz to, żeby je widzieć.';

  @override
  String get watchPhoneQuickHint => 'Krótka odpowiedź';

  @override
  String get watchPhoneQuickTooLong => 'Do 40 znaków';

  @override
  String get watchPhoneQuickMoveUp => 'Przesuń w górę';

  @override
  String get watchPhoneQuickMoveDown => 'Przesuń w dół';

  @override
  String get watchPhoneQuickDelete => 'Usuń tę odpowiedź';

  @override
  String get watchPhoneCodeBody =>
      'Na zegarku otwórz Casama i wybierz Zaloguj się kodem.';

  @override
  String get watchPhoneAppleWatch => 'Apple Watch';

  @override
  String get watchPhoneWearOs => 'Wear OS';

  @override
  String get watchCompDescWorking => 'Kto pracuje i nad czym';

  @override
  String get watchCompDescBrief => 'Dzisiejsze poranne podsumowanie';

  @override
  String get watchCodeWaiting => 'Oczekiwanie na kod…';

  @override
  String watchCodeA11y(String code) {
    return 'Kod logowania $code';
  }

  @override
  String get watchChooseBot => 'Wybierz bota';

  @override
  String get watchChannelRequests => 'Prośby';

  @override
  String get watchChannelReplies => 'Odpowiedzi';

  @override
  String get watchChannelRuns => 'Pracujące boty';

  @override
  String get watchChannelOther => 'Inne';

  @override
  String get watchOtherWorkspace =>
      'To dotyczy innej przestrzeni roboczej. Odpowiedz na telefonie';

  @override
  String get watchReplySent => 'Wysłano';

  @override
  String get watchReplyNotSent => 'Nie udało się wysłać odpowiedzi';

  @override
  String watchAskDropped(String time) {
    return 'Nie udało się wysłać pytania z $time';
  }

  @override
  String get watchNeedsHttps =>
      'Zegarek może łączyć się z serwerem tylko przez https albo w sieci domowej';

  @override
  String get watchSignIn => 'Zaloguj się';

  @override
  String get watchNotOnWatch =>
      'Ten zegarek nie może na to odpowiedzieć. Otwórz to na telefonie';

  @override
  String watchMoreOnPhone(String count) {
    return 'Więcej na telefonie: $count';
  }

  @override
  String get watchShareCrashReports => 'Udostępniaj raporty o awariach';

  @override
  String get showList => 'Pokaż listę';

  @override
  String get hideList => 'Ukryj listę';

  @override
  String get panePickLibrary =>
      'Wybierz coś z Biblioteki, żeby zobaczyć to tutaj.';

  @override
  String get panePickSetting => 'Wybierz ustawienie, żeby zobaczyć je tutaj.';

  @override
  String get trackpad => 'Gładzik';

  @override
  String get trackpadHint =>
      'Jeden palec przesuwa kursor, dwa przewijają, stuknięcie klika.';

  @override
  String get trackpadTakeControl => 'Przejmij kontrolę, żeby użyć gładzika.';

  @override
  String get foldScreenTitle => 'Składany ekran';

  @override
  String get foldRowHelp => 'Co Casama widzi z ekranów tego urządzenia';

  @override
  String get foldScreenHelp =>
      'Jak urządzenie jest trzymane i gdzie znajduje się zgięcie według Casama. Otwórz, zamknij lub złóż urządzenie, a liczby się zmienią. Skopiuj je, jeśli układ wygląda źle.';

  @override
  String get foldPose => 'Ułożenie';

  @override
  String get foldWindow => 'Okno';

  @override
  String get foldInsets => 'Bezpieczny obszar';

  @override
  String get foldStrip => 'Pasek boczny';

  @override
  String get foldFold => 'Zgięcie';

  @override
  String get foldHinge => 'Zawias';

  @override
  String get foldSystemSays => 'Co zgłasza system';

  @override
  String get inviteGateLine =>
      'Casama Cloud działa na razie tylko na zaproszenia.';

  @override
  String get inviteGateSelfHost =>
      'Uruchomienie Casama na własnym serwerze jest otwarte dla każdego.';

  @override
  String get joinTheWaitlist => 'Dołącz do listy oczekujących';

  @override
  String get iHaveAnInvite => 'Mam zaproszenie';

  @override
  String get waitlistSubtitle =>
      'Wpuszczamy po kilka osób naraz. Gdy nadejdzie twoja kolej, dostaniesz jednego e-maila.';

  @override
  String get waitlistNote => 'Co najpierw zlecisz botowi?';

  @override
  String get waitlistNoteHint => 'Opcjonalnie';

  @override
  String get waitlistSelfHosting => 'Uruchamiam Casama na własnym serwerze';

  @override
  String get waitlistNewsletter =>
      'Wysyłajcie mi też miesięczny e-mail od Casama (najwyżej raz w miesiącu)';

  @override
  String get waitlistAppleRelay =>
      'To prywatny adres utworzony przez Apple dla ciebie. Zachowaj go, jeśli będziesz logować się przez Apple; Apple przekazuje nasze e-maile na twoją skrzynkę odbiorczą.';

  @override
  String get waitlistJoinedTitle => 'Jesteś na liście.';

  @override
  String get waitlistJoinedBody =>
      'Wpuszczamy po kilka osób naraz. Gdy nadejdzie twoja kolej, dostaniesz jednego e-maila i nic więcej, chyba że zaznaczono miesięczny newsletter. Znasz kogoś, kto używa Casama? Zaproszenie od tej osoby da ci dostęp od razu.';

  @override
  String get waitlistJoinedCode => 'Masz kod zaproszenia? Wpisz go tutaj.';

  @override
  String get waitlistJoinedSelfHost =>
      'Nie chcesz czekać? Casama jest open source. Uruchom ją na własnym komputerze już dziś.';

  @override
  String get waitlistRunItYourself => 'Uruchom samodzielnie';

  @override
  String get inviteSubtitle =>
      'Wpisz kod zaproszenia albo wklej link z zaproszeniem.';

  @override
  String get inviteCodeLabel => 'Kod zaproszenia';

  @override
  String get inviteNotFound =>
      'Ten kod nie pasuje do żadnego zaproszenia. Sprawdź go i spróbuj ponownie.';

  @override
  String inviteFromName(String name) {
    return 'Masz zaproszenie do Casama od $name';
  }

  @override
  String get inviteFromFriend => 'Masz zaproszenie do Casama od znajomego';

  @override
  String inviteFromCampaign(String label) {
    return 'Twoje zaproszenie: $label';
  }

  @override
  String get inviteFromCasama => 'Twoje zaproszenie do Casama';

  @override
  String get inviteChooseSignIn =>
      'Teraz wybierz sposób logowania. Użyj adresu, który ma być powiązany z kontem.';

  @override
  String get inviteGoneHelp =>
      'Te zaproszenia się skończyły. Wpisz swój e-mail, a trafisz na początek listy oczekujących.';

  @override
  String get inviteEmailHelp =>
      'Wpuścimy ten adres i wyślemy na niego link do logowania.';

  @override
  String inviteCheckInbox(String email) {
    return 'Masz już dostęp. Sprawdź na $email link do logowania albo wpisz kod tutaj.';
  }

  @override
  String get inviteWaitlistedTitle => 'Jesteś na liście oczekujących';

  @override
  String get inviteWaitlisted =>
      'Te zaproszenia się skończyły, ale jesteś na początku kolejki.';

  @override
  String get inviteUseEmailHere =>
      'Na tym urządzeniu wybierz Dalej przez e-mail. Apple i Google działają z zaproszeniem w aplikacjach na iPhone’a, Maca i Androida.';

  @override
  String get inviteDifferentCode => 'Użyj innego kodu';

  @override
  String get inviteRefusedHelp =>
      'Dołącz do listy oczekujących, a napiszemy, gdy nadejdzie twoja kolej, albo wpisz kod zaproszenia, jeśli go masz.';

  @override
  String get inviteRefusedWaitlisted =>
      'Casama Cloud działa na razie tylko na zaproszenia. Napiszemy, gdy nadejdzie twoja kolej. Masz kod zaproszenia? Użyj go teraz.';

  @override
  String inviteFriendsInvitesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pozostało $count zaproszenia',
      many: 'Pozostało $count zaproszeń',
      few: 'Pozostały $count zaproszenia',
      one: 'Pozostało $count zaproszenie',
      zero: 'Brak zaproszeń',
    );
    return '$_temp0';
  }

  @override
  String inviteFriendsInvitesUsed(int used, int total) {
    return 'Wykorzystano $used z $total. Każde pozwala znajomemu założyć konto.';
  }

  @override
  String get inviteFriendsInvitesLocked =>
      'Twoje zaproszenia odblokują się po pierwszym ukończonym czacie.';

  @override
  String get inviteWaitingTitle => 'Czekają na twoje zaproszenie';

  @override
  String get inviteWaitingUses =>
      'Wpuszczenie tej osoby zużyje jedno z twoich zaproszeń.';

  @override
  String get inviteWaitingNoneLeft =>
      'Odzyskasz zaproszenie, gdy zaproszona osoba zakończy swój pierwszy czat.';

  @override
  String get inviteWaitingLetIn => 'Wpuść';

  @override
  String inviteWaitingLetInLabel(String email) {
    return 'Wpuść $email';
  }

  @override
  String get inviteWaitingDone =>
      'Za kilka minut dostanie e-maila do założenia konta.';

  @override
  String inviteShareSaved(int count, String link) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mam dla ciebie jedno z moich $count zaproszeń do Casama.',
      many: 'Mam dla ciebie jedno z moich $count zaproszeń do Casama.',
      few: 'Mam dla ciebie jedno z moich $count zaproszeń do Casama.',
      one: 'Mam dla ciebie jedno z moich $count zaproszeń do Casama.',
    );
    return '$_temp0 Casama działa na razie tylko na zaproszenia, a ten link da ci dostęp od razu: $link';
  }

  @override
  String inviteShareSavedBonus(int count, String link, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mam dla ciebie jedno z moich $count zaproszeń do Casama.',
      many: 'Mam dla ciebie jedno z moich $count zaproszeń do Casama.',
      few: 'Mam dla ciebie jedno z moich $count zaproszeń do Casama.',
      one: 'Mam dla ciebie jedno z moich $count zaproszeń do Casama.',
    );
    return '$_temp0 Casama działa na razie tylko na zaproszenia. Ten link da ci dostęp od razu, a po pierwszym czacie dostaniesz $amount darmowego użycia: $link';
  }

  @override
  String inviteShareNamed(String name, String text) {
    return '$name, $text';
  }

  @override
  String get inviteNameTitle => 'Dla kogo to jest?';

  @override
  String get inviteNameHelp =>
      'Dodaj imię, a strona zaproszenia powita tę osobę po imieniu. Możesz zostawić puste.';

  @override
  String get inviteNameHint => 'Imię';

  @override
  String get inviteNameShare => 'Udostępnij zaproszenie';

  @override
  String get inviteAskTitle => 'Komu jeszcze by się przydało?';

  @override
  String inviteAskBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Masz $count zaproszenia do Casama. Każde daje znajomemu dostęp od razu.',
      many:
          'Masz $count zaproszeń do Casama. Każde daje znajomemu dostęp od razu.',
      few:
          'Masz $count zaproszenia do Casama. Każde daje znajomemu dostęp od razu.',
      one: 'Masz $count zaproszenie do Casama. Daje znajomemu dostęp od razu.',
    );
    return '$_temp0';
  }

  @override
  String inviteAskRewardBoth(String amount) {
    return 'Po pierwszym czacie każde z was dostanie po $amount darmowego użycia.';
  }

  @override
  String inviteAskReward(String amount) {
    return 'Po pierwszym czacie zaproszonej osoby dostaniesz $amount darmowego użycia.';
  }

  @override
  String get inviteAskSend => 'Wyślij zaproszenie';

  @override
  String get inviteAskNotNow => 'Nie teraz';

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
      other: '$count zapisanego odnowienia',
      many: '$count zapisanych odnowień',
      few: '$count zapisane odnowienia',
      one: '$count zapisane odnowienie',
    );
    return '$_temp0';
  }

  @override
  String savedResetExpiry(String date) {
    return 'Wykorzystaj do $date';
  }

  @override
  String get savedResetUse => 'Użyj odnowienia';

  @override
  String get savedResetConfirmTitle => 'Użyć tego odnowienia?';

  @override
  String get savedResetConfirmDaily =>
      'Czyści dzisiejszy limit, żeby boty mogły dalej pracować dzisiaj. Tego nie można cofnąć.';

  @override
  String get savedResetConfirmComputer =>
      'Przywraca godziny komputera w tym miesiącu. Tego nie można cofnąć.';

  @override
  String get savedResetOwnerRequired =>
      'Może go użyć tylko właściciel przestrzeni roboczej.';

  @override
  String get savedResetPaused => 'Na razie wstrzymane. Zajrzyj później.';

  @override
  String get savedResetPeriodLimit =>
      'Odnowienie na ten okres zostało już wykorzystane. Tego możesz użyć w następnym okresie.';

  @override
  String get savedResetNothingToRefill =>
      'Nie ma jeszcze czego uzupełniać. Zachowaj je na moment, gdy zacznie brakować limitu.';

  @override
  String get savedResetNoBillingPeriod =>
      'Dostępne, gdy twój plan zakończy konfigurację.';

  @override
  String get savedResetUnavailable => 'Niedostępne w tej chwili.';

  @override
  String savedResetDone(String amount) {
    return 'Użyto odnowienia: dodano $amount';
  }

  @override
  String get savedResetDoneNoCredits => 'Użyto odnowienia';

  @override
  String savedResetConfirm(String amount) {
    return 'Uzupełnia $amount z wliczonych kredytów tego okresu. Tego nie można cofnąć.';
  }

  @override
  String get adminResets => 'Resets';

  @override
  String get resetsEnabled => 'Włącz zapisane odnowienia';

  @override
  String get resetsOffNote =>
      'Wyłączone: nikt nie dostaje zapisanych odnowień.';

  @override
  String get resetsDecrease => 'Zmniejsz';

  @override
  String get resetsIncrease => 'Zwiększ';

  @override
  String get resetsSettings => 'Ustawienia';

  @override
  String get resetsCampaigns => 'Kampanie';

  @override
  String get resetsStatLive => 'Aktywna';

  @override
  String get resetsStatGiven => 'Przyznane';

  @override
  String get resetsStatUsed => 'Wykorzystane';

  @override
  String get resetsStatRefilled => 'Uzupełnione';

  @override
  String get resetsFilterActive => 'Aktywne';

  @override
  String get resetsFilterEnded => 'Zakończone';

  @override
  String get resetsFilterAll => 'Wszystkie';

  @override
  String get resetsStateDraft => 'Szkic';

  @override
  String get resetsStateScheduled => 'Zaplanowana';

  @override
  String get resetsStateLive => 'Aktywna';

  @override
  String get resetsStatePaused => 'Wstrzymana';

  @override
  String get resetsStateEnded => 'Zakończona';

  @override
  String get resetsStateCancelled => 'Anulowana';

  @override
  String resetsBudgetUsed(String used, String budget) {
    return '$used z budżetu $budget';
  }

  @override
  String resetsGivenN(String count) {
    return 'Przyznano: $count';
  }

  @override
  String resetsUsedN(String count) {
    return 'Wykorzystano: $count';
  }

  @override
  String resetsStartsEnds(String start, String end) {
    return 'Start: $start · Koniec: $end';
  }

  @override
  String get resetsToday => 'dzisiaj';

  @override
  String get resetsTomorrow => 'jutro';

  @override
  String get resetsYesterday => 'wczoraj';

  @override
  String get resetsAudienceEveryone => 'Każda przestrzeń robocza';

  @override
  String resetsAudienceWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count przestrzeni roboczej',
      many: '$count przestrzeni roboczych',
      few: '$count przestrzenie robocze',
      one: '$count przestrzeń robocza',
    );
    return '$_temp0';
  }

  @override
  String resetsAudienceJoinedBefore(String date) {
    return 'Dołączono przed $date';
  }

  @override
  String resetsAudienceLimited(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Przekroczono limit w ciągu ostatnich $days dnia',
      many: 'Przekroczono limit w ciągu ostatnich $days dni',
      few: 'Przekroczono limit w ciągu ostatnich $days dni',
      one: 'Przekroczono limit w ciągu ostatniego $days dnia',
    );
    return '$_temp0';
  }

  @override
  String get resetsCancelCampaign => 'Anuluj kampanię';

  @override
  String get resetsCancelConfirm => 'Anulować tę kampanię?';

  @override
  String get resetsCancelConfirmBody =>
      'Przestanie przyznawać zapisane odnowienia. Tego nie można cofnąć.';

  @override
  String get resetsDeleteConfirm => 'Usunąć tę kampanię?';

  @override
  String get resetsDeleteConfirmBody => 'Szkic zostanie trwale usunięty.';

  @override
  String get resetsNoCampaigns =>
      'Nie ma jeszcze kampanii. Uruchom jedną, żeby przyznać zapisane odnowienia wielu przestrzeniom roboczym naraz.';

  @override
  String get resetsNoMatches => 'Brak pasujących kampanii.';

  @override
  String get resetsEditCampaign => 'Edytuj kampanię';

  @override
  String get resetsSectionBasics => 'Podstawy';

  @override
  String get resetsSectionAudience => 'Odbiorcy';

  @override
  String get resetsSectionTiming => 'Harmonogram';

  @override
  String get resetsSectionRefill => 'Uzupełnienie';

  @override
  String get resetsSectionWhat => 'Co się odnawia';

  @override
  String get resetsSectionNotify => 'Powiadomienia';

  @override
  String get resetsPreviewLabel => 'Co zobaczą użytkownicy';

  @override
  String get resetsMonthly => 'Miesięczny';

  @override
  String get resetsYearly => 'Roczny';

  @override
  String get resetsPlanPlus => 'Plus';

  @override
  String get resetsPlanPro => 'Pro';

  @override
  String get resetsPlanMax => 'Max';

  @override
  String get resetsPlansLabel => 'Plany';

  @override
  String get resetsPlansHint =>
      'Nie zaznaczaj żadnego, żeby uwzględnić wszystkie plany.';

  @override
  String get resetsWorkspacesLabel => 'Przestrzenie robocze';

  @override
  String get resetsWorkspacesHint =>
      'Zostaw puste, żeby uwzględnić wszystkie przestrzenie robocze.';

  @override
  String get resetsSearchWorkspaces => 'Szukaj przestrzeni roboczych po nazwie';

  @override
  String get resetsNoWorkspaceMatch => 'Żadna przestrzeń robocza nie pasuje.';

  @override
  String resetsOnlyWorkspace(String name) {
    return 'Tylko $name';
  }

  @override
  String get resetsJoinedBefore => 'Dołączono przed';

  @override
  String get resetsLimitedDaysLabel =>
      'Limit osiągnięty w ciągu ostatnich N dni';

  @override
  String get resetsStartsLabel => 'Początek';

  @override
  String get resetsEndsLabel => 'Wygasa';

  @override
  String resetsPercentValue(int percent) {
    return 'Uzupełnij $percent% wliczonych kredytów';
  }

  @override
  String get resetsCapLabel => 'Najwięcej na jedno użycie';

  @override
  String get resetsBudgetLabel => 'Łączny budżet';

  @override
  String get resetsOptional => 'Opcjonalnie';

  @override
  String resetsEstimate(int count, String credits, String cost) {
    return 'Dociera do ok. $count przestrzeni roboczych · $credits w kredytach · szacowany koszt: $cost';
  }

  @override
  String get resetsEstimating => 'Obliczanie zasięgu…';

  @override
  String get resetsEstimateNeedsFields =>
      'Wypełnij pola, żeby zobaczyć zasięg.';

  @override
  String get resetsLockedNote =>
      'Ta kampania działa: zmienić można tylko wiadomość, datę wygaśnięcia, budżet i przypomnienie.';

  @override
  String get resetsRequired => 'Wymagane.';

  @override
  String get resetsTooLong => 'Maksymalnie 120 znaków.';

  @override
  String get resetsDaysInvalid => 'Wpisz od 1 do 365 dni.';

  @override
  String get resetsMoneyInvalid => 'Wpisz 0 lub więcej.';

  @override
  String get resetsExpiryBeforeStart => 'Wybierz koniec po początku.';

  @override
  String resetsGivenTo(String name) {
    return 'Przyznano zapisane odnowienie dla $name';
  }

  @override
  String get resetsCampaignSaved => 'Zapisano kampanię';

  @override
  String get resetsDefaultMessage =>
      'Zapisane odnowienie od nas. Użyj go, gdy osiągniesz limit.';

  @override
  String resetsGiveName(String name) {
    return 'Zapisane odnowienie dla $name';
  }

  @override
  String get resetsOneWorkspace => 'Jedna przestrzeń robocza';

  @override
  String get resetsPickWorkspace =>
      'Wybierz przestrzeń roboczą, żeby zobaczyć jej zapisane odnowienia.';

  @override
  String get resetsAllHistory => 'Cała historia';

  @override
  String get resetsAllWorkspaces => 'Wszystkie przestrzenie robocze';

  @override
  String get resetsNoEvents => 'Jeszcze nic tu nie ma.';

  @override
  String get resetsEventGiven => 'Przyznano zapisane odnowienie';

  @override
  String get resetsEventUsed => 'Użyto zapisanego odnowienia';

  @override
  String get resetsEventRevoked => 'Odebrano';

  @override
  String get resetsEventUndone => 'Cofnięto uzupełnienie';

  @override
  String get resetsEventExpired => 'Wygasło niewykorzystane';

  @override
  String get resetsEventCreated => 'Utworzono kampanię';

  @override
  String get resetsEventEdited => 'Zmieniono kampanię';

  @override
  String get resetsEventStarted => 'Uruchomiono kampanię';

  @override
  String get resetsEventEnded => 'Zakończono kampanię';

  @override
  String get resetsEventScheduled => 'Zaplanowano kampanię';

  @override
  String get resetsEventPaused => 'Wstrzymano kampanię';

  @override
  String get resetsEventResumed => 'Wznowiono kampanię';

  @override
  String get resetsEventCancelled => 'Anulowano kampanię';

  @override
  String get resetsEventDeleted => 'Usunięto kampanię';

  @override
  String get resetsEventSettings => 'Zmieniono ustawienia';

  @override
  String get resetsRevokeConfirm => 'Odebrać to zapisane odnowienie?';

  @override
  String get resetsRevokeConfirmBody =>
      'Przestrzeń robocza straci je, zanim je wykorzysta.';

  @override
  String get resetsUndoConfirm => 'Cofnąć to uzupełnienie?';

  @override
  String get resetsUndoConfirmBody =>
      'Dodane przez nie kredyty zostaną z powrotem odjęte.';

  @override
  String get resetsPerPeriod => 'Liczba użyć na przestrzeń roboczą w okresie';

  @override
  String get resetsMaxHeld => 'Maksymalnie zapisanych odnowień';

  @override
  String get resetsNotifyOwners => 'Powiadamiaj właścicieli instancji';

  @override
  String get resetsNewCampaign => 'Nowa kampania';

  @override
  String get resetsName => 'Nazwa';

  @override
  String get resetsMessage => 'Wiadomość do użytkowników';

  @override
  String get resetsPlans =>
      'Kody planów oddzielone przecinkami (puste oznacza wszystkie)';

  @override
  String get resetsWorkspaces =>
      'ID przestrzeni roboczych oddzielone przecinkami (puste oznacza wszystkie)';

  @override
  String get resetsBefore => 'Utworzono przed (data i godzina, opcjonalnie)';

  @override
  String get resetsLimitedDays =>
      'Osiągnięto limit w ostatnich N dniach (opcjonalnie)';

  @override
  String get resetsStart => 'Początek (data i godzina)';

  @override
  String get resetsExpiry => 'Wygasa (data i godzina)';

  @override
  String get resetsPercent => 'Wliczone kredyty do uzupełnienia (%)';

  @override
  String get resetsCap =>
      'Maksymalna kwota w dolarach na jedno użycie (opcjonalnie)';

  @override
  String get resetsBudget => 'Łączny budżet kredytów w dolarach (opcjonalnie)';

  @override
  String get resetsDaily => 'Wyczyść dzisiejszy limit modeli';

  @override
  String get resetsComputer => 'Uzupełnij godziny komputera z tego miesiąca';

  @override
  String get resetsArrival => 'Powiadom przy przyznaniu';

  @override
  String get resetsReminder => 'Przypomnij przed wygaśnięciem';

  @override
  String get resetsPreviewSave => 'Podgląd i zapisanie';

  @override
  String get resetsSchedule => 'Zaplanuj';

  @override
  String get resetsPause => 'Wstrzymaj';

  @override
  String get resetsResume => 'Wznów';

  @override
  String resetsPreviewMessage(int count, String credits, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count przestrzeni roboczej. Maksymalne uzupełnienie: $credits. Szacowany koszt: $cost.',
      many:
          '$count przestrzeni roboczych. Maksymalne uzupełnienie: $credits. Szacowany koszt: $cost.',
      few:
          '$count przestrzenie robocze. Maksymalne uzupełnienie: $credits. Szacowany koszt: $cost.',
      one:
          '$count przestrzeń robocza. Maksymalne uzupełnienie: $credits. Szacowany koszt: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get resetsWorkspace =>
      'ID przestrzeni roboczej (puste dla całej historii)';

  @override
  String get resetsHistory => 'Wczytaj historię';

  @override
  String get resetsGive => 'Przyznaj zapisane odnowienie';

  @override
  String get resetsCopyCsv => 'Kopiuj CSV';

  @override
  String get resetsRevoke => 'Odbierz';

  @override
  String get resetsUndo => 'Cofnij niewykorzystane uzupełnienie';

  @override
  String get adminVendors => 'Vendors';

  @override
  String get vendorNeedsAttention => 'Usługi zewnętrzne wymagają uwagi';

  @override
  String get vendorNotSetUp => 'Nieskonfigurowane';

  @override
  String get vendorCheckNow => 'Sprawdź teraz';

  @override
  String get vendorLimit => 'Limit lub przedpłacona kwota';

  @override
  String get vendorWarnAt => 'Ostrzegaj przy';

  @override
  String get vendorExpiry => 'Wygasa';

  @override
  String vendorMonthlyRenewals(String amount) {
    return 'Odnowienia: $amount miesięcznie';
  }

  @override
  String vendorRunsOutIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'W tym tempie skończy się za około $days dnia',
      many: 'W tym tempie skończy się za około $days dni',
      few: 'W tym tempie skończy się za około $days dni',
      one: 'W tym tempie skończy się za około 1 dzień',
      zero: 'W tym tempie skończy się dziś',
    );
    return '$_temp0';
  }

  @override
  String vendorHistoryShowAll(int count) {
    return 'Pokaż wszystkie ($count)';
  }

  @override
  String get vendorHistory => 'Ostatnie odczyty';

  @override
  String get vendorSave => 'Zapisz';

  @override
  String get vendorEnabled => 'Monitorowanie włączone';

  @override
  String get vendorUnknown => 'Nieznany';

  @override
  String get vendorLow => 'Niski';

  @override
  String get vendorOut => 'Wyczerpane';

  @override
  String get vendorOk => 'OK';

  @override
  String get vendorNoReading => 'Brak odczytu';

  @override
  String vendorSummaryAttention(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wymaga uwagi',
      many: '$count wymaga uwagi',
      few: '$count wymagają uwagi',
      one: '$count wymaga uwagi',
    );
    return '$_temp0';
  }

  @override
  String vendorSummaryOk(int count) {
    return '$count OK';
  }

  @override
  String vendorSummaryIdle(int count) {
    return '$count nieskonfigurowanych';
  }

  @override
  String get vendorNoVendors => 'Brak usług do obserwowania.';

  @override
  String get vendorCheckAll => 'Sprawdź wszystko';

  @override
  String vendorCheckingProgress(int done, int total) {
    return 'Sprawdzanie $done z $total';
  }

  @override
  String vendorCheckedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sprawdzono $count usługi',
      many: 'Sprawdzono $count usług',
      few: 'Sprawdzono $count usługi',
      one: 'Sprawdzono $count usługę',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sprawdzenia nie powiodło się',
      many: '$count sprawdzeń nie powiodło się',
      few: '$count sprawdzenia nie powiodły się',
      one: '$count sprawdzenie nie powiodło się',
    );
    return '$_temp0';
  }

  @override
  String get vendorGroupAttention => 'Wymaga uwagi';

  @override
  String get vendorGroupHealthy => 'Sprawne';

  @override
  String get vendorGroupIdle => 'Nieskonfigurowane lub wyłączone';

  @override
  String vendorShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokaż $count więcej',
      many: 'Pokaż $count więcej',
      few: 'Pokaż $count więcej',
      one: 'Pokaż $count więcej',
    );
    return '$_temp0';
  }

  @override
  String get vendorShowLess => 'Pokaż mniej';

  @override
  String get vendorOff => 'Wył.';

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
    return 'Zostało $amount';
  }

  @override
  String vendorWarnBelowCaption(String amount) {
    return 'Ostrzega poniżej $amount';
  }

  @override
  String vendorResetsWhen(String when) {
    return 'Odnowienie $when';
  }

  @override
  String vendorRenewsOn(String date) {
    return 'Odnowienie $date';
  }

  @override
  String vendorExpiredOn(String date) {
    return 'Wygasło $date';
  }

  @override
  String vendorInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count minuty',
      many: 'za $count minut',
      few: 'za $count minuty',
      one: 'za $count minutę',
    );
    return '$_temp0';
  }

  @override
  String vendorInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count godziny',
      many: 'za $count godzin',
      few: 'za $count godziny',
      one: 'za $count godzinę',
    );
    return '$_temp0';
  }

  @override
  String vendorInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count dnia',
      many: 'za $count dni',
      few: 'za $count dni',
      one: 'za $count dzień',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckedAgo(String when) {
    return 'Sprawdzono $when';
  }

  @override
  String get vendorSourceApi => 'Z usługi';

  @override
  String get vendorSourceOwnCount => 'Zliczone przez Casama';

  @override
  String get vendorSourceManual => 'Wpisane ręcznie';

  @override
  String vendorReadingError(String error) {
    return 'Ostatnie sprawdzenie nie powiodło się: $error';
  }

  @override
  String get vendorNotSetUpHint =>
      'Dodaj jej klucz na serwerze, żeby rozpocząć sprawdzanie.';

  @override
  String get vendorOffHint => 'Monitorowanie jest wyłączone.';

  @override
  String get vendorPickOne => 'Wybierz usługę, żeby zobaczyć jej szczegóły.';

  @override
  String get vendorSectionStatus => 'Status';

  @override
  String get vendorSectionActions => 'Działania';

  @override
  String get vendorSectionAlerts => 'Alerty';

  @override
  String get vendorSectionPlan => 'Plan';

  @override
  String vendorWarnAtValue(int percent) {
    return 'Ostrzegaj przy $percent% użycia';
  }

  @override
  String get vendorWarnAtHelp =>
      'W tym miejscu pasek zmienia kolor na bursztynowy.';

  @override
  String get vendorPeriod => 'Okres';

  @override
  String get vendorPeriodNone => 'Nie ustawiono';

  @override
  String get vendorPeriodDay => 'Codziennie';

  @override
  String get vendorPeriodMonth => 'Co miesiąc';

  @override
  String get vendorPeriodBilling => 'W każdym okresie rozliczeniowym';

  @override
  String get vendorPeriodPrepaid => 'Przedpłacone';

  @override
  String get vendorDateNotSet => 'Nie ustawiono';

  @override
  String get vendorClearDate => 'Wyczyść datę';

  @override
  String get vendorLimitInvalid => 'Wpisz liczbę większą niż 0.';

  @override
  String get vendorAmountInvalid => 'Wpisz 0 lub więcej.';

  @override
  String get vendorMonthsInvalid => 'Wpisz od 1 do 120 miesięcy.';

  @override
  String get vendorWarnAtInvalid => 'Wybierz próg od 1% do 100%.';

  @override
  String get vendorSaved => 'Zapisano ustawienia';

  @override
  String get vendorCheckDone => 'Sprawdzono';

  @override
  String get vendorHistoryEmpty => 'Brak odczytów.';

  @override
  String get vendorCheckFailed => 'Sprawdzenie nie powiodło się';

  @override
  String get vendorResets => 'Odnowienia';

  @override
  String get vendorSource => 'Źródło';

  @override
  String get vendorBilling => 'Rozliczenia i uzupełnienia';

  @override
  String get vendorBalanceWarning => 'Ostrzegaj poniżej salda';

  @override
  String get vendorPeriodStart => 'Początek okresu';

  @override
  String get vendorInvalidSettings =>
      'Wpisz dodatni limit, ostrzeżenie między 0 a 1 oraz poprawne daty.';

  @override
  String get card24hRange => 'Zakres 24-godzinny';

  @override
  String get card52wRange => 'Zakres 52-tygodniowy';

  @override
  String get cardAgain => 'Ponownie';

  @override
  String get cardAgoSuffix => 'temu';

  @override
  String get cardAirQuality => 'Jakość powietrza';

  @override
  String get cardAqiAdviceBad =>
      'Każdy powinien ograniczyć długi lub intensywny wysiłek na zewnątrz; zamknij okna.';

  @override
  String get cardAqiAdviceGood => 'Świetny dzień na wyjście na zewnątrz.';

  @override
  String get cardAqiAdviceModerate =>
      'W porządku dla większości osób; osoby bardzo wrażliwe mogą nieco odpocząć.';

  @override
  String get cardAqiAdviceSensitive =>
      'Dzieci, osoby starsze i osoby z astmą powinny ograniczyć długi wysiłek na zewnątrz.';

  @override
  String get cardAqiGood => 'Dobra';

  @override
  String get cardAqiHazardous => 'Niebezpieczna';

  @override
  String get cardAqiModerate => 'Umiarkowana';

  @override
  String get cardAqiSensitive => 'Niezdrowa dla grup wrażliwych';

  @override
  String get cardAqiUnhealthy => 'Niezdrowa';

  @override
  String get cardAqiVeryUnhealthy => 'Bardzo niezdrowa';

  @override
  String get cardBaggage => 'Bagaż';

  @override
  String get cardCalcAmount => 'Kwota';

  @override
  String get cardCalcBill => 'Rachunek';

  @override
  String get cardCalcDiscount => 'Zniżka';

  @override
  String get cardCalcDiscountTitle => 'Zniżka';

  @override
  String get cardCalcGross => 'Z podatkiem';

  @override
  String get cardCalcGrowth => 'Wzrost';

  @override
  String get cardCalcInterest => 'Odsetki';

  @override
  String get cardCalcLoan => 'Pożyczka';

  @override
  String get cardCalcMonthly => 'Co miesiąc';

  @override
  String get cardCalcMonthlyPayment => 'Miesięczna rata';

  @override
  String get cardCalcNet => 'Przed podatkiem';

  @override
  String get cardCalcPeople => 'Osoby';

  @override
  String get cardCalcPerPerson => 'Każda osoba płaci';

  @override
  String get cardCalcPrice => 'Cena';

  @override
  String get cardCalcPrincipal => 'Kapitał';

  @override
  String get cardCalcRate => 'Stopa roczna';

  @override
  String get cardCalcSavings => 'Oszczędności';

  @override
  String get cardCalcStart => 'Kwota początkowa';

  @override
  String get cardCalcTax => 'Podatek';

  @override
  String get cardCalcTaxIncluded => 'Podatek wliczony';

  @override
  String get cardCalcTaxRate => 'Stawka podatku';

  @override
  String get cardCalcTip => 'Napiwek';

  @override
  String get cardCalcTipAmount => 'Napiwek';

  @override
  String get cardCalcTipSplit => 'Napiwek i podział';

  @override
  String get cardCalcTotal => 'Razem';

  @override
  String get cardCalcTotalInterest => 'Suma odsetek';

  @override
  String get cardCalcTotalPaid => 'Łącznie zapłacono';

  @override
  String get cardCalcUnits => 'Przeliczanie jednostek';

  @override
  String get cardCalcValue => 'Wartość';

  @override
  String get cardCalcVat => 'Podatek VAT';

  @override
  String get cardCalcYears => 'Lata';

  @override
  String get cardCalcYouPay => 'Płacisz';

  @override
  String get cardCalcYouPutIn => 'Wpłacasz';

  @override
  String get cardCalcYouSave => 'Oszczędzasz';

  @override
  String get cardCall => 'Zadzwoń';

  @override
  String get cardCaloriesWord => 'Kalorie';

  @override
  String get cardComparison => 'Porównanie';

  @override
  String get cardCondClear => 'Bezchmurnie';

  @override
  String get cardCondCloudy => 'Pochmurno';

  @override
  String get cardCondDrizzle => 'Mżawka';

  @override
  String get cardCondFog => 'Mgła';

  @override
  String get cardCondHail => 'Grad';

  @override
  String get cardCondHeavyRain => 'Ulewny deszcz';

  @override
  String get cardCondHeavySnow => 'Intensywny śnieg';

  @override
  String get cardCondLightRain => 'Lekki deszcz';

  @override
  String get cardCondLightSnow => 'Lekki śnieg';

  @override
  String get cardCondMostlyClear => 'Przeważnie bezchmurnie';

  @override
  String get cardCondPartlyCloudy => 'Częściowe zachmurzenie';

  @override
  String get cardCondRain => 'Deszcz';

  @override
  String get cardCondShowers => 'Przelotne opady';

  @override
  String get cardCondSleet => 'Deszcz ze śniegiem';

  @override
  String get cardCondSnow => 'Śnieg';

  @override
  String get cardCondThunder => 'Burze';

  @override
  String get cardCons => 'Wady';

  @override
  String get cardCopied => 'Skopiowano';

  @override
  String get cardCopy => 'Kopiuj jako tekst';

  @override
  String get cardCouldntUpdate => 'Nie udało się zaktualizować';

  @override
  String get cardCurrency => 'Waluta';

  @override
  String get cardDayLength => 'Długość dnia';

  @override
  String get cardDayRange => 'Zakres dnia';

  @override
  String get cardDays => 'dni';

  @override
  String get cardDelay => 'Opóźnienie';

  @override
  String get cardDictionary => 'Słownik';

  @override
  String get cardEmail => 'E-mail';

  @override
  String get cardFlightCancelled => 'Odwołany';

  @override
  String get cardFlightDiverted => 'Przekierowany';

  @override
  String get cardFlightInAir => 'W locie';

  @override
  String get cardFlightIncident => 'Zdarzenie';

  @override
  String get cardFlightLanded => 'Wylądował';

  @override
  String get cardFlightScheduled => 'Planowo';

  @override
  String cardStaysFromNight(String price) {
    return 'od $price za noc';
  }

  @override
  String get cardStaysANight => 'za noc';

  @override
  String cardStaysNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nocy',
      many: '$n nocy',
      few: '$n noce',
      one: '$n noc',
    );
    return '$_temp0';
  }

  @override
  String cardStaysGuests(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gościa',
      many: '$n gości',
      few: '$n gości',
      one: '$n gość',
    );
    return '$_temp0';
  }

  @override
  String cardStaysRooms(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pokoju',
      many: '$n pokoi',
      few: '$n pokoje',
      one: '$n pokój',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysSortBest => 'Najlepsze';

  @override
  String get cardStaysSortCheapest => 'Najtańsze';

  @override
  String get cardStaysSortTopRated => 'Najwyżej oceniane';

  @override
  String get cardStaysSortClosest => 'Najbliżej';

  @override
  String get cardStaysFilterFreeCancel => 'Bezpłatne odwołanie';

  @override
  String get cardStaysFilterBreakfast => 'Śniadanie';

  @override
  String get cardStaysFilterPayAtHotel => 'Zapłać na miejscu';

  @override
  String get cardStaysFilterStars => '4 gwiazdki i więcej';

  @override
  String get cardStaysFilterRated => 'Ocena 8+';

  @override
  String get cardStaysList => 'Lista';

  @override
  String get cardStaysMap => 'Mapa';

  @override
  String get cardStaysEdit => 'Edytuj';

  @override
  String cardStaysRating(String value, String max) {
    return '$value z $max';
  }

  @override
  String cardStaysKm(String km) {
    return '$km km od centrum';
  }

  @override
  String cardStaysStars(int n) {
    return '$n-gwiazdkowy';
  }

  @override
  String cardStaysTotalNights(String price, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$price za $n nocy',
      many: '$price za $n nocy',
      few: '$price za $n noce',
      one: '$price za $n noc',
    );
    return '$_temp0';
  }

  @override
  String cardStaysMoreSites(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+$n kolejnej witryny',
      many: '+$n kolejnych witryn',
      few: '+$n kolejne witryny',
      one: '+$n kolejna witryna',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysViewDeal => 'Zobacz ofertę';

  @override
  String get cardStaysView => 'Zobacz';

  @override
  String cardStaysShowAll(int n) {
    return 'Pokaż wszystkie ($n)';
  }

  @override
  String get cardStaysShowFewer => 'Pokaż mniej';

  @override
  String get cardStaysNone => 'Nic nie pasuje do tych filtrów.';

  @override
  String get cardStaysNoMap => 'Żadne z tych miejsc nie ma punktu na mapie.';

  @override
  String get cardStaysNoDeals => 'Brak cen dla tych terminów.';

  @override
  String get cardStaysCheck => 'Cena jest sprawdzana w witrynie rezerwacyjnej.';

  @override
  String cardStaysCompare(int n) {
    return 'Porównaj ($n)';
  }

  @override
  String get cardStaysCompareHint => 'Zaznacz maksymalnie 4 do porównania';

  @override
  String get cardStaysComparePick => 'Wybierz do porównania';

  @override
  String get cardStaysCompareTitle => 'Porównaj';

  @override
  String get cardStaysRowNight => 'Cena za noc';

  @override
  String get cardStaysRowTotal => 'Razem';

  @override
  String get cardStaysRowRating => 'Ocena';

  @override
  String get cardStaysRowStars => 'Gwiazdki';

  @override
  String get cardStaysRowDistance => 'Odległość';

  @override
  String get cardStaysYes => 'Tak';

  @override
  String get cardStaysNo => 'Nie';

  @override
  String get cardStaysTermFreeCancel => 'Bezpłatne odwołanie';

  @override
  String get cardStaysTermBreakfast => 'Śniadanie w cenie';

  @override
  String get cardStaysTermNoBreakfast => 'Bez śniadania';

  @override
  String get cardStaysTermPayAtHotel => 'Płatność w hotelu';

  @override
  String get cardStaysTermNonRefundable => 'Bezzwrotna';

  @override
  String get cardStaysDetailsTitle => 'Nocleg';

  @override
  String get cardStaysCheapest => 'Najtańsze';

  @override
  String get cardStaysAmenities => 'Udogodnienia';

  @override
  String cardStaysCheckIn(String time) {
    return 'Zameldowanie $time';
  }

  @override
  String cardStaysCheckOut(String time) {
    return 'Wymeldowanie $time';
  }

  @override
  String get cardStaysNearby => 'W pobliżu';

  @override
  String get cardStaysHotelSite => 'Strona internetowa hotelu';

  @override
  String get cardStaysBook => 'Zarezerwuj dla mnie';

  @override
  String cardStaysBookLabel(String name, String site) {
    return 'Zarezerwuj $name w witrynie $site';
  }

  @override
  String cardStaysPhoto(int n, int total) {
    return 'Zdjęcie $n z $total';
  }

  @override
  String cardStaysTrendTitle(String place) {
    return '$place · ceny w miesiącach';
  }

  @override
  String cardStaysTrendClass(int n) {
    return '$n★';
  }

  @override
  String cardStaysTrendCheapest(String month, String price) {
    return 'Najtaniej: $month, około $price za noc';
  }

  @override
  String get cardStaysTrendNote => 'Prognoza, nie aktualne ceny.';

  @override
  String get cardStaysTrendPick => 'Wybierz daty';

  @override
  String get cardStaysSearchTitle => 'Znajdź nocleg';

  @override
  String get cardStaysSearchWhere => 'Gdzie';

  @override
  String get cardStaysSearchWhereHint => 'Miasto, okolica lub hotel';

  @override
  String get cardStaysSearchDates => 'Wybierz daty';

  @override
  String get cardStaysSearchAdults => 'Dorośli';

  @override
  String get cardStaysSearchRooms => 'Pokoje';

  @override
  String get cardStaysSearchBudget => 'Budżet za noc (opcjonalnie)';

  @override
  String get cardStaysSearchNotNow => 'Nie teraz';

  @override
  String get cardStaysSearchGo => 'Szukaj noclegów';

  @override
  String get cardStaysSearchSent => 'Szukanie';

  @override
  String cardStaysSearchLabel(String where, String dates) {
    return 'Noclegi w $where, $dates';
  }

  @override
  String cardStaysFewer(String label) {
    return 'Mniej: $label';
  }

  @override
  String cardStaysMore(String label) {
    return 'Więcej: $label';
  }

  @override
  String get cardStaysAmenityPool => 'Basen';

  @override
  String get cardStaysAmenityParking => 'Parking';

  @override
  String get cardStaysAmenityPets => 'Zwierzęta mile widziane';

  @override
  String get cardStaysAmenityGym => 'Siłownia';

  @override
  String get cardStaysAmenitySpa => 'Spa';

  @override
  String get cardStaysAmenityKitchen => 'Kuchnia';

  @override
  String get cardStaysAmenityWifi => 'Wi-Fi';

  @override
  String get cardStaysAmenityAirCon => 'Klimatyzacja';

  @override
  String get cardProductsTitle => 'Produkty do kupienia';

  @override
  String cardProductsFrom(String price) {
    return 'od $price';
  }

  @override
  String cardProductsUnder(String price) {
    return 'poniżej $price';
  }

  @override
  String get cardProductsSortBest => 'Najlepsze';

  @override
  String get cardProductsSortCheapest => 'Najtańsze';

  @override
  String get cardProductsSortTopRated => 'Najwyżej oceniane';

  @override
  String get cardProductsOnSale => 'W promocji';

  @override
  String get cardProductsRated => 'Ocena 4+';

  @override
  String cardProductsOff(int pct) {
    return '−$pct%';
  }

  @override
  String get cardProductsOtherStores => 'i inne sklepy';

  @override
  String cardProductsShowAll(int n) {
    return 'Pokaż wszystkie ($n)';
  }

  @override
  String get cardProductsShowFewer => 'Pokaż mniej';

  @override
  String get cardProductsShowMore => 'Pokaż więcej';

  @override
  String get cardProductsNone => 'Nic nie pasuje do tych filtrów.';

  @override
  String get cardProductsCheck => 'Cena jest sprawdzana w sklepie.';

  @override
  String get cardProductsBuy => 'Kup';

  @override
  String get cardProductsCompareStores => 'Porównaj sklepy';

  @override
  String cardProductsCompareLabel(String title) {
    return 'Porównaj sklepy dla $title';
  }

  @override
  String get cardProductsBuyForMe => 'Kup dla mnie';

  @override
  String cardProductsBuyLabel(String title, String store) {
    return 'Kup $title w $store';
  }

  @override
  String get cardProductsRowPrice => 'Cena';

  @override
  String get cardProductsRowStore => 'Sklep';

  @override
  String get cardProductsRowRating => 'Ocena';

  @override
  String get cardProductsRowDelivery => 'Dostawa';

  @override
  String cardProductsDelivery(String text) {
    return 'Dostawa: $text';
  }

  @override
  String cardProductsBy(String brand) {
    return 'marki $brand';
  }

  @override
  String get cardProductsOffers => 'Sklepy';

  @override
  String get cardProductsLowest => 'Najniższa cena łączna';

  @override
  String cardProductsTotal(String price) {
    return 'Razem $price';
  }

  @override
  String get cardProductsOutOfStock => 'Brak w magazynie';

  @override
  String get cardProductsFeatures => 'O produkcie';

  @override
  String get cardProductsReviews => 'Opinie kupujących';

  @override
  String get cardCheckoutTitle => 'Sprawdź, zanim zapłacę';

  @override
  String get cardCheckoutTotal => 'Razem';

  @override
  String cardCheckoutQty(int n) {
    return '× $n';
  }

  @override
  String get cardCheckoutOpen => 'Otwórz stronę';

  @override
  String get cardCheckoutCancel => 'Anuluj';

  @override
  String get cardCheckoutChange => 'Zmień';

  @override
  String get cardCheckoutConfirm => 'Potwierdź i zapłać';

  @override
  String get cardCheckoutCancelLabel => 'Anuluj to';

  @override
  String get cardCheckoutChangeLabel => 'Zmień coś';

  @override
  String cardCheckoutConfirmLabel(String total, String seller) {
    return 'Potwierdzam $total w $seller';
  }

  @override
  String cardCheckoutConfirmNoSellerLabel(String total) {
    return 'Potwierdzam $total';
  }

  @override
  String get cardCheckoutConfirmed => 'Potwierdzono';

  @override
  String get cardCheckoutChanging => 'Zmienianie';

  @override
  String get cardCheckoutCancelled => 'Anulowano';

  @override
  String get cardBookingTitle => 'Twoja rezerwacja';

  @override
  String cardBookingWith(String site) {
    return 'Zarezerwowano przez $site';
  }

  @override
  String get cardBookingCheckIn => 'Zameldowanie';

  @override
  String get cardBookingCheckOut => 'Wymeldowanie';

  @override
  String get cardBookingConfirmation => 'Numer potwierdzenia';

  @override
  String get cardBookingCopy => 'Skopiuj numer potwierdzenia';

  @override
  String get cardBookingPaid => 'Opłacono';

  @override
  String get cardBookingPayAtHotel => 'Płatność w hotelu';

  @override
  String cardBookingCancelBy(String date) {
    return 'Bezpłatne odwołanie do $date';
  }

  @override
  String get cardBookingDirections => 'Wskazówki dojazdu';

  @override
  String get cardBookingManage => 'Zarządzaj rezerwacją';

  @override
  String get cardBookingCalendar => 'Dodaj do kalendarza';

  @override
  String cardBookingCalendarLabel(String name) {
    return 'Dodaj $name do mojego kalendarza';
  }

  @override
  String cardOrderNumber(String id) {
    return 'Zamówienie $id';
  }

  @override
  String cardOrderPlaced(String date) {
    return 'Złożono $date';
  }

  @override
  String get cardOrderStepOrdered => 'Zamówiono';

  @override
  String get cardOrderStepShipped => 'Wysłano';

  @override
  String get cardOrderStepOut => 'W doręczeniu';

  @override
  String get cardOrderStepDelivered => 'Doręczono';

  @override
  String get cardOrderCancelled => 'Anulowano';

  @override
  String get cardOrderReturned => 'Zwrócono';

  @override
  String cardOrderArrives(String date) {
    return 'Dotrze $date';
  }

  @override
  String get cardOrderTracking => 'Numer przesyłki';

  @override
  String get cardOrderCopy => 'Skopiuj numer przesyłki';

  @override
  String get cardOrderTrack => 'Śledź';

  @override
  String cardOrderTrackLabel(String number) {
    return 'Śledź $number';
  }

  @override
  String get cardOrderPage => 'Strona zamówienia';

  @override
  String get cardFaresBest => 'Najlepsze';

  @override
  String get cardFaresCheapest => 'Najtańsze';

  @override
  String get cardFaresFastest => 'Najszybsze';

  @override
  String get cardFaresDirectOnly => 'Tylko bezpośrednie';

  @override
  String get cardFaresDirect => 'Bezpośredni';

  @override
  String cardFaresStops(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n przesiadki',
      many: '$n przesiadek',
      few: '$n przesiadki',
      one: '$n przesiadka',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresBook => 'Zarezerwuj';

  @override
  String cardFaresFromPrice(String price) {
    return 'od $price';
  }

  @override
  String cardFaresTravellers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n osoby',
      many: '$n osób',
      few: '$n osoby',
      one: '$n osoba',
    );
    return '$_temp0';
  }

  @override
  String cardFaresNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nocy',
      many: '$n nocy',
      few: '$n noce',
      one: '$n noc',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresEconomy => 'Klasa ekonomiczna';

  @override
  String get cardFaresPremium => 'Ekonomiczna premium';

  @override
  String get cardFaresBusiness => 'Klasa biznes';

  @override
  String get cardFaresFirst => 'Pierwsza klasa';

  @override
  String cardFaresTypical(String low, String high) {
    return 'Zwykle $low–$high dla tej podróży';
  }

  @override
  String get cardFaresLevelLow => 'Niska teraz';

  @override
  String get cardFaresLevelTypical => 'Typowa teraz';

  @override
  String get cardFaresLevelHigh => 'Wysoka teraz';

  @override
  String cardFaresShowAll(int n) {
    return 'Pokaż wszystkie ($n)';
  }

  @override
  String get cardFaresShowFewer => 'Pokaż mniej';

  @override
  String get cardFaresNoDirect =>
      'Brak lotów bezpośrednich w tym wyszukiwaniu.';

  @override
  String get cardFaresOutboundOnly =>
      'Ceny dotyczą całej podróży; lot powrotny wybierzesz w Google Flights.';

  @override
  String get cardFaresSeeAll => 'Zobacz wszystkie w Google Flights';

  @override
  String get cardFaresCheck =>
      'Ceny dotyczą wszystkich podróżnych i są ponownie sprawdzane w witrynie rezerwacyjnej.';

  @override
  String cardFaresBags(int cabin, int checked) {
    return 'Bagaż podręczny: $cabin, rejestrowany: $checked';
  }

  @override
  String get cardFaresAffiliate =>
      'Casama może otrzymać prowizję za rezerwację przez te linki. Nie zmienia to ceny.';

  @override
  String cardFaresCompare(String site) {
    return 'Porównaj w $site';
  }

  @override
  String get cardFaresWatch => 'Obserwuj cenę';

  @override
  String cardFaresWatching(String date) {
    return 'Obserwowane · kończy się $date';
  }

  @override
  String cardFaresWatchingBelow(String price, String date) {
    return 'Obserwowane poniżej $price · kończy się $date';
  }

  @override
  String get cardFaresWatchStop => 'Zatrzymaj';

  @override
  String get cardFaresWatchTitle => 'Obserwuj tę cenę';

  @override
  String get cardFaresWatchBody =>
      'Casama sprawdza tę cenę kilka razy dziennie i wysyła ci powiadomienie, gdy spadnie. Zatrzyma się automatycznie po tej dacie albo po 60 dniach.';

  @override
  String get cardFaresWatchTarget => 'Powiadom mnie poniżej (opcjonalnie)';

  @override
  String get cardFaresWatchAnyDrop => 'Zostaw puste dla każdego dużego spadku';

  @override
  String get cardFaresWatchStart => 'Obserwuj';

  @override
  String get cardFaresWatchStarted =>
      'Obserwujemy tę cenę. Dostaniesz powiadomienie, gdy spadnie.';

  @override
  String get cardFaresWatchStopped => 'Przestano obserwować tę cenę.';

  @override
  String get cardFaresWatchFull =>
      'Obserwujesz już 10 cen. Zatrzymaj jedną w Ustawienia → Karty.';

  @override
  String get cardFaresWatchFailed =>
      'Nie udało się zmienić obserwacji ceny. Spróbuj ponownie.';

  @override
  String get cardFaresFlagSeparate => 'Oddzielne bilety';

  @override
  String get cardFaresFlagOvernight => 'Nocna przesiadka';

  @override
  String get cardFaresFlagAirport => 'Zmiana lotniska';

  @override
  String get cardFaresFlagShort => 'Krótka przesiadka';

  @override
  String get cardFaresFlagLong => 'Długa przesiadka';

  @override
  String get cardFaresNoteSeparate =>
      'Różne linie na jednej trasie, więc mogą to być oddzielne bilety. Jeśli spóźnisz się na przesiadkę, kolejny lot może nie być chroniony. Sprawdź w witrynie rezerwacyjnej.';

  @override
  String get cardFaresNoteOvernight => 'Jedna przesiadka wypada w nocy.';

  @override
  String get cardFaresNoteAirport => 'Połączenie odlatuje z innego lotniska.';

  @override
  String get cardFaresNoteShort => 'Przesiadka trwa krócej niż godzinę.';

  @override
  String get cardFaresNoteLong => 'Przesiadka trwa ponad 8 godzin.';

  @override
  String get cardFaresOutbound => 'Wylot';

  @override
  String get cardFaresReturn => 'Powrót';

  @override
  String cardFaresEmissions(int kg) {
    return 'Około $kg kg CO₂ na osobę';
  }

  @override
  String cardFaresLayover(String time, String place) {
    return '$time przesiadki w $place';
  }

  @override
  String cardFaresLeaveFrom(String place) {
    return 'kolejny lot odlatuje z: $place';
  }

  @override
  String get cardFaresViewFailed => 'Nie udało się wczytać tych cen.';

  @override
  String get cardFaresTryAgain => 'Spróbuj ponownie';

  @override
  String get cardFaresMorning => 'Rano';

  @override
  String get cardFaresAfternoon => 'Po południu';

  @override
  String get cardFaresEvening => 'Wieczorem';

  @override
  String get cardFaresNight => 'W nocy';

  @override
  String get cardFaresTime => 'Godzina';

  @override
  String get cardFaresAirlines => 'Linie lotnicze';

  @override
  String get cardFaresBagIncluded => 'Bagaż w cenie';

  @override
  String get cardFaresNoMatch => 'Żaden lot nie pasuje do tych filtrów.';

  @override
  String get cardFaresOpenInChat => 'Otwórz na czacie';

  @override
  String cardFaresOpenLabel(String route, String date) {
    return 'Pokaż loty $route dnia $date';
  }

  @override
  String get cardFaresEdit => 'Edytuj wyszukiwanie';

  @override
  String get cardFaresDetails => 'Szczegóły';

  @override
  String get cardFaresSinceStart => 'od rozpoczęcia obserwacji';

  @override
  String get cardFareCalOneWay => 'W jedną stronę';

  @override
  String cardFareCalReturn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Powrót po $n nocy',
      many: 'Powrót po $n nocach',
      few: 'Powrót po $n nocach',
      one: 'Powrót po $n nocy',
    );
    return '$_temp0';
  }

  @override
  String get cardFareCalLow => 'Niska';

  @override
  String get cardFareCalUsual => 'Typowa';

  @override
  String get cardFareCalHigh => 'Wysoka';

  @override
  String cardFareCalCheapest(String day, String price) {
    return 'Najtaniej: $day · $price';
  }

  @override
  String get cardFareCalSeeFares => 'Zobacz ceny';

  @override
  String cardFareCalDay(String day, String price) {
    return '$day: $price';
  }

  @override
  String cardFareCalNoPrice(String day) {
    return '$day: brak ceny';
  }

  @override
  String cardFareExploreAnywhere(String from) {
    return 'Z $from · dokądkolwiek';
  }

  @override
  String cardFareExploreAbroad(String from) {
    return 'Z $from · za granicę';
  }

  @override
  String cardFareExploreDomestic(String from) {
    return 'Z $from · w kraju';
  }

  @override
  String cardFareExploreCountry(String from, String country) {
    return '$from → $country';
  }

  @override
  String cardFareExploreUnder(String price) {
    return 'poniżej $price';
  }

  @override
  String get cardFlightSearchTitle => 'Szukaj lotów';

  @override
  String get cardFlightSearchReturn => 'W obie strony';

  @override
  String get cardFlightSearchOneWay => 'W jedną stronę';

  @override
  String get cardFlightSearchFrom => 'Z';

  @override
  String get cardFlightSearchTo => 'Do';

  @override
  String get cardFlightSearchPlaceHint => 'Miasto lub lotnisko';

  @override
  String get cardFlightSearchAnywhere => 'Dokądkolwiek';

  @override
  String get cardFlightSearchSwap => 'Zamień miejsca';

  @override
  String get cardFlightSearchPickDates => 'Wybierz daty';

  @override
  String get cardFlightSearchPickDate => 'Wybierz datę';

  @override
  String get cardFlightSearchWholeMonth => 'Cały miesiąc';

  @override
  String get cardFlightSearchNights => 'Liczba nocy';

  @override
  String get cardFlightSearchAdults => 'Dorośli';

  @override
  String get cardFlightSearchChildren => 'Dzieci (2–11 lat)';

  @override
  String get cardFlightSearchInfants => 'Niemowlęta (poniżej 2 lat)';

  @override
  String get cardFlightSearchNotNow => 'Nie teraz';

  @override
  String get cardFlightSearchSent => 'Szukanie…';

  @override
  String cardFlightSearchLabel(String route, String dates) {
    return 'Loty $route, $dates';
  }

  @override
  String get cardFareTrendNow => 'Najtaniej teraz';

  @override
  String cardFareTrendHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ostatniego $n dnia',
      many: 'Ostatnie $n dni',
      few: 'Ostatnie $n dni',
      one: 'Ostatni $n dzień',
    );
    return '$_temp0';
  }

  @override
  String cardFareTrendSeen(String low, String high) {
    return 'od $low do $high';
  }

  @override
  String get cardFareTrendNote =>
      'Tak wyglądały ceny dotąd, nie jest to prognoza. Mogą się zmienić w każdej chwili.';

  @override
  String get cardFareWatchesTitle => 'Obserwowane ceny';

  @override
  String get cardFareWatchesNone =>
      'Nie obserwujesz żadnych lotów. Naciśnij Obserwuj cenę na karcie lotów, żeby zacząć.';

  @override
  String get cardFareWatchesNoPrice => 'Jeszcze brak ceny';

  @override
  String cardFareWatchesTarget(String price) {
    return 'Cel $price';
  }

  @override
  String get cardFareWatchesAnyDrop => 'Dowolny duży spadek';

  @override
  String cardFareWatchesLow(String price) {
    return 'najniższa $price';
  }

  @override
  String cardFareWatchesEnds(String date) {
    return 'koniec: $date';
  }

  @override
  String get cardsFareWatches => 'Obserwowane ceny';

  @override
  String get cardsFareWatchesNone =>
      'Brak obserwowanych cen. Naciśnij Obserwuj cenę na karcie lotów, żeby dostać powiadomienie, gdy cena spadnie.';

  @override
  String cardsFareWatchLine(String price, String date) {
    return 'Teraz $price · koniec $date';
  }

  @override
  String get cardFromBot => 'Napisane przez bota; może zawierać błędy';

  @override
  String get cardFullRecipe => 'Pełny przepis';

  @override
  String get cardGate => 'Bramka';

  @override
  String get cardGo => 'Start';

  @override
  String get cardHeads => 'Orzeł';

  @override
  String get cardHolidays => 'Dni ustawowo wolne';

  @override
  String get cardHoursShort => 'godz.';

  @override
  String get cardHumidity => 'Wilgotność';

  @override
  String get cardItsTime => 'Już czas!';

  @override
  String get cardJustNow => 'przed chwilą';

  @override
  String get cardLast24h => 'Ostatnie 24 godziny';

  @override
  String get cardLast30Days => 'Ostatnie 30 dni';

  @override
  String get cardListen => 'Posłuchaj';

  @override
  String get cardLiveNow => 'Teraz';

  @override
  String get cardLongWeekend => 'Długi weekend';

  @override
  String get cardLostShort => 'P';

  @override
  String get cardMarket24h => 'Całą dobę';

  @override
  String get cardMarketCap => 'Kapitalizacja';

  @override
  String get cardMarketClosed => 'Zamknięte';

  @override
  String get cardMarketOpen => 'Otwarte';

  @override
  String get cardMarketPost => 'Po godzinach';

  @override
  String get cardMarketPre => 'Przed otwarciem';

  @override
  String get cardMessage => 'Wiadomość';

  @override
  String get cardMinutesShort => 'min';

  @override
  String get cardMoonFirstQuarter => 'Pierwsza kwadra';

  @override
  String get cardMoonFull => 'Pełnia';

  @override
  String get cardMoonLastQuarter => 'Ostatnia kwadra';

  @override
  String get cardMoonNew => 'Nów';

  @override
  String get cardMoonWaningCrescent => 'Ubywający sierp';

  @override
  String get cardMoonWaningGibbous => 'Ubywający garbaty';

  @override
  String get cardMoonWaxingCrescent => 'Przybywający sierp';

  @override
  String get cardMoonWaxingGibbous => 'Przybywający garbaty';

  @override
  String get cardMore => 'Więcej';

  @override
  String get cardNext24h => 'Następne 24 godziny';

  @override
  String get cardNoAlerts => 'Brak alertów';

  @override
  String get cardNoAlertsLong => 'Brak ostrzeżeń pogodowych dla tego miejsca.';

  @override
  String get cardNoChart => 'Brak wykresu dla tego zakresu';

  @override
  String get cardNoGames => 'Brak meczów';

  @override
  String get cardNoHolidays => 'Brak kolejnych świąt w tym roku.';

  @override
  String get cardNoQuakes => 'Brak trzęsień ziemi tej skali w ostatnim czasie.';

  @override
  String get cardNoStorms => 'Brak aktywnych';

  @override
  String get cardNoStormsLong => 'Obecnie nie ma aktywnych burz tropikalnych.';

  @override
  String get cardNotAdvice => 'To nie jest porada finansowa';

  @override
  String get cardNow => 'Teraz';

  @override
  String get cardNutritionFacts => 'Wartości odżywcze';

  @override
  String get cardOpen => 'Otwórz';

  @override
  String get cardOpenSource => 'Przesyłka';

  @override
  String get cardParcel => 'Paczka';

  @override
  String get cardParcelDelivered => 'Doręczona';

  @override
  String get cardParcelInTransit => 'W drodze';

  @override
  String get cardParcelOrdered => 'Utworzono etykietę';

  @override
  String get cardParcelOut => 'W doręczeniu';

  @override
  String get cardParcelProblem => 'Problem';

  @override
  String get cardParcelNoLive =>
      'Brak podglądu na żywo dla tego numeru tutaj. Najnowsze dane są na stronie przewoźnika.';

  @override
  String cardParcelTrackOn(String site) {
    return 'Śledź w $site';
  }

  @override
  String get cardPin => 'Przypnij do widżetów';

  @override
  String get cardPinFailed => 'Nie udało się przypiąć tej karty';

  @override
  String get cardPinned => 'Przypięto do widżetów';

  @override
  String get cardPinnedWaiting =>
      'Przypięto. Zezwól temu botowi na widżety, żeby zobaczyć ją tam';

  @override
  String get cardPlayedShort => 'M';

  @override
  String get cardPointsShort => 'Pkt';

  @override
  String get cardPrevClose => 'Poprz. zamkn.';

  @override
  String get cardPros => 'Zalety';

  @override
  String get cardProsCons => 'Zalety i wady';

  @override
  String get cardQuiz => 'Quiz';

  @override
  String get cardRain => 'Deszcz';

  @override
  String get cardRainChance => 'Szansa na opady';

  @override
  String get cardRandom => 'Losuj';

  @override
  String get cardReadMore => 'Czytaj więcej';

  @override
  String get cardReferenceRates =>
      'Kursy referencyjne banku centralnego, publikowane codziennie';

  @override
  String get cardRefresh => 'Odśwież';

  @override
  String get cardReport => 'Zgłoś błędne dane';

  @override
  String get cardReported => 'Dziękujemy, przyjrzymy się temu';

  @override
  String get cardSameTime => 'jednocześnie';

  @override
  String get cardScores => 'Wyniki';

  @override
  String get cardSecondsShort => 'sek.';

  @override
  String get cardServings => 'Porcje';

  @override
  String get cardShareImage => 'Udostępnij jako obraz';

  @override
  String cardShowMore(int count) {
    return 'Pokaż więcej ($count)';
  }

  @override
  String get cardShowLess => 'Pokaż mniej';

  @override
  String cardSourcesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n źródła',
      many: '$n źródeł',
      few: '$n źródła',
      one: '1 źródło',
    );
    return '$_temp0';
  }

  @override
  String get cardSourcesTitle => 'Źródła';

  @override
  String get cardViewFullTable => 'Zobacz pełną tabelę';

  @override
  String get cardCopyTable => 'Kopiuj tabelę';

  @override
  String get cardStandings => 'Tabela';

  @override
  String get cardStorms => 'Burze tropikalne';

  @override
  String get cardSunMoon => 'Słońce i księżyc';

  @override
  String get cardSunrise => 'Wschód';

  @override
  String get cardSunset => 'Zachód';

  @override
  String get cardSwap => 'Zamień';

  @override
  String get cardSynonyms => 'Podobne:';

  @override
  String get cardTails => 'Reszka';

  @override
  String get cardTeam => 'Zespół';

  @override
  String get cardTerminal => 'Terminal';

  @override
  String get cardTimeIn => 'Czas w każdym miejscu';

  @override
  String get cardTimeline => 'Oś czasu';

  @override
  String get cardToday => 'Dzisiaj';

  @override
  String get cardTomorrow => 'Jutro';

  @override
  String get cardTranslation => 'Tłumaczenie';

  @override
  String get cardTsunami => 'Tsunami';

  @override
  String get cardUnpin => 'Usuń z widżetów';

  @override
  String get cardUnpinned => 'Usunięto z widżetów';

  @override
  String get cardUv => 'UV';

  @override
  String get cardUvExtreme => 'ekstremalny';

  @override
  String get cardUvHigh => 'wysoki';

  @override
  String get cardUvLow => 'niski';

  @override
  String get cardUvModerate => 'umiarkowany';

  @override
  String get cardUvVeryHigh => 'bardzo wysoki';

  @override
  String get cardVolume => 'Wolumen';

  @override
  String get cardWatchlist => 'Obserwowane';

  @override
  String get cardWeather => 'Pogoda';

  @override
  String get cardWeatherAlerts => 'Alerty pogodowe';

  @override
  String get cardWebsite => 'Strona internetowa';

  @override
  String get cardWind => 'Wiatr';

  @override
  String get cardWonShort => 'W';

  @override
  String get cardWorldClock => 'Zegar światowy';

  @override
  String get cardYesterday => 'Wczoraj';

  @override
  String get cardQuakesWorld => 'Najsilniejsze trzęsienia ziemi dzisiaj';

  @override
  String cardMinutesAgo(int n) {
    return '$n min temu';
  }

  @override
  String cardHoursAgo(int n) {
    return '$n godz. temu';
  }

  @override
  String cardStale(String ago) {
    return 'Nie udało się zaktualizować · $ago';
  }

  @override
  String cardUpdated(String ago) {
    return 'Zaktualizowano $ago';
  }

  @override
  String cardDelayed(int minutes) {
    return 'Opóźnienie $minutes min';
  }

  @override
  String cardHighLow(String high, String low) {
    return 'Maks. $high  Min. $low';
  }

  @override
  String cardFeelsLike(String temp) {
    return 'Odczuwalna $temp';
  }

  @override
  String cardNextDays(int n) {
    return '$n dni';
  }

  @override
  String cardUntil(String when) {
    return 'Do $when';
  }

  @override
  String cardAlertCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n aktywnego alertu',
      many: '$n aktywnych alertów',
      few: '$n aktywne alerty',
      one: '$n aktywny alert',
    );
    return '$_temp0';
  }

  @override
  String cardAqiMainPollutant(String pollutant) {
    return 'Głównie $pollutant';
  }

  @override
  String cardPollenKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'alder': 'Pyłek olchy',
      'birch': 'Pyłek brzozy',
      'grass': 'Pyłek traw',
      'mugwort': 'Pyłek bylicy',
      'olive': 'Pyłek oliwki',
      'ragweed': 'Pyłek ambrozji',
      'other': 'Pyłek',
    });
    return '$_temp0';
  }

  @override
  String cardDuration(int h, int m) {
    return '$h godz. $m min';
  }

  @override
  String cardGoldenHour(String time) {
    return 'Złota godzina od $time';
  }

  @override
  String cardMoonLit(int pct) {
    return 'Oświetlony w $pct%';
  }

  @override
  String cardMoonrise(String time) {
    return 'Wschód $time';
  }

  @override
  String cardMoonset(String time) {
    return 'Zachód $time';
  }

  @override
  String cardRangeChange(String range) {
    return 'Zmiana w okresie $range';
  }

  @override
  String cardUpDown(int up, int down) {
    return '$up w górę · $down w dół';
  }

  @override
  String cardRatesOf(String date) {
    return 'Kursy z dnia $date';
  }

  @override
  String cardAtTime(String when) {
    return 'O $when';
  }

  @override
  String cardInDays(int n) {
    return 'za $n dni';
  }

  @override
  String cardPercentThere(int pct) {
    return '$pct% drogi';
  }

  @override
  String cardQuakesNear(String place) {
    return 'Trzęsienia ziemi w pobliżu: $place';
  }

  @override
  String cardQuakeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trzęsienia ziemi',
      many: '$n trzęsień ziemi',
      few: '$n trzęsienia ziemi',
      one: '$n trzęsienie ziemi',
      zero: 'Brak',
    );
    return '$_temp0';
  }

  @override
  String cardDepth(String depth) {
    return 'głębokość $depth';
  }

  @override
  String cardAway(String distance) {
    return '$distance stąd';
  }

  @override
  String cardStormCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n aktywnego',
      many: '$n aktywnych',
      few: '$n aktywne',
      one: '$n aktywny',
    );
    return '$_temp0';
  }

  @override
  String cardAlertLevel(String level) {
    return 'Alert: $level';
  }

  @override
  String cardGameCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n meczu',
      many: '$n meczów',
      few: '$n mecze',
      one: '$n mecz',
    );
    return '$_temp0';
  }

  @override
  String cardLiveCount(int n) {
    return '$n na żywo';
  }

  @override
  String cardMinutes(int n) {
    return '$n min';
  }

  @override
  String cardExpected(String date) {
    return 'Spodziewane $date';
  }

  @override
  String cardCalories(int n) {
    return '$n kcal';
  }

  @override
  String cardStepsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kroku',
      many: '$n kroków',
      few: '$n kroki',
      one: '$n krok',
    );
    return '$_temp0';
  }

  @override
  String cardWins(int n) {
    return 'Wygrane $n';
  }

  @override
  String cardServingSize(String size) {
    return 'Porcja: $size';
  }

  @override
  String cardChecksPassed(int passed, int total) {
    return 'Sprawdzenia zakończone powodzeniem: $passed z $total';
  }

  @override
  String cardTotal(int n) {
    return 'Suma: $n';
  }

  @override
  String cardCalcAfterYears(int n) {
    return 'Po $n latach';
  }

  @override
  String get cardsSettingsTitle => 'Karty';

  @override
  String get cardsSettingsRow => 'Miasto domowe, jednostki i źródła danych';

  @override
  String get cardsSettingsIntro =>
      'Boty odpowiadają na pytania o pogodę, ceny, kursy, czas i inne tematy za pomocą kart z aktualnymi danymi. Twoje miasto domowe jest używane, gdy pytasz bez podania miejsca.';

  @override
  String get cardsSettingsSaveFailed =>
      'Nie udało się zapisać. Spróbuj ponownie.';

  @override
  String get cardsHomeCity => 'Miasto domowe';

  @override
  String get cardsHomeClear => 'Wyczyść';

  @override
  String get cardsHomeNone =>
      'Nie ustawiono. Dopóki nie wybierzesz miasta, boty używają głównego miasta twojej strefy czasowej.';

  @override
  String get cardsHomeSearch => 'Wyszukaj swoje miasto';

  @override
  String get cardsHomePrivacy =>
      'Zapisywane jest tylko miasto, nigdy twój adres; do serwisów pogodowych trafiają jedynie zaokrąglone współrzędne.';

  @override
  String get cardsUnits => 'Jednostki';

  @override
  String get cardsTemperature => 'Temperatura';

  @override
  String get cardsWind => 'Wiatr';

  @override
  String get cardsRain => 'Opady';

  @override
  String get cardsDistance => 'Odległość';

  @override
  String get cardsPrices => 'Ceny';

  @override
  String get cardsRedUp => 'Czerwony oznacza wzrost';

  @override
  String get cardsRedUpHint =>
      'Pokazuj rosnące ceny na czerwono, a spadające na zielono, jak na rynkach w Chinach, Japonii i Korei.';

  @override
  String get cardsSources => 'Źródła danych';

  @override
  String get cardsSourcesIntro =>
      'Karty podają skąd pochodzą ich dane i z kiedy. Zapewniają je te usługi:';

  @override
  String get cardFewerServings => 'Mniej porcji';

  @override
  String get cardMoreServings => 'Więcej porcji';

  @override
  String get cropTitle => 'Przesuń i dopasuj';

  @override
  String get cropDone => 'Gotowe';

  @override
  String get cropPosition => 'Położenie obrazu';

  @override
  String get cropMoveUp => 'Przesuń w górę';

  @override
  String get cropMoveDown => 'Przesuń w dół';

  @override
  String get cropMoveLeft => 'Przesuń w lewo';

  @override
  String get cropMoveRight => 'Przesuń w prawo';

  @override
  String get cropRotate => 'Obróć';

  @override
  String get cropMirror => 'Odbij';

  @override
  String get cropReset => 'Resetuj';

  @override
  String get cropZoom => 'Powiększenie';

  @override
  String get cropZoomIn => 'Powiększ';

  @override
  String get cropZoomOut => 'Pomniejsz';

  @override
  String get cropSoft => 'Mocne przybliżenie: obraz może być rozmyty';

  @override
  String get cropAnimatedStill => 'Animowane obrazy są nieruchome';

  @override
  String get cropBackground => 'Tło';

  @override
  String get cropBackgroundNone => 'Brak';

  @override
  String cropBackgroundBot(String name) {
    return 'Kolor $name';
  }

  @override
  String get cropBackgroundWhite => 'Białe';

  @override
  String get cropBackgroundBlack => 'Czarne';

  @override
  String get cropUnreadable =>
      'Tego obrazu nie można tutaj otworzyć. Spróbuj pliku JPEG lub PNG.';

  @override
  String cropTooBig(String size) {
    return 'Ten plik ma $size, powyżej limitu 40 MB.';
  }

  @override
  String get botPicture => 'Obrazek';

  @override
  String botPictureTitle(String name) {
    return 'Obrazek $name';
  }

  @override
  String botPictureChange(String name) {
    return 'Zmień obrazek $name';
  }

  @override
  String get botPicturePaste => 'Wklej obrazek';

  @override
  String get botPictureDraw => 'Wygeneruj z AI';

  @override
  String get botPictureDrawHelp => 'Casama rysuje dwie propozycje do wyboru';

  @override
  String get botPictureRecrop => 'Przytnij ponownie';

  @override
  String get botPictureMascot => 'Użyj maskotki';

  @override
  String get botPictureRemove => 'Usuń obrazek';

  @override
  String get botPictureRecent => 'Ostatnie';

  @override
  String get botPictureUpdated => 'Zaktualizowano obrazek';

  @override
  String get botPictureRemoved => 'Usunięto obrazek';

  @override
  String get botPictureFailed => 'Nie udało się zapisać obrazka';

  @override
  String botPictureDrop(String name) {
    return 'Upuść, żeby ustawić jako obrazek $name';
  }

  @override
  String botPictureUseAs(String name) {
    return 'Użyj jako obrazka $name';
  }

  @override
  String get botPictureUseAsBot => 'Użyj jako obrazka bota';

  @override
  String get botPictureWhichBot => 'Który bot ma dostać ten obrazek?';

  @override
  String botDrawTitle(String name) {
    return 'Obrazek dla $name';
  }

  @override
  String get botDrawIntro =>
      'Wybierz styl, dopisz kilka słów, jeśli chcesz, a Casama narysuje dwa obrazki do wyboru.';

  @override
  String get botDrawDescribe => 'Opisz go (opcjonalnie)';

  @override
  String get botDrawHint => 'Przyjazna sowa w okularach do czytania';

  @override
  String get botDrawMake => 'Utwórz 2';

  @override
  String get botDrawMore => 'Utwórz 2 kolejne';

  @override
  String get botDrawPick => 'Naciśnij wybrany, żeby go użyć';

  @override
  String get botDrawCost =>
      'Każdy obrazek zużywa kredyty na obrazy, jak każdy obrazek tworzony przez Casama.';

  @override
  String get botDrawWorking => 'Rysowanie…';

  @override
  String get botDrawStyleCloud => 'Casama Cloud';

  @override
  String get botDrawStyleSoft3d => 'Miękkie 3D';

  @override
  String get botDrawStyleWatercolor => 'Akwarela';

  @override
  String get botDrawStyleFlat => 'Płaska ikona';

  @override
  String get botDrawStylePixel => 'Pixel Art';

  @override
  String get botDrawStyleLine => 'Rysunek liniowy';

  @override
  String get botDrawStylePhoto => 'Zdjęcie';

  @override
  String get sharePictureStays =>
      'Jego obrazek zostaje w tej przestrzeni roboczej: kopia dostaje wcześniejszą maskotkę albo inicjały.';

  @override
  String savedResetRefills(String amount) {
    return 'Uzupełnia $amount kredytów';
  }

  @override
  String get savedResetClearsDaily => 'Czyści dzisiejszy limit';

  @override
  String get savedResetGivesHours => 'Przywraca godziny komputera';

  @override
  String savedResetDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count dnia',
      many: 'Zostało $count dni',
      few: 'Zostały $count dni',
      one: 'Został $count dzień',
      zero: 'Wygasa dzisiaj',
    );
    return '$_temp0';
  }

  @override
  String get modelsTitle => 'Modele';

  @override
  String get modelsRowHelp => 'Modele Casama lub własne klucze';

  @override
  String get modelsIntro =>
      'Wybierz, czy Casama uruchamia twoje boty, czy podłączysz własne klucze do modeli. Klucze są przechowywane w postaci zaszyfrowanej i nigdy nie są pokazywane ponownie.';

  @override
  String get whoRunsYourBots => 'Kto uruchamia twoje boty';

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
      'Wliczone w twój plan; zużywa kredyty przestrzeni roboczej';

  @override
  String get whoRunsCasamaOffHelp => 'Wstrzymane w twoim obecnym planie';

  @override
  String get whoRunsOwn => 'Twój własny dostawca';

  @override
  String get whoRunsOwnHelp =>
      'Rozliczane bezpośrednio przez dostawcę; nie zużywa kredytów Casama';

  @override
  String get whoRunsCasamaShort => 'Modele Casama, wliczone w twój plan';

  @override
  String get whoRunsCasamaCost => 'Zużywa kredyty';

  @override
  String get whoRunsOwnShort => 'Własne klucze, rozliczane przez dostawcę';

  @override
  String get whoRunsOwnCost => 'Bez kredytów Casama';

  @override
  String get whoRunsOwnNeedsKey =>
      'Żeby używać własnego dostawcy, najpierw dodaj od niego klucz czatu poniżej w sekcji Dodaj klucz.';

  @override
  String get whoRunsOwnNeedsModel =>
      'Wybierz model dla tego klucza poniżej, żeby przełączyć.';

  @override
  String get whoRunsAdminOnly =>
      'Tylko administratorzy przestrzeni roboczej mogą zmieniać, kto uruchamia twoje boty.';

  @override
  String get botModelSource => 'Źródło modelu';

  @override
  String get botModelSourceWorkspace =>
      'Domyślne ustawienie przestrzeni roboczej';

  @override
  String get botModelSourceCasama => 'Casama';

  @override
  String get botModelSourceOwn => 'Jeden z twoich kluczy';

  @override
  String get useCasamaFallback =>
      'Jeśli mój dostawca zawiedzie, użyj modeli Casama';

  @override
  String get useCasamaFallbackHelp =>
      'Gdy twój klucz osiągnie limit zapytań lub przydział, Casama przełączy się na własne modele, korzystając z kredytów przestrzeni roboczej.';

  @override
  String get keyCoversOpenRouter =>
      'Czat, obrazy, wideo, czytanie na głos, wiadomości głosowe i dyktowanie';

  @override
  String get keyCoversGoogle => 'Czat i rozmowy na żywo';

  @override
  String get keyCoversOpenAi => 'Czat i przeszukiwanie pamięci';

  @override
  String get keyCoversChat => 'Czat';

  @override
  String get ownProviderPrivacyNote =>
      'Przy własnym dostawcy do danych wysyłanych przez boty mają zastosowanie jego warunki. Ustawienie braku trenowania w Casama działa tylko z kluczem Casama.';

  @override
  String get creditsOwnProviderNote =>
      'Modele u własnego dostawcy nie zużywają kredytów.';

  @override
  String get routineWaitingForModel => 'Oczekiwanie na model';

  @override
  String get ownProviderRequiredTitle => 'Podłącz model, żeby rozmawiać dalej';

  @override
  String get ownProviderRequiredBody =>
      'Modele Casama nie są teraz dostępne w tym planie. Dodaj własny klucz modelu albo ulepsz plan.';

  @override
  String get modelNoToolsWarning =>
      'Ten model nie obsługuje narzędzi, więc bot może odpowiadać tylko tekstem.';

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
  String get appBrowserTitle => 'Przeglądarka na tym telefonie';

  @override
  String get appBrowserTitleMac => 'Przeglądarka na tym Macu';

  @override
  String get appBrowserTitleLinux => 'Przeglądarka na tym komputerze';

  @override
  String get appBrowserTitleWindows => 'Przeglądarka na tym komputerze PC';

  @override
  String get appBrowserHelp =>
      'Mała przeglądarka wewnątrz Casama, której dozwolone boty mogą używać, gdy patrzysz – tylko gdy ich czat jest otwarty na tym telefonie. Twoje logowania zostają na tym telefonie.';

  @override
  String get appBrowserHelpMac =>
      'Mała przeglądarka wewnątrz Casama, której dozwolone boty mogą używać, gdy patrzysz – gdy Casama jest otwarte na tym Macu. Twoje logowania zostają na tym Macu.';

  @override
  String get appBrowserHelpLinux =>
      'Mała przeglądarka wewnątrz Casama, której dozwolone boty mogą używać, gdy patrzysz – gdy Casama jest otwarte na tym komputerze. Twoje logowania zostają na tym komputerze.';

  @override
  String get appBrowserHelpWindows =>
      'Mała przeglądarka wewnątrz Casama, której dozwolone boty mogą używać, gdy patrzysz – gdy Casama jest otwarte na tym komputerze PC. Twoje logowania zostają na tym komputerze PC.';

  @override
  String get appBrowserSwitchHelp =>
      'Dozwolone boty mogą otwierać tutaj strony, gdy ich czat jest otwarty na tym telefonie.';

  @override
  String get appBrowserSwitchHelpMac =>
      'Dozwolone boty mogą otwierać tutaj strony, gdy Casama jest otwarte na tym Macu.';

  @override
  String get appBrowserSwitchHelpLinux =>
      'Dozwolone boty mogą otwierać tutaj strony, gdy Casama jest otwarte na tym komputerze.';

  @override
  String get appBrowserSwitchHelpWindows =>
      'Dozwolone boty mogą otwierać tutaj strony, gdy Casama jest otwarte na tym komputerze PC.';

  @override
  String get appBrowserOn => 'Wł.';

  @override
  String get appBrowserOff => 'Wył.';

  @override
  String appBrowserSwitchedOff(String reason) {
    return 'Wyłączone: $reason';
  }

  @override
  String get appBrowserReasonOff => 'jeszcze niedostępne.';

  @override
  String get appBrowserReasonNotTester => 'na razie tylko dla testerów.';

  @override
  String get appBrowserReasonSystemOff =>
      'jeszcze niedostępne na tym urządzeniu.';

  @override
  String get appBrowserReasonWorkspaceOff =>
      'administrator wyłączył to dla tej przestrzeni roboczej.';

  @override
  String get appBrowserReasonUnavailable =>
      'ten serwer nie ma połączeń urządzeń.';

  @override
  String get appBrowserReasonUnsupported =>
      'przeglądarka tego urządzenia nie może tego uruchomić.';

  @override
  String get appBrowserReasonNeedsMacos14 =>
      'wymaga systemu macOS 14 lub nowszego.';

  @override
  String appBrowserReasonNeedsWebkitgtk(String command) {
    return 'Zainstaluj WebKitGTK, żeby używać tu przeglądarki: $command';
  }

  @override
  String get appBrowserReasonNeedsWebview2 =>
      'Zainstaluj lub zaktualizuj Microsoft Edge WebView2, żeby używać tu przeglądarki.';

  @override
  String get appBrowserGetWebview2 => 'Pobierz WebView2';

  @override
  String get appBrowserReasonNoToken =>
      'Sparowano przy wcześniejszej instalacji. Włącz ponownie, żeby sparować to urządzenie.';

  @override
  String get appBrowserAllBots => 'Wszystkie twoje boty';

  @override
  String get appBrowserAllBotsHelp =>
      'Każdy bot, z którym możesz rozmawiać, może używać tej przeglądarki. Wyłącz, żeby wybrać konkretne boty.';

  @override
  String get appBrowserModeHeader => 'Gdy bot potrzebuje przeglądarki';

  @override
  String get appBrowserModeAlways => 'Zawsze to urządzenie';

  @override
  String get appBrowserModeAlwaysHelp =>
      'Boty otwierają każdą stronę tutaj, gdy masz otwarty ich czat. Ze swojego komputera korzystają tylko wtedy, gdy o to poprosisz.';

  @override
  String get appBrowserOpenTooltip => 'Otwórz przeglądarkę';

  @override
  String get appBrowserBotsBrowseHere => 'Boty przeglądają tutaj';

  @override
  String get appBrowserBotsBrowseHereHelp =>
      'Każda strona w twoich czatach otwiera się w tej przeglądarce, gdy patrzysz';

  @override
  String get appBrowserModeAsk => 'Pytaj, gdy to pomoże';

  @override
  String get appBrowserModeAskHelp =>
      'Zaproponuj wybór, gdy witryna wymaga logowania albo blokuje komputer bota.';

  @override
  String get appBrowserModeComputer => 'Zawsze komputer bota';

  @override
  String get appBrowserModeComputerHelp =>
      'Nigdy nie proponuj przeglądarki tego urządzenia, chyba że poprosisz o to na czacie.';

  @override
  String get appBrowserModeDevice => 'Preferuj to urządzenie';

  @override
  String get appBrowserModeDeviceHelp =>
      'Używaj przeglądarki tego urządzenia do logowań i zablokowanych witryn bez pytania.';

  @override
  String get appBrowserNeverAsk => 'Komputer bota (nie pytaj)';

  @override
  String get appBrowserDeviceMac => 'Mac';

  @override
  String get appBrowserDeviceLinux => 'Komputer z systemem Linux';

  @override
  String get appBrowserDeviceWindows => 'Komputer PC z systemem Windows';

  @override
  String get adminAppBrowserMacos => 'Mac (macOS 14+)';

  @override
  String get adminAppBrowserLinux => 'Linux (WebKitGTK 4.1+)';

  @override
  String get adminAppBrowserWindows => 'Windows (WebView2 120+)';

  @override
  String get browserWaiting =>
      'Czeka na ciebie. Zostaw ten czat otwarty, żeby kontynuować w przeglądarce.';

  @override
  String browserWaitingSite(String site) {
    return 'Czeka na ciebie. Zostaw ten czat otwarty, żeby kontynuować w witrynie $site w przeglądarce.';
  }

  @override
  String get browserWaitEnded =>
      'Zakończono oczekiwanie na twoją przeglądarkę.';

  @override
  String get browserHandBackWaiting =>
      'Twoja kolej w przeglądarce. Wykonaj krok na stronie, a potem naciśnij Oddaj kontrolę.';

  @override
  String browserHandBackWaitingSite(String site) {
    return 'Twoja kolej w $site. Wykonaj krok na stronie, a potem naciśnij Oddaj kontrolę.';
  }

  @override
  String get browserHandBackEnded =>
      'Zakończono oczekiwanie na oddanie kontroli nad przeglądarką.';

  @override
  String get browserChoiceCardLabel => 'Wybór przeglądarki';

  @override
  String browserChoiceTitle(String bot, String site) {
    return 'Gdzie $bot ma otworzyć $site?';
  }

  @override
  String get browserChoiceSubtitleSignIn =>
      'Ta witryna wymaga twojego logowania.';

  @override
  String browserChoiceSubtitleBlocked(String bot) {
    return 'Ta witryna zablokowała komputer bota $bot.';
  }

  @override
  String get browserChoiceOnPhone => 'Na tym telefonie';

  @override
  String get browserChoiceOnMac => 'Na tym Macu';

  @override
  String get browserChoiceOnLinux => 'Na tym komputerze';

  @override
  String get browserChoiceOnWindows => 'Na tym komputerze PC';

  @override
  String get browserChoiceOnDeviceHelp =>
      'Patrzysz i możesz zalogować się samodzielnie. To, co bot odczyta, trafia do AI.';

  @override
  String get browserChoiceInChrome => 'W twoim Chrome';

  @override
  String get browserChoiceInChromeHelp => 'Zalogowano już w twoich witrynach.';

  @override
  String browserChoiceOnComputer(String bot) {
    return 'Na komputerze bota $bot';
  }

  @override
  String get browserChoiceOnComputerHelp =>
      'Działa dalej, nawet gdy wyjdziesz.';

  @override
  String browserChoiceRemember(String site) {
    return 'Zapamiętaj dla $site';
  }

  @override
  String browserChoicePickedPhone(String site) {
    return 'Otwarto $site na tym telefonie';
  }

  @override
  String browserChoicePickedMac(String site) {
    return 'Otwarto $site na tym Macu';
  }

  @override
  String browserChoicePickedLinux(String site) {
    return 'Otwarto $site na tym komputerze';
  }

  @override
  String browserChoicePickedWindows(String site) {
    return 'Otwarto $site na tym komputerze PC';
  }

  @override
  String browserChoicePickedChrome(String site) {
    return 'Otwarto $site w twoim Chrome';
  }

  @override
  String browserChoicePickedComputer(String site, String bot) {
    return 'Otwarto $site na komputerze bota $bot';
  }

  @override
  String browserChoiceExpired(String bot) {
    return 'Brak odpowiedzi na czas; pozostało na komputerze bota $bot';
  }

  @override
  String get appBrowserConsentTitle =>
      'Pozwolić botom korzystać z przeglądarki w Casama?';

  @override
  String get appBrowserConsentPages =>
      'Strony, które bot tu odczytuje, są wysyłane do Casama i do modelu AI bota, tak samo jak strony odczytywane na jego komputerze.';

  @override
  String get appBrowserConsentSignIns =>
      'Twoje logowania zostają na tym urządzeniu. Boty nigdy nie widzą haseł, numerów kart ani kodów; wpisujesz je samodzielnie.';

  @override
  String get appBrowserConsentWatch =>
      'Działa tylko wtedy, gdy masz otwarty czat tego bota tutaj. W każdej chwili możesz patrzeć, przejąć kontrolę albo go zatrzymać.';

  @override
  String get appBrowserConsentYours =>
      'To, co przeglądasz samodzielnie, nigdy nie jest nigdzie wysyłane.';

  @override
  String get appBrowserBots => 'Boty, które mogą z niej korzystać';

  @override
  String get appBrowserBotsHelp =>
      'Z przeglądarki na tym urządzeniu mogą korzystać tylko włączone tutaj boty.';

  @override
  String get appBrowserNoBots => 'Brak botów.';

  @override
  String get appBrowserSites => 'Witryny';

  @override
  String get appBrowserSitesHelp =>
      'Witryny z odpowiedzią Zawsze lub Nigdy. Usuń witrynę, żeby pytanie pojawiło się następnym razem.';

  @override
  String get appBrowserNoSites =>
      'Brak witryn. Bot zapyta przy pierwszej próbie otwarcia witryny.';

  @override
  String appBrowserRemoveSite(String site) {
    return 'Usuń $site';
  }

  @override
  String get appBrowserKinds => 'Witryny domyślnie wyłączone';

  @override
  String get appBrowserKindsHelp =>
      'Te rodzaje witryn pozostają wyłączone, dopóki ich nie włączysz. Gdy jedna jest włączona, bot nadal pyta za każdym razem.';

  @override
  String get appBrowserKindBanking => 'Bankowość i płatności';

  @override
  String get appBrowserKindHealth => 'Zdrowie';

  @override
  String get appBrowserKindPasswords => 'Menedżery haseł';

  @override
  String get appBrowserKindGovernment => 'Dokumenty urzędowe';

  @override
  String get appBrowserSignIn => 'Zaloguj się w witrynie';

  @override
  String get appBrowserSignInHelp =>
      'Otwórz witrynę, zaloguj się samodzielnie, a potem pozwól botom z niej korzystać. Nic, co tam robisz, nie jest nigdzie wysyłane.';

  @override
  String get appBrowserClearData => 'Wyczyść dane przeglądania';

  @override
  String get appBrowserClearDataHelp =>
      'Wylogowuje tę przeglądarkę ze wszystkich witryn i usuwa zapisane przez nie dane.';

  @override
  String get appBrowserClearDataConfirm =>
      'Wyczyścić logowania i dane witryn w tej przeglądarce?';

  @override
  String get appBrowserClearDataDone => 'Wyczyszczono dane przeglądania';

  @override
  String get appBrowserUnpair => 'Rozparuj to urządzenie';

  @override
  String get appBrowserUnpairConfirm =>
      'Rozparować przeglądarkę tego urządzenia? Boty nie będą mogły z niej korzystać, dopóki nie włączysz jej ponownie.';

  @override
  String appBrowserWorking(String bot) {
    return '$bot pracuje';
  }

  @override
  String get appBrowserTakeOver => 'Przejmij kontrolę';

  @override
  String get appBrowserHandBack => 'Oddaj kontrolę';

  @override
  String get appBrowserYourTurn => 'Twoja kolej';

  @override
  String appBrowserPaused(String bot) {
    return '$bot jest wstrzymany, gdy korzystasz ze strony';
  }

  @override
  String get appBrowserAway => 'Wstrzymano: czat nie jest otwarty';

  @override
  String appBrowserDone(String bot) {
    return '$bot kończy pracę';
  }

  @override
  String appBrowserDoneFailed(String bot) {
    return '$bot zatrzymano przed ukończeniem';
  }

  @override
  String get appBrowserDoneHint =>
      'Odpowiedź jest na twoim czacie. Ta strona zostaje otwarta, jeśli chcesz się rozejrzeć.';

  @override
  String get appBrowserBackToChat => 'Wróć do czatu';

  @override
  String get appBrowserStayHere => 'Zostań tutaj';

  @override
  String get appBrowserAddress => 'Adres witryny';

  @override
  String get appBrowserBack => 'Wstecz';

  @override
  String get appBrowserForward => 'Dalej';

  @override
  String get appBrowserReload => 'Odśwież';

  @override
  String get appBrowserAllowSite => 'Pozwól moim botom korzystać z tej witryny';

  @override
  String appBrowserSiteAdded(String site) {
    return 'Dodano $site. Twoje boty mogą z niej korzystać tutaj.';
  }

  @override
  String get appBrowserAddressRefused => 'Tego adresu nie można tu otworzyć.';

  @override
  String get appBrowserSecure => 'Bezpieczne połączenie';

  @override
  String get appBrowserNotSecure => 'Niezabezpieczone';

  @override
  String get appBrowserCardLabel => 'Wbudowana przeglądarka';

  @override
  String appBrowserSiteAskTitle(String bot, String site) {
    return '$bot chce otworzyć $site';
  }

  @override
  String get appBrowserSiteAskHelp =>
      'W Casama na tym urządzeniu, z twoimi logowaniami. Opcja Zawsze pozwala na otwieranie tej witryny od teraz.';

  @override
  String get appBrowserSiteAskHelpMac =>
      'Na tym Macu, z twoimi logowaniami. Opcja Zawsze pozwala na otwieranie tej witryny od teraz.';

  @override
  String get appBrowserSiteAskHelpLinux =>
      'Na tym komputerze, z twoimi logowaniami. Opcja Zawsze pozwala na otwieranie tej witryny od teraz.';

  @override
  String get appBrowserSiteAskHelpWindows =>
      'Na tym komputerze PC, z twoimi logowaniami. Opcja Zawsze pozwala na otwieranie tej witryny od teraz.';

  @override
  String appBrowserSiteKindAsks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'banking': 'Witryny bankowe i płatności pytają za każdym razem.',
      'health': 'Witryny o zdrowiu pytają za każdym razem.',
      'passwords': 'Witryny menedżerów haseł pytają za każdym razem.',
      'government': 'Witryny urzędowe pytają za każdym razem.',
      'other': 'Te witryny pytają za każdym razem.',
    });
    return '$_temp0';
  }

  @override
  String get appBrowserOnce => 'Raz';

  @override
  String get appBrowserAlways => 'Zawsze';

  @override
  String get appBrowserNever => 'Nigdy';

  @override
  String appBrowserStepAskTitle(String bot) {
    return 'Pozwolić botowi $bot to zrobić?';
  }

  @override
  String get appBrowserStepAskHelp =>
      'W Casama na tym urządzeniu, z twoimi logowaniami.';

  @override
  String get appBrowserStepAskHelpMac => 'Na tym Macu, z twoimi logowaniami.';

  @override
  String get appBrowserStepAskHelpLinux =>
      'Na tym komputerze, z twoimi logowaniami.';

  @override
  String get appBrowserStepAskHelpWindows =>
      'Na tym komputerze PC, z twoimi logowaniami.';

  @override
  String appBrowserStepClick(String name) {
    return 'Naciśnij „$name”';
  }

  @override
  String appBrowserStepType(String name) {
    return 'Wpisz w „$name”';
  }

  @override
  String appBrowserStepPress(String name) {
    return 'Naciśnij klawisz w „$name”';
  }

  @override
  String appBrowserStepUpload(String name) {
    return 'Prześlij plik do „$name”';
  }

  @override
  String appBrowserStepOn(String step, String name) {
    return '$step: „$name”';
  }

  @override
  String get appBrowserDontAllow => 'Nie zezwalaj';

  @override
  String get appBrowserDeviceIos => 'iPhone';

  @override
  String get appBrowserDeviceAndroid => 'Telefon z Androidem';

  @override
  String get toolOnThisPhone => 'na tym urządzeniu';

  @override
  String get appBrowserWorkspaceSwitch =>
      'Boty we wbudowanych przeglądarkach członków';

  @override
  String get appBrowserWorkspaceSwitchHelp =>
      'Członkowie mogą pozwalać botom korzystać z przeglądarki wewnątrz Casama na swoim telefonie lub komputerze, gdy patrzą.';

  @override
  String appBrowserAwaySummary(String bot, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps kroku',
      many: '$steps kroków',
      few: '$steps kroki',
      one: '$steps krok',
    );
    return '$bot kontynuuje w czasie twojej nieobecności · $_temp0';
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
    return '$bot czeka na ciebie';
  }

  @override
  String get appBrowserNeedsYouBody => 'Otwórz Casama, żeby kontynuować.';

  @override
  String appBrowserStillUsingTitle(String bot) {
    return '$bot nadal używa twojej przeglądarki';
  }

  @override
  String get appBrowserStillUsingBody => 'Wróć, żeby udało się dokończyć.';

  @override
  String appBrowserFinishedTitle(String bot) {
    return '$bot zakończył pracę';
  }

  @override
  String appBrowserFinishedOnSiteTitle(String bot, String site) {
    return '$bot zakończył pracę w witrynie $site';
  }

  @override
  String get appBrowserFinishedBody => 'Naciśnij, żeby zobaczyć.';

  @override
  String get appBrowserKeepGoing => 'Kontynuuj po opuszczeniu aplikacji';

  @override
  String get appBrowserKeepGoingHelp =>
      'Dokańczaj zadania w przeglądarce w tle z cichym powiadomieniem (do 10 min, wstrzymuje przy niskim poziomie baterii).';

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
  String get vendorRenewalUsd => 'Koszt odnowienia (USD)';

  @override
  String get vendorRenewalMonths => 'Miesiące objęte odnowieniem';

  @override
  String get vendorSeeSpend => 'Zobacz wydatki';

  @override
  String get costSpent => 'Wydano';

  @override
  String get costCharged => 'Naliczono';

  @override
  String get costMargin => 'Marża';

  @override
  String get costMarginNone => 'Nic nie naliczono';

  @override
  String get costNotRecorded => 'Nie zapisano';

  @override
  String get costNotRecordedHint =>
      'Pokazuje, co to oznacza i których usług dotyczy';

  @override
  String get costNotRecordedHelp =>
      'Niektóre usługi raportują własną sumę. Gdy ich suma jest wyższa niż to, co zapisał ten serwer, różnica pojawia się tutaj. To realny wydatek nieprzypisany jeszcze do funkcji, klucza ani przestrzeni roboczej.';

  @override
  String get costNotRecordedWhy => 'Co usługi raportują powyżej tego';

  @override
  String get costNotRecordedNone => 'Zgodne z raportami usług';

  @override
  String get costNotRecordedAllMatch =>
      'Każda usługa raportująca sumę zgadza się z tym, co zapisał ten serwer.';

  @override
  String get costNotRecordedNoList =>
      'Lista usług nie jest teraz dostępna. Spróbuj ponownie za chwilę.';

  @override
  String get costNoVendorFigures => 'Żadna usługa nie zgłosiła sumy';

  @override
  String get costNoVendorFiguresHelp =>
      'Żadna usługa nie podała własnej sumy dla tego okresu, więc nie ma czego porównać.';

  @override
  String costNoFigureFrom(String names) {
    return 'Brak sumy od: $names';
  }

  @override
  String costServicesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usługi',
      many: '$count usług',
      few: '$count usługi',
      one: '$count usługa',
    );
    return '$_temp0';
  }

  @override
  String costTheySayWeRecorded(String theirs, String ours) {
    return 'Podają $theirs · u nas zapisano $ours';
  }

  @override
  String costReported(String theirs, String ours, String gap) {
    return 'Podają $theirs · u nas zapisano $ours · $gap nie zapisano';
  }

  @override
  String costReportedMatch(String theirs, String ours) {
    return 'Podają $theirs · u nas zapisano $ours · nic nie brakuje';
  }

  @override
  String get costNoVendorFigure =>
      'Ta usługa nie podała własnej sumy dla tego okresu.';

  @override
  String get costNoVendorFigureKind => 'Ta usługa nie raportuje własnej sumy.';

  @override
  String costUpdated(String when) {
    return 'Zaktualizowano $when';
  }

  @override
  String costVsBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'względem $days poprzedniego dnia',
      many: 'względem $days poprzednich dni',
      few: 'względem $days poprzednich dni',
      one: 'względem $days poprzedniego dnia',
    );
    return '$_temp0';
  }

  @override
  String get costChangeUnknown => 'brak wcześniejszego okresu do porównania';

  @override
  String get costChangeNew => 'Nowe';

  @override
  String get costChangeNewSpoken => 'nowe w tym okresie';

  @override
  String get costChangeFlat => 'bez zmian';

  @override
  String costChangeUp(String amount) {
    return 'wzrost o $amount';
  }

  @override
  String costChangeDown(String amount) {
    return 'spadek o $amount';
  }

  @override
  String costPoints(String count) {
    return '$count pkt proc.';
  }

  @override
  String get costOther => 'Inne';

  @override
  String get costNotLabelled => 'Bez etykiety';

  @override
  String get costNotLabelledHelp =>
      'Te koszty zapisano bez etykiety dla tego grupowania, więc nie można ich dalej podzielić. Nadal wchodzą w skład sumy.';

  @override
  String get costGroupService => 'Usługa';

  @override
  String get costGroupKey => 'Klucz';

  @override
  String get costGroupApp => 'Aplikacje i MCP';

  @override
  String get costGroupFeature => 'Funkcja';

  @override
  String get costGroupModel => 'Model';

  @override
  String get costGroupWorkspace => 'Przestrzeń robocza';

  @override
  String get costGroupBy => 'Grupuj według';

  @override
  String get costFilters => 'Filtry';

  @override
  String get costNoFilters =>
      'Brak. Otwórz wiersz i wybierz Pokaż w tabeli, żeby zawęzić widok.';

  @override
  String costFilterChip(String group, String value) {
    return '$group: $value';
  }

  @override
  String costRemoveFilter(String name) {
    return 'Usuń filtr $name';
  }

  @override
  String get costIncludeFixed => 'Uwzględnij stałe rachunki';

  @override
  String get costIncludeFixedHelp =>
      'Dodaje subskrypcje i odnowienia do pozycji Wydano, rozłożone równo na dni, które obejmują.';

  @override
  String get costOptions => 'Okres i filtry';

  @override
  String get costPeriod => 'Okres';

  @override
  String costPeriodDays(int days) {
    return '$days dni';
  }

  @override
  String get costPeriodCustom => 'Własny';

  @override
  String costLastDays(int days) {
    return 'Ostatnie $days dni';
  }

  @override
  String get costChangeDates => 'Zmień daty';

  @override
  String get costDone => 'Gotowe';

  @override
  String get costDaysUtc => 'Dni w strefie UTC.';

  @override
  String get costDailySpend => 'Dzienne wydatki';

  @override
  String costStackedBy(String group) {
    return 'Podział według: $group – największe pozycje, potem Inne.';
  }

  @override
  String costChartSemantics(
    int days,
    String total,
    String peakDay,
    String peakAmount,
  ) {
    return 'Wykres dziennych wydatków, $days dni, łącznie $total. Najwyższy dzień to $peakDay z kwotą $peakAmount.';
  }

  @override
  String costChartSemanticsEmpty(int days) {
    return 'Wykres dziennych wydatków, $days dni, brak wydatków.';
  }

  @override
  String get costSourceMetered => 'Rozliczane';

  @override
  String get costSourceCounted => 'Zliczone';

  @override
  String get costSourceFixed => 'Stałe';

  @override
  String get costSourceEstimated => 'Szacowane';

  @override
  String get costSourceMeteredHelp =>
      'Rzeczywisty koszt zapisany dla każdego wywołania.';

  @override
  String get costSourceCountedHelp =>
      'Liczba z tego serwera pomnożona przez cenę jednostkową.';

  @override
  String get costSourceFixedHelp =>
      'Rachunek rozłożony równo na dni, które obejmuje.';

  @override
  String get costSourceEstimatedHelp =>
      'Wyliczone na podstawie długości tekstu. Rzeczywisty koszt wynosi co najmniej tyle.';

  @override
  String get costEstimated => 'szacunkowo';

  @override
  String get costColShare => 'Udział';

  @override
  String get costColChange => 'Zmiana';

  @override
  String get costColCalls => 'Wywołania';

  @override
  String get costColSource => 'Źródło';

  @override
  String get costColFailed => 'Błędy';

  @override
  String get costColFees => 'Opłaty dostawcy';

  @override
  String get costColTokens => 'Koszt tokenów';

  @override
  String get costTokenCost => 'Koszt tokenów';

  @override
  String get costFailureRate => 'Odsetek błędów';

  @override
  String costSortBy(String column) {
    return 'Sortuj według: $column';
  }

  @override
  String costSortedAscending(String column) {
    return '$column, posortowano rosnąco';
  }

  @override
  String costSortedDescending(String column) {
    return '$column, posortowano malejąco';
  }

  @override
  String get costOpenRowHint => 'Otwiera szczegóły';

  @override
  String costSpokenSpent(String amount) {
    return 'wydano $amount';
  }

  @override
  String costSpokenFees(String amount) {
    return 'opłaty dostawcy $amount';
  }

  @override
  String costSpokenShare(String share) {
    return '$share sumy';
  }

  @override
  String costSpokenCalls(String count) {
    return 'wywołania: $count';
  }

  @override
  String costSpokenFailed(String rate) {
    return 'błędy: $rate';
  }

  @override
  String costSpokenTokens(String amount) {
    return 'szacowany koszt tokenów $amount';
  }

  @override
  String costSpokenCharged(String amount) {
    return 'naliczono $amount';
  }

  @override
  String costCallsCount(String count) {
    return 'wywołania: $count';
  }

  @override
  String costFailedShare(String rate) {
    return 'błędy: $rate';
  }

  @override
  String costTokensEstimated(String amount) {
    return '$amount tokenów, szacunkowo';
  }

  @override
  String get costOpenBilling => 'Otwórz stronę rozliczeń';

  @override
  String get costByDay => 'Według dnia';

  @override
  String get costSplitBy => 'Podziel według';

  @override
  String get costShowInTable => 'Pokaż w tabeli';

  @override
  String costShowInTableHelp(String name, String group) {
    return 'Zawęża tabelę do $name i grupuje według: $group.';
  }

  @override
  String get costNothingRecorded => 'Nic tu nie zapisano w tym okresie.';

  @override
  String costLastUsed(String when) {
    return 'ostatnio użyto $when';
  }

  @override
  String costMoreRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I jeszcze $count. Pokaż w tabeli.',
      many: 'I jeszcze $count. Pokaż w tabeli.',
      few: 'I jeszcze $count. Pokaż w tabeli.',
      one: 'I jeszcze $count. Pokaż w tabeli.',
    );
    return '$_temp0';
  }

  @override
  String get costKeyPurpose => 'Do czego służy';

  @override
  String get costKeyService => 'Usługa';

  @override
  String get costKeySetting => 'Ustawienie';

  @override
  String get costKeySetIn => 'Gdzie ustawiono';

  @override
  String get costKeyVault => 'Pozycja w skarbcu';

  @override
  String get costKeyStatus => 'Status';

  @override
  String get costKeyConfigured => 'Ustawiono';

  @override
  String get costKeyNotConfigured => 'Nie ustawiono';

  @override
  String get costKeyLastUsed => 'Ostatnie użycie';

  @override
  String get costKeyNotUsed => 'Nie w tym okresie';

  @override
  String get costKeyCap => 'Limit wydatków';

  @override
  String costKeyCapLeft(String left, String cap) {
    return 'zostało $left z $cap';
  }

  @override
  String costKeyCapUsed(String share) {
    return 'wykorzystano $share limitu';
  }

  @override
  String get costKeyNoCap => 'Brak';

  @override
  String costEmptyDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nic nie wydano przez $days dnia',
      many: 'Nic nie wydano przez te $days dni',
      few: 'Nic nie wydano przez te $days dni',
      one: 'Nic nie wydano przez $days dzień',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyRange => 'Nic nie wydano w te dni';

  @override
  String get costEmptyFiltered => 'Brak wydatków pasujących do tych filtrów';

  @override
  String get costEmptyGroup => 'Brak pozycji dla tego grupowania';

  @override
  String get costAppsNote =>
      'Aplikacje i serwery MCP: Wydano to kwota naliczona przez dostawcę. Koszt tokenów to szacunek kosztu ich wyników w tokenach modeli i jest już częścią wydatków na modele.';

  @override
  String costFixedLeftOut(String amount) {
    return 'Pominięto $amount ze stałych rachunków w tym okresie. Włącz Uwzględnij stałe rachunki, żeby to dodać.';
  }

  @override
  String costOwnKeys(String amount) {
    return 'Przestrzenie robocze zapłaciły $amount na własnych kluczach. To nie są pieniądze tego serwera, więc zostały pominięte.';
  }

  @override
  String get costOlderServerTitle => 'Ten serwer wymaga aktualizacji';

  @override
  String get costOlderServer =>
      'Koszty według usługi, klucza i aplikacji pojawią się w nowszej wersji serwera. Zaktualizuj serwer i sprawdź ponownie.';

  @override
  String get costCheckAgain => 'Sprawdź ponownie';

  @override
  String get costSpendCardTitle => 'Wydatki, ostatnie 30 dni';

  @override
  String get costSpendCardOpen => 'Koszty';

  @override
  String get costSpendCardHint => 'Otwiera kartę Koszty';

  @override
  String costSpendCardSemantics(String spent, String charged, String margin) {
    return 'Wydatki z ostatnich 30 dni: wydano $spent, naliczono $charged, marża $margin';
  }

  @override
  String get costSort => 'Sortuj według';

  @override
  String get costSortName => 'Nazwa';

  @override
  String get costByWorkspace => 'Według przestrzeni roboczej';

  @override
  String get costTopTools => 'Najczęstsze narzędzia';

  @override
  String get costToolList => 'Lista narzędzi wysłana do modelu';

  @override
  String costMoreTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I jeszcze $count narzędzia.',
      many: 'I jeszcze $count narzędzi.',
      few: 'I jeszcze $count narzędzia.',
      one: 'I jeszcze $count narzędzie.',
    );
    return '$_temp0';
  }

  @override
  String get telegramUseCasama => 'Użyj bota Telegram Casama';

  @override
  String telegramUseCasamaHelp(String bot) {
    return 'Rozmawiaj z $bot w Telegramie. Jedno naciśnięcie, bez konfiguracji.';
  }

  @override
  String get telegramOtherWorkspace =>
      'Twój Telegram jest połączony w innej przestrzeni roboczej. Połączenie tutaj przeniesie go.';

  @override
  String telegramLinkedTitle(String name) {
    return 'Telegram: $name';
  }

  @override
  String telegramGoesTo(String bot) {
    return 'Twoje wiadomości stamtąd trafiają do $bot.';
  }

  @override
  String telegramGoesElsewhere(String other, String bot) {
    return 'Twoje wiadomości stamtąd trafiają do $other. Naciśnij, żeby kierować je do $bot.';
  }

  @override
  String telegramNowGoesTo(String bot) {
    return 'Wiadomości z Telegrama trafiają teraz do $bot.';
  }

  @override
  String get telegramFinish => 'Dokończ w Telegramie';

  @override
  String get telegramFinishHelp =>
      'Naciśnij Start w Telegramie. Rób to tylko na własnym koncie Telegram. Widok zaktualizuje się po połączeniu.';

  @override
  String get telegramOpenAgain => 'Otwórz Telegram ponownie';

  @override
  String get telegramConnected => 'Telegram jest połączony';

  @override
  String telegramConnectedHelp(String name) {
    return 'Połączono jako $name. Pisz do bota w Telegramie w dowolnej chwili; czat widać też tutaj w kanale Ogólny.';
  }

  @override
  String get telegramConnectedHelpPlain =>
      'Pisz do bota w Telegramie w dowolnej chwili; czat widać też tutaj w kanale Ogólny.';

  @override
  String get telegramConnect => 'Połącz Telegram';

  @override
  String get telegramDisconnect => 'Odłącz Telegram';

  @override
  String get telegramDisconnectConfirm => 'Odłączyć Telegram?';

  @override
  String get telegramDisconnectHelp =>
      'Twoje boty przestaną odpowiadać w Telegramie. Historia czatu zostanie tutaj.';

  @override
  String get telegramPickBot => 'Wiadomości z Telegrama trafiają do';

  @override
  String get telegramNeedsBot =>
      'Najpierw utwórz bota, a potem połącz Telegram.';

  @override
  String get telegramNotOffered =>
      'Ten serwer nie ma własnego bota Telegram. Możesz podłączyć własnego bota w Aplikacjach do czatu wybranego bota.';

  @override
  String get chatAppsSettingsHelp =>
      'Rozmawiaj ze swoimi botami z aplikacji do czatu, których już używasz. Wiadomości trafiają do czatu Ogólny, więc możesz kontynuować tutaj.';

  @override
  String get chatAppsPerBot =>
      'Poczta i własne boty są konfigurowane osobno dla każdego bota: otwórz bota, a potem Aplikacje do czatu.';

  @override
  String get chatAppsRowHelp => 'Telegram, Discord, Slack i inne';

  @override
  String get chatAppsSlackHelp =>
      'Slack dodaje się dla każdej przestrzeni roboczej Slacka osobno, dla jednego bota. Wybierz bota, a potem Dodaj do Slacka.';

  @override
  String get chatAppsSlackPickBot => 'Dodaj Slacka dla';

  @override
  String get slackAnyoneInWorkspace =>
      'Każdy w tej przestrzeni roboczej Slacka';

  @override
  String get slackAnyoneInWorkspaceHelp =>
      'Każdy w tej przestrzeni roboczej może rozmawiać z botem, nie tylko osoby na liście. Zatwierdzenia nadal wymagają kogoś z listy.';

  @override
  String get discordUseCasama => 'Użyj bota Discord Casama';

  @override
  String discordUseCasamaHelp(String bot) {
    return 'Rozmawiaj z $bot na Discordzie. Zaloguj się przez Discord raz, a potem napisz do bota albo użyj /ask gdziekolwiek.';
  }

  @override
  String get discordOtherWorkspace =>
      'Twój Discord jest połączony w innej przestrzeni roboczej. Połączenie tutaj przeniesie go.';

  @override
  String discordLinkedTitle(String name) {
    return 'Discord: $name';
  }

  @override
  String discordNowGoesTo(String bot) {
    return 'Wiadomości z Discorda trafiają teraz do $bot.';
  }

  @override
  String get discordFinish => 'Dokończ na Discordzie';

  @override
  String get discordFinishHelp =>
      'Zaloguj się przez Discord w przeglądarce i zezwól Casama. Rób to tylko na własnym koncie Discord. Widok zaktualizuje się po połączeniu.';

  @override
  String get discordOpenAgain => 'Otwórz logowanie Discord jeszcze raz';

  @override
  String get discordConnected => 'Discord jest połączony';

  @override
  String discordConnectedHelp(String name) {
    return 'Połączono jako $name. Napisz do bota Casama na Discordzie albo użyj /ask gdziekolwiek; czat widać też tutaj w kanale Ogólny.';
  }

  @override
  String get discordConnectedHelpPlain =>
      'Napisz do bota Casama na Discordzie albo użyj /ask gdziekolwiek; czat widać też tutaj w kanale Ogólny.';

  @override
  String get discordConnect => 'Połącz Discord';

  @override
  String get discordDisconnect => 'Odłącz Discord';

  @override
  String get discordDisconnectConfirm => 'Odłączyć Discord?';

  @override
  String get discordDisconnectHelp =>
      'Twoje boty przestaną odpowiadać na Discordzie. Historia czatu zostanie tutaj.';

  @override
  String get discordPickBot => 'Wiadomości z Discorda trafiają do';

  @override
  String get discordNeedsBot => 'Najpierw utwórz bota, a potem połącz Discord.';

  @override
  String get discordNotOffered =>
      'Ten serwer nie ma własnej aplikacji Discord. Możesz podłączyć własną aplikację Discord w Aplikacjach do czatu wybranego bota.';

  @override
  String get inactiveAccountsNote =>
      'Jeśli przestaniesz używać Casama: po 30 dniach twoje rutyny i obserwacje zatrzymają się, dopóki nie wrócisz. Po 6 miesiącach zapisane pliki na komputerach zostaną usunięte, a po 12 miesiącach (24, jeśli na koncie była kiedykolwiek płatność) również samo konto. Zanim cokolwiek zostanie usunięte, wyślemy e-maila. Konta w płatnym planie nigdy nie są tym objęte.';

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
  String get inactivityModeOff => 'Wył.';

  @override
  String get inactivityModeReport => 'Raport';

  @override
  String get inactivityModeOn => 'Wł.';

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
    return 'aktywność $when';
  }

  @override
  String get inactivityStateResting => 'W spoczynku';

  @override
  String get inactivityStateFilesSoon => 'Wkrótce usunięcie plików';

  @override
  String get inactivityStateRemovalSoon => 'Wkrótce usunięcie';

  @override
  String get inactivityStateRemoving => 'W trakcie usuwania';

  @override
  String get inactivityKept => 'Zachowane';

  @override
  String get keepAccount => 'Zachowaj to konto';

  @override
  String get keepAccountHelp =>
      'Nigdy nie usypiane ani nie usuwane z powodu nieużywania';

  @override
  String get computerFilesRemoved => 'Usunięto zapisane pliki';

  @override
  String computerFilesRemovedHelp(String date) {
    return 'Ten komputer nie był używany przez 6 miesięcy, więc jego zapisane pliki usunięto $date. Zaczyna od zera.';
  }

  @override
  String get downloadSavedFiles => 'Pobierz zapisane pliki';

  @override
  String get downloadSavedFilesHelp =>
      'Archiwum .tar.gz katalogu domowego, bez wybudzania komputera';

  @override
  String get liveActivity => 'Aktywność na żywo';

  @override
  String get liveRowHelp =>
      'Lista oczekujących, rejestracje i pobrania na bieżąco';

  @override
  String get liveRefresh => 'Odśwież';

  @override
  String get liveTabActivity => 'Aktywność';

  @override
  String get liveTabAlerts => 'Alerty';

  @override
  String get liveGroupAll => 'Wszystko';

  @override
  String get liveGroupWaitlist => 'Lista oczekujących';

  @override
  String get liveGroupAccounts => 'Konta';

  @override
  String get liveGroupMoney => 'Pieniądze';

  @override
  String get liveGroupWebsite => 'Witryna';

  @override
  String get liveGroupGrowth => 'Wzrost';

  @override
  String get liveGroupSupport => 'Pomoc';

  @override
  String get liveKindWaitlistJoined => 'Dołączono do listy oczekujących';

  @override
  String get liveKindWaitlistAdmitted => 'Wpuszczono z listy oczekujących';

  @override
  String get liveKindSignup => 'Nowe konto';

  @override
  String get liveKindSignupRefused => 'Odrzucona rejestracja';

  @override
  String get liveKindFirstChat => 'Pierwszy czat';

  @override
  String get liveKindMilestone =>
      'Inne pierwsze razy (bot, komputer, rozmowa, rutyna)';

  @override
  String get liveKindSubscription => 'Nowa subskrypcja';

  @override
  String get liveKindSubscriptionEnded => 'Subskrypcja zakończona';

  @override
  String get liveKindPurchase => 'Kupiono kredyty';

  @override
  String get liveKindSupportTicket => 'Zgłoszenie do pomocy';

  @override
  String get liveKindFeedback => 'Opinia';

  @override
  String get liveKindAccountDeleted => 'Usunięto konto';

  @override
  String get liveKindDownloadClick => 'Kliknięcie pobierania';

  @override
  String get liveKindQrOpen => 'Otwarto kod QR pobierania';

  @override
  String get liveKindStartClick => 'Kliknięto Zacznij bezpłatnie';

  @override
  String get liveKindInviteOpen => 'Otwarto link zaproszenia';

  @override
  String get liveNow => 'teraz';

  @override
  String liveMinutesAgo(int minutes) {
    return '$minutes min';
  }

  @override
  String liveHoursAgo(int hours) {
    return '$hours godz.';
  }

  @override
  String get liveTestSent => 'Wysłano testowy alert na twoje urządzenia';

  @override
  String get liveTodayWaitlist => 'Dołączyli dziś';

  @override
  String get liveTodaySignups => 'Konta dziś';

  @override
  String get liveTodayDownloads => 'Pobrania dziś';

  @override
  String get liveTodayMoney => 'Przychód dziś';

  @override
  String get liveRetry => 'Spróbuj ponownie';

  @override
  String get liveEmpty =>
      'Jeszcze nic. Nowa aktywność pojawia się tutaj w ciągu sekund.';

  @override
  String get liveOlder => 'Pokaż starsze';

  @override
  String get liveAlertsHelp =>
      'Wybierz, co ma przychodzić powiadomieniem na telefony, Maki i przeglądarki. Gdy dzieje się dużo naraz, dostajesz jedno podsumowanie zamiast osobnych powiadomień.';

  @override
  String get livePauseAll => 'Wstrzymaj wszystkie alerty';

  @override
  String get livePauseAllHelp => 'Aktywność nadal pojawia się tutaj';

  @override
  String get liveSendTest => 'Wyślij alert testowy';

  @override
  String get liveSendTestHelp =>
      'Sprawdź, czy alerty docierają na to urządzenie';

  @override
  String get liveAlertsFooter =>
      'Alerty czekają w czasie ciszy nocnej (Ustawienia → Powiadomienia) i przychodzą potem jako jedno podsumowanie. W przeglądarce zezwól na powiadomienia dla tej witryny, żeby je tam odbierać.';

  @override
  String get liveStatusOn => 'Na żywo: odświeżanie co kilka sekund';

  @override
  String get liveStatusPaused => 'Na żywo. Alerty wstrzymane';

  @override
  String get liveGroupApp => 'Aplikacja';

  @override
  String get liveKindAppFirstOpen => 'Pierwsze otwarcie aplikacji';

  @override
  String get liveKindAppReinstall => 'Ponowna instalacja aplikacji';

  @override
  String get liveKindSigninStarted => 'Rozpoczęto logowanie';

  @override
  String get liveKindTrialStarted => 'Rozpoczęto okres próbny';

  @override
  String get liveKindRenewal => 'Odnowiono subskrypcję';

  @override
  String get liveKindRefund => 'Zwrot';

  @override
  String get liveKindDisputeOpened => 'Otwarto spór';

  @override
  String get liveKindPlanCancelFailed => 'Plan nie został anulowany';

  @override
  String get liveKindStoreReview => 'Recenzja w sklepie';

  @override
  String get liveKindStoreCrashes => 'Raporty o awariach ze sklepu';

  @override
  String get liveKindDay2Return => 'Powrót w 2. dniu';

  @override
  String get liveKindWeek1Return => 'Powrót w 1. tygodniu';

  @override
  String get liveKindDeviceGone => 'Aplikacja prawdopodobnie usunięta';

  @override
  String get liveKindPartnerInterest => 'Twórca zainteresowany Partnerami';

  @override
  String get liveKindCreatorOpen => 'Otwarto link twórcy';

  @override
  String get liveKindPartnerClaimed => 'Użyto kodu twórcy';

  @override
  String get liveKindGiftOpen => 'Otwarto link z prezentem';

  @override
  String get liveKindCompRedeemed => 'Wykorzystano plan podarunkowy';

  @override
  String get liveKindReferralRewarded => 'Zaproszenie przyniosło nagrodę';

  @override
  String get liveKindNewsletterConfirmed => 'Zapis na newsletter';

  @override
  String get liveKindTestimonialSubmitted => 'Opinia do sprawdzenia';

  @override
  String get liveKindMultiAccountCluster => 'Kilka kont na jednym urządzeniu';

  @override
  String get liveKindAbuseAutoAction => 'Wstrzymano nadmiarowe konta';

  @override
  String get liveDailyDigest => 'Poranne podsumowanie';

  @override
  String get liveDailyDigestHelp =>
      'Wczorajszy lejek i pobrania, o 9 w twojej strefie czasowej';

  @override
  String get liveFunnelClicks => 'Kliknięcia';

  @override
  String get liveFunnelOpens => 'Pierwsze otwarcia';

  @override
  String get liveFunnelSignups => 'Konta';

  @override
  String get liveFunnelChats => 'Pierwsze czaty';

  @override
  String get liveFunnelPaying => 'Płatne';

  @override
  String liveFunnelRate(String label, int percent) {
    return '$label · $percent%';
  }

  @override
  String get liveByPerson => 'Według osoby';

  @override
  String get liveSearch => 'Szukaj e-maila, kraju, źródła';

  @override
  String get liveNoMatches => 'Nic nie pasuje do tego wyszukiwania';

  @override
  String liveSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kroku',
      many: '$count kroków',
      few: '$count kroki',
      one: '$count krok',
    );
    return '$_temp0';
  }

  @override
  String get liveLikely => 'prawdopodobnie';

  @override
  String get liveStepClick => 'Kliknięto pobieranie';

  @override
  String get liveStepOpen => 'Otwarto aplikację';

  @override
  String get liveStepSignup => 'Założono konto';

  @override
  String get liveStepChat => 'Pierwszy czat';

  @override
  String get liveStepPaying => 'Płaci';

  @override
  String get liveJourneyTitle => 'Co się stało';

  @override
  String get liveJourneyVisitor => 'Odwiedzający';

  @override
  String get liveJourneyWho => 'Kto';

  @override
  String get liveJourneyFrom => 'Skąd';

  @override
  String get liveJourneyDevice => 'Urządzenie';

  @override
  String get liveJourneyTimeline => 'Oś czasu';

  @override
  String get liveJourneyNow => 'Teraz';

  @override
  String get liveJourneySource => 'Źródło';

  @override
  String get liveJourneyCampaign => 'Kampania';

  @override
  String get liveJourneyLanding => 'Pierwsza strona';

  @override
  String get liveJourneyClickedFrom => 'Kliknięto w';

  @override
  String get liveJourneyPlatform => 'Platforma';

  @override
  String get liveJourneyStore => 'Ze sklepu';

  @override
  String get liveJourneyVersion => 'Wersja';

  @override
  String get liveJourneyCountry => 'Kraj';

  @override
  String get liveJourneyLikelyHelp =>
      'Dopasowano do kliknięcia w witrynie według urządzenia, kraju i czasu, a nie po linku. Traktuj to jako przybliżenie.';

  @override
  String get liveJourneyPlan => 'Plan';

  @override
  String get liveJourneyMessages => 'Wysłane wiadomości';

  @override
  String get liveJourneyBots => 'Boty';

  @override
  String get liveJourneyDevices => 'Zalogowano na';

  @override
  String get liveJourneyLastActive => 'Ostatnia aktywność';

  @override
  String get liveJourneyJoined => 'Utworzono konto';

  @override
  String liveJourneyAfter(String gap) {
    return '$gap później';
  }

  @override
  String get liveJourneyNone => 'Nic więcej jeszcze o tej osobie nie wiadomo.';

  @override
  String get liveJourneyCopyEmail => 'Kopiuj e-mail';

  @override
  String get liveJourneyCopied => 'Skopiowano e-mail';

  @override
  String get liveJourneyOpenAdmin => 'Otwórz w panelu Admin';

  @override
  String get liveJourneyFullProfile => 'Pełny profil i użycie';

  @override
  String get liveJourneyGone =>
      'Ten wpis ma ponad 30 dni, więc jego szczegóły zniknęły.';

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
  String get planChangeTitle => 'Potwierdź zmianę planu';

  @override
  String planChangeSwitchTo(String plan) {
    return 'Przejdź na $plan';
  }

  @override
  String get planChangeChargedNow => 'Płatne teraz';

  @override
  String planChangeTaxIncluded(String tax) {
    return 'Zawiera podatek $tax';
  }

  @override
  String get planChangeCredit => 'Rozliczenie niewykorzystanego czasu';

  @override
  String planChangeThen(String amount, String period) {
    return 'Potem $amount / $period (przed podatkiem)';
  }

  @override
  String planChangeNextBilling(String date) {
    return 'Następne rozliczenie $date';
  }

  @override
  String get planChangeConfirmAndPay => 'Potwierdź i zapłać';

  @override
  String get planChangeHaveCode => 'Masz kod?';

  @override
  String get planChangeCodeLabel => 'Kod rabatowy';

  @override
  String get planChangeCodeHint => 'Wpisz kod';

  @override
  String get planChangeApply => 'Zastosuj';

  @override
  String get planChangeRemove => 'Usuń';

  @override
  String get planChangeDiscountApplied => 'Zastosowano rabat';

  @override
  String planChangePercentEveryRenewal(String percent) {
    return '$percent% taniej przy każdym odnowieniu';
  }

  @override
  String planChangePercentForRenewals(String percent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$percent% taniej przy $count odnowieniach',
      many: '$percent% taniej przy $count odnowieniach',
      few: '$percent% taniej przy $count odnowieniach',
      one: '$percent% taniej przy $count odnowieniu',
    );
    return '$_temp0';
  }

  @override
  String planChangeAmountEveryRenewal(String amount) {
    return '$amount taniej przy każdym odnowieniu';
  }

  @override
  String planChangeAmountForRenewals(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$amount taniej przy $count odnowieniach',
      many: '$amount taniej przy $count odnowieniach',
      few: '$amount taniej przy $count odnowieniach',
      one: '$amount taniej przy $count odnowieniu',
    );
    return '$_temp0';
  }

  @override
  String planChangePercentUntilPlanChange(String percent) {
    return '$percent% taniej przy każdym odnowieniu; kończy się przy kolejnej zmianie planu';
  }

  @override
  String planChangeAmountUntilPlanChange(String amount) {
    return '$amount taniej przy każdym odnowieniu; kończy się przy kolejnej zmianie planu';
  }

  @override
  String get planChangeInvalidCode => 'Tego kodu nie można użyć w tym planie.';

  @override
  String get planChangeCodeCostsMore =>
      'Ten kod zastąpiłby obecny rabat i kosztował więcej.';

  @override
  String get planChangeCodeEndsLasting =>
      'Ten kod zakończyłby twój obecny trwały rabat.';

  @override
  String get planChangeCodeNotBetter => 'Masz już taki sam lub lepszy rabat.';

  @override
  String planChangeReplacesPercent(String percent) {
    return 'Zastępuje obecny rabat $percent%';
  }

  @override
  String get planChangeReplacesDiscount => 'Zastępuje obecny rabat';

  @override
  String get planChangePriceMoved =>
      'Łączna kwota zmieniła się od otwarcia okna. Sprawdź zaktualizowaną kwotę i potwierdź ponownie.';

  @override
  String get planChangePeriodWeek => 'tydzień';

  @override
  String get planChangePeriodMonth => 'miesiąc';

  @override
  String get planChangePeriodYear => 'rok';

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
  String get partnerProgramTitle => 'Tworzysz filmy, posty albo newsletter?';

  @override
  String get partnerProgramSubtitle =>
      'Zarabiaj 30% z tego, co zapłacą polecone przez ciebie osoby, przez rok';

  @override
  String get partnerYourCode => 'Twój kod twórcy';

  @override
  String get partnerPaused => 'Wstrzymany';

  @override
  String get partnerPortal => 'Zarobki i wypłaty';

  @override
  String partnerShareText(String link, String code) {
    return 'Wypróbuj Casama – współpracowników AI, którzy pracują dla ciebie. Użyj mojego kodu $code przy rejestracji: $link';
  }

  @override
  String partnerSentBy(String name) {
    return '$name kieruje cię do Casama.';
  }

  @override
  String get partnerClaimed => 'Dodano kod twórcy. Witaj w Casama!';

  @override
  String partnerClaimedFrom(String name) {
    return 'Dziękujemy za wsparcie $name. Witaj w Casama!';
  }

  @override
  String get partnerErrNotFound =>
      'Taki kod twórcy nie istnieje. Sprawdź go i spróbuj ponownie.';

  @override
  String get partnerErrOwnCode =>
      'To twój własny kod. Udostępnij go swoim odbiorcom.';

  @override
  String get partnerErrWindowClosed =>
      'Kody twórców można wpisać tylko w pierwszych dniach po rejestracji.';

  @override
  String get partnerErrAlreadyPaying =>
      'Kody twórców są dla nowych kont, przed pierwszą płatnością.';

  @override
  String get partnerErrAlready => 'Wpisano już kod twórcy.';

  @override
  String get partnerErrReferred =>
      'Konto powstało z zaproszenia znajomego, więc nie można dodać kodu twórcy.';

  @override
  String get partnerErrOff => 'Kody twórców nie są dostępne na tym serwerze.';

  @override
  String get referralHaveCodeAny => 'Masz kod?';

  @override
  String get referralCodeHintAny => 'Kod znajomego lub twórcy';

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
  String get testimonialStateLive => 'Opublikowana';

  @override
  String get testimonialStateDraft => 'Szkic';

  @override
  String get testimonialStateHidden => 'Ukryta';

  @override
  String get testimonialStateWithdrawn => 'Wycofana';

  @override
  String get testimonialPlaceSiteHome => 'strona główna casama.ai';

  @override
  String get testimonialPlaceSitePricing => 'cennik casama.ai';

  @override
  String get testimonialPlaceAppPaywall => 'Plany w aplikacji';

  @override
  String get testimonialPlaceAppSignin => 'Logowanie w aplikacji';

  @override
  String get testimonialSourceEmail => 'E-mail';

  @override
  String get testimonialSourceInApp => 'W aplikacji';

  @override
  String get testimonialSourceOther => 'Inne';

  @override
  String testimonialStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gwiazdki',
      many: '$count gwiazdek',
      few: '$count gwiazdki',
      one: '$count gwiazdka',
    );
    return '$_temp0';
  }

  @override
  String get testimonialsLabel => 'Co mówią o Casama';

  @override
  String get testimonialAskTitle => 'Podoba ci się Casama?';

  @override
  String get testimonialAskSubtitle => 'Napisz w jednym zdaniu.';

  @override
  String get testimonialAskHint => 'Co ci się najbardziej podoba?';

  @override
  String testimonialAskConsent(String name) {
    return 'Wyrażam zgodę na cytowanie tego na casama.ai i w aplikacji z podpisem $name';
  }

  @override
  String get testimonialAskConsentAnonymous =>
      'Wyrażam zgodę na cytowanie tego na casama.ai i w aplikacji jako osoba korzystająca z Casama';

  @override
  String get testimonialAskSend => 'Wyślij';

  @override
  String get testimonialAskNotNow => 'Nie teraz';

  @override
  String get testimonialAskThanks => 'Dziękujemy! Czytamy każdą opinię.';

  @override
  String get communityTitle => 'Społeczność';

  @override
  String get communitySentence =>
      'Casama jest open source. Jeśli ci się przydaje, gwiazdka na GitHubie pomoże innym ją znaleźć.';

  @override
  String get communityStarOnGitHub => 'Gwiazdka na GitHubie';

  @override
  String get communityDiscord => 'Discord';

  @override
  String get communityDiscordHelp =>
      'Rozmawiaj z zespołem i innymi osobami korzystającymi z Casama';

  @override
  String get starAskTitle => 'Casama na GitHubie';

  @override
  String get starAskNotNow => 'Nie teraz';

  @override
  String get starAskHeadline => 'Casama jest open source';

  @override
  String get starAskBody =>
      'Każda linia kodu aplikacji jest na GitHubie i każdy może ją przeczytać. Jeśli Casama ci pomaga, gwiazdka ułatwi innym jej znalezienie.';

  @override
  String get starAskRepoLine => 'Aplikacje, pakiety SDK, CLI i serwer MCP';

  @override
  String get starAskFootnote =>
      'Otwiera GitHuba. Dodanie gwiazdki wymaga bezpłatnego konta GitHub.';

  @override
  String get cloudSignInTitle => 'Zaloguj się kontem Casama';

  @override
  String get cloudSignInBody =>
      'Bezpłatna licencja osobista pochodzi z twojego konta Casama. Na ten serwer trafia tylko sama licencja; twoje czaty zostają na serwerze.';

  @override
  String get cloudSignInEmail => 'E-mail';

  @override
  String get cloudSignInSendCode => 'Wyślij kod';

  @override
  String get cloudSignInCode => 'Kod z wiadomości e-mail';

  @override
  String get cloudSignInVerify => 'Zaloguj się';

  @override
  String cloudSignInCodeSent(String email) {
    return 'Wysłaliśmy kod na $email. Wpisz go tutaj.';
  }

  @override
  String get licenseSetupTitle => 'Odbierz bezpłatną licencję osobistą';

  @override
  String get licenseSetupBody =>
      'Ten serwer potrzebuje licencji, zanim boty będą mogły działać. Do użytku osobistego dla jednej osoby jest bezpłatna: zaloguj się kontem Casama, a licencja będzie odnawiać się automatycznie co 30 dni.';

  @override
  String get licensePersonalButton => 'Odbierz bezpłatną licencję osobistą';

  @override
  String get licensePersonalNote =>
      'Wersja osobista: jedna osoba, do użytku prywatnego, na własnym komputerze lub serwerze.';

  @override
  String get licenseBusinessTitle => 'Albo wpisz klucz wersji firmowej';

  @override
  String get licenseBusinessHint => 'Wklej swój klucz licencyjny';

  @override
  String get licenseBusinessSave => 'Użyj tego klucza';

  @override
  String licenseBusinessPrices(
    String monthlyPrice,
    String yearlyMonthlyPrice,
    String email,
  ) {
    return 'Używasz Casama w pracy lub w zespole? Wersja firmowa kosztuje $monthlyPrice za aktywną osobę miesięcznie ($yearlyMonthlyPrice przy rozliczeniu rocznym). Napisz na $email.';
  }

  @override
  String get licenseActivated =>
      'Licencja jest aktywna. Twoje boty mogą pracować.';

  @override
  String get licenseOtherServer => 'Użyj innego serwera';

  @override
  String get licenseRenew => 'Odnów';

  @override
  String get licenseRenewTitle => 'Odnów licencję tego serwera';

  @override
  String licenseGraceBanner(String date) {
    return 'Licencja tego serwera wygasła. Boty działają do $date; odnów ją przed tą datą.';
  }

  @override
  String get licenseGraceBannerSoon =>
      'Licencja tego serwera wygasła. Odnów ją wkrótce, żeby boty dalej działały.';

  @override
  String get licenseExpiredBanner =>
      'Licencja tego serwera wygasła, więc nowe uruchomienia botów są wstrzymane. Twoje dane są bezpieczne: nadal możesz się logować, czytać i eksportować. Odnów licencję, żeby ponownie uruchomić boty.';

  @override
  String get licenseErrorRequired =>
      'Ten serwer potrzebuje najpierw licencji. Odbierz bezpłatną licencję osobistą albo wpisz klucz firmowy.';

  @override
  String licenseErrorSeats(String email) {
    return 'Wszystkie stanowiska w licencji tego serwera są zajęte. Większa liczba osób wymaga wersji firmowej: napisz na $email.';
  }

  @override
  String get licenseErrorExpired =>
      'Licencja tego serwera wygasła, więc nowe uruchomienia botów są wstrzymane. Twoje dane są bezpieczne. Odnów licencję, żeby ponownie uruchomić boty.';

  @override
  String get licenseEditionPersonal => 'Osobista';

  @override
  String get licenseEditionTrial => 'Okres próbny';

  @override
  String get licenseEditionBusiness => 'Firmowa';

  @override
  String get licenseFeatureSso => 'SSO';

  @override
  String get licenseFeatureAuditExport => 'Eksport dziennika audytu';

  @override
  String get licenseFeatureAuditForwarding => 'Przekazywanie dziennika audytu';

  @override
  String get licenseFeatureRoles => 'Zaawansowane role';

  @override
  String get setupLicenseTitle => 'Bezpłatna licencja osobista';

  @override
  String get setupLicenseBody =>
      'Zaloguj się kontem Casama, żeby odebrać bezpłatną licencję osobistą dla tego serwera: jedna osoba, użytek prywatny. Możesz to zrobić też później.';

  @override
  String get setupLicenseSignIn => 'Zaloguj się przez Casama';

  @override
  String get setupLicenseReady => 'Twój serwer ma bezpłatną licencję osobistą.';

  @override
  String setupLicenseReadyFor(String email) {
    return 'Zalogowano jako $email. Twój serwer ma bezpłatną licencję osobistą.';
  }

  @override
  String get setupLicenseSkipped =>
      'Jeszcze brak licencji. Serwer poprosi o nią przy uruchomieniu.';

  @override
  String setupLicenseFailed(String error) {
    return 'Nie udało się utworzyć licencji osobistej ($error). Serwer poprosi o nią przy uruchomieniu.';
  }

  @override
  String get setupDockerMissingBodyWindows =>
      'Serwer Casama działa w aplikacji Docker Desktop – bezpłatnym programie używającym WSL 2 do odizolowania go od reszty komputera.';

  @override
  String get setupDockerStep1Windows =>
      'Uruchom pobrany instalator i pozostaw włączoną opcję „Use WSL 2”.';

  @override
  String localUpdateAvailable(String version) {
    return 'Aktualizacja serwera jest gotowa: $version';
  }

  @override
  String get localUpdateButton => 'Aktualizuj';

  @override
  String get localUpdateLater => 'Później';

  @override
  String localUpdateTitle(String version) {
    return 'Zaktualizuj serwer do wersji $version';
  }

  @override
  String get localUpdateBody =>
      'Najpierw tworzona jest kopia bazy danych. Jeśli nowa wersja nie uruchomi się, serwer wróci do obecnej wersji.';

  @override
  String localUpdateDone(String version) {
    return 'Zaktualizowano do wersji $version.';
  }

  @override
  String get localUpdateRolledBack =>
      'Nowa wersja nie uruchomiła się, więc serwer wrócił do poprzedniej wersji. Nic nie zginęło, a kopia zapasowa bazy danych została zapisana.';

  @override
  String localUpdateFailed(String detail) {
    return 'Aktualizacja nie powiodła się: $detail';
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
  String get shCloudScreenTitle => 'Modele Casama Cloud';

  @override
  String get shCloudPitch =>
      'Modele Casama bez zarządzania kluczami. Rozliczane z planu Casama Cloud.';

  @override
  String get shCloudTurnOn => 'Włącz';

  @override
  String shCloudOnPaidBy(String workspace) {
    return 'Wł. · płaci $workspace';
  }

  @override
  String shCloudMemberState(String workspace) {
    return 'Casama Cloud, płaci $workspace';
  }

  @override
  String get shCloudMemberOff =>
      'Wyłączone. Tylko administrator tego serwera może to włączyć.';

  @override
  String get shCloudManage => 'Zarządzaj';

  @override
  String get shCloudSignInBody =>
      'Zaloguj się kontem Casama, żeby wybrać, kto płaci za modele Casama Cloud. Twoje boty, czaty i pamięć zostają na tym serwerze.';

  @override
  String shCloudSignedInAs(String email) {
    return 'Zalogowano w Casama Cloud jako $email';
  }

  @override
  String get shCloudOtherAccount => 'Użyj innego konta';

  @override
  String get shCloudContinue => 'Dalej';

  @override
  String get shCloudPayerTitle => 'Kto płaci?';

  @override
  String get shCloudPayerBody =>
      'Za modele Casama Cloud płaci przestrzeń robocza Casama Cloud, której jesteś właścicielem lub administratorem. Jej plan, wliczone użycie i limit dzienny są wspólne z resztą jej zasobów.';

  @override
  String get shCloudPayerNone =>
      'Nie prowadzisz jeszcze przestrzeni roboczej Casama Cloud. Utwórz jedną do rozliczeń; zacznie jako pusta.';

  @override
  String get shCloudCreateWorkspace => 'Utwórz';

  @override
  String shCloudWorkspaceNamed(String name) {
    return 'Przestrzeń robocza: $name';
  }

  @override
  String get shCloudNoPlan => 'Brak planu';

  @override
  String shCloudCovered(String plan) {
    return 'Twój plan $plan to obejmuje.';
  }

  @override
  String get shCloudPlanTitle => 'Wybierz plan';

  @override
  String get shCloudPlanBody =>
      'Modele Casama Cloud działają z każdym planem Casama Cloud: z takim samym wliczonym użyciem, limitem dziennym i doładowaniami jak w chmurze. Brak osobnej opłaty za własny serwer.';

  @override
  String get shCloudTryFirst => 'Wypróbuj najpierw';

  @override
  String shCloudTryFirstBody(String amount) {
    return 'Darmowe użycie na próbę: wiadomości za około $amount, raz na konto Casama. Nic nie trzeba kupować.';
  }

  @override
  String get shCloudTrialUsed =>
      'Darmowe użycie na próbę zostało wykorzystane na tym koncie Casama. Wybierz plan, żeby kontynuować.';

  @override
  String get shCloudIntervalWeek => 'Tygodniowy';

  @override
  String get shCloudIntervalMonth => 'Miesięczny';

  @override
  String get shCloudIntervalYear => 'Roczny';

  @override
  String get shCloudWaitingForPlan =>
      'Dokończ płatność w przeglądarce. Ten ekran przejdzie dalej sam, gdy plan dotrze.';

  @override
  String get shCloudWaitingTimedOut =>
      'Plan jeszcze nie dotarł. Przetworzenie płatności może potrwać kilka minut.';

  @override
  String get shCloudCheckAgain => 'Sprawdź ponownie';

  @override
  String get shCloudGiftCode => 'Masz kod podarunkowy?';

  @override
  String get shCloudGiftCodeLabel => 'Kod podarunkowy';

  @override
  String get shCloudRedeem => 'Zrealizuj';

  @override
  String get shCloudNoWayToBuy =>
      'Planów nie można kupić w tej aplikacji. Kup plan na casama.ai na to samo konto, a potem sprawdź ponownie tutaj.';

  @override
  String get shCloudPurchasePending =>
      'Twój zakup czeka na zatwierdzenie. Ekran przejdzie dalej, gdy płatność przejdzie.';

  @override
  String get shCloudPurchaseFailed =>
      'Zakup nie przeszedł. Nic nie zostało pobrane.';

  @override
  String get shCloudConnecting => 'Łączenie tego serwera z Casama Cloud…';

  @override
  String get shCloudLoading => 'Wczytywanie…';

  @override
  String get shCloudReviewTitle => 'Sprawdź przed włączeniem';

  @override
  String get shCloudReviewPays => 'Kto płaci';

  @override
  String shCloudReviewPaysLine(String plan, String workspace, String email) {
    return '$plan w $workspace ($email)';
  }

  @override
  String shCloudReviewTrialLine(String workspace, String email) {
    return 'Darmowe użycie na próbę w $workspace ($email)';
  }

  @override
  String get shCloudReviewBots => 'Które boty przełączyć';

  @override
  String get shCloudReviewAll => 'Wszystkie boty';

  @override
  String get shCloudReviewNoKey => 'Tylko boty bez działającego klucza';

  @override
  String get shCloudReviewPick => 'Wybierz boty';

  @override
  String get shCloudReviewNoBots =>
      'Ten serwer nie ma jeszcze botów. Nowe boty mogą używać Casama Cloud.';

  @override
  String get shCloudReviewDefault => 'Nowe boty też używają Casama Cloud';

  @override
  String shCloudFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String shCloudToCloud(String model) {
    return '$model (Casama Cloud)';
  }

  @override
  String get shCloudCloudModel => 'Model Casama Cloud';

  @override
  String get shCloudNoKeyYet => 'Brak działającego klucza';

  @override
  String shCloudStepDown(String from) {
    return 'Odpowiedzi mogą być krótsze lub mniej dokładne niż przy $from. Sprawdź najpierw na jednym bocie.';
  }

  @override
  String get shCloudReviewJobs => 'Pamięć, obrazy i głos';

  @override
  String get shCloudJobMemory => 'Przeszukiwanie pamięci';

  @override
  String get shCloudJobImages => 'Obrazy';

  @override
  String get shCloudJobTts => 'Czytanie na głos';

  @override
  String get shCloudJobStt => 'Dyktowanie';

  @override
  String get shCloudJobOwnKey => 'Twój własny klucz';

  @override
  String get shCloudJobMemoryOptIn => 'Używaj Casama Cloud także do pamięci';

  @override
  String get shCloudJobMemoryOptInHelp =>
      'Pamięć indeksuje się ponownie w tle; wyszukiwanie cały czas działa.';

  @override
  String get shCloudJobLiveNote =>
      'Rozmowy na żywo, połączenia telefoniczne i wideo nadal używają twoich własnych kluczy.';

  @override
  String get shCloudWhatGoes => 'Co trafia do Casama Cloud';

  @override
  String get shCloudReviewPrivacy =>
      'Wiadomości do modelu przechodzą przez Casama Cloud i nie są zapisywane. Użycie (model, tokeny, koszt) widać na rachunku Cloud. Boty, czaty, pamięć, pliki i komputery zostają na tym serwerze.';

  @override
  String get shCloudWhatGoesLink => 'Co wysyła ten serwer';

  @override
  String get shCloudFallback =>
      'Gdy Casama Cloud się wyczerpie albo nie odpowiada, użyj mojego własnego klucza';

  @override
  String get shCloudFallbackHelp =>
      'Każda odpowiedź z własnego klucza zawiera taką informację.';

  @override
  String shCloudSeatsNote(int used, String plan, int seats) {
    final intl.NumberFormat usedNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String usedString = usedNumberFormat.format(used);
    final intl.NumberFormat seatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String seatsString = seatsNumberFormat.format(seats);

    return 'Liczba osób korzystających z tego serwera to $usedString, a plan $plan obejmuje $seatsString. Każda dodatkowa osoba jest rozliczana według stawki Casama Cloud za dodatkową osobę.';
  }

  @override
  String get shCloudApply => 'Włącz Casama Cloud';

  @override
  String get shCloudPickOne =>
      'Wybierz co najmniej jednego bota albo włącz dla nowych botów.';

  @override
  String get shCloudPolicyTitle => 'Kto może używać';

  @override
  String get shCloudPolicyEveryone => 'Każdy na tym serwerze';

  @override
  String get shCloudPolicyChosen => 'Tylko wybrane osoby';

  @override
  String shCloudPolicyChosenCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybrano $countString osoby',
      many: 'Wybrano $countString osób',
      few: 'Wybrano $countString osoby',
      one: 'Wybrano $countString osobę',
      zero: 'Nikogo jeszcze nie wybrano',
    );
    return '$_temp0';
  }

  @override
  String get shCloudDailyLimit => 'Limit dzienny na osobę';

  @override
  String get shCloudNoLimit => 'Bez limitu';

  @override
  String shCloudDailyLimitValue(String amount) {
    return '$amount dziennie';
  }

  @override
  String get shCloudPolicySaved => 'Zapisano';

  @override
  String get shCloudDoneTitle => 'Casama Cloud jest włączone';

  @override
  String shCloudDoneBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bota używa teraz Casama Cloud.',
      many: '$countString botów używa teraz Casama Cloud.',
      few: '$countString boty używają teraz Casama Cloud.',
      one: '$countString bot używa teraz Casama Cloud.',
      zero: 'Nowe boty używają Casama Cloud.',
    );
    return '$_temp0 Użycie widać na ekranie Użycie na tym serwerze oraz na rachunku Cloud.';
  }

  @override
  String shCloudSayHi(String bot) {
    return 'Przywitaj się z $bot';
  }

  @override
  String get shCloudDone => 'Gotowe';

  @override
  String get shCloudUsageTitle => 'Użycie';

  @override
  String shCloudIncludedLeft(String amount) {
    return 'Zostało $amount wliczonego użycia w tym miesiącu';
  }

  @override
  String shCloudToday(String spend, String cap) {
    return 'Dzisiaj: $spend z $cap';
  }

  @override
  String shCloudTodayNoCap(String spend) {
    return 'Dzisiaj: $spend';
  }

  @override
  String shCloudCredits(String amount) {
    return '$amount w kredytach';
  }

  @override
  String shCloudTrialLeft(String amount) {
    return 'Zostało $amount darmowego użycia na próbę';
  }

  @override
  String get shCloudPriceNote =>
      'Według cennika Casama Cloud. Te same wywołania widać na rachunku Cloud pod nazwą tego serwera.';

  @override
  String shCloudYourToday(String spend, String limit) {
    return 'Dzisiaj u ciebie: $spend z $limit';
  }

  @override
  String get shCloudWarnIncluded =>
      'Casama Cloud wykorzystało 80% wliczonego użycia w tym miesiącu.';

  @override
  String get shCloudWarnDaily =>
      'Casama Cloud wykorzystało 80% dzisiejszego limitu.';

  @override
  String get shCloudTopUp => 'Doładuj';

  @override
  String get shCloudUseOwnKey => 'Użyj własnego klucza';

  @override
  String get shCloudStopOutOfCredits =>
      'Casama Cloud wyczerpało limit użycia na ten miesiąc.';

  @override
  String shCloudStopDailyCap(String time) {
    return 'Dzisiejszy limit Casama Cloud został wyczerpany. Odnawia się o $time.';
  }

  @override
  String get shCloudStopDailyCapSoon =>
      'Dzisiejszy limit Casama Cloud został wyczerpany. Odnawia się jutro.';

  @override
  String shCloudStopPlanRequired(String workspace) {
    return 'Casama Cloud wymaga planu w przestrzeni $workspace.';
  }

  @override
  String shCloudStopPlanEnded(String workspace) {
    return 'Plan Casama Cloud w przestrzeni $workspace zakończył się.';
  }

  @override
  String shCloudStopSeats(String workspace) {
    return 'Plan w przestrzeni $workspace nie obejmuje wszystkich osób korzystających tu z Casama Cloud.';
  }

  @override
  String get shCloudStopMemberLimit =>
      'Osiągnięto dzisiejszy limit Casama Cloud na tym serwerze.';

  @override
  String get shCloudStopMemberNotAllowed =>
      'Administrator nie włączył jeszcze Casama Cloud dla twojego konta.';

  @override
  String get shCloudStopDisconnected =>
      'Casama Cloud zostało odłączone od tego serwera.';

  @override
  String get shCloudStopUnreachable =>
      'Brak połączenia z Casama Cloud w tej chwili. Ponowna próba…';

  @override
  String get shCloudSeePlans => 'Zobacz plany';

  @override
  String get shCloudRenew => 'Odnów';

  @override
  String get shCloudAskAdmin => 'Zapytaj administratora';

  @override
  String get shCloudAskAdminBody =>
      'Tylko administrator tego serwera może zmienić ustawienia Casama Cloud. Poproś jednego z nich; boty i rutyny ruszą dalej same, gdy problem zostanie rozwiązany.';

  @override
  String get shCloudReconnect => 'Połącz ponownie';

  @override
  String get shCloudFallbackActive =>
      'Tymczasem odpowiada twój własny klucz, a każda odpowiedź zawiera taką informację.';

  @override
  String get shCloudUseOwnKeyTitle => 'Używać tymczasem własnego klucza?';

  @override
  String get shCloudUseOwnKeyBody =>
      'Gdy Casama Cloud nie może odpowiadać, boty odpowiadają twoim własnym kluczem, a każda taka odpowiedź zawiera tę informację. Możesz to wyłączyć w każdej chwili na tym ekranie.';

  @override
  String get shCloudAddKeyFirst =>
      'Najpierw dodaj własny klucz na ekranie Modele.';

  @override
  String get shCloudRoutinesWait =>
      'Rutyny czekają i ruszają dalej same po naprawieniu połączenia.';

  @override
  String shCloudMemoryCatchingUp(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Pamięć nadrabia zaległości: $doneString z $totalString';
  }

  @override
  String get shCloudMemoryCatchingUpHelp =>
      'Wyszukiwanie używa słów dla zapisów w pamięci, które nie zostały jeszcze ponownie zindeksowane.';

  @override
  String shCloudMemberNotice(String workspace) {
    return 'Wiadomości do modelu przechodzą teraz przez Casama Cloud, opłacane przez $workspace.';
  }

  @override
  String get shCloudGotIt => 'Rozumiem';

  @override
  String shCloudChipPaidBy(String workspace) {
    return 'Płaci $workspace';
  }

  @override
  String get shCloudPaidBy => 'Płaci';

  @override
  String get shCloudChangePayer => 'Zmień';

  @override
  String get shCloudChangeBots => 'Zmień boty';

  @override
  String get shCloudFallbackSection => 'Gdy Casama Cloud nie może odpowiedzieć';

  @override
  String get shCloudTurnOff => 'Wyłącz';

  @override
  String get shCloudOffTitle => 'Wyłączyć Casama Cloud?';

  @override
  String get shCloudOffBody =>
      'Te boty wrócą do swojego poprzedniego klucza, jeśli nadal działa, albo do domyślnego klucza przestrzeni roboczej. Nic poza tym się nie zmienia i możesz włączyć je ponownie w każdej chwili.';

  @override
  String get shCloudOffBotsNone => 'Żaden bot nie używa teraz Casama Cloud.';

  @override
  String get shCloudOffDoneTitle => 'Casama Cloud jest wyłączone';

  @override
  String shCloudOffBackTo(String key) {
    return 'Powrót do: $key';
  }

  @override
  String get shCloudOffNeedsKey => 'Potrzebuje klucza';

  @override
  String get shCloudAddKey => 'Dodaj klucz';

  @override
  String get shCloudSignInAgain =>
      'Sesja Casama Cloud wygasła. Zaloguj się ponownie, żeby kontynuować.';

  @override
  String get cloudAccountSection => 'Konto Casama Cloud';

  @override
  String cloudAccountRow(String email) {
    return 'Zalogowano jako $email';
  }

  @override
  String get cloudAccountRowHelp =>
      'Używane do licencji tego serwera i modeli Casama Cloud';

  @override
  String get cloudAccountSignOut => 'Wyloguj się z Casama Cloud';

  @override
  String get cloudAccountSignOutBody =>
      'To urządzenie zapomni twoje logowanie do Casama Cloud. Ten serwer, jego licencja i modele Casama Cloud nadal działają.';

  @override
  String get cloudAccountDelete => 'Usuń konto Casama Cloud';

  @override
  String get cloudAccountDeleteHelp =>
      'Usuwa twoje konto w Casama Cloud. Ten serwer i jego dane zostają.';

  @override
  String cloudAccountDeleteConfirm(String email) {
    return 'Wpisz $email, żeby usunąć konto Casama Cloud. Przestrzenie robocze w chmurze, których jedynym właścicielem jesteś ty, zostaną usunięte, a modele Casama Cloud przestaną działać na opłacanych przez nie serwerach. Plan kupiony w przeglądarce anuluje się automatycznie. Plan kupiony w App Store lub Google Play nie anuluje się sam – anuluj go w tym sklepie.';
  }

  @override
  String cloudAccountDeleted(String date) {
    return 'Twoje konto Casama Cloud zostało usunięte. Jego dane zostaną trwale usunięte $date.';
  }

  @override
  String get wsMoveSettingsToCloud => 'Przenieś do Casama Cloud';

  @override
  String get wsMoveSettingsToServer => 'Przenieś na własny serwer';

  @override
  String get wsMoveSettingsHelp =>
      'Przenieś boty, czaty, pamięć i pliki tej przestrzeni roboczej na inny serwer';

  @override
  String get wsMoveTitle => 'Przenieś tę przestrzeń roboczą';

  @override
  String get wsMoveIntro =>
      'Wszystko przechodzi razem: boty, czaty, pamięć, rutyny, pliki i komputery. Gdy znajdzie się na miejscu, ta kopia pozostanie do odczytu, ale przestanie działać.';

  @override
  String get wsMoveCloudOption => 'Przenieś do Casama Cloud';

  @override
  String get wsMoveCloudOptionHelp =>
      'Zaloguj się kontem Casama i wybierz miejsce docelowe.';

  @override
  String get wsMoveServerOption => 'Przenieś na własny serwer';

  @override
  String get wsMoveServerOptionHelp =>
      'Na tamtym serwerze otwórz Ustawienia › Przenieś przestrzeń roboczą tutaj i skopiuj kod przeniesienia.';

  @override
  String get wsMoveInstallServer => 'Zainstaluj Casama Server';

  @override
  String get wsMoveInstallServerHelp =>
      'Nie masz jeszcze serwera? Najpierw uruchom go na tym komputerze.';

  @override
  String get wsMoveReceiveOption => 'Przenieś przestrzeń roboczą tutaj';

  @override
  String get wsMoveReceiveOptionHelp =>
      'Uzyskaj kod przeniesienia dla tej przestrzeni roboczej, żeby użyć go na serwerze, gdzie druga przestrzeń robocza jest teraz.';

  @override
  String get wsMoveOwnerOnly =>
      'Tylko właściciel przestrzeni roboczej może ją przenieść.';

  @override
  String get wsMoveCloudPickTitle => 'Dokąd ją przenieść?';

  @override
  String get wsMoveCloudNew => 'Nowa przestrzeń robocza';

  @override
  String wsMoveCloudNewHelp(String name) {
    return 'Zaczyna jako pusta w Casama Cloud, o nazwie $name.';
  }

  @override
  String get wsMoveCloudExistingHelp =>
      'Przeniesione elementy trafiają obok tego, co już tam jest. Powtarzające się nazwy dostają dopisek „(moved)”.';

  @override
  String get wsMoveServerTitle => 'Przenieś na własny serwer';

  @override
  String get wsMoveServerAddress => 'Adres serwera';

  @override
  String get wsMoveServerCode => 'Kod przeniesienia';

  @override
  String get wsMoveCheckButton => 'Sprawdź';

  @override
  String get wsMoveReceiveTitle => 'Przenieś przestrzeń roboczą tutaj';

  @override
  String wsMoveReceiveBody(String time, String name) {
    return 'Na serwerze, na którym jest teraz ta przestrzeń robocza, otwórz Ustawienia › Przenieś na własny serwer i wpisz ten adres oraz kod. Kod działa raz, do $time, i przenosi wszystko do $name.';
  }

  @override
  String get wsMoveReceiveAddress => 'Adres tego serwera';

  @override
  String get wsMoveReceiveCode => 'Kod przeniesienia';

  @override
  String get wsMoveCopy => 'Kopiuj';

  @override
  String get wsMoveCopied => 'Skopiowano';

  @override
  String get wsMoveCheckTitle => 'Gotowe do przeniesienia';

  @override
  String wsMoveCheckTo(String name) {
    return 'Do $name';
  }

  @override
  String wsMoveCheckSize(String size, int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minuty',
      many: '$minutesString minut',
      few: '$minutesString minuty',
      one: '$minutesString minuta',
    );
    return '$size do skopiowania, około $_temp0';
  }

  @override
  String wsMoveCheckPause(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minuty',
      many: '$minutesString minut',
      few: '$minutesString minuty',
      one: '$minutesString minutę',
    );
    return 'Pod koniec boty zatrzymują się na około $_temp0, a potem ruszają tam dalej.';
  }

  @override
  String get wsMoveCheckLongPause =>
      'To długa przerwa. Wybierz spokojny moment.';

  @override
  String get wsMoveCheckComes => 'Co przechodzi';

  @override
  String wsMoveCountBots(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString bota',
      many: '$nString botów',
      few: '$nString boty',
      one: '$nString bot',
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
      other: '$nString czatu',
      many: '$nString czatów',
      few: '$nString czaty',
      one: '$nString czat',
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
      other: '$nString zapisu w pamięci',
      many: '$nString zapisów w pamięci',
      few: '$nString zapisy w pamięci',
      one: '$nString zapis w pamięci',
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
      other: '$nString rutyny',
      many: '$nString rutyn',
      few: '$nString rutyny',
      one: '$nString rutyna',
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
      other: '$nString pliku',
      many: '$nString plików',
      few: '$nString pliki',
      one: '$nString plik',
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
      other: '$nString komputera',
      many: '$nString komputerów',
      few: '$nString komputery',
      one: '$nString komputer',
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
      other: '$nString osoby',
      many: '$nString osób',
      few: '$nString osoby',
      one: '$nString osoba',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveCheckAfter => 'Co będzie wymagać twojej uwagi potem';

  @override
  String wsMoveReconnect(String names) {
    return 'Zaloguj się tam ponownie do tych aplikacji: $names';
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
      other: '$nString osoby dostanie',
      many: '$nString osób dostanie',
      few: '$nString osoby dostaną',
      one: '$nString osoba dostanie',
    );
    return '$_temp0 zaproszenie e-mailem';
  }

  @override
  String chatMovedAuthorInvited(String name) {
    return '$name (zaproszenie wysłane)';
  }

  @override
  String get wsMoveChatgptPlans =>
      'Plany ChatGPT zostają. Zaloguj się tam ponownie do ChatGPT.';

  @override
  String wsMoveComputersNote(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString komputera uruchomi się',
      many: '$nString komputerów uruchomi się',
      few: '$nString komputery uruchomią się',
      one: '$nString komputer uruchomi się',
    );
    return '$_temp0 tam od zera, z przywróconym katalogiem domowym.';
  }

  @override
  String get wsMoveResetNote =>
      'Zatwierdzenia, pełny dostęp i dostęp do urządzenia zaczynają od domyślnych ustawień nowego serwera.';

  @override
  String get wsMoveBringKeys => 'Przenieś moje klucze';

  @override
  String wsMoveBringKeysHelp(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString klucza przejdzie',
      many: '$nString kluczy przejdzie',
      few: '$nString klucze przejdą',
      one: '$nString klucz przejdzie',
    );
    String _temp1 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'go',
      many: 'je',
      few: 'je',
      one: 'go',
    );
    return '$_temp0 razem z resztą, zaszyfrowany tak, żeby tylko nowy serwer mógł $_temp1 odczytać.';
  }

  @override
  String get wsMoveNoKeysHelp =>
      'Klucze do modeli i aplikacji do czatu dodasz tam ponownie.';

  @override
  String get wsMoveDoesntFit =>
      'Ta przestrzeń robocza nie mieści się w tamtym planie';

  @override
  String wsMoveNeedsPlan(String plan) {
    return 'Pasuje plan $plan. Wybierz go w Casama Cloud, a potem sprawdź ponownie.';
  }

  @override
  String wsMoveOverLine(String what, String have, String limit) {
    return '$what: $have z $limit';
  }

  @override
  String get wsMoveOverPeople => 'Osoby';

  @override
  String get wsMoveOverBots => 'Boty';

  @override
  String get wsMoveOverComputers => 'Komputery';

  @override
  String get wsMoveOverStorage => 'Miejsce na dysku';

  @override
  String get wsMoveUpdateSource =>
      'Zaktualizuj najpierw ten serwer. Jest starszy niż serwer, na który przenosisz.';

  @override
  String get wsMoveUpdateTarget =>
      'Serwer, na który przenosisz, wymaga najpierw aktualizacji.';

  @override
  String get wsMoveStart => 'Rozpocznij przenoszenie';

  @override
  String get wsMoveCheckAgain => 'Sprawdź ponownie';

  @override
  String get wsMoveProgressTitle => 'Przenoszenie';

  @override
  String get wsMoveStepStarting => 'Przygotowywanie';

  @override
  String get wsMoveStepCopying =>
      'Kopiowanie plików, gdy wszystko działa normalnie';

  @override
  String get wsMoveStepPausing =>
      'Wstrzymywanie botów do skopiowania ostatnich zmian';

  @override
  String get wsMoveStepFinishing => 'Wysyłanie czatów, pamięci i ustawień';

  @override
  String get wsMoveStepImporting => 'Nowy serwer wczytuje dane';

  @override
  String wsMoveProgressBytes(String done, String total) {
    return '$done z $total';
  }

  @override
  String get wsMoveProgressLeave =>
      'Możesz zamknąć aplikację. Przenoszenie trwa dalej, a po zakończeniu dostaniesz powiadomienie.';

  @override
  String get wsMoveFailedTitle => 'Przenoszenie zostało zatrzymane';

  @override
  String get wsMoveFailedBody =>
      'Nic się tu nie zmieniło: ta przestrzeń robocza działa dalej.';

  @override
  String get wsMoveTryAgain => 'Spróbuj ponownie';

  @override
  String get wsMoveNewCodeNeeded =>
      'Żeby spróbować ponownie, pobierz nowy kod przeniesienia.';

  @override
  String get wsMoveDoneTitle => 'Przeniesiono';

  @override
  String wsMoveDoneBody(String server) {
    return 'Wszystko dotarło na serwer $server.';
  }

  @override
  String get wsMoveDoneNeeds => 'Kilka spraw wymaga twojej uwagi tam:';

  @override
  String get wsMoveOpenThere => 'Otwórz tam';

  @override
  String wsMoveAfterReconnect(String name) {
    return 'Zaloguj się ponownie do $name';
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
      other: '$nString osoby dostało',
      many: '$nString osób dostało',
      few: '$nString osoby dostały',
      one: '$nString osoba dostała',
    );
    return '$_temp0 zaproszenie e-mailem';
  }

  @override
  String wsMoveAfterChatApp(String name) {
    return 'Połącz ponownie $name';
  }

  @override
  String wsMoveAfterWebhook(String name) {
    return 'Podaj nowy adres webhooka nadawcy dla $name';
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
      other: '$nString dnia',
      many: '$nString dni',
      few: '$nString dni',
      one: '$nString dzień',
    );
    return 'Webhooki nadal wysyłane tutaj są przekazywane dalej przez $_temp0.';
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
      other: 'dla $nString bota',
      many: 'dla $nString botów',
      few: 'dla $nString botów',
      one: 'dla $nString bota',
    );
    return 'Sprawdź zatwierdzenia $_temp0';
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
      other: 'dla $nString bota',
      many: 'dla $nString botów',
      few: 'dla $nString botów',
      one: 'dla $nString bota',
    );
    return 'Podłącz modele Casama Cloud w Ustawieniach albo wybierz inny model $_temp0';
  }

  @override
  String get wsMoveAfterKeys => 'Dodaj tam swoje klucze do modeli';

  @override
  String wsMoveAfterRenamed(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString pozycji dostało',
      many: '$nString pozycji dostało',
      few: '$nString pozycje dostały',
      one: '$nString pozycja dostała',
    );
    return '$_temp0 dopisek „(moved)”';
  }

  @override
  String get wsMoveAfterReindex =>
      'Przeszukiwanie pamięci nadrobi zaległości w ciągu kilku minut.';

  @override
  String get wsMoveAfterNothing => 'Nie trzeba nic więcej robić.';

  @override
  String get wsMoveSubTitle => 'Twoje subskrypcje';

  @override
  String get wsMoveSubToCloud =>
      'Boty w Casama Cloud działają na twoim planie w chmurze. Jeśli płacisz za wersję firmową dla tego serwera, anuluj ją, gdy przestanie być potrzebna.';

  @override
  String get wsMoveSubFromCloud =>
      'Twój plan Casama Cloud nadal się odnawia. Anuluj go, gdy już osiądziesz na własnym serwerze.';

  @override
  String get wsMoveSubManage => 'Zarządzaj planem';

  @override
  String get wsMovedTitle => 'Ta przestrzeń robocza została przeniesiona';

  @override
  String get wsMovedBodyCloud =>
      'Jest teraz w Casama Cloud. Zaloguj się tam, żeby kontynuować. Ta kopia jest tylko do odczytu.';

  @override
  String wsMovedBodyServer(String host) {
    return 'Jest teraz na $host. Zaloguj się tam, żeby kontynuować. Ta kopia jest tylko do odczytu.';
  }

  @override
  String get wsMovedSignInCloud => 'Zaloguj się w Casama Cloud';

  @override
  String wsMovedOpenServer(String host) {
    return 'Otwórz $host';
  }

  @override
  String get wsMovedViewOld => 'Zobacz starą kopię';

  @override
  String get languageDevice => 'Język urządzenia';

  @override
  String get shortcutQuickAsk => 'Szybkie pytanie';

  @override
  String shortcutAskBot(String name) {
    return 'Zapytaj: $name';
  }

  @override
  String shortcutRunRoutine(String name) {
    return 'Uruchom $name';
  }

  @override
  String get settingsWordsWorkspace =>
      'przestrzeń robocza przełącz zmień zespół organizacja firma rola workspace';

  @override
  String get settingsWordsAboutYou =>
      'profil nazwa imię zdjęcie awatar zaimki o mnie o tobie styl odpowiedzi fakty pamięć';

  @override
  String get settingsWordsPeople =>
      'członkowie zaproś zespół użytkownicy administratorzy role link zaproszenia kod dołącz usuń';

  @override
  String get settingsWordsWorkspaceSettings =>
      'przestrzeń robocza nazwa ikona logo szyfrowanie pamięć płatności stripe karta menedżery haseł bot do bota rozszerzenie chrome galeria pełny dostęp uprawnienia zatwierdzenia pytaj pomiń';

  @override
  String get settingsWordsSettingsDomains =>
      'domena strona internetowa witryna własna dns kup podłącz połącz witryny';

  @override
  String get settingsWordsUsage =>
      'koszt wydatki wydawanie pieniądze kredyty tokeny limity użycie';

  @override
  String get settingsWordsBilling =>
      'plan subskrypcja ulepsz pro plus max płatność faktura karta cennik';

  @override
  String get settingsWordsInviteFriends =>
      'polecenie bonus nagroda udostępnij zaproszenie kredyty';

  @override
  String get settingsWordsAdminConsole => 'konsola administratora admin panel';

  @override
  String get settingsWordsAppearance =>
      'motyw tryb ciemny tryb jasny nocny kolory czcionki rozmiar tekstu tło tapeta wygląd styl motywy efekty ruch animacje haptyka wibracje gładzik';

  @override
  String get settingsWordsQuietHours =>
      'nie przeszkadzać dnd sen wycisz wyciszenie cisza powiadomienia harmonogram';

  @override
  String get settingsWordsPushPrefsTitle =>
      'powiadomienia push alerty odpowiedzi dźwięki';

  @override
  String get settingsWordsCallFullScreenTitle =>
      'połączenia rozmowy telefon dzwonek ekran blokady pełny ekran przychodzące odbierz';

  @override
  String get settingsWordsEmailTips =>
      'e-mail newsletter wskazówki porady nowości wypisz się';

  @override
  String get settingsWordsGalleryDigestEmails =>
      'e-mail galeria podsumowanie miesięczne polecane';

  @override
  String get settingsWordsNewsletterTitle =>
      'e-mail newsletter miesięcznik nowości aktualizacje subskrybuj wypisz się';

  @override
  String get settingsWordsWakeWord =>
      'głos hej bez użycia rąk mikrofon słuchaj wybudzanie';

  @override
  String get settingsWordsShowBotSteps => 'kroki narzędzia szczegóły postęp';

  @override
  String get settingsWordsShowReplyUsage =>
      'koszt tokeny cena użycie na odpowiedź';

  @override
  String get settingsWordsCheckForUpdates =>
      'aktualizacja aktualizacje wersja ulepsz pobieranie automatyczne';

  @override
  String get settingsWordsOpenAtLogin =>
      'uruchamianie start logowanie rozruch włączaj automatycznie';

  @override
  String get settingsWordsIslandStartElsewhere =>
      'aktywność na żywo dynamic island ekran blokady inne urządzenia';

  @override
  String get settingsWordsShowBotsInNotch =>
      'wcięcie notch pasek menu dynamic island';

  @override
  String get settingsWordsNotchOnHover =>
      'wcięcie notch najechanie mysz kursor';

  @override
  String get settingsWordsLanguage =>
      'język lokalizacja polski angielski tłumaczenie';

  @override
  String get settingsWordsIntegrations =>
      'aplikacje połącz połączenia gmail google slack kalendarz wtyczki narzędzia mcp';

  @override
  String get settingsWordsSkills => 'umiejętności katalog zdolności instrukcje';

  @override
  String get settingsWordsCasamaLink =>
      'zdalny dostęp adres tunel własny serwer telefon casama link';

  @override
  String get settingsWordsServiceKeys => 'klucze api wyszukiwanie mapy dane';

  @override
  String get settingsWordsModelsTitle =>
      'klucze api openai anthropic openrouter gemini modele dostawcy ollama modele lokalne';

  @override
  String get settingsWordsModelKeys =>
      'klucze api openai anthropic openrouter gemini modele dostawcy ollama modele lokalne';

  @override
  String get settingsWordsAccount =>
      'e-mail zmień e-mail hasło wyloguj wszędzie logowanie konto';

  @override
  String get settingsWordsTwoStepSignIn =>
      '2fa mfa uwierzytelnianie dwuetapowe authenticator totp otp kod zabezpieczający';

  @override
  String get settingsWordsPairDevice =>
      'kod qr skanuj zaloguj paruj sparuj telefon inne urządzenie';

  @override
  String get settingsWordsOtherDevices =>
      'pobierz aplikacje urządzenia zegarek komputer rozszerzenie przeglądarka towarzysz';

  @override
  String get settingsWordsPasskeys =>
      'klucz dostępu passkey face id touch id odcisk palca biometria';

  @override
  String get settingsWordsWidgetsTitle =>
      'widżety ekran główny ekran blokady sterowanie centrum sterowania przypnij skrót';

  @override
  String get settingsWordsCardsSettingsTitle =>
      'karty pogoda jednostki celsjusz fahrenheit miasto domowe lokalizacja waluta akcje giełda czerwony zielony źródła danych';

  @override
  String get settingsWordsAppLock =>
      'blokada aplikacji kod pin kod dostępu face id touch id odcisk palca biometria windows hello zrzuty ekranu prywatność ekran blokady';

  @override
  String get settingsWordsPrivacy =>
      'dane eksport pobierz usuń konto analityka śledzenie historia przechowywanie zablokowane osoby zablokuj prywatność';

  @override
  String get settingsWordsSecrets =>
      'sekrety hasła dane logowania skarbiec zmienne środowiskowe';

  @override
  String get settingsWordsComputers =>
      'komputery maszyny docker piaskownica pulpit';

  @override
  String get settingsWordsDeviceConnections =>
      'urządzenia lokalizacja zdrowie miejsca foldery obserwowane aplikacje przeglądarki rozszerzenie chrome uprawnienia telefonu';

  @override
  String get settingsWordsUseThisComputer => 'ten komputer mac pliki lokalne';

  @override
  String get settingsWordsHelpAndSupport =>
      'pomoc wsparcie kontakt zgłoszenie błąd opinia dokumentacja społeczność github gwiazdka open source discord pomysły status';

  @override
  String get settingsWordsSignOut => 'wyloguj wylogowanie wyjdź';

  @override
  String get notifDoIt => 'Zrób to';

  @override
  String get notifNotNow => 'Nie teraz';

  @override
  String get notifAllow => 'Zezwól';

  @override
  String get notifDeny => 'Odmów';

  @override
  String get notifApprove => 'Zatwierdź';

  @override
  String get notifReview => 'Sprawdź';

  @override
  String get notifReply => 'Odpowiedz';

  @override
  String get notifSend => 'Wyślij';

  @override
  String get notifReplyPlaceholder => 'Odpowiedz…';

  @override
  String get notifChannelReplies => 'Odpowiedzi';

  @override
  String get notifChannelRepliesDescription =>
      'Bot odpowiedział na twoje pytanie';

  @override
  String get notifChannelNeedsYou => 'Czeka na ciebie';

  @override
  String get notifChannelNeedsYouDescription =>
      'Zatwierdzenia, hasła i prośby o przejęcie kontroli, na które czekają boty';

  @override
  String get notifChannelRoutines => 'Rutyny i podsumowania';

  @override
  String get notifChannelRoutinesDescription =>
      'Wyniki rutyn i poranne podsumowanie';

  @override
  String get notifChannelSuggestions => 'Sugestie';

  @override
  String get notifChannelSuggestionsDescription =>
      'Rzeczy, które boty proponują zrobić dla ciebie';

  @override
  String get notifChannelAccount => 'Konto';

  @override
  String get notifChannelAccountDescription =>
      'Kredyty, projekty i twój serwer';

  @override
  String get notifCallChannel => 'Rozmowy';

  @override
  String get notifCallLive => 'Trwa rozmowa';

  @override
  String get notifCallMuted => 'Wyciszono';

  @override
  String get notifCallReconnecting => 'Ponowne łączenie';

  @override
  String get notifCallMute => 'Wycisz';

  @override
  String get notifCallUnmute => 'Wyłącz wyciszenie';

  @override
  String get notifCallEnd => 'Zakończ rozmowę';

  @override
  String get notifFromYourWatch => 'Z zegarka';

  @override
  String get notifLiveOpen => 'Otwórz';

  @override
  String get notifLiveStop => 'Zatrzymaj';

  @override
  String get notifLiveReview => 'Sprawdź';

  @override
  String get notifLiveAllow => 'Zezwól';

  @override
  String get notifLiveDeny => 'Odmów';

  @override
  String get notifLiveNeedsOk => 'Wymaga zgody';

  @override
  String get notifLiveNeedsYou => 'Czeka na ciebie';

  @override
  String get notifLiveWorking => 'Pracuje';

  @override
  String get notifLiveTakeOver => 'Prosi o przejęcie kontroli';

  @override
  String get notifLiveFinished => 'Zakończono';

  @override
  String get notifLiveProblem => 'Zatrzymano z problemem';

  @override
  String get notifLiveBotWorking => 'Bot pracuje';

  @override
  String get notifLiveBotsAtWork => 'Pracujące boty';

  @override
  String get notifLiveStepOne => '1 krok';

  @override
  String notifLiveSteps(int count) {
    return '$count kroków';
  }

  @override
  String get notifAlarmTitle => 'Alarm Casama';

  @override
  String get notifAlarmStop => 'Zatrzymaj';

  @override
  String get widgetIosNeedsYouDescription =>
      'Zobacz, które boty czekają na ciebie, i odpowiedz na proste prośby.';

  @override
  String get widgetIosBotDescription =>
      'Miej oko na to, co robi jeden z twoich botów.';

  @override
  String get widgetIosAskDescription =>
      'Zapytaj bota albo zacznij rozmowę głosową jednym naciśnięciem, z gotowymi pomysłami.';

  @override
  String get widgetIosRoutinesDescription =>
      'Zobacz, co uruchomi się jako następne, i uruchom rutynę od razu.';

  @override
  String get widgetIosTodayDescription =>
      'Cały dzień w jednym miejscu: co czeka na ciebie, co działa wkrótce i twoje kredyty.';

  @override
  String get widgetIosBriefDescription =>
      'Przeczytaj, co twój bot przekazał ci dziś rano.';

  @override
  String get widgetIosLibraryDescription =>
      'Otwórz to, co ostatnio stworzyły twoje boty.';

  @override
  String get widgetIosTasksDescription =>
      'Sprawdź stan tablicy zadań, zaczynając od spraw czekających na ciebie.';

  @override
  String get widgetIosCreditsDescription =>
      'Sprawdź, ile kredytów zostało wykorzystanych.';

  @override
  String get widgetIosInlineDescription =>
      'Zobacz jedną najważniejszą rzecz nad zegarem.';

  @override
  String get widgetIosCanvasDescription =>
      'Pokazuj to, co umieszczą tu twoje boty: cytat, odliczanie, serię dni, listę lub obraz.';

  @override
  String get widgetMacNeedsYouDescription =>
      'Zobacz, które boty czekają na ciebie.';

  @override
  String get widgetMacRoutinesDescription =>
      'Zobacz, co uruchomi się jako następne.';

  @override
  String get widgetAskCasama => 'Zapytaj Casama';

  @override
  String get widgetControlAskDescription =>
      'Otwórz Szybkie pytanie z gotową klawiaturą.';

  @override
  String get widgetTalkToBot => 'Porozmawiaj z botem';

  @override
  String widgetTalkToName(String name) {
    return 'Porozmawiaj z: $name';
  }

  @override
  String get widgetControlTalkDescription =>
      'Rozpocznij rozmowę głosową z wybranym botem.';

  @override
  String get widgetRunRoutine => 'Uruchom rutynę';

  @override
  String get widgetControlRunDescription =>
      'Uruchom wybraną rutynę bez otwierania Casama.';

  @override
  String widgetFallbackAskBot(String bot) {
    return 'Zapytaj $bot o cokolwiek';
  }

  @override
  String get widgetFallbackBrief => 'Poranne podsumowanie';

  @override
  String widgetFallbackFinished(String bot, String title) {
    return '$bot kończy: $title';
  }

  @override
  String widgetFallbackAsOf(String time) {
    return 'Stan na $time';
  }

  @override
  String get widgetFallbackNothingNext => 'Nic w planie';

  @override
  String widgetFallbackWantsTakeOver(String bot) {
    return '$bot prosi o przejęcie kontroli';
  }

  @override
  String get widgetFallbackDay => 'dzień';

  @override
  String get widgetFallbackDays => 'dni';

  @override
  String get widgetSampleVerse =>
      'Zatrzymajcie się i poznajcie, że Ja jestem Bogiem.';

  @override
  String get widgetSampleVerseRef => 'Ps 46:10';

  @override
  String get widgetSampleVerseShort =>
      'Zatrzymajcie się i poznajcie, że Ja jestem Bogiem. · Ps 46:10';

  @override
  String get widgetSampleVerseTiny => 'Zatrzymajcie się i poznajcie…';

  @override
  String get widgetSampleCanvasName => 'Cytat dnia';

  @override
  String get widgetSampleNeedFlights => 'Sprawdź loty do Lizbony';

  @override
  String get widgetSampleNeedDentist => 'Przenieść dentystę na piątek?';

  @override
  String get widgetSampleBotText =>
      'Trzy e-maile czekają na odpowiedź, a faktura Acme jest spóźniona o dwa dni.';

  @override
  String get widgetSampleStep => 'Przeglądanie skrzynki odbiorczej';

  @override
  String get widgetSampleRoutineInbox => 'Porządki w skrzynce odbiorczej';

  @override
  String get widgetSampleRoutineBrief => 'Poranne podsumowanie';

  @override
  String get widgetSampleRoutineWeekly => 'Raport tygodniowy';

  @override
  String get widgetSampleWeekdays => 'Dni robocze';

  @override
  String get widgetSampleEveryDay => 'Codziennie';

  @override
  String get widgetSampleFridays => 'W piątki o 16:00';

  @override
  String get widgetSampleBrief =>
      'Trzy e-maile czekają na odpowiedź, a faktura Acme jest spóźniona o dwa dni. Od 15:00 ma padać, więc wyjdź wcześniej po odbiór o 16:30. Pierwsze spotkanie masz o 10:00 z Daną.';

  @override
  String get widgetSamplePricing => 'Strona z cennikiem na Q4';

  @override
  String get widgetSampleLogoIdeas => 'Pomysły na logo';

  @override
  String get widgetSampleTripPlan => 'Plan podróży';

  @override
  String get widgetSampleLaunchPost => 'Przygotuj wpis na premierę';

  @override
  String get widgetSampleStarterInbox => 'Podsumuj moją skrzynkę odbiorczą';

  @override
  String get widgetSampleStarterFriday => 'Zaplanuj mój piątek';

  @override
  String get widgetSampleWorking => 'Pracuje · 2:14';

  @override
  String get widgetSampleCreditsLeft => 'Zostało 5,70 USD';

  @override
  String get widgetSampleSpentToday => '0,80 USD dzisiaj';

  @override
  String get widgetSampleMorning =>
      'Dzień dobry. Masz dziś dwa spotkania, pierwsze o 10:00 z zespołem projektowym. Po 15:00 ma padać, więc weź płaszcz. Twój lot do Lizbony na piątek jest potwierdzony.';

  @override
  String get widgetSampleLisbonPlan => 'Plan podróży do Lizbony';

  @override
  String get widgetSampleAgo => 'Milo · 2 godz. temu';

  @override
  String get widgetSampleLaunchEmail => 'Przygotuj e-mail premierowy';

  @override
  String get widgetSampleInReviewBy => 'Do sprawdzenia · Ada';

  @override
  String get widgetSampleNeedAndroid =>
      'Milo chce wyszukać ceny lotów do Lizbony';

  @override
  String get widgetSampleUpNextAt => 'Wkrótce · 9:00';

  @override
  String get widgetSampleInMinutes => 'Ada · za 18 min';

  @override
  String get widgetSampleDate => 'środa, 18 listopada';

  @override
  String get widgetSampleNeedsCount => 'Czeka na ciebie · 1';

  @override
  String get widgetSampleSearchFlights => 'Wyszukaj ceny lotów do Lizbony';

  @override
  String get widgetSampleAskAda => 'Zapytaj Adę';

  @override
  String get widgetSampleAskMilo => 'Zapytaj Milo';

  @override
  String get widgetSamplePlanDay => '☀️ Zaplanuj mój dzień';

  @override
  String get widgetSampleWhatsNew =>
      '✉️ Co nowego w mojej skrzynce odbiorczej?';

  @override
  String get widgetAndroidBotDescription => 'Śledź, co teraz robi bot';

  @override
  String get widgetAndroidTodayDescription =>
      'Miej cały dzień ze swoimi botami w jednym miejscu';

  @override
  String get widgetAndroidBriefDescription =>
      'Przeczytaj poranne podsumowanie jednym rzutem oka';

  @override
  String get widgetAndroidLibraryDescription =>
      'Otwórz to, co ostatnio stworzyły boty';

  @override
  String get widgetAndroidTasksDescription => 'Śledź stan swojej tablicy zadań';

  @override
  String get widgetAndroidCreditsDescription => 'Sprawdź, ile już wykorzystano';

  @override
  String get widgetAndroidCanvasDescription =>
      'Pokaż to, co umieszczą tu twoje boty – od cytatu po odliczanie';

  @override
  String get widgetConfigBotTitle => 'Wybierz bota';

  @override
  String get widgetConfigRoutinesTitle => 'Wybierz rutyny';

  @override
  String get widgetConfigRoutinesHint =>
      'Wybierz maksymalnie cztery spośród uruchamianych ręcznie';

  @override
  String get widgetConfigAutomatic => 'Automatycznie';

  @override
  String get widgetConfigAutomaticHint =>
      'Następne uruchomienia wszystkich twoich botów';

  @override
  String get widgetConfigDone => 'Gotowe';

  @override
  String get widgetConfigSignedOutTitle => 'Jeszcze nic do wyboru';

  @override
  String get widgetConfigSignedOut =>
      'Otwórz Casama i zaloguj się, a potem wybierz tutaj.';

  @override
  String get widgetConfigCanvasTitle => 'Wybierz tablicę';

  @override
  String get widgetConfigCanvasAutomaticHint =>
      'Ustawiona przez bota jako ostatnia';

  @override
  String get widgetConfigCanvasNone =>
      'Nie ma jeszcze tablic. Poproś bota, żeby coś tu umieścił.';

  @override
  String get iosUsageTracking =>
      'Jeśli pozwolisz, Casama poinformuje Meta, gdy zainstalujesz aplikację, założysz konto lub zaczniesz subskrypcję po zobaczeniu reklamy Casama na Facebooku albo Instagramie – żebyśmy mogli mierzyć skuteczność reklam. Casama nigdy nie wyświetla reklam i nigdy nie udostępnia twoich czatów ani plików.';

  @override
  String get iosUsageContacts =>
      'Twoje boty mogą wyszukiwać osoby, które znasz, tylko wtedy, gdy włączysz Kontakty w Połączeniach urządzenia.';

  @override
  String get iosUsagePhotoLibrary =>
      'Casama otwiera twoją bibliotekę zdjęć, gdy wybierasz zdjęcie do wysłania botowi lub na swój profil.';

  @override
  String get iosUsageLocationAlways =>
      'Informuj boty, kiedy przychodzisz do zapisanych miejsc lub z nich wychodzisz – nawet gdy Casama jest zamknięte. Udostępniana jest tylko nazwa miejsca i czas, nigdy twoja trasa.';

  @override
  String get iosUsageLocationWhenInUse =>
      'Zapisuj nazwane miejsca, takie jak Dom czy Praca, i pozwól botom przypominać, kiedy wyjść na następne spotkanie. Używane tylko po włączeniu Miejsc w Połączeniach urządzenia.';

  @override
  String get iosUsageCamera =>
      'Casama używa aparatu, gdy robisz zdjęcie do wysłania botowi lub na swój profil.';

  @override
  String get iosUsageCalendars =>
      'Twoje boty mogą odpowiadać na pytania o twój harmonogram i dodawać wydarzenia tylko wtedy, gdy włączysz Kalendarz w Połączeniach urządzenia.';

  @override
  String get iosUsageSpeech =>
      'Gdy usługa dyktowania Casama jest nieosiągalna, rozpoznawanie mowy wbudowane w urządzenie zamienia twoje słowa na tekst.';

  @override
  String get iosUsageAlarmKit =>
      'Twoje boty mogą ustawiać alarmy i minutniki dzwoniące mimo trybu cichego tylko wtedy, gdy zezwolisz na Alarmy w Połączeniach urządzenia.';

  @override
  String get iosUsageHomeKit =>
      'Twoje boty mogą sprawdzać i sterować twoim domem HomeKit, gdy zezwolisz na Dom w Połączeniach urządzenia; zmiany zawsze wymagają najpierw zatwierdzenia.';

  @override
  String get iosUsageMicrophone =>
      'Casama używa mikrofonu do dyktowania i rozmów głosowych na żywo z botami. Dopiero po twojej zgodzie głos trafia do dostawców AI, żeby odpowiedzieć: Google Gemini do rozmów i OpenAI do zamiany dyktowania na tekst.';

  @override
  String get iosUsageHealthUpdate =>
      'Casama tylko odczytuje dane Apple Health; nigdy ich nie zapisuje.';

  @override
  String get iosUsageFaceId =>
      'Casama używa Face ID do odblokowania aplikacji po włączeniu blokady aplikacji oraz do potwierdzania ryzykownych działań.';

  @override
  String get iosUsageHealthShare =>
      'Twoje boty mogą widzieć dzienne podsumowania snu, aktywności, treningów i tętna z Apple Health tylko po włączeniu Apple Health w Połączeniach urządzenia. Casama nigdy nie zapisuje danych w Apple Health i nigdy nie używa ich do reklam.';

  @override
  String get iosUsageWatchMicrophone =>
      'Casama nagrywa twój głos, gdy pytasz bota, i wysyła go na twój serwer Casama, gdzie dostawca AI (OpenAI w Casama Cloud) zamienia go na tekst dla bota.';

  @override
  String get macUsageContacts =>
      'Twoje boty mogą wyszukiwać osoby, które znasz, tylko wtedy, gdy włączysz Kontakty w Połączeniach urządzenia.';

  @override
  String get macUsageSpeech =>
      'Gdy usługa dyktowania Casama jest nieosiągalna, rozpoznawanie mowy wbudowane w urządzenie zamienia twoje słowa na tekst.';

  @override
  String get macUsageMicrophone =>
      'Casama używa mikrofonu do dyktowania i rozmów głosowych na żywo z botami. Dopiero po twojej zgodzie głos trafia do dostawców AI, żeby odpowiedzieć: Google Gemini do rozmów i OpenAI do zamiany dyktowania na tekst.';

  @override
  String get macUsageAppleEvents =>
      'Szybkie pytanie odczytuje tytuł aktywnego okna i bieżącą kartę przeglądarki tylko wtedy, gdy użyjesz skrótu klawiszowego.';

  @override
  String get nativeNameFileProvider => 'Komputery Casama';

  @override
  String get nativeNameNotifications => 'Powiadomienia Casama';

  @override
  String get nativeNameSafari => 'Casama dla Safari';

  @override
  String get nativeNameAskCasama => 'Zapytaj Casama';

  @override
  String get nativeComputer => 'Komputer';

  @override
  String get nativeSafariSignInIos =>
      'Otwórz Casama na tym urządzeniu -> Ustawienia -> Zaloguj na innym urządzeniu albo wklej link logowania poniżej.';

  @override
  String get nativeSafariSignInMac =>
      'Otwórz Casama na tym Macu -> Ustawienia -> Zaloguj na innym urządzeniu albo wklej link logowania poniżej.';

  @override
  String get linuxDesktopComment =>
      'Boty, które wykonują pracę, na każdym twoim ekranie';

  @override
  String get linuxDesktopKeywords => 'AI;asystent;agent;bot;czat;';

  @override
  String macMenuAbout(String appName) {
    return '$appName – informacje';
  }

  @override
  String get macMenuPreferences => 'Preferencje…';

  @override
  String get macMenuServices => 'Usługi';

  @override
  String macMenuHide(String appName) {
    return 'Ukryj $appName';
  }

  @override
  String get macMenuHideOthers => 'Ukryj pozostałe';

  @override
  String get macMenuShowAll => 'Pokaż wszystkie';

  @override
  String macMenuQuit(String appName) {
    return 'Zakończ $appName';
  }

  @override
  String get macMenuEdit => 'Edycja';

  @override
  String get macMenuUndo => 'Cofnij';

  @override
  String get macMenuRedo => 'Przywróć';

  @override
  String get macMenuCut => 'Wytnij';

  @override
  String get macMenuCopy => 'Kopiuj';

  @override
  String get macMenuPaste => 'Wklej';

  @override
  String get macMenuPasteAndMatchStyle => 'Wklej i dopasuj styl';

  @override
  String get macMenuDelete => 'Usuń';

  @override
  String get macMenuSelectAll => 'Zaznacz wszystko';

  @override
  String get macMenuFind => 'Znajdź';

  @override
  String get macMenuFindEllipsis => 'Znajdź…';

  @override
  String get macMenuFindAndReplace => 'Znajdź i zastąp…';

  @override
  String get macMenuFindNext => 'Znajdź następne';

  @override
  String get macMenuFindPrevious => 'Znajdź poprzednie';

  @override
  String get macMenuUseSelectionForFind => 'Użyj zaznaczenia do wyszukiwania';

  @override
  String get macMenuJumpToSelection => 'Pokaż zaznaczenie';

  @override
  String get macMenuSpellingAndGrammar => 'Pisownia i gramatyka';

  @override
  String get macMenuSpelling => 'Pisownia';

  @override
  String get macMenuShowSpelling => 'Pokaż pisownię i gramatykę';

  @override
  String get macMenuCheckDocumentNow => 'Sprawdź dokument teraz';

  @override
  String get macMenuCheckSpellingWhileTyping =>
      'Sprawdzaj pisownię podczas pisania';

  @override
  String get macMenuCheckGrammar => 'Sprawdzaj gramatykę i pisownię';

  @override
  String get macMenuCorrectSpelling => 'Automatycznie koryguj pisownię';

  @override
  String get macMenuSubstitutions => 'Zastępowanie';

  @override
  String get macMenuShowSubstitutions => 'Pokaż zastępowanie';

  @override
  String get macMenuSmartCopyPaste => 'Inteligentne kopiowanie i wklejanie';

  @override
  String get macMenuSmartQuotes => 'Inteligentne cudzysłowy';

  @override
  String get macMenuSmartDashes => 'Inteligentne myślniki';

  @override
  String get macMenuSmartLinks => 'Inteligentne łącza';

  @override
  String get macMenuDataDetectors => 'Wykrywacze danych';

  @override
  String get macMenuTextReplacement => 'Zastępowanie tekstu';

  @override
  String get macMenuTransformations => 'Przekształcenia';

  @override
  String get macMenuMakeUpperCase => 'Wielkie litery';

  @override
  String get macMenuMakeLowerCase => 'Małe litery';

  @override
  String get macMenuCapitalize => 'Pierwsze wielkie';

  @override
  String get macMenuSpeech => 'Mowa';

  @override
  String get macMenuStartSpeaking => 'Zacznij mówić';

  @override
  String get macMenuStopSpeaking => 'Przestań mówić';

  @override
  String get macMenuView => 'Widok';

  @override
  String get macMenuEnterFullScreen => 'Włącz tryb pełnoekranowy';

  @override
  String get macMenuWindow => 'Okno';

  @override
  String get macMenuMinimize => 'Minimalizuj';

  @override
  String get macMenuZoom => 'Rozwiń';

  @override
  String get macMenuBringAllToFront => 'Wszystkie na wierzch';

  @override
  String get macMenuHelp => 'Pomoc';

  @override
  String get macMenuCheckForUpdates => 'Sprawdź aktualizacje…';

  @override
  String get macMenuSettings => 'Ustawienia…';

  @override
  String get macMenuFile => 'Plik';

  @override
  String get macMenuNewChat => 'Nowy czat';

  @override
  String get macMenuNewBot => 'Nowy bot…';

  @override
  String get macMenuQuickAsk => 'Szybkie pytanie';

  @override
  String get macMenuSearch => 'Szukaj…';

  @override
  String get macMenuCloseWindow => 'Zamknij okno';

  @override
  String get macMenuGo => 'Przejdź';

  @override
  String get macMenuBots => 'Boty';

  @override
  String get macMenuInbox => 'Skrzynka';

  @override
  String get macMenuBoard => 'Tablica zadań';

  @override
  String get macMenuComputer => 'Komputer';

  @override
  String get macMenuPages => 'Strony';

  @override
  String get macMenuCasamaHelp => 'Pomoc Casama';

  @override
  String get macMenuSendFeedback => 'Wyślij opinię…';

  @override
  String get siriBot => 'Bot';

  @override
  String get siriRoutine => 'Rutyna';

  @override
  String get siriRoutines => 'Rutyny';

  @override
  String get siriCanvas => 'Tablica';

  @override
  String get siriAutomatic => 'Automatycznie';

  @override
  String get siriAutomaticSubtitle => 'Ustawiona przez bota jako ostatnia';

  @override
  String get siriChooseCanvas => 'Wybierz tablicę';

  @override
  String get siriChooseCanvasDescription =>
      'Pokaż to, co bot ustawił jako ostatnie, albo jedną tablicę.';

  @override
  String get siriChooseBot => 'Wybierz bota';

  @override
  String get siriChooseBotDescription =>
      'Wybierz bota pokazywanego przez ten widżet.';

  @override
  String get siriChooseRoutines => 'Wybierz rutyny';

  @override
  String get siriChooseRoutinesDescription =>
      'Pokaż następne uruchomienia albo do czterech wybranych rutyn.';

  @override
  String get siriOpenCasama => 'Otwórz Casama';

  @override
  String get siriWhere => 'Gdzie';

  @override
  String get siriTalkToBot => 'Porozmawiaj z botem';

  @override
  String get siriTalkToBotDescription =>
      'Rozpoczyna rozmowę głosową z wybranym botem.';

  @override
  String get siriRunRoutine => 'Uruchom rutynę';

  @override
  String get siriRunRoutineControlDescription =>
      'Uruchamia wybraną rutynę bez otwierania Casama.';

  @override
  String get siriCallAction => 'Czynność rozmowy';

  @override
  String get siriAction => 'Czynność';

  @override
  String get siriStopBot => 'Zatrzymaj bota';

  @override
  String get siriRun => 'Uruchomienie';

  @override
  String get siriAnswerRequest => 'Odpowiedz na prośbę bota';

  @override
  String get siriRequest => 'Prośba';

  @override
  String get siriAllow => 'Zezwól';

  @override
  String get siriFromWidget => 'Z widżetu';

  @override
  String get siriRunRoutineNow => 'Uruchom rutynę teraz';

  @override
  String get siriAcceptSuggestion => 'Zrób to, co sugeruje bot';

  @override
  String get siriSuggestion => 'Sugestia';

  @override
  String get siriBotStatusDescription => 'Status bota i nad czym teraz pracuje';

  @override
  String get siriNextRoutineDescription => 'Następna rutyna i kiedy ruszy';

  @override
  String get siriAskCasama => 'Zapytaj Casama';

  @override
  String get siriAskVoiceDescription => 'Zapytaj o coś bota głosem';

  @override
  String get siriWhatWaiting => 'Co czeka na twoją zgodę';

  @override
  String get siriAsk => 'Zapytaj';

  @override
  String get siriShortNeedsYou => 'Wymaga uwagi';

  @override
  String get siriOpeningToFinish => 'Otwieram Casama, żeby dokończyć.';

  @override
  String get siriName => 'Nazwa';

  @override
  String get siriTitle => 'Tytuł';

  @override
  String get siriChat => 'Czat';

  @override
  String get siriBotSubtitle => 'Bot w Casama – asystent AI do rozmowy';

  @override
  String siriRoutineSubtitle(String bot) {
    return 'Rutyna uruchamiana przez $bot w Casama';
  }

  @override
  String siriChatSubtitle(String bot) {
    return 'Czat z $bot w Casama';
  }

  @override
  String get siriBotInCasama => 'Bot w Casama';

  @override
  String siriRoutineDot(String bot) {
    return 'Rutyna · $bot';
  }

  @override
  String siriChatWith(String bot) {
    return 'Czat z: $bot';
  }

  @override
  String get siriKeywordBot => 'bot';

  @override
  String get siriKeywordRoutine => 'rutyna';

  @override
  String get siriKeywordChat => 'czat';

  @override
  String get siriAskBot => 'Zapytaj bota';

  @override
  String get siriAskBotDescription =>
      'Wysyła pytanie do jednego z twoich botów Casama (asystentów AI) w nowym czacie i odczytuje odpowiedź. Bez nazwanego bota odpowiada ten, z którym rozmowa była ostatnio.';

  @override
  String get siriCategoryBots => 'Boty';

  @override
  String get siriAskBotParamDescription =>
      'Którego bota zapytać. Zostaw puste dla bota z ostatniej rozmowy.';

  @override
  String get siriQuestion => 'Pytanie';

  @override
  String get siriQuestionDescription => 'O co zapytać bota własnymi słowami.';

  @override
  String get siriWhatShouldIAsk => 'O co mam zapytać?';

  @override
  String siriSummaryAskBot(String bot, String question) {
    return 'Zapytaj $bot: $question';
  }

  @override
  String get siriRestOnScreen => 'Reszta jest na ekranie.';

  @override
  String get siriRestOnScreenEllipsis => '… Reszta jest na ekranie.';

  @override
  String get siriRunRoutineDescription =>
      'Uruchamia teraz jedną z rutyn twoich botów Casama. Wynik pojawia się w aplikacji i jako powiadomienie, tak samo jak przy automatycznym uruchomieniu.';

  @override
  String get siriRoutineParamDescription => 'Którą rutynę uruchomić teraz.';

  @override
  String siriSummaryRun(String routine) {
    return 'Uruchom $routine';
  }

  @override
  String get siriWhatNeedsMe => 'Co na mnie czeka';

  @override
  String get siriWhatNeedsMeDescription =>
      'Informuje, ile spraw w Casama czeka na ciebie: prośby bota o zgodę, przejęcie kontroli, sugestie. Odpowiedz na nie w aplikacji.';

  @override
  String get siriOpenBot => 'Otwórz bota';

  @override
  String get siriOpenBotDescription =>
      'Otwiera twój czat z jednym z botów Casama.';

  @override
  String get siriOpenBotPersonDescription => 'Otwiera czat bota Casama.';

  @override
  String get siriOpenChat => 'Otwórz czat';

  @override
  String get siriOpenChatDescription =>
      'Otwiera jeden z twoich czatów z botem Casama.';

  @override
  String get siriOpenRoutine => 'Otwórz bota rutyny';

  @override
  String get siriOpenRoutineDescription =>
      'Otwiera bota, który uruchamia jedną z twoich rutyn Casama.';

  @override
  String get siriTalkDescription =>
      'Otwiera tryb głosowy z jednym z twoich botów Casama. Dostępne pod przyciskiem czynności.';

  @override
  String get siriAskGetReply => 'Zapytaj bota i pobierz odpowiedź';

  @override
  String get siriAskGetReplyDescription =>
      'Wysyła pytanie do bota Casama i zwraca tekst jego odpowiedzi do wykorzystania w kolejnych krokach w Skrótach.';

  @override
  String get siriGetLastReply => 'Pobierz ostatnią odpowiedź';

  @override
  String get siriGetLastReplyDescription =>
      'Zwraca najnowszy tekst odpowiedzi z czatu bota Casama.';

  @override
  String get siriStartComputer => 'Uruchom komputer';

  @override
  String get siriStartComputerDescription =>
      'Wybudza komputer Casama po potwierdzeniu.';

  @override
  String get siriComputerName => 'Nazwa komputera';

  @override
  String get siriYourComputer => 'twój komputer Casama';

  @override
  String siriStartConfirm(String computer) {
    return 'Uruchomić: $computer?';
  }

  @override
  String get siriOpenToStartComputer =>
      'Otwórz Casama, żeby uruchomić komputer.';

  @override
  String get siriFocusTitle => 'Ustaw filtr trybu skupienia Casama';

  @override
  String get siriFocusDescription =>
      'Pokazuje tylko wybrane boty i opcjonalnie wstrzymuje samodzielne wiadomości od botów, gdy ten tryb skupienia jest aktywny.';

  @override
  String get siriFocusBots => 'Boty do pokazania';

  @override
  String get siriFocusHold => 'Wstrzymaj samodzielne wiadomości od botów';

  @override
  String get siriFocusShowOne => 'Pokaż 1 bota';

  @override
  String siriFocusShowMany(int count) {
    return 'Pokaż $count boty';
  }

  @override
  String get siriFocusHoldCheckIns => 'Wstrzymaj wiadomości od botów';

  @override
  String get siriFocusAllowCheckIns => 'Zezwalaj na wiadomości od botów';

  @override
  String get siriFocusAllBots => 'Wszystkie boty';

  @override
  String get siriFocusAllVisible => 'Wszystkie boty widoczne';

  @override
  String get siriToolAsk => 'Zapytaj bota Casama';

  @override
  String get siriToolAskDescription =>
      'Zadaje pytanie jednemu z botów Casama i zwraca jego odpowiedź.';

  @override
  String get siriCategoryAssistants => 'Asystenci';

  @override
  String get siriToolBotDescription => 'Którego bota Casama zapytać.';

  @override
  String get siriToolQuestionDescription => 'O co zapytać bota.';

  @override
  String get siriToolRun => 'Uruchom rutynę Casama';

  @override
  String get siriToolRunDescription =>
      'Uruchamia zapisaną rutynę Casama po potwierdzeniu.';

  @override
  String get siriCategoryAutomation => 'Automatyzacja';

  @override
  String get siriToolRoutineDescription => 'Rutyna do uruchomienia.';

  @override
  String siriRunWithConfirm(String routine, String bot) {
    return 'Uruchomić $routine z $bot?';
  }

  @override
  String get siriToolNeeds => 'Co na mnie czeka w Casama';

  @override
  String get siriToolNeedsDescription =>
      'Sprawdza, ile zatwierdzeń, próśb o przejęcie kontroli lub sugestii czeka w Casama.';

  @override
  String get siriOpenToCheck =>
      'Otwórz Casama, żeby sprawdzić, co na ciebie czeka.';

  @override
  String get siriToolStop => 'Zatrzymaj bota Casama';

  @override
  String get siriToolStopDescription =>
      'Zatrzymuje bota, który wykonuje teraz zadanie w Casama.';

  @override
  String get siriToolStopBotDescription => 'Bot do zatrzymania.';

  @override
  String siriStoppedBot(String bot) {
    return 'Zatrzymano: $bot.';
  }

  @override
  String get siriToolCall => 'Zadzwoń do bota Casama';

  @override
  String get siriToolCallDescription =>
      'Otwiera Casama i rozpoczyna rozmowę głosową na żywo z wybranym botem.';

  @override
  String get siriCategoryCommunication => 'Komunikacja';

  @override
  String get siriToolCallBotDescription => 'Bot do rozmowy.';

  @override
  String siriCalling(String bot) {
    return 'Dzwonienie do $bot.';
  }

  @override
  String siriBotIn(String app) {
    return 'Bot w $app';
  }

  @override
  String get siriMe => 'Ja';

  @override
  String get siriABot => 'bot';

  @override
  String get siriFavorited => 'W ulubionych';

  @override
  String siriSentTo(String bot) {
    return 'Wysłano do: $bot';
  }

  @override
  String get siriMessage => 'Wiadomość';

  @override
  String get siriNone => 'Brak';

  @override
  String get siriErrorOneBot =>
      'Casama wysyła wiadomość do jednego bota naraz. Którego bota?';

  @override
  String get siriErrorTextOnly =>
      'Siri może wysyłać botowi tekst. Pliki, obrazy i miejsca dodawaj w Casama.';

  @override
  String get siriErrorNoBot => 'Nie znaleziono tego bota w Casama.';

  @override
  String get siriWhatShouldISend => 'Co mam wysłać?';

  @override
  String get siriAskCasamaBot => 'Zapytaj bota Casama';

  @override
  String siriAskName(String bot) {
    return 'Zapytaj: $bot';
  }

  @override
  String get siriAskAboutThis => 'Zapytaj Casama o to';

  @override
  String siriPhraseAsk(String app) {
    return 'Zapytaj $app';
  }

  @override
  String siriPhraseAskBotIn(String app) {
    return 'Zapytaj bota w $app';
  }

  @override
  String siriPhraseAskNamed(String bot, String app) {
    return 'Zapytaj $bot w $app';
  }

  @override
  String siriPhraseTalkIn(String app) {
    return 'Porozmawiaj z botem w $app';
  }

  @override
  String siriPhraseTalkNamed(String bot, String app) {
    return 'Porozmawiaj z $bot w $app';
  }

  @override
  String siriPhraseRunIn(String app) {
    return 'Uruchom rutynę w $app';
  }

  @override
  String siriPhraseRunNamed(String routine, String app) {
    return 'Uruchom $routine w $app';
  }

  @override
  String siriPhraseNeedsIn(String app) {
    return 'Co na mnie czeka w $app';
  }

  @override
  String siriPhraseWaitingIn(String app) {
    return 'Co czeka w $app';
  }

  @override
  String siriPhraseAskSomething(String app) {
    return 'Zapytaj o coś w $app';
  }

  @override
  String siriPhraseRunMy(String routine, String app) {
    return 'Uruchom moją rutynę $routine w $app';
  }

  @override
  String get siriABotSubject => 'Bot';

  @override
  String siriBotNeedsOk(String bot) {
    return '$bot potrzebuje twojej zgody.';
  }

  @override
  String siriBotNeedsTakeOver(String bot) {
    return '$bot prosi o przejęcie kontroli.';
  }

  @override
  String siriBotHasSuggestion(String bot) {
    return '$bot ma sugestię.';
  }

  @override
  String siriBotNeedsYouLine(String bot) {
    return '$bot czeka na ciebie.';
  }

  @override
  String get siriOneThingNeedsYou => 'Jedna sprawa czeka na ciebie.';

  @override
  String siriCountThingsNeedYou(int count) {
    return 'Sprawy czekające na ciebie: $count.';
  }

  @override
  String get siriUnlockPhone => 'Odblokuj telefon i spróbuj ponownie.';

  @override
  String get siriGeminiOff =>
      'Gemini jest wyłączone dla Casama na tym telefonie (Casama → Ustawienia → Prywatność).';

  @override
  String get suggestionActionTurnOn => 'Włącz';

  @override
  String suggestionActionRemindMe(String date) {
    return 'Przypomnij mi $date';
  }

  @override
  String get suggestionActionPickTime => 'Wybierz godzinę';

  @override
  String get suggestionActionPutAwayAll => 'Odłóż wszystkie';

  @override
  String suggestionActionPutAwayAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odłóż $count pomysłu',
      many: 'Odłóż wszystkie $count pomysłów',
      few: 'Odłóż wszystkie $count pomysły',
      one: 'Odłóż $count pomysł',
    );
    return '$_temp0';
  }

  @override
  String get suggestionActionOpen => 'Otwórz';

  @override
  String get suggestionActionGotIt => 'Rozumiem';

  @override
  String get suggestionActionLater => 'Później';

  @override
  String get suggestionActionSomethingElse => 'Coś innego';

  @override
  String get suggestionTurnedOn => 'Włączono';

  @override
  String suggestionReminderSet(String date) {
    return 'Ustawiono przypomnienie: $date';
  }

  @override
  String get suggestionSnoozed => 'Zapisano na później';

  @override
  String get suggestionSnoozedExpired => 'Odłożono – przełożono dwukrotnie';

  @override
  String suggestionPutAwayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odłożono $count pomysłu',
      many: 'Odłożono $count pomysłów',
      few: 'Odłożono $count pomysły',
      one: 'Odłożono $count pomysł',
    );
    return '$_temp0';
  }

  @override
  String get suggestionUndo => 'Cofnij';

  @override
  String get suggestionLaterTomorrow => 'Jutro rano';

  @override
  String get suggestionLaterEvening => 'Dziś wieczorem';

  @override
  String get suggestionLaterNextWeek => 'W przyszłym tygodniu';

  @override
  String suggestionMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Czeka jeszcze $count pomysłu',
      many: 'Czeka jeszcze $count pomysłów',
      few: 'Czekają jeszcze $count pomysły',
      one: 'Czeka jeszcze $count pomysł',
    );
    return '$_temp0';
  }

  @override
  String botIdeasGrouped(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count pomysłu',
      many: '$name · $count pomysłów',
      few: '$name · $count pomysły',
      one: '$name · $count pomysł',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutine(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count wyniku rutyny dzisiaj',
      many: '$name · $count wyników rutyn dzisiaj',
      few: '$name · $count wyniki rutyn dzisiaj',
      one: '$name · $count wynik rutyny dzisiaj',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNotice(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count aktualizacji dzisiaj',
      many: '$name · $count aktualizacji dzisiaj',
      few: '$name · $count aktualizacje dzisiaj',
      one: '$name · $count aktualizacja dzisiaj',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutinePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku rutyny dzisiaj',
      many: '$count wyników rutyn dzisiaj',
      few: '$count wyniki rutyn dzisiaj',
      one: '$count wynik rutyny dzisiaj',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNoticePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktualizacji dzisiaj',
      many: '$count aktualizacji dzisiaj',
      few: '$count aktualizacje dzisiaj',
      one: '$count aktualizacja dzisiaj',
    );
    return '$_temp0';
  }

  @override
  String briefSinceYesterday(String summary) {
    return 'Od wczoraj: $summary';
  }

  @override
  String briefSincePages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count strony',
      many: '$count stron',
      few: '$count strony',
      one: '$count strona',
    );
    return '$_temp0';
  }

  @override
  String briefSinceRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku rutyny',
      many: '$count wyników rutyn',
      few: '$count wyniki rutyn',
      one: '$count wynik rutyny',
    );
    return '$_temp0';
  }

  @override
  String briefSinceUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktualizacji',
      many: '$count aktualizacji',
      few: '$count aktualizacje',
      one: '$count aktualizacja',
    );
    return '$_temp0';
  }

  @override
  String get notifTurnOn => 'Włącz';

  @override
  String get notifOpen => 'Otwórz';

  @override
  String get notifGotIt => 'Rozumiem';

  @override
  String get notifRemindMe => 'Przypomnij mi';

  @override
  String get notifLater => 'Później';

  @override
  String get notifBrowserChannel => 'Zadania przeglądarki';

  @override
  String notifBrowserUsing(String bot) {
    return '$bot używa twojej przeglądarki';
  }

  @override
  String notifBrowserUsingSite(String bot, String site) {
    return '$bot używa twojej przeglądarki · $site';
  }

  @override
  String get notifBrowserPausedBattery => 'Wstrzymano, żeby oszczędzać baterię';

  @override
  String get notifBrowserPaused => 'Zadanie przeglądarki wstrzymane';

  @override
  String get notifBrowserCarryOn => 'Otwórz Casama, żeby kontynuować.';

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
  String get watchTurnOn => 'Włącz';

  @override
  String get watchGotIt => 'Rozumiem';

  @override
  String get watchRemindMe => 'Przypomnij';

  @override
  String get watchLater => 'Później';

  @override
  String get watchOpen => 'Otwórz';

  @override
  String get costModeLabel => 'Widok kosztów';

  @override
  String get costModePaid => 'Zapłacone';

  @override
  String get costModeEstimated => 'Szacowane';

  @override
  String get costPaid => 'Zapłacono';

  @override
  String get costEstimatedTitle => 'Szacowane';

  @override
  String get costMarginListPrices => 'Marża w cenach katalogowych';

  @override
  String get costFreePlan => 'Plan darmowy';

  @override
  String costFreePlanCalls(String count) {
    return 'Plan darmowy · wywołania: $count';
  }

  @override
  String costCapUsage(String used, String limit, String unit) {
    return '$used / $limit $unit';
  }

  @override
  String get costShareOfOwnServers => 'Udział własnych serwerów';

  @override
  String costIncludedCredit(String amount) {
    return '$amount/mies. w cenie';
  }

  @override
  String costAtListPrices(String amount) {
    return '$amount w cenach katalogowych';
  }

  @override
  String costEmptyPaidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Przez $days dnia nic nie zapłacono',
      many: 'Przez te $days dni nic nie zapłacono',
      few: 'Przez te $days dni nic nie zapłacono',
      one: 'Przez $days dzień nic nie zapłacono',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyPaidRange => 'W te dni nic nie zapłacono';

  @override
  String get costEmptyPaidFiltered => 'Nic nie zapłacono w ramach tych filtrów';

  @override
  String costSpokenPaid(String amount) {
    return 'zapłacono $amount';
  }

  @override
  String costSpokenEstimated(String amount) {
    return 'szacowano $amount';
  }

  @override
  String costSpendCardPaidSemantics(
    String paid,
    String charged,
    String margin,
  ) {
    return 'Wydatki z ostatnich 30 dni: zapłacono $paid, naliczono $charged, marża w cenach katalogowych $margin';
  }

  @override
  String get costTabConsumables => 'Zmienne';

  @override
  String get costTabFixed => 'Koszty stałe';

  @override
  String get costSectionLabel => 'Typ kosztu';

  @override
  String get costCurrencyLabel => 'Waluta';

  @override
  String get costCurrencyUsd => 'USD';

  @override
  String get costCurrencyPhp => 'PHP';

  @override
  String costFxRateNote(String rate, String date) {
    return 'Przeliczone z USD po kursie 1 USD = ₱$rate ($date).';
  }

  @override
  String costFxRateFallback(String rate) {
    return 'Przeliczone z USD po kursie 1 USD = ₱$rate (kurs szacunkowy).';
  }

  @override
  String get costFixedMonthlyTotal => 'Suma miesięczna';

  @override
  String get costFixedYearlyTotal => 'Suma roczna';

  @override
  String get costFixedSubscriptions => 'Subskrypcje';

  @override
  String get costFixedNextRenewal => 'Następne odnowienie';

  @override
  String get costFixedSummary => 'Cykliczne subskrypcje i odnowienia';

  @override
  String get costFixedCycleMonthly => 'Co miesiąc';

  @override
  String get costFixedCycleQuarterly => 'Co kwartał';

  @override
  String get costFixedCycleYearly => 'Co rok';

  @override
  String costFixedCycleMonths(int months) {
    return 'Co $months mies.';
  }

  @override
  String costFixedPerMonth(String amount) {
    return '$amount/mies.';
  }

  @override
  String costFixedPerYear(String amount) {
    return '$amount/rok';
  }

  @override
  String costFixedPerPeriod(String amount, int months) {
    return '$amount / $months mies.';
  }

  @override
  String costFixedRenewsOn(String date) {
    return 'Odnawia się $date';
  }

  @override
  String get costFixedNoPrice => 'Nie ustawiono ceny';

  @override
  String costFixedUnpricedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bez ceny',
      many: '$count bez ceny',
      few: '$count bez ceny',
      one: '$count bez ceny',
    );
    return '$_temp0';
  }

  @override
  String get costFixedColService => 'Usługa';

  @override
  String get costFixedColPeriod => 'Okres rozliczeniowy';

  @override
  String get costFixedColRenews => 'Następne odnowienie';

  @override
  String get costFixedColAmount => 'Kwota';

  @override
  String get costFixedEmpty =>
      'Nie skonfigurowano jeszcze stałych subskrypcji. Dodaj ceny odnowień w Dostawcach.';

  @override
  String get costFixedNote =>
      'Stałe subskrypcje są zarządzane w Dostawcach i rozliczane oddzielnie od dziennego zużycia zmiennego.';

  @override
  String get vendorBillingFree => 'Plan darmowy';

  @override
  String get vendorBillingMetered => 'Rozliczane według użycia';

  @override
  String get vendorBillingFreeHelp =>
      'Użycie zatrzymuje się na limicie i liczy się jako 0 \$ zapłacone.';

  @override
  String get vendorBillingMeteredHelp =>
      'Użycie jest opłacane według zapisanego kosztu.';

  @override
  String get vendorIncludedUsd => 'Miesięczny wliczony kredyt (USD)';

  @override
  String get vendorIncludedUsdHelp =>
      'Użycie do tej kwoty w każdym miesiącu kalendarzowym liczy się jako 0 \$ zapłacone.';

  @override
  String upgradePromptIncludedIn(String plan) {
    return 'W planie $plan i wyższych.';
  }

  @override
  String get upgradePromptBotsTitle => 'Potrzebujesz więcej botów?';

  @override
  String upgradePromptBotsBody(int count) {
    return 'Twój obecny plan obejmuje maksymalnie $count botów. Ulepsz plan, żeby utworzyć więcej botów do swoich projektów.';
  }

  @override
  String get upgradePromptComputersTitle =>
      'Potrzebujesz kolejnego komputera w chmurze?';

  @override
  String upgradePromptComputersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komputera w chmurze',
      many: '$count komputerów w chmurze',
      few: '$count komputery w chmurze',
      one: '$count komputer w chmurze',
    );
    return 'Twój obecny plan obejmuje $_temp0. Ulepsz plan, żeby uruchamiać więcej komputerów równocześnie.';
  }

  @override
  String get upgradePromptProactiveTitle => 'Więcej samodzielnych botów';

  @override
  String upgradePromptProactiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bota odzywającego się samodzielnie',
      many: '$count botów odzywających się samodzielnie',
      few: '$count boty odzywające się samodzielnie',
      one: '$count bota odzywającego się samodzielnie',
    );
    return 'Twój obecny plan pozwala na $_temp0. Ulepsz plan, żeby włączyć wiadomości od większej liczby botów.';
  }

  @override
  String get upgradePromptCheckinsTitle => 'Szybsze wiadomości od bota';

  @override
  String upgradePromptCheckinsBody(int hours) {
    return 'Twój obecny plan sprawdza najwyżej co $hours godz. Ulepsz plan, żeby boty sprawdzały częściej.';
  }

  @override
  String get upgradePromptDomainsTitle => 'Użyj własnej domeny';

  @override
  String get upgradePromptDomainsFreeBody =>
      'Podłącz lub kup własną domenę dla opublikowanych witryn.';

  @override
  String upgradePromptDomainsLimitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count własnej domeny',
      many: '$count własnych domen',
      few: '$count własne domeny',
      one: '$count własną domenę',
    );
    return 'Twój obecny plan obejmuje $_temp0. Ulepsz plan, żeby dodać kolejne domeny.';
  }

  @override
  String get upgradePromptEmailTitle => 'Więcej adresów e-mail botów';

  @override
  String get upgradePromptEmailAddressBody =>
      'Limit adresów e-mail dla botów w twoim planie został osiągnięty. Ulepsz plan, żeby dać kolejnym botom własną skrzynkę odbiorczą.';

  @override
  String get upgradePromptEmailOutboundTitle =>
      'Wysyłanie e-maili do nowych osób';

  @override
  String get upgradePromptEmailOutboundBody =>
      'W planie Darmowym boty mogą odpowiadać na przychodzące wiadomości. Ulepsz plan, żeby boty mogły zaczynać nowe wątki e-mail.';

  @override
  String get botEmailOutboundTitle => 'Wysyłanie nowych e-maili';

  @override
  String get botEmailOutboundFreeSubtitle =>
      'Tylko odpowiedzi w planie Darmowym – ulepsz, żeby pisać do nowych osób';

  @override
  String get creditsLowSeePlans => 'Mało kredytów · Zobacz plany';

  @override
  String get paywallRolloverReassurance =>
      'Niewykorzystane kredyty przechodzą na kolejny miesiąc. Możesz anulować w każdej chwili.';

  @override
  String get payFeedbackTitle => 'Krótkie pytanie';

  @override
  String get payFeedbackPrompt =>
      'Co sprawiłoby, że Casama byłoby dla ciebie warte swojej ceny?';

  @override
  String get payFeedbackHint =>
      'Funkcja, limit albo zadanie, za które chętnie zapłacisz…';

  @override
  String get suggestBrowserLookup =>
      'Sprawdź w przeglądarce najważniejsze wiadomości technologiczne z dzisiaj i streść 3 najlepsze historie.';

  @override
  String get suggestMorningBrief =>
      'Ustaw moje poranne podsumowanie na jutro na 8:00 z priorytetami i pogodą.';

  @override
  String bundleCardTitle(String bot) {
    return 'Plan bota $bot';
  }

  @override
  String bundleCardSubtitle(String bot) {
    return 'Żeby dokończyć samodzielnie, $bot potrzebuje:';
  }

  @override
  String get bundleStillNeedsYou => 'Nadal czeka na ciebie:';

  @override
  String bundleNeverNote(String bot) {
    return '$bot nigdy nie może zmieniać haseł ani ustawień weryfikacji dwuetapowej ani płacić bez pytania.';
  }

  @override
  String get bundleAllowedUntil => 'Dozwolone do';

  @override
  String get bundleAllowAllAndStart => 'Zezwól na wszystko i zacznij';

  @override
  String bundleAllowSelected(int count) {
    return 'Zezwól na $count i zacznij';
  }

  @override
  String get bundleEditLimits => 'Edytuj limity';

  @override
  String get bundleRecipientsHint =>
      'Odbiorcy (adresy e-mail oddzielone przecinkami)';

  @override
  String get bundleDomainsHint =>
      'Domeny (oddzielone przecinkami, np. acme.com)';

  @override
  String get bundleFixConnect => 'Połącz';

  @override
  String get bundleFixKeepAwake => 'Sprawdź komputer';

  @override
  String get bundleFixPlans => 'Zobacz plany';

  @override
  String bundleHoursOption(int hours) {
    return 'Za $hours godz.';
  }

  @override
  String get bundleActiveSection => 'Tymczasowe uprawnienia';

  @override
  String bundleEndsAt(String time) {
    return 'Kończy się o $time';
  }

  @override
  String get bundleEndNow => 'Zakończ teraz';

  @override
  String get bundleEndedNotice => 'Tymczasowe uprawnienia wygasły';

  @override
  String bundleLimitOnlyTo(String list) {
    return 'tylko do: $list';
  }

  @override
  String bundleLimitDomains(String list) {
    return 'w: $list';
  }

  @override
  String bundleLimitFolders(String list) {
    return 'tylko w: $list';
  }

  @override
  String get bundleFoldersHint =>
      'Foldery (ścieżki lub ID folderów Dysku oddzielone przecinkami)';

  @override
  String bundleSummaryTitle(int done, int total) {
    return 'Wykonano samodzielnie: $done z $total kroków';
  }

  @override
  String get bundleSummaryNothingWaited => 'Nic nie musiało na ciebie czekać.';

  @override
  String get bundleSummaryWaitedHeader => 'Czekało na ciebie';

  @override
  String bundleSummaryShowAll(int count) {
    return 'Pokaż wszystkie ($count)';
  }

  @override
  String get bundleSummaryApproveFinish => 'Zatwierdź i dokończ';

  @override
  String get bundleSummaryApproved => 'Zatwierdzono. Kończę teraz.';

  @override
  String previewCouldNotExtract(String name) {
    return 'Nie udało się wypakować pliku $name';
  }

  @override
  String previewFilterFiles(int count) {
    return 'Filtruj pliki ($count)…';
  }

  @override
  String previewArchiveSummary(int count, String size) {
    return 'Pliki: $count · $size';
  }

  @override
  String get previewNoFilesHere => 'Brak plików';

  @override
  String get previewGoToPage => 'Przejdź do strony';

  @override
  String get previewCancel => 'Anuluj';

  @override
  String get previewGo => 'Idź';

  @override
  String get previewFindInDocument => 'Znajdź w dokumencie…';

  @override
  String get previewPrevMatch => 'Poprzednie dopasowanie';

  @override
  String get previewNextMatch => 'Następne dopasowanie';

  @override
  String get previewCloseSearch => 'Zamknij wyszukiwanie';

  @override
  String get previewTocTooltip => 'Spis treści (T)';

  @override
  String get previewThumbnailsTooltip => 'Miniatury stron';

  @override
  String get previewSearchShortcutTooltip => 'Szukaj (⌘F)';

  @override
  String get previewZoomOut => 'Pomniejsz';

  @override
  String get previewZoomIn => 'Powiększ';

  @override
  String get previewNightPaper => 'Tryb nocny kartki';

  @override
  String get previewContents => 'Spis treści';

  @override
  String get previewRotate90 => 'Obróć o 90°';

  @override
  String get previewRotate => 'Obróć';

  @override
  String get previewRendered => 'Podgląd';

  @override
  String get previewSource => 'Źródło';

  @override
  String previewCodeLines(int count, String lang) {
    return 'Wiersze: $count$lang';
  }

  @override
  String get previewSearchCode => 'Szukaj w kodzie';

  @override
  String get previewDisableWordWrap => 'Wyłącz zawijanie wierszy';

  @override
  String get previewEnableWordWrap => 'Włącz zawijanie wierszy';

  @override
  String get previewCopyAll => 'Kopiuj wszystko';

  @override
  String get previewCopied => 'Skopiowano';

  @override
  String previewCopiedItem(String item) {
    return 'Skopiowano: $item';
  }

  @override
  String get previewFilterLines => 'Filtruj wiersze…';

  @override
  String get previewRows => 'Wiersze';

  @override
  String get previewSchema => 'Schemat';

  @override
  String previewCouldNotOpenAttachment(String name) {
    return 'Nie udało się otworzyć załącznika $name';
  }

  @override
  String get previewMailFrom => 'Od';

  @override
  String get previewMailTo => 'Do';

  @override
  String get previewMailCc => 'DW';

  @override
  String get previewMailDate => 'Data';

  @override
  String get previewEmptyMessageBody => '(Pusta treść wiadomości)';

  @override
  String previewEventNumber(int number) {
    return 'Wydarzenie $number';
  }

  @override
  String get previewStarts => 'Początek';

  @override
  String get previewEnds => 'Koniec';

  @override
  String get previewLocation => 'Miejsce';

  @override
  String get previewOrganizer => 'Organizator';

  @override
  String get previewPhone => 'Telefon';

  @override
  String get previewEmail => 'E-mail';

  @override
  String get previewWeb => 'Strona WWW';

  @override
  String previewSearchTranscript(int count) {
    return 'Szukaj w transkrypcie (kwestie: $count)…';
  }

  @override
  String get previewTranscriptCopied => 'Skopiowano transkrypt';

  @override
  String get previewLineCopied => 'Skopiowano linijkę';

  @override
  String get previewPause => 'Wstrzymaj';

  @override
  String get previewPlay => 'Odtwórz';

  @override
  String get previewTypeSampleText => 'Wpisz przykładowy tekst';

  @override
  String previewPxSize(int size) {
    return '$size px';
  }

  @override
  String get previewPreparingVideo => 'Przygotowywanie podglądu wideo…';

  @override
  String get previewPreparingAudio => 'Przygotowywanie podglądu dźwięku…';

  @override
  String get previewVideoTruncatedNotice =>
      'Podgląd pierwszych 5 min (720p) – Otwórz lub Zapisz, żeby zobaczyć cały plik';

  @override
  String previewMediaReady(String name, String size) {
    return '$name · $size, podgląd gotowy';
  }

  @override
  String get previewPlayMp4 => 'Odtwórz podgląd MP4';

  @override
  String get previewPlayMp3 => 'Odtwórz podgląd MP3';

  @override
  String get previewTypeLabel => 'Typ';

  @override
  String get previewSizeLabel => 'Rozmiar';

  @override
  String get previewCopy => 'Kopiuj';

  @override
  String previewLabelCopied(String label) {
    return 'Skopiowano: $label';
  }

  @override
  String get previewPreparingPresentation => 'Przygotowywanie prezentacji…';

  @override
  String get previewPrevSlide => 'Poprzedni slajd (←)';

  @override
  String get previewNextSlide => 'Następny slajd (→)';

  @override
  String get previewFilmstrip => 'Pasek slajdów (T)';

  @override
  String get previewSpeakerNotesTooltip => 'Notatki prelegenta (N)';

  @override
  String get previewSlides => 'Slajdy';

  @override
  String get previewAllPages => 'Wszystkie strony';

  @override
  String previewSpeakerNotesTitle(int number) {
    return 'Notatki prelegenta · Slajd $number';
  }

  @override
  String get previewCopyNotes => 'Kopiuj notatki';

  @override
  String get previewNotesCopied => 'Skopiowano notatki';

  @override
  String get previewNoSpeakerNotes =>
      'Brak notatek prelegenta na tym slajdzie.';

  @override
  String previewSlideTitle(int number, String title) {
    return 'Slajd $number$title';
  }

  @override
  String get previewCouldNotOpenSpreadsheet =>
      'Nie udało się otworzyć arkusza kalkulacyjnego';

  @override
  String get previewReturnToGrid => 'Wróć do interaktywnej siatki';

  @override
  String get previewFilterRows => 'Filtruj wiersze…';

  @override
  String get previewCopyCell => 'Kopiuj komórkę';

  @override
  String get previewNoMatchingRows => 'Brak pasujących wierszy';

  @override
  String get previewEmptySheet => 'Pusty arkusz';

  @override
  String previewLoadMoreRows(int loaded, int total) {
    return 'Wczytaj więcej wierszy ($loaded z $total)';
  }

  @override
  String previewSheetStatus(int rows, int cols) {
    return 'Wiersze: $rows · Kolumny: $cols';
  }

  @override
  String get previewGrid => 'Siatka';

  @override
  String get previewPrintPdf => 'Wydruk PDF';

  @override
  String get previewSearchSheet => 'Szukaj w arkuszu (⌘F)';

  @override
  String get previewDiff => 'Różnice';

  @override
  String get previewRaw => 'Surowy';

  @override
  String get previewTree => 'Drzewo';

  @override
  String get previewFilterKeys => 'Filtruj klucze…';

  @override
  String get previewNotebook => 'Notatnik';

  @override
  String get previewRawJson => 'Surowy JSON';

  @override
  String get previewCellCopied => 'Skopiowano komórkę';

  @override
  String previewBackTo(String name) {
    return 'Wróć do $name';
  }

  @override
  String get previewFullScreen => 'Pełny ekran (F)';

  @override
  String get previewExitFullScreen => 'Wyjdź z pełnego ekranu (Esc)';

  @override
  String approvalAccountLabel(String account) {
    return 'Konto: $account';
  }

  @override
  String get accountsSectionTitle => 'Konta';

  @override
  String get botsWithAccessTitle => 'Boty z dostępem';

  @override
  String get accountDefaultBadge => 'Domyślne';

  @override
  String get accountRenameAction => 'Zmień nazwę';

  @override
  String get accountSetDefaultAction => 'Ustaw jako domyślne';

  @override
  String get accountRenameTitle => 'Zmień nazwę konta';

  @override
  String get accountLabelField => 'Etykieta konta';

  @override
  String get accountLabelOptionalField => 'Etykieta konta (opcjonalnie)';

  @override
  String get accountLabelHint => 'np. Praca, Osobiste, Zespół';

  @override
  String addAnotherAppAccount(String app) {
    return 'Dodaj kolejne konto $app';
  }

  @override
  String disconnectAccountTitle(String name) {
    return 'Odłączyć $name?';
  }

  @override
  String disconnectAccountBody(String sharedNote, String otherNote) {
    return 'Boty stracą dostęp do tego konta.$sharedNote$otherNote';
  }

  @override
  String disconnectAllAccountsTitle(int count, String app) {
    return 'Odłączyć wszystkie konta $app ($count)?';
  }

  @override
  String disconnectAllAccountsBody(String app) {
    return 'Boty stracą dostęp do każdego połączonego konta $app.';
  }

  @override
  String disconnectAllAccountsButton(int count) {
    return 'Odłącz wszystkie konta ($count)';
  }

  @override
  String get noConnectedAccountsForApp =>
      'Brak połączonych kont dla tej aplikacji.';

  @override
  String accountsSharedWithNote(String apps) {
    return 'Konta tutaj są współdzielone z: $apps.';
  }

  @override
  String botAccountAccessHelp(String app, String bot) {
    return 'Wybierz, których kont $app może używać $bot.';
  }

  @override
  String allAppAccountsToggle(String app) {
    return 'Wszystkie konta $app';
  }

  @override
  String accountIdentityConnected(String identity) {
    return 'Połączono: $identity';
  }

  @override
  String accountAlreadyConnectedMessage(String app) {
    return 'Konto $app jest już połączone.';
  }

  @override
  String get tryDifferentAccount => 'Użyj innego konta';

  @override
  String connectedCountBadge(int count) {
    return 'Połączono: $count';
  }

  @override
  String moreAccountsCount(int count) {
    return '+$count więcej';
  }

  @override
  String get identityConfirmBody =>
      'To wrażliwe działanie, więc Casama najpierw cię o to pyta. Kontynuuj tylko wtedy, gdy zostało rozpoczęte przez ciebie. Żeby zamiast tego wpisywać tutaj kod PIN, ustaw go w Blokadzie aplikacji.';

  @override
  String get identityConfirmTakeControlBody =>
      'Zaraz przejmiesz kontrolę nad tym komputerem, wraz z jego zalogowanymi witrynami i plikami. Kontynuuj tylko wtedy, gdy tego chcesz. Żeby zamiast tego wpisywać tutaj kod PIN, ustaw go w Blokadzie aplikacji.';

  @override
  String get identityConfirmContinue => 'Kontynuuj';

  @override
  String get identityCheckTimedOut =>
      'Nic nie zrobiono: upłynął czas na potwierdzenie.';

  @override
  String get updateCheckChecking => 'Sprawdzanie aktualizacji…';

  @override
  String updateCheckUpToDate(String version) {
    return 'Casama jest aktualne ($version).';
  }

  @override
  String get updateCheckFailed =>
      'Nie udało się sprawdzić aktualizacji. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get cardProductsView => 'Zobacz';

  @override
  String cardProductsViewAt(String store) {
    return 'Zobacz w $store';
  }

  @override
  String connectedAccountNumbered(int n) {
    return 'Konto $n';
  }

  @override
  String get fullAppNeeded =>
      'Wymaga pełnej aplikacji na system Linux (AppImage lub tar.gz) z casama.ai';

  @override
  String get fullAppNeededShort => 'pełna aplikacja';

  @override
  String get snapMicNotAllowed =>
      'Casama nie może jeszcze korzystać z mikrofonu. Zezwól na niego w App Center → Casama → Uprawnienia albo uruchom: snap connect casama:audio-record';

  @override
  String get pinBot => 'Przypnij';

  @override
  String get unpinBot => 'Odepnij';

  @override
  String get maxPinnedBots => 'Możesz przypiąć maksymalnie 4 boty.';

  @override
  String get navInbox => 'Skrzynka';

  @override
  String needsYouUpdatesSuffix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n aktualizacji',
      many: '$n aktualizacji',
      few: '$n aktualizacje',
      one: '$n aktualizacja',
    );
    return '· $_temp0';
  }

  @override
  String askBotPlaceholder(String name) {
    return 'Zapytaj: $name';
  }

  @override
  String get mentionTip => 'Wpisz @, żeby wspomnieć innego bota lub aplikację';

  @override
  String get topicsSheetTitle => 'Tematy';

  @override
  String get workingEllipsis => 'Praca w toku…';

  @override
  String get settingsNotificationsTitle => 'Powiadomienia i e-maile';

  @override
  String get settingsNotificationsRow =>
      'Cisza nocna, powiadomienia push i aktualizacje e-mailem';

  @override
  String get settingsSecurityRow =>
      'Konto, logowanie dwuetapowe, klucze dostępu i blokada aplikacji';

  @override
  String get settingsAdvancedRow =>
      'Komputery, sekrety, klucze, urządzenia i opcje czatu';

  @override
  String get settingsAdvancedInfraSection => 'Infrastruktura i klucze';

  @override
  String get settingsAdvancedDevicesSection => 'Urządzenia i ekrany';

  @override
  String get settingsAdvancedChatSection => 'Czat i zachowanie aplikacji';

  @override
  String get settingsSandboxProviderTitle => 'Dostawca piaskownicy';

  @override
  String get settingsSandboxProviderRow =>
      'Wybierz, gdzie działają komputery botów, albo użyj własnego klucza API';

  @override
  String get reachabilityOfflineTitle => 'Brak połączenia z serwerem';

  @override
  String get reachabilityDockerTitle => 'Docker nie jest uruchomiony';

  @override
  String get reachabilityReconnecting => 'Ponowne łączenie…';

  @override
  String get reachabilityBackOnline => 'Znowu online';

  @override
  String get reachabilityOfflineHint => 'Ponowna próba automatyczna';

  @override
  String get reachabilityDockerHint => 'Otwórz Dockera, żeby uruchomić serwer';

  @override
  String get reachabilityServerOfflineHint =>
      'Sprawdź, czy komputer hosta jest wybudzony';

  @override
  String get reachabilityRetry => 'Ponów';

  @override
  String get liveTrayWaitingForYou => 'Czeka na ciebie';

  @override
  String get liveTrayThinking => 'Myślę…';

  @override
  String liveTrayReplyHint(String name) {
    return 'Odpowiedz: $name…';
  }

  @override
  String get liveTrayStop => 'Zatrzymaj';

  @override
  String get liveTrayNoMessages => 'Brak wiadomości';

  @override
  String get liveTrayExpand => 'Pokaż ostatnie wiadomości';

  @override
  String get liveTrayCollapse => 'Ukryj ostatnie wiadomości';

  @override
  String liveTrayOpening(String target) {
    return 'Otwieram $target';
  }

  @override
  String liveTrayClicking(String target) {
    return 'Klikam $target';
  }

  @override
  String get liveTrayTyping => 'Pisze…';

  @override
  String get liveTrayReadingPage => 'Czyta stronę';

  @override
  String liveTrayPressing(String key) {
    return 'Naciska $key';
  }

  @override
  String get liveTrayUsingDesktop => 'Korzysta z pulpitu';

  @override
  String get appBrowserModeAuto => 'Inteligentny (Zalecany)';

  @override
  String get appBrowserModeAutoHelp =>
      'Używa tego urządzenia, gdy jesteś przy komputerze albo gdy witryna wymaga twojej uwagi; do rutyn i zadań w tle używa komputera bota.';

  @override
  String get sidePanelBrowser => 'Przeglądarka';

  @override
  String get liveStatusWorking => 'Pracuje';

  @override
  String get liveStatusInControl => 'Masz kontrolę';

  @override
  String get liveStatusInteractive => 'Interaktywna';

  @override
  String get appBrowserRequestMobileSite => 'Wersja mobilna witryny';

  @override
  String get appBrowserRequestDesktopSite => 'Wersja na komputer';

  @override
  String appBrowserRememberedFor(String host) {
    return 'Zapamiętano dla $host';
  }

  @override
  String get appBrowserPageZoom => 'Powiększenie strony';

  @override
  String get appBrowserFindInPageItem => 'Znajdź na stronie';

  @override
  String get appBrowserFindInPage => 'Znajdź na stronie';

  @override
  String get appBrowserCopyLink => 'Kopiuj link';

  @override
  String get appBrowserLinkCopied => 'Skopiowano link';

  @override
  String get appBrowserSharePage => 'Udostępnij stronę';

  @override
  String get appBrowserOpenInSystemBrowser =>
      'Otwórz w przeglądarce systemowej';

  @override
  String appBrowserClearDataFor(String host) {
    return 'Wyczyść dane dla $host…';
  }

  @override
  String appBrowserClearDataForTitle(String host) {
    return 'Wyczyść dane dla $host';
  }

  @override
  String get appBrowserSettingsItem => 'Ustawienia przeglądarki';

  @override
  String get appBrowserClearBrowserData => 'Wyczyść dane przeglądarki';

  @override
  String get appBrowserClearCache => 'Wyczyść pamięć podręczną';

  @override
  String get appBrowserClearCacheHelp =>
      'Naprawia nieaktualne strony bez wylogowywania cię';

  @override
  String get appBrowserClearCookies => 'Wyczyść pliki cookie i logowania';

  @override
  String get appBrowserClearCookiesHelp => 'Wylogowuje cię z witryn';

  @override
  String get appBrowserClearStorage => 'Wyczyść dane witryn';

  @override
  String get appBrowserClearStorageHelp =>
      'Local storage, IndexedDB i wątki service worker';

  @override
  String get appBrowserClearEverything => 'Wyczyść wszystko';

  @override
  String appBrowserClearEverythingHelp(String site) {
    return 'Pamięć podręczna, pliki cookie i dane dla: $site';
  }

  @override
  String get appBrowserOptions => 'Opcje przeglądarki';

  @override
  String appBrowserExternalBlocked(String scheme) {
    return 'Zablokowano otwarcie zewnętrznej aplikacji ($scheme://)';
  }

  @override
  String get appBrowserOpenAnyway => 'Otwórz';

  @override
  String get appBrowserUserAgent => 'User-Agent';

  @override
  String get appBrowserCustomUserAgent => 'Własny User-Agent';

  @override
  String get appBrowserDefaultZoom => 'Domyślne powiększenie strony';

  @override
  String get appBrowserPageAppearance => 'Wygląd stron';

  @override
  String get appBrowserFollowCasama => 'Zgodny z Casama';

  @override
  String get appBrowserMediaAutoplay => 'Autoodtwarzanie multimediów';

  @override
  String get appBrowserAutoplayRequireTap => 'Wymagaj naciśnięcia';

  @override
  String get appBrowserAutoplayAllowMuted => 'Zezwalaj na wyciszone';

  @override
  String get appBrowserDisplayIdentity => 'Wygląd i tożsamość';

  @override
  String get appBrowserDefaultSitesHelp =>
      'Domyślnie dla wszystkich witryn (można przełączyć osobno w menu przeglądarki)';

  @override
  String get appBrowserPrivacyContent => 'Prywatność i treść';

  @override
  String get appBrowserBlockExternal =>
      'Blokuj linki do zewnętrznych aplikacji';

  @override
  String get appBrowserBlockExternalHelp =>
      'Uniemożliwia witrynom przekierowywanie poza Casama do innych aplikacji';

  @override
  String get appBrowserBlockPopups => 'Blokuj wyskakujące okna';

  @override
  String get appBrowserPopupsBlocked => 'Wyskakujące okna są blokowane';

  @override
  String get appBrowserPopupsSameTab =>
      'Wyskakujące okna otwierają się w tej samej karcie';

  @override
  String get appBrowserJavaScript => 'JavaScript';

  @override
  String get appBrowserJavaScriptHelp =>
      'Wymagany, żeby boty mogły czytać strony i na nich działać';

  @override
  String get appBrowserBlockThirdPartyCookies =>
      'Blokuj pliki cookie firm trzecich';

  @override
  String get appBrowserBlockThirdPartyCookiesHelp =>
      'Ogranicza śledzenie między witrynami';

  @override
  String get appBrowserSiteOverrides => 'Wyjątki witryn';

  @override
  String get appBrowserResetOverride => 'Resetuj wyjątek';

  @override
  String get sessionExpiredMessage =>
      'Twoja sesja wygasła lub wymaga ponownego logowania.';

  @override
  String get outOfCreditsUnavailableTitle => 'Darmowe kredyty niedostępne';

  @override
  String get outOfCreditsUnavailableBody =>
      'Możesz dodać własny klucz modelu, ulepszyć plan albo napisać do pomocy technicznej.';

  @override
  String get liveClearBrowserData => 'Wyczyść dane przeglądarki…';

  @override
  String get liveGoToUrl => 'Otwórz adres URL';

  @override
  String get liveGoToUrlHelp => 'Otwiera adres w przeglądarce komputera.';

  @override
  String get routineTriggerListening => 'Nasłuchuje';

  @override
  String get routineTriggerSettingUp => 'Konfigurowanie…';

  @override
  String get routineTriggerRemoving => 'Usuwanie';

  @override
  String get routineConditionLabel => 'Tylko gdy… (opcjonalnie)';

  @override
  String get routineConditionHintVip =>
      'np. pilny błąd klienta albo nadawca VIP';

  @override
  String get routineConditionHintInvoice =>
      'np. pilny błąd klienta albo faktura powyżej 500 \$';

  @override
  String get routineCooldown => 'Przerwa między uruchomieniami';

  @override
  String get routineTestTesting => 'Testowanie…';

  @override
  String get routineTestTrigger => 'Przetestuj wyzwalacz';

  @override
  String get routineTestMatched =>
      'Zdarzenie testowe pasuje – ta rutyna uruchomiłaby się.';

  @override
  String routineTestSkipped(String reason) {
    return 'Zdarzenie testowe pominięte ($reason).';
  }

  @override
  String get routineRevealSecret => 'Pokaż klucz podpisu';

  @override
  String get routineSecretCopiedOnce =>
      'Skopiowano klucz podpisu do schowka (pokazywany tylko raz).';

  @override
  String get routineRotateSecret => 'Zmień klucz podpisu';

  @override
  String get routineSecretRotated =>
      'Skopiowano nowy klucz podpisu do schowka.';

  @override
  String get routineRecentEvents => 'Ostatnie zdarzenia';

  @override
  String get routineNoEvents => 'Nie odebrano jeszcze żadnych zdarzeń.';

  @override
  String get routineNudgeEvent =>
      'Reaguj od razu bez pustych uruchomień – przełączyć na wyzwalacz zdarzeń?';

  @override
  String get routineNudgeUse => 'Użyj zdarzenia';

  @override
  String get routineNoAppTriggers =>
      'Połącz aplikację (Gmail, GitHub, Slack, Typeform, HubSpot…) w sekcji Aplikacje, żeby uruchamiać rutyny po zdarzeniach w czasie rzeczywistym.';

  @override
  String get routineAppEvent => 'Zdarzenie w aplikacji';

  @override
  String get routineDeviceEvent => 'Zdarzenie urządzenia';

  @override
  String get routineTargetPlace => 'Nazwa miejsca (np. Dom, Praca)';

  @override
  String get routineTargetApp => 'Nazwa aplikacji';

  @override
  String get routineTargetFolder => 'Nazwa folderu (np. Pobrane)';

  @override
  String get routineTargetSite => 'Adres witryny (np. github.com)';

  @override
  String get routineTargetGeneric => 'Cel';

  @override
  String get routineFilePattern => 'Wzorzec pliku (opcjonalnie, np. *.pdf)';

  @override
  String get routineWebhookFormat => 'Format webhooka';

  @override
  String get routineWebhookStandard => 'Standard Webhooks (Zalecany)';

  @override
  String get routineWebhookBearer => 'Token Bearer';

  @override
  String get sandboxByoTitle => 'Podłącz własnego dostawcę piaskownicy';

  @override
  String get sandboxByoHelp =>
      'Wybierz, gdzie uruchamiają się nowe komputery botów. Komputery korzystające z własnego klucza API rozlicza bezpośrednio ten dostawca i nie zużywają godzin komputera Casama.';

  @override
  String get sandboxByoDisabled =>
      'Podłączanie własnych dostawców piaskownicy zostało wyłączone przez administratora tego serwera.';

  @override
  String get sandboxRunOn => 'Nowe komputery uruchamiają się na';

  @override
  String sandboxDefaultProvider(String provider) {
    return 'Domyślny ($provider)';
  }

  @override
  String get sandboxHideManualKey => 'Ukryj pola ręcznego klucza API';

  @override
  String sandboxConnectWithKey(String provider) {
    return 'Albo połącz się, używając klucza API $provider';
  }

  @override
  String get sandboxTestConnection => 'Sprawdź połączenie';

  @override
  String get sandboxSavedKeep => 'Zapisano – zostaw puste, żeby zachować';

  @override
  String get sandboxAdminTitle => 'Dostawca piaskownicy (Komputery)';

  @override
  String get sandboxAdminAllowOwn =>
      'Pozwalaj przestrzeniom roboczym używać własnego klucza API piaskownicy';

  @override
  String get sandboxAdminDefaultProvider =>
      'Domyślny dostawca dla nowych komputerów';

  @override
  String get sandboxAdminDefaultDocker => 'Domyślny (Docker / .env)';

  @override
  String get sandboxAdminSave => 'Zapisz ustawienia piaskownicy';

  @override
  String sandboxSignInWith(String provider) {
    return 'Zaloguj się przez $provider';
  }

  @override
  String sandboxReauthHelp(String provider) {
    return 'Twoje połączenie z $provider wygasło lub zostało odłączone. Zaloguj się ponownie przez $provider, żeby wznowić działanie komputerów.';
  }

  @override
  String sandboxConnectedHelp(String provider) {
    return 'Casama odświeża twój dostęp do $provider automatycznie. Bez kopiowania i rotacji kluczy API.';
  }

  @override
  String sandboxConnectHelp(String provider) {
    return 'Połącz konto $provider jednym kliknięciem bez kopiowania klucza API. Wybierasz, jakie uprawnienia dostaje Casama.';
  }

  @override
  String sandboxMissingScopes(String scopes) {
    return 'Brakujące uprawnienia: $scopes. Połącz ponownie i zostaw je zaznaczone, żeby Casama mogło uruchamiać i zatrzymywać komputery.';
  }

  @override
  String sandboxWaitingSignIn(String provider) {
    return 'Oczekiwanie na logowanie w $provider w przeglądarce…';
  }

  @override
  String sandboxReconnectWith(String provider) {
    return 'Połącz ponownie z $provider';
  }

  @override
  String get openLinkInCasama => 'Otwórz w Casama';

  @override
  String limitOfferDaily(String plan, String to, String from) {
    return '$plan: $to dziennie zamiast $from';
  }

  @override
  String limitOfferSteps(String plan, int to, int from) {
    return '$plan: $to kroków na uruchomienie zamiast $from';
  }

  @override
  String limitOfferPerMonth(String price) {
    return '$price / miesiąc';
  }

  @override
  String limitOfferGet(String plan) {
    return 'Wybierz $plan';
  }

  @override
  String limitOfferTry(String plan, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Wypróbuj $plan bezpłatnie przez $days dnia',
      many: 'Wypróbuj $plan bezpłatnie przez $days dni',
      few: 'Wypróbuj $plan bezpłatnie przez $days dni',
      one: 'Wypróbuj $plan bezpłatnie przez $days dzień',
    );
    return '$_temp0';
  }

  @override
  String get limitOfferSeeAll => 'Zobacz wszystkie plany';

  @override
  String appBrowserOtherBotUsing(String bot) {
    return '$bot korzysta z tej przeglądarki';
  }

  @override
  String appBrowserOtherBotNeedsYou(String bot) {
    return '$bot potrzebuje cię w tej przeglądarce';
  }

  @override
  String appBrowserOtherBotWantsSite(String site) {
    return 'Chce otworzyć $site';
  }

  @override
  String appBrowserLastUsedBy(String bot) {
    return 'Ostatnio w użyciu przez: $bot';
  }

  @override
  String appBrowserLastUsedByOn(String bot, String site) {
    return 'Ostatnio używane przez $bot w witrynie $site';
  }

  @override
  String appBrowserOpenBotChat(String bot) {
    return 'Otwórz $bot';
  }

  @override
  String get appBrowserShowPage => 'Pokaż stronę';

  @override
  String get screenHeldYouInControl => 'Sterujesz ekranem';

  @override
  String screenHeldHandsBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Oddaje kontrolę samoczynnie za $minutes minuty',
      many: 'Oddaje kontrolę samoczynnie za $minutes minut',
      few: 'Oddaje kontrolę samoczynnie za $minutes minuty',
      one: 'Oddaje kontrolę samoczynnie za $minutes minutę',
    );
    return '$_temp0';
  }

  @override
  String get screenHeldHandsBackSoon =>
      'Oddaje kontrolę samoczynnie za mniej niż minutę';

  @override
  String computerInUseOtherChat(String name) {
    return '$name korzysta z tego komputera na innym czacie';
  }

  @override
  String get computerErrorSnapshotMissing =>
      'Komputer nie mógł przywrócić ostatniej migawki. Spróbuj ponownie, uruchamiając go od zera.';

  @override
  String get computerErrorFileMissing =>
      'Nie znaleziono pliku potrzebnego temu komputerowi. Spróbuj ponownie, uruchamiając go od zera.';

  @override
  String get updatesManagedByMicrosoftStore =>
      'Aktualizacjami zarządza Microsoft Store.';

  @override
  String get linuxCloseConfirmTitle => 'Zamknąć Casama?';

  @override
  String get linuxCloseConfirmBody =>
      'Na tym pulpicie brak zasobnika systemowego, więc zamknięcie tego okna zamknie Casama. Boty na twoim serwerze będą dalej pracować, ale nie zobaczysz aktualizacji na żywo ani próśb, dopóki nie otworzysz Casama ponownie.';

  @override
  String get linuxCloseConfirmCancel => 'Zostaw otwarte';

  @override
  String get inviteSheetTitle => 'Wyślij swoje zaproszenie';

  @override
  String get inviteSheetSubtitle => 'Wybierz sposób wysłania.';

  @override
  String inviteSheetSubtitleNamed(String name) {
    return 'Dla $name. Wybierz sposób wysłania.';
  }

  @override
  String get inviteCardHeadline => 'Masz zaproszenie do Casama';

  @override
  String inviteCardHeadlineNamed(String name) {
    return '$name, masz zaproszenie do Casama';
  }

  @override
  String inviteCardPerkBonus(String amount) {
    return 'Do tego $amount darmowego użycia po pierwszym czacie';
  }

  @override
  String get inviteCardPerkScarce => 'Omiń listę oczekujących i wejdź od razu';

  @override
  String get inviteCardPerk =>
      'Współpracownicy AI, którzy załatwiają sprawy za ciebie';

  @override
  String get inviteSendWhatsApp => 'WhatsApp';

  @override
  String get inviteSendTelegram => 'Telegram';

  @override
  String get inviteSendMessages => 'Wiadomości';

  @override
  String get inviteSendEmail => 'E-mail';

  @override
  String get inviteSendMore => 'Więcej';

  @override
  String get inviteSendFailed =>
      'Nie udało się otworzyć tej aplikacji. Wybierz ją w sekcji Więcej.';

  @override
  String get inviteEmailSubject => 'Twoje zaproszenie do Casama';

  @override
  String get inviteStory => 'Udostępnij w Relacji';

  @override
  String get inviteStoryHelp => 'Obrazek z kodem QR do Relacji i Statusu';

  @override
  String get inviteQr => 'Pokaż kod QR';

  @override
  String get inviteQrHelp => 'Dla znajomego, który jest tuż obok';

  @override
  String get inviteContacts => 'Z Kontaktów';

  @override
  String get inviteContactsHelp =>
      'Wybierz znajomego. Jego dane zostają na tym urządzeniu.';

  @override
  String get inviteCopyLinkHelp => 'Wklej gdziekolwiek';

  @override
  String get inviteWatchFilm => 'Obejrzyj film o Casama';

  @override
  String get inviteStoryHeadline => 'Mam dla ciebie zaproszenie do Casama';

  @override
  String inviteStoryHeadlineNamed(String name) {
    return '$name, mam dla ciebie zaproszenie do Casama';
  }

  @override
  String get inviteStoryScan => 'Zeskanuj, żeby dołączyć';

  @override
  String get inviteStoryShare => 'Udostępnij obrazek';

  @override
  String get inviteStoryPick => 'Przesuń, żeby wybrać obrazek';

  @override
  String get inviteStoryFailed =>
      'Nie udało się utworzyć obrazka. Spróbuj ponownie.';

  @override
  String get inviteQrTitle => 'Zeskanuj, żeby dołączyć do Casama';

  @override
  String get inviteQrBody => 'Niech znajomy zeskanuje to aparatem telefonu.';

  @override
  String inviteQrCode(String code) {
    return 'Kod $code';
  }

  @override
  String get inviteQrShare => 'Udostępnij kod QR';

  @override
  String get inviteQrClose => 'Zamknij';

  @override
  String inviteContactsTitle(String name) {
    return 'Wyślij do: $name';
  }

  @override
  String get inviteContactsTitlePlain => 'Wyślij swoje zaproszenie';

  @override
  String get inviteContactsBody =>
      'Imię tej osoby trafi na stronę zaproszenia. Nic więcej nie opuszcza tego urządzenia.';

  @override
  String get inviteContactsNone =>
      'Ten kontakt nie ma numeru telefonu ani adresu e-mail. Wybierz inny sposób wysłania.';

  @override
  String get inviteContactsDenied =>
      'Casama nie widzi twoich kontaktów. Możesz na to zezwolić w Ustawieniach.';

  @override
  String get inviteContactsOpenSettings => 'Otwórz Ustawienia';

  @override
  String get inviteStatJoined => 'Dołączyli';

  @override
  String get inviteStatQualified => 'Spełnili warunek';

  @override
  String get inviteStatEarned => 'Zyskane';

  @override
  String get inviteStatLeft => 'Pozostałe zaproszenia';

  @override
  String get settingsFilm => 'Obejrzyj film o Casama';

  @override
  String get settingsWordsFilm =>
      'wprowadzenie wideo film prezentacja demo zwiastun o tym czym jest casama';

  @override
  String get madeWithCasama => 'Stworzone w Casama';

  @override
  String get runReelOffer => 'Udostępnij sekwencję';

  @override
  String runReelOfferHint(String bot) {
    return 'Zrób krótki film z tego, co $bot robi na swoim ekranie';
  }

  @override
  String runReelSubtitle(String bot) {
    return 'Krótki, przyspieszony film z pracy $bot.';
  }

  @override
  String runReelPrivacy(String bot) {
    return 'Widać tu to, co było na ekranie $bot. Sprawdź przed udostępnieniem.';
  }

  @override
  String runReelMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ujęcia',
      many: '$count ujęć',
      few: '$count ujęcia',
      one: '$count ujęcie',
    );
    return '$_temp0';
  }

  @override
  String get runReelWide => 'Szerokie';

  @override
  String get runReelTall => 'Pionowe';

  @override
  String get runReelMake => 'Utwórz wideo';

  @override
  String get runReelSending => 'Wysyłanie obrazów…';

  @override
  String get runReelRendering => 'Tworzenie wideo…';

  @override
  String get runReelReady => 'Twoja sekwencja jest gotowa';

  @override
  String get runReelShare => 'Udostępnij';

  @override
  String get runReelSave => 'Zapisz';

  @override
  String runReelShareText(String bot, String link) {
    return 'Zobacz, jak $bot to robi w Casama. Zdobądź swoje: $link';
  }

  @override
  String runReelShareTextNoLink(String bot) {
    return 'Zobacz, jak $bot to robi w Casama.';
  }

  @override
  String get runReelLimit =>
      'To już wszystkie sekwencje na dziś. Kolejne utworzysz jutro.';

  @override
  String get runReelFailed =>
      'Nie udało się utworzyć wideo. Spróbuj ponownie za chwilę.';

  @override
  String get runReelBusy =>
      'Generowanie sekwencji jest teraz zajęte. Spróbuj ponownie za minutę.';

  @override
  String get runReelOffline => 'Jesteś offline. Połącz się i spróbuj ponownie.';

  @override
  String get runReelUnavailable =>
      'Wideo nie można tu utworzyć, więc możesz udostępnić ostatni obrazek.';

  @override
  String get runReelSharePicture => 'Udostępnij obrazek';

  @override
  String get runReelTryAgain => 'Spróbuj ponownie';

  @override
  String shareMomentTitle(String bot) {
    return 'Pokazać komuś, co udało się stworzyć z $bot?';
  }

  @override
  String get shareMomentSiteBody =>
      'Twoja witryna działa i każdy może ją otworzyć.';

  @override
  String shareMomentFileBody(String name) {
    return 'Plik $name jest gotowy.';
  }

  @override
  String shareMomentRunBody(String bot, int minutes) {
    return 'Praca $bot na ekranie trwała $minutes min. Udostępnij sekwencję.';
  }

  @override
  String get shareMomentShare => 'Udostępnij';

  @override
  String get shareMomentNotNow => 'Nie teraz';

  @override
  String shareMomentSiteText(String bot, String url) {
    return 'Bot $bot stworzył to dla mnie w Casama: $url';
  }

  @override
  String shareMomentFileText(String bot) {
    return 'Bot $bot stworzył to dla mnie w Casama.';
  }

  @override
  String shareMadeWithCasama(String link) {
    return 'Stworzone w Casama: $link';
  }

  @override
  String get setappMembershipTitle => 'Casama w Setapp';

  @override
  String get setappMembershipRow => 'Wliczone w twoje członkostwo Setapp';

  @override
  String get setappMembershipIntro =>
      'Casama jest częścią twojego członkostwa Setapp, więc niczego tu nie kupujesz ani nie wybierasz planu.';

  @override
  String get setappIncludedTitle => 'Co obejmuje twoje członkostwo';

  @override
  String get setappIncludedLocal =>
      'Lokalne modele: uruchamiaj Ollama, LM Studio lub vLLM na tym Macu, bez limitu i bez opłat.';

  @override
  String get setappIncludedKeys =>
      'Własne klucze: używaj OpenAI, Anthropic, Gemini lub OpenRouter według ich cen.';

  @override
  String get setappIncludedSandbox =>
      'Własne piaskownice: uruchamiaj komputery botów u dostawcy, za którego już płacisz.';

  @override
  String get setappIncludedServer =>
      'Własny serwer: zainstaluj Casama na tym Macu albo na dowolnym własnym komputerze jednym kliknięciem.';

  @override
  String get setappIncludedCloud =>
      'Darmowy limit Casama Cloud do wypróbowania botów i komputerów bez konfiguracji.';

  @override
  String get setappLimitTitle => 'Wykorzystano darmowy limit Casama Cloud';

  @override
  String get setappLimitBody =>
      'Twoje członkostwo Setapp obejmuje aplikację. Darmowy limit Casama Cloud wyczerpał się na razie i odnawia się sam. Żeby działać od razu dalej, użyj klucza modelu, modelu lokalnego albo własnego serwera.';

  @override
  String setappLimitBodyReason(String reason) {
    return '$reason Twoje członkostwo Setapp obejmuje aplikację. Żeby działać od razu dalej, użyj klucza modelu, modelu lokalnego albo własnego serwera.';
  }

  @override
  String get setappAddKey => 'Dodaj klucz modelu';

  @override
  String get setappOwnSandbox => 'Użyj własnej piaskownicy';

  @override
  String get setappOwnServer => 'Uruchom własny serwer';

  @override
  String upgradeBannerTryPlus(int days) {
    return 'Wypróbuj Casama Plus za darmo przez $days dni';
  }

  @override
  String get upgradeBannerTryPlusBody =>
      '20x większa dzienna pojemność, 10 botów i 30 godz. czasu komputera w chmurze.';

  @override
  String get upgradeBannerPlus => 'Ulepsz do Casama Plus';

  @override
  String get upgradeBannerPlusBody =>
      'Większa dzienna pojemność, do 10 botów i czas komputera w chmurze.';

  @override
  String get paywallHeroLimitTitle =>
      'Działaj dalej z większym dziennym zapasem';

  @override
  String paywallHeroLimitSubtitleTrial(String plan, int days) {
    return '$plan podnosi Twój dzienny limit i zawiera $days dni za darmo na wypróbowanie.';
  }

  @override
  String paywallHeroLimitSubtitle(String plan) {
    return '$plan podnosi Twój dzienny limit, dzięki czemu boty mogą kończyć dłuższe zadania.';
  }

  @override
  String get paywallHeroOnboardingTitle => 'Odblokuj cały zespół AI';

  @override
  String get paywallHeroOnboardingSubtitle =>
      'Daj botom własny komputer w chmurze, codzienne rutyny i 20x więcej przestrzeni do pracy.';

  @override
  String paywallHeroFeatureTitle(String plan) {
    return 'Odblokuj z $plan';
  }

  @override
  String get paywallHeroDefaultTitle =>
      'Więcej przestrzeni do pracy dla Twoich botów';

  @override
  String get paywallHeroDefaultSubtitle =>
      'Wyższe dzienne limity, dedykowane komputery w chmurze i proaktywne rutyny działające pod Twoją nieobecność.';

  @override
  String paywallFactDailyLimit(String amount) {
    return 'Dzienny limit $amount/dzień';
  }

  @override
  String paywallFactDailyLimitMultiple(int mult, String amount) {
    return '${mult}x dzienny limit ($amount/dzień)';
  }

  @override
  String paywallFactTasks(int count) {
    return '~$count zadań / mies.';
  }

  @override
  String paywallFactProactive(int count) {
    return '$count proaktywne';
  }

  @override
  String get paywallDiffHeaderFeature => 'Wliczone';

  @override
  String get paywallDiffHeaderFree => 'Bezpłatny';

  @override
  String get paywallDiffDailyLimit => 'Dzienny limit w chmurze';

  @override
  String get paywallDiffBots => 'Boty';

  @override
  String get paywallDiffComputer => 'Komputer w chmurze';

  @override
  String get paywallDiffCheckins => 'Proaktywne wiadomości';

  @override
  String paywallEveryHours(int hours) {
    return 'Co $hours godz.';
  }

  @override
  String get paywallTimelineTitle => 'Jak działa darmowy okres próbny';

  @override
  String get paywallTimelineTodayTitle => 'Dziś — \$0 do zapłaty';

  @override
  String paywallTimelineTodayBody(String plan) {
    return 'Natychmiastowy dostęp do $plan: wyższe dzienne limity, więcej botów i czas komputera w chmurze.';
  }

  @override
  String paywallTimelineMidTitle(int day) {
    return 'Dzień $day — Bez presji';
  }

  @override
  String get paywallTimelineMidBodyWeb =>
      'Anuluj w dowolnym momencie 1 kliknięciem przed końcem okresu próbnego i nic nie płać.';

  @override
  String get paywallTimelineMidBodyStore =>
      'Anuluj w dowolnym momencie w ustawieniach sklepu przed odnowieniem.';

  @override
  String paywallTimelineEndTitle(int days) {
    return 'Dzień $days — Start planu';
  }

  @override
  String paywallTimelineEndBody(String price) {
    return '$price, jeśli nie anulujesz wcześniej.';
  }

  @override
  String paywallTimelineTrialCapNote(String trialCap, String paidCap) {
    return 'Okres próbny obejmuje limit w chmurze $trialCap/dzień; po subskrypcji $paidCap/dzień.';
  }

  @override
  String get paywallTrustTrial =>
      '\$0 dziś · Anuluj kiedy chcesz · Zachowaj boty i historię';

  @override
  String get paywallTrustPaid =>
      'Anuluj kiedy chcesz · Niewykorzystane kredyty przechodzą dalej · Zachowaj historię';

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingGetStarted => 'Wybierz mój pierwszy cel';

  @override
  String get onboardingIntroSlide1Title => 'Bot z własnym komputerem';

  @override
  String get onboardingIntroSlide1Body =>
      'Casama nie tylko odpowiada. Twoje boty otwierają prawdziwe strony internetowe, uruchamiają kod i tworzą strony na własnym komputerze w chmurze.';

  @override
  String get onboardingIntroChipBrowser => 'Przeglądarka na żywo';

  @override
  String get onboardingIntroChipComputer => 'Komputer w chmurze';

  @override
  String get onboardingIntroChipDocs => 'Dokumenty i strony';

  @override
  String get onboardingIntroSlide2Title =>
      'Połączony z prawdziwymi narzędziami';

  @override
  String get onboardingIntroSlide2Body =>
      'Połącz Gmail, Kalendarz, GitHub, Slack lub Drive jednym kliknięciem, aby boty mogły czytać, tworzyć szkice i porządkować prawdziwą pracę.';

  @override
  String get onboardingIntroSlide3Title => 'Pracuje, gdy Cię nie ma';

  @override
  String get onboardingIntroSlide3Body =>
      'Ustaw raz poranny raport, śledzenie cen lub sprawdzanie skrzynki. Twój zespół uruchamia to według harmonogramu i daje znać, gdy trzeba.';

  @override
  String get onboardingIntroChipBrief => 'Poranny raport';

  @override
  String get onboardingIntroChipPrice => 'Śledzenie cen';

  @override
  String get onboardingIntroChipInbox => 'Sprawdzanie skrzynki';

  @override
  String get onboardingGoalTitle => 'W czym ma pomóc Twój pierwszy bot?';

  @override
  String get onboardingGoalSubtitle =>
      'Wybierz jedną opcję, abyśmy przygotowali zadania startowe. Ze wszystkiego możesz korzystać w dowolnym momencie.';

  @override
  String get onboardingGoalMorningTitle => 'Ogarnij mój dzień i skrzynkę';

  @override
  String get onboardingGoalMorningBody =>
      'Poranne raporty, przygotowanie kalendarza i podsumowania e-maili';

  @override
  String get onboardingGoalResearchTitle => 'Przeglądaj i szukaj za mnie';

  @override
  String get onboardingGoalResearchBody =>
      'Porównywanie opcji, sprawdzanie stron na żywo i śledzenie cen';

  @override
  String get onboardingGoalBuildTitle => 'Twórz strony, dokumenty i kod';

  @override
  String get onboardingGoalBuildBody =>
      'Tworzenie prezentacji, stron www, skryptów i PDF-ów';

  @override
  String get onboardingGoalOrganizeTitle => 'Uporządkuj moje sprawy';

  @override
  String get onboardingGoalOrganizeBody =>
      'Przypomnienia, podróże, paczki i codzienne zadania';

  @override
  String get postValueOfferTitle =>
      'Podobało się? Daj botowi 20x więcej przestrzeni.';

  @override
  String postValueOfferSubtitle(int days) {
    return 'Plan Bezpłatny daje \$0,25/dzień. Wypróbuj Plus za darmo przez $days dni, aby odblokować cały zespół.';
  }

  @override
  String get postValueOfferSubtitleNoTrial =>
      'Plan Bezpłatny daje \$0,25/dzień. Ulepsz do Plus, aby odblokować cały zespół.';

  @override
  String get postValueOfferBullet1 =>
      '20x większa pojemność dzienna (\$5/dzień, \$1/dzień w okresie próbnym)';

  @override
  String get postValueOfferBullet1NoTrial =>
      '20x większa pojemność dzienna (\$5/dzień vs \$0,25/dzień w Bezpłatnym)';

  @override
  String get postValueOfferBullet2 =>
      '30 godzin komputera w chmurze i przeglądarki na żywo co miesiąc';

  @override
  String get postValueOfferBullet3 =>
      'Do 10 botów i proaktywne rutyny co 3 godziny';

  @override
  String postValueOfferPrimaryTrial(int days) {
    return 'Rozpocznij $days-dniowy okres próbny';
  }

  @override
  String get postValueOfferPrimary => 'Zobacz plany Plus';

  @override
  String get postValueOfferSecondary => 'Kontynuuj z planem Bezpłatnym';

  @override
  String get usagePillTryPlus => 'Wypróbuj Plus';

  @override
  String get usagePillUpgrade => 'Ulepsz';

  @override
  String usagePillNearCap(int pct) {
    return '$pct% dziś · Wypróbuj Plus';
  }

  @override
  String usagePillNearCapNoTrial(int pct) {
    return '$pct% dziś · Ulepsz';
  }

  @override
  String get firstReplyConnectNudge =>
      'Połącz Gmail lub Kalendarz, aby bot mógł pracować z Twoim prawdziwym grafikiem';

  @override
  String get firstReplyConnectAction => 'Połącz aplikację';

  @override
  String upgradePromptTryTier(String tier, int days) {
    return 'Wypróbuj $tier za darmo przez $days dni';
  }

  @override
  String get onboardingIntroChipApprovals => 'Pyta przed działaniem';

  @override
  String get onboardingWatchOverview => 'Obejrzyj 60-sekundowy przegląd';

  @override
  String onboardingWatchDemo(int seconds) {
    return 'Obejrzyj demo: $seconds s';
  }

  @override
  String get notificationsPrimerContextualBody =>
      'Damy ci znać, gdy twój bot skończy zadanie, uruchomi rutynę albo będzie potrzebować twojej zgody.';

  @override
  String get paywallContinueFree => 'Kontynuuj z planem Free';

  @override
  String get paywallHeroGoalMorningTitle =>
      'Zautomatyzuj poranny skrót i skrzynkę odbiorczą';

  @override
  String get paywallHeroGoalResearchTitle =>
      'Daj swojemu botowi 30 godz. przeglądania na żywo';

  @override
  String get paywallHeroGoalBuildTitle =>
      'Twórz i publikuj z 20× większym dziennym limitem';

  @override
  String get paywallHeroGoalOrganizeTitle =>
      'Utrzymaj cały tydzień w idealnym porządku';

  @override
  String get starterCapDailyRoutine => 'Rutyna';

  @override
  String get starterCapConnectsGmail => 'Gmail';

  @override
  String get starterCapGoogleCalendar => 'Kalendarz';

  @override
  String get starterCapLiveBrowser => 'Przeglądarka na żywo';

  @override
  String get starterCapPriceWatch => 'Śledzenie cen';

  @override
  String get starterCapDeepResearch => 'Badania';

  @override
  String get starterCapLiveWebsite => 'Witryna';

  @override
  String get starterCapSlidesPdf => 'Slajdy';

  @override
  String get starterCapConnectsGithub => 'GitHub';

  @override
  String get starterCapSmartReminders => 'Zaplanuj';

  @override
  String get starterCrewsCardTitle => 'Poznaj zespoły startowe';

  @override
  String get starterCrewsCardSubtitle =>
      'Dodaj gotowe boty do pracy, badań lub codziennych spraw';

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
  String get paywallCoreBestValue => 'Najlepsza oferta';

  @override
  String paywallCoreSavePercent(int percent) {
    return 'Oszczędź $percent%';
  }

  @override
  String get paywallCoreTrialToggleOn => 'Bezpłatny okres próbny włączony';

  @override
  String get paywallCoreTrialToggleOff => 'Włącz bezpłatny okres próbny';

  @override
  String get paywallCoreMorePlans => 'Więcej planów';

  @override
  String get paywallCoreFewerPlans => 'Mniej planów';

  @override
  String get paywallCoreCancelAnytime => 'Anuluj w dowolnym momencie.';

  @override
  String paywallCoreTrialFreeShort(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia za darmo',
      many: '$days dni za darmo',
      few: '$days dni za darmo',
      one: '$days dzień za darmo',
    );
    return '$_temp0';
  }

  @override
  String paywallCorePricePerWeek(String price) {
    return '$price/tydzień';
  }

  @override
  String paywallCorePricePerMonth(String price) {
    return '$price/miesiąc';
  }

  @override
  String paywallCorePricePerYear(String price) {
    return '$price/rok';
  }

  @override
  String paywallCoreStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Rozpocznij bezpłatny okres próbny: $days dnia',
      many: 'Rozpocznij bezpłatny okres próbny: $days dni',
      few: 'Rozpocznij bezpłatny okres próbny: $days dni',
      one: 'Rozpocznij bezpłatny okres próbny: $days dzień',
    );
    return '$_temp0';
  }

  @override
  String get paywallCoreStartTrialGeneric =>
      'Rozpocznij bezpłatny okres próbny';

  @override
  String paywallCoreCtaTrialTerms(String zero, String price) {
    return 'Dziś $zero, potem $price. Anuluj w dowolnym momencie.';
  }

  @override
  String paywallCoreCtaRenewingTerms(String price) {
    return '$price. Anuluj w dowolnym momencie.';
  }

  @override
  String get paywallCoreTimelineToday => 'Dziś';

  @override
  String get paywallCoreTimelineTodayBody => 'Pełny dostęp odblokowany';

  @override
  String paywallCoreTimelineDay(int day) {
    return 'Dzień $day';
  }

  @override
  String paywallCoreTimelineBillingBody(String price) {
    return 'Pobierzemy $price, anuluj wcześniej, aby nic nie płacić';
  }

  @override
  String get paywallCorePrivacy => 'Prywatność';

  @override
  String get paywallCoreTerms => 'Warunki';

  @override
  String get paywallCoreDisclosureFreeTier =>
      'Podstawowe funkcje są bezpłatne. Płatność jest wymagana tylko za funkcje premium.';

  @override
  String paywallCoreDisclosure(
    String charge,
    String price,
    String cancellation,
  ) {
    return '$charge Subskrypcja odnawia się automatycznie za $price, chyba że zostanie anulowana przed końcem okresu próbnego lub bieżącego okresu rozliczeniowego. Anuluj w dowolnym momencie w $cancellation, aby uniknąć kolejnej opłaty. Ceny dzienne lub inne równoważne ceny służą wyłącznie do porównania; pobrana zostanie pełna kwota rozliczenia podana powyżej.';
  }

  @override
  String paywallCoreDisclosureTrialCharge(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Bezpłatny okres próbny: $days dnia, następnie $price. W trakcie bezpłatnego okresu próbnego nie pobierzemy opłaty.',
      many:
          'Bezpłatny okres próbny: $days dni, następnie $price. W trakcie bezpłatnego okresu próbnego nie pobierzemy opłaty.',
      few:
          'Bezpłatny okres próbny: $days dni, następnie $price. W trakcie bezpłatnego okresu próbnego nie pobierzemy opłaty.',
      one:
          'Bezpłatny okres próbny: $days dzień, następnie $price. W trakcie bezpłatnego okresu próbnego nie pobierzemy opłaty.',
    );
    return '$_temp0';
  }

  @override
  String paywallCoreDisclosurePurchaseCharge(String price) {
    return 'Opłata $price zostanie pobrana od momentu zakupu.';
  }

  @override
  String paywallCoreCancelStore(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'ustawieniach subskrypcji w App Store',
      'google_play': 'ustawieniach subskrypcji Google Play',
      'other': 'ustawieniach subskrypcji w sklepie',
    });
    return '$_temp0';
  }

  @override
  String get defaultAssistant => 'Domyślny asystent';

  @override
  String get defaultAssistantHelp =>
      'Ustaw Casama jako domyślnego asystenta AI na Androidzie.';

  @override
  String get defaultAssistantActive =>
      'Casama to twój domyślny asystent cyfrowy.';
}
