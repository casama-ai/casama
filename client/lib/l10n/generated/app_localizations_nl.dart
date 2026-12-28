// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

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
  String get tabTitleChat => 'Chat';

  @override
  String get tabTitleCall => 'Gesprek';

  @override
  String get tabTitleProject => 'Project';

  @override
  String get tabTitleGroupChat => 'Groepschat';

  @override
  String get loading => 'Laden…';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get keepGoing => 'Doorgaan';

  @override
  String get keepGoingMessage => 'Ga verder waar je gebleven bent.';

  @override
  String get startOver => 'Opnieuw beginnen';

  @override
  String get continueRunHint =>
      'Gaat verder waar het stopte, met een nieuw budget, in plaats van het verzoek opnieuw te starten.';

  @override
  String get cancel => 'Annuleren';

  @override
  String get save => 'Opslaan';

  @override
  String get delete => 'Verwijderen';

  @override
  String get edit => 'Bewerken';

  @override
  String get close => 'Sluiten';

  @override
  String get create => 'Aanmaken';

  @override
  String get continueLabel => 'Doorgaan';

  @override
  String get somethingWentWrong => 'Er ging iets mis';

  @override
  String get errorViewHint =>
      'De app opnieuw opstarten zou dit moeten oplossen.';

  @override
  String get signInTitle => 'Log in bij Casama';

  @override
  String get signUpTitle => 'Account aanmaken';

  @override
  String get email => 'E-mailadres';

  @override
  String get password => 'Wachtwoord';

  @override
  String get signIn => 'Inloggen';

  @override
  String get signUp => 'Account aanmaken';

  @override
  String get haveAccount => 'Heb je al een account? Log in';

  @override
  String get needAccount => 'Nieuw hier? Maak een account aan';

  @override
  String get magicLink => 'Mail me een inloglink';

  @override
  String get magicLinkSent => 'Controleer je e-mail voor een inloglink.';

  @override
  String get continueWithGoogle => 'Doorgaan met Google';

  @override
  String get continueWithApple => 'Doorgaan met Apple';

  @override
  String get continueWithEmail => 'Doorgaan met e-mail';

  @override
  String get moreSignInOptions => 'Meer opties';

  @override
  String get usePasswordInstead => 'Wachtwoord gebruiken';

  @override
  String get checkInboxTitle => 'Controleer je Inbox';

  @override
  String checkInboxBody(String email) {
    return 'We hebben een inloglink en een 6-cijferige code gestuurd naar $email. Tik op de link of typ de code hier.';
  }

  @override
  String get emailCodeLabel => '6-cijferige code';

  @override
  String get resendLink => 'Opnieuw versturen';

  @override
  String resendLinkIn(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'Opnieuw versturen over $secondsString s';
  }

  @override
  String get useDifferentEmail => 'Ander e-mailadres gebruiken';

  @override
  String get authWrongPassword =>
      'Dit e-mailadres en wachtwoord kloppen niet. Probeer het opnieuw of log in met een e-maillink.';

  @override
  String get authEmailNotConfirmed =>
      'Bevestig eerst je e-mailadres: open de link die we je hebben gestuurd.';

  @override
  String get authCodeInvalid =>
      'Deze code is onjuist of verlopen. Controleer de nieuwste e-mail of vraag een nieuwe aan.';

  @override
  String get authTooManyTries =>
      'Te veel pogingen. Wacht een minuut en probeer het opnieuw.';

  @override
  String get authEmailCheckFailed =>
      'We konden die e-mail nu niet versturen. Werk Casama bij als er een update klaarstaat en probeer het opnieuw.';

  @override
  String tooManyRequestsWait(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconden',
      one: '1 seconde',
    );
    return 'Te veel verzoeken tegelijk. Probeer het opnieuw over $_temp0.';
  }

  @override
  String get tooManyRequestsReady => 'Je kunt het nu opnieuw proberen.';

  @override
  String computerInUseBy(String name) {
    return '$name gebruikt deze computer';
  }

  @override
  String get authAccountExists =>
      'Er bestaat al een account met dit e-mailadres. Log in.';

  @override
  String get authSignupDisabled =>
      'Deze server accepteert geen nieuwe aanmeldingen.';

  @override
  String get useMagicLinkInstead => 'Mail me in plaats daarvan een link';

  @override
  String get invalidEmail => 'Vul een geldig e-mailadres in';

  @override
  String get passwordTooShort => 'Gebruik minimaal 6 tekens';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get onboardingTitle => 'Stel je werkruimte in';

  @override
  String get createWorkspace => 'Werkruimte aanmaken';

  @override
  String get workspaceName => 'Naam van werkruimte';

  @override
  String get joinWorkspace => 'Deelnemen met een uitnodigingscode';

  @override
  String get inviteCode => 'Uitnodigingscode';

  @override
  String get join => 'Deelnemen';

  @override
  String get addModelKeyTitle => 'Modelsleutel toevoegen';

  @override
  String get addModelKeyBody =>
      'Bots gebruiken je eigen sleutel van een modelprovider. Deze wordt versleuteld opgeslagen en nooit meer getoond.';

  @override
  String get provider => 'Provider';

  @override
  String get label => 'Label';

  @override
  String get apiKey => 'API-sleutel';

  @override
  String get baseUrl => 'Basis-URL';

  @override
  String get testKey => 'Sleutel testen';

  @override
  String keyOk(String model, int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'Sleutel werkt ($model, $msString ms)';
  }

  @override
  String keyFailed(String error) {
    return 'Sleuteltest mislukt: $error';
  }

  @override
  String get createFirstBot => 'Maak je eerste bot aan';

  @override
  String get botName => 'Botnaam';

  @override
  String get model => 'Model';

  @override
  String get persona => 'Instructies';

  @override
  String get personaHint =>
      'Wat deze bot doet en hoe die moet werken. Een persoonlijkheid vult dit in; pas het gerust aan.';

  @override
  String get modelKey => 'Modelsleutel';

  @override
  String get navComputer => 'Computer';

  @override
  String get navChats => 'Chats';

  @override
  String get navTasks => 'Taken';

  @override
  String get settingsConnectionsSection => 'Koppelingen';

  @override
  String get advanced => 'Geavanceerd';

  @override
  String get settingsAdvancedSummary => 'Geheimen, computers, apparaten';

  @override
  String get bots => 'Bots';

  @override
  String get newBot => 'Nieuwe bot';

  @override
  String get noBots => 'Nog geen bots';

  @override
  String get botStatusIdle => 'Inactief';

  @override
  String get botStatusWorking => 'Aan het werk';

  @override
  String get botStatusWaiting => 'Wacht op jou';

  @override
  String sidebarMoreWorking(int count) {
    return 'Nog $count aan het werk';
  }

  @override
  String get botStatusDisabled => 'Uitgeschakeld';

  @override
  String costToday(String cost) {
    return '$cost vandaag';
  }

  @override
  String get newChat => 'Nieuwe chat';

  @override
  String get conversations => 'Gesprekken';

  @override
  String messageHint(String bot) {
    return 'Bericht aan $bot';
  }

  @override
  String messageHintWithApps(String bot) {
    return 'Bericht aan $bot · @ om een app te noemen';
  }

  @override
  String get mentionSectionBots => 'Bots';

  @override
  String get mentionSectionApps => 'Apps';

  @override
  String get mentionSectionAddToBot => 'Toevoegen aan deze bot';

  @override
  String get mentionSectionConnect => 'Koppelen';

  @override
  String get mentionSectionStartGroup => 'Groepschat starten';

  @override
  String get mentionBadgeBot => 'Bot';

  @override
  String get mentionBadgeApp => 'App';

  @override
  String get mentionAddAction => 'Toevoegen';

  @override
  String get mentionConnectAction => 'Koppelen';

  @override
  String get mentionMaxApps => 'Je kunt maximaal 3 apps per bericht noemen.';

  @override
  String get mentionRemovedApp => 'Verwijderde app';

  @override
  String get send => 'Versturen';

  @override
  String get stop => 'Stoppen';

  @override
  String get thinking => 'Denken…';

  @override
  String get chatTakingLonger => 'Duurt langer dan normaal…';

  @override
  String get chatDelayed => 'Chats lopen vertraging op. Tik voor de status';

  @override
  String get checkingItsWork => 'Werk controleren…';

  @override
  String get mapFullScreen => 'Volledig scherm';

  @override
  String get mapTitle => 'Kaart';

  @override
  String runFailed(String message) {
    return '$message';
  }

  @override
  String get runCancelled => 'Gestopt.';

  @override
  String emptyChat(String bot) {
    return 'Zeg hallo tegen $bot.';
  }

  @override
  String get toolRunning => 'Actief';

  @override
  String get toolFailedLabel => 'Mislukt';

  @override
  String get toolOutput => 'Uitvoer';

  @override
  String get remembered => 'Iets onthouden';

  @override
  String skillLoaded(String name) {
    return 'Skill $name geladen';
  }

  @override
  String checkpointSaved(String label) {
    return 'Herstelpunt opgeslagen: $label';
  }

  @override
  String computerState(String state) {
    return 'Computer $state';
  }

  @override
  String get activity => 'Activiteit';

  @override
  String get timelineTitle => 'Tijdlijn van uitvoeringen';

  @override
  String get allEvents => 'Alles';

  @override
  String get filterTools => 'Tools';

  @override
  String get filterMessages => 'Berichten';

  @override
  String get filterSystem => 'Systeem';

  @override
  String get restore => 'Herstellen';

  @override
  String get restoreConfirm =>
      'Teruggaan naar dit herstelpunt? Bestanden die sindsdien zijn gewijzigd, worden vervangen.';

  @override
  String get restored => 'Herstelpunt teruggezet.';

  @override
  String get noRuns => 'Nog geen uitvoeringen.';

  @override
  String get computerTitle => 'Computer';

  @override
  String get computerStart => 'Starten';

  @override
  String get computerSleep => 'Sluimerstand';

  @override
  String get screen => 'Scherm';

  @override
  String get terminal => 'Terminal';

  @override
  String get files => 'Bestanden';

  @override
  String get noScreen =>
      'Nog niets op het scherm. De browserpagina van de bot verschijnt hier.';

  @override
  String get refresh => 'Vernieuwen';

  @override
  String get upload => 'Uploaden';

  @override
  String get download => 'Downloaden';

  @override
  String get emptyFolder => 'Deze map is leeg';

  @override
  String get noCheckpoints =>
      'Ze worden automatisch opgeslagen voor risicovolle wijzigingen, zodat je die ongedaan kunt maken.';

  @override
  String get computerAsleep =>
      'De computer slaapt. De bestanden zijn opgeslagen en hij wordt wakker zodra dat nodig is.';

  @override
  String get connectTerminal => 'Verbinden';

  @override
  String get terminalDisconnected => 'Verbinding verbroken.';

  @override
  String get terminalReconnecting =>
      'Server start opnieuw op, opnieuw verbinden…';

  @override
  String get memory => 'Geheugen';

  @override
  String get noMemories => 'Nog niets onthouden.';

  @override
  String get noMemoriesMatch => 'Geen overeenkomende herinneringen.';

  @override
  String get clearSearch => 'Wissen';

  @override
  String get addMemory => 'Herinnering toevoegen';

  @override
  String get addMemoryHelp =>
      'Iets dat de bot altijd moet weten over jou of je werk.';

  @override
  String get addMemoryFactHint => 'Bijvoorbeeld: Ons boekjaar begint in april.';

  @override
  String get addMemoryPreferenceHint =>
      'Bijvoorbeeld: Houd samenvattingen onder vijf opsommingstekens.';

  @override
  String get memoryAdded => 'Herinnering toegevoegd';

  @override
  String get pin => 'Vastzetten';

  @override
  String get unpin => 'Losmaken';

  @override
  String get deleteMemoryConfirm =>
      'Dit vergeten? Je kunt dit niet ongedaan maken.';

  @override
  String get skills => 'Skills';

  @override
  String get noSkills =>
      'Nog geen skills. Skills zijn instructies die bots laden wanneer ze relevant zijn.';

  @override
  String get newSkill => 'Nieuwe skill';

  @override
  String get skillName => 'Naam (kleine letters, koppeltekens)';

  @override
  String get skillDescription => 'Beschrijving van één regel';

  @override
  String get skillBody => 'Instructies (Markdown)';

  @override
  String get enabled => 'Ingeschakeld';

  @override
  String get settings => 'Instellingen';

  @override
  String get workspace => 'Werkruimte';

  @override
  String get switchWorkspace => 'Werkruimte wisselen';

  @override
  String get modelKeys => 'Modelsleutels';

  @override
  String get moreProviders => 'Meer providers';

  @override
  String get integrationsAdvancedSummary =>
      'Composio, Pipedream, eigen servers';

  @override
  String get toolPermissions => 'Toolrechten';

  @override
  String get devicesAdvancedSummary =>
      'Bewaartijd, privémodellen, bots met toegang';

  @override
  String get companionAdvancedSummary =>
      'Opdrachten, lokale tools (MCP), coding agents';

  @override
  String get noKeys => 'Nog geen modelsleutels.';

  @override
  String get addKey => 'Sleutel toevoegen';

  @override
  String get usage => 'Gebruik';

  @override
  String get language => 'Taal';

  @override
  String inviteSent(String email) {
    return 'Uitnodiging gestuurd naar $email.';
  }

  @override
  String get botProfile => 'Botprofiel';

  @override
  String get groupMembers => 'Bots in deze chat';

  @override
  String get groupMembersHelp =>
      'Elke bot houdt een eigen geheugen en eigen instellingen bij. Tik op een bot om het profiel te openen.';

  @override
  String get botAdvancedSummary =>
      'Chatapps, links, regels, melders, plug-ins, activiteit';

  @override
  String get botActivityRow => 'Elke uitvoering, stap voor stap';

  @override
  String get createBotAdvancedSummary => 'Modelsleutel en model';

  @override
  String get botProfileSection => 'Profiel';

  @override
  String get botBrain => 'Brein';

  @override
  String get botAbilities => 'Mogelijkheden';

  @override
  String get botSchedule => 'Planning';

  @override
  String get chatComputerLive => 'Aan het werk op de eigen computer';

  @override
  String get autonomy => 'Autonomie';

  @override
  String get autonomyAskAlways => 'Vragen vóór elke actie';

  @override
  String get autonomyAskRisky => 'Vragen bij risicovolle acties';

  @override
  String get autonomyAutonomous => 'Zelfstandig handelen';

  @override
  String get saved => 'Opgeslagen.';

  @override
  String get justNow => 'zojuist';

  @override
  String minutesAgo(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString minuten geleden',
      one: '1 minuut geleden',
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
      other: '$nString uur geleden',
      one: '1 uur geleden',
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
      other: '$nString dagen geleden',
      one: 'gisteren',
    );
    return '$_temp0';
  }

  @override
  String get aBot => 'Een bot';

  @override
  String get addIntegration => 'Integratie toevoegen';

  @override
  String get addSecret => 'Geheim toevoegen';

  @override
  String get allowedHosts => 'Toegestane hosts';

  @override
  String get allowedHostsHelp => 'Kommagescheiden, bijvoorbeeld api.github.com';

  @override
  String get alwaysAllow => 'Altijd toestaan';

  @override
  String get approval => 'Goedkeuring';

  @override
  String get approvalAlreadyDecided =>
      'Over dit verzoek is al beslist of het is verlopen.';

  @override
  String get approvals => 'Goedkeuringen';

  @override
  String get approve => 'Goedkeuren';

  @override
  String get approved => 'Goedgekeurd';

  @override
  String get authHeaderOptional => 'Authorization-header (optioneel)';

  @override
  String get authSecretName => 'Naam van authenticatiegeheim (optioneel)';

  @override
  String get authSecretNameHelp =>
      'Naam van een geheim uit Instellingen › Geheimen, verzonden als bearer-token';

  @override
  String get baseUrlOptional => 'Basis-URL (optioneel)';

  @override
  String get blankBot => 'Leeg';

  @override
  String get defaultBotName => 'Chief';

  @override
  String get chooseModel => 'Kies een model';

  @override
  String get createBotNeedsModel =>
      'Kies hierboven een model om deze bot aan te maken.';

  @override
  String get createBotKeyRejected =>
      'De provider heeft deze sleutel geweigerd. Controleer hem in Instellingen → Modelsleutels of kies een andere sleutel.';

  @override
  String get createBotDiscardTitle => 'Deze bot weggooien?';

  @override
  String get createBotDiscardBody => 'Wat je hier hebt ingevuld gaat verloren.';

  @override
  String get searchModels => 'Zoek modellen of typ een model-id';

  @override
  String get recommendedModels => 'Aanbevolen';

  @override
  String get allModels => 'Alle modellen';

  @override
  String useCustomModel(String id) {
    return '“$id” gebruiken';
  }

  @override
  String modelListFallback(String reason) {
    return 'Voorgestelde modellen worden getoond. $reason Je kunt nog steeds elk model-id typen.';
  }

  @override
  String get noModelsFound => 'Geen modellen gevonden.';

  @override
  String get addModelKeyFirst =>
      'Voeg eerst een modelsleutel toe. Je bot gebruikt die om te denken; hij wordt versleuteld opgeslagen en nooit meer getoond.';

  @override
  String get composioToolkits =>
      'Toolkits (kommagescheiden, bijvoorbeeld github, gmail)';

  @override
  String get copySecret => 'Geheim kopiëren';

  @override
  String get cronExpression => 'Cron-expressie';

  @override
  String get cronHelp => 'minuut uur dag maand weekdag';

  @override
  String get denied => 'Geweigerd';

  @override
  String get deny => 'Weigeren';

  @override
  String get everyHour => 'Elk uur';

  @override
  String get expired => 'Verlopen';

  @override
  String get inbox => 'Inbox';

  @override
  String get integrationName => 'Naam';

  @override
  String get integrationNameHelp => 'Kleine letters, cijfers en underscores';

  @override
  String get integrationType => 'Type';

  @override
  String get integrations => 'Integraties';

  @override
  String get kindMcp => 'MCP-server';

  @override
  String get kindOpenapi => 'OpenAPI';

  @override
  String get markAllRead => 'Alles als gelezen markeren';

  @override
  String get newRoutine => 'Nieuwe routine';

  @override
  String get noIntegrationsForBot =>
      'Voeg eerst integraties toe in Instellingen en zet ze daarna hier aan voor deze bot.';

  @override
  String get noRoutines => 'Nog geen routines';

  @override
  String get noSecrets => 'Nog geen geheimen';

  @override
  String get notifications => 'Meldingen';

  @override
  String get openInbox => 'Inbox openen';

  @override
  String get pipedreamApps => 'Apps (kommagescheiden)';

  @override
  String get pipedreamClientId => 'Client-ID';

  @override
  String get pipedreamClientSecret => 'Client secret';

  @override
  String get pipedreamProject => 'Project-ID';

  @override
  String get riskHigh => 'Hoog risico';

  @override
  String get riskLow => 'Laag risico';

  @override
  String get riskMedium => 'Gemiddeld risico';

  @override
  String get routineGithub => 'Bij GitHub-gebeurtenissen';

  @override
  String get routineInstructions => 'Instructies';

  @override
  String get routineInstructionsHint => 'Wat moet de bot telkens doen?';

  @override
  String get routineName => 'Naam';

  @override
  String get routineEditTitle => 'Routine bewerken';

  @override
  String get routineEditSubtitle =>
      'Pas aan wat de routine doet en wanneer hij wordt uitgevoerd.';

  @override
  String get routineRecentRuns => 'Recente uitvoeringen';

  @override
  String get routineNoRuns => 'Nog niet uitgevoerd.';

  @override
  String get routineSaved => 'Routine opgeslagen';

  @override
  String get routineStarted => 'Routine gestart';

  @override
  String get routineWebhook => 'Bij webhook';

  @override
  String get routines => 'Routines';

  @override
  String get routineAdvancedSummary =>
      'GitHub- en webhooktriggers, cron, tijdzone';

  @override
  String get routineRepeatDaily => 'Elke dag';

  @override
  String get routineRepeatWeekdays => 'Werkdagen';

  @override
  String get routineRepeatWeekly => 'Elke week';

  @override
  String get routineDay => 'Dag';

  @override
  String get routineTimeLabel => 'Tijd';

  @override
  String get routineRunsAt => 'Wordt uitgevoerd om';

  @override
  String routineTimesIn(String timezone) {
    return 'Tijden staan in $timezone';
  }

  @override
  String routineCustomSchedule(String schedule) {
    return 'Aangepast: $schedule';
  }

  @override
  String get routineOtherTriggers => 'Overige triggers';

  @override
  String cronEveryMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Elke $nString minuten',
      one: 'Elke minuut',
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
      other: 'Elke $nString uur',
      one: 'Elk uur',
    );
    return '$_temp0';
  }

  @override
  String cronHourlyAt(String minute) {
    return 'Elk uur om :$minute';
  }

  @override
  String cronDailyAt(String time) {
    return 'Elke dag om $time';
  }

  @override
  String cronWeekdaysAt(String time) {
    return 'Op werkdagen om $time';
  }

  @override
  String cronWeekendsAt(String time) {
    return 'In het weekend om $time';
  }

  @override
  String cronDaysAt(String days, String time) {
    return '$days om $time';
  }

  @override
  String cronMonthlyAt(int day, String time) {
    return 'Elke maand op dag $day om $time';
  }

  @override
  String cronAnd(String items, String last) {
    return '$items en $last';
  }

  @override
  String cronDays(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'elke zondag',
      'mon': 'elke maandag',
      'tue': 'elke dinsdag',
      'wed': 'elke woensdag',
      'thu': 'elke donderdag',
      'fri': 'elke vrijdag',
      'sat': 'elke zaterdag',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String cronDay(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'zondag',
      'mon': 'maandag',
      'tue': 'dinsdag',
      'wed': 'woensdag',
      'thu': 'donderdag',
      'fri': 'vrijdag',
      'sat': 'zaterdag',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String get headlessScreenTitle => 'Kijk live mee met je bot';

  @override
  String get headlessScreenEmpty =>
      'Deze computer draait alleen een browser om licht te blijven. Je ziet de webpagina\'s hier zodra de bot er een opent. Schakel over naar een bureaublad om ook apps te bekijken en te bedienen.';

  @override
  String get headlessScreenChecking =>
      'Elke paar seconden controleren op pagina\'s';

  @override
  String get headlessBrowserOnly => 'Alleen browser';

  @override
  String get switchedToDesktopHere =>
      'Overgeschakeld naar Bureaublad. Zodra het scherm klaar is, verschijnt het hier.';

  @override
  String get desktopBarLabel => 'Bureaublad · gebruikt meer geheugen';

  @override
  String get switchToBrowserOnly => 'Overschakelen naar alleen browser';

  @override
  String get switchingToBrowserOnly => 'Overschakelen naar alleen browser…';

  @override
  String get switchedToBrowserOnly =>
      'Overgeschakeld naar alleen browser. Dit gebruikt nu minder geheugen.';

  @override
  String get runNow => 'Nu uitvoeren';

  @override
  String get secretName => 'Naam';

  @override
  String get secretNameHelp => 'Hoofdletters, bijvoorbeeld GITHUB_TOKEN';

  @override
  String get secretValue => 'Waarde';

  @override
  String get secrets => 'Geheimen';

  @override
  String get serverUrl => 'Server-URL';

  @override
  String get specUrl => 'OpenAPI-spec-URL';

  @override
  String get startFrom => 'Persoonlijkheid';

  @override
  String get storedEncrypted =>
      'Versleuteld opgeslagen; wordt nooit meer getoond';

  @override
  String get taskBlocked => 'Geblokkeerd';

  @override
  String get taskDoing => 'Bezig';

  @override
  String get taskDone => 'Klaar';

  @override
  String get taskTodo => 'Te doen';

  @override
  String get test => 'Testen';

  @override
  String get timezone => 'Tijdzone';

  @override
  String get triggerGithub => 'GitHub';

  @override
  String get triggerSchedule => 'Herhaling';

  @override
  String get triggerWebhook => 'Webhook';

  @override
  String get viewRun => 'Uitvoering bekijken';

  @override
  String get webhookCreated => 'Webhook aangemaakt';

  @override
  String get webhookSecret => 'Ondertekeningsgeheim';

  @override
  String get webhookShownOnce =>
      'Kopieer het ondertekeningsgeheim nu. Het wordt maar één keer getoond.';

  @override
  String get webhookUrl => 'URL';

  @override
  String botWantsTo(String bot, String summary) {
    return '$bot: $summary';
  }

  @override
  String integrationFailed(String error) {
    return 'Koppelen mislukt: $error';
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
      other: 'Gekoppeld, $nString tools',
      one: 'Gekoppeld, 1 tool',
    );
    return '$_temp0';
  }

  @override
  String nextRun(String when) {
    return 'Volgende: $when';
  }

  @override
  String onlySentTo(String hosts) {
    return 'Alleen gestuurd naar $hosts';
  }

  @override
  String requestedAgo(String when) {
    return '$when aangevraagd';
  }

  @override
  String routineSchedule(String cron, String timezone) {
    return '$cron ($timezone)';
  }

  @override
  String templateIncludesRoutines(String names) {
    return 'Inclusief routines: $names.';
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
      other: '$nString tools',
      one: '1 tool',
    );
    return '$_temp0';
  }

  @override
  String get botBackInControl => 'De bot heeft weer de controle';

  @override
  String get botComputer => 'Computer';

  @override
  String get botComputerDefault =>
      'De eigen privécomputer als de bot die heeft, anders de teamcomputer';

  @override
  String get botInControl => 'Bot aan het stuur';

  @override
  String get computerName => 'Naam';

  @override
  String get computers => 'Computers';

  @override
  String get connectingLive => 'Verbinden…';

  @override
  String get dismiss => 'Sluiten';

  @override
  String get renameTopic => 'Hernoemen';

  @override
  String get library => 'Bibliotheek';

  @override
  String get navLibrary => 'Bibliotheek';

  @override
  String get librarySearchHint => 'Zoeken in de Bibliotheek';

  @override
  String get libraryFilterAll => 'Alles';

  @override
  String get libraryFilterPages => 'Sites en games';

  @override
  String get libraryFilterImages => 'Afbeeldingen';

  @override
  String get libraryFilterVideos => 'Video\'s';

  @override
  String get libraryFilterAudio => 'Audio';

  @override
  String get libraryFilterDocuments => 'Documenten';

  @override
  String get libraryFilterFiles => 'Bestanden';

  @override
  String get creationKindPage => 'Pagina';

  @override
  String get creationKindImage => 'Afbeelding';

  @override
  String get creationKindVideo => 'Video';

  @override
  String get creationKindAudio => 'Audio';

  @override
  String get creationKindDocument => 'Document';

  @override
  String get creationKindFile => 'Bestand';

  @override
  String get libraryPinned => 'Vastgezet';

  @override
  String get libraryToday => 'Vandaag';

  @override
  String get libraryYesterday => 'Gisteren';

  @override
  String get libraryThisWeek => 'Deze week';

  @override
  String get libraryEarlier => 'Eerder';

  @override
  String get videoCantPlay =>
      'Deze video kan niet worden afgespeeld op dit apparaat.';

  @override
  String get libraryEmptyTitle => 'Wat zullen we eerst maken?';

  @override
  String get libraryEmptyBody =>
      'Kies iets en je bot gaat aan de slag. Alles wat je bots maken komt vanzelf hier.';

  @override
  String get libraryNoMatch => 'Niets hier komt overeen.';

  @override
  String get libraryStarterGame => 'Een klein spelletje';

  @override
  String get libraryStarterGamePrompt =>
      'Maak een klein spelletje dat ik in de browser kan spelen.';

  @override
  String get libraryStarterLogo => 'Een logo';

  @override
  String get libraryStarterLogoPrompt => 'Ontwerp een logo voor mijn project.';

  @override
  String get libraryStarterSite => 'Een site van één pagina';

  @override
  String get libraryStarterSitePrompt =>
      'Maak een website van één pagina voor mijn bedrijf.';

  @override
  String get libraryStarterVideo => 'Een korte video';

  @override
  String get libraryStarterVideoPrompt => 'Maak een korte video van ';

  @override
  String get libraryStarterCard => 'Een verjaardagskaart';

  @override
  String get libraryStarterCardPrompt => 'Maak een verjaardagskaart voor ';

  @override
  String get libraryStarterReport => 'Een rapport';

  @override
  String get libraryStarterReportPrompt =>
      'Doe onderzoek en schrijf een rapport over ';

  @override
  String get libraryStarterElse => 'Iets anders…';

  @override
  String get creationOpen => 'Openen';

  @override
  String get creationPlay => 'Afspelen';

  @override
  String get creationView => 'Bekijken';

  @override
  String get creationChangeIt => 'Aanpassen';

  @override
  String creationChangeDraft(String title) {
    return 'Over “$title”: ';
  }

  @override
  String creationMadeBy(String bot) {
    return 'Gemaakt door $bot';
  }

  @override
  String creationVersion(int n) {
    return 'versie $n';
  }

  @override
  String creationFromChat(String bot) {
    return 'Uit je chat met $bot';
  }

  @override
  String creationFromBot(String bot) {
    return 'Gemaakt door $bot';
  }

  @override
  String get creationFromHelp => 'Naar het gesprek';

  @override
  String get creationDetails => 'Details';

  @override
  String get creationAlongside => 'Samen gemaakt met';

  @override
  String creationDeleted(String title) {
    return '“$title” verwijderd';
  }

  @override
  String get showInLibrary => 'Tonen in Bibliotheek';

  @override
  String get pinInLibrary => 'Vastzetten in Bibliotheek';

  @override
  String get libraryItemNotFound =>
      'Dat staat nog niet in de Bibliotheek. Probeer het zo opnieuw.';

  @override
  String creationPinned(String title) {
    return '“$title” vastgezet';
  }

  @override
  String creationUnpinned(String title) {
    return '“$title” losgemaakt';
  }

  @override
  String pageCardUpdated(int version) {
    return 'Bijgewerkt · versie $version';
  }

  @override
  String get madeHere => 'Hier gemaakt';

  @override
  String madeHereEmpty(String bot) {
    return '$bot heeft nog niets gemaakt.';
  }

  @override
  String get madeHereThisChat => 'In deze chat';

  @override
  String madeHereByBot(String bot) {
    return 'Gemaakt door $bot';
  }

  @override
  String madeHereElsewhere(String bot) {
    return 'Andere dingen die $bot maakte';
  }

  @override
  String madeHereCount(String count) {
    return 'Hier gemaakt ($count)';
  }

  @override
  String get sidePanelComputer => 'Computer';

  @override
  String get madeForTicket => 'Gemaakt voor dit ticket';

  @override
  String get libraryCantChangePicked =>
      'Alleen de persoon voor wie dit is gemaakt of de beheerders van de bot kunnen dit wijzigen.';

  @override
  String libraryDeletedSeveral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items verwijderd',
      one: '1 item verwijderd',
    );
    return '$_temp0';
  }

  @override
  String librarySelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geselecteerd',
      one: '1 geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get librarySortNewest => 'Nieuwste';

  @override
  String get librarySortOpened => 'Recent geopend';

  @override
  String get librarySortName => 'Naam';

  @override
  String get libraryScopeMine => 'Voor mij gemaakt';

  @override
  String get libraryScopeWorkspace => 'Hele werkruimte';

  @override
  String get libraryFilterSort => 'Sorteren en filteren';

  @override
  String get creationWhoCanSee => 'Wie dit kan zien';

  @override
  String get libraryTile => 'Bibliotheek';

  @override
  String get libraryTileHelp => 'Wat de bot maakte';

  @override
  String get regenerateReply => 'Opnieuw genereren';

  @override
  String get deleteMessage => 'Bericht verwijderen';

  @override
  String get deleteMessageTitle => 'Dit bericht verwijderen?';

  @override
  String get deleteMessageBody =>
      'Het wordt voor iedereen in deze chat verwijderd. De berichten eromheen blijven staan.';

  @override
  String get messageDeleted => 'Bericht verwijderd';

  @override
  String get findInChat => 'Zoeken in chat';

  @override
  String get findInChatHint => 'Zoeken in deze chat';

  @override
  String findInChatCount(int index, int count) {
    return '$index van $count';
  }

  @override
  String get findInChatNone => 'Geen resultaten';

  @override
  String get findPrevious => 'Vorig resultaat';

  @override
  String get findNext => 'Volgend resultaat';

  @override
  String get closeFind => 'Zoeken sluiten';

  @override
  String get pinTopic => 'Vastzetten';

  @override
  String get unpinTopic => 'Losmaken';

  @override
  String get inAppAlertReview => 'Bekijken';

  @override
  String get forBot => 'Voor bot';

  @override
  String get handBack => 'Teruggeven';

  @override
  String get handBackNote => 'Notitie voor de bot (optioneel)';

  @override
  String get handBackNoteHint =>
      'Bijvoorbeeld: Ik ben ingelogd, ga maar verder';

  @override
  String get live => 'Live';

  @override
  String get liveView => 'Liveweergave';

  @override
  String get liveViewHelp =>
      'Kijk live mee op deze computer en neem het over wanneer nodig.';

  @override
  String get newComputer => 'Nieuwe computer';

  @override
  String get newComputerHelp =>
      'Een privécomputer hoort bij één bot. De bestanden blijven gescheiden van de teamcomputer.';

  @override
  String get openLiveView => 'Liveweergave openen';

  @override
  String get liveExpand => 'Volledig scherm';

  @override
  String get liveCopy => 'Kopiëren';

  @override
  String get liveScreenshot => 'Schermafbeelding';

  @override
  String get liveScreenshots => 'Schermafbeeldingen';

  @override
  String get liveScreenshotsHelp =>
      'Live video komt niet door dit netwerk, dus het scherm wordt ongeveer één keer per seconde bijgewerkt.';

  @override
  String get liveReconnecting => 'Opnieuw verbinden…';

  @override
  String get liveReconnectingHelp =>
      'De live video werd onderbroken (mogelijk start de server opnieuw op). We proberen opnieuw; ondertussen zie je schermafbeeldingen.';

  @override
  String get liveTryAgain => 'Opnieuw proberen';

  @override
  String get liveDroppedHelp =>
      'De live video kon niet terugkomen, dus het scherm wordt ongeveer één keer per seconde bijgewerkt. Tik op Opnieuw proberen.';

  @override
  String get liveMore => 'Meer';

  @override
  String get liveSaveScreenshot => 'Schermafbeelding opslaan';

  @override
  String get liveCopyFromComputer => 'Kopiëren vanaf de computer';

  @override
  String get livePasteToComputer => 'Plakken op de computer';

  @override
  String get liveRotateHint =>
      'Draai je telefoon een kwartslag voor een groter scherm';

  @override
  String get liveWatching => 'Kijkt mee';

  @override
  String get liveCopied => 'Gekopieerd vanaf de computer.';

  @override
  String get liveNothingCopied =>
      'Niets gekopieerd. Selecteer eerst iets op de computer.';

  @override
  String get livePasteEmpty => 'Je klembord is leeg.';

  @override
  String get liveMinimize => 'Terug naar het zijpaneel';

  @override
  String get liveShownFullScreen =>
      'De liveweergave is geopend op volledig scherm.';

  @override
  String get liveStillWatching => 'Kijk je nog?';

  @override
  String get liveStillWatchingHelp =>
      'De computer gaat in sluimerstand als niemand kijkt, om energie te besparen.';

  @override
  String get liveKeepWatching => 'Blijven kijken';

  @override
  String get livePausedToSavePower => 'Gepauzeerd om energie te besparen';

  @override
  String get livePausedToSavePowerHelp =>
      'Niemand keek mee, dus de computer rust even. Hervatten maakt hem weer wakker.';

  @override
  String get liveResume => 'Hervatten';

  @override
  String get paused => 'Gepauzeerd';

  @override
  String get pausedUserInControl => 'Gepauzeerd: iemand bedient het scherm';

  @override
  String get letBotUseTerminal => 'Laat de bot terminal en bestanden gebruiken';

  @override
  String get screenHandedBack => 'Scherm teruggegeven';

  @override
  String get privateComputer => 'Privécomputer';

  @override
  String get profileDesktop => 'Bureaublad';

  @override
  String get profileHeadless => 'Zonder bureaublad';

  @override
  String get rename => 'Hernoemen';

  @override
  String get rightClickNextTap => 'Rechtsklik bij volgende tik';

  @override
  String get screenshotMode =>
      'Schermafbeeldingen (live video niet beschikbaar op dit netwerk)';

  @override
  String get showKeyboard => 'Toetsenbord';

  @override
  String get someoneElseInControl => 'Iemand anders bedient het scherm';

  @override
  String get switchToDesktop => 'Overschakelen naar Bureaublad';

  @override
  String get switchToHeadless => 'Overschakelen naar Zonder bureaublad';

  @override
  String get switchProfileConfirm =>
      'De computer start opnieuw op om over te schakelen. Je bestanden blijven bewaard, maar alles wat er nu op draait stopt.';

  @override
  String get switchProfileButton => 'Overschakelen';

  @override
  String get switchingToDesktop => 'Overschakelen naar Bureaublad…';

  @override
  String get switchingToHeadless => 'Overschakelen naar Zonder bureaublad…';

  @override
  String get switchedToDesktop =>
      'Overgeschakeld naar Bureaublad. Open Liveweergave om het scherm te bekijken.';

  @override
  String get switchedToHeadless =>
      'Overgeschakeld naar Zonder bureaublad. Dit gebruikt nu minder geheugen.';

  @override
  String get takeControl => 'Overnemen';

  @override
  String get takeoverCompleted => 'Teruggegeven';

  @override
  String get takeoverDismissed => 'Geweigerd';

  @override
  String get takeoverPrivacy =>
      'Terwijl jij de controle hebt, is de bot gepauzeerd en wordt niets wat je typt of ziet naar de bot gestuurd.';

  @override
  String get liveShellOnTooltip =>
      'Laat de bot terminal en bestanden blijven gebruiken terwijl jij de controle hebt';

  @override
  String get liveShellOffTooltip =>
      'Pauzeer ook de terminal en bestanden van de bot terwijl jij de controle hebt';

  @override
  String get liveShellOnNote =>
      'De bot kan terminal en bestanden blijven gebruiken, maar kan het scherm nog steeds niet zien of gebruiken totdat je het teruggeeft.';

  @override
  String get liveShellOffNote =>
      'De bot is volledig gepauzeerd totdat je het teruggeeft.';

  @override
  String get teamComputer => 'Teamcomputer';

  @override
  String get withDesktop => 'Met een bureaublad';

  @override
  String get withDesktopHelp =>
      'Voegt een scherm toe dat je live kunt bekijken; gebruikt meer geheugen';

  @override
  String get youAreInControl => 'Jij hebt de controle';

  @override
  String botAsksForHelp(String reason) {
    return 'De bot vraagt: $reason';
  }

  @override
  String botNeedsHelp(String bot) {
    return '$bot heeft je hulp nodig';
  }

  @override
  String deleteComputerConfirm(String name) {
    return '$name verwijderen? De bestanden, snapshots en herstelpunten worden ook verwijderd.';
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
    return 'Computer van $bot';
  }

  @override
  String get micPermissionNeeded =>
      'Geef toegang tot de microfoon om te dicteren.';

  @override
  String get dictationEmpty => 'Geen spraak ontvangen. Probeer het opnieuw.';

  @override
  String get startCall => 'Start een spraakgesprek';

  @override
  String get stopDictation => 'Stoppen en uitschrijven';

  @override
  String get dictate => 'Dicteren';

  @override
  String get dictateOnDevice => 'Dicteren met dit apparaat';

  @override
  String get stopListening => 'Stop met luisteren';

  @override
  String get dictationRetry => 'Opnieuw proberen';

  @override
  String get dictationSayAgain => 'Zeg het nog eens';

  @override
  String get dictationFailed => 'Kon dat niet omzetten in tekst.';

  @override
  String get dictationFailedUseDevice =>
      'Kon dat niet omzetten in tekst. Zeg het nog eens, dan luistert dit apparaat.';

  @override
  String get dictationNoServiceUseDevice =>
      'Dicteren is niet ingesteld voor deze werkruimte. Je apparaat kan in plaats daarvan luisteren.';

  @override
  String get dictationDeviceFailed =>
      'Het dicteren op je apparaat werkte niet meer, dus de microfoon staat weer op die van Casama.';

  @override
  String get dictationDevicePermission =>
      'Sta spraakherkenning toe om met dit apparaat te dicteren.';

  @override
  String get readAloud => 'Voorlezen';

  @override
  String get callConnecting => 'Verbinden…';

  @override
  String get callLive => 'Live';

  @override
  String get callEnded => 'Gesprek beëindigd';

  @override
  String get callEndedIdle => 'Spraakgesprek beëindigd na 2 minuten stilte.';

  @override
  String get callFailed => 'Het spraakgesprek kon niet verbinden.';

  @override
  String get callListening => 'Luisteren';

  @override
  String get callSpeaking => 'Spreken';

  @override
  String get callWorking => 'Bezig';

  @override
  String get callMutedState => 'Gedempt';

  @override
  String get callCaptions => 'Ondertiteling';

  @override
  String get callSpeaker => 'Luidspreker';

  @override
  String get callEarpiece => 'Telefoon';

  @override
  String get callBluetooth => 'Bluetooth';

  @override
  String get callHeadphones => 'Koptelefoon';

  @override
  String get callAudioOutput => 'Spraakgesprek afspelen via';

  @override
  String toolDoing(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'Profielfoto wijzigen',
      'memory_search': 'Herinneringen doorzoeken',
      'memory_write': 'Opslaan in geheugen',
      'memory': 'Geheugen bijwerken',
      'knowledge_search': 'Kennis doorzoeken',
      'web_search': 'Zoeken op internet',
      'web': 'Webpagina lezen',
      'browser_open': 'Website openen',
      'browser_click': 'Klikken op de pagina',
      'browser_type': 'Typen op de pagina',
      'browser_press': 'Toets indrukken',
      'browser_scroll': 'Scrollen op de pagina',
      'browser_look': 'Pagina bekijken',
      'desktop_click': 'Klikken op het scherm',
      'desktop_type': 'Typen',
      'desktop_press': 'Toetsen indrukken',
      'desktop_launch': 'App openen',
      'desktop_look': 'Scherm bekijken',
      'shell': 'Aan het werk op de computer',
      'files_read': 'Bestand lezen',
      'files_write': 'Bestand schrijven',
      'files_list': 'Bestanden bekijken',
      'files_search': 'Bestanden zoeken',
      'files_from_chat': 'Bestand uit de chat ophalen',
      'http': 'Contact opnemen met een service',
      'data_search': 'Gegevens zoeken',
      'data_call': 'Gegevens ophalen',
      'skills_load': 'Skill klaarmaken',
      'skills_create': 'Nieuwe skill leren',
      'skills_update': 'Skill verbeteren',
      'checkpoint': 'Herstelpunt opslaan',
      'computer_restart': 'Computer opnieuw opstarten',
      'takeover': 'Vragen om over te nemen',
      'delegate': 'Een helper vragen',
      'routines_list': 'Routines bekijken',
      'routines_create': 'Routine instellen',
      'routines_update': 'Routine bijwerken',
      'routines_delete': 'Routine verwijderen',
      'watchers_create': 'Melder instellen',
      'watchers_list': 'Melders bekijken',
      'watchers_delete': 'Melder verwijderen',
      'tasks_list': 'Taken bekijken',
      'tasks_create': 'Taak toevoegen',
      'tasks': 'Taken bijwerken',
      'notify_user': 'Je een berichtje sturen',
      'usage_report': 'Gebruik bekijken',
      'device_read': 'Apparaatgegevens lezen',
      'device_access': 'Apparaattoegang vragen',
      'pages_publish': 'Pagina publiceren',
      'pages': 'Pagina bijwerken',
      'media': 'Afbeelding maken',
      'media_video': 'Video maken',
      'bots_create': 'Nieuwe bot aanmaken',
      'bots_update': 'Bot bijwerken',
      'bots_list': 'Bots bekijken',
      'bots_archive': 'Bot archiveren',
      'channel_send': 'Bericht versturen',
      'links_ask': 'Assistent van een contact vragen',
      'logins_list': 'Opgeslagen logins bekijken',
      'replay_run': 'Stappenreeks herhalen',
      'replay_save': 'Deze stappen opslaan',
      'setup_apply': 'Instelling voorstellen',
      'sidebar_organize': 'Zijbalk ordenen',
      'suggestions_add': 'Suggestie toevoegen',
      'teach_save_draft': 'Conceptskill opslaan',
      'welcome_name': 'Naam kiezen',
      'secrets_request': 'Je om een geheim vragen',
      'pages_list': 'Pagina\'s bekijken',
      'pages_share': 'Aanpassen wie een pagina kan zien',
      'projects_create': 'Project starten',
      'projects_status': 'Project bekijken',
      'projects_update': 'Project bijwerken',
      'projects': 'Project plannen',
      'payments': 'Vragen om te betalen',
      'voice_call': 'Een bedrijf bellen',
      'voice_call_user': 'Jou bellen',
      'tools_load': 'Klaarmaken',
      'ui_show': 'Je iets tonen',
      'start_task': 'Dit starten in de chat',
      'adult_sites_turn_on': 'Vragen om volwassen sites aan te zetten',
      'connections_attach': 'App gaan gebruiken',
      'mail_send': 'E-mail versturen',
      'mail_claim': 'E-mailadres ophalen',
      'other': 'Bezig',
    });
    return '$_temp0';
  }

  @override
  String toolDid(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'Profielfoto gewijzigd',
      'memory_search': 'Herinneringen doorzocht',
      'memory_write': 'Opgeslagen in geheugen',
      'memory': 'Geheugen bijgewerkt',
      'knowledge_search': 'Kennis doorzocht',
      'web_search': 'Op internet gezocht',
      'web': 'Webpagina gelezen',
      'browser_open': 'Website geopend',
      'browser_click': 'Op de pagina geklikt',
      'browser_type': 'Op de pagina getypt',
      'browser_press': 'Toets ingedrukt',
      'browser_scroll': 'Op de pagina gescrold',
      'browser_look': 'Pagina bekeken',
      'desktop_click': 'Op het scherm geklikt',
      'desktop_type': 'Getypt',
      'desktop_press': 'Toetsen ingedrukt',
      'desktop_launch': 'App geopend',
      'desktop_look': 'Scherm bekeken',
      'shell': 'Gewerkt op de computer',
      'files_read': 'Bestand gelezen',
      'files_write': 'Bestand geschreven',
      'files_list': 'Bestanden bekeken',
      'files_search': 'Bestanden gezocht',
      'files_from_chat': 'Bestand uit de chat gehaald',
      'http': 'Contact opgenomen met een service',
      'data_search': 'Gegevens gezocht',
      'data_call': 'Gegevens opgehaald',
      'skills_load': 'Skill gebruikt',
      'skills_create': 'Nieuwe skill geleerd',
      'skills_update': 'Skill verbeterd',
      'checkpoint': 'Herstelpunt opgeslagen',
      'computer_restart': 'Computer opnieuw opgestart',
      'takeover': 'Gevraagd om over te nemen',
      'delegate': 'Een helper gevraagd',
      'routines_list': 'Routines bekeken',
      'routines_create': 'Routine ingesteld',
      'routines_update': 'Routine bijgewerkt',
      'routines_delete': 'Routine verwijderd',
      'watchers_create': 'Melder ingesteld',
      'watchers_list': 'Melders bekeken',
      'watchers_delete': 'Melder verwijderd',
      'tasks_list': 'Taken bekeken',
      'tasks_create': 'Taak toegevoegd',
      'tasks': 'Taken bijgewerkt',
      'notify_user': 'Je een berichtje gestuurd',
      'usage_report': 'Gebruik bekeken',
      'device_read': 'Apparaatgegevens gelezen',
      'device_access': 'Apparaattoegang gevraagd',
      'pages_publish': 'Pagina gepubliceerd',
      'pages': 'Pagina bijgewerkt',
      'media': 'Afbeelding gemaakt',
      'media_video': 'Video gemaakt',
      'bots_create': 'Nieuwe bot aangemaakt',
      'bots_update': 'Bot bijgewerkt',
      'bots_list': 'Bots bekeken',
      'bots_archive': 'Bot gearchiveerd',
      'channel_send': 'Bericht verstuurd',
      'links_ask': 'Assistent van een contact gevraagd',
      'logins_list': 'Opgeslagen logins bekeken',
      'replay_run': 'Stappenreeks herhaald',
      'replay_save': 'Deze stappen opgeslagen',
      'setup_apply': 'Instelling voorgesteld',
      'sidebar_organize': 'Zijbalk geordend',
      'suggestions_add': 'Suggestie toegevoegd',
      'teach_save_draft': 'Conceptskill opgeslagen',
      'welcome_name': 'Naam gekozen',
      'secrets_request': 'Je om een geheim gevraagd',
      'pages_list': 'Pagina\'s bekeken',
      'pages_share': 'Aangepast wie een pagina kan zien',
      'projects_create': 'Project gestart',
      'projects_status': 'Project bekeken',
      'projects_update': 'Project bijgewerkt',
      'projects': 'Project gepland',
      'payments': 'Gevraagd om te betalen',
      'voice_call': 'Een bedrijf gebeld',
      'voice_call_user': 'Jou gebeld',
      'tools_load': 'Klaargemaakt',
      'ui_show': 'Je iets getoond',
      'start_task': 'Gestart in de chat',
      'adult_sites_turn_on': 'Gevraagd om volwassen sites aan te zetten',
      'connections_attach': 'App in gebruik genomen',
      'mail_send': 'E-mail verstuurd',
      'mail_claim': 'E-mailadres opgehaald',
      'other': 'Klaar',
    });
    return '$_temp0';
  }

  @override
  String toolUsingApp(String app) {
    return '$app gebruiken';
  }

  @override
  String toolUsedApp(String app) {
    return '$app gebruikt';
  }

  @override
  String get toolDetails => 'Details';

  @override
  String approvalAsking(String bot) {
    return '$bot vraagt het eerst';
  }

  @override
  String get approvalLookClosely => 'Kijk goed voordat je dit toestaat';

  @override
  String approvalAttachConnection(String app) {
    return '$app gaan gebruiken, al gekoppeld in deze werkruimte';
  }

  @override
  String approvalDontAskAgain(String bot) {
    return '$bot dit laten doen zonder te vragen';
  }

  @override
  String get pageShareToPublic => 'Iedereen met de link kan dit openen';

  @override
  String get pageShareToWorkspace =>
      'Iedereen in deze werkruimte kan dit openen';

  @override
  String get pageShareToPrivate => 'Alleen jij kunt dit openen';

  @override
  String approvalAllowedLine(String what) {
    return 'Toegestaan: $what';
  }

  @override
  String approvalDeclinedLine(String what) {
    return 'Geweigerd: $what';
  }

  @override
  String approvalExpiredLine(String what) {
    return 'Niet op tijd beantwoord: $what';
  }

  @override
  String approvalStepFailed(String what) {
    return 'Toegestaan, maar het is niet gelukt: $what';
  }

  @override
  String approvalStepFailedWhy(String what, String reason) {
    return 'Toegestaan, maar het is niet gelukt: $what. $reason';
  }

  @override
  String get callToolFailed => 'Dat werkte niet';

  @override
  String get callToolNeedsOk => 'Heeft je akkoord nodig om door te gaan';

  @override
  String get callToolAllow => 'Toestaan';

  @override
  String get callToolNotNow => 'Niet nu';

  @override
  String get callToolAllowed =>
      'Toegestaan. Het resultaat verschijnt in de chat';

  @override
  String get callToolDeclined => 'Je zei niet nu';

  @override
  String get callToolBackground =>
      'Nog bezig. Het resultaat verschijnt in de chat';

  @override
  String get callToolInChat => 'Het resultaat verschijnt in de chat';

  @override
  String callToolSeconds(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString s';
  }

  @override
  String get callNeedsKeyTitle =>
      'Spraakgesprekken hebben een Google AI-sleutel nodig';

  @override
  String get callNeedsKeyBody =>
      'Live spraakgesprekken draaien op Google Gemini Live, dus deze werkruimte heeft een Google AI-sleutel nodig. Die wordt alleen voor gesprekken gebruikt: voorlezen, dicteren, afbeeldingen en video draaien op OpenRouter. Google geeft je er gratis een in AI Studio: maak hem daar aan, voeg hem toe onder Modelsleutels en gesprekken werken meteen. Alleen eigenaren en beheerders van een werkruimte kunnen sleutels toevoegen.';

  @override
  String get callAddKey => 'Google AI-sleutel toevoegen';

  @override
  String get callGetFreeKey => 'Gratis sleutel ophalen bij Google';

  @override
  String get callMicUnmute => 'Mic aan';

  @override
  String get videoUnmute => 'Geluid aan';

  @override
  String get callMicMute => 'Mic uit';

  @override
  String get videoMute => 'Geluid uit';

  @override
  String get hangUp => 'Ophangen';

  @override
  String callWith(String bot) {
    return 'Gesprek met $bot';
  }

  @override
  String callSwitchTitle(String from, String to) {
    return 'Spraakgesprek met $from beëindigen en $to bellen?';
  }

  @override
  String get callSwitchBody =>
      'Je kunt maar één gesprek tegelijk voeren. Het huidige gesprek wordt eerst opgeslagen in de chat.';

  @override
  String get callSwitchConfirm => 'Beëindigen en bellen';

  @override
  String get callVoiceConsentTitle => 'Je stem gaat naar Google';

  @override
  String get callVoiceConsentBody =>
      'Tijdens een live spraakgesprek stuurt Casama je stem en wat je zegt rechtstreeks naar Google Gemini Live, dat luistert en de antwoorden van je bot uitspreekt. Op Casama Cloud gaan de woorden uit het gesprek ook via OpenRouter naar DeepSeek (voor antwoorden) en naar TypeSafe, Perplexity en OpenAI (voor veiligheids- en actiecontroles), onder gelijkwaardige gegevensbescherming en nooit voor AI-training. Er wordt niets verzonden totdat je akkoord gaat. Je kunt dit op elk moment stoppen in Instellingen › Privacy.';

  @override
  String get callVoiceConsentAgree => 'Akkoord en bellen';

  @override
  String get callVoiceConsentNotNow => 'Niet nu';

  @override
  String get callEndedLost =>
      'Het spraakgesprek is beëindigd omdat de verbinding te lang verbroken was.';

  @override
  String get callMinimize => 'Minimaliseren';

  @override
  String get callEndCall => 'Gesprek beëindigen';

  @override
  String get callEndAndAnswer => 'Beëindigen en opnemen';

  @override
  String get callReconnecting => 'Opnieuw verbinden…';

  @override
  String callMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '1 minuut',
      zero: 'minder dan een minuut',
    );
    return '$_temp0';
  }

  @override
  String callBubbleLabel(String bot, String time) {
    return 'Gesprek met $bot, $time, tik om terug te keren';
  }

  @override
  String callReturnBar(String bot) {
    return 'In een spraakgesprek met $bot, tik om terug te keren';
  }

  @override
  String get callOpen => 'Gesprek openen';

  @override
  String get callOnHold => 'In de wacht';

  @override
  String get callNotificationLive => 'In een spraakgesprek';

  @override
  String get callNotificationMuted => 'Gedempt';

  @override
  String get callNotificationChannel => 'Gesprekken';

  @override
  String callTabTitle(String time) {
    return 'In een spraakgesprek · $time';
  }

  @override
  String get callMenuShow => 'Gesprek tonen';

  @override
  String get callJobWorking => 'Bezig';

  @override
  String callJobStrip(String task) {
    return 'Bezig met: $task';
  }

  @override
  String callJobNeedsYou(String task) {
    return 'Wacht op jou: $task';
  }

  @override
  String get callTileWatching => 'Liveweergave';

  @override
  String get callTileDone => 'Klaar';

  @override
  String get callTileNeedsYou => 'Wacht op jou';

  @override
  String callTileLabel(String state) {
    return 'Het scherm van de bot, $state. Tik om het op volledig scherm te zien';
  }

  @override
  String get callTileHide => 'Scherm verbergen';

  @override
  String get screenCardLive => 'live';

  @override
  String screenCardLabel(String bot, String state) {
    return 'Scherm van $bot, $state';
  }

  @override
  String get screenCardOpen => 'Volledig scherm openen';

  @override
  String get screenCardYouHave => 'Jij bedient het scherm';

  @override
  String screenCardHeldBy(String name) {
    return '$name bedient het scherm';
  }

  @override
  String get screenCardMore => 'Meer opties';

  @override
  String screenCardIntro(String bot) {
    return 'Scherm van $bot. Tik om mee te kijken, sleep om te verplaatsen.';
  }

  @override
  String get screenCardHideForNow => 'Nu verbergen';

  @override
  String get screenCardDontShow => 'Niet automatisch tonen';

  @override
  String get screenCardTurnedOff =>
      'De schermweergave staat uit. Zet deze weer aan in Instellingen.';

  @override
  String get screenCardOfferOff =>
      'Verberg je de schermweergave vaak? Je kunt deze uitzetten.';

  @override
  String get screenCardTurnOff => 'Uitzetten';

  @override
  String screenCardNeedsYou(String bot) {
    return '$bot heeft je nodig op het scherm';
  }

  @override
  String callRecapTitle(String length) {
    return 'Gesprek · $length';
  }

  @override
  String get callRecapStarted => 'Gestart tijdens het spraakgesprek';

  @override
  String get callRecapTaskDone => 'Klaar';

  @override
  String get callRecapTaskFailed => 'Niet afgerond';

  @override
  String get callRecapTaskStopped => 'Gestopt';

  @override
  String get callRecapTaskRunning => 'Nog bezig';

  @override
  String get callRecapOpenRun => 'Bekijk wat er is gedaan';

  @override
  String get summarizeCalls => 'Gesprekken samenvatten';

  @override
  String get summarizeCallsHelp =>
      'Na elk gesprek toont de kaart waar het over ging en wat de volgende stap is. Gebruikt een beetje van het kleine model van de bot.';

  @override
  String callCardVoice(String length) {
    return 'Spraakgesprek · $length';
  }

  @override
  String callCardPhone(String length) {
    return 'Telefoongesprek · $length';
  }

  @override
  String callCardDropped(String length) {
    return 'Verbinding verbroken · $length';
  }

  @override
  String callCardMissed(String name) {
    return 'Gemist gesprek van $name';
  }

  @override
  String callCardLive(String name) {
    return 'In een spraakgesprek met $name';
  }

  @override
  String get callCardLiveElsewhere =>
      'In een spraakgesprek op een ander apparaat';

  @override
  String get callCardReturn => 'Terug naar gesprek';

  @override
  String callCardBotHungUp(String name) {
    return '$name heeft opgehangen';
  }

  @override
  String get callCardEndedQuiet => 'Beëindigd na een stille pauze';

  @override
  String get callCardEndedLimit => 'Spraakgesprek beëindigd bij de tijdslimiet';

  @override
  String get callCardWritingSummary => 'Samenvatting schrijven…';

  @override
  String callCardSummaryBy(String name) {
    return 'Samenvatting door $name';
  }

  @override
  String get callCardNextSteps => 'Volgende stappen';

  @override
  String get callCardDoIt => 'Doen';

  @override
  String get callCardDismissStep => 'Negeren';

  @override
  String get callCardStepStarted => 'Gestart';

  @override
  String get callCardStepFailed => 'Kon dat niet starten. Probeer het opnieuw.';

  @override
  String get callCardDoneOnCall => 'Gedaan tijdens het spraakgesprek';

  @override
  String callCardMore(int count) {
    return 'nog $count';
  }

  @override
  String callCardTranscript(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Transcript · $count beurten',
      one: 'Transcript · 1 beurt',
    );
    return '$_temp0';
  }

  @override
  String get callCardTranscriptTitle => 'Transcript';

  @override
  String get callCardSearchTranscript => 'Zoeken in het transcript';

  @override
  String get callCardNoMatches => 'Geen resultaten';

  @override
  String get callCardYou => 'Jij';

  @override
  String get callCardCallBack => 'Terugbellen';

  @override
  String get callCardCopy => 'Kopiëren';

  @override
  String get callCardCopied => 'Gekopieerd';

  @override
  String get callCardShare => 'Delen';

  @override
  String get callCardMoreActions => 'Meer';

  @override
  String get callCardDelete => 'Gesprek verwijderen';

  @override
  String get callCardDeleteTitle => 'Dit spraakgesprek verwijderen?';

  @override
  String get callCardDeleteBody =>
      'De kaart en het transcript worden uit deze chat verwijderd. Taken die ermee zijn gestart behouden hun resultaten.';

  @override
  String get callCardDeleted => 'Gesprek verwijderd';

  @override
  String get callCardDeleteFailed => 'Kon het spraakgesprek niet verwijderen';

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

    return 'Antwoord gestart in $msString ms';
  }

  @override
  String get voiceSettings => 'Stem';

  @override
  String get voiceSettingsHelp =>
      'Voorleesstem en de tools die een bot heeft tijdens gesprekken';

  @override
  String get callTools => 'Tools tijdens gesprekken';

  @override
  String get callToolsHelp =>
      'Gesprekken bevatten al geheugen, zoeken op internet, berichtjes aan jou, routines en tickets, en geven grotere taken door aan de chat. Voeg tools van gekoppelde apps toe die de bot live kan gebruiken; elke tool verhoogt de kosten van elk gesprek iets.';

  @override
  String get callToolsNone =>
      'Deze bot heeft nog geen gekoppelde apps ingeschakeld. Zet er een aan bij Integraties en kies hier de bijbehorende tools.';

  @override
  String get openIntegrations => 'Integraties openen';

  @override
  String callToolsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tools van gekoppelde apps toegevoegd',
      one: '1 tool van gekoppelde app toegevoegd',
      zero: 'Alleen de ingebouwde spraaktools',
    );
    return '$_temp0';
  }

  @override
  String get voiceId => 'Stem-id (optioneel)';

  @override
  String get voiceIdHelp =>
      'Een Gemini-stemnaam, zoals Kore of Puck; leeg gebruikt Kore';

  @override
  String get useThisComputer => 'Deze computer voor bots gebruiken';

  @override
  String get companionDesktopOnly =>
      'Alleen de desktop-app (macOS, Windows, Linux) kan als botcomputer dienen.';

  @override
  String get companionIntro =>
      'Laat gekozen bots op deze computer werken: opdrachten uitvoeren, bestanden bewerken in mappen die je kiest, browsen en apps gebruiken. Alles wat ze doen is zichtbaar op het scherm en kan worden gestopt. Staat uit tot je elke mogelijkheid goedkeurt.';

  @override
  String get thisComputer => 'Deze computer';

  @override
  String get companionOnline =>
      'Aan: bots die je toestaat kunnen deze computer gebruiken';

  @override
  String get companionError => 'Kan Casama niet bereiken; opnieuw proberen';

  @override
  String get companionOff => 'Uit';

  @override
  String get companionCapabilities => 'Wat bots mogen doen';

  @override
  String get companionCapabilitiesHelp =>
      'Keur ze stuk voor stuk goed. Risicovolle acties vragen het altijd, ongeacht de autonomie van de bot.';

  @override
  String get capShell => 'Opdrachten uitvoeren (in gedeelde mappen)';

  @override
  String get capFiles => 'Bestanden lezen en bewerken in gedeelde mappen';

  @override
  String get capBrowser =>
      'Een browser gebruiken (een eigen browser, los van die van jou)';

  @override
  String get capDesktop => 'Desktop-apps gebruiken';

  @override
  String get sharedFolders => 'Gedeelde mappen';

  @override
  String get sharedFoldersHelp => 'Bots hebben alleen toegang tot deze mappen.';

  @override
  String get addFolder => 'Map toevoegen';

  @override
  String get botsAllowed => 'Toegestane bots';

  @override
  String get botsAllowedHelp =>
      'Toegestane bots kunnen ook op deze computer werken. Elke bot houdt zijn eigen computer en gebruikt die, tenzij een taak deze computer nodig heeft.';

  @override
  String get worksOnTitle => 'Werkt op';

  @override
  String worksOnSubtitle(String bot) {
    return 'Waar $bot opdrachten uitvoert, bestanden gebruikt en voor je browst.';
  }

  @override
  String get worksOnAuto => 'Automatisch';

  @override
  String worksOnAutoHelp(String bot) {
    return '$bot kiest per stap: de eigen computer, tenzij de taak die van jou nodig heeft.';
  }

  @override
  String get worksOnBot => 'Alleen de computer van de bot';

  @override
  String get worksOnBotHelp => 'Je computer wordt helemaal niet gebruikt.';

  @override
  String get worksOnMine => 'Alleen mijn computer';

  @override
  String get worksOnMineHelp =>
      'Alles gebeurt op je computer, dus die moet aan staan.';

  @override
  String worksOnMineHelpNamed(String computer) {
    return 'Alles gebeurt op $computer, dus die moet aan staan.';
  }

  @override
  String worksOnLine(String mode) {
    return 'Werkt op: $mode';
  }

  @override
  String placesTitle(String bot) {
    return 'Waar $bot werkt';
  }

  @override
  String get placesSubtitle =>
      'Kies de computer die je hier wilt bekijken. Werkt op bepaalt waar de bot het werk doet.';

  @override
  String placesBarLabel(String computer, String mode) {
    return 'Toont $computer. Werkt op: $mode. Wijzigen';
  }

  @override
  String get placeYoursOnline => 'Je computer · Online';

  @override
  String get placeYoursOffline => 'Je computer · Offline';

  @override
  String get placeTeamComputer => 'Teamcomputer';

  @override
  String placeBotsOwn(String bot) {
    return 'Eigen computer van $bot';
  }

  @override
  String actionOnComputer(String action, String computer) {
    return '$action op $computer';
  }

  @override
  String get botYourComputer => 'Je computer';

  @override
  String botYourComputerLine(String computer, String mode) {
    return '$computer · $mode';
  }

  @override
  String get botYourComputerNone => 'Niet toegestaan op een van je computers';

  @override
  String botYourComputerHow(String bot) {
    return 'Om $bot ook op je computer te laten werken, open je Casama op die computer en zet je dit aan bij Instellingen → Deze computer voor bots gebruiken → Toegestane bots. De bot houdt sowieso zijn eigen computer.';
  }

  @override
  String get routineWhere => 'Waar de routine werkt';

  @override
  String get routineWhereHelp =>
      'Waar deze routine opdrachten uitvoert en bestanden gebruikt.';

  @override
  String get routineWhereBot => 'De computer van de bot';

  @override
  String get routineWhereBotHelp => 'Draait ongeacht of je computer aan staat.';

  @override
  String get routineWhereMine => 'Mijn computer als die aan staat';

  @override
  String get routineWhereMineHelp =>
      'Voor werk aan je eigen bestanden en apps. Een uitvoering meldt het als de computer uit stond.';

  @override
  String get routineUsesComputer => 'Gebruikt een computer';

  @override
  String get routineUsesComputerOn =>
      'Kan bestanden opslaan, opdrachten uitvoeren en pagina\'s bekijken.';

  @override
  String get routineUsesComputerOff =>
      'Leest alleen je apps, het web en geheugen. Sneller, en maakt nooit een computer wakker.';

  @override
  String get computerBotsAllowed => 'Toegestane bots';

  @override
  String get unpairComputer =>
      'Stop met het gebruiken van deze computer en koppel los';

  @override
  String botActingHere(String bot, String action) {
    return '$bot werkt op deze computer: $action';
  }

  @override
  String get quickAsk => 'Snelle vraag';

  @override
  String get quickAskHint => 'Vraag een bot wat je maar wilt…';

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
  String get cloudModelsTitle => 'Cloudmodellen';

  @override
  String get cloudModelsHelp =>
      'Geldt binnen enkele seconden voor elke Cloud-server.';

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
  String get connectionsTitle => 'App-koppelingen';

  @override
  String get connectionsServerComposio => 'Composio-account van Casama';

  @override
  String get connectionsServerComposioHelp =>
      'Apps zonder eigen login maken met één klik verbinding via het Composio-account van deze server.';

  @override
  String get connectionsOwnAccounts => 'Eigen accounts van mensen';

  @override
  String get connectionsOwnAccountsHelp =>
      'Iedereen gebruikt zijn eigen Composio, Pipedream of Zapier.';

  @override
  String get connectionsNoComposioKey =>
      'Voeg COMPOSIO_API_KEY toe aan deze server om het account van Casama te gebruiken.';

  @override
  String get connectionsGoogleTitle => 'Google-apps';

  @override
  String get connectionsGoogleComposio => 'Via Composio';

  @override
  String get connectionsGoogleComposioHelp =>
      'Gmail, Agenda, Drive en meer werken meteen.';

  @override
  String get connectionsGoogleDirect => 'Eigen servers van Google';

  @override
  String get connectionsGoogleDirectHelp =>
      'Vereist deelname aan de Google Workspace Developer Preview.';

  @override
  String get notInstanceOwner =>
      'Alleen de eigenaar van de instantie kan de beheerconsole openen.';

  @override
  String get runs24h => 'Uitvoeringen (24 u.)';

  @override
  String get failedRuns24h => 'Mislukte uitvoeringen (24 u.)';

  @override
  String get cost24h => 'Uitgaven (24 u.)';

  @override
  String get computersRunning => 'Actieve computers';

  @override
  String get devicesOnline => 'Persoonlijke computers online';

  @override
  String get editQuotas => 'Limieten bewerken';

  @override
  String get maxBots => 'Botlimiet';

  @override
  String get monthlyUsd => 'Maandelijkse uitgavenlimiet (USD)';

  @override
  String updateAvailable(String latest, String current) {
    return 'Casama $latest is beschikbaar (jij draait $current)';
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
      other: '$nString werkruimtes',
      one: '1 werkruimte',
    );
    return '$_temp0';
  }

  @override
  String lastSignIn(String when) {
    return 'ingelogd $when';
  }

  @override
  String quotasFor(String name) {
    return 'Limieten voor $name';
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
      other: '$nString leden',
      one: '1 lid',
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
      other: '$nString bots',
      one: '1 bot',
    );
    return '$_temp0';
  }

  @override
  String cost30d(String usd) {
    return '$usd in 30 dagen';
  }

  @override
  String get connectingToServer => 'Verbinden met Casama…';

  @override
  String get cannotReachServer => 'Kan je Casama-server niet bereiken';

  @override
  String get connectionFailed =>
      'Kon je Casama-server niet bereiken. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get serverNotResponding =>
      'Je Casama-server reageert momenteel niet. Probeer het zo opnieuw.';

  @override
  String cannotReachServerHelp(String url) {
    return 'Controleer je verbinding of of de server op $url draait.';
  }

  @override
  String get serverUnreachableBody =>
      'Controleer of je online bent. Als dat zo is, start de server mogelijk opnieuw op en blijven we het proberen.';

  @override
  String retryingIn(int seconds) {
    return 'Opnieuw proberen over $seconds s';
  }

  @override
  String get retryingNow => 'Proberen…';

  @override
  String get upgradeTitle => 'Upgrade je abonnement';

  @override
  String get upgrade => 'Upgraden';

  @override
  String get notNow => 'Niet nu';

  @override
  String get seePlans => 'Bekijk abonnementen';

  @override
  String get billing => 'Facturering';

  @override
  String get billingOffSelfHosted =>
      'Facturering staat uit op deze server. Deze draait op een eigen licentie: persoonlijk gebruik is gratis voor één persoon en teams gebruiken een Zakelijke licentie.';

  @override
  String get restorePurchases => 'Aankopen herstellen';

  @override
  String get restoreStarted => 'Je aankopen controleren…';

  @override
  String get plans => 'Abonnementen';

  @override
  String get currentPlan => 'Huidig abonnement';

  @override
  String subscribeFor(String price) {
    return 'Abonneren voor $price';
  }

  @override
  String get subscribeOnWeb => 'Abonneren via het web';

  @override
  String get credits => 'Credits';

  @override
  String get creditHistory => 'Creditgeschiedenis';

  @override
  String get creditReasonPurchase => 'Credits gekocht';

  @override
  String get creditReasonGrant => 'Credits toegevoegd';

  @override
  String get creditReasonRefund => 'Terugbetaling';

  @override
  String get creditReasonAdjustment => 'Correctie';

  @override
  String get creditReasonExpire => 'Credits verlopen';

  @override
  String limitBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bots',
      one: '1 bot',
    );
    return '$_temp0';
  }

  @override
  String get limitBotsUnlimited => 'Onbeperkt aantal bots';

  @override
  String get unlimitedValue => 'Onbeperkt';

  @override
  String trialDaysFree(int n) {
    return '$n dagen gratis';
  }

  @override
  String get extraPeople => 'Extra personen';

  @override
  String extraPeopleHelp(String price, int seats) {
    return '$price per persoon per maand, bovenop de $seats die je abonnement bevat.';
  }

  @override
  String get extraPeopleSaved => 'Extra personen bijgewerkt';

  @override
  String limitComputerHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString computeruren per maand';
  }

  @override
  String limitCredits(String amount) {
    return '$amount credits per maand';
  }

  @override
  String get viaWeb => 'Gefactureerd via het web';

  @override
  String get viaAppStore => 'Gefactureerd via de App Store';

  @override
  String get viaGooglePlay => 'Gefactureerd via Google Play';

  @override
  String get yourPlan => 'Je abonnement';

  @override
  String planEndsOn(String date) {
    return 'Eindigt op $date';
  }

  @override
  String planRenewsOn(String date) {
    return 'Wordt verlengd op $date';
  }

  @override
  String creditsBalance(String amount) {
    return 'Credits: $amount';
  }

  @override
  String get manageSubscription => 'Abonnement beheren';

  @override
  String get compViaCasama => 'Gratis van Casama';

  @override
  String compFreeUntil(String date) {
    return 'Gratis tot $date';
  }

  @override
  String testPurchaseLimits(String credits, String daily) {
    return 'Testaankoop. Testerlimieten zijn van toepassing: $credits aan credits per maand en $daily per dag.';
  }

  @override
  String compKeepPlan(String plan) {
    return '$plan behouden';
  }

  @override
  String get haveGiftCode => 'Heb je een cadeaucode?';

  @override
  String get redeemCodeTitle => 'Cadeaucode inwisselen';

  @override
  String get redeemCodeIntro =>
      'Voer de code in die je hebt gekregen. Het abonnement gaat naar de werkruimte die je kiest, zonder kosten.';

  @override
  String get redeemCodeLabel => 'Cadeaucode';

  @override
  String get redeemCodeChecking => 'Controleren…';

  @override
  String redeemCodeGives(String plan, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months maanden $plan, gratis',
      one: '1 maand $plan, gratis',
    );
    return '$_temp0';
  }

  @override
  String get redeemCodeInvalid =>
      'Deze code bestaat niet of kan niet meer worden gebruikt.';

  @override
  String get redeemCodeWorkspace => 'Werkruimte';

  @override
  String get redeemCodeSubmit => 'Inwisselen';

  @override
  String get redeemCodeFinePrint =>
      'Eén cadeaucode per persoon. Als deze afloopt, stapt de werkruimte over op het Gratis-abonnement, tenzij je een abonnement kiest.';

  @override
  String redeemCodeDoneTitle(String plan) {
    return '$plan is van jou';
  }

  @override
  String redeemCodeDoneBody(String plan, String date) {
    return 'Je werkruimte heeft $plan gratis tot $date. Open Casama op elk apparaat om het te gebruiken.';
  }

  @override
  String get redeemCodeAppsTitle => 'Download de Casama-apps';

  @override
  String redeemCodeAppsBody(String plan) {
    return 'Casama werkt het best in de native apps voor iPhone, Android, Mac, Windows en Linux. Log in met dit account en je $plan-abonnement staat al klaar.';
  }

  @override
  String get redeemCodeDownloadApps => 'De apps downloaden';

  @override
  String get redeemCodeStartWeb => 'Op het web starten';

  @override
  String get redeemCodeStartNow => 'Begin met chatten';

  @override
  String get redeemCodeOtherDevices => 'Zet Casama op andere apparaten';

  @override
  String get redeemCodeOpenBilling => 'Facturering openen';

  @override
  String get redeemCodeNoWorkspace =>
      'Een cadeaucode gaat naar een werkruimte waarvan jij eigenaar bent. Maak er eerst een aan en open de link dan opnieuw.';

  @override
  String get redeemCodeUnavailable =>
      'Dit is niet beschikbaar in deze versie van de app.';

  @override
  String usageComputerHours(String hours) {
    return 'Cloudcomputers: $hours u.';
  }

  @override
  String usageLiveViewMinutes(String minutes) {
    return 'Live-weergave: $minutes min.';
  }

  @override
  String get thisMonth => 'Deze maand';

  @override
  String get noBillableUsage => 'Nog geen factureerbaar gebruik.';

  @override
  String get linkCloud => 'Casama Link';

  @override
  String get linkCloudHelp =>
      'Koppel een zelf gehoste Casama aan deze werkruimte. Een openbaar adres en meldingen zijn gratis; cloudcomputers en modelcredits worden hier gefactureerd.';

  @override
  String get linkCloudNewKey => 'Nieuwe Casama Link-sleutel';

  @override
  String get linkCloudKeyCreated => 'Sleutel aangemaakt';

  @override
  String get linkCloudKeyOnce =>
      'Kopieer de sleutel nu; hij wordt maar één keer getoond. Stel hem op je server in met CASAMA_CLOUD_URL.';

  @override
  String get copy => 'Kopiëren';

  @override
  String get revoke => 'Intrekken';

  @override
  String get instanceName => 'Servernaam';

  @override
  String get server => 'Server';

  @override
  String get serverAddress => 'Serveradres';

  @override
  String get serverAddressInvalid =>
      'Voer een serveradres in zoals https://casama.example.com of http://192.168.1.20:8080.';

  @override
  String get serverResetToDefault => 'Terugzetten naar Casama Cloud';

  @override
  String get connect => 'Verbinden';

  @override
  String get changeServer => 'Andere server gebruiken';

  @override
  String serverIs(String host) {
    return 'Server: $host';
  }

  @override
  String get continueWithSso => 'Doorgaan met SSO';

  @override
  String get workEmail => 'Werk-e-mailadres';

  @override
  String get privacy => 'Privacy';

  @override
  String get exportMyData => 'Mijn gegevens exporteren';

  @override
  String get exportMyDataHelp =>
      'Bots, chats, uitvoeringen, herinneringen en instellingen. Geen geheimen.';

  @override
  String exportReady(String kb) {
    return 'Export gereed ($kb KB)';
  }

  @override
  String get runHistoryRetention => 'Uitvoeringsgeschiedenis bewaren';

  @override
  String get runHistoryRetentionHelp =>
      'Oudere uitvoeringsgebeurtenissen worden automatisch verwijderd.';

  @override
  String days(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get deleteAccount => 'Mijn account verwijderen';

  @override
  String get deleteAccountHelp => 'Wist je gegevens na een korte wachttijd.';

  @override
  String get deleteAccountQuestion => 'Je account verwijderen?';

  @override
  String deleteAccountConfirm(String email) {
    return 'Werkruimtes waarvan je de enige eigenaar bent worden samen met je account verwijderd, inclusief hun bots en computers. Een abonnement dat je via het web hebt gekocht, wordt automatisch opgezegd. Dat geldt niet voor een abonnement uit de App Store of Google Play: zeg dat op in de betreffende winkel. Typ $email om te bevestigen.';
  }

  @override
  String get accountDeleted => 'Verwijdering van account gepland';

  @override
  String accountDeletedBody(String date) {
    return 'Je bent uitgelogd. Je gegevens worden op $date gewist.';
  }

  @override
  String toolSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stappen',
      one: '1 stap',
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
      other: '$countString eerdere stappen tonen',
      one: '1 eerdere stap tonen',
    );
    return '$_temp0';
  }

  @override
  String get copied => 'Gekopieerd';

  @override
  String get jumpToLatest => 'Naar nieuwste';

  @override
  String get chatViewFullTable => 'Volledige tabel bekijken';

  @override
  String get chatShowMore => 'Meer tonen';

  @override
  String get chatShowLess => 'Minder tonen';

  @override
  String get chatTableTitle => 'Tabel';

  @override
  String chatEmptySubtitle(String bot) {
    return 'Vraag $bot van alles, of tik hieronder op een idee.';
  }

  @override
  String get suggestPlanDay => 'Help me mijn dag plannen';

  @override
  String get suggestWriteMessage => 'Help me een bericht schrijven';

  @override
  String get suggestExplain => 'Zoek iets op en leg het eenvoudig uit';

  @override
  String get suggestCapabilities => 'Waar kun je me mee helpen?';

  @override
  String connectedAppSummary(String app) {
    return '$app gekoppeld';
  }

  @override
  String serverNotChecked(String host) {
    return 'Casama heeft deze server niet gecontroleerd. Koppel hem alleen als je $host vertrouwt.';
  }

  @override
  String get serverNotCheckedShort =>
      'Casama heeft deze server niet gecontroleerd. Koppel hem alleen als je vertrouwt wie hem beheert.';

  @override
  String get serverAddressLabel => 'Serveradres';

  @override
  String get serverAddressHelp =>
      'Plak het adres van de server. Als er een sleutel in zit, wordt deze versleuteld opgeslagen en blijft buiten de chat.';

  @override
  String get serverChecking => 'Server controleren…';

  @override
  String serverSignInOn(String host) {
    return 'Je logt in op $host.';
  }

  @override
  String get serverUseKey => 'Gebruik in plaats daarvan een sleutel';

  @override
  String get serverUseSignIn => 'Log in plaats daarvan in';

  @override
  String serverSignInUnavailable(String name) {
    return '$name accepteert geen browser-login vanaf deze Casama-server. Gebruik een sleutel.';
  }

  @override
  String get serverNoSignIn => 'Deze server werkt zonder in te loggen.';

  @override
  String get serverHeaderLabel => 'Headernaam (optioneel)';

  @override
  String get serverToolsTitle => 'Tools die hij kan gebruiken';

  @override
  String get serverToolsHelp =>
      'Zet uit wat je niet wilt. Bots vragen nog steeds eerst bij risicovolle stappen.';

  @override
  String addedInChatBy(String bot) {
    return 'Toegevoegd in chat door $bot';
  }

  @override
  String serverNeedsThisComputer(String name) {
    return '$name draait op je eigen computer. Open Casama op die computer en zet Deze computer gebruiken aan om het toe te voegen.';
  }

  @override
  String get connectAppsTitle => 'Koppel je apps';

  @override
  String get moreApps => 'Meer';

  @override
  String addAppTile(String app) {
    return '$app toevoegen aan deze bot';
  }

  @override
  String appAddedToBot(String app, String bot) {
    return '$app toegevoegd aan $bot';
  }

  @override
  String get connectAppsHint =>
      'Laat mij lezen en handelen in de tools die je al gebruikt.';

  @override
  String connectAppTile(String app) {
    return '$app koppelen';
  }

  @override
  String get showComputer => 'Computer tonen';

  @override
  String get hideComputer => 'Computer verbergen';

  @override
  String get moreActions => 'Meer';

  @override
  String get noConversations => 'Nog geen gesprekken';

  @override
  String get untitledChat => 'Nieuw gesprek';

  @override
  String get listening => 'Luisteren…';

  @override
  String get orLabel => 'of';

  @override
  String get notificationsPrimerBubble => 'Mis niets!';

  @override
  String get notificationsPrimerTitle => 'Meldingen aanzetten';

  @override
  String get notificationsPrimerBody =>
      'Je bots laten het je weten wanneer ze een beslissing van je nodig hebben of wanneer hun werk klaar is.';

  @override
  String get notificationsPrimerBlockedBody =>
      'Chrome blokkeert meldingen voor deze site. Sta ze toe via het slotje in de adresbalk en tik daarna opnieuw op Aanzetten.';

  @override
  String get notificationsTurnOn => 'Aanzetten';

  @override
  String get autoUpdates => 'Automatisch bijwerken';

  @override
  String get autoUpdatesHelp =>
      'Installeert nieuwe versies wanneer je afsluit.';

  @override
  String get upToDate => 'Casama is up-to-date';

  @override
  String get noReleasesToCheck =>
      'Er is nog geen release voor deze computer gepubliceerd, dus er is niets om deze versie mee te vergelijken.';

  @override
  String get updateBannerTitle => 'Er staat een nieuwe versie van Casama klaar';

  @override
  String get updateNewVersion => 'Update beschikbaar';

  @override
  String get updateDownloaded => 'Een nieuwe versie van Casama is gedownload';

  @override
  String get updateRestart => 'Opnieuw opstarten';

  @override
  String get updateWebUpdated => 'Casama is bijgewerkt';

  @override
  String get updateReload => 'Herladen';

  @override
  String updateReady(String version) {
    return 'Casama $version is beschikbaar';
  }

  @override
  String appVersion(String version) {
    return 'Versie $version';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Nieuw in Casama $version';
  }

  @override
  String get whatsNewGotIt => 'Begrepen';

  @override
  String get whatsNewSubtitle => 'Dit is er veranderd sinds je vorige update.';

  @override
  String get whatsNew162Updates =>
      'Casama laat het je weten als er een nieuwe versie klaar is, en de webapp werkt zichzelf bij terwijl je weg bent.';

  @override
  String get whatsNew010Calls =>
      'Bel je bots en bespreek dingen door. Ze antwoorden hardop, met ondertiteling.';

  @override
  String get whatsNew010Looks =>
      'Maak Casama helemaal van jou: thema\'s, kleurenschema\'s, lettertypen en achtergronden in Instellingen → Weergave, en meer uit de galerij.';

  @override
  String get whatsNew010AboutYou =>
      'Vertel je bots één keer iets over jezelf in Instellingen → Over jou: hoe ze je mogen noemen en hoe je antwoorden graag ziet.';

  @override
  String get whatsNew010SignIn =>
      'Log in met een passkey, Apple, Google of een code uit je e-mail.';

  @override
  String get openAtLogin => 'Openen bij inloggen';

  @override
  String get openAtLoginHelp => 'Klaar voor de sneltoets voor Snelle vraag.';

  @override
  String get signInTagline =>
      'Collega\'s die doorwerken nadat je de app sluit.';

  @override
  String get signInTagline2 => 'Maak kennis met je AI-team.';

  @override
  String get signInTagline3 => 'AI die niet alleen praat, maar aanpakt.';

  @override
  String get signInTagline4 =>
      'Bekwame collega\'s die eerst vragen voordat ze iets doen.';

  @override
  String get signInTagline5 => 'Geef het uit handen. Kom terug als het af is.';

  @override
  String get noBotsHelp =>
      'Een bot is een collega met een eigen computer. Maak er een aan om te chatten.';

  @override
  String get newBotSubtitle =>
      'Een collega met een eigen computer en geheugen.';

  @override
  String get newBotStartTitle => 'Wat moet je bot doen?';

  @override
  String get newBotDescribeHint =>
      'Beschrijf het in één zin, zoals “Houdt mijn inbox in de gaten en schrijft conceptantwoorden”';

  @override
  String get newBotOrPersona => 'Of begin met een persoonlijkheid';

  @override
  String get newBotImport => 'Bot importeren';

  @override
  String get newBotImportHelp =>
      'Vanuit een bestand, een agentmap of geplakte setup';

  @override
  String get newBotStartBlank => 'Leeg beginnen';

  @override
  String get newBotStartBlankHelp =>
      'Geef je bot een naam en vertel later wat die moet doen';

  @override
  String get newBotDrafting => 'Je bot opstellen…';

  @override
  String get newBotDraftOffline =>
      'Opstellen lukte nu niet, dus je woorden zijn de instructies geworden.';

  @override
  String get newBotCustomize => 'Aanpassen';

  @override
  String get newBotCustomizeHelp => 'Instructies, model en sleutel';

  @override
  String get newBotCustomizeHelpCloud => 'Instructies';

  @override
  String newBotCreateNamed(String name) {
    return '$name maken';
  }

  @override
  String get newBotChangeLook => 'Stijl wijzigen';

  @override
  String get newBotLookTitle => 'Kies een stijl';

  @override
  String get newBotEditName => 'Naam bewerken';

  @override
  String get newBotBlankSummary =>
      'Vertel in je eerste bericht wat de bot moet doen, of voeg instructies toe onder Aanpassen.';

  @override
  String get newBotInstructionsHelp =>
      'Wat de bot doet, hoe die werkt en hoe die praat. Je kunt dit altijd wijzigen.';

  @override
  String newBotMeetTitle(String name) {
    return 'Maak kennis met $name';
  }

  @override
  String get appearance => 'Weergave';

  @override
  String get modelKeysHelp =>
      'OpenRouter, OpenAI, Anthropic, Google, xAI of een andere compatibele provider';

  @override
  String get signOutConfirm =>
      'Je kunt op elk moment weer inloggen; je bots blijven doorwerken.';

  @override
  String get roleOwner => 'Eigenaar';

  @override
  String get roleAdmin => 'Beheerder';

  @override
  String get roleMember => 'Lid';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get themeDark => 'Donker';

  @override
  String get createWorkspaceBody =>
      'Een werkruimte bevat je bots, hun computers en de mensen met wie je samenwerkt.';

  @override
  String get workspaceNameHint => 'Mijn team';

  @override
  String get orJoinWithCode => 'of neem deel met een uitnodigingscode';

  @override
  String get getOpenRouterKey => 'OpenRouter-sleutel ophalen';

  @override
  String get createFirstBotBody =>
      'Geef de bot een naam en een model. Je kunt beide later wijzigen.';

  @override
  String stepOf(int step, int total) {
    return 'Stap $step van $total';
  }

  @override
  String get providerHintOpenRouter =>
      'aanbevolen: chat, afbeeldingen, video, spraak';

  @override
  String get providerHintGoogle => 'alleen live spraakgesprekken';

  @override
  String get providerHintCompatible => 'Elke OpenAI-compatibele API';

  @override
  String get providerHintSearch => 'zoeken op internet';

  @override
  String get noRoutinesHelp =>
      'Een routine is werk dat een bot later zelf doet: eenmalig op een gekozen tijdstip, volgens een schema, of wanneer er een webhook binnenkomt.';

  @override
  String get routineOnce => 'Eenmalig';

  @override
  String lastRun(String when) {
    return 'Laatste: $when';
  }

  @override
  String get routineOff => 'Uit';

  @override
  String get routineEnds => 'Eindigt';

  @override
  String get routineEndsNever => 'Nooit';

  @override
  String get routineEndsOnDate => 'Op een datum';

  @override
  String get routineEndsAfterRuns => 'Na een aantal uitvoeringen';

  @override
  String get routineEndDate => 'Laatste dag';

  @override
  String get routineRunCountLabel => 'Uitvoeringen';

  @override
  String routineRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n uitvoeringen',
      one: '1 uitvoering',
    );
    return '$_temp0';
  }

  @override
  String routineEndsAt(String when) {
    return 'Eindigt $when';
  }

  @override
  String routineRunsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nog $n uitvoeringen over',
      one: 'Nog 1 uitvoering over',
      zero: 'Geen uitvoeringen meer over',
    );
    return '$_temp0';
  }

  @override
  String get routineChangeEnd => 'Wanneer deze eindigt';

  @override
  String get routineEndTitle => 'Wanneer deze eindigt';

  @override
  String get routineEndSubtitle =>
      'De routine schakelt zichzelf dan uit. Een nieuw aantal uitvoeringen telt vanaf nu.';

  @override
  String deleteRoutineTitle(String name) {
    return '“$name” verwijderen?';
  }

  @override
  String get deleteRoutineBody =>
      'Deze wordt niet meer uitgevoerd. Resultaten die al zijn geplaatst blijven in het gesprek staan.';

  @override
  String get triggerOnce => 'Eenmalig';

  @override
  String inMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Over $nString min.';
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
      other: 'Over $nString uur',
      one: 'Over 1 uur',
    );
    return '$_temp0';
  }

  @override
  String routineTomorrowAt(String time) {
    return 'Morgen $time';
  }

  @override
  String get integrationNeedsName => 'Geef een naam met ten minste één letter.';

  @override
  String integrationNeedsField(String field) {
    return 'Vul $field in om op te slaan.';
  }

  @override
  String integrationSavedAs(String name) {
    return 'Opgeslagen als $name';
  }

  @override
  String get integrationUrlInvalid =>
      'Gebruik een volledig adres dat begint met https://';

  @override
  String get openFile => 'Openen';

  @override
  String get saveFile => 'Opslaan';

  @override
  String get shareFile => 'Delen';

  @override
  String savedFile(String name) {
    return '$name opgeslagen';
  }

  @override
  String noAppToOpen(String name) {
    return 'Geen app op dit apparaat kan $name openen. Sla het in plaats daarvan op.';
  }

  @override
  String get previewUnavailable =>
      'Geen voorvertoning voor dit bestandstype. Open of sla het op om het te bekijken.';

  @override
  String get openInSystemPlayer => 'Openen in je videospeler';

  @override
  String get playMedia => 'Afspelen';

  @override
  String get fullScreen => 'Volledig scherm';

  @override
  String get exitFullScreen => 'Volledig scherm sluiten';

  @override
  String pdfPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagina\'s',
      one: '1 pagina',
    );
    return '$_temp0';
  }

  @override
  String get openInBrowser => 'Openen in browser';

  @override
  String get convertingToPdf => 'Voorvertoning klaarmaken…';

  @override
  String tableFirstRows(int count) {
    return 'Eerste $count rijen worden getoond';
  }

  @override
  String get imageCouldNotLoad => 'Kon deze afbeelding niet laden';

  @override
  String get mediaKindImage => 'Afbeelding';

  @override
  String get mediaKindVideo => 'Video';

  @override
  String get mediaKindAudio => 'Audio';

  @override
  String get mediaKindPdf => 'Pdf';

  @override
  String get openFileInChat => 'Bestand openen';

  @override
  String get attach => 'Bijvoegen';

  @override
  String get attachFiles => 'Bestanden';

  @override
  String get attachPhotos => 'Fotobibliotheek';

  @override
  String get attachCamera => 'Foto maken';

  @override
  String get attachScan => 'Document scannen';

  @override
  String get scanFailed =>
      'Kon het document niet scannen. Probeer het opnieuw.';

  @override
  String get dropToAttach => 'Zet bestanden neer om bij te voegen';

  @override
  String uploadFailed(String name) {
    return 'Kon $name niet uploaden';
  }

  @override
  String attachFailed(String name, String reason) {
    return 'Kon $name niet bijvoegen: $reason';
  }

  @override
  String attachFailedTitle(String name) {
    return 'Kon $name niet bijvoegen';
  }

  @override
  String get sendWithoutIt => 'Versturen zonder bijlage';

  @override
  String get sendWithoutThem => 'Versturen zonder bijlagen';

  @override
  String get removeAttachment => 'Verwijderen';

  @override
  String get editPhoto => 'Foto bewerken';

  @override
  String get retryUpload => 'Opnieuw proberen';

  @override
  String get uploadingAttachments => 'Uploaden…';

  @override
  String get notSent => 'Niet verzonden';

  @override
  String get deleteChat => 'Chat verwijderen';

  @override
  String get deleteChatTitle => 'Deze chat verwijderen?';

  @override
  String deleteChatBody(String bot) {
    return 'De berichten worden verwijderd voor iedereen die deze chat kan zien. Wat $bot hier maakte blijft in de Bibliotheek, gebruiksgegevens blijven bewaard en alles wat $bot hieruit onthield blijft in het geheugen.';
  }

  @override
  String deleteChatAlsoCreations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ook de $count items verwijderen die hier zijn gemaakt',
      one: 'Ook het item verwijderen dat hier is gemaakt',
    );
    return '$_temp0';
  }

  @override
  String get deleteChatAlsoCreationsHelp =>
      'Uit: ze blijven in de Bibliotheek.';

  @override
  String get chatDeleted => 'Chat verwijderd';

  @override
  String get deleteAllChats => 'Alle chats verwijderen';

  @override
  String get deleteAllChatsRow =>
      'Opnieuw beginnen met een schone geschiedenis. Herinneringen blijven.';

  @override
  String deleteAllChatsTitle(String bot) {
    return 'Alle chats met $bot verwijderen?';
  }

  @override
  String deleteAllChatsBody(String bot) {
    return 'Elke chat met $bot die je kunt verwijderen verdwijnt, inclusief berichten, foto\'s en bestanden. Groepschats blijven. Gebruiksgegevens blijven bewaard en wat $bot onthield blijft in het geheugen.';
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
      other: '$nString chats verwijderd.',
      one: '1 chat verwijderd.',
      zero: 'Geen chats om te verwijderen.',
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
      other: '$nString chats zijn bewaard omdat de bot er nog in werkt.',
      one: '1 chat is bewaard omdat de bot er nog in werkt.',
    );
    return '$_temp0';
  }

  @override
  String groupEmptySubtitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Er zitten $n bots in deze chat. Elke bot houdt een eigen geheugen en eigen instellingen bij.',
      one: 'Er zit 1 bot in deze chat. Elke bot houdt een eigen geheugen en eigen instellingen bij.',
    );
    return '$_temp0';
  }

  @override
  String get groupTipMention =>
      'Typ @ en een naam om één bot rechtstreeks iets te vragen.';

  @override
  String groupTipEveryone(String lead) {
    return '@everyone: $lead antwoordt eerst en verdeelt taken als er werk te splitsen is; anders antwoordt elke bot om de beurt en rondt de laatste af.';
  }

  @override
  String groupTipNoMention(String lead) {
    return 'Zonder vermelding antwoordt de bot die als laatste sprak (in eerste instantie $lead).';
  }

  @override
  String get messageNotSent =>
      'Je bestanden zijn niet geüpload, dus het bericht is niet verzonden. Het staat weer in het invoervak.';

  @override
  String get chatSendsWhenDone => 'Wordt verzonden zodra dit antwoord klaar is';

  @override
  String get noComputerForFiles =>
      'Deze bot heeft geen computer om bestanden op te bewaren.';

  @override
  String fileTooLarge(String name) {
    return '$name is groter dan 25 MB en te groot om bij te voegen. Stuur in plaats daarvan een link vanuit Google Drive, Dropbox, iCloud of een andere cloudopslag.';
  }

  @override
  String tooManyAttachments(int count) {
    return 'Je kunt maximaal $count bestanden per bericht bijvoegen.';
  }

  @override
  String get secretsHelp =>
      'Bots zetten een geheim bij naam in verzoeken. Het wordt alleen naar toegestane hosts gestuurd en het model ziet het nooit.';

  @override
  String deleteSecretTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get deleteSecretBody =>
      'Bots die het gebruiken kunnen die service niet meer bereiken.';

  @override
  String get hide => 'Verbergen';

  @override
  String get show => 'Tonen';

  @override
  String get deleteMemoryTitle => 'Deze herinnering verwijderen?';

  @override
  String get noMemoriesHelp =>
      'Tijdens het chatten bewaart de bot wat belangrijk is: feiten, voorkeuren en samenvattingen van eerder werk.';

  @override
  String get memoryHelp =>
      'Vastgezette herinneringen zitten altijd in de context van de bot. Pas aan wat niet klopt; verwijderde herinneringen zijn voorgoed weg.';

  @override
  String get memoryFact => 'Feit';

  @override
  String get memoryPreference => 'Voorkeur';

  @override
  String get memorySummary => 'Samenvatting';

  @override
  String get memoryEpisode => 'Gebeurtenis';

  @override
  String get pinned => 'Vastgezet';

  @override
  String get editMemory => 'Herinnering bewerken';

  @override
  String get editMemoryHelp =>
      'De bot gebruikt dit zodra het weer relevant is.';

  @override
  String get modelKeysIntro =>
      'Bots denken met je eigen sleutels voor modelproviders. Sleutels worden versleuteld opgeslagen en nooit meer getoond.';

  @override
  String get casamaCloudKeyHint => 'Betaald vanuit je credits';

  @override
  String get casamaCloudIncluded => 'Inbegrepen';

  @override
  String get casamaCloudModelLocked => 'Casama kiest dit model.';

  @override
  String get serverVoiceSetUp =>
      'Deze server biedt spraak aan, dus je hoeft geen sleutel toe te voegen. Een eigen sleutel van een werkruimte wordt eerst gebruikt.';

  @override
  String modelKeysFor(String workspace) {
    return 'Sleutels horen bij één werkruimte. Deze zijn voor $workspace.';
  }

  @override
  String get yourKeys => 'Je eigen sleutels';

  @override
  String get keyWorking => 'Werkt';

  @override
  String get keyFailing => 'Mislukt';

  @override
  String get keyUntested => 'Niet getest';

  @override
  String get skillsHelp =>
      'Een skill is een reeks instructies die een bot laadt wanneer een taak daarom vraagt, zoals je huisstijl voor rapporten.';

  @override
  String get skillsForAllBots => 'Alle bots';

  @override
  String skillsOnlyForBot(String bot) {
    return 'Alleen voor $bot';
  }

  @override
  String get skillsRemovedBot => 'Een verwijderde bot';

  @override
  String deleteSkillTitle(String name) {
    return 'De skill “$name” verwijderen?';
  }

  @override
  String get editSkill => 'Skill bewerken';

  @override
  String get deleteSkill => 'Skill verwijderen';

  @override
  String get skillDescriptionHelp =>
      'Bots lezen dit om te bepalen wanneer de skill van toepassing is.';

  @override
  String get skillBodyHint => '# Stappen\n1. …';

  @override
  String get computersHelp =>
      'Elke bot werkt op een computer: de teamcomputer die iedereen deelt, of een privécomputer. Bestanden blijven daarop staan tussen chats.';

  @override
  String get computersEmptyTitle => 'Nog geen computers';

  @override
  String get thisDevice => 'Dit apparaat';

  @override
  String get personalComputerConnected => 'Verbonden';

  @override
  String get personalComputerOffline => 'Offline';

  @override
  String computerCpus(num n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n CPU\'s',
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
    return '$size schijf';
  }

  @override
  String computerLastUsed(Object when) {
    return 'Laatst gebruikt: $when';
  }

  @override
  String computerLastSeen(Object when) {
    return 'Laatst gezien: $when';
  }

  @override
  String get computerSaved => 'Opgeslagen';

  @override
  String get computerSavedHelp =>
      'De bestanden blijven bewaard zolang hij gestopt is';

  @override
  String computerCanUse(Object list) {
    return 'Bots kunnen gebruiken: $list';
  }

  @override
  String get computerCanUseNothing => 'Bots kunnen hem nog niet gebruiken';

  @override
  String get computerCapShell => 'Terminal';

  @override
  String get computerCapFiles => 'Bestanden';

  @override
  String get computerCapBrowser => 'Browser';

  @override
  String get computerCapDesktop => 'Scherm';

  @override
  String get computerCapMcp => 'Lokale tools';

  @override
  String get computerCapMessages => 'Berichten';

  @override
  String personalComputerOfflineNamed(String name) {
    return '$name is offline. Open Casama op dat apparaat en zet “Deze computer voor bots gebruiken” aan. Je eigen computer verbruikt nooit computeruren van je abonnement.';
  }

  @override
  String get yourComputerOffline => 'Je computer is offline';

  @override
  String get howToFix => 'Zo los je het op';

  @override
  String get computerHoursUsedTitle => 'Computeruren zijn op';

  @override
  String get personalScreenNote =>
      'Dit is je eigen computer, dus je ziet om de paar seconden een nieuwe schermafbeelding in plaats van een liveweergave.';

  @override
  String get renameComputer => 'Computer hernoemen';

  @override
  String deleteComputerTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get privacyIntro =>
      'Je chats, herinneringen en bestanden zijn van jou. Exporteer ze op elk moment of verwijder je account.';

  @override
  String get yourData => 'Jouw gegevens';

  @override
  String get shareAnalytics => 'Gebruiksgegevens delen';

  @override
  String get shareAnalyticsHelp =>
      'Gebruiks- en crashrapporten. Nooit je berichten of bestanden.';

  @override
  String get measureAds => 'Help onze advertenties te meten';

  @override
  String get measureAdsHelp =>
      'Laat Casama aan Meta doorgeven wanneer iemand die onze advertentie zag zich aanmeldt of abonneert. Casama toont nooit advertenties.';

  @override
  String get measureAdsNeedsUsageData =>
      'Zet Gebruiksgegevens delen aan om dit te gebruiken.';

  @override
  String get trackingTile => 'Tracking toestaan';

  @override
  String get trackingAllowed =>
      'Toegestaan. De SDK van Meta draait op dit apparaat en Casama kan aan Meta doorgeven wanneer je je aanmeldt of abonneert na het zien van onze advertentie. Wijzig dit in de app Instellingen.';

  @override
  String get trackingNotAllowed =>
      'Niet toegestaan. Niets van dit apparaat gaat naar Meta. Wijzig dit in de app Instellingen.';

  @override
  String get trackingNotAsked =>
      'Casama heeft het nog niet gevraagd. Zolang je het niet toestaat, gaat er niets van dit apparaat naar Meta.';

  @override
  String get trackingOpenSettings => 'Instellingen openen';

  @override
  String get workspaceAnalytics => 'Gebruiksgegevens voor deze werkruimte';

  @override
  String get workspaceAnalyticsHelp =>
      'Gebruiksgegevens voor deze werkruimte. Crashrapporten blijven aan.';

  @override
  String get dangerZone => 'Gevarenzone';

  @override
  String get quotasHelp => 'Laat een veld leeg voor geen limiet.';

  @override
  String get serviceOff => 'Uit';

  @override
  String get serviceDown => 'Offline';

  @override
  String get serviceNotChecked => 'Niet gecontroleerd';

  @override
  String get serviceOk => 'OK';

  @override
  String get sendInvite => 'Uitnodiging versturen';

  @override
  String get thinking0 => 'Model';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get autonomyAskAlwaysHelp =>
      'Vraagt je toestemming vóór elke actie die iets wijzigt.';

  @override
  String get autonomyAskRiskyHelp =>
      'Werkt zelfstandig, maar vraagt eerst bij risicovolle acties zoals bestanden verwijderen of geld uitgeven.';

  @override
  String get autonomyAutonomousHelp =>
      'Handelt zonder te vragen. Ideaal voor routines die je vertrouwt.';

  @override
  String get usageSubtitle => 'Modeluitgaven deze maand';

  @override
  String get skillsRowHelp =>
      'Instructies die bots laden wanneer een taak ze nodig heeft';

  @override
  String get integrationsRowHelp => 'MCP-servers en gekoppelde apps';

  @override
  String get secretsRowHelp =>
      'Tokens en wachtwoorden, alleen gestuurd waar jij het toestaat';

  @override
  String get computersRowHelp => 'De teamcomputer en privécomputers';

  @override
  String get companionRowHelp =>
      'Laat bots de apps en bestanden van dit apparaat gebruiken';

  @override
  String get privacyRowHelp =>
      'Je gegevens exporteren of je account verwijderen';

  @override
  String get adminRowHelp => 'Users, workspaces, quotas and services';

  @override
  String get noIntegrationsTitle => 'Nog geen integraties';

  @override
  String get integrationsHelp =>
      'Integraties geven bots meer tools: een MCP-server, een OpenAPI-bron, Composio of Pipedream. Elke tool heet naar de integratie.';

  @override
  String get botIntegrationsHelp =>
      'Zet de integraties aan die deze bot mag gebruiken. De bijbehorende tools verschijnen bij de volgende uitvoering.';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get noRunsHelp =>
      'Elke keer dat deze bot werkt via een chat, een routine of een webhook, verschijnt de uitvoering hier met wat er is gedaan en wat het kostte.';

  @override
  String get runCompleted => 'Klaar';

  @override
  String get runWaiting => 'Wacht';

  @override
  String get runWorking => 'Aan het werk';

  @override
  String get triggerChat => 'Chat';

  @override
  String get triggerRoutine => 'Routine';

  @override
  String get noEventsForFilter => 'Niets van dit type in deze uitvoering.';

  @override
  String get runStatusFailed => 'Mislukt';

  @override
  String get runStatusStopped => 'Gestopt';

  @override
  String get quickAskIntro =>
      'Stuur een snel verzoek. Er start een nieuwe chat met de bot die je kiest.';

  @override
  String quickAskIntroBot(String name) {
    return 'Stuur een snel verzoek. Er start een nieuwe chat met $name.';
  }

  @override
  String quickAskHintBot(String bot) {
    return 'Wat moet $bot doen?';
  }

  @override
  String get stateProvisioning => 'Instellen';

  @override
  String get stateStarting => 'Starten';

  @override
  String get computerRestoringFiles => 'Bestanden herstellen…';

  @override
  String get stateRunning => 'Actief';

  @override
  String get stateIdle => 'Inactief';

  @override
  String get stateSleeping => 'Slapend';

  @override
  String get stateStopped => 'Gestopt';

  @override
  String get stateError => 'Fout';

  @override
  String get terminalHelp =>
      'Een shell op deze computer. Bots gebruiken dezelfde shell, zodat je kunt zien en aanpassen wat ze deden.';

  @override
  String get up => 'Omhoog';

  @override
  String get emptyFolderHelp =>
      'Bestanden die je bots maken en bestanden die je uploadt verschijnen hier.';

  @override
  String deleteFileTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get botComputerAuto => 'Automatisch';

  @override
  String get botComputerHelp =>
      'De eigen computer van de bot: waar de bot opdrachten uitvoert, browst en bestanden bewaart.';

  @override
  String get billingOffTitle => 'Hier wordt niet gefactureerd';

  @override
  String revokeKeyTitle(String name) {
    return 'De sleutel voor $name intrekken?';
  }

  @override
  String get revokeKeyBody =>
      'Die server stopt meteen met het gebruiken van cloudcomputers en credits.';

  @override
  String get handBackHelp =>
      'De bot gaat verder waar jij bent gebleven. Vertel wat je hebt gedaan als dat helpt.';

  @override
  String get serverHelp =>
      'Gebruik je eigen Casama-server. Vul het adres in dat jij of je beheerder heeft ingesteld.';

  @override
  String get ssoHelp =>
      'Vul je werk-e-mailadres in, dan sturen we je door naar de inlogpagina van je bedrijf.';

  @override
  String get colorScheme => 'Kleurenschema';

  @override
  String get searchThemes => 'Schema\'s zoeken';

  @override
  String get noThemesFound => 'Geen overeenkomende schema\'s.';

  @override
  String get noAppsMatch =>
      'Geen overeenkomende apps. Je kunt je eigen server toevoegen onder Geavanceerd.';

  @override
  String appsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String get familyAll => 'Alles';

  @override
  String get familyPurple => 'Paars';

  @override
  String get familyBlue => 'Blauw';

  @override
  String get familyTeal => 'Petrol';

  @override
  String get familyGreen => 'Groen';

  @override
  String get familyWarm => 'Warm';

  @override
  String get familyRed => 'Rood en roze';

  @override
  String get familyNeutral => 'Neutraal';

  @override
  String get background => 'Achtergrond';

  @override
  String get backgroundPattern => 'Patroon';

  @override
  String get backgroundColors => 'Kleuren';

  @override
  String get backgroundThemeColors => 'Thema';

  @override
  String get patternStrength => 'Patroonsterkte';

  @override
  String get wallpaperEverywhere => 'Op elk scherm tonen';

  @override
  String get wallpaperEverywhereHelp =>
      'Zet uit om deze alleen achter chats te houden.';

  @override
  String get resetBackground => 'Standaard herstellen';

  @override
  String get copyMessage => 'Kopiëren';

  @override
  String get selectText => 'Tekst selecteren';

  @override
  String get shareMessage => 'Delen';

  @override
  String get messageCopied => 'Gekopieerd';

  @override
  String get botUiBroken =>
      'Dit deel van het antwoord kon niet worden getoond.';

  @override
  String get botUiSent => 'Verzonden';

  @override
  String get botUiConnected => 'Gekoppeld';

  @override
  String get draftNewEmail => 'Nieuwe e-mail';

  @override
  String get draftNewMessage => 'Nieuw bericht';

  @override
  String get draftNewPost => 'Nieuw bericht';

  @override
  String get draftReadyToSend => 'Klaar om te verzenden';

  @override
  String get draftReadyToPost => 'Klaar om te plaatsen';

  @override
  String get draftEdited => 'Bewerkt';

  @override
  String get draftSendEmail => 'E-mail versturen';

  @override
  String get draftSend => 'Versturen';

  @override
  String get draftPost => 'Plaatsen';

  @override
  String get draftDiscard => 'Weggooien';

  @override
  String get draftEdit => 'Bewerken';

  @override
  String get draftDoneEditing => 'Klaar';

  @override
  String get draftFrom => 'Van';

  @override
  String get draftTo => 'Aan';

  @override
  String get draftCc => 'Cc';

  @override
  String get draftBcc => 'Bcc';

  @override
  String get draftSubject => 'Onderwerp';

  @override
  String get botCardNewEvent => 'Nieuwe afspraak';

  @override
  String get botCardEvent => 'Afspraak';

  @override
  String get botCardReadyToAdd => 'Klaar om toe te voegen';

  @override
  String get botCardAddToCalendar => 'Toevoegen aan agenda';

  @override
  String get botCardChange => 'Wijzigen';

  @override
  String get botCardSkip => 'Overslaan';

  @override
  String get botCardAllDay => 'Hele dag';

  @override
  String botCardMore(int count) {
    return '+$count meer';
  }

  @override
  String get botCardAgenda => 'Agenda';

  @override
  String get botCardMessages => 'Berichten';

  @override
  String botCardUnread(int count) {
    return '$count ongelezen';
  }

  @override
  String get botCardReply => 'Beantwoorden';

  @override
  String botCardReplyTo(String name) {
    return 'Beantwoorden aan $name';
  }

  @override
  String get botCardTasks => 'Taken';

  @override
  String botCardDoneOf(int done, int total) {
    return '$done van $total klaar';
  }

  @override
  String get botCardSaveChanges => 'Wijzigingen opslaan';

  @override
  String get botCardChoose => 'Kiezen';

  @override
  String botCardChose(String title) {
    return '$title';
  }

  @override
  String get botCardWhichPerson => 'Wie bedoel je?';

  @override
  String get botCardNoneOfThese => 'Geen van deze';

  @override
  String get botCardReminder => 'Herinnering';

  @override
  String get botCardRoutine => 'Routine';

  @override
  String get botCardWatcher => 'Bewaakt';

  @override
  String get botCardScheduled => 'Ingesteld';

  @override
  String botCardNext(String when) {
    return 'Volgende: $when';
  }

  @override
  String get botCardCancelIt => 'Annuleren';

  @override
  String get botIcon => 'Pictogram';

  @override
  String get botIconInitials => 'Initialen';

  @override
  String get errorDetailsTitle => 'Wat er misging';

  @override
  String get exportLabel => 'Exporteren';

  @override
  String get openTimeline => 'Tijdlijn van uitvoeringen openen';

  @override
  String get details => 'Details';

  @override
  String get themes => 'Thema\'s';

  @override
  String get myThemes => 'Jouw thema\'s';

  @override
  String get saveTheme => 'Huidig thema opslaan';

  @override
  String get themeName => 'Themanaam';

  @override
  String get importTheme => 'Thema importeren';

  @override
  String get themeCode => 'Themacode';

  @override
  String get themeCodeHelp =>
      'Plak een code die iemand met je deelde. Deze begint met casama-theme:';

  @override
  String get invalidThemeCode => 'Dat is geen Casama-themacode.';

  @override
  String themeImported(String name) {
    return '$name toegevoegd aan je thema\'s';
  }

  @override
  String get themeCodeCopied =>
      'Themacode gekopieerd. Iedereen kan deze plakken in Weergave → Thema importeren.';

  @override
  String get shareTheme => 'Code delen';

  @override
  String deleteThemeTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get fonts => 'Lettertypen';

  @override
  String get headingFont => 'Koppen';

  @override
  String get bodyFont => 'Tekst';

  @override
  String get fontsHelp =>
      'Google Sans en Noto Serif zitten in de app en werken offline. Andere Google Fonts worden gedownload zodra je ze voor het eerst kiest.';

  @override
  String get searchFonts => 'Zoek alle Google Fonts';

  @override
  String get suggestedFonts => 'Aanbevolen';

  @override
  String get allFonts => 'Alle Google Fonts';

  @override
  String get noFontsFound => 'Geen lettertype met die naam';

  @override
  String get resetFonts => 'Standaardwaarden gebruiken';

  @override
  String get fontSample => 'Je bots werken met je samen.';

  @override
  String get backgroundPhoto => 'Foto';

  @override
  String get yourPhoto => 'Eigen foto';

  @override
  String get browsePhotos => 'Foto\'s bekijken';

  @override
  String get removePhoto => 'Foto verwijderen';

  @override
  String get photoBlur => 'Vervagen';

  @override
  String get photoDim => 'Dimmen';

  @override
  String photoBy(String name) {
    return 'Foto door $name op Unsplash';
  }

  @override
  String get searchPhotos => 'Foto\'s zoeken';

  @override
  String get photosUnavailable => 'Kon foto\'s niet laden.';

  @override
  String get noPhotos => 'Geen foto\'s gevonden';

  @override
  String get photoHelp =>
      'Een foto komt onder de krabbels. Vervagen en dimmen houden de tekst erboven leesbaar.';

  @override
  String get periodToday => 'Vandaag';

  @override
  String get periodWeek => 'Deze week';

  @override
  String get periodYear => 'Dit jaar';

  @override
  String get totalSpend => 'Uitgaven';

  @override
  String get tokensIn => 'Tokens in';

  @override
  String get tokensOut => 'Tokens uit';

  @override
  String get runsLabel => 'Uitvoeringen';

  @override
  String get spendByDay => 'Uitgaven per dag';

  @override
  String get byBot => 'Per bot';

  @override
  String get byModel => 'Per model';

  @override
  String get everythingMetered => 'Alles gemeten';

  @override
  String get bySource => 'Per bron';

  @override
  String get byPerson => 'Per persoon';

  @override
  String get usageAllBots => 'Alle bots';

  @override
  String get usageAllModels => 'Alle modellen';

  @override
  String get usageAllSources => 'Alle bronnen';

  @override
  String get usageEveryone => 'Iedereen';

  @override
  String get usageJustMe => 'Alleen ik';

  @override
  String get usageClearFilters => 'Wissen';

  @override
  String get usageFilterBot => 'Filteren op bot';

  @override
  String get usageFilterModel => 'Filteren op model';

  @override
  String get usageFilterSource => 'Filteren op bron';

  @override
  String get usageFilterPerson => 'Filteren op persoon';

  @override
  String get usageSourceChat => 'Chats';

  @override
  String get usageSourceChatApp => 'Chatapps';

  @override
  String get usageSourceRoutine => 'Routines';

  @override
  String get usageSourceApi => 'API en andere agents';

  @override
  String get usageSourceOther => 'Overig';

  @override
  String get usageNoPerson => 'Automatisch';

  @override
  String get usageUnnamedPerson => 'Naamloos lid';

  @override
  String usageRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n uitvoeringen',
      one: '1 uitvoering',
    );
    return '$_temp0';
  }

  @override
  String get exportCsv => 'CSV exporteren';

  @override
  String get exportJson => 'JSON exporteren';

  @override
  String get askBotAboutUsage => 'Een bot hierover vragen';

  @override
  String get noUsageYet => 'Nog geen gebruik in deze periode.';

  @override
  String get otherModel => 'Computers en overig';

  @override
  String get deletedBot => 'Niet gekoppeld aan een bot';

  @override
  String get usageHelp =>
      'Kosten zijn schattingen op basis van aantallen tokens en gepubliceerde prijzen. De factuur van je modelprovider is leidend.';

  @override
  String usageAskPrompt(String period, String summary) {
    return 'Hier is mijn Casama-gebruik voor $period. Help me begrijpen waar het geld naartoe gaat en hoe ik minder kan uitgeven. Je kunt ook live cijfers bekijken met je gebruikstool.\n\n$summary';
  }

  @override
  String get kindTokensIn => 'Modelinvoer';

  @override
  String get kindTokensOut => 'Modeluitvoer';

  @override
  String get kindComputer => 'Cloudcomputertijd';

  @override
  String get kindModels => 'AI-modellen';

  @override
  String get creditsThisMonth => 'Credits deze maand';

  @override
  String creditsUsedPercent(int percent) {
    return '$percent% gebruikt';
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
      other: 'Ongeveer nog $nString uitvoeringen bij je gebruikelijke kosten',
      one: 'Ongeveer nog 1 uitvoering bij je gebruikelijke kosten',
      zero: 'Minder dan één uitvoering over bij je gebruikelijke kosten',
    );
    return '$_temp0';
  }

  @override
  String get creditsOut =>
      'Je credits zijn op. Voeg er meer toe om je bots draaiende te houden.';

  @override
  String creditsExplainerPlan(String price, String amount) {
    return '1 credit = $price. Je abonnement voegt elke maand $amount toe; ongebruikte credits neem je één maand mee.';
  }

  @override
  String creditsExplainerPacks(String price) {
    return '1 credit = $price. Creditpakketten uit de App Store of Google Play verlopen nooit; creditpakketten die je via het web koopt zijn 12 maanden geldig.';
  }

  @override
  String get creditsDailyLabel => 'Limiet van vandaag';

  @override
  String creditsDailyOf(String used, String cap) {
    return '$used van $cap';
  }

  @override
  String get creditsDailyExplainer =>
      'Wat je abonnement elke dag mag besteden aan Casama\'s modellen, spraak en apps, ongeacht hoeveel credits er nog over zijn.';

  @override
  String get creditsDailyReached =>
      'De limiet van vandaag is bereikt, dus je bots zijn gepauzeerd. Upgrade voor een hogere daglimiet.';

  @override
  String creditsDailyResetsHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Wordt over ongeveer $n uur gereset.',
      one: 'Wordt over ongeveer 1 uur gereset.',
    );
    return '$_temp0';
  }

  @override
  String get creditsDailyResetsSoon => 'Wordt binnen een uur gereset.';

  @override
  String get creditsHoursLabel => 'Computeruren';

  @override
  String creditsHoursOf(String used, String limit) {
    return '$used van $limit u.';
  }

  @override
  String creditsHoursExplainer(String date) {
    return 'De tijd dat de computers van je bots deze maand draaien. Als de uren op zijn, blijft de chat werken; alleen de computer stopt. Wordt gereset op $date.';
  }

  @override
  String creditsHoursReached(String date) {
    return 'De computeruren van deze maand zijn op, dus je computer kan niet starten. Chatten werkt nog steeds. Wordt gereset op $date. Upgrade voor meer uren.';
  }

  @override
  String get kindStream => 'Liveweergave';

  @override
  String get kindTts => 'Voorlezen';

  @override
  String get computerMissingTitle => 'Computer niet gevonden';

  @override
  String get computerMissingHelp =>
      'Deze is mogelijk verwijderd of de lijst is verouderd. Vernieuw om opnieuw te controleren.';

  @override
  String get computerMissingBotHelp =>
      'De computer van deze bot is mogelijk verwijderd of de lijst is verouderd. Vernieuw of kies een andere computer voor deze bot.';

  @override
  String get computerChoose => 'Kies een computer';

  @override
  String get personaWork => 'Werk';

  @override
  String get personaResearch => 'Onderzoek';

  @override
  String get personaBuild => 'Bouwen';

  @override
  String get personaCreate => 'Maken';

  @override
  String get personaLife => 'Dagelijks';

  @override
  String get personaOther => 'Overig';

  @override
  String get blankBotHelp => 'Begin vanaf nul en schrijf je eigen instructies.';

  @override
  String get browse => 'Bladeren';

  @override
  String get browseAllPersonas => 'Alles bekijken';

  @override
  String get botIdentity => 'Naam en pictogram';

  @override
  String get serviceKeys => 'Servicesleutels';

  @override
  String get noServiceKeys => 'Nog geen servicesleutels.';

  @override
  String get serviceKeysHelp =>
      'Je eigen sleutels voor zoeken, kaarten of gegevens';

  @override
  String get serviceKeysIntro =>
      'Casama draait de modellen, spraak en afbeeldingen voor je. Voeg hier alleen een sleutel toe om je eigen zoek-, kaarten- of gegevensservice te gebruiken. Sleutels worden versleuteld opgeslagen en nooit meer getoond.';

  @override
  String get choosePersona => 'Kies een persoonlijkheid';

  @override
  String get choosePersonaHelp =>
      'Elke persoonlijkheid bevat instructies, een stijl en soms skills en routines. Je kunt achteraf alles aanpassen.';

  @override
  String get searchPersonas => 'Persoonlijkheden zoeken';

  @override
  String get noPersonasFound => 'Geen persoonlijkheid die daarbij past';

  @override
  String get previewPersona => 'Voorbeeld';

  @override
  String get personaInstructions => 'Instructies';

  @override
  String get personaTryAsking => 'Probeer te vragen';

  @override
  String usePersona(String name) {
    return '$name gebruiken';
  }

  @override
  String get loadPersona => 'Persoonlijkheid laden';

  @override
  String get replaceInstructionsTitle => 'Instructies vervangen?';

  @override
  String replaceInstructionsBody(String name) {
    return 'De huidige instructies van de bot worden vervangen door die van $name. Skills en routines blijven zoals ze zijn.';
  }

  @override
  String get replace => 'Vervangen';

  @override
  String get appsTitle => 'Apps';

  @override
  String get appsSubtitle => 'Geef je bots de tools die je team al gebruikt.';

  @override
  String get connectedTab => 'Gekoppeld';

  @override
  String get browseTab => 'Bladeren';

  @override
  String get searchApps => 'Apps zoeken';

  @override
  String get popularApps => 'Populair';

  @override
  String get allApps => 'Alle apps';

  @override
  String get appCatDeveloper => 'Ontwikkelaars';

  @override
  String get appCatProductivity => 'Productiviteit';

  @override
  String get appCatGoogle => 'Google';

  @override
  String get appCatPayments => 'Betalingen';

  @override
  String get appCatDesign => 'Ontwerp';

  @override
  String get appCatSales => 'Verkoop en support';

  @override
  String get appCatData => 'Data en zoeken';

  @override
  String get appCatAutomation => 'Automatisering';

  @override
  String get authOneClick => 'Eén klik';

  @override
  String get authApiKey => 'API-sleutel';

  @override
  String get authNone => 'Geen login';

  @override
  String get authAdminSetup => 'Instellen nodig';

  @override
  String get connectedBadge => 'Gekoppeld';

  @override
  String get whatBotsCanDo => 'Wat je bots kunnen doen';

  @override
  String continueWith(String app) {
    return 'Doorgaan met $app';
  }

  @override
  String get signInTab => 'Inloggen';

  @override
  String get connectNoSignIn => 'Deze app werkt zonder in te loggen.';

  @override
  String finishSignIn(String app) {
    return 'Rond het inloggen bij $app af';
  }

  @override
  String finishSignInHelp(String app) {
    return '$app is geopend in je browser. Keur de toegang daar goed, dan werkt dit vanzelf bij.';
  }

  @override
  String get reopenSignIn => 'Inlogpagina opnieuw openen';

  @override
  String appConnected(String app) {
    return '$app is gekoppeld';
  }

  @override
  String appAlreadyConnected(String app) {
    return '$app is al gekoppeld in deze werkruimte. Gebruik die koppeling of voeg nog een account toe.';
  }

  @override
  String get useConnection => 'Gebruiken';

  @override
  String get addAnotherAccount => 'Nog een account toevoegen';

  @override
  String appToolsReady(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tools staan klaar voor je bots.',
      one: '1 tool staat klaar voor je bots.',
      zero: 'Klaar voor gebruik.',
    );
    return '$_temp0';
  }

  @override
  String get whichBots => 'Welke bots mogen deze gebruiken?';

  @override
  String get whichBotsHelp =>
      'Bots vragen het je nog steeds eerst bij iets risicovols.';

  @override
  String get doneLabel => 'Klaar';

  @override
  String openApp(String app) {
    return '$app openen';
  }

  @override
  String get pasteLabel => 'Plakken';

  @override
  String get connectingLabel => 'Verbinden…';

  @override
  String get connectFailedTitle => 'Kon niet verbinden';

  @override
  String adminSetupNeeded(String app) {
    return 'One-click sign-in for $app needs a one-time setup by whoever runs this Casama server.';
  }

  @override
  String connectThroughHub(String app) {
    return 'Of koppel $app via een van deze opties. Log één keer in en vraag je bot daarna om $app te gebruiken.';
  }

  @override
  String adminSetupRedirect(String uri) {
    return 'Register this redirect address with the app: $uri';
  }

  @override
  String get privacyNote =>
      'De login wordt versleuteld opgeslagen en nooit meer getoond. Je kunt op elk moment loskoppelen.';

  @override
  String get composioHelp =>
      'Honderden apps, waarbij het inloggen voor je wordt geregeld.';

  @override
  String get pipedreamHelp => 'Duizenden apps via Pipedream Connect.';

  @override
  String get customServer => 'Aangepaste server';

  @override
  String get customServerHelp =>
      'Elke MCP-server of OpenAPI-spec. Voor ontwikkelaars.';

  @override
  String usedByBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gebruikt door $countString bots',
      one: 'Gebruikt door 1 bot',
      zero: 'Nog niet aan een bot gegeven',
    );
    return '$_temp0';
  }

  @override
  String get statusReady => 'Gereed';

  @override
  String get statusNeedsAttention => 'Vereist aandacht';

  @override
  String get statusChecking => 'Controleren';

  @override
  String get toolsHelp =>
      'Alleen-lezen tools draaien zelfstandig. Tools die wijzigingen aanbrengen vragen het eerst wanneer een bot iets onvertrouwds heeft gelezen, en tools met “Altijd vragen” wachten elke keer op jou.';

  @override
  String get botsWithAccess => 'Bots met toegang';

  @override
  String get reconnect => 'Opnieuw koppelen';

  @override
  String get disconnect => 'Loskoppelen';

  @override
  String disconnectTitle(String app) {
    return '$app loskoppelen?';
  }

  @override
  String get disconnectBody =>
      'Bots verliezen meteen de tools ervan en de opgeslagen login wordt verwijderd.';

  @override
  String get testConnection => 'Verbinding testen';

  @override
  String get signedInOAuth => 'Ingelogd met je account';

  @override
  String get signedInKey => 'Gekoppeld met een API-sleutel';

  @override
  String get signedInNone => 'Geen login nodig';

  @override
  String get noConnectionsTitle => 'Koppel je eerste app';

  @override
  String get noConnections =>
      'Stripe, Linear, Notion, Gmail en meer. Meestal één klik.';

  @override
  String get browseApps => 'Apps bekijken';

  @override
  String providerSetupTitle(String provider) {
    return '$provider koppelen';
  }

  @override
  String providerSetupHelp(String provider) {
    return '$provider logt voor je in bij de apps, zodat jij nooit met sleutels hoeft te werken.';
  }

  @override
  String get getFreeKey => 'Gratis sleutel ophalen';

  @override
  String connectedThroughHub(String provider) {
    return 'Via $provider';
  }

  @override
  String providerAppsTitle(String provider) {
    return 'Apps via $provider';
  }

  @override
  String get addAnApp => 'App toevoegen';

  @override
  String searchProviderApps(String provider) {
    return '$provider-apps zoeken';
  }

  @override
  String get accountConnected => 'Ingelogd';

  @override
  String get accountPending => 'Wacht op inloggen';

  @override
  String get accountError => 'Inlogprobleem';

  @override
  String get providerReconnectHint =>
      'Log rechtstreeks in bij Casama voor lagere kosten per app-aanroep';

  @override
  String get noProviderAccounts => 'Nog geen apps. Voeg er een toe en log in.';

  @override
  String get projectId => 'Project-ID';

  @override
  String get toolRiskLow => 'Alleen lezen';

  @override
  String get toolRiskMedium => 'Brengt wijzigingen aan';

  @override
  String get toolRiskHigh => 'Altijd vragen';

  @override
  String get askWhichBot => 'Welke bot moet hiernaar kijken?';

  @override
  String get computerWake => 'Wakker maken';

  @override
  String get computerAsleepTitle => 'De computer slaapt';

  @override
  String get computerAsleepFilesHelp =>
      'Maak de computer wakker om bestanden te bekijken en te uploaden.';

  @override
  String get computerFilesTimedOut =>
      'Het laden van de bestanden duurde te lang. Controleer of de computer aan staat en probeer het opnieuw.';

  @override
  String get computerGoingToSleep => 'Gaat in sluimerstand';

  @override
  String get liveViewWakesHelp =>
      'Deze computer slaapt. Door de liveweergave te openen wordt hij wakker; na een tijdje zonder gebruik gaat hij weer slapen.';

  @override
  String get wakeAndWatch => 'Wakker maken en live bekijken';

  @override
  String get chatGptPlan => 'ChatGPT-abonnement';

  @override
  String get continueWithChatGpt => 'Doorgaan met ChatGPT';

  @override
  String get chatGptConnectHelp =>
      'Laat je bots draaien op je ChatGPT-abonnement in plaats van een API-sleutel. Hun modelaanroepen tellen mee voor de limieten van je abonnement, en alleen jij kunt het gebruiken.';

  @override
  String get chatGptDesktopOnly =>
      'Om je ChatGPT-abonnement te koppelen, open je de desktop-app of voer je “casama credential chatgpt” uit in de CLI.';

  @override
  String get chatGptWaiting =>
      'Rond het inloggen met ChatGPT af in je browser…';

  @override
  String chatGptConnected(String account) {
    return 'Je ChatGPT-abonnement is gekoppeld ($account).';
  }

  @override
  String get chatGptPlanUsageOff =>
      'Je bent ingelogd, maar abonnementsgebruik was niet toegestaan. Koppel opnieuw en sta het toe, of voeg een API-sleutel toe.';

  @override
  String get orAddApiKey => 'Of voeg een API-sleutel toe';

  @override
  String get planOnlyYou => 'Alleen jij kunt het gebruiken';

  @override
  String get planOtherMember => 'Abonnement van een ander lid';

  @override
  String get planConnected => 'Gekoppeld';

  @override
  String get planUsageOff => 'Gebruik van abonnement uit';

  @override
  String get planNeedsReconnect => 'Opnieuw inloggen';

  @override
  String get useNextModelAtLimit =>
      'Volgende model van de bot gebruiken bij de limiet van mijn abonnement';

  @override
  String get useNextModelAtLimitHelp =>
      'Uit: een uitvoering stopt wanneer je ChatGPT-limiet is bereikt. Aan: de bot gaat verder op zijn volgende model, wat geld kan kosten.';

  @override
  String get manageUsage => 'Gebruik beheren';

  @override
  String get removeKey => 'Verwijderen';

  @override
  String removeKeyConfirm(String label) {
    return '$label verwijderen? Bots die deze sleutel gebruiken stoppen met werken totdat je ze een andere sleutel geeft.';
  }

  @override
  String get removeKeyChatGptNote => 'Je ChatGPT-login wordt ook ingetrokken.';

  @override
  String modelFallbackNotice(String message) {
    return 'Overgeschakeld naar het volgende model: $message';
  }

  @override
  String get twoStepSignIn => 'Inloggen in twee stappen';

  @override
  String get twoStepHelp =>
      'Vraag om een code uit een authenticator-app telkens wanneer je inlogt.';

  @override
  String get signInWithPasskey => 'Inloggen met een passkey';

  @override
  String get account => 'Account';

  @override
  String get accountRow => 'E-mailadres, wachtwoord en overal uitloggen';

  @override
  String get forgotPassword => 'Wachtwoord vergeten?';

  @override
  String get newPassword => 'Nieuw wachtwoord';

  @override
  String get newPasswordAgain => 'Nieuw wachtwoord herhalen';

  @override
  String get passwordsDontMatch => 'De wachtwoorden komen niet overeen';

  @override
  String get newPasswordTitle => 'Kies een nieuw wachtwoord';

  @override
  String get newPasswordBody =>
      'Je bent ingelogd. Kies een nieuw wachtwoord om met je e-mailadres in te loggen.';

  @override
  String get savePassword => 'Wachtwoord opslaan';

  @override
  String get passwordSaved => 'Wachtwoord opgeslagen.';

  @override
  String get passwordTitle => 'Wachtwoord';

  @override
  String get passwordRow =>
      'Het wachtwoord instellen of wijzigen om met je e-mailadres in te loggen';

  @override
  String get passwordHelp =>
      'Gebruik minimaal 6 tekens. Je kunt nog steeds inloggen met Google, Apple, een passkey of een e-maillink.';

  @override
  String passwordCodeSent(String email) {
    return 'Om je account veilig te houden, vul je de code in die we zojuist naar $email hebben gemaild.';
  }

  @override
  String get changeEmailTitle => 'E-mailadres wijzigen';

  @override
  String get changeEmailHelp =>
      'We sturen een bevestigingslink naar je huidige adres en naar het nieuwe. De wijziging gaat in zodra beide zijn bevestigd.';

  @override
  String get newEmail => 'Nieuw e-mailadres';

  @override
  String get changeEmailSend => 'Bevestiging versturen';

  @override
  String get changeEmailRow => 'Het e-mailadres wijzigen waarmee je inlogt';

  @override
  String changeEmailSent(String email) {
    return 'Controleer beide inboxen. $email wordt je e-mailadres zodra beide links zijn bevestigd.';
  }

  @override
  String changeEmailPending(String email) {
    return 'Wacht op bevestiging: $email';
  }

  @override
  String get signOutEverywhere => 'Overal uitloggen';

  @override
  String get signOutEverywhereHelp =>
      'Elke telefoon, computer en browser, inclusief deze';

  @override
  String get signOutEverywhereConfirm =>
      'Op elk apparaat uitloggen, inclusief dit apparaat? Gebruik dit als je een apparaat kwijt bent of denkt dat iemand anders is ingelogd.';

  @override
  String get passkeySuggestTitle => 'Volgende keer sneller inloggen?';

  @override
  String get passkeySuggestBody =>
      'Voeg een passkey toe en log in met Face ID, een vingerafdruk of je schermvergrendeling. Geen wachtwoord of e-mail nodig.';

  @override
  String get passkeys => 'Passkeys';

  @override
  String get passkeysRow =>
      'Inloggen met Face ID, een vingerafdruk of je schermvergrendeling';

  @override
  String get passkeysHelp =>
      'Met een passkey log je in met Face ID, een vingerafdruk of je schermvergrendeling, zonder wachtwoord of e-mail. Elke telefoon, computer of wachtwoordmanager bewaart een eigen passkey.';

  @override
  String get passkeyAdd => 'Passkey toevoegen';

  @override
  String get passkeyAddAnother => 'Nog een passkey toevoegen';

  @override
  String get passkeyAdded =>
      'Passkey toegevoegd. Log er de volgende keer mee in.';

  @override
  String get passkeyRename => 'Hernoemen';

  @override
  String get passkeyRenameTitle => 'Passkey hernoemen';

  @override
  String get passkeyNameLabel => 'Naam';

  @override
  String get passkeyRemove => 'Verwijderen';

  @override
  String passkeyRemoveConfirm(String name) {
    return '“$name” verwijderen? Je kunt er niet meer mee inloggen.';
  }

  @override
  String passkeyAddedWhen(String when) {
    return 'Toegevoegd: $when';
  }

  @override
  String passkeyLastUsed(String when) {
    return 'Laatst gebruikt: $when';
  }

  @override
  String get twoStepSetUp => 'Authenticator-app instellen';

  @override
  String get twoStepAddAnother => 'Nog een authenticator toevoegen';

  @override
  String get twoStepScan =>
      'Scan deze code met een authenticator-app (zoals 1Password, Google Authenticator of Authy), of typ de instelsleutel in en vul daarna de 6-cijferige code in.';

  @override
  String get twoStepKey => 'Instelsleutel';

  @override
  String get twoStepCode => '6-cijferige code';

  @override
  String get twoStepVerify => 'Verifiëren';

  @override
  String get twoStepNowOn => 'Inloggen in twee stappen staat aan.';

  @override
  String get twoStepAuthenticators => 'Authenticator-apps';

  @override
  String get twoStepRename => 'Hernoemen';

  @override
  String get twoStepRenameTitle => 'Authenticator hernoemen';

  @override
  String get twoStepNameLabel => 'Naam';

  @override
  String get twoStepNameHint => 'Bijvoorbeeld: Werktelefoon';

  @override
  String get twoStepRemove => 'Verwijderen';

  @override
  String get twoStepRemoveConfirm =>
      'Deze authenticator-app verwijderen? Als dit je enige is, log je voortaan alleen in met je wachtwoord.';

  @override
  String get twoStepPromptTitle => 'Vul je code in';

  @override
  String get twoStepPromptBody =>
      'Open je authenticator-app en vul de 6-cijferige code in om het inloggen af te ronden.';

  @override
  String get twoStepPromptAccount => 'Inloggen als';

  @override
  String get casamaCloudName => 'Casama Cloud';

  @override
  String get newPasswordFor => 'Nieuw wachtwoord voor';

  @override
  String get connectAiAppAccount => 'Dit krijgt toegang tot';

  @override
  String joinAsAccount(String email, String server) {
    return 'Je meldt je aan als $email op $server.';
  }

  @override
  String get requireTwoStep =>
      'Inloggen in twee stappen verplichten voor eigenaren en beheerders';

  @override
  String get requireTwoStepHelp =>
      'Eigenaren en beheerders moeten het gebruiken. Zet eerst die van jou aan.';

  @override
  String get twoStepNeededForAdmin =>
      'Deze werkruimte vereist inloggen in twee stappen voor eigenaren en beheerders. Stel het in, of log opnieuw in met je code, om beheerinstellingen te gebruiken.';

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
  String get suspendWorkspace => 'Schorsen';

  @override
  String get unsuspendWorkspace => 'Schorsing opheffen';

  @override
  String get suspendReason => 'Reden';

  @override
  String get suspendWorkspaceHelp =>
      'De computers stoppen en de bots draaien niet meer. Er wordt niets verwijderd en je kunt de schorsing op elk moment opheffen.';

  @override
  String workspaceSuspended(String reason) {
    return 'Geschorst: $reason';
  }

  @override
  String get workspaceSuspendedBanner =>
      'Deze werkruimte is geschorst, dus bots kunnen niet draaien en computers kunnen niet starten. Neem contact op met de beheerder van deze server.';

  @override
  String get workspaceSuspendedBannerCloud =>
      'Deze werkruimte is geschorst wegens overtreding van Casama\'s gebruiksvoorwaarden. Bots kunnen niet draaien en computers kunnen niet starten, maar er wordt niets verwijderd.';

  @override
  String get suspendNotifyOwners => 'Eigenaren van de werkruimte e-mailen';

  @override
  String get suspendNotifyOwnersHelp =>
      'Ze horen dat de werkruimte is geschorst en hoe ze support kunnen bereiken. De reden blijft intern.';

  @override
  String get abuseKind_mining_pool => 'Cryptomining geblokkeerd';

  @override
  String get abuseKind_blocked_port => 'Mailpoort geblokkeerd';

  @override
  String get abuseKind_egress_flood => 'Verkeerspiek';

  @override
  String get abuseKind_signup_blocked => 'Aanmelding geweigerd';

  @override
  String get abuseKind_email_link_blocked => 'Inlogmail geweigerd';

  @override
  String get abuseKind_suspended => 'Werkruimte geschorst';

  @override
  String get abuseKind_unsuspended => 'Schorsing opgeheven';

  @override
  String get kindLocalMcp => 'Op een computer';

  @override
  String get capMcp => 'Lokale tools (MCP)';

  @override
  String get localMcpServers => 'Lokale tools (MCP)';

  @override
  String get localMcpHelp =>
      'MCP-servers op deze computer of je netwerk die je bots kunnen gebruiken, zoals T3 Code, Claude Code, Codex of ontwerpapps. Hun tokens en logins blijven op deze computer.';

  @override
  String get localMcpAdd => 'Lokale MCP-server toevoegen';

  @override
  String get localMcpEmpty => 'Nog geen lokale MCP-servers.';

  @override
  String get localMcpName => 'Naam';

  @override
  String get localMcpStdio => 'Een opdracht';

  @override
  String get localMcpLoopback => 'Een adres';

  @override
  String get localMcpCommand => 'Opdracht';

  @override
  String get localMcpCommandHint => 'npx -y @example/mcp-server';

  @override
  String get localMcpUrl => 'Adres';

  @override
  String get localMcpFolder => 'Werkmap (optioneel)';

  @override
  String get localMcpEnv =>
      'Omgeving (één KEY=value per regel, blijft op deze computer)';

  @override
  String get localMcpNeedsCapability =>
      'Zet Lokale tools (MCP) hierboven aan zodat bots deze kunnen gebruiken.';

  @override
  String get localMcpBadUrl =>
      'Gebruik een http://-adres op deze computer of je eigen netwerk, zoals http://127.0.0.1:3845/mcp, of een https://-adres.';

  @override
  String get localMcpBadFolder =>
      'Kies een map binnen een van de gedeelde mappen.';

  @override
  String get codingAgents => 'Coding agents';

  @override
  String get codingAgentsHelp =>
      'Bots kunnen codeertaken overdragen aan deze agents op deze computer. Ze gebruiken je eigen logins en werken in de mappen die je deelt.';

  @override
  String codingAgentsFound(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString coding agents gevonden',
      one: '1 coding agent gevonden',
      zero: 'Geen coding agents gevonden',
    );
    return '$_temp0';
  }

  @override
  String get localMcpNotSaved =>
      'Deze server is nog niet in de werkruimte opgeslagen. Verwijder hem en voeg hem opnieuw toe.';

  @override
  String get localMcpSignInKind => 'Login';

  @override
  String get localMcpAuthNone => 'Geen';

  @override
  String get localMcpAuthToken => 'Token';

  @override
  String get localMcpAuthHeader => 'Header';

  @override
  String get localMcpAuthOAuth => 'Browser';

  @override
  String get localMcpToken => 'Token (blijft op deze computer)';

  @override
  String get localMcpHeaderName => 'Headernaam';

  @override
  String get localMcpHeaderValue => 'Headerwaarde (blijft op deze computer)';

  @override
  String get localMcpOAuthHelp =>
      'Casama opent je browser zodat je kunt inloggen bij deze server. De login blijft op deze computer.';

  @override
  String get localMcpNetworkWarning =>
      'Deze server staat niet op deze computer. Bots die deze computer mogen gebruiken kunnen hem bereiken.';

  @override
  String get localMcpSignIn => 'Inloggen';

  @override
  String get localMcpNeedsSignIn => 'Login nodig';

  @override
  String get localMcpEdit => 'Lokale MCP-server bewerken';

  @override
  String get localMcpImport => 'Toevoegen uit andere apps';

  @override
  String get localMcpImportHelp =>
      'MCP-servers die al zijn ingesteld in T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex of Windsurf op deze computer.';

  @override
  String get localMcpImportNone =>
      'Geen MCP-servers gevonden in andere apps op deze computer.';

  @override
  String get localMcpImportAdded => 'Al toegevoegd';

  @override
  String get localMcpImportRemote =>
      'Op het internet, dus meestal toegevoegd onder Koppelingen. Voeg hem hier alleen toe als alleen deze computer hem kan bereiken.';

  @override
  String get mcpQuestionDecline => 'Weigeren';

  @override
  String get mcpQuestionSend => 'Versturen';

  @override
  String get cardMcpQuestion => 'Vraag';

  @override
  String get cardMcpSignIn => 'Login';

  @override
  String get mcpSignInHereHelp =>
      'Log in zodat je bots het weer kunnen gebruiken.';

  @override
  String localMcpSignedIn(String name) {
    return 'Ingelogd bij $name';
  }

  @override
  String localMcpImportFrom(String source) {
    return 'Uit $source';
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
      other: '$nString servers toevoegen',
      one: '1 server toevoegen',
      zero: 'Toevoegen',
    );
    return '$_temp0';
  }

  @override
  String localMcpMissingValue(String name) {
    return '$name (blijft op deze computer)';
  }

  @override
  String mcpSignInTitle(String name) {
    return '$name vraagt je om in te loggen';
  }

  @override
  String mcpSignInElsewhereHelp(String device) {
    return 'Open Casama op $device en log daar in.';
  }

  @override
  String get mcpSignInElsewhereUnknownHelp =>
      'Open Casama op de computer waar deze tool draait en log daar in.';

  @override
  String mcpQuestionTitle(String connection) {
    return '$connection vraagt';
  }

  @override
  String mcpQuestionAnswered(String connection) {
    return 'Beantwoord: $connection';
  }

  @override
  String mcpQuestionDeclined(String connection) {
    return 'Vraag van $connection geweigerd';
  }

  @override
  String mcpQuestionClosed(String connection) {
    return 'Vraag van $connection gesloten';
  }

  @override
  String get codingAgentsNone =>
      'Geen coding agents gevonden. Installeer Claude Code, Codex of de command-line agent van Cursor om ze codeertaken te geven.';

  @override
  String get codingAgentsNeedShell =>
      'Coding agents draaien als opdrachten, dus Opdrachten uitvoeren moet aan staan.';

  @override
  String get allowCommands => 'Aanzetten';

  @override
  String get codingAgentAllow => 'Toestaan';

  @override
  String get codingAgentAllowed => 'Toegestaan';

  @override
  String get codingAgentsAllowHelp =>
      'Een agent waar Toestaan bij staat is nog niet op deze computer uitgevoerd. Sta hem één keer toe, dan kunnen bots er taken aan overdragen.';

  @override
  String get ownAgentsAdd => 'Zelf toevoegen';

  @override
  String get ownAgentYours => 'Van jou';

  @override
  String get ownAgentNotFound => 'Niet gevonden op deze computer';

  @override
  String get ownAgentsHelp =>
      'Je eigen agents draaien alleen op deze computer, in chats die namens jou handelen. Niemand anders in de werkruimte kan ze zien of wijzigen.';

  @override
  String get ownAgentFormTitle => 'Eigen agent toevoegen';

  @override
  String get ownAgentEditTitle => 'Je agent bewerken';

  @override
  String get ownAgentName => 'Naam';

  @override
  String get ownAgentBin => 'Opdrachtnaam';

  @override
  String get ownAgentCommand => 'Opdracht';

  @override
  String ownAgentCommandHelp(String task, String folder, String result_file) {
    return 'Zet $task op de plek van de taak; Casama plaatst er aanhalingstekens omheen. Elke opdracht erin begint met de opdrachtnaam. Je kunt ook $folder gebruiken, en $result_file wanneer de agent het antwoord naar een bestand schrijft.';
  }

  @override
  String get ownAgentResult => 'Antwoord lezen';

  @override
  String get ownAgentResultTail => 'Het einde van de uitvoer';

  @override
  String get ownAgentResultJson => 'Een JSON-regel met een result-veld';

  @override
  String get ownAgentResultStream => 'Een stroom van JSON-regels';

  @override
  String get ownAgentResultField => 'Een JSON-veld';

  @override
  String get ownAgentResultFile => 'Geschreven naar een bestand';

  @override
  String get ownAgentResultFieldName => 'Veldnaam';

  @override
  String get ownAgentTimeLimit => 'Tijdlimiet (minuten)';

  @override
  String get ownAgentTest => 'Testen';

  @override
  String get ownAgentTestHelp =>
      'Test vraagt om op deze computer alleen het woord pong te antwoorden en toont wat er is afgedrukt.';

  @override
  String ownAgentTestPassed(String reply) {
    return 'Antwoord: $reply';
  }

  @override
  String ownAgentTestFailed(int code) {
    return 'Antwoordde niet zoals verwacht (exit $code).';
  }

  @override
  String get ownAgentTestTimedOut => 'Niet op tijd afgerond.';

  @override
  String ownAgentBadCommand(String task) {
    return 'Vul een naam, een opdrachtnaam en een opdracht met $task in.';
  }

  @override
  String get board => 'Bord';

  @override
  String get newTicket => 'Nieuw ticket';

  @override
  String get newTicketSubtitle =>
      'Een taak voor een van je bots, bijgehouden op het bord.';

  @override
  String get allProjects => 'Alle projecten';

  @override
  String get manageProjects => 'Projecten beheren';

  @override
  String get filterByProject => 'Filteren op project';

  @override
  String get moveTo => 'Verplaatsen naar';

  @override
  String get noMatchingTickets => 'Geen overeenkomende tickets';

  @override
  String get noMatchingTicketsHelp => 'Geen tickets voldoen aan deze filters.';

  @override
  String get clearFilters => 'Filters wissen';

  @override
  String get ticketTitle => 'Titel';

  @override
  String get ticketDetails => 'Details';

  @override
  String get taskInReview => 'In beoordeling';

  @override
  String get priority => 'Prioriteit';

  @override
  String get priorityUrgent => 'Urgent';

  @override
  String get priorityHigh => 'Hoog';

  @override
  String get priorityMedium => 'Normaal';

  @override
  String get priorityLow => 'Laag';

  @override
  String get priorityNone => 'Geen prioriteit';

  @override
  String get filterAll => 'Alles';

  @override
  String get filterMine => 'Van mij';

  @override
  String get filterBots => 'Bots';

  @override
  String get assignee => 'Toegewezen aan';

  @override
  String get unassigned => 'Niet toegewezen';

  @override
  String get assignToMe => 'Ik';

  @override
  String get reviewRequired => 'Beoordeling vereist';

  @override
  String get reviewRequiredHelp =>
      'De bot rondt af in beoordeling in plaats van klaar.';

  @override
  String get comments => 'Opmerkingen';

  @override
  String get addComment => 'Opmerking toevoegen';

  @override
  String get sendComment => 'Versturen';

  @override
  String get openThread => 'Thread van de bot openen';

  @override
  String get deleteTicket => 'Ticket verwijderen';

  @override
  String get ticketResult => 'Resultaat';

  @override
  String get noCommentsYet =>
      'Nog geen opmerkingen. Laat een notitie achter voor de bot of je team.';

  @override
  String get noTickets => 'Geef je bots iets te doen';

  @override
  String get noTicketsHelp =>
      'Geef één taak uit handen, of een heel doel. Je kunt vanaf hier meekijken hoe het vordert.';

  @override
  String get tasksStartTicket => 'Ticket toevoegen';

  @override
  String get tasksStartTicketHelp =>
      'Eén taak. Wijs hem toe aan een bot en hij start.';

  @override
  String get tasksStartProject => 'Project starten';

  @override
  String get tasksStartProjectHelp =>
      'Een groter doel. Een bot plant het als tickets en wacht op je akkoord.';

  @override
  String get tasksExamples => 'Of begin met een van deze';

  @override
  String get tasksExampleResearch => 'Onderzoek mijn top drie concurrenten';

  @override
  String get tasksExampleDraft =>
      'Schrijf een concept voor een lanceringsbericht';

  @override
  String get tasksExampleTidy => 'Ruim mijn bestanden op';

  @override
  String get ticketStatus => 'Status';

  @override
  String get spaces => 'Werkruimtes';

  @override
  String get newWorkspace => 'Nieuwe werkruimte';

  @override
  String get newWorkspaceSubtitle =>
      'Een eigen plek voor een team, met eigen bots, chats en mensen.';

  @override
  String get joinWorkspaceHelp =>
      'Plak de uitnodigingslink die iemand je stuurde.';

  @override
  String get inviteLinkField => 'Uitnodigingslink';

  @override
  String get workspaceIcon => 'Pictogram';

  @override
  String get workspaceColor => 'Kleur';

  @override
  String get workspaceSettings => 'Werkruimte-instellingen';

  @override
  String get workspaceSettingsHelp =>
      'Naam, pictogram, kleur en uitnodigingslinks';

  @override
  String get inviteLinks => 'Uitnodigingslinks';

  @override
  String get inviteLinksHelp =>
      'Iedereen met een link kan na het inloggen meedoen, totdat de link verloopt, op is of je hem intrekt.';

  @override
  String get createInviteLink => 'Link aanmaken';

  @override
  String get linkExpires => 'Verloopt';

  @override
  String get linkNever => 'Nooit';

  @override
  String linkDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Over $daysString dagen',
      one: 'Over 1 dag',
    );
    return '$_temp0';
  }

  @override
  String get linkMaxUses => 'Aantal keer';

  @override
  String get linkUnlimited => 'Onbeperkt';

  @override
  String linkUses(String uses) {
    return '$uses gebruikt';
  }

  @override
  String get linkRevoked => 'Ingetrokken';

  @override
  String get revokeLink => 'Intrekken';

  @override
  String get linkCopied => 'Uitnodigingslink gekopieerd.';

  @override
  String get inviteRole => 'Rol';

  @override
  String get shareLinkLabel => 'Delen';

  @override
  String get botFolder => 'Map';

  @override
  String get noFolder => 'Geen map';

  @override
  String get newFolder => 'Nieuwe map…';

  @override
  String get folderName => 'Mapnaam';

  @override
  String get archiveBot => 'Bot archiveren';

  @override
  String archiveBotTitle(String name) {
    return '$name archiveren?';
  }

  @override
  String get archiveBotBody =>
      'De bot verdwijnt uit de zijbalk en stopt met draaien. Chats en geschiedenis blijven bewaard en je kunt hem terughalen via Gearchiveerde bots.';

  @override
  String get archive => 'Archiveren';

  @override
  String get archivedBots => 'Gearchiveerde bots';

  @override
  String get unarchive => 'Terughalen';

  @override
  String botArchived(String name) {
    return '$name gearchiveerd.';
  }

  @override
  String get deleteBot => 'Bot verwijderen';

  @override
  String deleteBotTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String deleteBotBody(String name) {
    return 'Elke chat met $name wordt voorgoed verwijderd, inclusief berichten, foto\'s en bestanden, en $name stopt met draaien en verdwijnt uit de zijbalk. Groepschats en gebruiksgegevens blijven bewaard. Instellingen en geheugen verhuizen naar Gearchiveerde bots.';
  }

  @override
  String botDeleted(String name) {
    return '$name verwijderd.';
  }

  @override
  String get settingsHistory => 'Instellingengeschiedenis';

  @override
  String get settingsHistoryHelp =>
      'Elke wijziging aan de instellingen van deze bot, en wie deze deed';

  @override
  String get noHistory => 'Nog geen wijzigingen.';

  @override
  String get restoreSettings => 'Deze instellingen herstellen';

  @override
  String restoreSettingsBody(String fields) {
    return '$fields terugzetten zoals ze waren vóór deze wijziging? De huidige instellingen blijven in de geschiedenis.';
  }

  @override
  String changedByBot(String name) {
    return 'Gewijzigd door $name';
  }

  @override
  String get changedByPerson => 'Gewijzigd door een persoon';

  @override
  String get changedBySystem => 'Gewijzigd door Casama';

  @override
  String get fieldName => 'naam';

  @override
  String get fieldInstructions => 'instructies';

  @override
  String get fieldModel => 'model';

  @override
  String get fieldAutonomy => 'autonomie';

  @override
  String get fieldBudget => 'budget';

  @override
  String get fieldComputer => 'computer';

  @override
  String get fieldArchived => 'gearchiveerd';

  @override
  String secretRequestTitle(String bot, String service) {
    return '$bot heeft een $service-sleutel nodig';
  }

  @override
  String secretRequestHosts(String hosts) {
    return 'Alleen voor $hosts';
  }

  @override
  String get secretRequestHelp =>
      'Gaat rechtstreeks naar de kluis. De bot ziet hem nooit.';

  @override
  String secretSaved(String name) {
    return '$name opgeslagen';
  }

  @override
  String get secretDeclined => 'Geweigerd';

  @override
  String secretWhat(String service) {
    return '$service-sleutel';
  }

  @override
  String totpWhat(String service) {
    return 'Inlogcode voor $service';
  }

  @override
  String takeoverHandedBackLine(String what) {
    return 'Teruggegeven: $what';
  }

  @override
  String takeoverLoginSharedLine(String host) {
    return 'Je login gedeeld voor $host';
  }

  @override
  String get shareLogin => 'Login delen';

  @override
  String get shareLoginUsername => 'E-mailadres of gebruikersnaam';

  @override
  String get shareLoginPassword => 'Wachtwoord';

  @override
  String get shareLoginRemember => 'Onthouden voor volgende keer';

  @override
  String shareLoginHelp(String host, String bot) {
    return 'Alleen gebruikt op $host. $bot ziet je wachtwoord nooit.';
  }

  @override
  String get shareLoginSave => 'Opslaan en inloggen';

  @override
  String loginRequestTitle(String bot, String host) {
    return '$bot heeft je nodig om in te loggen bij $host';
  }

  @override
  String get signInOnPage => 'Inloggen op pagina';

  @override
  String loginOnPageLine(String host) {
    return 'Inloggen bij $host op de pagina';
  }

  @override
  String get loginOnPageHelp =>
      'Log in op de pagina en tik daarna op Teruggeven.';

  @override
  String get back => 'Terug';

  @override
  String deviceAccessNotShared(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Niet gedeeld: je agenda',
      'reminders': 'Niet gedeeld: je herinneringen',
      'contacts': 'Niet gedeeld: je contacten',
      'places': 'Niet gedeeld: je plekken',
      'photos': 'Niet gedeeld: je foto\'s',
      'health': 'Niet gedeeld: je gezondheidsgegevens',
      'notifications': 'Niet gedeeld: je meldingen',
      'activity': 'Niet gedeeld: je computeractiviteit',
      'browserTab': 'Niet gedeeld: je huidige browsertabblad',
      'browserHistory': 'Niet gedeeld: je browsergeschiedenis en bladwijzers',
      'alarm': 'Niet gedeeld: je wekkers',
      'home': 'Niet gedeeld: je Woning-accessoires',
      'other': 'Niet gedeeld: je apparaatgegevens',
    });
    return '$_temp0';
  }

  @override
  String get decline => 'Weigeren';

  @override
  String get signInCode => 'Inlogcode';

  @override
  String get secretKindValue => 'Sleutel of wachtwoord';

  @override
  String get totpSeedLabel =>
      'Instelsleutel, otpauth://-link of de code die je nu ziet';

  @override
  String get totpSeedHelp =>
      'Met een instelsleutel uit de tweestapsinstelling van de site kan de bot elke volgende code aanmaken (de bot ziet de sleutel nooit). Of typ de code die je nu ziet: die gaat rechtstreeks naar de bot.';

  @override
  String get scanQrCode => 'QR-code scannen';

  @override
  String totpRequestTitle(String bot, String service) {
    return '$bot heeft een inlogcode voor $service nodig';
  }

  @override
  String get search => 'Zoeken';

  @override
  String get searchHint =>
      'Zoek chats, herinneringen, skills, tickets en bestanden';

  @override
  String get searchEmptyPrompt => 'Typ minstens 2 tekens.';

  @override
  String searchNoResults(String query) {
    return 'Niets gevonden voor “$query”.';
  }

  @override
  String get searchMessages => 'Berichten';

  @override
  String get searchChats => 'Chats';

  @override
  String get searchTickets => 'Tickets';

  @override
  String get searchFiles => 'Bestanden';

  @override
  String get searchFilesAsleep =>
      'Bestanden op slapende computers worden niet doorzocht. Start een computer om zijn bestanden mee te nemen.';

  @override
  String get searchSearching => 'Zoeken…';

  @override
  String get searchJumpHint => 'Zoeken of ga naar…';

  @override
  String get searchRecent => 'Recent';

  @override
  String get searchClearRecent => 'Wissen';

  @override
  String get searchRemoveRecent => 'Verwijderen uit recente zoekopdrachten';

  @override
  String get searchJumpBackIn => 'Direct verdergaan';

  @override
  String get searchNeedsYou => 'Wacht op jou';

  @override
  String searchWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items wachten op jou',
      one: '1 item wacht op jou',
    );
    return '$_temp0';
  }

  @override
  String get searchGoTo => 'Ga naar';

  @override
  String get searchTopHits => 'Beste resultaten';

  @override
  String get searchScopeAll => 'Alles';

  @override
  String get searchMemories => 'Herinneringen';

  @override
  String get searchKeepTyping =>
      'Typ door om berichten, herinneringen en bestanden te doorzoeken.';

  @override
  String searchAskBot(String bot, String query) {
    return 'Vraag $bot over “$query”';
  }

  @override
  String get searchAskBotHelp => 'Start een nieuwe chat met deze vraag';

  @override
  String get searchKeysHint =>
      '↑ ↓ om te kiezen   ↵ om te openen   esc om te sluiten';

  @override
  String get searchClear => 'Zoekopdracht wissen';

  @override
  String get installFor => 'Installeren voor';

  @override
  String get wholeWorkspace => 'De hele werkruimte';

  @override
  String get skillCatalog => 'Skillcatalogus';

  @override
  String get searchSkills => 'Skills zoeken';

  @override
  String get all => 'Alles';

  @override
  String skillFiles(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bestanden',
      one: '1 bestand',
    );
    return '$_temp0';
  }

  @override
  String get install => 'Installeren';

  @override
  String skillInstalled(String name) {
    return '$name geïnstalleerd.';
  }

  @override
  String get noResults => 'Geen resultaten.';

  @override
  String get importFromGitHub => 'Importeren vanaf GitHub';

  @override
  String get importFromGitHubHelp =>
      'Plak een link naar een map met een SKILL.md. Je ziet elk bestand voordat er iets wordt geïnstalleerd. Privérepository\'s gebruiken een GITHUB_TOKEN-geheim dat is toegestaan voor api.github.com.';

  @override
  String get preview => 'Voorbeeld';

  @override
  String get skillScriptsNote =>
      'Scripts in een skill draaien alleen op de computer van een bot, nooit op de server.';

  @override
  String get binaryFile => '(binair bestand)';

  @override
  String skillUpdate(String name) {
    return '$name bijwerken';
  }

  @override
  String get checkingForUpdates => 'Controleren op updates…';

  @override
  String get skillUpToDate => 'Al helemaal bijgewerkt.';

  @override
  String get update => 'Bijwerken';

  @override
  String get filesAdded => 'Toegevoegd';

  @override
  String get filesChanged => 'Gewijzigd';

  @override
  String get filesRemoved => 'Verwijderd';

  @override
  String get fromCatalog => 'Uit de catalogus';

  @override
  String get savedByBot => 'Opgeslagen door een bot';

  @override
  String get checkForUpdates => 'Controleren op updates';

  @override
  String get attachSkill => 'Skill koppelen';

  @override
  String get rerunSetup => 'Configuratie opnieuw uitvoeren';

  @override
  String get rerunSetupHelp =>
      'Beantwoord de configuratievragen opnieuw en bekijk een nieuw voorstel';

  @override
  String get trace => 'Trace';

  @override
  String get openTrace => 'Trace openen';

  @override
  String get editMessage => 'Bewerken';

  @override
  String get editMessageHelp =>
      'Versturen voert het gesprek vanaf hier opnieuw uit. De oorspronkelijke versie blijft; wissel met de pijltjes.';

  @override
  String get previousVersion => 'Vorige versie';

  @override
  String get nextVersion => 'Volgende versie';

  @override
  String get quietHours => 'Stille uren';

  @override
  String get quietHoursHelp =>
      'Meldingen wachten totdat de stille uren voorbij zijn; je Inbox vult zich nog wel. Goedkeuringen voor een chat waarin je zit komen ook nog binnen.';

  @override
  String quietHoursRange(String start, String end) {
    return '$start tot $end';
  }

  @override
  String get off => 'Uit';

  @override
  String get botNotifications => 'Meldingen van deze bot';

  @override
  String get botNotificationsHelp => 'Of deze bot je stille uren volgt';

  @override
  String get botMayCall => 'Mag mij bellen';

  @override
  String get botMayCallHelp =>
      'Deze bot kan je bellen als iets een belletje waard is. Uit: de bot stuurt in plaats daarvan een melding.';

  @override
  String get quietDefault => 'Mijn stille uren volgen';

  @override
  String get quietAlways => 'Mij altijd een melding sturen';

  @override
  String get quietCustom => 'Eigen stille uren';

  @override
  String get from => 'Van';

  @override
  String get until => 'Tot';

  @override
  String get shareAsTemplate => 'Delen als sjabloon';

  @override
  String get shareAsTemplateRow =>
      'Een bestand of link met instructies, skills en routines';

  @override
  String get shareAsTemplateHelp =>
      'Bevat instructies, skills, routines en de services die de bot gebruikt. Nooit sleutels of geheimen.';

  @override
  String get copyLink => 'Link kopiëren';

  @override
  String get includeMemories => 'Herinneringen meenemen';

  @override
  String get includeMemoriesHelp =>
      'Wat de bot over jou heeft geleerd. Deel voorzichtig.';

  @override
  String get saveAsFile => 'Opslaan als bestand';

  @override
  String get notABotTemplate => 'Dat bestand is geen Casama-botsjabloon.';

  @override
  String get importBot => 'Bot importeren';

  @override
  String botImported(String name) {
    return '$name staat klaar.';
  }

  @override
  String botImportedConnect(String name, String services) {
    return '$name staat klaar. Koppel $services bij Integraties zodat de bot ze kan gebruiken.';
  }

  @override
  String get whatComesWithIt => 'Wat erbij zit';

  @override
  String get connectAfterImport => 'Koppelen na importeren';

  @override
  String get importRoutines => 'Routines inplannen';

  @override
  String importMemories(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString herinneringen behouden',
      one: '1 herinnering behouden',
    );
    return '$_temp0';
  }

  @override
  String get startingRoutine => 'Routine starten…';

  @override
  String get offlineSaved => 'Offline. Opgeslagen berichten worden getoond.';

  @override
  String get loadEarlierMessages => 'Eerdere berichten';

  @override
  String get chatLoadFailedTitle => 'Deze chat kon niet worden geladen';

  @override
  String get chatLoadFailedBody =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String get projects => 'Projecten';

  @override
  String get newProject => 'Nieuw project';

  @override
  String get noProjects => 'Nog geen projecten';

  @override
  String get projectsHelp =>
      'Een project houdt één stuk werk bij elkaar: de chat, het plan, taken, bestanden en alles wat ervoor gemaakt is. Werk er samen met een bot aan, of laat de bot het plannen en er zelfstandig aan werken.';

  @override
  String get newProjectHelp =>
      'Houdt één stuk werk bij elkaar: de chat, het plan, taken, bestanden en alles wat ervoor gemaakt is.';

  @override
  String get startPlanning => 'Begin met plannen';

  @override
  String get projectTitle => 'Titel';

  @override
  String get projectGoal => 'Doel';

  @override
  String get projectDoneWhen => 'Klaar wanneer';

  @override
  String get projectLead => 'Hoofdbot';

  @override
  String get projectBudget => 'Budget';

  @override
  String get projectGoalHint =>
      'Wat moet er aan het eind bestaan? Een landingspagina live op mijn domein…';

  @override
  String get projectDoneHint => 'Optioneel. Hoe je weet dat het af is';

  @override
  String get projectBudgetHint => 'Optioneel. Het werk pauzeert als dit op is';

  @override
  String get projectThread => 'Projectchat';

  @override
  String get approvePlan => 'Plan goedkeuren';

  @override
  String get pause => 'Pauzeren';

  @override
  String get resume => 'Hervatten';

  @override
  String get milestones => 'Mijlpalen';

  @override
  String get needsSignoff => 'heeft je goedkeuring nodig';

  @override
  String get signOff => 'Goedkeuren';

  @override
  String get projectPlan => 'Plan';

  @override
  String get tickets => 'Tickets';

  @override
  String get projectTimeline => 'Tijdlijn';

  @override
  String get projectPlanning => 'Plannen';

  @override
  String get projectActive => 'Actief';

  @override
  String get projectPaused => 'Gepauzeerd';

  @override
  String get projectBlocked => 'Geblokkeerd';

  @override
  String get projectDone => 'Klaar';

  @override
  String get projectCancelled => 'Geannuleerd';

  @override
  String get projectName => 'Naam';

  @override
  String get projectNameHint => 'Space Dodger, Voorjaarsnieuwsbrief…';

  @override
  String get createProject => 'Project aanmaken';

  @override
  String projectWorksAlone(String bot) {
    return 'Laat $bot er zelfstandig aan werken';
  }

  @override
  String get projectWorksAloneHelp =>
      'De bot stelt een plan op dat je kunt goedkeuren en werkt daarna in sessies tot het doel is bereikt. Er start niets voordat je goedkeurt.';

  @override
  String get projectWorksAloneOn =>
      'Werkt in sessies totdat het doel is bereikt.';

  @override
  String get projectWorksAloneOff =>
      'Jullie werken er samen aan in de bijbehorende chat.';

  @override
  String get projectMade => 'Gemaakt in dit project';

  @override
  String projectMadeEmpty(String bot) {
    return 'Nog niets. Wat $bot maakt in de chat van dit project verschijnt hier.';
  }

  @override
  String get projectSeeAll => 'Alles bekijken';

  @override
  String get projectTodos => 'Taken';

  @override
  String get projectFiles => 'Bestanden';

  @override
  String projectFilesHelp(String folder, String bot) {
    return '$folder op de computer van $bot';
  }

  @override
  String get projectMarkDone => 'Markeren als klaar';

  @override
  String get projectReopen => 'Heropenen';

  @override
  String get projectCover => 'Omslag';

  @override
  String get projectCoverNone => 'Geen';

  @override
  String projectCoverName(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'sailboat': 'Zeilboot',
      'mountain': 'Berg',
      'seedling': 'Zaailing',
      'compass': 'Kompas',
      'lantern': 'Lantaarn',
      'telescope': 'Telescoop',
      'map': 'Kaart',
      'chess': 'Schaken',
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
      other: '$countString items',
      one: '1 item',
      zero: 'Nog niets',
    );
    return '$_temp0';
  }

  @override
  String get creationProjectLabel => 'Project';

  @override
  String get creationMoveToProject => 'Verplaatsen naar project';

  @override
  String get creationNoProject => 'Geen project';

  @override
  String get makeProject => 'Maak hier een project van';

  @override
  String get makeProjectTitle => 'Van dit onderwerp een project maken';

  @override
  String makeProjectHelp(String bot) {
    return 'Wat $bot in dit onderwerp heeft gemaakt wordt onder het project bewaard, net als wat hierna wordt gemaakt.';
  }

  @override
  String get openProject => 'Project openen';

  @override
  String get theBot => 'de bot';

  @override
  String get forYou => 'Voor jou';

  @override
  String get inboxNeedsYou => 'Wacht op jou';

  @override
  String inboxNeedsYouCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Wacht op jou ($nString)';
  }

  @override
  String get inboxBriefs => 'Briefings';

  @override
  String get inboxUpdates => 'Updates';

  @override
  String get inboxEmptyHelp =>
      'Verzoeken, ochtendbriefings, meldingen en nieuwe pagina\'s van je bots verschijnen hier.';

  @override
  String get inboxNeedsYouEmpty => 'Niets wacht op jou op dit moment';

  @override
  String get inboxNeedsYouEmptyHelp =>
      'Wanneer een bot een beslissing of je hulp nodig heeft, of een idee heeft, verschijnt dat hier.';

  @override
  String get noBriefs => 'Nog geen ochtendbriefings';

  @override
  String botPublishedPage(String bot, String title) {
    return '$bot heeft $title gepubliceerd';
  }

  @override
  String get forYouEmpty => 'Op dit moment niets voor jou';

  @override
  String get forYouEmptyHelp =>
      'Zet tussentijdse berichten aan in de instellingen van een bot voor een ochtendbriefing en suggesties gedurende de dag.';

  @override
  String morningBriefFrom(String name) {
    return 'Ochtendbriefing van $name';
  }

  @override
  String get suggestions => 'Suggesties';

  @override
  String suggestedBy(String name) {
    return 'Voorgesteld door $name';
  }

  @override
  String get dismissSuggestion => 'Deze suggestie negeren?';

  @override
  String dismissSuggestionHelp(String bot) {
    return 'Kies of $bot dit nog eens mag voorstellen.';
  }

  @override
  String get justThisOnce => 'Alleen deze keer';

  @override
  String justThisOnceHelp(String bot) {
    return 'Nu verbergen. Als het later nog relevant is, stelt $bot het misschien opnieuw voor.';
  }

  @override
  String get dontSuggestAgain => 'Niet meer voorstellen';

  @override
  String dontSuggestAgainHelp(String bot) {
    return 'Voorgoed weg. $bot onthoudt dat je dit liever niet hebt.';
  }

  @override
  String wontSuggestAgain(String bot) {
    return 'Begrepen. $bot stelt dat niet meer voor.';
  }

  @override
  String get doIt => 'Doen';

  @override
  String get checkins => 'Tussentijdse berichten';

  @override
  String get checkinsHelp =>
      'Een ochtendbriefing en om de paar uur kijken of iets je aandacht vraagt. Standaard uit.';

  @override
  String get briefTime => 'Ochtendbriefing om';

  @override
  String get scanEvery => 'Controleren om de';

  @override
  String hours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString uur',
      one: '1 uur',
    );
    return '$_temp0';
  }

  @override
  String get dailyCap => 'Daglimiet';

  @override
  String get on => 'Aan';

  @override
  String get actionRules => 'Actieregels';

  @override
  String get actionRulesRow => 'Wat de bot mag doen zonder te vragen';

  @override
  String get actionRulesHelp =>
      'Regels bepalen per actie: doorgaan, doorgaan binnen limieten, eerst vragen of aan jou overdragen om af te ronden. De meest specifieke regel wint; zonder regel beslist de autonomie van de bot. Bots kunnen hun eigen regels niet wijzigen.';

  @override
  String get addRule => 'Regel toevoegen';

  @override
  String get addRuleHelp =>
      'Kies wat de bot doet en hoe daarmee moet worden omgegaan.';

  @override
  String get noRules =>
      'Nog geen regels. Het autonomieniveau van de bot beslist.';

  @override
  String get otherTools => 'Specifieke tools';

  @override
  String get workspaceRule => 'Werkruimteregel';

  @override
  String get catSend => 'Berichten versturen';

  @override
  String get catPay => 'Betalingen';

  @override
  String get catDelete => 'Verwijderen';

  @override
  String get catPublish => 'Publiceren';

  @override
  String get catShare => 'Delen en uitnodigingen';

  @override
  String get catSignIn => 'Inloggen';

  @override
  String get whenTheBot => 'Wanneer de bot bezig is met';

  @override
  String get itShould => 'Dan moet de bot';

  @override
  String get ruleAllow => 'Doorgaan';

  @override
  String get ruleAllowLimits => 'Doorgaan binnen limieten';

  @override
  String get ruleAsk => 'Mij eerst vragen';

  @override
  String get ruleHandOff => 'Aan mij overdragen om af te ronden';

  @override
  String get ruleDomains => 'Alleen naar deze domeinen (kommagescheiden)';

  @override
  String get ruleMaxAmount => 'Tot dit bedrag';

  @override
  String get ruleForWorkspace => 'Voor elke bot in de werkruimte';

  @override
  String get watchers => 'Melders';

  @override
  String get watchersRow => 'Waar de bot op let';

  @override
  String get noWatchers => 'Houdt niets in de gaten';

  @override
  String get watchersHelp =>
      'Vraag de bot “zeg het me wanneer…” en hij houdt een pagina, een reactie, een resultaat of een tijdstip in de gaten. Controleren kost niets totdat er iets verandert.';

  @override
  String get watcherActive => 'Bewaakt';

  @override
  String get watcherPaused => 'Gepauzeerd';

  @override
  String get watcherDone => 'Klaar';

  @override
  String get watcherExpired => 'Verlopen';

  @override
  String firedTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString keer afgegaan',
      one: '1 keer afgegaan',
      zero: 'nog niet afgegaan',
    );
    return '$_temp0';
  }

  @override
  String get connectAiApp => 'AI-app koppelen';

  @override
  String connectAiAppAsk(String app) {
    return '$app wil Casama gebruiken';
  }

  @override
  String get connectAiAppHelpShort =>
      'Deze kan je bots weergeven, ze vragen dingen te doen en resultaten lezen in de werkruimte die jij kiest, namens jou. De goedkeuringen en regels van je bots blijven gelden.';

  @override
  String get connectAiAppSendsTo => 'Nadat je dit toestaat, ga je terug naar';

  @override
  String get connectAiAppUnknown =>
      'Casama herkent dit adres niet. Iedereen kan een app elke naam geven, dus sta dit alleen toe als je deze koppeling zelf hebt gestart en deze site vertrouwt.';

  @override
  String get connectAiAppDone => 'Klaar. Je kunt teruggaan naar de AI-app.';

  @override
  String get refuse => 'Weigeren';

  @override
  String get allow => 'Toestaan';

  @override
  String get connectAiApps => 'AI-apps koppelen';

  @override
  String get connectAiAppsHelp =>
      'Apps die MCP ondersteunen maken verbinding met dit adres en loggen in, of gebruiken een API-sleutel. Ze handelen namens de persoon die ze gekoppeld heeft.';

  @override
  String get connectedAiApps => 'Gekoppelde AI-apps';

  @override
  String get connectedAiAppsHelp =>
      'Apps die je door in te loggen hebt gekoppeld. Koppel er een los en hij verliest meteen toegang tot deze werkruimte.';

  @override
  String get connectedAiAppsAdminHelp =>
      'Apps die mensen in deze werkruimte door in te loggen hebben gekoppeld. Koppel er een los en hij verliest meteen toegang.';

  @override
  String get noConnectedAiApps => 'Nog geen AI-apps gekoppeld.';

  @override
  String mcpConnectionUsed(String when) {
    return 'Gebruikt: $when';
  }

  @override
  String mcpConnectionConnected(String when) {
    return 'Gekoppeld: $when';
  }

  @override
  String mcpConnectionBy(String person, String when) {
    return '$person · $when';
  }

  @override
  String get disconnectAiAppBody =>
      'Deze werkt meteen niet meer in deze werkruimte. Om hem weer te gebruiken, koppel je hem opnieuw vanuit de app.';

  @override
  String get mcpApprovals => 'Goedkeuringen vanuit AI-apps toestaan';

  @override
  String get mcpApprovalsHelp =>
      'Gekoppelde apps kunnen acties van je bots goedkeuren.';

  @override
  String get newApiKey => 'Nieuwe API-sleutel';

  @override
  String get apiKeyName => 'Naam';

  @override
  String get newGroupChat => 'Nieuwe groepschat';

  @override
  String groupFromMentionTitle(String names) {
    return 'Groepschat starten met $names?';
  }

  @override
  String groupFromMentionBody(String bot, String names) {
    return 'Deze chat is alleen met $bot, dus $names lezen hem hier niet. In een groepschat zitten jij, $bot en $names, en dit bericht gaat daarheen.';
  }

  @override
  String get groupFromMentionStart => 'Groepschat starten';

  @override
  String get groupFromMentionSendHere => 'Hier versturen';

  @override
  String get groupChats => 'Groepschats';

  @override
  String groupWhoAnswers(String names) {
    return '$names zullen antwoorden';
  }

  @override
  String get groupEveryoneAnswers => 'Iedereen zal antwoorden';

  @override
  String get groupMentionHint => 'Noem een bot met @, of @everyone';

  @override
  String routineRan(String name) {
    return 'Routine “$name” uitgevoerd';
  }

  @override
  String groupBotCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bots',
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
      other: '$countString items wachten op jou',
      one: '1 item wacht op jou',
    );
    return '$_temp0';
  }

  @override
  String get newGroupChatHelp =>
      'Breng 2 tot 10 bots samen in één chat. @Naam vraagt één bot; @everyone vraagt de hoofdbot om het werk te plannen en te verdelen.';

  @override
  String get groupCreate => 'Groepschat aanmaken';

  @override
  String get groupCrewEmpty =>
      'Kies hieronder bots om de groep samen te stellen.';

  @override
  String get groupLeadShort => 'Hoofdbot';

  @override
  String get groupMakeLead => 'Hoofdbot maken';

  @override
  String groupRemoveBot(String name) {
    return '$name verwijderen';
  }

  @override
  String groupPickMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kies nog $count bots',
      one: 'Kies nog 1 bot',
    );
    return '$_temp0';
  }

  @override
  String get groupFull => 'Dat zijn 10 bots, het maximum voor een groep.';

  @override
  String get groupLeadHint =>
      'De hoofdbot plant het werk als je @everyone gebruikt. Tik bovenaan op een andere bot om die hoofdbot te maken.';

  @override
  String groupLeadIs(String name) {
    return '$name leidt: deze bot plant het werk als je @everyone gebruikt. Tik bovenaan op een andere bot om die hoofdbot te maken.';
  }

  @override
  String groupPickOneMoreLead(String name) {
    return 'Kies nog 1 bot. $name leidt; tik bovenaan op een andere bot om die hoofdbot te maken.';
  }

  @override
  String get groupNeedTwoBots =>
      'Een groepschat heeft minstens twee bots nodig. Maak eerst nog een bot aan.';

  @override
  String get groupSearchBots => 'Bots zoeken';

  @override
  String get groupNoMatch => 'Geen bots met die naam.';

  @override
  String get groupTitle => 'Naam (optioneel)';

  @override
  String get groupPickBots => 'Bots';

  @override
  String get groupLead => 'Leidt de groep';

  @override
  String get mentionEveryone => 'everyone';

  @override
  String get pages => 'Pagina\'s';

  @override
  String get pagesRow => 'Gepubliceerde rapporten en dashboards';

  @override
  String get noPages => 'Nog geen pagina\'s';

  @override
  String get pagesHelp =>
      'Vraag een bot om een rapport, dashboard of tracker en hij kan dat als pagina publiceren. Pagina\'s openen in je browser en blijven privé totdat je ze deelt.';

  @override
  String get pagePrivate => 'Alleen ik';

  @override
  String get pageWorkspace => 'Werkruimte';

  @override
  String get pagePublic => 'Iedereen met de link';

  @override
  String get pageRefreshes => 'Ververst volgens schema';

  @override
  String get pageCardOpen => 'Pagina · Tik om te openen';

  @override
  String get exportPdf => 'Pdf exporteren';

  @override
  String get pageMakePublicTitle => 'Deze pagina openbaar maken?';

  @override
  String get pageMakePublicBody =>
      'Iedereen met de link kan deze openen, inclusief de gegevens erop. Je kunt dit op elk moment terugdraaien; de link werkt dan niet meer.';

  @override
  String get pageMakePublic => 'Openbaar maken';

  @override
  String get pagePublicLinkTitle => 'Openbare link';

  @override
  String get pagePublicLinkBody =>
      'Gekopieerd. Deze staat niet in zoekmachines.';

  @override
  String deletePageTitle(String title) {
    return '“$title” verwijderen?';
  }

  @override
  String get openPages => 'Openen in Pagina\'s';

  @override
  String get discard => 'Weggooien';

  @override
  String get discardChangesTitle => 'Wijzigingen weggooien?';

  @override
  String get discardChangesBody => 'Je bewerkingen zijn niet opgeslagen.';

  @override
  String get keepEditing => 'Blijven bewerken';

  @override
  String get teachTask => 'Taak aanleren';

  @override
  String get teachWhichBot => 'Welke bot moet dit leren?';

  @override
  String get teachRecording => 'Opnemen';

  @override
  String get teachRecordingPaused => 'Opname gestopt';

  @override
  String get teachRecordingHelp =>
      'Voer de taak uit zoals je gewend bent. Elke stap wordt opgeslagen met wat er op het scherm staat; wachtwoordvelden nooit.';

  @override
  String get teachStop => 'Stoppen';

  @override
  String get teachMarkSecret => 'Als geheim markeren';

  @override
  String get teachMarkSecretHelp =>
      'Wat je zojuist typte wordt uit de opname verwijderd en wordt een geheime invoer waar de bot om vraagt.';

  @override
  String get teachDraftTitle => 'Nieuwe skill';

  @override
  String get teachDrafting => 'Een skill schrijven op basis van je opname…';

  @override
  String teachSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stappen',
      one: '1 stap',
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
      other: '$countString stappen',
      one: '1 stap',
    );
    return 'Wat je hebt voorgedaan ($_temp0)';
  }

  @override
  String get teachReviewHelp =>
      'Controleer de stappen, invoer en controles en sla daarna op. Je kunt hem meteen proberen.';

  @override
  String get teachDraftFailed =>
      'De bot kon geen concept schrijven. Schrijf de stappen zelf aan de hand van de opname hieronder, of gooi hem weg.';

  @override
  String get teachAlreadySaved => 'Deze skill is opgeslagen';

  @override
  String get teachSaveAndTry => 'Opslaan en proberen';

  @override
  String teachSaved(String name) {
    return '$name opgeslagen';
  }

  @override
  String get teachDiscardTitle => 'Deze opname weggooien?';

  @override
  String get teachDiscardBody =>
      'Elke vastgelegde stap, snapshot en schermafbeelding wordt verwijderd.';

  @override
  String teachStepClick(int x, int y) {
    return 'Klik op $x, $y';
  }

  @override
  String teachStepType(String text) {
    return 'Typ “$text”';
  }

  @override
  String teachStepSecret(String name) {
    return 'Typ geheim $name';
  }

  @override
  String teachStepKey(String key) {
    return 'Druk op $key';
  }

  @override
  String get teachStepScroll => 'Scrollen';

  @override
  String get plugins => 'Plug-ins';

  @override
  String get pluginsRow => 'Skills en tools uit plug-inpakketten';

  @override
  String get noPlugins => 'Nog geen plug-ins';

  @override
  String get pluginsHelp =>
      'Plug-ins zijn Agent Plugins 1.0-pakketten op GitHub. Ze kunnen skills en MCP-tools meebrengen; hun servers draaien op de computer van deze bot, nooit op de servers van Casama.';

  @override
  String get addPlugin => 'Plug-in toevoegen';

  @override
  String get addPluginHelp =>
      'Plak een GitHub-link naar de map van de plug-in. Je ziet wat hij toevoegt voordat er iets wordt geïnstalleerd.';

  @override
  String get pluginAdds => 'Voegt toe';

  @override
  String pluginStdio(String command) {
    return 'Draait op de computer van de bot: $command';
  }

  @override
  String pluginRemote(String url) {
    return 'Verbindt met $url';
  }

  @override
  String pluginTalksTo(String hosts) {
    return 'Praat met: $hosts';
  }

  @override
  String get pluginSkill => 'Skill';

  @override
  String get pluginHosts => 'Netwerk';

  @override
  String get pluginServerError => 'Kon niet starten';

  @override
  String get pluginRunsOnComputer => 'Draait op de computer van de bot';

  @override
  String get pluginWhereToolsRun => 'Waar de tools draaien';

  @override
  String get pluginWhereToolsRunHelp =>
      'Op je eigen computer kunnen de tools gebruiken wat daar staat, en alleen jij kunt ze gebruiken vanuit je eigen chats. Servers op het internet worden niet beïnvloed.';

  @override
  String get pluginPlaceBot => 'De computer van de bot';

  @override
  String pluginPlaceMine(String name) {
    return 'Mijn computer: $name';
  }

  @override
  String pluginRunsOnDevice(String name) {
    return 'Draait op $name';
  }

  @override
  String get pluginRunsOnDeviceHelp =>
      'De tools werken alleen in chats met de persoon van wie deze computer is';

  @override
  String get pluginRunsOnDeviceOffline =>
      'Offline: de tools werken weer wanneer de Casama-app daar geopend is';

  @override
  String get pluginUpToDate => 'Al helemaal bijgewerkt';

  @override
  String get checkForUpdate => 'Controleren op updates';

  @override
  String get uninstall => 'Verwijderen';

  @override
  String uninstallPluginTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get uninstallPluginBody =>
      'De bijbehorende skills, tools, bestanden en opgeslagen geheimen worden van deze bot verwijderd.';

  @override
  String updatePluginTitle(String name) {
    return '$name bijwerken';
  }

  @override
  String pluginDiffSkillsAdded(String names) {
    return 'Nieuwe skills: $names';
  }

  @override
  String pluginDiffSkillsChanged(String names) {
    return 'Gewijzigde skills: $names';
  }

  @override
  String pluginDiffSkillsRemoved(String names) {
    return 'Verwijderde skills: $names';
  }

  @override
  String pluginDiffServersAdded(String names) {
    return 'Nieuwe toolservers: $names';
  }

  @override
  String pluginDiffServersChanged(String names) {
    return 'Gewijzigde toolservers: $names';
  }

  @override
  String pluginDiffServersRemoved(String names) {
    return 'Verwijderde toolservers: $names';
  }

  @override
  String pluginDiffHosts(String hosts) {
    return 'Praat met nieuwe hosts: $hosts';
  }

  @override
  String get pluginDiffNone => 'Geen wijzigingen aan wat wordt toegevoegd.';

  @override
  String get next => 'Volgende';

  @override
  String get botNameLabel => 'Naam';

  @override
  String get importAgent => 'Agent importeren';

  @override
  String get importAgentHelp =>
      'Zet een bot over vanuit OpenClaw of Hermes Agent, of plak een configuratie uit Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark of Instinct: persoonlijkheid, skills, planningen en herinneringen. Je controleert alles voordat de bot wordt aangemaakt. Sleutels en instellingenbestanden worden nooit gelezen.';

  @override
  String get importAgentPickFolder => 'Map kiezen';

  @override
  String get importAgentPickZip => 'Een ZIP-bestand van de map uploaden';

  @override
  String get importPasteChoice => 'Configuratie van een bot plakken';

  @override
  String get importPasteChoiceHelp =>
      'Uit Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark, Instinct of een andere app';

  @override
  String get importPasteTitle => 'Configuratie van een bot plakken';

  @override
  String get importPasteHelp =>
      'Stuur je bot de prompt hieronder en plak daarna het volledige antwoord. Je controleert alles voordat de nieuwe bot wordt aangemaakt.';

  @override
  String get importPasteSource => 'Waar is je bot nu?';

  @override
  String get importPasteOther => 'Ergens anders';

  @override
  String get importPasteStep1 => '1. Stuur je bot deze prompt';

  @override
  String get importPasteReply => '2. Plak het antwoord';

  @override
  String get importPasteSafety =>
      'Regels die lijken op sleutels, wachtwoorden of kaartnummers worden verwijderd. Log na het importeren opnieuw in bij de bijbehorende apps.';

  @override
  String get importPasteSubtitle => 'Geplakte configuratie';

  @override
  String get agentImportReviewHelp =>
      'Vink uit wat je niet wilt. Er wordt niets aangemaakt voordat je importeert.';

  @override
  String get agentImportNoPersona => 'Geen persoonlijkheidsbestand gevonden.';

  @override
  String agentImportSkills(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString skills',
      one: '1 skill',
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
      other: '$countString routines',
      one: '1 routine',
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
      other: '$countString herinneringen',
      one: '1 herinnering',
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
      other: '$countString andere bestanden',
      one: '1 ander bestand',
    );
    return 'Kopieer $_temp0 naar ~/imported/ op zijn computer';
  }

  @override
  String agentImportSkipped(String files) {
    return 'Niet geïmporteerd: $files';
  }

  @override
  String agentImportedWithFiles(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$name geïmporteerd en $countString bestanden naar zijn computer gekopieerd';
  }

  @override
  String agentImportedFilesLater(String name) {
    return '$name geïmporteerd. De overige bestanden konden nog niet worden gekopieerd; geef de bot een computer en importeer opnieuw om ze te kopiëren.';
  }

  @override
  String get importMemoryTitle =>
      'Herinneringen importeren uit ChatGPT of Claude';

  @override
  String get importMemoryHelp =>
      'Kopieer deze prompt naar ChatGPT of Claude en plak daarna het antwoord hieronder.';

  @override
  String get importMemoryPick => 'Bewaar wat klopt; vink de rest uit.';

  @override
  String get importMemoryPaste => 'Het antwoord';

  @override
  String get importMemoryNone => 'Geen herinneringen gevonden in dat antwoord.';

  @override
  String memoriesImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString herinneringen toegevoegd',
      one: '1 herinnering toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get routinesAsFiles => 'Routines en skills als bestanden';

  @override
  String get routinesAsFilesHelp =>
      'Elke routine en skill als een Markdown-bestand: exporteer ze, bewerk ze overal, importeer ze terug of bewaar ze in een GitHub-repository.';

  @override
  String get exportFiles => 'Exporteren als bestanden';

  @override
  String get importFiles => 'Bestanden importeren';

  @override
  String get importFilesApply => 'Toepassen';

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

    return '$createdString nieuw, $updatedString gewijzigd, $unchangedString ongewijzigd';
  }

  @override
  String filesImported(int created, int updated) {
    final intl.NumberFormat createdNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String createdString = createdNumberFormat.format(created);
    final intl.NumberFormat updatedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    return 'Geïmporteerd: $createdString nieuw, $updatedString gewijzigd';
  }

  @override
  String get gitSync => 'Git-synchronisatie';

  @override
  String get gitSyncOff => 'Uit';

  @override
  String get gitSyncHelp =>
      'Wijzigingen in Casama worden gecommit naar de repository en pushes ernaartoe werken Casama bij nadat ze zijn gecontroleerd. Als een bestand op beide plekken is gewijzigd, houdt Casama zijn versie en opent een pull request. Vereist een GITHUB_TOKEN-geheim dat is toegestaan voor api.github.com.';

  @override
  String get gitSyncNeedsToken => 'Vereist een GITHUB_TOKEN-geheim';

  @override
  String gitSyncedWhen(String when) {
    return 'Gesynchroniseerd: $when';
  }

  @override
  String get gitSyncPr => 'Pull request wacht op jou';

  @override
  String get syncNow => 'Nu synchroniseren';

  @override
  String get syncQueued => 'Synchroniseert binnen een minuut';

  @override
  String get gitBranch => 'Branch';

  @override
  String get gitFolder => 'Map in de repository (optioneel)';

  @override
  String get gitSyncOn => 'Synchronisatie aan';

  @override
  String get gitSyncRemove => 'Stoppen met synchroniseren';

  @override
  String get gitWebhookTitle => 'Voeg deze webhook toe aan de repository';

  @override
  String get gitWebhookHelp =>
      'Voeg bij de instellingen van de repository een webhook toe voor push-gebeurtenissen met dit adres en geheim (content type application/json). Het geheim wordt alleen nu getoond.';

  @override
  String get gitWebhookUrl => 'Payload-URL';

  @override
  String get gitWebhookSecret => 'Geheim';

  @override
  String get knowledge => 'Kennis';

  @override
  String get knowledgeRow => 'Documenten die de bot kan doorzoeken en citeren';

  @override
  String get noKnowledge => 'Nog geen kennis';

  @override
  String get knowledgeHelp =>
      'Geef de bot bestanden, een website of een GitHub-repository. De bot doorzoekt ze wanneer ze relevant zijn en vertelt uit welk document een antwoord kwam.';

  @override
  String get addKnowledge => 'Kennis toevoegen';

  @override
  String get addKnowledgeHelp =>
      'Pdf-, Word-, Markdown-, HTML-, CSV- of tekstbestanden; een website (één domein, volgens zijn robots.txt); of documenten uit een repository. Websites en repository\'s worden dagelijks ververst.';

  @override
  String get knowledgeFiles => 'Bestanden';

  @override
  String get knowledgeWebsite => 'Website';

  @override
  String get knowledgePickFiles => 'Bestanden kiezen';

  @override
  String get knowledgeWebsiteUrl => 'Website-adres';

  @override
  String get knowledgeRepoUrl => 'GitHub-link';

  @override
  String get knowledgeShareAll => 'Delen met elke bot in de werkruimte';

  @override
  String get knowledgeShared => 'Hele werkruimte';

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
      other: '$docsString documenten',
      one: '1 document',
    );
    return '$_temp0, $chunksString passages';
  }

  @override
  String get knowledgeError => 'Kon het niet lezen';

  @override
  String get knowledgeSyncing => 'Lezen…';

  @override
  String get knowledgePending => 'Wacht om gelezen te worden';

  @override
  String get add => 'Toevoegen';

  @override
  String skillIdeaFrom(String bot, String name) {
    return '$bot stelt een skill voor: $name';
  }

  @override
  String skillEditFrom(String bot, String name) {
    return '$bot stelt een verbetering voor voor $name';
  }

  @override
  String skillUsesTools(String tools) {
    return 'Gebruikt: $tools';
  }

  @override
  String get saveSkill => 'Skill opslaan';

  @override
  String get applyEdit => 'Wijziging toepassen';

  @override
  String skillSaved(String name) {
    return '$name opgeslagen';
  }

  @override
  String skillUpdated(String name) {
    return '$name bijgewerkt';
  }

  @override
  String get skillStats => 'Hoe het gaat';

  @override
  String get skillNotUsedYet => 'Nog niet gebruikt';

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

    return '$usesString keer gebruikt · $rateString% ging goed · $failuresString mislukt · $correctionsString gecorrigeerd';
  }

  @override
  String skillLastFailure(String date) {
    return 'Laatste probleem: $date';
  }

  @override
  String get skillHistory => 'Eerdere versies';

  @override
  String get replays => 'Stappenreeksen';

  @override
  String get replaysRow =>
      'Opgenomen stappen die de bot zonder nadenken uitvoert';

  @override
  String get noReplays => 'Nog geen stappenreeksen';

  @override
  String get replaysHelp =>
      'Een stappenreeks is een opgenomen reeks browser- of bureaubladstappen die de bot precies zo uitvoert, wat sneller en goedkoper is. Als een stap niet meer werkt, neemt de bot het vanaf daar over en kan de stappenreeks bijwerken. Sla er een op vanuit een aanleeropname, of vraag de bot om op te slaan wat die zojuist deed.';

  @override
  String replaySteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stappen',
      one: '1 stap',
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
      other: '$runsString keer uitgevoerd',
      one: '1 keer uitgevoerd',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failures,
      locale: localeName,
      other: '$failuresString hadden hulp nodig',
      one: '1 had hulp nodig',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String runReplay(String name) {
    return '$name uitvoeren';
  }

  @override
  String get runReplayHelp =>
      'Controleer de waarden die worden ingevuld en voer daarna uit.';

  @override
  String get run => 'Uitvoeren';

  @override
  String get saveAsReplay => 'Ook opslaan als stappenreeks';

  @override
  String replaySaved(String name) {
    return 'Stappenreeks $name opgeslagen';
  }

  @override
  String get passwordManagers => 'Wachtwoordmanagers';

  @override
  String get passwordManagersRow => '1Password- of Bitwarden-logins voor bots';

  @override
  String get noPasswordManagers => 'Geen wachtwoordmanagers gekoppeld';

  @override
  String get passwordManagersHelp =>
      'Bots kunnen inloggen met logins uit de kluizen die jij kiest. Ze zien nooit een wachtwoord: dat wordt alleen in de browser ingevuld op de eigen sites van die login.';

  @override
  String get connectPasswordManager => 'Wachtwoordmanager koppelen';

  @override
  String get pmWorkspace => 'Hele werkruimte';

  @override
  String get pmJustMe => 'Alleen ik';

  @override
  String get pmNoVaults => 'Nog geen kluizen gekozen';

  @override
  String pmVaults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kluizen',
      one: '1 kluis',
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
      other: '$countString logins',
      one: '1 login',
    );
    return '$_temp0';
  }

  @override
  String get pmOnePasswordHelp =>
      'Gebruikt een 1Password Connect-server met het token van een service-account.';

  @override
  String get pmBitwardenHelp =>
      'Gebruikt Bitwardens Vault Management API (bw serve) voor de collecties van je organisatie.';

  @override
  String get pmConnectUrl => 'Adres van Connect-server';

  @override
  String get pmConnectToken => 'Connect-token';

  @override
  String get pmBwUrl => 'bw serve-adres';

  @override
  String get pmBwToken => 'Toegangstoken (optioneel)';

  @override
  String get pmForWorkspace => 'Voor de hele werkruimte';

  @override
  String get pmChooseVaults => 'Kluizen die bots mogen gebruiken';

  @override
  String get pmChooseVaultsHelp =>
      'Alleen logins in de kluizen of collecties die je aanvinkt zijn beschikbaar voor bots.';

  @override
  String get welcomeGettingReady => 'Je ruimte klaarmaken…';

  @override
  String get setUpManually => 'Handmatig instellen';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get inviteLinkCopied =>
      'Uitnodigingslink gekopieerd. Stuur hem naar de mensen met wie je werkt.';

  @override
  String get inviteFriends => 'Vrienden uitnodigen';

  @override
  String inviteFriendsRow(String amount) {
    return 'Verdien $amount aan gratis gebruik voor elke vriend die zich aanmeldt';
  }

  @override
  String get inviteFriendsRowPlain => 'Deel Casama met je vrienden';

  @override
  String inviteFriendsHeadline(String amount) {
    return 'Geef Casama, ontvang $amount';
  }

  @override
  String get inviteFriendsHeadlinePlain => 'Deel Casama met vrienden';

  @override
  String inviteFriendsHelp(String amount) {
    return 'Stuur je link naar een vriend. Als die zich aanmeldt en een eerste chat afrondt, krijg je $amount aan gratis gebruik.';
  }

  @override
  String get inviteFriendsHelpPlain =>
      'Stuur je link naar een vriend. Die kan zich meteen aanmelden.';

  @override
  String get inviteFriendsYourCode =>
      'Je uitnodigingscode. Tik om te kopiëren.';

  @override
  String get inviteFriendsShare => 'Link delen';

  @override
  String get inviteFriendsCopyLink => 'Link kopiëren';

  @override
  String get inviteFriendsCopied =>
      'Gekopieerd. Stuur de link naar een vriend.';

  @override
  String inviteFriendsShareText(String link, String code) {
    return 'Doe mee op Casama, waar AI-collega\'s werk voor je verzetten: $link (uitnodigingscode $code)';
  }

  @override
  String get inviteFriendsProgress => 'Je uitnodigingen';

  @override
  String get inviteFriendsJoined => 'Vrienden die zich aanmeldden';

  @override
  String inviteFriendsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hebben nog geen eerste chat afgerond',
      one: '1 heeft nog geen eerste chat afgerond',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsEarned => 'Verdiend gratis gebruik';

  @override
  String inviteFriendsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $countString vrienden kunnen je een beloning opleveren',
      one: 'Nog 1 vriend kan je een beloning opleveren',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsCapReached =>
      'Je hebt het maximale uit je uitnodigingen gehaald. Dank je wel!';

  @override
  String get inviteFriendsHow => 'Hoe het werkt';

  @override
  String get inviteFriendsStep1 => 'Deel je link of code met een vriend';

  @override
  String get inviteFriendsStep2 =>
      'Diegene meldt zich aan en vult binnen een week je code in';

  @override
  String inviteFriendsStep3(String amount) {
    return 'Zodra die persoon een eerste chat heeft afgerond, krijg je $amount aan gratis gebruik';
  }

  @override
  String get inviteFriendsStep3Plain =>
      'Diegene gaat aan de slag met eigen AI-collega\'s';

  @override
  String get inviteFriendsUnavailable =>
      'Uitnodigingen zijn niet beschikbaar op deze server.';

  @override
  String get referralHaveCode => 'Code van een vriend gekregen?';

  @override
  String get referralCodeHint => 'Uitnodigingscode';

  @override
  String get referralUse => 'Gebruiken';

  @override
  String get referralRedeemed =>
      'Uitnodigingscode toegevoegd. Welkom bij Casama!';

  @override
  String referralRedeemedFrom(String name) {
    return 'Je bent aangemeld via de uitnodiging van $name. Welkom bij Casama!';
  }

  @override
  String referralJoinedThrough(String name) {
    return 'Je bent aangemeld via de uitnodiging van $name.';
  }

  @override
  String get referralJoinedThroughFriend =>
      'Je bent aangemeld via de uitnodiging van een vriend.';

  @override
  String referralInvitedBy(String name) {
    return '$name heeft je uitgenodigd';
  }

  @override
  String get referralInvitedByFriend => 'Een vriend heeft je uitgenodigd';

  @override
  String get referralWelcomeTitle => 'Welkom bij Casama';

  @override
  String get referralWelcomeHelp =>
      'AI-collega\'s die voor je werken op hun eigen computer. Accepteer de uitnodiging zodat je vriend de beloning krijgt.';

  @override
  String get referralAccept => 'Uitnodiging accepteren';

  @override
  String get referralGetStarted => 'Aan de slag';

  @override
  String get referralInvalid => 'Deze uitnodiging werkt niet';

  @override
  String get referralInvalidHelp =>
      'De code is misschien verkeerd getypt. Je kunt je nog steeds aanmelden en Casama gebruiken.';

  @override
  String inviteFriendsHeadlineBoth(String amount) {
    return 'Geef $amount, ontvang $amount';
  }

  @override
  String inviteFriendsHelpBoth(String amount) {
    return 'Stuur je link naar een vriend. Als die zich met je code aanmeldt en een eerste chat afrondt, krijgen jullie allebei $amount aan gratis gebruik.';
  }

  @override
  String inviteFriendsHelpTwo(String reward, String welcome) {
    return 'Stuur je link naar een vriend. Als die zich met je code aanmeldt en een eerste chat afrondt, krijg je $reward aan gratis gebruik en krijgt die persoon $welcome.';
  }

  @override
  String inviteFriendsStep3Both(String amount) {
    return 'Zodra die persoon een eerste chat heeft afgerond, krijgen jullie allebei $amount aan gratis gebruik';
  }

  @override
  String inviteFriendsStep3Two(String reward, String welcome) {
    return 'Zodra die persoon een eerste chat heeft afgerond, krijg je $reward en krijgt die persoon $welcome';
  }

  @override
  String inviteFriendsShareTextBonus(String link, String code, String amount) {
    return 'Doe mee op Casama, waar AI-collega\'s werk voor je verzetten. Meld je aan met mijn uitnodigingscode $code en ontvang $amount aan gratis gebruik: $link';
  }

  @override
  String referralHaveCodeHelp(String amount) {
    return 'Vul de code binnen een week na je aanmelding in en krijg $amount aan gratis gebruik na je eerste chat.';
  }

  @override
  String referralWelcomeEarned(String amount) {
    return 'Je welkomstbonus van $amount staat in je werkruimte.';
  }

  @override
  String referralWelcomePending(String amount) {
    return 'Je welkomstbonus van $amount komt binnen na je eerste chat.';
  }

  @override
  String referralWelcomeHelpBonus(String amount) {
    return 'AI-collega\'s die voor je werken op hun eigen computer. Accepteer de uitnodiging en ontvang $amount aan gratis gebruik na je eerste chat.';
  }

  @override
  String referralRedeemedBonus(String amount) {
    return 'Je doet mee! Je welkomstbonus van $amount komt binnen na je eerste chat.';
  }

  @override
  String get connectManaged => 'Inloggen via Composio';

  @override
  String connectManagedHelp(String app) {
    return 'Casama koppelt $app via Composio, dat het inloggen afhandelt. Je kunt op elk moment loskoppelen.';
  }

  @override
  String get sharing => 'Delen';

  @override
  String get sharingRow => 'Wie ermee kan chatten, het kan bewerken of beheren';

  @override
  String get sharingHelp =>
      'Iedereen in de werkruimte kan met een bot chatten, tenzij je hem privé maakt. Mensen die je toevoegt kunnen chatten, instellingen bewerken of ook beheren wie toegang heeft. Een bot die voor iemand werkt, gebruikt alleen diens eigen persoonlijke computer en koppelingen.';

  @override
  String get sharingPrivate => 'Privé';

  @override
  String get sharingPrivateOn =>
      'Alleen jij en de mensen hieronder kunnen hem zien';

  @override
  String get sharingPrivateOff => 'Iedereen in de werkruimte kan ermee chatten';

  @override
  String get sharingPeople => 'Mensen';

  @override
  String get sharingOnlyCreator => 'Alleen de maker';

  @override
  String get sharingEveryoneChats =>
      'Iedereen kan chatten; voeg mensen toe die mogen bewerken';

  @override
  String sharingEveryoneRole(String role) {
    return 'Iedereen die $role is';
  }

  @override
  String get accessChat => 'Kan chatten';

  @override
  String get accessEdit => 'Kan bewerken';

  @override
  String get accessAdmin => 'Kan beheren';

  @override
  String get sharingSaved => 'Delen opgeslagen';

  @override
  String get triggerCalendar => 'Vergaderingen';

  @override
  String routineCalendar(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Rond passende vergaderingen ($minutesString min.)',
      one: 'Rond passende vergaderingen ($minutesString min.)',
      zero: 'Bij aanvang van passende vergaderingen',
    );
    return '$_temp0';
  }

  @override
  String get calendarTriggerNeedsCalendar =>
      'Koppel eerst Google Agenda of Outlook.';

  @override
  String get calendarTriggerCalendar => 'Agenda';

  @override
  String calendarOffset(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString min.',
      one: '$minutesString min.',
      zero: 'Bij start',
    );
    return '$_temp0';
  }

  @override
  String get calendarOutsideGuests =>
      'Alleen vergaderingen met mensen buiten mijn bedrijf';

  @override
  String get calendarVideoLink => 'Alleen vergaderingen met een videolink';

  @override
  String get calendarTitleMatch => 'Alleen titels die dit bevatten (optioneel)';

  @override
  String get fullAccess => 'Volledige toegang';

  @override
  String get fullAccessHelp =>
      'Bots handelen zonder eerst te vragen, op hun computers en op je Mac. Betalingen, wachtwoordwijzigingen en je eigen regels met “Eerst vragen” blijven wel om je goedkeuring vragen.';

  @override
  String get fullAccessConfirmTitle => 'Volledige toegang aanzetten?';

  @override
  String get fullAccessConfirmBody =>
      'Elke bot in deze werkruimte verstuurt berichten, verwijdert bestanden, voert opdrachten uit op je Mac en voegt koppelingen toe zonder het je eerst te vragen. Betalingen en wachtwoordwijzigingen vragen het nog steeds.';

  @override
  String get fullAccessTurnOn => 'Aanzetten';

  @override
  String get botToBot => 'Bots kunnen met elkaar praten';

  @override
  String get botToBotHelp =>
      'Bots kunnen elkaar @vermelden, berichten sturen en werk aan elkaar overdragen.';

  @override
  String get capMessages => 'Berichten (iMessage)';

  @override
  String get chatApps => 'Chatapps';

  @override
  String get chatAppsRow => 'Telegram, e-mail, sms, Slack, WhatsApp en meer';

  @override
  String get whatsappAgentTitle => 'WhatsApp (persoonlijke agent)';

  @override
  String whatsappAgentSubtitle(String bot) {
    return 'Chat met $bot vanuit je eigen WhatsApp met de API-sleutel van een agent';
  }

  @override
  String get whatsappAgentConnect => 'WhatsApp koppelen';

  @override
  String get whatsappAgentConnectTitle => 'WhatsApp koppelen';

  @override
  String get whatsappAgentConnectHelp =>
      'Maak een persoonlijke agent in WhatsApp en plak de API-sleutel ervan. Alleen jij kunt de agent berichten sturen.';

  @override
  String get whatsappAgentStep1 =>
      '1. Open WhatsApp → Instellingen → Agents → Agent toevoegen, geef de agent een naam en tik op Toevoegen.';

  @override
  String get whatsappAgentStep2 =>
      '2. Open de chat van de agent, tik op Chatinfo → API-sleutel en kopieer de sleutel.';

  @override
  String get whatsappAgentStep3 =>
      '3. Plak de API-sleutel hieronder en tik op Koppelen.';

  @override
  String get whatsappAgentPrivacyNote =>
      'Beschikbaar in ondersteunde landen. Chats met agents van derden worden beheerd door Meta en zijn niet end-to-end versleuteld.';

  @override
  String get whatsappAgentLearnMore => 'WhatsApp-help';

  @override
  String get whatsappAgentModeAgent => 'Persoonlijke agent (API-sleutel)';

  @override
  String get whatsappAgentModeCloud => 'Business Cloud API (webhook)';

  @override
  String get whatsappAgentConnectedTitle => 'Bijna klaar';

  @override
  String whatsappAgentConnectedBody(String bot) {
    return 'Stuur een bericht naar je nieuwe agent in WhatsApp om met $bot te chatten.';
  }

  @override
  String get whatsappAgentStatusConnected => 'Gekoppeld';

  @override
  String get whatsappAgentStatusWaiting =>
      'Wachten op je eerste bericht in WhatsApp';

  @override
  String get whatsappAgentStatusInvalidKey => 'API-sleutel werkt niet meer';

  @override
  String get whatsappAgentStatusConflict =>
      'Een andere app gebruikt deze API-sleutel';

  @override
  String get whatsappAgentStatusPaused => 'Gepauzeerd';

  @override
  String get whatsappAgentUpdateKey => 'API-sleutel bijwerken';

  @override
  String get whatsappAgentUpdateKeyHelp =>
      'Heb je een nieuwe sleutel gemaakt of WhatsApp opnieuw geïnstalleerd? Plak dan de nieuwe API-sleutel uit Chatinfo → API-sleutel.';

  @override
  String get whatsappAgentKeyUpdated => 'WhatsApp-API-sleutel bijgewerkt';

  @override
  String get botEmail => 'E-mailadres';

  @override
  String get botEmailRow => 'Geef deze bot een eigen adres';

  @override
  String botEmailClaimTitle(String name) {
    return 'Geef $name een e-mailadres';
  }

  @override
  String get botEmailClaimHelp =>
      'Mensen kunnen ernaar schrijven en de bot antwoordt per e-mail. Stuur van alles door: rekeningen, boekingen, nieuwsbrieven.';

  @override
  String get botEmailNameHint => 'ada';

  @override
  String get botEmailNameFixed =>
      'De naam kan later niet meer worden gewijzigd.';

  @override
  String get botEmailNameLabel => 'Naam';

  @override
  String botEmailWillBe(String address) {
    return 'Het adres van je bot: $address.';
  }

  @override
  String get botEmailClaim => 'Adres aanmaken';

  @override
  String get botEmailTaken => 'Die naam is bezet. Probeer een van deze:';

  @override
  String get botEmailClaimed => 'Je bot heeft een adres';

  @override
  String get botEmailClaimedHelp =>
      'Er is een welkomstmail naar je onderweg. Beantwoord die, of stuur wat dan ook door.';

  @override
  String get botEmailCopy => 'Kopiëren';

  @override
  String get botEmailCopied => 'Gekopieerd';

  @override
  String get botEmailContacts => 'Toevoegen aan contacten';

  @override
  String botEmailWrite(String name) {
    return 'Schrijf naar $name';
  }

  @override
  String get botEmailPaused =>
      'Gepauzeerd. De bot ontvangt en bewaart nog wel mail, maar beantwoordt niets.';

  @override
  String get botEmailPause => 'Pauzeren';

  @override
  String get botEmailResume => 'Hervatten';

  @override
  String get botEmailSenders => 'Toegestane afzenders';

  @override
  String get botEmailSendersHelp =>
      'Alleen deze mensen krijgen antwoord. Mail van onbekenden wordt bewaard en start niets.';

  @override
  String get botEmailEditSenders => 'Bewerken in Chatapps';

  @override
  String get botEmailMove => 'Verplaatsen naar andere bot';

  @override
  String get botEmailMoveHelp =>
      'Het adres en de mail verhuizen naar de andere bot.';

  @override
  String get botEmailRelease => 'Adres vrijgeven';

  @override
  String get botEmailReleaseHelp =>
      'Stopt voorgoed met ontvangen. De naam wordt nooit meer uitgegeven.';

  @override
  String botEmailReleaseConfirm(String address) {
    return '$address vrijgeven? Het stopt meteen met ontvangen en de naam wordt nooit meer uitgegeven.';
  }

  @override
  String get botEmailReleaseNow => 'Vrijgeven';

  @override
  String get botEmailMoved => 'Verplaatst';

  @override
  String botEmailNewBotRow(String name) {
    return 'Geef $name een e-mailadres';
  }

  @override
  String get botEmailInbox => 'Inbox';

  @override
  String get botEmailInboxRow => 'Bewaarde mail, onbekenden en bestanden';

  @override
  String get botEmailEmpty => 'Nog geen mail';

  @override
  String get botEmailStrangers => 'Onbekenden';

  @override
  String get botEmailAll => 'Alle mail';

  @override
  String get botEmailUnconfirmed => 'Kon deze afzender niet bevestigen';

  @override
  String get botEmailAllow => 'Toestaan';

  @override
  String get botEmailBlock => 'Blokkeren';

  @override
  String get botEmailBlocked =>
      'Geblokkeerd. Nieuwe mail hiervandaan wordt geweigerd.';

  @override
  String get botEmailUnblock => 'Deblokkeren';

  @override
  String get botEmailOpenChat => 'Chat openen';

  @override
  String get botEmailFiles => 'Bestanden';

  @override
  String get botEmailNewSenders => 'Vertel me over nieuwe afzenders';

  @override
  String get botEmailNewSendersHelp =>
      'Hooguit één keer per dag. Uit tenzij je het aanzet.';

  @override
  String get botEmailTryTitle => 'Om te proberen';

  @override
  String get botEmailTryForward => 'Stuur een rekening of boeking door';

  @override
  String get botEmailTryForwardHelp =>
      'Stuur alles door naar het adres hierboven. De bot leest het en antwoordt hier.';

  @override
  String get botEmailTryReceipts => 'Bewaar mijn bonnetjes';

  @override
  String botEmailTryReceiptsHelp(String address) {
    return 'Maakt een routine die mail naar $address opbergt.';
  }

  @override
  String get botEmailTryDigest => 'Eén overzicht per week';

  @override
  String botEmailTryDigestHelp(String address) {
    return 'Maakt een routine die nieuwsbrieven van $address bundelt in een wekelijkse samenvatting.';
  }

  @override
  String get botEmailTryCopied => 'Adres gekopieerd';

  @override
  String get botEmailTryMade => 'Routine aangemaakt';

  @override
  String get botEmailReceiptsName => 'Bewaar mijn bonnetjes';

  @override
  String get botEmailReceiptsInstructions =>
      'Berg de bon uit deze mail op: waar het voor was, hoeveel en wanneer. Zeg niets tenzij er iets niet lijkt te kloppen.';

  @override
  String get botEmailDigestName => 'Wekelijks nieuwsbriefoverzicht';

  @override
  String get botEmailDigestInstructions =>
      'Verzamel de nieuwsbrieven van deze week en stuur één kort overzicht: alleen de koppen die de moeite waard zijn, niets meer.';

  @override
  String get botEmailTriggerTag => 'Adrestag';

  @override
  String get botEmailTriggerTagHelp =>
      'Alleen mail naar deze tag, zoals shop voor ada+shop@. Alleen e-mailadressen.';

  @override
  String get botEmailTriggerUnconfirmed =>
      'Ook onbevestigde afzenders ontvangen';

  @override
  String get botEmailTriggerAutomatic => 'Ook automatische mail ontvangen';

  @override
  String botEmailStorage(String used, String limit) {
    return '$used van $limit';
  }

  @override
  String botEmailStorageUsed(String used) {
    return '$used gebruikt';
  }

  @override
  String get botEmailStorageFull =>
      'De mailbox is vol, dus nieuwe mail wordt geweigerd. Verwijder oude mail om ruimte te maken.';

  @override
  String get botEmailSelect => 'Selecteren';

  @override
  String get botEmailSelectDone => 'Klaar';

  @override
  String get botEmailDelete => 'Verwijderen';

  @override
  String botEmailDeleteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n e-mails verwijderen',
      one: '1 e-mail verwijderen',
    );
    return '$_temp0';
  }

  @override
  String botEmailDeleteTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Deze $n e-mails verwijderen?',
      one: 'Deze e-mail verwijderen?',
    );
    return '$_temp0';
  }

  @override
  String get botEmailDeleteBody =>
      'De tekst en bestanden zijn voorgoed weg. Kopieën die al in een chat staan blijven daar.';

  @override
  String get botEmailDeleteOlder => 'Oudere mail verwijderen';

  @override
  String get botEmailOlder30Days => 'Ouder dan 30 dagen';

  @override
  String get botEmailOlder6Months => 'Ouder dan 6 maanden';

  @override
  String get botEmailOlderYear => 'Ouder dan een jaar';

  @override
  String botEmailDeleteOlderConfirm(String age) {
    String _temp0 = intl.Intl.selectLogic(age, {
      'days30': 'Alle mail ouder dan 30 dagen verwijderen?',
      'months6': 'Alle mail ouder dan 6 maanden verwijderen?',
      'other': 'Alle mail ouder dan een jaar verwijderen?',
    });
    return '$_temp0';
  }

  @override
  String botEmailDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n e-mails verwijderd',
      one: '1 e-mail verwijderd',
      zero: 'Niets om te verwijderen',
    );
    return '$_temp0';
  }

  @override
  String botEmailPerkAddresses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bot-e-mailadressen',
      one: '1 bot-e-mailadres',
    );
    return '$_temp0';
  }

  @override
  String get botEmailPerkWritesNew =>
      'Bots schrijven nieuwe mensen aan per e-mail';

  @override
  String get botEmailPerkRepliesOnly => 'Bots antwoorden jou per e-mail';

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
  String get chatAppsAdd => 'Chatapp koppelen';

  @override
  String get chatAppsEmpty => 'Nog geen chatapps';

  @override
  String get chatAppsHelp =>
      'Laat mensen deze bot berichten sturen via Telegram, e-mail, sms, Slack, WhatsApp, Messenger, Feishu of iMessage. De bot antwoordt alleen mensen op de toegestane lijst; iedereen daarbuiten wordt hier gelogd.';

  @override
  String get chatAppsAddHelp =>
      'Plak de inloggegevens uit de ontwikkelaarsinstellingen van de app. Ze worden versleuteld opgeslagen en nooit meer getoond.';

  @override
  String get chatAppsKind => 'App';

  @override
  String get chatAppsSenders => 'Toegestane afzenders';

  @override
  String get chatAppsSendersHelp =>
      'Eén per regel: e-mailadressen (of *@bedrijf.nl), telefoonnummers of gebruikers-id\'s. Weet je een id niet zeker? Laat het leeg, stuur de bot een bericht en kopieer de id uit Activiteit.';

  @override
  String get chatAppsMac => 'Mac';

  @override
  String get chatAppsNoMac =>
      'Zet eerst “Deze computer voor bots gebruiken” aan met Berichten toegestaan in de desktop-app op je Mac.';

  @override
  String chatAppsConnected(String name) {
    return '$name is gekoppeld';
  }

  @override
  String get chatAppsTelegramDone =>
      'Telegram stuurt hier al berichten naartoe. Stuur je bot een bericht om het te proberen.';

  @override
  String get chatAppsPasteUrl =>
      'Plak dit adres in de webhookinstellingen van de app.';

  @override
  String get chatAppsWebhookUrl => 'Webhookadres';

  @override
  String get chatAppsVerifyToken => 'Verificatietoken';

  @override
  String chatAppsAllowed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString toegestane afzenders',
      one: '1 toegestane afzender',
      zero: 'Niemand toegestaan',
    );
    return '$_temp0';
  }

  @override
  String get chatAppsActivity => 'Activiteit';

  @override
  String get chatAppsNoActivity => 'Nog geen berichten.';

  @override
  String get chatAppsIgnored => 'Genegeerd: staat niet op de toegestane lijst';

  @override
  String get chatAppsAllow => 'Toestaan';

  @override
  String chatAppsSenderAllowed(String sender) {
    return '$sender kan deze bot nu berichten sturen';
  }

  @override
  String get chatAppsRoutine => 'Routine gestart';

  @override
  String get chatAppsFailed => 'Kon niet versturen';

  @override
  String get chatAppsSent => 'Verzonden';

  @override
  String get chatAppsAnswered => 'Beantwoord';

  @override
  String get chatAppsRemove => 'Loskoppelen';

  @override
  String get chBotToken => 'Bot-token';

  @override
  String get chAddress => 'E-mailadres';

  @override
  String get chApiKey => 'API-sleutel';

  @override
  String get chSigningSecret => 'Ondertekeningsgeheim';

  @override
  String get chPhoneNumber => 'Telefoonnummer';

  @override
  String get chAccountSid => 'Account-SID';

  @override
  String get chAuthToken => 'Auth-token';

  @override
  String get chPhoneNumberId => 'Telefoonnummer-id';

  @override
  String get chAccessToken => 'Toegangstoken';

  @override
  String get chAppSecret => 'App-geheim';

  @override
  String get chPageToken => 'Paginatoegangstoken';

  @override
  String get chAppId => 'App-id';

  @override
  String get chEncryptKey => 'Versleutelingssleutel';

  @override
  String get chVerificationToken => 'Verificatietoken';

  @override
  String get chPublicKey => 'Openbare sleutel';

  @override
  String get chTrackerUser => 'Gebruikers-id van de bot in de tracker';

  @override
  String get chSiteUrl => 'Site-adres (https://…)';

  @override
  String get chAccountEmail => 'E-mailadres van account';

  @override
  String get routineMessage => 'Wanneer er een passend bericht binnenkomt';

  @override
  String get triggerMessage => 'Berichten';

  @override
  String get messageTriggerHelp =>
      'Start wanneer een e-mail of chatbericht aan deze bot overeenkomt. Koppel de app eerst bij Chatapps.';

  @override
  String get messageTriggerAnyApp => 'Elke app';

  @override
  String get messageTriggerSender => 'Van (adres, nummer of *@bedrijf.nl)';

  @override
  String get messageTriggerSubject => 'Onderwerp bevat';

  @override
  String get messageTriggerWords => 'Bericht bevat';

  @override
  String callIncoming(String name) {
    return '$name belt';
  }

  @override
  String get callAnswer => 'Opnemen';

  @override
  String get callDecline => 'Weigeren';

  @override
  String get callFullScreenTitle => 'Gesprekken op het toegangsscherm';

  @override
  String get callFullScreenOff =>
      'Uit: een oproep van een bot verschijnt alleen als melding. Tik om oproepen op het volledige scherm te laten overgaan.';

  @override
  String get encryption => 'Inhoud versleutelen';

  @override
  String get encryptionHelp =>
      'Berichten, herinneringen, tickets, pagina\'s en kennis worden versleuteld voordat ze worden opgeslagen, met de eigen sleutel van deze werkruimte. Zoeken zoekt dan op titels en betekenis, niet op exacte woorden in versleutelde tekst.';

  @override
  String get encryptionOff => 'Uit';

  @override
  String get encryptionUnavailable =>
      'Niet beschikbaar: deze server heeft geen versleutelingssleutel ingesteld';

  @override
  String get encryptionEncrypting =>
      'Aanzetten: versleutelen wat al is opgeslagen';

  @override
  String get encryptionOnServer => 'Aan, met de sleutel van de server';

  @override
  String get encryptionOnKms => 'Aan, met AWS KMS';

  @override
  String get encryptionDecrypting =>
      'Uitzetten: ontsleutelen wat is opgeslagen';

  @override
  String get encryptionConfirm =>
      'Inhoud wordt versleuteld met de sleutel van deze werkruimte. Als de werkruimte wordt verwijderd, wordt de sleutel vernietigd en kan de inhoud niet worden hersteld. Zoeken op exacte woorden werkt niet meer op versleutelde tekst.';

  @override
  String get encryptionTurnOn => 'Aanzetten';

  @override
  String get encryptionRotate => 'Sleutel rouleren';

  @override
  String get encryptionKeyManaged =>
      'Casama maakt en bewaart de sleutel van deze werkruimte voor je, verpakt met de eigen sleutel van de server. Je hoeft niets op te slaan of te kopiëren.';

  @override
  String get encryptionRotateTitle => 'De sleutel rouleren?';

  @override
  String get encryptionRotateBody =>
      'De werkruimtesleutel wordt opnieuw verpakt met de huidige sleutel van de server. Je inhoud blijft leesbaar en niets hoeft opnieuw versleuteld te worden. Doe dit na het wijzigen van de serversleutel, of volgens een schema.';

  @override
  String get encryptionRotateHelp =>
      'Verpakt de werkruimtesleutel opnieuw met de huidige sleutel van de server';

  @override
  String encryptionRotatedWhen(String when) {
    return 'Laatst gerouleerd: $when';
  }

  @override
  String get memoryBackend => 'Waar geheugen wordt bewaard';

  @override
  String get memoryBuiltIn => 'Ingebouwd';

  @override
  String get memoryBackendHelp => 'Langetermijngeheugen van bots';

  @override
  String get memoryBackendSheetHelp =>
      'Bewaar het geheugen van je bots in Honcho of Supermemory met je eigen account. Het geheugenscherm, exports en verwijderen werken hetzelfde.';

  @override
  String get memoryHonchoWorkspace => 'Honcho-werkruimte';

  @override
  String get memoryHonchoWorkspaceHelp =>
      'Laat leeg om een werkruimte te gebruiken die voor deze Casama-werkruimte is gemaakt';

  @override
  String get memoryBaseUrl => 'Serveradres (optioneel)';

  @override
  String get memoryBaseUrlHelp =>
      'Alleen voor een zelf gehoste Honcho of Supermemory';

  @override
  String get memoryCopyExisting => 'Huidige herinneringen overzetten';

  @override
  String get memoryUseBuiltIn => 'Ingebouwd geheugen weer gebruiken';

  @override
  String get providerHintData => 'betaalde gegevens (plekken, e-mails, SEO)';

  @override
  String get kindA2a => 'AI-agent (A2A)';

  @override
  String get a2aAgentUrl => 'Agentadres of agentkaart-URL';

  @override
  String get a2aAgentToken => 'Toegangstoken (optioneel)';

  @override
  String get a2a => 'Agent-to-Agent (A2A)';

  @override
  String get a2aHelp =>
      'Externe agents kunnen taken geven aan bots die je publiceert.';

  @override
  String get chromeExtensionSwitch => 'Casama voor Chrome';

  @override
  String get chromeExtensionSwitchHelp =>
      'Leden kunnen de browserextensie gebruiken met deze werkruimte.';

  @override
  String get chromeActSwitch => 'Bots in browsers van leden';

  @override
  String get chromeActSwitchHelp =>
      'Leden kunnen bots pagina\'s laten openen en handelen in hun eigen Chrome, in een tabgroep die ze kunnen stoppen.';

  @override
  String get a2aPublish => 'Publiceren als A2A-agent';

  @override
  String get a2aPublishHelp =>
      'Externe agents met een werkruimte-API-sleutel kunnen deze bot taken geven.';

  @override
  String get a2aWorkspaceOff =>
      'Zet agent-to-agent eerst aan in de werkruimte-instellingen.';

  @override
  String get a2aCardUrl => 'Agentkaart';

  @override
  String get phoneCalls => 'Telefoongesprekken';

  @override
  String get phoneCallsHelp =>
      'Laat bots bedrijven voor je bellen via je Twilio-account. Elk gesprek vraagt het eerst volgens de gebruikelijke goedkeuringen.';

  @override
  String get twilioSid => 'Account-SID';

  @override
  String get twilioToken => 'Auth-token';

  @override
  String get twilioFrom => 'Oproepen komen van';

  @override
  String get phoneCallsPersonal => 'Bellen naar persoonlijke nummers toestaan';

  @override
  String get phoneCallsCap => 'Gesprekken per dag';

  @override
  String get phoneCallsOff => 'Niet gekoppeld';

  @override
  String get outCall => 'Bellen';

  @override
  String get outCallRinging => 'Gaat over…';

  @override
  String get outCallLive => 'In gesprek';

  @override
  String outCallEnded(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'Beëindigd na $secondsString s';
  }

  @override
  String get outCallEndedByYou => 'Je hebt het gesprek beëindigd';

  @override
  String get outCallTakenOver => 'Je hebt het gesprek overgenomen';

  @override
  String get outCallFailed => 'Niet doorgekomen';

  @override
  String get outCallNothingYet => 'Nog niets gezegd.';

  @override
  String get outCallTakeOver => 'Overnemen';

  @override
  String get outCallEnd => 'Gesprek beëindigen';

  @override
  String get outCallYourPhone => 'Je telefoonnummer';

  @override
  String get outCallYourPhoneHelp =>
      'Internationale notatie, zoals +31612345678. Laat leeg om het opgeslagen nummer te gebruiken.';

  @override
  String get payments => 'Betalingen';

  @override
  String get paymentsHelp =>
      'Laat bots winkeliers betalen met virtuele kaarten voor eenmalig gebruik die je elke keer zelf goedkeurt. Gebruik je eigen Stripe Issuing-account.';

  @override
  String paymentsOn(String spent, String cap) {
    return '$spent besteed deze maand van $cap';
  }

  @override
  String get paymentsSheetHelp =>
      'Je keurt elke kaart goed met het getoonde bedrag. Een kaart werkt één keer bij die winkelier, een uur lang, en nooit voor effecten, crypto, cadeaubonnen of overschrijvingen.';

  @override
  String get paymentsStripeKey => 'Stripe secret key (met Issuing)';

  @override
  String get paymentsWebhookSecret => 'Webhook-ondertekeningsgeheim';

  @override
  String get paymentsWebhook => 'Richt hier een Stripe-webhook op';

  @override
  String get paymentsCardholder => 'Naam op kaarten';

  @override
  String get paymentsAddress => 'Factuuradres';

  @override
  String get paymentsCity => 'Plaats';

  @override
  String get paymentsState => 'Provincie of regio';

  @override
  String get paymentsZip => 'Postcode';

  @override
  String get paymentsCountry => 'Land (2 letters)';

  @override
  String get paymentsCap => 'Werkruimtelimiet per maand (USD)';

  @override
  String get paymentsBotCap => 'Limiet per bot per maand (USD)';

  @override
  String get links => 'Gekoppelde bots';

  @override
  String get linksRow => 'Koppelen met de bot van een vertrouwd contact';

  @override
  String get linksHelp =>
      'Je bot kan de bot van een gekoppeld contact vragen naar bijvoorbeeld een tijdslot voor een etentje. Elke bot antwoordt volgens de regels van zijn eigen persoon en deelt alleen wat nodig is; jullie zien beiden elke uitwisseling.';

  @override
  String get linksEmpty => 'Nog geen gekoppelde bots';

  @override
  String get linksInvite => 'Contact uitnodigen';

  @override
  String get linksContactName => 'Naam van contact';

  @override
  String get linksInviteReady => 'Deze uitnodiging versturen';

  @override
  String get linksInviteHelp =>
      'Stuur hem naar je contact. Diegene accepteert hem in Casama met een van de eigen bots. Hij werkt één keer, gedurende 7 dagen.';

  @override
  String get linksAccept => 'Uitnodiging accepteren';

  @override
  String get linksAcceptHelp =>
      'Plak de uitnodiging die je contact je stuurde.';

  @override
  String get linksInviteText => 'Uitnodiging';

  @override
  String linksActive(String bot) {
    return 'Gekoppeld met $bot';
  }

  @override
  String get linksPending => 'Wacht tot je contact accepteert';

  @override
  String get linksRevoked => 'Losgekoppeld';

  @override
  String get linksExchanges => 'Uitwisselingen';

  @override
  String get linksNoExchanges => 'Nog niets gevraagd.';

  @override
  String get linksNoAnswer => 'Geen antwoord';

  @override
  String get linksWorking => 'Bezig…';

  @override
  String get linksRevoke => 'Loskoppelen';

  @override
  String get wakeWord => 'Activeerwoord';

  @override
  String get wakeWordRow =>
      'Zeg een zinnetje om een spraakgesprek met een bot te starten';

  @override
  String wakeWordOnRow(String phrase) {
    return 'Luisteren naar “$phrase”';
  }

  @override
  String get wakeWordHelp =>
      'Zolang Casama open is, luistert dit apparaat naar jouw zinnetje en start een live spraakgesprek met de bot die je kiest.';

  @override
  String get wakeWordListen => 'Luisteren naar het activeerwoord';

  @override
  String get wakeWordPhrase => 'Zinnetje';

  @override
  String get wakeWordPhraseHelp => 'Twee of drie woorden, zoals “hey casama”';

  @override
  String get wakeWordBot => 'Deze bot bellen';

  @override
  String get wakeWordDownloading => 'Model op apparaat downloaden…';

  @override
  String get wakeWordTest => 'Zinnetje testen';

  @override
  String get wakeWordTesting => 'Luisteren… zeg je zinnetje';

  @override
  String get wakeWordHeard => 'Gehoord!';

  @override
  String get wakeWordStopTest => 'Stoppen';

  @override
  String get wakeWordPrivacy =>
      'Luisteren gebeurt op dit apparaat met een opensourcemodel (ongeveer 18 MB, één keer gedownload). Er wordt niets verstuurd totdat het spraakgesprek begint.';

  @override
  String get secretStore => 'Waar geheimen worden bewaard';

  @override
  String get secretStoreVault => 'De kluis van deze server';

  @override
  String get secretStoreHelp =>
      'Bewaar de benoemde geheimen van bots in je eigen Infisical-project. Casama bewaart alleen de naam van elk geheim en waar het gebruikt mag worden.';

  @override
  String get secretStoreSite => 'Infisical-adres';

  @override
  String get secretStoreProject => 'Project-ID';

  @override
  String get secretStoreEnv => 'Omgeving';

  @override
  String get secretStoreClientId => 'Machine-identity client-ID';

  @override
  String get secretStoreClientSecret => 'Client secret';

  @override
  String get secretStoreMove => 'Huidige geheimen naar Infisical verplaatsen';

  @override
  String get secretStoreBack => 'De kluis van deze server weer gebruiken';

  @override
  String get localServer => 'Casama op deze computer draaien';

  @override
  String get setupTitleMac => 'Casama instellen op deze Mac';

  @override
  String get setupTitle => 'Casama instellen op deze computer';

  @override
  String get setupEntryMac => 'Uitvoeren op deze Mac';

  @override
  String get setupEntry => 'Uitvoeren op deze computer';

  @override
  String get setupEntryHelp =>
      'Je eigen privéserver op deze computer. Gratis voor persoonlijk gebruik.';

  @override
  String get setupStepDocker => 'Docker';

  @override
  String get setupStepServer => 'Server';

  @override
  String get setupStepAccount => 'Account';

  @override
  String get setupStepModel => 'AI-model';

  @override
  String get setupStepPhone => 'Telefoon';

  @override
  String get setupDockerChecking => 'Docker controleren…';

  @override
  String get setupDockerMissingTitle => 'Installeer eerst Docker';

  @override
  String get setupDockerMissingBodyMac =>
      'De server van Casama draait in Docker Desktop, een gratis app die hem gescheiden houdt van de rest van je Mac.';

  @override
  String get setupDockerMissingBodyLinux =>
      'De server van Casama draait in Docker, wat hem gescheiden houdt van de rest van je computer.';

  @override
  String get setupDockerGetMac => 'Docker Desktop downloaden';

  @override
  String get setupDockerGetLinux => 'Installatiegids van Docker openen';

  @override
  String get setupDockerStep1 =>
      'Open het gedownloade bestand en sleep Docker naar Programma\'s.';

  @override
  String get setupDockerStep2 => 'Open Docker en accepteer de voorwaarden.';

  @override
  String get setupDockerStep3 =>
      'Kom hier terug. Deze pagina gaat vanzelf verder.';

  @override
  String get setupDockerWaiting => 'Wachten op Docker…';

  @override
  String get setupDockerStoppedTitle => 'Docker moet actief zijn';

  @override
  String get setupDockerStoppedBodyMac =>
      'Docker is geïnstalleerd maar niet geopend. Zodra het is gestart, wat een minuut kan duren, gaat deze pagina vanzelf verder.';

  @override
  String get setupDockerStoppedBodyLinux =>
      'Docker is geïnstalleerd maar draait niet. Start het met deze opdracht, dan gaat deze pagina vanzelf verder.';

  @override
  String get setupDockerOpen => 'Docker openen';

  @override
  String get setupDockerOpening => 'Docker starten…';

  @override
  String get setupDockerPermissionTitle => 'Docker heeft je toestemming nodig';

  @override
  String get setupDockerPermissionBody =>
      'Docker draait, maar je gebruiker mag het niet gebruiken. Voer deze opdracht uit en log daarna uit en weer in.';

  @override
  String get setupDockerComposeTitle => 'Docker mist Compose';

  @override
  String get setupDockerComposeBody =>
      'Deze Docker heeft geen Compose v2. Docker Desktop bevat dat al; op Linux installeer je het pakket docker-compose-plugin.';

  @override
  String get setupStepSkipped => 'Overgeslagen';

  @override
  String get setupArtDocker => 'Eerst de doos waarin je server woont.';

  @override
  String get setupArtServer => 'Je thuis bouwen. Dit is het lange stuk.';

  @override
  String get setupArtAccount => 'Je server draait!';

  @override
  String get setupArtModel => 'Geef hem nu een brein.';

  @override
  String get setupArtPhone => 'Laatste stap: neem hem met je mee.';

  @override
  String get setupDockerSlowTitle => 'Duurt het even?';

  @override
  String get setupDockerSlowMenuBar =>
      'Kijk naar de walvis in de menubalk. Docker is klaar zodra hij stopt met bewegen.';

  @override
  String get setupDockerSlowTerms =>
      'Als Docker een venster toont waarin je de voorwaarden moet accepteren, rond dat eerst af. Inloggen bij Docker is optioneel.';

  @override
  String get setupDockerSlowRestart =>
      'Nog steeds vast? Sluit Docker via het menu en klik op Opnieuw controleren.';

  @override
  String get setupDockerSlowInstalled =>
      'Al geïnstalleerd? Open Docker één keer vanuit Programma\'s zodat het zichzelf kan instellen.';

  @override
  String get setupDockerSlowOther =>
      'Gebruik je OrbStack of Colima? Start die. Casama werkt met elke Docker die op docker info reageert.';

  @override
  String get setupDockerSlowTerminal =>
      'Voer docker info uit in een terminal om te zien wat Docker zegt.';

  @override
  String setupDockerSlowSaw(String detail) {
    return 'Docker zei: $detail';
  }

  @override
  String get setupDockerRecheck => 'Opnieuw controleren';

  @override
  String get setupDockerGuide => 'Handleiding voor probleemoplossing';

  @override
  String setupDiskLow(String gb, String need) {
    return 'Er is nog maar $gb GB schijfruimte vrij. De server heeft ongeveer $need GB nodig.';
  }

  @override
  String get setupServerTitle => 'Download en start je server';

  @override
  String get setupServerBody =>
      'Een download van ongeveer 2,5 GB die de eerste keer 5 tot 10 minuten duurt, en daarna ongeveer 10 GB schijfruimte. Je kunt je computer gewoon blijven gebruiken.';

  @override
  String setupServerBodySized(String download, String disk) {
    return 'Een download van $download GB, en daarna ongeveer $disk GB schijfruimte. De eerste keer duurt 5 tot 10 minuten. Je kunt je computer gewoon blijven gebruiken.';
  }

  @override
  String get setupServerBodyNothing =>
      'Alles wat nodig is staat al op deze computer, dus hij start binnen een minuut of twee.';

  @override
  String get setupServerStart => 'Starten';

  @override
  String get setupServerStageDownload => 'Server downloaden';

  @override
  String get setupServerStagePrepare => 'Klaarmaken';

  @override
  String get setupServerStageParts => 'Onderdelen downloaden';

  @override
  String setupServerDownloaded(int megabytes) {
    return '$megabytes MB tot nu toe';
  }

  @override
  String get setupServerStagePartsNote => 'De langste stap';

  @override
  String setupServerPartsCount(int done, int total) {
    return '$done van $total gedownload';
  }

  @override
  String get setupServerStageStart => 'Starten';

  @override
  String get setupServerStageWait => 'Wachten op reactie';

  @override
  String get setupServerKeepOpen => 'Houd Casama open totdat dit klaar is.';

  @override
  String get setupServerFailed => 'De server is niet gestart.';

  @override
  String get setupServerConnecting => 'Klaar. Verbinden…';

  @override
  String get setupShowDetails => 'Details tonen';

  @override
  String get setupHideDetails => 'Details verbergen';

  @override
  String get setupAccountTitle => 'Account aanmaken';

  @override
  String get setupAccountBody =>
      'Dit account bestaat alleen op deze computer en is eigenaar van deze server. Er wordt geen e-mail gestuurd.';

  @override
  String get setupAccountName => 'Je naam';

  @override
  String get setupAccountNameMissing => 'Vul je naam in';

  @override
  String get setupAccountCreate => 'Account aanmaken';

  @override
  String get setupAccountHave => 'Ik heb hier al een account';

  @override
  String get setupAccountNew => 'In plaats daarvan een nieuw account aanmaken';

  @override
  String get setupAccountSignInTitle => 'Log in bij je server';

  @override
  String get setupAccountSignInBody =>
      'Gebruik het account dat je op deze server hebt aangemaakt.';

  @override
  String get setupAccountClosed =>
      'Deze server heeft al een eigenaar. Log in met dat account.';

  @override
  String get setupAccountPreparing => 'Je ruimte klaarmaken…';

  @override
  String get setupModelTitle => 'Geef je bots een model';

  @override
  String get setupModelBody =>
      'Bots hebben een AI-model nodig om mee te denken. Log in met een ChatGPT-abonnement, of plak een sleutel van OpenRouter, Google of een andere provider.';

  @override
  String get setupSkip => 'Nu overslaan';

  @override
  String get setupPhoneTitle => 'Koppel je telefoon';

  @override
  String get setupPhoneBody =>
      'Casama Link geeft deze computer een privéadres, zodat je telefoon hem overal kan bereiken. Je keurt dit één keer goed met een gratis Casama Cloud-account. Je chats blijven op deze computer.';

  @override
  String get setupPhoneTurnOn => 'Geef deze computer een adres';

  @override
  String get setupPhoneScanTitle => 'Scan dit met de camera van je telefoon';

  @override
  String get setupPhoneScanBody =>
      'Dit opent Casama op de telefoon en logt je in. Als Casama nog niet op de telefoon staat, geeft de pagina die opent aan waar je de app kunt downloaden.';

  @override
  String get setupPhoneWaiting => 'Wachten op je telefoon…';

  @override
  String get setupPhoneConnected => 'Telefoon gekoppeld';

  @override
  String get setupPhoneConnectedBody =>
      'Je telefoon is ingelogd. Toon een nieuwe code om nog een apparaat toe te voegen.';

  @override
  String get setupPhoneOwnerOnly =>
      'Alleen de eigenaar van deze server kan hem een adres geven.';

  @override
  String get setupFinish => 'Voltooien';

  @override
  String get setupCardTitle => 'Configuratie voltooien';

  @override
  String get setupCardModel =>
      'Voeg een AI-model toe zodat je bots kunnen antwoorden.';

  @override
  String get setupCardPhone => 'Koppel je telefoon aan deze computer.';

  @override
  String get setupCardOpen => 'Doorgaan met instellen';

  @override
  String get desktopUsers => 'Bureaubladgebruikers tegelijk';

  @override
  String get desktopUsersHelp =>
      'Bots op deze teamcomputer delen één scherm. Andere bots wachten (en blijven doorwerken met de shell, bestanden en browser) terwijl het scherm in gebruik is.';

  @override
  String desktopUsersCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bots',
      one: '1 bot',
    );
    return '$_temp0';
  }

  @override
  String deviceAccessAsk(String kind, String bot) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': '$bot wil graag je agenda gebruiken',
      'reminders': '$bot wil graag je herinneringen gebruiken',
      'contacts': '$bot wil graag je contacten gebruiken',
      'places': '$bot wil graag je plekken gebruiken',
      'photos': '$bot wil graag je foto\'s gebruiken',
      'health': '$bot wil graag je gezondheidsgegevens gebruiken',
      'notifications': '$bot wil graag je meldingen gebruiken',
      'activity': '$bot wil graag je computeractiviteit gebruiken',
      'browserTab': '$bot wil graag je huidige browsertabblad gebruiken',
      'browserHistory':
          '$bot wil graag je browsergeschiedenis en bladwijzers gebruiken',
      'alarm': '$bot wil graag je wekkers gebruiken',
      'home': '$bot wil graag je Woning-accessoires gebruiken',
      'other': '$bot wil graag je apparaatgegevens gebruiken',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessHelp =>
      'Alleen in je eigen chats. Je kunt dit op elk moment stoppen in Instellingen → Apparaatkoppelingen.';

  @override
  String deviceAccessGranted(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Toegestaan om je agenda te gebruiken',
      'reminders': 'Toegestaan om je herinneringen te gebruiken',
      'contacts': 'Toegestaan om je contacten te gebruiken',
      'places': 'Toegestaan om je plekken te gebruiken',
      'photos': 'Toegestaan om je foto\'s te gebruiken',
      'health': 'Toegestaan om je gezondheidsgegevens te gebruiken',
      'notifications': 'Toegestaan om je meldingen te gebruiken',
      'activity': 'Toegestaan om je computeractiviteit te gebruiken',
      'browserTab': 'Toegestaan om je huidige browsertabblad te gebruiken',
      'browserHistory':
          'Toegestaan om je browsergeschiedenis en bladwijzers te gebruiken',
      'alarm': 'Toegestaan om je wekkers te gebruiken',
      'home': 'Toegestaan om je Woning-accessoires te gebruiken',
      'other': 'Toegestaan om je apparaatgegevens te gebruiken',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessSkipped => 'Niet gedeeld';

  @override
  String get deviceKindCalendar => 'agenda';

  @override
  String get deviceKindReminders => 'herinneringen';

  @override
  String get deviceKindContacts => 'contacten';

  @override
  String get deviceKindPlaces => 'plekken';

  @override
  String get deviceKindPhotos => 'foto\'s';

  @override
  String get deviceKindHealth => 'gezondheidsgegevens';

  @override
  String get deviceKindNotifications => 'meldingen';

  @override
  String get deviceKindActivity => 'computeractiviteit';

  @override
  String get deviceKindBrowserTab => 'huidig browsertabblad';

  @override
  String get deviceKindBrowserHistory => 'browsergeschiedenis en bladwijzers';

  @override
  String get deviceKindAlarm => 'wekkers';

  @override
  String get deviceKindHome => 'Woning-accessoires';

  @override
  String get deviceBrowserAsks => 'Wat bots aan je browser mogen vragen';

  @override
  String get deviceBrowserAsksHelp =>
      'Casama voor Chrome beantwoordt deze live en er wordt niets bewaard. Zet ze aan of uit in de instellingen van de extensie.';

  @override
  String deviceBrowserAskRevoke(String bot) {
    return '$bot niet meer laten vragen';
  }

  @override
  String get deviceConnections => 'Apparaatkoppelingen';

  @override
  String get deviceConnectionsHelp =>
      'Deel gegevens van dit apparaat met je bots. Elke soort staat uit totdat je die aanzet, en alleen bots die je toestaat kunnen ze lezen, alleen in je eigen chats.';

  @override
  String get deviceConnectionsNone =>
      'Dit apparaat kan nog geen gegevens delen. Open Casama op je telefoon en zet aan wat je wilt delen.';

  @override
  String get deviceKeepFor => 'Bewaren voor';

  @override
  String get deviceKeepLiveOnly => 'Alleen live';

  @override
  String deviceKeepDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get devicePrivateModel => 'Alleen privémodellen';

  @override
  String get devicePrivateModelHelp =>
      'Alleen bots op een lokaal model kunnen het lezen';

  @override
  String get deviceNoBots =>
      'Nog geen bots. Een bot vraagt het zodra die dit nodig heeft, of sta er nu een toe.';

  @override
  String get deviceAllowBot => 'Een bot toestaan';

  @override
  String deviceAllowBotAsk(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'Welke bot mag je agenda lezen?',
      'reminders': 'Welke bot mag je herinneringen lezen?',
      'contacts': 'Welke bot mag je contacten lezen?',
      'places': 'Welke bot mag je plekken lezen?',
      'photos': 'Welke bot mag je foto\'s lezen?',
      'health': 'Welke bot mag je gezondheidsgegevens lezen?',
      'notifications': 'Welke bot mag je meldingen lezen?',
      'activity': 'Welke bot mag je computeractiviteit lezen?',
      'browserTab': 'Welke bot mag je huidige browsertabblad lezen?',
      'browserHistory':
          'Welke bot mag je browsergeschiedenis en bladwijzers lezen?',
      'alarm': 'Welke bot mag je wekkers lezen?',
      'home': 'Welke bot mag je Woning-accessoires lezen?',
      'other': 'Welke bot mag je apparaatgegevens lezen?',
    });
    return '$_temp0';
  }

  @override
  String get devicePermissionDenied =>
      'Casama heeft geen toestemming. Sta dit toe in de systeeminstellingen en probeer het opnieuw.';

  @override
  String get deviceOtherDevices => 'Je andere apparaten';

  @override
  String get deviceForget => 'Dit apparaat vergeten';

  @override
  String get deviceBrowsers => 'Browsers die bots mogen gebruiken';

  @override
  String get deviceBrowsersHelp =>
      'Gekoppeld in Casama voor Chrome. Bots die je toestaat werken daar in een eigen tabgroep, ingelogd als jij.';

  @override
  String deviceBrowserBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bots',
      one: '1 bot',
      zero: 'Nog geen bots',
    );
    return '$_temp0';
  }

  @override
  String get deviceBrowserOnline => 'Online';

  @override
  String get deviceBrowserOffline => 'Offline';

  @override
  String get deviceBrowserUnpair => 'Deze browser loskoppelen';

  @override
  String get deviceBrowserAllBots => 'Alle bots';

  @override
  String get deviceChromeNotPaired => 'Casama voor Chrome: niet gekoppeld';

  @override
  String get deviceChromeHowToPair =>
      'Installeer Casama voor Chrome, log in en open daarna Meer → “Laat bots deze browser gebruiken”.';

  @override
  String get deviceConnectionsRowHelp =>
      'Agenda, contacten en meer van dit apparaat';

  @override
  String get healthExtraCycle => 'Cyclustracking';

  @override
  String get healthExtraGlucose => 'Bloedglucose';

  @override
  String get healthExtraBloodPressure => 'Bloeddruk';

  @override
  String get appleHealth => 'Apple Gezondheid';

  @override
  String get appleHealthAbout =>
      'Leest dagelijkse samenvattingen van je slaap, activiteit, work-outs en hart uit Apple Gezondheid (HealthKit), alleen wanneer dit aan staat. Casama schrijft nooit naar Apple Gezondheid.';

  @override
  String get healthNotMedical =>
      'Alleen dagelijkse samenvattingen (slaap, activiteit, work-outs, hart). Bots beschrijven hoe dit zich verhoudt tot wat voor jou normaal is en geven nooit medisch advies.';

  @override
  String get healthNeedsEncryption =>
      'Gezondheidsgegevens vereisen versleuteling bij opslag. Zet dit aan voor een werkruimte waarvan jij eigenaar bent en probeer het opnieuw.';

  @override
  String get placeAddHere => 'Toevoegen waar ik nu ben';

  @override
  String get placeName => 'Geef deze plek een naam (Thuis, Werk, Sportschool)';

  @override
  String get placeNoLocation =>
      'Je locatie is niet beschikbaar. Sta locatie toe voor Casama en probeer het opnieuw.';

  @override
  String get placesHelp =>
      'Bots horen wanneer je aankomt op of vertrekt vanaf deze plekken. Alleen de naam van de plek en het tijdstip worden gedeeld, nooit je route.';

  @override
  String get watchedAppsHelp =>
      'Alleen meldingen van deze apps worden gedeeld. Eenmalige codes worden verborgen voordat er iets je telefoon verlaat.';

  @override
  String get watchedAppAdd => 'App toevoegen (naam of pakket-id)';

  @override
  String get providerHintMaps => 'reistijden voor vertrekherinneringen';

  @override
  String routineDevice(String event, String detail) {
    return 'Op je telefoon: $event $detail';
  }

  @override
  String get ctxSelection => 'Geselecteerde tekst';

  @override
  String get ctxAddScreenshot => 'Schermafbeelding toevoegen';

  @override
  String get ctxScreenshotAdded => 'Schermafbeelding toegevoegd';

  @override
  String get ctxScreenshotFailed =>
      'Kon geen schermafbeelding maken. Sta schermopname toe voor Casama in je systeeminstellingen.';

  @override
  String get watchedFolders => 'Bewaakte mappen';

  @override
  String get watchedFoldersHelp =>
      'Een nieuw bestand in een van deze mappen kan een routine starten (bijvoorbeeld nieuwe pdf\'s in Downloads archiveren). Alleen de bestandsnaam wordt gedeeld; bots lezen het bestand alleen als ze op deze computer werken.';

  @override
  String get whyTitle => 'Waarom zie ik dit?';

  @override
  String whyData(String data) {
    return 'Gebruikt: $data';
  }

  @override
  String whyUrgency(String urgency) {
    return 'Urgentie: $urgency';
  }

  @override
  String get heldMeeting =>
      'Dit heeft gewacht terwijl je in een vergadering zat en kwam mee met je briefing.';

  @override
  String get heldFocus =>
      'Dit heeft gewacht terwijl Focus aan stond en kwam mee met je briefing.';

  @override
  String get heldDriving =>
      'Dit heeft gewacht terwijl je aan het rijden was en kwam mee met je briefing.';

  @override
  String get heldCap =>
      'De bot had vandaag al 5 berichten gestuurd, dus dit wachtte op je briefing.';

  @override
  String get heldLow =>
      'Dit was niet urgent, dus het wachtte op je briefing in plaats van je telefoon te laten trillen.';

  @override
  String get lessLikeThis => 'Minder zoals dit';

  @override
  String get lessLikeThisDone => 'Begrepen, minder zoals dit';

  @override
  String get widgetStatusWorking => 'Bezig…';

  @override
  String get widgetStatusOff => 'Uitgezet';

  @override
  String get adminNoWorkspaces => 'No workspaces yet';

  @override
  String get suspendedByInstanceOwner =>
      'Geschorst door de eigenaar van de instantie';

  @override
  String get previewHi => 'Hoi!';

  @override
  String get previewAsk => 'Kun je mijn notities ordenen?';

  @override
  String get previewOnIt => 'Komt goed';

  @override
  String get previewDone => 'Klaar! Ze staan nu in drie mappen.';

  @override
  String get previewMessage => 'Bericht';

  @override
  String get fontPreviewGreeting => 'Goedemorgen';

  @override
  String get photosFromUnsplash => 'Foto\'s van Unsplash';

  @override
  String get showBotSteps => 'Stappen van de bot tonen';

  @override
  String get showBotStepsHelp =>
      'Opdrachten en technische fouten in elke chat.';

  @override
  String get showScreenCard => 'Scherm van de bot tonen tijdens het werk';

  @override
  String get showScreenCardHelp =>
      'Een kleine live-kaart in de chat. Tik erop om op volledig scherm mee te kijken.';

  @override
  String get showReplyUsage => 'Gebruik bij antwoorden tonen';

  @override
  String get showReplyUsageHelp =>
      'Wat elk antwoord kostte, op een regel eronder.';

  @override
  String get openLinksInApp => 'Links openen in de app';

  @override
  String get openLinksInAppHelp =>
      'Weblinks openen in een browser binnen Casama. Uit: ze openen in je standaardbrowser.';

  @override
  String replyUsageTokens(String count) {
    return '$count tokens';
  }

  @override
  String replyUsageOnYourKeys(String amount) {
    return '$amount op je eigen sleutels';
  }

  @override
  String get replyUsageOnPlan => 'Op je ChatGPT-abonnement';

  @override
  String replyUsageSoFar(String amount) {
    return '$amount tot nu toe';
  }

  @override
  String get replyUsageTooltip => 'Wat dit antwoord kostte';

  @override
  String get replyUsageTitle => 'Wat dit antwoord kostte';

  @override
  String get replyUsageFromCredits => 'Vanuit je credits';

  @override
  String get replyUsageYourKeys => 'Op je eigen sleutels';

  @override
  String get replyUsageTotal => 'Totaal';

  @override
  String get replyUsageTime => 'Tijd';

  @override
  String get replyUsageSpeed => 'Snelheid';

  @override
  String replyUsageTps(String rate) {
    return '$rate tok/s';
  }

  @override
  String get replyUsageTokensLabel => 'Tokens';

  @override
  String get replyUsageSteps => 'Stappen';

  @override
  String replyUsageHelpers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Inclusief $n helper-uitvoeringen',
      one: 'Inclusief 1 helper-uitvoering',
    );
    return '$_temp0';
  }

  @override
  String get replyUsageNothing =>
      'Voor dit antwoord is niets in rekening gebracht.';

  @override
  String replyUsageCreditsValue(String price) {
    return '1 credit = $price. Je eigen sleutels en abonnementen worden door hun provider gefactureerd, niet door Casama.';
  }

  @override
  String get replyUsageOpenRun => 'Uitvoering openen';

  @override
  String get replyUsageLoadFailed =>
      'Kon het gebruik van dit antwoord niet laden.';

  @override
  String get replyUsageOurCost => 'Onze kosten';

  @override
  String get replyUsageMargin => 'Marge';

  @override
  String replyUsageItemCost(String amount) {
    return 'Onze kosten $amount';
  }

  @override
  String get replyUsageAdminNote =>
      'Onze kosten en marge worden aan jou getoond omdat je deze server beheert. Niemand anders ziet ze.';

  @override
  String get kindSpeechToText => 'Spraak naar tekst';

  @override
  String get kindVoice => 'Spraakgesprekken';

  @override
  String get kindImages => 'Afbeeldingen';

  @override
  String get kindVideo => 'Video';

  @override
  String get kindSearch => 'Zoekopdrachten op internet';

  @override
  String get kindData => 'Gegevensopzoekingen';

  @override
  String get kindPhone => 'Telefoongesprekken';

  @override
  String get kindApps => 'App-acties';

  @override
  String get activityReady => 'Klaarmaken…';

  @override
  String get activitySearching => 'Zoeken op internet…';

  @override
  String get activityBrowsing => 'Browsen op internet…';

  @override
  String get activityComputer => 'Aan het werk op zijn computer…';

  @override
  String get activityFiles => 'Bestanden doornemen…';

  @override
  String get activityImage => 'Afbeelding maken…';

  @override
  String get activityVideo => 'Video maken…';

  @override
  String get activityMemory => 'Controleren wat bekend is…';

  @override
  String get activityApps => 'Je apps gebruiken…';

  @override
  String get activityScheduling => 'Planning instellen…';

  @override
  String get activityWorking => 'Aan het werk…';

  @override
  String get activityWaitingForScreen => 'Wacht tot je het scherm teruggeeft…';

  @override
  String get runFailedPlain =>
      'Er ging iets mis. Probeer het opnieuw of open Details om te zien waarom.';

  @override
  String get newKeyTitle => 'Kopieer je nieuwe sleutel';

  @override
  String get newKeyHelp =>
      'Deze wordt alleen deze keer getoond. Plak hem in de app die je koppelt en tik op Klaar.';

  @override
  String get copyKey => 'Sleutel kopiëren';

  @override
  String get keyCopied => 'Sleutel gekopieerd';

  @override
  String revokeApiKeyTitle(String name) {
    return '“$name” intrekken?';
  }

  @override
  String get revokeApiKeyBody =>
      'Apps die deze sleutel gebruiken verbreken meteen de verbinding. Dit kan niet ongedaan worden gemaakt; maak een nieuwe sleutel om opnieuw te verbinden.';

  @override
  String unlinkTitle(String name) {
    return '“$name” loskoppelen?';
  }

  @override
  String get unlinkBody =>
      'De bots stoppen meteen met praten met elkaar. Opnieuw koppelen vereist een nieuwe uitnodiging.';

  @override
  String get alreadyMember => 'Je zit al in deze werkruimte.';

  @override
  String get askAdminToInvite =>
      'Alleen eigenaren en beheerders kunnen mensen uitnodigen. Vraag een van hen om een uitnodigingslink.';

  @override
  String get askBeforeJoining => 'Mij vragen voordat mensen deelnemen';

  @override
  String get askBeforeJoiningHelp =>
      'Een beheerder keurt elke persoon goed die de link gebruikt.';

  @override
  String get askToJoin => 'Vragen om deel te nemen';

  @override
  String get customLinks => 'Aangepaste links';

  @override
  String get customLinksHelp =>
      'Links met een eigen rol, vervaldatum of aantal keer gebruik.';

  @override
  String get emailAddresses => 'E-mailadressen';

  @override
  String get emailAddressesHelp =>
      'Plak er een of meer, gescheiden door komma\'s of nieuwe regels.';

  @override
  String get getCode => 'Code ophalen';

  @override
  String get getNewCode => 'Nieuwe code ophalen';

  @override
  String get getStarted => 'Aan de slag';

  @override
  String get welcomeCta => 'Laten we beginnen';

  @override
  String get inviteAsAdmin => 'Uitnodigen als beheerders';

  @override
  String get inviteByEmail => 'Uitnodigen per e-mail';

  @override
  String get inviteExpired => 'Verlopen';

  @override
  String inviteExpires(String when) {
    return 'Verloopt: $when';
  }

  @override
  String get inviteInvalid => 'Deze uitnodiging werkt niet';

  @override
  String get inviteInvalidHelp =>
      'Hij is mogelijk verlopen, opgebruikt of uitgezet. Vraag om een nieuwe.';

  @override
  String get inviteLink => 'Uitnodigingslink';

  @override
  String get inviteLinkApprovalHelp =>
      'Iedereen met deze link kan vragen om deel te nemen. Jij keurt ze hieronder goed.';

  @override
  String get inviteLinkHelp =>
      'Iedereen met deze link kan als lid deelnemen. Deel hem in een chat of e-mail.';

  @override
  String get inviteLinkOrCode => 'Uitnodigingslink of -code';

  @override
  String inviteOtherServer(String host) {
    return 'Deze uitnodiging is voor $host en deze app is verbonden met een andere server.';
  }

  @override
  String get inviteRenewed =>
      'De uitnodiging werkt nog 7 dagen. Stuur de nieuwe link.';

  @override
  String inviteSentTo(String email) {
    return 'Log in met $email om te accepteren.';
  }

  @override
  String inviteShareText(String workspace, String url) {
    return 'Neem deel aan $workspace op Casama: $url';
  }

  @override
  String invitedBy(String name) {
    return '$name heeft je uitgenodigd om deel te nemen';
  }

  @override
  String get invitedToJoin => 'Je bent uitgenodigd om deel te nemen';

  @override
  String invitesSent(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString uitnodigingen verstuurd.',
      one: 'Uitnodiging verstuurd.',
    );
    return '$_temp0';
  }

  @override
  String get joinAsAdmin => 'Je neemt deel als beheerder';

  @override
  String get joinAsMember => 'Je neemt deel als lid';

  @override
  String get joinByDomain => 'Deelnemen via e-maildomein';

  @override
  String get joinByDomainHelp =>
      'Geverifieerde adressen nemen deel zonder uitnodiging.';

  @override
  String joinByDomainSwitch(String domain) {
    return 'Iedereen met een geverifieerd @$domain-e-mailadres kan deelnemen';
  }

  @override
  String get joinByDomainUnavailable =>
      'Beschikbaar wanneer je inlogt met een geverifieerd werk-e-mailadres (niet gmail.com en dergelijke).';

  @override
  String get joinNeedsApproval =>
      'Een beheerder keurt nieuwe mensen goed voordat ze deelnemen.';

  @override
  String get joinRequestSent => 'Verzoek verzonden';

  @override
  String joinRequestSentHelp(String name) {
    return 'Een beheerder van $name bekijkt het. Je krijgt een melding zodra je erin zit.';
  }

  @override
  String get joinWithLinkOrCode => 'Deelnemen met een link of code';

  @override
  String get spacesInvite => 'Mensen uitnodigen';

  @override
  String spacesInviteTo(String name) {
    return 'Naar $name';
  }

  @override
  String get spacesNew => 'Nieuwe werkruimte';

  @override
  String get spacesNewHint => 'Eigen bots, mensen en facturering';

  @override
  String get spacesJoin => 'Deelnemen aan een werkruimte';

  @override
  String get spacesJoinHint => 'Met een uitnodigingslink of -code';

  @override
  String joinWorkspaceNamed(String name) {
    return 'Deelnemen aan $name';
  }

  @override
  String get joinedBotsHelp =>
      'Deze bots staan klaar om te helpen. Zeg hallo tegen een bot om te beginnen.';

  @override
  String get joinedNoBots =>
      'Er zijn hier nog geen bots. Maak er een aan, of kijk eerst even rond.';

  @override
  String memberCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString leden',
      one: '1 lid',
    );
    return '$_temp0';
  }

  @override
  String get members => 'Leden';

  @override
  String openToDomain(String domain) {
    return 'Open voor @$domain';
  }

  @override
  String openWorkspace(String name) {
    return '$name openen';
  }

  @override
  String get pendingInvites => 'Nog niet geaccepteerde uitnodigingen';

  @override
  String get people => 'Mensen';

  @override
  String get workspaceAdvancedSummary =>
      'Geheimen, geheugen, versleuteling, betalingen, MCP';

  @override
  String get peopleAdvancedSummary =>
      'Uitnodigingscode, e-maildomein, aangepaste links';

  @override
  String get inviteLinkToCopy => 'Uitnodigingslink, klaar om te kopiëren';

  @override
  String linkMade(String when) {
    return 'Gemaakt: $when';
  }

  @override
  String get billingAdvancedSummary =>
      'Kosten per server, Casama Link-servers en sleutels';

  @override
  String get billingChargesSummary => 'Kosten per server';

  @override
  String get billingUsageRow => 'Wat bots hebben gebruikt en wat het kostte';

  @override
  String billingUsageSoFar(String amount) {
    return 'Deze maand tot nu toe: $amount';
  }

  @override
  String get usageAdvancedSummary => 'Aantallen tokens, JSON-export';

  @override
  String get peopleHelp => 'Nodig mensen uit en bepaal wie erin mag.';

  @override
  String get peopleRow =>
      'Mensen uitnodigen, verzoeken goedkeuren, leden bekijken';

  @override
  String get qrCode => 'QR-code';

  @override
  String get remove => 'Verwijderen';

  @override
  String get resendInvite => 'Opnieuw versturen';

  @override
  String get resetLink => 'Link opnieuw instellen';

  @override
  String get resetLinkHelp =>
      'De huidige link stopt meteen met werken en je krijgt een nieuwe. Mensen die al lid zijn blijven erin.';

  @override
  String get revokeInvite => 'Uitnodiging annuleren';

  @override
  String scanToJoin(String name) {
    return 'Scan om deel te nemen aan $name';
  }

  @override
  String sendInvitesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString uitnodigingen versturen';
  }

  @override
  String get sendInvitesYourself => 'Verstuur deze uitnodigingen zelf';

  @override
  String get sendInvitesYourselfHelp =>
      'E-mail is niet ingesteld op deze server. Stuur elke persoon een eigen link, zodat diegene met dat adres kan inloggen en deelnemen.';

  @override
  String get signInToJoin => 'Log in om deel te nemen';

  @override
  String get startOwnWorkspace =>
      'In plaats daarvan mijn eigen werkruimte starten';

  @override
  String switchToServer(String host) {
    return 'Overschakelen naar $host';
  }

  @override
  String get waitingToJoin => 'Wacht om deel te nemen';

  @override
  String welcomeToWorkspace(String name) {
    return 'Welkom bij $name';
  }

  @override
  String get workspacesYouCanJoin => 'Werkruimtes waaraan je kunt deelnemen';

  @override
  String get yourTeamIsHere => 'Je team is hier al';

  @override
  String yourTeamIsHereHelp(String domain) {
    return 'Mensen bij $domain gebruiken deze werkruimtes. Neem deel aan een werkruimte, of start er zelf een.';
  }

  @override
  String get inviteCodeCardHelp =>
      'Makkelijk voor te lezen of in te typen. Werkt 48 uur. Mensen vullen hem in bij Deelnemen met een link of code.';

  @override
  String get inviteSomeoneNew => 'Nodig iemand nieuw uit voor de werkruimte';

  @override
  String oauthNeedsHttps(String app, String address) {
    return '$app logt alleen in via een beveiligd adres (https), en deze Casama-server staat op $address. Bied Casama aan via https om inloggen te gebruiken.';
  }

  @override
  String get aboutYou => 'Over jou';

  @override
  String get aboutYouRow => 'Hoe je bots je noemen en wat ze over je weten';

  @override
  String get aboutYouIntro =>
      'Je bots lezen dit zodat ze je bij naam kunnen noemen en antwoorden zoals jij het prettig vindt. Alleen jij kunt dit zien.';

  @override
  String get photoChange => 'Profielfoto wijzigen';

  @override
  String get photoTake => 'Foto maken';

  @override
  String get photoChoose => 'Foto kiezen';

  @override
  String get photoUseGoogle => 'Mijn Google-foto gebruiken';

  @override
  String get photoRemove => 'Foto verwijderen';

  @override
  String get photoUnreadable =>
      'Dat bestand is geen foto die Casama kan gebruiken. Probeer een JPEG of PNG.';

  @override
  String get whatToCallYou => 'Hoe mogen bots je noemen?';

  @override
  String get pronounsOptional => 'Voornaamwoorden (optioneel)';

  @override
  String get aboutMe => 'Over mij';

  @override
  String get aboutMeHint =>
      'Je werk, de mensen in je leven, waar je mee bezig bent. Alles wat helpt.';

  @override
  String get replyStyle => 'Hoe ik antwoorden graag zie';

  @override
  String get replyStyleHint =>
      'Bijvoorbeeld: korte antwoorden, geen emoji, leg dingen uit alsof ze nieuw voor me zijn';

  @override
  String get replyStylePresetShort => 'Kort en direct';

  @override
  String get replyStylePresetWarm => 'Warm en informeel';

  @override
  String get replyStylePresetDetailed => 'Uitgebreid';

  @override
  String get replyStylePresetPlain => 'Geen opsommingstekens';

  @override
  String get replyStyleDefaultNote =>
      'Bots houden antwoorden kort. Meer nodig? Kies Uitgebreid of schrijf je eigen stijl.';

  @override
  String get learnAboutMe => 'Over mij leren uit chats';

  @override
  String get learnAboutMeHelp =>
      'Bots slaan feiten over je op. Je kunt ze altijd bewerken.';

  @override
  String get adultSites => 'Sites voor volwassenen';

  @override
  String get adultSitesHelp =>
      'Bots mogen websites voor volwassenen openen als je daarom vraagt. Alleen vanaf 18 jaar.';

  @override
  String get adultSitesConfirmTitle => 'Sites voor volwassenen aanzetten?';

  @override
  String get adultSitesConfirmBody =>
      'Je bevestigt dat je 18 jaar of ouder bent. Als je daarom vraagt, mogen bots websites voor volwassenen voor je openen en als tekst weergeven wat erop staat. Dit werkt wanneer je erom vraagt via Casama op het web of in de desktop-app, nooit in gedeelde chats.';

  @override
  String get adultSitesConfirm => 'Ik ben 18 jaar of ouder';

  @override
  String get adultSitesApprovalDetail =>
      'Toestaan betekent dat je bevestigt dat je 18 jaar of ouder bent en sites voor volwassenen voor je account aanzet. Je kunt dit uitzetten bij Over jou.';

  @override
  String useInThisSpace(String workspace) {
    return 'Gebruiken wat ik heb gedeeld in $workspace';
  }

  @override
  String get useInThisSpaceHelp =>
      'Uit: hier worden alleen je naam en antwoordstijl gebruikt.';

  @override
  String get learnedAboutYou => 'Wat bots hebben geleerd';

  @override
  String get noLearnedFacts =>
      'Nog niets. Feiten die bots in chats over je leren verschijnen hier.';

  @override
  String get addFact => 'Feit toevoegen';

  @override
  String get editFact => 'Feit bewerken';

  @override
  String get deleteFactTitle => 'Dit feit verwijderen?';

  @override
  String get deleteFactConfirm => 'Je bots weten het dan niet meer.';

  @override
  String get importToProfile => 'Importeren uit ChatGPT of Claude';

  @override
  String get savedToProfile => 'Opgeslagen in je profiel';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get suggestedLookApplied => 'Nieuw thema toegepast';

  @override
  String get suggestedLookUnavailable => 'Deze app heeft dat thema niet';

  @override
  String get removedFromProfile => 'Verwijderd uit je profiel';

  @override
  String factsImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString feiten toegevoegd',
      one: '1 feit toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get nameCardHelp =>
      'Je bots gebruiken dit in elke werkruimte. Je kunt het later aanpassen in Instellingen → Over jou.';

  @override
  String get nameStepBubble => 'Aangenaam kennis te maken!';

  @override
  String get heardFromTitle => 'Hoe heb je over ons gehoord?';

  @override
  String get heardFromHelp =>
      'Eén tik helpt ons zien wat werkt. Je kunt dit overslaan.';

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
  String get heardFromFriend => 'Een vriend';

  @override
  String get heardFromSearch => 'Zoekmachine';

  @override
  String get heardFromAiAssistant => 'Een AI-assistent';

  @override
  String get heardFromOther => 'Anders';

  @override
  String get heardFromSkip => 'Overslaan';

  @override
  String get nameStepHint => 'Je naam';

  @override
  String get skillCatalogSubtitle =>
      'Kant-en-klare skills die je bots laden wanneer een taak erom vraagt.';

  @override
  String get skillCategoryWork => 'Werk';

  @override
  String get skillCategoryWriting => 'Schrijven';

  @override
  String get skillCategoryResearch => 'Onderzoek';

  @override
  String get skillCategoryData => 'Data';

  @override
  String get skillCategoryMoney => 'Geld';

  @override
  String get skillCategoryBuild => 'Bouwen';

  @override
  String get skillCategoryLife => 'Dagelijks';

  @override
  String skillCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString skills',
      one: '1 skill',
    );
    return '$_temp0';
  }

  @override
  String get skillInstalledBadge => 'Geïnstalleerd';

  @override
  String skillInstalledFor(String names) {
    return 'Geïnstalleerd voor $names';
  }

  @override
  String installSkillFor(String name) {
    return '$name installeren voor';
  }

  @override
  String skillUseHint(String name) {
    return 'Bots laden de skill vanzelf als een taak past, of typ /$name in een chat om hem te gebruiken.';
  }

  @override
  String get skillInstructions => 'Instructies';

  @override
  String get skillAlreadyEverywhere => 'Overal geïnstalleerd waar dat kan.';

  @override
  String get gallery => 'Galerij';

  @override
  String get galleryEmpty => 'Niets in de galerij komt overeen.';

  @override
  String get galleryOffline =>
      'De galerij is op dit moment niet bereikbaar. De ingebouwde stijlen en skills zijn er nog steeds.';

  @override
  String get galleryUse => 'Gebruiken';

  @override
  String get galleryInstall => 'Installeren';

  @override
  String get galleryReport => 'Melden';

  @override
  String get galleryShare => 'Delen in Galerij';

  @override
  String galleryBy(String name) {
    return 'Door $name';
  }

  @override
  String get galleryFeatured => 'Uitgelicht';

  @override
  String get galleryAll => 'Alles';

  @override
  String get galleryThemes => 'Thema\'s';

  @override
  String get gallerySchemes => 'Kleuren';

  @override
  String get galleryWallpapers => 'Achtergronden';

  @override
  String get gallerySkills => 'Skills';

  @override
  String get fromGallery => 'Galerij';

  @override
  String galleryApplied(String name) {
    return '$name in gebruik';
  }

  @override
  String get gallerySeeAll => 'Alles bekijken';

  @override
  String get galleryInUse => 'In gebruik';

  @override
  String galleryInstalled(String name) {
    return '$name geïnstalleerd';
  }

  @override
  String get galleryPreviewDark => 'Voorbeeld in donker';

  @override
  String get galleryPreviewLight => 'Voorbeeld in licht';

  @override
  String get galleryClearSearch => 'Zoekopdracht wissen';

  @override
  String get galleryOfflineTitle => 'De galerij is offline';

  @override
  String galleryNoMatches(String query) {
    return 'Niets komt overeen met “$query”';
  }

  @override
  String get galleryInstructions => 'Instructies';

  @override
  String galleryPatternOn(String pattern, String palette) {
    return '$pattern op $palette';
  }

  @override
  String get galleryImage => 'Afbeelding';

  @override
  String get galleryMeshGradient => 'een mesh-kleurverloop';

  @override
  String get galleryOwnDoodles => 'Eigen krabbels';

  @override
  String get galleryLightAndDark => 'Licht en donker';

  @override
  String get galleryContribute =>
      'Een mooie stijl gemaakt? Deel hem, zodat iedereen op Casama hem hier kan vinden.';

  @override
  String get galleryTypeTheme => 'Thema';

  @override
  String get galleryTypeScheme => 'Kleurenschema';

  @override
  String get galleryTypeWallpaper => 'Achtergrond';

  @override
  String get galleryTypeSkill => 'Skill';

  @override
  String get galleryBehindChats => 'Achter je chats';

  @override
  String celebrateNewBot(String name) {
    return 'Zeg hoi tegen $name!';
  }

  @override
  String celebrateNewSpace(String name) {
    return '$name is klaar!';
  }

  @override
  String get celebrateJoined => 'Je zit erin! Welkom in de werkruimte.';

  @override
  String celebrateNewRoutine(String name) {
    return '$name staat helemaal klaar.';
  }

  @override
  String get fewerEffects => 'Minder effecten';

  @override
  String get fewerEffectsHelp =>
      'Geen vieringen, stuiterende tabbladen of geanimeerde bots.';

  @override
  String get haptics => 'Haptiek';

  @override
  String get trackpadHaptics => 'Trackpad-haptiek';

  @override
  String get hapticsHelp =>
      'Zachte tikjes wanneer er iets gebeurt of een bot je nodig heeft.';

  @override
  String get watchHaptics => 'Haptiek';

  @override
  String get settingsAppSection => 'App';

  @override
  String get settingsSecuritySection => 'Inloggen en beveiliging';

  @override
  String get customize => 'Aanpassen';

  @override
  String get customizeColors => 'Kleuren';

  @override
  String get appearanceCustomLook => 'Aangepast thema';

  @override
  String get appearanceCustomHelp =>
      'Je eigen wijzigingen. Sla ze op als thema om ze te bewaren.';

  @override
  String get appearanceFromGallery => 'Uit de Galerij';

  @override
  String appearanceShowAll(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Alle $countString tonen';
  }

  @override
  String appearanceSwitched(String name) {
    return 'Overgeschakeld naar $name';
  }

  @override
  String appearanceSaved(String name) {
    return '$name opgeslagen bij je thema\'s';
  }

  @override
  String get appearanceAboutTheme => 'Over dit thema';

  @override
  String settingsOnDevServer(String host) {
    return 'Instellingen · ontwikkelserver $host';
  }

  @override
  String chatPreviewYou(String text) {
    return 'Jij: $text';
  }

  @override
  String get chatPreviewPhoto => 'Foto';

  @override
  String get chatPreviewVideo => 'Video';

  @override
  String get chatPreviewVoice => 'Spraakbericht';

  @override
  String get chatPreviewNone => 'Nog geen berichten';

  @override
  String get chatTimeYesterday => 'Gisteren';

  @override
  String get chatDayToday => 'Vandaag';

  @override
  String chatDayAndTime(String day, String time) {
    return '$day · $time';
  }

  @override
  String messageSentAt(String day, String time) {
    return '$day om $time';
  }

  @override
  String get anyPriority => 'Elke prioriteit';

  @override
  String get readingAloud => 'Voorlezen';

  @override
  String get readAloudPreparing => 'Klaarmaken…';

  @override
  String get readAloudPaused => 'Gepauzeerd';

  @override
  String get stopReading => 'Stoppen met lezen';

  @override
  String get readAloudSpeed => 'Afspeelsnelheid';

  @override
  String readAloudTimeLeft(String time) {
    return 'Nog $time';
  }

  @override
  String get readAloudShowMessage => 'Het voorgelezen bericht tonen';

  @override
  String mentionOpenProfile(String name) {
    return '$name, profiel openen';
  }

  @override
  String get paywallSubtitle =>
      'Meer bots, meer computertijd en elke maand nieuwe credits, zodat je bots kunnen blijven werken.';

  @override
  String get paywallPerkBots => 'Bots';

  @override
  String get paywallPerkBotsBody => 'Een heel team, elk met zijn eigen taak.';

  @override
  String get paywallPerkComputers => 'Computertijd';

  @override
  String get paywallPerkComputersBody =>
      'Bots krijgen hun eigen computers om te browsen, te coderen en te bouwen.';

  @override
  String get paywallPerkCredits => 'Maandelijkse credits';

  @override
  String get paywallPerkCreditsBody => 'Voor modellen, zoeken en tools.';

  @override
  String get paywallPerkSeats => 'Plekken';

  @override
  String get paywallPerkSeatsBody =>
      'Breng je team samen in dezelfde werkruimte.';

  @override
  String paywallHours(String hours) {
    return '$hours u.';
  }

  @override
  String get paywallWeekly => 'Wekelijks';

  @override
  String get paywallMonthly => 'Maandelijks';

  @override
  String get paywallYearly => 'Jaarlijks';

  @override
  String get paywallPerMonth => '/ maand';

  @override
  String get paywallPerYear => '/ jaar';

  @override
  String get paywallContinue => 'Doorgaan';

  @override
  String get paywallContinueCheckout => 'Verder naar afrekenen';

  @override
  String get paywallRestore => 'Herstellen';

  @override
  String get paywallFineStore =>
      'Verlengt automatisch. Op elk moment opzeggen in je winkelinstellingen.';

  @override
  String get paywallFineWeb =>
      'Verlengt automatisch. Op elk moment opzeggen bij Facturering.';

  @override
  String paywallStoreDisclosure(String price, String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store':
          '$price, wordt automatisch verlengd totdat je opzegt. De betaling wordt in rekening gebracht op je Apple Account. Je kunt op elk moment opzeggen in je Apple Account-instellingen, minimaal 24 uur vóór verlenging.',
      'google_play':
          '$price, wordt automatisch verlengd totdat je opzegt. De betaling wordt in rekening gebracht op je Google Play-account. Je kunt op elk moment opzeggen in je Google Play-accountinstellingen, minimaal 24 uur vóór verlenging.',
      'other':
          '$price, wordt automatisch verlengd totdat je opzegt. De betaling wordt in rekening gebracht op je winkelaccount. Je kunt op elk moment opzeggen in de instellingen van je winkelaccount, minimaal 24 uur vóór verlenging.',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreDisclosureTrial(int days, String price, String store) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dagen gratis, daarna $price, wordt automatisch verlengd totdat je opzegt.',
      one:
          '1 dag gratis, daarna $price, wordt automatisch verlengd totdat je opzegt.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dagen gratis, daarna $price, wordt automatisch verlengd totdat je opzegt.',
      one:
          '1 dag gratis, daarna $price, wordt automatisch verlengd totdat je opzegt.',
    );
    String _temp2 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dagen gratis, daarna $price, wordt automatisch verlengd totdat je opzegt.',
      one:
          '1 dag gratis, daarna $price, wordt automatisch verlengd totdat je opzegt.',
    );
    String _temp3 = intl.Intl.selectLogic(store, {
      'app_store':
          '$_temp0 De betaling wordt in rekening gebracht op je Apple Account wanneer de proefperiode eindigt. Zeg minimaal 24 uur vóór het einde van de proefperiode op in je Apple Account-instellingen en er wordt niets in rekening gebracht.',
      'google_play':
          '$_temp1 De betaling wordt in rekening gebracht op je Google Play-account wanneer de proefperiode eindigt. Zeg minimaal 24 uur vóór het einde van de proefperiode op in je Google Play-accountinstellingen en er wordt niets in rekening gebracht.',
      'other':
          '$_temp2 De betaling wordt in rekening gebracht op je winkelaccount wanneer de proefperiode eindigt. Zeg minimaal 24 uur vóór het einde van de proefperiode op in de instellingen van je winkelaccount en er wordt niets in rekening gebracht.',
    });
    return '$_temp3';
  }

  @override
  String get paywallStartFreeTrial => 'Gratis proefperiode starten';

  @override
  String paywallTrialThenYearly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen gratis, daarna $price/jr',
      one: '1 dag gratis, daarna $price/jr',
    );
    return '$_temp0';
  }

  @override
  String paywallTrialThenMonthly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen gratis, daarna $price/mnd.',
      one: '1 dag gratis, daarna $price/mnd.',
    );
    return '$_temp0';
  }

  @override
  String paywallDisclosureWeb(String price) {
    return '$price, wordt automatisch verlengd totdat je opzegt. Je kunt op elk moment opzeggen via Facturering; je behoudt het abonnement tot het einde van de periode.';
  }

  @override
  String paywallDisclosureWebTrial(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dagen gratis, daarna $price, wordt automatisch verlengd totdat je opzegt.',
      one:
          '1 dag gratis, daarna $price, wordt automatisch verlengd totdat je opzegt.',
    );
    return '$_temp0 Zeg vóór het einde van de proefperiode op via Facturering en er wordt niets in rekening gebracht.';
  }

  @override
  String paywallPriceWithPeriod(String price, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'week': '$price per week',
      'year': '$price per jaar',
      'other': '$price per maand',
    });
    return '$_temp0';
  }

  @override
  String get termsOfUse => 'Gebruiksvoorwaarden';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get aiConsentTitle => 'Gegevens delen met AI-providers toestaan?';

  @override
  String get aiConsentBody =>
      'Om je te antwoorden en taken uit te voeren, stuurt Casama de gegevens hieronder naar externe AI-providers. Er wordt niets verzonden totdat je tikt op Toestaan en doorgaan.';

  @override
  String get aiConsentUpdatedNotice =>
      'We hebben onze AI-providers en gegevensverklaring bijgewerkt.';

  @override
  String get aiConsentWhatTitle => 'Welke gegevens worden verzonden';

  @override
  String get aiConsentWhat =>
      'Je chatberichten, bijgevoegde bestanden en foto\'s, spraak in live spraakgesprekken, dicteer- en spraakberichten, botherinneringen, webpagina\'s die bots voor je openen (op hun cloudcomputer of in de browser van deze app), gegevens uit apps die je koppelt en eventuele apparaatkoppelingen die je aanzet (Agenda, Contacten, Apple Gezondheid-samenvattingen, Plekken, Wekkers of Woning). Wachtwoorden, sleutels en betaalkaartnummers worden nooit verzonden.';

  @override
  String get aiConsentWhoTitle => 'Wie ze ontvangt';

  @override
  String get aiConsentWho =>
      'Op Casama Cloud: OpenRouter stuurt verzoeken door naar DeepSeek (chat en samenvattingen), Google (afbeeldingen, voorlezen en video), OpenAI (dicteren, spraakberichten en geheugen doorzoeken) en TypeSafe, Perplexity en OpenAI (veiligheids- en actiecontroles). Live spraakgesprekken gaan rechtstreeks naar Google Gemini Live. Zoekopdrachten op internet gaan naar Parallel, Serper of DeepSeek. Als je je eigen API-sleutel toevoegt, gaan gegevens rechtstreeks naar die provider.';

  @override
  String get aiConsentWhyTitle => 'Hoe ze worden beschermd en jouw controle';

  @override
  String get aiConsentWhy =>
      'Providers gebruiken deze gegevens alleen om het antwoord van je bot te produceren – nooit om AI-modellen te trainen of advertenties te tonen – en bieden dezelfde of gelijkwaardige bescherming als beschreven in ons Privacybeleid. Je kunt je toestemming op elk moment intrekken in Instellingen › Privacy › AI-providers.';

  @override
  String get aiConsentAgree => 'Toestaan en doorgaan';

  @override
  String get aiConsentDecline => 'Weigeren en uitloggen';

  @override
  String get dictationConsentTitle => 'Dicteeraudio naar OpenAI sturen?';

  @override
  String get dictationConsentBody =>
      'Om spraak nauwkeurig uit te schrijven stuurt Casama je spraakopname naar OpenAI (via OpenRouter), uitsluitend om er tekst van te maken – nooit voor AI-training, onder dezelfde gegevensbescherming als beschreven in ons Privacybeleid. Er wordt niets verzonden totdat je akkoord gaat. Je kunt dit op elk moment intrekken in Instellingen › Privacy.';

  @override
  String get dictationConsentAgree => 'Akkoord en dicteren';

  @override
  String get dictationConsentNotNow => 'Niet nu';

  @override
  String deviceAiConsentTitle(String kind) {
    return '$kind delen met AI-bots?';
  }

  @override
  String deviceAiConsentBody(String kind, String summary) {
    return 'Wanneer je een bot toestaat $kind ($summary) te lezen, kunnen die gegevens naar de externe AI-providers van Casama Cloud worden gestuurd – OpenRouter en DeepSeek (plus TypeSafe, Perplexity en OpenAI voor veiligheidscontroles) – uitsluitend om je verzoek te beantwoorden, nooit voor AI-training of advertenties, onder gelijkwaardige gegevensbescherming. Je kunt dit beperken tot Alleen privémodellen of op elk moment uitzetten.';
  }

  @override
  String get deviceAiConsentAgree => 'Toestaan en doorgaan';

  @override
  String get deviceAiConsentNotNow => 'Niet nu';

  @override
  String get deviceSummaryCalendar => 'dagelijkse afsprakensamenvattingen';

  @override
  String get deviceSummaryContacts =>
      'namen, telefoonnummers en e-mailadressen';

  @override
  String get deviceSummaryHealth =>
      'dagelijkse samenvattingen van slaap, activiteit, work-outs en hart uit Apple Gezondheid – ruwe meetwaarden blijven op het apparaat en Casama schrijft nooit naar Apple Gezondheid';

  @override
  String get deviceSummaryPlaces =>
      'aankomst- en vertrektijden van benoemde plekken';

  @override
  String get deviceSummaryAlarms => 'je wekkers en timers';

  @override
  String get deviceSummaryHome =>
      'de status van je HomeKit-woning en acties die je goedkeurt';

  @override
  String get deviceSummaryGeneric => 'de apparaatgegevens die jij kiest';

  @override
  String get watchAiConsentTitle => 'AI-providers toestaan?';

  @override
  String get watchAiConsentBody =>
      'Om te antwoorden stuurt Casama je spraak en berichten naar OpenRouter (OpenAI voor spraak-naar-tekst, DeepSeek voor antwoorden en TypeSafe, Perplexity en OpenAI voor veiligheidscontroles) onder gelijkwaardige gegevensbescherming, nooit voor AI-training. Beheer dit in Instellingen op iPhone.';

  @override
  String get watchAiConsentAgree => 'Toestaan';

  @override
  String get watchAiConsentDecline => 'Weigeren';

  @override
  String get aiConsentTile => 'AI-providers';

  @override
  String get aiConsentTileOn =>
      'Toegestaan. Wat je met bots deelt gaat naar externe AI-providers om antwoorden te schrijven.';

  @override
  String get aiConsentWithdrawQuestion =>
      'Stoppen met delen met AI-aanbieders?';

  @override
  String get aiConsentWithdrawBody =>
      'Bots kunnen zonder hen niet antwoorden. Casama vraagt het opnieuw voordat er iets anders wordt verzonden.';

  @override
  String get aiConsentWithdraw => 'Stoppen met delen';

  @override
  String get planChanged => 'Abonnement gewijzigd';

  @override
  String get purchasesRestored => 'Aankopen hersteld';

  @override
  String get creditsAdded => 'Credits toegevoegd';

  @override
  String get purchasePending =>
      'Wachten tot de aankoop is goedgekeurd. Deze wordt meteen daarna toegevoegd.';

  @override
  String get purchaseFailed =>
      'De aankoop is niet gelukt en er is niets in rekening gebracht.';

  @override
  String get purchaseVerifyFailed =>
      'We konden je aankoop nog niet bevestigen. Dit wordt automatisch opnieuw geprobeerd; als hij niet snel verschijnt, tik dan op Aankopen herstellen.';

  @override
  String paywallTitleFor(String plan) {
    return 'Breid je team uit met $plan';
  }

  @override
  String paywallWelcomePlan(String plan) {
    return 'Welkom bij $plan!';
  }

  @override
  String paywallMonthsFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n maanden gratis',
      one: '1 maand gratis',
    );
    return '$_temp0';
  }

  @override
  String paywallSwitchTo(String plan) {
    return 'Overstappen op $plan';
  }

  @override
  String subscribedThroughStoreNote(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'Je bent geabonneerd via de App Store. Gebruik om je abonnement te wijzigen de App Store op het apparaat waarmee je je hebt geabonneerd.',
      'google_play': 'Je bent geabonneerd via Google Play. Gebruik om je abonnement te wijzigen Google Play op het apparaat waarmee je je hebt geabonneerd.',
      'other': 'Je bent geabonneerd via een appwinkel. Gebruik om je abonnement te wijzigen die winkel op het apparaat waarmee je je hebt geabonneerd.',
    });
    return '$_temp0';
  }

  @override
  String get subscribedOnWebNote =>
      'Je bent geabonneerd via het web. Wijzig hier je abonnement via afrekenen op het web, of beheer je abonnement.';

  @override
  String get subscribedOutsideAppNote =>
      'Je abonnement wordt buiten deze app gefactureerd en kan hier dus niet worden gewijzigd.';

  @override
  String get outOfCreditsTitle => 'Je credits zijn op';

  @override
  String get outOfCreditsPaidBody =>
      'Je bots pauzeren totdat je credits toevoegt. Creditpakketten uit de App Store of Google Play verlopen nooit; creditpakketten die je via het web koopt zijn 12 maanden geldig.';

  @override
  String get outOfCreditsFreeBody =>
      'Upgrade voor meer credits per maand, meer bots en meer computertijd.';

  @override
  String get addCredits => 'Credits toevoegen';

  @override
  String get seePlansButton => 'Bekijk abonnementen';

  @override
  String get paywallAskAdmin =>
      'Alleen eigenaren en beheerders van een werkruimte kunnen het abonnement wijzigen. Vraag een van hen om te upgraden.';

  @override
  String get upgradeToPro => 'Upgraden naar Pro';

  @override
  String get upgradeToProBody =>
      'Meer bots, computertijd en maandelijkse credits.';

  @override
  String get manageTab => 'Beheren';

  @override
  String get vitalsCpu => 'CPU';

  @override
  String get vitalsMemory => 'Geheugen';

  @override
  String get vitalsDisk => 'Schijf';

  @override
  String get fixItTitle => 'Werkt het niet goed?';

  @override
  String get fixItSubtitle =>
      'Probeer deze op volgorde. Elke stap gaat iets verder.';

  @override
  String get fixRestart => 'Opnieuw opstarten';

  @override
  String get fixRestartHelp => 'Ongeveer 20 seconden · er gaat niets verloren';

  @override
  String get fixResetSystem => 'Systeem herstellen';

  @override
  String get fixResetSystemHelp => 'Een fris systeem · je bestanden blijven';

  @override
  String get fixErase => 'Alles wissen';

  @override
  String get fixEraseHelp => 'Als nieuw · 7 dagen ongedaan te maken';

  @override
  String get fixResetAction => 'Herstellen…';

  @override
  String get fixEraseAction => 'Wissen…';

  @override
  String get computerRestarting => 'Opnieuw opstarten…';

  @override
  String get computerRestarted =>
      'Opnieuw opgestart. Al je bestanden zijn er nog.';

  @override
  String get computerUpdateTitle => 'Update beschikbaar';

  @override
  String get computerUpdateBody =>
      'Nieuwe tools en oplossingen staan klaar. Bijwerken start deze computer opnieuw op: je bestanden blijven, maar open vensters en actieve programma\'s sluiten.';

  @override
  String get computerUpdateBotWorking =>
      'Er werkt nu een bot op deze computer. Bijwerken stopt waar de bot mee bezig is.';

  @override
  String get computerUpdateNow => 'Nu bijwerken';

  @override
  String get computerUpdateLater => 'Later';

  @override
  String get computerUpdateConfirmTitle => 'Deze computer bijwerken?';

  @override
  String get computerUpdateMenu => 'Computer bijwerken';

  @override
  String get computerUpdating => 'Bijwerken…';

  @override
  String get computerUpdated => 'Bijgewerkt. Al je bestanden zijn er nog.';

  @override
  String get computerUpdateBusyTitle => 'Er loopt nog een opdracht';

  @override
  String get computerUpdateBusyBody =>
      'Nu bijwerken stopt deze. Wacht tot hij klaar is, of werk toch bij.';

  @override
  String get computerUpdateAnyway => 'Toch bijwerken';

  @override
  String resetSheetTitle(String name) {
    return '$name herstellen';
  }

  @override
  String resetSheetBusy(String bots) {
    return '$bots kunnen hem ongeveer een minuut niet gebruiken.';
  }

  @override
  String get resetSheetBusyNone =>
      'Hij kan ongeveer een minuut niet worden gebruikt.';

  @override
  String get resetOptionSystem => 'Systeem herstellen, mijn bestanden bewaren';

  @override
  String get resetOptionSystemHelp =>
      'Herstelt kapotte installaties, instellingen en vastgelopen programma\'s.';

  @override
  String get resetOptionErase => 'Alles wissen';

  @override
  String get resetOptionEraseHelp => 'Terug naar een gloednieuwe computer.';

  @override
  String get resetKept => 'Bewaard';

  @override
  String get resetRemoved => 'Verwijderd';

  @override
  String get resetKeptFiles => 'Je bestanden in workspace';

  @override
  String get resetKeptSettings => 'Naam, instellingen en bots';

  @override
  String get resetKeptRestorePoints => 'Herstelpunten';

  @override
  String get resetRemovedApps => 'Apps en tools die je hebt geïnstalleerd';

  @override
  String get resetRemovedPrograms => 'Actieve programma\'s';

  @override
  String get resetRemovedCaches => 'Caches en instellingen in de thuismap';

  @override
  String get resetRemovedFiles => 'Elk bestand, ook in workspace';

  @override
  String get resetSavePoint => 'Eerst een herstelpunt opslaan';

  @override
  String get resetSavePointHelp => 'Zodat je dit 7 dagen ongedaan kunt maken';

  @override
  String eraseTypeName(String name) {
    return 'Typ $name om te bevestigen';
  }

  @override
  String get resetConfirmSystem => 'Systeem herstellen';

  @override
  String get resetConfirmErase => 'Alles wissen';

  @override
  String get resetStepSaving => 'Herstelpunt opslaan';

  @override
  String get resetStepWipingSystem => 'Apps en instellingen verwijderen';

  @override
  String get resetStepWipingErase => 'Elk bestand wissen';

  @override
  String get resetStepRestarting => 'Fris systeem starten';

  @override
  String resettingStatus(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Herstellen… $stepString van $totalString';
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

    return 'Wissen… $stepString van $totalString';
  }

  @override
  String get resetLeaveHint =>
      'Je kunt dit scherm verlaten. Het gaat vanzelf door.';

  @override
  String get resetDone => 'Fris systeem gereed';

  @override
  String get eraseDone => 'Computer gewist';

  @override
  String get resetFailed => 'Het herstellen is niet afgerond';

  @override
  String get resetUndoHint =>
      'Ongedaan maken zet alles weer terug zoals het was. Het herstelpunt blijft 7 dagen bewaard.';

  @override
  String get restoredPrevious => 'Teruggezet zoals het was';

  @override
  String get usageThisMonth => 'Deze maand';

  @override
  String usageDuration(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$hoursString u. $minutesString m.';
  }

  @override
  String get usageCostNote =>
      'Alleen in rekening gebracht zolang hij aan staat. Slapen kost niets.';

  @override
  String get usageNone => 'Deze maand nog niet gebruikt';

  @override
  String get sleepTimerTitle => 'Gaat slapen na';

  @override
  String sleepTimerMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString min.';
  }

  @override
  String get sleepTimerHour => '1 uur';

  @override
  String get sleepTimerHelp =>
      'Nooit terwijl een bot werkt of jij hem gebruikt. Een langere wachttijd houdt hem langer aan, wat meer kost.';

  @override
  String sleepTimerSaved(String label) {
    return 'Slaapt na $label zonder activiteit';
  }

  @override
  String get storageTitle => 'Opslag';

  @override
  String storageOf(String total) {
    return 'van $total';
  }

  @override
  String get storageFiles => 'Je bestanden';

  @override
  String get storageApps => 'Apps en tools';

  @override
  String get storageCaches => 'Caches';

  @override
  String get storageBrowser => 'Browser';

  @override
  String get storageOther => 'Overig';

  @override
  String get storageFree => 'Vrij';

  @override
  String storageFreeUp(String size) {
    return '$size vrijmaken';
  }

  @override
  String get storageNothingToClean => 'Geen caches om te wissen';

  @override
  String storageFreed(String size) {
    return '$size vrijgemaakt';
  }

  @override
  String get storageAsleep =>
      'Maak de computer wakker om te zien wat ruimte inneemt.';

  @override
  String get processesTitle => 'Nu actief';

  @override
  String get processesNone => 'Er draait niets behalve de computer zelf.';

  @override
  String get processesAsleep => 'Er draait niets terwijl hij slaapt.';

  @override
  String get processStop => 'Stoppen';

  @override
  String processStopTitle(String name) {
    return '$name stoppen?';
  }

  @override
  String get processStopMessage =>
      'Alles wat nog niet is opgeslagen gaat verloren.';

  @override
  String processStopped(String name) {
    return '$name gestopt';
  }

  @override
  String processLine(String duration, String cpu, String memory) {
    return '$duration · $cpu% CPU · $memory';
  }

  @override
  String get usedByTitle => 'Gebruikt door';

  @override
  String get usedByNone => 'Nog geen bot gebruikt deze computer.';

  @override
  String botLastActive(String when) {
    return 'Actief: $when';
  }

  @override
  String get botNeverActive => 'Nog niet actief';

  @override
  String get restorePointsTitle => 'Herstelpunten';

  @override
  String get restorePointsNone =>
      'Nog geen. Bots slaan er een op vóór risicovolle wijzigingen.';

  @override
  String get restorePointSaveNow => 'Nu een herstelpunt opslaan';

  @override
  String get restorePointSaveTitle => 'Herstelpunt opslaan';

  @override
  String get restorePointDefaultLabel => 'Handmatig opgeslagen';

  @override
  String get restorePointSaved => 'Herstelpunt opgeslagen';

  @override
  String restorePointsShowAll(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'Alle $nString tonen';
  }

  @override
  String get historyTitle => 'Geschiedenis';

  @override
  String get historyNone => 'Er is nog niets gebeurd.';

  @override
  String get historyStarted => 'Wakker geworden';

  @override
  String get historySlept => 'Gaan slapen';

  @override
  String get historySleptIdle => 'Gaan slapen (geen activiteit)';

  @override
  String get historyRestarted => 'Opnieuw opgestart';

  @override
  String get historyReset => 'Systeem hersteld';

  @override
  String get historyErased => 'Alles gewist';

  @override
  String get historyCheckpointCreated => 'Herstelpunt opgeslagen';

  @override
  String get historyCheckpointRestored => 'Herstelpunt teruggezet';

  @override
  String historyStorageCleaned(String size) {
    return '$size vrijgemaakt';
  }

  @override
  String get historyStorageCleanedPlain => 'Ruimte vrijgemaakt';

  @override
  String historyProcessStopped(String name) {
    return '$name gestopt';
  }

  @override
  String get historyUpdated => 'Instellingen gewijzigd';

  @override
  String get historyYou => 'jij';

  @override
  String get yourDataTitle => 'Jouw gegevens';

  @override
  String get downloadAllFiles => 'Alle bestanden downloaden';

  @override
  String get downloadAllFilesHelp => 'Een .zip van alles in workspace';

  @override
  String get downloadNothing => 'Er zijn nog geen bestanden om te downloaden.';

  @override
  String get deleteComputerHelp => 'Verwijdert de computer en de herstelpunten';

  @override
  String get manageComputer => 'Beheren';

  @override
  String get restartComputer => 'Opnieuw opstarten';

  @override
  String get resetComputerMenu => 'Herstellen…';

  @override
  String get moreFixes => 'Meer oplossingen';

  @override
  String durationMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString min.';
  }

  @override
  String durationHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString u.';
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
  String get remoteUpdateTitle => 'Tijd om Casama bij te werken';

  @override
  String get remoteUpdateBody =>
      'Deze versie van Casama wordt niet meer ondersteund. Werk de app bij om door te gaan.';

  @override
  String get remoteUpdateNoLink =>
      'Deze versie van Casama wordt niet meer ondersteund. Werk de app bij via waar je hem hebt geïnstalleerd.';

  @override
  String get remoteMaintenanceTitle => 'Casama is offline voor onderhoud';

  @override
  String get openLink => 'Openen';

  @override
  String get routineIdeas => 'Ideeën';

  @override
  String get routineIdeasHelp =>
      'Begin vanuit een idee en pas daarna alles aan.';

  @override
  String get pluginDirectory => 'Beoordeelde plug-ins';

  @override
  String get pluginDirectoryHelp =>
      'Gecontroleerd door Casama en vastgezet op de gecontroleerde versie.';

  @override
  String get pluginOrPaste => 'Of voeg er een toe via een GitHub-link';

  @override
  String byAuthor(String name) {
    return 'Door $name';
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
  String get paywallBillingPeriod => 'Factureringsperiode';

  @override
  String get paywallNotSoldTitle => 'Geen abonnementen op deze server';

  @override
  String get paywallNotSoldBody =>
      'Deze server verkoopt geen abonnementen, dus hier valt niets te upgraden.';

  @override
  String get paywallPlansFailedTitle =>
      'Abonnementen konden niet worden geladen';

  @override
  String get paywallPlansFailedBody =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String paywallStoreEmptyTitle(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'De App Store toont geen abonnementen',
      'google_play': 'Google Play toont geen abonnementen',
      'other': 'De winkel toont geen abonnementen',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreEmptyBody(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'Zorg dat je bent ingelogd bij de App Store op dit apparaat en probeer het opnieuw.',
      'google_play': 'Zorg dat je bent ingelogd bij Google Play op dit apparaat en probeer het opnieuw.',
      'other': 'Zorg dat je bent ingelogd bij de winkel op dit apparaat en probeer het opnieuw.',
    });
    return '$_temp0';
  }

  @override
  String paywallSaveUpTo(int pct) {
    return 'Bespaar tot $pct%';
  }

  @override
  String get paywallMostPopular => 'Meest gekozen';

  @override
  String get paywallTaglinePlus => 'Voor jou en een handvol bots';

  @override
  String get paywallTaglinePro => 'Voor een druk team en een klein bedrijf';

  @override
  String get paywallTaglineMax => 'Voor teams waarvan bots de hele dag werken';

  @override
  String get paywallPerMonthShort => '/mnd.';

  @override
  String paywallBilledYearly(String price) {
    return '$price per jaar gefactureerd';
  }

  @override
  String paywallWorksOutTo(String price) {
    return 'Komt neer op $price/mnd.';
  }

  @override
  String get paywallBilledMonthly => 'Maandelijks gefactureerd';

  @override
  String get paywallBilledWeekly => 'Wekelijks gefactureerd';

  @override
  String get paywallPerWeekShort => '/wk';

  @override
  String paywallPerWeekWorksOut(String price) {
    return 'Dat is $price per week';
  }

  @override
  String get paywallBilledYearlyPlain => 'Jaarlijks gefactureerd';

  @override
  String get paywallPerYearShort => '/jr';

  @override
  String paywallStartTrial(int n) {
    return 'Start gratis proefperiode van $n dagen';
  }

  @override
  String paywallGetPlan(String plan) {
    return 'Abonneren op $plan';
  }

  @override
  String paywallPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personen',
      one: '1 persoon',
    );
    return '$_temp0';
  }

  @override
  String paywallFactHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString computeruren';
  }

  @override
  String paywallFactRuns(int runs, String credits) {
    final intl.NumberFormat runsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runsString = runsNumberFormat.format(runs);

    return 'Ongeveer $runsString antwoorden per maand ($credits)';
  }

  @override
  String get billingChangePlan => 'Abonnement wijzigen';

  @override
  String get billingChangePlanBody =>
      'Vergelijk elk abonnement, maandelijks of jaarlijks.';

  @override
  String paywallWhatYouGet(String plan) {
    return 'Wat je met $plan krijgt';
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
  String get updatesRow => 'Updates';

  @override
  String get updatesRowSubtitle => 'Nieuws uit je werkruimte';

  @override
  String get updatesEmpty => 'Geen updates';

  @override
  String get updatesEmptyHelp =>
      'Meldingen van de werkruimte en nieuwe pagina\'s verschijnen hier. Wat je bots je sturen staat in hun chats.';

  @override
  String chatsNeedsYou(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items wachten op jou',
      one: '1 item wacht op jou',
    );
    return '$_temp0';
  }

  @override
  String suggestionInTopic(String title) {
    return 'Mee bezig: $title';
  }

  @override
  String suggestionClosed(String title) {
    return 'Niet nu: $title';
  }

  @override
  String openTopic(String title) {
    return '$title openen';
  }

  @override
  String get newTopic => 'Nieuw onderwerp';

  @override
  String get topics => 'Onderwerpen';

  @override
  String get olderTopics => 'Ouder';

  @override
  String get generalChat => 'Algemeen';

  @override
  String get allTopics => 'Alle onderwerpen';

  @override
  String get cardSecrets => 'Geheimen';

  @override
  String get cardApproval => 'Goedkeuring';

  @override
  String get cardTakeover => 'Overnemen';

  @override
  String get cardDevice => 'Apparaattoegang';

  @override
  String get cardSuggestion => 'Suggestie';

  @override
  String get formBack => 'Terug';

  @override
  String get formNext => 'Volgende';

  @override
  String get formSkip => 'Overslaan';

  @override
  String formStep(int n, int total) {
    return 'Vraag $n van $total';
  }

  @override
  String get cardSuggestions => 'Suggesties';

  @override
  String suggestionsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items gevonden om te bekijken',
      one: '1 item gevonden om te bekijken',
    );
    return '$_temp0';
  }

  @override
  String suggestionStarted(String when) {
    return 'Gestart: $when';
  }

  @override
  String get suggestionStartedPlain => 'Gestart';

  @override
  String get suggestionPutAway => 'Wegzetten';

  @override
  String get suggestionExpired => 'Verlopen';

  @override
  String suggestionExpiredTitle(String title) {
    return 'Verlopen: $title';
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
      other: 'Verloopt over $nString minuten',
      one: 'Verloopt over 1 minuut',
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
      other: 'Verloopt over $nString uur',
      one: 'Verloopt over 1 uur',
    );
    return '$_temp0';
  }

  @override
  String suggestionsHandled(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n suggesties afgehandeld',
      one: '1 suggestie afgehandeld',
    );
    return '$_temp0';
  }

  @override
  String get casamaLink => 'Casama Link';

  @override
  String get linkRow => 'Gebruik deze server op je telefoon';

  @override
  String get linkIntro =>
      'Geef deze server een adres dat je telefoon overal kan bereiken. Geen domein en geen routerinstellingen nodig.';

  @override
  String get linkIntroDetails =>
      'Dit koppelt deze server aan een gratis Casama Cloud-account. Het verkeer van je telefoon gaat via Cloudflare rechtstreeks naar deze computer, nooit via de servers van Casama.';

  @override
  String get linkTurnOn => 'Gebruiken op je telefoon';

  @override
  String get linkSignupsNote =>
      'Nieuwe aanmeldingen sluiten zolang dit aan staat. Alleen mensen die hier al een account hebben kunnen inloggen.';

  @override
  String get linkStepSignIn => 'Deze server koppelen';

  @override
  String get linkSignInBody =>
      'Keur deze code goed op de pagina die zojuist in je browser is geopend. Controleer of de pagina dezelfde code toont.';

  @override
  String get linkSignInOpen => 'Pagina opnieuw openen';

  @override
  String get linkStepAddress => 'Adres ophalen';

  @override
  String get linkStepRestart => 'Server opnieuw opstarten';

  @override
  String get linkStepConnect => 'Verbinden';

  @override
  String get linkStateOnline => 'Online';

  @override
  String get linkStateStarting => 'Starten';

  @override
  String get linkStateOffline => 'Offline';

  @override
  String get linkStateAttention => 'Vereist aandacht';

  @override
  String get linkStateOff => 'Uit';

  @override
  String get linkAddress => 'Adres';

  @override
  String get linkLocalAddress => 'Op deze computer';

  @override
  String get linkShowCode => 'Inlogcode tonen';

  @override
  String get linkCheck => 'Opnieuw controleren';

  @override
  String get linkTurnOff => 'Uitzetten';

  @override
  String get linkTurnOffConfirm =>
      'Externe toegang uitzetten? Het adres stopt met werken en telefoons verliezen deze server totdat je het weer aanzet. Hij krijgt daarna hetzelfde adres terug.';

  @override
  String get linkTurningOff => 'Uitzetten';

  @override
  String get linkNeedsOwner =>
      'Alleen de eigenaar van deze server kan dit aanzetten.';

  @override
  String get linkTwoStepTip =>
      'Deze server is nu bereikbaar vanaf het internet. Met inloggen in twee stappen is een geraden wachtwoord niet genoeg.';

  @override
  String get linkProblemNotLinked =>
      'Deze server is niet gekoppeld aan Casama Cloud. Zet hem opnieuw aan om hem te koppelen.';

  @override
  String get linkProblemCloudUnreachable =>
      'Casama Cloud is op dit moment niet bereikbaar. Als het adres werkte, werkt het nog steeds.';

  @override
  String get linkProblemKeyRejected =>
      'Casama Cloud accepteert de sleutel van deze server niet meer. Zet hem opnieuw aan om hem te koppelen.';

  @override
  String get linkProblemSuspended =>
      'Casama Cloud heeft externe toegang uitgezet voor deze server.';

  @override
  String get linkProblemRemoved =>
      'Deze server is verwijderd uit zijn werkruimte in Casama Cloud. Zet hem opnieuw aan om hem te koppelen.';

  @override
  String get linkProblemPlanLimit =>
      'Je Casama Cloud-abonnement koppelt minder servers. Verwijder er daar een of upgrade.';

  @override
  String get linkProblemUnknownServer =>
      'Casama Cloud heeft geen adres meer voor deze server. Zet hem opnieuw aan.';

  @override
  String get linkProblemAddressChanged =>
      'Het adres van deze server is gewijzigd. Zet hem opnieuw aan om het nieuwe adres te gebruiken.';

  @override
  String get connectProblemConnectorMissing =>
      'De connector draait niet. Controleer of Docker draait en controleer daarna opnieuw.';

  @override
  String get connectProblemConnectorBlocked =>
      'Dit netwerk blokkeert de verbinding. Een VPN of een strenge firewall is meestal de oorzaak (uitgaande poort 7844).';

  @override
  String get linkProblemAddressUnanswered =>
      'Alles is verbonden, maar het adres reageert nog niet. Een nieuw adres kan een minuut duren.';

  @override
  String get linkServers => 'Gekoppelde servers';

  @override
  String linkServersHelp(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Je abonnement koppelt $limit servers.',
      one: 'Je abonnement koppelt 1 server.',
    );
    return '$_temp0';
  }

  @override
  String get linkServersNone =>
      'Nog geen servers gekoppeld. Open op je eigen server Instellingen en daarna Casama Link.';

  @override
  String linkServerRemoveConfirm(String name) {
    return '$name verwijderen? Het adres stopt met werken. De server kan later opnieuw worden gekoppeld.';
  }

  @override
  String get linkStatusActive => 'Heeft een adres';

  @override
  String get linkStatusParked => 'Onlangs niet gezien';

  @override
  String get linkStatusSuspended => 'Geschorst';

  @override
  String get pairDevice => 'Inloggen op een ander apparaat';

  @override
  String get pairDeviceRow => 'Toon een code die je telefoon scant';

  @override
  String get otherDevicesTitle => 'Zet Casama op andere apparaten';

  @override
  String get otherDevicesRowApple =>
      'iPhone, iPad, Mac, Apple Watch, Safari en web';

  @override
  String get otherDevicesRowAll => 'Telefoon, horloge, desktop, browser en web';

  @override
  String get otherDevicesIntro =>
      'Je chats, bots, goedkeuringen en Bibliotheek blijven synchroon op al je apparaten.';

  @override
  String get otherDevicesScanQr =>
      'Scan op je telefoon om casama.ai/download te openen';

  @override
  String get otherDevicesAllDownloads => 'Alle downloads';

  @override
  String get otherDevicesItemMacTitle => 'Mac';

  @override
  String get otherDevicesItemMacSubtitle => 'Native Mac-app voor je bureaublad';

  @override
  String get otherDevicesItemIosTitle => 'iPhone en iPad';

  @override
  String get otherDevicesItemIosSubtitle =>
      'Chat, spraakgesprekken en goedkeuringen voor onderweg';

  @override
  String get otherDevicesItemIosWatchTitle => 'iPhone, iPad en Apple Watch';

  @override
  String get otherDevicesItemIosAppStoreSubtitle =>
      'Beschikbaar in de App Store';

  @override
  String get otherDevicesItemIosDownloadSubtitle =>
      'Beschikbaar via casama.ai/download';

  @override
  String get otherDevicesItemIosMacTitle => 'iPhone, iPad en Mac';

  @override
  String get otherDevicesItemIosMacSubtitle =>
      'Apps voor mobiel, horloge en Mac';

  @override
  String get otherDevicesItemAppleWatchTitle => 'Apple Watch';

  @override
  String get otherDevicesItemAppleWatchSubtitle =>
      'Spraakvragen, goedkeuringen en complicaties om je pols';

  @override
  String get otherDevicesItemSafariTitle => 'Safari-extensie';

  @override
  String get otherDevicesItemSafariSubtitle =>
      'Vraag naar elk tabblad rechtstreeks in Safari';

  @override
  String get otherDevicesItemWebTitle => 'Web-app';

  @override
  String get otherDevicesItemWebSubtitle =>
      'Open je werkruimte op app.casama.ai';

  @override
  String get otherDevicesItemWearOsTitle => 'Wear OS-horloge';

  @override
  String get otherDevicesItemWearOsSubtitle =>
      'Spraak, tegels en goedkeuringen om je pols';

  @override
  String get otherDevicesItemAndroidTitle => 'Android en Wear OS';

  @override
  String get otherDevicesItemAndroidSubtitle =>
      'Telefoon, tablet en horloge op Google Play';

  @override
  String get otherDevicesItemWindowsTitle => 'Windows';

  @override
  String get otherDevicesItemWindowsSubtitle =>
      'Download Casama uit de Microsoft Store';

  @override
  String get otherDevicesItemLinuxTitle => 'Linux';

  @override
  String get otherDevicesItemLinuxSubtitle => 'AppImage, tarball en Snap';

  @override
  String get otherDevicesItemChromeTitle => 'Chrome-extensie';

  @override
  String get otherDevicesItemChromeSubtitle =>
      'Zijpaneel voor Chrome, Brave, Arc en Vivaldi';

  @override
  String get otherDevicesItemEdgeTitle => 'Edge-extensie';

  @override
  String get otherDevicesItemEdgeSubtitle =>
      'Vraag naar elk tabblad rechtstreeks vanuit Edge';

  @override
  String get otherDevicesItemEdgeFirefoxTitle => 'Edge- en Firefox-extensies';

  @override
  String get otherDevicesItemEdgeFirefoxSubtitle =>
      'Beschikbaar via Edge Add-ons en Firefox Add-ons';

  @override
  String get otherDevicesItemFirefoxTitle => 'Firefox-add-on';

  @override
  String get otherDevicesItemFirefoxSubtitle =>
      'Zijbalk voor Firefox op desktop en Android';

  @override
  String get webGetAppRailLabel => 'App downloaden';

  @override
  String get webGetAppSidebarMac => 'Mac-app downloaden';

  @override
  String get webGetAppSidebarWindows => 'Windows-app downloaden';

  @override
  String get webGetAppSidebarLinux => 'Linux-app downloaden';

  @override
  String webGetAppSheetTitle(String os) {
    return 'Casama downloaden voor $os';
  }

  @override
  String get webGetAppSheetSubtitle =>
      'Dezelfde bots, chats, bestanden en routines – sneller en altijd binnen handbereik.';

  @override
  String get webGetAppPerkDock => 'Blijft in je Dock, met native meldingen';

  @override
  String get webGetAppPerkBrowser =>
      'Snellere offlinecache en ingebouwde browser';

  @override
  String get webGetAppPerkComputer =>
      'Koppel je eigen computer of host zelf met één klik';

  @override
  String get webGetAppDownloadMac => 'Downloaden voor Mac';

  @override
  String get webGetAppDownloadWindows => 'Downloaden via Microsoft Store';

  @override
  String get webGetAppDownloadLinux => 'Downloaden voor Linux';

  @override
  String get webGetAppDownloadAndroid => 'Downloaden via Google Play';

  @override
  String get webGetAppDownloadIosStore => 'Downloaden in de App Store';

  @override
  String get webGetAppDownloadIosBeta =>
      'Doe mee met de iPhone-bèta (TestFlight)';

  @override
  String get webGetAppSecondaryHomebrew => 'Of installeer via Homebrew';

  @override
  String get webGetAppSecondaryWindowsInstaller =>
      'Direct installatieprogramma';

  @override
  String get webGetAppSecondarySnap => 'Installeren via Snap Store';

  @override
  String get webGetAppPhoneQrTitle => 'Ook op je telefoon';

  @override
  String get webGetAppPhoneQrBody =>
      'Scan om Android of iPhone te downloaden en stappen met één tik goed te keuren.';

  @override
  String get webGetAppAllPlatforms => 'Alle apparaten en browserextensies';

  @override
  String get webGetAppHideSidebar => 'Verbergen uit zijbalk';

  @override
  String webNativeCardTitle(String os) {
    return 'Casama downloaden voor $os';
  }

  @override
  String get webNativeCardDesktopBody =>
      'Native meldingen, toegang vanuit het Dock, offline snelheid en een ingebouwde browser.';

  @override
  String get webNativeCardMobileBody =>
      'Pushmeldingen voor ochtendbriefings, goedkeuringen met één tik en spraakgesprekken.';

  @override
  String webNativeCardPrimary(String os) {
    return '$os-app downloaden';
  }

  @override
  String get webNativeCardAllDevices => 'Alle apparaten';

  @override
  String get webOpenInAppLabel => 'Openen in de Casama-app';

  @override
  String webNotificationsNativeFallback(String os) {
    return 'Of download Casama voor $os voor betrouwbare meldingen';
  }

  @override
  String get pairDeviceHelp =>
      'Scan dit met de camera van je telefoon. Of in Casama op de telefoon: Inloggen, daarna Een code scannen.';

  @override
  String get pairDeviceWarning =>
      'Iedereen die de code scant wordt ingelogd als jij. Hij werkt één keer, gedurende enkele minuten.';

  @override
  String pairDeviceServer(String host) {
    return 'Logt in op $host';
  }

  @override
  String get pairDeviceNewCode => 'Nieuwe code';

  @override
  String get pairDeviceExpired => 'Deze code is verlopen.';

  @override
  String get pairDeviceNotReachable =>
      'Deze server antwoordt alleen op deze computer, dus een telefoon kan hem nog niet bereiken.';

  @override
  String get pairDeviceNotReachableOther =>
      'Het adres van deze server werkt alleen op zijn eigen netwerk. Vraag de beheerder om een adres dat anderen kunnen bereiken.';

  @override
  String get pairDeviceCopyLink => 'Link kopiëren';

  @override
  String get pairDeviceLinkCopied =>
      'Link gekopieerd. Plak hem in Casama voor Chrome of op een ander apparaat.';

  @override
  String get pairDeviceConnectChrome => 'Chrome koppelen';

  @override
  String get pairDeviceChromeDone => 'Casama voor Chrome is ingelogd.';

  @override
  String get pairDeviceChromeFinish =>
      'Rond af in het geopende tabblad van Casama voor Chrome.';

  @override
  String get pairDeviceChromeMissing =>
      'Casama voor Chrome is niet geïnstalleerd in deze browser.';

  @override
  String pairDeviceChromeFailed(String error) {
    return 'Casama voor Chrome kon niet inloggen. $error';
  }

  @override
  String get scanToSignIn => 'Scan een code vanaf je computer';

  @override
  String get scanToSignInTitle => 'Scan de code';

  @override
  String get scanToSignInHelp =>
      'Open op een computer waarop je bent ingelogd Instellingen en daarna Inloggen op een ander apparaat.';

  @override
  String pairSignInTo(String host) {
    return 'Inloggen op $host?';
  }

  @override
  String get pairSignInBody =>
      'De code logt dit apparaat in op het account dat de code toonde.';

  @override
  String pairSwitchServerBody(String current, String host) {
    return 'Dit apparaat gebruikt nu $current. Inloggen op $host schakelt het over.';
  }

  @override
  String get pairSigningIn => 'Inloggen';

  @override
  String get pairCodeInvalid =>
      'Die code is niet meer geldig. Toon een nieuwe en scan opnieuw.';

  @override
  String get pairLinkInvalid => 'Dit is geen Casama-inlogcode.';

  @override
  String get linkServerTitle => 'Server koppelen';

  @override
  String linkServerBody(String name) {
    return '$name wil verbinden met je Casama Cloud-account.';
  }

  @override
  String get linkServerCode => 'Code op de server';

  @override
  String get linkServerCheck =>
      'Koppel hem alleen als je dit op je eigen server bent gestart en die dezelfde code toont.';

  @override
  String get linkServerWhat =>
      'Hij krijgt een openbaar adres en kan je meldingen sturen. Hij kan geen credits van je besteden.';

  @override
  String get linkServerApprove => 'Koppelen';

  @override
  String get linkServerDone => 'Gekoppeld';

  @override
  String linkServerDoneBody(String name) {
    return 'Ga terug naar $name. Die gaat vanzelf verder.';
  }

  @override
  String get linkServerInvalid =>
      'Die code is niet meer geldig. Begin opnieuw op je server.';

  @override
  String get linkServerEnterCode => 'De code die je server toont';

  @override
  String get linkServerFind => 'Zoeken';

  @override
  String get linkServerNeedAdmin =>
      'Alleen eigenaren en beheerders van een werkruimte kunnen een server koppelen.';

  @override
  String get localDockerStopped =>
      'Docker draait niet, dus je server staat stil';

  @override
  String get localDockerStoppedBody =>
      'Je Casama-server draait in Docker op deze computer. Open Docker, dan verbindt Casama vanzelf opnieuw zodra de server terug is, wat een minuut kan duren.';

  @override
  String get serverOfflineTitle => 'Je server is offline';

  @override
  String get serverOfflineBody =>
      'Staat de computer waarop hij draait aan en is die wakker? Dit verbindt vanzelf opnieuw.';

  @override
  String get signUpsClosed =>
      'Deze server accepteert geen nieuwe accounts. Log in met een account dat je hier al hebt.';

  @override
  String get signUpsByInvitation =>
      'Nieuwe accounts zijn hier alleen op uitnodiging. Gebruik het e-mailadres waarmee je bent uitgenodigd.';

  @override
  String get linkPrivateNotifications => 'Privémeldingen';

  @override
  String get linkPrivateNotificationsHelp =>
      'Meldingen bereiken je telefoon via Casama Cloud. Als dit aan staat bevatten ze geen tekst en zeggen ze alleen “Nieuwe activiteit”; de app haalt de rest op van deze server.';

  @override
  String get linkInvites => 'Uitgenodigde mensen laten aanmelden';

  @override
  String get linkInvitesHelp =>
      'Uit: niemand kan een nieuw account aanmaken. Aan: mensen die je per e-mail uitnodigt kunnen dat wel. Wijzigen start de server opnieuw op.';

  @override
  String get stayAwakeTitle => 'Houd deze computer wakker';

  @override
  String get stayAwakeOff => 'Uit';

  @override
  String get stayAwakePluggedIn => 'Aan de stroom';

  @override
  String get stayAwakeLidClosed => 'Klep dicht';

  @override
  String get stayAwakeHelpOff =>
      'Bots en je telefoon kunnen deze computer alleen bereiken terwijl hij wakker is. \'Aan de stroom\' voorkomt dat hij zelf in slaap valt; \'Klep dicht\' houdt hem ook aan het werk met gesloten klep.';

  @override
  String get stayAwakeNotNeeded =>
      'Start zodra \'Deze computer voor bots gebruiken\' of je Casama-server aan staat.';

  @override
  String get stayAwakeHoldingPlugged =>
      'Aan: deze computer valt niet in slaap zolang hij aan de stroom hangt. Het scherm kan wel uitgaan.';

  @override
  String get stayAwakeHoldingLid =>
      'Aan: deze computer blijft werken met gesloten klep zolang hij aan de stroom hangt. Haal de stekker eruit en hij gaat gewoon slapen. Zet hem ergens neer waar hij koel kan blijven.';

  @override
  String get stayAwakePaused =>
      'Gepauzeerd op batterij. Gaat verder zodra je de stekker erin doet.';

  @override
  String get stayAwakeNeedsApproval =>
      'Om met gesloten klep te blijven werken, geef je Casama toestemming in Systeeminstellingen → Algemeen → Inloggen. Tot die tijd blijft hij alleen wakker met open klep.';

  @override
  String get stayAwakeOpenLoginItems => 'Open Inloggen';

  @override
  String get stayAwakeHelperMissing =>
      'Deze versie van Casama kan niet met gesloten klep blijven werken. Gebruik daarvoor de download van casama.ai. Met open klep blijft hij wakker.';

  @override
  String get stayAwakeFailed =>
      'Kon de slaapinstellingen van deze computer niet wijzigen, dus hij kan toch in slaap vallen.';

  @override
  String get linkLiveView => 'Liveweergave buitenshuis';

  @override
  String get linkLiveViewIncluded =>
      'Inbegrepen in je abonnement. Weg van deze computer speelt het scherm van een bot live af via de relay van Casama Cloud.';

  @override
  String get linkLiveViewPlan =>
      'Inbegrepen vanaf Plus op Casama Cloud. Weg van deze computer zie je het scherm van een bot ongeveer eens per seconde. Op deze computer is het altijd live.';

  @override
  String get liveAwayNeedsPlan =>
      'Weg van de computer van de server is live video inbegrepen vanaf Plus op Casama Cloud. Tot die tijd wordt het scherm ongeveer eens per seconde bijgewerkt.';

  @override
  String get chatShareExport => 'Delen of exporteren';

  @override
  String get chatShareExportHelp =>
      'Sla deze chat op als bestand, of maak er een alleen-lezen link van.';

  @override
  String get chatExportMarkdown => 'Exporteren als Markdown';

  @override
  String get chatExportMarkdownHelp =>
      'Een tekstbestand dat iedereen kan lezen';

  @override
  String get chatExportJson => 'Exporteren als JSON';

  @override
  String get chatExportJsonHelp => 'Voor andere apps en scripts';

  @override
  String get chatShareLink => 'Alleen-lezen link delen';

  @override
  String get chatShareLinkHelp => 'Iedereen met de link kan deze chat lezen';

  @override
  String get chatStopSharing => 'Link niet meer delen';

  @override
  String get chatStopSharingHelp => 'De link stopt met werken';

  @override
  String get chatMakePublicTitle => 'Deze chat delen met een link?';

  @override
  String get chatMakePublicBody =>
      'Iedereen met de link kan deze chat lezen zoals jij hem ziet. Bijgevoegde bestanden staan op naam vermeld, niet gedeeld. Je kunt dit op elk moment stoppen.';

  @override
  String get chatMakePublic => 'Link maken';

  @override
  String get chatLinkTitle => 'Alleen-lezen link';

  @override
  String get chatLinkBody =>
      'Gekopieerd. Deze staat niet in zoekmachines. Een nieuwe link maken stopt deze link.';

  @override
  String get chatSharingStopped => 'De link werkt niet meer';

  @override
  String get creationDuplicate => 'Dupliceren';

  @override
  String creationDuplicated(String title) {
    return 'Kopie gemaakt: “$title”';
  }

  @override
  String get slackInstall => 'Toevoegen aan Slack';

  @override
  String slackInstallHelp(String bot) {
    return 'Koppel een Slack-werkruimte in één stap. $bot beantwoordt daar @vermeldingen en directe berichten.';
  }

  @override
  String get slackInstallFinish => 'Rond af in Slack en kom daarna hier terug.';

  @override
  String get helpAndSupport => 'Hulp en support';

  @override
  String get helpAndSupportRow =>
      'Vraag het aan Casama Help, neem contact op, handleidingen';

  @override
  String get casamaHelp => 'Casama Help';

  @override
  String get casamaHelpPitch =>
      'Directe antwoorden uit onze handleidingen en je account. Een medewerker is één tik verwijderd.';

  @override
  String get supportIntro =>
      'Vragen, een probleem met een aankoop of iets dat niet werkt? Schrijf ons.';

  @override
  String supportSelfHosted(String host) {
    return 'Je werkruimte draait op $host. Vraag voor inloggen, accounts en abonnementen degene die die server beheert. Wij kunnen helpen met de app zelf.';
  }

  @override
  String get supportTalkToPerson => 'Met een persoon praten';

  @override
  String get contactSupport => 'Contact opnemen met support';

  @override
  String contactSupportRow(String email) {
    return 'Schrijf ons team op $email';
  }

  @override
  String get sendFeedback => 'Feedback sturen';

  @override
  String get sendFeedbackRow =>
      'Ideeën, complimenten en ergernissen. We lezen ze allemaal.';

  @override
  String get feedbackHelp =>
      'Vertel ons wat je graag wilt dat Casama doet, wat je geweldig vindt of wat je in de weg zat.';

  @override
  String get feedbackKindPrompt => 'Wat voor soort feedback?';

  @override
  String get feedbackKindIdea => 'Idee';

  @override
  String get feedbackKindLike => 'Vind ik leuk';

  @override
  String get feedbackKindDislike => 'Vind ik niet leuk';

  @override
  String get feedbackKindConfusing => 'Verwarrend';

  @override
  String get feedbackMessageLabel => 'Jouw feedback';

  @override
  String get feedbackMessageHint =>
      'Bijvoorbeeld: Ik zou graag een chat bovenaan willen vastzetten.';

  @override
  String get feedbackContactOk => 'Casama mag hierover contact met mij opnemen';

  @override
  String get feedbackContactOkHelp =>
      'We mailen je mogelijk een vraag, of laten weten wanneer het klaar is.';

  @override
  String get feedbackNote =>
      'Je appversie en abonnement worden meegestuurd. Een probleem met je account of een aankoop? Gebruik Contact opnemen met support.';

  @override
  String get feedbackThanks => 'Bedankt! We lezen alles.';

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
  String get supportIdeasBoard => 'Ideeënbord';

  @override
  String get supportIdeasBoardHelp =>
      'Bekijk wat anderen vroegen en stem op wat je als volgende wilt';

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
      'Vertel ons wat er aan de hand is. We antwoorden per e-mail.';

  @override
  String get contactSupportHelpMail =>
      'Vertel ons wat er aan de hand is. Dit opent je e-mailapp met de gegevens alvast ingevuld.';

  @override
  String get supportSend => 'Versturen';

  @override
  String get supportWriteEmail => 'E-mail openen';

  @override
  String get supportTopicPrompt => 'Waar gaat het over?';

  @override
  String get supportTopicBilling => 'Facturering en aankopen';

  @override
  String get supportTopicBroken => 'Iets werkt niet';

  @override
  String get supportTopicAccount => 'Account en inloggen';

  @override
  String get supportTopicQuestion => 'Een vraag of idee';

  @override
  String get supportTopicOther => 'Iets anders';

  @override
  String get supportMessageLabel => 'Je bericht';

  @override
  String get supportMessageHint => 'Wat gebeurde er en wat had je verwacht?';

  @override
  String get supportMessageMore =>
      'Voeg een zin of twee toe: wat je aan het doen was en wat er misging.';

  @override
  String get supportIncludeChat => 'Mijn gesprek met Casama Help meesturen';

  @override
  String get supportIncludeChatHelp =>
      'Zodat je het niet twee keer hoeft uit te leggen.';

  @override
  String get supportDetailsNote =>
      'We voegen je appversie en je werkruimte- en account-id\'s toe zodat we je account kunnen vinden. Nooit je chats.';

  @override
  String get supportSentTitle => 'Bericht verzonden';

  @override
  String supportSentBody(String email, String reference) {
    return 'We antwoorden op $email. Je referentie is $reference.';
  }

  @override
  String supportNoMailApp(String email) {
    return 'Geen e-mailapp gevonden, dus we hebben je bericht gekopieerd. Plak het in een e-mail naar $email.';
  }

  @override
  String get supportGuides => 'Handleidingen en veelgestelde vragen';

  @override
  String get supportGuidesHelp => 'Stapsgewijze hulp voor alles in Casama';

  @override
  String get introVideoTitle => 'Bekijk hoe Casama werkt';

  @override
  String get introVideoSubtitle => 'Een video van 1½ minuut';

  @override
  String get supportIntroVideo => 'Introvideo bekijken';

  @override
  String get introVideoFailed =>
      'Kan de video niet afspelen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get introVideoOnYoutube => 'Bekijken op YouTube';

  @override
  String get introVideoReplay => 'Opnieuw bekijken';

  @override
  String get supportIntroVideoHelp => 'Zie wat Casama kan in 1½ minuut';

  @override
  String get supportRate => 'Casama beoordelen';

  @override
  String get supportRateHelp =>
      'Vertel anderen wat je ervan vindt op de winkelpagina';

  @override
  String get supportIds => 'Support-ID’s';

  @override
  String get supportIdsHelp =>
      'Support kan hierom vragen. Ze helpen je account en aankopen te vinden en geven niemand toegang.';

  @override
  String supportWorkspaceId(String name) {
    return 'Werkruimte-ID · $name';
  }

  @override
  String get supportWorkspaceIdHelp =>
      'Ook je aankoop-ID in de App Store en Google Play';

  @override
  String get supportAccountId => 'Account-ID';

  @override
  String get supportCopyAll => 'Alle gegevens kopiëren';

  @override
  String get supportCopyAllHelp =>
      'Appversie, platform en ID’s om in een bericht te plakken';

  @override
  String get supportNewChat => 'Nieuw gesprek';

  @override
  String get supportAskHint => 'Vraag alles over Casama';

  @override
  String get supportAiNote =>
      'Casama Help is AI en kan fouten maken. De hulp ziet je abonnement en botfouten, niet je chats.';

  @override
  String get supportGreeting =>
      'Hoi! Ik ben Casama Help. Stel je vraag over Casama, je abonnement of een probleem dat je hebt. Als ik het niet kan oplossen, stuur ik het door naar ons supportteam.';

  @override
  String get supportStarterPurchase => 'Mijn aankoop is niet gelukt';

  @override
  String get supportStarterCancel => 'Hoe zeg ik mijn abonnement op?';

  @override
  String get supportStarterBot => 'Mijn bot antwoordt niet';

  @override
  String get supportStarterHowTo => 'Wat kunnen mijn bots doen?';

  @override
  String get supportAskPerson => 'Een medewerker vragen';

  @override
  String get supportHandoffTitle => 'Dit naar ons supportteam sturen?';

  @override
  String get supportHandoffButton => 'Controleren en versturen';

  @override
  String get supportThinking => 'Even kijken…';

  @override
  String get supportAssistantError =>
      'Casama Help kon niet antwoorden. Probeer het opnieuw of vraag het aan een medewerker.';

  @override
  String get supportAssistantLimit =>
      'Casama Help kan nu niet meer antwoorden. Een medewerker kan helpen.';

  @override
  String get purchaseHelp => 'Problemen met een aankoop? Hulp krijgen';

  @override
  String get adminReports => 'Reports';

  @override
  String get adminSupport => 'Support';

  @override
  String get report => 'Melden';

  @override
  String get reportAndBlock => 'Melden en blokkeren';

  @override
  String get reportReply => 'Antwoord melden';

  @override
  String get reportBot => 'Bot melden';

  @override
  String get reportBotRow =>
      'Er klopt iets niet in de naam, beschrijving of antwoorden';

  @override
  String get reportPerson => 'Persoon melden';

  @override
  String get reportGalleryItem => 'Galerij-item melden';

  @override
  String get reportGalleryRequest => 'Verzoek melden';

  @override
  String get reportWorkspace => 'Werkruimte melden';

  @override
  String get reportHelp =>
      'Vertel de beheerders van deze server wat er mis is. Ze bekijken elke melding.';

  @override
  String get reportPersonHelp =>
      'Vertel de beheerders van deze server wat er is gebeurd. We blokkeren deze persoon ook voor je.';

  @override
  String get reportNote => 'Iets anders dat ze moeten weten (optioneel)';

  @override
  String reportAlsoBlock(String name) {
    return 'Ook $name blokkeren';
  }

  @override
  String get reportSent => 'Bedankt. Je melding is verstuurd ter beoordeling.';

  @override
  String get reportReasonSpam => 'Spam of oplichting';

  @override
  String get reportReasonSexual => 'Seksuele inhoud';

  @override
  String get reportReasonViolence => 'Geweld of bedreigingen';

  @override
  String get reportReasonHarassment => 'Intimidatie of haat';

  @override
  String get reportReasonIllegal => 'Illegaal of gevaarlijk';

  @override
  String get reportReasonImpersonation => 'Zich voordoen als iemand anders';

  @override
  String get reportReasonOther => 'Iets anders';

  @override
  String get thisPerson => 'deze persoon';

  @override
  String blockPerson(String name) {
    return '$name blokkeren';
  }

  @override
  String blocked(String name) {
    return '$name is geblokkeerd';
  }

  @override
  String get blockHelp =>
      'Geblokkeerde mensen kunnen je niet uitnodigen voor een werkruimte en je hoort niets van ze.';

  @override
  String get blockedPeople => 'Geblokkeerde mensen';

  @override
  String get blockedPeopleRow =>
      'Mensen die je niet kunnen uitnodigen of bereiken';

  @override
  String get noBlockedPeople => 'Niemand is geblokkeerd';

  @override
  String get unblock => 'Deblokkeren';

  @override
  String get emailTips => 'Tips en nieuws per e-mail';

  @override
  String get emailTipsHelp =>
      'Tips om te beginnen en af en toe een update. E-mails over je abonnement en account komen altijd.';

  @override
  String get reportsInApp => 'Gemeld in de app';

  @override
  String get reportsNone =>
      'Geen openstaande meldingen. Meldingen die mensen vanuit de app sturen verschijnen hier.';

  @override
  String get reportsPublicLinks => 'Gemelde openbare links';

  @override
  String get reportsNoLinks => 'Er zijn geen openbare links gemeld.';

  @override
  String reportsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meldingen',
      one: '1 melding',
    );
    return '$_temp0';
  }

  @override
  String get reportsTakeDown => 'Offline halen';

  @override
  String get reportsRestore => 'Terugzetten';

  @override
  String get reportKindReply => 'Botantwoord';

  @override
  String get reportKindBot => 'Bot';

  @override
  String get reportKindPerson => 'Persoon';

  @override
  String get reportKindGallery => 'Galerij-item';

  @override
  String get reportKindWorkspace => 'Werkruimte';

  @override
  String get reportMarkActioned => 'Afgehandeld';

  @override
  String reportSuspendWorkspace(String name) {
    return 'De werkruimte $name schorsen';
  }

  @override
  String get reportDismiss => 'Afwijzen: niets aan de hand';

  @override
  String get supportWebTitle => 'Casama Help op de website';

  @override
  String get supportWebOn => 'Aan';

  @override
  String get supportWebOff => 'Uit';

  @override
  String supportWebPaused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count IP-adressen gepauzeerd',
      one: '1 IP-adres gepauzeerd',
    );
    return '$_temp0';
  }

  @override
  String supportWebGaps(int count) {
    return '$count onbeantwoorde vragen tonen';
  }

  @override
  String get ticketsOpen => 'Open';

  @override
  String get ticketsClosed => 'Gesloten';

  @override
  String get ticketsAll => 'Alle';

  @override
  String get ticketsNone => 'Hier staan geen berichten.';

  @override
  String get ticketClose => 'Sluiten';

  @override
  String get ticketReopen => 'Heropenen';

  @override
  String get serviceStatus => 'Status';

  @override
  String get supportStatus => 'Status van Casama Cloud';

  @override
  String get supportStatusHelp => 'Kijk of er op dit moment iets uitligt';

  @override
  String get galleryChatSuggestionLabel => 'Uit de galerij';

  @override
  String get galleryChatAdd => 'Toevoegen';

  @override
  String galleryChatAdded(String name) {
    return '$name toegevoegd';
  }

  @override
  String galleryChatReads(String things) {
    return 'Leest: $things';
  }

  @override
  String get galleryChatRunsCode => 'Voert code uit';

  @override
  String get galleryChatComputer => 'Gebruikt een computer';

  @override
  String galleryChatNeeds(String apps) {
    return 'Vereist: $apps';
  }

  @override
  String get galleryChatDraftLabel => 'Concept voor skill';

  @override
  String get galleryChatShowInstructions => 'Instructies tonen';

  @override
  String get galleryChatHideInstructions => 'Instructies verbergen';

  @override
  String get galleryChatSaveSkill => 'Opslaan in mijn skills';

  @override
  String get galleryChatSaved => 'Opgeslagen';

  @override
  String get galleryChatSavedSkill => 'Opgeslagen in je skills';

  @override
  String get galleryChatSubmit => 'Inzenden voor de galerij';

  @override
  String galleryChatSubmitTitle(String name) {
    return '$name inzenden voor de galerij?';
  }

  @override
  String get galleryChatSubmitBody =>
      'Een beheerder bekijkt het eerst. Zodra het is opgenomen, kan iedereen het vinden en gebruiken. Je weergavenaam wordt als auteur getoond, nooit je e-mailadres.';

  @override
  String get galleryChatSent => 'Verstuurd';

  @override
  String get galleryChatSubmitted => 'Naar de galerij gestuurd ter beoordeling';

  @override
  String get galleryChatSubmissionsOff =>
      'Deze server accepteert geen inzendingen voor de galerij.';

  @override
  String get galleryPicksTitle => 'Selecties voor jou';

  @override
  String get galleryPicksHelp =>
      'Begin met een set skills, apps en routines die bij je passen. Je kunt later alles aanpassen.';

  @override
  String get galleryPicksAdd => 'Deze set toevoegen';

  @override
  String get galleryPicksSkip => 'Nu overslaan';

  @override
  String galleryPicksAddNamed(String name) {
    return '$name toevoegen';
  }

  @override
  String get galleryPicksBestMatch => 'Beste match';

  @override
  String get galleryPicksInside => 'Wat erin zit';

  @override
  String galleryPicksBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bots',
      one: '1 bot',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skills',
      one: '1 skill',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count routines',
      one: '1 routine',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksPlugins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plug-ins',
      one: '1 plug-in',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stijlen',
      one: '1 stijl',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksAdded(String name) {
    return '$name toegevoegd';
  }

  @override
  String galleryPicksAddedNeedsApps(String name, String apps) {
    return '$name toegevoegd. Koppel $apps bij Apps om af te ronden.';
  }

  @override
  String galleryPicksPending(String name) {
    return 'Een beheerder bekijkt $name voordat het wordt toegevoegd.';
  }

  @override
  String get galleryPolicyTitle => 'Galerij';

  @override
  String get galleryPolicyRow =>
      'Wat mensen hier uit de galerij kunnen toevoegen';

  @override
  String get galleryPolicyMode => 'Wie mag toevoegen';

  @override
  String get galleryPolicyOpen => 'Open';

  @override
  String get galleryPolicyOpenHelp =>
      'Iedereen hier kan alles toevoegen wat niet geblokkeerd is.';

  @override
  String get galleryPolicyApproval => 'Eerst vragen';

  @override
  String get galleryPolicyApprovalHelp =>
      'Toevoegen vraagt eerst toestemming aan een beheerder voor wat je hieronder kiest.';

  @override
  String get galleryPolicyAllowlist => 'Alleen toegestane items';

  @override
  String get galleryPolicyAllowlistHelp =>
      'Mensen kunnen alleen toevoegen wat op de toegestane lijst staat.';

  @override
  String get galleryPolicyApprovalFor => 'Eerst vragen voor';

  @override
  String get galleryPolicyRunsCode => 'Dingen die code uitvoeren';

  @override
  String get galleryPolicyApps => 'Dingen die apps koppelen';

  @override
  String get galleryPolicyAll => 'Alles';

  @override
  String get galleryPolicyAllowed => 'Toegestaan';

  @override
  String get galleryPolicyAllowedHelp =>
      'Zonder vragen toegevoegd. Bij Alleen toegestane items zijn dit de enige dingen die mensen kunnen toevoegen.';

  @override
  String get galleryPolicyBlocked => 'Geblokkeerd';

  @override
  String get galleryPolicyBlockedHelp => 'Niemand hier kan deze toevoegen.';

  @override
  String get galleryPolicyAddItem => 'Toevoegen uit de galerij';

  @override
  String get galleryPolicyNone => 'Nog niets';

  @override
  String get galleryPolicySearch => 'Zoeken in de galerij';

  @override
  String get galleryPolicyNoResults => 'Niets in de galerij komt overeen.';

  @override
  String get galleryPolicySaved => 'Galerijregels opgeslagen';

  @override
  String galleryPolicyRemove(String name) {
    return '$name verwijderen';
  }

  @override
  String get galleryPolicyAdminsOnly =>
      'Alleen beheerders en eigenaren kunnen dit wijzigen.';

  @override
  String get galleryPolicyWaiting => 'Wacht op goedkeuring';

  @override
  String galleryPolicyRequestedBy(String name) {
    return '$name heeft dit aangevraagd';
  }

  @override
  String get galleryPolicyApprove => 'Goedkeuren';

  @override
  String get galleryPolicyDecline => 'Weigeren';

  @override
  String galleryPolicyApproved(String name) {
    return '$name goedgekeurd en toegevoegd';
  }

  @override
  String galleryPolicyDeclined(String name) {
    return '$name geweigerd';
  }

  @override
  String galleryPolicyApproveFailed(String name, String error) {
    return 'Goedgekeurd, maar $name kon niet worden toegevoegd. $error';
  }

  @override
  String get galleryDigestEmails => 'Maandelijkse galerijselecties';

  @override
  String get galleryDigestHelp =>
      'Eén keer per maand tot zes nieuwe skills, apps en routines die aansluiten bij wat je gebruikt.';

  @override
  String get newsletterTitle => 'De maandelijkse e-mail van Casama';

  @override
  String get newsletterHelp =>
      'Wat nieuw is en wat eraan komt, hooguit één keer per maand.';

  @override
  String get newsletterSignUp =>
      'Stuur me de maandelijkse e-mail van Casama: wat nieuw is en wat eraan komt, hooguit één keer per maand.';

  @override
  String get newsletterCardTitle =>
      'De maandelijkse e-mail van Casama ontvangen?';

  @override
  String get newsletterCardBody =>
      'Wat nieuw is en wat eraan komt, hooguit één keer per maand. Je kunt altijd opzeggen.';

  @override
  String get newsletterCardYes => 'Ja, stuur maar';

  @override
  String get newsletterCardNo => 'Nee, bedankt';

  @override
  String get newsletterCardDone =>
      'Je staat op de lijst. Je kunt dit op elk moment uitschakelen bij Instellingen.';

  @override
  String get galleryKindApp => 'App';

  @override
  String get galleryKindApps => 'Apps';

  @override
  String get galleryKindBot => 'Starterbot';

  @override
  String get galleryKindBots => 'Starterbots';

  @override
  String get galleryKindRoutine => 'Routine';

  @override
  String get galleryKindRoutines => 'Routines';

  @override
  String get galleryKindPlugin => 'Plug-in';

  @override
  String get galleryKindPlugins => 'Plug-ins';

  @override
  String get galleryKindSet => 'Starterset';

  @override
  String get galleryKindSets => 'Startersets';

  @override
  String get galleryTabBrowse => 'Bladeren';

  @override
  String get galleryTabInstalled => 'Geïnstalleerd';

  @override
  String get gallerySearchEverything => 'Alles doorzoeken';

  @override
  String get galleryNewBadge => 'Nieuw';

  @override
  String get galleryRowPicks => 'Selecties';

  @override
  String get galleryRowNew => 'Nieuw';

  @override
  String get galleryRowTrending => 'Trending deze week';

  @override
  String get galleryRowMostUsed => 'Meest gebruikt';

  @override
  String get galleryRowWorksWith => 'Werkt met wat je hebt';

  @override
  String get galleryRowSets => 'Startersets';

  @override
  String get galleryRowSeasonal => 'Passend bij het seizoen';

  @override
  String get galleryFilterFree => 'Gratis';

  @override
  String get galleryFilterPlan => 'Gebruikt credits';

  @override
  String get galleryFilterSelfHosted => 'Werkt zelf gehost';

  @override
  String get galleryFilterComputer => 'Heeft een computer nodig';

  @override
  String get galleryNoFilterMatches => 'Niets komt overeen met deze filters';

  @override
  String get galleryClearFilters => 'Filters wissen';

  @override
  String get galleryRequestThis => 'Dit aanvragen';

  @override
  String get galleryAskCasama => 'Casama vragen dit te maken';

  @override
  String galleryAskPrompt(String query) {
    return 'Maak iets voor mij hiervoor: $query';
  }

  @override
  String get galleryAccessTitle => 'Waartoe het toegang heeft';

  @override
  String galleryAccessReads(String things) {
    return 'Leest: $things';
  }

  @override
  String get galleryAccessRunsCode => 'Voert code uit';

  @override
  String get galleryAccessComputer => 'Gebruikt een computer';

  @override
  String get galleryAccessNothing => 'Leest of wijzigt niets van jou';

  @override
  String get galleryCreditsNone => 'Gebruikt geen credits';

  @override
  String get galleryCreditsLow => 'Gebruikt weinig credits';

  @override
  String get galleryCreditsMedium => 'Gebruikt wat credits';

  @override
  String get galleryCreditsHigh => 'Gebruikt veel credits';

  @override
  String get galleryTryIt => 'Proberen';

  @override
  String galleryUsedBy(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gebruikt door $shown mensen',
      one: 'Gebruikt door 1 persoon',
    );
    return '$_temp0';
  }

  @override
  String galleryRunsFinish(int percent) {
    return '$percent% van de uitvoeringen slaagt';
  }

  @override
  String get galleryAbout => 'Over';

  @override
  String get galleryMadeByCasama => 'Gemaakt door Casama';

  @override
  String get galleryMadeByCommunity => 'Gemaakt door de community';

  @override
  String get galleryMadeReviewed => 'Beoordeeld';

  @override
  String get galleryReviewedHelp => 'De tests zijn geslaagd voor deze versie';

  @override
  String galleryMoreFrom(String name) {
    return 'Meer van $name';
  }

  @override
  String galleryVersion(int version) {
    return 'Versie $version';
  }

  @override
  String galleryUpdatedOn(String date) {
    return 'Bijgewerkt op $date';
  }

  @override
  String galleryRemixOf(String name) {
    return 'Remix van $name';
  }

  @override
  String galleryChangesTitle(String name) {
    return 'Wat er veranderd is in $name';
  }

  @override
  String get galleryBreaking => 'Werkt anders';

  @override
  String galleryAuthorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items in de galerij',
      one: '1 item in de galerij',
    );
    return '$_temp0';
  }

  @override
  String get galleryAuthorEmpty => 'Nog niets in de galerij van deze auteur.';

  @override
  String get galleryInstalledWorkspace => 'In deze werkruimte';

  @override
  String get galleryInstalledDevice => 'Stijlen op dit apparaat';

  @override
  String get galleryInstalledEmptyTitle => 'Nog niets toegevoegd';

  @override
  String get galleryInstalledEmpty =>
      'Skills, apps, routines en stijlen die je uit de galerij toevoegt, verschijnen hier met updates.';

  @override
  String get galleryInstalledError => 'Kan niet laden wat er geïnstalleerd is.';

  @override
  String galleryUpdatesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count updates',
      one: '1 update',
    );
    return '$_temp0';
  }

  @override
  String get galleryUpdate => 'Bijwerken';

  @override
  String galleryUpdated(String name) {
    return '$name bijgewerkt';
  }

  @override
  String galleryUpdateFromTo(int from, int to) {
    return 'Versie $from → $to';
  }

  @override
  String galleryUpdateAskTitle(String name) {
    return '$name bijwerken?';
  }

  @override
  String get galleryUpdateAccessHelp =>
      'De nieuwe versie kan meer dan die je nu hebt:';

  @override
  String get galleryUpdateBreakingHelp =>
      'De nieuwe versie werkt anders, dus controleer hem na het bijwerken.';

  @override
  String galleryUpdateNowReads(String things) {
    return 'Leest nu: $things';
  }

  @override
  String galleryUpdateNowWrites(String action) {
    return 'Kan nu: $action';
  }

  @override
  String get galleryUpdateNowRunsCode => 'Voert nu code uit';

  @override
  String get galleryUpdateNowComputer => 'Gebruikt nu een computer';

  @override
  String get galleryRemove => 'Verwijderen';

  @override
  String galleryRemoveTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get galleryRemoveHelp =>
      'Het wordt uit deze werkruimte verwijderd. Je kunt het altijd opnieuw toevoegen uit de galerij.';

  @override
  String galleryRemoved(String name) {
    return '$name verwijderd';
  }

  @override
  String get galleryRetired => 'Niet meer in de galerij';

  @override
  String get galleryRetiredReplaced =>
      'Niet meer in de galerij; er is een vervanger';

  @override
  String get gallerySeeReplacement => 'Vervanger bekijken';

  @override
  String get galleryForgetLook => 'Uit deze lijst verwijderen';

  @override
  String galleryWizardTitle(String name) {
    return '$name toevoegen';
  }

  @override
  String get galleryWizardAdd => 'Toevoegen';

  @override
  String get galleryWizardRequired => 'Vul dit in';

  @override
  String galleryWizardSetIncludes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bevat $count items',
      one: 'Bevat 1 item',
    );
    return '$_temp0';
  }

  @override
  String get galleryWizardNeeds => 'Wat het nodig heeft';

  @override
  String galleryWizardNeedsSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skills, voor je toegevoegd',
      one: '1 skill, voor je toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String galleryWizardNeedsApps(String apps) {
    return 'Te koppelen apps: $apps';
  }

  @override
  String get galleryWizardBot => 'Toevoegen aan welke bot';

  @override
  String get galleryWizardPickBot => 'Kies een bot';

  @override
  String get galleryWizardSetBotHelp =>
      'Waar de routines van de set terechtkomen. Zonder bot worden ze overgeslagen.';

  @override
  String get galleryWizardSetNotAdded => 'Niet toegevoegd';

  @override
  String get galleryWizardNeedsTitle => 'Koppel je apps';

  @override
  String galleryWizardNeedsHelp(String name) {
    return '$name werkt zodra deze gekoppeld zijn.';
  }

  @override
  String get galleryWizardSkillAdded => 'Toegevoegd';

  @override
  String get galleryWizardConnected => 'Gekoppeld';

  @override
  String get galleryWizardConnect => 'Koppelen';

  @override
  String galleryWizardConnectInApps(String name) {
    return 'Koppel $name bij Instellingen → Apps.';
  }

  @override
  String get galleryWizardContinue => 'Doorgaan';

  @override
  String get galleryWizardSkip => 'Later';

  @override
  String galleryWizardDoneTitle(String name) {
    return '$name is klaar';
  }

  @override
  String get galleryWizardDoneHelp =>
      'Je vindt het bij de rest van je spullen.';

  @override
  String galleryWizardDoneMissing(String apps) {
    return 'Om volledig te werken moeten deze apps gekoppeld zijn: $apps';
  }

  @override
  String get galleryWizardPendingTitle => 'Wacht op goedkeuring';

  @override
  String get galleryWizardPendingHelp =>
      'Je werkruimte vraagt eerst een beheerder. Het wordt toegevoegd zodra die goedkeurt.';

  @override
  String get galleryRequestsTitle => 'Verzoeken';

  @override
  String get galleryRequestsHelp =>
      'Ideeën voor de galerij. Stem op wat je wilt; makers kiezen uit de populairste.';

  @override
  String get galleryRequestsLinkHelp =>
      'Vraag om iets wat er nog niet is, of stem';

  @override
  String get galleryRequestsTop => 'Populairst';

  @override
  String get galleryRequestsNew => 'Nieuw';

  @override
  String get galleryRequestsEmpty => 'Nog geen verzoeken. Wees de eerste.';

  @override
  String get galleryRequestsError => 'Kan verzoeken niet laden.';

  @override
  String get galleryRequestNew => 'Nieuw verzoek';

  @override
  String get galleryRequestNewHelp =>
      'Vertel wat je graag gemaakt wilt zien. Vergelijkbare verzoeken worden samengevoegd.';

  @override
  String get galleryRequestKind => 'Soort';

  @override
  String get galleryRequestTitleLabel => 'Wat moet het doen?';

  @override
  String get galleryRequestTitleLength => 'Gebruik 4 tot 80 tekens.';

  @override
  String get galleryRequestDetails => 'Details (optioneel)';

  @override
  String get galleryRequestSend => 'Verzoek versturen';

  @override
  String get galleryRequestSent => 'Verzoek verstuurd';

  @override
  String galleryRequestSimilar(String title) {
    return '“$title” was al aangevraagd, dus je stem is daarheen gegaan';
  }

  @override
  String get galleryRequestMine => 'Van jou';

  @override
  String get galleryRequestVote => 'Stemmen';

  @override
  String get galleryRequestOpen => 'Open';

  @override
  String get galleryRequestPlanned => 'Gepland';

  @override
  String get galleryRequestDone => 'Klaar';

  @override
  String get galleryRequestDeclined => 'Afgewezen';

  @override
  String get gallerySubmitStart => 'Inzenden voor de galerij';

  @override
  String get gallerySubmissionsLinkHelp =>
      'Deel een stijl, skill, routine of bot die je hebt gemaakt';

  @override
  String get gallerySubmitPick => 'Wat wil je delen?';

  @override
  String get gallerySubmitPickHelp =>
      'Kies iets wat je hebt gemaakt. Het wordt beoordeeld voordat het in de galerij komt.';

  @override
  String get galleryLooksMine => 'Je stijlen';

  @override
  String get gallerySubmitCurrentScheme => 'Kleurenschema in gebruik';

  @override
  String get gallerySubmitCurrentWallpaper => 'Achtergrond in gebruik';

  @override
  String get gallerySubmitMyWallpaper => 'Mijn achtergrond';

  @override
  String gallerySubmitKindTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'app': 'Een app inzenden',
      'bot': 'Een starterbot inzenden',
      'routine': 'Een routine inzenden',
      'plugin': 'Een plug-in inzenden',
      'set': 'Een starterset inzenden',
      'theme': 'Een thema inzenden',
      'scheme': 'Een kleurenschema inzenden',
      'wallpaper': 'Een achtergrond inzenden',
      'other': 'Een skill inzenden',
    });
    return '$_temp0';
  }

  @override
  String get gallerySubmitHelp =>
      'Je weergavenaam wordt als auteur getoond. Je e-mailadres wordt nooit gedeeld.';

  @override
  String get gallerySubmitName => 'Naam';

  @override
  String get gallerySubmitNameLength => 'Gebruik 1 tot 60 tekens.';

  @override
  String get gallerySubmitTags => 'Tags';

  @override
  String get gallerySubmitTagsHelp => 'Maximaal zes, gescheiden door komma’s';

  @override
  String get gallerySubmitLicense => 'Licentie';

  @override
  String gallerySubmitRemix(String name) {
    return 'Vermeldt het origineel: $name';
  }

  @override
  String get gallerySubmitRemixUnnamed =>
      'Vermeldt het originele item uit de galerij';

  @override
  String get gallerySubmitSend => 'Inzenden';

  @override
  String get gallerySubmitted => 'Verstuurd ter beoordeling';

  @override
  String get gallerySubmissionsTitle => 'Mijn inzendingen';

  @override
  String get gallerySubmissionsHelp =>
      'Wat je naar de galerij hebt gestuurd en hoe het ervoor staat.';

  @override
  String get gallerySubmissionsSent => 'Verstuurd';

  @override
  String get gallerySubmissionsEmpty => 'Nog niets verstuurd.';

  @override
  String get gallerySubmissionsError => 'Kan je inzendingen niet laden.';

  @override
  String get gallerySubmissionOpen => 'In beoordeling';

  @override
  String get gallerySubmissionMerged => 'In de galerij';

  @override
  String get gallerySubmissionClosed => 'Niet geaccepteerd';

  @override
  String get gallerySubmissionFailed => 'Kon niet worden verstuurd';

  @override
  String get galleryMyItems => 'Je items in de galerij';

  @override
  String galleryReportsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count openstaande meldingen',
      one: '1 openstaande melding',
    );
    return '$_temp0';
  }

  @override
  String get islandBot => 'Een bot';

  @override
  String get islandNeedsOk => 'Wacht op je akkoord';

  @override
  String get islandTakeOver => 'Wil dat jij het overneemt';

  @override
  String get islandWriting => 'Schrijft een antwoord';

  @override
  String get islandWorking => 'Bezig';

  @override
  String get islandFinished => 'Klaar';

  @override
  String get islandStoppedProblem => 'Gestopt met een probleem';

  @override
  String get islandOnThisMac => 'Op deze Mac';

  @override
  String get islandStale => 'Open Casama voor de nieuwste status';

  @override
  String get islandOpen => 'Openen';

  @override
  String get islandStop => 'Stoppen';

  @override
  String get islandAllow => 'Toestaan';

  @override
  String get islandDeny => 'Weigeren';

  @override
  String get islandReview => 'Bekijken';

  @override
  String get islandNothing => 'Er is nu geen bot bezig';

  @override
  String get islandQuickAsk => 'Snelle vraag…';

  @override
  String get islandOpenCasama => 'Casama openen';

  @override
  String get islandSettings => 'Instellingen…';

  @override
  String get islandQuit => 'Casama stoppen';

  @override
  String get islandAskHint => 'Vraag een bot…';

  @override
  String get islandNeedsYou => 'Wacht op jou';

  @override
  String get islandDropHere => 'Zet neer om een bot te vragen';

  @override
  String get siriSignedOut => 'Log eerst in bij Casama.';

  @override
  String get siriOpenToFinish => 'Open Casama om af te ronden.';

  @override
  String get siriTooMany =>
      'Dat zijn wel heel veel vragen in één minuut. Open Casama om verder te gaan.';

  @override
  String get siriNoCredits =>
      'Je credits zijn op. Open Casama om meer toe te voegen.';

  @override
  String get siriOffline => 'Casama kan het internet nu niet bereiken.';

  @override
  String siriNeedsYou(String bot) {
    return '$bot heeft eerst je akkoord nodig. Open Casama om het te bekijken.';
  }

  @override
  String siriBotFailed(String bot) {
    return '$bot is tegen een probleem aangelopen. Open Casama om te zien wat er is gebeurd.';
  }

  @override
  String siriRepliedHidden(String bot) {
    return '$bot heeft geantwoord. Open Casama om het te lezen.';
  }

  @override
  String siriStillWorking(String bot) {
    return '$bot is er nog mee bezig. Je krijgt een melding zodra het klaar is.';
  }

  @override
  String siriAnsweredBy(String bot) {
    return '$bot heeft geantwoord.';
  }

  @override
  String siriRoutineStarted(String routine) {
    return '$routine gestart.';
  }

  @override
  String get siriNothingNeedsYou => 'Er wacht nu niets op jou.';

  @override
  String siriThingsNeedYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Er wachten $count dingen op jou.',
      one: 'Er wacht één ding op jou.',
    );
    return '$_temp0';
  }

  @override
  String siriNeedsYouBots(String bots) {
    return 'Wacht op jou: $bots.';
  }

  @override
  String get siriComputersUnavailable =>
      'Computers zijn niet beschikbaar voor dit account.';

  @override
  String get siriNoComputers => 'Je hebt geen computers in deze werkruimte.';

  @override
  String siriStartingComputer(String computer) {
    return '$computer wordt gestart.';
  }

  @override
  String get siriComputerFailed => 'Kan de computer nu niet starten.';

  @override
  String get siriWhichBotToStop => 'Welke bot moet ik stoppen?';

  @override
  String get siriBotNotRunning => 'Die bot is nu niet bezig.';

  @override
  String get siriStopped => 'Gestopt.';

  @override
  String get siriStopFailed => 'Kan de bot nu niet stoppen.';

  @override
  String get focusFilterShowingAll => 'Focusfilter · Toont alles';

  @override
  String focusFilterShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Focusfilter · $count getoond',
      one: 'Focusfilter · 1 getoond',
    );
    return '$_temp0';
  }

  @override
  String get under13Title => 'Casama is voor mensen van 13 jaar en ouder';

  @override
  String get under13Body =>
      'Op basis van de opgegeven leeftijdscategorie kan dit account Casama niet gebruiken. Je kunt uitloggen of je gegevens uit een ander account exporteren.';

  @override
  String get siriSpotlightSetting => 'Tonen in Spotlight en Siri';

  @override
  String get siriSpotlightSettingHelp =>
      'Botnamen, routinenamen en chattitels verschijnen in Spotlight en Siri op dit apparaat. Nooit wat er in een chat wordt gezegd. Uit wanneer het appslot aanstaat.';

  @override
  String get geminiSetting => 'Gemini Casama laten gebruiken';

  @override
  String get geminiSettingHelp =>
      'Wanneer je Gemini vraagt om Casama te gebruiken, kan het je bots iets vragen, zien wat op jou wacht en je routines op deze telefoon uitvoeren. Het keurt nooit iets goed: verzoeken openen hier. Antwoorden blijven verborgen in een privéwerkruimte, met Antwoordtekst verbergen of wanneer het appslot aanstaat.';

  @override
  String get geminiOff =>
      'Gemini is uitgeschakeld voor Casama op deze telefoon. Schakel het in bij Casama: Instellingen, Privacy.';

  @override
  String get islandBotWorking => 'Een bot is bezig';

  @override
  String get islandOnThisComputer => 'op deze computer';

  @override
  String get islandOnACall => 'In gesprek';

  @override
  String get islandStartElsewhere => 'Bots die je ergens anders start';

  @override
  String get islandStartElsewhereHelp =>
      'Toon wat je op een ander apparaat start, zoals je Mac, ook op het toegangsscherm van deze telefoon.';

  @override
  String get islandBotsAtWork => 'Bots aan het werk';

  @override
  String islandSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stappen',
      one: '1 stap',
    );
    return '$_temp0';
  }

  @override
  String get showBotsInNotch => 'Bots tonen in de notch';

  @override
  String get showBotsInNotchHelp =>
      'Wat je bots aan het doen zijn, rond de camera. Het menubalkicoon toont het hoe dan ook.';

  @override
  String get notchOnHover => 'De notch openen bij aanwijzen';

  @override
  String get notchOnHoverHelp => 'Uit: klik op de notch om hem te openen.';

  @override
  String get sitePublishToWeb => 'Publiceren op het web';

  @override
  String get sitePublishToWebHelp => 'Geef het een eigen webadres.';

  @override
  String get siteAddressName => 'Adresnaam';

  @override
  String get siteAddressRules =>
      '3 tot 40 kleine letters, cijfers en streepjes, beginnend en eindigend met een letter of cijfer.';

  @override
  String get siteAddressChecking => 'Controleren…';

  @override
  String get siteAddressAvailable => 'Beschikbaar';

  @override
  String get siteAddressTaken => 'Deze naam is niet beschikbaar.';

  @override
  String get siteAnyoneCanOpen => 'Iedereen met het adres kan het openen.';

  @override
  String get sitePublish => 'Publiceren';

  @override
  String get siteOnTheWeb => 'Op het web';

  @override
  String get siteSearchEngines => 'Laten vinden door zoekmachines';

  @override
  String get siteSearchEnginesHelp =>
      'Zet het in Google en andere zoekmachines.';

  @override
  String get siteSearchEnginesPaid => 'Vereist een betaald abonnement.';

  @override
  String get siteUseOwnDomain => 'Je eigen domein gebruiken';

  @override
  String get siteUnpublish => 'Publicatie intrekken';

  @override
  String get siteUnpublishTitle => 'Publicatie van deze site intrekken?';

  @override
  String get siteUnpublishBody =>
      'Hij opent niet meer op zijn webadressen. Hij blijft in je Bibliotheek staan.';

  @override
  String get siteHostLive => 'Live';

  @override
  String get siteHostWaitingForDns => 'Wacht op DNS';

  @override
  String get siteHostGettingCertificate => 'Certificaat ophalen';

  @override
  String get siteHostNeedsAttention => 'Vraagt aandacht';

  @override
  String get siteHostPaused => 'Gepauzeerd';

  @override
  String get siteHostSuspended => 'Geschorst';

  @override
  String get settingsDomains => 'Domeinen';

  @override
  String get settingsDomainsHelp =>
      'Open je sites op een domein dat van jou is.';

  @override
  String get settingsSearchHint => 'Instellingen zoeken';

  @override
  String settingsSearchNone(String query) {
    return 'Geen instellingen die overeenkomen met “$query”.';
  }

  @override
  String get domainsEmpty =>
      'Koppel een domein dat van jou is, zoals bakkerij.nl, en je site opent daar.';

  @override
  String get domainsConnectOwn => 'Een eigen domein koppelen';

  @override
  String get domainStateLive => 'Live';

  @override
  String get domainStateWaitingDns => 'Wacht op DNS';

  @override
  String get domainStateWaitingCert => 'Certificaat ophalen';

  @override
  String get domainStatePaused => 'Gepauzeerd';

  @override
  String get domainStateNeedsAttention => 'Vraagt aandacht';

  @override
  String get domainNoSite => 'Nog geen site';

  @override
  String get domainConnectField => 'Jouw domein';

  @override
  String get domainConnectHelp =>
      'Typ het zoals bakkerij.nl, www.bakkerij.nl of shop.bakkerij.nl.';

  @override
  String get domainConnectSite => 'Site om te tonen';

  @override
  String get domainSiteNone => 'Geen';

  @override
  String get domainSiteNoneHelp =>
      'Het domein toont niets totdat je een site kiest.';

  @override
  String get domainConnect => 'Koppelen';

  @override
  String get domainClaimTitle => 'Laat zien dat het van jou is';

  @override
  String get domainClaimBody =>
      'Een andere werkruimte heeft dit domein gekoppeld. Voeg dit record toe om te laten zien dat het van jou is en tik daarna opnieuw op Koppelen.';

  @override
  String get domainRecordType => 'Type';

  @override
  String get domainRecordName => 'Naam';

  @override
  String get domainRecordValue => 'Waarde';

  @override
  String get domainSite => 'Site';

  @override
  String get domainPickSite => 'Kies een site';

  @override
  String get domainHosts => 'Adressen';

  @override
  String get domainPrimary => 'Primair';

  @override
  String get domainPrimaryHelp =>
      'Bezoekers komen hier terecht; de andere adressen sturen ze hiernaartoe door.';

  @override
  String get domainMakePrimary => 'Primair maken';

  @override
  String get domainRecordsTitle => 'Records om toe te voegen';

  @override
  String get domainRecordsAtCloudflare =>
      'Voeg deze toe bij Cloudflare. Zet de records op ‘Alleen DNS’.';

  @override
  String domainRecordsAt(String provider) {
    return 'Voeg deze toe in je DNS-instellingen bij $provider.';
  }

  @override
  String get domainRecordsGeneric =>
      'Voeg deze toe waar de DNS van je domein wordt beheerd, meestal bij het bedrijf waar je het hebt gekocht.';

  @override
  String get domainRecordsNone => 'Niets om toe te voegen. Alles staat klaar.';

  @override
  String get domainRecordOptional => 'Optioneel';

  @override
  String domainRecordForward(String from, String to) {
    return 'Schakel doorsturen in van $from naar $to bij het bedrijf waar je het domein hebt gekocht.';
  }

  @override
  String get domainRecordFound => 'Gevonden';

  @override
  String get domainRecordNotFound => 'Nog niet gevonden';

  @override
  String get domainCheckAgain => 'Opnieuw controleren';

  @override
  String get domainCheckTooSoon =>
      'We hebben net gecontroleerd. Probeer het over een paar seconden opnieuw.';

  @override
  String get domainChecksItself =>
      'We controleren ook vanzelf, dus je kunt dit scherm verlaten.';

  @override
  String get domainHistory => 'Geschiedenis';

  @override
  String get domainEventConnected => 'Gekoppeld';

  @override
  String get domainEventProved => 'Records gevonden';

  @override
  String get domainEventLive => 'Live';

  @override
  String get domainEventNeedsDns => 'Wacht nog steeds op DNS';

  @override
  String get domainEventFailed => 'Kon instellen niet voltooien';

  @override
  String get domainEventDisconnected =>
      'Records verwijderd, dus het is ontkoppeld';

  @override
  String get domainEventPaused => 'Gepauzeerd: je abonnement dekt dit niet';

  @override
  String get domainEventResumed => 'Weer actief';

  @override
  String get domainEventRemoved => 'Ontkoppeld';

  @override
  String get domainEventClaim => 'Gevraagd om te bewijzen dat het van jou is';

  @override
  String get domainEventClaimAttempt =>
      'Een andere werkruimte probeerde het te koppelen';

  @override
  String get domainEventOverLimit => 'Boven de limiet van je abonnement';

  @override
  String get domainEventSuspended => 'Geschorst';

  @override
  String get domainEventOther => 'Bijgewerkt';

  @override
  String domainDisconnectTitle(String name) {
    return '$name ontkoppelen?';
  }

  @override
  String get domainDisconnectBody =>
      'Je site opent niet meer op dit domein. Je kunt de records achteraf verwijderen bij je DNS-aanbieder.';

  @override
  String get domainsFind => 'Domein zoeken';

  @override
  String get domainsEmptyBuy =>
      'Koop een domein voor je site, of koppel er een dat je al hebt.';

  @override
  String get domainFindField => 'Naam of een paar woorden';

  @override
  String get domainFindHint => 'bakkerij';

  @override
  String get domainFindHelp => 'Prijzen zijn per jaar en exclusief btw.';

  @override
  String get domainFindNone => 'Geen namen gevonden. Probeer andere woorden.';

  @override
  String get domainFindNotOffered =>
      'Een domein kopen is in deze app niet beschikbaar. Je kunt nog steeds een eigen domein koppelen.';

  @override
  String domainPricePerYear(String price) {
    return '$price per jaar exclusief btw';
  }

  @override
  String domainRenewsAt(String price) {
    return 'Verlengt voor $price';
  }

  @override
  String get domainReasonTaken => 'Bezet';

  @override
  String get domainReasonPremium => 'Premiumnaam, wordt hier niet verkocht';

  @override
  String get domainReasonNotSold => 'Wordt hier niet verkocht';

  @override
  String get domainBuy => 'Kopen';

  @override
  String domainBuyTitle(String name) {
    return '$name kopen';
  }

  @override
  String domainBuyPrice(String price, String renew) {
    return '$price voor het eerste jaar, daarna $renew per jaar, exclusief btw.';
  }

  @override
  String get domainBuyFinal =>
      'Aankopen zijn definitief zodra het domein is geregistreerd. Als het niet kan worden geregistreerd, krijg je het volledige bedrag terug.';

  @override
  String get domainBuyTerms => 'Ik ga akkoord met de domeinvoorwaarden';

  @override
  String get domainBuyReadTerms => 'Lees de voorwaarden';

  @override
  String get domainRenewAuto => 'Automatisch verlengen';

  @override
  String get domainRenewAutoHelp =>
      'Schrijft ongeveer twee weken voor het vervallen af van je opgeslagen betaalmethode.';

  @override
  String get domainBuySite => 'Site om te tonen';

  @override
  String get domainBuyPayInBrowser =>
      'Rond de betaling af in je browser. Dit scherm kijkt mee.';

  @override
  String get domainContactTitle => 'Contactgegevens';

  @override
  String get domainContactHelp =>
      'De persoon of het bedrijf op wiens naam het domein wordt geregistreerd. Registrars houden dit privé.';

  @override
  String get domainContactFirstName => 'Voornaam';

  @override
  String get domainContactLastName => 'Achternaam';

  @override
  String get domainContactOrganization => 'Bedrijf (optioneel)';

  @override
  String get domainContactAddress1 => 'Adres';

  @override
  String get domainContactAddress2 => 'Adresregel 2 (optioneel)';

  @override
  String get domainContactCity => 'Plaats';

  @override
  String get domainContactState => 'Provincie, staat of regio';

  @override
  String get domainContactZip => 'Postcode';

  @override
  String get domainContactCountry => 'Landcode';

  @override
  String get domainContactCountryHint => 'NL';

  @override
  String get domainContactPhone => 'Telefoon';

  @override
  String get domainContactPhoneHint => '+31 20 123 4567';

  @override
  String get domainContactEmail => 'E-mail';

  @override
  String get domainContactRequired => 'Vereist';

  @override
  String get domainContactCountryInvalid =>
      'Gebruik een code van twee letters, zoals NL';

  @override
  String get domainContactPhoneInvalid =>
      'Gebruik het internationale formaat, zoals +31 20 123 4567';

  @override
  String get domainContactEmailInvalid => 'Voer een geldig e-mailadres in';

  @override
  String get domainContactSave => 'Opslaan';

  @override
  String get domainContactSaved => 'Contactgegevens opgeslagen.';

  @override
  String get domainContactChangeNote =>
      'Wijzigingen gelden voor elk domein dat deze werkruimte heeft gekocht. Een nieuw e-mailadres moet opnieuw worden bevestigd.';

  @override
  String get domainOrderTitle => 'Je bestelling';

  @override
  String get domainOrderWaitingPayment => 'Wacht op je betaling in de browser.';

  @override
  String domainOrderRegistering(String name) {
    return '$name registreren…';
  }

  @override
  String domainOrderSettingUp(String name) {
    return '$name instellen…';
  }

  @override
  String domainOrderRefunding(String name) {
    return 'We konden $name niet registreren. We betalen je nu terug…';
  }

  @override
  String domainOrderRefunded(String name) {
    return 'We konden $name niet registreren, dus we hebben je het volledige bedrag terugbetaald.';
  }

  @override
  String get domainOrderAbandoned =>
      'Deze betaling is niet afgerond, dus er is niets afgeschreven.';

  @override
  String get domainOrderNeedsAttention =>
      'Er is iets misgegaan met deze bestelling. We hebben bericht gekregen en lossen het op.';

  @override
  String domainOrderDone(String name) {
    return '$name is van jou.';
  }

  @override
  String get domainOrderLeave =>
      'Je kunt dit scherm verlaten. We laten het weten zodra het klaar is.';

  @override
  String get domainOrderBack => 'Terug naar Domeinen';

  @override
  String domainRenewsOn(String date) {
    return 'Verlengt op $date';
  }

  @override
  String domainExpiresOn(String date) {
    return 'Vervalt op $date';
  }

  @override
  String domainRenewPrice(String price) {
    return '$price per jaar exclusief btw';
  }

  @override
  String get domainRenewNow => 'Nu verlengen';

  @override
  String get domainRenewPayInBrowser =>
      'Rond de betaling af in je browser. De nieuwe datum verschijnt hier zodra er betaald is.';

  @override
  String get domainRenewCharged =>
      'Verlengd. De nieuwe datum verschijnt hier over een minuut.';

  @override
  String get domainRegistration => 'Registratie';

  @override
  String domainExpired(String date) {
    return 'Vervallen op $date. Verleng binnen 25 dagen na die datum om het te behouden.';
  }

  @override
  String get domainLapsed =>
      'Dit domein is verlopen. Schrijf naar support om te vragen of het hersteld kan worden; dat is niet gegarandeerd.';

  @override
  String get domainSuspendedLine =>
      'Dit domein is geschorst. Schrijf naar support om te achterhalen waarom.';

  @override
  String get domainVerifyTitle => 'Bevestig het e-mailadres van de registrant';

  @override
  String get domainVerifyBody =>
      'De registrar heeft een e-mail gestuurd naar het adres van de registrant. Open die en bevestig, anders stopt het domein met werken.';

  @override
  String get domainVerifySendAgain => 'Opnieuw versturen';

  @override
  String get domainVerifySent =>
      'Verstuurd. Controleer de inbox van de registrant.';

  @override
  String get domainDnsRecords => 'DNS-records';

  @override
  String get domainDnsRecordsHelp => 'E-mail, subdomeinen en sitecontroles';

  @override
  String get domainMoveOut => 'Verhuizen naar een andere registrar';

  @override
  String domainMoveOutAfter(String date) {
    return 'Kan verhuizen na $date';
  }

  @override
  String get domainMoveOutHelp =>
      'Haal een verhuiscode op voor een andere registrar';

  @override
  String domainMoveOutTitle(String name) {
    return '$name verhuizen?';
  }

  @override
  String domainMoveOutBody(String name) {
    return 'Dit ontgrendelt het domein en toont de verhuiscode één keer. Typ $name om te bevestigen.';
  }

  @override
  String get domainMoveOutConfirm => 'Verhuiscode ophalen';

  @override
  String domainMoveOutLocked(String date) {
    return 'Kan verhuizen na $date.';
  }

  @override
  String get domainTransferCodeTitle => 'Verhuiscode';

  @override
  String get domainTransferCodeBody =>
      'Geef deze code aan de nieuwe registrar. Hij wordt maar één keer getoond, dus kopieer hem nu.';

  @override
  String get domainTransferCode => 'Code';

  @override
  String get domainUnlocked => 'Ontgrendeld voor verhuizing';

  @override
  String get domainLockAgain => 'Opnieuw vergrendelen';

  @override
  String get domainLocked => 'Weer vergrendeld.';

  @override
  String get domainReauthTitle => 'Opnieuw inloggen';

  @override
  String get domainReauthSendCode => 'Mail mij een code';

  @override
  String domainReauthCodeSent(String email) {
    return 'We hebben een code gestuurd naar $email.';
  }

  @override
  String get domainReauthCode => 'Code uit de e-mail';

  @override
  String get domainReauthSignIn => 'Inloggen';

  @override
  String get domainReauthSignOut =>
      'Log uit en weer in, en probeer het daarna nog eens.';

  @override
  String get dnsRecordsEmpty => 'Nog geen records.';

  @override
  String get dnsRecordAdd => 'Record toevoegen';

  @override
  String get dnsRecordEdit => 'Record bewerken';

  @override
  String get dnsRecordManaged => 'Gebruikt door je Casama-site';

  @override
  String get dnsRecordType => 'Type';

  @override
  String get dnsRecordHost => 'Naam';

  @override
  String dnsRecordHostHelp(String name) {
    return 'Laat leeg voor $name zelf, of typ www, shop…';
  }

  @override
  String get dnsRecordAnswer => 'Waarde';

  @override
  String get dnsRecordTtl => 'TTL (seconden)';

  @override
  String get dnsRecordPriority => 'Prioriteit';

  @override
  String get dnsRecordSave => 'Opslaan';

  @override
  String get dnsRecordDeleteTitle => 'Dit record verwijderen?';

  @override
  String dnsRecordDeleteBody(String type, String host, String answer) {
    return '$type $host → $answer';
  }

  @override
  String get dnsRecordTtlInvalid => '300 seconden of meer';

  @override
  String get dnsRecordAnswerRequired => 'Vereist';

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
  String get deleteAccountDomains => 'Gekochte domeinen in je werkruimtes';

  @override
  String get deleteAccountDomainsBody =>
      'Deze domeinen blijven geregistreerd tot ze vervallen. Ze worden niet verlengd en hun sites gaan offline.';

  @override
  String get whatsNew010Sites =>
      'Zet een pagina op het web met een eigen adres en gebruik er je eigen domein voor.';

  @override
  String get inAppAlertOpen => 'Openen';

  @override
  String get pushPrefsTitle => 'Meldingen';

  @override
  String get pushPrefsHelp =>
      'Kies wat er op je apparaten mag trillen of klinken. Alles komt nog steeds in je Inbox.';

  @override
  String get pushAllOn => 'Alles aan';

  @override
  String pushKindOff(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'replies': 'Antwoorden uit',
      'needsYou': 'Wacht op jou uit',
      'routines': 'Routines en briefings uit',
      'suggestions': 'Suggesties en tussentijdse berichten uit',
      'other': 'Account uit',
    });
    return '$_temp0';
  }

  @override
  String pushSomeOff(int count) {
    return '$count soorten uit';
  }

  @override
  String get pushReplies => 'Antwoorden';

  @override
  String get pushRepliesHelp =>
      'Wanneer een bot iets beantwoordt wat je hebt gevraagd, als je de chat hebt verlaten.';

  @override
  String get pushNeedsYou => 'Wacht op jou';

  @override
  String get pushNeedsYouHelp =>
      'Goedkeuringen, wachtwoorden en overnames waar je bots op wachten.';

  @override
  String get pushNeedsYouOffWarning =>
      'Uit: je bots wachten tot je de app opent.';

  @override
  String get pushRoutines => 'Routines en briefings';

  @override
  String get pushRoutinesHelp =>
      'Resultaten van routines en je ochtendbriefing.';

  @override
  String get pushSuggestions => 'Suggesties en tussentijdse berichten';

  @override
  String get pushSuggestionsHelp =>
      'Dingen die je bots aanbieden voor je te doen.';

  @override
  String get pushAccount => 'Account';

  @override
  String get pushAccountHelp => 'Credits die opraken, projecten en je server.';

  @override
  String get pushHideReplyText => 'Antwoordtekst verbergen';

  @override
  String get pushHideReplyTextHelp =>
      'Meldingen zeggen dat een bot heeft geantwoord, zonder de tekst zelf.';

  @override
  String get reactToMessage => 'Reageren';

  @override
  String get moreReactions => 'Meer reacties';

  @override
  String get reactionsTitle => 'Reacties';

  @override
  String get reactionsAll => 'Alle';

  @override
  String get reactionsYou => 'Jij';

  @override
  String get reactionsTapToRemove => 'Tik om te verwijderen';

  @override
  String get reactionsNone => 'Nog geen reacties.';

  @override
  String get reactionsLoadFailed => 'Kon niet laden wie er gereageerd heeft.';

  @override
  String get searchEmoji => 'Emoji zoeken';

  @override
  String reactionChip(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reacties',
      one: '1 reactie',
    );
    return '$emoji, $_temp0';
  }

  @override
  String reactionChipMine(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reacties',
      one: '1 reactie',
    );
    return '$emoji, $_temp0, inclusief die van jou';
  }

  @override
  String reactionQuick(String emoji) {
    return 'Reageren met $emoji';
  }

  @override
  String reactionRemove(String emoji) {
    return 'Verwijder je $emoji-reactie';
  }

  @override
  String get packsShelfTitle => 'Pakketten';

  @override
  String get packsShelfHelp =>
      'Bots, skills en routines die samenwerken, in één keer toegevoegd.';

  @override
  String get packReviewed => 'Beoordeeld';

  @override
  String get packNotReviewed => 'Niet beoordeeld door Casama';

  @override
  String packCountBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bots',
      one: '1 bot',
    );
    return '$_temp0';
  }

  @override
  String packCountSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skills',
      one: '1 skill',
    );
    return '$_temp0';
  }

  @override
  String packCountRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count routines',
      one: '1 routine',
    );
    return '$_temp0';
  }

  @override
  String packCountApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String packCountLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stijlen',
      one: '1 stijl',
    );
    return '$_temp0';
  }

  @override
  String packCountTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tools',
      one: '1 tool',
    );
    return '$_temp0';
  }

  @override
  String packCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get packStarterSet => 'Starterset';

  @override
  String get packAddFromLink => 'Een pakket toevoegen via een link';

  @override
  String get packAddFromLinkHelp =>
      'Plak een GitHub-link naar een pakket en bekijk eerst wat het toevoegt.';

  @override
  String get packAddFromFile => 'Toevoegen vanuit een bestand';

  @override
  String get packAddFromFileHelp => 'Kies het .zip-bestand van een pakket.';

  @override
  String get packLinkLabel => 'GitHub-link';

  @override
  String get packFileUnreadable => 'Dat bestand is geen .zip van een pakket.';

  @override
  String get packFileTooBig => 'Dat bestand is te groot voor een pakket.';

  @override
  String packSource(String where, String commit) {
    return '$where op $commit';
  }

  @override
  String get packFromFile => 'Uit een bestand';

  @override
  String get packFromShare => 'Met jou gedeeld';

  @override
  String get packAlreadyHere => 'Deze werkruimte heeft dit pakket al.';

  @override
  String get packOpenInstalled => 'Geïnstalleerde pakketten bekijken';

  @override
  String get packAdd => 'Pakket toevoegen';

  @override
  String packWizardTitle(String name) {
    return '$name toevoegen';
  }

  @override
  String get packWhatsInside => 'Wat erin zit';

  @override
  String get packWhatsInsideHelp => 'Vink uit wat je niet wilt.';

  @override
  String get packSectionBots => 'Bots';

  @override
  String get packSectionSkills => 'Skills';

  @override
  String get packSectionRoutines => 'Routines';

  @override
  String get packSectionApps => 'Apps';

  @override
  String get packSectionLooks => 'Stijlen';

  @override
  String get packSectionIncludes => 'Uit de galerij';

  @override
  String get packSectionTools => 'Tools';

  @override
  String get packSkillRunsScripts =>
      'Voert scripts uit op de computer van de bot';

  @override
  String get packSkillForWorkspace => 'Voor de hele werkruimte';

  @override
  String packRoutineRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Draait ongeveer $count keer per week',
      one: 'Draait ongeveer eens per week',
      zero: 'Draait af en toe',
    );
    return '$_temp0';
  }

  @override
  String packAppHost(String host) {
    return 'Praat met $host';
  }

  @override
  String packToolRemote(String url) {
    return 'Maakt verbinding met $url';
  }

  @override
  String get packIncludeMissing => 'Niet gevonden in de galerij';

  @override
  String get packLookHelp =>
      'Je kunt het na het toevoegen op dit apparaat gebruiken.';

  @override
  String get packNothingTicked =>
      'Vink minstens één ding aan om toe te voegen.';

  @override
  String get packQuestions => 'Een paar vragen';

  @override
  String get packQuestionsHelp =>
      'Het pakket vult deze in bij zijn bots en routines.';

  @override
  String get packSecretsTitle => 'Sleutels en instellingen';

  @override
  String get packSecretsHelp =>
      'De tools van het pakket hebben deze nodig om te werken.';

  @override
  String get packReachTitle => 'Wat het kan bereiken';

  @override
  String get packReachHelp =>
      'Door Casama bepaald op basis van de bestanden van het pakket.';

  @override
  String get packReachRunsCode => 'Voert code uit';

  @override
  String get packReachComputer => 'Gebruikt de computer van de bot';

  @override
  String packReachHosts(String hosts) {
    return 'Praat met $hosts';
  }

  @override
  String get packReachNoHosts => 'Praat niet met andere sites';

  @override
  String packReachSecrets(String names) {
    return 'Gebruikt sleutels: $names';
  }

  @override
  String packReachRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ongeveer $count geplande uitvoeringen per week',
      one: 'Ongeveer 1 geplande uitvoering per week',
      zero: 'Geen geplande uitvoeringen',
    );
    return '$_temp0';
  }

  @override
  String get packUnreviewedWarning =>
      'Casama heeft dit pakket niet beoordeeld. Voeg het alleen toe als je vertrouwt waar het vandaan komt. De routines beginnen uitgeschakeld.';

  @override
  String get packPickBotTitle => 'Welke bot krijgt het?';

  @override
  String get packPickBotHelp =>
      'Dit pakket bevat geen bot. Kies er een voor de routines en tools.';

  @override
  String packDoneTitle(String name) {
    return '$name staat erop';
  }

  @override
  String get packDoneHelp => 'Dit is wat het heeft toegevoegd.';

  @override
  String get packPendingHelp =>
      'We hebben het aan een beheerder gevraagd. Het pakket wordt toegevoegd zodra die het goedkeurt.';

  @override
  String get packStatusInstalled => 'Toegevoegd';

  @override
  String get packStatusPending => 'Wacht op een beheerder';

  @override
  String get packStatusSkipped => 'Overgeslagen';

  @override
  String get packStatusFailed => 'Niet gelukt';

  @override
  String get packStatusDevice => 'Op dit apparaat';

  @override
  String get packConnectTitle => 'Koppel de apps ervan';

  @override
  String get packConnectHelp =>
      'De bots werken volledig zodra deze gekoppeld zijn.';

  @override
  String get packLooksTitle => 'Een stijl gebruiken op dit apparaat?';

  @override
  String get packUseLook => 'Gebruiken';

  @override
  String get packLookInUse => 'In gebruik';

  @override
  String get packInstalledTitle => 'Dat pakket is er al';

  @override
  String get packsInstalledTitle => 'Geïnstalleerde pakketten';

  @override
  String get packsInstalledRow =>
      'Pakketten die deze werkruimte heeft toegevoegd, met updates';

  @override
  String get packsInstalledEmpty =>
      'Nog geen pakketten. Vind er een op het Pakketten-overzicht, of voeg er een toe via een link.';

  @override
  String get packEditedBadge => 'Door jou bewerkt';

  @override
  String get packRemove => 'Verwijderen';

  @override
  String get packUpToDate => 'Dit pakket is up-to-date.';

  @override
  String get packCantCheck =>
      'Dit pakket komt uit een bestand of link en kan niet op updates controleren.';

  @override
  String packUpdateTitle(String name) {
    return '$name bijwerken';
  }

  @override
  String packDiffAdded(String names) {
    return 'Nieuw: $names';
  }

  @override
  String packDiffRemoved(String names) {
    return 'Verwijderd: $names';
  }

  @override
  String packDiffChanged(String name) {
    return 'Gewijzigd: $name';
  }

  @override
  String packDiffHosts(String hosts) {
    return 'Nieuwe sites waarmee het praat: $hosts';
  }

  @override
  String packDiffSecrets(String names) {
    return 'Nieuwe sleutels die het nodig heeft: $names';
  }

  @override
  String packDiffSchedules(String names) {
    return 'Nieuwe schema’s: $names';
  }

  @override
  String packDiffRuns(String from, String to) {
    return 'Geplande uitvoeringen per week: $from → $to';
  }

  @override
  String get packDiffNone => 'Niets merkbaars is veranderd.';

  @override
  String get packEditedTitle => 'Dingen die je hebt gewijzigd';

  @override
  String get packEditedHelp =>
      'Jouw versie blijft staan tenzij je overschakelt.';

  @override
  String get packTakeTheirs => 'De versie van het pakket gebruiken';

  @override
  String get packReachGrewTitle => 'Het heeft groter bereik';

  @override
  String get packReachGrewHelp =>
      'De nieuwe versie kan bij meer dan de versie die je hebt.';

  @override
  String get packReachConfirm => 'Ik heb gecontroleerd wat het nu kan bereiken';

  @override
  String packUpdated(String name) {
    return '$name is bijgewerkt.';
  }

  @override
  String packRemoveTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get packRemoveBody =>
      'De tools en sleutels gaan weg, en skills en routines die je niet hebt gewijzigd. App-koppelingen blijven.';

  @override
  String get packRemoveBots =>
      'Ook de bots verwijderen die dit pakket heeft aangemaakt';

  @override
  String packRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Pakket verwijderd. $count items zijn gebleven omdat je ze hebt gewijzigd.',
      one: 'Pakket verwijderd. 1 item is gebleven omdat je het hebt gewijzigd.',
      zero: 'Pakket verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String get sharePackTitle => 'Delen als pakket';

  @override
  String get sharePackRow => 'Bundel bots en skills voor iemand anders';

  @override
  String get sharePackHelp =>
      'Sleutels, chats, herinneringen, Over jou en de modelkeuze worden nooit meegestuurd.';

  @override
  String get sharePackBots => 'Bots';

  @override
  String get sharePackBotsHelp =>
      'Kies er maximaal 5. Elke bot neemt zijn instructies, skills en routines mee.';

  @override
  String get sharePackSkills => 'Werkruimte-skills';

  @override
  String get sharePackName => 'Naam';

  @override
  String get sharePackSummary => 'Eén regel erover';

  @override
  String get sharePackLook => 'Thema van dit apparaat meesturen';

  @override
  String get sharePackCheck => 'Controleren en delen';

  @override
  String get sharePackFindingsTitle => 'Sommige regels lijken op sleutels';

  @override
  String get sharePackFindingsHelp =>
      'Controleer deze voordat je deelt. Ga terug om ze aan te passen, of deel als ze veilig zijn.';

  @override
  String sharePackFinding(String path, int line, String what) {
    return '$path, regel $line: $what';
  }

  @override
  String get sharePackGoBack => 'Teruggaan';

  @override
  String get sharePackAnyway => 'Toch delen';

  @override
  String get sharePackLinkTitle => 'Je pakketlink';

  @override
  String sharePackLinkHelp(String date) {
    return 'Iedereen die bij Casama is ingelogd kan hem openen tot $date.';
  }

  @override
  String get sharePackShare => 'Delen';

  @override
  String get sharePackSaveFile => 'Opslaan als bestand';

  @override
  String get sharePackLinkCopied => 'Link gekopieerd.';

  @override
  String get sharePackStop => 'Delen stoppen';

  @override
  String get sharePackStopped => 'De link werkt niet meer.';

  @override
  String pluginFromPack(String pack) {
    return 'Uit het pakket $pack';
  }

  @override
  String get pluginFromPackHelp =>
      'Werk het bij of verwijder het met zijn pakket, via Galerij → Geïnstalleerde pakketten.';

  @override
  String get pluginSettings => 'Instellingen';

  @override
  String get pluginEditSettings => 'Instellingen bewerken';

  @override
  String get pluginSettingsSaved => 'Instellingen opgeslagen.';

  @override
  String get galleryPolicyKeyHelp =>
      'Je kunt ook een repository (repo/eigenaar:naam) of een pakket (pack/naam) typen.';

  @override
  String galleryPolicyUseKey(String key) {
    return '$key toevoegen';
  }

  @override
  String galleryApprovalPack(String name) {
    return 'Pakket: $name';
  }

  @override
  String get reportPackShare => 'Dit pakket melden';

  @override
  String get appLock => 'Appslot';

  @override
  String get appLockRow => 'Vragen om Casama te ontgrendelen bij het openen';

  @override
  String get appLockHelp =>
      'Casama vraagt je te ontgrendelen wanneer het opent en na een tijdje afwezigheid. Zolang het aanstaat, blijft je login bewaard in de sleutelhanger van dit apparaat.';

  @override
  String get appLockSwitch => 'Casama vergrendelen';

  @override
  String get appLockLocked => 'Casama is vergrendeld';

  @override
  String get appLockUnlock => 'Ontgrendelen';

  @override
  String get appLockUnlockWithPasskey => 'Ontgrendelen met een passkey';

  @override
  String get appLockUnlockReason => 'Casama ontgrendelen';

  @override
  String get appLockTurnOnReason => 'Het appslot aanzetten';

  @override
  String get appLockConfirmReason => 'Bevestigen dat jij het bent';

  @override
  String get appLockConfirmTitle => 'Bevestig dat jij het bent';

  @override
  String get approvalConfirmTitle => 'Dit toestaan?';

  @override
  String get approvalConfirmBody =>
      'Dit is een verzoek met hoog risico. De bot laten doorgaan?';

  @override
  String get approvalConfirmAllow => 'Toestaan';

  @override
  String appLockUnlockWith(String method) {
    return 'Gebruik $method.';
  }

  @override
  String get appLockDeviceIos => 'Face ID, Touch ID of je toegangscode';

  @override
  String get appLockDeviceAndroid =>
      'je vingerafdruk, gezicht of schermvergrendeling';

  @override
  String get appLockDeviceMac => 'Touch ID of het wachtwoord van je Mac';

  @override
  String get appLockDeviceWindows => 'Windows Hello';

  @override
  String get appLockDeviceOther => 'de schermvergrendeling van je apparaat';

  @override
  String appLockMethodDevice(String method) {
    return 'Ontgrendelt met $method';
  }

  @override
  String get appLockMethodPin => 'Ontgrendelt met een 6-cijferige pincode';

  @override
  String get appLockMethodPasskey => 'Ontgrendelt met een passkey';

  @override
  String get appLockPinHint => 'Voer je pincode in';

  @override
  String appLockPinWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verkeerde pincode. Nog $count pogingen over.',
      one: 'Verkeerde pincode. Nog 1 poging over.',
      zero: 'Verkeerde pincode.',
    );
    return '$_temp0';
  }

  @override
  String get appLockPinStopped =>
      'Te vaak een verkeerde pincode. Log uit en daarna opnieuw in om Casama te openen.';

  @override
  String get appLockFailed => 'Dat werkte niet. Probeer het opnieuw.';

  @override
  String get appLockUnavailable =>
      'Dit apparaat kan Casama nu niet ontgrendelen. Log uit en daarna opnieuw in om er weer in te komen.';

  @override
  String get appLockSignOutConfirm =>
      'Als je uitlogt, gaat het appslot op dit apparaat uit. Log opnieuw in om Casama te openen.';

  @override
  String get appLockCallRinging =>
      'Er komt een gesprek binnen. Ontgrendel om op te nemen.';

  @override
  String get appLockRequiredTitle => 'Zet het appslot aan';

  @override
  String appLockRequiredBody(String workspace) {
    return '$workspace vereist het appslot op elk apparaat dat Casama opent.';
  }

  @override
  String get appLockRequiredNoWay =>
      'Deze browser kan geen passkeys gebruiken met deze server en kan Casama dus niet vergrendelen. Open Casama in de app op je telefoon of computer.';

  @override
  String appLockRequiredBy(String workspace) {
    return 'Aan. Vereist door $workspace';
  }

  @override
  String get appLockTurnOn => 'Aanzetten';

  @override
  String get appLockTurnedOn => 'Appslot staat aan';

  @override
  String get appLockNoWayHere =>
      'Deze browser kan geen passkeys gebruiken met deze server, dus Casama kan hier niet worden vergrendeld.';

  @override
  String get appLockNotChecked => 'Kon niet bevestigen dat jij het bent.';

  @override
  String get appLockPinSetupTitle => 'Kies een pincode';

  @override
  String get appLockPinAgainTitle => 'Voer de pincode nogmaals in';

  @override
  String get appLockPinSetupBody =>
      '6 cijfers. Je voert deze in om Casama te openen.';

  @override
  String get appLockPinNext => 'Doorgaan';

  @override
  String get appLockPinMismatch =>
      'De pincodes kwamen niet overeen. Kies er opnieuw een.';

  @override
  String get appLockPinNotSaved =>
      'Kon de pincode niet op dit apparaat opslaan.';

  @override
  String get appLockPinChanged => 'Pincode gewijzigd';

  @override
  String get appLockChangePin => 'Pincode wijzigen';

  @override
  String get appLockAfter => 'Vergrendelen na';

  @override
  String get appLockAfterHelp =>
      'Tijd op de achtergrond, geminimaliseerd of achter andere apps op een computer.';

  @override
  String get appLockAfterImmediately => 'Direct';

  @override
  String get appLockAfterOneMinute => '1 minuut';

  @override
  String get appLockAfterFiveMinutes => '5 minuten';

  @override
  String get appLockAfterFifteenMinutes => '15 minuten';

  @override
  String get appLockAfterOneHour => '1 uur';

  @override
  String get appLockBlockScreenshots => 'Schermafbeeldingen blokkeren';

  @override
  String get appLockBlockScreenshotsHelp =>
      'Schermafbeeldingen, schermopnames en schermdelen tonen niets van Casama.';

  @override
  String get appLockLockNow => 'Nu vergrendelen';

  @override
  String get appLockPrivacySection => 'Meer privacy';

  @override
  String get appLockAskBeforeRisky => 'Risicovolle acties bevestigen';

  @override
  String get appLockAskBeforeRiskyHelp =>
      'Opnieuw ontgrendelen voordat je je account verwijdert, sleutels maakt, facturering wijzigt, gegevens exporteert, risicovolle verzoeken goedkeurt en een computer overneemt.';

  @override
  String get requireAppLock => 'Het appslot vereisen';

  @override
  String get requireAppLockHelp =>
      'Leden moeten Casama op elk apparaat vergrendelen voordat het opent. Op het web is daarvoor een passkey nodig.';

  @override
  String get requireAppLockOwnFirst =>
      'Zet eerst het appslot aan op dit apparaat.';

  @override
  String get permLocation => 'Locatie';

  @override
  String get permLocationAlways => 'Locatie op de achtergrond';

  @override
  String get permCamera => 'Camera';

  @override
  String get permMicrophone => 'Microfoon';

  @override
  String get permSpeech => 'Spraakherkenning';

  @override
  String get permPhotos => 'Foto’s';

  @override
  String get permContacts => 'Contacten';

  @override
  String get permCalendar => 'Agenda’s';

  @override
  String get permHealth => 'Gezondheid';

  @override
  String get permNotifications => 'Meldingen';

  @override
  String get permNotificationAccess => 'Toegang tot meldingen';

  @override
  String get permAccessibility => 'Toegankelijkheid';

  @override
  String get permScreenRecording => 'Schermopname';

  @override
  String get permAutomation => 'Automatisering';

  @override
  String get permFullDisk => 'Volledige schijftoegang';

  @override
  String get permSharedFolders => 'Gedeelde mappen';

  @override
  String get permLocalTools => 'Lokale tools';

  @override
  String get cardPermissions => 'Machtigingen';

  @override
  String permissionsTitle(String device) {
    return 'Zet deze aan voor $device';
  }

  @override
  String get permStateOn => 'Aan';

  @override
  String get permStateOff => 'Uit';

  @override
  String get permStateNotAsked => 'Nog niet gevraagd';

  @override
  String get permStateLimited => 'Beperkt';

  @override
  String get permStateUnknown => 'Onbekend';

  @override
  String get permStateUnavailable => 'Niet beschikbaar op dit apparaat';

  @override
  String get permStateUpdate => 'Werk Casama bij om dit hier aan te zetten';

  @override
  String get permTurnOn => 'Aanzetten';

  @override
  String get permOpenSettings => 'Instellingen openen';

  @override
  String get permOpenHealth => 'Gezondheid openen';

  @override
  String get permHealthIosHow =>
      'Tik in Gezondheid op je profielfoto, daarna op Apps en op Casama, en zet aan wat je bots mogen lezen.';

  @override
  String get permChoose => 'Kiezen';

  @override
  String get permRestart => 'Casama herstarten';

  @override
  String get permRestartToFinish => 'Herstart Casama om af te ronden';

  @override
  String permOpenedOn(String device) {
    return 'Geopend op $device';
  }

  @override
  String permSentTo(String device) {
    return 'Verstuurd naar $device: tik daar op de melding';
  }

  @override
  String permOffline(String device) {
    return '$device is offline';
  }

  @override
  String permRestarting(String device) {
    return 'Casama herstarten op $device';
  }

  @override
  String permOnlyOwner(String device) {
    return 'Alleen de eigenaar van $device kan deze aanzetten';
  }

  @override
  String get permNotNowLine => 'Niet nu';

  @override
  String get permContinue => 'Doorgaan';

  @override
  String get permContinueMessage => 'Ze staan aan, ga je gang.';

  @override
  String get permContinuedLine => 'Aangezet';

  @override
  String get permissionsScreenTitle => 'Machtigingen';

  @override
  String get permissionsScreenHelp =>
      'Wat bots op dit apparaat mogen gebruiken. Er wordt pas iets gevraagd als je tikt.';

  @override
  String get permissionsRowHelp =>
      'Locatie, scherm, microfoon en meer op dit apparaat';

  @override
  String permOtherDevice(String device) {
    return 'Dit was voor $device. Open Casama daar om het aan te zetten.';
  }

  @override
  String get permAnotherDevice => 'een ander apparaat';

  @override
  String get permissionsNone => 'Niets om aan te zetten op dit apparaat.';

  @override
  String get widgetNeedsYou => 'Wacht op jou';

  @override
  String get widgetAllClear => 'Alles klaar';

  @override
  String get widgetAllow => 'Toestaan';

  @override
  String get widgetDeny => 'Weigeren';

  @override
  String get widgetReview => 'Bekijken';

  @override
  String get widgetOpen => 'Openen';

  @override
  String get widgetDoIt => 'Doen';

  @override
  String get widgetRunNow => 'Nu uitvoeren';

  @override
  String get widgetStarted => 'Gestart';

  @override
  String get widgetStop => 'Stop';

  @override
  String get widgetAsk => 'Vragen';

  @override
  String widgetAskBot(String bot) {
    return 'Vraag $bot';
  }

  @override
  String get widgetTalk => 'Bellen';

  @override
  String get widgetTry => 'Probeer';

  @override
  String get widgetUpNext => 'Hierna';

  @override
  String get widgetNoRoutines => 'Nog geen routines';

  @override
  String get widgetWorking => 'Bezig';

  @override
  String get widgetWaiting => 'Wacht op jou';

  @override
  String get widgetIdle => 'Inactief';

  @override
  String widgetRepliedAt(String time) {
    return '$time geantwoord';
  }

  @override
  String get widgetBrief => 'Briefing';

  @override
  String widgetBriefAt(String time) {
    return 'Briefing om $time';
  }

  @override
  String get widgetNoBrief => 'Nog geen briefing';

  @override
  String get widgetToday => 'Vandaag';

  @override
  String get widgetCredits => 'Credits';

  @override
  String widgetCreditsLeft(String amount) {
    return '$amount over';
  }

  @override
  String widgetSpentToday(String amount) {
    return '$amount vandaag';
  }

  @override
  String widgetUsedPct(String n) {
    return '$n% gebruikt';
  }

  @override
  String widgetResetsAt(String time) {
    return 'Reset om $time';
  }

  @override
  String get widgetFinished => 'Klaar';

  @override
  String get widgetLibrary => 'Bibliotheek';

  @override
  String get widgetNoCreations => 'Nog niets gemaakt';

  @override
  String get widgetTasks => 'Taken';

  @override
  String get widgetTodo => 'Te doen';

  @override
  String get widgetInProgress => 'Bezig';

  @override
  String get widgetInReview => 'In beoordeling';

  @override
  String get widgetBlocked => 'Geblokkeerd';

  @override
  String get widgetSignIn => 'Open Casama om in te loggen';

  @override
  String get widgetNoBots => 'Maak kennis met je eerste bot';

  @override
  String widgetAsOf(String time) {
    return 'vanaf $time';
  }

  @override
  String get widgetUpdateServer =>
      'Werk je Casama-server bij om deze widget te gebruiken';

  @override
  String widgetNeedsOkFrom(String bot) {
    return '$bot heeft je akkoord nodig';
  }

  @override
  String widgetSuggests(String bot) {
    return '$bot stelt voor';
  }

  @override
  String widgetTakeOver(String bot) {
    return '$bot wil dat je het overneemt';
  }

  @override
  String widgetNextBrief(String time) {
    return 'Volgende briefing $time';
  }

  @override
  String get widgetNothingNext => 'Niets gepland';

  @override
  String get widgetsTitle => 'Widgets';

  @override
  String get widgetsRow => 'Je bots op het beginscherm en toegangsscherm';

  @override
  String get widgetsIntro =>
      'Widgets laten zien wat je bots doen en wat op jou wacht, zonder Casama te openen.';

  @override
  String get widgetNameBot => 'Bot';

  @override
  String get widgetNameRoutines => 'Routines';

  @override
  String get widgetDescNeedsYou => 'Zie welke bots op jou wachten';

  @override
  String get widgetDescBot => 'Zie wat één bot aan het doen is';

  @override
  String get widgetDescAsk => 'Vraag of bel een bot met één tik';

  @override
  String get widgetDescRoutines => 'Zie wat hierna draait en voer het nu uit';

  @override
  String get widgetDescToday => 'Zie je hele dag op één grote widget';

  @override
  String get widgetDescBrief => 'Lees je ochtendbriefing';

  @override
  String get widgetDescLibrary => 'Zie wat je bots onlangs hebben gemaakt';

  @override
  String get widgetDescTasks => 'Zie hoe het takenbord ervoor staat';

  @override
  String get widgetDescCredits => 'Houd je credits in de gaten';

  @override
  String get widgetsAddToHome => 'Toevoegen aan beginscherm';

  @override
  String get widgetsPinUnsupported =>
      'Je launcher kan hier geen widgets toevoegen. Houd een lege plek op je beginscherm ingedrukt, tik op Widgets en kies Casama.';

  @override
  String get widgetsHowToAdd => 'Zo voeg je toe';

  @override
  String get widgetsHowToIos =>
      'Houd een lege plek op je beginscherm ingedrukt, tik op Wijzig, daarna op Voeg widget toe en kies Casama.';

  @override
  String get widgetsHowToMac =>
      'Klik op de datum en tijd in de menubalk, daarna op Wijzig widgets en kies Casama. Of rechtsklik op het bureaublad en kies Wijzig widgets.';

  @override
  String get widgetsLockScreen => 'Toegangsscherm en regelaars';

  @override
  String get widgetsLockScreenHelp =>
      'Houd het toegangsscherm ingedrukt, tik op Pas aan en op Toegangsscherm, en tik op het vak onder de klok om Wacht op jou, Hierna, Bot of Credits toe te voegen. Een verzoek blijft verborgen totdat je ontgrendelt.';

  @override
  String get widgetsControlsHelp =>
      'Open het Bedieningspaneel, houd ingedrukt, tik op Voeg een regelaar toe en kies Vraag het Casama, Praat met een bot of Voer een routine uit. Ze passen ook in de hoeken van het toegangsscherm en op de Actieknop.';

  @override
  String get widgetsShowDetails => 'Details in widgets tonen';

  @override
  String get widgetsShowDetailsHelp =>
      'Met het appslot aan tonen widgets alleen aantallen en botnamen, en openen de knoppen Casama. Zet dit aan om ook verzoeken, berichten en routinenamen te tonen.';

  @override
  String get widgetsShowDetailsNoLock =>
      'Alleen van belang zolang het appslot aanstaat. Zonder appslot tonen widgets details.';

  @override
  String widgetsShowDetailsRequired(String workspace) {
    return '$workspace vereist het appslot, dus widgets houden details verborgen.';
  }

  @override
  String get widgetsPinBot => 'Een bot op je beginscherm vastzetten';

  @override
  String get widgetsPinBotHelp =>
      'Zet de bot op je beginscherm als eigen icoon. Tik erop om te chatten.';

  @override
  String get widgetsPin => 'Vastzetten';

  @override
  String get widgetNudgeNeedsYou =>
      'Beantwoord verzoeken vanaf je beginscherm met de widget Wacht op jou.';

  @override
  String get widgetNudgeRoutines =>
      'Voer routines uit vanaf je beginscherm met de widget Routines.';

  @override
  String get widgetNameCanvas => 'Canvas';

  @override
  String get widgetDescCanvas =>
      'Toont wat je bots erop zetten, zoals een dagspreuk of een afteller';

  @override
  String get canvasEmpty => 'Vraag een bot om hier iets te zetten';

  @override
  String get canvasTry => 'Probeer: zet een dagspreuk op mijn toegangsscherm';

  @override
  String get canvasAutomatic => 'Automatisch';

  @override
  String canvasIn(String time) {
    return 'over $time';
  }

  @override
  String canvasSince(String time) {
    return '$time geleden';
  }

  @override
  String get canvasNow => 'Nu';

  @override
  String canvasLeft(String n) {
    return 'nog $n';
  }

  @override
  String get canvasLeftUnit => 'over';

  @override
  String canvasDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dagen',
      one: 'dag',
    );
    return '$_temp0';
  }

  @override
  String get canvasCardLabel => 'Widgets';

  @override
  String canvasPreviewAsk(String bot) {
    return '$bot wil dit op je widgets tonen';
  }

  @override
  String canvasPreviewAskHelp(String bot) {
    return 'Zodra je ja zegt, kan $bot het wijzigen zonder te vragen. Je kunt dit op elk moment stoppen bij Instellingen, Widgets.';
  }

  @override
  String canvasPreviewSet(String bot) {
    return '$bot heeft dit op je widgets gezet';
  }

  @override
  String get canvasShow => 'Tonen op mijn widgets';

  @override
  String get canvasShowing => 'Getoond op je widgets';

  @override
  String canvasNotShown(String bot) {
    return 'Niet getoond. $bot kan het een andere dag opnieuw vragen.';
  }

  @override
  String get canvasGone => 'Niet meer op je widgets';

  @override
  String get canvasNotPlaced => 'Voeg de Canvas-widget toe om het te zien.';

  @override
  String get canvasHowToIos =>
      'Houd het beginscherm of toegangsscherm ingedrukt, tik op Wijzig, daarna op Voeg widget toe en kies Casama en vervolgens Canvas.';

  @override
  String get canvasHowToMac =>
      'Rechtsklik op het bureaublad, kies Wijzig widgets en kies Casama en vervolgens Canvas.';

  @override
  String get canvasHowToElsewhere =>
      'Voeg de Canvas-widget van Casama toe op je telefoon of Mac om het daar te zien.';

  @override
  String get canvasAdded => 'Canvas-widget toegevoegd';

  @override
  String get canvasLockScreen => 'Op het toegangsscherm';

  @override
  String get widgetsFromBots => 'Van je bots';

  @override
  String get widgetsFromBotsEmpty =>
      'Nog niets. Vraag een bot zoiets als “Zet een dagspreuk op mijn toegangsscherm”.';

  @override
  String canvasSetAt(String time) {
    return 'Ingesteld: $time';
  }

  @override
  String canvasOnDevices(String devices) {
    return 'Getoond op $devices';
  }

  @override
  String get canvasNoWidget => 'Nog geen Canvas-widget geplaatst';

  @override
  String get canvasPausedLine => 'Gepauzeerd';

  @override
  String get canvasWaitingLine => 'Wacht op je ja';

  @override
  String get canvasHideLocked => 'Verbergen op een vergrendelde telefoon';

  @override
  String get canvasPause => 'Pauzeren';

  @override
  String get canvasResume => 'Hervatten';

  @override
  String get canvasClear => 'Wissen';

  @override
  String canvasClearTitle(String name) {
    return '$name wissen?';
  }

  @override
  String canvasClearMessage(String bot) {
    return 'Het verdwijnt van je widgets. $bot kan er weer iets op zetten.';
  }

  @override
  String get canvasAllowedBots => 'Bots op je widgets';

  @override
  String get canvasMayShow => 'Mag dingen op je widgets tonen';

  @override
  String canvasStopTitle(String bot) {
    return '$bot stoppen?';
  }

  @override
  String canvasStopMessage(String bot) {
    return 'Wat $bot op je widgets toont wordt gewist en de bot moet opnieuw toestemming vragen.';
  }

  @override
  String get canvasStop => 'Stoppen';

  @override
  String get canvasDeviceIos => 'iPhone';

  @override
  String get canvasDeviceAndroid => 'Android-telefoon';

  @override
  String get canvasDeviceMac => 'Mac';

  @override
  String get widgetNudgeAction => 'Laat zien';

  @override
  String get widgetLowRisk => 'Laag risico';

  @override
  String get widgetThisMonth => 'Deze maand';

  @override
  String get watchNow => 'Nu';

  @override
  String get watchAsk => 'Vraag';

  @override
  String watchAskBot(String bot) {
    return 'Vraag $bot';
  }

  @override
  String get watchBots => 'Bots';

  @override
  String get watchUpNext => 'Hierna';

  @override
  String get watchBrief => 'Briefing';

  @override
  String get watchSettings => 'Instellingen';

  @override
  String get watchChat => 'Chat';

  @override
  String get watchTalk => 'Bel';

  @override
  String get watchCredits => 'Credits';

  @override
  String get watchNeedsYou => 'Wacht op jou';

  @override
  String get watchNeedsYouOne => '1 wacht op jou';

  @override
  String watchNeedsYouMany(String count) {
    return '$count wachten op jou';
  }

  @override
  String get watchNeedsOk => 'Wacht op je akkoord';

  @override
  String watchNeedsOkFrom(String bot) {
    return '$bot heeft je akkoord nodig';
  }

  @override
  String watchSuggests(String bot) {
    return '$bot stelt voor';
  }

  @override
  String get watchTakeOver => 'Wil dat je het overneemt';

  @override
  String get watchAllClear => 'Alles klaar';

  @override
  String get watchNothingWaiting => 'Niets wacht op jou';

  @override
  String get watchAllow => 'Toestaan';

  @override
  String get watchDeny => 'Weigeren';

  @override
  String get watchHoldToAllow => 'Houd vast om toe te staan';

  @override
  String get watchHoldHint => 'Dit toestaan? Tik dubbel om toe te staan.';

  @override
  String get watchReview => 'Bekijken';

  @override
  String get watchReviewOnIphone => 'Bekijken op iPhone';

  @override
  String get watchReviewOnPhone => 'Bekijken op telefoon';

  @override
  String get watchWhyHighRisk => 'Hoog risico: beantwoord op je telefoon';

  @override
  String get watchWhyPayment => 'Betalingen beantwoord je op je telefoon';

  @override
  String get watchWhySetting => 'Je instellingen houden dit op je telefoon';

  @override
  String get watchWhyWorkspace => 'Je werkruimte houdt dit op je telefoon';

  @override
  String get watchWhyNotYours =>
      'Alleen degene die deze chat begon kan dit toestaan';

  @override
  String get watchHighRisk => 'Hoog risico';

  @override
  String get watchMediumRisk => 'Gemiddeld risico';

  @override
  String get watchLowRisk => 'Laag risico';

  @override
  String get watchAllowed => 'Toegestaan';

  @override
  String get watchDenied => 'Geweigerd';

  @override
  String get watchDone => 'Klaar';

  @override
  String get watchAlreadyAnswered => 'Al beantwoord';

  @override
  String get watchLockToAllow =>
      'Stel een toegangscode in op dit horloge om vanaf hier toe te staan';

  @override
  String get watchDoIt => 'Doen';

  @override
  String get watchNotNow => 'Niet nu';

  @override
  String get watchOpenOnIphone => 'Open op iPhone';

  @override
  String get watchOpenOnPhone => 'Open op telefoon';

  @override
  String get watchSentToPhone => 'Naar je telefoon gestuurd';

  @override
  String get watchWorking => 'Bezig';

  @override
  String watchIsWorking(String bot) {
    return '$bot is bezig';
  }

  @override
  String get watchWaitingForYou => 'Wacht op jou';

  @override
  String watchRepliedAt(String time) {
    return '$time geantwoord';
  }

  @override
  String get watchIdle => 'Inactief';

  @override
  String get watchOff => 'Uit';

  @override
  String watchStepCount(String count) {
    return 'Stap $count';
  }

  @override
  String get watchStop => 'Stop';

  @override
  String get watchStopped => 'Gestopt';

  @override
  String get watchFinished => 'Klaar';

  @override
  String get watchProblem => 'Gestopt met een probleem';

  @override
  String get watchCouldntFinish => 'Kon niet voltooien';

  @override
  String get watchListening => 'Luisteren…';

  @override
  String get watchTapToStop => 'Tik om te stoppen';

  @override
  String get watchTypeInstead => 'Typen';

  @override
  String get watchSending => 'Versturen…';

  @override
  String get watchHeard => 'Gehoord';

  @override
  String get watchUndo => 'Ongedaan maken';

  @override
  String get watchKeptOffline =>
      'Opgeslagen. Wordt verstuurd zodra je weer online bent';

  @override
  String watchKeptOld(String time) {
    return 'Versturen wat je om $time vroeg?';
  }

  @override
  String get watchSend => 'Versturen';

  @override
  String get watchDiscard => 'Weggooien';

  @override
  String get watchMicDenied =>
      'Geef toegang tot de microfoon bij Instellingen om met je stem te vragen';

  @override
  String get watchNoDictation =>
      'Deze server heeft geen spraakservice. Gebruik Typen';

  @override
  String get watchDidntCatch => 'Niet verstaan. Probeer het opnieuw';

  @override
  String get watchReply => 'Antwoorden';

  @override
  String get watchReadAloud => 'Voorlezen';

  @override
  String get watchStopReading => 'Stoppen met voorlezen';

  @override
  String get watchContinuesOnIphone => 'Gaat verder op iPhone';

  @override
  String get watchContinuesOnPhone => 'Gaat verder op telefoon';

  @override
  String get watchReplyReady => 'Antwoord klaar';

  @override
  String get watchYou => 'Jij';

  @override
  String get watchQuickYes => 'Ja';

  @override
  String get watchQuickNo => 'Nee';

  @override
  String get watchQuickTellMore => 'Vertel meer';

  @override
  String get watchQuickNotNow => 'Niet nu';

  @override
  String get watchRunNow => 'Nu uitvoeren';

  @override
  String get watchStarted => 'Gestart';

  @override
  String watchInMinutes(String minutes) {
    return 'over $minutes min.';
  }

  @override
  String get watchNoRoutines => 'Nog geen routines';

  @override
  String watchBriefAt(String time) {
    return 'Briefing om $time';
  }

  @override
  String watchBriefTomorrow(String time) {
    return 'Briefing morgen om $time';
  }

  @override
  String get watchNoBrief => 'Geen briefing ingesteld';

  @override
  String get watchNoBots => 'Nog geen bots. Maak er een op je telefoon';

  @override
  String get watchSigningIn => 'Bezig met inloggen';

  @override
  String watchSignedInAs(String name) {
    return 'Ingelogd als $name';
  }

  @override
  String get watchOpenPhoneToFinishIphone =>
      'Open Casama op je iPhone om af te ronden';

  @override
  String get watchOpenPhoneToFinish =>
      'Open Casama op je telefoon om af te ronden';

  @override
  String get watchUseCode => 'Inloggen met een code';

  @override
  String get watchCodeHelp =>
      'Typ de code in Casama op je telefoon of computer: Instellingen → Watch';

  @override
  String get watchNewCode => 'Nieuwe code';

  @override
  String get watchSignedOut => 'Dit horloge is uitgelogd';

  @override
  String get watchOpenToSignIn => 'Open Casama om in te loggen';

  @override
  String watchAsOf(String time) {
    return 'vanaf $time';
  }

  @override
  String get watchOffline => 'Offline';

  @override
  String get watchCouldntReach => 'Kon Casama niet bereiken';

  @override
  String get watchTryAgain => 'Opnieuw proberen';

  @override
  String get watchServerTooOld =>
      'Werk je Casama-server bij om het horloge te gebruiken';

  @override
  String get watchOutOfCredits => 'Credits op';

  @override
  String get watchDailyLimitReached => 'Daglimiet bereikt';

  @override
  String get watchPlanLimitReached => 'Abonnementslimiet bereikt';

  @override
  String get watchTalkOnPhone => 'Gesprek starten op je telefoon';

  @override
  String get watchSignOut => 'Uitloggen op dit horloge';

  @override
  String get watchHideDetails => 'Details verbergen als mijn pols omlaag is';

  @override
  String get watchReadRepliesAloud => 'Antwoorden voorlezen';

  @override
  String get watchAskUses => 'Bot voor Vraag';

  @override
  String get watchWorkspace => 'Werkruimte';

  @override
  String get watchSignedInAsLabel => 'Ingelogd als';

  @override
  String get watchCompNeedsYou => 'Wacht op jou';

  @override
  String get watchCompAsk => 'Vraag een bot';

  @override
  String get watchCompBot => 'Bot';

  @override
  String get watchCompUpNext => 'Hierna';

  @override
  String get watchCompCasama => 'Casama';

  @override
  String get watchCompDescNeedsYou =>
      'Hoeveel verzoeken er wachten, en het eerste';

  @override
  String get watchCompDescAsk => 'Vraag een bot met je stem in één tik';

  @override
  String get watchCompDescBot => 'Hoe een bot ervoor staat en wat hij doet';

  @override
  String get watchCompDescUpNext => 'De volgende routine en wanneer die draait';

  @override
  String get watchCompDescCredits => 'Credits gebruikt in deze periode';

  @override
  String get watchNeedYouShort => 'wachtend';

  @override
  String get watchControlAsk => 'Vraag het Casama';

  @override
  String get watchControlTalk => 'Praat met een bot';

  @override
  String get watchControlRun => 'Voer een routine uit';

  @override
  String watchSiriNeeds(String count, String text) {
    return '$count wachten op jou. Eerste: $text';
  }

  @override
  String get watchPhoneTitle => 'Horloge';

  @override
  String get watchPhoneIntro =>
      'Antwoord bots, stel vragen met je stem en zie wie er bezig is, vanaf je pols.';

  @override
  String get watchPhoneWatches => 'Ingelogde horloges';

  @override
  String get watchPhoneNone =>
      'Nog geen horloge ingelogd. Open Casama op je horloge, dan logt het vanzelf in.';

  @override
  String watchPhoneLastUsed(String time) {
    return 'Laatst gebruikt: $time';
  }

  @override
  String get watchPhoneNeverUsed => 'Nog niet gebruikt';

  @override
  String get watchPhoneRemove => 'Verwijderen';

  @override
  String watchPhoneRemoveTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get watchPhoneRemoveBody =>
      'Het wordt meteen uitgelogd. Je kunt het later opnieuw inloggen.';

  @override
  String get watchPhoneUseCode => 'Een horloge inloggen met een code';

  @override
  String get watchPhoneCodeHint => 'De code op je horloge';

  @override
  String watchPhoneCodeAsk(String name) {
    return '$name inloggen?';
  }

  @override
  String watchPhoneCodeAskBody(String workspace) {
    return 'Het wordt als jou ingelogd bij $workspace. Sta alleen een code toe die op je eigen horloge staat.';
  }

  @override
  String get watchPhoneCodeAllow => 'Inloggen';

  @override
  String get watchPhoneCodeWrong =>
      'Die code werkte niet. Controleer hem op je horloge';

  @override
  String get watchPhoneCodeTaken =>
      'Dit horloge is nog ingelogd op een ander account. Verwijder het daar bij Instellingen → Horloge en haal daarna een nieuwe code';

  @override
  String watchPhoneElsewhere(String workspace) {
    return 'Ingelogd bij $workspace';
  }

  @override
  String get watchPhoneElsewhereUnknown => 'Ingelogd bij een andere werkruimte';

  @override
  String watchPhoneSignedIn(String name) {
    return '$name is ingelogd';
  }

  @override
  String get watchPhoneAllowTitle => 'Toestaan vanaf het horloge';

  @override
  String get watchPhoneAllowMedium => 'Laag en gemiddeld risico';

  @override
  String get watchPhoneAllowMediumBody =>
      'Laag risico met één tik, gemiddeld risico door vast te houden. Voor hoog risico en betalingen blijft je telefoon nodig.';

  @override
  String get watchPhoneAllowLow => 'Alleen laag risico';

  @override
  String get watchPhoneAllowNone => 'Nooit';

  @override
  String get watchPhoneDetails => 'Details tonen op het horloge';

  @override
  String get watchPhoneDetailsBody =>
      'Uit: het horloge toont aantallen en botnamen, niet wat bots schreven.';

  @override
  String get watchPhoneQuickReplies => 'Snelle antwoorden';

  @override
  String get watchPhoneQuickRepliesBody =>
      'Korte antwoorden die je vanaf een antwoordmelding kunt sturen. Maximaal zes.';

  @override
  String get watchPhoneQuickAdd => 'Snel antwoord toevoegen';

  @override
  String get watchPhoneQuickReset => 'De ingebouwde antwoorden gebruiken';

  @override
  String get watchPhoneHowTo => 'Casama toevoegen aan je wijzerplaat';

  @override
  String get watchPhoneHowToApple =>
      'Houd je wijzerplaat ingedrukt, tik op Wijzig en kies Casama voor een complicatie. Draai aan de Digital Crown op de wijzerplaat om Casama in de Slimme stapel te vinden.';

  @override
  String get watchPhoneHowToWear =>
      'Houd je wijzerplaat ingedrukt om een Casama-complicatie toe te voegen. Veeg vanaf de wijzerplaat naar links en tik op + om een Casama-tegel toe te voegen.';

  @override
  String watchPhoneSigningInBanner(String name) {
    return '$name inloggen…';
  }

  @override
  String get watchPhoneLockAsk => 'Je horloge inloggen?';

  @override
  String get watchPhoneNudge =>
      'Casama is er ook voor je horloge. Beantwoord bots vanaf je pols.';

  @override
  String get watchPhoneHandoffTitle => 'Vanaf je horloge';

  @override
  String get watchPhoneRow => 'Je bots op je Apple Watch of Wear OS-horloge';

  @override
  String get watchPhoneAllowLowBody =>
      'Laag risico met één tik. Voor al het andere is je telefoon nodig.';

  @override
  String get watchPhoneAllowNoneBody =>
      'Het horloge kan alleen weigeren. Sta toe op je telefoon.';

  @override
  String get watchPhoneDetailsLockOff =>
      'Uitgeschakeld omdat het appslot aanstaat, dus je horloge toont geen woorden uit je chats. Zet dit aan om ze wel te zien.';

  @override
  String get watchPhoneQuickHint => 'Een kort antwoord';

  @override
  String get watchPhoneQuickTooLong => 'Maximaal 40 tekens';

  @override
  String get watchPhoneQuickMoveUp => 'Omhoog verplaatsen';

  @override
  String get watchPhoneQuickMoveDown => 'Omlaag verplaatsen';

  @override
  String get watchPhoneQuickDelete => 'Dit antwoord verwijderen';

  @override
  String get watchPhoneCodeBody =>
      'Open Casama op je horloge en kies Inloggen met een code.';

  @override
  String get watchPhoneAppleWatch => 'Apple Watch';

  @override
  String get watchPhoneWearOs => 'Wear OS';

  @override
  String get watchCompDescWorking =>
      'Wie er aan het werk is en wat diegene doet';

  @override
  String get watchCompDescBrief => 'De briefing van vanochtend';

  @override
  String get watchCodeWaiting => 'Wachten op de code…';

  @override
  String watchCodeA11y(String code) {
    return 'Inlogcode $code';
  }

  @override
  String get watchChooseBot => 'Kies een bot';

  @override
  String get watchChannelRequests => 'Verzoeken';

  @override
  String get watchChannelReplies => 'Antwoorden';

  @override
  String get watchChannelRuns => 'Werkende bots';

  @override
  String get watchChannelOther => 'Overig';

  @override
  String get watchOtherWorkspace =>
      'Dit staat in een andere werkruimte. Beantwoord het op je telefoon';

  @override
  String get watchReplySent => 'Verstuurd';

  @override
  String get watchReplyNotSent => 'Kon je antwoord niet versturen';

  @override
  String watchAskDropped(String time) {
    return 'Kon niet versturen wat je om $time vroeg';
  }

  @override
  String get watchNeedsHttps =>
      'Dit horloge kan je server alleen via https of op je thuisnetwerk bereiken';

  @override
  String get watchSignIn => 'Inloggen';

  @override
  String get watchNotOnWatch =>
      'Dit horloge kan dit niet beantwoorden. Open het op je telefoon';

  @override
  String watchMoreOnPhone(String count) {
    return 'Nog $count op je telefoon';
  }

  @override
  String get watchShareCrashReports => 'Crashrapporten delen';

  @override
  String get showList => 'Lijst tonen';

  @override
  String get hideList => 'Lijst verbergen';

  @override
  String get panePickLibrary =>
      'Kies iets uit de Bibliotheek om het hier te zien.';

  @override
  String get panePickSetting => 'Kies een instelling om hem hier te zien.';

  @override
  String get trackpad => 'Trackpad';

  @override
  String get trackpadHint =>
      'Eén vinger beweegt de aanwijzer, twee scrollen, tikken klikt.';

  @override
  String get trackpadTakeControl =>
      'Neem het scherm over om het trackpad te gebruiken.';

  @override
  String get foldScreenTitle => 'Vouwscherm';

  @override
  String get foldRowHelp => 'Wat Casama van de schermen van dit apparaat ziet';

  @override
  String get foldScreenHelp =>
      'Hoe dit apparaat wordt vastgehouden en waar de vouw zit, zoals Casama dat nu ziet. Open, sluit of vouw het apparaat en de getallen volgen mee. Kopieer ze als een scherm er verkeerd uitziet.';

  @override
  String get foldPose => 'Houding';

  @override
  String get foldWindow => 'Venster';

  @override
  String get foldInsets => 'Veilig gebied';

  @override
  String get foldStrip => 'Zijstrook';

  @override
  String get foldFold => 'Vouw';

  @override
  String get foldHinge => 'Scharnier';

  @override
  String get foldSystemSays => 'Wat het systeem meldt';

  @override
  String get inviteGateLine =>
      'Casama Cloud werkt voorlopig alleen op uitnodiging.';

  @override
  String get inviteGateSelfHost =>
      'Casama op je eigen server draaien staat open voor iedereen.';

  @override
  String get joinTheWaitlist => 'Op de wachtlijst';

  @override
  String get iHaveAnInvite => 'Ik heb een uitnodiging';

  @override
  String get waitlistSubtitle =>
      'We laten mensen beetje bij beetje toe. Je krijgt één e-mail zodra het jouw beurt is.';

  @override
  String get waitlistNote => 'Wat zou je een bot als eerste laten doen?';

  @override
  String get waitlistNoteHint => 'Optioneel';

  @override
  String get waitlistSelfHosting => 'Ik draai Casama op mijn eigen server';

  @override
  String get waitlistNewsletter =>
      'Stuur me ook de maandelijkse e-mail van Casama (hooguit één keer per maand)';

  @override
  String get waitlistAppleRelay =>
      'Dit is het privéadres dat Apple voor je heeft gemaakt. Bewaar het als je inlogt met Apple; Apple stuurt onze e-mail door naar je inbox.';

  @override
  String get waitlistJoinedTitle => 'Je staat op de lijst.';

  @override
  String get waitlistJoinedBody =>
      'We laten mensen beetje bij beetje toe. Je krijgt één e-mail zodra het jouw beurt is, en verder niets tenzij je om de maandelijkse e-mail hebt gevraagd. Ken je iemand die Casama gebruikt? Met een uitnodiging van die persoon kun je er meteen in.';

  @override
  String get waitlistJoinedCode =>
      'Heb je een uitnodigingscode? Vul hem hier in.';

  @override
  String get waitlistJoinedSelfHost =>
      'Geen zin om te wachten? Casama is open source. Draai het vandaag nog op je eigen computer.';

  @override
  String get waitlistRunItYourself => 'Zelf draaien';

  @override
  String get inviteSubtitle =>
      'Vul je uitnodigingscode in, of plak de uitnodigingslink.';

  @override
  String get inviteCodeLabel => 'Uitnodigingscode';

  @override
  String get inviteNotFound =>
      'Die code hoort bij geen enkele uitnodiging. Controleer hem en probeer het opnieuw.';

  @override
  String inviteFromName(String name) {
    return '$name heeft je uitgenodigd voor Casama';
  }

  @override
  String get inviteFromFriend => 'Een vriend heeft je uitgenodigd voor Casama';

  @override
  String inviteFromCampaign(String label) {
    return 'Je uitnodiging: $label';
  }

  @override
  String get inviteFromCasama => 'Je uitnodiging voor Casama';

  @override
  String get inviteChooseSignIn =>
      'Kies nu hoe je wilt inloggen. Gebruik het adres dat je voor je account wilt.';

  @override
  String get inviteGoneHelp =>
      'Deze uitnodigingen zijn op. Vul je e-mailadres in om vooraan op de wachtlijst te komen.';

  @override
  String get inviteEmailHelp =>
      'We laten dit adres binnen en sturen daarna een inloglink.';

  @override
  String inviteCheckInbox(String email) {
    return 'Je bent binnen. Kijk op $email voor een inloglink, of typ de code hier.';
  }

  @override
  String get inviteWaitlistedTitle => 'Je staat op de wachtlijst';

  @override
  String get inviteWaitlisted =>
      'Deze uitnodigingen zijn op, maar je staat vooraan in de rij.';

  @override
  String get inviteUseEmailHere =>
      'Gebruik op dit apparaat Doorgaan met e-mail. Apple en Google werken met een uitnodiging in de apps voor iPhone, Mac en Android.';

  @override
  String get inviteDifferentCode => 'Andere code gebruiken';

  @override
  String get inviteRefusedHelp =>
      'Zet jezelf op de wachtlijst, dan mailen we je wanneer je aan de beurt bent, of vul een uitnodigingscode in als je er een hebt.';

  @override
  String get inviteRefusedWaitlisted =>
      'Casama Cloud werkt voorlopig alleen op uitnodiging. We mailen je wanneer je aan de beurt bent. Heb je een uitnodigingscode? Gebruik hem nu.';

  @override
  String inviteFriendsInvitesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count uitnodigingen over',
      one: 'Nog 1 uitnodiging over',
      zero: 'Geen uitnodigingen meer over',
    );
    return '$_temp0';
  }

  @override
  String inviteFriendsInvitesUsed(int used, int total) {
    return '$used van de $total gebruikt. Met elke uitnodiging kan een vriend een account aanmaken.';
  }

  @override
  String get inviteFriendsInvitesLocked =>
      'Je uitnodigingen komen vrij na je eerste afgeronde chat.';

  @override
  String get inviteWaitingTitle => 'Wacht op jouw uitnodiging';

  @override
  String get inviteWaitingUses =>
      'Als je iemand toelaat, kost dat een van je uitnodigingen.';

  @override
  String get inviteWaitingNoneLeft =>
      'Je krijgt een uitnodiging terug zodra een vriend die je hebt uitgenodigd zijn eerste chat afrondt.';

  @override
  String get inviteWaitingLetIn => 'Toelaten';

  @override
  String inviteWaitingLetInLabel(String email) {
    return '$email toelaten';
  }

  @override
  String get inviteWaitingDone =>
      'Diegene krijgt over een paar minuten een e-mail om zich aan te melden.';

  @override
  String inviteShareSaved(int count, String link) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik heb een van mijn $count Casama-uitnodigingen voor je bewaard.',
      one: 'Ik heb mijn Casama-uitnodiging voor je bewaard.',
    );
    return '$_temp0 Casama werkt voorlopig alleen op uitnodiging, en hiermee kun je er meteen in: $link';
  }

  @override
  String inviteShareSavedBonus(int count, String link, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ik heb een van mijn $count Casama-uitnodigingen voor je bewaard.',
      one: 'Ik heb mijn Casama-uitnodiging voor je bewaard.',
    );
    return '$_temp0 Casama werkt voorlopig alleen op uitnodiging. Hiermee kun je er meteen in en krijg je $amount gratis gebruik na je eerste chat: $link';
  }

  @override
  String inviteShareNamed(String name, String text) {
    return '$name, $text';
  }

  @override
  String get inviteNameTitle => 'Voor wie is hij?';

  @override
  String get inviteNameHelp =>
      'Voeg hun voornaam toe, dan begroet de uitnodigingspagina ze bij naam. Je kunt dit leeg laten.';

  @override
  String get inviteNameHint => 'Voornaam';

  @override
  String get inviteNameShare => 'Uitnodiging delen';

  @override
  String get inviteAskTitle => 'Wie zou dit nog meer gebruiken?';

  @override
  String inviteAskBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Je hebt $count uitnodigingen voor Casama. Met elk daarvan kan een vriend er meteen in.',
      one: 'Je hebt 1 uitnodiging voor Casama. Daarmee kan een vriend er meteen in.',
    );
    return '$_temp0';
  }

  @override
  String inviteAskRewardBoth(String amount) {
    return 'Jullie krijgen allebei $amount gratis gebruik na de eerste chat van je vriend.';
  }

  @override
  String inviteAskReward(String amount) {
    return 'Je krijgt $amount gratis gebruik na de eerste chat van je vriend.';
  }

  @override
  String get inviteAskSend => 'Uitnodiging sturen';

  @override
  String get inviteAskNotNow => 'Niet nu';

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
      other: '$count resets opgeslagen',
      one: '1 reset opgeslagen',
    );
    return '$_temp0';
  }

  @override
  String savedResetExpiry(String date) {
    return 'Gebruiken vóór $date';
  }

  @override
  String get savedResetUse => 'Reset gebruiken';

  @override
  String get savedResetConfirmTitle => 'Deze reset gebruiken?';

  @override
  String get savedResetConfirmDaily =>
      'Wist de limiet van vandaag zodat je bots vandaag weer kunnen werken. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get savedResetConfirmComputer =>
      'Geeft de computeruren van deze maand terug. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get savedResetOwnerRequired =>
      'Alleen een eigenaar van de werkruimte kan deze gebruiken.';

  @override
  String get savedResetPaused => 'Even gepauzeerd. Kijk later nog eens.';

  @override
  String get savedResetPeriodLimit =>
      'Je hebt de reset van deze periode al gebruikt. Je kunt deze volgende periode gebruiken.';

  @override
  String get savedResetNothingToRefill =>
      'Nog niets om aan te vullen. Bewaar hem voor wanneer je bijna door je tegoed heen bent.';

  @override
  String get savedResetNoBillingPeriod =>
      'Beschikbaar zodra je abonnement is ingesteld.';

  @override
  String get savedResetUnavailable => 'Op dit moment niet beschikbaar.';

  @override
  String savedResetDone(String amount) {
    return 'Reset gebruikt: $amount toegevoegd';
  }

  @override
  String get savedResetDoneNoCredits => 'Reset gebruikt';

  @override
  String savedResetConfirm(String amount) {
    return 'Vult $amount van de inbegrepen credits van deze periode weer aan. Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get adminResets => 'Resets';

  @override
  String get resetsEnabled => 'Opgeslagen resets inschakelen';

  @override
  String get resetsOffNote => 'Uit: niemand krijgt opgeslagen resets.';

  @override
  String get resetsDecrease => 'Minder';

  @override
  String get resetsIncrease => 'Meer';

  @override
  String get resetsSettings => 'Instellingen';

  @override
  String get resetsCampaigns => 'Campagnes';

  @override
  String get resetsStatLive => 'Actief';

  @override
  String get resetsStatGiven => 'Gegeven';

  @override
  String get resetsStatUsed => 'Gebruikt';

  @override
  String get resetsStatRefilled => 'Aangevuld';

  @override
  String get resetsFilterActive => 'Actief';

  @override
  String get resetsFilterEnded => 'Beëindigd';

  @override
  String get resetsFilterAll => 'Alles';

  @override
  String get resetsStateDraft => 'Concept';

  @override
  String get resetsStateScheduled => 'Gepland';

  @override
  String get resetsStateLive => 'Actief';

  @override
  String get resetsStatePaused => 'Gepauzeerd';

  @override
  String get resetsStateEnded => 'Beëindigd';

  @override
  String get resetsStateCancelled => 'Geannuleerd';

  @override
  String resetsBudgetUsed(String used, String budget) {
    return '$used van $budget budget';
  }

  @override
  String resetsGivenN(String count) {
    return '$count gegeven';
  }

  @override
  String resetsUsedN(String count) {
    return '$count gebruikt';
  }

  @override
  String resetsStartsEnds(String start, String end) {
    return 'Begint $start · Eindigt $end';
  }

  @override
  String get resetsToday => 'vandaag';

  @override
  String get resetsTomorrow => 'morgen';

  @override
  String get resetsYesterday => 'gisteren';

  @override
  String get resetsAudienceEveryone => 'Elke werkruimte';

  @override
  String resetsAudienceWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count werkruimtes',
      one: '1 werkruimte',
    );
    return '$_temp0';
  }

  @override
  String resetsAudienceJoinedBefore(String date) {
    return 'Aangemeld vóór $date';
  }

  @override
  String resetsAudienceLimited(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Een limiet bereikt in de afgelopen $days dagen',
      one: 'Vandaag een limiet bereikt',
    );
    return '$_temp0';
  }

  @override
  String get resetsCancelCampaign => 'Campagne annuleren';

  @override
  String get resetsCancelConfirm => 'Deze campagne annuleren?';

  @override
  String get resetsCancelConfirmBody =>
      'Het stopt met het uitdelen van opgeslagen resets. Je kunt dit niet ongedaan maken.';

  @override
  String get resetsDeleteConfirm => 'Deze campagne verwijderen?';

  @override
  String get resetsDeleteConfirmBody =>
      'Het concept wordt definitief verwijderd.';

  @override
  String get resetsNoCampaigns =>
      'Nog geen campagnes. Start er een om tegelijk veel werkruimtes opgeslagen resets te geven.';

  @override
  String get resetsNoMatches => 'Hier zijn geen campagnes.';

  @override
  String get resetsEditCampaign => 'Campagne bewerken';

  @override
  String get resetsSectionBasics => 'Basis';

  @override
  String get resetsSectionAudience => 'Doelgroep';

  @override
  String get resetsSectionTiming => 'Planning';

  @override
  String get resetsSectionRefill => 'Aanvulling';

  @override
  String get resetsSectionWhat => 'Wat er wordt gereset';

  @override
  String get resetsSectionNotify => 'Meldingen';

  @override
  String get resetsPreviewLabel => 'Wat mensen zien';

  @override
  String get resetsMonthly => 'Maandelijks';

  @override
  String get resetsYearly => 'Jaarlijks';

  @override
  String get resetsPlanPlus => 'Plus';

  @override
  String get resetsPlanPro => 'Pro';

  @override
  String get resetsPlanMax => 'Max';

  @override
  String get resetsPlansLabel => 'Abonnementen';

  @override
  String get resetsPlansHint =>
      'Vink niets aan om elk abonnement mee te nemen.';

  @override
  String get resetsWorkspacesLabel => 'Werkruimtes';

  @override
  String get resetsWorkspacesHint =>
      'Laat leeg om elke werkruimte mee te nemen.';

  @override
  String get resetsSearchWorkspaces => 'Werkruimtes op naam zoeken';

  @override
  String get resetsNoWorkspaceMatch => 'Geen overeenkomende werkruimte.';

  @override
  String resetsOnlyWorkspace(String name) {
    return 'Alleen $name';
  }

  @override
  String get resetsJoinedBefore => 'Aangemeld vóór';

  @override
  String get resetsLimitedDaysLabel => 'Limiet bereikt in de afgelopen N dagen';

  @override
  String get resetsStartsLabel => 'Begint';

  @override
  String get resetsEndsLabel => 'Vervalt';

  @override
  String resetsPercentValue(int percent) {
    return '$percent% van de inbegrepen credits aanvullen';
  }

  @override
  String get resetsCapLabel => 'Maximum per keer';

  @override
  String get resetsBudgetLabel => 'Totaalbudget';

  @override
  String get resetsOptional => 'Optioneel';

  @override
  String resetsEstimate(int count, String credits, String cost) {
    return 'Bereikt ongeveer $count werkruimtes · $credits aan credits · kost ongeveer $cost';
  }

  @override
  String get resetsEstimating => 'Bereik berekenen…';

  @override
  String get resetsEstimateNeedsFields =>
      'Vul de velden in om het bereik te zien.';

  @override
  String get resetsLockedNote =>
      'Deze campagne loopt al: alleen het bericht, de vervaldatum, het budget en de herinnering kunnen nog wijzigen.';

  @override
  String get resetsRequired => 'Vereist.';

  @override
  String get resetsTooLong => 'Maximaal 120 tekens.';

  @override
  String get resetsDaysInvalid => 'Vul 1 tot 365 dagen in.';

  @override
  String get resetsMoneyInvalid => 'Vul 0 of meer in.';

  @override
  String get resetsExpiryBeforeStart => 'Kies een einddatum na de startdatum.';

  @override
  String resetsGivenTo(String name) {
    return 'Opgeslagen reset gegeven aan $name';
  }

  @override
  String get resetsCampaignSaved => 'Campagne opgeslagen';

  @override
  String get resetsDefaultMessage =>
      'Een opgeslagen reset van ons. Gebruik hem als je een limiet bereikt.';

  @override
  String resetsGiveName(String name) {
    return 'Opgeslagen reset voor $name';
  }

  @override
  String get resetsOneWorkspace => 'Eén werkruimte';

  @override
  String get resetsPickWorkspace =>
      'Kies een werkruimte om de opgeslagen resets te zien.';

  @override
  String get resetsAllHistory => 'Alle geschiedenis';

  @override
  String get resetsAllWorkspaces => 'Alle werkruimtes';

  @override
  String get resetsNoEvents => 'Hier is nog niets.';

  @override
  String get resetsEventGiven => 'Opgeslagen reset gegeven';

  @override
  String get resetsEventUsed => 'Opgeslagen reset gebruikt';

  @override
  String get resetsEventRevoked => 'Ingenomen';

  @override
  String get resetsEventUndone => 'Aanvulling ongedaan gemaakt';

  @override
  String get resetsEventExpired => 'Ongebruikt verlopen';

  @override
  String get resetsEventCreated => 'Campagne aangemaakt';

  @override
  String get resetsEventEdited => 'Campagne bewerkt';

  @override
  String get resetsEventStarted => 'Campagne gestart';

  @override
  String get resetsEventEnded => 'Campagne beëindigd';

  @override
  String get resetsEventScheduled => 'Campagne gepland';

  @override
  String get resetsEventPaused => 'Campagne gepauzeerd';

  @override
  String get resetsEventResumed => 'Campagne hervat';

  @override
  String get resetsEventCancelled => 'Campagne geannuleerd';

  @override
  String get resetsEventDeleted => 'Campagne verwijderd';

  @override
  String get resetsEventSettings => 'Instellingen gewijzigd';

  @override
  String get resetsRevokeConfirm => 'Deze opgeslagen reset innemen?';

  @override
  String get resetsRevokeConfirmBody =>
      'De werkruimte raakt hem kwijt voordat hij is gebruikt.';

  @override
  String get resetsUndoConfirm => 'Deze aanvulling ongedaan maken?';

  @override
  String get resetsUndoConfirmBody =>
      'De toegevoegde credits worden weer afgetrokken.';

  @override
  String get resetsPerPeriod => 'Aantal keren per werkruimte per periode';

  @override
  String get resetsMaxHeld => 'Maximum aantal opgeslagen resets';

  @override
  String get resetsNotifyOwners => 'Eigenaren van de server een melding sturen';

  @override
  String get resetsNewCampaign => 'Nieuwe campagne';

  @override
  String get resetsName => 'Naam';

  @override
  String get resetsMessage => 'Bericht aan mensen';

  @override
  String get resetsPlans =>
      'Abonnementscodes, gescheiden door komma’s (leeg betekent alle)';

  @override
  String get resetsWorkspaces =>
      'Werkruimte-ID’s, gescheiden door komma’s (leeg betekent alle)';

  @override
  String get resetsBefore => 'Aangemaakt vóór (datum en tijd, optioneel)';

  @override
  String get resetsLimitedDays =>
      'Limiet bereikt in de afgelopen N dagen (optioneel)';

  @override
  String get resetsStart => 'Begint (datum en tijd)';

  @override
  String get resetsExpiry => 'Vervalt (datum en tijd)';

  @override
  String get resetsPercent => 'Aan te vullen inbegrepen credits (%)';

  @override
  String get resetsCap => 'Maximum aantal dollars per gebruik (optioneel)';

  @override
  String get resetsBudget => 'Totaal creditbudget in dollars (optioneel)';

  @override
  String get resetsDaily => 'Modellimiet van vandaag wissen';

  @override
  String get resetsComputer => 'Computeruren van deze maand aanvullen';

  @override
  String get resetsArrival => 'Melding sturen bij aankomst';

  @override
  String get resetsReminder => 'Herinneren vóór vervallen';

  @override
  String get resetsPreviewSave => 'Voorvertoning en opslaan';

  @override
  String get resetsSchedule => 'Inplannen';

  @override
  String get resetsPause => 'Pauzeren';

  @override
  String get resetsResume => 'Hervatten';

  @override
  String resetsPreviewMessage(int count, String credits, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count werkruimtes. Maximale aanvulling: $credits. Geschatte kosten: $cost.',
      one:
          '1 werkruimte. Maximale aanvulling: $credits. Geschatte kosten: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get resetsWorkspace => 'Werkruimte-ID (leeg voor alle geschiedenis)';

  @override
  String get resetsHistory => 'Geschiedenis laden';

  @override
  String get resetsGive => 'Een opgeslagen reset geven';

  @override
  String get resetsCopyCsv => 'CSV kopiëren';

  @override
  String get resetsRevoke => 'Innemen';

  @override
  String get resetsUndo => 'Ongebruikte aanvulling ongedaan maken';

  @override
  String get adminVendors => 'Vendors';

  @override
  String get vendorNeedsAttention =>
      'Diensten van leveranciers vragen aandacht';

  @override
  String get vendorNotSetUp => 'Niet ingesteld';

  @override
  String get vendorCheckNow => 'Nu controleren';

  @override
  String get vendorLimit => 'Limiet of vooruitbetaald bedrag';

  @override
  String get vendorWarnAt => 'Waarschuwen bij';

  @override
  String get vendorExpiry => 'Vervalt';

  @override
  String vendorMonthlyRenewals(String amount) {
    return 'Verlengingen: $amount per maand';
  }

  @override
  String vendorRunsOutIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In dit tempo is het over ongeveer $days dagen op',
      one: 'In dit tempo is het over ongeveer 1 dag op',
      zero: 'In dit tempo is het vandaag op',
    );
    return '$_temp0';
  }

  @override
  String vendorHistoryShowAll(int count) {
    return 'Alle $count tonen';
  }

  @override
  String get vendorHistory => 'Recente metingen';

  @override
  String get vendorSave => 'Opslaan';

  @override
  String get vendorEnabled => 'Controle ingeschakeld';

  @override
  String get vendorUnknown => 'Onbekend';

  @override
  String get vendorLow => 'Laag';

  @override
  String get vendorOut => 'Op';

  @override
  String get vendorOk => 'OK';

  @override
  String get vendorNoReading => 'Nog geen meting';

  @override
  String vendorSummaryAttention(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vragen aandacht',
      one: '1 vraagt aandacht',
    );
    return '$_temp0';
  }

  @override
  String vendorSummaryOk(int count) {
    return '$count OK';
  }

  @override
  String vendorSummaryIdle(int count) {
    return '$count niet ingesteld';
  }

  @override
  String get vendorNoVendors => 'Nog geen diensten om te controleren.';

  @override
  String get vendorCheckAll => 'Alles controleren';

  @override
  String vendorCheckingProgress(int done, int total) {
    return 'Controleren: $done van $total';
  }

  @override
  String vendorCheckedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count diensten gecontroleerd',
      one: '1 dienst gecontroleerd',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count controles mislukt',
      one: '1 controle mislukt',
    );
    return '$_temp0';
  }

  @override
  String get vendorGroupAttention => 'Vraagt aandacht';

  @override
  String get vendorGroupHealthy => 'Gezond';

  @override
  String get vendorGroupIdle => 'Niet ingesteld of uit';

  @override
  String vendorShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count tonen',
      one: 'Nog 1 tonen',
    );
    return '$_temp0';
  }

  @override
  String get vendorShowLess => 'Minder tonen';

  @override
  String get vendorOff => 'Uit';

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
    return '$amount over';
  }

  @override
  String vendorWarnBelowCaption(String amount) {
    return 'Waarschuwt onder $amount';
  }

  @override
  String vendorResetsWhen(String when) {
    return 'Reset $when';
  }

  @override
  String vendorRenewsOn(String date) {
    return 'Verlengt op $date';
  }

  @override
  String vendorExpiredOn(String date) {
    return 'Vervallen op $date';
  }

  @override
  String vendorInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count minuten',
      one: 'over 1 minuut',
    );
    return '$_temp0';
  }

  @override
  String vendorInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count uur',
      one: 'over 1 uur',
    );
    return '$_temp0';
  }

  @override
  String vendorInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count dagen',
      one: 'over 1 dag',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckedAgo(String when) {
    return 'Gecontroleerd: $when';
  }

  @override
  String get vendorSourceApi => 'Van de dienst';

  @override
  String get vendorSourceOwnCount => 'Geteld door Casama';

  @override
  String get vendorSourceManual => 'Handmatig ingevoerd';

  @override
  String vendorReadingError(String error) {
    return 'Laatste controle mislukt: $error';
  }

  @override
  String get vendorNotSetUpHint =>
      'Voeg de sleutel toe op de server om te beginnen met controleren.';

  @override
  String get vendorOffHint => 'Controle staat uit.';

  @override
  String get vendorPickOne => 'Kies een dienst om de details te zien.';

  @override
  String get vendorSectionStatus => 'Status';

  @override
  String get vendorSectionActions => 'Acties';

  @override
  String get vendorSectionAlerts => 'Meldingen';

  @override
  String get vendorSectionPlan => 'Abonnement';

  @override
  String vendorWarnAtValue(int percent) {
    return 'Waarschuwen bij $percent% gebruikt';
  }

  @override
  String get vendorWarnAtHelp => 'De meter wordt hier oranje.';

  @override
  String get vendorPeriod => 'Periode';

  @override
  String get vendorPeriodNone => 'Niet ingesteld';

  @override
  String get vendorPeriodDay => 'Dagelijks';

  @override
  String get vendorPeriodMonth => 'Maandelijks';

  @override
  String get vendorPeriodBilling => 'Elke factureringsperiode';

  @override
  String get vendorPeriodPrepaid => 'Vooruitbetaald';

  @override
  String get vendorDateNotSet => 'Niet ingesteld';

  @override
  String get vendorClearDate => 'Datum wissen';

  @override
  String get vendorLimitInvalid => 'Vul een getal groter dan 0 in.';

  @override
  String get vendorAmountInvalid => 'Vul 0 of meer in.';

  @override
  String get vendorMonthsInvalid => 'Vul 1 tot 120 maanden in.';

  @override
  String get vendorWarnAtInvalid => 'Kies een punt tussen 1% en 100%.';

  @override
  String get vendorSaved => 'Instellingen opgeslagen';

  @override
  String get vendorCheckDone => 'Gecontroleerd';

  @override
  String get vendorHistoryEmpty => 'Nog geen metingen.';

  @override
  String get vendorCheckFailed => 'Controle mislukt';

  @override
  String get vendorResets => 'Resets';

  @override
  String get vendorSource => 'Bron';

  @override
  String get vendorBilling => 'Facturering en aanvulling';

  @override
  String get vendorBalanceWarning => 'Waarschuwen onder saldo';

  @override
  String get vendorPeriodStart => 'Periode begint';

  @override
  String get vendorInvalidSettings =>
      'Vul een positieve limiet in, een waarschuwing tussen 0 en 1 en geldige datums.';

  @override
  String get card24hRange => '24-uursbereik';

  @override
  String get card52wRange => '52-wekenbereik';

  @override
  String get cardAgain => 'Opnieuw';

  @override
  String get cardAgoSuffix => 'geleden';

  @override
  String get cardAirQuality => 'Luchtkwaliteit';

  @override
  String get cardAqiAdviceBad =>
      'Iedereen moet langdurige of zware inspanning buiten beperken; houd ramen gesloten.';

  @override
  String get cardAqiAdviceGood => 'Een geweldige dag om buiten te zijn.';

  @override
  String get cardAqiAdviceModerate =>
      'Prima voor de meeste mensen; heel gevoelige mensen kunnen het beter rustig aan doen.';

  @override
  String get cardAqiAdviceSensitive =>
      'Kinderen, ouderen en iedereen met astma moeten langdurige inspanning buiten beperken.';

  @override
  String get cardAqiGood => 'Goed';

  @override
  String get cardAqiHazardous => 'Gevaarlijk';

  @override
  String get cardAqiModerate => 'Matig';

  @override
  String get cardAqiSensitive => 'Ongezond voor gevoelige groepen';

  @override
  String get cardAqiUnhealthy => 'Ongezond';

  @override
  String get cardAqiVeryUnhealthy => 'Zeer ongezond';

  @override
  String get cardBaggage => 'Bagage';

  @override
  String get cardCalcAmount => 'Bedrag';

  @override
  String get cardCalcBill => 'Rekening';

  @override
  String get cardCalcDiscount => 'Korting';

  @override
  String get cardCalcDiscountTitle => 'Korting';

  @override
  String get cardCalcGross => 'Met belasting';

  @override
  String get cardCalcGrowth => 'Groei';

  @override
  String get cardCalcInterest => 'Rente';

  @override
  String get cardCalcLoan => 'Lening';

  @override
  String get cardCalcMonthly => 'Per maand';

  @override
  String get cardCalcMonthlyPayment => 'Maandbedrag';

  @override
  String get cardCalcNet => 'Zonder belasting';

  @override
  String get cardCalcPeople => 'Mensen';

  @override
  String get cardCalcPerPerson => 'Ieder betaalt';

  @override
  String get cardCalcPrice => 'Prijs';

  @override
  String get cardCalcPrincipal => 'Hoofdsom';

  @override
  String get cardCalcRate => 'Jaarrente';

  @override
  String get cardCalcSavings => 'Besparing';

  @override
  String get cardCalcStart => 'Startbedrag';

  @override
  String get cardCalcTax => 'Belasting';

  @override
  String get cardCalcTaxIncluded => 'Inclusief belasting';

  @override
  String get cardCalcTaxRate => 'Belastingtarief';

  @override
  String get cardCalcTip => 'Fooi';

  @override
  String get cardCalcTipAmount => 'Fooi';

  @override
  String get cardCalcTipSplit => 'Fooi en delen';

  @override
  String get cardCalcTotal => 'Totaal';

  @override
  String get cardCalcTotalInterest => 'Totale rente';

  @override
  String get cardCalcTotalPaid => 'Totaal betaald';

  @override
  String get cardCalcUnits => 'Eenheden omrekenen';

  @override
  String get cardCalcValue => 'Waarde';

  @override
  String get cardCalcVat => 'Btw';

  @override
  String get cardCalcYears => 'Jaar';

  @override
  String get cardCalcYouPay => 'Jij betaalt';

  @override
  String get cardCalcYouPutIn => 'Jij legt in';

  @override
  String get cardCalcYouSave => 'Je bespaart';

  @override
  String get cardCall => 'Bellen';

  @override
  String get cardCaloriesWord => 'Calorieën';

  @override
  String get cardComparison => 'Vergelijking';

  @override
  String get cardCondClear => 'Helder';

  @override
  String get cardCondCloudy => 'Bewolkt';

  @override
  String get cardCondDrizzle => 'Motregen';

  @override
  String get cardCondFog => 'Mist';

  @override
  String get cardCondHail => 'Hagel';

  @override
  String get cardCondHeavyRain => 'Zware regen';

  @override
  String get cardCondHeavySnow => 'Zware sneeuwval';

  @override
  String get cardCondLightRain => 'Lichte regen';

  @override
  String get cardCondLightSnow => 'Lichte sneeuw';

  @override
  String get cardCondMostlyClear => 'Overwegend helder';

  @override
  String get cardCondPartlyCloudy => 'Halfbewolkt';

  @override
  String get cardCondRain => 'Regen';

  @override
  String get cardCondShowers => 'Buien';

  @override
  String get cardCondSleet => 'Natte sneeuw';

  @override
  String get cardCondSnow => 'Sneeuw';

  @override
  String get cardCondThunder => 'Onweer';

  @override
  String get cardCons => 'Nadelen';

  @override
  String get cardCopied => 'Gekopieerd';

  @override
  String get cardCopy => 'Kopiëren als tekst';

  @override
  String get cardCouldntUpdate => 'Kon niet bijwerken';

  @override
  String get cardCurrency => 'Valuta';

  @override
  String get cardDayLength => 'Daglengte';

  @override
  String get cardDayRange => 'Dagbereik';

  @override
  String get cardDays => 'dagen';

  @override
  String get cardDelay => 'Vertraging';

  @override
  String get cardDictionary => 'Woordenboek';

  @override
  String get cardEmail => 'E-mail';

  @override
  String get cardFlightCancelled => 'Geannuleerd';

  @override
  String get cardFlightDiverted => 'Omgeleid';

  @override
  String get cardFlightInAir => 'Onderweg';

  @override
  String get cardFlightIncident => 'Incident';

  @override
  String get cardFlightLanded => 'Geland';

  @override
  String get cardFlightScheduled => 'Op schema';

  @override
  String cardStaysFromNight(String price) {
    return 'vanaf $price per nacht';
  }

  @override
  String get cardStaysANight => 'per nacht';

  @override
  String cardStaysNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nachten',
      one: '1 nacht',
    );
    return '$_temp0';
  }

  @override
  String cardStaysGuests(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gasten',
      one: '1 gast',
    );
    return '$_temp0';
  }

  @override
  String cardStaysRooms(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kamers',
      one: '1 kamer',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysSortBest => 'Beste';

  @override
  String get cardStaysSortCheapest => 'Goedkoopste';

  @override
  String get cardStaysSortTopRated => 'Hoogst beoordeeld';

  @override
  String get cardStaysSortClosest => 'Dichtstbij';

  @override
  String get cardStaysFilterFreeCancel => 'Gratis annuleren';

  @override
  String get cardStaysFilterBreakfast => 'Ontbijt';

  @override
  String get cardStaysFilterPayAtHotel => 'Betalen bij hotel';

  @override
  String get cardStaysFilterStars => '4 sterren of meer';

  @override
  String get cardStaysFilterRated => 'Beoordeling 8+';

  @override
  String get cardStaysList => 'Lijst';

  @override
  String get cardStaysMap => 'Kaart';

  @override
  String get cardStaysEdit => 'Wijzigen';

  @override
  String cardStaysRating(String value, String max) {
    return '$value van $max';
  }

  @override
  String cardStaysKm(String km) {
    return '$km km van het centrum';
  }

  @override
  String cardStaysStars(int n) {
    return '$n-sterren';
  }

  @override
  String cardStaysTotalNights(String price, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$price voor $n nachten',
      one: '$price voor 1 nacht',
    );
    return '$_temp0';
  }

  @override
  String cardStaysMoreSites(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+$n andere sites',
      one: '+1 andere site',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysViewDeal => 'Aanbod bekijken';

  @override
  String get cardStaysView => 'Bekijken';

  @override
  String cardStaysShowAll(int n) {
    return 'Alle $n tonen';
  }

  @override
  String get cardStaysShowFewer => 'Minder tonen';

  @override
  String get cardStaysNone => 'Niets komt overeen met deze filters.';

  @override
  String get cardStaysNoMap =>
      'Geen van deze plekken heeft een punt op de kaart.';

  @override
  String get cardStaysNoDeals => 'Geen prijzen voor deze datums.';

  @override
  String get cardStaysCheck =>
      'De prijs wordt gecontroleerd op de boekingssite.';

  @override
  String cardStaysCompare(int n) {
    return 'Vergelijken ($n)';
  }

  @override
  String get cardStaysCompareHint => 'Vink er maximaal 4 aan om te vergelijken';

  @override
  String get cardStaysComparePick => 'Kies om te vergelijken';

  @override
  String get cardStaysCompareTitle => 'Vergelijken';

  @override
  String get cardStaysRowNight => 'Prijs per nacht';

  @override
  String get cardStaysRowTotal => 'Totaal';

  @override
  String get cardStaysRowRating => 'Beoordeling';

  @override
  String get cardStaysRowStars => 'Sterren';

  @override
  String get cardStaysRowDistance => 'Afstand';

  @override
  String get cardStaysYes => 'Ja';

  @override
  String get cardStaysNo => 'Nee';

  @override
  String get cardStaysTermFreeCancel => 'Gratis annuleren';

  @override
  String get cardStaysTermBreakfast => 'Inclusief ontbijt';

  @override
  String get cardStaysTermNoBreakfast => 'Geen ontbijt';

  @override
  String get cardStaysTermPayAtHotel => 'Betalen in het hotel';

  @override
  String get cardStaysTermNonRefundable => 'Niet restitueerbaar';

  @override
  String get cardStaysDetailsTitle => 'Verblijf';

  @override
  String get cardStaysCheapest => 'Goedkoopste';

  @override
  String get cardStaysAmenities => 'Voorzieningen';

  @override
  String cardStaysCheckIn(String time) {
    return 'Inchecken $time';
  }

  @override
  String cardStaysCheckOut(String time) {
    return 'Uitchecken $time';
  }

  @override
  String get cardStaysNearby => 'In de buurt';

  @override
  String get cardStaysHotelSite => 'Website van het hotel';

  @override
  String get cardStaysBook => 'Boek voor mij';

  @override
  String cardStaysBookLabel(String name, String site) {
    return 'Boek $name op $site';
  }

  @override
  String cardStaysPhoto(int n, int total) {
    return 'Foto $n van $total';
  }

  @override
  String cardStaysTrendTitle(String place) {
    return '$place · prijs per maand';
  }

  @override
  String cardStaysTrendClass(int n) {
    return '$n★';
  }

  @override
  String cardStaysTrendCheapest(String month, String price) {
    return 'Goedkoopst: $month, ongeveer $price per nacht';
  }

  @override
  String get cardStaysTrendNote => 'Een prognose, geen live prijzen.';

  @override
  String get cardStaysTrendPick => 'Datums kiezen';

  @override
  String get cardStaysSearchTitle => 'Een verblijf zoeken';

  @override
  String get cardStaysSearchWhere => 'Waar';

  @override
  String get cardStaysSearchWhereHint => 'Stad, regio of hotel';

  @override
  String get cardStaysSearchDates => 'Datums kiezen';

  @override
  String get cardStaysSearchAdults => 'Volwassenen';

  @override
  String get cardStaysSearchRooms => 'Kamers';

  @override
  String get cardStaysSearchBudget => 'Budget per nacht (optioneel)';

  @override
  String get cardStaysSearchNotNow => 'Niet nu';

  @override
  String get cardStaysSearchGo => 'Verblijven zoeken';

  @override
  String get cardStaysSearchSent => 'Zoeken';

  @override
  String cardStaysSearchLabel(String where, String dates) {
    return 'Verblijven in $where, $dates';
  }

  @override
  String cardStaysFewer(String label) {
    return 'Minder: $label';
  }

  @override
  String cardStaysMore(String label) {
    return 'Meer: $label';
  }

  @override
  String get cardStaysAmenityPool => 'Zwembad';

  @override
  String get cardStaysAmenityParking => 'Parkeren';

  @override
  String get cardStaysAmenityPets => 'Huisdieren toegestaan';

  @override
  String get cardStaysAmenityGym => 'Fitness';

  @override
  String get cardStaysAmenitySpa => 'Spa';

  @override
  String get cardStaysAmenityKitchen => 'Keuken';

  @override
  String get cardStaysAmenityWifi => 'Wifi';

  @override
  String get cardStaysAmenityAirCon => 'Airconditioning';

  @override
  String get cardProductsTitle => 'Producten om te kopen';

  @override
  String cardProductsFrom(String price) {
    return 'vanaf $price';
  }

  @override
  String cardProductsUnder(String price) {
    return 'onder $price';
  }

  @override
  String get cardProductsSortBest => 'Beste';

  @override
  String get cardProductsSortCheapest => 'Goedkoopste';

  @override
  String get cardProductsSortTopRated => 'Hoogst beoordeeld';

  @override
  String get cardProductsOnSale => 'In de aanbieding';

  @override
  String get cardProductsRated => 'Beoordeling 4+';

  @override
  String cardProductsOff(int pct) {
    return '−$pct%';
  }

  @override
  String get cardProductsOtherStores => 'en andere winkels';

  @override
  String cardProductsShowAll(int n) {
    return 'Alle $n tonen';
  }

  @override
  String get cardProductsShowFewer => 'Minder tonen';

  @override
  String get cardProductsShowMore => 'Meer tonen';

  @override
  String get cardProductsNone => 'Niets komt overeen met deze filters.';

  @override
  String get cardProductsCheck => 'De prijs wordt gecontroleerd bij de winkel.';

  @override
  String get cardProductsBuy => 'Kopen';

  @override
  String get cardProductsCompareStores => 'Winkels vergelijken';

  @override
  String cardProductsCompareLabel(String title) {
    return 'Winkels vergelijken voor $title';
  }

  @override
  String get cardProductsBuyForMe => 'Koop voor mij';

  @override
  String cardProductsBuyLabel(String title, String store) {
    return 'Koop $title bij $store';
  }

  @override
  String get cardProductsRowPrice => 'Prijs';

  @override
  String get cardProductsRowStore => 'Winkel';

  @override
  String get cardProductsRowRating => 'Beoordeling';

  @override
  String get cardProductsRowDelivery => 'Bezorging';

  @override
  String cardProductsDelivery(String text) {
    return 'Bezorging: $text';
  }

  @override
  String cardProductsBy(String brand) {
    return 'van $brand';
  }

  @override
  String get cardProductsOffers => 'Winkels';

  @override
  String get cardProductsLowest => 'Laagste totaal';

  @override
  String cardProductsTotal(String price) {
    return 'Totaal $price';
  }

  @override
  String get cardProductsOutOfStock => 'Uitverkocht';

  @override
  String get cardProductsFeatures => 'Over dit product';

  @override
  String get cardProductsReviews => 'Wat kopers zeggen';

  @override
  String get cardCheckoutTitle => 'Controleren voordat ik betaal';

  @override
  String get cardCheckoutTotal => 'Totaal';

  @override
  String cardCheckoutQty(int n) {
    return '× $n';
  }

  @override
  String get cardCheckoutOpen => 'Pagina openen';

  @override
  String get cardCheckoutCancel => 'Annuleren';

  @override
  String get cardCheckoutChange => 'Wijzigen';

  @override
  String get cardCheckoutConfirm => 'Bevestigen en betalen';

  @override
  String get cardCheckoutCancelLabel => 'Dit annuleren';

  @override
  String get cardCheckoutChangeLabel => 'Iets wijzigen';

  @override
  String cardCheckoutConfirmLabel(String total, String seller) {
    return '$total bij $seller bevestigen';
  }

  @override
  String cardCheckoutConfirmNoSellerLabel(String total) {
    return '$total bevestigen';
  }

  @override
  String get cardCheckoutConfirmed => 'Bevestigd';

  @override
  String get cardCheckoutChanging => 'Wijzigen';

  @override
  String get cardCheckoutCancelled => 'Geannuleerd';

  @override
  String get cardBookingTitle => 'Je boeking';

  @override
  String cardBookingWith(String site) {
    return 'Geboekt bij $site';
  }

  @override
  String get cardBookingCheckIn => 'Inchecken';

  @override
  String get cardBookingCheckOut => 'Uitchecken';

  @override
  String get cardBookingConfirmation => 'Bevestigingsnummer';

  @override
  String get cardBookingCopy => 'Bevestigingsnummer kopiëren';

  @override
  String get cardBookingPaid => 'Betaald';

  @override
  String get cardBookingPayAtHotel => 'Betalen in het hotel';

  @override
  String cardBookingCancelBy(String date) {
    return 'Gratis annuleren tot $date';
  }

  @override
  String get cardBookingDirections => 'Route';

  @override
  String get cardBookingManage => 'Boeking beheren';

  @override
  String get cardBookingCalendar => 'Aan agenda toevoegen';

  @override
  String cardBookingCalendarLabel(String name) {
    return '$name aan mijn agenda toevoegen';
  }

  @override
  String cardOrderNumber(String id) {
    return 'Bestelling $id';
  }

  @override
  String cardOrderPlaced(String date) {
    return 'Geplaatst op $date';
  }

  @override
  String get cardOrderStepOrdered => 'Besteld';

  @override
  String get cardOrderStepShipped => 'Verzonden';

  @override
  String get cardOrderStepOut => 'Onderweg voor bezorging';

  @override
  String get cardOrderStepDelivered => 'Bezorgd';

  @override
  String get cardOrderCancelled => 'Geannuleerd';

  @override
  String get cardOrderReturned => 'Geretourneerd';

  @override
  String cardOrderArrives(String date) {
    return 'Komt binnen op $date';
  }

  @override
  String get cardOrderTracking => 'Track & trace-nummer';

  @override
  String get cardOrderCopy => 'Track & trace-nummer kopiëren';

  @override
  String get cardOrderTrack => 'Volgen';

  @override
  String cardOrderTrackLabel(String number) {
    return '$number volgen';
  }

  @override
  String get cardOrderPage => 'Bestelpagina';

  @override
  String get cardFaresBest => 'Beste';

  @override
  String get cardFaresCheapest => 'Goedkoopste';

  @override
  String get cardFaresFastest => 'Snelste';

  @override
  String get cardFaresDirectOnly => 'Alleen rechtstreeks';

  @override
  String get cardFaresDirect => 'Rechtstreeks';

  @override
  String cardFaresStops(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tussenstops',
      one: '1 tussenstop',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresBook => 'Boeken';

  @override
  String cardFaresFromPrice(String price) {
    return 'vanaf $price';
  }

  @override
  String cardFaresTravellers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n reizigers',
      one: '1 reiziger',
    );
    return '$_temp0';
  }

  @override
  String cardFaresNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nachten',
      one: '1 nacht',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresEconomy => 'Economy';

  @override
  String get cardFaresPremium => 'Premium economy';

  @override
  String get cardFaresBusiness => 'Business';

  @override
  String get cardFaresFirst => 'First';

  @override
  String cardFaresTypical(String low, String high) {
    return 'Meestal $low–$high voor deze reis';
  }

  @override
  String get cardFaresLevelLow => 'Nu laag';

  @override
  String get cardFaresLevelTypical => 'Nu normaal';

  @override
  String get cardFaresLevelHigh => 'Nu hoog';

  @override
  String cardFaresShowAll(int n) {
    return 'Alle $n tonen';
  }

  @override
  String get cardFaresShowFewer => 'Minder tonen';

  @override
  String get cardFaresNoDirect =>
      'Geen rechtstreekse vluchten bij deze zoekopdracht.';

  @override
  String get cardFaresOutboundOnly =>
      'Prijzen gelden voor de hele reis; kies de terugvlucht op Google Vluchten.';

  @override
  String get cardFaresSeeAll => 'Alles bekijken op Google Vluchten';

  @override
  String get cardFaresCheck =>
      'Prijzen gelden voor alle reizigers en worden opnieuw gecontroleerd op de boekingssite.';

  @override
  String cardFaresBags(int cabin, int checked) {
    return '$cabin handbagage, $checked ruimbagage';
  }

  @override
  String get cardFaresAffiliate =>
      'Casama kan een commissie verdienen als je via deze links boekt. Dat verandert niets aan de prijs.';

  @override
  String cardFaresCompare(String site) {
    return 'Vergelijken op $site';
  }

  @override
  String get cardFaresWatch => 'Prijs volgen';

  @override
  String cardFaresWatching(String date) {
    return 'Volgt · eindigt $date';
  }

  @override
  String cardFaresWatchingBelow(String price, String date) {
    return 'Volgt voor $price of minder · eindigt $date';
  }

  @override
  String get cardFaresWatchStop => 'Stoppen';

  @override
  String get cardFaresWatchTitle => 'Deze prijs volgen';

  @override
  String get cardFaresWatchBody =>
      'Casama controleert deze prijs een paar keer per dag en stuurt je een melding als hij daalt. Dit stopt vanzelf zodra de datum voorbij is, of na 60 dagen.';

  @override
  String get cardFaresWatchTarget => 'Geef een seintje onder (optioneel)';

  @override
  String get cardFaresWatchAnyDrop => 'Laat leeg voor elke grote daling';

  @override
  String get cardFaresWatchStart => 'Volgen';

  @override
  String get cardFaresWatchStarted =>
      'Je volgt nu deze prijs. Je krijgt een melding als hij daalt.';

  @override
  String get cardFaresWatchStopped => 'Gestopt met volgen van deze prijs.';

  @override
  String get cardFaresWatchFull =>
      'Je volgt al 10 prijzen. Stop er eerst een bij Instellingen → Kaarten.';

  @override
  String get cardFaresWatchFailed =>
      'Kon de prijsmelding niet aanpassen. Probeer het opnieuw.';

  @override
  String get cardFaresFlagSeparate => 'Losse tickets';

  @override
  String get cardFaresFlagOvernight => 'Overstap met overnachting';

  @override
  String get cardFaresFlagAirport => 'Wisselt van luchthaven';

  @override
  String get cardFaresFlagShort => 'Korte overstap';

  @override
  String get cardFaresFlagLong => 'Lange overstap';

  @override
  String get cardFaresNoteSeparate =>
      'Verschillende luchtvaartmaatschappijen op één traject, dus dit kunnen losse tickets zijn. Als je de aansluiting mist, is de volgende vlucht mogelijk niet gedekt. Controleer op de boekingssite.';

  @override
  String get cardFaresNoteOvernight => 'Een overstap duurt een hele nacht.';

  @override
  String get cardFaresNoteAirport =>
      'Een aansluitende vlucht vertrekt vanaf een andere luchthaven.';

  @override
  String get cardFaresNoteShort => 'Een overstap duurt korter dan een uur.';

  @override
  String get cardFaresNoteLong => 'Een overstap duurt langer dan 8 uur.';

  @override
  String get cardFaresOutbound => 'Heenvlucht';

  @override
  String get cardFaresReturn => 'Terugvlucht';

  @override
  String cardFaresEmissions(int kg) {
    return 'Ongeveer $kg kg CO₂ per reiziger';
  }

  @override
  String cardFaresLayover(String time, String place) {
    return '$time overstap in $place';
  }

  @override
  String cardFaresLeaveFrom(String place) {
    return 'volgende vlucht vertrekt vanaf $place';
  }

  @override
  String get cardFaresViewFailed => 'Kon deze tarieven niet laden.';

  @override
  String get cardFaresTryAgain => 'Opnieuw proberen';

  @override
  String get cardFaresMorning => 'Ochtend';

  @override
  String get cardFaresAfternoon => 'Middag';

  @override
  String get cardFaresEvening => 'Avond';

  @override
  String get cardFaresNight => 'Nacht';

  @override
  String get cardFaresTime => 'Tijd';

  @override
  String get cardFaresAirlines => 'Luchtvaartmaatschappijen';

  @override
  String get cardFaresBagIncluded => 'Bagage inbegrepen';

  @override
  String get cardFaresNoMatch =>
      'Geen vluchten die overeenkomen met deze filters.';

  @override
  String get cardFaresOpenInChat => 'Openen in chat';

  @override
  String cardFaresOpenLabel(String route, String date) {
    return 'Vluchten tonen $route op $date';
  }

  @override
  String get cardFaresEdit => 'Zoekopdracht wijzigen';

  @override
  String get cardFaresDetails => 'Details';

  @override
  String get cardFaresSinceStart => 'sinds je begon met volgen';

  @override
  String get cardFareCalOneWay => 'Enkele reis';

  @override
  String cardFareCalReturn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Terug na $n nachten',
      one: 'Terug na 1 nacht',
    );
    return '$_temp0';
  }

  @override
  String get cardFareCalLow => 'Laag';

  @override
  String get cardFareCalUsual => 'Normaal';

  @override
  String get cardFareCalHigh => 'Hoog';

  @override
  String cardFareCalCheapest(String day, String price) {
    return 'Goedkoopst: $day · $price';
  }

  @override
  String get cardFareCalSeeFares => 'Tarieven bekijken';

  @override
  String cardFareCalDay(String day, String price) {
    return '$day: $price';
  }

  @override
  String cardFareCalNoPrice(String day) {
    return '$day: geen prijs';
  }

  @override
  String cardFareExploreAnywhere(String from) {
    return 'Vanaf $from · overal';
  }

  @override
  String cardFareExploreAbroad(String from) {
    return 'Vanaf $from · buitenland';
  }

  @override
  String cardFareExploreDomestic(String from) {
    return 'Vanaf $from · binnenland';
  }

  @override
  String cardFareExploreCountry(String from, String country) {
    return '$from → $country';
  }

  @override
  String cardFareExploreUnder(String price) {
    return 'onder $price';
  }

  @override
  String get cardFlightSearchTitle => 'Vluchten zoeken';

  @override
  String get cardFlightSearchReturn => 'Retour';

  @override
  String get cardFlightSearchOneWay => 'Enkele reis';

  @override
  String get cardFlightSearchFrom => 'Van';

  @override
  String get cardFlightSearchTo => 'Naar';

  @override
  String get cardFlightSearchPlaceHint => 'Stad of luchthaven';

  @override
  String get cardFlightSearchAnywhere => 'Overal';

  @override
  String get cardFlightSearchSwap => 'Vertrek en aankomst omwisselen';

  @override
  String get cardFlightSearchPickDates => 'Datums kiezen';

  @override
  String get cardFlightSearchPickDate => 'Kies een datum';

  @override
  String get cardFlightSearchWholeMonth => 'Hele maand';

  @override
  String get cardFlightSearchNights => 'Nachten weg';

  @override
  String get cardFlightSearchAdults => 'Volwassenen';

  @override
  String get cardFlightSearchChildren => 'Kinderen (2 t/m 11)';

  @override
  String get cardFlightSearchInfants => 'Baby’s (onder de 2)';

  @override
  String get cardFlightSearchNotNow => 'Niet nu';

  @override
  String get cardFlightSearchSent => 'Zoeken…';

  @override
  String cardFlightSearchLabel(String route, String dates) {
    return 'Vluchten $route, $dates';
  }

  @override
  String get cardFareTrendNow => 'Nu het goedkoopst';

  @override
  String cardFareTrendHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'De afgelopen $n dagen',
      one: 'De afgelopen dag',
    );
    return '$_temp0';
  }

  @override
  String cardFareTrendSeen(String low, String high) {
    return 'van $low tot $high';
  }

  @override
  String get cardFareTrendNote =>
      'Dit zijn de prijzen tot nu toe, geen voorspelling. Ze kunnen op elk moment wijzigen.';

  @override
  String get cardFareWatchesTitle => 'Gevolgde prijzen';

  @override
  String get cardFareWatchesNone =>
      'Je volgt nog geen tarieven. Tik op Prijs volgen op een tarievenkaart om te beginnen.';

  @override
  String get cardFareWatchesNoPrice => 'Nog geen prijs';

  @override
  String cardFareWatchesTarget(String price) {
    return 'Streefprijs $price';
  }

  @override
  String get cardFareWatchesAnyDrop => 'Elke grote daling';

  @override
  String cardFareWatchesLow(String price) {
    return 'laagste $price';
  }

  @override
  String cardFareWatchesEnds(String date) {
    return 'eindigt $date';
  }

  @override
  String get cardsFareWatches => 'Gevolgde prijzen';

  @override
  String get cardsFareWatchesNone =>
      'Geen gevolgde prijzen. Tik op Prijs volgen op een kaart met vliegtarieven om een melding te krijgen als de prijs daalt.';

  @override
  String cardsFareWatchLine(String price, String date) {
    return 'Nu $price · eindigt $date';
  }

  @override
  String get cardFromBot => 'Geschreven door de bot; dit kan fouten bevatten';

  @override
  String get cardFullRecipe => 'Volledig recept';

  @override
  String get cardGate => 'Gate';

  @override
  String get cardGo => 'Start';

  @override
  String get cardHeads => 'Kop';

  @override
  String get cardHolidays => 'Feestdagen';

  @override
  String get cardHoursShort => 'uur';

  @override
  String get cardHumidity => 'Luchtvochtigheid';

  @override
  String get cardItsTime => 'Het is tijd!';

  @override
  String get cardJustNow => 'zojuist';

  @override
  String get cardLast24h => 'Afgelopen 24 uur';

  @override
  String get cardLast30Days => 'Afgelopen 30 dagen';

  @override
  String get cardListen => 'Luisteren';

  @override
  String get cardLiveNow => 'Nu';

  @override
  String get cardLongWeekend => 'Lang weekend';

  @override
  String get cardLostShort => 'V';

  @override
  String get cardMarket24h => '24/7';

  @override
  String get cardMarketCap => 'Beurswaarde';

  @override
  String get cardMarketClosed => 'Gesloten';

  @override
  String get cardMarketOpen => 'Open';

  @override
  String get cardMarketPost => 'Nabeurs';

  @override
  String get cardMarketPre => 'Voorbeurs';

  @override
  String get cardMessage => 'Bericht';

  @override
  String get cardMinutesShort => 'min.';

  @override
  String get cardMoonFirstQuarter => 'Eerste kwartier';

  @override
  String get cardMoonFull => 'Volle maan';

  @override
  String get cardMoonLastQuarter => 'Laatste kwartier';

  @override
  String get cardMoonNew => 'Nieuwe maan';

  @override
  String get cardMoonWaningCrescent => 'Afnemende maansikkel';

  @override
  String get cardMoonWaningGibbous => 'Afnemende maan';

  @override
  String get cardMoonWaxingCrescent => 'Wassende maansikkel';

  @override
  String get cardMoonWaxingGibbous => 'Wassende maan';

  @override
  String get cardMore => 'Meer';

  @override
  String get cardNext24h => 'Komende 24 uur';

  @override
  String get cardNoAlerts => 'Geen waarschuwingen';

  @override
  String get cardNoAlertsLong =>
      'Er zijn hier op dit moment geen weerswaarschuwingen van kracht.';

  @override
  String get cardNoChart => 'Geen grafiek voor dit bereik';

  @override
  String get cardNoGames => 'Geen wedstrijden';

  @override
  String get cardNoHolidays => 'Dit jaar zijn er geen feestdagen meer.';

  @override
  String get cardNoQuakes => 'Onlangs geen aardbevingen van die omvang.';

  @override
  String get cardNoStorms => 'Geen actief';

  @override
  String get cardNoStormsLong =>
      'Er zijn op dit moment geen tropische stormen actief.';

  @override
  String get cardNotAdvice => 'Geen financieel advies';

  @override
  String get cardNow => 'Nu';

  @override
  String get cardNutritionFacts => 'Voedingswaarden';

  @override
  String get cardOpen => 'Openen';

  @override
  String get cardOpenSource => 'Bron openen';

  @override
  String get cardParcel => 'Pakketje';

  @override
  String get cardParcelDelivered => 'Bezorgd';

  @override
  String get cardParcelInTransit => 'Onderweg';

  @override
  String get cardParcelOrdered => 'Label aangemaakt';

  @override
  String get cardParcelOut => 'Onderweg voor bezorging';

  @override
  String get cardParcelProblem => 'Probleem';

  @override
  String get cardParcelNoLive =>
      'Geen live status voor dit nummer hier. Op de pagina van de vervoerder staat het laatste nieuws.';

  @override
  String cardParcelTrackOn(String site) {
    return 'Volgen op $site';
  }

  @override
  String get cardPin => 'Vastzetten op widgets';

  @override
  String get cardPinFailed => 'Kon deze kaart niet vastzetten';

  @override
  String get cardPinned => 'Vastgezet op je widgets';

  @override
  String get cardPinnedWaiting =>
      'Vastgezet. Sta deze bot toe op je widgets om de kaart daar te zien';

  @override
  String get cardPlayedShort => 'G';

  @override
  String get cardPointsShort => 'Ptn';

  @override
  String get cardPrevClose => 'Vorige slotkoers';

  @override
  String get cardPros => 'Voordelen';

  @override
  String get cardProsCons => 'Voor- en nadelen';

  @override
  String get cardQuiz => 'Quiz';

  @override
  String get cardRain => 'Regen';

  @override
  String get cardRainChance => 'Kans op regen';

  @override
  String get cardRandom => 'Willekeurig';

  @override
  String get cardReadMore => 'Lees meer';

  @override
  String get cardReferenceRates =>
      'Referentietarieven van centrale banken, dagelijks gepubliceerd';

  @override
  String get cardRefresh => 'Vernieuwen';

  @override
  String get cardReport => 'Onjuiste gegevens melden';

  @override
  String get cardReported => 'Bedankt, we kijken ernaar';

  @override
  String get cardSameTime => 'tegelijkertijd';

  @override
  String get cardScores => 'Uitslagen';

  @override
  String get cardSecondsShort => 'sec.';

  @override
  String get cardServings => 'Porties';

  @override
  String get cardShareImage => 'Delen als afbeelding';

  @override
  String cardShowMore(int count) {
    return 'Nog $count tonen';
  }

  @override
  String get cardShowLess => 'Minder tonen';

  @override
  String cardSourcesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bronnen',
      one: '1 bron',
    );
    return '$_temp0';
  }

  @override
  String get cardSourcesTitle => 'Bronnen';

  @override
  String get cardViewFullTable => 'Volledige tabel bekijken';

  @override
  String get cardCopyTable => 'Tabel kopiëren';

  @override
  String get cardStandings => 'Stand';

  @override
  String get cardStorms => 'Tropische stormen';

  @override
  String get cardSunMoon => 'Zon en maan';

  @override
  String get cardSunrise => 'Zonsopkomst';

  @override
  String get cardSunset => 'Zonsondergang';

  @override
  String get cardSwap => 'Omwisselen';

  @override
  String get cardSynonyms => 'Vergelijkbaar:';

  @override
  String get cardTails => 'Munt';

  @override
  String get cardTeam => 'Team';

  @override
  String get cardTerminal => 'Terminal';

  @override
  String get cardTimeIn => 'Tijd op elke plek';

  @override
  String get cardTimeline => 'Tijdlijn';

  @override
  String get cardToday => 'Vandaag';

  @override
  String get cardTomorrow => 'Morgen';

  @override
  String get cardTranslation => 'Vertaling';

  @override
  String get cardTsunami => 'Tsunami';

  @override
  String get cardUnpin => 'Verwijderen van widgets';

  @override
  String get cardUnpinned => 'Verwijderd van je widgets';

  @override
  String get cardUv => 'Uv';

  @override
  String get cardUvExtreme => 'extreem';

  @override
  String get cardUvHigh => 'hoog';

  @override
  String get cardUvLow => 'laag';

  @override
  String get cardUvModerate => 'matig';

  @override
  String get cardUvVeryHigh => 'zeer hoog';

  @override
  String get cardVolume => 'Volume';

  @override
  String get cardWatchlist => 'Volglijst';

  @override
  String get cardWeather => 'Weer';

  @override
  String get cardWeatherAlerts => 'Weerswaarschuwingen';

  @override
  String get cardWebsite => 'Website';

  @override
  String get cardWind => 'Wind';

  @override
  String get cardWonShort => 'W';

  @override
  String get cardWorldClock => 'Wereldklok';

  @override
  String get cardYesterday => 'Gisteren';

  @override
  String get cardQuakesWorld => 'Zwaarste aardbevingen vandaag';

  @override
  String cardMinutesAgo(int n) {
    return '$n min. geleden';
  }

  @override
  String cardHoursAgo(int n) {
    return '$n u. geleden';
  }

  @override
  String cardStale(String ago) {
    return 'Kon niet bijwerken · van $ago';
  }

  @override
  String cardUpdated(String ago) {
    return 'Bijgewerkt: $ago';
  }

  @override
  String cardDelayed(int minutes) {
    return '$minutes min. vertraagd';
  }

  @override
  String cardHighLow(String high, String low) {
    return 'Max $high  Min $low';
  }

  @override
  String cardFeelsLike(String temp) {
    return 'Gevoels $temp';
  }

  @override
  String cardNextDays(int n) {
    return '$n dagen';
  }

  @override
  String cardUntil(String when) {
    return 'Tot $when';
  }

  @override
  String cardAlertCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n waarschuwingen van kracht',
      one: '1 waarschuwing van kracht',
    );
    return '$_temp0';
  }

  @override
  String cardAqiMainPollutant(String pollutant) {
    return 'Vooral $pollutant';
  }

  @override
  String cardPollenKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'alder': 'Elzenpollen',
      'birch': 'Berkenpollen',
      'grass': 'Graspollen',
      'mugwort': 'Bijvoetpollen',
      'olive': 'Olijfpollen',
      'ragweed': 'Ambrosiapollen',
      'other': 'Pollen',
    });
    return '$_temp0';
  }

  @override
  String cardDuration(int h, int m) {
    return '${h}u ${m}m';
  }

  @override
  String cardGoldenHour(String time) {
    return 'Gouden uur vanaf $time';
  }

  @override
  String cardMoonLit(int pct) {
    return '$pct% verlicht';
  }

  @override
  String cardMoonrise(String time) {
    return 'Opkomst $time';
  }

  @override
  String cardMoonset(String time) {
    return 'Ondergang $time';
  }

  @override
  String cardRangeChange(String range) {
    return 'Verandering over $range';
  }

  @override
  String cardUpDown(int up, int down) {
    return '$up omhoog · $down omlaag';
  }

  @override
  String cardRatesOf(String date) {
    return 'Koersen van $date';
  }

  @override
  String cardAtTime(String when) {
    return 'Om $when';
  }

  @override
  String cardInDays(int n) {
    return 'over $n dagen';
  }

  @override
  String cardPercentThere(int pct) {
    return '$pct% afgelegd';
  }

  @override
  String cardQuakesNear(String place) {
    return 'Aardbevingen bij $place';
  }

  @override
  String cardQuakeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n aardbevingen',
      one: '1 aardbeving',
      zero: 'Geen',
    );
    return '$_temp0';
  }

  @override
  String cardDepth(String depth) {
    return '$depth diep';
  }

  @override
  String cardAway(String distance) {
    return '$distance verderop';
  }

  @override
  String cardStormCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n actief',
      one: '1 actief',
    );
    return '$_temp0';
  }

  @override
  String cardAlertLevel(String level) {
    return 'Code $level';
  }

  @override
  String cardGameCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n wedstrijden',
      one: '1 wedstrijd',
    );
    return '$_temp0';
  }

  @override
  String cardLiveCount(int n) {
    return '$n live';
  }

  @override
  String cardMinutes(int n) {
    return '$n min.';
  }

  @override
  String cardExpected(String date) {
    return 'Verwacht op $date';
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
      other: '$n stappen',
      one: '1 stap',
    );
    return '$_temp0';
  }

  @override
  String cardWins(int n) {
    return 'Winst $n';
  }

  @override
  String cardServingSize(String size) {
    return 'Portiegrootte: $size';
  }

  @override
  String cardChecksPassed(int passed, int total) {
    return '$passed van de $total controles geslaagd';
  }

  @override
  String cardTotal(int n) {
    return 'Totaal $n';
  }

  @override
  String cardCalcAfterYears(int n) {
    return 'Na $n jaar';
  }

  @override
  String get cardsSettingsTitle => 'Kaarten';

  @override
  String get cardsSettingsRow => 'Thuisstad, eenheden en gegevensbronnen';

  @override
  String get cardsSettingsIntro =>
      'Bots beantwoorden vragen over weer, prijzen, koersen, tijd en meer met kaarten vol echte gegevens die actueel blijven. Je thuisstad wordt gebruikt als je iets vraagt zonder een plek te noemen.';

  @override
  String get cardsSettingsSaveFailed =>
      'Kon niet opslaan. Probeer het opnieuw.';

  @override
  String get cardsHomeCity => 'Thuisstad';

  @override
  String get cardsHomeClear => 'Wissen';

  @override
  String get cardsHomeNone =>
      'Niet ingesteld. Bots gebruiken de hoofdstad van je tijdzone totdat je een stad kiest.';

  @override
  String get cardsHomeSearch => 'Zoek naar je stad';

  @override
  String get cardsHomePrivacy =>
      'Alleen een stad wordt bewaard, nooit je adres; die wordt als afgeronde coördinaten naar weerdiensten gestuurd.';

  @override
  String get cardsUnits => 'Eenheden';

  @override
  String get cardsTemperature => 'Temperatuur';

  @override
  String get cardsWind => 'Wind';

  @override
  String get cardsRain => 'Regen';

  @override
  String get cardsDistance => 'Afstand';

  @override
  String get cardsPrices => 'Prijzen';

  @override
  String get cardsRedUp => 'Rood betekent stijging';

  @override
  String get cardsRedUpHint =>
      'Toon stijgende prijzen in het rood en dalende in het groen, zoals op beurzen in China, Japan en Korea.';

  @override
  String get cardsSources => 'Gegevensbronnen';

  @override
  String get cardsSourcesIntro =>
      'Kaarten laten zien waar hun gegevens vandaan komen en van wanneer. Deze diensten leveren ze:';

  @override
  String get cardFewerServings => 'Minder porties';

  @override
  String get cardMoreServings => 'Meer porties';

  @override
  String get cropTitle => 'Verplaatsen en schalen';

  @override
  String get cropDone => 'Klaar';

  @override
  String get cropPosition => 'Positie van de afbeelding';

  @override
  String get cropMoveUp => 'Omhoog verplaatsen';

  @override
  String get cropMoveDown => 'Omlaag verplaatsen';

  @override
  String get cropMoveLeft => 'Naar links verplaatsen';

  @override
  String get cropMoveRight => 'Naar rechts verplaatsen';

  @override
  String get cropRotate => 'Draaien';

  @override
  String get cropMirror => 'Spiegelen';

  @override
  String get cropReset => 'Herstellen';

  @override
  String get cropZoom => 'Zoomen';

  @override
  String get cropZoomIn => 'Inzoomen';

  @override
  String get cropZoomOut => 'Uitzoomen';

  @override
  String get cropSoft => 'Ver ingezoomd: de afbeelding kan wat onscherp ogen';

  @override
  String get cropAnimatedStill => 'Geanimeerde afbeeldingen blijven stilstaan';

  @override
  String get cropBackground => 'Achtergrond';

  @override
  String get cropBackgroundNone => 'Geen';

  @override
  String cropBackgroundBot(String name) {
    return 'Kleur van $name';
  }

  @override
  String get cropBackgroundWhite => 'Wit';

  @override
  String get cropBackgroundBlack => 'Zwart';

  @override
  String get cropUnreadable =>
      'Deze afbeelding kan hier niet worden geopend. Probeer een JPEG of PNG.';

  @override
  String cropTooBig(String size) {
    return 'Dit bestand is $size, groter dan de limiet van 40 MB.';
  }

  @override
  String get botPicture => 'Afbeelding';

  @override
  String botPictureTitle(String name) {
    return 'Afbeelding van $name';
  }

  @override
  String botPictureChange(String name) {
    return 'Afbeelding van $name wijzigen';
  }

  @override
  String get botPicturePaste => 'Afbeelding plakken';

  @override
  String get botPictureDraw => 'Maken met AI';

  @override
  String get botPictureDrawHelp =>
      'Casama tekent er twee waaruit je kunt kiezen';

  @override
  String get botPictureRecrop => 'Opnieuw bijsnijden';

  @override
  String get botPictureMascot => 'Mascotte gebruiken';

  @override
  String get botPictureRemove => 'Afbeelding verwijderen';

  @override
  String get botPictureRecent => 'Recent';

  @override
  String get botPictureUpdated => 'Afbeelding bijgewerkt';

  @override
  String get botPictureRemoved => 'Afbeelding verwijderd';

  @override
  String get botPictureFailed => 'Kon de afbeelding niet opslaan';

  @override
  String botPictureDrop(String name) {
    return 'Neerzetten om als afbeelding van $name te gebruiken';
  }

  @override
  String botPictureUseAs(String name) {
    return 'Gebruiken als afbeelding van $name';
  }

  @override
  String get botPictureUseAsBot => 'Gebruiken als afbeelding van een bot';

  @override
  String get botPictureWhichBot => 'Welke bot krijgt deze afbeelding?';

  @override
  String botDrawTitle(String name) {
    return 'Een afbeelding voor $name';
  }

  @override
  String get botDrawIntro =>
      'Kies een stijl, voeg desgewenst een paar woorden toe, en Casama tekent twee afbeeldingen om uit te kiezen.';

  @override
  String get botDrawDescribe => 'Beschrijf het (optioneel)';

  @override
  String get botDrawHint => 'Een vriendelijke uil met een leesbril';

  @override
  String get botDrawMake => 'Maak er 2';

  @override
  String get botDrawMore => 'Maak er nog 2';

  @override
  String get botDrawPick => 'Tik op een om hem te gebruiken';

  @override
  String get botDrawCost =>
      'Elke afbeelding gebruikt afbeeldingscredits, net als elke andere afbeelding die Casama maakt.';

  @override
  String get botDrawWorking => 'Tekenen…';

  @override
  String get botDrawStyleCloud => 'Casama Cloud';

  @override
  String get botDrawStyleSoft3d => 'Zacht 3D';

  @override
  String get botDrawStyleWatercolor => 'Aquarel';

  @override
  String get botDrawStyleFlat => 'Plat icoon';

  @override
  String get botDrawStylePixel => 'Pixel art';

  @override
  String get botDrawStyleLine => 'Lijntekening';

  @override
  String get botDrawStylePhoto => 'Foto';

  @override
  String get sharePictureStays =>
      'De afbeelding blijft in deze werkruimte: de kopie krijgt zijn eerdere mascotte of zijn initialen.';

  @override
  String savedResetRefills(String amount) {
    return 'Vult $amount aan credits aan';
  }

  @override
  String get savedResetClearsDaily => 'Wist de limiet van vandaag';

  @override
  String get savedResetGivesHours => 'Geeft computeruren terug';

  @override
  String savedResetDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count dagen over',
      one: 'Nog 1 dag over',
      zero: 'Vervalt vandaag',
    );
    return '$_temp0';
  }

  @override
  String get modelsTitle => 'Modellen';

  @override
  String get modelsRowHelp => 'Modellen van Casama of je eigen sleutels';

  @override
  String get modelsIntro =>
      'Kies of Casama je bots draait of koppel je eigen modelsleutels. Sleutels worden versleuteld opgeslagen en nooit meer getoond.';

  @override
  String get whoRunsYourBots => 'Wie je bots draait';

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
      'Inbegrepen bij je abonnement; gebruikt werkruimtecredits';

  @override
  String get whoRunsCasamaOffHelp => 'Gepauzeerd op je huidige abonnement';

  @override
  String get whoRunsOwn => 'Je eigen aanbieder';

  @override
  String get whoRunsOwnHelp =>
      'Rechtstreeks gefactureerd door je aanbieder; gebruikt geen Casama-credits';

  @override
  String get whoRunsCasamaShort =>
      'Modellen van Casama, inbegrepen bij je abonnement';

  @override
  String get whoRunsCasamaCost => 'Gebruikt credits';

  @override
  String get whoRunsOwnShort =>
      'Je eigen sleutels, gefactureerd door je aanbieder';

  @override
  String get whoRunsOwnCost => 'Geen Casama-credits';

  @override
  String get whoRunsOwnNeedsKey =>
      'Om je eigen aanbieder te gebruiken, voeg je hieronder eerst een chatsleutel ervan toe onder Een sleutel toevoegen.';

  @override
  String get whoRunsOwnNeedsModel =>
      'Kies hieronder een model voor deze sleutel om over te schakelen.';

  @override
  String get whoRunsAdminOnly =>
      'Alleen werkruimtebeheerders kunnen wijzigen wie je bots draait.';

  @override
  String get botModelSource => 'Modelbron';

  @override
  String get botModelSourceWorkspace => 'Standaard van werkruimte';

  @override
  String get botModelSourceCasama => 'Casama';

  @override
  String get botModelSourceOwn => 'Een van je eigen sleutels';

  @override
  String get useCasamaFallback =>
      'Als mijn aanbieder faalt, gebruik modellen van Casama';

  @override
  String get useCasamaFallbackHelp =>
      'Wanneer je sleutel een limiet of quotum bereikt, val dan terug op de modellen van Casama met je werkruimtecredits.';

  @override
  String get keyCoversOpenRouter =>
      'Chat, afbeeldingen, video, voorlezen, spraakberichten en dicteren';

  @override
  String get keyCoversGoogle => 'Chat en live spraakgesprekken';

  @override
  String get keyCoversOpenAi => 'Chat en zoeken in het geheugen';

  @override
  String get keyCoversChat => 'Chat';

  @override
  String get ownProviderPrivacyNote =>
      'Bij je eigen aanbieder gelden de voorwaarden van die aanbieder voor wat je bots sturen. Casama’s instelling tegen training geldt alleen met Casama’s sleutel.';

  @override
  String get creditsOwnProviderNote =>
      'Modellen bij je eigen aanbieder gebruiken geen credits.';

  @override
  String get routineWaitingForModel => 'Wachten op een model';

  @override
  String get ownProviderRequiredTitle =>
      'Koppel een model om te blijven chatten';

  @override
  String get ownProviderRequiredBody =>
      'De modellen van Casama zijn nu niet beschikbaar op dit abonnement. Voeg je eigen modelsleutel toe of upgrade je abonnement.';

  @override
  String get modelNoToolsWarning =>
      'Dit model ondersteunt geen tools, dus de bot kan alleen in tekst antwoorden.';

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
  String get appBrowserTitle => 'Browser op deze telefoon';

  @override
  String get appBrowserTitleMac => 'Browser op deze Mac';

  @override
  String get appBrowserTitleLinux => 'Browser op deze computer';

  @override
  String get appBrowserTitleWindows => 'Browser op deze pc';

  @override
  String get appBrowserHelp =>
      'Een kleine browser in Casama die bots die jij toestaat kunnen gebruiken terwijl je meekijkt, alleen zolang je hun chat open hebt op deze telefoon. Je logins blijven op deze telefoon.';

  @override
  String get appBrowserHelpMac =>
      'Een kleine browser in Casama die bots die jij toestaat kunnen gebruiken terwijl je meekijkt, zolang Casama openstaat op deze Mac. Je logins blijven op deze Mac.';

  @override
  String get appBrowserHelpLinux =>
      'Een kleine browser in Casama die bots die jij toestaat kunnen gebruiken terwijl je meekijkt, zolang Casama openstaat op deze computer. Je logins blijven op deze computer.';

  @override
  String get appBrowserHelpWindows =>
      'Een kleine browser in Casama die bots die jij toestaat kunnen gebruiken terwijl je meekijkt, zolang Casama openstaat op deze pc. Je logins blijven op deze pc.';

  @override
  String get appBrowserSwitchHelp =>
      'Bots die jij toestaat kunnen hier pagina’s openen terwijl hun chat openstaat op deze telefoon.';

  @override
  String get appBrowserSwitchHelpMac =>
      'Bots die jij toestaat kunnen hier pagina’s openen terwijl Casama openstaat op deze Mac.';

  @override
  String get appBrowserSwitchHelpLinux =>
      'Bots die jij toestaat kunnen hier pagina’s openen terwijl Casama openstaat op deze computer.';

  @override
  String get appBrowserSwitchHelpWindows =>
      'Bots die jij toestaat kunnen hier pagina’s openen terwijl Casama openstaat op deze pc.';

  @override
  String get appBrowserOn => 'Aan';

  @override
  String get appBrowserOff => 'Uit';

  @override
  String appBrowserSwitchedOff(String reason) {
    return 'Uitgeschakeld: $reason';
  }

  @override
  String get appBrowserReasonOff => 'nog niet beschikbaar.';

  @override
  String get appBrowserReasonNotTester => 'voorlopig alleen voor testers.';

  @override
  String get appBrowserReasonSystemOff =>
      'nog niet beschikbaar op dit apparaat.';

  @override
  String get appBrowserReasonWorkspaceOff =>
      'een beheerder heeft dit uitgezet voor deze werkruimte.';

  @override
  String get appBrowserReasonUnavailable =>
      'deze server heeft geen apparaatkoppelingen.';

  @override
  String get appBrowserReasonUnsupported =>
      'de browser van dit apparaat kan dit niet draaien.';

  @override
  String get appBrowserReasonNeedsMacos14 => 'heeft macOS 14 of nieuwer nodig.';

  @override
  String appBrowserReasonNeedsWebkitgtk(String command) {
    return 'Installeer WebKitGTK om de browser hier te gebruiken: $command';
  }

  @override
  String get appBrowserReasonNeedsWebview2 =>
      'Installeer of update Microsoft Edge WebView2 om de browser hier te gebruiken.';

  @override
  String get appBrowserGetWebview2 => 'WebView2 ophalen';

  @override
  String get appBrowserReasonNoToken =>
      'Gekoppeld bij een eerdere installatie. Zet dit opnieuw aan om dit apparaat te koppelen.';

  @override
  String get appBrowserAllBots => 'Al je bots';

  @override
  String get appBrowserAllBotsHelp =>
      'Elke bot waarmee je kunt chatten mag deze browser gebruiken. Zet uit om losse bots te kiezen.';

  @override
  String get appBrowserModeHeader => 'Wanneer een bot een browser nodig heeft';

  @override
  String get appBrowserModeAlways => 'Altijd dit apparaat';

  @override
  String get appBrowserModeAlwaysHelp =>
      'Bots openen elke pagina hier terwijl je hun chat open hebt. Hun eigen computer wordt alleen gebruikt als je erom vraagt.';

  @override
  String get appBrowserOpenTooltip => 'De browser openen';

  @override
  String get appBrowserBotsBrowseHere => 'Bots browsen hier';

  @override
  String get appBrowserBotsBrowseHereHelp =>
      'Elke pagina in je chats opent in deze browser terwijl je meekijkt';

  @override
  String get appBrowserModeAsk => 'Vragen wanneer het helpt';

  @override
  String get appBrowserModeAskHelp =>
      'Bied een keuze wanneer een site je login nodig heeft of de computer van de bot blokkeert.';

  @override
  String get appBrowserModeComputer => 'Altijd de computer van de bot';

  @override
  String get appBrowserModeComputerHelp =>
      'Bied nooit de browser van dit apparaat aan, tenzij je erom vraagt in de chat.';

  @override
  String get appBrowserModeDevice => 'Bij voorkeur dit apparaat';

  @override
  String get appBrowserModeDeviceHelp =>
      'Gebruik de browser van dit apparaat zonder te vragen voor logins en geblokkeerde sites.';

  @override
  String get appBrowserNeverAsk => 'Computer van de bot (niet vragen)';

  @override
  String get appBrowserDeviceMac => 'Mac';

  @override
  String get appBrowserDeviceLinux => 'Linux-computer';

  @override
  String get appBrowserDeviceWindows => 'Windows-pc';

  @override
  String get adminAppBrowserMacos => 'Mac (macOS 14+)';

  @override
  String get adminAppBrowserLinux => 'Linux (WebKitGTK 4.1+)';

  @override
  String get adminAppBrowserWindows => 'Windows (WebView2 120+)';

  @override
  String get browserWaiting =>
      'Wacht op jou. Houd deze chat open om verder te gaan in je browser.';

  @override
  String browserWaitingSite(String site) {
    return 'Wacht op jou. Houd deze chat open om verder te gaan met $site in je browser.';
  }

  @override
  String get browserWaitEnded => 'Gestopt met wachten op je browser.';

  @override
  String get browserHandBackWaiting =>
      'Jouw beurt in de browser. Doe de stap op de pagina en tik daarna op Teruggeven.';

  @override
  String browserHandBackWaitingSite(String site) {
    return 'Jouw beurt op $site. Doe de stap op de pagina en tik daarna op Teruggeven.';
  }

  @override
  String get browserHandBackEnded =>
      'Gestopt met wachten tot je de browser teruggeeft.';

  @override
  String get browserChoiceCardLabel => 'Browserkeuze';

  @override
  String browserChoiceTitle(String bot, String site) {
    return 'Waar moet $bot $site openen?';
  }

  @override
  String get browserChoiceSubtitleSignIn =>
      'Voor deze site moet je zelf inloggen.';

  @override
  String browserChoiceSubtitleBlocked(String bot) {
    return 'Deze site hield de computer van $bot buiten.';
  }

  @override
  String get browserChoiceOnPhone => 'Op deze telefoon';

  @override
  String get browserChoiceOnMac => 'Op deze Mac';

  @override
  String get browserChoiceOnLinux => 'Op deze computer';

  @override
  String get browserChoiceOnWindows => 'Op deze pc';

  @override
  String get browserChoiceOnDeviceHelp =>
      'Je kijkt mee en kunt zelf inloggen. Wat de bot leest gaat naar de AI.';

  @override
  String get browserChoiceInChrome => 'In jouw Chrome';

  @override
  String get browserChoiceInChromeHelp => 'Al ingelogd op je sites.';

  @override
  String browserChoiceOnComputer(String bot) {
    return 'Op de computer van $bot';
  }

  @override
  String get browserChoiceOnComputerHelp => 'Gaat door als je weggaat.';

  @override
  String browserChoiceRemember(String site) {
    return 'Onthouden voor $site';
  }

  @override
  String browserChoicePickedPhone(String site) {
    return '$site geopend op deze telefoon';
  }

  @override
  String browserChoicePickedMac(String site) {
    return '$site geopend op deze Mac';
  }

  @override
  String browserChoicePickedLinux(String site) {
    return '$site geopend op deze computer';
  }

  @override
  String browserChoicePickedWindows(String site) {
    return '$site geopend op deze pc';
  }

  @override
  String browserChoicePickedChrome(String site) {
    return '$site geopend in jouw Chrome';
  }

  @override
  String browserChoicePickedComputer(String site, String bot) {
    return '$site geopend op de computer van $bot';
  }

  @override
  String browserChoiceExpired(String bot) {
    return 'Niet op tijd geantwoord; gebleven op de computer van $bot';
  }

  @override
  String get appBrowserConsentTitle =>
      'Mogen bots de browser in Casama gebruiken?';

  @override
  String get appBrowserConsentPages =>
      'Pagina’s die een bot hier leest worden naar Casama en naar het AI-model van de bot gestuurd, net als pagina’s die de bot op de eigen computer leest.';

  @override
  String get appBrowserConsentSignIns =>
      'Je logins blijven op dit apparaat. Bots zien nooit wachtwoorden, kaartnummers of codes; die typ je zelf in.';

  @override
  String get appBrowserConsentWatch =>
      'Het werkt alleen terwijl je de chat van de bot hier open hebt. Je kunt op elk moment meekijken, het scherm overnemen of stoppen.';

  @override
  String get appBrowserConsentYours =>
      'Wat je zelf browset wordt nooit ergens naartoe gestuurd.';

  @override
  String get appBrowserBots => 'Bots die hem mogen gebruiken';

  @override
  String get appBrowserBotsHelp =>
      'Alleen de bots die hier aanstaan kunnen de browser op dit apparaat gebruiken.';

  @override
  String get appBrowserNoBots => 'Nog geen bots.';

  @override
  String get appBrowserSites => 'Sites';

  @override
  String get appBrowserSitesHelp =>
      'Sites waarop je Altijd of Nooit hebt gekozen. Verwijder er een om de volgende keer opnieuw gevraagd te worden.';

  @override
  String get appBrowserNoSites =>
      'Nog geen sites. Een bot vraagt het de eerste keer dat hij een site opent.';

  @override
  String appBrowserRemoveSite(String site) {
    return '$site verwijderen';
  }

  @override
  String get appBrowserKinds => 'Sites die uit blijven';

  @override
  String get appBrowserKindsHelp =>
      'Dit soort sites blijft uit tenzij je ze aanzet. Als er een aanstaat, vraagt een bot het nog steeds elke keer.';

  @override
  String get appBrowserKindBanking => 'Bankzaken en betalingen';

  @override
  String get appBrowserKindHealth => 'Gezondheid';

  @override
  String get appBrowserKindPasswords => 'Wachtwoordmanagers';

  @override
  String get appBrowserKindGovernment => 'Overheid en ID';

  @override
  String get appBrowserSignIn => 'Inloggen op een site';

  @override
  String get appBrowserSignInHelp =>
      'Open een site, log zelf in en laat je bots hem daarna gebruiken. Niets wat je daar doet wordt ergens naartoe gestuurd.';

  @override
  String get appBrowserClearData => 'Browsergegevens wissen';

  @override
  String get appBrowserClearDataHelp =>
      'Logt deze browser uit bij elke site en wist wat sites hebben opgeslagen.';

  @override
  String get appBrowserClearDataConfirm =>
      'Logins en sitegegevens van deze browser wissen?';

  @override
  String get appBrowserClearDataDone => 'Browsergegevens gewist';

  @override
  String get appBrowserUnpair => 'Dit apparaat ontkoppelen';

  @override
  String get appBrowserUnpairConfirm =>
      'De browser van dit apparaat ontkoppelen? Bots kunnen hem niet gebruiken totdat je hem weer aanzet.';

  @override
  String appBrowserWorking(String bot) {
    return '$bot is bezig';
  }

  @override
  String get appBrowserTakeOver => 'Overnemen';

  @override
  String get appBrowserHandBack => 'Teruggeven';

  @override
  String get appBrowserYourTurn => 'Jouw beurt';

  @override
  String appBrowserPaused(String bot) {
    return '$bot is gepauzeerd terwijl jij de pagina gebruikt';
  }

  @override
  String get appBrowserAway => 'Gepauzeerd: de chat staat niet open';

  @override
  String appBrowserDone(String bot) {
    return '$bot is klaar';
  }

  @override
  String appBrowserDoneFailed(String bot) {
    return '$bot is gestopt voordat het klaar was';
  }

  @override
  String get appBrowserDoneHint =>
      'Het antwoord staat in je chat. Deze pagina blijft open als je wilt rondkijken.';

  @override
  String get appBrowserBackToChat => 'Terug naar chat';

  @override
  String get appBrowserStayHere => 'Hier blijven';

  @override
  String get appBrowserAddress => 'Siteadres';

  @override
  String get appBrowserBack => 'Terug';

  @override
  String get appBrowserForward => 'Vooruit';

  @override
  String get appBrowserReload => 'Herladen';

  @override
  String get appBrowserAllowSite => 'Mijn bots deze site laten gebruiken';

  @override
  String appBrowserSiteAdded(String site) {
    return '$site toegevoegd. Je bots kunnen hem hier gebruiken.';
  }

  @override
  String get appBrowserAddressRefused =>
      'Dat adres kan hier niet worden geopend.';

  @override
  String get appBrowserSecure => 'Beveiligde verbinding';

  @override
  String get appBrowserNotSecure => 'Niet beveiligd';

  @override
  String get appBrowserCardLabel => 'Ingebouwde browser';

  @override
  String appBrowserSiteAskTitle(String bot, String site) {
    return '$bot wil $site openen';
  }

  @override
  String get appBrowserSiteAskHelp =>
      'In Casama op dit apparaat, met jouw logins. Met Altijd mag de bot deze site voortaan openen.';

  @override
  String get appBrowserSiteAskHelpMac =>
      'Op deze Mac, met jouw logins. Met Altijd mag de bot deze site voortaan openen.';

  @override
  String get appBrowserSiteAskHelpLinux =>
      'Op deze computer, met jouw logins. Met Altijd mag de bot deze site voortaan openen.';

  @override
  String get appBrowserSiteAskHelpWindows =>
      'Op deze pc, met jouw logins. Met Altijd mag de bot deze site voortaan openen.';

  @override
  String appBrowserSiteKindAsks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'banking': 'Bank- en betaalsites vragen dit elke keer.',
      'health': 'Gezondheidssites vragen dit elke keer.',
      'passwords': 'Wachtwoordmanagersites vragen dit elke keer.',
      'government': 'Overheidssites voor ID vragen dit elke keer.',
      'other': 'Deze sites vragen dit elke keer.',
    });
    return '$_temp0';
  }

  @override
  String get appBrowserOnce => 'Eén keer';

  @override
  String get appBrowserAlways => 'Altijd';

  @override
  String get appBrowserNever => 'Nooit';

  @override
  String appBrowserStepAskTitle(String bot) {
    return '$bot dit laten doen?';
  }

  @override
  String get appBrowserStepAskHelp =>
      'In Casama op dit apparaat, met jouw logins.';

  @override
  String get appBrowserStepAskHelpMac => 'Op deze Mac, met jouw logins.';

  @override
  String get appBrowserStepAskHelpLinux => 'Op deze computer, met jouw logins.';

  @override
  String get appBrowserStepAskHelpWindows => 'Op deze pc, met jouw logins.';

  @override
  String appBrowserStepClick(String name) {
    return 'Tik op “$name”';
  }

  @override
  String appBrowserStepType(String name) {
    return 'Typ in “$name”';
  }

  @override
  String appBrowserStepPress(String name) {
    return 'Druk op een toets in “$name”';
  }

  @override
  String appBrowserStepUpload(String name) {
    return 'Upload een bestand naar “$name”';
  }

  @override
  String appBrowserStepOn(String step, String name) {
    return '$step: “$name”';
  }

  @override
  String get appBrowserDontAllow => 'Niet toestaan';

  @override
  String get appBrowserDeviceIos => 'iPhone';

  @override
  String get appBrowserDeviceAndroid => 'Android-telefoon';

  @override
  String get toolOnThisPhone => 'op dit apparaat';

  @override
  String get appBrowserWorkspaceSwitch =>
      'Bots in ingebouwde browsers van leden';

  @override
  String get appBrowserWorkspaceSwitchHelp =>
      'Leden kunnen bots een browser in Casama op hun telefoon of computer laten gebruiken terwijl ze meekijken.';

  @override
  String appBrowserAwaySummary(String bot, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps stappen',
      one: '1 stap',
    );
    return '$bot ging door terwijl je weg was · $_temp0';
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
    return '$bot heeft je nodig';
  }

  @override
  String get appBrowserNeedsYouBody => 'Open Casama om door te gaan.';

  @override
  String appBrowserStillUsingTitle(String bot) {
    return '$bot gebruikt je browser nog steeds';
  }

  @override
  String get appBrowserStillUsingBody => 'Kom terug zodat de bot kan afronden.';

  @override
  String appBrowserFinishedTitle(String bot) {
    return '$bot is klaar';
  }

  @override
  String appBrowserFinishedOnSiteTitle(String bot, String site) {
    return '$bot is klaar op $site';
  }

  @override
  String get appBrowserFinishedBody => 'Tik om te bekijken.';

  @override
  String get appBrowserKeepGoing => 'Doorgaan als ik de app verlaat';

  @override
  String get appBrowserKeepGoingHelp =>
      'Rond browsertaken af op de achtergrond met een stille melding (tot 10 min., pauzeert bij lage batterij).';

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
  String get vendorRenewalUsd => 'Wat een verlenging kost (USD)';

  @override
  String get vendorRenewalMonths => 'Maanden die een verlenging dekt';

  @override
  String get vendorSeeSpend => 'Uitgaven bekijken';

  @override
  String get costSpent => 'Uitgegeven';

  @override
  String get costCharged => 'Berekend';

  @override
  String get costMargin => 'Marge';

  @override
  String get costMarginNone => 'Er is niets in rekening gebracht';

  @override
  String get costNotRecorded => 'Niet vastgelegd';

  @override
  String get costNotRecordedHint =>
      'Laat zien wat dit betekent en om welke diensten het gaat';

  @override
  String get costNotRecordedHelp =>
      'Sommige diensten melden hun eigen totaal. Wanneer dat hoger is dan wat deze server heeft vastgelegd, staat het verschil hier. Het zijn echte uitgaven die nog niet aan een functie, sleutel of werkruimte zijn gekoppeld.';

  @override
  String get costNotRecordedWhy => 'Wat diensten bovenop dit bedrag melden';

  @override
  String get costNotRecordedNone => 'Komt overeen met wat diensten melden';

  @override
  String get costNotRecordedAllMatch =>
      'Elke dienst die een totaal meldt komt overeen met wat deze server heeft vastgelegd.';

  @override
  String get costNotRecordedNoList =>
      'De lijst met diensten is nu niet beschikbaar. Probeer het over een moment opnieuw.';

  @override
  String get costNoVendorFigures =>
      'Geen enkele dienst heeft een totaal gemeld';

  @override
  String get costNoVendorFiguresHelp =>
      'Geen enkele dienst heeft voor deze periode een eigen totaal gemeld, dus er valt niets te vergelijken.';

  @override
  String costNoFigureFrom(String names) {
    return 'Geen totaal van: $names';
  }

  @override
  String costServicesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count diensten',
      one: '1 dienst',
    );
    return '$_temp0';
  }

  @override
  String costTheySayWeRecorded(String theirs, String ours) {
    return 'Zij melden $theirs · wij legden $ours vast';
  }

  @override
  String costReported(String theirs, String ours, String gap) {
    return 'Zij melden $theirs · wij legden $ours vast · $gap niet vastgelegd';
  }

  @override
  String costReportedMatch(String theirs, String ours) {
    return 'Zij melden $theirs · wij legden $ours vast · niets ontbreekt';
  }

  @override
  String get costNoVendorFigure =>
      'Deze dienst gaf geen eigen totaal door voor deze periode.';

  @override
  String get costNoVendorFigureKind => 'Deze dienst meldt geen eigen totaal.';

  @override
  String costUpdated(String when) {
    return 'Bijgewerkt: $when';
  }

  @override
  String costVsBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 't.o.v. de $days dagen ervoor',
      one: 't.o.v. de dag ervoor',
    );
    return '$_temp0';
  }

  @override
  String get costChangeUnknown => 'geen eerdere periode om te vergelijken';

  @override
  String get costChangeNew => 'Nieuw';

  @override
  String get costChangeNewSpoken => 'nieuw in deze periode';

  @override
  String get costChangeFlat => 'onveranderd';

  @override
  String costChangeUp(String amount) {
    return '$amount omhoog';
  }

  @override
  String costChangeDown(String amount) {
    return '$amount omlaag';
  }

  @override
  String costPoints(String count) {
    return '$count ptn';
  }

  @override
  String get costOther => 'Overig';

  @override
  String get costNotLabelled => 'Zonder label';

  @override
  String get costNotLabelledHelp =>
      'Deze kosten zijn vastgelegd zonder label voor deze groepering en kunnen niet verder worden opgesplitst. Ze tellen wel mee in het totaal.';

  @override
  String get costGroupService => 'Dienst';

  @override
  String get costGroupKey => 'Sleutel';

  @override
  String get costGroupApp => 'Apps & MCP';

  @override
  String get costGroupFeature => 'Functie';

  @override
  String get costGroupModel => 'Model';

  @override
  String get costGroupWorkspace => 'Werkruimte';

  @override
  String get costGroupBy => 'Groeperen op';

  @override
  String get costFilters => 'Filters';

  @override
  String get costNoFilters =>
      'Geen. Open een rij en kies In tabel tonen om het overzicht te beperken.';

  @override
  String costFilterChip(String group, String value) {
    return '$group: $value';
  }

  @override
  String costRemoveFilter(String name) {
    return 'Filter $name verwijderen';
  }

  @override
  String get costIncludeFixed => 'Vaste rekeningen meerekenen';

  @override
  String get costIncludeFixedHelp =>
      'Voegt abonnementen en verlengingen toe aan Uitgegeven, gelijkmatig verdeeld over de dagen die ze dekken.';

  @override
  String get costOptions => 'Periode en filters';

  @override
  String get costPeriod => 'Periode';

  @override
  String costPeriodDays(int days) {
    return '$days dagen';
  }

  @override
  String get costPeriodCustom => 'Aangepast';

  @override
  String costLastDays(int days) {
    return 'Laatste $days dagen';
  }

  @override
  String get costChangeDates => 'Datums wijzigen';

  @override
  String get costDone => 'Klaar';

  @override
  String get costDaysUtc => 'Dagen zijn in UTC.';

  @override
  String get costDailySpend => 'Dagelijkse uitgaven';

  @override
  String costStackedBy(String group) {
    return 'Gestapeld op $group: de grootste eerst, daarna Overig.';
  }

  @override
  String costChartSemantics(
    int days,
    String total,
    String peakDay,
    String peakAmount,
  ) {
    return 'Grafiek dagelijkse uitgaven, $days dagen, $total in totaal. De hoogste dag was $peakDay met $peakAmount.';
  }

  @override
  String costChartSemanticsEmpty(int days) {
    return 'Grafiek dagelijkse uitgaven, $days dagen, niets uitgegeven.';
  }

  @override
  String get costSourceMetered => 'Gemeten';

  @override
  String get costSourceCounted => 'Geteld';

  @override
  String get costSourceFixed => 'Vast';

  @override
  String get costSourceEstimated => 'Geschat';

  @override
  String get costSourceMeteredHelp =>
      'Echte kosten die voor elke aanroep zijn vastgelegd.';

  @override
  String get costSourceCountedHelp =>
      'De eigen telling van deze server keer een stuksprijs.';

  @override
  String get costSourceFixedHelp =>
      'Een rekening die gelijkmatig wordt verdeeld over de dagen die hij dekt.';

  @override
  String get costSourceEstimatedHelp =>
      'Berekend op basis van tekstlengte. De echte kosten zijn minstens dit bedrag.';

  @override
  String get costEstimated => 'geschat';

  @override
  String get costColShare => 'Aandeel';

  @override
  String get costColChange => 'Verschil';

  @override
  String get costColCalls => 'Aanroepen';

  @override
  String get costColSource => 'Bron';

  @override
  String get costColFailed => 'Mislukt';

  @override
  String get costColFees => 'Leverancierskosten';

  @override
  String get costColTokens => 'Tokenkosten';

  @override
  String get costTokenCost => 'Tokenkosten';

  @override
  String get costFailureRate => 'Foutpercentage';

  @override
  String costSortBy(String column) {
    return 'Sorteren op $column';
  }

  @override
  String costSortedAscending(String column) {
    return '$column, gesorteerd van laag naar hoog';
  }

  @override
  String costSortedDescending(String column) {
    return '$column, gesorteerd van hoog naar laag';
  }

  @override
  String get costOpenRowHint => 'Opent de details';

  @override
  String costSpokenSpent(String amount) {
    return 'uitgegeven $amount';
  }

  @override
  String costSpokenFees(String amount) {
    return 'leverancierskosten $amount';
  }

  @override
  String costSpokenShare(String share) {
    return '$share van het totaal';
  }

  @override
  String costSpokenCalls(String count) {
    return '$count aanroepen';
  }

  @override
  String costSpokenFailed(String rate) {
    return '$rate mislukt';
  }

  @override
  String costSpokenTokens(String amount) {
    return 'geschatte tokenkosten $amount';
  }

  @override
  String costSpokenCharged(String amount) {
    return 'berekend $amount';
  }

  @override
  String costCallsCount(String count) {
    return '$count aanroepen';
  }

  @override
  String costFailedShare(String rate) {
    return '$rate mislukt';
  }

  @override
  String costTokensEstimated(String amount) {
    return '$amount tokens, geschat';
  }

  @override
  String get costOpenBilling => 'Factureringspagina openen';

  @override
  String get costByDay => 'Per dag';

  @override
  String get costSplitBy => 'Opsplitsen op';

  @override
  String get costShowInTable => 'In tabel tonen';

  @override
  String costShowInTableHelp(String name, String group) {
    return 'Beperkt de tabel tot $name en groepeert op $group.';
  }

  @override
  String get costNothingRecorded => 'Niets vastgelegd in deze periode.';

  @override
  String costLastUsed(String when) {
    return 'laatst gebruikt: $when';
  }

  @override
  String costMoreRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En nog $count. Toon ze in de tabel.',
      one: 'En nog 1. Toon deze in de tabel.',
    );
    return '$_temp0';
  }

  @override
  String get costKeyPurpose => 'Waarvoor het dient';

  @override
  String get costKeyService => 'Dienst';

  @override
  String get costKeySetting => 'Instelling';

  @override
  String get costKeySetIn => 'Waar het is ingesteld';

  @override
  String get costKeyVault => 'Kluisitem';

  @override
  String get costKeyStatus => 'Status';

  @override
  String get costKeyConfigured => 'Ingesteld';

  @override
  String get costKeyNotConfigured => 'Niet ingesteld';

  @override
  String get costKeyLastUsed => 'Laatst gebruikt';

  @override
  String get costKeyNotUsed => 'Niet in deze periode';

  @override
  String get costKeyCap => 'Uitgavenlimiet';

  @override
  String costKeyCapLeft(String left, String cap) {
    return '$left over van $cap';
  }

  @override
  String costKeyCapUsed(String share) {
    return '$share van de limiet gebruikt';
  }

  @override
  String get costKeyNoCap => 'Geen';

  @override
  String costEmptyDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Er is in deze $days dagen niets uitgegeven',
      one: 'Er is op deze dag niets uitgegeven',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyRange => 'Er is in deze dagen niets uitgegeven';

  @override
  String get costEmptyFiltered =>
      'Niets uitgegeven wat overeenkomt met deze filters';

  @override
  String get costEmptyGroup => 'Niets om weer te geven voor deze groepering';

  @override
  String get costAppsNote =>
      'Apps en MCP-servers: Uitgegeven is wat de leverancier in rekening bracht. Tokenkosten zijn een schatting van wat de resultaten aan modeltokens kostten, en zitten al in de modeluitgaven.';

  @override
  String costFixedLeftOut(String amount) {
    return '$amount aan vaste rekeningen voor deze periode is weggelaten. Schakel Vaste rekeningen meerekenen in om het toe te voegen.';
  }

  @override
  String costOwnKeys(String amount) {
    return 'Werkruimtes hebben $amount betaald met hun eigen sleutels. Dat is geen geld van deze server en is daarom weggelaten.';
  }

  @override
  String get costOlderServerTitle => 'Deze server heeft een update nodig';

  @override
  String get costOlderServer =>
      'Kosten per dienst, sleutel en app komen met een nieuwere serverversie. Werk de server bij en controleer het daarna opnieuw.';

  @override
  String get costCheckAgain => 'Opnieuw controleren';

  @override
  String get costSpendCardTitle => 'Uitgaven, laatste 30 dagen';

  @override
  String get costSpendCardOpen => 'Kosten';

  @override
  String get costSpendCardHint => 'Opent het tabblad Kosten';

  @override
  String costSpendCardSemantics(String spent, String charged, String margin) {
    return 'Uitgaven in de laatste 30 dagen: $spent uitgegeven, $charged berekend, $margin marge';
  }

  @override
  String get costSort => 'Sorteren op';

  @override
  String get costSortName => 'Naam';

  @override
  String get costByWorkspace => 'Per werkruimte';

  @override
  String get costTopTools => 'Meestgebruikte tools';

  @override
  String get costToolList => 'Toollijst die naar het model wordt gestuurd';

  @override
  String costMoreTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En nog $count tools.',
      one: 'En nog 1 tool.',
    );
    return '$_temp0';
  }

  @override
  String get telegramUseCasama => 'Telegram-bot van Casama gebruiken';

  @override
  String telegramUseCasamaHelp(String bot) {
    return 'Praat met $bot in Telegram. Eén tik, niets in te stellen.';
  }

  @override
  String get telegramOtherWorkspace =>
      'Je Telegram is gekoppeld in een andere werkruimte. Door hier te koppelen wordt hij verplaatst.';

  @override
  String telegramLinkedTitle(String name) {
    return 'Telegram: $name';
  }

  @override
  String telegramGoesTo(String bot) {
    return 'Je berichten daar gaan naar $bot.';
  }

  @override
  String telegramGoesElsewhere(String other, String bot) {
    return 'Je berichten daar gaan naar $other. Tik om ze naar $bot te sturen.';
  }

  @override
  String telegramNowGoesTo(String bot) {
    return 'Telegram-berichten gaan nu naar $bot.';
  }

  @override
  String get telegramFinish => 'Afronden in Telegram';

  @override
  String get telegramFinishHelp =>
      'Druk op Start in Telegram. Doe dit alleen met je eigen Telegram-account. Dit wordt bijgewerkt zodra je gekoppeld bent.';

  @override
  String get telegramOpenAgain => 'Telegram opnieuw openen';

  @override
  String get telegramConnected => 'Telegram is gekoppeld';

  @override
  String telegramConnectedHelp(String name) {
    return 'Gekoppeld als $name. Stuur de bot op elk moment een bericht in Telegram; de chat verschijnt ook hier bij Algemeen.';
  }

  @override
  String get telegramConnectedHelpPlain =>
      'Stuur de bot op elk moment een bericht in Telegram; de chat verschijnt ook hier bij Algemeen.';

  @override
  String get telegramConnect => 'Telegram koppelen';

  @override
  String get telegramDisconnect => 'Telegram ontkoppelen';

  @override
  String get telegramDisconnectConfirm => 'Telegram ontkoppelen?';

  @override
  String get telegramDisconnectHelp =>
      'Je bots stoppen met antwoorden in Telegram. Je chatgeschiedenis blijft hier staan.';

  @override
  String get telegramPickBot => 'Telegram-berichten gaan naar';

  @override
  String get telegramNeedsBot =>
      'Maak eerst een bot en koppel daarna Telegram.';

  @override
  String get telegramNotOffered =>
      'Deze server heeft geen eigen Telegram-bot. Je kunt je eigen bot koppelen via Chatapps van een bot.';

  @override
  String get chatAppsSettingsHelp =>
      'Praat met je bots vanuit de chatapps die je al gebruikt. Berichten komen binnen in je chat Algemeen, zodat je hier verder kunt gaan.';

  @override
  String get chatAppsPerBot =>
      'E-mail en je eigen bots stel je per bot in: open een bot en ga dan naar Chatapps.';

  @override
  String get chatAppsRowHelp => 'Telegram, Discord, Slack en meer';

  @override
  String get chatAppsSlackHelp =>
      'Slack wordt per Slack-werkruimte toegevoegd voor één bot. Kies de bot en tik op Toevoegen aan Slack.';

  @override
  String get chatAppsSlackPickBot => 'Slack toevoegen voor';

  @override
  String get slackAnyoneInWorkspace => 'Iedereen in deze Slack-werkruimte';

  @override
  String get slackAnyoneInWorkspaceHelp =>
      'Iedereen in de werkruimte kan met de bot praten, niet alleen de genoemde mensen. Voor goedkeuringen is nog steeds iemand uit de lijst nodig.';

  @override
  String get discordUseCasama => 'Discord-bot van Casama gebruiken';

  @override
  String discordUseCasamaHelp(String bot) {
    return 'Praat met $bot in Discord. Log één keer in met Discord en stuur daarna een bericht naar de bot of gebruik /ask waar je maar wilt.';
  }

  @override
  String get discordOtherWorkspace =>
      'Je Discord is gekoppeld in een andere werkruimte. Door hier te koppelen wordt hij verplaatst.';

  @override
  String discordLinkedTitle(String name) {
    return 'Discord: $name';
  }

  @override
  String discordNowGoesTo(String bot) {
    return 'Discord-berichten gaan nu naar $bot.';
  }

  @override
  String get discordFinish => 'Afronden in Discord';

  @override
  String get discordFinishHelp =>
      'Log in met Discord in je browser en geef Casama toegang. Doe dit alleen met je eigen Discord-account. Dit wordt bijgewerkt zodra je gekoppeld bent.';

  @override
  String get discordOpenAgain => 'Discord-login opnieuw openen';

  @override
  String get discordConnected => 'Discord is gekoppeld';

  @override
  String discordConnectedHelp(String name) {
    return 'Gekoppeld als $name. Stuur de Casama-bot een bericht in Discord of gebruik /ask waar je maar wilt; de chat verschijnt ook hier bij Algemeen.';
  }

  @override
  String get discordConnectedHelpPlain =>
      'Stuur de Casama-bot een bericht in Discord of gebruik /ask waar je maar wilt; de chat verschijnt ook hier bij Algemeen.';

  @override
  String get discordConnect => 'Discord koppelen';

  @override
  String get discordDisconnect => 'Discord ontkoppelen';

  @override
  String get discordDisconnectConfirm => 'Discord ontkoppelen?';

  @override
  String get discordDisconnectHelp =>
      'Je bots stoppen met antwoorden in Discord. Je chatgeschiedenis blijft hier staan.';

  @override
  String get discordPickBot => 'Discord-berichten gaan naar';

  @override
  String get discordNeedsBot => 'Maak eerst een bot en koppel daarna Discord.';

  @override
  String get discordNotOffered =>
      'Deze server heeft geen eigen Discord-app. Je kunt je eigen Discord-app koppelen via Chatapps van een bot.';

  @override
  String get inactiveAccountsNote =>
      'Als je stopt met Casama: na 30 dagen pauzeren je routines en melders totdat je terug bent. Na 6 maanden worden de opgeslagen bestanden van je computers verwijderd, en na 12 maanden (24 als je ooit hebt betaald) je account. We mailen je voordat er iets wordt verwijderd. Accounts met een betaald abonnement worden nooit geraakt.';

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
  String get inactivityModeOff => 'Uit';

  @override
  String get inactivityModeReport => 'Rapport';

  @override
  String get inactivityModeOn => 'Aan';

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
    return 'actief: $when';
  }

  @override
  String get inactivityStateResting => 'In ruststand';

  @override
  String get inactivityStateFilesSoon =>
      'Bestanden worden binnenkort verwijderd';

  @override
  String get inactivityStateRemovalSoon => 'Wordt binnenkort verwijderd';

  @override
  String get inactivityStateRemoving => 'Wordt verwijderd';

  @override
  String get inactivityKept => 'Bewaard';

  @override
  String get keepAccount => 'Dit account bewaren';

  @override
  String get keepAccountHelp =>
      'Wordt nooit in ruststand gezet of verwijderd wegens inactiviteit';

  @override
  String get computerFilesRemoved => 'Opgeslagen bestanden verwijderd';

  @override
  String computerFilesRemovedHelp(String date) {
    return 'Deze computer is 6 maanden niet gebruikt, dus de opgeslagen bestanden zijn op $date verwijderd. Hij begint opnieuw.';
  }

  @override
  String get downloadSavedFiles => 'Opgeslagen bestanden downloaden';

  @override
  String get downloadSavedFilesHelp =>
      'Een .tar.gz van de thuismap, zonder hem wakker te maken';

  @override
  String get liveActivity => 'Live-activiteit';

  @override
  String get liveRowHelp =>
      'Wachtlijst, aanmeldingen en downloads terwijl ze gebeuren';

  @override
  String get liveRefresh => 'Vernieuwen';

  @override
  String get liveTabActivity => 'Activiteit';

  @override
  String get liveTabAlerts => 'Meldingen';

  @override
  String get liveGroupAll => 'Alles';

  @override
  String get liveGroupWaitlist => 'Wachtlijst';

  @override
  String get liveGroupAccounts => 'Accounts';

  @override
  String get liveGroupMoney => 'Geld';

  @override
  String get liveGroupWebsite => 'Website';

  @override
  String get liveGroupGrowth => 'Groei';

  @override
  String get liveGroupSupport => 'Support';

  @override
  String get liveKindWaitlistJoined => 'Op wachtlijst gezet';

  @override
  String get liveKindWaitlistAdmitted => 'Van wachtlijst toegelaten';

  @override
  String get liveKindSignup => 'Nieuw account';

  @override
  String get liveKindSignupRefused => 'Aanmelding geweigerd';

  @override
  String get liveKindFirstChat => 'Eerste chat';

  @override
  String get liveKindMilestone =>
      'Andere eerste keren (bot, computer, gesprek, routine)';

  @override
  String get liveKindSubscription => 'Nieuw abonnement';

  @override
  String get liveKindSubscriptionEnded => 'Abonnement beëindigd';

  @override
  String get liveKindPurchase => 'Credits gekocht';

  @override
  String get liveKindSupportTicket => 'Supportticket';

  @override
  String get liveKindFeedback => 'Feedback';

  @override
  String get liveKindAccountDeleted => 'Account verwijderd';

  @override
  String get liveKindDownloadClick => 'Downloadklik';

  @override
  String get liveKindQrOpen => 'Download-QR-code geopend';

  @override
  String get liveKindStartClick => 'Gratis starten aangeklikt';

  @override
  String get liveKindInviteOpen => 'Uitnodigingslink geopend';

  @override
  String get liveNow => 'nu';

  @override
  String liveMinutesAgo(int minutes) {
    return '$minutes min.';
  }

  @override
  String liveHoursAgo(int hours) {
    return '$hours u.';
  }

  @override
  String get liveTestSent => 'Testmelding naar je apparaten gestuurd';

  @override
  String get liveTodayWaitlist => 'Vandaag aangemeld';

  @override
  String get liveTodaySignups => 'Accounts vandaag';

  @override
  String get liveTodayDownloads => 'Downloads vandaag';

  @override
  String get liveTodayMoney => 'Geld vandaag';

  @override
  String get liveRetry => 'Opnieuw proberen';

  @override
  String get liveEmpty =>
      'Nog niets. Nieuwe activiteit verschijnt hier binnen enkele seconden.';

  @override
  String get liveOlder => 'Oudere tonen';

  @override
  String get liveAlertsHelp =>
      'Kies wat er naar je telefoons, Macs en browsers wordt gepusht. Als er veel tegelijk gebeurt, krijg je één overzicht in plaats van voor elk iets aparts.';

  @override
  String get livePauseAll => 'Alle meldingen pauzeren';

  @override
  String get livePauseAllHelp => 'Activiteit blijft hier wel zichtbaar';

  @override
  String get liveSendTest => 'Testmelding sturen';

  @override
  String get liveSendTestHelp =>
      'Controleer of meldingen dit apparaat bereiken';

  @override
  String get liveAlertsFooter =>
      'Meldingen wachten tijdens je stille uren (Instellingen → Meldingen) en komen daarna als één overzicht binnen. Sta in een browser meldingen voor deze site toe om ze daar te krijgen.';

  @override
  String get liveStatusOn => 'Live: werkt elke paar seconden bij';

  @override
  String get liveStatusPaused => 'Live. Meldingen zijn gepauzeerd';

  @override
  String get liveGroupApp => 'App';

  @override
  String get liveKindAppFirstOpen => 'App voor het eerst geopend';

  @override
  String get liveKindAppReinstall => 'App opnieuw geïnstalleerd';

  @override
  String get liveKindSigninStarted => 'Begonnen met inloggen';

  @override
  String get liveKindTrialStarted => 'Proefperiode gestart';

  @override
  String get liveKindRenewal => 'Abonnement verlengd';

  @override
  String get liveKindRefund => 'Terugbetaling';

  @override
  String get liveKindDisputeOpened => 'Geschil geopend';

  @override
  String get liveKindPlanCancelFailed => 'Abonnement niet opgezegd';

  @override
  String get liveKindStoreReview => 'Winkelbeoordeling';

  @override
  String get liveKindStoreCrashes => 'Winkel-crashrapporten';

  @override
  String get liveKindDay2Return => 'Terug op dag 2';

  @override
  String get liveKindWeek1Return => 'Terug in week 1';

  @override
  String get liveKindDeviceGone => 'App waarschijnlijk verwijderd';

  @override
  String get liveKindPartnerInterest => 'Maker geïnteresseerd in Partners';

  @override
  String get liveKindCreatorOpen => 'Link van maker geopend';

  @override
  String get liveKindPartnerClaimed => 'Creatorcode gebruikt';

  @override
  String get liveKindGiftOpen => 'Cadeaulink geopend';

  @override
  String get liveKindCompRedeemed => 'Cadeau-abonnement ingewisseld';

  @override
  String get liveKindReferralRewarded => 'Uitnodiging verzilverd';

  @override
  String get liveKindNewsletterConfirmed => 'Aanmelding nieuwsbrief';

  @override
  String get liveKindTestimonialSubmitted => 'Ervaring ter beoordeling';

  @override
  String get liveKindMultiAccountCluster => 'Meerdere accounts op één apparaat';

  @override
  String get liveKindAbuseAutoAction => 'Extra accounts tegengehouden';

  @override
  String get liveDailyDigest => 'Ochtendoverzicht';

  @override
  String get liveDailyDigestHelp =>
      'De funnel en downloads van gisteren, om 9 uur in jouw tijdzone';

  @override
  String get liveFunnelClicks => 'Klikken';

  @override
  String get liveFunnelOpens => 'Eerste openingen';

  @override
  String get liveFunnelSignups => 'Accounts';

  @override
  String get liveFunnelChats => 'Eerste chats';

  @override
  String get liveFunnelPaying => 'Betaald';

  @override
  String liveFunnelRate(String label, int percent) {
    return '$label · $percent%';
  }

  @override
  String get liveByPerson => 'Per persoon';

  @override
  String get liveSearch => 'Zoek e-mail, land, bron';

  @override
  String get liveNoMatches => 'Niets komt overeen met die zoekopdracht';

  @override
  String liveSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stappen',
      one: '1 stap',
    );
    return '$_temp0';
  }

  @override
  String get liveLikely => 'waarschijnlijk';

  @override
  String get liveStepClick => 'Op download geklikt';

  @override
  String get liveStepOpen => 'App geopend';

  @override
  String get liveStepSignup => 'Account aangemaakt';

  @override
  String get liveStepChat => 'Eerste chat';

  @override
  String get liveStepPaying => 'Betalend';

  @override
  String get liveJourneyTitle => 'Wat er gebeurde';

  @override
  String get liveJourneyVisitor => 'Bezoeker';

  @override
  String get liveJourneyWho => 'Wie';

  @override
  String get liveJourneyFrom => 'Waar vandaan';

  @override
  String get liveJourneyDevice => 'Apparaat';

  @override
  String get liveJourneyTimeline => 'Tijdlijn';

  @override
  String get liveJourneyNow => 'Nu';

  @override
  String get liveJourneySource => 'Bron';

  @override
  String get liveJourneyCampaign => 'Campagne';

  @override
  String get liveJourneyLanding => 'Eerste pagina';

  @override
  String get liveJourneyClickedFrom => 'Geklikt op';

  @override
  String get liveJourneyPlatform => 'Platform';

  @override
  String get liveJourneyStore => 'Vanaf';

  @override
  String get liveJourneyVersion => 'Versie';

  @override
  String get liveJourneyCountry => 'Land';

  @override
  String get liveJourneyLikelyHelp =>
      'Gekoppeld aan een websiteklik op basis van apparaat, land en tijd, niet via een link. Zie het als een goede schatting.';

  @override
  String get liveJourneyPlan => 'Abonnement';

  @override
  String get liveJourneyMessages => 'Verzonden berichten';

  @override
  String get liveJourneyBots => 'Bots';

  @override
  String get liveJourneyDevices => 'Ingelogd op';

  @override
  String get liveJourneyLastActive => 'Laatst actief';

  @override
  String get liveJourneyJoined => 'Account aangemaakt';

  @override
  String liveJourneyAfter(String gap) {
    return '$gap later';
  }

  @override
  String get liveJourneyNone => 'Er is nog niets meer over bekend.';

  @override
  String get liveJourneyCopyEmail => 'E-mail kopiëren';

  @override
  String get liveJourneyCopied => 'E-mail gekopieerd';

  @override
  String get liveJourneyOpenAdmin => 'Openen in Beheer';

  @override
  String get liveJourneyFullProfile => 'Volledig profiel en gebruik';

  @override
  String get liveJourneyGone =>
      'Dit is ouder dan 30 dagen, dus de details zijn weg.';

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
  String get planChangeTitle => 'Abonnementswijziging bevestigen';

  @override
  String planChangeSwitchTo(String plan) {
    return 'Overstappen op $plan';
  }

  @override
  String get planChangeChargedNow => 'Nu in rekening gebracht';

  @override
  String planChangeTaxIncluded(String tax) {
    return 'Inclusief $tax belasting';
  }

  @override
  String get planChangeCredit => 'Verrekening voor ongebruikte tijd';

  @override
  String planChangeThen(String amount, String period) {
    return 'Daarna $amount / $period (exclusief belasting)';
  }

  @override
  String planChangeNextBilling(String date) {
    return 'Volgende facturering op $date';
  }

  @override
  String get planChangeConfirmAndPay => 'Bevestigen en betalen';

  @override
  String get planChangeHaveCode => 'Heb je een code?';

  @override
  String get planChangeCodeLabel => 'Kortingscode';

  @override
  String get planChangeCodeHint => 'Voer code in';

  @override
  String get planChangeApply => 'Toepassen';

  @override
  String get planChangeRemove => 'Verwijderen';

  @override
  String get planChangeDiscountApplied => 'Korting toegepast';

  @override
  String planChangePercentEveryRenewal(String percent) {
    return '$percent% korting bij elke verlenging';
  }

  @override
  String planChangePercentForRenewals(String percent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$percent% korting bij $count verlengingen',
      one: '$percent% korting bij 1 verlenging',
    );
    return '$_temp0';
  }

  @override
  String planChangeAmountEveryRenewal(String amount) {
    return '$amount korting bij elke verlenging';
  }

  @override
  String planChangeAmountForRenewals(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$amount korting bij $count verlengingen',
      one: '$amount korting bij 1 verlenging',
    );
    return '$_temp0';
  }

  @override
  String planChangePercentUntilPlanChange(String percent) {
    return '$percent% korting bij elke verlenging; stopt als je weer van abonnement wisselt';
  }

  @override
  String planChangeAmountUntilPlanChange(String amount) {
    return '$amount korting bij elke verlenging; stopt als je weer van abonnement wisselt';
  }

  @override
  String get planChangeInvalidCode =>
      'Die code kan niet voor dit abonnement worden gebruikt.';

  @override
  String get planChangeCodeCostsMore =>
      'Deze code zou je huidige korting vervangen en duurder uitvallen.';

  @override
  String get planChangeCodeEndsLasting =>
      'Deze code zou je huidige doorlopende korting beëindigen.';

  @override
  String get planChangeCodeNotBetter =>
      'Je hebt al een gelijke of betere korting.';

  @override
  String planChangeReplacesPercent(String percent) {
    return 'Vervangt je huidige korting van $percent%';
  }

  @override
  String get planChangeReplacesDiscount => 'Vervangt je huidige korting';

  @override
  String get planChangePriceMoved =>
      'Het totaalbedrag is gewijzigd sinds je dit opende. Controleer het bijgewerkte bedrag en bevestig opnieuw.';

  @override
  String get planChangePeriodWeek => 'week';

  @override
  String get planChangePeriodMonth => 'maand';

  @override
  String get planChangePeriodYear => 'jaar';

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
      'Maak je video’s, berichten of een nieuwsbrief?';

  @override
  String get partnerProgramSubtitle =>
      'Verdien een jaar lang 30% van wat de mensen betalen die jij aanbrengt';

  @override
  String get partnerYourCode => 'Je creatorcode';

  @override
  String get partnerPaused => 'Gepauzeerd';

  @override
  String get partnerPortal => 'Inkomsten en uitbetalingen';

  @override
  String partnerShareText(String link, String code) {
    return 'Probeer Casama, AI-collega’s die voor je werken. Gebruik mijn code $code wanneer je je aanmeldt: $link';
  }

  @override
  String partnerSentBy(String name) {
    return '$name heeft je naar Casama verwezen.';
  }

  @override
  String get partnerClaimed => 'Creatorcode toegevoegd. Welkom bij Casama!';

  @override
  String partnerClaimedFrom(String name) {
    return 'Bedankt dat je $name steunt. Welkom bij Casama!';
  }

  @override
  String get partnerErrNotFound =>
      'Die creatorcode bestaat niet. Controleer hem en probeer het opnieuw.';

  @override
  String get partnerErrOwnCode =>
      'Dat is je eigen code. Deel hem in plaats daarvan met je publiek.';

  @override
  String get partnerErrWindowClosed =>
      'Creatorcodes kunnen alleen in de eerste dagen na aanmelding worden ingevuld.';

  @override
  String get partnerErrAlreadyPaying =>
      'Creatorcodes zijn voor nieuwe accounts, vóór de eerste betaling.';

  @override
  String get partnerErrAlready => 'Je hebt al een creatorcode ingevuld.';

  @override
  String get partnerErrReferred =>
      'Je hebt je aangemeld met een uitnodiging van een vriend, dus er kan geen creatorcode worden toegevoegd.';

  @override
  String get partnerErrOff =>
      'Creatorcodes zijn niet beschikbaar op deze server.';

  @override
  String get referralHaveCodeAny => 'Heb je een code?';

  @override
  String get referralCodeHintAny => 'Code van een vriend of maker';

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
  String get testimonialStateLive => 'Live';

  @override
  String get testimonialStateDraft => 'Concept';

  @override
  String get testimonialStateHidden => 'Verborgen';

  @override
  String get testimonialStateWithdrawn => 'Ingetrokken';

  @override
  String get testimonialPlaceSiteHome => 'casama.ai startpagina';

  @override
  String get testimonialPlaceSitePricing => 'casama.ai prijzen';

  @override
  String get testimonialPlaceAppPaywall => 'App-abonnementen';

  @override
  String get testimonialPlaceAppSignin => 'Inloggen in app';

  @override
  String get testimonialSourceEmail => 'E-mail';

  @override
  String get testimonialSourceInApp => 'In de app';

  @override
  String get testimonialSourceOther => 'Overig';

  @override
  String testimonialStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sterren',
      one: '1 ster',
    );
    return '$_temp0';
  }

  @override
  String get testimonialsLabel => 'Wat mensen over Casama zeggen';

  @override
  String get testimonialAskTitle => 'Bevalt Casama?';

  @override
  String get testimonialAskSubtitle => 'Vertel het ons in één zin.';

  @override
  String get testimonialAskHint => 'Wat vind je er goed aan?';

  @override
  String testimonialAskConsent(String name) {
    return 'Casama mag dit citeren op casama.ai en in de app als $name';
  }

  @override
  String get testimonialAskConsentAnonymous =>
      'Casama mag dit citeren op casama.ai en in de app als Casama-gebruiker';

  @override
  String get testimonialAskSend => 'Versturen';

  @override
  String get testimonialAskNotNow => 'Niet nu';

  @override
  String get testimonialAskThanks => 'Bedankt! We lezen elke reactie.';

  @override
  String get communityTitle => 'Community';

  @override
  String get communitySentence =>
      'Casama is open source. Als je er iets aan hebt, helpt een ster op GitHub anderen om het te vinden.';

  @override
  String get communityStarOnGitHub => 'Ster op GitHub';

  @override
  String get communityDiscord => 'Discord';

  @override
  String get communityDiscordHelp =>
      'Chat met het team en andere mensen die Casama gebruiken';

  @override
  String get starAskTitle => 'Casama op GitHub';

  @override
  String get starAskNotNow => 'Niet nu';

  @override
  String get starAskHeadline => 'Casama is open source';

  @override
  String get starAskBody =>
      'Elke regel van de apps staat op GitHub voor iedereen om te lezen. Als je iets aan Casama hebt, helpt een ster daar anderen om het te vinden.';

  @override
  String get starAskRepoLine => 'De apps, SDK’s, CLI en MCP-server';

  @override
  String get starAskFootnote =>
      'Opent GitHub. Een ster geven vereist een gratis GitHub-account.';

  @override
  String get cloudSignInTitle => 'Log in met je Casama-account';

  @override
  String get cloudSignInBody =>
      'De gratis Persoonlijke licentie komt uit je Casama-account. Alleen de licentie gaat naar deze server; je chats blijven hier.';

  @override
  String get cloudSignInEmail => 'E-mail';

  @override
  String get cloudSignInSendCode => 'Code sturen';

  @override
  String get cloudSignInCode => 'Code uit de e-mail';

  @override
  String get cloudSignInVerify => 'Inloggen';

  @override
  String cloudSignInCodeSent(String email) {
    return 'We hebben een code naar $email gestuurd. Vul hem hier in.';
  }

  @override
  String get licenseSetupTitle => 'Haal je gratis Persoonlijke licentie op';

  @override
  String get licenseSetupBody =>
      'Deze server heeft een licentie nodig voordat bots kunnen draaien. Persoonlijk gebruik is gratis voor één persoon: log in met je Casama-account en de licentie verlengt zichzelf elke 30 dagen online.';

  @override
  String get licensePersonalButton => 'Gratis Persoonlijke licentie ophalen';

  @override
  String get licensePersonalNote =>
      'Persoonlijk: één persoon, voor persoonlijk gebruik, op je eigen computer of server.';

  @override
  String get licenseBusinessTitle => 'Of vul een zakelijke sleutel in';

  @override
  String get licenseBusinessHint => 'Plak je licentiesleutel';

  @override
  String get licenseBusinessSave => 'Deze sleutel gebruiken';

  @override
  String licenseBusinessPrices(
    String monthlyPrice,
    String yearlyMonthlyPrice,
    String email,
  ) {
    return 'Gebruik je Casama op het werk of met een team? Zakelijk kost $monthlyPrice per actieve gebruiker per maand ($yearlyMonthlyPrice bij jaarlijkse betaling). Schrijf naar $email.';
  }

  @override
  String get licenseActivated => 'Licentie actief. Je bots kunnen draaien.';

  @override
  String get licenseOtherServer => 'Andere server gebruiken';

  @override
  String get licenseRenew => 'Verlengen';

  @override
  String get licenseRenewTitle => 'Licentie van deze server verlengen';

  @override
  String licenseGraceBanner(String date) {
    return 'De licentie van deze server is afgelopen. Bots blijven werken tot $date; verleng vóór die datum.';
  }

  @override
  String get licenseGraceBannerSoon =>
      'De licentie van deze server is afgelopen. Verleng de licentie snel, zodat bots blijven draaien.';

  @override
  String get licenseExpiredBanner =>
      'De licentie van deze server is verlopen, dus nieuwe botuitvoeringen zijn gepauzeerd. Je gegevens zijn veilig: je kunt nog steeds inloggen, lezen en exporteren. Verleng om bots weer te starten.';

  @override
  String get licenseErrorRequired =>
      'Deze server heeft eerst een licentie nodig. Haal de gratis Persoonlijke licentie op of vul een zakelijke sleutel in.';

  @override
  String licenseErrorSeats(String email) {
    return 'Elke plek op de licentie van deze server is bezet. Voor meer mensen is een Zakelijke licentie nodig: schrijf naar $email.';
  }

  @override
  String get licenseErrorExpired =>
      'De licentie van deze server is verlopen, dus nieuwe botuitvoeringen zijn gepauzeerd. Je gegevens zijn veilig. Verleng de licentie om bots weer te starten.';

  @override
  String get licenseEditionPersonal => 'Persoonlijk';

  @override
  String get licenseEditionTrial => 'Proefperiode';

  @override
  String get licenseEditionBusiness => 'Zakelijk';

  @override
  String get licenseFeatureSso => 'SSO';

  @override
  String get licenseFeatureAuditExport => 'Auditexport';

  @override
  String get licenseFeatureAuditForwarding => 'Auditlog doorsturen';

  @override
  String get licenseFeatureRoles => 'Geavanceerde rollen';

  @override
  String get setupLicenseTitle => 'Gratis Persoonlijke licentie';

  @override
  String get setupLicenseBody =>
      'Log in met je Casama-account om de gratis Persoonlijke licentie voor deze server op te halen: één persoon, persoonlijk gebruik. Je kunt dit ook later doen.';

  @override
  String get setupLicenseSignIn => 'Inloggen met Casama';

  @override
  String get setupLicenseReady =>
      'De gratis Persoonlijke licentie wordt met je server meegeleverd.';

  @override
  String setupLicenseReadyFor(String email) {
    return 'Ingelogd als $email. De gratis Persoonlijke licentie wordt met je server meegeleverd.';
  }

  @override
  String get setupLicenseSkipped =>
      'Nog geen licentie. Je server vraagt erom wanneer hij start.';

  @override
  String setupLicenseFailed(String error) {
    return 'De Persoonlijke licentie kon niet worden aangemaakt ($error). Je server vraagt erom wanneer hij start.';
  }

  @override
  String get setupDockerMissingBodyWindows =>
      'De server van Casama draait in Docker Desktop, een gratis app die WSL 2 gebruikt om hem gescheiden te houden van de rest van je pc.';

  @override
  String get setupDockerStep1Windows =>
      'Voer het installatieprogramma uit dat wordt gedownload en laat “Use WSL 2” aanstaan.';

  @override
  String localUpdateAvailable(String version) {
    return 'Er staat een serverupdate klaar: $version';
  }

  @override
  String get localUpdateButton => 'Bijwerken';

  @override
  String get localUpdateLater => 'Later';

  @override
  String localUpdateTitle(String version) {
    return 'Je server bijwerken naar $version';
  }

  @override
  String get localUpdateBody =>
      'De database krijgt eerst een back-up. Als de nieuwe versie niet start, gaat je server terug naar de versie die hij nu heeft.';

  @override
  String localUpdateDone(String version) {
    return 'Bijgewerkt naar $version.';
  }

  @override
  String get localUpdateRolledBack =>
      'De nieuwe versie startte niet, dus je server is teruggezet naar de vorige versie. Er is niets verloren gegaan en er is een databaseback-up opgeslagen.';

  @override
  String localUpdateFailed(String detail) {
    return 'De update is mislukt: $detail';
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
  String get shCloudScreenTitle => 'Modellen van Casama Cloud';

  @override
  String get shCloudPitch =>
      'De modellen van Casama, zonder sleutels om te beheren. Betaald door een Casama Cloud-abonnement.';

  @override
  String get shCloudTurnOn => 'Aanzetten';

  @override
  String shCloudOnPaidBy(String workspace) {
    return 'Aan · betaald door $workspace';
  }

  @override
  String shCloudMemberState(String workspace) {
    return 'Casama Cloud, betaald door $workspace';
  }

  @override
  String get shCloudMemberOff =>
      'Staat uit. Alleen een beheerder van deze server kan het aanzetten.';

  @override
  String get shCloudManage => 'Beheren';

  @override
  String get shCloudSignInBody =>
      'Log in met je Casama-account om te kiezen wie er betaalt voor de modellen van Casama Cloud. Je bots, chats en geheugen blijven op deze server.';

  @override
  String shCloudSignedInAs(String email) {
    return 'Ingelogd bij Casama Cloud als $email';
  }

  @override
  String get shCloudOtherAccount => 'Ander account gebruiken';

  @override
  String get shCloudContinue => 'Doorgaan';

  @override
  String get shCloudPayerTitle => 'Wie betaalt?';

  @override
  String get shCloudPayerBody =>
      'Modellen van Casama Cloud worden betaald door een Casama Cloud-werkruimte die van jou is of die je beheert. Het abonnement, het inbegrepen gebruik en de daglimiet worden gedeeld met al het andere dat die werkruimte gebruikt.';

  @override
  String get shCloudPayerNone =>
      'Je beheert nog geen Casama Cloud-werkruimte. Maak er een aan om mee te betalen; die begint leeg.';

  @override
  String get shCloudCreateWorkspace => 'Aanmaken';

  @override
  String shCloudWorkspaceNamed(String name) {
    return 'Werkruimte van $name';
  }

  @override
  String get shCloudNoPlan => 'Nog geen abonnement';

  @override
  String shCloudCovered(String plan) {
    return 'Je $plan-abonnement dekt dit.';
  }

  @override
  String get shCloudPlanTitle => 'Kies een abonnement';

  @override
  String get shCloudPlanBody =>
      'Modellen van Casama Cloud zitten bij elk Casama Cloud-abonnement: hetzelfde inbegrepen gebruik, dezelfde daglimiet en dezelfde opwaarderingen als op Cloud. Geen aparte prijs voor zelf hosten.';

  @override
  String get shCloudTryFirst => 'Eerst proberen';

  @override
  String shCloudTryFirstBody(String amount) {
    return 'Gratis gebruik om te proberen: ongeveer $amount aan berichten, één keer per Casama-account. Je hoeft niets te kopen.';
  }

  @override
  String get shCloudTrialUsed =>
      'Het gratis proefgebruik van dit Casama-account is op. Kies een abonnement om door te gaan.';

  @override
  String get shCloudIntervalWeek => 'Wekelijks';

  @override
  String get shCloudIntervalMonth => 'Maandelijks';

  @override
  String get shCloudIntervalYear => 'Jaarlijks';

  @override
  String get shCloudWaitingForPlan =>
      'Rond de betaling af in je browser. Dit scherm gaat vanzelf verder zodra het abonnement binnen is.';

  @override
  String get shCloudWaitingTimedOut =>
      'Het abonnement is er nog niet. Het kan een paar minuten duren voordat een betaling zichtbaar is.';

  @override
  String get shCloudCheckAgain => 'Opnieuw controleren';

  @override
  String get shCloudGiftCode => 'Heb je een cadeaucode?';

  @override
  String get shCloudGiftCodeLabel => 'Cadeaucode';

  @override
  String get shCloudRedeem => 'Inwisselen';

  @override
  String get shCloudNoWayToBuy =>
      'Abonnementen kunnen in deze app niet worden gekocht. Koop er een op casama.ai met hetzelfde account en controleer hier daarna opnieuw.';

  @override
  String get shCloudPurchasePending =>
      'Je aankoop wacht op goedkeuring. Dit gaat verder zodra die is goedgekeurd.';

  @override
  String get shCloudPurchaseFailed =>
      'De aankoop is niet doorgegaan. Er is niets afgeschreven.';

  @override
  String get shCloudConnecting => 'Deze server koppelen aan Casama Cloud…';

  @override
  String get shCloudLoading => 'Laden…';

  @override
  String get shCloudReviewTitle => 'Controleren vóór het aanzetten';

  @override
  String get shCloudReviewPays => 'Wie betaalt';

  @override
  String shCloudReviewPaysLine(String plan, String workspace, String email) {
    return '$plan in $workspace ($email)';
  }

  @override
  String shCloudReviewTrialLine(String workspace, String email) {
    return 'Gratis gebruik om te proberen in $workspace ($email)';
  }

  @override
  String get shCloudReviewBots => 'Welke bots overschakelen';

  @override
  String get shCloudReviewAll => 'Alle bots';

  @override
  String get shCloudReviewNoKey => 'Alleen bots zonder werkende sleutel';

  @override
  String get shCloudReviewPick => 'Bots kiezen';

  @override
  String get shCloudReviewNoBots =>
      'Deze server heeft nog geen bots. Nieuwe bots kunnen Casama Cloud gebruiken.';

  @override
  String get shCloudReviewDefault => 'Nieuwe bots gebruiken ook Casama Cloud';

  @override
  String shCloudFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String shCloudToCloud(String model) {
    return '$model (Casama Cloud)';
  }

  @override
  String get shCloudCloudModel => 'Model van Casama Cloud';

  @override
  String get shCloudNoKeyYet => 'Geen werkende sleutel';

  @override
  String shCloudStepDown(String from) {
    return 'Antwoorden kunnen korter of minder zorgvuldig zijn dan met $from. Probeer eerst één bot.';
  }

  @override
  String get shCloudReviewJobs => 'Geheugen, afbeeldingen en spraak';

  @override
  String get shCloudJobMemory => 'Zoeken in geheugen';

  @override
  String get shCloudJobImages => 'Afbeeldingen';

  @override
  String get shCloudJobTts => 'Voorlezen';

  @override
  String get shCloudJobStt => 'Dicteren';

  @override
  String get shCloudJobOwnKey => 'Je eigen sleutel';

  @override
  String get shCloudJobMemoryOptIn =>
      'Casama Cloud ook voor geheugen gebruiken';

  @override
  String get shCloudJobMemoryOptInHelp =>
      'Het geheugen wordt op de achtergrond opnieuw geïndexeerd; zoeken blijft ondertussen werken.';

  @override
  String get shCloudJobLiveNote =>
      'Live spraak, telefoongesprekken en video blijven je eigen sleutels gebruiken.';

  @override
  String get shCloudWhatGoes => 'Wat naar Casama Cloud gaat';

  @override
  String get shCloudReviewPrivacy =>
      'Berichten aan het model lopen via Casama Cloud en worden niet opgeslagen. Het gebruik (model, tokens, kosten) verschijnt op je Cloud-factuur. Bots, chats, geheugen, bestanden en computers blijven op deze server.';

  @override
  String get shCloudWhatGoesLink => 'Wat deze server verstuurt';

  @override
  String get shCloudFallback =>
      'Als Casama Cloud op is of onbereikbaar is, gebruik dan mijn eigen sleutel';

  @override
  String get shCloudFallbackHelp =>
      'Elk antwoord via je eigen sleutel vermeldt dat.';

  @override
  String shCloudSeatsNote(int used, String plan, int seats) {
    final intl.NumberFormat usedNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String usedString = usedNumberFormat.format(used);
    final intl.NumberFormat seatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String seatsString = seatsNumberFormat.format(seats);

    return '$usedString mensen gebruiken deze server en het $plan-abonnement dekt $seatsString plekken. Elke extra persoon wordt gefactureerd tegen het tarief voor extra personen van Casama Cloud.';
  }

  @override
  String get shCloudApply => 'Casama Cloud aanzetten';

  @override
  String get shCloudPickOne =>
      'Kies minstens één bot, of laat nieuwe bots het gebruiken.';

  @override
  String get shCloudPolicyTitle => 'Wie het mag gebruiken';

  @override
  String get shCloudPolicyEveryone => 'Iedereen op deze server';

  @override
  String get shCloudPolicyChosen => 'Alleen gekozen mensen';

  @override
  String shCloudPolicyChosenCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensen gekozen',
      one: '1 persoon gekozen',
      zero: 'Nog niemand gekozen',
    );
    return '$_temp0';
  }

  @override
  String get shCloudDailyLimit => 'Daglimiet per persoon';

  @override
  String get shCloudNoLimit => 'Geen limiet';

  @override
  String shCloudDailyLimitValue(String amount) {
    return '$amount per dag';
  }

  @override
  String get shCloudPolicySaved => 'Opgeslagen';

  @override
  String get shCloudDoneTitle => 'Casama Cloud staat aan';

  @override
  String shCloudDoneBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bots gebruiken nu Casama Cloud.',
      one: '1 bot gebruikt nu Casama Cloud.',
      zero: 'Nieuwe bots gebruiken Casama Cloud.',
    );
    return '$_temp0 Het gebruik zie je in het scherm Gebruik van deze server en op je Cloud-factuur.';
  }

  @override
  String shCloudSayHi(String bot) {
    return 'Zeg hoi tegen $bot';
  }

  @override
  String get shCloudDone => 'Klaar';

  @override
  String get shCloudUsageTitle => 'Gebruik';

  @override
  String shCloudIncludedLeft(String amount) {
    return 'Nog $amount aan inbegrepen gebruik over deze maand';
  }

  @override
  String shCloudToday(String spend, String cap) {
    return 'Vandaag: $spend van $cap';
  }

  @override
  String shCloudTodayNoCap(String spend) {
    return 'Vandaag: $spend';
  }

  @override
  String shCloudCredits(String amount) {
    return '$amount aan credits';
  }

  @override
  String shCloudTrialLeft(String amount) {
    return 'Nog $amount gratis gebruik om te proberen over';
  }

  @override
  String get shCloudPriceNote =>
      'Tegen de prijs die Casama Cloud rekent. Dezelfde aanroepen staan op je Cloud-factuur onder de naam van deze server.';

  @override
  String shCloudYourToday(String spend, String limit) {
    return 'Jij vandaag: $spend van $limit';
  }

  @override
  String get shCloudWarnIncluded =>
      'Casama Cloud heeft 80% van het inbegrepen gebruik van deze maand gebruikt.';

  @override
  String get shCloudWarnDaily =>
      'Casama Cloud heeft 80% van de limiet van vandaag gebruikt.';

  @override
  String get shCloudTopUp => 'Opwaarderen';

  @override
  String get shCloudUseOwnKey => 'Mijn eigen sleutel gebruiken';

  @override
  String get shCloudStopOutOfCredits =>
      'Het gebruik van Casama Cloud voor deze maand is op.';

  @override
  String shCloudStopDailyCap(String time) {
    return 'De Casama Cloud-limiet van vandaag is op. De limiet wordt om $time gereset.';
  }

  @override
  String get shCloudStopDailyCapSoon =>
      'De Casama Cloud-limiet van vandaag is op. De limiet wordt morgen gereset.';

  @override
  String shCloudStopPlanRequired(String workspace) {
    return 'Casama Cloud heeft een abonnement nodig op $workspace.';
  }

  @override
  String shCloudStopPlanEnded(String workspace) {
    return 'Het Casama Cloud-abonnement op $workspace is afgelopen.';
  }

  @override
  String shCloudStopSeats(String workspace) {
    return 'Het abonnement op $workspace dekt niet iedereen die hier Casama Cloud gebruikt.';
  }

  @override
  String get shCloudStopMemberLimit =>
      'Je hebt de Casama Cloud-limiet van vandaag op deze server bereikt.';

  @override
  String get shCloudStopMemberNotAllowed =>
      'Je beheerder heeft Casama Cloud niet voor je aangezet.';

  @override
  String get shCloudStopDisconnected =>
      'Casama Cloud is losgekoppeld van deze server.';

  @override
  String get shCloudStopUnreachable =>
      'Casama Cloud is nu niet bereikbaar. Bezig met opnieuw proberen.';

  @override
  String get shCloudSeePlans => 'Abonnementen bekijken';

  @override
  String get shCloudRenew => 'Verlengen';

  @override
  String get shCloudAskAdmin => 'Een beheerder vragen';

  @override
  String get shCloudAskAdminBody =>
      'Alleen een beheerder van deze server kan Casama Cloud wijzigen. Vraag het aan een van hen; bots en routines gaan vanzelf door zodra het is opgelost.';

  @override
  String get shCloudReconnect => 'Opnieuw koppelen';

  @override
  String get shCloudFallbackActive =>
      'Ondertussen antwoordt je eigen sleutel, en elk antwoord vermeldt dat.';

  @override
  String get shCloudUseOwnKeyTitle => 'Ondertussen je eigen sleutel gebruiken?';

  @override
  String get shCloudUseOwnKeyBody =>
      'Zolang Casama Cloud niet kan antwoorden, antwoorden bots met je eigen sleutel, en elk van die antwoorden vermeldt dat. Je kunt dit op elk moment op dit scherm uitzetten.';

  @override
  String get shCloudAddKeyFirst =>
      'Voeg eerst een eigen sleutel toe op het scherm Modellen.';

  @override
  String get shCloudRoutinesWait =>
      'Routines wachten en gaan vanzelf door zodra het is opgelost.';

  @override
  String shCloudMemoryCatchingUp(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Geheugen wordt bijgewerkt: $doneString van $totalString';
  }

  @override
  String get shCloudMemoryCatchingUpHelp =>
      'Zoeken gebruikt woorden voor herinneringen die nog niet opnieuw geïndexeerd zijn.';

  @override
  String shCloudMemberNotice(String workspace) {
    return 'Berichten aan het model lopen nu via Casama Cloud, betaald door $workspace.';
  }

  @override
  String get shCloudGotIt => 'Begrepen';

  @override
  String shCloudChipPaidBy(String workspace) {
    return 'Betaald door $workspace';
  }

  @override
  String get shCloudPaidBy => 'Betaald door';

  @override
  String get shCloudChangePayer => 'Wijzigen';

  @override
  String get shCloudChangeBots => 'Bots wijzigen';

  @override
  String get shCloudFallbackSection =>
      'Wanneer Casama Cloud niet kan antwoorden';

  @override
  String get shCloudTurnOff => 'Uitzetten';

  @override
  String get shCloudOffTitle => 'Casama Cloud uitzetten?';

  @override
  String get shCloudOffBody =>
      'Deze bots gaan terug naar hun vorige sleutel als die nog werkt, en anders naar de standaardsleutel van de werkruimte. Verder verandert er niets en je kunt het altijd weer aanzetten.';

  @override
  String get shCloudOffBotsNone => 'Er gebruiken nu geen bots Casama Cloud.';

  @override
  String get shCloudOffDoneTitle => 'Casama Cloud staat uit';

  @override
  String shCloudOffBackTo(String key) {
    return 'Terug naar $key';
  }

  @override
  String get shCloudOffNeedsKey => 'Sleutel nodig';

  @override
  String get shCloudAddKey => 'Sleutel toevoegen';

  @override
  String get shCloudSignInAgain =>
      'Je login bij Casama Cloud is verlopen. Log opnieuw in om door te gaan.';

  @override
  String get cloudAccountSection => 'Casama Cloud-account';

  @override
  String cloudAccountRow(String email) {
    return 'Ingelogd als $email';
  }

  @override
  String get cloudAccountRowHelp =>
      'Gebruikt voor de licentie van deze server en modellen van Casama Cloud';

  @override
  String get cloudAccountSignOut => 'Uitloggen bij Casama Cloud';

  @override
  String get cloudAccountSignOutBody =>
      'Dit apparaat vergeet je Casama Cloud-login. Deze server, de licentie en modellen van Casama Cloud blijven gewoon werken.';

  @override
  String get cloudAccountDelete => 'Casama Cloud-account verwijderen';

  @override
  String get cloudAccountDeleteHelp =>
      'Verwijdert je account op Casama Cloud. Deze server en de gegevens erop blijven bestaan.';

  @override
  String cloudAccountDeleteConfirm(String email) {
    return 'Typ $email om je Casama Cloud-account te verwijderen. Cloud-werkruimtes waarvan je de enige eigenaar bent gaan mee, en Casama Cloud-modellen stoppen op servers waarvoor ze betalen. Een abonnement dat je via het web hebt gekocht, wordt automatisch opgezegd. Dat geldt niet voor een abonnement uit de App Store of Google Play: zeg dat op in de betreffende winkel.';
  }

  @override
  String cloudAccountDeleted(String date) {
    return 'Je Casama Cloud-account is verwijderd. De gegevens worden op $date definitief gewist.';
  }

  @override
  String get wsMoveSettingsToCloud => 'Verhuizen naar Casama Cloud';

  @override
  String get wsMoveSettingsToServer => 'Verhuizen naar mijn eigen server';

  @override
  String get wsMoveSettingsHelp =>
      'Neem de bots, chats, het geheugen en de bestanden van deze werkruimte mee naar een andere server';

  @override
  String get wsMoveTitle => 'Deze werkruimte verhuizen';

  @override
  String get wsMoveIntro =>
      'Alles gaat mee: bots, chats, geheugen, routines, bestanden en computers. Zodra het daar staat, blijft deze kopie leesbaar maar werkt hij niet meer.';

  @override
  String get wsMoveCloudOption => 'Verhuizen naar Casama Cloud';

  @override
  String get wsMoveCloudOptionHelp =>
      'Log in met je Casama-account en kies waar het naartoe gaat.';

  @override
  String get wsMoveServerOption => 'Verhuizen naar mijn eigen server';

  @override
  String get wsMoveServerOptionHelp =>
      'Open op die server Instellingen › Een werkruimte hierheen halen en kopieer de verhuiscode.';

  @override
  String get wsMoveInstallServer => 'Casama Server installeren';

  @override
  String get wsMoveInstallServerHelp =>
      'Nog geen server? Draai er eerst een op deze computer.';

  @override
  String get wsMoveReceiveOption => 'Een werkruimte hierheen halen';

  @override
  String get wsMoveReceiveOptionHelp =>
      'Haal een verhuiscode op voor deze werkruimte om te gebruiken op de server waar de andere werkruimte nu op staat.';

  @override
  String get wsMoveOwnerOnly =>
      'Alleen de eigenaar van de werkruimte kan hem verhuizen.';

  @override
  String get wsMoveCloudPickTitle => 'Waar moet hij naartoe?';

  @override
  String get wsMoveCloudNew => 'Een nieuwe werkruimte';

  @override
  String wsMoveCloudNewHelp(String name) {
    return 'Begint leeg op Casama Cloud, met de naam $name.';
  }

  @override
  String get wsMoveCloudExistingHelp =>
      'Verplaatste items komen naast wat er al staat. Overlappende namen krijgen “(moved)”.';

  @override
  String get wsMoveServerTitle => 'Verhuizen naar je eigen server';

  @override
  String get wsMoveServerAddress => 'Serveradres';

  @override
  String get wsMoveServerCode => 'Verhuiscode';

  @override
  String get wsMoveCheckButton => 'Controleren';

  @override
  String get wsMoveReceiveTitle => 'Een werkruimte hierheen halen';

  @override
  String wsMoveReceiveBody(String time, String name) {
    return 'Open op de server waarop de werkruimte nu staat Instellingen › Verhuizen naar mijn eigen server en vul dit adres en deze code in. De code werkt één keer, tot $time, en haalt alles binnen in $name.';
  }

  @override
  String get wsMoveReceiveAddress => 'Het adres van deze server';

  @override
  String get wsMoveReceiveCode => 'Verhuiscode';

  @override
  String get wsMoveCopy => 'Kopiëren';

  @override
  String get wsMoveCopied => 'Gekopieerd';

  @override
  String get wsMoveCheckTitle => 'Klaar om te verhuizen';

  @override
  String wsMoveCheckTo(String name) {
    return 'Naar $name';
  }

  @override
  String wsMoveCheckSize(String size, int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minuten',
      one: '1 minuut',
    );
    return '$size om te kopiëren, ongeveer $_temp0';
  }

  @override
  String wsMoveCheckPause(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minuten',
      one: '1 minuut',
    );
    return 'Tegen het einde pauzeren bots ongeveer $_temp0 en gaan daarna daar weer verder.';
  }

  @override
  String get wsMoveCheckLongPause =>
      'Dat is een lange pauze. Kies een rustig moment.';

  @override
  String get wsMoveCheckComes => 'Wat er meegaat';

  @override
  String wsMoveCountBots(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString bots',
      one: '1 bot',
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
      other: '$nString chats',
      one: '1 chat',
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
      other: '$nString herinneringen',
      one: '1 herinnering',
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
      other: '$nString routines',
      one: '1 routine',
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
      other: '$nString bestanden',
      one: '1 bestand',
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
      other: '$nString computers',
      one: '1 computer',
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
      other: '$nString mensen',
      one: '1 persoon',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveCheckAfter => 'Wat jou daarna nog wacht';

  @override
  String wsMoveReconnect(String names) {
    return 'Log daar opnieuw in bij deze apps: $names';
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
      other: '$nString mensen krijgen',
      one: '1 persoon krijgt',
    );
    return '$_temp0 een uitnodiging per e-mail';
  }

  @override
  String chatMovedAuthorInvited(String name) {
    return '$name (uitgenodigd)';
  }

  @override
  String get wsMoveChatgptPlans =>
      'ChatGPT-abonnementen blijven achter. Log daar opnieuw in bij ChatGPT.';

  @override
  String wsMoveComputersNote(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString computers beginnen',
      one: '1 computer begint',
    );
    return '$_temp0 daar opnieuw, met de thuismap hersteld.';
  }

  @override
  String get wsMoveResetNote =>
      'Goedkeuringen, volledige toegang en apparaattoegang beginnen vanaf de standaardwaarden van de nieuwe server.';

  @override
  String get wsMoveBringKeys => 'Mijn sleutels meenemen';

  @override
  String wsMoveBringKeysHelp(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Er gaan $nString sleutels',
      one: 'Er gaat 1 sleutel',
    );
    String _temp1 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ze',
      one: 'hem',
    );
    return '$_temp0 mee, verzegeld zodat alleen de nieuwe server $_temp1 kan lezen.';
  }

  @override
  String get wsMoveNoKeysHelp =>
      'Daar voeg je model- en chatapp-sleutels opnieuw toe.';

  @override
  String get wsMoveDoesntFit =>
      'Deze werkruimte past niet binnen het abonnement daar';

  @override
  String wsMoveNeedsPlan(String plan) {
    return '$plan past erbij. Kies dat op Casama Cloud en controleer daarna opnieuw.';
  }

  @override
  String wsMoveOverLine(String what, String have, String limit) {
    return '$what: $have van $limit';
  }

  @override
  String get wsMoveOverPeople => 'Mensen';

  @override
  String get wsMoveOverBots => 'Bots';

  @override
  String get wsMoveOverComputers => 'Computers';

  @override
  String get wsMoveOverStorage => 'Opslag';

  @override
  String get wsMoveUpdateSource =>
      'Werk eerst deze server bij. Hij is ouder dan degene waar je naartoe verhuist.';

  @override
  String get wsMoveUpdateTarget =>
      'De server waar je naartoe verhuist heeft eerst een update nodig.';

  @override
  String get wsMoveStart => 'Verhuizing starten';

  @override
  String get wsMoveCheckAgain => 'Opnieuw controleren';

  @override
  String get wsMoveProgressTitle => 'Verhuizen';

  @override
  String get wsMoveStepStarting => 'Voorbereiden';

  @override
  String get wsMoveStepCopying =>
      'Bestanden kopiëren terwijl alles blijft werken';

  @override
  String get wsMoveStepPausing =>
      'Bots pauzeren om de laatste wijzigingen te kopiëren';

  @override
  String get wsMoveStepFinishing => 'Chats, geheugen en instellingen versturen';

  @override
  String get wsMoveStepImporting => 'De nieuwe server haalt alles binnen';

  @override
  String wsMoveProgressBytes(String done, String total) {
    return '$done van $total';
  }

  @override
  String get wsMoveProgressLeave =>
      'Je kunt de app sluiten. De verhuizing gaat door en je krijgt een melding zodra hij klaar is.';

  @override
  String get wsMoveFailedTitle => 'De verhuizing is gestopt';

  @override
  String get wsMoveFailedBody =>
      'Hier is niets veranderd: deze werkruimte blijft gewoon werken.';

  @override
  String get wsMoveTryAgain => 'Opnieuw proberen';

  @override
  String get wsMoveNewCodeNeeded =>
      'Om het opnieuw te proberen haal je een nieuwe verhuiscode op.';

  @override
  String get wsMoveDoneTitle => 'Verhuisd';

  @override
  String wsMoveDoneBody(String server) {
    return 'Alles is aangekomen op $server.';
  }

  @override
  String get wsMoveDoneNeeds => 'Een paar dingen wachten daar op jou:';

  @override
  String get wsMoveOpenThere => 'Daar openen';

  @override
  String wsMoveAfterReconnect(String name) {
    return 'Log opnieuw in bij $name';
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
      other: '$nString mensen zijn',
      one: '1 persoon is',
    );
    return '$_temp0 uitgenodigd per e-mail';
  }

  @override
  String wsMoveAfterChatApp(String name) {
    return '$name opnieuw koppelen';
  }

  @override
  String wsMoveAfterWebhook(String name) {
    return 'Geef de afzender van $name het nieuwe webhook-adres';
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
      other: '$nString dagen',
      one: '1 dag',
    );
    return 'Webhooks die nog hierheen worden gestuurd, worden nog $_temp0 doorgestuurd.';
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
      other: '$nString bots',
      one: '1 bot',
    );
    return 'Controleer goedkeuringen voor $_temp0';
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
      other: '$nString bots',
      one: '1 bot',
    );
    return 'Koppel Casama Cloud-modellen bij Instellingen, of kies een ander model, voor $_temp0';
  }

  @override
  String get wsMoveAfterKeys => 'Voeg je modelsleutels daar toe';

  @override
  String wsMoveAfterRenamed(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString items kregen',
      one: '1 item kreeg',
    );
    return '$_temp0 “(moved)” achter de naam';
  }

  @override
  String get wsMoveAfterReindex =>
      'Zoeken in het geheugen is over een paar minuten bijgewerkt.';

  @override
  String get wsMoveAfterNothing => 'Verder niets meer te doen.';

  @override
  String get wsMoveSubTitle => 'Je abonnementen';

  @override
  String get wsMoveSubToCloud =>
      'Bots op Casama Cloud draaien op je Cloud-abonnement. Als je voor een zakelijke licentie voor deze server hebt betaald, zeg die dan op zodra je hem niet meer nodig hebt.';

  @override
  String get wsMoveSubFromCloud =>
      'Je Casama Cloud-abonnement blijft doorlopen. Zeg het op zodra je goed bent geïnstalleerd op je eigen server.';

  @override
  String get wsMoveSubManage => 'Abonnement beheren';

  @override
  String get wsMovedTitle => 'Deze werkruimte is verhuisd';

  @override
  String get wsMovedBodyCloud =>
      'Hij staat nu op Casama Cloud. Log daar in om door te gaan. Deze kopie is alleen-lezen.';

  @override
  String wsMovedBodyServer(String host) {
    return 'Hij staat nu op $host. Log daar in om door te gaan. Deze kopie is alleen-lezen.';
  }

  @override
  String get wsMovedSignInCloud => 'Inloggen bij Casama Cloud';

  @override
  String wsMovedOpenServer(String host) {
    return '$host openen';
  }

  @override
  String get wsMovedViewOld => 'Oude kopie bekijken';

  @override
  String get languageDevice => 'Apparaattaal';

  @override
  String get shortcutQuickAsk => 'Snelle vraag';

  @override
  String shortcutAskBot(String name) {
    return 'Vraag $name';
  }

  @override
  String shortcutRunRoutine(String name) {
    return '$name uitvoeren';
  }

  @override
  String get settingsWordsWorkspace =>
      'werkruimte wisselen schakelen team organisatie rol workspace';

  @override
  String get settingsWordsAboutYou =>
      'profiel naam foto afbeelding avatar voornaamwoorden over mij antwoordstijl feiten herinnering geheugen';

  @override
  String get settingsWordsPeople =>
      'leden uitnodigen team gebruikers beheerders rollen uitnodigingslink code aanmelden verwijderen';

  @override
  String get settingsWordsWorkspaceSettings =>
      'werkruimte naam icoon logo versleuteling geheugen betalingen stripe kaart wachtwoordmanagers wachtwoordmanager bot naar bot chrome extensie galerij volledige toegang machtigingen goedkeuringen vragen overslaan';

  @override
  String get settingsWordsSettingsDomains =>
      'domein website eigen dns kopen koppelen sites';

  @override
  String get settingsWordsUsage =>
      'kosten uitgaven besteden geld credits tokens limieten';

  @override
  String get settingsWordsBilling =>
      'abonnement upgraden pro plus max betaling factuur kaart prijzen';

  @override
  String get settingsWordsInviteFriends =>
      'verwijzing uitnodiging beloning delen credit';

  @override
  String get settingsWordsAdminConsole => 'beheerconsole admin console beheer';

  @override
  String get settingsWordsAppearance =>
      'thema donkere modus lichte modus nacht kleuren lettertypen lettertype tekstgrootte achtergrond stijl uiterlijk effecten beweging animaties haptiek trillen feedback trackpad';

  @override
  String get settingsWordsQuietHours =>
      'niet storen stille uren slaap dempen stil meldingen schema';

  @override
  String get settingsWordsPushPrefsTitle =>
      'meldingen push alerts antwoorden geluiden';

  @override
  String get settingsWordsCallFullScreenTitle =>
      'gesprekken telefoon bellen overgaan toegangsscherm volledig scherm inkomend opnemen';

  @override
  String get settingsWordsEmailTips =>
      'e-mail nieuwsbrief tips nieuws uitschrijven';

  @override
  String get settingsWordsGalleryDigestEmails =>
      'e-mail galerij overzicht maandelijkse selecties';

  @override
  String get settingsWordsNewsletterTitle =>
      'e-mail nieuwsbrief maandelijks nieuws updates abonneren uitschrijven';

  @override
  String get settingsWordsWakeWord =>
      'stem spraak hé handsfree microfoon mic luisteren';

  @override
  String get settingsWordsShowBotSteps => 'stappen tools details voortgang';

  @override
  String get settingsWordsShowReplyUsage =>
      'kosten tokens prijs gebruik per antwoord';

  @override
  String get settingsWordsCheckForUpdates =>
      'update updates versie upgraden downloaden automatisch';

  @override
  String get settingsWordsOpenAtLogin =>
      'opstarten starten inloggen boot automatisch starten';

  @override
  String get settingsWordsIslandStartElsewhere =>
      'live-activiteit dynamic island toegangsscherm andere apparaten';

  @override
  String get settingsWordsShowBotsInNotch => 'notch menubalk dynamic island';

  @override
  String get settingsWordsNotchOnHover => 'notch aanwijzen muis';

  @override
  String get settingsWordsLanguage => 'taal regio nederlands engels vertaling';

  @override
  String get settingsWordsIntegrations =>
      'apps koppelen koppelingen gmail google slack agenda plug-ins tools mcp';

  @override
  String get settingsWordsSkills => 'skills catalogus vaardigheden instructies';

  @override
  String get settingsWordsCasamaLink =>
      'toegang op afstand adres tunnel zelf hosten telefoon';

  @override
  String get settingsWordsServiceKeys => 'api sleutels zoeken kaarten gegevens';

  @override
  String get settingsWordsModelsTitle =>
      'api sleutels openai anthropic openrouter gemini modellen aanbieders ollama lokale modellen';

  @override
  String get settingsWordsModelKeys =>
      'api sleutels openai anthropic openrouter gemini modellen aanbieders ollama lokale modellen';

  @override
  String get settingsWordsAccount =>
      'e-mail e-mailadres wijzigen wachtwoord overal uitloggen login';

  @override
  String get settingsWordsTwoStepSignIn =>
      '2fa mfa tweestapsverificatie authenticator totp otp beveiligingscode';

  @override
  String get settingsWordsPairDevice =>
      'qr code scannen inloggen telefoon koppelen ander apparaat';

  @override
  String get settingsWordsOtherDevices =>
      'apps apparaten downloaden horloge desktop extensie web begeleider';

  @override
  String get settingsWordsPasskeys =>
      'passkey face id touch id vingerafdruk biometrie';

  @override
  String get settingsWordsWidgetsTitle =>
      'widgets beginscherm toegangsscherm regelaars bedieningspaneel blik vastzetten snelkoppeling';

  @override
  String get settingsWordsCardsSettingsTitle =>
      'kaarten weer eenheden celsius fahrenheit thuisstad locatie valuta aandelen rood groen gegevensbronnen';

  @override
  String get settingsWordsAppLock =>
      'appslot pincode code face id touch id vingerafdruk biometrie windows hello schermafbeeldingen privacy vergrendelscherm';

  @override
  String get settingsWordsPrivacy =>
      'gegevens exporteren downloaden account verwijderen analyse tracking geschiedenis bewaren geblokkeerde mensen blokkeren';

  @override
  String get settingsWordsSecrets =>
      'geheimen wachtwoorden inloggegevens kluis omgevingsvariabelen';

  @override
  String get settingsWordsComputers =>
      'computers machines docker sandbox bureaublad';

  @override
  String get settingsWordsDeviceConnections =>
      'apparaten locatie gezondheid plekken mappen bekeken apps browsers chrome extensie telefoon machtigingen';

  @override
  String get settingsWordsUseThisComputer =>
      'begeleider deze computer mac lokale bestanden';

  @override
  String get settingsWordsHelpAndSupport =>
      'help support ondersteuning contact ticket bug melden feedback documentatie community github ster open source discord ideeën status';

  @override
  String get settingsWordsSignOut => 'uitloggen afmelden';

  @override
  String get notifDoIt => 'Doen';

  @override
  String get notifNotNow => 'Niet nu';

  @override
  String get notifAllow => 'Toestaan';

  @override
  String get notifDeny => 'Weigeren';

  @override
  String get notifApprove => 'Goedkeuren';

  @override
  String get notifReview => 'Bekijken';

  @override
  String get notifReply => 'Beantwoorden';

  @override
  String get notifSend => 'Versturen';

  @override
  String get notifReplyPlaceholder => 'Antwoord…';

  @override
  String get notifChannelReplies => 'Antwoorden';

  @override
  String get notifChannelRepliesDescription =>
      'Een bot heeft geantwoord op iets wat je vroeg';

  @override
  String get notifChannelNeedsYou => 'Wacht op jou';

  @override
  String get notifChannelNeedsYouDescription =>
      'Goedkeuringen, wachtwoorden en overnames waar je bots op wachten';

  @override
  String get notifChannelRoutines => 'Routines en briefings';

  @override
  String get notifChannelRoutinesDescription =>
      'Resultaten van routines en de ochtendbriefing';

  @override
  String get notifChannelSuggestions => 'Suggesties';

  @override
  String get notifChannelSuggestionsDescription =>
      'Dingen die je bots aanbieden voor je te doen';

  @override
  String get notifChannelAccount => 'Account';

  @override
  String get notifChannelAccountDescription =>
      'Credits, projecten en je server';

  @override
  String get notifCallChannel => 'Gesprekken';

  @override
  String get notifCallLive => 'In gesprek';

  @override
  String get notifCallMuted => 'Gedempt';

  @override
  String get notifCallReconnecting => 'Opnieuw verbinden';

  @override
  String get notifCallMute => 'Dempen';

  @override
  String get notifCallUnmute => 'Dempen opheffen';

  @override
  String get notifCallEnd => 'Gesprek beëindigen';

  @override
  String get notifFromYourWatch => 'Vanaf je horloge';

  @override
  String get notifLiveOpen => 'Openen';

  @override
  String get notifLiveStop => 'Stoppen';

  @override
  String get notifLiveReview => 'Bekijken';

  @override
  String get notifLiveAllow => 'Toestaan';

  @override
  String get notifLiveDeny => 'Weigeren';

  @override
  String get notifLiveNeedsOk => 'Wacht op je akkoord';

  @override
  String get notifLiveNeedsYou => 'Wacht op jou';

  @override
  String get notifLiveWorking => 'Bezig';

  @override
  String get notifLiveTakeOver => 'Wil dat je het overneemt';

  @override
  String get notifLiveFinished => 'Klaar';

  @override
  String get notifLiveProblem => 'Gestopt met een probleem';

  @override
  String get notifLiveBotWorking => 'Een bot is bezig';

  @override
  String get notifLiveBotsAtWork => 'Bots aan het werk';

  @override
  String get notifLiveStepOne => '1 stap';

  @override
  String notifLiveSteps(int count) {
    return '$count stappen';
  }

  @override
  String get notifAlarmTitle => 'Casama-wekker';

  @override
  String get notifAlarmStop => 'Stop';

  @override
  String get widgetIosNeedsYouDescription =>
      'Zie welke bots op jou wachten en beantwoord de eenvoudige verzoeken.';

  @override
  String get widgetIosBotDescription =>
      'Houd in de gaten wat een van je bots doet.';

  @override
  String get widgetIosAskDescription =>
      'Vraag een bot of start een spraakgesprek met één tik, met ideeën om te proberen.';

  @override
  String get widgetIosRoutinesDescription =>
      'Zie wat hierna draait en voer meteen een routine uit.';

  @override
  String get widgetIosTodayDescription =>
      'Bekijk je dag op één plek: wat op jou wacht, wat hierna draait en je credits.';

  @override
  String get widgetIosBriefDescription =>
      'Lees wat je bot je vanochtend heeft verteld.';

  @override
  String get widgetIosLibraryDescription =>
      'Open wat je bots onlangs hebben gemaakt.';

  @override
  String get widgetIosTasksDescription =>
      'Zie hoe het bord ervoor staat, met wat op jou wacht bovenaan.';

  @override
  String get widgetIosCreditsDescription =>
      'Bekijk hoeveel van je credits je hebt gebruikt.';

  @override
  String get widgetIosInlineDescription =>
      'Zie het belangrijkste op één regel, boven de klok.';

  @override
  String get widgetIosCanvasDescription =>
      'Toon wat je bots hier neerzetten: een tekst, een afteller, een reeks, een lijst of een afbeelding.';

  @override
  String get widgetMacNeedsYouDescription => 'Zie welke bots op jou wachten.';

  @override
  String get widgetMacRoutinesDescription => 'Zie wat hierna draait.';

  @override
  String get widgetAskCasama => 'Vraag het Casama';

  @override
  String get widgetControlAskDescription =>
      'Open Snelle vraag meteen met het toetsenbord.';

  @override
  String get widgetTalkToBot => 'Praat met een bot';

  @override
  String widgetTalkToName(String name) {
    return 'Praat met $name';
  }

  @override
  String get widgetControlTalkDescription =>
      'Start een spraakgesprek met de bot die je kiest.';

  @override
  String get widgetRunRoutine => 'Voer een routine uit';

  @override
  String get widgetControlRunDescription =>
      'Voer de routine uit die je kiest, zonder Casama te openen.';

  @override
  String widgetFallbackAskBot(String bot) {
    return 'Vraag $bot alles';
  }

  @override
  String get widgetFallbackBrief => 'Ochtendbriefing';

  @override
  String widgetFallbackFinished(String bot, String title) {
    return '$bot rondde $title af';
  }

  @override
  String widgetFallbackAsOf(String time) {
    return 'Vanaf $time';
  }

  @override
  String get widgetFallbackNothingNext => 'Niets gepland';

  @override
  String widgetFallbackWantsTakeOver(String bot) {
    return '$bot wil dat jij het overneemt';
  }

  @override
  String get widgetFallbackDay => 'dag';

  @override
  String get widgetFallbackDays => 'dagen';

  @override
  String get widgetSampleVerse => 'Wees stil en weet dat Ik God ben.';

  @override
  String get widgetSampleVerseRef => 'Ps 46:10';

  @override
  String get widgetSampleVerseShort =>
      'Wees stil en weet dat Ik God ben. · Ps 46:10';

  @override
  String get widgetSampleVerseTiny => 'Wees stil en weet…';

  @override
  String get widgetSampleCanvasName => 'Dagspreuk';

  @override
  String get widgetSampleNeedFlights => 'Vluchten naar Lissabon opzoeken';

  @override
  String get widgetSampleNeedDentist => 'Tandarts verplaatsen naar vrijdag?';

  @override
  String get widgetSampleBotText =>
      'Drie e-mails wachten op antwoord en de factuur van Acme is twee dagen over tijd.';

  @override
  String get widgetSampleStep => 'Je inbox lezen';

  @override
  String get widgetSampleRoutineInbox => 'Inbox opschonen';

  @override
  String get widgetSampleRoutineBrief => 'Ochtendbriefing';

  @override
  String get widgetSampleRoutineWeekly => 'Weekverslag';

  @override
  String get widgetSampleWeekdays => 'Werkdagen';

  @override
  String get widgetSampleEveryDay => 'Elke dag';

  @override
  String get widgetSampleFridays => 'Elke vrijdag om 16:00';

  @override
  String get widgetSampleBrief =>
      'Drie e-mails wachten op antwoord en de factuur van Acme is twee dagen over tijd. Vanaf 15:00 uur regen, dus vertrek op tijd om 16:30 op te halen. Je eerste afspraak is om 10:00 uur met Dana.';

  @override
  String get widgetSamplePricing => 'Prijzenpagina Q4';

  @override
  String get widgetSampleLogoIdeas => 'Logo-ideeën';

  @override
  String get widgetSampleTripPlan => 'Reisplan';

  @override
  String get widgetSampleLaunchPost => 'Lanceringsbericht schrijven';

  @override
  String get widgetSampleStarterInbox => 'Vat mijn inbox samen';

  @override
  String get widgetSampleStarterFriday => 'Plan mijn vrijdag';

  @override
  String get widgetSampleWorking => 'Bezig · 2:14';

  @override
  String get widgetSampleCreditsLeft => 'US\$ 5,70 over';

  @override
  String get widgetSampleSpentToday => 'US\$ 0,80 vandaag';

  @override
  String get widgetSampleMorning =>
      'Goedemorgen. Vandaag twee afspraken, de eerste om 10:00 uur met het ontwerpteam. Regen na 15:00 uur, dus neem een jas mee. Je vlucht naar Lissabon voor vrijdag is bevestigd.';

  @override
  String get widgetSampleLisbonPlan => 'Reisplan Lissabon';

  @override
  String get widgetSampleAgo => 'Milo · 2 u. geleden';

  @override
  String get widgetSampleLaunchEmail => 'Lanceringsmail schrijven';

  @override
  String get widgetSampleInReviewBy => 'In beoordeling · Ada';

  @override
  String get widgetSampleNeedAndroid =>
      'Milo wil vluchtprijzen naar Lissabon opzoeken';

  @override
  String get widgetSampleUpNextAt => 'Hierna · 9:00';

  @override
  String get widgetSampleInMinutes => 'Ada · over 18 min.';

  @override
  String get widgetSampleDate => 'Woensdag 18 november';

  @override
  String get widgetSampleNeedsCount => 'Wacht op jou · 1';

  @override
  String get widgetSampleSearchFlights =>
      'Vluchtprijzen naar Lissabon opzoeken';

  @override
  String get widgetSampleAskAda => 'Vraag Ada';

  @override
  String get widgetSampleAskMilo => 'Vraag Milo';

  @override
  String get widgetSamplePlanDay => '☀️ Plan mijn dag';

  @override
  String get widgetSampleWhatsNew => '✉️ Wat is er nieuw in mijn inbox?';

  @override
  String get widgetAndroidBotDescription =>
      'Volg wat een bot op dit moment doet';

  @override
  String get widgetAndroidTodayDescription =>
      'Houd je hele dag met je bots op één plek';

  @override
  String get widgetAndroidBriefDescription =>
      'Lees je ochtendbriefing in één oogopslag';

  @override
  String get widgetAndroidLibraryDescription =>
      'Open wat je bots onlangs hebben gemaakt';

  @override
  String get widgetAndroidTasksDescription =>
      'Houd bij hoe je takenbord ervoor staat';

  @override
  String get widgetAndroidCreditsDescription =>
      'Bekijk hoeveel je hebt gebruikt';

  @override
  String get widgetAndroidCanvasDescription =>
      'Toon wat je bots hier neerzetten, van een vers tot een afteller';

  @override
  String get widgetConfigBotTitle => 'Kies een bot';

  @override
  String get widgetConfigRoutinesTitle => 'Kies routines';

  @override
  String get widgetConfigRoutinesHint =>
      'Kies er maximaal vier voor de routines die je handmatig start';

  @override
  String get widgetConfigAutomatic => 'Automatisch';

  @override
  String get widgetConfigAutomaticHint =>
      'De volgende uitvoeringen, verspreid over je bots';

  @override
  String get widgetConfigDone => 'Klaar';

  @override
  String get widgetConfigSignedOutTitle => 'Nog niets te kiezen';

  @override
  String get widgetConfigSignedOut =>
      'Open Casama om in te loggen en kies daarna hier.';

  @override
  String get widgetConfigCanvasTitle => 'Kies een canvas';

  @override
  String get widgetConfigCanvasAutomaticHint =>
      'Degene die een bot als laatste heeft ingesteld';

  @override
  String get widgetConfigCanvasNone =>
      'Nog geen canvassen. Vraag een bot om hier iets neer te zetten.';

  @override
  String get iosUsageTracking =>
      'Als je dit toestaat, vertelt Casama het aan Meta wanneer je de app installeert, je aanmeldt of je abonneert na een Casama-advertentie op Facebook of Instagram, zodat we kunnen meten welke advertenties werken. Casama toont nooit advertenties en deelt nooit je chats of bestanden.';

  @override
  String get iosUsageContacts =>
      'Je bots kunnen bekenden opzoeken, alleen wanneer je Contacten aanzet bij Apparaatkoppelingen.';

  @override
  String get iosUsagePhotoLibrary =>
      'Casama opent je fotobibliotheek wanneer je een foto kiest om naar een bot te sturen of voor je profiel.';

  @override
  String get iosUsageLocationAlways =>
      'Vertel je bots wanneer je aankomt bij of vertrekt van je opgeslagen plekken, ook als Casama gesloten is. Alleen de naam van de plek en de tijd worden gedeeld, nooit je route.';

  @override
  String get iosUsageLocationWhenInUse =>
      'Bewaar plekken die je een naam geeft, zoals Thuis of Werk, en laat je bots je eraan herinneren wanneer je moet vertrekken voor je volgende afspraak. Wordt alleen gebruikt als je Plekken aanzet bij Apparaatkoppelingen.';

  @override
  String get iosUsageCamera =>
      'Casama gebruikt de camera wanneer je een foto maakt om naar een bot te sturen of voor je profiel.';

  @override
  String get iosUsageCalendars =>
      'Je bots kunnen vragen over je planning beantwoorden en afspraken toevoegen, alleen wanneer je Agenda aanzet bij Apparaatkoppelingen.';

  @override
  String get iosUsageSpeech =>
      'Wanneer de dicteerdienst van Casama onbereikbaar is, zet de spraakherkenning van je eigen apparaat wat je zegt om in tekst.';

  @override
  String get iosUsageAlarmKit =>
      'Je bots kunnen wekkers en timers instellen die ook in de stille modus afgaan, alleen wanneer je Wekkers toestaat bij Apparaatkoppelingen.';

  @override
  String get iosUsageHomeKit =>
      'Je bots kunnen je HomeKit-woning bekijken en bedienen wanneer je Woning toestaat bij Apparaatkoppelingen; wijzigingen vragen altijd eerst om goedkeuring.';

  @override
  String get iosUsageMicrophone =>
      'Casama gebruikt de microfoon voor dicteren en live spraakgesprekken met je bots. Pas nadat je akkoord geeft, gaat je stem naar AI-aanbieders om je te antwoorden: Google Gemini voor gesprekken en OpenAI om dicteren om te zetten in tekst.';

  @override
  String get iosUsageHealthUpdate =>
      'Casama leest alleen gegevens uit Apple Gezondheid en schrijft er nooit naartoe.';

  @override
  String get iosUsageFaceId =>
      'Casama gebruikt Face ID om de app te ontgrendelen wanneer het appslot aanstaat en om risicovolle acties te bevestigen.';

  @override
  String get iosUsageHealthShare =>
      'Je bots kunnen dagelijkse overzichten zien van je slaap, activiteit, trainingen en hartgezondheid uit Apple Gezondheid, alleen wanneer je Apple Gezondheid aanzet bij Apparaatkoppelingen. Casama schrijft nooit naar Apple Gezondheid en gebruikt het nooit voor advertenties.';

  @override
  String get iosUsageWatchMicrophone =>
      'Casama neemt je stem op wanneer je een bot iets vraagt en stuurt die naar je Casama-server, waar een AI-aanbieder (OpenAI, op Casama Cloud) die omzet in tekst voor je bot.';

  @override
  String get macUsageContacts =>
      'Je bots kunnen bekenden opzoeken, alleen wanneer je Contacten aanzet bij Apparaatkoppelingen.';

  @override
  String get macUsageSpeech =>
      'Wanneer de dicteerdienst van Casama onbereikbaar is, zet de spraakherkenning van je eigen apparaat wat je zegt om in tekst.';

  @override
  String get macUsageMicrophone =>
      'Casama gebruikt de microfoon voor dicteren en live spraakgesprekken met je bots. Pas nadat je akkoord geeft, gaat je stem naar AI-aanbieders om je te antwoorden: Google Gemini voor gesprekken en OpenAI om dicteren om te zetten in tekst.';

  @override
  String get macUsageAppleEvents =>
      'Snelle vraag leest de titel van het voorste venster en het huidige tabblad van je browser, alleen wanneer je op de sneltoets drukt.';

  @override
  String get nativeNameFileProvider => 'Casama-computers';

  @override
  String get nativeNameNotifications => 'Casama-meldingen';

  @override
  String get nativeNameSafari => 'Casama voor Safari';

  @override
  String get nativeNameAskCasama => 'Vraag het Casama';

  @override
  String get nativeComputer => 'Computer';

  @override
  String get nativeSafariSignInIos =>
      'Open Casama op dit apparaat -> Instellingen -> Inloggen op een ander apparaat, of plak hieronder een inloglink.';

  @override
  String get nativeSafariSignInMac =>
      'Open Casama op deze Mac -> Instellingen -> Inloggen op een ander apparaat, of plak hieronder een inloglink.';

  @override
  String get linuxDesktopComment =>
      'Bots die het werk doen, op elk scherm dat je hebt';

  @override
  String get linuxDesktopKeywords => 'AI;assistent;bot;chat;';

  @override
  String macMenuAbout(String appName) {
    return 'Over $appName';
  }

  @override
  String get macMenuPreferences => 'Voorkeuren…';

  @override
  String get macMenuServices => 'Voorzieningen';

  @override
  String macMenuHide(String appName) {
    return 'Verberg $appName';
  }

  @override
  String get macMenuHideOthers => 'Verberg andere';

  @override
  String get macMenuShowAll => 'Toon alles';

  @override
  String macMenuQuit(String appName) {
    return 'Stop $appName';
  }

  @override
  String get macMenuEdit => 'Wijzig';

  @override
  String get macMenuUndo => 'Herstel';

  @override
  String get macMenuRedo => 'Opnieuw';

  @override
  String get macMenuCut => 'Knip';

  @override
  String get macMenuCopy => 'Kopieer';

  @override
  String get macMenuPaste => 'Plak';

  @override
  String get macMenuPasteAndMatchStyle => 'Plak en pas stijl aan';

  @override
  String get macMenuDelete => 'Verwijder';

  @override
  String get macMenuSelectAll => 'Selecteer alles';

  @override
  String get macMenuFind => 'Zoek';

  @override
  String get macMenuFindEllipsis => 'Zoek…';

  @override
  String get macMenuFindAndReplace => 'Zoek en vervang…';

  @override
  String get macMenuFindNext => 'Zoek volgende';

  @override
  String get macMenuFindPrevious => 'Zoek vorige';

  @override
  String get macMenuUseSelectionForFind => 'Gebruik selectie voor zoekactie';

  @override
  String get macMenuJumpToSelection => 'Ga naar selectie';

  @override
  String get macMenuSpellingAndGrammar => 'Spelling en grammatica';

  @override
  String get macMenuSpelling => 'Spelling';

  @override
  String get macMenuShowSpelling => 'Toon spelling en grammatica';

  @override
  String get macMenuCheckDocumentNow => 'Controleer document nu';

  @override
  String get macMenuCheckSpellingWhileTyping =>
      'Controleer spelling tijdens typen';

  @override
  String get macMenuCheckGrammar => 'Controleer grammatica en spelling';

  @override
  String get macMenuCorrectSpelling => 'Corrigeer spelling automatisch';

  @override
  String get macMenuSubstitutions => 'Vervanging';

  @override
  String get macMenuShowSubstitutions => 'Toon vervangingen';

  @override
  String get macMenuSmartCopyPaste => 'Slim kopiëren/plakken';

  @override
  String get macMenuSmartQuotes => 'Slimme aanhalingstekens';

  @override
  String get macMenuSmartDashes => 'Slimme streepjes';

  @override
  String get macMenuSmartLinks => 'Slimme links';

  @override
  String get macMenuDataDetectors => 'Gegevensherkenning';

  @override
  String get macMenuTextReplacement => 'Tekstvervanging';

  @override
  String get macMenuTransformations => 'Transformaties';

  @override
  String get macMenuMakeUpperCase => 'Zet om in hoofdletters';

  @override
  String get macMenuMakeLowerCase => 'Zet om in kleine letters';

  @override
  String get macMenuCapitalize => 'Beginwoorden met hoofdletter';

  @override
  String get macMenuSpeech => 'Spraak';

  @override
  String get macMenuStartSpeaking => 'Start spraakfunctie';

  @override
  String get macMenuStopSpeaking => 'Stop spraakfunctie';

  @override
  String get macMenuView => 'Weergave';

  @override
  String get macMenuEnterFullScreen => 'Schakel schermvullende weergave in';

  @override
  String get macMenuWindow => 'Venster';

  @override
  String get macMenuMinimize => 'Minimaliseer';

  @override
  String get macMenuZoom => 'Zoom';

  @override
  String get macMenuBringAllToFront => 'Alles op voorgrond';

  @override
  String get macMenuHelp => 'Help';

  @override
  String get macMenuCheckForUpdates => 'Zoek naar updates…';

  @override
  String get macMenuSettings => 'Instellingen…';

  @override
  String get macMenuFile => 'Archief';

  @override
  String get macMenuNewChat => 'Nieuwe chat';

  @override
  String get macMenuNewBot => 'Nieuwe bot…';

  @override
  String get macMenuQuickAsk => 'Snelle vraag';

  @override
  String get macMenuSearch => 'Zoek…';

  @override
  String get macMenuCloseWindow => 'Sluit venster';

  @override
  String get macMenuGo => 'Ga';

  @override
  String get macMenuBots => 'Bots';

  @override
  String get macMenuInbox => 'Inbox';

  @override
  String get macMenuBoard => 'Bord';

  @override
  String get macMenuComputer => 'Computer';

  @override
  String get macMenuPages => 'Pagina’s';

  @override
  String get macMenuCasamaHelp => 'Help voor Casama';

  @override
  String get macMenuSendFeedback => 'Stuur feedback…';

  @override
  String get siriBot => 'Bot';

  @override
  String get siriRoutine => 'Routine';

  @override
  String get siriRoutines => 'Routines';

  @override
  String get siriCanvas => 'Canvas';

  @override
  String get siriAutomatic => 'Automatisch';

  @override
  String get siriAutomaticSubtitle => 'Wat een bot als laatste heeft ingesteld';

  @override
  String get siriChooseCanvas => 'Kies een canvas';

  @override
  String get siriChooseCanvasDescription =>
      'Toon wat een bot als laatste heeft ingesteld, of één canvas.';

  @override
  String get siriChooseBot => 'Kies een bot';

  @override
  String get siriChooseBotDescription => 'Kies de bot die deze widget toont.';

  @override
  String get siriChooseRoutines => 'Kies routines';

  @override
  String get siriChooseRoutinesDescription =>
      'Toon de volgende uitvoeringen, of tot vier routines die je kiest.';

  @override
  String get siriOpenCasama => 'Open Casama';

  @override
  String get siriWhere => 'Waar';

  @override
  String get siriTalkToBot => 'Praat met een bot';

  @override
  String get siriTalkToBotDescription =>
      'Start een spraakgesprek met de bot die je kiest.';

  @override
  String get siriRunRoutine => 'Voer een routine uit';

  @override
  String get siriRunRoutineControlDescription =>
      'Voert de routine uit die je kiest, zonder Casama te openen.';

  @override
  String get siriCallAction => 'Gespreksactie';

  @override
  String get siriAction => 'Actie';

  @override
  String get siriStopBot => 'Stop de bot';

  @override
  String get siriRun => 'Uitvoering';

  @override
  String get siriAnswerRequest => 'Beantwoord een verzoek van een bot';

  @override
  String get siriRequest => 'Verzoek';

  @override
  String get siriAllow => 'Toestaan';

  @override
  String get siriFromWidget => 'Vanuit een widget';

  @override
  String get siriRunRoutineNow => 'Voer nu een routine uit';

  @override
  String get siriAcceptSuggestion => 'Doe wat een bot voorstelt';

  @override
  String get siriSuggestion => 'Suggestie';

  @override
  String get siriBotStatusDescription =>
      'Hoe een bot ervoor staat en wat die doet';

  @override
  String get siriNextRoutineDescription =>
      'De volgende routine en wanneer die draait';

  @override
  String get siriAskCasama => 'Vraag het Casama';

  @override
  String get siriAskVoiceDescription => 'Vraag een bot iets met je stem';

  @override
  String get siriWhatWaiting => 'Wat wacht op je akkoord';

  @override
  String get siriAsk => 'Vraag';

  @override
  String get siriShortNeedsYou => 'Wacht op jou';

  @override
  String get siriOpeningToFinish => 'Casama openen om af te ronden.';

  @override
  String get siriName => 'Naam';

  @override
  String get siriTitle => 'Titel';

  @override
  String get siriChat => 'Chat';

  @override
  String get siriBotSubtitle =>
      'Een bot in Casama, een AI-collega met wie je chat';

  @override
  String siriRoutineSubtitle(String bot) {
    return 'Een routine die $bot in Casama uitvoert';
  }

  @override
  String siriChatSubtitle(String bot) {
    return 'Een chat met $bot in Casama';
  }

  @override
  String get siriBotInCasama => 'Bot in Casama';

  @override
  String siriRoutineDot(String bot) {
    return 'Routine · $bot';
  }

  @override
  String siriChatWith(String bot) {
    return 'Chat met $bot';
  }

  @override
  String get siriKeywordBot => 'bot';

  @override
  String get siriKeywordRoutine => 'routine';

  @override
  String get siriKeywordChat => 'chat';

  @override
  String get siriAskBot => 'Vraag een bot';

  @override
  String get siriAskBotDescription =>
      'Stuurt een vraag naar een van je Casama-bots in een nieuwe chat en leest het antwoord voor. Als je geen bot noemt, antwoordt de bot met wie je het laatst sprak.';

  @override
  String get siriCategoryBots => 'Bots';

  @override
  String get siriAskBotParamDescription =>
      'Welke bot je wilt vragen. Laat leeg voor de bot met wie je het laatst sprak.';

  @override
  String get siriQuestion => 'Vraag';

  @override
  String get siriQuestionDescription =>
      'Wat je de bot wilt vragen, in je eigen woorden.';

  @override
  String get siriWhatShouldIAsk => 'Wat zal ik vragen?';

  @override
  String siriSummaryAskBot(String bot, String question) {
    return 'Vraag $bot $question';
  }

  @override
  String get siriRestOnScreen => 'De rest staat op het scherm.';

  @override
  String get siriRestOnScreenEllipsis => '… De rest staat op het scherm.';

  @override
  String get siriRunRoutineDescription =>
      'Voert nu een van de routines van je Casama-bots uit. Het resultaat verschijnt in de app en als melding, net zoals wanneer de routine vanzelf draait.';

  @override
  String get siriRoutineParamDescription =>
      'Welke routine nu uitgevoerd moet worden.';

  @override
  String siriSummaryRun(String routine) {
    return 'Voer $routine uit';
  }

  @override
  String get siriWhatNeedsMe => 'Wat op mij wacht';

  @override
  String get siriWhatNeedsMeDescription =>
      'Zegt hoeveel dingen in Casama op jou wachten: een verzoek om akkoord van een bot, een overname, een suggestie. Beantwoord ze in de app.';

  @override
  String get siriOpenBot => 'Open een bot';

  @override
  String get siriOpenBotDescription =>
      'Opent je chat met een van je Casama-bots.';

  @override
  String get siriOpenBotPersonDescription =>
      'Opent de chat van een Casama-bot.';

  @override
  String get siriOpenChat => 'Open een chat';

  @override
  String get siriOpenChatDescription =>
      'Opent een van je chats met een Casama-bot.';

  @override
  String get siriOpenRoutine => 'Open de bot van een routine';

  @override
  String get siriOpenRoutineDescription =>
      'Opent de bot die een van je Casama-routines uitvoert.';

  @override
  String get siriTalkDescription =>
      'Opent spraakmodus met een van je Casama-bots. Beschikbaar op de Actieknop.';

  @override
  String get siriAskGetReply => 'Vraag een bot en krijg het antwoord';

  @override
  String get siriAskGetReplyDescription =>
      'Stuurt een vraag naar een Casama-bot en geeft de antwoordtekst terug om door te gebruiken in Opdrachten.';

  @override
  String get siriGetLastReply => 'Haal het laatste antwoord op';

  @override
  String get siriGetLastReplyDescription =>
      'Geeft de nieuwste antwoordtekst terug uit een chat met een Casama-bot.';

  @override
  String get siriStartComputer => 'Start een computer';

  @override
  String get siriStartComputerDescription =>
      'Maakt na bevestiging een Casama-computer wakker.';

  @override
  String get siriComputerName => 'Computernaam';

  @override
  String get siriYourComputer => 'je Casama-computer';

  @override
  String siriStartConfirm(String computer) {
    return '$computer starten?';
  }

  @override
  String get siriOpenToStartComputer =>
      'Open Casama om je computer te starten.';

  @override
  String get siriFocusTitle => 'Casama-focusfilter instellen';

  @override
  String get siriFocusDescription =>
      'Toon alleen gekozen bots en houd tussentijdse berichten desgewenst tegen zolang deze Focus actief is.';

  @override
  String get siriFocusBots => 'Te tonen bots';

  @override
  String get siriFocusHold => 'Tussentijdse berichten tegenhouden';

  @override
  String get siriFocusShowOne => '1 bot tonen';

  @override
  String siriFocusShowMany(int count) {
    return '$count bots tonen';
  }

  @override
  String get siriFocusHoldCheckIns => 'Tussentijdse berichten tegenhouden';

  @override
  String get siriFocusAllowCheckIns => 'Tussentijdse berichten toestaan';

  @override
  String get siriFocusAllBots => 'Alle bots';

  @override
  String get siriFocusAllVisible => 'Alle bots zichtbaar';

  @override
  String get siriToolAsk => 'Vraag het een Casama-bot';

  @override
  String get siriToolAskDescription =>
      'Stel een van de Casama-bots van de persoon een vraag en geef het antwoord terug.';

  @override
  String get siriCategoryAssistants => 'Assistenten';

  @override
  String get siriToolBotDescription => 'Welke Casama-bot gevraagd moet worden.';

  @override
  String get siriToolQuestionDescription =>
      'Wat aan de bot gevraagd moet worden.';

  @override
  String get siriToolRun => 'Voer een Casama-routine uit';

  @override
  String get siriToolRunDescription =>
      'Voer een opgeslagen Casama-routine uit na bevestiging met de persoon.';

  @override
  String get siriCategoryAutomation => 'Automatisering';

  @override
  String get siriToolRoutineDescription => 'De routine om uit te voeren.';

  @override
  String siriRunWithConfirm(String routine, String bot) {
    return '$routine uitvoeren met $bot?';
  }

  @override
  String get siriToolNeeds => 'Wat in Casama op mij wacht';

  @override
  String get siriToolNeedsDescription =>
      'Controleer hoeveel goedkeuringen, overnames of suggesties er in Casama wachten.';

  @override
  String get siriOpenToCheck => 'Open Casama om te zien wat op jou wacht.';

  @override
  String get siriToolStop => 'Stop een Casama-bot';

  @override
  String get siriToolStopDescription =>
      'Stop een bot die op dit moment een taak uitvoert in Casama.';

  @override
  String get siriToolStopBotDescription => 'De bot om te stoppen.';

  @override
  String siriStoppedBot(String bot) {
    return '$bot gestopt.';
  }

  @override
  String get siriToolCall => 'Bel een Casama-bot';

  @override
  String get siriToolCallDescription =>
      'Open Casama en start een live spraakgesprek met de gekozen bot.';

  @override
  String get siriCategoryCommunication => 'Communicatie';

  @override
  String get siriToolCallBotDescription => 'De bot om te bellen.';

  @override
  String siriCalling(String bot) {
    return '$bot bellen.';
  }

  @override
  String siriBotIn(String app) {
    return 'Een bot in $app';
  }

  @override
  String get siriMe => 'Ik';

  @override
  String get siriABot => 'een bot';

  @override
  String get siriFavorited => 'Favoriet';

  @override
  String siriSentTo(String bot) {
    return 'Gestuurd naar $bot';
  }

  @override
  String get siriMessage => 'Bericht';

  @override
  String get siriNone => 'Geen';

  @override
  String get siriErrorOneBot =>
      'Casama stuurt naar één bot tegelijk. Welke bot?';

  @override
  String get siriErrorTextOnly =>
      'Siri kan woorden naar een bot sturen. Voeg bestanden, afbeeldingen en plekken toe in Casama.';

  @override
  String get siriErrorNoBot => 'Ik kon die bot niet vinden in Casama.';

  @override
  String get siriWhatShouldISend => 'Wat moet ik sturen?';

  @override
  String get siriAskCasamaBot => 'Vraag Casama-bot';

  @override
  String siriAskName(String bot) {
    return 'Vraag $bot';
  }

  @override
  String get siriAskAboutThis => 'Vraag Casama hierover';

  @override
  String siriPhraseAsk(String app) {
    return 'Vraag het $app';
  }

  @override
  String siriPhraseAskBotIn(String app) {
    return 'Vraag een bot in $app';
  }

  @override
  String siriPhraseAskNamed(String bot, String app) {
    return 'Vraag $bot in $app';
  }

  @override
  String siriPhraseTalkIn(String app) {
    return 'Praat met een bot in $app';
  }

  @override
  String siriPhraseTalkNamed(String bot, String app) {
    return 'Praat met $bot in $app';
  }

  @override
  String siriPhraseRunIn(String app) {
    return 'Voer een routine uit in $app';
  }

  @override
  String siriPhraseRunNamed(String routine, String app) {
    return 'Voer $routine uit in $app';
  }

  @override
  String siriPhraseNeedsIn(String app) {
    return 'Wat wacht op mij in $app';
  }

  @override
  String siriPhraseWaitingIn(String app) {
    return 'Wat staat te wachten in $app';
  }

  @override
  String siriPhraseAskSomething(String app) {
    return 'Vraag $app iets';
  }

  @override
  String siriPhraseRunMy(String routine, String app) {
    return 'Voer mijn $routine uit in $app';
  }

  @override
  String get siriABotSubject => 'Een bot';

  @override
  String siriBotNeedsOk(String bot) {
    return '$bot heeft je akkoord nodig.';
  }

  @override
  String siriBotNeedsTakeOver(String bot) {
    return '$bot wil dat je het overneemt.';
  }

  @override
  String siriBotHasSuggestion(String bot) {
    return '$bot heeft een suggestie.';
  }

  @override
  String siriBotNeedsYouLine(String bot) {
    return '$bot heeft je nodig.';
  }

  @override
  String get siriOneThingNeedsYou => 'Er wacht één ding op jou.';

  @override
  String siriCountThingsNeedYou(int count) {
    return 'Er wachten $count dingen op jou.';
  }

  @override
  String get siriUnlockPhone =>
      'Ontgrendel je telefoon en probeer het opnieuw.';

  @override
  String get siriGeminiOff =>
      'Gemini is uitgeschakeld voor Casama op deze telefoon (Casama → Instellingen → Privacy).';

  @override
  String get suggestionActionTurnOn => 'Aanzetten';

  @override
  String suggestionActionRemindMe(String date) {
    return 'Herinner me $date';
  }

  @override
  String get suggestionActionPickTime => 'Kies een tijd';

  @override
  String get suggestionActionPutAwayAll => 'Alles wegzetten';

  @override
  String suggestionActionPutAwayAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count ideeën wegzetten',
      one: '1 idee wegzetten',
    );
    return '$_temp0';
  }

  @override
  String get suggestionActionOpen => 'Openen';

  @override
  String get suggestionActionGotIt => 'Begrepen';

  @override
  String get suggestionActionLater => 'Later';

  @override
  String get suggestionActionSomethingElse => 'Iets anders';

  @override
  String get suggestionTurnedOn => 'Aangezet';

  @override
  String suggestionReminderSet(String date) {
    return 'Herinnering ingesteld op $date';
  }

  @override
  String get suggestionSnoozed => 'Bewaard voor later';

  @override
  String get suggestionSnoozedExpired => 'Weggezet – twee keer uitgesteld';

  @override
  String suggestionPutAwayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ideeën weggezet',
      one: '1 idee weggezet',
    );
    return '$_temp0';
  }

  @override
  String get suggestionUndo => 'Zet terug';

  @override
  String get suggestionLaterTomorrow => 'Morgenochtend';

  @override
  String get suggestionLaterEvening => 'Vanavond';

  @override
  String get suggestionLaterNextWeek => 'Volgende week';

  @override
  String suggestionMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count ideeën in de wachtrij',
      one: 'Nog 1 idee in de wachtrij',
    );
    return '$_temp0';
  }

  @override
  String botIdeasGrouped(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count ideeën',
      one: '$name · 1 idee',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutine(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count routineresultaten vandaag',
      one: '$name · 1 routineresultaat vandaag',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNotice(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count updates vandaag',
      one: '$name · 1 update vandaag',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutinePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count routineresultaten vandaag',
      one: '1 routineresultaat vandaag',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNoticePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count updates vandaag',
      one: '1 update vandaag',
    );
    return '$_temp0';
  }

  @override
  String briefSinceYesterday(String summary) {
    return 'Sinds gisteren: $summary';
  }

  @override
  String briefSincePages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagina’s',
      one: '1 pagina',
    );
    return '$_temp0';
  }

  @override
  String briefSinceRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count routineresultaten',
      one: '1 routineresultaat',
    );
    return '$_temp0';
  }

  @override
  String briefSinceUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count updates',
      one: '1 update',
    );
    return '$_temp0';
  }

  @override
  String get notifTurnOn => 'Aanzetten';

  @override
  String get notifOpen => 'Openen';

  @override
  String get notifGotIt => 'Begrepen';

  @override
  String get notifRemindMe => 'Herinner mij';

  @override
  String get notifLater => 'Later';

  @override
  String get notifBrowserChannel => 'Browsertaken';

  @override
  String notifBrowserUsing(String bot) {
    return '$bot gebruikt je browser';
  }

  @override
  String notifBrowserUsingSite(String bot, String site) {
    return '$bot gebruikt je browser · $site';
  }

  @override
  String get notifBrowserPausedBattery => 'Gepauzeerd om batterij te besparen';

  @override
  String get notifBrowserPaused => 'Browsertaak gepauzeerd';

  @override
  String get notifBrowserCarryOn => 'Open Casama om door te gaan.';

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
  String get watchTurnOn => 'Aanzetten';

  @override
  String get watchGotIt => 'Begrepen';

  @override
  String get watchRemindMe => 'Herinner';

  @override
  String get watchLater => 'Later';

  @override
  String get watchOpen => 'Openen';

  @override
  String get costModeLabel => 'Kostenweergave';

  @override
  String get costModePaid => 'Betaald';

  @override
  String get costModeEstimated => 'Geschat';

  @override
  String get costPaid => 'Betaald';

  @override
  String get costEstimatedTitle => 'Geschat';

  @override
  String get costMarginListPrices => 'Marge tegen catalogusprijzen';

  @override
  String get costFreePlan => 'Gratis-abonnement';

  @override
  String costFreePlanCalls(String count) {
    return 'Gratis-abonnement · $count aanroepen';
  }

  @override
  String costCapUsage(String used, String limit, String unit) {
    return '$used / $limit $unit';
  }

  @override
  String get costShareOfOwnServers => 'Aandeel van eigen servers';

  @override
  String costIncludedCredit(String amount) {
    return '$amount/mnd. inbegrepen';
  }

  @override
  String costAtListPrices(String amount) {
    return '$amount tegen catalogusprijzen';
  }

  @override
  String costEmptyPaidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Er is in deze $days dagen niets betaald',
      one: 'Er is op deze dag niets betaald',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyPaidRange => 'Er is in deze dagen niets betaald';

  @override
  String get costEmptyPaidFiltered =>
      'Niets betaald wat overeenkomt met deze filters';

  @override
  String costSpokenPaid(String amount) {
    return 'betaald $amount';
  }

  @override
  String costSpokenEstimated(String amount) {
    return 'geschat $amount';
  }

  @override
  String costSpendCardPaidSemantics(
    String paid,
    String charged,
    String margin,
  ) {
    return 'Uitgaven in de laatste 30 dagen: $paid betaald, $charged berekend, $margin marge tegen catalogusprijzen';
  }

  @override
  String get costTabConsumables => 'Verbruikskosten';

  @override
  String get costTabFixed => 'Vaste kosten';

  @override
  String get costSectionLabel => 'Kostensoort';

  @override
  String get costCurrencyLabel => 'Valuta';

  @override
  String get costCurrencyUsd => 'USD';

  @override
  String get costCurrencyPhp => 'PHP';

  @override
  String costFxRateNote(String rate, String date) {
    return 'Omgerekend uit USD tegen 1 USD = ₱$rate ($date).';
  }

  @override
  String costFxRateFallback(String rate) {
    return 'Omgerekend uit USD tegen 1 USD = ₱$rate (geschatte koers).';
  }

  @override
  String get costFixedMonthlyTotal => 'Maandtotaal';

  @override
  String get costFixedYearlyTotal => 'Jaartotaal';

  @override
  String get costFixedSubscriptions => 'Abonnementen';

  @override
  String get costFixedNextRenewal => 'Volgende verlenging';

  @override
  String get costFixedSummary => 'Terugkerende abonnementen en verlengingen';

  @override
  String get costFixedCycleMonthly => 'Maandelijks';

  @override
  String get costFixedCycleQuarterly => 'Per kwartaal';

  @override
  String get costFixedCycleYearly => 'Jaarlijks';

  @override
  String costFixedCycleMonths(int months) {
    return 'Elke $months maanden';
  }

  @override
  String costFixedPerMonth(String amount) {
    return '$amount/mnd.';
  }

  @override
  String costFixedPerYear(String amount) {
    return '$amount/jr.';
  }

  @override
  String costFixedPerPeriod(String amount, int months) {
    return '$amount / $months mnd.';
  }

  @override
  String costFixedRenewsOn(String date) {
    return 'Verlengt $date';
  }

  @override
  String get costFixedNoPrice => 'Prijs niet ingesteld';

  @override
  String costFixedUnpricedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zonder prijs',
      one: '1 zonder prijs',
    );
    return '$_temp0';
  }

  @override
  String get costFixedColService => 'Dienst';

  @override
  String get costFixedColPeriod => 'Factureringsperiode';

  @override
  String get costFixedColRenews => 'Volgende verlenging';

  @override
  String get costFixedColAmount => 'Bedrag';

  @override
  String get costFixedEmpty =>
      'Nog geen vaste abonnementen ingesteld. Voeg verlengingsprijzen toe bij Leveranciers.';

  @override
  String get costFixedNote =>
      'Vaste abonnementen worden beheerd bij Leveranciers en worden losgehouden van dagelijkse verbruiksuitgaven.';

  @override
  String get vendorBillingFree => 'Gratis-abonnement';

  @override
  String get vendorBillingMetered => 'Gemeten';

  @override
  String get vendorBillingFreeHelp =>
      'Gebruik stopt bij het maximum en telt als \$0 betaald.';

  @override
  String get vendorBillingMeteredHelp =>
      'Gebruik wordt betaald tegen de vastgelegde kosten.';

  @override
  String get vendorIncludedUsd => 'Maandelijks inbegrepen credit (USD)';

  @override
  String get vendorIncludedUsdHelp =>
      'Gebruik tot dit bedrag per kalendermaand telt als \$0 betaald.';

  @override
  String upgradePromptIncludedIn(String plan) {
    return 'Inbegrepen bij $plan en hoger.';
  }

  @override
  String get upgradePromptBotsTitle => 'Meer bots nodig?';

  @override
  String upgradePromptBotsBody(int count) {
    return 'Je huidige abonnement bevat maximaal $count bots. Upgrade om meer bots voor je projecten te maken.';
  }

  @override
  String get upgradePromptComputersTitle => 'Nog een cloudcomputer nodig?';

  @override
  String upgradePromptComputersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cloudcomputers',
      one: '1 cloudcomputer',
    );
    return 'Je huidige abonnement bevat $_temp0. Upgrade om meer computers tegelijk te draaien.';
  }

  @override
  String get upgradePromptProactiveTitle => 'Meer proactieve bots';

  @override
  String upgradePromptProactiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bots',
      one: '1 bot',
    );
    return 'Je huidige abonnement staat tussentijdse berichten toe voor $_temp0. Upgrade om tussentijdse berichten voor meer bots aan te zetten.';
  }

  @override
  String get upgradePromptCheckinsTitle => 'Snellere tussentijdse berichten';

  @override
  String upgradePromptCheckinsBody(int hours) {
    return 'Je huidige abonnement controleert hoogstens elke $hours uur. Upgrade voor vaker scannen.';
  }

  @override
  String get upgradePromptDomainsTitle => 'Een eigen domein gebruiken';

  @override
  String get upgradePromptDomainsFreeBody =>
      'Koppel of koop een eigen domein voor je gepubliceerde sites.';

  @override
  String upgradePromptDomainsLimitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eigen domeinen',
      one: '1 eigen domein',
    );
    return 'Je huidige abonnement bevat $_temp0. Upgrade om meer domeinen toe te voegen.';
  }

  @override
  String get upgradePromptEmailTitle => 'Meer e-mail voor bots';

  @override
  String get upgradePromptEmailAddressBody =>
      'Je hebt de limiet van je abonnement voor e-mailadressen van bots bereikt. Upgrade om meer bots hun eigen Inbox te geven.';

  @override
  String get upgradePromptEmailOutboundTitle => 'Nieuwe mensen mailen';

  @override
  String get upgradePromptEmailOutboundBody =>
      'Op het Gratis-abonnement kunnen bots antwoorden op binnenkomende e-mails. Upgrade om bots nieuwe e-mailgesprekken te laten starten.';

  @override
  String get botEmailOutboundTitle => 'Nieuwe e-mails versturen';

  @override
  String get botEmailOutboundFreeSubtitle =>
      'Alleen antwoorden op het Gratis-abonnement – upgrade om nieuwe mensen te e-mailen';

  @override
  String get creditsLowSeePlans => 'Bijna geen credits · Abonnementen bekijken';

  @override
  String get paywallRolloverReassurance =>
      'Ongebruikte credits neem je elke maand mee. Altijd opzegbaar.';

  @override
  String get payFeedbackTitle => 'Korte vraag';

  @override
  String get payFeedbackPrompt =>
      'Waarvoor zou Casama voor jou het betalen waard zijn?';

  @override
  String get payFeedbackHint =>
      'Een functie, limiet of taak waar je graag voor zou betalen…';

  @override
  String get suggestBrowserLookup =>
      'Zoek het belangrijkste technieuws van vandaag op in een browser en vat de 3 beste verhalen samen.';

  @override
  String get suggestMorningBrief =>
      'Stel mijn ochtendbriefing voor morgen om 8:00 uur in met mijn prioriteiten en het weer.';

  @override
  String bundleCardTitle(String bot) {
    return 'Het plan van $bot';
  }

  @override
  String bundleCardSubtitle(String bot) {
    return 'Om dit zelfstandig af te ronden moet $bot het volgende doen:';
  }

  @override
  String get bundleStillNeedsYou => 'Heeft je nog nodig:';

  @override
  String bundleNeverNote(String bot) {
    return '$bot kan nooit wachtwoorden of tweestapsinstellingen wijzigen, of betalen zonder te vragen.';
  }

  @override
  String get bundleAllowedUntil => 'Toegestaan tot';

  @override
  String get bundleAllowAllAndStart => 'Alles toestaan en starten';

  @override
  String bundleAllowSelected(int count) {
    return '$count toestaan en starten';
  }

  @override
  String get bundleEditLimits => 'Limieten bewerken';

  @override
  String get bundleRecipientsHint =>
      'Ontvangers (e-mailadressen gescheiden door komma\'s)';

  @override
  String get bundleDomainsHint =>
      'Domeinen (gescheiden door komma\'s, bijv. acme.com)';

  @override
  String get bundleFixConnect => 'Koppelen';

  @override
  String get bundleFixKeepAwake => 'Computer controleren';

  @override
  String get bundleFixPlans => 'Abonnementen bekijken';

  @override
  String bundleHoursOption(int hours) {
    return 'Over $hours uur';
  }

  @override
  String get bundleActiveSection => 'Tijdelijke machtigingen';

  @override
  String bundleEndsAt(String time) {
    return 'Eindigt om $time';
  }

  @override
  String get bundleEndNow => 'Nu beëindigen';

  @override
  String get bundleEndedNotice => 'Tijdelijke machtigingen beëindigd';

  @override
  String bundleLimitOnlyTo(String list) {
    return 'alleen aan $list';
  }

  @override
  String bundleLimitDomains(String list) {
    return 'op $list';
  }

  @override
  String bundleLimitFolders(String list) {
    return 'alleen in $list';
  }

  @override
  String get bundleFoldersHint =>
      'Mappen (paden of Drive-map-ID\'s gescheiden door komma\'s)';

  @override
  String bundleSummaryTitle(int done, int total) {
    return 'Zelfstandig gedaan: $done van de $total stappen';
  }

  @override
  String get bundleSummaryNothingWaited => 'Niets hoefde op je te wachten.';

  @override
  String get bundleSummaryWaitedHeader => 'Wachtte op jou';

  @override
  String bundleSummaryShowAll(int count) {
    return 'Alle $count tonen';
  }

  @override
  String get bundleSummaryApproveFinish => 'Goedkeuren en afronden';

  @override
  String get bundleSummaryApproved => 'Goedgekeurd. Nu afronden.';

  @override
  String previewCouldNotExtract(String name) {
    return 'Kon $name niet uitpakken';
  }

  @override
  String previewFilterFiles(int count) {
    return '$count bestanden filteren…';
  }

  @override
  String previewArchiveSummary(int count, String size) {
    return '$count bestanden · $size';
  }

  @override
  String get previewNoFilesHere => 'Geen bestanden hier';

  @override
  String get previewGoToPage => 'Ga naar pagina';

  @override
  String get previewCancel => 'Annuleren';

  @override
  String get previewGo => 'Ga';

  @override
  String get previewFindInDocument => 'Zoeken in document…';

  @override
  String get previewPrevMatch => 'Vorig resultaat';

  @override
  String get previewNextMatch => 'Volgend resultaat';

  @override
  String get previewCloseSearch => 'Zoekbalk sluiten';

  @override
  String get previewTocTooltip => 'Inhoudsopgave (T)';

  @override
  String get previewThumbnailsTooltip => 'Paginaminiaturen';

  @override
  String get previewSearchShortcutTooltip => 'Zoeken (⌘F)';

  @override
  String get previewZoomOut => 'Uitzoomen';

  @override
  String get previewZoomIn => 'Inzoomen';

  @override
  String get previewNightPaper => 'Nachtpapiermodus';

  @override
  String get previewContents => 'Inhoud';

  @override
  String get previewRotate90 => '90° draaien';

  @override
  String get previewRotate => 'Draaien';

  @override
  String get previewRendered => 'Weergave';

  @override
  String get previewSource => 'Broncode';

  @override
  String previewCodeLines(int count, String lang) {
    return '$count regels$lang';
  }

  @override
  String get previewSearchCode => 'Zoeken in code';

  @override
  String get previewDisableWordWrap => 'Regelafbreking uitschakelen';

  @override
  String get previewEnableWordWrap => 'Regelafbreking inschakelen';

  @override
  String get previewCopyAll => 'Alles kopiëren';

  @override
  String get previewCopied => 'Gekopieerd';

  @override
  String previewCopiedItem(String item) {
    return '$item gekopieerd';
  }

  @override
  String get previewFilterLines => 'Regels filteren…';

  @override
  String get previewRows => 'Rijen';

  @override
  String get previewSchema => 'Schema';

  @override
  String previewCouldNotOpenAttachment(String name) {
    return 'Kon bijlage $name niet openen';
  }

  @override
  String get previewMailFrom => 'Van';

  @override
  String get previewMailTo => 'Aan';

  @override
  String get previewMailCc => 'Cc';

  @override
  String get previewMailDate => 'Datum';

  @override
  String get previewEmptyMessageBody => '(Lege berichttekst)';

  @override
  String previewEventNumber(int number) {
    return 'Gebeurtenis $number';
  }

  @override
  String get previewStarts => 'Begint';

  @override
  String get previewEnds => 'Eindigt';

  @override
  String get previewLocation => 'Locatie';

  @override
  String get previewOrganizer => 'Organisator';

  @override
  String get previewPhone => 'Telefoon';

  @override
  String get previewEmail => 'E-mail';

  @override
  String get previewWeb => 'Web';

  @override
  String previewSearchTranscript(int count) {
    return 'Zoeken in transcript ($count fragmenten)…';
  }

  @override
  String get previewTranscriptCopied => 'Transcript gekopieerd';

  @override
  String get previewLineCopied => 'Regel gekopieerd';

  @override
  String get previewPause => 'Pauzeren';

  @override
  String get previewPlay => 'Afspelen';

  @override
  String get previewTypeSampleText => 'Typ voorbeeldtekst';

  @override
  String previewPxSize(int size) {
    return '$size px';
  }

  @override
  String get previewPreparingVideo => 'Videovoorbeeld voorbereiden…';

  @override
  String get previewPreparingAudio => 'Audiovoorbeeld voorbereiden…';

  @override
  String get previewVideoTruncatedNotice =>
      'Voorbeeld van eerste 5 min (720p) — Open of bewaar voor het volledige bestand';

  @override
  String previewMediaReady(String name, String size) {
    return '$name · $size voorbeeld klaar';
  }

  @override
  String get previewPlayMp4 => 'MP4-voorbeeld afspelen';

  @override
  String get previewPlayMp3 => 'MP3-voorbeeld afspelen';

  @override
  String get previewTypeLabel => 'Type';

  @override
  String get previewSizeLabel => 'Grootte';

  @override
  String get previewCopy => 'Kopiëren';

  @override
  String previewLabelCopied(String label) {
    return '$label gekopieerd';
  }

  @override
  String get previewPreparingPresentation => 'Presentatie voorbereiden…';

  @override
  String get previewPrevSlide => 'Vorige dia (←)';

  @override
  String get previewNextSlide => 'Volgende dia (→)';

  @override
  String get previewFilmstrip => 'Filmstrip (T)';

  @override
  String get previewSpeakerNotesTooltip => 'Sprekersnotities (N)';

  @override
  String get previewSlides => 'Dia\'s';

  @override
  String get previewAllPages => 'Alle pagina\'s';

  @override
  String previewSpeakerNotesTitle(int number) {
    return 'Sprekersnotities · Dia $number';
  }

  @override
  String get previewCopyNotes => 'Notities kopiëren';

  @override
  String get previewNotesCopied => 'Notities gekopieerd';

  @override
  String get previewNoSpeakerNotes => 'Geen sprekersnotities op deze dia.';

  @override
  String previewSlideTitle(int number, String title) {
    return 'Dia $number$title';
  }

  @override
  String get previewCouldNotOpenSpreadsheet => 'Kon spreadsheet niet openen';

  @override
  String get previewReturnToGrid => 'Terug naar interactief raster';

  @override
  String get previewFilterRows => 'Rijen filteren…';

  @override
  String get previewCopyCell => 'Cel kopiëren';

  @override
  String get previewNoMatchingRows => 'Geen overeenkomende rijen';

  @override
  String get previewEmptySheet => 'Leeg blad';

  @override
  String previewLoadMoreRows(int loaded, int total) {
    return 'Meer rijen laden ($loaded van $total)';
  }

  @override
  String previewSheetStatus(int rows, int cols) {
    return '$rows rijen · $cols kolommen';
  }

  @override
  String get previewGrid => 'Raster';

  @override
  String get previewPrintPdf => 'Pdf afdrukken';

  @override
  String get previewSearchSheet => 'Zoeken in blad (⌘F)';

  @override
  String get previewDiff => 'Verschillen';

  @override
  String get previewRaw => 'Onbewerkt';

  @override
  String get previewTree => 'Structuur';

  @override
  String get previewFilterKeys => 'Sleutels filteren…';

  @override
  String get previewNotebook => 'Notebook';

  @override
  String get previewRawJson => 'Onbewerkte JSON';

  @override
  String get previewCellCopied => 'Cel gekopieerd';

  @override
  String previewBackTo(String name) {
    return 'Terug naar $name';
  }

  @override
  String get previewFullScreen => 'Volledig scherm (F)';

  @override
  String get previewExitFullScreen => 'Volledig scherm verlaten (Esc)';

  @override
  String approvalAccountLabel(String account) {
    return 'Account: $account';
  }

  @override
  String get accountsSectionTitle => 'Accounts';

  @override
  String get botsWithAccessTitle => 'Bots met toegang';

  @override
  String get accountDefaultBadge => 'Standaard';

  @override
  String get accountRenameAction => 'Hernoemen';

  @override
  String get accountSetDefaultAction => 'Instellen als standaard';

  @override
  String get accountRenameTitle => 'Account hernoemen';

  @override
  String get accountLabelField => 'Accountlabel';

  @override
  String get accountLabelOptionalField => 'Accountlabel (optioneel)';

  @override
  String get accountLabelHint => 'bijv. Werk, Persoonlijk, Team';

  @override
  String addAnotherAppAccount(String app) {
    return 'Nog een $app-account toevoegen';
  }

  @override
  String disconnectAccountTitle(String name) {
    return '$name loskoppelen?';
  }

  @override
  String disconnectAccountBody(String sharedNote, String otherNote) {
    return 'Bots verliezen toegang tot dit account.$sharedNote$otherNote';
  }

  @override
  String disconnectAllAccountsTitle(int count, String app) {
    return 'Alle $count $app-accounts loskoppelen?';
  }

  @override
  String disconnectAllAccountsBody(String app) {
    return 'Bots verliezen toegang tot elk gekoppeld $app-account.';
  }

  @override
  String disconnectAllAccountsButton(int count) {
    return 'Alle $count accounts loskoppelen';
  }

  @override
  String get noConnectedAccountsForApp =>
      'Geen gekoppelde accounts voor deze app.';

  @override
  String accountsSharedWithNote(String apps) {
    return 'Accounts hier worden gedeeld met $apps.';
  }

  @override
  String botAccountAccessHelp(String app, String bot) {
    return 'Kies welke $app-accounts $bot mag gebruiken.';
  }

  @override
  String allAppAccountsToggle(String app) {
    return 'Alle $app-accounts';
  }

  @override
  String accountIdentityConnected(String identity) {
    return '$identity gekoppeld';
  }

  @override
  String accountAlreadyConnectedMessage(String app) {
    return 'Dit $app-account is al gekoppeld.';
  }

  @override
  String get tryDifferentAccount => 'Een ander account proberen';

  @override
  String connectedCountBadge(int count) {
    return '$count gekoppeld';
  }

  @override
  String moreAccountsCount(int count) {
    return '+$count meer';
  }

  @override
  String get identityConfirmBody =>
      'Dit is een gevoelige actie, dus Casama vraagt het je eerst. Ga alleen door als je dit zelf hebt gestart. Wil je hier voortaan om een pincode worden gevraagd, stel er dan een in onder App-vergrendeling.';

  @override
  String get identityConfirmTakeControlBody =>
      'Je staat op het punt deze computer te bedienen, inclusief ingelogde sites en bestanden. Ga alleen door als dit de bedoeling was. Wil je hier voortaan om een pincode worden gevraagd, stel er dan een in onder App-vergrendeling.';

  @override
  String get identityConfirmContinue => 'Doorgaan';

  @override
  String get identityCheckTimedOut => 'Niets gedaan: de controle is verlopen.';

  @override
  String get updateCheckChecking => 'Controleren op updates…';

  @override
  String updateCheckUpToDate(String version) {
    return 'Casama is bijgewerkt ($version).';
  }

  @override
  String get updateCheckFailed =>
      'Kon niet controleren op updates. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get cardProductsView => 'Bekijken';

  @override
  String cardProductsViewAt(String store) {
    return '$store bekijken';
  }

  @override
  String connectedAccountNumbered(int n) {
    return 'Account $n';
  }

  @override
  String get fullAppNeeded =>
      'Vereist de volledige Linux-app (AppImage of tar.gz) van casama.ai';

  @override
  String get fullAppNeededShort => 'volledige app';

  @override
  String get snapMicNotAllowed =>
      'Casama kan de microfoon nog niet gebruiken. Sta dit toe in App Center → Casama → Machtigingen, of voer uit: snap connect casama:audio-record';

  @override
  String get pinBot => 'Vastzetten';

  @override
  String get unpinBot => 'Losmaken';

  @override
  String get maxPinnedBots => 'Je kunt maximaal 4 bots vastzetten.';

  @override
  String get navInbox => 'Inbox';

  @override
  String needsYouUpdatesSuffix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n updates',
      one: '1 update',
    );
    return '· $_temp0';
  }

  @override
  String askBotPlaceholder(String name) {
    return 'Vraag $name';
  }

  @override
  String get mentionTip => 'Typ @ om een andere bot of app te noemen';

  @override
  String get topicsSheetTitle => 'Onderwerpen';

  @override
  String get workingEllipsis => 'Bezig…';

  @override
  String get settingsNotificationsTitle => 'Meldingen en e-mails';

  @override
  String get settingsNotificationsRow =>
      'Stille uren, pushmeldingen en e-mailupdates';

  @override
  String get settingsSecurityRow =>
      'Account, tweestapsverificatie, passkeys en app-vergrendeling';

  @override
  String get settingsAdvancedRow =>
      'Computers, geheimen, sleutels, apparaten en chatopties';

  @override
  String get settingsAdvancedInfraSection => 'Infrastructuur en sleutels';

  @override
  String get settingsAdvancedDevicesSection => 'Apparaten en schermen';

  @override
  String get settingsAdvancedChatSection => 'Gedrag van chat en app';

  @override
  String get settingsSandboxProviderTitle => 'Sandbox-provider';

  @override
  String get settingsSandboxProviderRow =>
      'Kies waar botcomputers draaien of gebruik je eigen API-sleutel';

  @override
  String get reachabilityOfflineTitle => 'Kan server niet bereiken';

  @override
  String get reachabilityDockerTitle => 'Docker draait niet';

  @override
  String get reachabilityReconnecting => 'Opnieuw verbinden…';

  @override
  String get reachabilityBackOnline => 'Weer online';

  @override
  String get reachabilityOfflineHint => 'Probeert automatisch opnieuw';

  @override
  String get reachabilityDockerHint => 'Open Docker om je server te starten';

  @override
  String get reachabilityServerOfflineHint =>
      'Controleer of de hostcomputer wakker is';

  @override
  String get reachabilityRetry => 'Opnieuw proberen';

  @override
  String get liveTrayWaitingForYou => 'Wacht op jou';

  @override
  String get liveTrayThinking => 'Denkt na…';

  @override
  String liveTrayReplyHint(String name) {
    return 'Antwoord $name…';
  }

  @override
  String get liveTrayStop => 'Stoppen';

  @override
  String get liveTrayNoMessages => 'Nog geen berichten';

  @override
  String get liveTrayExpand => 'Recente berichten tonen';

  @override
  String get liveTrayCollapse => 'Recente berichten verbergen';

  @override
  String liveTrayOpening(String target) {
    return '$target openen';
  }

  @override
  String liveTrayClicking(String target) {
    return 'Klikt op $target';
  }

  @override
  String get liveTrayTyping => 'Typt…';

  @override
  String get liveTrayReadingPage => 'Leest pagina';

  @override
  String liveTrayPressing(String key) {
    return 'Drukt op $key';
  }

  @override
  String get liveTrayUsingDesktop => 'Gebruikt bureaublad';

  @override
  String get appBrowserModeAuto => 'Slim (aanbevolen)';

  @override
  String get appBrowserModeAutoHelp =>
      'Gebruikt dit apparaat wanneer je op de desktop werkt of een site je nodig heeft; gebruikt de computer van de bot voor routines en achtergrondtaken.';

  @override
  String get sidePanelBrowser => 'Browser';

  @override
  String get liveStatusWorking => 'Aan het werk';

  @override
  String get liveStatusInControl => 'Aan het stuur';

  @override
  String get liveStatusInteractive => 'Interactief';

  @override
  String get appBrowserRequestMobileSite => 'Mobiele site opvragen';

  @override
  String get appBrowserRequestDesktopSite => 'Desktopsite opvragen';

  @override
  String appBrowserRememberedFor(String host) {
    return 'Onthouden voor $host';
  }

  @override
  String get appBrowserPageZoom => 'Paginazoom';

  @override
  String get appBrowserFindInPageItem => 'Zoeken op pagina';

  @override
  String get appBrowserFindInPage => 'Zoeken op pagina';

  @override
  String get appBrowserCopyLink => 'Link kopiëren';

  @override
  String get appBrowserLinkCopied => 'Link gekopieerd';

  @override
  String get appBrowserSharePage => 'Pagina delen';

  @override
  String get appBrowserOpenInSystemBrowser => 'Openen in systeembrowser';

  @override
  String appBrowserClearDataFor(String host) {
    return 'Gegevens voor $host wissen…';
  }

  @override
  String appBrowserClearDataForTitle(String host) {
    return 'Gegevens voor $host wissen';
  }

  @override
  String get appBrowserSettingsItem => 'Browserinstellingen';

  @override
  String get appBrowserClearBrowserData => 'Browsergegevens wissen';

  @override
  String get appBrowserClearCache => 'Cache wissen';

  @override
  String get appBrowserClearCacheHelp =>
      'Lost verouderde pagina\'s op terwijl je ingelogd blijft';

  @override
  String get appBrowserClearCookies => 'Cookies en aanmeldingen wissen';

  @override
  String get appBrowserClearCookiesHelp => 'Logt je uit bij sites';

  @override
  String get appBrowserClearStorage => 'Siteopslag wissen';

  @override
  String get appBrowserClearStorageHelp =>
      'Lokale opslag, IndexedDB en serviceworkers';

  @override
  String get appBrowserClearEverything => 'Alles wissen';

  @override
  String appBrowserClearEverythingHelp(String site) {
    return 'Cache, cookies en opslag voor $site';
  }

  @override
  String get appBrowserOptions => 'Browseropties';

  @override
  String appBrowserExternalBlocked(String scheme) {
    return 'Openen van externe app ($scheme://) geblokkeerd';
  }

  @override
  String get appBrowserOpenAnyway => 'Openen';

  @override
  String get appBrowserUserAgent => 'User-Agent';

  @override
  String get appBrowserCustomUserAgent => 'Aangepaste User-Agent';

  @override
  String get appBrowserDefaultZoom => 'Standaard paginazoom';

  @override
  String get appBrowserPageAppearance => 'Paginaweergave';

  @override
  String get appBrowserFollowCasama => 'Casama volgen';

  @override
  String get appBrowserMediaAutoplay => 'Media automatisch afspelen';

  @override
  String get appBrowserAutoplayRequireTap => 'Tik vereisen';

  @override
  String get appBrowserAutoplayAllowMuted => 'Gedempt toestaan';

  @override
  String get appBrowserDisplayIdentity => 'Weergave en identiteit';

  @override
  String get appBrowserDefaultSitesHelp =>
      'Standaard voor alle sites (ook per site aan te passen via het browsermenu)';

  @override
  String get appBrowserPrivacyContent => 'Privacy en inhoud';

  @override
  String get appBrowserBlockExternal => 'Links naar externe apps blokkeren';

  @override
  String get appBrowserBlockExternalHelp =>
      'Voorkomt dat sites je vanuit Casama doorsturen naar andere apps';

  @override
  String get appBrowserBlockPopups => 'Pop-ups blokkeren';

  @override
  String get appBrowserPopupsBlocked => 'Pop-ups worden geblokkeerd';

  @override
  String get appBrowserPopupsSameTab => 'Pop-ups openen in hetzelfde tabblad';

  @override
  String get appBrowserJavaScript => 'JavaScript';

  @override
  String get appBrowserJavaScriptHelp =>
      'Vereist voor bots om pagina\'s te lezen en te bedienen';

  @override
  String get appBrowserBlockThirdPartyCookies => 'Cookies van derden blokkeren';

  @override
  String get appBrowserBlockThirdPartyCookiesHelp =>
      'Beperkt tracking tussen sites';

  @override
  String get appBrowserSiteOverrides => 'Site-uitzonderingen';

  @override
  String get appBrowserResetOverride => 'Uitzondering herstellen';

  @override
  String get sessionExpiredMessage =>
      'Je sessie is verlopen of je moet opnieuw inloggen.';

  @override
  String get outOfCreditsUnavailableTitle => 'Gratis credits niet beschikbaar';

  @override
  String get outOfCreditsUnavailableBody =>
      'Je kunt je eigen modelsleutel toevoegen, upgraden of contact opnemen met support voor hulp.';

  @override
  String get liveClearBrowserData => 'Browsergegevens wissen…';

  @override
  String get liveGoToUrl => 'Ga naar URL';

  @override
  String get liveGoToUrlHelp => 'Opent het adres in de computerbrowser.';

  @override
  String get routineTriggerListening => 'Luistert';

  @override
  String get routineTriggerSettingUp => 'Instellen…';

  @override
  String get routineTriggerRemoving => 'Verwijderen';

  @override
  String get routineConditionLabel => 'Alleen als… (optioneel)';

  @override
  String get routineConditionHintVip =>
      'bijv. urgente klantbug of VIP-afzender';

  @override
  String get routineConditionHintInvoice =>
      'bijv. urgente klantbug of factuur boven \$500';

  @override
  String get routineCooldown => 'Afkoeltijd';

  @override
  String get routineTestTesting => 'Testen…';

  @override
  String get routineTestTrigger => 'Trigger testen';

  @override
  String get routineTestMatched =>
      'Testgebeurtenis komt overeen — deze routine zou starten.';

  @override
  String routineTestSkipped(String reason) {
    return 'Testgebeurtenis overgeslagen ($reason).';
  }

  @override
  String get routineRevealSecret => 'Geheim tonen';

  @override
  String get routineSecretCopiedOnce =>
      'Ondertekeningsgeheim gekopieerd naar klembord (eenmalig getoond).';

  @override
  String get routineRotateSecret => 'Geheim vernieuwen';

  @override
  String get routineSecretRotated =>
      'Nieuw ondertekeningsgeheim gekopieerd naar klembord.';

  @override
  String get routineRecentEvents => 'Recente gebeurtenissen';

  @override
  String get routineNoEvents => 'Nog geen gebeurtenissen ontvangen.';

  @override
  String get routineNudgeEvent =>
      'Direct reageren zonder lege runs — overstappen op een gebeurtenistrigger?';

  @override
  String get routineNudgeUse => 'Gebeurtenis gebruiken';

  @override
  String get routineNoAppTriggers =>
      'Koppel een app (Gmail, GitHub, Slack, Typeform, HubSpot…) onder Apps om routines te triggeren op realtime app-gebeurtenissen.';

  @override
  String get routineAppEvent => 'App-gebeurtenis';

  @override
  String get routineDeviceEvent => 'Apparaatgebeurtenis';

  @override
  String get routineTargetPlace => 'Naam van plek (bijv. Thuis, Werk)';

  @override
  String get routineTargetApp => 'App-naam';

  @override
  String get routineTargetFolder => 'Mapnaam (bijv. Downloads)';

  @override
  String get routineTargetSite => 'Website-host (bijv. github.com)';

  @override
  String get routineTargetGeneric => 'Doel';

  @override
  String get routineFilePattern => 'Bestandspatroon (optioneel, bijv. *.pdf)';

  @override
  String get routineWebhookFormat => 'Webhook-formaat';

  @override
  String get routineWebhookStandard => 'Standard Webhooks (aanbevolen)';

  @override
  String get routineWebhookBearer => 'Bearer-token';

  @override
  String get sandboxByoTitle => 'Eigen sandbox-provider gebruiken';

  @override
  String get sandboxByoHelp =>
      'Kies waar nieuwe botcomputers draaien. Computers met je eigen API-sleutel worden rechtstreeks door die provider gefactureerd en kosten \$0 aan Casama-computeruren.';

  @override
  String get sandboxByoDisabled =>
      'Eigen sandbox-providers zijn momenteel uitgeschakeld door de beheerder van deze server.';

  @override
  String get sandboxRunOn => 'Nieuwe computers draaien op';

  @override
  String sandboxDefaultProvider(String provider) {
    return 'Standaard ($provider)';
  }

  @override
  String get sandboxHideManualKey => 'Handmatige API-sleutelvelden verbergen';

  @override
  String sandboxConnectWithKey(String provider) {
    return 'Of koppel in plaats daarvan met een $provider-API-sleutel';
  }

  @override
  String get sandboxTestConnection => 'Verbinding testen';

  @override
  String get sandboxSavedKeep => 'Opgeslagen — laat leeg om te behouden';

  @override
  String get sandboxAdminTitle => 'Sandbox-provider (Computers)';

  @override
  String get sandboxAdminAllowOwn =>
      'Werkruimtes toestaan een eigen sandbox-API-sleutel te gebruiken';

  @override
  String get sandboxAdminDefaultProvider =>
      'Standaardprovider voor nieuwe computers';

  @override
  String get sandboxAdminDefaultDocker => 'Standaard (Docker / .env)';

  @override
  String get sandboxAdminSave => 'Sandbox-instellingen opslaan';

  @override
  String sandboxSignInWith(String provider) {
    return 'Inloggen met $provider';
  }

  @override
  String sandboxReauthHelp(String provider) {
    return 'Je koppeling met $provider is verlopen of verbroken. Log opnieuw in met $provider om computers weer te laten draaien.';
  }

  @override
  String sandboxConnectedHelp(String provider) {
    return 'Casama vernieuwt je toegang tot $provider automatisch. Geen API-sleutel nodig om te kopiëren of te vernieuwen.';
  }

  @override
  String sandboxConnectHelp(String provider) {
    return 'Koppel je $provider-account met één klik zonder een API-sleutel te kopiëren. Jij kiest welke machtigingen Casama krijgt.';
  }

  @override
  String sandboxMissingScopes(String scopes) {
    return 'Ontbrekende machtigingen: $scopes. Koppel opnieuw en laat ze geselecteerd zodat Casama computers kan starten en stoppen.';
  }

  @override
  String sandboxWaitingSignIn(String provider) {
    return 'Wachten op inloggen bij $provider in je browser…';
  }

  @override
  String sandboxReconnectWith(String provider) {
    return 'Opnieuw koppelen met $provider';
  }

  @override
  String get openLinkInCasama => 'Openen in Casama';

  @override
  String limitOfferDaily(String plan, String to, String from) {
    return '$plan: $to per dag in plaats van $from';
  }

  @override
  String limitOfferSteps(String plan, int to, int from) {
    return '$plan: $to stappen per run in plaats van $from';
  }

  @override
  String limitOfferPerMonth(String price) {
    return '$price / maand';
  }

  @override
  String limitOfferGet(String plan) {
    return 'Neem $plan';
  }

  @override
  String limitOfferTry(String plan, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Probeer $plan $days dagen gratis',
      one: 'Probeer $plan 1 dag gratis',
    );
    return '$_temp0';
  }

  @override
  String get limitOfferSeeAll => 'Alle abonnementen bekijken';

  @override
  String appBrowserOtherBotUsing(String bot) {
    return '$bot gebruikt deze browser';
  }

  @override
  String appBrowserOtherBotNeedsYou(String bot) {
    return '$bot heeft je nodig in deze browser';
  }

  @override
  String appBrowserOtherBotWantsSite(String site) {
    return 'Wil $site openen';
  }

  @override
  String appBrowserLastUsedBy(String bot) {
    return 'Laatst gebruikt door $bot';
  }

  @override
  String appBrowserLastUsedByOn(String bot, String site) {
    return 'Laatst gebruikt door $bot op $site';
  }

  @override
  String appBrowserOpenBotChat(String bot) {
    return 'Open $bot';
  }

  @override
  String get appBrowserShowPage => 'Pagina tonen';

  @override
  String get screenHeldYouInControl => 'Jij hebt de controle';

  @override
  String screenHeldHandsBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Geeft over $minutes minuten vanzelf terug',
      one: 'Geeft over 1 minuut vanzelf terug',
    );
    return '$_temp0';
  }

  @override
  String get screenHeldHandsBackSoon => 'Geeft binnen een minuut vanzelf terug';

  @override
  String computerInUseOtherChat(String name) {
    return '$name gebruikt deze computer voor een andere chat';
  }

  @override
  String get computerErrorSnapshotMissing =>
      'De computer kon de laatste momentopname niet herstellen. Opnieuw proberen start hem vers opnieuw.';

  @override
  String get computerErrorFileMissing =>
      'Een bestand dat deze computer nodig heeft, is niet gevonden. Opnieuw proberen start hem vers opnieuw.';

  @override
  String get updatesManagedByMicrosoftStore =>
      'Updates worden beheerd via de Microsoft Store.';

  @override
  String get linuxCloseConfirmTitle => 'Casama sluiten?';

  @override
  String get linuxCloseConfirmBody =>
      'Er is geen systeemvak beschikbaar op dit bureaublad, dus als je dit venster sluit, sluit Casama af. Bots op je server blijven doorwerken, maar je ziet geen live updates of meldingen totdat je Casama weer opent.';

  @override
  String get linuxCloseConfirmCancel => 'Open houden';

  @override
  String get inviteSheetTitle => 'Stuur je uitnodiging';

  @override
  String get inviteSheetSubtitle => 'Kies hoe je hem wilt versturen.';

  @override
  String inviteSheetSubtitleNamed(String name) {
    return 'Voor $name. Kies hoe je hem wilt versturen.';
  }

  @override
  String get inviteCardHeadline => 'Je bent uitgenodigd voor Casama';

  @override
  String inviteCardHeadlineNamed(String name) {
    return '$name, je bent uitgenodigd voor Casama';
  }

  @override
  String inviteCardPerkBonus(String amount) {
    return 'En $amount gratis gebruik na de eerste chat';
  }

  @override
  String get inviteCardPerkScarce =>
      'Sla de wachtlijst over en ga meteen aan de slag';

  @override
  String get inviteCardPerk =>
      'AI-collega\'s die dingen voor je gedaan krijgen';

  @override
  String get inviteSendWhatsApp => 'WhatsApp';

  @override
  String get inviteSendTelegram => 'Telegram';

  @override
  String get inviteSendMessages => 'Berichten';

  @override
  String get inviteSendEmail => 'E-mail';

  @override
  String get inviteSendMore => 'Meer';

  @override
  String get inviteSendFailed =>
      'Kon die app niet openen. Kies hem in plaats daarvan via Meer.';

  @override
  String get inviteEmailSubject => 'Je uitnodiging voor Casama';

  @override
  String get inviteStory => 'Delen in Verhaal';

  @override
  String get inviteStoryHelp =>
      'Een afbeelding met je QR-code, voor Verhalen en Status';

  @override
  String get inviteQr => 'QR-code tonen';

  @override
  String get inviteQrHelp => 'Voor een vriend die naast je staat';

  @override
  String get inviteContacts => 'Uit Contacten';

  @override
  String get inviteContactsHelp =>
      'Kies een vriend. De gegevens blijven op dit apparaat.';

  @override
  String get inviteCopyLinkHelp => 'Plak hem waar je maar wilt';

  @override
  String get inviteWatchFilm => 'Bekijk de Casama-film';

  @override
  String get inviteStoryHeadline =>
      'Ik heb een Casama-uitnodiging voor je bewaard';

  @override
  String inviteStoryHeadlineNamed(String name) {
    return '$name, ik heb een Casama-uitnodiging voor je bewaard';
  }

  @override
  String get inviteStoryScan => 'Scan om je aan te melden';

  @override
  String get inviteStoryShare => 'Afbeelding delen';

  @override
  String get inviteStoryPick => 'Veeg om een afbeelding te kiezen';

  @override
  String get inviteStoryFailed =>
      'Kon de afbeelding niet maken. Probeer het opnieuw.';

  @override
  String get inviteQrTitle => 'Scan om je aan te melden bij Casama';

  @override
  String get inviteQrBody =>
      'Laat je vriend dit scannen met de camera van zijn telefoon.';

  @override
  String inviteQrCode(String code) {
    return 'Code $code';
  }

  @override
  String get inviteQrShare => 'QR-code delen';

  @override
  String get inviteQrClose => 'Sluiten';

  @override
  String inviteContactsTitle(String name) {
    return 'Sturen naar $name';
  }

  @override
  String get inviteContactsTitlePlain => 'Stuur je uitnodiging';

  @override
  String get inviteContactsBody =>
      'De naam komt op de uitnodigingspagina te staan. Verder verlaat niets dit apparaat.';

  @override
  String get inviteContactsNone =>
      'Dit contact heeft geen telefoonnummer of e-mailadres. Kies een andere manier om de uitnodiging te versturen.';

  @override
  String get inviteContactsDenied =>
      'Casama kan je contacten niet zien. Je kunt dit toestaan in Instellingen.';

  @override
  String get inviteContactsOpenSettings => 'Instellingen openen';

  @override
  String get inviteStatJoined => 'Aangemeld';

  @override
  String get inviteStatQualified => 'Gekwalificeerd';

  @override
  String get inviteStatEarned => 'Verdiend';

  @override
  String get inviteStatLeft => 'Uitnodigingen over';

  @override
  String get settingsFilm => 'Bekijk de Casama-film';

  @override
  String get settingsWordsFilm =>
      'intro video film rondleiding demo trailer over wat is casama';

  @override
  String get madeWithCasama => 'Gemaakt met Casama';

  @override
  String get runReelOffer => 'Deel een stappenreeks';

  @override
  String runReelOfferHint(String bot) {
    return 'Maak een korte video van wat $bot op zijn scherm deed';
  }

  @override
  String runReelSubtitle(String bot) {
    return 'Een korte, versnelde video van $bot aan het werk.';
  }

  @override
  String runReelPrivacy(String bot) {
    return 'Dit laat zien wat er op het scherm van $bot stond. Controleer het voordat je deelt.';
  }

  @override
  String runReelMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count momenten',
      one: '1 moment',
    );
    return '$_temp0';
  }

  @override
  String get runReelWide => 'Breed';

  @override
  String get runReelTall => 'Hoog';

  @override
  String get runReelMake => 'Video maken';

  @override
  String get runReelSending => 'Afbeeldingen versturen…';

  @override
  String get runReelRendering => 'Video maken…';

  @override
  String get runReelReady => 'Je stappenreeks is klaar';

  @override
  String get runReelShare => 'Delen';

  @override
  String get runReelSave => 'Opslaan';

  @override
  String runReelShareText(String bot, String link) {
    return 'Kijk hoe $bot het doet in Casama. Neem je eigen bot: $link';
  }

  @override
  String runReelShareTextNoLink(String bot) {
    return 'Kijk hoe $bot het doet in Casama.';
  }

  @override
  String get runReelLimit =>
      'Dat waren alle stappenreeksen voor vandaag. Morgen kun je er weer meer maken.';

  @override
  String get runReelFailed =>
      'De video kon niet worden gemaakt. Probeer het zo meteen opnieuw.';

  @override
  String get runReelBusy =>
      'Stappenreeksen zijn nu erg druk bezet. Probeer het over een minuut opnieuw.';

  @override
  String get runReelOffline =>
      'Je bent offline. Maak verbinding en probeer het opnieuw.';

  @override
  String get runReelUnavailable =>
      'Video\'s kunnen hier niet worden gemaakt, dus je kunt in plaats daarvan de laatste afbeelding delen.';

  @override
  String get runReelSharePicture => 'Afbeelding delen';

  @override
  String get runReelTryAgain => 'Opnieuw proberen';

  @override
  String shareMomentTitle(String bot) {
    return 'Iemand laten zien wat $bot heeft gemaakt?';
  }

  @override
  String get shareMomentSiteBody =>
      'Je site staat live en iedereen kan hem openen.';

  @override
  String shareMomentFileBody(String name) {
    return '$name is klaar.';
  }

  @override
  String shareMomentRunBody(String bot, int minutes) {
    return '$bot heeft $minutes minuten op zijn scherm gewerkt. Deel een stappenreeks ervan.';
  }

  @override
  String get shareMomentShare => 'Delen';

  @override
  String get shareMomentNotNow => 'Niet nu';

  @override
  String shareMomentSiteText(String bot, String url) {
    return '$bot heeft dit voor mij gemaakt in Casama: $url';
  }

  @override
  String shareMomentFileText(String bot) {
    return '$bot heeft dit voor mij gemaakt in Casama.';
  }

  @override
  String shareMadeWithCasama(String link) {
    return 'Gemaakt met Casama: $link';
  }

  @override
  String get setappMembershipTitle => 'Casama op Setapp';

  @override
  String get setappMembershipRow => 'Inbegrepen bij je Setapp-lidmaatschap';

  @override
  String get setappMembershipIntro =>
      'Casama hoort bij je Setapp-lidmaatschap, dus je hoeft hier niets te kopen en geen abonnement te kiezen.';

  @override
  String get setappIncludedTitle => 'Wat bij je lidmaatschap is inbegrepen';

  @override
  String get setappIncludedLocal =>
      'Lokale modellen: draai Ollama, LM Studio of vLLM op deze Mac, zonder limiet en zonder kosten.';

  @override
  String get setappIncludedKeys =>
      'Je eigen sleutels: gebruik OpenAI, Anthropic, Gemini of OpenRouter tegen hun eigen tarieven.';

  @override
  String get setappIncludedSandbox =>
      'Je eigen sandboxes: draai botcomputers bij een provider waarvoor je al betaalt.';

  @override
  String get setappIncludedServer =>
      'Je eigen server: installeer Casama met één klik op deze Mac of elke computer die van jou is.';

  @override
  String get setappIncludedCloud =>
      'Het gratis tegoed van Casama Cloud, om bots en computers zonder verdere instellingen uit te proberen.';

  @override
  String get setappLimitTitle =>
      'Je hebt het gratis tegoed van Casama Cloud opgebruikt';

  @override
  String get setappLimitBody =>
      'Je Setapp-lidmaatschap dekt de app. Het gratis tegoed van Casama Cloud is voor nu op en wordt vanzelf aangevuld. Om meteen door te gaan, gebruik je een modelsleutel, een lokaal model of je eigen server.';

  @override
  String setappLimitBodyReason(String reason) {
    return '$reason Je Setapp-lidmaatschap dekt de app. Om meteen door te gaan, gebruik je een modelsleutel, een lokaal model of je eigen server.';
  }

  @override
  String get setappAddKey => 'Modelsleutel toevoegen';

  @override
  String get setappOwnSandbox => 'Eigen sandbox gebruiken';

  @override
  String get setappOwnServer => 'Eigen server draaien';

  @override
  String upgradeBannerTryPlus(int days) {
    return 'Probeer Casama Plus $days dagen gratis';
  }

  @override
  String get upgradeBannerTryPlusBody =>
      '20x dagelijkse capaciteit, 10 bots en 30 uur cloudcomputertijd.';

  @override
  String get upgradeBannerPlus => 'Upgraden naar Casama Plus';

  @override
  String get upgradeBannerPlusBody =>
      'Meer dagelijkse capaciteit, tot 10 bots en cloudcomputertijd.';

  @override
  String get paywallHeroLimitTitle => 'Ga door met meer dagelijkse ruimte';

  @override
  String paywallHeroLimitSubtitleTrial(String plan, int days) {
    return '$plan verhoogt je daglimiet en bevat $days dagen gratis om het te proberen.';
  }

  @override
  String paywallHeroLimitSubtitle(String plan) {
    return '$plan verhoogt je daglimiet zodat je bots langere taken kunnen afronden.';
  }

  @override
  String get paywallHeroOnboardingTitle => 'Ontgrendel je volledige AI-team';

  @override
  String get paywallHeroOnboardingSubtitle =>
      'Geef je bots een eigen cloudcomputer, dagelijkse routines en 20x meer ruimte om te werken.';

  @override
  String paywallHeroFeatureTitle(String plan) {
    return 'Ontgrendelen met $plan';
  }

  @override
  String get paywallHeroDefaultTitle => 'Meer ruimte voor je bots om te werken';

  @override
  String get paywallHeroDefaultSubtitle =>
      'Hogere daglimieten, eigen cloudcomputers en proactieve routines die draaien terwijl jij weg bent.';

  @override
  String paywallFactDailyLimit(String amount) {
    return 'Daglimiet van $amount/dag';
  }

  @override
  String paywallFactDailyLimitMultiple(int mult, String amount) {
    return '${mult}x daglimiet ($amount/dag)';
  }

  @override
  String paywallFactTasks(int count) {
    return '~$count taken / maand';
  }

  @override
  String paywallFactProactive(int count) {
    return '$count proactief';
  }

  @override
  String get paywallDiffHeaderFeature => 'Inbegrepen';

  @override
  String get paywallDiffHeaderFree => 'Gratis';

  @override
  String get paywallDiffDailyLimit => 'Dagelijkse cloudlimiet';

  @override
  String get paywallDiffBots => 'Bots';

  @override
  String get paywallDiffComputer => 'Cloudcomputer';

  @override
  String get paywallDiffCheckins => 'Proactieve berichten';

  @override
  String paywallEveryHours(int hours) {
    return 'Elke $hours u';
  }

  @override
  String get paywallTimelineTitle => 'Zo werkt je gratis proefperiode';

  @override
  String get paywallTimelineTodayTitle => 'Vandaag — \$0 verschuldigd';

  @override
  String paywallTimelineTodayBody(String plan) {
    return 'Direct toegang tot $plan: hogere daglimieten, meer bots en cloudcomputertijd.';
  }

  @override
  String paywallTimelineMidTitle(int day) {
    return 'Dag $day — Geen druk';
  }

  @override
  String get paywallTimelineMidBodyWeb =>
      'Annuleer op elk moment met 1 tik vóór het einde van je proefperiode en betaal niets.';

  @override
  String get paywallTimelineMidBodyStore =>
      'Annuleer op elk moment in je store-instellingen vóór verlenging.';

  @override
  String paywallTimelineEndTitle(int days) {
    return 'Dag $days — Abonnement start';
  }

  @override
  String paywallTimelineEndBody(String price) {
    return '$price, tenzij je vooraf annuleert.';
  }

  @override
  String paywallTimelineTrialCapNote(String trialCap, String paidCap) {
    return 'Proefperiode bevat een cloudlimiet van $trialCap/dag; $paidCap/dag zodra je geabonneerd bent.';
  }

  @override
  String get paywallTrustTrial =>
      'Vandaag \$0 verschuldigd · Altijd opzegbaar · Behoud je bots & geschiedenis';

  @override
  String get paywallTrustPaid =>
      'Altijd opzegbaar · Ongebruikte credits schuiven door · Behoud je geschiedenis';

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingGetStarted => 'Mijn eerste doel kiezen';

  @override
  String get onboardingIntroSlide1Title => 'Een bot met een eigen computer';

  @override
  String get onboardingIntroSlide1Body =>
      'Casama geeft niet alleen antwoord. Je bots openen echte websites, voeren code uit en bouwen pagina\'s op hun eigen cloudcomputer.';

  @override
  String get onboardingIntroChipBrowser => 'Live browser';

  @override
  String get onboardingIntroChipComputer => 'Cloudcomputer';

  @override
  String get onboardingIntroChipDocs => 'Docs & pagina\'s';

  @override
  String get onboardingIntroSlide2Title => 'Verbonden met je echte tools';

  @override
  String get onboardingIntroSlide2Body =>
      'Koppel Gmail, Calendar, GitHub, Slack of Drive met één tik zodat je bots echt werk kunnen lezen, opstellen en ordenen.';

  @override
  String get onboardingIntroSlide3Title => 'Werkt terwijl jij weg bent';

  @override
  String get onboardingIntroSlide3Body =>
      'Stel één keer een ochtendoverzicht, prijsalert of inboxcheck in. Je team voert het volgens schema uit en seint je in wanneer het telt.';

  @override
  String get onboardingIntroChipBrief => 'Ochtendoverzicht';

  @override
  String get onboardingIntroChipPrice => 'Prijsalert';

  @override
  String get onboardingIntroChipInbox => 'Inboxcheck';

  @override
  String get onboardingGoalTitle => 'Waarmee moet je eerste bot helpen?';

  @override
  String get onboardingGoalSubtitle =>
      'Kies er één zodat we starttaken voor je kunnen klaarzetten. Je kunt dit alles op elk moment doen.';

  @override
  String get onboardingGoalMorningTitle => 'Mijn dag & inbox beheren';

  @override
  String get onboardingGoalMorningBody =>
      'Ochtendoverzichten, agendavoorbereiding en e-mailsamenvattingen';

  @override
  String get onboardingGoalResearchTitle => 'Voor mij browsen & onderzoeken';

  @override
  String get onboardingGoalResearchBody =>
      'Opties vergelijken, live sites checken en prijzen volgen';

  @override
  String get onboardingGoalBuildTitle => 'Pagina\'s, docs & code bouwen';

  @override
  String get onboardingGoalBuildBody =>
      'Presentaties, websites, scripts en pdf\'s maken';

  @override
  String get onboardingGoalOrganizeTitle => 'Mijn leven georganiseerd houden';

  @override
  String get onboardingGoalOrganizeBody =>
      'Herinneringen, reizen, pakketten en dagelijkse to-do\'s';

  @override
  String get postValueOfferTitle => 'Beviel dat? Geef je bot 20x meer ruimte.';

  @override
  String postValueOfferSubtitle(int days) {
    return 'Gratis bevat \$0,25/dag. Probeer Plus $days dagen gratis om het hele team te ontgrendelen.';
  }

  @override
  String get postValueOfferSubtitleNoTrial =>
      'Gratis bevat \$0,25/dag. Upgrade naar Plus om het hele team te ontgrendelen.';

  @override
  String get postValueOfferBullet1 =>
      '20x hogere dagcapaciteit (\$5/dag, \$1/dag tijdens proefperiode)';

  @override
  String get postValueOfferBullet1NoTrial =>
      '20x hogere dagcapaciteit (\$5/dag vs. \$0,25/dag bij Gratis)';

  @override
  String get postValueOfferBullet2 =>
      'Elke maand 30 uur cloudcomputer & live browser';

  @override
  String get postValueOfferBullet3 =>
      'Tot 10 bots en proactieve routines elke 3 uur';

  @override
  String postValueOfferPrimaryTrial(int days) {
    return 'Start gratis proefperiode van $days dagen';
  }

  @override
  String get postValueOfferPrimary => 'Plus-abonnementen bekijken';

  @override
  String get postValueOfferSecondary => 'Doorgaan met Gratis';

  @override
  String get usagePillTryPlus => 'Probeer Plus';

  @override
  String get usagePillUpgrade => 'Upgraden';

  @override
  String usagePillNearCap(int pct) {
    return '$pct% vandaag · Probeer Plus';
  }

  @override
  String usagePillNearCapNoTrial(int pct) {
    return '$pct% vandaag · Upgraden';
  }

  @override
  String get firstReplyConnectNudge =>
      'Koppel Gmail of Calendar zodat je bot met je echte planning kan werken';

  @override
  String get firstReplyConnectAction => 'App koppelen';

  @override
  String upgradePromptTryTier(String tier, int days) {
    return 'Probeer $tier $days dagen gratis';
  }

  @override
  String get onboardingIntroChipApprovals => 'Vraagt eerst';

  @override
  String get onboardingWatchOverview => 'Bekijk het overzicht van 60 sec.';

  @override
  String onboardingWatchDemo(int seconds) {
    return 'Bekijk demo van $seconds sec.';
  }

  @override
  String get notificationsPrimerContextualBody =>
      'We sturen je een melding als je bot een taak afrondt, een routine uitvoert of jouw goedkeuring nodig heeft.';

  @override
  String get paywallContinueFree => 'Doorgaan met Gratis';

  @override
  String get paywallHeroGoalMorningTitle =>
      'Laat je ochtendoverzicht en inbox op de automatische piloot draaien';

  @override
  String get paywallHeroGoalResearchTitle => 'Geef je bot 30 uur live browsen';

  @override
  String get paywallHeroGoalBuildTitle =>
      'Bouw en publiceer met 20× meer dagelijkse ruimte';

  @override
  String get paywallHeroGoalOrganizeTitle =>
      'Houd je hele week soepel op koers';

  @override
  String get starterCapDailyRoutine => 'Routine';

  @override
  String get starterCapConnectsGmail => 'Gmail';

  @override
  String get starterCapGoogleCalendar => 'Agenda';

  @override
  String get starterCapLiveBrowser => 'Live browser';

  @override
  String get starterCapPriceWatch => 'Prijsalert';

  @override
  String get starterCapDeepResearch => 'Onderzoek';

  @override
  String get starterCapLiveWebsite => 'Website';

  @override
  String get starterCapSlidesPdf => 'Dia\'s';

  @override
  String get starterCapConnectsGithub => 'GitHub';

  @override
  String get starterCapSmartReminders => 'Inplannen';

  @override
  String get starterCrewsCardTitle => 'Ontdek starterteams';

  @override
  String get starterCrewsCardSubtitle =>
      'Voeg kant-en-klare bots toe voor werk, onderzoek of privé';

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
  String get paywallCoreBestValue => 'Beste waarde';

  @override
  String paywallCoreSavePercent(int percent) {
    return 'Bespaar $percent%';
  }

  @override
  String get paywallCoreTrialToggleOn => 'Gratis proefperiode ingeschakeld';

  @override
  String get paywallCoreTrialToggleOff => 'Gratis proefperiode inschakelen';

  @override
  String get paywallCoreMorePlans => 'Meer abonnementen';

  @override
  String get paywallCoreFewerPlans => 'Minder abonnementen';

  @override
  String get paywallCoreCancelAnytime => 'Altijd opzegbaar.';

  @override
  String paywallCoreTrialFreeShort(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen gratis',
      one: '1 dag gratis',
    );
    return '$_temp0';
  }

  @override
  String paywallCorePricePerWeek(String price) {
    return '$price/week';
  }

  @override
  String paywallCorePricePerMonth(String price) {
    return '$price/maand';
  }

  @override
  String paywallCorePricePerYear(String price) {
    return '$price/jaar';
  }

  @override
  String paywallCoreStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Start $days dagen gratis proefperiode',
      one: 'Start 1 dag gratis proefperiode',
    );
    return '$_temp0';
  }

  @override
  String get paywallCoreStartTrialGeneric => 'Start gratis proefperiode';

  @override
  String paywallCoreCtaTrialTerms(String zero, String price) {
    return 'Vandaag $zero, daarna $price. Op elk moment opzegbaar.';
  }

  @override
  String paywallCoreCtaRenewingTerms(String price) {
    return '$price. Op elk moment opzegbaar.';
  }

  @override
  String get paywallCoreTimelineToday => 'Vandaag';

  @override
  String get paywallCoreTimelineTodayBody => 'Volledige toegang ontgrendeld';

  @override
  String paywallCoreTimelineDay(int day) {
    return 'Dag $day';
  }

  @override
  String paywallCoreTimelineBillingBody(String price) {
    return '$price in rekening gebracht, zeg eerder op om niets te betalen';
  }

  @override
  String get paywallCorePrivacy => 'Privacy';

  @override
  String get paywallCoreTerms => 'Voorwaarden';

  @override
  String get paywallCoreDisclosureFreeTier =>
      'Basisfuncties zijn gratis. Je betaalt alleen voor premiumfuncties.';

  @override
  String paywallCoreDisclosure(
    String charge,
    String price,
    String cancellation,
  ) {
    return '$charge Je abonnement wordt automatisch verlengd voor $price, tenzij je opzegt voordat de proefperiode of huidige factureringsperiode eindigt. Zeg op elk moment op via $cancellation om de volgende afschrijving te voorkomen. Dagprijzen of andere vergelijkbare prijzen dienen alleen ter vergelijking; het volledige factuurbedrag hierboven wordt in rekening gebracht.';
  }

  @override
  String paywallCoreDisclosureTrialCharge(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$days dagen gratis proefperiode, daarna $price. Tijdens de gratis proefperiode hoef je niets te betalen.',
      one:
          '1 dag gratis proefperiode, daarna $price. Tijdens de gratis proefperiode hoef je niets te betalen.',
    );
    return '$_temp0';
  }

  @override
  String paywallCoreDisclosurePurchaseCharge(String price) {
    return 'Vanaf het moment van aankoop wordt $price in rekening gebracht.';
  }

  @override
  String paywallCoreCancelStore(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'de abonnementsinstellingen van je App Store',
      'google_play': 'de abonnementsinstellingen van Google Play',
      'other': 'de abonnementsinstellingen van je winkel',
    });
    return '$_temp0';
  }

  @override
  String get defaultAssistant => 'Standaardassistent';

  @override
  String get defaultAssistantHelp =>
      'Stel Casama in als je standaard AI-assistent op Android.';

  @override
  String get defaultAssistantActive =>
      'Casama is je standaard digitale assistent.';
}
