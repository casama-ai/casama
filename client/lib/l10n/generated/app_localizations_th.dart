// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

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
  String get tabTitleChat => 'แชท';

  @override
  String get tabTitleCall => 'โทร';

  @override
  String get tabTitleProject => 'โปรเจกต์';

  @override
  String get tabTitleGroupChat => 'แชทกลุ่ม';

  @override
  String get loading => 'กำลังโหลด…';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get keepGoing => 'ทำต่อ';

  @override
  String get keepGoingMessage => 'ทำต่อจากจุดที่หยุดไว้';

  @override
  String get startOver => 'เริ่มใหม่';

  @override
  String get continueRunHint =>
      'ทำต่อจากจุดที่หยุดไว้ด้วยงบประมาณใหม่ แทนการเริ่มคำขอใหม่ทั้งหมด';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get save => 'บันทึก';

  @override
  String get delete => 'ลบ';

  @override
  String get edit => 'แก้ไข';

  @override
  String get close => 'ปิด';

  @override
  String get create => 'สร้าง';

  @override
  String get continueLabel => 'ทำต่อ';

  @override
  String get somethingWentWrong => 'เกิดข้อผิดพลาดบางอย่าง';

  @override
  String get errorViewHint => 'ลองรีสตาร์ทแอปเพื่อแก้ไข';

  @override
  String get signInTitle => 'ลงชื่อเข้าใช้ Casama';

  @override
  String get signUpTitle => 'สร้างบัญชี';

  @override
  String get email => 'อีเมล';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get signIn => 'ลงชื่อเข้าใช้';

  @override
  String get signUp => 'สร้างบัญชี';

  @override
  String get haveAccount => 'มีบัญชีอยู่แล้ว? ลงชื่อเข้าใช้';

  @override
  String get needAccount => 'ยังไม่มีบัญชี? สร้างบัญชี';

  @override
  String get magicLink => 'ส่งลิงก์ลงชื่อเข้าใช้ทางอีเมล';

  @override
  String get magicLinkSent => 'ตรวจสอบลิงก์ลงชื่อเข้าใช้ในอีเมลของคุณ';

  @override
  String get continueWithGoogle => 'ดำเนินการต่อด้วย Google';

  @override
  String get continueWithApple => 'ดำเนินการต่อด้วย Apple';

  @override
  String get continueWithEmail => 'ดำเนินการต่อด้วยอีเมล';

  @override
  String get moreSignInOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get usePasswordInstead => 'ใช้รหัสผ่านแทน';

  @override
  String get checkInboxTitle => 'ตรวจสอบกล่องข้อความของคุณ';

  @override
  String checkInboxBody(String email) {
    return 'เราส่งลิงก์ลงชื่อเข้าใช้และรหัส 6 หลักไปยัง $email แล้ว แตะลิงก์หรือกรอกรหัสที่นี่';
  }

  @override
  String get emailCodeLabel => 'รหัส 6 หลัก';

  @override
  String get resendLink => 'ส่งอีกครั้ง';

  @override
  String resendLinkIn(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'ส่งอีกครั้งใน $secondsString วินาที';
  }

  @override
  String get useDifferentEmail => 'ใช้อีเมลอื่น';

  @override
  String get authWrongPassword =>
      'อีเมลและรหัสผ่านไม่ตรงกัน ลองอีกครั้ง หรือลงชื่อเข้าใช้ด้วยลิงก์ทางอีเมลแทน';

  @override
  String get authEmailNotConfirmed =>
      'ยืนยันอีเมลก่อน โดยเปิดลิงก์ที่เราส่งให้คุณ';

  @override
  String get authCodeInvalid =>
      'รหัสไม่ถูกต้องหรือหมดอายุแล้ว ตรวจสอบอีเมลล่าสุด หรือส่งรหัสใหม่';

  @override
  String get authTooManyTries => 'ลองมากเกินไป รอสักครู่แล้วลองอีกครั้ง';

  @override
  String get authEmailCheckFailed =>
      'ตอนนี้ส่งอีเมลนั้นไม่ได้ หากมีอัปเดต Casama รออยู่ ให้อัปเดตก่อน แล้วลองอีกครั้ง';

  @override
  String tooManyRequestsWait(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
      one: '1 วินาที',
    );
    return 'ส่งคำขอถี่เกินไป ลองอีกครั้งใน $_temp0';
  }

  @override
  String get tooManyRequestsReady => 'ลองอีกครั้งได้แล้ว';

  @override
  String computerInUseBy(String name) {
    return '$name กำลังใช้งานคอมพิวเตอร์นี้';
  }

  @override
  String get authAccountExists =>
      'มีบัญชีที่ใช้อีเมลนี้อยู่แล้ว ลงชื่อเข้าใช้แทน';

  @override
  String get authSignupDisabled =>
      'เซิร์ฟเวอร์นี้ยังไม่เปิดรับการสมัครใช้งานใหม่';

  @override
  String get useMagicLinkInstead => 'ส่งลิงก์ทางอีเมลแทน';

  @override
  String get invalidEmail => 'กรอกอีเมลที่ถูกต้อง';

  @override
  String get passwordTooShort => 'ใช้รหัสผ่านอย่างน้อย 6 ตัวอักษร';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get onboardingTitle => 'ตั้งค่าพื้นที่ทำงาน';

  @override
  String get createWorkspace => 'สร้างพื้นที่ทำงาน';

  @override
  String get workspaceName => 'ชื่อพื้นที่ทำงาน';

  @override
  String get joinWorkspace => 'เข้าร่วมด้วยรหัสเชิญ';

  @override
  String get inviteCode => 'รหัสเชิญ';

  @override
  String get join => 'เข้าร่วม';

  @override
  String get addModelKeyTitle => 'เพิ่มคีย์โมเดล';

  @override
  String get addModelKeyBody =>
      'บอตใช้คีย์ผู้ให้บริการโมเดลของคุณเอง ระบบจะเข้ารหัสเก็บไว้และไม่แสดงอีก';

  @override
  String get provider => 'ผู้ให้บริการ';

  @override
  String get label => 'ป้ายชื่อ';

  @override
  String get apiKey => 'คีย์ API';

  @override
  String get baseUrl => 'Base URL';

  @override
  String get testKey => 'ทดสอบคีย์';

  @override
  String keyOk(String model, int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'คีย์ใช้งานได้ ($model, $msString ms)';
  }

  @override
  String keyFailed(String error) {
    return 'ทดสอบคีย์ไม่สำเร็จ: $error';
  }

  @override
  String get createFirstBot => 'สร้างบอตตัวแรกของคุณ';

  @override
  String get botName => 'ชื่อบอต';

  @override
  String get model => 'โมเดล';

  @override
  String get persona => 'คำสั่ง';

  @override
  String get personaHint =>
      'ระบุหน้าที่และวิธีทำงานของบอตนี้ บุคลิกจะช่วยกรอกให้ และคุณแก้ไขได้อย่างอิสระ';

  @override
  String get modelKey => 'คีย์โมเดล';

  @override
  String get navComputer => 'คอมพิวเตอร์';

  @override
  String get navChats => 'แชท';

  @override
  String get navTasks => 'งาน';

  @override
  String get settingsConnectionsSection => 'การเชื่อมต่อ';

  @override
  String get advanced => 'ขั้นสูง';

  @override
  String get settingsAdvancedSummary => 'ข้อมูลลับ คอมพิวเตอร์ อุปกรณ์';

  @override
  String get bots => 'บอต';

  @override
  String get newBot => 'บอตใหม่';

  @override
  String get noBots => 'ยังไม่มีบอต';

  @override
  String get botStatusIdle => 'ว่าง';

  @override
  String get botStatusWorking => 'กำลังทำงาน';

  @override
  String get botStatusWaiting => 'รอคุณจัดการ';

  @override
  String sidebarMoreWorking(int count) {
    return 'กำลังทำงานอีก $count';
  }

  @override
  String get botStatusDisabled => 'ปิดใช้งาน';

  @override
  String costToday(String cost) {
    return 'วันนี้ $cost';
  }

  @override
  String get newChat => 'แชทใหม่';

  @override
  String get conversations => 'การสนทนา';

  @override
  String messageHint(String bot) {
    return 'ส่งข้อความถึง $bot';
  }

  @override
  String messageHintWithApps(String bot) {
    return 'ส่งข้อความถึง $bot · พิมพ์ @ เพื่อเอ่ยถึงแอป';
  }

  @override
  String get mentionSectionBots => 'บอต';

  @override
  String get mentionSectionApps => 'แอป';

  @override
  String get mentionSectionAddToBot => 'เพิ่มในบอตนี้';

  @override
  String get mentionSectionConnect => 'เชื่อมต่อ';

  @override
  String get mentionSectionStartGroup => 'เริ่มแชทกลุ่ม';

  @override
  String get mentionBadgeBot => 'บอต';

  @override
  String get mentionBadgeApp => 'แอป';

  @override
  String get mentionAddAction => 'เพิ่ม';

  @override
  String get mentionConnectAction => 'เชื่อมต่อ';

  @override
  String get mentionMaxApps => 'เอ่ยถึงแอปได้สูงสุด 3 แอปต่อข้อความ';

  @override
  String get mentionRemovedApp => 'แอปที่นำออกแล้ว';

  @override
  String get send => 'ส่ง';

  @override
  String get stop => 'หยุด';

  @override
  String get thinking => 'กำลังคิด…';

  @override
  String get chatTakingLonger => 'ใช้เวลานานกว่าปกติ…';

  @override
  String get chatDelayed => 'แชทล่าช้า แตะเพื่อดูสถานะ';

  @override
  String get checkingItsWork => 'กำลังตรวจทานคำตอบ…';

  @override
  String get mapFullScreen => 'เต็มหน้าจอ';

  @override
  String get mapTitle => 'แผนที่';

  @override
  String runFailed(String message) {
    return '$message';
  }

  @override
  String get runCancelled => 'หยุดแล้ว';

  @override
  String emptyChat(String bot) {
    return 'ทักทาย $bot';
  }

  @override
  String get toolRunning => 'กำลังทำงาน';

  @override
  String get toolFailedLabel => 'ไม่สำเร็จ';

  @override
  String get toolOutput => 'ผลลัพธ์';

  @override
  String get remembered => 'จำไว้แล้ว';

  @override
  String skillLoaded(String name) {
    return 'โหลดสกิล $name แล้ว';
  }

  @override
  String checkpointSaved(String label) {
    return 'บันทึกจุดคืนค่าแล้ว: $label';
  }

  @override
  String computerState(String state) {
    return 'คอมพิวเตอร์ $state';
  }

  @override
  String get activity => 'กิจกรรม';

  @override
  String get timelineTitle => 'ไทม์ไลน์การทำงาน';

  @override
  String get allEvents => 'ทั้งหมด';

  @override
  String get filterTools => 'เครื่องมือ';

  @override
  String get filterMessages => 'ข้อความ';

  @override
  String get filterSystem => 'ระบบ';

  @override
  String get restore => 'คืนค่า';

  @override
  String get restoreConfirm =>
      'กลับไปยังจุดคืนค่านี้ไหม ไฟล์ที่เปลี่ยนไปหลังจากนั้นจะถูกแทนที่';

  @override
  String get restored => 'คืนค่าจุดคืนค่าแล้ว';

  @override
  String get noRuns => 'ยังไม่มีรอบการทำงาน';

  @override
  String get computerTitle => 'คอมพิวเตอร์';

  @override
  String get computerStart => 'เริ่ม';

  @override
  String get computerSleep => 'พักเครื่อง';

  @override
  String get screen => 'หน้าจอ';

  @override
  String get terminal => 'เทอร์มินัล';

  @override
  String get files => 'ไฟล์';

  @override
  String get noScreen => 'ยังไม่มีอะไรบนหน้าจอ หน้าเว็บของบอตจะแสดงที่นี่';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get upload => 'อัปโหลด';

  @override
  String get download => 'ดาวน์โหลด';

  @override
  String get emptyFolder => 'โฟลเดอร์นี้ว่างเปล่า';

  @override
  String get noCheckpoints =>
      'ระบบจะบันทึกให้อัตโนมัติก่อนการเปลี่ยนแปลงที่เสี่ยง เพื่อให้คุณย้อนกลับได้';

  @override
  String get computerAsleep =>
      'คอมพิวเตอร์กำลังพักเครื่อง ไฟล์ทั้งหมดปลอดภัย และเครื่องจะตื่นเมื่อจำเป็น';

  @override
  String get connectTerminal => 'เชื่อมต่อ';

  @override
  String get terminalDisconnected => 'ตัดการเชื่อมต่อแล้ว';

  @override
  String get terminalReconnecting =>
      'เซิร์ฟเวอร์กำลังรีสตาร์ท กำลังเชื่อมต่อใหม่…';

  @override
  String get memory => 'ความจำ';

  @override
  String get noMemories => 'ยังไม่มีสิ่งที่จำไว้';

  @override
  String get noMemoriesMatch => 'ไม่พบความจำที่ตรงกัน';

  @override
  String get clearSearch => 'ล้าง';

  @override
  String get addMemory => 'เพิ่มความจำ';

  @override
  String get addMemoryHelp => 'สิ่งที่บอตควรรู้เกี่ยวกับคุณหรืองานของคุณเสมอ';

  @override
  String get addMemoryFactHint => 'เช่น ปีงบประมาณของเราเริ่มเดือนเมษายน';

  @override
  String get addMemoryPreferenceHint => 'เช่น สรุปไม่เกิน 5 ข้อ';

  @override
  String get memoryAdded => 'เพิ่มความจำแล้ว';

  @override
  String get pin => 'ปักหมุด';

  @override
  String get unpin => 'เลิกปักหมุด';

  @override
  String get deleteMemoryConfirm => 'ลืมเรื่องนี้ไหม ย้อนกลับไม่ได้';

  @override
  String get skills => 'สกิล';

  @override
  String get noSkills =>
      'ยังไม่มีสกิล สกิลคือคำสั่งที่บอตโหลดมาใช้เมื่อเหมาะสมกับงาน';

  @override
  String get newSkill => 'สกิลใหม่';

  @override
  String get skillName => 'ชื่อ (ตัวพิมพ์เล็ก ขีดกลาง)';

  @override
  String get skillDescription => 'คำอธิบายสั้น 1 บรรทัด';

  @override
  String get skillBody => 'คำสั่ง (Markdown)';

  @override
  String get enabled => 'เปิดใช้งาน';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get workspace => 'พื้นที่ทำงาน';

  @override
  String get switchWorkspace => 'สลับพื้นที่ทำงาน';

  @override
  String get modelKeys => 'คีย์โมเดล';

  @override
  String get moreProviders => 'ผู้ให้บริการเพิ่มเติม';

  @override
  String get integrationsAdvancedSummary =>
      'Composio, Pipedream, เซิร์ฟเวอร์กำหนดเอง';

  @override
  String get toolPermissions => 'สิทธิ์การใช้เครื่องมือ';

  @override
  String get devicesAdvancedSummary =>
      'ระยะเวลาจัดเก็บ โมเดลส่วนตัว บอตที่มีสิทธิ์เข้าถึง';

  @override
  String get companionAdvancedSummary =>
      'คำสั่ง เครื่องมือในเครื่อง (MCP) เอเจนต์เขียนโค้ด';

  @override
  String get noKeys => 'ยังไม่มีคีย์โมเดล';

  @override
  String get addKey => 'เพิ่มคีย์';

  @override
  String get usage => 'การใช้งาน';

  @override
  String get language => 'ภาษา';

  @override
  String inviteSent(String email) {
    return 'ส่งคำเชิญไปยัง $email แล้ว';
  }

  @override
  String get botProfile => 'โปรไฟล์บอต';

  @override
  String get groupMembers => 'บอตในแชทนี้';

  @override
  String get groupMembersHelp =>
      'บอตแต่ละตัวมีความจำและการตั้งค่าแยกกัน แตะเพื่อเปิดโปรไฟล์';

  @override
  String get botAdvancedSummary => 'แอปแชท ลิงก์ กฎ ตัวติดตาม ปลั๊กอิน กิจกรรม';

  @override
  String get botActivityRow => 'ทุกรอบการทำงาน ทีละขั้น';

  @override
  String get createBotAdvancedSummary => 'คีย์โมเดลและโมเดล';

  @override
  String get botProfileSection => 'โปรไฟล์';

  @override
  String get botBrain => 'สมอง';

  @override
  String get botAbilities => 'ความสามารถ';

  @override
  String get botSchedule => 'กำหนดการ';

  @override
  String get chatComputerLive => 'กำลังทำงานบนคอมพิวเตอร์ของบอต';

  @override
  String get autonomy => 'ความเป็นอิสระ';

  @override
  String get autonomyAskAlways => 'ถามก่อนลงมือทำ';

  @override
  String get autonomyAskRisky => 'ถามเมื่อมีความเสี่ยง';

  @override
  String get autonomyAutonomous => 'ลงมือทำได้เอง';

  @override
  String get saved => 'บันทึกแล้ว';

  @override
  String get justNow => 'เมื่อสักครู่';

  @override
  String minutesAgo(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString นาทีที่แล้ว',
      one: '1 นาทีที่แล้ว',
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
      other: '$nString ชั่วโมงที่แล้ว',
      one: '1 ชั่วโมงที่แล้ว',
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
      other: '$nString วันที่แล้ว',
      one: 'เมื่อวาน',
    );
    return '$_temp0';
  }

  @override
  String get aBot => 'บอต';

  @override
  String get addIntegration => 'เพิ่มการเชื่อมต่อ';

  @override
  String get addSecret => 'เพิ่มข้อมูลลับ';

  @override
  String get allowedHosts => 'โฮสต์ที่อนุญาต';

  @override
  String get allowedHostsHelp => 'คั่นด้วยจุลภาค เช่น api.github.com';

  @override
  String get alwaysAllow => 'อนุญาตเสมอ';

  @override
  String get approval => 'การอนุมัติ';

  @override
  String get approvalAlreadyDecided => 'คำขอนี้มีคำตอบแล้วหรือหมดอายุแล้ว';

  @override
  String get approvals => 'การอนุมัติ';

  @override
  String get approve => 'อนุมัติ';

  @override
  String get approved => 'อนุมัติแล้ว';

  @override
  String get authHeaderOptional => 'ส่วนหัว Authorization (ไม่บังคับ)';

  @override
  String get authSecretName => 'ชื่อข้อมูลลับยืนยันตัวตน (ไม่บังคับ)';

  @override
  String get authSecretNameHelp =>
      'ชื่อข้อมูลลับจาก การตั้งค่า › ข้อมูลลับ ส่งเป็นโทเค็น Bearer';

  @override
  String get baseUrlOptional => 'Base URL (ไม่บังคับ)';

  @override
  String get blankBot => 'ว่างเปล่า';

  @override
  String get defaultBotName => 'Chief';

  @override
  String get chooseModel => 'เลือกโมเดล';

  @override
  String get createBotNeedsModel => 'เลือกโมเดลด้านบนเพื่อสร้างบอตนี้';

  @override
  String get createBotKeyRejected =>
      'ผู้ให้บริการปฏิเสธคีย์นี้ ตรวจสอบที่ การตั้งค่า → คีย์โมเดล หรือเลือกคีย์อื่น';

  @override
  String get createBotDiscardTitle => 'ละทิ้งบอตนี้ไหม';

  @override
  String get createBotDiscardBody => 'ข้อมูลที่คุณกรอกไว้จะหายไป';

  @override
  String get searchModels => 'ค้นหาโมเดลหรือพิมพ์ ID โมเดล';

  @override
  String get recommendedModels => 'แนะนำ';

  @override
  String get allModels => 'โมเดลทั้งหมด';

  @override
  String useCustomModel(String id) {
    return 'ใช้ “$id”';
  }

  @override
  String modelListFallback(String reason) {
    return 'กำลังแสดงโมเดลแนะนำ $reason คุณยังพิมพ์ ID โมเดลใดก็ได้';
  }

  @override
  String get noModelsFound => 'ไม่พบโมเดลที่ตรงกัน';

  @override
  String get addModelKeyFirst =>
      'เพิ่มคีย์โมเดลก่อน บอตใช้คีย์นี้ในการคิด ระบบจะเข้ารหัสเก็บไว้และไม่แสดงอีก';

  @override
  String get composioToolkits =>
      'ชุดเครื่องมือ (คั่นด้วยจุลภาค เช่น github, gmail)';

  @override
  String get copySecret => 'คัดลอกข้อมูลลับ';

  @override
  String get cronExpression => 'นิพจน์ Cron';

  @override
  String get cronHelp => 'นาที ชั่วโมง วัน เดือน วันในสัปดาห์';

  @override
  String get denied => 'ปฏิเสธแล้ว';

  @override
  String get deny => 'ปฏิเสธ';

  @override
  String get everyHour => 'ทุกชั่วโมง';

  @override
  String get expired => 'หมดอายุแล้ว';

  @override
  String get inbox => 'กล่องข้อความ';

  @override
  String get integrationName => 'ชื่อ';

  @override
  String get integrationNameHelp => 'ตัวพิมพ์เล็ก ตัวเลข และขีดล่าง';

  @override
  String get integrationType => 'ประเภท';

  @override
  String get integrations => 'การเชื่อมต่อเสริม';

  @override
  String get kindMcp => 'เซิร์ฟเวอร์ MCP';

  @override
  String get kindOpenapi => 'OpenAPI';

  @override
  String get markAllRead => 'ทำเครื่องหมายว่าอ่านทั้งหมด';

  @override
  String get newRoutine => 'กิจวัตรใหม่';

  @override
  String get noIntegrationsForBot =>
      'เพิ่มการเชื่อมต่อเสริมในการตั้งค่าก่อน แล้วเปิดใช้สำหรับบอตนี้ที่นี่';

  @override
  String get noRoutines => 'ยังไม่มีกิจวัตร';

  @override
  String get noSecrets => 'ยังไม่มีข้อมูลลับ';

  @override
  String get notifications => 'การแจ้งเตือน';

  @override
  String get openInbox => 'เปิดกล่องข้อความ';

  @override
  String get pipedreamApps => 'แอป (คั่นด้วยจุลภาค)';

  @override
  String get pipedreamClientId => 'Client ID';

  @override
  String get pipedreamClientSecret => 'Client secret';

  @override
  String get pipedreamProject => 'Project ID';

  @override
  String get riskHigh => 'ความเสี่ยงสูง';

  @override
  String get riskLow => 'ความเสี่ยงต่ำ';

  @override
  String get riskMedium => 'ความเสี่ยงปานกลาง';

  @override
  String get routineGithub => 'เมื่อมีเหตุการณ์บน GitHub';

  @override
  String get routineInstructions => 'คำสั่ง';

  @override
  String get routineInstructionsHint => 'ให้บอตทำอะไรในแต่ละครั้ง';

  @override
  String get routineName => 'ชื่อ';

  @override
  String get routineEditTitle => 'แก้ไขกิจวัตร';

  @override
  String get routineEditSubtitle => 'เปลี่ยนสิ่งที่ทำและเวลาที่รัน';

  @override
  String get routineRecentRuns => 'รอบการทำงานล่าสุด';

  @override
  String get routineNoRuns => 'ยังไม่ได้รันเลย';

  @override
  String get routineSaved => 'บันทึกกิจวัตรแล้ว';

  @override
  String get routineStarted => 'เริ่มกิจวัตรแล้ว';

  @override
  String get routineWebhook => 'เมื่อมีเว็บฮุก';

  @override
  String get routines => 'กิจวัตร';

  @override
  String get routineAdvancedSummary =>
      'ทริกเกอร์ GitHub และเว็บฮุก, cron, เขตเวลา';

  @override
  String get routineRepeatDaily => 'ทุกวัน';

  @override
  String get routineRepeatWeekdays => 'วันธรรมดา';

  @override
  String get routineRepeatWeekly => 'ทุกสัปดาห์';

  @override
  String get routineDay => 'วัน';

  @override
  String get routineTimeLabel => 'เวลา';

  @override
  String get routineRunsAt => 'รันเวลา';

  @override
  String routineTimesIn(String timezone) {
    return 'เวลาตามเขต $timezone';
  }

  @override
  String routineCustomSchedule(String schedule) {
    return 'กำหนดเอง: $schedule';
  }

  @override
  String get routineOtherTriggers => 'ทริกเกอร์อื่น ๆ';

  @override
  String cronEveryMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ทุก $nString นาที',
      one: 'ทุกนาที',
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
      other: 'ทุก $nString ชั่วโมง',
      one: 'ทุกชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String cronHourlyAt(String minute) {
    return 'ทุกชั่วโมง นาทีที่ $minute';
  }

  @override
  String cronDailyAt(String time) {
    return 'ทุกวัน เวลา $time';
  }

  @override
  String cronWeekdaysAt(String time) {
    return 'วันธรรมดา เวลา $time';
  }

  @override
  String cronWeekendsAt(String time) {
    return 'สุดสัปดาห์ เวลา $time';
  }

  @override
  String cronDaysAt(String days, String time) {
    return '$days เวลา $time';
  }

  @override
  String cronMonthlyAt(int day, String time) {
    return 'วันที่ $day ของทุกเดือน เวลา $time';
  }

  @override
  String cronAnd(String items, String last) {
    return '$items และ $last';
  }

  @override
  String cronDays(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'ทุกวันอาทิตย์',
      'mon': 'ทุกวันจันทร์',
      'tue': 'ทุกวันอังคาร',
      'wed': 'ทุกวันพุธ',
      'thu': 'ทุกวันพฤหัสบดี',
      'fri': 'ทุกวันศุกร์',
      'sat': 'ทุกวันเสาร์',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String cronDay(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sun': 'วันอาทิตย์',
      'mon': 'วันจันทร์',
      'tue': 'วันอังคาร',
      'wed': 'วันพุธ',
      'thu': 'วันพฤหัสบดี',
      'fri': 'วันศุกร์',
      'sat': 'วันเสาร์',
      'other': '$day',
    });
    return '$_temp0';
  }

  @override
  String get headlessScreenTitle => 'ดูบอตของคุณทำงานสด';

  @override
  String get headlessScreenEmpty =>
      'คอมพิวเตอร์นี้รันเฉพาะเบราว์เซอร์เพื่อให้เบาและเร็ว คุณจะเห็นหน้าเว็บของบอตที่นี่เมื่อบอตเปิดดู สลับเป็นเดสก์ท็อปเพื่อดูและควบคุมแอปอื่นด้วย';

  @override
  String get headlessScreenChecking => 'กำลังตรวจหาหน้าเว็บทุกไม่กี่วินาที';

  @override
  String get headlessBrowserOnly => 'เฉพาะเบราว์เซอร์';

  @override
  String get switchedToDesktopHere =>
      'สลับเป็นเดสก์ท็อปแล้ว หน้าจอจะแสดงที่นี่เมื่อพร้อม';

  @override
  String get desktopBarLabel => 'เดสก์ท็อป · ใช้หน่วยความจำมากขึ้น';

  @override
  String get switchToBrowserOnly => 'สลับเป็นเฉพาะเบราว์เซอร์';

  @override
  String get switchingToBrowserOnly => 'กำลังสลับเป็นเฉพาะเบราว์เซอร์…';

  @override
  String get switchedToBrowserOnly =>
      'สลับเป็นเฉพาะเบราว์เซอร์แล้ว ใช้หน่วยความจำน้อยลง';

  @override
  String get runNow => 'รันเลย';

  @override
  String get secretName => 'ชื่อ';

  @override
  String get secretNameHelp => 'ตัวพิมพ์ใหญ่ เช่น GITHUB_TOKEN';

  @override
  String get secretValue => 'ค่า';

  @override
  String get secrets => 'ข้อมูลลับ';

  @override
  String get serverUrl => 'URL เซิร์ฟเวอร์';

  @override
  String get specUrl => 'URL สเปก OpenAPI';

  @override
  String get startFrom => 'บุคลิก';

  @override
  String get storedEncrypted => 'เข้ารหัสเก็บไว้ ไม่แสดงอีก';

  @override
  String get taskBlocked => 'ติดขัด';

  @override
  String get taskDoing => 'กำลังทำ';

  @override
  String get taskDone => 'เสร็จแล้ว';

  @override
  String get taskTodo => 'ต้องทำ';

  @override
  String get test => 'ทดสอบ';

  @override
  String get timezone => 'เขตเวลา';

  @override
  String get triggerGithub => 'GitHub';

  @override
  String get triggerSchedule => 'ทำซ้ำ';

  @override
  String get triggerWebhook => 'เว็บฮุก';

  @override
  String get viewRun => 'ดูรอบการทำงาน';

  @override
  String get webhookCreated => 'สร้างเว็บฮุกแล้ว';

  @override
  String get webhookSecret => 'ข้อมูลลับสำหรับลงนาม';

  @override
  String get webhookShownOnce =>
      'คัดลอกข้อมูลลับสำหรับลงนามตอนนี้ ข้อมูลนี้แสดงเพียงครั้งเดียว';

  @override
  String get webhookUrl => 'URL';

  @override
  String botWantsTo(String bot, String summary) {
    return '$bot: $summary';
  }

  @override
  String integrationFailed(String error) {
    return 'เชื่อมต่อไม่สำเร็จ: $error';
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
      other: 'เชื่อมต่อแล้ว $nString เครื่องมือ',
      one: 'เชื่อมต่อแล้ว 1 เครื่องมือ',
    );
    return '$_temp0';
  }

  @override
  String nextRun(String when) {
    return 'ถัดไป: $when';
  }

  @override
  String onlySentTo(String hosts) {
    return 'ส่งไปยัง $hosts เท่านั้น';
  }

  @override
  String requestedAgo(String when) {
    return 'ขอเมื่อ $when';
  }

  @override
  String routineSchedule(String cron, String timezone) {
    return '$cron ($timezone)';
  }

  @override
  String templateIncludesRoutines(String names) {
    return 'รวมกิจวัตร: $names';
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
      other: '$nString เครื่องมือ',
      one: '1 เครื่องมือ',
    );
    return '$_temp0';
  }

  @override
  String get botBackInControl => 'บอตกลับมาควบคุมแล้ว';

  @override
  String get botComputer => 'คอมพิวเตอร์';

  @override
  String get botComputerDefault =>
      'คอมพิวเตอร์ส่วนตัวหากมี มิฉะนั้นใช้คอมพิวเตอร์ทีม';

  @override
  String get botInControl => 'บอตกำลังควบคุม';

  @override
  String get computerName => 'ชื่อ';

  @override
  String get computers => 'คอมพิวเตอร์';

  @override
  String get connectingLive => 'กำลังเชื่อมต่อ…';

  @override
  String get dismiss => 'ปิด';

  @override
  String get renameTopic => 'เปลี่ยนชื่อ';

  @override
  String get library => 'คลัง';

  @override
  String get navLibrary => 'คลัง';

  @override
  String get librarySearchHint => 'ค้นหาในคลัง';

  @override
  String get libraryFilterAll => 'ทั้งหมด';

  @override
  String get libraryFilterPages => 'เว็บไซต์และเกม';

  @override
  String get libraryFilterImages => 'รูปภาพ';

  @override
  String get libraryFilterVideos => 'วิดีโอ';

  @override
  String get libraryFilterAudio => 'เสียง';

  @override
  String get libraryFilterDocuments => 'เอกสาร';

  @override
  String get libraryFilterFiles => 'ไฟล์';

  @override
  String get creationKindPage => 'หน้าเว็บ';

  @override
  String get creationKindImage => 'รูปภาพ';

  @override
  String get creationKindVideo => 'วิดีโอ';

  @override
  String get creationKindAudio => 'เสียง';

  @override
  String get creationKindDocument => 'เอกสาร';

  @override
  String get creationKindFile => 'ไฟล์';

  @override
  String get libraryPinned => 'ปักหมุดแล้ว';

  @override
  String get libraryToday => 'วันนี้';

  @override
  String get libraryYesterday => 'เมื่อวาน';

  @override
  String get libraryThisWeek => 'สัปดาห์นี้';

  @override
  String get libraryEarlier => 'ก่อนหน้านี้';

  @override
  String get videoCantPlay => 'เล่นวิดีโอนี้บนอุปกรณ์นี้ไม่ได้';

  @override
  String get libraryEmptyTitle => 'เริ่มสร้างอะไรก่อนดี';

  @override
  String get libraryEmptyBody =>
      'เลือกสักอย่างแล้วบอตจะเริ่มทำให้ ทุกสิ่งที่บอตสร้างจะมาอยู่ที่นี่โดยอัตโนมัติ';

  @override
  String get libraryNoMatch => 'ไม่มีรายการที่ตรงกัน';

  @override
  String get libraryStarterGame => 'เกมเล็ก ๆ';

  @override
  String get libraryStarterGamePrompt =>
      'สร้างเกมเล็ก ๆ ที่เล่นในเบราว์เซอร์ได้';

  @override
  String get libraryStarterLogo => 'โลโก้';

  @override
  String get libraryStarterLogoPrompt => 'ออกแบบโลโก้สำหรับโปรเจกต์ของฉัน';

  @override
  String get libraryStarterSite => 'เว็บไซต์หน้าเดียว';

  @override
  String get libraryStarterSitePrompt =>
      'สร้างเว็บไซต์หน้าเดียวสำหรับธุรกิจของฉัน';

  @override
  String get libraryStarterVideo => 'วิดีโอสั้น';

  @override
  String get libraryStarterVideoPrompt => 'สร้างวิดีโอสั้นเกี่ยวกับ ';

  @override
  String get libraryStarterCard => 'การ์ดวันเกิด';

  @override
  String get libraryStarterCardPrompt => 'ทำการ์ดวันเกิดให้ ';

  @override
  String get libraryStarterReport => 'รายงาน';

  @override
  String get libraryStarterReportPrompt => 'ค้นคว้าและเขียนรายงานเรื่อง ';

  @override
  String get libraryStarterElse => 'อย่างอื่น…';

  @override
  String get creationOpen => 'เปิด';

  @override
  String get creationPlay => 'เล่น';

  @override
  String get creationView => 'ดู';

  @override
  String get creationChangeIt => 'แก้ไข';

  @override
  String creationChangeDraft(String title) {
    return 'เกี่ยวกับ “$title”: ';
  }

  @override
  String creationMadeBy(String bot) {
    return 'สร้างโดย $bot';
  }

  @override
  String creationVersion(int n) {
    return 'เวอร์ชัน $n';
  }

  @override
  String creationFromChat(String bot) {
    return 'จากแชทของคุณกับ $bot';
  }

  @override
  String creationFromBot(String bot) {
    return 'สร้างโดย $bot';
  }

  @override
  String get creationFromHelp => 'ไปยังการสนทนา';

  @override
  String get creationDetails => 'รายละเอียด';

  @override
  String get creationAlongside => 'สร้างคู่กัน';

  @override
  String creationDeleted(String title) {
    return 'ลบ “$title” แล้ว';
  }

  @override
  String get showInLibrary => 'แสดงในคลัง';

  @override
  String get pinInLibrary => 'ปักหมุดในคลัง';

  @override
  String get libraryItemNotFound =>
      'รายการนั้นยังไม่อยู่ในคลัง ลองอีกครั้งในอีกสักครู่';

  @override
  String creationPinned(String title) {
    return 'ปักหมุด “$title” แล้ว';
  }

  @override
  String creationUnpinned(String title) {
    return 'เลิกปักหมุด “$title” แล้ว';
  }

  @override
  String pageCardUpdated(int version) {
    return 'อัปเดตแล้ว · เวอร์ชัน $version';
  }

  @override
  String get madeHere => 'สร้างที่นี่';

  @override
  String madeHereEmpty(String bot) {
    return '$bot ยังไม่ได้สร้างอะไรเลย';
  }

  @override
  String get madeHereThisChat => 'ในแชทนี้';

  @override
  String madeHereByBot(String bot) {
    return 'สร้างโดย $bot';
  }

  @override
  String madeHereElsewhere(String bot) {
    return 'สิ่งอื่นที่ $bot สร้าง';
  }

  @override
  String madeHereCount(String count) {
    return 'สร้างที่นี่ ($count)';
  }

  @override
  String get sidePanelComputer => 'คอมพิวเตอร์';

  @override
  String get madeForTicket => 'สร้างสำหรับทิกเก็ตนี้';

  @override
  String get libraryCantChangePicked =>
      'เฉพาะผู้ที่บอตทำให้หรือผู้จัดการบอตเท่านั้นที่เปลี่ยนรายการเหล่านี้ได้';

  @override
  String libraryDeletedSeveral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการแล้ว',
      one: 'ลบ 1 รายการแล้ว',
    );
    return '$_temp0';
  }

  @override
  String librarySelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือก $count รายการ',
      one: 'เลือก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get librarySortNewest => 'ใหม่ล่าสุด';

  @override
  String get librarySortOpened => 'เปิดล่าสุด';

  @override
  String get librarySortName => 'ชื่อ';

  @override
  String get libraryScopeMine => 'สร้างให้ฉัน';

  @override
  String get libraryScopeWorkspace => 'ทั้งพื้นที่ทำงาน';

  @override
  String get libraryFilterSort => 'เรียงลำดับและกรอง';

  @override
  String get creationWhoCanSee => 'ผู้มีสิทธิ์เห็น';

  @override
  String get libraryTile => 'คลัง';

  @override
  String get libraryTileHelp => 'สิ่งที่บอตสร้าง';

  @override
  String get regenerateReply => 'สร้างคำตอบใหม่';

  @override
  String get deleteMessage => 'ลบข้อความ';

  @override
  String get deleteMessageTitle => 'ลบข้อความนี้ไหม';

  @override
  String get deleteMessageBody =>
      'ข้อความนี้จะหายไปสำหรับทุกคนในแชทนี้ ส่วนข้อความอื่นรอบ ๆ ยังอยู่ครบ';

  @override
  String get messageDeleted => 'ลบข้อความแล้ว';

  @override
  String get findInChat => 'ค้นหาในแชท';

  @override
  String get findInChatHint => 'ค้นหาในแชทนี้';

  @override
  String findInChatCount(int index, int count) {
    return '$index จาก $count';
  }

  @override
  String get findInChatNone => 'ไม่พบผลลัพธ์';

  @override
  String get findPrevious => 'ผลลัพธ์ก่อนหน้า';

  @override
  String get findNext => 'ผลลัพธ์ถัดไป';

  @override
  String get closeFind => 'ปิดการค้นหา';

  @override
  String get pinTopic => 'ปักหมุด';

  @override
  String get unpinTopic => 'เลิกปักหมุด';

  @override
  String get inAppAlertReview => 'ตรวจสอบ';

  @override
  String get forBot => 'สำหรับบอต';

  @override
  String get handBack => 'คืนการควบคุม';

  @override
  String get handBackNote => 'โน้ตถึงบอต (ไม่บังคับ)';

  @override
  String get handBackNoteHint => 'เช่น ลงชื่อเข้าใช้แล้ว ทำต่อได้เลย';

  @override
  String get live => 'สด';

  @override
  String get liveView => 'มุมมองสด';

  @override
  String get liveViewHelp => 'ดูคอมพิวเตอร์นี้แบบสดและเข้าควบคุมเมื่อจำเป็น';

  @override
  String get newComputer => 'คอมพิวเตอร์ใหม่';

  @override
  String get newComputerHelp =>
      'คอมพิวเตอร์ส่วนตัวเป็นของบอตตัวเดียว ไฟล์จะแยกจากคอมพิวเตอร์ทีม';

  @override
  String get openLiveView => 'เปิดมุมมองสด';

  @override
  String get liveExpand => 'เต็มหน้าจอ';

  @override
  String get liveCopy => 'คัดลอก';

  @override
  String get liveScreenshot => 'ภาพหน้าจอ';

  @override
  String get liveScreenshots => 'ภาพหน้าจอ';

  @override
  String get liveScreenshotsHelp =>
      'เครือข่ายนี้ส่งวิดีโอสดไม่ผ่าน หน้าจอจึงอัปเดตประมาณวินาทีละครั้ง';

  @override
  String get liveReconnecting => 'กำลังเชื่อมต่อใหม่…';

  @override
  String get liveReconnectingHelp =>
      'วิดีโอสดขาดหายไป (เซิร์ฟเวอร์อาจกำลังรีสตาร์ท) กำลังลองใหม่ และแสดงภาพหน้าจอระหว่างนี้';

  @override
  String get liveTryAgain => 'ลองอีกครั้ง';

  @override
  String get liveDroppedHelp =>
      'วิดีโอสดเชื่อมต่อกลับมาไม่ได้ หน้าจอจึงอัปเดตประมาณวินาทีละครั้ง แตะ “ลองอีกครั้ง”';

  @override
  String get liveMore => 'เพิ่มเติม';

  @override
  String get liveSaveScreenshot => 'บันทึกภาพหน้าจอ';

  @override
  String get liveCopyFromComputer => 'คัดลอกจากคอมพิวเตอร์';

  @override
  String get livePasteToComputer => 'วางลงบนคอมพิวเตอร์';

  @override
  String get liveRotateHint => 'หมุนโทรศัพท์เป็นแนวนอนเพื่อดูจอใหญ่ขึ้น';

  @override
  String get liveWatching => 'กำลังดู';

  @override
  String get liveCopied => 'คัดลอกจากคอมพิวเตอร์แล้ว';

  @override
  String get liveNothingCopied =>
      'ยังไม่ได้คัดลอกอะไร เลือกข้อความบนคอมพิวเตอร์ก่อน';

  @override
  String get livePasteEmpty => 'คลิปบอร์ดของคุณว่างเปล่า';

  @override
  String get liveMinimize => 'กลับไปที่แผงด้านข้าง';

  @override
  String get liveShownFullScreen => 'มุมมองสดเปิดแบบเต็มหน้าจออยู่';

  @override
  String get liveStillWatching => 'ยังดูอยู่ไหม';

  @override
  String get liveStillWatchingHelp =>
      'คอมพิวเตอร์จะพักเครื่องเมื่อไม่มีคนดู เพื่อประหยัดพลังงาน';

  @override
  String get liveKeepWatching => 'ดูต่อ';

  @override
  String get livePausedToSavePower => 'หยุดชั่วคราวเพื่อประหยัดพลังงาน';

  @override
  String get livePausedToSavePowerHelp =>
      'ไม่มีคนดู คอมพิวเตอร์จึงพักเครื่อง แตะทำต่อเพื่อปลุกขึ้นมาใหม่';

  @override
  String get liveResume => 'ทำต่อ';

  @override
  String get paused => 'หยุดชั่วคราว';

  @override
  String get pausedUserInControl => 'หยุดชั่วคราว: มีผู้ใช้กำลังควบคุมหน้าจอ';

  @override
  String get letBotUseTerminal => 'อนุญาตให้ใช้เทอร์มินัลและไฟล์';

  @override
  String get screenHandedBack => 'คืนการควบคุมหน้าจอแล้ว';

  @override
  String get privateComputer => 'คอมพิวเตอร์ส่วนตัว';

  @override
  String get profileDesktop => 'เดสก์ท็อป';

  @override
  String get profileHeadless => 'ไม่มีเดสก์ท็อป';

  @override
  String get rename => 'เปลี่ยนชื่อ';

  @override
  String get rightClickNextTap => 'คลิกขวาเมื่อแตะครั้งถัดไป';

  @override
  String get screenshotMode => 'ภาพหน้าจอ (วิดีโอสดใช้ไม่ได้บนเครือข่ายนี้)';

  @override
  String get showKeyboard => 'แป้นพิมพ์';

  @override
  String get someoneElseInControl => 'มีคนอื่นกำลังควบคุมอยู่';

  @override
  String get switchToDesktop => 'สลับเป็นเดสก์ท็อป';

  @override
  String get switchToHeadless => 'สลับเป็นโหมดไม่มีเดสก์ท็อป';

  @override
  String get switchProfileConfirm =>
      'คอมพิวเตอร์จะรีสตาร์ทเพื่อสลับโหมด ไฟล์ของคุณยังอยู่ แต่สิ่งที่รันอยู่ตอนนี้จะหยุดลง';

  @override
  String get switchProfileButton => 'สลับ';

  @override
  String get switchingToDesktop => 'กำลังสลับเป็นเดสก์ท็อป…';

  @override
  String get switchingToHeadless => 'กำลังสลับเป็นโหมดไม่มีเดสก์ท็อป…';

  @override
  String get switchedToDesktop =>
      'สลับเป็นเดสก์ท็อปแล้ว เปิดมุมมองสดเพื่อดูหน้าจอ';

  @override
  String get switchedToHeadless =>
      'สลับเป็นโหมดไม่มีเดสก์ท็อปแล้ว ใช้หน่วยความจำน้อยลง';

  @override
  String get takeControl => 'เข้าควบคุม';

  @override
  String get takeoverCompleted => 'คืนการควบคุมแล้ว';

  @override
  String get takeoverDismissed => 'ปฏิเสธแล้ว';

  @override
  String get takeoverPrivacy =>
      'ระหว่างที่คุณควบคุม บอตจะหยุดชั่วคราวและจะไม่เห็นสิ่งที่คุณพิมพ์หรือดู';

  @override
  String get liveShellOnTooltip =>
      'ให้บอตใช้เทอร์มินัลและไฟล์ต่อได้ระหว่างที่คุณควบคุม';

  @override
  String get liveShellOffTooltip =>
      'หยุดเทอร์มินัลและไฟล์ของบอตด้วยระหว่างที่คุณควบคุม';

  @override
  String get liveShellOnNote =>
      'บอตยังใช้เทอร์มินัลและไฟล์ต่อได้ แต่จะยังมองไม่เห็นหรือใช้หน้าจอไม่ได้จนกว่าคุณจะคืนการควบคุม';

  @override
  String get liveShellOffNote => 'บอตหยุดทำงานทั้งหมดจนกว่าคุณจะคืนการควบคุม';

  @override
  String get teamComputer => 'คอมพิวเตอร์ทีม';

  @override
  String get withDesktop => 'มีเดสก์ท็อป';

  @override
  String get withDesktopHelp => 'เพิ่มหน้าจอให้ดูสดได้ ใช้หน่วยความจำมากขึ้น';

  @override
  String get youAreInControl => 'คุณกำลังควบคุมอยู่';

  @override
  String botAsksForHelp(String reason) {
    return 'บอตถาม: $reason';
  }

  @override
  String botNeedsHelp(String bot) {
    return '$bot ต้องการความช่วยเหลือจากคุณ';
  }

  @override
  String deleteComputerConfirm(String name) {
    return 'ลบ $name ไหม ไฟล์ สแนปชอต และจุดคืนค่าของเครื่องนี้จะถูกลบด้วย';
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
    return 'คอมพิวเตอร์ของ $bot';
  }

  @override
  String get micPermissionNeeded => 'อนุญาตการเข้าถึงไมโครโฟนเพื่อป้อนตามคำบอก';

  @override
  String get dictationEmpty => 'ไม่พบเสียงพูด ลองอีกครั้ง';

  @override
  String get startCall => 'เริ่มการโทรด้วยเสียง';

  @override
  String get stopDictation => 'หยุดและถอดความ';

  @override
  String get dictate => 'ป้อนตามคำบอก';

  @override
  String get dictateOnDevice => 'ป้อนตามคำบอกด้วยอุปกรณ์นี้';

  @override
  String get stopListening => 'หยุดฟัง';

  @override
  String get dictationRetry => 'ลองอีกครั้ง';

  @override
  String get dictationSayAgain => 'พูดอีกครั้ง';

  @override
  String get dictationFailed => 'แปลงเป็นข้อความไม่สำเร็จ';

  @override
  String get dictationFailedUseDevice =>
      'แปลงเป็นข้อความไม่สำเร็จ พูดอีกครั้งเพื่อให้อุปกรณ์ของคุณรับฟัง';

  @override
  String get dictationNoServiceUseDevice =>
      'ยังไม่ได้ตั้งค่าการป้อนตามคำบอกสำหรับพื้นที่ทำงานนี้ อุปกรณ์ของคุณสามารถรับฟังแทนได้';

  @override
  String get dictationDeviceFailed =>
      'การป้อนตามคำบอกของอุปกรณ์หยุดทำงาน ระบบจึงสลับไมโครโฟนกลับมาใช้ของ Casama';

  @override
  String get dictationDevicePermission =>
      'อนุญาตการรู้จำเสียงพูดเพื่อป้อนตามคำบอกด้วยอุปกรณ์นี้';

  @override
  String get readAloud => 'อ่านออกเสียง';

  @override
  String get callConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get callLive => 'สด';

  @override
  String get callEnded => 'วางสายแล้ว';

  @override
  String get callEndedIdle => 'วางสายหลังไม่มีเสียงพูดนาน 2 นาที';

  @override
  String get callFailed => 'เชื่อมต่อการโทรไม่สำเร็จ';

  @override
  String get callListening => 'กำลังฟัง';

  @override
  String get callSpeaking => 'กำลังพูด';

  @override
  String get callWorking => 'กำลังจัดการให้';

  @override
  String get callMutedState => 'ปิดเสียงอยู่';

  @override
  String get callCaptions => 'คำบรรยาย';

  @override
  String get callSpeaker => 'ลำโพง';

  @override
  String get callEarpiece => 'โทรศัพท์';

  @override
  String get callBluetooth => 'Bluetooth';

  @override
  String get callHeadphones => 'หูฟัง';

  @override
  String get callAudioOutput => 'เล่นเสียงการโทรผ่าน';

  @override
  String toolDoing(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'กำลังเปลี่ยนรูปโปรไฟล์',
      'memory_search': 'กำลังค้นหาความจำของคุณ',
      'memory_write': 'กำลังบันทึกลงความจำ',
      'memory': 'กำลังอัปเดตความจำ',
      'knowledge_search': 'กำลังค้นหาในความรู้ของคุณ',
      'web_search': 'กำลังค้นหาเว็บ',
      'web': 'กำลังอ่านหน้าเว็บ',
      'browser_open': 'กำลังเปิดเว็บไซต์',
      'browser_click': 'กำลังคลิกบนหน้าเว็บ',
      'browser_type': 'กำลังพิมพ์บนหน้าเว็บ',
      'browser_press': 'กำลังกดปุ่ม',
      'browser_scroll': 'กำลังเลื่อนหน้าเว็บ',
      'browser_look': 'กำลังดูหน้าเว็บ',
      'desktop_click': 'กำลังคลิกบนหน้าจอ',
      'desktop_type': 'กำลังพิมพ์',
      'desktop_press': 'กำลังกดแป้นพิมพ์',
      'desktop_launch': 'กำลังเปิดแอป',
      'desktop_look': 'กำลังดูหน้าจอ',
      'shell': 'กำลังทำงานบนคอมพิวเตอร์',
      'files_read': 'กำลังอ่านไฟล์',
      'files_write': 'กำลังเขียนไฟล์',
      'files_list': 'กำลังดูรายการไฟล์',
      'files_search': 'กำลังค้นหาไฟล์',
      'files_from_chat': 'กำลังดึงไฟล์จากแชท',
      'http': 'กำลังติดต่อบริการ',
      'data_search': 'กำลังค้นหาข้อมูล',
      'data_call': 'กำลังดึงข้อมูล',
      'skills_load': 'กำลังเตรียมสกิล',
      'skills_create': 'กำลังเรียนรู้สกิลใหม่',
      'skills_update': 'กำลังปรับปรุงสกิล',
      'checkpoint': 'กำลังบันทึกจุดคืนค่า',
      'computer_restart': 'กำลังรีสตาร์ทคอมพิวเตอร์',
      'takeover': 'กำลังขอให้คุณเข้าควบคุม',
      'delegate': 'กำลังขอให้บอตช่วยงาน',
      'routines_list': 'กำลังตรวจดูกิจวัตรของคุณ',
      'routines_create': 'กำลังตั้งค่ากิจวัตร',
      'routines_update': 'กำลังอัปเดตกิจวัตร',
      'routines_delete': 'กำลังลบกิจวัตร',
      'watchers_create': 'กำลังตั้งค่าตัวติดตาม',
      'watchers_list': 'กำลังตรวจดูตัวติดตามของคุณ',
      'watchers_delete': 'กำลังลบตัวติดตาม',
      'tasks_list': 'กำลังตรวจดูงานของคุณ',
      'tasks_create': 'กำลังเพิ่มงาน',
      'tasks': 'กำลังอัปเดตงานของคุณ',
      'notify_user': 'กำลังส่งโน้ตถึงคุณ',
      'usage_report': 'กำลังตรวจสอบการใช้งาน',
      'device_read': 'กำลังอ่านข้อมูลอุปกรณ์ของคุณ',
      'device_access': 'กำลังขอเข้าถึงอุปกรณ์',
      'pages_publish': 'กำลังเผยแพร่หน้าเว็บ',
      'pages': 'กำลังอัปเดตหน้าเว็บ',
      'media': 'กำลังสร้างรูปภาพ',
      'media_video': 'กำลังสร้างวิดีโอ',
      'bots_create': 'กำลังสร้างบอตใหม่',
      'bots_update': 'กำลังอัปเดตบอต',
      'bots_list': 'กำลังตรวจดูบอตของคุณ',
      'bots_archive': 'กำลังเก็บบอตถาวร',
      'channel_send': 'กำลังส่งข้อความ',
      'links_ask': 'กำลังถามผู้ช่วยของผู้ติดต่อ',
      'logins_list': 'กำลังตรวจดูข้อมูลเข้าสู่ระบบที่บันทึกไว้',
      'replay_run': 'กำลังทำซ้ำขั้นตอนที่บันทึกไว้',
      'replay_save': 'กำลังบันทึกขั้นตอนเหล่านี้',
      'setup_apply': 'กำลังแนะนำการตั้งค่า',
      'sidebar_organize': 'กำลังจัดระเบียบแถบด้านข้าง',
      'suggestions_add': 'กำลังเพิ่มคำแนะนำ',
      'teach_save_draft': 'กำลังบันทึกแบบร่างสกิล',
      'welcome_name': 'กำลังเลือกชื่อ',
      'secrets_request': 'กำลังขอข้อมูลลับจากคุณ',
      'pages_list': 'กำลังตรวจดูหน้าเว็บของคุณ',
      'pages_share': 'กำลังเปลี่ยนผู้มีสิทธิ์เข้าถึงหน้าเว็บ',
      'projects_create': 'กำลังเริ่มโปรเจกต์',
      'projects_status': 'กำลังตรวจสอบโปรเจกต์',
      'projects_update': 'กำลังอัปเดตโปรเจกต์',
      'projects': 'กำลังวางแผนโปรเจกต์',
      'payments': 'กำลังขออนุมัติชำระเงิน',
      'voice_call': 'กำลังโทรติดต่อธุรกิจ',
      'voice_call_user': 'กำลังโทรหาคุณ',
      'tools_load': 'กำลังเตรียมพร้อม',
      'ui_show': 'กำลังแสดงข้อมูลให้คุณ',
      'start_task': 'กำลังเริ่มเรื่องนี้ในแชท',
      'adult_sites_turn_on': 'กำลังขอเปิดเว็บไซต์สำหรับผู้ใหญ่',
      'connections_attach': 'กำลังเริ่มใช้งานแอป',
      'mail_send': 'กำลังส่งอีเมล',
      'mail_claim': 'กำลังขอที่อยู่อีเมล',
      'other': 'กำลังจัดการให้',
    });
    return '$_temp0';
  }

  @override
  String toolDid(String tool) {
    String _temp0 = intl.Intl.selectLogic(tool, {
      'profile_set_picture': 'เปลี่ยนรูปโปรไฟล์แล้ว',
      'memory_search': 'ค้นหาความจำของคุณแล้ว',
      'memory_write': 'บันทึกลงความจำแล้ว',
      'memory': 'อัปเดตความจำแล้ว',
      'knowledge_search': 'ค้นหาในความรู้ของคุณแล้ว',
      'web_search': 'ค้นหาเว็บแล้ว',
      'web': 'อ่านหน้าเว็บแล้ว',
      'browser_open': 'เปิดเว็บไซต์แล้ว',
      'browser_click': 'คลิกบนหน้าเว็บแล้ว',
      'browser_type': 'พิมพ์บนหน้าเว็บแล้ว',
      'browser_press': 'กดปุ่มแล้ว',
      'browser_scroll': 'เลื่อนหน้าเว็บแล้ว',
      'browser_look': 'ดูหน้าเว็บแล้ว',
      'desktop_click': 'คลิกบนหน้าจอแล้ว',
      'desktop_type': 'พิมพ์แล้ว',
      'desktop_press': 'กดแป้นพิมพ์แล้ว',
      'desktop_launch': 'เปิดแอปแล้ว',
      'desktop_look': 'ดูหน้าจอแล้ว',
      'shell': 'ทำงานบนคอมพิวเตอร์แล้ว',
      'files_read': 'อ่านไฟล์แล้ว',
      'files_write': 'เขียนไฟล์แล้ว',
      'files_list': 'ดูรายการไฟล์แล้ว',
      'files_search': 'ค้นหาไฟล์แล้ว',
      'files_from_chat': 'ดึงไฟล์จากแชทแล้ว',
      'http': 'ติดต่อบริการแล้ว',
      'data_search': 'ค้นหาข้อมูลแล้ว',
      'data_call': 'ดึงข้อมูลแล้ว',
      'skills_load': 'ใช้สกิลแล้ว',
      'skills_create': 'เรียนรู้สกิลใหม่แล้ว',
      'skills_update': 'ปรับปรุงสกิลแล้ว',
      'checkpoint': 'บันทึกจุดคืนค่าแล้ว',
      'computer_restart': 'รีสตาร์ทคอมพิวเตอร์แล้ว',
      'takeover': 'ขอให้คุณเข้าควบคุมแล้ว',
      'delegate': 'ขอให้บอตช่วยงานแล้ว',
      'routines_list': 'ตรวจดูกิจวัตรของคุณแล้ว',
      'routines_create': 'ตั้งค่ากิจวัตรแล้ว',
      'routines_update': 'อัปเดตกิจวัตรแล้ว',
      'routines_delete': 'ลบกิจวัตรแล้ว',
      'watchers_create': 'ตั้งค่าตัวติดตามแล้ว',
      'watchers_list': 'ตรวจดูตัวติดตามของคุณแล้ว',
      'watchers_delete': 'ลบตัวติดตามแล้ว',
      'tasks_list': 'ตรวจดูงานของคุณแล้ว',
      'tasks_create': 'เพิ่มงานแล้ว',
      'tasks': 'อัปเดตงานของคุณแล้ว',
      'notify_user': 'ส่งโน้ตถึงคุณแล้ว',
      'usage_report': 'ตรวจสอบการใช้งานแล้ว',
      'device_read': 'อ่านข้อมูลอุปกรณ์ของคุณแล้ว',
      'device_access': 'ขอเข้าถึงอุปกรณ์แล้ว',
      'pages_publish': 'เผยแพร่หน้าเว็บแล้ว',
      'pages': 'อัปเดตหน้าเว็บแล้ว',
      'media': 'สร้างรูปภาพแล้ว',
      'media_video': 'สร้างวิดีโอแล้ว',
      'bots_create': 'สร้างบอตใหม่แล้ว',
      'bots_update': 'อัปเดตบอตแล้ว',
      'bots_list': 'ตรวจดูบอตของคุณแล้ว',
      'bots_archive': 'เก็บบอตถาวรแล้ว',
      'channel_send': 'ส่งข้อความแล้ว',
      'links_ask': 'ถามผู้ช่วยของผู้ติดต่อแล้ว',
      'logins_list': 'ตรวจดูข้อมูลเข้าสู่ระบบที่บันทึกไว้แล้ว',
      'replay_run': 'ทำซ้ำขั้นตอนที่บันทึกไว้แล้ว',
      'replay_save': 'บันทึกขั้นตอนเหล่านี้แล้ว',
      'setup_apply': 'แนะนำการตั้งค่าแล้ว',
      'sidebar_organize': 'จัดระเบียบแถบด้านข้างแล้ว',
      'suggestions_add': 'เพิ่มคำแนะนำแล้ว',
      'teach_save_draft': 'บันทึกแบบร่างสกิลแล้ว',
      'welcome_name': 'เลือกชื่อแล้ว',
      'secrets_request': 'ขอข้อมูลลับจากคุณแล้ว',
      'pages_list': 'ตรวจดูหน้าเว็บของคุณแล้ว',
      'pages_share': 'เปลี่ยนผู้มีสิทธิ์เข้าถึงหน้าเว็บแล้ว',
      'projects_create': 'เริ่มโปรเจกต์แล้ว',
      'projects_status': 'ตรวจสอบโปรเจกต์แล้ว',
      'projects_update': 'อัปเดตโปรเจกต์แล้ว',
      'projects': 'วางแผนโปรเจกต์แล้ว',
      'payments': 'ขออนุมัติชำระเงินแล้ว',
      'voice_call': 'โทรติดต่อธุรกิจแล้ว',
      'voice_call_user': 'โทรหาคุณแล้ว',
      'tools_load': 'เตรียมพร้อมแล้ว',
      'ui_show': 'แสดงข้อมูลให้คุณแล้ว',
      'start_task': 'เริ่มในแชทแล้ว',
      'adult_sites_turn_on': 'ขอเปิดเว็บไซต์สำหรับผู้ใหญ่แล้ว',
      'connections_attach': 'เริ่มใช้งานแอปแล้ว',
      'mail_send': 'ส่งอีเมลแล้ว',
      'mail_claim': 'ได้ที่อยู่อีเมลแล้ว',
      'other': 'เสร็จแล้ว',
    });
    return '$_temp0';
  }

  @override
  String toolUsingApp(String app) {
    return 'กำลังใช้ $app';
  }

  @override
  String toolUsedApp(String app) {
    return 'ใช้ $app แล้ว';
  }

  @override
  String get toolDetails => 'รายละเอียด';

  @override
  String approvalAsking(String bot) {
    return '$bot ขออนุมัติก่อน';
  }

  @override
  String get approvalLookClosely => 'ดูให้ละเอียดก่อนอนุมัติ';

  @override
  String approvalAttachConnection(String app) {
    return 'เริ่มใช้ $app ที่เชื่อมต่อไว้แล้วในพื้นที่ทำงานนี้';
  }

  @override
  String approvalDontAskAgain(String bot) {
    return 'ให้ $bot ทำสิ่งนี้ได้โดยไม่ต้องถาม';
  }

  @override
  String get pageShareToPublic => 'ทุกคนที่มีลิงก์จะเปิดดูได้';

  @override
  String get pageShareToWorkspace => 'ทุกคนในพื้นที่ทำงานนี้จะเปิดดูได้';

  @override
  String get pageShareToPrivate => 'มีเพียงคุณเท่านั้นที่เปิดดูได้';

  @override
  String approvalAllowedLine(String what) {
    return 'อนุมัติแล้ว: $what';
  }

  @override
  String approvalDeclinedLine(String what) {
    return 'ปฏิเสธแล้ว: $what';
  }

  @override
  String approvalExpiredLine(String what) {
    return 'ไม่ได้ตอบทันเวลา: $what';
  }

  @override
  String approvalStepFailed(String what) {
    return 'อนุมัติแล้ว แต่ไม่สำเร็จ: $what';
  }

  @override
  String approvalStepFailedWhy(String what, String reason) {
    return 'อนุมัติแล้ว แต่ไม่สำเร็จ: $what. $reason';
  }

  @override
  String get callToolFailed => 'ไม่สำเร็จ';

  @override
  String get callToolNeedsOk => 'รอคุณตกลงเพื่อทำต่อ';

  @override
  String get callToolAllow => 'อนุญาต';

  @override
  String get callToolNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get callToolAllowed => 'อนุญาตแล้ว ผลลัพธ์จะแสดงในแชท';

  @override
  String get callToolDeclined => 'คุณเลือกไม่ใช่ตอนนี้';

  @override
  String get callToolBackground => 'ยังทำงานอยู่ ผลลัพธ์จะแสดงในแชท';

  @override
  String get callToolInChat => 'ผลลัพธ์จะแสดงในแชท';

  @override
  String callToolSeconds(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString วินาที';
  }

  @override
  String get callNeedsKeyTitle => 'การโทรต้องใช้คีย์ Google AI';

  @override
  String get callNeedsKeyBody =>
      'สายสนทนาสดทำงานบน Google Gemini Live พื้นที่ทำงานนี้จึงต้องใช้คีย์ Google AI โดยคีย์นี้ใช้เฉพาะกับการโทรเท่านั้น ส่วนการอ่านออกเสียง ป้อนตามคำบอก รูปภาพ และวิดีโอจะใช้บน OpenRouter คุณรับคีย์ฟรีได้ใน AI Studio จากนั้นนำมาเพิ่มที่ คีย์โมเดล แล้วจะโทรได้ทันที มีเพียงเจ้าของและผู้ดูแลพื้นที่ทำงานเท่านั้นที่เพิ่มคีย์ได้';

  @override
  String get callAddKey => 'เพิ่มคีย์ Google AI';

  @override
  String get callGetFreeKey => 'รับคีย์ฟรีจาก Google';

  @override
  String get callMicUnmute => 'เปิดไมค์';

  @override
  String get videoUnmute => 'เปิดเสียง';

  @override
  String get callMicMute => 'ปิดไมค์';

  @override
  String get videoMute => 'ปิดเสียง';

  @override
  String get hangUp => 'วางสาย';

  @override
  String callWith(String bot) {
    return 'โทรกับ $bot';
  }

  @override
  String callSwitchTitle(String from, String to) {
    return 'วางสายจาก $from แล้วโทรหา $to ไหม';
  }

  @override
  String get callSwitchBody =>
      'คุณโทรได้ทีละสาย สายปัจจุบันจะถูกบันทึกไว้ในแชทก่อน';

  @override
  String get callSwitchConfirm => 'วางสายและโทร';

  @override
  String get callVoiceConsentTitle => 'เสียงของคุณจะส่งถึง Google';

  @override
  String get callVoiceConsentBody =>
      'ในการโทรสด Casama จะส่งเสียงและคำพูดของคุณไปยัง Google Gemini Live โดยตรง เพื่อรับฟังและพูดคำตอบของบอต บน Casama Cloud ข้อความจากการโทรจะส่งผ่าน OpenRouter ไปยัง DeepSeek (เพื่อสร้างคำตอบ) และไปยัง TypeSafe, Perplexity และ OpenAI (เพื่อตรวจสอบความปลอดภัยและการทำงาน) ภายใต้การคุ้มครองข้อมูลระดับเดียวกัน และจะไม่นำไปใช้ฝึก AI โดยเด็ดขาด จะไม่มีการส่งข้อมูลใด ๆ จนกว่าคุณจะตกลง คุณหยุดได้ทุกเมื่อในการตั้งค่า › ความเป็นส่วนตัว';

  @override
  String get callVoiceConsentAgree => 'ตกลงและโทร';

  @override
  String get callVoiceConsentNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get callEndedLost =>
      'การโทรสิ้นสุดลงเนื่องจากขาดการเชื่อมต่อนานเกินไป';

  @override
  String get callMinimize => 'ย่อขนาด';

  @override
  String get callEndCall => 'วางสาย';

  @override
  String get callEndAndAnswer => 'วางสายและรับสาย';

  @override
  String get callReconnecting => 'กำลังเชื่อมต่อใหม่…';

  @override
  String callMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '1 นาที',
      zero: 'ไม่ถึง 1 นาที',
    );
    return '$_temp0';
  }

  @override
  String callBubbleLabel(String bot, String time) {
    return 'กำลังโทรกับ $bot, $time แตะเพื่อกลับไปที่สาย';
  }

  @override
  String callReturnBar(String bot) {
    return 'กำลังโทรกับ $bot แตะเพื่อกลับไปที่สาย';
  }

  @override
  String get callOpen => 'เปิดสายโทร';

  @override
  String get callOnHold => 'พักสาย';

  @override
  String get callNotificationLive => 'กำลังโทรอยู่';

  @override
  String get callNotificationMuted => 'ปิดเสียงอยู่';

  @override
  String get callNotificationChannel => 'การโทร';

  @override
  String callTabTitle(String time) {
    return 'กำลังโทร · $time';
  }

  @override
  String get callMenuShow => 'แสดงสายโทร';

  @override
  String get callJobWorking => 'กำลังจัดการให้';

  @override
  String callJobStrip(String task) {
    return 'กำลังทำ: $task';
  }

  @override
  String callJobNeedsYou(String task) {
    return 'รอคุณ: $task';
  }

  @override
  String get callTileWatching => 'มุมมองสด';

  @override
  String get callTileDone => 'เสร็จแล้ว';

  @override
  String get callTileNeedsYou => 'รอคุณ';

  @override
  String callTileLabel(String state) {
    return 'หน้าจอของบอต $state แตะเพื่อดูเต็มจอ';
  }

  @override
  String get callTileHide => 'ซ่อนหน้าจอ';

  @override
  String get screenCardLive => 'สด';

  @override
  String screenCardLabel(String bot, String state) {
    return 'หน้าจอของ $bot $state';
  }

  @override
  String get screenCardOpen => 'เปิดเต็มหน้าจอ';

  @override
  String get screenCardYouHave => 'คุณกำลังควบคุมหน้าจออยู่';

  @override
  String screenCardHeldBy(String name) {
    return '$name กำลังควบคุมหน้าจออยู่';
  }

  @override
  String get screenCardMore => 'ตัวเลือกเพิ่มเติม';

  @override
  String screenCardIntro(String bot) {
    return 'หน้าจอของ $bot แตะเพื่อดู ลากเพื่อย้าย';
  }

  @override
  String get screenCardHideForNow => 'ซ่อนไว้ก่อน';

  @override
  String get screenCardDontShow => 'ไม่ต้องแสดงอัตโนมัติ';

  @override
  String get screenCardTurnedOff =>
      'ปิดการ์ดหน้าจอแล้ว เปิดอีกครั้งได้ในการตั้งค่า';

  @override
  String get screenCardOfferOff =>
      'ซ่อนการ์ดหน้าจอบ่อยใช่ไหม ปิดการใช้งานได้นะ';

  @override
  String get screenCardTurnOff => 'ปิด';

  @override
  String screenCardNeedsYou(String bot) {
    return '$bot ต้องการให้คุณช่วยดูหน้าจอ';
  }

  @override
  String callRecapTitle(String length) {
    return 'การโทร · $length';
  }

  @override
  String get callRecapStarted => 'เริ่มระหว่างการโทร';

  @override
  String get callRecapTaskDone => 'เสร็จแล้ว';

  @override
  String get callRecapTaskFailed => 'ทำไม่สำเร็จ';

  @override
  String get callRecapTaskStopped => 'หยุดแล้ว';

  @override
  String get callRecapTaskRunning => 'ยังทำงานอยู่';

  @override
  String get callRecapOpenRun => 'ดูสิ่งที่บอตทำ';

  @override
  String get summarizeCalls => 'สรุปการโทร';

  @override
  String get summarizeCallsHelp =>
      'หลังจบแต่ละสาย การ์ดจะสรุปเรื่องที่คุยและขั้นตอนถัดไป โดยใช้โมเดลขนาดเล็กของบอตเล็กน้อย';

  @override
  String callCardVoice(String length) {
    return 'การโทรด้วยเสียง · $length';
  }

  @override
  String callCardPhone(String length) {
    return 'โทรศัพท์ · $length';
  }

  @override
  String callCardDropped(String length) {
    return 'สายหลุด · $length';
  }

  @override
  String callCardMissed(String name) {
    return 'สายที่ไม่ได้รับจาก $name';
  }

  @override
  String callCardLive(String name) {
    return 'กำลังโทรกับ $name';
  }

  @override
  String get callCardLiveElsewhere => 'กำลังโทรอยู่บนอุปกรณ์อื่น';

  @override
  String get callCardReturn => 'กลับไปที่สาย';

  @override
  String callCardBotHungUp(String name) {
    return '$name วางสายแล้ว';
  }

  @override
  String get callCardEndedQuiet => 'วางสายหลังเงียบไประยะหนึ่ง';

  @override
  String get callCardEndedLimit => 'วางสายเมื่อครบเวลาการโทร';

  @override
  String get callCardWritingSummary => 'กำลังเขียนสรุป…';

  @override
  String callCardSummaryBy(String name) {
    return 'สรุปโดย $name';
  }

  @override
  String get callCardNextSteps => 'ขั้นตอนถัดไป';

  @override
  String get callCardDoIt => 'ทำเลย';

  @override
  String get callCardDismissStep => 'ปิด';

  @override
  String get callCardStepStarted => 'เริ่มแล้ว';

  @override
  String get callCardStepFailed => 'เริ่มไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get callCardDoneOnCall => 'ทำเสร็จระหว่างการโทร';

  @override
  String callCardMore(int count) {
    return 'อีก $count รายการ';
  }

  @override
  String callCardTranscript(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บทสนทนา · $count รอบ',
      one: 'บทสนทนา · 1 รอบ',
    );
    return '$_temp0';
  }

  @override
  String get callCardTranscriptTitle => 'บทสนทนา';

  @override
  String get callCardSearchTranscript => 'ค้นหาในบทสนทนา';

  @override
  String get callCardNoMatches => 'ไม่พบผลลัพธ์';

  @override
  String get callCardYou => 'คุณ';

  @override
  String get callCardCallBack => 'โทรกลับ';

  @override
  String get callCardCopy => 'คัดลอก';

  @override
  String get callCardCopied => 'คัดลอกแล้ว';

  @override
  String get callCardShare => 'แชร์';

  @override
  String get callCardMoreActions => 'เพิ่มเติม';

  @override
  String get callCardDelete => 'ลบสายโทร';

  @override
  String get callCardDeleteTitle => 'ลบการโทรนี้ไหม';

  @override
  String get callCardDeleteBody =>
      'การ์ดและบทสนทนาจะถูกลบออกจากแชทนี้ งานที่เริ่มไปแล้วจะยังคงเก็บผลลัพธ์ไว้';

  @override
  String get callCardDeleted => 'ลบสายโทรแล้ว';

  @override
  String get callCardDeleteFailed => 'ลบการโทรไม่สำเร็จ';

  @override
  String callCardSemantics(String title, String summary) {
    return '$title $summary';
  }

  @override
  String replyLatency(int ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'เริ่มตอบใน $msString ms';
  }

  @override
  String get voiceSettings => 'เสียง';

  @override
  String get voiceSettingsHelp =>
      'เสียงอ่านออกเสียงและเครื่องมือที่บอตใช้ได้ขณะโทร';

  @override
  String get callTools => 'เครื่องมือขณะโทร';

  @override
  String get callToolsHelp =>
      'ระหว่างโทร บอตใช้ความจำ ค้นหาเว็บ ส่งโน้ตถึงคุณ กิจวัตร และทิกเก็ตได้อยู่แล้ว และส่งต่องานใหญ่มาที่แชท เพิ่มเครื่องมือจากแอปที่เชื่อมต่อเพื่อให้บอตใช้แบบสดได้ โดยแต่ละเครื่องมือจะมีค่าใช้จ่ายเพิ่มเล็กน้อยในทุกสาย';

  @override
  String get callToolsNone =>
      'บอตนี้ยังไม่ได้เปิดใช้แอปที่เชื่อมต่อ เปิดใช้งานในการเชื่อมต่อของบอตก่อน แล้วมาเลือกเครื่องมือที่นี่';

  @override
  String get openIntegrations => 'เปิดการเชื่อมต่อเสริม';

  @override
  String callToolsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพิ่มเครื่องมือจากแอปที่เชื่อมต่อแล้ว $countString รายการ',
      one: 'เพิ่มเครื่องมือจากแอปที่เชื่อมต่อแล้ว 1 รายการ',
      zero: 'เฉพาะเครื่องมือเสียงในตัว',
    );
    return '$_temp0';
  }

  @override
  String get voiceId => 'ID เสียง (ไม่บังคับ)';

  @override
  String get voiceIdHelp =>
      'ชื่อเสียงของ Gemini เช่น Kore หรือ Puck หากเว้นว่างจะใช้ Kore';

  @override
  String get useThisComputer => 'ใช้คอมพิวเตอร์เครื่องนี้สำหรับบอต';

  @override
  String get companionDesktopOnly =>
      'มีเพียงแอปเดสก์ท็อป (macOS, Windows, Linux) เท่านั้นที่ใช้เป็นคอมพิวเตอร์ของบอตได้';

  @override
  String get companionIntro =>
      'อนุญาตให้บอตที่เลือกทำงานบนคอมพิวเตอร์เครื่องนี้: รันคำสั่ง แก้ไขไฟล์ในโฟลเดอร์ที่คุณเลือก ท่องเว็บ และใช้แอป ทุกอย่างที่บอตทำจะแสดงบนหน้าจอและหยุดได้ ระบบปิดไว้จนกว่าคุณจะอนุมัติแต่ละความสามารถ';

  @override
  String get thisComputer => 'คอมพิวเตอร์เครื่องนี้';

  @override
  String get companionOnline =>
      'เปิดอยู่: บอตที่คุณอนุญาตใช้คอมพิวเตอร์เครื่องนี้ได้';

  @override
  String get companionError => 'ติดต่อ Casama ไม่ได้ กำลังลองใหม่';

  @override
  String get companionOff => 'ปิดอยู่';

  @override
  String get companionCapabilities => 'สิ่งที่บอตทำได้';

  @override
  String get companionCapabilitiesHelp =>
      'อนุมัติทีละรายการ การกระทำที่มีความเสี่ยงสูงจะถามคุณเสมอ ไม่ว่าบอตจะมีความเป็นอิสระระดับใด';

  @override
  String get capShell => 'รันคำสั่ง (ภายในโฟลเดอร์ที่แชร์)';

  @override
  String get capFiles => 'อ่านและแก้ไขไฟล์ในโฟลเดอร์ที่แชร์';

  @override
  String get capBrowser => 'ใช้เบราว์เซอร์ (แยกต่างหากจากของคุณ)';

  @override
  String get capDesktop => 'ใช้แอปเดสก์ท็อป';

  @override
  String get sharedFolders => 'โฟลเดอร์ที่แชร์';

  @override
  String get sharedFoldersHelp => 'บอตเข้าถึงได้เฉพาะโฟลเดอร์เหล่านี้';

  @override
  String get addFolder => 'เพิ่มโฟลเดอร์';

  @override
  String get botsAllowed => 'บอตที่อนุญาต';

  @override
  String get botsAllowedHelp =>
      'บอตที่อนุญาตยังทำงานบนคอมพิวเตอร์เครื่องนี้ได้ด้วย แต่ละตัวยังมีคอมพิวเตอร์ของตัวเองและใช้งานเครื่องนั้น เว้นแต่งานจะต้องใช้เครื่องนี้';

  @override
  String get worksOnTitle => 'ทำงานบน';

  @override
  String worksOnSubtitle(String bot) {
    return 'ตำแหน่งที่ $bot รันคำสั่ง ใช้ไฟล์ และท่องเว็บให้คุณ';
  }

  @override
  String get worksOnAuto => 'อัตโนมัติ';

  @override
  String worksOnAutoHelp(String bot) {
    return '$bot จะเลือกให้ในแต่ละขั้น: ใช้คอมพิวเตอร์ของตัวเอง เว้นแต่งานจะต้องใช้คอมพิวเตอร์ของคุณ';
  }

  @override
  String get worksOnBot => 'เฉพาะคอมพิวเตอร์ของบอต';

  @override
  String get worksOnBotHelp => 'จะไม่ใช้คอมพิวเตอร์ของคุณเลย';

  @override
  String get worksOnMine => 'เฉพาะคอมพิวเตอร์ของฉัน';

  @override
  String get worksOnMineHelp =>
      'ทุกอย่างเกิดขึ้นบนคอมพิวเตอร์ของคุณ เครื่องจึงต้องเปิดอยู่';

  @override
  String worksOnMineHelpNamed(String computer) {
    return 'ทุกอย่างเกิดขึ้นบน $computer เครื่องจึงต้องเปิดอยู่';
  }

  @override
  String worksOnLine(String mode) {
    return 'ทำงานบน: $mode';
  }

  @override
  String placesTitle(String bot) {
    return 'ตำแหน่งที่ $bot ทำงาน';
  }

  @override
  String get placesSubtitle =>
      'เลือกคอมพิวเตอร์ที่จะดูที่นี่ ส่วน “ทำงานบน” จะกำหนดว่าบอตทำงานที่ไหน';

  @override
  String placesBarLabel(String computer, String mode) {
    return 'กำลังแสดง $computer · ทำงานบน: $mode · เปลี่ยน';
  }

  @override
  String get placeYoursOnline => 'คอมพิวเตอร์ของคุณ · ออนไลน์';

  @override
  String get placeYoursOffline => 'คอมพิวเตอร์ของคุณ · ออฟไลน์';

  @override
  String get placeTeamComputer => 'คอมพิวเตอร์ทีม';

  @override
  String placeBotsOwn(String bot) {
    return 'คอมพิวเตอร์ของ $bot';
  }

  @override
  String actionOnComputer(String action, String computer) {
    return '$action บน $computer';
  }

  @override
  String get botYourComputer => 'คอมพิวเตอร์ของคุณ';

  @override
  String botYourComputerLine(String computer, String mode) {
    return '$computer · $mode';
  }

  @override
  String get botYourComputerNone =>
      'ยังไม่อนุญาตบนคอมพิวเตอร์ของคุณเครื่องใดเลย';

  @override
  String botYourComputerHow(String bot) {
    return 'หากต้องการให้ $bot ทำงานบนคอมพิวเตอร์ของคุณด้วย ให้เปิด Casama บนเครื่องนั้นแล้วเปิดใช้งานที่ การตั้งค่า → ใช้คอมพิวเตอร์เครื่องนี้สำหรับบอต → บอตที่อนุญาต ไม่ว่าจะเลือกแบบใด บอตก็ยังมีคอมพิวเตอร์ของตัวเองอยู่';
  }

  @override
  String get routineWhere => 'ตำแหน่งที่ทำงาน';

  @override
  String get routineWhereHelp => 'ตำแหน่งที่กิจวัตรนี้รันคำสั่งและใช้ไฟล์';

  @override
  String get routineWhereBot => 'คอมพิวเตอร์ของบอต';

  @override
  String get routineWhereBotHelp =>
      'ทำงานได้เสมอไม่ว่าคอมพิวเตอร์ของคุณจะเปิดอยู่หรือไม่';

  @override
  String get routineWhereMine => 'คอมพิวเตอร์ของฉันเมื่อเปิดอยู่';

  @override
  String get routineWhereMineHelp =>
      'สำหรับงานที่ใช้ไฟล์และแอปของคุณเอง รอบการทำงานจะแจ้งให้ทราบหากคอมพิวเตอร์ปิดอยู่';

  @override
  String get routineUsesComputer => 'ใช้คอมพิวเตอร์';

  @override
  String get routineUsesComputerOn =>
      'บันทึกไฟล์ รันคำสั่ง และเปิดดูหน้าเว็บได้';

  @override
  String get routineUsesComputerOff =>
      'อ่านเฉพาะแอปของคุณ เว็บ และความจำ เร็วกว่าและไม่ปลุกคอมพิวเตอร์';

  @override
  String get computerBotsAllowed => 'บอตที่อนุญาต';

  @override
  String get unpairComputer => 'หยุดใช้คอมพิวเตอร์เครื่องนี้และยกเลิกการจับคู่';

  @override
  String botActingHere(String bot, String action) {
    return '$bot กำลังทำงานบนคอมพิวเตอร์เครื่องนี้: $action';
  }

  @override
  String get quickAsk => 'ถามด่วน';

  @override
  String get quickAskHint => 'ถามอะไรบอตก็ได้…';

  @override
  String get bot => 'บอต';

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
  String get cloudModelsTitle => 'โมเดลบนคลาวด์';

  @override
  String get cloudModelsHelp =>
      'มีผลกับเซิร์ฟเวอร์ Cloud ทุกเครื่องภายในไม่กี่วินาที';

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
  String get connectionsTitle => 'การเชื่อมต่อแอป';

  @override
  String get connectionsServerComposio => 'บัญชี Composio ของ Casama';

  @override
  String get connectionsServerComposioHelp =>
      'แอปที่ไม่มีหน้าลงชื่อเข้าใช้ของตัวเองจะเชื่อมต่อได้ในคลิกเดียวผ่านบัญชี Composio ของเซิร์ฟเวอร์นี้';

  @override
  String get connectionsOwnAccounts => 'บัญชีของแต่ละคนเอง';

  @override
  String get connectionsOwnAccountsHelp =>
      'แต่ละคนใช้บัญชี Composio, Pipedream หรือ Zapier ของตัวเอง';

  @override
  String get connectionsNoComposioKey =>
      'เพิ่ม COMPOSIO_API_KEY ในเซิร์ฟเวอร์นี้เพื่อใช้บัญชีของ Casama';

  @override
  String get connectionsGoogleTitle => 'แอป Google';

  @override
  String get connectionsGoogleComposio => 'ผ่าน Composio';

  @override
  String get connectionsGoogleComposioHelp =>
      'Gmail, Calendar, Drive และอีกมากมายใช้งานได้ทันที';

  @override
  String get connectionsGoogleDirect => 'เซิร์ฟเวอร์ของ Google เอง';

  @override
  String get connectionsGoogleDirectHelp =>
      'ต้องลงทะเบียนเข้าร่วม Google Workspace Developer Preview';

  @override
  String get notInstanceOwner =>
      'มีเพียงเจ้าของอินสแตนซ์เท่านั้นที่เปิดคอนโซลผู้ดูแลได้';

  @override
  String get runs24h => 'รอบการทำงาน (24 ชม.)';

  @override
  String get failedRuns24h => 'รอบการทำงานที่ล้มเหลว (24 ชม.)';

  @override
  String get cost24h => 'ค่าใช้จ่าย (24 ชม.)';

  @override
  String get computersRunning => 'คอมพิวเตอร์ที่ทำงานอยู่';

  @override
  String get devicesOnline => 'คอมพิวเตอร์ส่วนตัวที่ออนไลน์';

  @override
  String get editQuotas => 'แก้ไขโควตา';

  @override
  String get maxBots => 'จำกัดจำนวนบอต';

  @override
  String get monthlyUsd => 'วงเงินใช้จ่ายรายเดือน (USD)';

  @override
  String updateAvailable(String latest, String current) {
    return 'มี Casama $latest พร้อมให้ใช้งานแล้ว (คุณกำลังใช้ $current)';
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
      other: '$nString พื้นที่ทำงาน',
    );
    return '$_temp0';
  }

  @override
  String lastSignIn(String when) {
    return 'ลงชื่อเข้าใช้เมื่อ $when';
  }

  @override
  String quotasFor(String name) {
    return 'โควตาสำหรับ $name';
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
      other: '$nString สมาชิก',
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
      other: '$nString บอต',
    );
    return '$_temp0';
  }

  @override
  String cost30d(String usd) {
    return '$usd ใน 30 วัน';
  }

  @override
  String get connectingToServer => 'กำลังเชื่อมต่อกับ Casama…';

  @override
  String get cannotReachServer => 'ติดต่อเซิร์ฟเวอร์ Casama ของคุณไม่ได้';

  @override
  String get connectionFailed =>
      'ติดต่อเซิร์ฟเวอร์ Casama ของคุณไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get serverNotResponding =>
      'เซิร์ฟเวอร์ Casama ของคุณไม่ตอบสนองในขณะนี้ ลองอีกครั้งในอีกสักครู่';

  @override
  String cannotReachServerHelp(String url) {
    return 'ตรวจสอบการเชื่อมต่อของคุณ หรือตรวจดูว่าเซิร์ฟเวอร์ที่ $url กำลังทำงานอยู่';
  }

  @override
  String get serverUnreachableBody =>
      'ตรวจสอบว่าคุณออนไลน์อยู่ หากออนไลน์อยู่ เซิร์ฟเวอร์อาจกำลังรีสตาร์ท เราจะลองเชื่อมต่อต่อให้';

  @override
  String retryingIn(int seconds) {
    return 'กำลังลองใหม่ใน $seconds วินาที';
  }

  @override
  String get retryingNow => 'กำลังลอง…';

  @override
  String get upgradeTitle => 'อัปเกรดแพ็กเกจของคุณ';

  @override
  String get upgrade => 'อัปเกรด';

  @override
  String get notNow => 'ไม่ใช่ตอนนี้';

  @override
  String get seePlans => 'ดูแพ็กเกจ';

  @override
  String get billing => 'การเรียกเก็บเงิน';

  @override
  String get billingOffSelfHosted =>
      'ปิดการเรียกเก็บเงินบนเซิร์ฟเวอร์นี้ เซิร์ฟเวอร์นี้ใช้สิทธิ์การใช้งานของตัวเอง: การใช้งานส่วนตัวฟรีสำหรับ 1 คน และทีมใช้สิทธิ์การใช้งานรุ่นธุรกิจ';

  @override
  String get restorePurchases => 'กู้คืนการซื้อ';

  @override
  String get restoreStarted => 'กำลังตรวจสอบการซื้อของคุณ…';

  @override
  String get plans => 'แพ็กเกจ';

  @override
  String get currentPlan => 'แพ็กเกจปัจจุบัน';

  @override
  String subscribeFor(String price) {
    return 'สมัครสมาชิก ($price)';
  }

  @override
  String get subscribeOnWeb => 'สมัครสมาชิกบนเว็บ';

  @override
  String get credits => 'เครดิต';

  @override
  String get creditHistory => 'ประวัติเครดิต';

  @override
  String get creditReasonPurchase => 'ซื้อเครดิตแล้ว';

  @override
  String get creditReasonGrant => 'เพิ่มเครดิตแล้ว';

  @override
  String get creditReasonRefund => 'คืนเงิน';

  @override
  String get creditReasonAdjustment => 'ปรับยอด';

  @override
  String get creditReasonExpire => 'เครดิตหมดอายุ';

  @override
  String limitBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString บอต',
    );
    return '$_temp0';
  }

  @override
  String get limitBotsUnlimited => 'บอตไม่จำกัด';

  @override
  String get unlimitedValue => 'ไม่จำกัด';

  @override
  String trialDaysFree(int n) {
    return 'ฟรี $n วัน';
  }

  @override
  String get extraPeople => 'สมาชิกเพิ่มเติม';

  @override
  String extraPeopleHelp(String price, int seats) {
    return '$price ต่อคนต่อเดือน นอกเหนือจาก $seats สิทธิ์ผู้ใช้ที่รวมในแพ็กเกจของคุณ';
  }

  @override
  String get extraPeopleSaved => 'อัปเดตจำนวนสมาชิกเพิ่มเติมแล้ว';

  @override
  String limitComputerHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString ชั่วโมงคอมพิวเตอร์ต่อเดือน';
  }

  @override
  String limitCredits(String amount) {
    return 'เครดิต $amount ต่อเดือน';
  }

  @override
  String get viaWeb => 'เรียกเก็บเงินผ่านเว็บ';

  @override
  String get viaAppStore => 'เรียกเก็บเงินผ่าน App Store';

  @override
  String get viaGooglePlay => 'เรียกเก็บเงินผ่าน Google Play';

  @override
  String get yourPlan => 'แพ็กเกจของคุณ';

  @override
  String planEndsOn(String date) {
    return 'สิ้นสุดวันที่ $date';
  }

  @override
  String planRenewsOn(String date) {
    return 'ต่ออายุวันที่ $date';
  }

  @override
  String creditsBalance(String amount) {
    return 'เครดิต: $amount';
  }

  @override
  String get manageSubscription => 'จัดการการสมัครสมาชิก';

  @override
  String get compViaCasama => 'ฟรีจาก Casama';

  @override
  String compFreeUntil(String date) {
    return 'ฟรีถึง $date';
  }

  @override
  String testPurchaseLimits(String credits, String daily) {
    return 'การซื้อทดสอบ ใช้ขีดจำกัดสำหรับผู้ทดสอบ: เครดิต $credits ต่อเดือน และ $daily ต่อวัน';
  }

  @override
  String compKeepPlan(String plan) {
    return 'ใช้ $plan ต่อ';
  }

  @override
  String get haveGiftCode => 'มีรหัสของขวัญไหม';

  @override
  String get redeemCodeTitle => 'แลกใช้รหัสของขวัญ';

  @override
  String get redeemCodeIntro =>
      'กรอกรหัสที่คุณได้รับ แพ็กเกจจะเปิดใช้งานในพื้นที่ทำงานที่คุณเลือกโดยไม่มีค่าใช้จ่าย';

  @override
  String get redeemCodeLabel => 'รหัสของขวัญ';

  @override
  String get redeemCodeChecking => 'กำลังตรวจสอบ…';

  @override
  String redeemCodeGives(String plan, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$plan ฟรี $months เดือน',
      one: '$plan ฟรี 1 เดือน',
    );
    return '$_temp0';
  }

  @override
  String get redeemCodeInvalid => 'รหัสนี้ไม่มีอยู่หรือใช้งานไม่ได้แล้ว';

  @override
  String get redeemCodeWorkspace => 'พื้นที่ทำงาน';

  @override
  String get redeemCodeSubmit => 'แลกใช้';

  @override
  String get redeemCodeFinePrint =>
      'ใช้รหัสของขวัญได้ 1 รหัสต่อคน เมื่อครบกำหนด พื้นที่ทำงานจะเปลี่ยนเป็นแพ็กเกจฟรี เว้นแต่คุณจะเลือกแพ็กเกจอื่น';

  @override
  String redeemCodeDoneTitle(String plan) {
    return 'คุณได้รับ $plan แล้ว';
  }

  @override
  String redeemCodeDoneBody(String plan, String date) {
    return 'พื้นที่ทำงานของคุณใช้งาน $plan ได้ฟรีถึง $date เปิด Casama บนอุปกรณ์ใดก็ได้เพื่อเริ่มใช้งาน';
  }

  @override
  String get redeemCodeAppsTitle => 'ดาวน์โหลดแอป Casama';

  @override
  String redeemCodeAppsBody(String plan) {
    return 'Casama ใช้งานได้ดีที่สุดในแอปเนทีฟสำหรับ iPhone, Android, Mac, Windows และ Linux ลงชื่อเข้าใช้ด้วยบัญชีนี้ แล้วแพ็กเกจ $plan ของคุณจะพร้อมใช้งานทันที';
  }

  @override
  String get redeemCodeDownloadApps => 'ดาวน์โหลดแอป';

  @override
  String get redeemCodeStartWeb => 'เริ่มใช้งานบนเว็บ';

  @override
  String get redeemCodeStartNow => 'เริ่มแชท';

  @override
  String get redeemCodeOtherDevices => 'รับ Casama บนอุปกรณ์อื่น';

  @override
  String get redeemCodeOpenBilling => 'เปิดการเรียกเก็บเงิน';

  @override
  String get redeemCodeNoWorkspace =>
      'รหัสของขวัญใช้ได้กับพื้นที่ทำงานที่คุณเป็นเจ้าของ สร้างพื้นที่ทำงานก่อนแล้วเปิดลิงก์นี้อีกครั้ง';

  @override
  String get redeemCodeUnavailable =>
      'ฟีเจอร์นี้ยังไม่พร้อมใช้งานในแอปเวอร์ชันนี้';

  @override
  String usageComputerHours(String hours) {
    return 'คอมพิวเตอร์บนคลาวด์: $hours ชม.';
  }

  @override
  String usageLiveViewMinutes(String minutes) {
    return 'มุมมองสด: $minutes นาที';
  }

  @override
  String get thisMonth => 'เดือนนี้';

  @override
  String get noBillableUsage => 'ยังไม่มีการใช้งานที่มีค่าใช้จ่าย';

  @override
  String get linkCloud => 'Casama Link';

  @override
  String get linkCloudHelp =>
      'เชื่อมต่อ Casama ที่โฮสต์เองเข้ากับพื้นที่ทำงานนี้ ที่อยู่สาธารณะและการแจ้งเตือนใช้งานได้ฟรี ส่วนคอมพิวเตอร์บนคลาวด์และเครดิตโมเดลจะเรียกเก็บเงินที่นี่';

  @override
  String get linkCloudNewKey => 'คีย์ Casama Link ใหม่';

  @override
  String get linkCloudKeyCreated => 'สร้างคีย์แล้ว';

  @override
  String get linkCloudKeyOnce =>
      'คัดลอกไว้ตอนนี้ เพราะจะแสดงเพียงครั้งเดียว นำไปตั้งค่าบนเซิร์ฟเวอร์ของคุณด้วย CASAMA_CLOUD_URL';

  @override
  String get copy => 'คัดลอก';

  @override
  String get revoke => 'เพิกถอน';

  @override
  String get instanceName => 'ชื่อเซิร์ฟเวอร์';

  @override
  String get server => 'เซิร์ฟเวอร์';

  @override
  String get serverAddress => 'ที่อยู่เซิร์ฟเวอร์';

  @override
  String get serverAddressInvalid =>
      'กรอกที่อยู่เซิร์ฟเวอร์ เช่น https://casama.example.com หรือ http://192.168.1.20:8080';

  @override
  String get serverResetToDefault => 'รีเซ็ตเป็น Casama Cloud';

  @override
  String get connect => 'เชื่อมต่อ';

  @override
  String get changeServer => 'ใช้เซิร์ฟเวอร์อื่น';

  @override
  String serverIs(String host) {
    return 'เซิร์ฟเวอร์: $host';
  }

  @override
  String get continueWithSso => 'ดำเนินการต่อด้วย SSO';

  @override
  String get workEmail => 'อีเมลที่ทำงาน';

  @override
  String get privacy => 'ความเป็นส่วนตัว';

  @override
  String get exportMyData => 'ส่งออกข้อมูลของฉัน';

  @override
  String get exportMyDataHelp =>
      'บอต แชท รอบการทำงาน ความจำ และการตั้งค่า โดยไม่มีข้อมูลลับ';

  @override
  String exportReady(String kb) {
    return 'ส่งออกพร้อมแล้ว ($kb KB)';
  }

  @override
  String get runHistoryRetention => 'เก็บประวัติการทำงานไว้นาน';

  @override
  String get runHistoryRetentionHelp =>
      'เหตุการณ์การทำงานที่เก่ากว่าจะถูกลบอัตโนมัติ';

  @override
  String days(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString วัน',
    );
    return '$_temp0';
  }

  @override
  String get deleteAccount => 'ลบบัญชีของฉัน';

  @override
  String get deleteAccountHelp => 'ลบข้อมูลของคุณหลังจากช่วงเวลาผ่อนผันสั้น ๆ';

  @override
  String get deleteAccountQuestion => 'ลบบัญชีของคุณไหม';

  @override
  String deleteAccountConfirm(String email) {
    return 'พื้นที่ทำงานที่คุณเป็นเจ้าของเพียงคนเดียวจะถูกลบไปพร้อมกับบัญชีของคุณ รวมถึงบอตและคอมพิวเตอร์ในพื้นที่ทำงานนั้น ระบบจะยกเลิกแพ็กเกจที่ซื้อผ่านเว็บให้อัตโนมัติ ส่วนแพ็กเกจที่ซื้อผ่าน App Store หรือ Google Play จะไม่ยกเลิกให้อัตโนมัติ คุณต้องไปยกเลิกในสโตร์นั้นเอง พิมพ์ $email เพื่อยืนยัน';
  }

  @override
  String get accountDeleted => 'กำหนดเวลาลบบัญชีแล้ว';

  @override
  String accountDeletedBody(String date) {
    return 'คุณออกจากระบบแล้ว ข้อมูลของคุณจะถูกลบในวันที่ $date';
  }

  @override
  String toolSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ขั้นตอน',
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
      other: 'แสดงอีก $countString ขั้นตอนก่อนหน้า',
      one: 'แสดงอีก 1 ขั้นตอนก่อนหน้า',
    );
    return '$_temp0';
  }

  @override
  String get copied => 'คัดลอกแล้ว';

  @override
  String get jumpToLatest => 'ไปยังล่าสุด';

  @override
  String get chatViewFullTable => 'ดูตารางเต็ม';

  @override
  String get chatShowMore => 'แสดงเพิ่มเติม';

  @override
  String get chatShowLess => 'แสดงน้อยลง';

  @override
  String get chatTableTitle => 'ตาราง';

  @override
  String chatEmptySubtitle(String bot) {
    return 'ถาม $bot ได้ทุกเรื่อง หรือแตะไอเดียด้านล่าง';
  }

  @override
  String get suggestPlanDay => 'ช่วยวางแผนวันนี้ให้หน่อย';

  @override
  String get suggestWriteMessage => 'ช่วยเขียนข้อความให้หน่อย';

  @override
  String get suggestExplain => 'ช่วยค้นข้อมูลแล้วอธิบายแบบเข้าใจง่าย';

  @override
  String get suggestCapabilities => 'คุณช่วยอะไรได้บ้าง';

  @override
  String connectedAppSummary(String app) {
    return 'เชื่อมต่อ $app แล้ว';
  }

  @override
  String serverNotChecked(String host) {
    return 'Casama ยังไม่ได้ตรวจสอบเซิร์ฟเวอร์นี้ เชื่อมต่อเฉพาะเมื่อคุณเชื่อถือ $host';
  }

  @override
  String get serverNotCheckedShort =>
      'Casama ยังไม่ได้ตรวจสอบเซิร์ฟเวอร์นี้ เชื่อมต่อเฉพาะเมื่อคุณเชื่อถือผู้ดูแลระบบ';

  @override
  String get serverAddressLabel => 'ที่อยู่เซิร์ฟเวอร์';

  @override
  String get serverAddressHelp =>
      'วางที่อยู่ของเซิร์ฟเวอร์ หากมีคีย์รวมอยู่ ระบบจะเข้ารหัสเก็บไว้และไม่แสดงในแชท';

  @override
  String get serverChecking => 'กำลังตรวจสอบเซิร์ฟเวอร์…';

  @override
  String serverSignInOn(String host) {
    return 'คุณจะลงชื่อเข้าใช้บน $host';
  }

  @override
  String get serverUseKey => 'ใช้คีย์แทน';

  @override
  String get serverUseSignIn => 'ลงชื่อเข้าใช้แทน';

  @override
  String serverSignInUnavailable(String name) {
    return '$name ไม่รองรับการลงชื่อเข้าใช้ผ่านเบราว์เซอร์จากเซิร์ฟเวอร์ Casama นี้ ให้ใช้คีย์แทน';
  }

  @override
  String get serverNoSignIn => 'เซิร์ฟเวอร์นี้ใช้งานได้โดยไม่ต้องลงชื่อเข้าใช้';

  @override
  String get serverHeaderLabel => 'ชื่อส่วนหัว (ไม่บังคับ)';

  @override
  String get serverToolsTitle => 'เครื่องมือที่ใช้ได้';

  @override
  String get serverToolsHelp =>
      'ปิดสวิตช์รายการที่ไม่ต้องการได้ บอตจะยังคงถามก่อนทำขั้นตอนที่มีความเสี่ยง';

  @override
  String addedInChatBy(String bot) {
    return 'เพิ่มในแชทโดย $bot';
  }

  @override
  String serverNeedsThisComputer(String name) {
    return '$name รันบนคอมพิวเตอร์ของคุณเอง เปิด Casama บนเครื่องนั้นแล้วเปิดใช้ “ใช้คอมพิวเตอร์เครื่องนี้” เพื่อเพิ่มเข้ามา';
  }

  @override
  String get connectAppsTitle => 'เชื่อมต่อแอปของคุณ';

  @override
  String get moreApps => 'เพิ่มเติม';

  @override
  String addAppTile(String app) {
    return 'เพิ่ม $app ให้บอตนี้';
  }

  @override
  String appAddedToBot(String app, String bot) {
    return 'เพิ่ม $app ให้ $bot แล้ว';
  }

  @override
  String get connectAppsHint =>
      'ให้ฉันอ่านและจัดการในเครื่องมือที่คุณใช้อยู่แล้วได้';

  @override
  String connectAppTile(String app) {
    return 'เชื่อมต่อ $app';
  }

  @override
  String get showComputer => 'แสดงคอมพิวเตอร์';

  @override
  String get hideComputer => 'ซ่อนคอมพิวเตอร์';

  @override
  String get moreActions => 'เพิ่มเติม';

  @override
  String get noConversations => 'ยังไม่มีการสนทนา';

  @override
  String get untitledChat => 'การสนทนาใหม่';

  @override
  String get listening => 'กำลังฟัง…';

  @override
  String get orLabel => 'หรือ';

  @override
  String get notificationsPrimerBubble => 'อย่าพลาดเรื่องสำคัญ';

  @override
  String get notificationsPrimerTitle => 'เปิดการแจ้งเตือน';

  @override
  String get notificationsPrimerBody =>
      'บอตของคุณจะแจ้งให้ทราบเมื่อต้องการการตัดสินใจจากคุณ หรือเมื่อทำงานเสร็จแล้ว';

  @override
  String get notificationsPrimerBlockedBody =>
      'Chrome กำลังบล็อกการแจ้งเตือนสำหรับเว็บไซต์นี้ อนุญาตจากไอคอนรูปกุญแจในแถบที่อยู่ แล้วแตะ “เปิด” อีกครั้ง';

  @override
  String get notificationsTurnOn => 'เปิด';

  @override
  String get autoUpdates => 'อัปเดตอัตโนมัติ';

  @override
  String get autoUpdatesHelp => 'ติดตั้งเวอร์ชันใหม่เมื่อคุณออกจากแอป';

  @override
  String get upToDate => 'Casama เป็นเวอร์ชันล่าสุดแล้ว';

  @override
  String get noReleasesToCheck =>
      'ยังไม่มีการเผยแพร่เวอร์ชันสำหรับคอมพิวเตอร์เครื่องนี้ จึงยังไม่มีเวอร์ชันให้เปรียบเทียบ';

  @override
  String get updateBannerTitle => 'Casama เวอร์ชันใหม่พร้อมแล้ว';

  @override
  String get updateNewVersion => 'มีอัปเดตพร้อมใช้งาน';

  @override
  String get updateDownloaded => 'ดาวน์โหลด Casama เวอร์ชันใหม่แล้ว';

  @override
  String get updateRestart => 'รีสตาร์ท';

  @override
  String get updateWebUpdated => 'อัปเดต Casama แล้ว';

  @override
  String get updateReload => 'โหลดซ้ำ';

  @override
  String updateReady(String version) {
    return 'มี Casama $version พร้อมให้ใช้งานแล้ว';
  }

  @override
  String appVersion(String version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String whatsNewTitle(String version) {
    return 'มีอะไรใหม่ใน Casama $version';
  }

  @override
  String get whatsNewGotIt => 'รับทราบ';

  @override
  String get whatsNewSubtitle =>
      'สิ่งที่เปลี่ยนแปลงตั้งแต่การอัปเดตครั้งล่าสุดของคุณ';

  @override
  String get whatsNew162Updates =>
      'Casama จะแจ้งให้คุณทราบเมื่อเวอร์ชันใหม่พร้อมแล้ว และเว็บแอปจะอัปเดตเองตอนที่คุณไม่อยู่';

  @override
  String get whatsNew010Calls =>
      'โทรหาบอตของคุณแล้วคุยกันได้เลย บอตจะตอบกลับเป็นเสียงพร้อมคำบรรยาย';

  @override
  String get whatsNew010Looks =>
      'ปรับแต่ง Casama ในแบบคุณ: ธีม ชุดสี ฟอนต์ และวอลเปเปอร์ใน การตั้งค่า → ลักษณะ พร้อมเพิ่มเติมในแกลเลอรี';

  @override
  String get whatsNew010AboutYou =>
      'บอกข้อมูลเกี่ยวกับตัวคุณให้บอตรู้ครั้งเดียวใน การตั้งค่า → เกี่ยวกับคุณ ทั้งชื่อที่ใช้เรียกและสไตล์คำตอบที่ชอบ';

  @override
  String get whatsNew010SignIn =>
      'ลงชื่อเข้าใช้ด้วยพาสคีย์, Apple, Google หรือรหัสจากอีเมลของคุณ';

  @override
  String get openAtLogin => 'เปิดเมื่อเข้าสู่ระบบ';

  @override
  String get openAtLoginHelp => 'พร้อมใช้ปุ่มลัดถามด่วนทันที';

  @override
  String get signInTagline => 'เพื่อนร่วมทีมที่ยังทำงานต่อแม้คุณปิดแอปไปแล้ว';

  @override
  String get signInTagline2 => 'พบกับทีม AI ของคุณ';

  @override
  String get signInTagline3 => 'AI ที่ไม่ได้แค่คุย แต่ทำงานให้เสร็จจริง';

  @override
  String get signInTagline4 => 'เพื่อนร่วมทีมมากความสามารถที่ถามคุณก่อนลงมือทำ';

  @override
  String get signInTagline5 => 'มอบหมายงานไว้ กลับมาอีกทีก็เสร็จแล้ว';

  @override
  String get noBotsHelp =>
      'บอตคือเพื่อนร่วมทีมที่มีคอมพิวเตอร์เป็นของตัวเอง สร้างบอตสักตัวเพื่อเริ่มแชท';

  @override
  String get newBotSubtitle =>
      'เพื่อนร่วมทีมที่มีคอมพิวเตอร์และความจำเป็นของตัวเอง';

  @override
  String get newBotStartTitle => 'ต้องการให้บอตทำอะไร';

  @override
  String get newBotDescribeHint =>
      'อธิบายสั้น ๆ ในประโยคเดียว เช่น “คอยดูกล่องข้อความของฉันและร่างคำตอบ”';

  @override
  String get newBotOrPersona => 'หรือเริ่มจากบุคลิก';

  @override
  String get newBotImport => 'นำเข้าบอต';

  @override
  String get newBotImportHelp =>
      'จากไฟล์ โฟลเดอร์เอเจนต์ หรือการตั้งค่าที่วางไว้';

  @override
  String get newBotStartBlank => 'เริ่มจากว่างเปล่า';

  @override
  String get newBotStartBlankHelp => 'ตั้งชื่อ แล้วบอกว่าให้ทำอะไรทีหลัง';

  @override
  String get newBotDrafting => 'กำลังร่างบอตของคุณ…';

  @override
  String get newBotDraftOffline =>
      'ร่างตอนนี้ไม่สำเร็จ จึงใช้ข้อความของคุณเป็นคำสั่งแทน';

  @override
  String get newBotCustomize => 'ปรับแต่ง';

  @override
  String get newBotCustomizeHelp => 'คำสั่ง โมเดล และคีย์';

  @override
  String get newBotCustomizeHelpCloud => 'คำสั่ง';

  @override
  String newBotCreateNamed(String name) {
    return 'สร้าง $name';
  }

  @override
  String get newBotChangeLook => 'เปลี่ยนสไตล์';

  @override
  String get newBotLookTitle => 'เลือกสไตล์';

  @override
  String get newBotEditName => 'แก้ไขชื่อ';

  @override
  String get newBotBlankSummary =>
      'บอกว่าให้ทำอะไรในข้อความแรก หรือเพิ่มคำสั่งใน “ปรับแต่ง”';

  @override
  String get newBotInstructionsHelp =>
      'ทำอะไร ทำงานอย่างไร และพูดแบบไหน เปลี่ยนได้ทุกเมื่อ';

  @override
  String newBotMeetTitle(String name) {
    return 'ทำความรู้จัก $name';
  }

  @override
  String get appearance => 'ลักษณะ';

  @override
  String get modelKeysHelp =>
      'OpenRouter, OpenAI, Anthropic, Google, xAI หรือผู้ให้บริการอื่นที่รองรับ';

  @override
  String get signOutConfirm =>
      'คุณกลับมาลงชื่อเข้าใช้ได้ทุกเมื่อ บอตของคุณจะยังคงทำงานต่อไป';

  @override
  String get roleOwner => 'เจ้าของ';

  @override
  String get roleAdmin => 'ผู้ดูแล';

  @override
  String get roleMember => 'สมาชิก';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeSystem => 'ตามระบบ';

  @override
  String get themeDark => 'มืด';

  @override
  String get createWorkspaceBody =>
      'พื้นที่ทำงานรวมบอต คอมพิวเตอร์ของบอต และคนที่คุณทำงานด้วยไว้ในที่เดียว';

  @override
  String get workspaceNameHint => 'ทีมของฉัน';

  @override
  String get orJoinWithCode => 'หรือเข้าร่วมด้วยรหัสเชิญ';

  @override
  String get getOpenRouterKey => 'รับคีย์ OpenRouter';

  @override
  String get createFirstBotBody =>
      'ตั้งชื่อและเลือกโมเดล คุณเปลี่ยนทั้งสองอย่างได้ภายหลัง';

  @override
  String stepOf(int step, int total) {
    return 'ขั้นตอนที่ $step จาก $total';
  }

  @override
  String get providerHintOpenRouter => 'แนะนำ: แชท รูปภาพ วิดีโอ เสียง';

  @override
  String get providerHintGoogle => 'การโทรสดเท่านั้น';

  @override
  String get providerHintCompatible => 'API ใดก็ได้ที่รองรับ OpenAI';

  @override
  String get providerHintSearch => 'ค้นหาเว็บ';

  @override
  String get noRoutinesHelp =>
      'กิจวัตรคืองานที่บอตทำเองภายหลัง: ทำครั้งเดียวตามเวลาที่เลือก ทำตามตาราง หรือเมื่อมีเว็บฮุกเข้ามา';

  @override
  String get routineOnce => 'ครั้งเดียว';

  @override
  String lastRun(String when) {
    return 'ล่าสุด: $when';
  }

  @override
  String get routineOff => 'ปิด';

  @override
  String get routineEnds => 'สิ้นสุด';

  @override
  String get routineEndsNever => 'ไม่สิ้นสุด';

  @override
  String get routineEndsOnDate => 'ในวันที่กำหนด';

  @override
  String get routineEndsAfterRuns => 'หลังจากทำงานครบจำนวนครั้ง';

  @override
  String get routineEndDate => 'วันสุดท้าย';

  @override
  String get routineRunCountLabel => 'จำนวนรอบ';

  @override
  String routineRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n รอบการทำงาน',
    );
    return '$_temp0';
  }

  @override
  String routineEndsAt(String when) {
    return 'สิ้นสุด $when';
  }

  @override
  String routineRunsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'เหลืออีก $n รอบการทำงาน',
      one: 'เหลืออีก 1 รอบการทำงาน',
      zero: 'ไม่เหลือรอบการทำงาน',
    );
    return '$_temp0';
  }

  @override
  String get routineChangeEnd => 'เมื่อสิ้นสุด';

  @override
  String get routineEndTitle => 'เมื่อสิ้นสุด';

  @override
  String get routineEndSubtitle =>
      'กิจวัตรจะปิดตัวเองลงเมื่อถึงเวลานั้น หากตั้งจำนวนรอบใหม่จะเริ่มนับจากตอนนี้';

  @override
  String deleteRoutineTitle(String name) {
    return 'ลบ “$name” ไหม';
  }

  @override
  String get deleteRoutineBody =>
      'กิจวัตรนี้จะไม่รันอีก ผลลัพธ์ที่โพสต์ไปแล้วจะยังคงอยู่ในบทสนทนา';

  @override
  String get triggerOnce => 'ครั้งเดียว';

  @override
  String inMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'ในอีก $nString นาที';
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
      other: 'ในอีก $nString ชั่วโมง',
      one: 'ในอีก 1 ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String routineTomorrowAt(String time) {
    return 'พรุ่งนี้ $time';
  }

  @override
  String get integrationNeedsName => 'ตั้งชื่อที่มีตัวอักษรอย่างน้อย 1 ตัว';

  @override
  String integrationNeedsField(String field) {
    return 'กรอก $field เพื่อบันทึก';
  }

  @override
  String integrationSavedAs(String name) {
    return 'บันทึกเป็น $name แล้ว';
  }

  @override
  String get integrationUrlInvalid => 'ใช้ที่อยู่เต็มที่ขึ้นต้นด้วย https://';

  @override
  String get openFile => 'เปิด';

  @override
  String get saveFile => 'บันทึก';

  @override
  String get shareFile => 'แชร์';

  @override
  String savedFile(String name) {
    return 'บันทึก $name แล้ว';
  }

  @override
  String noAppToOpen(String name) {
    return 'ไม่มีแอปบนอุปกรณ์นี้ที่เปิด $name ได้ ให้บันทึกไฟล์แทน';
  }

  @override
  String get previewUnavailable =>
      'ไม่มีตัวอย่างสำหรับไฟล์ประเภทนี้ เปิดหรือบันทึกเพื่อดูไฟล์';

  @override
  String get openInSystemPlayer => 'เปิดในโปรแกรมเล่นวิดีโอของคุณ';

  @override
  String get playMedia => 'เล่น';

  @override
  String get fullScreen => 'เต็มหน้าจอ';

  @override
  String get exitFullScreen => 'ออกจากโหมดเต็มหน้าจอ';

  @override
  String pdfPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน้า',
    );
    return '$_temp0';
  }

  @override
  String get openInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get convertingToPdf => 'กำลังเตรียมตัวอย่าง…';

  @override
  String tableFirstRows(int count) {
    return 'กำลังแสดง $count แถวแรก';
  }

  @override
  String get imageCouldNotLoad => 'โหลดรูปภาพนี้ไม่สำเร็จ';

  @override
  String get mediaKindImage => 'รูปภาพ';

  @override
  String get mediaKindVideo => 'วิดีโอ';

  @override
  String get mediaKindAudio => 'เสียง';

  @override
  String get mediaKindPdf => 'PDF';

  @override
  String get openFileInChat => 'เปิดไฟล์';

  @override
  String get attach => 'แนบไฟล์';

  @override
  String get attachFiles => 'ไฟล์';

  @override
  String get attachPhotos => 'คลังรูปภาพ';

  @override
  String get attachCamera => 'ถ่ายภาพ';

  @override
  String get attachScan => 'สแกนเอกสาร';

  @override
  String get scanFailed => 'สแกนเอกสารไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get dropToAttach => 'วางไฟล์เพื่อแนบ';

  @override
  String uploadFailed(String name) {
    return 'อัปโหลด $name ไม่สำเร็จ';
  }

  @override
  String attachFailed(String name, String reason) {
    return 'แนบ $name ไม่สำเร็จ: $reason';
  }

  @override
  String attachFailedTitle(String name) {
    return 'แนบ $name ไม่สำเร็จ';
  }

  @override
  String get sendWithoutIt => 'ส่งโดยไม่มีไฟล์นี้';

  @override
  String get sendWithoutThem => 'ส่งโดยไม่มีไฟล์เหล่านี้';

  @override
  String get removeAttachment => 'นำออก';

  @override
  String get editPhoto => 'แก้ไขรูปภาพ';

  @override
  String get retryUpload => 'ลองอีกครั้ง';

  @override
  String get uploadingAttachments => 'กำลังอัปโหลด…';

  @override
  String get notSent => 'ไม่ได้ส่ง';

  @override
  String get deleteChat => 'ลบแชท';

  @override
  String get deleteChatTitle => 'ลบแชทนี้ไหม';

  @override
  String deleteChatBody(String bot) {
    return 'ข้อความในแชทนี้จะถูกลบสำหรับทุกคนที่เห็นได้ สิ่งที่ $bot สร้างไว้ที่นี่จะยังอยู่ในคลัง บันทึกการใช้งานจะยังคงอยู่ และสิ่งที่บอตจำไว้จากแชทนี้จะยังอยู่ในความจำ';
  }

  @override
  String deleteChatAlsoCreations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count สิ่งที่สร้างที่นี่ด้วย',
      one: 'ลบ 1 สิ่งที่สร้างที่นี่ด้วย',
    );
    return '$_temp0';
  }

  @override
  String get deleteChatAlsoCreationsHelp =>
      'ปิดอยู่: รายการเหล่านั้นจะยังคงอยู่ในคลัง';

  @override
  String get chatDeleted => 'ลบแชทแล้ว';

  @override
  String get deleteAllChats => 'ลบแชททั้งหมด';

  @override
  String get deleteAllChatsRow =>
      'เริ่มต้นใหม่ด้วยประวัติแชทที่ว่างเปล่า ความจำจะยังคงอยู่';

  @override
  String deleteAllChatsTitle(String bot) {
    return 'ลบแชททั้งหมดกับ $bot ไหม';
  }

  @override
  String deleteAllChatsBody(String bot) {
    return 'แชททั้งหมดกับ $bot ที่คุณลบได้จะหายไป พร้อมข้อความ รูปภาพ และไฟล์ ส่วนแชทกลุ่มจะยังคงอยู่ บันทึกการใช้งานจะยังคงอยู่ และสิ่งที่ $bot จำไว้จะยังอยู่ในความจำ';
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
      other: 'ลบ $nString แชทแล้ว',
      one: 'ลบ 1 แชทแล้ว',
      zero: 'ไม่มีแชทให้ลบ',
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
      other: 'เก็บ $nString แชทไว้เพราะบอตยังทำงานอยู่ในนั้น',
      one: 'เก็บ 1 แชทไว้เพราะบอตยังทำงานอยู่ในนั้น',
    );
    return '$_temp0';
  }

  @override
  String groupEmptySubtitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'มีบอต $n ตัวในแชทนี้ แต่ละตัวมีความจำและการตั้งค่าแยกกัน',
    );
    return '$_temp0';
  }

  @override
  String get groupTipMention =>
      'พิมพ์ @ ตามด้วยชื่อเพื่อถามบอตตัวใดตัวหนึ่งโดยตรง';

  @override
  String groupTipEveryone(String lead) {
    return '@everyone: $lead จะตอบก่อนและแบ่งงานให้เมื่อแยกส่วนได้ มิฉะนั้นบอตแต่ละตัวจะตอบตามลำดับ แล้วตัวสุดท้ายจะสรุปให้';
  }

  @override
  String groupTipNoMention(String lead) {
    return 'หากไม่ได้เอ่ยถึงใคร บอตที่พูดล่าสุดจะตอบ (เริ่มต้นที่ $lead)';
  }

  @override
  String get messageNotSent =>
      'อัปโหลดไฟล์ไม่สำเร็จ จึงยังไม่ได้ส่งข้อความ ข้อความกลับมาอยู่ในช่องพิมพ์แล้ว';

  @override
  String get chatSendsWhenDone => 'จะส่งเมื่อคำตอบนี้เสร็จสิ้น';

  @override
  String get noComputerForFiles => 'บอตนี้ไม่มีคอมพิวเตอร์สำหรับเก็บไฟล์';

  @override
  String fileTooLarge(String name) {
    return '$name มีขนาดเกิน 25 MB ใหญ่เกินกว่าจะแนบ ให้ส่งลิงก์จาก Google Drive, Dropbox, iCloud หรือพื้นที่เก็บข้อมูลบนคลาวด์แทน';
  }

  @override
  String tooManyAttachments(int count) {
    return 'คุณแนบได้สูงสุด $count ไฟล์ต่อข้อความ';
  }

  @override
  String get secretsHelp =>
      'บอตใส่ข้อมูลลับในคำขอโดยอ้างอิงจากชื่อ ระบบจะส่งไปยังโฮสต์ที่คุณอนุญาตเท่านั้น และโมเดลจะไม่เห็นค่านี้เลย';

  @override
  String deleteSecretTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get deleteSecretBody =>
      'บอตที่ใช้ข้อมูลลับนี้จะติดต่อบริการนั้นไม่ได้อีก';

  @override
  String get hide => 'ซ่อน';

  @override
  String get show => 'แสดง';

  @override
  String get deleteMemoryTitle => 'ลบความจำนี้ไหม';

  @override
  String get noMemoriesHelp =>
      'ระหว่างที่คุณแชท บอตจะจดจำสิ่งสำคัญไว้ ทั้งข้อเท็จจริง ความชอบ และสรุปงานที่ผ่านมา';

  @override
  String get memoryHelp =>
      'ความจำที่ปักหมุดไว้จะอยู่ในบริบทของบอตเสมอ แก้ไขสิ่งที่ผิดได้ ส่วนความจำที่ลบแล้วจะหายไปถาวร';

  @override
  String get memoryFact => 'ข้อเท็จจริง';

  @override
  String get memoryPreference => 'ความชอบ';

  @override
  String get memorySummary => 'สรุป';

  @override
  String get memoryEpisode => 'เหตุการณ์';

  @override
  String get pinned => 'ปักหมุดแล้ว';

  @override
  String get editMemory => 'แก้ไขความจำ';

  @override
  String get editMemoryHelp => 'บอตจะนำข้อมูลนี้ไปใช้ในครั้งถัดไปที่เกี่ยวข้อง';

  @override
  String get modelKeysIntro =>
      'บอตคิดด้วยคีย์ผู้ให้บริการโมเดลของคุณเอง คีย์จะถูกเข้ารหัสเก็บไว้และไม่แสดงอีก';

  @override
  String get casamaCloudKeyHint => 'ชำระจากเครดิตของคุณ';

  @override
  String get casamaCloudIncluded => 'รวมอยู่แล้ว';

  @override
  String get casamaCloudModelLocked => 'Casama เป็นผู้เลือกโมเดลนี้';

  @override
  String get serverVoiceSetUp =>
      'เซิร์ฟเวอร์นี้ให้บริการเสียงอยู่แล้ว จึงไม่ต้องเพิ่มคีย์ แต่ถ้าพื้นที่ทำงานมีคีย์ของตัวเอง ระบบจะใช้คีย์นั้นก่อน';

  @override
  String modelKeysFor(String workspace) {
    return 'คีย์จะผูกกับหนึ่งพื้นที่ทำงาน รายการเหล่านี้สำหรับ $workspace';
  }

  @override
  String get yourKeys => 'คีย์ของคุณ';

  @override
  String get keyWorking => 'ใช้งานได้';

  @override
  String get keyFailing => 'ใช้งานไม่ได้';

  @override
  String get keyUntested => 'ยังไม่ทดสอบ';

  @override
  String get skillsHelp =>
      'สกิลคือชุดคำสั่งที่บอตโหลดมาใช้เมื่อเหมาะสมกับงาน เช่น สไตล์การเขียนรายงานประจำของคุณ';

  @override
  String get skillsForAllBots => 'บอตทั้งหมด';

  @override
  String skillsOnlyForBot(String bot) {
    return 'เฉพาะ $bot';
  }

  @override
  String get skillsRemovedBot => 'บอตที่นำออกแล้ว';

  @override
  String deleteSkillTitle(String name) {
    return 'ลบสกิล “$name” ไหม';
  }

  @override
  String get editSkill => 'แก้ไขสกิล';

  @override
  String get deleteSkill => 'ลบสกิล';

  @override
  String get skillDescriptionHelp =>
      'บอตอ่านส่วนนี้เพื่อตัดสินใจว่าสกิลนี้เหมาะกับงานเมื่อใด';

  @override
  String get skillBodyHint => '# ขั้นตอน\n1. …';

  @override
  String get computersHelp =>
      'บอตแต่ละตัวทำงานบนคอมพิวเตอร์: คอมพิวเตอร์ทีมที่ทุกคนใช้ร่วมกัน หรือคอมพิวเตอร์ส่วนตัว ไฟล์จะคงอยู่บนเครื่องระหว่างแชท';

  @override
  String get computersEmptyTitle => 'ยังไม่มีคอมพิวเตอร์';

  @override
  String get thisDevice => 'อุปกรณ์นี้';

  @override
  String get personalComputerConnected => 'เชื่อมต่อแล้ว';

  @override
  String get personalComputerOffline => 'ออฟไลน์';

  @override
  String computerCpus(num n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n CPU',
    );
    return '$_temp0';
  }

  @override
  String computerMemory(Object size) {
    return 'RAM $size';
  }

  @override
  String computerDisk(Object size) {
    return 'ดิสก์ $size';
  }

  @override
  String computerLastUsed(Object when) {
    return 'ใช้ล่าสุด $when';
  }

  @override
  String computerLastSeen(Object when) {
    return 'เห็นล่าสุด $when';
  }

  @override
  String get computerSaved => 'บันทึกแล้ว';

  @override
  String get computerSavedHelp =>
      'ไฟล์ของเครื่องนี้จะถูกเก็บไว้ขณะที่เครื่องหยุดทำงาน';

  @override
  String computerCanUse(Object list) {
    return 'บอตใช้ได้: $list';
  }

  @override
  String get computerCanUseNothing => 'บอตยังใช้เครื่องนี้ไม่ได้';

  @override
  String get computerCapShell => 'เทอร์มินัล';

  @override
  String get computerCapFiles => 'ไฟล์';

  @override
  String get computerCapBrowser => 'เบราว์เซอร์';

  @override
  String get computerCapDesktop => 'หน้าจอ';

  @override
  String get computerCapMcp => 'เครื่องมือในเครื่อง';

  @override
  String get computerCapMessages => 'ข้อความ';

  @override
  String personalComputerOfflineNamed(String name) {
    return '$name ออฟไลน์อยู่ เปิด Casama บนเครื่องนั้นแล้วเปิดใช้ “ใช้คอมพิวเตอร์เครื่องนี้สำหรับบอต” คอมพิวเตอร์ของคุณเองจะไม่ใช้ชั่วโมงคอมพิวเตอร์ในแพ็กเกจเลย';
  }

  @override
  String get yourComputerOffline => 'คอมพิวเตอร์ของคุณออฟไลน์อยู่';

  @override
  String get howToFix => 'วิธีแก้ไข';

  @override
  String get computerHoursUsedTitle => 'ชั่วโมงคอมพิวเตอร์หมดแล้ว';

  @override
  String get personalScreenNote =>
      'นี่คือคอมพิวเตอร์ของคุณเอง คุณจึงเห็นภาพหน้าจอใหม่ทุกไม่กี่วินาทีแทนมุมมองสด';

  @override
  String get renameComputer => 'เปลี่ยนชื่อคอมพิวเตอร์';

  @override
  String deleteComputerTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get privacyIntro =>
      'แชท ความจำ และไฟล์ของคุณเป็นของคุณ ส่งออกได้ทุกเมื่อ หรือลบบัญชีของคุณ';

  @override
  String get yourData => 'ข้อมูลของคุณ';

  @override
  String get shareAnalytics => 'แชร์ข้อมูลการใช้งาน';

  @override
  String get shareAnalyticsHelp =>
      'ข้อมูลการใช้งานและรายงานข้อผิดพลาด ไม่รวมข้อความหรือไฟล์ของคุณ';

  @override
  String get measureAds => 'ช่วยวัดผลโฆษณาของเรา';

  @override
  String get measureAdsHelp =>
      'ให้ Casama แจ้ง Meta เมื่อคนที่เห็นโฆษณาของเราสมัครใช้งานหรือสมัครสมาชิก Casama ไม่เคยแสดงโฆษณา';

  @override
  String get measureAdsNeedsUsageData =>
      'เปิดใช้ “แชร์ข้อมูลการใช้งาน” เพื่อใช้ตัวเลือกนี้';

  @override
  String get trackingTile => 'อนุญาตการติดตาม';

  @override
  String get trackingAllowed =>
      'อนุญาตแล้ว SDK ของ Meta ทำงานบนอุปกรณ์นี้ และ Casama สามารถแจ้ง Meta ได้เมื่อคุณสมัครใช้งานหรือสมัครสมาชิกหลังจากเห็นโฆษณาของเรา เปลี่ยนได้ในแอปการตั้งค่า';

  @override
  String get trackingNotAllowed =>
      'ไม่อนุญาต จะไม่มีข้อมูลใดจากอุปกรณ์นี้ส่งไปยัง Meta เปลี่ยนได้ในแอปการตั้งค่า';

  @override
  String get trackingNotAsked =>
      'Casama ยังไม่ได้ขอสิทธิ์ จนกว่าคุณจะอนุญาต จะไม่มีข้อมูลใดจากอุปกรณ์นี้ส่งไปยัง Meta';

  @override
  String get trackingOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get workspaceAnalytics => 'ข้อมูลการใช้งานสำหรับพื้นที่ทำงานนี้';

  @override
  String get workspaceAnalyticsHelp =>
      'ข้อมูลการใช้งานสำหรับพื้นที่ทำงานนี้ รายงานข้อผิดพลาดยังคงเปิดอยู่';

  @override
  String get dangerZone => 'พื้นที่อันตราย';

  @override
  String get quotasHelp => 'เว้นช่องว่างไว้หากไม่ต้องการจำกัด';

  @override
  String get serviceOff => 'ปิด';

  @override
  String get serviceDown => 'ล่ม';

  @override
  String get serviceNotChecked => 'ยังไม่ได้ตรวจสอบ';

  @override
  String get serviceOk => 'ปกติ';

  @override
  String get sendInvite => 'ส่งคำเชิญ';

  @override
  String get thinking0 => 'โมเดล';

  @override
  String get saveChanges => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get autonomyAskAlwaysHelp =>
      'ตรวจสอบกับคุณก่อนทุกการกระทำที่เปลี่ยนแปลงสิ่งต่าง ๆ';

  @override
  String get autonomyAskRiskyHelp =>
      'ทำงานเองได้ แต่จะถามก่อนทำสิ่งที่มีความเสี่ยง เช่น การลบไฟล์หรือใช้จ่ายเงิน';

  @override
  String get autonomyAutonomousHelp =>
      'ลงมือทำโดยไม่ต้องถาม เหมาะกับกิจวัตรที่คุณวางใจ';

  @override
  String get usageSubtitle => 'ค่าใช้จ่ายโมเดลเดือนนี้';

  @override
  String get skillsRowHelp => 'คำสั่งที่บอตโหลดมาใช้เมื่องานต้องการ';

  @override
  String get integrationsRowHelp => 'เซิร์ฟเวอร์ MCP และแอปที่เชื่อมต่อ';

  @override
  String get secretsRowHelp =>
      'โทเค็นและรหัสผ่าน ส่งไปยังจุดหมายที่คุณอนุญาตเท่านั้น';

  @override
  String get computersRowHelp => 'คอมพิวเตอร์ทีมและคอมพิวเตอร์ส่วนตัว';

  @override
  String get companionRowHelp => 'ให้บอตใช้แอปและไฟล์ของอุปกรณ์นี้';

  @override
  String get privacyRowHelp => 'ส่งออกข้อมูลหรือลบบัญชีของคุณ';

  @override
  String get adminRowHelp => 'Users, workspaces, quotas and services';

  @override
  String get noIntegrationsTitle => 'ยังไม่มีการเชื่อมต่อเสริม';

  @override
  String get integrationsHelp =>
      'การเชื่อมต่อเสริมช่วยให้บอตมีเครื่องมือมากขึ้น ทั้งเซิร์ฟเวอร์ MCP, แหล่งข้อมูล OpenAPI, Composio หรือ Pipedream โดยแต่ละเครื่องมือจะตั้งชื่อตามการเชื่อมต่อนั้น';

  @override
  String get botIntegrationsHelp =>
      'เปิดใช้การเชื่อมต่อเสริมที่บอตนี้ใช้งานได้ เครื่องมือจะปรากฏในรอบการทำงานถัดไป';

  @override
  String get openSettings => 'เปิดการตั้งค่า';

  @override
  String get noRunsHelp =>
      'ทุกครั้งที่บอตทำงาน ไม่ว่าจากแชท กิจวัตร หรือเว็บฮุก รอบการทำงานจะปรากฏที่นี่พร้อมสิ่งที่ทำและค่าใช้จ่าย';

  @override
  String get runCompleted => 'เสร็จแล้ว';

  @override
  String get runWaiting => 'กำลังรอ';

  @override
  String get runWorking => 'กำลังทำงาน';

  @override
  String get triggerChat => 'แชท';

  @override
  String get triggerRoutine => 'กิจวัตร';

  @override
  String get noEventsForFilter => 'ไม่มีรายการประเภทนี้ในรอบการทำงานนี้';

  @override
  String get runStatusFailed => 'ล้มเหลว';

  @override
  String get runStatusStopped => 'หยุดแล้ว';

  @override
  String get quickAskIntro =>
      'ส่งคำขอด่วน แล้วระบบจะเริ่มแชทใหม่กับบอตที่คุณเลือก';

  @override
  String quickAskIntroBot(String name) {
    return 'ส่งคำขอด่วน แล้วระบบจะเริ่มแชทใหม่กับ $name';
  }

  @override
  String quickAskHintBot(String bot) {
    return 'ให้ $bot ทำอะไร';
  }

  @override
  String get stateProvisioning => 'กำลังตั้งค่า';

  @override
  String get stateStarting => 'กำลังเริ่ม';

  @override
  String get computerRestoringFiles => 'กำลังกู้คืนไฟล์…';

  @override
  String get stateRunning => 'กำลังทำงาน';

  @override
  String get stateIdle => 'ว่าง';

  @override
  String get stateSleeping => 'พักเครื่อง';

  @override
  String get stateStopped => 'หยุดอยู่';

  @override
  String get stateError => 'ข้อผิดพลาด';

  @override
  String get terminalHelp =>
      'เชลล์บนคอมพิวเตอร์เครื่องนี้ บอตใช้เชลล์เดียวกัน คุณจึงดูและแก้ไขสิ่งที่บอตทำได้';

  @override
  String get up => 'ขึ้น';

  @override
  String get emptyFolderHelp =>
      'ไฟล์ที่บอตสร้างและไฟล์ที่คุณอัปโหลดจะแสดงที่นี่';

  @override
  String deleteFileTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get botComputerAuto => 'อัตโนมัติ';

  @override
  String get botComputerHelp =>
      'คอมพิวเตอร์ของบอตเอง: ใช้รันคำสั่ง ท่องเว็บ และเก็บไฟล์';

  @override
  String get billingOffTitle => 'ไม่มีการเรียกเก็บเงินที่นี่';

  @override
  String revokeKeyTitle(String name) {
    return 'เพิกถอนคีย์สำหรับ $name ไหม';
  }

  @override
  String get revokeKeyBody =>
      'เซิร์ฟเวอร์นั้นจะหยุดใช้คอมพิวเตอร์บนคลาวด์และเครดิตทันที';

  @override
  String get handBackHelp =>
      'บอตจะทำต่อจากจุดที่คุณค้างไว้ บอกบอตได้หากมีอะไรที่ช่วยให้ทำงานต่อได้สะดวกขึ้น';

  @override
  String get serverHelp =>
      'ใช้เซิร์ฟเวอร์ Casama ของคุณเอง กรอกที่อยู่ที่คุณหรือผู้ดูแลระบบตั้งค่าไว้';

  @override
  String get ssoHelp =>
      'กรอกอีเมลที่ทำงาน แล้วเราจะพาคุณไปยังหน้าเว็บลงชื่อเข้าใช้ของบริษัท';

  @override
  String get colorScheme => 'ชุดสี';

  @override
  String get searchThemes => 'ค้นหาชุดสี';

  @override
  String get noThemesFound => 'ไม่พบชุดสีที่ตรงกัน';

  @override
  String get noAppsMatch =>
      'ไม่พบแอปที่ตรงกัน คุณเพิ่มเซิร์ฟเวอร์ของคุณเองได้ในเมนูขั้นสูง';

  @override
  String appsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แอป',
    );
    return '$_temp0';
  }

  @override
  String get familyAll => 'ทั้งหมด';

  @override
  String get familyPurple => 'ม่วง';

  @override
  String get familyBlue => 'น้ำเงิน';

  @override
  String get familyTeal => 'เขียวอมฟ้า';

  @override
  String get familyGreen => 'เขียว';

  @override
  String get familyWarm => 'โทนอุ่น';

  @override
  String get familyRed => 'แดงและชมพู';

  @override
  String get familyNeutral => 'โทนกลาง';

  @override
  String get background => 'พื้นหลัง';

  @override
  String get backgroundPattern => 'ลวดลาย';

  @override
  String get backgroundColors => 'สี';

  @override
  String get backgroundThemeColors => 'ธีม';

  @override
  String get patternStrength => 'ความเข้มลวดลาย';

  @override
  String get wallpaperEverywhere => 'แสดงในทุกหน้าจอ';

  @override
  String get wallpaperEverywhereHelp => 'ปิดเพื่อแสดงเฉพาะด้านหลังแชทเท่านั้น';

  @override
  String get resetBackground => 'รีเซ็ตเป็นค่าเริ่มต้น';

  @override
  String get copyMessage => 'คัดลอก';

  @override
  String get selectText => 'เลือกข้อความ';

  @override
  String get shareMessage => 'แชร์';

  @override
  String get messageCopied => 'คัดลอกแล้ว';

  @override
  String get botUiBroken => 'แสดงคำตอบส่วนนี้ไม่ได้';

  @override
  String get botUiSent => 'ส่งแล้ว';

  @override
  String get botUiConnected => 'เชื่อมต่อแล้ว';

  @override
  String get draftNewEmail => 'อีเมลใหม่';

  @override
  String get draftNewMessage => 'ข้อความใหม่';

  @override
  String get draftNewPost => 'โพสต์ใหม่';

  @override
  String get draftReadyToSend => 'พร้อมส่ง';

  @override
  String get draftReadyToPost => 'พร้อมโพสต์';

  @override
  String get draftEdited => 'แก้ไขแล้ว';

  @override
  String get draftSendEmail => 'ส่งอีเมล';

  @override
  String get draftSend => 'ส่ง';

  @override
  String get draftPost => 'โพสต์';

  @override
  String get draftDiscard => 'ละทิ้ง';

  @override
  String get draftEdit => 'แก้ไข';

  @override
  String get draftDoneEditing => 'เสร็จสิ้น';

  @override
  String get draftFrom => 'จาก';

  @override
  String get draftTo => 'ถึง';

  @override
  String get draftCc => 'สำเนา';

  @override
  String get draftBcc => 'สำเนาลับ';

  @override
  String get draftSubject => 'เรื่อง';

  @override
  String get botCardNewEvent => 'กิจกรรมใหม่';

  @override
  String get botCardEvent => 'กิจกรรม';

  @override
  String get botCardReadyToAdd => 'พร้อมเพิ่ม';

  @override
  String get botCardAddToCalendar => 'เพิ่มในปฏิทิน';

  @override
  String get botCardChange => 'เปลี่ยน';

  @override
  String get botCardSkip => 'ข้าม';

  @override
  String get botCardAllDay => 'ตลอดวัน';

  @override
  String botCardMore(int count) {
    return 'อีก +$count รายการ';
  }

  @override
  String get botCardAgenda => 'กำหนดการ';

  @override
  String get botCardMessages => 'ข้อความ';

  @override
  String botCardUnread(int count) {
    return 'ยังไม่อ่าน $count';
  }

  @override
  String get botCardReply => 'ตอบกลับ';

  @override
  String botCardReplyTo(String name) {
    return 'ตอบกลับ $name';
  }

  @override
  String get botCardTasks => 'งาน';

  @override
  String botCardDoneOf(int done, int total) {
    return 'เสร็จแล้ว $done จาก $total';
  }

  @override
  String get botCardSaveChanges => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get botCardChoose => 'เลือก';

  @override
  String botCardChose(String title) {
    return '$title';
  }

  @override
  String get botCardWhichPerson => 'คุณหมายถึงใคร';

  @override
  String get botCardNoneOfThese => 'ไม่ใช่ทั้งหมดนี้';

  @override
  String get botCardReminder => 'เตือนความจำ';

  @override
  String get botCardRoutine => 'กิจวัตร';

  @override
  String get botCardWatcher => 'กำลังติดตาม';

  @override
  String get botCardScheduled => 'ตั้งค่าแล้ว';

  @override
  String botCardNext(String when) {
    return 'ถัดไป: $when';
  }

  @override
  String get botCardCancelIt => 'ยกเลิก';

  @override
  String get botIcon => 'ไอคอน';

  @override
  String get botIconInitials => 'อักษรย่อ';

  @override
  String get errorDetailsTitle => 'เกิดอะไรขึ้น';

  @override
  String get exportLabel => 'ส่งออก';

  @override
  String get openTimeline => 'เปิดไทม์ไลน์การทำงาน';

  @override
  String get details => 'รายละเอียด';

  @override
  String get themes => 'ธีม';

  @override
  String get myThemes => 'ธีมของคุณ';

  @override
  String get saveTheme => 'บันทึกธีมปัจจุบัน';

  @override
  String get themeName => 'ชื่อธีม';

  @override
  String get importTheme => 'นำเข้าธีม';

  @override
  String get themeCode => 'โค้ดธีม';

  @override
  String get themeCodeHelp =>
      'วางโค้ดที่มีคนแชร์ให้คุณ โค้ดจะขึ้นต้นด้วย casama-theme:';

  @override
  String get invalidThemeCode => 'นั่นไม่ใช่โค้ดธีมของ Casama';

  @override
  String themeImported(String name) {
    return 'เพิ่ม $name ในธีมของคุณแล้ว';
  }

  @override
  String get themeCodeCopied =>
      'คัดลอกโค้ดธีมแล้ว ทุกคนนำไปวางได้ที่ ลักษณะ → นำเข้าธีม';

  @override
  String get shareTheme => 'แชร์โค้ด';

  @override
  String deleteThemeTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get fonts => 'ฟอนต์';

  @override
  String get headingFont => 'หัวข้อ';

  @override
  String get bodyFont => 'ข้อความ';

  @override
  String get fontsHelp =>
      'Google Sans และ Noto Serif มาพร้อมกับแอปและใช้แบบออฟไลน์ได้ ส่วน Google Fonts อื่น ๆ จะดาวน์โหลดในครั้งแรกที่คุณเลือกใช้';

  @override
  String get searchFonts => 'ค้นหา Google Fonts ทั้งหมด';

  @override
  String get suggestedFonts => 'แนะนำ';

  @override
  String get allFonts => 'Google Fonts ทั้งหมด';

  @override
  String get noFontsFound => 'ไม่พบฟอนต์ชื่อนี้';

  @override
  String get resetFonts => 'ใช้ค่าเริ่มต้น';

  @override
  String get fontSample => 'บอตของคุณ ทำงานเคียงข้างคุณ';

  @override
  String get backgroundPhoto => 'รูปภาพ';

  @override
  String get yourPhoto => 'รูปภาพของคุณ';

  @override
  String get browsePhotos => 'เลือกดูรูปภาพ';

  @override
  String get removePhoto => 'ลบรูปภาพ';

  @override
  String get photoBlur => 'เบลอ';

  @override
  String get photoDim => 'ลดความสว่าง';

  @override
  String photoBy(String name) {
    return 'ภาพโดย $name บน Unsplash';
  }

  @override
  String get searchPhotos => 'ค้นหารูปภาพ';

  @override
  String get photosUnavailable => 'โหลดรูปภาพไม่สำเร็จ';

  @override
  String get noPhotos => 'ไม่พบรูปภาพ';

  @override
  String get photoHelp =>
      'รูปภาพจะอยู่ใต้ลายเส้น การเบลอและลดความสว่างช่วยให้ตัวอักษรด้านบนอ่านง่าย';

  @override
  String get periodToday => 'วันนี้';

  @override
  String get periodWeek => 'สัปดาห์นี้';

  @override
  String get periodYear => 'ปีนี้';

  @override
  String get totalSpend => 'ค่าใช้จ่าย';

  @override
  String get tokensIn => 'โทเค็นขาเข้า';

  @override
  String get tokensOut => 'โทเค็นขาออก';

  @override
  String get runsLabel => 'รอบการทำงาน';

  @override
  String get spendByDay => 'ค่าใช้จ่ายรายวัน';

  @override
  String get byBot => 'ตามบอต';

  @override
  String get byModel => 'ตามโมเดล';

  @override
  String get everythingMetered => 'รายการที่คิดค่าใช้จ่ายทั้งหมด';

  @override
  String get bySource => 'ตามแหล่งที่มา';

  @override
  String get byPerson => 'ตามผู้ใช้';

  @override
  String get usageAllBots => 'บอตทั้งหมด';

  @override
  String get usageAllModels => 'โมเดลทั้งหมด';

  @override
  String get usageAllSources => 'แหล่งที่มาทั้งหมด';

  @override
  String get usageEveryone => 'ทุกคน';

  @override
  String get usageJustMe => 'เฉพาะฉัน';

  @override
  String get usageClearFilters => 'ล้าง';

  @override
  String get usageFilterBot => 'กรองตามบอต';

  @override
  String get usageFilterModel => 'กรองตามโมเดล';

  @override
  String get usageFilterSource => 'กรองตามแหล่งที่มา';

  @override
  String get usageFilterPerson => 'กรองตามผู้ใช้';

  @override
  String get usageSourceChat => 'แชท';

  @override
  String get usageSourceChatApp => 'แอปแชท';

  @override
  String get usageSourceRoutine => 'กิจวัตร';

  @override
  String get usageSourceApi => 'API และเอเจนต์อื่น';

  @override
  String get usageSourceOther => 'อื่น ๆ';

  @override
  String get usageNoPerson => 'อัตโนมัติ';

  @override
  String get usageUnnamedPerson => 'สมาชิกไม่มีชื่อ';

  @override
  String usageRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n รอบการทำงาน',
    );
    return '$_temp0';
  }

  @override
  String get exportCsv => 'ส่งออก CSV';

  @override
  String get exportJson => 'ส่งออก JSON';

  @override
  String get askBotAboutUsage => 'ถามบอตเกี่ยวกับเรื่องนี้';

  @override
  String get noUsageYet => 'ยังไม่มีการใช้งานในช่วงนี้';

  @override
  String get otherModel => 'คอมพิวเตอร์และอื่น ๆ';

  @override
  String get deletedBot => 'ไม่ได้ผูกกับบอต';

  @override
  String get usageHelp =>
      'ค่าใช้จ่ายเป็นค่าประมาณจากจำนวนโทเค็นและราคาที่ประกาศไว้ ยอดจริงให้ยึดตามบิลของผู้ให้บริการโมเดลของคุณ';

  @override
  String usageAskPrompt(String period, String summary) {
    return 'นี่คือการใช้งาน Casama ของฉันสำหรับ $period ช่วยดูให้หน่อยว่าเงินถูกใช้ไปกับอะไรบ้างและจะลดค่าใช้จ่ายได้อย่างไร คุณเช็กตัวเลขล่าสุดด้วยเครื่องมือการใช้งานของคุณได้ด้วยนะ\n\n$summary';
  }

  @override
  String get kindTokensIn => 'ข้อมูลนำเข้าโมเดล';

  @override
  String get kindTokensOut => 'ผลลัพธ์จากโมเดล';

  @override
  String get kindComputer => 'เวลาคอมพิวเตอร์บนคลาวด์';

  @override
  String get kindModels => 'โมเดล AI';

  @override
  String get creditsThisMonth => 'เครดิตเดือนนี้';

  @override
  String creditsUsedPercent(int percent) {
    return 'ใช้แล้ว $percent%';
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
      other: 'เหลืออีกประมาณ $nString รอบการทำงานตามค่าใช้จ่ายปกติของคุณ',
      one: 'เหลืออีกประมาณ 1 รอบการทำงานตามค่าใช้จ่ายปกติของคุณ',
      zero: 'เหลือไม่ถึง 1 รอบการทำงานตามค่าใช้จ่ายปกติของคุณ',
    );
    return '$_temp0';
  }

  @override
  String get creditsOut => 'เครดิตของคุณหมดแล้ว เพิ่มเครดิตเพื่อให้บอตทำงานต่อ';

  @override
  String creditsExplainerPlan(String price, String amount) {
    return '1 เครดิต = $price แพ็กเกจเพิ่มเครดิตให้ $amount ทุกเดือน และเครดิตที่เหลือจะทบไปใช้ต่ออีก 1 เดือน';
  }

  @override
  String creditsExplainerPacks(String price) {
    return '1 เครดิต = $price แพ็กเครดิตจาก App Store หรือ Google Play ไม่มีวันหมดอายุ ส่วนแพ็กเครดิตที่ซื้อบนเว็บมีอายุ 12 เดือน';
  }

  @override
  String get creditsDailyLabel => 'ขีดจำกัดวันนี้';

  @override
  String creditsDailyOf(String used, String cap) {
    return '$used จาก $cap';
  }

  @override
  String get creditsDailyExplainer =>
      'วงเงินที่แพ็กเกจของคุณใช้ได้ต่อวันกับโมเดล เสียง และแอปของ Casama ไม่ว่าจะมีเครดิตเหลือเท่าใด';

  @override
  String get creditsDailyReached =>
      'ใช้ถึงขีดจำกัดของวันนี้แล้ว บอตจึงหยุดชั่วคราว อัปเกรดเพื่อรับขีดจำกัดรายวันที่สูงขึ้น';

  @override
  String creditsDailyResetsHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'รีเซ็ตในอีกประมาณ $n ชั่วโมง',
      one: 'รีเซ็ตในอีกประมาณ 1 ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String get creditsDailyResetsSoon => 'รีเซ็ตในอีกไม่ถึง 1 ชั่วโมง';

  @override
  String get creditsHoursLabel => 'ชั่วโมงคอมพิวเตอร์';

  @override
  String creditsHoursOf(String used, String limit) {
    return '$used จาก $limit ชม.';
  }

  @override
  String creditsHoursExplainer(String date) {
    return 'เวลาที่คอมพิวเตอร์ของบอตทำงานในเดือนนี้ เมื่อใช้หมด แชทยังใช้ได้ตามปกติ เฉพาะคอมพิวเตอร์เท่านั้นที่หยุดทำงาน รีเซ็ตวันที่ $date';
  }

  @override
  String creditsHoursReached(String date) {
    return 'ใช้ชั่วโมงคอมพิวเตอร์ของเดือนนี้หมดแล้ว คอมพิวเตอร์จึงเริ่มทำงานไม่ได้ แต่แชทยังใช้งานได้ รีเซ็ตวันที่ $date อัปเกรดเพื่อรับชั่วโมงเพิ่ม';
  }

  @override
  String get kindStream => 'มุมมองสด';

  @override
  String get kindTts => 'อ่านออกเสียง';

  @override
  String get computerMissingTitle => 'ไม่พบคอมพิวเตอร์';

  @override
  String get computerMissingHelp =>
      'เครื่องอาจถูกลบออกไปแล้ว หรือรายการไม่อัปเดต รีเฟรชเพื่อตรวจสอบอีกครั้ง';

  @override
  String get computerMissingBotHelp =>
      'คอมพิวเตอร์ของบอตนี้อาจถูกลบไปแล้ว หรือรายการไม่อัปเดต รีเฟรชหรือเลือกคอมพิวเตอร์อื่นให้บอตนี้';

  @override
  String get computerChoose => 'เลือกคอมพิวเตอร์';

  @override
  String get personaWork => 'งาน';

  @override
  String get personaResearch => 'วิจัย';

  @override
  String get personaBuild => 'สร้างระบบ';

  @override
  String get personaCreate => 'สร้างสรรค์';

  @override
  String get personaLife => 'ชีวิตประจำวัน';

  @override
  String get personaOther => 'อื่น ๆ';

  @override
  String get blankBotHelp => 'เริ่มจากศูนย์และเขียนคำสั่งของคุณเอง';

  @override
  String get browse => 'เลือกดู';

  @override
  String get browseAllPersonas => 'ดูทั้งหมด';

  @override
  String get botIdentity => 'ชื่อและไอคอน';

  @override
  String get serviceKeys => 'คีย์บริการ';

  @override
  String get noServiceKeys => 'ยังไม่มีคีย์บริการ';

  @override
  String get serviceKeysHelp => 'คีย์ค้นหา แผนที่ หรือข้อมูลของคุณเอง';

  @override
  String get serviceKeysIntro =>
      'Casama จัดการโมเดล เสียง และรูปภาพให้คุณอยู่แล้ว เพิ่มคีย์ที่นี่เฉพาะเมื่อต้องการใช้บริการค้นหา แผนที่ หรือข้อมูลของคุณเอง คีย์จะถูกเข้ารหัสเก็บไว้และไม่แสดงอีก';

  @override
  String get choosePersona => 'เลือกบุคลิก';

  @override
  String get choosePersonaHelp =>
      'แต่ละบุคลิกมาพร้อมคำสั่ง สไตล์ และบางครั้งมีสกิลและกิจวัตร คุณแก้ไขทุกอย่างได้ภายหลัง';

  @override
  String get searchPersonas => 'ค้นหาบุคลิก';

  @override
  String get noPersonasFound => 'ไม่พบบุคลิกที่ตรงกัน';

  @override
  String get previewPersona => 'ดูตัวอย่าง';

  @override
  String get personaInstructions => 'คำสั่ง';

  @override
  String get personaTryAsking => 'ลองถาม';

  @override
  String usePersona(String name) {
    return 'ใช้ $name';
  }

  @override
  String get loadPersona => 'โหลดบุคลิก';

  @override
  String get replaceInstructionsTitle => 'แทนที่คำสั่งไหม';

  @override
  String replaceInstructionsBody(String name) {
    return 'คำสั่งปัจจุบันของบอตจะถูกแทนที่ด้วยของ $name ส่วนสกิลและกิจวัตรจะยังคงอยู่เหมือนเดิม';
  }

  @override
  String get replace => 'แทนที่';

  @override
  String get appsTitle => 'แอป';

  @override
  String get appsSubtitle => 'ให้บอตของคุณใช้เครื่องมือที่ทีมใช้อยู่แล้ว';

  @override
  String get connectedTab => 'เชื่อมต่อแล้ว';

  @override
  String get browseTab => 'เลือกดู';

  @override
  String get searchApps => 'ค้นหาแอป';

  @override
  String get popularApps => 'ยอดนิยม';

  @override
  String get allApps => 'แอปทั้งหมด';

  @override
  String get appCatDeveloper => 'นักพัฒนา';

  @override
  String get appCatProductivity => 'การทำงาน';

  @override
  String get appCatGoogle => 'Google';

  @override
  String get appCatPayments => 'การชำระเงิน';

  @override
  String get appCatDesign => 'ออกแบบ';

  @override
  String get appCatSales => 'การขายและซัพพอร์ต';

  @override
  String get appCatData => 'ข้อมูลและการค้นหา';

  @override
  String get appCatAutomation => 'ระบบอัตโนมัติ';

  @override
  String get authOneClick => 'คลิกเดียว';

  @override
  String get authApiKey => 'คีย์ API';

  @override
  String get authNone => 'ไม่ต้องลงชื่อเข้าใช้';

  @override
  String get authAdminSetup => 'ต้องตั้งค่า';

  @override
  String get connectedBadge => 'เชื่อมต่อแล้ว';

  @override
  String get whatBotsCanDo => 'สิ่งที่บอตทำได้';

  @override
  String continueWith(String app) {
    return 'ดำเนินการต่อด้วย $app';
  }

  @override
  String get signInTab => 'ลงชื่อเข้าใช้';

  @override
  String get connectNoSignIn => 'แอปนี้ใช้งานได้โดยไม่ต้องลงชื่อเข้าใช้';

  @override
  String finishSignIn(String app) {
    return 'ลงชื่อเข้าใช้ $app ให้เสร็จสมบูรณ์';
  }

  @override
  String finishSignInHelp(String app) {
    return 'เปิด $app ในเบราว์เซอร์ของคุณแล้ว อนุมัติการเข้าถึงที่นั่น แล้วหน้านี้จะอัปเดตเอง';
  }

  @override
  String get reopenSignIn => 'เปิดหน้าเว็บลงชื่อเข้าใช้อีกครั้ง';

  @override
  String appConnected(String app) {
    return 'เชื่อมต่อ $app แล้ว';
  }

  @override
  String appAlreadyConnected(String app) {
    return '$app เชื่อมต่ออยู่แล้วในพื้นที่ทำงานนี้ ใช้การเชื่อมต่อนั้น หรือเพิ่มบัญชีอื่น';
  }

  @override
  String get useConnection => 'ใช้บัญชีนี้';

  @override
  String get addAnotherAccount => 'เพิ่มบัญชีอื่น';

  @override
  String appToolsReady(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $countString เครื่องมือพร้อมให้บอตใช้งาน',
      one: 'มี 1 เครื่องมือพร้อมให้บอตใช้งาน',
      zero: 'พร้อมใช้งาน',
    );
    return '$_temp0';
  }

  @override
  String get whichBots => 'บอตตัวไหนใช้ได้บ้าง';

  @override
  String get whichBotsHelp => 'บอตจะยังคงถามคุณก่อนทำสิ่งที่มีความเสี่ยง';

  @override
  String get doneLabel => 'เสร็จสิ้น';

  @override
  String openApp(String app) {
    return 'เปิด $app';
  }

  @override
  String get pasteLabel => 'วาง';

  @override
  String get connectingLabel => 'กำลังเชื่อมต่อ…';

  @override
  String get connectFailedTitle => 'เชื่อมต่อไม่สำเร็จ';

  @override
  String adminSetupNeeded(String app) {
    return 'One-click sign-in for $app needs a one-time setup by whoever runs this Casama server.';
  }

  @override
  String connectThroughHub(String app) {
    return 'หรือเชื่อมต่อ $app ผ่านบริการเหล่านี้ ลงชื่อเข้าใช้ครั้งเดียว แล้วสั่งให้บอตใช้ $app ได้เลย';
  }

  @override
  String adminSetupRedirect(String uri) {
    return 'Register this redirect address with the app: $uri';
  }

  @override
  String get privacyNote =>
      'ระบบเก็บข้อมูลการลงชื่อเข้าใช้แบบเข้ารหัสและจะไม่แสดงอีก ยกเลิกการเชื่อมต่อได้ทุกเมื่อ';

  @override
  String get composioHelp => 'หลายร้อยแอป พร้อมจัดการการลงชื่อเข้าใช้ให้คุณ';

  @override
  String get pipedreamHelp => 'หลายพันแอปผ่าน Pipedream Connect';

  @override
  String get customServer => 'เซิร์ฟเวอร์กำหนดเอง';

  @override
  String get customServerHelp =>
      'เซิร์ฟเวอร์ MCP หรือสเปก OpenAPI ใดก็ได้ สำหรับนักพัฒนา';

  @override
  String usedByBots(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้งานโดยบอต $countString ตัว',
      one: 'ใช้งานโดยบอต 1 ตัว',
      zero: 'ยังไม่ได้กำหนดให้บอตใด',
    );
    return '$_temp0';
  }

  @override
  String get statusReady => 'พร้อมใช้งาน';

  @override
  String get statusNeedsAttention => 'ต้องตรวจสอบ';

  @override
  String get statusChecking => 'กำลังตรวจสอบ';

  @override
  String get toolsHelp =>
      'เครื่องมือแบบอ่านอย่างเดียวจะทำงานเอง ส่วนเครื่องมือที่แก้ไขข้อมูลจะถามก่อนเมื่อบอตอ่านข้อมูลที่ไม่น่าเชื่อถือ และเครื่องมือที่ตั้งค่า “ถามเสมอ” จะรอคุณทุกครั้ง';

  @override
  String get botsWithAccess => 'บอตที่มีสิทธิ์เข้าถึง';

  @override
  String get reconnect => 'เชื่อมต่อใหม่';

  @override
  String get disconnect => 'ยกเลิกการเชื่อมต่อ';

  @override
  String disconnectTitle(String app) {
    return 'ยกเลิกการเชื่อมต่อ $app ไหม';
  }

  @override
  String get disconnectBody =>
      'บอตจะเสียสิทธิ์ใช้เครื่องมือของแอปนี้ทันที และระบบจะลบข้อมูลลงชื่อเข้าใช้ที่บันทึกไว้';

  @override
  String get testConnection => 'ทดสอบการเชื่อมต่อ';

  @override
  String get signedInOAuth => 'ลงชื่อเข้าใช้ด้วยบัญชีของคุณแล้ว';

  @override
  String get signedInKey => 'เชื่อมต่อด้วยคีย์ API แล้ว';

  @override
  String get signedInNone => 'ไม่ต้องลงชื่อเข้าใช้';

  @override
  String get noConnectionsTitle => 'เชื่อมต่อแอปแรกของคุณ';

  @override
  String get noConnections =>
      'Stripe, Linear, Notion, Gmail และอีกมากมาย ส่วนใหญ่เชื่อมต่อได้ในคลิกเดียว';

  @override
  String get browseApps => 'เลือกดูแอป';

  @override
  String providerSetupTitle(String provider) {
    return 'เชื่อมต่อ $provider';
  }

  @override
  String providerSetupHelp(String provider) {
    return '$provider จะลงชื่อเข้าใช้แอปให้คุณ คุณจึงไม่ต้องจัดการคีย์เอง';
  }

  @override
  String get getFreeKey => 'รับคีย์ฟรี';

  @override
  String connectedThroughHub(String provider) {
    return 'ผ่าน $provider';
  }

  @override
  String providerAppsTitle(String provider) {
    return 'แอปผ่าน $provider';
  }

  @override
  String get addAnApp => 'เพิ่มแอป';

  @override
  String searchProviderApps(String provider) {
    return 'ค้นหาแอป $provider';
  }

  @override
  String get accountConnected => 'ลงชื่อเข้าใช้แล้ว';

  @override
  String get accountPending => 'รอการลงชื่อเข้าใช้';

  @override
  String get accountError => 'ปัญหาการลงชื่อเข้าใช้';

  @override
  String get providerReconnectHint =>
      'ลงชื่อเข้าใช้กับ Casama โดยตรงเพื่อค่าเรียกใช้แอปที่ถูกลง';

  @override
  String get noProviderAccounts => 'ยังไม่มีแอป เพิ่มแอปแล้วลงชื่อเข้าใช้';

  @override
  String get projectId => 'Project ID';

  @override
  String get toolRiskLow => 'อ่านอย่างเดียว';

  @override
  String get toolRiskMedium => 'แก้ไขข้อมูล';

  @override
  String get toolRiskHigh => 'ถามเสมอ';

  @override
  String get askWhichBot => 'ให้บอตตัวไหนดูรายการนี้';

  @override
  String get computerWake => 'ปลุกเครื่อง';

  @override
  String get computerAsleepTitle => 'คอมพิวเตอร์กำลังพักเครื่อง';

  @override
  String get computerAsleepFilesHelp => 'ปลุกเครื่องเพื่อดูและอัปโหลดไฟล์';

  @override
  String get computerFilesTimedOut =>
      'โหลดไฟล์นานเกินไป ตรวจสอบว่าคอมพิวเตอร์เปิดอยู่ แล้วลองอีกครั้ง';

  @override
  String get computerGoingToSleep => 'กำลังเข้าสู่โหมดพักเครื่อง';

  @override
  String get liveViewWakesHelp =>
      'คอมพิวเตอร์นี้กำลังพักเครื่อง การเปิดมุมมองสดจะปลุกเครื่อง และเครื่องจะกลับไปพักเมื่อไม่ได้ใช้งานสักพัก';

  @override
  String get wakeAndWatch => 'ปลุกเครื่องและดูสด';

  @override
  String get chatGptPlan => 'แพ็กเกจ ChatGPT';

  @override
  String get continueWithChatGpt => 'ดำเนินการต่อด้วย ChatGPT';

  @override
  String get chatGptConnectHelp =>
      'รันบอตของคุณด้วยแพ็กเกจ ChatGPT แทนคีย์ API การเรียกใช้โมเดลจะนับรวมในโควตาแพ็กเกจของคุณ และมีเพียงคุณเท่านั้นที่ใช้ได้';

  @override
  String get chatGptDesktopOnly =>
      'หากต้องการเชื่อมต่อแพ็กเกจ ChatGPT ให้เปิดแอปเดสก์ท็อป หรือรัน “casama credential chatgpt” ใน CLI';

  @override
  String get chatGptWaiting =>
      'ลงชื่อเข้าใช้ด้วย ChatGPT ในเบราว์เซอร์ของคุณให้เสร็จสิ้น…';

  @override
  String chatGptConnected(String account) {
    return 'เชื่อมต่อแพ็กเกจ ChatGPT ของคุณแล้ว ($account)';
  }

  @override
  String get chatGptPlanUsageOff =>
      'คุณลงชื่อเข้าใช้แล้ว แต่ยังไม่ได้อนุญาตการใช้งานแพ็กเกจ เชื่อมต่อใหม่แล้วอนุญาต หรือเพิ่มคีย์ API';

  @override
  String get orAddApiKey => 'หรือเพิ่มคีย์ API';

  @override
  String get planOnlyYou => 'มีเพียงคุณเท่านั้นที่ใช้ได้';

  @override
  String get planOtherMember => 'แพ็กเกจของสมาชิกอื่น';

  @override
  String get planConnected => 'เชื่อมต่อแล้ว';

  @override
  String get planUsageOff => 'ปิดการใช้แพ็กเกจ';

  @override
  String get planNeedsReconnect => 'ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get useNextModelAtLimit =>
      'ใช้โมเดลถัดไปของบอตเมื่อถึงขีดจำกัดแพ็กเกจของฉัน';

  @override
  String get useNextModelAtLimitHelp =>
      'ปิดอยู่: รอบการทำงานจะหยุดเมื่อถึงขีดจำกัด ChatGPT ของคุณ เปิดอยู่: ทำงานต่อด้วยโมเดลถัดไปของบอต ซึ่งอาจมีค่าใช้จ่าย';

  @override
  String get manageUsage => 'จัดการการใช้งาน';

  @override
  String get removeKey => 'นำออก';

  @override
  String removeKeyConfirm(String label) {
    return 'นำ $label ออกไหม บอตที่ใช้คีย์นี้จะหยุดทำงานจนกว่าคุณจะใส่คีย์ใหม่';
  }

  @override
  String get removeKeyChatGptNote =>
      'การลงชื่อเข้าใช้ ChatGPT ของคุณจะถูกเพิกถอนด้วย';

  @override
  String modelFallbackNotice(String message) {
    return 'สลับไปใช้โมเดลถัดไปแล้ว: $message';
  }

  @override
  String get twoStepSignIn => 'การลงชื่อเข้าใช้แบบ 2 ขั้นตอน';

  @override
  String get twoStepHelp =>
      'ขอรหัสจากแอปยืนยันตัวตนทุกครั้งที่คุณลงชื่อเข้าใช้';

  @override
  String get signInWithPasskey => 'ลงชื่อเข้าใช้ด้วยพาสคีย์';

  @override
  String get account => 'บัญชี';

  @override
  String get accountRow => 'อีเมล รหัสผ่าน และการออกจากระบบทุกอุปกรณ์';

  @override
  String get forgotPassword => 'ลืมรหัสผ่าน?';

  @override
  String get newPassword => 'รหัสผ่านใหม่';

  @override
  String get newPasswordAgain => 'รหัสผ่านใหม่อีกครั้ง';

  @override
  String get passwordsDontMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get newPasswordTitle => 'ตั้งรหัสผ่านใหม่';

  @override
  String get newPasswordBody =>
      'คุณลงชื่อเข้าใช้แล้ว เลือกรหัสผ่านใหม่สำหรับลงชื่อเข้าใช้ด้วยอีเมลของคุณ';

  @override
  String get savePassword => 'บันทึกรหัสผ่าน';

  @override
  String get passwordSaved => 'บันทึกรหัสผ่านแล้ว';

  @override
  String get passwordTitle => 'รหัสผ่าน';

  @override
  String get passwordRow =>
      'ตั้งหรือเปลี่ยนรหัสผ่านสำหรับลงชื่อเข้าใช้ด้วยอีเมล';

  @override
  String get passwordHelp =>
      'ใช้อย่างน้อย 6 ตัวอักษร คุณยังลงชื่อเข้าใช้ด้วย Google, Apple, พาสคีย์ หรือลิงก์ทางอีเมลได้';

  @override
  String passwordCodeSent(String email) {
    return 'เพื่อความปลอดภัยของบัญชี กรอกรหัสที่เราเพิ่งส่งไปยัง $email';
  }

  @override
  String get changeEmailTitle => 'เปลี่ยนอีเมล';

  @override
  String get changeEmailHelp =>
      'เราจะส่งลิงก์ยืนยันไปยังอีเมลปัจจุบันและอีเมลใหม่ของคุณ การเปลี่ยนจะเสร็จสมบูรณ์เมื่อยืนยันครบทั้งสองฝั่ง';

  @override
  String get newEmail => 'อีเมลใหม่';

  @override
  String get changeEmailSend => 'ส่งการยืนยัน';

  @override
  String get changeEmailRow => 'เปลี่ยนอีเมลที่ใช้ลงชื่อเข้าใช้';

  @override
  String changeEmailSent(String email) {
    return 'ตรวจสอบกล่องข้อความทั้งสองบัญชี $email จะเป็นอีเมลของคุณเมื่อยืนยันลิงก์ครบทั้งสองฉบับ';
  }

  @override
  String changeEmailPending(String email) {
    return 'รอยืนยัน: $email';
  }

  @override
  String get signOutEverywhere => 'ออกจากระบบทุกที่';

  @override
  String get signOutEverywhereHelp =>
      'ทุกโทรศัพท์ คอมพิวเตอร์ และเบราว์เซอร์ รวมถึงอุปกรณ์นี้';

  @override
  String get signOutEverywhereConfirm =>
      'ออกจากระบบทุกอุปกรณ์ รวมถึงอุปกรณ์นี้ไหม ใช้ตัวเลือกนี้หากอุปกรณ์หายหรือคิดว่ามีผู้อื่นลงชื่อเข้าใช้อยู่';

  @override
  String get passkeySuggestTitle => 'ลงชื่อเข้าใช้ครั้งหน้าให้เร็วขึ้นไหม';

  @override
  String get passkeySuggestBody =>
      'เพิ่มพาสคีย์แล้วลงชื่อเข้าใช้ด้วย Face ID ลายนิ้วมือ หรือล็อกหน้าจอ โดยไม่ต้องใช้รหัสผ่านหรืออีเมล';

  @override
  String get passkeys => 'พาสคีย์';

  @override
  String get passkeysRow =>
      'ลงชื่อเข้าใช้ด้วย Face ID ลายนิ้วมือ หรือล็อกหน้าจอ';

  @override
  String get passkeysHelp =>
      'พาสคีย์ช่วยให้คุณลงชื่อเข้าใช้ด้วย Face ID ลายนิ้วมือ หรือล็อกหน้าจอ โดยไม่ต้องใช้รหัสผ่านหรืออีเมล โทรศัพท์ คอมพิวเตอร์ หรือตัวจัดการรหัสผ่านแต่ละตัวจะเก็บพาสคีย์ของตัวเอง';

  @override
  String get passkeyAdd => 'เพิ่มพาสคีย์';

  @override
  String get passkeyAddAnother => 'เพิ่มพาสคีย์อีกอัน';

  @override
  String get passkeyAdded =>
      'เพิ่มพาสคีย์แล้ว ครั้งหน้าลงชื่อเข้าใช้ด้วยพาสคีย์นี้ได้เลย';

  @override
  String get passkeyRename => 'เปลี่ยนชื่อ';

  @override
  String get passkeyRenameTitle => 'เปลี่ยนชื่อพาสคีย์';

  @override
  String get passkeyNameLabel => 'ชื่อ';

  @override
  String get passkeyRemove => 'นำออก';

  @override
  String passkeyRemoveConfirm(String name) {
    return 'นำ “$name” ออกไหม คุณจะใช้พาสคีย์นี้ลงชื่อเข้าใช้ไม่ได้อีก';
  }

  @override
  String passkeyAddedWhen(String when) {
    return 'เพิ่มเมื่อ $when';
  }

  @override
  String passkeyLastUsed(String when) {
    return 'ใช้ล่าสุด $when';
  }

  @override
  String get twoStepSetUp => 'ตั้งค่าแอปยืนยันตัวตน';

  @override
  String get twoStepAddAnother => 'เพิ่มตัวช่วยยืนยันตัวตนอีกอัน';

  @override
  String get twoStepScan =>
      'สแกนโค้ดนี้ด้วยแอปยืนยันตัวตน (เช่น 1Password, Google Authenticator หรือ Authy) หรือกรอกคีย์ตั้งค่า แล้วใส่รหัส 6 หลักที่แสดง';

  @override
  String get twoStepKey => 'คีย์ตั้งค่า';

  @override
  String get twoStepCode => 'รหัส 6 หลัก';

  @override
  String get twoStepVerify => 'ยืนยัน';

  @override
  String get twoStepNowOn => 'เปิดการลงชื่อเข้าใช้แบบ 2 ขั้นตอนแล้ว';

  @override
  String get twoStepAuthenticators => 'แอปยืนยันตัวตน';

  @override
  String get twoStepRename => 'เปลี่ยนชื่อ';

  @override
  String get twoStepRenameTitle => 'เปลี่ยนชื่อแอปยืนยันตัวตน';

  @override
  String get twoStepNameLabel => 'ชื่อ';

  @override
  String get twoStepNameHint => 'เช่น โทรศัพท์ที่ทำงาน';

  @override
  String get twoStepRemove => 'นำออก';

  @override
  String get twoStepRemoveConfirm =>
      'นำแอปยืนยันตัวตนนี้ออกไหม หากเป็นแอปเดียวที่มี คุณจะลงชื่อเข้าใช้ด้วยรหัสผ่านอย่างเดียว';

  @override
  String get twoStepPromptTitle => 'กรอกรหัสของคุณ';

  @override
  String get twoStepPromptBody =>
      'เปิดแอปยืนยันตัวตนแล้วกรอกรหัส 6 หลักเพื่อลงชื่อเข้าใช้ให้เสร็จสิ้น';

  @override
  String get twoStepPromptAccount => 'กำลังลงชื่อเข้าใช้ในชื่อ';

  @override
  String get casamaCloudName => 'Casama Cloud';

  @override
  String get newPasswordFor => 'รหัสผ่านใหม่สำหรับ';

  @override
  String get connectAiAppAccount => 'ได้รับสิทธิ์เข้าถึง';

  @override
  String joinAsAccount(String email, String server) {
    return 'คุณจะเข้าร่วมในชื่อ $email บน $server';
  }

  @override
  String get requireTwoStep =>
      'บังคับใช้การลงชื่อเข้าใช้แบบ 2 ขั้นตอนสำหรับเจ้าของและผู้ดูแล';

  @override
  String get requireTwoStepHelp =>
      'เจ้าของและผู้ดูแลต้องใช้งาน เปิดของคุณเองก่อน';

  @override
  String get twoStepNeededForAdmin =>
      'พื้นที่ทำงานนี้กำหนดให้เจ้าของและผู้ดูแลต้องลงชื่อเข้าใช้แบบ 2 ขั้นตอน ตั้งค่าให้เรียบร้อย หรือลงชื่อเข้าใช้อีกครั้งด้วยรหัสของคุณ เพื่อใช้งานการตั้งค่าผู้ดูแล';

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
  String get suspendWorkspace => 'ระงับการใช้งาน';

  @override
  String get unsuspendWorkspace => 'ยกเลิกการระงับ';

  @override
  String get suspendReason => 'เหตุผล';

  @override
  String get suspendWorkspaceHelp =>
      'คอมพิวเตอร์จะหยุดทำงานและบอตจะหยุดรัน แต่ไม่มีข้อมูลใดถูกลบ และคุณยกเลิกการระงับได้ทุกเมื่อ';

  @override
  String workspaceSuspended(String reason) {
    return 'ถูกระงับ: $reason';
  }

  @override
  String get workspaceSuspendedBanner =>
      'พื้นที่ทำงานนี้ถูกระงับ บอตจึงทำงานไม่ได้และคอมพิวเตอร์เริ่มไม่ได้ ติดต่อผู้ดูแลเซิร์ฟเวอร์นี้';

  @override
  String get workspaceSuspendedBannerCloud =>
      'พื้นที่ทำงานนี้ถูกระงับเนื่องจากละเมิดข้อกำหนดการใช้งานของ Casama บอตจึงทำงานไม่ได้และคอมพิวเตอร์เริ่มไม่ได้ แต่ไม่มีข้อมูลใดถูกลบ';

  @override
  String get suspendNotifyOwners => 'ส่งอีเมลแจ้งเจ้าของพื้นที่ทำงาน';

  @override
  String get suspendNotifyOwnersHelp =>
      'เจ้าของจะได้รับแจ้งว่าพื้นที่ทำงานถูกระงับพร้อมวิธีติดต่อฝ่ายสนับสนุน ส่วนเหตุผลจะเก็บไว้เป็นข้อมูลภายใน';

  @override
  String get abuseKind_mining_pool => 'บล็อกการขุดคริปโตแล้ว';

  @override
  String get abuseKind_blocked_port => 'บล็อกพอร์ตอีเมลแล้ว';

  @override
  String get abuseKind_egress_flood => 'ทราฟฟิกหนาแน่นผิดปกติ';

  @override
  String get abuseKind_signup_blocked => 'ปฏิเสธการสมัครใช้งาน';

  @override
  String get abuseKind_email_link_blocked => 'ปฏิเสธอีเมลเข้าสู่ระบบ';

  @override
  String get abuseKind_suspended => 'พื้นที่ทำงานถูกระงับ';

  @override
  String get abuseKind_unsuspended => 'ยกเลิกการระงับแล้ว';

  @override
  String get kindLocalMcp => 'บนคอมพิวเตอร์';

  @override
  String get capMcp => 'เครื่องมือในเครื่อง (MCP)';

  @override
  String get localMcpServers => 'เครื่องมือในเครื่อง (MCP)';

  @override
  String get localMcpHelp =>
      'เซิร์ฟเวอร์ MCP บนคอมพิวเตอร์เครื่องนี้หรือเครือข่ายของคุณที่บอตใช้ได้ เช่น T3 Code, Claude Code, Codex หรือแอปออกแบบ โทเค็นและการลงชื่อเข้าใช้จะอยู่บนคอมพิวเตอร์เครื่องนี้เท่านั้น';

  @override
  String get localMcpAdd => 'เพิ่มเซิร์ฟเวอร์ MCP ในเครื่อง';

  @override
  String get localMcpEmpty => 'ยังไม่มีเซิร์ฟเวอร์ MCP ในเครื่อง';

  @override
  String get localMcpName => 'ชื่อ';

  @override
  String get localMcpStdio => 'คำสั่ง';

  @override
  String get localMcpLoopback => 'ที่อยู่';

  @override
  String get localMcpCommand => 'คำสั่ง';

  @override
  String get localMcpCommandHint => 'npx -y @example/mcp-server';

  @override
  String get localMcpUrl => 'ที่อยู่';

  @override
  String get localMcpFolder => 'โฟลเดอร์ทำงาน (ไม่บังคับ)';

  @override
  String get localMcpEnv =>
      'ตัวแปรสภาพแวดล้อม (KEY=value 1 รายการต่อบรรทัด เก็บบนคอมพิวเตอร์เครื่องนี้)';

  @override
  String get localMcpNeedsCapability =>
      'เปิดใช้ “เครื่องมือในเครื่อง (MCP)” ด้านบนเพื่อให้บอตใช้รายการเหล่านี้ได้';

  @override
  String get localMcpBadUrl =>
      'ใช้ที่อยู่ http:// บนคอมพิวเตอร์เครื่องนี้หรือเครือข่ายของคุณเอง เช่น http://127.0.0.1:3845/mcp หรือที่อยู่ https://';

  @override
  String get localMcpBadFolder => 'เลือกโฟลเดอร์ที่อยู่ภายในโฟลเดอร์ที่แชร์ไว้';

  @override
  String get codingAgents => 'เอเจนต์เขียนโค้ด';

  @override
  String get codingAgentsHelp =>
      'บอตสามารถส่งงานเขียนโค้ดให้เอเจนต์เหล่านี้บนคอมพิวเตอร์เครื่องนี้ได้ โดยใช้การลงชื่อเข้าใช้ของคุณเองและทำงานในโฟลเดอร์ที่คุณแชร์';

  @override
  String codingAgentsFound(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'พบเอเจนต์เขียนโค้ด $nString รายการ',
      one: 'พบเอเจนต์เขียนโค้ด 1 รายการ',
      zero: 'ไม่พบเอเจนต์เขียนโค้ด',
    );
    return '$_temp0';
  }

  @override
  String get localMcpNotSaved =>
      'เซิร์ฟเวอร์นี้ยังไม่ได้บันทึกลงในพื้นที่ทำงาน นำออกแล้วเพิ่มใหม่อีกครั้ง';

  @override
  String get localMcpSignInKind => 'การลงชื่อเข้าใช้';

  @override
  String get localMcpAuthNone => 'ไม่มี';

  @override
  String get localMcpAuthToken => 'โทเค็น';

  @override
  String get localMcpAuthHeader => 'ส่วนหัว';

  @override
  String get localMcpAuthOAuth => 'เบราว์เซอร์';

  @override
  String get localMcpToken => 'โทเค็น (เก็บบนคอมพิวเตอร์เครื่องนี้)';

  @override
  String get localMcpHeaderName => 'ชื่อส่วนหัว';

  @override
  String get localMcpHeaderValue => 'ค่าส่วนหัว (เก็บบนคอมพิวเตอร์เครื่องนี้)';

  @override
  String get localMcpOAuthHelp =>
      'Casama จะเปิดเบราว์เซอร์ของคุณเพื่อให้ลงชื่อเข้าใช้เซิร์ฟเวอร์นี้ ข้อมูลลงชื่อเข้าใช้จะอยู่บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get localMcpNetworkWarning =>
      'เซิร์ฟเวอร์นี้ไม่ได้อยู่บนคอมพิวเตอร์เครื่องนี้ บอตที่ใช้คอมพิวเตอร์เครื่องนี้ได้จะเข้าถึงเซิร์ฟเวอร์นี้ได้';

  @override
  String get localMcpSignIn => 'ลงชื่อเข้าใช้';

  @override
  String get localMcpNeedsSignIn => 'ต้องลงชื่อเข้าใช้';

  @override
  String get localMcpEdit => 'แก้ไขเซิร์ฟเวอร์ MCP ในเครื่อง';

  @override
  String get localMcpImport => 'เพิ่มจากแอปอื่น';

  @override
  String get localMcpImportHelp =>
      'เซิร์ฟเวอร์ MCP ที่ตั้งค่าไว้แล้วใน T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex หรือ Windsurf บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get localMcpImportNone =>
      'ไม่พบเซิร์ฟเวอร์ MCP ในแอปอื่นบนคอมพิวเตอร์เครื่องนี้';

  @override
  String get localMcpImportAdded => 'เพิ่มแล้ว';

  @override
  String get localMcpImportRemote =>
      'อยู่บนอินเทอร์เน็ต จึงมักเพิ่มไว้ในเมนูการเชื่อมต่อ เพิ่มที่นี่เฉพาะเมื่อเข้าถึงได้จากคอมพิวเตอร์เครื่องนี้เท่านั้น';

  @override
  String get mcpQuestionDecline => 'ปฏิเสธ';

  @override
  String get mcpQuestionSend => 'ส่ง';

  @override
  String get cardMcpQuestion => 'คำถาม';

  @override
  String get cardMcpSignIn => 'ลงชื่อเข้าใช้';

  @override
  String get mcpSignInHereHelp => 'ลงชื่อเข้าใช้เพื่อให้บอตของคุณใช้งานต่อได้';

  @override
  String localMcpSignedIn(String name) {
    return 'ลงชื่อเข้าใช้ $name แล้ว';
  }

  @override
  String localMcpImportFrom(String source) {
    return 'จาก $source';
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
      other: 'เพิ่ม $nString เซิร์ฟเวอร์',
      one: 'เพิ่ม 1 เซิร์ฟเวอร์',
      zero: 'เพิ่ม',
    );
    return '$_temp0';
  }

  @override
  String localMcpMissingValue(String name) {
    return '$name (เก็บบนคอมพิวเตอร์เครื่องนี้)';
  }

  @override
  String mcpSignInTitle(String name) {
    return '$name ต้องการให้คุณลงชื่อเข้าใช้';
  }

  @override
  String mcpSignInElsewhereHelp(String device) {
    return 'เปิด Casama บน $device แล้วลงชื่อเข้าใช้ที่นั่น';
  }

  @override
  String get mcpSignInElsewhereUnknownHelp =>
      'เปิด Casama บนคอมพิวเตอร์ที่เครื่องมือนี้ทำงานอยู่ แล้วลงชื่อเข้าใช้ที่นั่น';

  @override
  String mcpQuestionTitle(String connection) {
    return '$connection ถาม';
  }

  @override
  String mcpQuestionAnswered(String connection) {
    return 'ตอบ $connection แล้ว';
  }

  @override
  String mcpQuestionDeclined(String connection) {
    return 'ปฏิเสธคำถามของ $connection แล้ว';
  }

  @override
  String mcpQuestionClosed(String connection) {
    return 'ปิดคำถามของ $connection แล้ว';
  }

  @override
  String get codingAgentsNone =>
      'ไม่พบเอเจนต์เขียนโค้ด ติดตั้ง Claude Code, Codex หรือเอเจนต์บรรทัดคำสั่งของ Cursor เพื่อส่งงานเขียนโค้ดให้ทำ';

  @override
  String get codingAgentsNeedShell =>
      'เอเจนต์เขียนโค้ดทำงานผ่านคำสั่ง จึงต้องเปิดใช้ “รันคำสั่ง” ก่อน';

  @override
  String get allowCommands => 'เปิด';

  @override
  String get codingAgentAllow => 'อนุญาต';

  @override
  String get codingAgentAllowed => 'อนุญาตแล้ว';

  @override
  String get codingAgentsAllowHelp =>
      'เอเจนต์ที่มีปุ่มอนุญาตข้าง ๆ ยังไม่เคยรันบนคอมพิวเตอร์เครื่องนี้ อนุญาตครั้งเดียวแล้วบอตจะส่งงานให้ทำได้';

  @override
  String get ownAgentsAdd => 'เพิ่มของคุณเอง';

  @override
  String get ownAgentYours => 'ของคุณ';

  @override
  String get ownAgentNotFound => 'ไม่พบบนคอมพิวเตอร์เครื่องนี้';

  @override
  String get ownAgentsHelp =>
      'เอเจนต์ของคุณเองจะรันเฉพาะบนคอมพิวเตอร์เครื่องนี้ ในแชทที่ทำงานแทนคุณ ไม่มีใครในพื้นที่ทำงานเห็นหรือแก้ไขได้';

  @override
  String get ownAgentFormTitle => 'เพิ่มเอเจนต์ของคุณเอง';

  @override
  String get ownAgentEditTitle => 'แก้ไขเอเจนต์ของคุณ';

  @override
  String get ownAgentName => 'ชื่อ';

  @override
  String get ownAgentBin => 'ชื่อคำสั่ง';

  @override
  String get ownAgentCommand => 'คำสั่ง';

  @override
  String ownAgentCommandHelp(String task, String folder, String result_file) {
    return 'ใส่ $task ในตำแหน่งที่ต้องการส่งงาน โดย Casama จะใส่เครื่องหมายคำพูดให้ ทุกคำสั่งต้องขึ้นต้นด้วยชื่อคำสั่ง นอกจากนี้ยังใช้ $folder และ $result_file ได้เมื่อเอเจนต์เขียนคำตอบลงไฟล์';
  }

  @override
  String get ownAgentResult => 'การอ่านคำตอบ';

  @override
  String get ownAgentResultTail => 'ส่วนท้ายของเอาต์พุต';

  @override
  String get ownAgentResultJson => 'บรรทัด JSON ที่มีฟิลด์ result';

  @override
  String get ownAgentResultStream => 'สตรีมของบรรทัด JSON';

  @override
  String get ownAgentResultField => 'ฟิลด์ JSON';

  @override
  String get ownAgentResultFile => 'เขียนลงในไฟล์';

  @override
  String get ownAgentResultFieldName => 'ชื่อฟิลด์';

  @override
  String get ownAgentTimeLimit => 'จำกัดเวลา (นาที)';

  @override
  String get ownAgentTest => 'ทดสอบ';

  @override
  String get ownAgentTestHelp =>
      'การทดสอบจะสั่งให้ตอบกลับด้วยคำว่า pong เพียงคำเดียวบนคอมพิวเตอร์เครื่องนี้ และแสดงผลที่พิมพ์ออกมา';

  @override
  String ownAgentTestPassed(String reply) {
    return 'คำตอบที่ได้: $reply';
  }

  @override
  String ownAgentTestFailed(int code) {
    return 'ไม่ตอบตามที่คาดไว้ (รหัสออก $code)';
  }

  @override
  String get ownAgentTestTimedOut => 'ทำไม่เสร็จทันเวลา';

  @override
  String ownAgentBadCommand(String task) {
    return 'กรอกชื่อ ชื่อคำสั่ง และคำสั่งที่มี $task';
  }

  @override
  String get board => 'บอร์ด';

  @override
  String get newTicket => 'ทิกเก็ตใหม่';

  @override
  String get newTicketSubtitle =>
      'งานสำหรับบอตของคุณ ติดตามความคืบหน้าได้บนบอร์ด';

  @override
  String get allProjects => 'โปรเจกต์ทั้งหมด';

  @override
  String get manageProjects => 'จัดการโปรเจกต์';

  @override
  String get filterByProject => 'กรองตามโปรเจกต์';

  @override
  String get moveTo => 'ย้ายไปที่';

  @override
  String get noMatchingTickets => 'ไม่มีทิกเก็ตที่ตรงกัน';

  @override
  String get noMatchingTicketsHelp => 'ไม่มีทิกเก็ตที่ตรงกับตัวกรองเหล่านี้';

  @override
  String get clearFilters => 'ล้างตัวกรอง';

  @override
  String get ticketTitle => 'หัวข้อ';

  @override
  String get ticketDetails => 'รายละเอียด';

  @override
  String get taskInReview => 'รอตรวจสอบ';

  @override
  String get priority => 'ความสำคัญ';

  @override
  String get priorityUrgent => 'ด่วน';

  @override
  String get priorityHigh => 'สูง';

  @override
  String get priorityMedium => 'ปานกลาง';

  @override
  String get priorityLow => 'ต่ำ';

  @override
  String get priorityNone => 'ไม่ระบุความสำคัญ';

  @override
  String get filterAll => 'ทั้งหมด';

  @override
  String get filterMine => 'ของฉัน';

  @override
  String get filterBots => 'บอต';

  @override
  String get assignee => 'มอบหมายให้';

  @override
  String get unassigned => 'ยังไม่มอบหมาย';

  @override
  String get assignToMe => 'ฉัน';

  @override
  String get reviewRequired => 'รอตรวจสอบ';

  @override
  String get reviewRequiredHelp => 'บอตจะจบงานในสถานะรอตรวจสอบแทนเสร็จแล้ว';

  @override
  String get comments => 'ความคิดเห็น';

  @override
  String get addComment => 'เพิ่มความคิดเห็น';

  @override
  String get sendComment => 'ส่ง';

  @override
  String get openThread => 'เปิดเธรดของบอต';

  @override
  String get deleteTicket => 'ลบทิกเก็ต';

  @override
  String get ticketResult => 'ผลลัพธ์';

  @override
  String get noCommentsYet =>
      'ยังไม่มีความคิดเห็น ฝากโน้ตถึงบอตหรือทีมของคุณได้เลย';

  @override
  String get noTickets => 'มอบหมายงานให้บอตของคุณ';

  @override
  String get noTicketsHelp =>
      'ส่งมอบงานชิ้นเดียว หรือทั้งเป้าหมายใหญ่ แล้วติดตามความคืบหน้าได้จากที่นี่';

  @override
  String get tasksStartTicket => 'เพิ่มทิกเก็ต';

  @override
  String get tasksStartTicketHelp =>
      'งาน 1 ชิ้น มอบหมายให้บอตแล้วบอตจะเริ่มทำทันที';

  @override
  String get tasksStartProject => 'เริ่มโปรเจกต์';

  @override
  String get tasksStartProjectHelp =>
      'เป้าหมายที่ใหญ่ขึ้น บอตจะวางแผนเป็นทิกเก็ตและรอคุณตกลง';

  @override
  String get tasksExamples => 'หรือเริ่มจากตัวอย่างเหล่านี้';

  @override
  String get tasksExampleResearch => 'วิเคราะห์คู่แข่งอันดับต้น 3 รายของฉัน';

  @override
  String get tasksExampleDraft => 'ร่างประกาศเปิดตัว';

  @override
  String get tasksExampleTidy => 'จัดระเบียบไฟล์ของฉัน';

  @override
  String get ticketStatus => 'สถานะ';

  @override
  String get spaces => 'พื้นที่ทำงาน';

  @override
  String get newWorkspace => 'พื้นที่ทำงานใหม่';

  @override
  String get newWorkspaceSubtitle =>
      'พื้นที่แยกสำหรับทีม พร้อมบอต แชท และสมาชิกของตัวเอง';

  @override
  String get joinWorkspaceHelp => 'วางลิงก์เชิญที่มีคนส่งให้คุณ';

  @override
  String get inviteLinkField => 'ลิงก์เชิญ';

  @override
  String get workspaceIcon => 'ไอคอน';

  @override
  String get workspaceColor => 'สี';

  @override
  String get workspaceSettings => 'การตั้งค่าพื้นที่ทำงาน';

  @override
  String get workspaceSettingsHelp => 'ชื่อ ไอคอน สี และลิงก์เชิญ';

  @override
  String get inviteLinks => 'ลิงก์เชิญ';

  @override
  String get inviteLinksHelp =>
      'ใครก็ตามที่มีลิงก์นี้จะเข้าร่วมได้หลังจากลงชื่อเข้าใช้ จนกว่าลิงก์จะหมดอายุ ใช้ครบจำนวน หรือคุณเพิกถอน';

  @override
  String get createInviteLink => 'สร้างลิงก์';

  @override
  String get linkExpires => 'หมดอายุ';

  @override
  String get linkNever => 'ไม่มีวันหมดอายุ';

  @override
  String linkDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ใน $daysString วัน',
      one: 'ใน 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String get linkMaxUses => 'จำนวนครั้งที่ใช้ได้';

  @override
  String get linkUnlimited => 'ไม่จำกัด';

  @override
  String linkUses(String uses) {
    return 'ใช้แล้ว $uses';
  }

  @override
  String get linkRevoked => 'เพิกถอนแล้ว';

  @override
  String get revokeLink => 'เพิกถอน';

  @override
  String get linkCopied => 'คัดลอกลิงก์เชิญแล้ว';

  @override
  String get inviteRole => 'บทบาท';

  @override
  String get shareLinkLabel => 'แชร์';

  @override
  String get botFolder => 'โฟลเดอร์';

  @override
  String get noFolder => 'ไม่มีโฟลเดอร์';

  @override
  String get newFolder => 'โฟลเดอร์ใหม่…';

  @override
  String get folderName => 'ชื่อโฟลเดอร์';

  @override
  String get archiveBot => 'เก็บบอตเข้าคลัง';

  @override
  String archiveBotTitle(String name) {
    return 'เก็บ $name เข้าคลังไหม';
  }

  @override
  String get archiveBotBody =>
      'บอตจะออกจากแถบด้านข้างและหยุดทำงาน แชทและประวัติจะถูกเก็บไว้ และคุณนำกลับมาได้จากเมนูบอตที่เก็บเข้าคลัง';

  @override
  String get archive => 'เก็บเข้าคลัง';

  @override
  String get archivedBots => 'บอตที่เก็บเข้าคลัง';

  @override
  String get unarchive => 'นำกลับมา';

  @override
  String botArchived(String name) {
    return 'เก็บ $name เข้าคลังแล้ว';
  }

  @override
  String get deleteBot => 'ลบบอต';

  @override
  String deleteBotTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String deleteBotBody(String name) {
    return 'แชททั้งหมดกับ $name พร้อมข้อความ รูปภาพ และไฟล์จะถูกลบถาวร และ $name จะหยุดทำงานและออกจากแถบด้านข้าง ส่วนแชทกลุ่มและบันทึกการใช้งานจะยังคงอยู่ การตั้งค่าและความจำจะย้ายไปยังบอตที่เก็บถาวร';
  }

  @override
  String botDeleted(String name) {
    return 'ลบ $name แล้ว';
  }

  @override
  String get settingsHistory => 'ประวัติการตั้งค่า';

  @override
  String get settingsHistoryHelp =>
      'ทุกการเปลี่ยนแปลงในการตั้งค่าของบอตนี้ และผู้ที่แก้ไข';

  @override
  String get noHistory => 'ยังไม่มีการเปลี่ยนแปลง';

  @override
  String get restoreSettings => 'คืนค่าการตั้งค่านี้';

  @override
  String restoreSettingsBody(String fields) {
    return 'คืนค่า $fields ให้กลับเป็นเหมือนก่อนการเปลี่ยนแปลงนี้ไหม การตั้งค่าปัจจุบันจะยังคงอยู่ในประวัติ';
  }

  @override
  String changedByBot(String name) {
    return 'เปลี่ยนโดย $name';
  }

  @override
  String get changedByPerson => 'เปลี่ยนโดยผู้ใช้';

  @override
  String get changedBySystem => 'เปลี่ยนโดย Casama';

  @override
  String get fieldName => 'ชื่อ';

  @override
  String get fieldInstructions => 'คำสั่ง';

  @override
  String get fieldModel => 'โมเดล';

  @override
  String get fieldAutonomy => 'ความเป็นอิสระ';

  @override
  String get fieldBudget => 'งบประมาณ';

  @override
  String get fieldComputer => 'คอมพิวเตอร์';

  @override
  String get fieldArchived => 'เก็บเข้าคลังแล้ว';

  @override
  String secretRequestTitle(String bot, String service) {
    return '$bot ต้องการคีย์ $service';
  }

  @override
  String secretRequestHosts(String hosts) {
    return 'ใช้สำหรับ $hosts เท่านั้น';
  }

  @override
  String get secretRequestHelp =>
      'ส่งตรงเข้าห้องนิรภัย บอตจะไม่มีวันเห็นคีย์นี้';

  @override
  String secretSaved(String name) {
    return 'บันทึก $name แล้ว';
  }

  @override
  String get secretDeclined => 'ปฏิเสธแล้ว';

  @override
  String secretWhat(String service) {
    return 'คีย์ $service';
  }

  @override
  String totpWhat(String service) {
    return 'รหัสลงชื่อเข้าใช้ $service';
  }

  @override
  String takeoverHandedBackLine(String what) {
    return 'คืนการควบคุมแล้ว: $what';
  }

  @override
  String takeoverLoginSharedLine(String host) {
    return 'แชร์ข้อมูลเข้าสู่ระบบสำหรับ $host แล้ว';
  }

  @override
  String get shareLogin => 'แชร์ข้อมูลเข้าสู่ระบบ';

  @override
  String get shareLoginUsername => 'อีเมลหรือชื่อผู้ใช้';

  @override
  String get shareLoginPassword => 'รหัสผ่าน';

  @override
  String get shareLoginRemember => 'จำไว้สำหรับครั้งหน้า';

  @override
  String shareLoginHelp(String host, String bot) {
    return 'ใช้เฉพาะบน $host $bot จะไม่เห็นรหัสผ่านของคุณ';
  }

  @override
  String get shareLoginSave => 'บันทึกและลงชื่อเข้าใช้';

  @override
  String loginRequestTitle(String bot, String host) {
    return '$bot ต้องการให้คุณลงชื่อเข้าใช้ $host';
  }

  @override
  String get signInOnPage => 'ลงชื่อเข้าใช้บนหน้าเว็บ';

  @override
  String loginOnPageLine(String host) {
    return 'กำลังลงชื่อเข้าใช้ $host บนหน้าเว็บ';
  }

  @override
  String get loginOnPageHelp =>
      'ลงชื่อเข้าใช้บนหน้าเว็บ จากนั้นแตะ “คืนการควบคุม”';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String deviceAccessNotShared(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'ไม่ได้แชร์: ปฏิทินของคุณ',
      'reminders': 'ไม่ได้แชร์: เตือนความจำของคุณ',
      'contacts': 'ไม่ได้แชร์: รายชื่อติดต่อของคุณ',
      'places': 'ไม่ได้แชร์: สถานที่ของคุณ',
      'photos': 'ไม่ได้แชร์: รูปภาพของคุณ',
      'health': 'ไม่ได้แชร์: ข้อมูลสุขภาพของคุณ',
      'notifications': 'ไม่ได้แชร์: การแจ้งเตือนของคุณ',
      'activity': 'ไม่ได้แชร์: กิจกรรมบนคอมพิวเตอร์ของคุณ',
      'browserTab': 'ไม่ได้แชร์: แท็บเบราว์เซอร์ปัจจุบันของคุณ',
      'browserHistory':
          'ไม่ได้แชร์: ประวัติการเข้าชมและบุ๊กมาร์กของเบราว์เซอร์',
      'alarm': 'ไม่ได้แชร์: นาฬิกาปลุกของคุณ',
      'home': 'ไม่ได้แชร์: อุปกรณ์เสริมแอปบ้านของคุณ',
      'other': 'ไม่ได้แชร์: ข้อมูลอุปกรณ์ของคุณ',
    });
    return '$_temp0';
  }

  @override
  String get decline => 'ปฏิเสธ';

  @override
  String get signInCode => 'รหัสลงชื่อเข้าใช้';

  @override
  String get secretKindValue => 'คีย์หรือรหัสผ่าน';

  @override
  String get totpSeedLabel =>
      'คีย์ตั้งค่า, ลิงก์ otpauth:// หรือรหัสที่คุณเห็นตอนนี้';

  @override
  String get totpSeedHelp =>
      'คีย์ตั้งค่าจากการยืนยันแบบ 2 ขั้นตอนของเว็บไซต์จะช่วยให้บอตสร้างรหัสถัดไปได้ทุกครั้ง (โดยบอตไม่เห็นคีย์) หรือพิมพ์รหัสที่คุณเห็นตอนนี้ เพื่อส่งตรงให้บอต';

  @override
  String get scanQrCode => 'สแกนคิวอาร์โค้ด';

  @override
  String totpRequestTitle(String bot, String service) {
    return '$bot ต้องการรหัสลงชื่อเข้าใช้ $service';
  }

  @override
  String get search => 'ค้นหา';

  @override
  String get searchHint => 'ค้นหาแชท ความจำ สกิล ทิกเก็ต และไฟล์';

  @override
  String get searchEmptyPrompt => 'พิมพ์อย่างน้อย 2 ตัวอักษร';

  @override
  String searchNoResults(String query) {
    return 'ไม่พบผลลัพธ์สำหรับ “$query”';
  }

  @override
  String get searchMessages => 'ข้อความ';

  @override
  String get searchChats => 'แชท';

  @override
  String get searchTickets => 'ทิกเก็ต';

  @override
  String get searchFiles => 'ไฟล์';

  @override
  String get searchFilesAsleep =>
      'ระบบไม่ได้ค้นหาไฟล์บนคอมพิวเตอร์ที่กำลังพักเครื่อง เริ่มคอมพิวเตอร์เพื่อค้นหาไฟล์ในเครื่องนั้น';

  @override
  String get searchSearching => 'กำลังค้นหา…';

  @override
  String get searchJumpHint => 'ค้นหาหรือข้ามไปยัง…';

  @override
  String get searchRecent => 'ล่าสุด';

  @override
  String get searchClearRecent => 'ล้าง';

  @override
  String get searchRemoveRecent => 'นำออกจากการค้นหาล่าสุด';

  @override
  String get searchJumpBackIn => 'กลับไปทำต่อ';

  @override
  String get searchNeedsYou => 'รอคุณ';

  @override
  String searchWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'มี $n รายการรอคุณอยู่',
      one: 'มี 1 รายการรอคุณอยู่',
    );
    return '$_temp0';
  }

  @override
  String get searchGoTo => 'ไปที่';

  @override
  String get searchTopHits => 'ผลลัพธ์เด่น';

  @override
  String get searchScopeAll => 'ทั้งหมด';

  @override
  String get searchMemories => 'ความจำ';

  @override
  String get searchKeepTyping => 'พิมพ์ต่อเพื่อค้นหาข้อความ ความจำ และไฟล์';

  @override
  String searchAskBot(String bot, String query) {
    return 'ถาม $bot เกี่ยวกับ “$query”';
  }

  @override
  String get searchAskBotHelp => 'เริ่มแชทใหม่ด้วยคำถามนี้';

  @override
  String get searchKeysHint => '↑ ↓ เพื่อเลื่อน   ↵ เพื่อเปิด   esc เพื่อปิด';

  @override
  String get searchClear => 'ล้างการค้นหา';

  @override
  String get installFor => 'ติดตั้งสำหรับ';

  @override
  String get wholeWorkspace => 'ทั้งพื้นที่ทำงาน';

  @override
  String get skillCatalog => 'แคตตาล็อกสกิล';

  @override
  String get searchSkills => 'ค้นหาสกิล';

  @override
  String get all => 'ทั้งหมด';

  @override
  String skillFiles(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get install => 'ติดตั้ง';

  @override
  String skillInstalled(String name) {
    return 'ติดตั้ง $name แล้ว';
  }

  @override
  String get noResults => 'ไม่พบผลลัพธ์';

  @override
  String get importFromGitHub => 'นำเข้าจาก GitHub';

  @override
  String get importFromGitHubHelp =>
      'วางลิงก์ไปยังโฟลเดอร์ที่มี SKILL.md คุณจะเห็นไฟล์ทั้งหมดก่อนติดตั้ง รีโพซิทอรีส่วนตัวจะใช้ข้อมูลลับ GITHUB_TOKEN ที่อนุญาตสำหรับ api.github.com';

  @override
  String get preview => 'ดูตัวอย่าง';

  @override
  String get skillScriptsNote =>
      'สคริปต์ในสกิลจะรันบนคอมพิวเตอร์ของบอตเท่านั้น และไม่รันบนเซิร์ฟเวอร์เด็ดขาด';

  @override
  String get binaryFile => '(ไฟล์ไบนารี)';

  @override
  String skillUpdate(String name) {
    return 'อัปเดต $name';
  }

  @override
  String get checkingForUpdates => 'กำลังตรวจสอบอัปเดต…';

  @override
  String get skillUpToDate => 'เป็นเวอร์ชันล่าสุดแล้ว';

  @override
  String get update => 'อัปเดต';

  @override
  String get filesAdded => 'เพิ่มแล้ว';

  @override
  String get filesChanged => 'เปลี่ยนแปลงแล้ว';

  @override
  String get filesRemoved => 'นำออกแล้ว';

  @override
  String get fromCatalog => 'จากแคตตาล็อก';

  @override
  String get savedByBot => 'บันทึกโดยบอต';

  @override
  String get checkForUpdates => 'ตรวจสอบอัปเดต';

  @override
  String get attachSkill => 'แนบสกิล';

  @override
  String get rerunSetup => 'รันการตั้งค่าใหม่อีกครั้ง';

  @override
  String get rerunSetupHelp => 'ตอบคำถามการตั้งค่าอีกครั้งและดูข้อเสนอใหม่';

  @override
  String get trace => 'บันทึกการทำงาน';

  @override
  String get openTrace => 'เปิดบันทึกการทำงาน';

  @override
  String get editMessage => 'แก้ไข';

  @override
  String get editMessageHelp =>
      'การส่งจะรันบทสนทนาใหม่จากจุดนี้ เวอร์ชันเดิมจะยังอยู่ และสลับดูได้ด้วยลูกศร';

  @override
  String get previousVersion => 'เวอร์ชันก่อนหน้า';

  @override
  String get nextVersion => 'เวอร์ชันถัดไป';

  @override
  String get quietHours => 'ชั่วโมงเงียบ';

  @override
  String get quietHoursHelp =>
      'การแจ้งเตือนจะรอจนกว่าชั่วโมงเงียบจะสิ้นสุด แต่กล่องข้อความจะยังรับรายการตามปกติ การอนุมัติของแชทที่คุณเปิดอยู่จะยังคงส่งเข้ามา';

  @override
  String quietHoursRange(String start, String end) {
    return '$start ถึง $end';
  }

  @override
  String get off => 'ปิด';

  @override
  String get botNotifications => 'การแจ้งเตือนจากบอตนี้';

  @override
  String get botNotificationsHelp =>
      'กำหนดว่าบอตนี้จะทำตามชั่วโมงเงียบของคุณหรือไม่';

  @override
  String get botMayCall => 'โทรหาฉันได้';

  @override
  String get botMayCallHelp =>
      'บอตนี้โทรหาคุณได้เมื่อมีเรื่องสำคัญที่ควรคุยกัน หากปิดไว้ จะส่งการแจ้งเตือนแทน';

  @override
  String get quietDefault => 'ตามชั่วโมงเงียบของฉัน';

  @override
  String get quietAlways => 'แจ้งเตือนฉันเสมอ';

  @override
  String get quietCustom => 'ตั้งชั่วโมงเงียบของตัวเอง';

  @override
  String get from => 'ตั้งแต่';

  @override
  String get until => 'จนถึง';

  @override
  String get shareAsTemplate => 'แชร์เป็นเทมเพลต';

  @override
  String get shareAsTemplateRow =>
      'ไฟล์หรือลิงก์ที่มีคำสั่ง สกิล และกิจวัตรของบอต';

  @override
  String get shareAsTemplateHelp =>
      'รวมคำสั่ง สกิล กิจวัตร และบริการที่ใช้ ไม่รวมคีย์หรือข้อมูลลับ';

  @override
  String get copyLink => 'คัดลอกลิงก์';

  @override
  String get includeMemories => 'รวมความจำ';

  @override
  String get includeMemoriesHelp =>
      'สิ่งที่บอตเรียนรู้เกี่ยวกับคุณ แชร์ด้วยความระมัดระวัง';

  @override
  String get saveAsFile => 'บันทึกเป็นไฟล์';

  @override
  String get notABotTemplate => 'ไฟล์นั้นไม่ใช่เทมเพลตบอตของ Casama';

  @override
  String get importBot => 'นำเข้าบอต';

  @override
  String botImported(String name) {
    return '$name พร้อมใช้งานแล้ว';
  }

  @override
  String botImportedConnect(String name, String services) {
    return '$name พร้อมใช้งานแล้ว เชื่อมต่อ $services ในการเชื่อมต่อเสริมเพื่อให้บอตใช้งานได้';
  }

  @override
  String get whatComesWithIt => 'สิ่งที่มาพร้อมกัน';

  @override
  String get connectAfterImport => 'เชื่อมต่อหลังนำเข้า';

  @override
  String get importRoutines => 'ตั้งเวลากิจวัตรของบอต';

  @override
  String importMemories(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เก็บความจำ $countString รายการ',
      one: 'เก็บความจำ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get startingRoutine => 'กำลังเริ่มกิจวัตร…';

  @override
  String get offlineSaved => 'ออฟไลน์ กำลังแสดงข้อความที่บันทึกไว้';

  @override
  String get loadEarlierMessages => 'ข้อความก่อนหน้า';

  @override
  String get chatLoadFailedTitle => 'โหลดแชทนี้ไม่สำเร็จ';

  @override
  String get chatLoadFailedBody => 'ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get projects => 'โปรเจกต์';

  @override
  String get newProject => 'โปรเจกต์ใหม่';

  @override
  String get noProjects => 'ยังไม่มีโปรเจกต์';

  @override
  String get projectsHelp =>
      'โปรเจกต์รวบรวมงานหนึ่งชิ้นไว้ด้วยกัน ทั้งแชท แผนงาน สิ่งที่ต้องทำ ไฟล์ และทุกอย่างที่สร้างขึ้นสำหรับงานนั้น ทำงานร่วมกับบอต หรือให้บอตวางแผนและทำต่อเองได้เลย';

  @override
  String get newProjectHelp =>
      'รวบรวมงานหนึ่งชิ้นไว้ด้วยกัน ทั้งแชท แผนงาน สิ่งที่ต้องทำ ไฟล์ และทุกอย่างที่สร้างขึ้นสำหรับงานนั้น';

  @override
  String get startPlanning => 'เริ่มวางแผน';

  @override
  String get projectTitle => 'ชื่อเรื่อง';

  @override
  String get projectGoal => 'เป้าหมาย';

  @override
  String get projectDoneWhen => 'เสร็จสมบูรณ์เมื่อ';

  @override
  String get projectLead => 'บอตหลัก';

  @override
  String get projectBudget => 'งบประมาณ';

  @override
  String get projectGoalHint =>
      'ต้องการให้ได้อะไรเมื่อเสร็จ เช่น หน้าเว็บเปิดตัวออนไลน์บนโดเมนของฉัน…';

  @override
  String get projectDoneHint => 'ไม่บังคับ จะรู้ได้อย่างไรว่าเสร็จแล้ว';

  @override
  String get projectBudgetHint => 'ไม่บังคับ งานจะหยุดชั่วคราวเมื่อใช้ครบงบ';

  @override
  String get projectThread => 'แชทโปรเจกต์';

  @override
  String get approvePlan => 'อนุมัติแผนงาน';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String get resume => 'ทำต่อ';

  @override
  String get milestones => 'หมุดหมาย';

  @override
  String get needsSignoff => 'รอคุณอนุมัติ';

  @override
  String get signOff => 'อนุมัติว่าเสร็จแล้ว';

  @override
  String get projectPlan => 'แผนงาน';

  @override
  String get tickets => 'ทิกเก็ต';

  @override
  String get projectTimeline => 'ไทม์ไลน์';

  @override
  String get projectPlanning => 'กำลังวางแผน';

  @override
  String get projectActive => 'กำลังทำ';

  @override
  String get projectPaused => 'หยุดชั่วคราว';

  @override
  String get projectBlocked => 'ติดขัด';

  @override
  String get projectDone => 'เสร็จแล้ว';

  @override
  String get projectCancelled => 'ยกเลิกแล้ว';

  @override
  String get projectName => 'ชื่อ';

  @override
  String get projectNameHint => 'Space Dodger, จดหมายข่าวฤดูใบไม้ผลิ…';

  @override
  String get createProject => 'สร้างโปรเจกต์';

  @override
  String projectWorksAlone(String bot) {
    return 'ให้ $bot ทำเองโดยลำพัง';
  }

  @override
  String get projectWorksAloneHelp =>
      'บอตจะร่างแผนงานให้คุณอนุมัติ จากนั้นทำงานต่อเนื่องเป็นรอบ ๆ จนกว่าจะบรรลุเป้าหมาย โดยจะไม่เริ่มทำก่อนที่คุณจะอนุมัติ';

  @override
  String get projectWorksAloneOn =>
      'ทำงานต่อเนื่องเป็นรอบ ๆ จนกว่าจะบรรลุเป้าหมาย';

  @override
  String get projectWorksAloneOff => 'คุณทำงานร่วมกันในแชทของบอต';

  @override
  String get projectMade => 'สร้างในโปรเจกต์นี้';

  @override
  String projectMadeEmpty(String bot) {
    return 'ยังไม่มีรายการ สิ่งที่ $bot สร้างในแชทของโปรเจกต์นี้จะแสดงที่นี่';
  }

  @override
  String get projectSeeAll => 'ดูทั้งหมด';

  @override
  String get projectTodos => 'สิ่งที่ต้องทำ';

  @override
  String get projectFiles => 'ไฟล์';

  @override
  String projectFilesHelp(String folder, String bot) {
    return '$folder บนคอมพิวเตอร์ของ $bot';
  }

  @override
  String get projectMarkDone => 'ทำเครื่องหมายว่าเสร็จ';

  @override
  String get projectReopen => 'เปิดอีกครั้ง';

  @override
  String get projectCover => 'ปก';

  @override
  String get projectCoverNone => 'ไม่มี';

  @override
  String projectCoverName(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'sailboat': 'เรือใบ',
      'mountain': 'ภูเขา',
      'seedling': 'ต้นกล้า',
      'compass': 'เข็มทิศ',
      'lantern': 'โคมไฟ',
      'telescope': 'กล้องโทรทรรศน์',
      'map': 'แผนที่',
      'chess': 'หมากรุก',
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
      other: '$countString รายการ',
      one: '1 รายการ',
      zero: 'ยังไม่มีรายการ',
    );
    return '$_temp0';
  }

  @override
  String get creationProjectLabel => 'โปรเจกต์';

  @override
  String get creationMoveToProject => 'ย้ายไปยังโปรเจกต์';

  @override
  String get creationNoProject => 'ไม่มีโปรเจกต์';

  @override
  String get makeProject => 'เปลี่ยนเป็นโปรเจกต์';

  @override
  String get makeProjectTitle => 'เปลี่ยนหัวข้อนี้เป็นโปรเจกต์';

  @override
  String makeProjectHelp(String bot) {
    return 'สิ่งที่ $bot สร้างในหัวข้อนี้จะถูกจัดเก็บไว้ในโปรเจกต์ รวมถึงสิ่งที่จะสร้างต่อจากนี้ด้วย';
  }

  @override
  String get openProject => 'เปิดโปรเจกต์';

  @override
  String get theBot => 'บอต';

  @override
  String get forYou => 'สำหรับคุณ';

  @override
  String get inboxNeedsYou => 'รอคุณ';

  @override
  String inboxNeedsYouCount(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'รอคุณ ($nString)';
  }

  @override
  String get inboxBriefs => 'ข้อมูลสรุป';

  @override
  String get inboxUpdates => 'อัปเดต';

  @override
  String get inboxEmptyHelp =>
      'คำขอ สรุปช่วงเช้า การแจ้งเตือน และหน้าเว็บใหม่จากบอตของคุณจะแสดงที่นี่';

  @override
  String get inboxNeedsYouEmpty => 'ยังไม่มีรายการที่รอคุณตอนนี้';

  @override
  String get inboxNeedsYouEmptyHelp =>
      'เมื่อบอตต้องการการตัดสินใจ ความช่วยเหลือ หรือมีไอเดียใหม่ จะแสดงที่นี่';

  @override
  String get noBriefs => 'ยังไม่มีสรุปช่วงเช้า';

  @override
  String botPublishedPage(String bot, String title) {
    return '$bot เผยแพร่ $title แล้ว';
  }

  @override
  String get forYouEmpty => 'ยังไม่มีรายการสำหรับคุณตอนนี้';

  @override
  String get forYouEmptyHelp =>
      'เปิดใช้ข้อความทักทายในการตั้งค่าบอต เพื่อรับสรุปช่วงเช้าและคำแนะนำตลอดวัน';

  @override
  String morningBriefFrom(String name) {
    return 'สรุปช่วงเช้าจาก $name';
  }

  @override
  String get suggestions => 'คำแนะนำ';

  @override
  String suggestedBy(String name) {
    return 'แนะนำโดย $name';
  }

  @override
  String get dismissSuggestion => 'ปิดคำแนะนำนี้ไหม';

  @override
  String dismissSuggestionHelp(String bot) {
    return 'เลือกว่าจะให้ $bot เสนอเรื่องนี้อีกได้หรือไม่';
  }

  @override
  String get justThisOnce => 'เฉพาะครั้งนี้';

  @override
  String justThisOnceHelp(String bot) {
    return 'ซ่อนไว้ก่อน หากเรื่องนี้ยังสำคัญในภายหลัง $bot อาจแนะนำอีก';
  }

  @override
  String get dontSuggestAgain => 'ไม่ต้องแนะนำอีก';

  @override
  String dontSuggestAgainHelp(String bot) {
    return 'ลบถาวร $bot จะจำไว้ว่าคุณไม่ต้องการเรื่องนี้';
  }

  @override
  String wontSuggestAgain(String bot) {
    return 'รับทราบ $bot จะไม่แนะนำเรื่องนี้อีก';
  }

  @override
  String get doIt => 'ทำเลย';

  @override
  String get checkins => 'ข้อความทักทาย';

  @override
  String get checkinsHelp =>
      'ส่งสรุปช่วงเช้าและตรวจดูทุกไม่กี่ชั่วโมงว่ามีอะไรรอคุณอยู่ ปิดไว้เป็นค่าเริ่มต้น';

  @override
  String get briefTime => 'ส่งสรุปช่วงเช้าเวลา';

  @override
  String get scanEvery => 'ตรวจดูทุก';

  @override
  String hours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String get dailyCap => 'ขีดจำกัดรายวัน';

  @override
  String get on => 'เปิด';

  @override
  String get actionRules => 'กฎการทำงาน';

  @override
  String get actionRulesRow => 'สิ่งที่บอตทำได้โดยไม่ต้องถาม';

  @override
  String get actionRulesHelp =>
      'กฎจะกำหนดตามประเภทการกระทำ: ทำได้เลย ทำได้ภายใต้ขีดจำกัด ถามก่อน หรือส่งต่อให้คุณทำจนเสร็จ กฎที่เจาะจงที่สุดจะมีผลก่อน หากไม่มีกฎ จะใช้ระดับความเป็นอิสระของบอต ทั้งนี้บอตไม่สามารถแก้กฎของตัวเองได้';

  @override
  String get addRule => 'เพิ่มกฎ';

  @override
  String get addRuleHelp => 'เลือกว่าบอตกำลังทำอะไรและควรจัดการอย่างไร';

  @override
  String get noRules => 'ยังไม่มีกฎ ระบบจะใช้ระดับความเป็นอิสระของบอต';

  @override
  String get otherTools => 'เครื่องมือเฉพาะ';

  @override
  String get workspaceRule => 'กฎของพื้นที่ทำงาน';

  @override
  String get catSend => 'การส่งข้อความ';

  @override
  String get catPay => 'การชำระเงิน';

  @override
  String get catDelete => 'การลบ';

  @override
  String get catPublish => 'การเผยแพร่';

  @override
  String get catShare => 'การแชร์และคำเชิญ';

  @override
  String get catSignIn => 'การลงชื่อเข้าใช้';

  @override
  String get whenTheBot => 'เมื่อบอตกำลัง';

  @override
  String get itShould => 'ให้บอต';

  @override
  String get ruleAllow => 'ทำได้เลย';

  @override
  String get ruleAllowLimits => 'ทำได้ภายใต้ขีดจำกัด';

  @override
  String get ruleAsk => 'ถามฉันก่อน';

  @override
  String get ruleHandOff => 'ส่งต่อให้ฉันทำจนเสร็จ';

  @override
  String get ruleDomains => 'เฉพาะโดเมนเหล่านี้เท่านั้น (คั่นด้วยจุลภาค)';

  @override
  String get ruleMaxAmount => 'ไม่เกินจำนวนนี้';

  @override
  String get ruleForWorkspace => 'สำหรับบอตทุกตัวในพื้นที่ทำงาน';

  @override
  String get watchers => 'ตัวติดตาม';

  @override
  String get watchersRow => 'สิ่งที่บอตกำลังคอยติดตาม';

  @override
  String get noWatchers => 'ยังไม่ได้ติดตามอะไร';

  @override
  String get watchersHelp =>
      'บอกบอตว่า “แจ้งฉันเมื่อ…” แล้วบอตจะติดตามหน้าเว็บ คำตอบ ผลลัพธ์ หรือเวลาที่กำหนด การตรวจเช็กไม่มีค่าใช้จ่ายจนกว่าจะมีอะไรเปลี่ยนแปลง';

  @override
  String get watcherActive => 'กำลังติดตาม';

  @override
  String get watcherPaused => 'หยุดชั่วคราว';

  @override
  String get watcherDone => 'เสร็จแล้ว';

  @override
  String get watcherExpired => 'หมดอายุแล้ว';

  @override
  String firedTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทำงานแล้ว $countString ครั้ง',
      one: 'ทำงานแล้ว 1 ครั้ง',
      zero: 'ยังไม่เคยทำงาน',
    );
    return '$_temp0';
  }

  @override
  String get connectAiApp => 'เชื่อมต่อแอป AI';

  @override
  String connectAiAppAsk(String app) {
    return '$app ต้องการใช้ Casama';
  }

  @override
  String get connectAiAppHelpShort =>
      'แอปนี้สามารถดูรายชื่อบอต สั่งให้ทำงาน และอ่านผลลัพธ์ในพื้นที่ทำงานที่คุณเลือกในนามของคุณ การอนุมัติและกฎของบอตจะยังคงมีผล';

  @override
  String get connectAiAppSendsTo => 'หลังจากอนุญาต คุณจะกลับไปยัง';

  @override
  String get connectAiAppUnknown =>
      'Casama ไม่รู้จักที่อยู่นี้ ใครก็ตั้งชื่อแอปได้ ดังนั้นอนุญาตเฉพาะเมื่อคุณเป็นผู้เริ่มเชื่อมต่อเองและเชื่อถือเว็บไซต์นี้';

  @override
  String get connectAiAppDone => 'เรียบร้อย กลับไปยังแอป AI ได้เลย';

  @override
  String get refuse => 'ปฏิเสธ';

  @override
  String get allow => 'อนุญาต';

  @override
  String get connectAiApps => 'เชื่อมต่อแอป AI';

  @override
  String get connectAiAppsHelp =>
      'แอปที่รองรับ MCP สามารถเชื่อมต่อมายังที่อยู่นี้และลงชื่อเข้าใช้ หรือใช้คีย์ API โดยจะทำงานในฐานะผู้ที่เชื่อมต่อ';

  @override
  String get connectedAiApps => 'แอป AI ที่เชื่อมต่อแล้ว';

  @override
  String get connectedAiAppsHelp =>
      'แอปที่คุณเชื่อมต่อด้วยการลงชื่อเข้าใช้ หากยกเลิกการเชื่อมต่อ แอปจะหมดสิทธิ์เข้าถึงพื้นที่ทำงานนี้ทันที';

  @override
  String get connectedAiAppsAdminHelp =>
      'แอปที่คนในพื้นที่ทำงานนี้เชื่อมต่อด้วยการลงชื่อเข้าใช้ หากยกเลิกการเชื่อมต่อ แอปจะหมดสิทธิ์เข้าถึงทันที';

  @override
  String get noConnectedAiApps => 'ยังไม่มีแอป AI ที่เชื่อมต่อ';

  @override
  String mcpConnectionUsed(String when) {
    return 'ใช้เมื่อ $when';
  }

  @override
  String mcpConnectionConnected(String when) {
    return 'เชื่อมต่อเมื่อ $when';
  }

  @override
  String mcpConnectionBy(String person, String when) {
    return '$person · $when';
  }

  @override
  String get disconnectAiAppBody =>
      'แอปจะหยุดทำงานในพื้นที่ทำงานนี้ทันที หากต้องการใช้อีกครั้ง ให้เชื่อมต่อใหม่จากในแอป';

  @override
  String get mcpApprovals => 'อนุญาตการอนุมัติจากแอป AI';

  @override
  String get mcpApprovalsHelp =>
      'แอปที่เชื่อมต่อสามารถอนุมัติการทำงานของบอตได้';

  @override
  String get newApiKey => 'คีย์ API ใหม่';

  @override
  String get apiKeyName => 'ชื่อ';

  @override
  String get newGroupChat => 'แชทกลุ่มใหม่';

  @override
  String groupFromMentionTitle(String names) {
    return 'เริ่มแชทกลุ่มกับ $names ไหม';
  }

  @override
  String groupFromMentionBody(String bot, String names) {
    return 'แชทนี้เป็นแชทส่วนตัวกับ $bot เท่านั้น $names จึงไม่เห็นข้อความที่นี่ แชทกลุ่มจะมีคุณ $bot และ $names อยู่ด้วยกัน และข้อความนี้จะถูกส่งไปที่นั่น';
  }

  @override
  String get groupFromMentionStart => 'เริ่มแชทกลุ่ม';

  @override
  String get groupFromMentionSendHere => 'ส่งที่นี่';

  @override
  String get groupChats => 'แชทกลุ่ม';

  @override
  String groupWhoAnswers(String names) {
    return '$names จะตอบกลับ';
  }

  @override
  String get groupEveryoneAnswers => 'ทุกตัวจะตอบกลับ';

  @override
  String get groupMentionHint => 'พิมพ์ @ เพื่อเอ่ยถึงบอต หรือ @everyone';

  @override
  String routineRan(String name) {
    return 'รันกิจวัตร “$name” แล้ว';
  }

  @override
  String groupBotCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString บอต',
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
      other: 'รอคุณอยู่ $countString รายการ',
      one: 'รอคุณอยู่ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get newGroupChatHelp =>
      'นำบอต 2 ถึง 10 ตัวมาอยู่ในแชทเดียวกัน @ชื่อ เพื่อถามบอตตัวเดียว หรือ @everyone เพื่อให้บอตหลักวางแผนและแบ่งงาน';

  @override
  String get groupCreate => 'สร้างแชทกลุ่ม';

  @override
  String get groupCrewEmpty => 'เลือกบอตด้านล่างเพื่อสร้างกลุ่ม';

  @override
  String get groupLeadShort => 'หลัก';

  @override
  String get groupMakeLead => 'ตั้งเป็นบอตหลัก';

  @override
  String groupRemoveBot(String name) {
    return 'นำ $name ออก';
  }

  @override
  String groupPickMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกบอตอีก $count ตัว',
      one: 'เลือกบอตอีก 1 ตัว',
    );
    return '$_temp0';
  }

  @override
  String get groupFull => 'ครบ 10 ตัวแล้ว ซึ่งเป็นจำนวนสูงสุดของแชทกลุ่ม';

  @override
  String get groupLeadHint =>
      'บอตหลักจะวางแผนงานเมื่อคุณพิมพ์ @everyone แตะบอตตัวอื่นด้านบนเพื่อตั้งเป็นบอตหลัก';

  @override
  String groupLeadIs(String name) {
    return '$name เป็นบอตหลัก: จะวางแผนงานเมื่อคุณพิมพ์ @everyone แตะบอตตัวอื่นด้านบนเพื่อตั้งเป็นบอตหลัก';
  }

  @override
  String groupPickOneMoreLead(String name) {
    return 'เลือกบอตอีก 1 ตัว $name เป็นบอตหลัก แตะบอตตัวอื่นด้านบนเพื่อเปลี่ยน';
  }

  @override
  String get groupNeedTwoBots =>
      'แชทกลุ่มต้องมีบอตอย่างน้อย 2 ตัว สร้างบอตเพิ่มก่อน';

  @override
  String get groupSearchBots => 'ค้นหาบอต';

  @override
  String get groupNoMatch => 'ไม่พบบอตชื่อนั้น';

  @override
  String get groupTitle => 'ชื่อ (ไม่บังคับ)';

  @override
  String get groupPickBots => 'บอต';

  @override
  String get groupLead => 'นำกลุ่ม';

  @override
  String get mentionEveryone => 'everyone';

  @override
  String get pages => 'หน้าเว็บ';

  @override
  String get pagesRow => 'รายงานและแดชบอร์ดที่บอตเผยแพร่';

  @override
  String get noPages => 'ยังไม่มีหน้าเว็บ';

  @override
  String get pagesHelp =>
      'ขอรายงาน แดชบอร์ด หรือตัวติดตามจากบอต แล้วบอตสามารถเผยแพร่เป็นหน้าเว็บได้ หน้าเว็บจะเปิดในเบราว์เซอร์ของคุณและเป็นส่วนตัวจนกว่าคุณจะแชร์';

  @override
  String get pagePrivate => 'เฉพาะฉัน';

  @override
  String get pageWorkspace => 'พื้นที่ทำงาน';

  @override
  String get pagePublic => 'ทุกคนที่มีลิงก์';

  @override
  String get pageRefreshes => 'รีเฟรชตามกำหนดการ';

  @override
  String get pageCardOpen => 'หน้าเว็บ · แตะเพื่อเปิด';

  @override
  String get exportPdf => 'ส่งออก PDF';

  @override
  String get pageMakePublicTitle => 'เปิดหน้าเว็บนี้เป็นสาธารณะไหม';

  @override
  String get pageMakePublicBody =>
      'ทุกคนที่มีลิงก์จะเปิดดูได้ รวมถึงข้อมูลในหน้านั้น คุณปิดการแชร์คืนได้ทุกเมื่อ แล้วลิงก์จะใช้งานไม่ได้';

  @override
  String get pageMakePublic => 'เปิดเป็นสาธารณะ';

  @override
  String get pagePublicLinkTitle => 'ลิงก์สาธารณะ';

  @override
  String get pagePublicLinkBody =>
      'คัดลอกแล้ว หน้าเว็บนี้ไม่แสดงในเครื่องมือค้นหา';

  @override
  String deletePageTitle(String title) {
    return 'ลบ “$title” ไหม';
  }

  @override
  String get openPages => 'เปิดในหน้าเว็บ';

  @override
  String get discard => 'ละทิ้ง';

  @override
  String get discardChangesTitle => 'ละทิ้งการเปลี่ยนแปลงไหม';

  @override
  String get discardChangesBody => 'การแก้ไขของคุณยังไม่ได้บันทึก';

  @override
  String get keepEditing => 'แก้ไขต่อ';

  @override
  String get teachTask => 'สอนทำงาน';

  @override
  String get teachWhichBot => 'ให้บอตตัวไหนเรียนรู้งานนี้';

  @override
  String get teachRecording => 'กำลังบันทึก';

  @override
  String get teachRecordingPaused => 'หยุดบันทึกแล้ว';

  @override
  String get teachRecordingHelp =>
      'ทำงานนั้นตามปกติ ระบบจะบันทึกทุกขั้นตอนพร้อมสิ่งที่อยู่บนหน้าจอ แต่จะไม่บันทึกรหัสผ่าน';

  @override
  String get teachStop => 'หยุด';

  @override
  String get teachMarkSecret => 'ทำเครื่องหมายเป็นข้อมูลลับ';

  @override
  String get teachMarkSecretHelp =>
      'สิ่งที่คุณเพิ่งพิมพ์จะถูกลบออกจากการบันทึกและกลายเป็นช่องข้อมูลลับที่บอตจะขอจากคุณ';

  @override
  String get teachDraftTitle => 'สกิลใหม่';

  @override
  String get teachDrafting => 'กำลังเขียนสกิลจากสิ่งที่คุณบันทึก…';

  @override
  String teachSteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ขั้นตอน',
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
      other: '$countString ขั้นตอน',
    );
    return 'สิ่งที่คุณทำให้ดู ($_temp0)';
  }

  @override
  String get teachReviewHelp =>
      'ตรวจสอบขั้นตอน ข้อมูลนำเข้า และเงื่อนไขความสำเร็จ แล้วบันทึก จากนั้นลองใช้งานได้ทันที';

  @override
  String get teachDraftFailed =>
      'บอตเขียนแบบร่างไม่สำเร็จ เขียนขั้นตอนเองจากการบันทึกด้านล่าง หรือละทิ้ง';

  @override
  String get teachAlreadySaved => 'บันทึกสกิลนี้แล้ว';

  @override
  String get teachSaveAndTry => 'บันทึกและลองใช้';

  @override
  String teachSaved(String name) {
    return 'บันทึก $name แล้ว';
  }

  @override
  String get teachDiscardTitle => 'ละทิ้งการบันทึกนี้ไหม';

  @override
  String get teachDiscardBody =>
      'ทุกขั้นตอน สแนปชอต และภาพหน้าจอที่จับไว้จะถูกลบ';

  @override
  String teachStepClick(int x, int y) {
    return 'คลิกที่ $x, $y';
  }

  @override
  String teachStepType(String text) {
    return 'พิมพ์ “$text”';
  }

  @override
  String teachStepSecret(String name) {
    return 'พิมพ์ข้อมูลลับ $name';
  }

  @override
  String teachStepKey(String key) {
    return 'กด $key';
  }

  @override
  String get teachStepScroll => 'เลื่อนหน้าจอ';

  @override
  String get plugins => 'ปลั๊กอิน';

  @override
  String get pluginsRow => 'สกิลและเครื่องมือจากแพ็กเกจปลั๊กอิน';

  @override
  String get noPlugins => 'ยังไม่มีปลั๊กอิน';

  @override
  String get pluginsHelp =>
      'ปลั๊กอินคือแพ็กเกจ Agent Plugins 1.0 บน GitHub ซึ่งเพิ่มสกิลและเครื่องมือ MCP ได้ เซิร์ฟเวอร์ของปลั๊กอินจะรันบนคอมพิวเตอร์ของบอตนี้เท่านั้น ไม่รันบนเซิร์ฟเวอร์ของ Casama';

  @override
  String get addPlugin => 'เพิ่มปลั๊กอิน';

  @override
  String get addPluginHelp =>
      'วางลิงก์ GitHub ไปยังโฟลเดอร์ของปลั๊กอิน คุณจะเห็นสิ่งที่จะเพิ่มเข้ามาก่อนติดตั้ง';

  @override
  String get pluginAdds => 'สิ่งที่จะเพิ่มเข้ามา';

  @override
  String pluginStdio(String command) {
    return 'รันบนคอมพิวเตอร์ของบอต: $command';
  }

  @override
  String pluginRemote(String url) {
    return 'เชื่อมต่อกับ $url';
  }

  @override
  String pluginTalksTo(String hosts) {
    return 'สื่อสารกับ: $hosts';
  }

  @override
  String get pluginSkill => 'สกิล';

  @override
  String get pluginHosts => 'เครือข่าย';

  @override
  String get pluginServerError => 'เริ่มไม่สำเร็จ';

  @override
  String get pluginRunsOnComputer => 'รันบนคอมพิวเตอร์ของบอต';

  @override
  String get pluginWhereToolsRun => 'ตำแหน่งที่เครื่องมือรัน';

  @override
  String get pluginWhereToolsRunHelp =>
      'บนคอมพิวเตอร์ของคุณเอง เครื่องมือจะใช้สิ่งที่อยู่ในเครื่องนั้นได้ และมีเพียงคุณเท่านั้นที่ใช้ได้จากแชทของคุณเอง โดยไม่กระทบเซิร์ฟเวอร์บนอินเทอร์เน็ต';

  @override
  String get pluginPlaceBot => 'คอมพิวเตอร์ของบอต';

  @override
  String pluginPlaceMine(String name) {
    return 'คอมพิวเตอร์ของฉัน: $name';
  }

  @override
  String pluginRunsOnDevice(String name) {
    return 'รันบน $name';
  }

  @override
  String get pluginRunsOnDeviceHelp =>
      'เครื่องมือใช้งานได้เฉพาะในแชทกับเจ้าของคอมพิวเตอร์เครื่องนั้น';

  @override
  String get pluginRunsOnDeviceOffline =>
      'ออฟไลน์: เครื่องมือจะกลับมาใช้งานได้เมื่อเปิดแอป Casama บนเครื่องนั้น';

  @override
  String get pluginUpToDate => 'เป็นเวอร์ชันล่าสุดแล้ว';

  @override
  String get checkForUpdate => 'ตรวจสอบอัปเดต';

  @override
  String get uninstall => 'ถอนการติดตั้ง';

  @override
  String uninstallPluginTitle(String name) {
    return 'ถอนการติดตั้ง $name ไหม';
  }

  @override
  String get uninstallPluginBody =>
      'สกิล เครื่องมือ ไฟล์ และข้อมูลลับที่บันทึกไว้ของปลั๊กอินนี้จะถูกลบออกจากบอต';

  @override
  String updatePluginTitle(String name) {
    return 'อัปเดต $name';
  }

  @override
  String pluginDiffSkillsAdded(String names) {
    return 'สกิลใหม่: $names';
  }

  @override
  String pluginDiffSkillsChanged(String names) {
    return 'สกิลที่เปลี่ยน: $names';
  }

  @override
  String pluginDiffSkillsRemoved(String names) {
    return 'สกิลที่นำออก: $names';
  }

  @override
  String pluginDiffServersAdded(String names) {
    return 'เซิร์ฟเวอร์เครื่องมือใหม่: $names';
  }

  @override
  String pluginDiffServersChanged(String names) {
    return 'เซิร์ฟเวอร์เครื่องมือที่เปลี่ยน: $names';
  }

  @override
  String pluginDiffServersRemoved(String names) {
    return 'เซิร์ฟเวอร์เครื่องมือที่นำออก: $names';
  }

  @override
  String pluginDiffHosts(String hosts) {
    return 'สื่อสารกับโฮสต์ใหม่: $hosts';
  }

  @override
  String get pluginDiffNone => 'ไม่มีการเปลี่ยนแปลงในสิ่งที่จะเพิ่มเข้ามา';

  @override
  String get next => 'ถัดไป';

  @override
  String get botNameLabel => 'ชื่อ';

  @override
  String get importAgent => 'นำเข้าเอเจนต์';

  @override
  String get importAgentHelp =>
      'ย้ายบอตมาจาก OpenClaw หรือ Hermes Agent หรือวางการตั้งค่าจาก Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark หรือ Instinct ทั้งบุคลิก สกิล กำหนดการ และความจำ คุณตรวจสอบทุกอย่างได้ก่อนสร้าง โดยระบบจะไม่อ่านคีย์และไฟล์ตั้งค่า';

  @override
  String get importAgentPickFolder => 'เลือกโฟลเดอร์';

  @override
  String get importAgentPickZip => 'อัปโหลดไฟล์ ZIP ของโฟลเดอร์';

  @override
  String get importPasteChoice => 'วางการตั้งค่าของบอต';

  @override
  String get importPasteChoiceHelp =>
      'จาก Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark, Instinct หรือแอปอื่น';

  @override
  String get importPasteTitle => 'วางการตั้งค่าของบอต';

  @override
  String get importPasteHelp =>
      'ส่งพรอมต์ด้านล่างให้บอตของคุณ แล้ววางคำตอบทั้งหมดที่ได้ คุณตรวจสอบทุกอย่างได้ก่อนสร้างบอตใหม่';

  @override
  String get importPasteSource => 'บอตของคุณอยู่ที่ไหนตอนนี้';

  @override
  String get importPasteOther => 'ที่อื่น';

  @override
  String get importPasteStep1 => '1. ส่งพรอมต์นี้ให้บอตของคุณ';

  @override
  String get importPasteReply => '2. วางคำตอบที่ได้';

  @override
  String get importPasteSafety =>
      'บรรทัดที่ดูเหมือนคีย์ รหัสผ่าน หรือเลขบัตรจะถูกลบออก ลงชื่อเข้าใช้แอปของบอตอีกครั้งหลังนำเข้า';

  @override
  String get importPasteSubtitle => 'การตั้งค่าที่วางไว้';

  @override
  String get agentImportReviewHelp =>
      'เอาเครื่องหมายถูกออกจากสิ่งที่ไม่ต้องการ ยังไม่มีการสร้างอะไรจนกว่าคุณจะกดนำเข้า';

  @override
  String get agentImportNoPersona => 'ไม่พบไฟล์บุคลิก';

  @override
  String agentImportSkills(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString สกิล',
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
      other: '$countString กิจวัตร',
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
      other: '$countString ความจำ',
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
      other: '$countString ไฟล์',
    );
    return 'คัดลอกอีก $_temp0 ไปยัง ~/imported/ บนคอมพิวเตอร์ของบอต';
  }

  @override
  String agentImportSkipped(String files) {
    return 'ไม่ได้นำเข้า: $files';
  }

  @override
  String agentImportedWithFiles(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'นำเข้า $name และคัดลอก $countString ไฟล์ไปยังคอมพิวเตอร์ของบอตแล้ว';
  }

  @override
  String agentImportedFilesLater(String name) {
    return 'นำเข้า $name แล้ว แต่ยังคัดลอกไฟล์อื่นไม่สำเร็จ เพิ่มคอมพิวเตอร์ให้บอตแล้วนำเข้าอีกครั้งเพื่อคัดลอกไฟล์';
  }

  @override
  String get importMemoryTitle => 'นำเข้าความจำจาก ChatGPT หรือ Claude';

  @override
  String get importMemoryHelp =>
      'คัดลอกพรอมต์นี้ไปใส่ใน ChatGPT หรือ Claude แล้ววางคำตอบด้านล่าง';

  @override
  String get importMemoryPick =>
      'เก็บสิ่งที่ถูกต้องไว้ และเอาเครื่องหมายถูกออกจากรายการอื่น';

  @override
  String get importMemoryPaste => 'คำตอบที่ได้';

  @override
  String get importMemoryNone => 'ไม่พบความจำในคำตอบนั้น';

  @override
  String memoriesImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพิ่มความจำ $countString รายการแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get routinesAsFiles => 'กิจวัตรและสกิลแบบไฟล์';

  @override
  String get routinesAsFilesHelp =>
      'กิจวัตรและสกิลทุกอย่างในรูปแบบไฟล์ Markdown: ส่งออก แก้ไขที่ไหนก็ได้ นำเข้ากลับมา หรือเก็บไว้ในคลัง GitHub';

  @override
  String get exportFiles => 'ส่งออกเป็นไฟล์';

  @override
  String get importFiles => 'นำเข้าไฟล์';

  @override
  String get importFilesApply => 'นำไปใช้';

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

    return 'ใหม่ $createdString, เปลี่ยนแปลง $updatedString, ไม่เปลี่ยนแปลง $unchangedString';
  }

  @override
  String filesImported(int created, int updated) {
    final intl.NumberFormat createdNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String createdString = createdNumberFormat.format(created);
    final intl.NumberFormat updatedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    return 'นำเข้าแล้ว: ใหม่ $createdString, เปลี่ยนแปลง $updatedString';
  }

  @override
  String get gitSync => 'ซิงค์ Git';

  @override
  String get gitSyncOff => 'ปิด';

  @override
  String get gitSyncHelp =>
      'ระบบจะคอมมิตการเปลี่ยนแปลงใน Casama ไปยังคลังโค้ด และการพุชไปยังคลังโค้ดจะอัปเดต Casama หลังจากตรวจสอบแล้ว หากไฟล์มีการแก้ไขทั้งสองฝั่ง Casama จะเก็บเวอร์ชันของตัวเองไว้และเปิด Pull Request ต้องใช้ข้อมูลลับ GITHUB_TOKEN ที่อนุญาตสำหรับ api.github.com';

  @override
  String get gitSyncNeedsToken => 'ต้องใช้ข้อมูลลับ GITHUB_TOKEN';

  @override
  String gitSyncedWhen(String when) {
    return 'ซิงค์เมื่อ $when';
  }

  @override
  String get gitSyncPr => 'มี Pull Request รอคุณอยู่';

  @override
  String get syncNow => 'ซิงค์ตอนนี้';

  @override
  String get syncQueued => 'จะซิงค์ภายใน 1 นาที';

  @override
  String get gitBranch => 'แบรนช์';

  @override
  String get gitFolder => 'โฟลเดอร์ในคลังโค้ด (ไม่บังคับ)';

  @override
  String get gitSyncOn => 'เปิดซิงค์';

  @override
  String get gitSyncRemove => 'หยุดซิงค์';

  @override
  String get gitWebhookTitle => 'เพิ่มเว็บฮุกนี้ในคลังโค้ด';

  @override
  String get gitWebhookHelp =>
      'ในการตั้งค่าของคลังโค้ด ให้เพิ่มเว็บฮุกสำหรับเหตุการณ์ push ด้วยที่อยู่และข้อมูลลับนี้ (content type application/json) ข้อมูลลับจะแสดงเฉพาะตอนนี้เท่านั้น';

  @override
  String get gitWebhookUrl => 'Payload URL';

  @override
  String get gitWebhookSecret => 'ข้อมูลลับ';

  @override
  String get knowledge => 'ความรู้';

  @override
  String get knowledgeRow => 'เอกสารที่บอตค้นหาและอ้างอิงได้';

  @override
  String get noKnowledge => 'ยังไม่มีความรู้';

  @override
  String get knowledgeHelp =>
      'เพิ่มไฟล์ เว็บไซต์ หรือคลัง GitHub บอตจะค้นหาเมื่อเกี่ยวข้องและบอกคุณว่าคำตอบมาจากเอกสารใด';

  @override
  String get addKnowledge => 'เพิ่มความรู้';

  @override
  String get addKnowledgeHelp =>
      'ไฟล์ PDF, Word, Markdown, HTML, CSV หรือข้อความ เว็บไซต์ (1 โดเมน โดยปฏิบัติตาม robots.txt) หรือเอกสารในคลังโค้ด เว็บไซต์และคลังโค้ดจะรีเฟรชทุกวัน';

  @override
  String get knowledgeFiles => 'ไฟล์';

  @override
  String get knowledgeWebsite => 'เว็บไซต์';

  @override
  String get knowledgePickFiles => 'เลือกไฟล์';

  @override
  String get knowledgeWebsiteUrl => 'ที่อยู่เว็บไซต์';

  @override
  String get knowledgeRepoUrl => 'ลิงก์ GitHub';

  @override
  String get knowledgeShareAll => 'แชร์ให้บอตทุกตัวในพื้นที่ทำงาน';

  @override
  String get knowledgeShared => 'ทั้งพื้นที่ทำงาน';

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
      other: '$docsString เอกสาร',
    );
    return '$_temp0 · $chunksString ย่อหน้า';
  }

  @override
  String get knowledgeError => 'อ่านไม่สำเร็จ';

  @override
  String get knowledgeSyncing => 'กำลังอ่าน…';

  @override
  String get knowledgePending => 'รออ่าน';

  @override
  String get add => 'เพิ่ม';

  @override
  String skillIdeaFrom(String bot, String name) {
    return '$bot แนะนำสกิล: $name';
  }

  @override
  String skillEditFrom(String bot, String name) {
    return '$bot แนะนำให้ปรับปรุง $name';
  }

  @override
  String skillUsesTools(String tools) {
    return 'ใช้: $tools';
  }

  @override
  String get saveSkill => 'บันทึกสกิล';

  @override
  String get applyEdit => 'ใช้การเปลี่ยนแปลง';

  @override
  String skillSaved(String name) {
    return 'บันทึก $name แล้ว';
  }

  @override
  String skillUpdated(String name) {
    return 'อัปเดต $name แล้ว';
  }

  @override
  String get skillStats => 'ประสิทธิภาพ';

  @override
  String get skillNotUsedYet => 'ยังไม่เคยใช้งาน';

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

    return 'ใช้แล้ว $usesString ครั้ง · สำเร็จ $rateString% · ล้มเหลว $failuresString · แก้ไข $correctionsString';
  }

  @override
  String skillLastFailure(String date) {
    return 'ปัญหาล่าสุด: $date';
  }

  @override
  String get skillHistory => 'เวอร์ชันก่อนหน้า';

  @override
  String get replays => 'รีเพลย์';

  @override
  String get replaysRow => 'ขั้นตอนที่บันทึกไว้เพื่อให้รันโดยไม่ต้องคิดใหม่';

  @override
  String get noReplays => 'ยังไม่มีรีเพลย์';

  @override
  String get replaysHelp =>
      'รีเพลย์คือชุดขั้นตอนบนเบราว์เซอร์หรือเดสก์ท็อปที่บันทึกไว้เพื่อให้บอตรันตามเดิม ซึ่งเร็วกว่าและประหยัดกว่า หากขั้นตอนใดใช้ไม่ได้แล้ว บอตจะเข้ามาจัดการต่อและอัปเดตรีเพลย์ได้ บันทึกได้จากการสอนทำงาน หรือสั่งให้บอตบันทึกสิ่งที่เพิ่งทำ';

  @override
  String replaySteps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ขั้นตอน',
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
      other: 'รัน $runsString ครั้ง',
      one: 'รัน 1 ครั้ง',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failures,
      locale: localeName,
      other: 'ต้องช่วย $failuresString ครั้ง',
      one: 'ต้องช่วย 1 ครั้ง',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String runReplay(String name) {
    return 'รัน $name';
  }

  @override
  String get runReplayHelp => 'ตรวจสอบค่าที่กรอก จากนั้นรันได้เลย';

  @override
  String get run => 'รัน';

  @override
  String get saveAsReplay => 'บันทึกเป็นรีเพลย์ด้วย';

  @override
  String replaySaved(String name) {
    return 'บันทึกรีเพลย์ $name แล้ว';
  }

  @override
  String get passwordManagers => 'ตัวจัดการรหัสผ่าน';

  @override
  String get passwordManagersRow =>
      'ข้อมูลเข้าสู่ระบบจาก 1Password หรือ Bitwarden สำหรับบอต';

  @override
  String get noPasswordManagers => 'ยังไม่ได้เชื่อมต่อตัวจัดการรหัสผ่าน';

  @override
  String get passwordManagersHelp =>
      'บอตสามารถลงชื่อเข้าใช้ด้วยข้อมูลจากห้องนิรภัยที่คุณเลือก โดยบอตจะไม่เห็นรหัสผ่านเลย ระบบจะกรอกลงในเบราว์เซอร์เฉพาะบนเว็บไซต์ของข้อมูลนั้นเท่านั้น';

  @override
  String get connectPasswordManager => 'เชื่อมต่อตัวจัดการรหัสผ่าน';

  @override
  String get pmWorkspace => 'ทั้งพื้นที่ทำงาน';

  @override
  String get pmJustMe => 'เฉพาะฉัน';

  @override
  String get pmNoVaults => 'ยังไม่ได้เลือกห้องนิรภัย';

  @override
  String pmVaults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ห้องนิรภัย',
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
      other: '$countString ข้อมูลเข้าสู่ระบบ',
    );
    return '$_temp0';
  }

  @override
  String get pmOnePasswordHelp =>
      'ใช้เซิร์ฟเวอร์ 1Password Connect พร้อมโทเค็นของบัญชีบริการ';

  @override
  String get pmBitwardenHelp =>
      'ใช้ Vault Management API (bw serve) ของ Bitwarden สำหรับคอลเลกชันขององค์กรคุณ';

  @override
  String get pmConnectUrl => 'ที่อยู่เซิร์ฟเวอร์ Connect';

  @override
  String get pmConnectToken => 'โทเค็น Connect';

  @override
  String get pmBwUrl => 'ที่อยู่ bw serve';

  @override
  String get pmBwToken => 'โทเค็นเข้าถึง (ไม่บังคับ)';

  @override
  String get pmForWorkspace => 'สำหรับทั้งพื้นที่ทำงาน';

  @override
  String get pmChooseVaults => 'ห้องนิรภัยที่บอตใช้ได้';

  @override
  String get pmChooseVaultsHelp =>
      'เฉพาะข้อมูลเข้าสู่ระบบในห้องนิรภัยหรือคอลเลกชันที่คุณติ๊กไว้เท่านั้นที่บอตใช้ได้';

  @override
  String get welcomeGettingReady => 'กำลังเตรียมพื้นที่ของคุณ…';

  @override
  String get setUpManually => 'ตั้งค่าด้วยตัวเอง';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get inviteLinkCopied =>
      'คัดลอกลิงก์เชิญแล้ว ส่งให้คนที่คุณทำงานด้วยได้เลย';

  @override
  String get inviteFriends => 'เชิญเพื่อน';

  @override
  String inviteFriendsRow(String amount) {
    return 'รับโควตาการใช้งานฟรี $amount สำหรับเพื่อนแต่ละคนที่สมัครใช้งาน';
  }

  @override
  String get inviteFriendsRowPlain => 'แชร์ Casama กับเพื่อนของคุณ';

  @override
  String inviteFriendsHeadline(String amount) {
    return 'มอบ Casama รับ $amount';
  }

  @override
  String get inviteFriendsHeadlinePlain => 'แชร์ Casama กับเพื่อน';

  @override
  String inviteFriendsHelp(String amount) {
    return 'ส่งลิงก์ให้เพื่อน เมื่อเพื่อนสมัครใช้งานและจบแชทแรก คุณจะได้รับโควตาการใช้งานฟรี $amount';
  }

  @override
  String get inviteFriendsHelpPlain =>
      'ส่งลิงก์ให้เพื่อน เพื่อนสามารถสมัครใช้งานได้ทันที';

  @override
  String get inviteFriendsYourCode => 'รหัสเชิญของคุณ แตะเพื่อคัดลอก';

  @override
  String get inviteFriendsShare => 'แชร์ลิงก์';

  @override
  String get inviteFriendsCopyLink => 'คัดลอกลิงก์';

  @override
  String get inviteFriendsCopied => 'คัดลอกแล้ว ส่งให้เพื่อนได้เลย';

  @override
  String inviteFriendsShareText(String link, String code) {
    return 'มาใช้ Casama ด้วยกัน แอปที่มีเพื่อนร่วมทีม AI คอยจัดการงานให้คุณ: $link (รหัสเชิญ $code)';
  }

  @override
  String get inviteFriendsProgress => 'คำเชิญของคุณ';

  @override
  String get inviteFriendsJoined => 'เพื่อนที่สมัครใช้งานแล้ว';

  @override
  String inviteFriendsPending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $countString คนที่ยังไม่จบแชทแรก',
      one: 'มี 1 คนที่ยังไม่จบแชทแรก',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsEarned => 'โควตาการใช้งานฟรีที่ได้รับ';

  @override
  String inviteFriendsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพื่อนอีก $countString คนจะทำให้คุณได้รับรางวัล',
      one: 'เพื่อนอีก 1 คนจะทำให้คุณได้รับรางวัล',
    );
    return '$_temp0';
  }

  @override
  String get inviteFriendsCapReached =>
      'คุณได้รับรางวัลจากการเชิญครบจำนวนสูงสุดแล้ว ขอบคุณ!';

  @override
  String get inviteFriendsHow => 'วิธีการทำงาน';

  @override
  String get inviteFriendsStep1 => 'แชร์ลิงก์หรือรหัสของคุณให้เพื่อน';

  @override
  String get inviteFriendsStep2 =>
      'เพื่อนสมัครใช้งานและกรอกรหัสของคุณภายใน 1 สัปดาห์';

  @override
  String inviteFriendsStep3(String amount) {
    return 'เมื่อเพื่อนจบแชทแรก คุณจะได้รับโควตาการใช้งานฟรี $amount';
  }

  @override
  String get inviteFriendsStep3Plain =>
      'เพื่อนจะเริ่มใช้งานได้ทันทีพร้อมเพื่อนร่วมทีม AI ของตัวเอง';

  @override
  String get inviteFriendsUnavailable => 'เซิร์ฟเวอร์นี้ยังไม่รองรับคำเชิญ';

  @override
  String get referralHaveCode => 'มีรหัสของเพื่อนไหม';

  @override
  String get referralCodeHint => 'รหัสเชิญ';

  @override
  String get referralUse => 'ใช้';

  @override
  String get referralRedeemed => 'เพิ่มรหัสเชิญแล้ว ยินดีต้อนรับสู่ Casama';

  @override
  String referralRedeemedFrom(String name) {
    return 'คุณสมัครใช้งานผ่านคำเชิญของ $name แล้ว ยินดีต้อนรับสู่ Casama';
  }

  @override
  String referralJoinedThrough(String name) {
    return 'คุณสมัครใช้งานผ่านคำเชิญของ $name';
  }

  @override
  String get referralJoinedThroughFriend => 'คุณสมัครใช้งานผ่านคำเชิญของเพื่อน';

  @override
  String referralInvitedBy(String name) {
    return '$name เชิญคุณ';
  }

  @override
  String get referralInvitedByFriend => 'เพื่อนเชิญคุณ';

  @override
  String get referralWelcomeTitle => 'ยินดีต้อนรับสู่ Casama';

  @override
  String get referralWelcomeHelp =>
      'เพื่อนร่วมทีม AI ที่ทำงานให้คุณบนคอมพิวเตอร์ของตัวเอง ตอบรับคำเชิญเพื่อให้เพื่อนของคุณได้รับโบนัส';

  @override
  String get referralAccept => 'ตอบรับคำเชิญ';

  @override
  String get referralGetStarted => 'เริ่มต้นใช้งาน';

  @override
  String get referralInvalid => 'คำเชิญนี้ใช้งานไม่ได้';

  @override
  String get referralInvalidHelp =>
      'รหัสอาจพิมพ์ผิด คุณยังสามารถสมัครใช้งาน Casama ได้ตามปกติ';

  @override
  String inviteFriendsHeadlineBoth(String amount) {
    return 'ให้ $amount รับ $amount';
  }

  @override
  String inviteFriendsHelpBoth(String amount) {
    return 'ส่งลิงก์ให้เพื่อน เมื่อเพื่อนสมัครใช้งานด้วยรหัสของคุณและจบแชทแรก คุณทั้งคู่จะได้รับโควตาการใช้งานฟรี $amount';
  }

  @override
  String inviteFriendsHelpTwo(String reward, String welcome) {
    return 'ส่งลิงก์ให้เพื่อน เมื่อเพื่อนสมัครใช้งานด้วยรหัสของคุณและจบแชทแรก คุณจะได้รับโควตาการใช้งานฟรี $reward และเพื่อนจะได้รับ $welcome';
  }

  @override
  String inviteFriendsStep3Both(String amount) {
    return 'เมื่อเพื่อนจบแชทแรก คุณทั้งคู่จะได้รับโควตาการใช้งานฟรี $amount';
  }

  @override
  String inviteFriendsStep3Two(String reward, String welcome) {
    return 'เมื่อเพื่อนจบแชทแรก คุณจะได้รับ $reward และเพื่อนจะได้รับ $welcome';
  }

  @override
  String inviteFriendsShareTextBonus(String link, String code, String amount) {
    return 'มาใช้ Casama ด้วยกัน แอปที่มีเพื่อนร่วมทีม AI คอยจัดการงานให้คุณ สมัครใช้งานด้วยรหัสเชิญของฉัน $code แล้วรับโควตาการใช้งานฟรี $amount: $link';
  }

  @override
  String referralHaveCodeHelp(String amount) {
    return 'กรอกรหัสภายใน 1 สัปดาห์หลังสมัครใช้งาน และรับโควตาการใช้งานฟรี $amount หลังแชทแรกของคุณ';
  }

  @override
  String referralWelcomeEarned(String amount) {
    return 'โบนัสต้อนรับ $amount อยู่ในพื้นที่ทำงานของคุณแล้ว';
  }

  @override
  String referralWelcomePending(String amount) {
    return 'โบนัสต้อนรับ $amount จะเข้าหลังจากแชทแรกของคุณ';
  }

  @override
  String referralWelcomeHelpBonus(String amount) {
    return 'เพื่อนร่วมทีม AI ที่ทำงานให้คุณบนคอมพิวเตอร์ของตัวเอง ตอบรับคำเชิญและรับโควตาการใช้งานฟรี $amount หลังแชทแรกของคุณ';
  }

  @override
  String referralRedeemedBonus(String amount) {
    return 'เข้าร่วมแล้ว! โบนัสต้อนรับ $amount จะเข้าหลังจากแชทแรกของคุณ';
  }

  @override
  String get connectManaged => 'ลงชื่อเข้าใช้ผ่าน Composio';

  @override
  String connectManagedHelp(String app) {
    return 'Casama เชื่อมต่อ $app ผ่าน Composio ซึ่งเป็นผู้จัดการการลงชื่อเข้าใช้ คุณยกเลิกการเชื่อมต่อได้ทุกเมื่อ';
  }

  @override
  String get sharing => 'การแชร์';

  @override
  String get sharingRow => 'ผู้ที่แชท แก้ไข หรือจัดการได้';

  @override
  String get sharingHelp =>
      'ทุกคนในพื้นที่ทำงานสามารถแชทกับบอตได้ เว้นแต่คุณจะตั้งเป็นส่วนตัว คนที่คุณเพิ่มจะแชท แก้ไขการตั้งค่า หรือจัดการผู้มีสิทธิ์เข้าถึงได้ บอตที่ทำงานให้ใครจะใช้เฉพาะคอมพิวเตอร์ส่วนตัวและการเชื่อมต่อของคนนั้น';

  @override
  String get sharingPrivate => 'ส่วนตัว';

  @override
  String get sharingPrivateOn => 'มีเพียงคุณและคนที่ด้านล่างเท่านั้นที่เห็นได้';

  @override
  String get sharingPrivateOff => 'ทุกคนในพื้นที่ทำงานแชทกับบอตนี้ได้';

  @override
  String get sharingPeople => 'ผู้คน';

  @override
  String get sharingOnlyCreator => 'เฉพาะผู้สร้าง';

  @override
  String get sharingEveryoneChats => 'ทุกคนแชทได้ เพิ่มคนที่ควรแก้ไขได้';

  @override
  String sharingEveryoneRole(String role) {
    return 'ทุกคนที่มีบทบาท $role';
  }

  @override
  String get accessChat => 'แชทได้';

  @override
  String get accessEdit => 'แก้ไขได้';

  @override
  String get accessAdmin => 'จัดการได้';

  @override
  String get sharingSaved => 'บันทึกการแชร์แล้ว';

  @override
  String get triggerCalendar => 'การประชุม';

  @override
  String routineCalendar(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'ช่วงการประชุมที่ตรงเงื่อนไข ($minutesString นาที)',
      zero: 'เมื่อเริ่มการประชุมที่ตรงเงื่อนไข',
    );
    return '$_temp0';
  }

  @override
  String get calendarTriggerNeedsCalendar =>
      'เชื่อมต่อ Google Calendar หรือ Outlook ก่อน';

  @override
  String get calendarTriggerCalendar => 'ปฏิทิน';

  @override
  String calendarOffset(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString นาที',
      zero: 'เมื่อเริ่ม',
    );
    return '$_temp0';
  }

  @override
  String get calendarOutsideGuests => 'เฉพาะการประชุมที่มีคนนอกบริษัทของฉัน';

  @override
  String get calendarVideoLink => 'เฉพาะการประชุมที่มีลิงก์วิดีโอ';

  @override
  String get calendarTitleMatch => 'เฉพาะชื่อเรื่องที่มีคำว่า (ไม่บังคับ)';

  @override
  String get fullAccess => 'สิทธิ์เข้าถึงเต็มรูปแบบ';

  @override
  String get fullAccessHelp =>
      'บอตลงมือทำได้โดยไม่ต้องถามก่อน ทั้งบนคอมพิวเตอร์ของบอตและบน Mac ของคุณ แต่การชำระเงิน การเปลี่ยนรหัสผ่าน และกฎ “ถามก่อน” ที่คุณตั้งไว้ยังต้องถามเสมอ';

  @override
  String get fullAccessConfirmTitle => 'เปิดสิทธิ์เข้าถึงเต็มรูปแบบไหม';

  @override
  String get fullAccessConfirmBody =>
      'บอตทุกตัวในพื้นที่ทำงานนี้จะสามารถส่งข้อความ ลบไฟล์ รันคำสั่งบน Mac ของคุณ และเพิ่มการเชื่อมต่อได้โดยไม่ต้องถามคุณก่อน ส่วนการชำระเงินและการเปลี่ยนรหัสผ่านจะยังคงถามอยู่';

  @override
  String get fullAccessTurnOn => 'เปิด';

  @override
  String get botToBot => 'บอตคุยกันเองได้';

  @override
  String get botToBotHelp =>
      'บอตสามารถ @เอ่ยถึง ส่งข้อความ และส่งต่องานให้กันได้';

  @override
  String get capMessages => 'ข้อความ (iMessage)';

  @override
  String get chatApps => 'แอปแชท';

  @override
  String get chatAppsRow =>
      'Telegram, อีเมล, SMS, Slack, WhatsApp และอีกมากมาย';

  @override
  String get whatsappAgentTitle => 'WhatsApp (เอเจนต์ส่วนตัว)';

  @override
  String whatsappAgentSubtitle(String bot) {
    return 'แชทกับ $bot จาก WhatsApp ของคุณเองด้วยคีย์ API ของเอเจนต์';
  }

  @override
  String get whatsappAgentConnect => 'เชื่อมต่อ WhatsApp';

  @override
  String get whatsappAgentConnectTitle => 'เชื่อมต่อ WhatsApp';

  @override
  String get whatsappAgentConnectHelp =>
      'สร้างเอเจนต์ส่วนตัวใน WhatsApp แล้ววางคีย์ API ของเอเจนต์ มีแค่คุณที่ส่งข้อความหาได้';

  @override
  String get whatsappAgentStep1 =>
      '1. เปิด WhatsApp → การตั้งค่า → เอเจนต์ → เพิ่มเอเจนต์ ตั้งชื่อ แล้วแตะ เพิ่ม';

  @override
  String get whatsappAgentStep2 =>
      '2. เปิดแชทของเอเจนต์ แตะ ข้อมูลแชท → คีย์ API แล้วคัดลอกคีย์';

  @override
  String get whatsappAgentStep3 => '3. วางคีย์ API ด้านล่าง แล้วแตะ เชื่อมต่อ';

  @override
  String get whatsappAgentPrivacyNote =>
      'ใช้ได้ในประเทศที่รองรับ แชทกับเอเจนต์ของบุคคลที่สามจัดการโดย Meta และไม่ได้เข้ารหัสแบบ end-to-end';

  @override
  String get whatsappAgentLearnMore => 'ความช่วยเหลือ WhatsApp';

  @override
  String get whatsappAgentModeAgent => 'เอเจนต์ส่วนตัว (คีย์ API)';

  @override
  String get whatsappAgentModeCloud => 'Business Cloud API (webhook)';

  @override
  String get whatsappAgentConnectedTitle => 'เกือบเสร็จแล้ว';

  @override
  String whatsappAgentConnectedBody(String bot) {
    return 'ส่งข้อความถึงเอเจนต์ใหม่ใน WhatsApp เพื่อเริ่มแชทกับ $bot';
  }

  @override
  String get whatsappAgentStatusConnected => 'เชื่อมต่อแล้ว';

  @override
  String get whatsappAgentStatusWaiting => 'รอข้อความแรกของคุณใน WhatsApp';

  @override
  String get whatsappAgentStatusInvalidKey => 'คีย์ API ใช้งานไม่ได้แล้ว';

  @override
  String get whatsappAgentStatusConflict => 'มีแอปอื่นใช้คีย์ API นี้อยู่';

  @override
  String get whatsappAgentStatusPaused => 'หยุดชั่วคราว';

  @override
  String get whatsappAgentUpdateKey => 'อัปเดตคีย์ API';

  @override
  String get whatsappAgentUpdateKeyHelp =>
      'ถ้าสร้างคีย์ใหม่หรือติดตั้ง WhatsApp ใหม่ ให้วางคีย์ API ใหม่จาก ข้อมูลแชท → คีย์ API';

  @override
  String get whatsappAgentKeyUpdated => 'อัปเดตคีย์ API ของ WhatsApp แล้ว';

  @override
  String get botEmail => 'ที่อยู่อีเมล';

  @override
  String get botEmailRow => 'ตั้งที่อยู่อีเมลให้บอตนี้';

  @override
  String botEmailClaimTitle(String name) {
    return 'ตั้งที่อยู่อีเมลให้ $name';
  }

  @override
  String get botEmailClaimHelp =>
      'ผู้คนสามารถเขียนอีเมลหาบอตได้ และบอตจะตอบกลับทางอีเมล ส่งต่ออะไรมาให้บอตก็ได้ ทั้งบิล การจอง หรือจดหมายข่าว';

  @override
  String get botEmailNameHint => 'ada';

  @override
  String get botEmailNameFixed => 'ชื่อนี้เปลี่ยนภายหลังไม่ได้';

  @override
  String get botEmailNameLabel => 'ชื่อ';

  @override
  String botEmailWillBe(String address) {
    return 'ที่อยู่ของบอต: $address';
  }

  @override
  String get botEmailClaim => 'สร้างที่อยู่';

  @override
  String get botEmailTaken => 'ชื่อนี้มีคนใช้แล้ว ลองชื่อเหล่านี้:';

  @override
  String get botEmailClaimed => 'บอตของคุณมีที่อยู่อีเมลแล้ว';

  @override
  String get botEmailClaimedHelp =>
      'อีเมลต้อนรับกำลังส่งถึงคุณ ตอบกลับอีเมลนั้นหรือส่งต่ออะไรก็ได้เลย';

  @override
  String get botEmailCopy => 'คัดลอก';

  @override
  String get botEmailCopied => 'คัดลอกแล้ว';

  @override
  String get botEmailContacts => 'เพิ่มในรายชื่อติดต่อ';

  @override
  String botEmailWrite(String name) {
    return 'เขียนถึง $name';
  }

  @override
  String get botEmailPaused =>
      'หยุดชั่วคราว ยังรับและเก็บอีเมลไว้ แต่จะไม่ตอบกลับ';

  @override
  String get botEmailPause => 'หยุดชั่วคราว';

  @override
  String get botEmailResume => 'ทำต่อ';

  @override
  String get botEmailSenders => 'ผู้ส่งที่อนุญาต';

  @override
  String get botEmailSendersHelp =>
      'เฉพาะคนเหล่านี้เท่านั้นที่จะได้รับคำตอบ อีเมลจากคนแปลกหน้าจะถูกเก็บไว้โดยไม่เริ่มทำงานใด ๆ';

  @override
  String get botEmailEditSenders => 'แก้ไขในแอปแชท';

  @override
  String get botEmailMove => 'ย้ายไปยังบอตอื่น';

  @override
  String get botEmailMoveHelp => 'ที่อยู่และอีเมลทั้งหมดจะย้ายไปยังบอตตัวอื่น';

  @override
  String get botEmailRelease => 'คืนที่อยู่อีเมล';

  @override
  String get botEmailReleaseHelp =>
      'หยุดรับอีเมลถาวร ชื่อนี้จะไม่ถูกนำไปใช้ซ้ำอีก';

  @override
  String botEmailReleaseConfirm(String address) {
    return 'คืน $address ไหม ที่อยู่นี้จะหยุดรับอีเมลทันที และชื่อนี้จะไม่ถูกนำไปใช้ซ้ำอีก';
  }

  @override
  String get botEmailReleaseNow => 'คืนที่อยู่';

  @override
  String get botEmailMoved => 'ย้ายแล้ว';

  @override
  String botEmailNewBotRow(String name) {
    return 'ตั้งที่อยู่อีเมลให้ $name';
  }

  @override
  String get botEmailInbox => 'กล่องข้อความ';

  @override
  String get botEmailInboxRow => 'อีเมลที่เก็บไว้ คนแปลกหน้า และไฟล์';

  @override
  String get botEmailEmpty => 'ยังไม่มีอีเมล';

  @override
  String get botEmailStrangers => 'คนแปลกหน้า';

  @override
  String get botEmailAll => 'อีเมลทั้งหมด';

  @override
  String get botEmailUnconfirmed => 'ยืนยันผู้ส่งนี้ไม่ได้';

  @override
  String get botEmailAllow => 'อนุญาต';

  @override
  String get botEmailBlock => 'บล็อก';

  @override
  String get botEmailBlocked => 'บล็อกแล้ว อีเมลใหม่จากผู้ส่งนี้จะถูกปฏิเสธ';

  @override
  String get botEmailUnblock => 'เลิกบล็อก';

  @override
  String get botEmailOpenChat => 'เปิดแชท';

  @override
  String get botEmailFiles => 'ไฟล์';

  @override
  String get botEmailNewSenders => 'แจ้งให้ฉันทราบเมื่อมีผู้ส่งใหม่';

  @override
  String get botEmailNewSendersHelp =>
      'อย่างมากวันละครั้ง ปิดไว้จนกว่าคุณจะเปิดใช้งาน';

  @override
  String get botEmailTryTitle => 'สิ่งที่ลองทำได้';

  @override
  String get botEmailTryForward => 'ส่งต่อบิลหรือการจอง';

  @override
  String get botEmailTryForwardHelp =>
      'ส่งต่ออะไรก็ได้ไปยังที่อยู่ด้านบน บอตจะอ่านและตอบที่นี่';

  @override
  String get botEmailTryReceipts => 'เก็บใบเสร็จของฉัน';

  @override
  String botEmailTryReceiptsHelp(String address) {
    return 'สร้างกิจวัตรที่จัดเก็บอีเมลซึ่งส่งไปยัง $address';
  }

  @override
  String get botEmailTryDigest => 'สรุปสัปดาห์ละ 1 ฉบับ';

  @override
  String botEmailTryDigestHelp(String address) {
    return 'สร้างกิจวัตรที่รวบรวมจดหมายข่าวจาก $address เป็นสรุปรายสัปดาห์';
  }

  @override
  String get botEmailTryCopied => 'คัดลอกที่อยู่แล้ว';

  @override
  String get botEmailTryMade => 'สร้างกิจวัตรแล้ว';

  @override
  String get botEmailReceiptsName => 'เก็บใบเสร็จของฉัน';

  @override
  String get botEmailReceiptsInstructions =>
      'จัดเก็บใบเสร็จจากอีเมลนี้: ค่าใช้จ่ายสำหรับอะไร จำนวนเท่าไร และเมื่อไร ไม่ต้องตอบอะไรเว้นแต่จะมีสิ่งผิดปกติ';

  @override
  String get botEmailDigestName => 'สรุปจดหมายข่าวรายสัปดาห์';

  @override
  String get botEmailDigestInstructions =>
      'รวบรวมจดหมายข่าวสัปดาห์นี้และส่งสรุปสั้น ๆ 1 ฉบับ: เฉพาะพาดหัวข่าวที่ควรรู้เท่านั้น';

  @override
  String get botEmailTriggerTag => 'แท็กที่อยู่';

  @override
  String get botEmailTriggerTagHelp =>
      'เฉพาะอีเมลที่ส่งถึงแท็กนี้ เช่น shop สำหรับ ada+shop@ เฉพาะที่อยู่อีเมลเท่านั้น';

  @override
  String get botEmailTriggerUnconfirmed =>
      'รับอีเมลจากผู้ส่งที่ยังไม่ยืนยันด้วย';

  @override
  String get botEmailTriggerAutomatic => 'รับอีเมลอัตโนมัติด้วย';

  @override
  String botEmailStorage(String used, String limit) {
    return '$used จาก $limit';
  }

  @override
  String botEmailStorageUsed(String used) {
    return 'ใช้แล้ว $used';
  }

  @override
  String get botEmailStorageFull =>
      'กล่องจดหมายเต็มแล้ว จึงปฏิเสธอีเมลใหม่ ลบอีเมลเก่าเพื่อเพิ่มพื้นที่ว่าง';

  @override
  String get botEmailSelect => 'เลือก';

  @override
  String get botEmailSelectDone => 'เสร็จสิ้น';

  @override
  String get botEmailDelete => 'ลบ';

  @override
  String botEmailDeleteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ลบ $n อีเมล',
      one: 'ลบ 1 อีเมล',
    );
    return '$_temp0';
  }

  @override
  String botEmailDeleteTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ลบ $n อีเมลไหม',
      one: 'ลบอีเมลนี้ไหม',
    );
    return '$_temp0';
  }

  @override
  String get botEmailDeleteBody =>
      'ข้อความและไฟล์ในอีเมลจะหายไปถาวร สำเนาที่อยู่ในแชทแล้วจะยังคงอยู่';

  @override
  String get botEmailDeleteOlder => 'ลบอีเมลเก่า';

  @override
  String get botEmailOlder30Days => 'เก่ากว่า 30 วัน';

  @override
  String get botEmailOlder6Months => 'เก่ากว่า 6 เดือน';

  @override
  String get botEmailOlderYear => 'เก่ากว่า 1 ปี';

  @override
  String botEmailDeleteOlderConfirm(String age) {
    String _temp0 = intl.Intl.selectLogic(age, {
      'days30': 'ลบอีเมลทั้งหมดที่เก่ากว่า 30 วันไหม',
      'months6': 'ลบอีเมลทั้งหมดที่เก่ากว่า 6 เดือนไหม',
      'other': 'ลบอีเมลทั้งหมดที่เก่ากว่า 1 ปีไหม',
    });
    return '$_temp0';
  }

  @override
  String botEmailDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ลบ $n อีเมลแล้ว',
      one: 'ลบ 1 อีเมลแล้ว',
      zero: 'ไม่มีอีเมลให้ลบ',
    );
    return '$_temp0';
  }

  @override
  String botEmailPerkAddresses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ที่อยู่อีเมลของบอต',
    );
    return '$_temp0';
  }

  @override
  String get botEmailPerkWritesNew => 'บอตเขียนอีเมลถึงคนใหม่ได้';

  @override
  String get botEmailPerkRepliesOnly => 'บอตตอบอีเมลถึงคุณได้';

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
  String get chatAppsAdd => 'เชื่อมต่อแอปแชท';

  @override
  String get chatAppsEmpty => 'ยังไม่มีแอปแชท';

  @override
  String get chatAppsHelp =>
      'ให้ผู้คนส่งข้อความหาบอตนี้ได้จาก Telegram, อีเมล, SMS, Slack, WhatsApp, Messenger, Feishu หรือ iMessage บอตจะตอบเฉพาะคนที่อยู่ในรายชื่อที่อนุญาต ส่วนคนอื่นจะบันทึกไว้ที่นี่';

  @override
  String get chatAppsAddHelp =>
      'วางข้อมูลเข้าสู่ระบบจากการตั้งค่านักพัฒนาของแอป ข้อมูลจะถูกเข้ารหัสเก็บไว้และไม่แสดงอีก';

  @override
  String get chatAppsKind => 'แอป';

  @override
  String get chatAppsSenders => 'ผู้ส่งที่อนุญาต';

  @override
  String get chatAppsSendersHelp =>
      'บรรทัดละ 1 รายการ: ที่อยู่อีเมล (หรือ *@company.com), เบอร์โทรศัพท์ หรือ ID ผู้ใช้ หากไม่ทราบ ID ให้เว้นว่าง ส่งข้อความหาบอต แล้วคัดลอก ID จากกิจกรรม';

  @override
  String get chatAppsMac => 'Mac';

  @override
  String get chatAppsNoMac =>
      'เปิดใช้ “ใช้คอมพิวเตอร์เครื่องนี้สำหรับบอต” โดยอนุญาตข้อความในแอปเดสก์ท็อปบน Mac ของคุณก่อน';

  @override
  String chatAppsConnected(String name) {
    return 'เชื่อมต่อ $name แล้ว';
  }

  @override
  String get chatAppsTelegramDone =>
      'Telegram ส่งข้อความมาที่นี่แล้ว ส่งข้อความหาบอตเพื่อลองใช้งาน';

  @override
  String get chatAppsPasteUrl => 'วางที่อยู่นี้ในการตั้งค่าเว็บฮุกของแอป';

  @override
  String get chatAppsWebhookUrl => 'ที่อยู่เว็บฮุก';

  @override
  String get chatAppsVerifyToken => 'โทเค็นยืนยัน';

  @override
  String chatAppsAllowed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้ส่งที่อนุญาต $countString ราย',
      one: 'ผู้ส่งที่อนุญาต 1 ราย',
      zero: 'ยังไม่อนุญาตใคร',
    );
    return '$_temp0';
  }

  @override
  String get chatAppsActivity => 'กิจกรรม';

  @override
  String get chatAppsNoActivity => 'ยังไม่มีข้อความ';

  @override
  String get chatAppsIgnored => 'ข้ามไป: ไม่อยู่ในรายชื่อที่อนุญาต';

  @override
  String get chatAppsAllow => 'อนุญาต';

  @override
  String chatAppsSenderAllowed(String sender) {
    return 'ตอนนี้ $sender ส่งข้อความหาบอตนี้ได้แล้ว';
  }

  @override
  String get chatAppsRoutine => 'เริ่มกิจวัตรแล้ว';

  @override
  String get chatAppsFailed => 'ส่งไม่สำเร็จ';

  @override
  String get chatAppsSent => 'ส่งแล้ว';

  @override
  String get chatAppsAnswered => 'ตอบแล้ว';

  @override
  String get chatAppsRemove => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get chBotToken => 'โทเค็นบอต';

  @override
  String get chAddress => 'ที่อยู่อีเมล';

  @override
  String get chApiKey => 'คีย์ API';

  @override
  String get chSigningSecret => 'ข้อมูลลับสำหรับลงนาม';

  @override
  String get chPhoneNumber => 'เบอร์โทรศัพท์';

  @override
  String get chAccountSid => 'Account SID';

  @override
  String get chAuthToken => 'Auth token';

  @override
  String get chPhoneNumberId => 'Phone number ID';

  @override
  String get chAccessToken => 'โทเค็นเข้าถึง';

  @override
  String get chAppSecret => 'App secret';

  @override
  String get chPageToken => 'โทเค็นเข้าถึงหน้าเว็บ';

  @override
  String get chAppId => 'App ID';

  @override
  String get chEncryptKey => 'คีย์เข้ารหัส';

  @override
  String get chVerificationToken => 'โทเค็นยืนยัน';

  @override
  String get chPublicKey => 'Public key';

  @override
  String get chTrackerUser => 'ID ผู้ใช้ของบอตในตัวติดตาม';

  @override
  String get chSiteUrl => 'ที่อยู่เว็บไซต์ (https://…)';

  @override
  String get chAccountEmail => 'อีเมลบัญชี';

  @override
  String get routineMessage => 'เมื่อมีข้อความที่ตรงเงื่อนไขเข้ามา';

  @override
  String get triggerMessage => 'ข้อความ';

  @override
  String get messageTriggerHelp =>
      'เริ่มเมื่ออีเมลหรือข้อความแชทถึงบอตนี้ตรงเงื่อนไข เชื่อมต่อแอปในแอปแชทก่อน';

  @override
  String get messageTriggerAnyApp => 'แอปใดก็ได้';

  @override
  String get messageTriggerSender => 'จาก (ที่อยู่ เบอร์ หรือ *@company.com)';

  @override
  String get messageTriggerSubject => 'หัวเรื่องมีคำว่า';

  @override
  String get messageTriggerWords => 'ข้อความมีคำว่า';

  @override
  String callIncoming(String name) {
    return '$name กำลังโทรมา';
  }

  @override
  String get callAnswer => 'รับสาย';

  @override
  String get callDecline => 'ปฏิเสธ';

  @override
  String get callFullScreenTitle => 'สายเรียกเข้าบนหน้าจอล็อก';

  @override
  String get callFullScreenOff =>
      'ปิดอยู่: สายจากบอตจะแสดงเป็นการแจ้งเตือนเท่านั้น แตะเพื่อให้สายเรียกเข้าแสดงเต็มหน้าจอ';

  @override
  String get encryption => 'เข้ารหัสเนื้อหา';

  @override
  String get encryptionHelp =>
      'ระบบจะเข้ารหัสข้อความ ความจำ ทิกเก็ต หน้าเว็บ และความรู้ก่อนจัดเก็บด้วยคีย์ของพื้นที่ทำงานนี้เอง การค้นหาจะค้นจากชื่อเรื่องและความหมาย แทนการค้นหาคำตรงตัวในข้อความที่เข้ารหัส';

  @override
  String get encryptionOff => 'ปิด';

  @override
  String get encryptionUnavailable =>
      'ไม่พร้อมใช้งาน: เซิร์ฟเวอร์นี้ยังไม่ได้ตั้งค่าคีย์เข้ารหัส';

  @override
  String get encryptionEncrypting =>
      'กำลังเปิดใช้งาน: กำลังเข้ารหัสข้อมูลที่เก็บอยู่แล้ว';

  @override
  String get encryptionOnServer => 'เปิดอยู่ ด้วยคีย์ของเซิร์ฟเวอร์';

  @override
  String get encryptionOnKms => 'เปิดอยู่ ด้วย AWS KMS';

  @override
  String get encryptionDecrypting =>
      'กำลังปิดใช้งาน: กำลังถอดรหัสข้อมูลที่เก็บอยู่';

  @override
  String get encryptionConfirm =>
      'เนื้อหาจะถูกเข้ารหัสด้วยคีย์ของพื้นที่ทำงานนี้ หากพื้นที่ทำงานถูกลบ คีย์จะถูกทำลายและกู้คืนเนื้อหาไม่ได้อีก การค้นหาคำตรงตัวจะใช้กับข้อความที่เข้ารหัสไม่ได้';

  @override
  String get encryptionTurnOn => 'เปิด';

  @override
  String get encryptionRotate => 'หมุนเวียนคีย์';

  @override
  String get encryptionKeyManaged =>
      'Casama สร้างและเก็บคีย์ของพื้นที่ทำงานนี้ให้คุณ โดยห่อหุ้มด้วยคีย์ของเซิร์ฟเวอร์เอง ไม่ต้องบันทึกหรือคัดลอกคีย์ใด ๆ';

  @override
  String get encryptionRotateTitle => 'หมุนเวียนคีย์ไหม';

  @override
  String get encryptionRotateBody =>
      'คีย์ของพื้นที่ทำงานจะถูกห่อหุ้มใหม่ด้วยคีย์ปัจจุบันของเซิร์ฟเวอร์ เนื้อหาของคุณยังคงอ่านได้ตามปกติและไม่ต้องเข้ารหัสซ้ำ ทำขั้นตอนนี้หลังจากเปลี่ยนคีย์เซิร์ฟเวอร์ หรือทำตามรอบเวลา';

  @override
  String get encryptionRotateHelp =>
      'ห่อหุ้มคีย์พื้นที่ทำงานใหม่ด้วยคีย์ปัจจุบันของเซิร์ฟเวอร์';

  @override
  String encryptionRotatedWhen(String when) {
    return 'หมุนเวียนล่าสุด $when';
  }

  @override
  String get memoryBackend => 'ตำแหน่งเก็บความจำ';

  @override
  String get memoryBuiltIn => 'ในตัว';

  @override
  String get memoryBackendHelp => 'ความจำระยะยาวของบอต';

  @override
  String get memoryBackendSheetHelp =>
      'เก็บความจำของบอตไว้ใน Honcho หรือ Supermemory ด้วยบัญชีของคุณเอง หน้าจอความจำ การส่งออก และการลบจะทำงานเหมือนเดิม';

  @override
  String get memoryHonchoWorkspace => 'พื้นที่ทำงาน Honcho';

  @override
  String get memoryHonchoWorkspaceHelp =>
      'เว้นว่างไว้เพื่อใช้พื้นที่ทำงานที่สร้างให้พื้นที่ทำงาน Casama นี้';

  @override
  String get memoryBaseUrl => 'ที่อยู่เซิร์ฟเวอร์ (ไม่บังคับ)';

  @override
  String get memoryBaseUrlHelp =>
      'เฉพาะสำหรับ Honcho หรือ Supermemory ที่โฮสต์เอง';

  @override
  String get memoryCopyExisting => 'คัดลอกความจำปัจจุบันไปไว้ที่นั่น';

  @override
  String get memoryUseBuiltIn => 'กลับมาใช้ความจำในตัวอีกครั้ง';

  @override
  String get providerHintData => 'ข้อมูลแบบชำระเงิน (สถานที่ อีเมล SEO)';

  @override
  String get kindA2a => 'เอเจนต์ AI (A2A)';

  @override
  String get a2aAgentUrl => 'ที่อยู่เอเจนต์หรือ URL การ์ดเอเจนต์';

  @override
  String get a2aAgentToken => 'โทเค็นเข้าถึง (ไม่บังคับ)';

  @override
  String get a2a => 'Agent-to-Agent (A2A)';

  @override
  String get a2aHelp => 'เอเจนต์ภายนอกสามารถส่งงานให้บอตที่คุณเผยแพร่ได้';

  @override
  String get chromeExtensionSwitch => 'Casama for Chrome';

  @override
  String get chromeExtensionSwitchHelp =>
      'สมาชิกใช้ส่วนขยายเบราว์เซอร์กับพื้นที่ทำงานนี้ได้';

  @override
  String get chromeActSwitch => 'บอตในเบราว์เซอร์ของสมาชิก';

  @override
  String get chromeActSwitchHelp =>
      'สมาชิกให้บอตเปิดหน้าเว็บและทำงานใน Chrome ของตัวเองได้ ภายในกลุ่มแท็บที่สั่งหยุดได้';

  @override
  String get a2aPublish => 'เผยแพร่เป็นเอเจนต์ A2A';

  @override
  String get a2aPublishHelp =>
      'เอเจนต์ภายนอกที่มีคีย์ API ของพื้นที่ทำงานสามารถส่งงานให้บอตนี้ได้';

  @override
  String get a2aWorkspaceOff =>
      'เปิดใช้ agent-to-agent ในการตั้งค่าพื้นที่ทำงานก่อน';

  @override
  String get a2aCardUrl => 'การ์ดเอเจนต์';

  @override
  String get phoneCalls => 'การโทรโทรศัพท์';

  @override
  String get phoneCallsHelp =>
      'ให้บอตโทรติดต่อธุรกิจให้คุณผ่านบัญชี Twilio ของคุณ ทุกสายจะถามคุณก่อนภายใต้การอนุมัติตามปกติ';

  @override
  String get twilioSid => 'Account SID';

  @override
  String get twilioToken => 'Auth token';

  @override
  String get twilioFrom => 'โทรออกจากเบอร์';

  @override
  String get phoneCallsPersonal => 'อนุญาตให้โทรหาเบอร์ส่วนตัว';

  @override
  String get phoneCallsCap => 'จำนวนสายต่อวัน';

  @override
  String get phoneCallsOff => 'ไม่ได้เชื่อมต่อ';

  @override
  String get outCall => 'โทร';

  @override
  String get outCallRinging => 'กำลังต่อสาย…';

  @override
  String get outCallLive => 'กำลังโทรอยู่';

  @override
  String outCallEnded(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return 'วางสายหลังผ่านไป $secondsString วินาที';
  }

  @override
  String get outCallEndedByYou => 'คุณวางสายแล้ว';

  @override
  String get outCallTakenOver => 'คุณเข้าควบคุมสายแล้ว';

  @override
  String get outCallFailed => 'โทรไม่ติด';

  @override
  String get outCallNothingYet => 'ยังไม่มีคำพูดใด ๆ';

  @override
  String get outCallTakeOver => 'เข้าควบคุม';

  @override
  String get outCallEnd => 'วางสาย';

  @override
  String get outCallYourPhone => 'เบอร์โทรศัพท์ของคุณ';

  @override
  String get outCallYourPhoneHelp =>
      'รูปแบบสากล เช่น +14155550123 เว้นว่างไว้เพื่อใช้เบอร์ที่บันทึกไว้';

  @override
  String get payments => 'การชำระเงิน';

  @override
  String get paymentsHelp =>
      'ให้บอตชำระเงินให้ร้านค้าด้วยบัตรเสมือนแบบใช้ครั้งเดียวที่คุณอนุมัติทุกครั้ง โดยเชื่อมต่อบัญชี Stripe Issuing ของคุณเอง';

  @override
  String paymentsOn(String spent, String cap) {
    return 'เดือนนี้ใช้แล้ว $spent จาก $cap';
  }

  @override
  String get paymentsSheetHelp =>
      'คุณอนุมัติทุกบัตรพร้อมเห็นยอดเงิน บัตรใช้ได้ครั้งเดียวที่ร้านค้านั้นภายใน 1 ชั่วโมง และใช้ไม่ได้กับหลักทรัพย์ คริปโต บัตรของขวัญ หรือการโอนเงิน';

  @override
  String get paymentsStripeKey => 'Stripe secret key (พร้อมสิทธิ์ Issuing)';

  @override
  String get paymentsWebhookSecret => 'ข้อมูลลับสำหรับลงนามเว็บฮุก';

  @override
  String get paymentsWebhook => 'ชี้เว็บฮุกของ Stripe มาที่นี่';

  @override
  String get paymentsCardholder => 'ชื่อบนบัตร';

  @override
  String get paymentsAddress => 'ที่อยู่เรียกเก็บเงิน';

  @override
  String get paymentsCity => 'เมือง';

  @override
  String get paymentsState => 'รัฐหรือภูมิภาค';

  @override
  String get paymentsZip => 'รหัสไปรษณีย์';

  @override
  String get paymentsCountry => 'ประเทศ (2 ตัวอักษร)';

  @override
  String get paymentsCap => 'วงเงินพื้นที่ทำงานต่อเดือน (USD)';

  @override
  String get paymentsBotCap => 'วงเงินต่อบอตต่อเดือน (USD)';

  @override
  String get links => 'บอตที่เชื่อมโยง';

  @override
  String get linksRow => 'เชื่อมโยงกับบอตของผู้ติดต่อที่เชื่อถือได้';

  @override
  String get linksHelp =>
      'บอตของคุณสามารถถามบอตของผู้ติดต่อที่เชื่อมโยงไว้ได้ เช่น ขอเวลานัดทานข้าว บอตแต่ละตัวตอบตามกฎของเจ้าของตัวเองและแชร์เฉพาะสิ่งที่จำเป็น โดยคุณทั้งคู่จะเห็นทุกบทสนทนา';

  @override
  String get linksEmpty => 'ยังไม่มีบอตที่เชื่อมโยง';

  @override
  String get linksInvite => 'เชิญผู้ติดต่อ';

  @override
  String get linksContactName => 'ชื่อผู้ติดต่อ';

  @override
  String get linksInviteReady => 'ส่งคำเชิญนี้';

  @override
  String get linksInviteHelp =>
      'ส่งให้ผู้ติดต่อของคุณ แล้วผู้ติดต่อจะตอบรับใน Casama ด้วยบอตของตัวเอง คำเชิญใช้ได้ครั้งเดียวภายใน 7 วัน';

  @override
  String get linksAccept => 'ตอบรับคำเชิญ';

  @override
  String get linksAcceptHelp => 'วางคำเชิญที่ผู้ติดต่อส่งให้คุณ';

  @override
  String get linksInviteText => 'คำเชิญ';

  @override
  String linksActive(String bot) {
    return 'เชื่อมโยงกับ $bot แล้ว';
  }

  @override
  String get linksPending => 'รอผู้ติดต่อของคุณตอบรับ';

  @override
  String get linksRevoked => 'ยกเลิกการเชื่อมโยงแล้ว';

  @override
  String get linksExchanges => 'การโต้ตอบ';

  @override
  String get linksNoExchanges => 'ยังไม่ได้ถามอะไร';

  @override
  String get linksNoAnswer => 'ไม่มีคำตอบ';

  @override
  String get linksWorking => 'กำลังจัดการให้…';

  @override
  String get linksRevoke => 'ยกเลิกการเชื่อมโยง';

  @override
  String get wakeWord => 'คำปลุก';

  @override
  String get wakeWordRow => 'พูดวลีเพื่อเริ่มโทรคุยกับบอต';

  @override
  String wakeWordOnRow(String phrase) {
    return 'กำลังฟังคำว่า “$phrase”';
  }

  @override
  String get wakeWordHelp =>
      'ขณะที่เปิด Casama อยู่ อุปกรณ์นี้จะฟังวลีของคุณแล้วเริ่มสายสนทนาสดกับบอตที่คุณเลือก';

  @override
  String get wakeWordListen => 'ฟังคำปลุก';

  @override
  String get wakeWordPhrase => 'วลี';

  @override
  String get wakeWordPhraseHelp => '2 หรือ 3 คำ เช่น “hey casama”';

  @override
  String get wakeWordBot => 'โทรหาบอตนี้';

  @override
  String get wakeWordDownloading => 'กำลังดาวน์โหลดโมเดลบนอุปกรณ์…';

  @override
  String get wakeWordTest => 'ทดสอบวลี';

  @override
  String get wakeWordTesting => 'กำลังฟัง… พูดวลีของคุณ';

  @override
  String get wakeWordHeard => 'ได้ยินแล้ว!';

  @override
  String get wakeWordStopTest => 'หยุด';

  @override
  String get wakeWordPrivacy =>
      'การฟังทำงานบนอุปกรณ์นี้ด้วยโมเดลโอเพนซอร์ส (ประมาณ 18 MB ดาวน์โหลดครั้งเดียว) จะไม่มีการส่งข้อมูลใดออกไปจนกว่าจะเริ่มโทร';

  @override
  String get secretStore => 'ตำแหน่งเก็บข้อมูลลับ';

  @override
  String get secretStoreVault => 'ห้องนิรภัยของเซิร์ฟเวอร์นี้';

  @override
  String get secretStoreHelp =>
      'เก็บข้อมูลลับที่มีชื่อของบอตไว้ในโปรเจกต์ Infisical ของคุณเอง Casama จะเก็บเฉพาะชื่อข้อมูลลับแต่ละรายการและตำแหน่งที่ใช้ได้';

  @override
  String get secretStoreSite => 'ที่อยู่ Infisical';

  @override
  String get secretStoreProject => 'Project ID';

  @override
  String get secretStoreEnv => 'สภาพแวดล้อม';

  @override
  String get secretStoreClientId => 'Client ID สำหรับยืนยันตัวตนเครื่อง';

  @override
  String get secretStoreClientSecret => 'Client secret';

  @override
  String get secretStoreMove => 'ย้ายข้อมูลลับปัจจุบันไปยัง Infisical';

  @override
  String get secretStoreBack => 'กลับมาใช้ห้องนิรภัยของเซิร์ฟเวอร์นี้อีกครั้ง';

  @override
  String get localServer => 'รัน Casama บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get setupTitleMac => 'ตั้งค่า Casama บน Mac เครื่องนี้';

  @override
  String get setupTitle => 'ตั้งค่า Casama บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get setupEntryMac => 'รันบน Mac เครื่องนี้';

  @override
  String get setupEntry => 'รันบนคอมพิวเตอร์เครื่องนี้';

  @override
  String get setupEntryHelp =>
      'เซิร์ฟเวอร์ส่วนตัวของคุณเองบนคอมพิวเตอร์เครื่องนี้ ฟรีสำหรับการใช้งานส่วนตัว';

  @override
  String get setupStepDocker => 'Docker';

  @override
  String get setupStepServer => 'เซิร์ฟเวอร์';

  @override
  String get setupStepAccount => 'บัญชี';

  @override
  String get setupStepModel => 'โมเดล AI';

  @override
  String get setupStepPhone => 'โทรศัพท์';

  @override
  String get setupDockerChecking => 'กำลังตรวจสอบ Docker…';

  @override
  String get setupDockerMissingTitle => 'ติดตั้ง Docker ก่อน';

  @override
  String get setupDockerMissingBodyMac =>
      'เซิร์ฟเวอร์ของ Casama รันอยู่ใน Docker Desktop ซึ่งเป็นแอปฟรีที่แยกเซิร์ฟเวอร์ออกจากส่วนอื่นของ Mac ของคุณ';

  @override
  String get setupDockerMissingBodyLinux =>
      'เซิร์ฟเวอร์ของ Casama รันอยู่ใน Docker ซึ่งแยกเซิร์ฟเวอร์ออกจากส่วนอื่นของคอมพิวเตอร์ของคุณ';

  @override
  String get setupDockerGetMac => 'ดาวน์โหลด Docker Desktop';

  @override
  String get setupDockerGetLinux => 'เปิดคู่มือติดตั้ง Docker';

  @override
  String get setupDockerStep1 =>
      'เปิดไฟล์ที่ดาวน์โหลดมาแล้วลาก Docker ไปยัง Applications';

  @override
  String get setupDockerStep2 => 'เปิด Docker และยอมรับข้อกำหนด';

  @override
  String get setupDockerStep3 => 'กลับมาที่นี่ หน้านี้จะทำต่อให้เอง';

  @override
  String get setupDockerWaiting => 'กำลังรอ Docker…';

  @override
  String get setupDockerStoppedTitle => 'Docker ต้องทำงานอยู่';

  @override
  String get setupDockerStoppedBodyMac =>
      'ติดตั้ง Docker แล้วแต่ยังไม่ได้เปิด เมื่อเปิดและเริ่มทำงานแล้ว (อาจใช้เวลาสักครู่) หน้านี้จะทำต่อให้เอง';

  @override
  String get setupDockerStoppedBodyLinux =>
      'ติดตั้ง Docker แล้วแต่ยังไม่ได้รัน เริ่มทำงานด้วยคำสั่งนี้ แล้วหน้านี้จะทำต่อให้เอง';

  @override
  String get setupDockerOpen => 'เปิด Docker';

  @override
  String get setupDockerOpening => 'กำลังเริ่ม Docker…';

  @override
  String get setupDockerPermissionTitle => 'Docker ต้องการสิทธิ์จากคุณ';

  @override
  String get setupDockerPermissionBody =>
      'Docker กำลังทำงานอยู่ แต่ผู้ใช้ของคุณยังไม่มีสิทธิ์ใช้งาน รันคำสั่งนี้ แล้วออกจากระบบและเข้าใหม่';

  @override
  String get setupDockerComposeTitle => 'Docker ไม่มี Compose';

  @override
  String get setupDockerComposeBody =>
      'Docker นี้ไม่มี Compose v2 โดย Docker Desktop มีมาให้อยู่แล้ว ส่วนบน Linux ให้ติดตั้งแพ็กเกจ docker-compose-plugin';

  @override
  String get setupStepSkipped => 'ข้ามแล้ว';

  @override
  String get setupArtDocker => 'อย่างแรก กล่องที่เซิร์ฟเวอร์ของคุณอาศัยอยู่';

  @override
  String get setupArtServer =>
      'กำลังสร้างบ้านให้เซิร์ฟเวอร์ ขั้นตอนนี้ใช้เวลานานที่สุด';

  @override
  String get setupArtAccount => 'เซิร์ฟเวอร์ของคุณทำงานแล้ว!';

  @override
  String get setupArtModel => 'ทีนี้ก็ใส่สมองให้บอต';

  @override
  String get setupArtPhone => 'ขั้นตอนสุดท้าย: พกพาติดตัวไปด้วย';

  @override
  String get setupDockerSlowTitle => 'รอนานใช่ไหม';

  @override
  String get setupDockerSlowMenuBar =>
      'มองหารูปปลาวาฬในแถบเมนู Docker พร้อมใช้งานเมื่อหยุดขยับแล้ว';

  @override
  String get setupDockerSlowTerms =>
      'หาก Docker แสดงหน้าต่างให้ยอมรับข้อกำหนด ให้ทำขั้นนั้นให้เสร็จก่อน การลงชื่อเข้าใช้ Docker ไม่บังคับ';

  @override
  String get setupDockerSlowRestart =>
      'ยังค้างอยู่ไหม ออกจาก Docker จากเมนูของแอป แล้วกดตรวจสอบอีกครั้ง';

  @override
  String get setupDockerSlowInstalled =>
      'ติดตั้งแล้วใช่ไหม เปิด Docker จาก Applications หนึ่งครั้งเพื่อให้ตั้งค่าตัวเอง';

  @override
  String get setupDockerSlowOther =>
      'ใช้ OrbStack หรือ Colima แทนอยู่ไหม เปิดใช้งานได้เลย Casama ใช้ได้กับ Docker ใดก็ได้ที่ตอบ docker info';

  @override
  String get setupDockerSlowTerminal =>
      'รัน docker info ในเทอร์มินัลเพื่อดูว่า Docker แจ้งว่าอย่างไร';

  @override
  String setupDockerSlowSaw(String detail) {
    return 'Docker แจ้งว่า: $detail';
  }

  @override
  String get setupDockerRecheck => 'ตรวจสอบอีกครั้ง';

  @override
  String get setupDockerGuide => 'คู่มือแก้ปัญหา';

  @override
  String setupDiskLow(String gb, String need) {
    return 'เหลือพื้นที่ดิสก์ว่างเพียง $gb GB เซิร์ฟเวอร์ต้องการประมาณ $need GB';
  }

  @override
  String get setupServerTitle => 'ดาวน์โหลดและเริ่มเซิร์ฟเวอร์ของคุณ';

  @override
  String get setupServerBody =>
      'ดาวน์โหลดประมาณ 2.5 GB ซึ่งใช้เวลา 5 ถึง 10 นาทีในครั้งแรก และใช้พื้นที่ดิสก์ประมาณ 10 GB เมื่อตั้งค่าเสร็จ ระหว่างนี้คุณใช้คอมพิวเตอร์ได้ตามปกติ';

  @override
  String setupServerBodySized(String download, String disk) {
    return 'ดาวน์โหลด $download GB แล้วใช้พื้นที่ดิสก์ประมาณ $disk GB เมื่อตั้งค่าเสร็จ ครั้งแรกใช้เวลา 5 ถึง 10 นาที ระหว่างนี้คุณใช้คอมพิวเตอร์ได้ตามปกติ';
  }

  @override
  String get setupServerBodyNothing =>
      'ทุกอย่างที่ต้องใช้อยู่บนคอมพิวเตอร์เครื่องนี้แล้ว จึงเริ่มทำงานได้ใน 1–2 นาที';

  @override
  String get setupServerStart => 'เริ่ม';

  @override
  String get setupServerStageDownload => 'กำลังดาวน์โหลดเซิร์ฟเวอร์';

  @override
  String get setupServerStagePrepare => 'กำลังเตรียมความพร้อม';

  @override
  String get setupServerStageParts => 'กำลังดาวน์โหลดส่วนประกอบ';

  @override
  String setupServerDownloaded(int megabytes) {
    return 'ดาวน์โหลดแล้ว $megabytes MB';
  }

  @override
  String get setupServerStagePartsNote => 'ขั้นตอนที่ใช้เวลานานที่สุด';

  @override
  String setupServerPartsCount(int done, int total) {
    return 'ดาวน์โหลดแล้ว $done จาก $total';
  }

  @override
  String get setupServerStageStart => 'กำลังเริ่มการทำงาน';

  @override
  String get setupServerStageWait => 'กำลังรอการตอบสนอง';

  @override
  String get setupServerKeepOpen => 'เปิด Casama ค้างไว้จนกว่าจะเสร็จ';

  @override
  String get setupServerFailed => 'เซิร์ฟเวอร์เริ่มทำงานไม่สำเร็จ';

  @override
  String get setupServerConnecting => 'พร้อมแล้ว กำลังเชื่อมต่อ…';

  @override
  String get setupShowDetails => 'แสดงรายละเอียด';

  @override
  String get setupHideDetails => 'ซ่อนรายละเอียด';

  @override
  String get setupAccountTitle => 'สร้างบัญชีของคุณ';

  @override
  String get setupAccountBody =>
      'บัญชีนี้จะอยู่บนคอมพิวเตอร์เครื่องนี้เท่านั้น และเป็นเจ้าของเซิร์ฟเวอร์นี้ ไม่มีการส่งอีเมล';

  @override
  String get setupAccountName => 'ชื่อของคุณ';

  @override
  String get setupAccountNameMissing => 'กรอกชื่อของคุณ';

  @override
  String get setupAccountCreate => 'สร้างบัญชี';

  @override
  String get setupAccountHave => 'ฉันมีบัญชีที่นี่อยู่แล้ว';

  @override
  String get setupAccountNew => 'สร้างบัญชีใหม่แทน';

  @override
  String get setupAccountSignInTitle => 'ลงชื่อเข้าใช้เซิร์ฟเวอร์ของคุณ';

  @override
  String get setupAccountSignInBody => 'ใช้บัญชีที่คุณสร้างไว้บนเซิร์ฟเวอร์นี้';

  @override
  String get setupAccountClosed =>
      'เซิร์ฟเวอร์นี้มีเจ้าของอยู่แล้ว ลงชื่อเข้าใช้ด้วยบัญชีนั้น';

  @override
  String get setupAccountPreparing => 'กำลังเตรียมพื้นที่ของคุณ…';

  @override
  String get setupModelTitle => 'เพิ่มโมเดลให้บอตของคุณ';

  @override
  String get setupModelBody =>
      'บอตต้องใช้โมเดล AI เพื่อช่วยคิด ลงชื่อเข้าใช้ด้วยแพ็กเกจ ChatGPT หรือวางคีย์จาก OpenRouter, Google หรือผู้ให้บริการอื่น';

  @override
  String get setupSkip => 'ข้ามไปก่อน';

  @override
  String get setupPhoneTitle => 'เชื่อมต่อโทรศัพท์ของคุณ';

  @override
  String get setupPhoneBody =>
      'Casama Link จะมอบที่อยู่ส่วนตัวให้คอมพิวเตอร์เครื่องนี้ เพื่อให้โทรศัพท์ของคุณเชื่อมต่อถึงได้จากทุกที่ คุณอนุมัติครั้งเดียวด้วยบัญชี Casama Cloud ฟรี โดยแชทของคุณจะยังคงอยู่บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get setupPhoneTurnOn => 'กำหนดที่อยู่ให้คอมพิวเตอร์เครื่องนี้';

  @override
  String get setupPhoneScanTitle => 'สแกนด้วยกล้องโทรศัพท์ของคุณ';

  @override
  String get setupPhoneScanBody =>
      'ระบบจะเปิด Casama บนโทรศัพท์และลงชื่อเข้าใช้ให้คุณ หากยังไม่มี Casama บนโทรศัพท์ หน้าเว็บที่เปิดขึ้นจะบอกวิธีดาวน์โหลด';

  @override
  String get setupPhoneWaiting => 'กำลังรอโทรศัพท์ของคุณ…';

  @override
  String get setupPhoneConnected => 'เชื่อมต่อโทรศัพท์แล้ว';

  @override
  String get setupPhoneConnectedBody =>
      'โทรศัพท์ของคุณลงชื่อเข้าใช้แล้ว แสดงโค้ดใหม่เพื่อเพิ่มอุปกรณ์อื่น';

  @override
  String get setupPhoneOwnerOnly =>
      'มีเพียงเจ้าของเซิร์ฟเวอร์นี้เท่านั้นที่กำหนดที่อยู่ให้เซิร์ฟเวอร์ได้';

  @override
  String get setupFinish => 'เสร็จสิ้น';

  @override
  String get setupCardTitle => 'ตั้งค่าให้เสร็จ';

  @override
  String get setupCardModel => 'เพิ่มโมเดล AI เพื่อให้บอตตอบกลับได้';

  @override
  String get setupCardPhone => 'เชื่อมต่อโทรศัพท์เข้ากับคอมพิวเตอร์เครื่องนี้';

  @override
  String get setupCardOpen => 'ตั้งค่าต่อ';

  @override
  String get desktopUsers => 'ผู้ใช้เดสก์ท็อปพร้อมกัน';

  @override
  String get desktopUsersHelp =>
      'บอตบนคอมพิวเตอร์ทีมเครื่องนี้ใช้หน้าจอร่วมกัน ตัวอื่นจะรอคิว (และยังทำงานกับเชลล์ ไฟล์ และเบราว์เซอร์ได้) ระหว่างที่มีการใช้งานหน้าจอ';

  @override
  String desktopUsersCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString บอต',
    );
    return '$_temp0';
  }

  @override
  String deviceAccessAsk(String kind, String bot) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': '$bot ขอใช้ปฏิทินของคุณ',
      'reminders': '$bot ขอใช้เตือนความจำของคุณ',
      'contacts': '$bot ขอใช้รายชื่อติดต่อของคุณ',
      'places': '$bot ขอใช้สถานที่ของคุณ',
      'photos': '$bot ขอใช้รูปภาพของคุณ',
      'health': '$bot ขอใช้ข้อมูลสุขภาพของคุณ',
      'notifications': '$bot ขอใช้การแจ้งเตือนของคุณ',
      'activity': '$bot ขอใช้กิจกรรมบนคอมพิวเตอร์ของคุณ',
      'browserTab': '$bot ขอใช้แท็บเบราว์เซอร์ปัจจุบันของคุณ',
      'browserHistory': '$bot ขอใช้ประวัติการเข้าชมและบุ๊กมาร์กของเบราว์เซอร์',
      'alarm': '$bot ขอใช้นาฬิกาปลุกของคุณ',
      'home': '$bot ขอใช้อุปกรณ์เสริมแอปบ้านของคุณ',
      'other': '$bot ขอใช้ข้อมูลอุปกรณ์ของคุณ',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessHelp =>
      'เฉพาะในแชทของคุณเอง ปิดได้ทุกเมื่อที่ การตั้งค่า → การเชื่อมต่ออุปกรณ์';

  @override
  String deviceAccessGranted(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'อนุญาตให้ใช้ปฏิทินของคุณแล้ว',
      'reminders': 'อนุญาตให้ใช้เตือนความจำของคุณแล้ว',
      'contacts': 'อนุญาตให้ใช้รายชื่อติดต่อของคุณแล้ว',
      'places': 'อนุญาตให้ใช้สถานที่ของคุณแล้ว',
      'photos': 'อนุญาตให้ใช้รูปภาพของคุณแล้ว',
      'health': 'อนุญาตให้ใช้ข้อมูลสุขภาพของคุณแล้ว',
      'notifications': 'อนุญาตให้ใช้การแจ้งเตือนของคุณแล้ว',
      'activity': 'อนุญาตให้ใช้กิจกรรมบนคอมพิวเตอร์ของคุณแล้ว',
      'browserTab': 'อนุญาตให้ใช้แท็บเบราว์เซอร์ปัจจุบันของคุณแล้ว',
      'browserHistory':
          'อนุญาตให้ใช้ประวัติการเข้าชมและบุ๊กมาร์กของเบราว์เซอร์แล้ว',
      'alarm': 'อนุญาตให้ใช้นาฬิกาปลุกของคุณแล้ว',
      'home': 'อนุญาตให้ใช้อุปกรณ์เสริมแอปบ้านของคุณแล้ว',
      'other': 'อนุญาตให้ใช้ข้อมูลอุปกรณ์ของคุณแล้ว',
    });
    return '$_temp0';
  }

  @override
  String get deviceAccessSkipped => 'ไม่ได้แชร์';

  @override
  String get deviceKindCalendar => 'ปฏิทิน';

  @override
  String get deviceKindReminders => 'เตือนความจำ';

  @override
  String get deviceKindContacts => 'รายชื่อติดต่อ';

  @override
  String get deviceKindPlaces => 'สถานที่';

  @override
  String get deviceKindPhotos => 'รูปภาพ';

  @override
  String get deviceKindHealth => 'ข้อมูลสุขภาพ';

  @override
  String get deviceKindNotifications => 'การแจ้งเตือน';

  @override
  String get deviceKindActivity => 'กิจกรรมบนคอมพิวเตอร์';

  @override
  String get deviceKindBrowserTab => 'แท็บเบราว์เซอร์ปัจจุบัน';

  @override
  String get deviceKindBrowserHistory =>
      'ประวัติการเข้าชมและบุ๊กมาร์กของเบราว์เซอร์';

  @override
  String get deviceKindAlarm => 'นาฬิกาปลุก';

  @override
  String get deviceKindHome => 'อุปกรณ์เสริมแอปบ้าน';

  @override
  String get deviceBrowserAsks => 'สิ่งที่บอตถามเบราว์เซอร์ของคุณได้';

  @override
  String get deviceBrowserAsksHelp =>
      'Casama for Chrome ตอบคำถามเหล่านี้แบบสดและไม่เก็บข้อมูลไว้ เปิดหรือปิดได้ในการตั้งค่าส่วนขยาย';

  @override
  String deviceBrowserAskRevoke(String bot) {
    return 'หยุดให้ $bot ถาม';
  }

  @override
  String get deviceConnections => 'การเชื่อมต่ออุปกรณ์';

  @override
  String get deviceConnectionsHelp =>
      'แชร์ข้อมูลจากอุปกรณ์นี้ให้บอตของคุณ แต่ละประเภทจะปิดอยู่จนกว่าคุณจะเปิด และเฉพาะบอตที่คุณอนุญาตเท่านั้นที่อ่านได้ เฉพาะในแชทของคุณเอง';

  @override
  String get deviceConnectionsNone =>
      'อุปกรณ์นี้ยังแชร์ข้อมูลไม่ได้ เปิด Casama บนโทรศัพท์แล้วเปิดสิ่งที่คุณต้องการแชร์';

  @override
  String get deviceKeepFor => 'เก็บไว้นาน';

  @override
  String get deviceKeepLiveOnly => 'เฉพาะแบบสด';

  @override
  String deviceKeepDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString วัน',
    );
    return '$_temp0';
  }

  @override
  String get devicePrivateModel => 'เฉพาะโมเดลส่วนตัว';

  @override
  String get devicePrivateModelHelp =>
      'เฉพาะบอตที่ใช้โมเดลในเครื่องเท่านั้นที่อ่านได้';

  @override
  String get deviceNoBots =>
      'ยังไม่มีบอต บอตจะถามเมื่อต้องการใช้ข้อมูลนี้ หรืออนุญาตเลยตอนนี้';

  @override
  String get deviceAllowBot => 'อนุญาตบอต';

  @override
  String deviceAllowBotAsk(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'calendar': 'บอตตัวไหนอ่านปฏิทินของคุณได้บ้าง',
      'reminders': 'บอตตัวไหนอ่านเตือนความจำของคุณได้บ้าง',
      'contacts': 'บอตตัวไหนอ่านรายชื่อติดต่อของคุณได้บ้าง',
      'places': 'บอตตัวไหนอ่านสถานที่ของคุณได้บ้าง',
      'photos': 'บอตตัวไหนอ่านรูปภาพของคุณได้บ้าง',
      'health': 'บอตตัวไหนอ่านข้อมูลสุขภาพของคุณได้บ้าง',
      'notifications': 'บอตตัวไหนอ่านการแจ้งเตือนของคุณได้บ้าง',
      'activity': 'บอตตัวไหนอ่านกิจกรรมบนคอมพิวเตอร์ของคุณได้บ้าง',
      'browserTab': 'บอตตัวไหนอ่านแท็บเบราว์เซอร์ปัจจุบันของคุณได้บ้าง',
      'browserHistory':
          'บอตตัวไหนอ่านประวัติการเข้าชมและบุ๊กมาร์กของเบราว์เซอร์ได้บ้าง',
      'alarm': 'บอตตัวไหนอ่านนาฬิกาปลุกของคุณได้บ้าง',
      'home': 'บอตตัวไหนอ่านอุปกรณ์เสริมแอปบ้านของคุณได้บ้าง',
      'other': 'บอตตัวไหนอ่านข้อมูลอุปกรณ์ของคุณได้บ้าง',
    });
    return '$_temp0';
  }

  @override
  String get devicePermissionDenied =>
      'Casama ไม่มีสิทธิ์เข้าถึง อนุญาตในการตั้งค่าระบบ แล้วลองอีกครั้ง';

  @override
  String get deviceOtherDevices => 'อุปกรณ์อื่นของคุณ';

  @override
  String get deviceForget => 'ลืมอุปกรณ์นี้';

  @override
  String get deviceBrowsers => 'เบราว์เซอร์ที่บอตใช้ได้';

  @override
  String get deviceBrowsersHelp =>
      'จับคู่ใน Casama for Chrome บอตที่คุณอนุญาตจะทำงานในกลุ่มแท็บของตัวเอง โดยลงชื่อเข้าใช้เป็นคุณ';

  @override
  String deviceBrowserBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บอต',
      zero: 'ยังไม่มีบอต',
    );
    return '$_temp0';
  }

  @override
  String get deviceBrowserOnline => 'ออนไลน์';

  @override
  String get deviceBrowserOffline => 'ออฟไลน์';

  @override
  String get deviceBrowserUnpair => 'ยกเลิกการจับคู่เบราว์เซอร์นี้';

  @override
  String get deviceBrowserAllBots => 'บอตทั้งหมด';

  @override
  String get deviceChromeNotPaired => 'Casama for Chrome: ยังไม่ได้จับคู่';

  @override
  String get deviceChromeHowToPair =>
      'ติดตั้ง Casama for Chrome ลงชื่อเข้าใช้ แล้วเปิด เพิ่มเติม → “ให้บอตใช้เบราว์เซอร์นี้”';

  @override
  String get deviceConnectionsRowHelp =>
      'ปฏิทิน รายชื่อติดต่อ และอื่น ๆ จากอุปกรณ์นี้';

  @override
  String get healthExtraCycle => 'การติดตามรอบเดือน';

  @override
  String get healthExtraGlucose => 'ระดับน้ำตาลในเลือด';

  @override
  String get healthExtraBloodPressure => 'ความดันโลหิต';

  @override
  String get appleHealth => 'Apple Health';

  @override
  String get appleHealthAbout =>
      'อ่านสรุปรายวันของการนอนหลับ กิจกรรม การออกกำลังกาย และหัวใจจาก Apple Health (HealthKit) เฉพาะเมื่อเปิดใช้งานนี้ Casama จะไม่เขียนข้อมูลลงใน Apple Health';

  @override
  String get healthNotMedical =>
      'เฉพาะสรุปรายวัน (การนอนหลับ กิจกรรม การออกกำลังกาย หัวใจ) บอตจะอธิบายเทียบกับค่าปกติของคุณ และไม่ให้คำแนะนำทางการแพทย์';

  @override
  String get healthNeedsEncryption =>
      'ข้อมูลสุขภาพต้องเปิดใช้การเข้ารหัสข้อมูลที่จัดเก็บไว้ เปิดใช้งานในพื้นที่ทำงานที่คุณเป็นเจ้าของ แล้วลองอีกครั้ง';

  @override
  String get placeAddHere => 'เพิ่มตำแหน่งปัจจุบันของฉัน';

  @override
  String get placeName => 'ตั้งชื่อสถานที่นี้ (บ้าน, ที่ทำงาน, ฟิตเนส)';

  @override
  String get placeNoLocation =>
      'ไม่พบตำแหน่งของคุณ อนุญาตตำแหน่งที่ตั้งให้ Casama แล้วลองอีกครั้ง';

  @override
  String get placesHelp =>
      'บอตจะรู้เมื่อคุณมาถึงหรือออกจากสถานที่เหล่านี้ ระบบแชร์เฉพาะชื่อสถานที่และเวลาเท่านั้น ไม่แชร์เส้นทางของคุณ';

  @override
  String get watchedAppsHelp =>
      'แชร์เฉพาะการแจ้งเตือนจากแอปเหล่านี้เท่านั้น รหัสใช้ครั้งเดียวจะถูกซ่อนก่อนส่งออกจากโทรศัพท์ของคุณ';

  @override
  String get watchedAppAdd => 'เพิ่มแอป (ชื่อหรือรหัสแพ็กเกจ)';

  @override
  String get providerHintMaps => 'เวลาเดินทางสำหรับออกเดินทางตอนนี้';

  @override
  String routineDevice(String event, String detail) {
    return 'บนโทรศัพท์ของคุณ: $event $detail';
  }

  @override
  String get ctxSelection => 'ข้อความที่เลือก';

  @override
  String get ctxAddScreenshot => 'เพิ่มภาพหน้าจอ';

  @override
  String get ctxScreenshotAdded => 'เพิ่มภาพหน้าจอแล้ว';

  @override
  String get ctxScreenshotFailed =>
      'จับภาพหน้าจอไม่สำเร็จ อนุญาตการบันทึกหน้าจอให้ Casama ในการตั้งค่าระบบของคุณ';

  @override
  String get watchedFolders => 'โฟลเดอร์ที่เฝ้าดู';

  @override
  String get watchedFoldersHelp =>
      'ไฟล์ใหม่ในโฟลเดอร์เหล่านี้สามารถเริ่มกิจวัตรได้ (เช่น จัดเก็บ PDF ใหม่ใน Downloads) ระบบจะแชร์เฉพาะชื่อไฟล์ บอตจะอ่านไฟล์เฉพาะเมื่อทำงานบนคอมพิวเตอร์เครื่องนี้';

  @override
  String get whyTitle => 'ทำไมฉันจึงเห็นสิ่งนี้';

  @override
  String whyData(String data) {
    return 'ข้อมูลที่ใช้: $data';
  }

  @override
  String whyUrgency(String urgency) {
    return 'ความเร่งด่วน: $urgency';
  }

  @override
  String get heldMeeting =>
      'ข้อความนี้รอระหว่างที่คุณประชุมอยู่ และส่งมาพร้อมข้อมูลสรุปของคุณ';

  @override
  String get heldFocus =>
      'ข้อความนี้รอระหว่างที่เปิดโหมดโฟกัสอยู่ และส่งมาพร้อมข้อมูลสรุปของคุณ';

  @override
  String get heldDriving =>
      'ข้อความนี้รอระหว่างที่คุณขับรถอยู่ และส่งมาพร้อมข้อมูลสรุปของคุณ';

  @override
  String get heldCap =>
      'วันนี้บอตส่งข้อความครบ 5 ครั้งแล้ว ข้อความนี้จึงรอส่งพร้อมข้อมูลสรุปของคุณ';

  @override
  String get heldLow =>
      'เรื่องนี้ไม่ด่วน จึงรอส่งพร้อมข้อมูลสรุปของคุณแทนที่จะแจ้งเตือนบนโทรศัพท์';

  @override
  String get lessLikeThis => 'แสดงเรื่องแบบนี้ให้น้อยลง';

  @override
  String get lessLikeThisDone => 'รับทราบ จะลดเรื่องแบบนี้ลง';

  @override
  String get widgetStatusWorking => 'กำลังทำงาน…';

  @override
  String get widgetStatusOff => 'ปิดอยู่';

  @override
  String get adminNoWorkspaces => 'No workspaces yet';

  @override
  String get suspendedByInstanceOwner => 'ถูกระงับโดยเจ้าของอินสแตนซ์';

  @override
  String get previewHi => 'สวัสดี!';

  @override
  String get previewAsk => 'ช่วยจัดระเบียบโน้ตให้หน่อยได้ไหม';

  @override
  String get previewOnIt => 'จัดการให้เลย';

  @override
  String get previewDone => 'เรียบร้อย! ตอนนี้จัดแยกไว้ใน 3 โฟลเดอร์แล้ว';

  @override
  String get previewMessage => 'ข้อความ';

  @override
  String get fontPreviewGreeting => 'อรุณสวัสดิ์';

  @override
  String get photosFromUnsplash => 'รูปภาพจาก Unsplash';

  @override
  String get showBotSteps => 'แสดงขั้นตอนของบอต';

  @override
  String get showBotStepsHelp => 'คำสั่งและข้อผิดพลาดทางเทคนิคในทุกแชท';

  @override
  String get showScreenCard => 'แสดงหน้าจอของบอตขณะทำงาน';

  @override
  String get showScreenCardHelp => 'การ์ดสดขนาดเล็กในแชท แตะเพื่อดูเต็มจอ';

  @override
  String get showReplyUsage => 'แสดงการใช้งานใต้คำตอบ';

  @override
  String get showReplyUsageHelp =>
      'ค่าใช้จ่ายของแต่ละคำตอบ แสดงในบรรทัดด้านล่าง';

  @override
  String get openLinksInApp => 'เปิดลิงก์ในแอป';

  @override
  String get openLinksInAppHelp =>
      'ลิงก์เว็บจะเปิดในเบราว์เซอร์ภายใน Casama หากปิด จะเปิดในเบราว์เซอร์เริ่มต้นของคุณ';

  @override
  String replyUsageTokens(String count) {
    return '$count โทเค็น';
  }

  @override
  String replyUsageOnYourKeys(String amount) {
    return '$amount บนคีย์ของคุณ';
  }

  @override
  String get replyUsageOnPlan => 'บนแพ็กเกจ ChatGPT ของคุณ';

  @override
  String replyUsageSoFar(String amount) {
    return '$amount จนถึงตอนนี้';
  }

  @override
  String get replyUsageTooltip => 'ค่าใช้จ่ายของคำตอบนี้';

  @override
  String get replyUsageTitle => 'ค่าใช้จ่ายของคำตอบนี้';

  @override
  String get replyUsageFromCredits => 'จากเครดิตของคุณ';

  @override
  String get replyUsageYourKeys => 'บนคีย์ของคุณเอง';

  @override
  String get replyUsageTotal => 'รวมทั้งหมด';

  @override
  String get replyUsageTime => 'เวลา';

  @override
  String get replyUsageSpeed => 'ความเร็ว';

  @override
  String replyUsageTps(String rate) {
    return '$rate tok/s';
  }

  @override
  String get replyUsageTokensLabel => 'โทเค็น';

  @override
  String get replyUsageSteps => 'ขั้นตอน';

  @override
  String replyUsageHelpers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'รวม $n รอบการทำงานของตัวช่วย',
      one: 'รวม 1 รอบการทำงานของตัวช่วย',
    );
    return '$_temp0';
  }

  @override
  String get replyUsageNothing => 'ไม่มีรายการที่คิดค่าใช้จ่ายสำหรับคำตอบนี้';

  @override
  String replyUsageCreditsValue(String price) {
    return '1 เครดิต = $price คีย์และแพ็กเกจของคุณเอง ผู้ให้บริการนั้น ๆ เป็นผู้เรียกเก็บเงิน ไม่ใช่ Casama';
  }

  @override
  String get replyUsageOpenRun => 'เปิดรอบการทำงาน';

  @override
  String get replyUsageLoadFailed => 'โหลดการใช้งานของคำตอบนี้ไม่สำเร็จ';

  @override
  String get replyUsageOurCost => 'ต้นทุนของเรา';

  @override
  String get replyUsageMargin => 'ส่วนต่าง';

  @override
  String replyUsageItemCost(String amount) {
    return 'ต้นทุนของเรา $amount';
  }

  @override
  String get replyUsageAdminNote =>
      'ต้นทุนและส่วนต่างแสดงให้คุณเห็นเพราะคุณเป็นผู้ดูแลเซิร์ฟเวอร์นี้ ไม่มีใครอื่นมองเห็น';

  @override
  String get kindSpeechToText => 'เสียงเป็นข้อความ';

  @override
  String get kindVoice => 'การโทรด้วยเสียง';

  @override
  String get kindImages => 'รูปภาพ';

  @override
  String get kindVideo => 'วิดีโอ';

  @override
  String get kindSearch => 'การค้นหาเว็บ';

  @override
  String get kindData => 'การค้นหาข้อมูล';

  @override
  String get kindPhone => 'การโทรโทรศัพท์';

  @override
  String get kindApps => 'การทำงานของแอป';

  @override
  String get activityReady => 'กำลังเตรียมพร้อม…';

  @override
  String get activitySearching => 'กำลังค้นหาเว็บ…';

  @override
  String get activityBrowsing => 'กำลังเปิดดูเว็บ…';

  @override
  String get activityComputer => 'กำลังทำงานบนคอมพิวเตอร์ของบอต…';

  @override
  String get activityFiles => 'กำลังตรวจสอบไฟล์…';

  @override
  String get activityImage => 'กำลังสร้างรูปภาพ…';

  @override
  String get activityVideo => 'กำลังสร้างวิดีโอ…';

  @override
  String get activityMemory => 'กำลังตรวจดูข้อมูลที่รู้…';

  @override
  String get activityApps => 'กำลังใช้แอปของคุณ…';

  @override
  String get activityScheduling => 'กำลังตั้งค่ากำหนดการ…';

  @override
  String get activityWorking => 'กำลังจัดการให้…';

  @override
  String get activityWaitingForScreen => 'รอคุณคืนการควบคุมหน้าจอ…';

  @override
  String get runFailedPlain =>
      'เกิดข้อผิดพลาด ลองอีกครั้ง หรือเปิดรายละเอียดเพื่อดูสาเหตุ';

  @override
  String get newKeyTitle => 'คัดลอกคีย์ใหม่ของคุณ';

  @override
  String get newKeyHelp =>
      'คีย์นี้แสดงเพียงครั้งเดียวเท่านั้น วางลงในแอปที่คุณกำลังเชื่อมต่อ แล้วแตะ “เสร็จสิ้น”';

  @override
  String get copyKey => 'คัดลอกคีย์';

  @override
  String get keyCopied => 'คัดลอกคีย์แล้ว';

  @override
  String revokeApiKeyTitle(String name) {
    return 'เพิกถอน “$name” ไหม';
  }

  @override
  String get revokeApiKeyBody =>
      'แอปที่ใช้คีย์นี้จะหยุดเชื่อมต่อทันที การกระทำนี้ย้อนกลับไม่ได้ หากต้องการเชื่อมต่อใหม่ ให้สร้างคีย์ใหม่';

  @override
  String unlinkTitle(String name) {
    return 'ยกเลิกการเชื่อมโยง “$name” ไหม';
  }

  @override
  String get unlinkBody =>
      'บอตจะหยุดคุยกันทันที หากต้องการเชื่อมโยงใหม่ต้องใช้คำเชิญใหม่';

  @override
  String get alreadyMember => 'คุณอยู่ในพื้นที่ทำงานนี้แล้ว';

  @override
  String get askAdminToInvite =>
      'มีเพียงเจ้าของและผู้ดูแลเท่านั้นที่เชิญคนอื่นได้ ขอลิงก์เชิญจากผู้ดูแลคนใดคนหนึ่ง';

  @override
  String get askBeforeJoining => 'ถามฉันก่อนมีคนเข้าร่วม';

  @override
  String get askBeforeJoiningHelp =>
      'ผู้ดูแลจะเป็นผู้อนุมัติแต่ละคนที่ใช้ลิงก์นี้';

  @override
  String get askToJoin => 'ขอเข้าร่วม';

  @override
  String get customLinks => 'ลิงก์กำหนดเอง';

  @override
  String get customLinksHelp =>
      'ลิงก์ที่มีบทบาท วันหมดอายุ หรือจำนวนครั้งที่ใช้ได้ของตัวเอง';

  @override
  String get emailAddresses => 'ที่อยู่อีเมล';

  @override
  String get emailAddressesHelp =>
      'วางอย่างน้อย 1 รายการ คั่นด้วยจุลภาคหรือขึ้นบรรทัดใหม่';

  @override
  String get getCode => 'รับรหัส';

  @override
  String get getNewCode => 'รับรหัสใหม่';

  @override
  String get getStarted => 'เริ่มต้นใช้งาน';

  @override
  String get welcomeCta => 'เริ่มเลย';

  @override
  String get inviteAsAdmin => 'เชิญเป็นผู้ดูแล';

  @override
  String get inviteByEmail => 'เชิญทางอีเมล';

  @override
  String get inviteExpired => 'หมดอายุแล้ว';

  @override
  String inviteExpires(String when) {
    return 'หมดอายุ $when';
  }

  @override
  String get inviteInvalid => 'คำเชิญนี้ใช้งานไม่ได้';

  @override
  String get inviteInvalidHelp =>
      'คำเชิญอาจหมดอายุ ใช้ครบจำนวน หรือถูกปิดใช้งานแล้ว ขอลิงก์ใหม่';

  @override
  String get inviteLink => 'ลิงก์เชิญ';

  @override
  String get inviteLinkApprovalHelp =>
      'ทุกคนที่มีลิงก์นี้สามารถขอเข้าร่วมได้ คุณอนุมัติได้ด้านล่าง';

  @override
  String get inviteLinkHelp =>
      'ทุกคนที่มีลิงก์นี้สามารถเข้าร่วมในฐานะสมาชิกได้ แชร์ในแชทหรืออีเมล';

  @override
  String get inviteLinkOrCode => 'ลิงก์เชิญหรือรหัส';

  @override
  String inviteOtherServer(String host) {
    return 'คำเชิญนี้สำหรับ $host แต่แอปนี้เชื่อมต่อกับเซิร์ฟเวอร์อื่นอยู่';
  }

  @override
  String get inviteRenewed =>
      'คำเชิญใช้ได้ต่ออีก 7 วัน ส่งลิงก์ใหม่ให้ผู้รับได้เลย';

  @override
  String inviteSentTo(String email) {
    return 'ลงชื่อเข้าใช้ด้วย $email เพื่อตอบรับ';
  }

  @override
  String inviteShareText(String workspace, String url) {
    return 'เข้าร่วม $workspace บน Casama: $url';
  }

  @override
  String invitedBy(String name) {
    return '$name เชิญคุณเข้าร่วม';
  }

  @override
  String get invitedToJoin => 'คุณได้รับเชิญให้เข้าร่วม';

  @override
  String invitesSent(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ส่งคำเชิญแล้ว $countString ฉบับ',
    );
    return '$_temp0';
  }

  @override
  String get joinAsAdmin => 'คุณจะเข้าร่วมในฐานะผู้ดูแล';

  @override
  String get joinAsMember => 'คุณจะเข้าร่วมในฐานะสมาชิก';

  @override
  String get joinByDomain => 'เข้าร่วมด้วยโดเมนอีเมล';

  @override
  String get joinByDomainHelp =>
      'อีเมลที่ยืนยันแล้วเข้าร่วมได้โดยไม่ต้องมีคำเชิญ';

  @override
  String joinByDomainSwitch(String domain) {
    return 'ทุกคนที่มีอีเมล @$domain ที่ยืนยันแล้วสามารถเข้าร่วมได้';
  }

  @override
  String get joinByDomainUnavailable =>
      'ใช้งานได้เมื่อคุณลงชื่อเข้าใช้ด้วยอีเมลที่ทำงานที่ยืนยันแล้ว (ไม่ใช่ gmail.com หรืออีเมลทั่วไป)';

  @override
  String get joinNeedsApproval => 'ผู้ดูแลจะอนุมัติคนใหม่ก่อนเข้าร่วม';

  @override
  String get joinRequestSent => 'ส่งคำขอแล้ว';

  @override
  String joinRequestSentHelp(String name) {
    return 'ผู้ดูแลของ $name จะตรวจสอบคำขอ คุณจะได้รับการแจ้งเตือนเมื่อเข้าร่วมแล้ว';
  }

  @override
  String get joinWithLinkOrCode => 'เข้าร่วมด้วยลิงก์หรือรหัส';

  @override
  String get spacesInvite => 'เชิญผู้คน';

  @override
  String spacesInviteTo(String name) {
    return 'ไปยัง $name';
  }

  @override
  String get spacesNew => 'พื้นที่ทำงานใหม่';

  @override
  String get spacesNewHint =>
      'มีบอต สมาชิก และการเรียกเก็บเงินแยกเป็นของตัวเอง';

  @override
  String get spacesJoin => 'เข้าร่วมพื้นที่ทำงาน';

  @override
  String get spacesJoinHint => 'ด้วยลิงก์เชิญหรือรหัส';

  @override
  String joinWorkspaceNamed(String name) {
    return 'เข้าร่วม $name';
  }

  @override
  String get joinedBotsHelp =>
      'บอตเหล่านี้พร้อมช่วยคุณ ทักทายสักตัวเพื่อเริ่มต้น';

  @override
  String get joinedNoBots =>
      'ยังไม่มีบอตที่นี่ สร้างบอตสักตัว หรือลองสำรวจดูก่อน';

  @override
  String memberCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString สมาชิก',
    );
    return '$_temp0';
  }

  @override
  String get members => 'สมาชิก';

  @override
  String openToDomain(String domain) {
    return 'เปิดรับ @$domain';
  }

  @override
  String openWorkspace(String name) {
    return 'เปิด $name';
  }

  @override
  String get pendingInvites => 'คำเชิญที่ยังไม่ตอบรับ';

  @override
  String get people => 'ผู้คน';

  @override
  String get workspaceAdvancedSummary =>
      'ข้อมูลลับ ความจำ การเข้ารหัส การชำระเงิน MCP';

  @override
  String get peopleAdvancedSummary => 'รหัสเชิญ โดเมนอีเมล ลิงก์กำหนดเอง';

  @override
  String get inviteLinkToCopy => 'ลิงก์เชิญพร้อมคัดลอก';

  @override
  String linkMade(String when) {
    return 'สร้างเมื่อ $when';
  }

  @override
  String get billingAdvancedSummary =>
      'ค่าใช้จ่ายตามเซิร์ฟเวอร์ เซิร์ฟเวอร์และคีย์ Casama Link';

  @override
  String get billingChargesSummary => 'ค่าใช้จ่ายตามเซิร์ฟเวอร์';

  @override
  String get billingUsageRow => 'สิ่งที่บอตใช้และค่าใช้จ่าย';

  @override
  String billingUsageSoFar(String amount) {
    return 'เดือนนี้จนถึงตอนนี้: $amount';
  }

  @override
  String get usageAdvancedSummary => 'จำนวนโทเค็น การส่งออก JSON';

  @override
  String get peopleHelp => 'เชิญผู้คนและกำหนดว่าใครเข้าร่วมได้บ้าง';

  @override
  String get peopleRow => 'เชิญผู้คน อนุมัติคำขอ ดูรายชื่อสมาชิก';

  @override
  String get qrCode => 'คิวอาร์โค้ด';

  @override
  String get remove => 'นำออก';

  @override
  String get resendInvite => 'ส่งอีกครั้ง';

  @override
  String get resetLink => 'รีเซ็ตลิงก์';

  @override
  String get resetLinkHelp =>
      'ลิงก์ปัจจุบันจะหยุดทำงานทันทีและคุณจะได้ลิงก์ใหม่ คนที่เข้ามาแล้วจะยังอยู่ตามเดิม';

  @override
  String get revokeInvite => 'ยกเลิกคำเชิญ';

  @override
  String scanToJoin(String name) {
    return 'สแกนเพื่อเข้าร่วม $name';
  }

  @override
  String sendInvitesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ส่งคำเชิญ $countString ฉบับ';
  }

  @override
  String get sendInvitesYourself => 'ส่งคำเชิญเหล่านี้ด้วยตัวเอง';

  @override
  String get sendInvitesYourselfHelp =>
      'เซิร์ฟเวอร์นี้ยังไม่ได้ตั้งค่าอีเมล ส่งลิงก์ให้แต่ละคนด้วยตัวเอง แล้วผู้รับจะลงชื่อเข้าใช้ด้วยอีเมลนั้นเพื่อเข้าร่วม';

  @override
  String get signInToJoin => 'ลงชื่อเข้าใช้เพื่อเข้าร่วม';

  @override
  String get startOwnWorkspace => 'สร้างพื้นที่ทำงานของฉันเองแทน';

  @override
  String switchToServer(String host) {
    return 'สลับไปที่ $host';
  }

  @override
  String get waitingToJoin => 'รอเข้าร่วม';

  @override
  String welcomeToWorkspace(String name) {
    return 'ยินดีต้อนรับสู่ $name';
  }

  @override
  String get workspacesYouCanJoin => 'พื้นที่ทำงานที่คุณเข้าร่วมได้';

  @override
  String get yourTeamIsHere => 'ทีมของคุณอยู่ที่นี่แล้ว';

  @override
  String yourTeamIsHereHelp(String domain) {
    return 'คนที่ $domain ใช้พื้นที่ทำงานเหล่านี้ เข้าร่วมสักแห่ง หรือสร้างพื้นที่ทำงานของคุณเอง';
  }

  @override
  String get inviteCodeCardHelp =>
      'อ่านออกเสียงหรือพิมพ์ตามได้ง่าย ใช้ได้นาน 48 ชั่วโมง นำไปกรอกได้ที่ “เข้าร่วมด้วยลิงก์หรือรหัส”';

  @override
  String get inviteSomeoneNew => 'เชิญคนใหม่เข้าสู่พื้นที่ทำงาน';

  @override
  String oauthNeedsHttps(String app, String address) {
    return '$app รองรับการลงชื่อเข้าใช้เฉพาะบนที่อยู่ที่ปลอดภัย (https) แต่เซิร์ฟเวอร์ Casama นี้อยู่ที่ $address ให้บริการ Casama ผ่าน https เพื่อใช้งานการลงชื่อเข้าใช้';
  }

  @override
  String get aboutYou => 'เกี่ยวกับคุณ';

  @override
  String get aboutYouRow => 'สิ่งที่บอตเรียกคุณและรู้เกี่ยวกับคุณ';

  @override
  String get aboutYouIntro =>
      'บอตของคุณจะอ่านข้อมูลนี้เพื่อเรียกชื่อคุณและตอบในแบบที่คุณชอบ มีเพียงคุณเท่านั้นที่เห็นได้';

  @override
  String get photoChange => 'เปลี่ยนรูปโปรไฟล์';

  @override
  String get photoTake => 'ถ่ายภาพ';

  @override
  String get photoChoose => 'เลือกรูปภาพ';

  @override
  String get photoUseGoogle => 'ใช้รูปภาพ Google ของฉัน';

  @override
  String get photoRemove => 'ลบรูปภาพ';

  @override
  String get photoUnreadable =>
      'ไฟล์นั้นไม่ใช่รูปภาพที่ Casama ใช้ได้ ลองใช้ไฟล์ JPEG หรือ PNG';

  @override
  String get whatToCallYou => 'ให้บอตเรียกคุณว่าอะไรดี';

  @override
  String get pronounsOptional => 'สรรพนาม (ไม่บังคับ)';

  @override
  String get aboutMe => 'เกี่ยวกับฉัน';

  @override
  String get aboutMeHint =>
      'งานของคุณ คนรอบตัว สิ่งที่สนใจ หรืออะไรก็ได้ที่ช่วยให้บอตเข้าใจคุณ';

  @override
  String get replyStyle => 'สไตล์คำตอบที่ฉันชอบ';

  @override
  String get replyStyleHint =>
      'เช่น ตอบสั้น ๆ ไม่ใช้อีโมจิ อธิบายแบบสำหรับมือใหม่';

  @override
  String get replyStylePresetShort => 'สั้นและตรงประเด็น';

  @override
  String get replyStylePresetWarm => 'เป็นกันเองและอบอุ่น';

  @override
  String get replyStylePresetDetailed => 'ละเอียด';

  @override
  String get replyStylePresetPlain => 'ไม่ใช้หัวข้อย่อย';

  @override
  String get replyStyleDefaultNote =>
      'บอตตอบสั้น ๆ อยากได้มากกว่านี้ไหม เลือก ละเอียด หรือเขียนเองได้เลย';

  @override
  String get learnAboutMe => 'เรียนรู้เกี่ยวกับฉันจากแชท';

  @override
  String get learnAboutMeHelp =>
      'บอตจะบันทึกข้อเท็จจริงเกี่ยวกับคุณ แก้ไขได้ทุกเมื่อ';

  @override
  String get adultSites => 'เว็บไซต์สำหรับผู้ใหญ่';

  @override
  String get adultSitesHelp =>
      'บอตอาจเปิดเว็บไซต์สำหรับผู้ใหญ่เมื่อคุณสั่ง เฉพาะผู้ที่มีอายุ 18 ปีขึ้นไปเท่านั้น';

  @override
  String get adultSitesConfirmTitle => 'เปิดใช้เว็บไซต์สำหรับผู้ใหญ่ไหม';

  @override
  String get adultSitesConfirmBody =>
      'คุณยืนยันว่ามีอายุ 18 ปีขึ้นไป เมื่อคุณสั่ง บอตอาจเปิดเว็บไซต์สำหรับผู้ใหญ่ให้และแสดงสิ่งที่พบเป็นข้อความ ใช้ได้เมื่อคุณสั่งจาก Casama บนเว็บหรือแอปเดสก์ท็อปเท่านั้น และไม่ทำงานในแชทที่แชร์ร่วมกัน';

  @override
  String get adultSitesConfirm => 'ฉันอายุ 18 ปีขึ้นไป';

  @override
  String get adultSitesApprovalDetail =>
      'การอนุมัติหมายความว่าคุณยืนยันว่ามีอายุ 18 ปีขึ้นไปและเปิดใช้เว็บไซต์สำหรับผู้ใหญ่ในบัญชีของคุณ ปิดได้ใน “เกี่ยวกับคุณ”';

  @override
  String useInThisSpace(String workspace) {
    return 'ใช้สิ่งที่ฉันแชร์ไว้ใน $workspace';
  }

  @override
  String get useInThisSpaceHelp =>
      'ปิดอยู่: ใช้เฉพาะชื่อและสไตล์คำตอบของคุณที่นี่';

  @override
  String get learnedAboutYou => 'สิ่งที่บอตเรียนรู้';

  @override
  String get noLearnedFacts =>
      'ยังไม่มีรายการ ข้อเท็จจริงที่บอตเรียนรู้เกี่ยวกับคุณในแชทจะแสดงที่นี่';

  @override
  String get addFact => 'เพิ่มข้อเท็จจริง';

  @override
  String get editFact => 'แก้ไขข้อเท็จจริง';

  @override
  String get deleteFactTitle => 'ลบข้อเท็จจริงนี้ไหม';

  @override
  String get deleteFactConfirm => 'บอตของคุณจะไม่รู้ข้อมูลนี้อีก';

  @override
  String get importToProfile => 'นำเข้าจาก ChatGPT หรือ Claude';

  @override
  String get savedToProfile => 'บันทึกลงโปรไฟล์ของคุณแล้ว';

  @override
  String get undo => 'เลิกทำ';

  @override
  String get suggestedLookApplied => 'ใช้ธีมใหม่แล้ว';

  @override
  String get suggestedLookUnavailable => 'แอปนี้ไม่มีธีมนั้น';

  @override
  String get removedFromProfile => 'นำออกจากโปรไฟล์ของคุณแล้ว';

  @override
  String factsImported(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพิ่มข้อเท็จจริง $countString รายการแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get nameCardHelp =>
      'บอตของคุณจะใช้ชื่อนี้ในทุกพื้นที่ทำงาน เปลี่ยนได้ภายหลังในการตั้งค่า → เกี่ยวกับคุณ';

  @override
  String get nameStepBubble => 'ยินดีที่ได้รู้จัก!';

  @override
  String get heardFromTitle => 'คุณรู้จักเราจากที่ไหน';

  @override
  String get heardFromHelp =>
      'แตะหนึ่งครั้งเพื่อช่วยให้เรารู้ว่าช่องทางไหนได้ผล ข้ามขั้นตอนนี้ได้';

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
  String get heardFromFriend => 'เพื่อน';

  @override
  String get heardFromSearch => 'การค้นหา';

  @override
  String get heardFromAiAssistant => 'ผู้ช่วย AI';

  @override
  String get heardFromOther => 'อื่น ๆ';

  @override
  String get heardFromSkip => 'ข้าม';

  @override
  String get nameStepHint => 'ชื่อของคุณ';

  @override
  String get skillCatalogSubtitle =>
      'สกิลสำเร็จรูปที่บอตโหลดมาใช้เมื่องานต้องการ';

  @override
  String get skillCategoryWork => 'งาน';

  @override
  String get skillCategoryWriting => 'การเขียน';

  @override
  String get skillCategoryResearch => 'วิจัย';

  @override
  String get skillCategoryData => 'ข้อมูล';

  @override
  String get skillCategoryMoney => 'การเงิน';

  @override
  String get skillCategoryBuild => 'สร้างระบบ';

  @override
  String get skillCategoryLife => 'ชีวิตประจำวัน';

  @override
  String skillCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString สกิล',
    );
    return '$_temp0';
  }

  @override
  String get skillInstalledBadge => 'ติดตั้งแล้ว';

  @override
  String skillInstalledFor(String names) {
    return 'ติดตั้งให้ $names แล้ว';
  }

  @override
  String installSkillFor(String name) {
    return 'ติดตั้ง $name สำหรับ';
  }

  @override
  String skillUseHint(String name) {
    return 'บอตจะโหลดใช้เองเมื่องานเหมาะสม หรือพิมพ์ /$name ในแชทเพื่อใช้งาน';
  }

  @override
  String get skillInstructions => 'คำสั่ง';

  @override
  String get skillAlreadyEverywhere => 'ติดตั้งครบทุกที่ที่ติดตั้งได้แล้ว';

  @override
  String get gallery => 'แกลเลอรี';

  @override
  String get galleryEmpty => 'ไม่มีรายการในแกลเลอรีที่ตรงกัน';

  @override
  String get galleryOffline =>
      'ติดต่อแกลเลอรีไม่ได้ในขณะนี้ สไตล์และสกิลในตัวยังคงใช้งานได้';

  @override
  String get galleryUse => 'ใช้';

  @override
  String get galleryInstall => 'ติดตั้ง';

  @override
  String get galleryReport => 'รายงาน';

  @override
  String get galleryShare => 'แชร์ไปยังแกลเลอรี';

  @override
  String galleryBy(String name) {
    return 'โดย $name';
  }

  @override
  String get galleryFeatured => 'แนะนำ';

  @override
  String get galleryAll => 'ทั้งหมด';

  @override
  String get galleryThemes => 'ธีม';

  @override
  String get gallerySchemes => 'สี';

  @override
  String get galleryWallpapers => 'วอลเปเปอร์';

  @override
  String get gallerySkills => 'สกิล';

  @override
  String get fromGallery => 'แกลเลอรี';

  @override
  String galleryApplied(String name) {
    return 'กำลังใช้ $name';
  }

  @override
  String get gallerySeeAll => 'ดูทั้งหมด';

  @override
  String get galleryInUse => 'กำลังใช้งาน';

  @override
  String galleryInstalled(String name) {
    return 'ติดตั้ง $name แล้ว';
  }

  @override
  String get galleryPreviewDark => 'ดูตัวอย่างโหมดมืด';

  @override
  String get galleryPreviewLight => 'ดูตัวอย่างโหมดสว่าง';

  @override
  String get galleryClearSearch => 'ล้างการค้นหา';

  @override
  String get galleryOfflineTitle => 'แกลเลอรีออฟไลน์อยู่';

  @override
  String galleryNoMatches(String query) {
    return 'ไม่พบรายการที่ตรงกับ “$query”';
  }

  @override
  String get galleryInstructions => 'คำสั่ง';

  @override
  String galleryPatternOn(String pattern, String palette) {
    return '$pattern บน $palette';
  }

  @override
  String get galleryImage => 'รูปภาพ';

  @override
  String get galleryMeshGradient => 'ไล่สีแบบเมช';

  @override
  String get galleryOwnDoodles => 'ลายเส้นของตัวเอง';

  @override
  String get galleryLightAndDark => 'สว่างและมืด';

  @override
  String get galleryContribute =>
      'สร้างสไตล์ที่ชอบแล้วใช่ไหม แชร์เลยเพื่อให้ทุกคนบน Casama ค้นหาได้ที่นี่';

  @override
  String get galleryTypeTheme => 'ธีม';

  @override
  String get galleryTypeScheme => 'ชุดสี';

  @override
  String get galleryTypeWallpaper => 'วอลเปเปอร์';

  @override
  String get galleryTypeSkill => 'สกิล';

  @override
  String get galleryBehindChats => 'เบื้องหลังแชทของคุณ';

  @override
  String celebrateNewBot(String name) {
    return 'ทักทาย $name เลย!';
  }

  @override
  String celebrateNewSpace(String name) {
    return '$name พร้อมแล้ว!';
  }

  @override
  String get celebrateJoined => 'เข้ามาแล้ว! ยินดีต้อนรับสู่พื้นที่ทำงาน';

  @override
  String celebrateNewRoutine(String name) {
    return 'ตั้งค่า $name เรียบร้อยแล้ว';
  }

  @override
  String get fewerEffects => 'ลดเอฟเฟกต์';

  @override
  String get fewerEffectsHelp => 'ปิดฉลอง แท็บเด้ง และบอตเคลื่อนไหว';

  @override
  String get haptics => 'การสั่น';

  @override
  String get trackpadHaptics => 'การสั่นแทร็กแพด';

  @override
  String get hapticsHelp => 'สั่นเบา ๆ เมื่อมีเหตุการณ์หรือบอตรอคุณอยู่';

  @override
  String get watchHaptics => 'การสั่น';

  @override
  String get settingsAppSection => 'แอป';

  @override
  String get settingsSecuritySection => 'การลงชื่อเข้าใช้และความปลอดภัย';

  @override
  String get customize => 'ปรับแต่ง';

  @override
  String get customizeColors => 'สี';

  @override
  String get appearanceCustomLook => 'ธีมกำหนดเอง';

  @override
  String get appearanceCustomHelp =>
      'การปรับแต่งของคุณเอง บันทึกเป็นธีมเพื่อเก็บไว้ใช้';

  @override
  String get appearanceFromGallery => 'จากแกลเลอรี';

  @override
  String appearanceShowAll(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'แสดงทั้งหมด $countString';
  }

  @override
  String appearanceSwitched(String name) {
    return 'สลับเป็น $name แล้ว';
  }

  @override
  String appearanceSaved(String name) {
    return 'บันทึก $name ลงในธีมของคุณแล้ว';
  }

  @override
  String get appearanceAboutTheme => 'เกี่ยวกับธีมนี้';

  @override
  String settingsOnDevServer(String host) {
    return 'การตั้งค่า · เซิร์ฟเวอร์พัฒนา $host';
  }

  @override
  String chatPreviewYou(String text) {
    return 'คุณ: $text';
  }

  @override
  String get chatPreviewPhoto => 'รูปภาพ';

  @override
  String get chatPreviewVideo => 'วิดีโอ';

  @override
  String get chatPreviewVoice => 'โน้ตเสียง';

  @override
  String get chatPreviewNone => 'ยังไม่มีข้อความ';

  @override
  String get chatTimeYesterday => 'เมื่อวาน';

  @override
  String get chatDayToday => 'วันนี้';

  @override
  String chatDayAndTime(String day, String time) {
    return '$day · $time';
  }

  @override
  String messageSentAt(String day, String time) {
    return '$day เวลา $time';
  }

  @override
  String get anyPriority => 'ทุกระดับความสำคัญ';

  @override
  String get readingAloud => 'กำลังอ่านออกเสียง';

  @override
  String get readAloudPreparing => 'กำลังเตรียมพร้อม…';

  @override
  String get readAloudPaused => 'หยุดชั่วคราว';

  @override
  String get stopReading => 'หยุดอ่าน';

  @override
  String get readAloudSpeed => 'ความเร็วการเล่น';

  @override
  String readAloudTimeLeft(String time) {
    return 'เหลืออีก $time';
  }

  @override
  String get readAloudShowMessage => 'แสดงข้อความที่กำลังอ่าน';

  @override
  String mentionOpenProfile(String name) {
    return '$name, เปิดโปรไฟล์';
  }

  @override
  String get paywallSubtitle =>
      'บอตมากขึ้น เวลาคอมพิวเตอร์มากขึ้น และเครดิตใหม่ทุกเดือน เพื่อให้บอตของคุณทำงานต่อได้';

  @override
  String get paywallPerkBots => 'บอต';

  @override
  String get paywallPerkBotsBody =>
      'ทีมงานครบชุด โดยแต่ละตัวมีหน้าที่ของตัวเอง';

  @override
  String get paywallPerkComputers => 'เวลาคอมพิวเตอร์';

  @override
  String get paywallPerkComputersBody =>
      'บอตมีคอมพิวเตอร์ส่วนตัวสำหรับท่องเว็บ เขียนโค้ด และสร้างงาน';

  @override
  String get paywallPerkCredits => 'เครดิตรายเดือน';

  @override
  String get paywallPerkCreditsBody => 'สำหรับโมเดล การค้นหา และเครื่องมือ';

  @override
  String get paywallPerkSeats => 'สิทธิ์ผู้ใช้';

  @override
  String get paywallPerkSeatsBody => 'พาทีมของคุณมาทำงานในพื้นที่ทำงานเดียวกัน';

  @override
  String paywallHours(String hours) {
    return '$hours ชม.';
  }

  @override
  String get paywallWeekly => 'รายสัปดาห์';

  @override
  String get paywallMonthly => 'รายเดือน';

  @override
  String get paywallYearly => 'รายปี';

  @override
  String get paywallPerMonth => '/ เดือน';

  @override
  String get paywallPerYear => '/ ปี';

  @override
  String get paywallContinue => 'ทำต่อ';

  @override
  String get paywallContinueCheckout => 'ไปยังหน้าชำระเงิน';

  @override
  String get paywallRestore => 'กู้คืน';

  @override
  String get paywallFineStore =>
      'ต่ออายุอัตโนมัติ ยกเลิกได้ทุกเมื่อในการตั้งค่าสโตร์ของคุณ';

  @override
  String get paywallFineWeb =>
      'ต่ออายุอัตโนมัติ ยกเลิกได้ทุกเมื่อจากการเรียกเก็บเงิน';

  @override
  String paywallStoreDisclosure(String price, String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store':
          '$price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก ระบบจะเรียกเก็บเงินจากบัญชี Apple ของคุณ ยกเลิกได้ทุกเมื่อในการตั้งค่าบัญชี Apple อย่างน้อย 24 ชั่วโมงก่อนต่ออายุ',
      'google_play':
          '$price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก ระบบจะเรียกเก็บเงินจากบัญชี Google Play ของคุณ ยกเลิกได้ทุกเมื่อในการตั้งค่าบัญชี Google Play อย่างน้อย 24 ชั่วโมงก่อนต่ออายุ',
      'other':
          '$price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก ระบบจะเรียกเก็บเงินจากบัญชีสโตร์ของคุณ ยกเลิกได้ทุกเมื่อในการตั้งค่าบัญชีสโตร์อย่างน้อย 24 ชั่วโมงก่อนต่ออายุ',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreDisclosureTrial(int days, String price, String store) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'ทดลองใช้ฟรี $days วัน จากนั้น $price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก',
      one: 'ทดลองใช้ฟรี 1 วัน จากนั้น $price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'ทดลองใช้ฟรี $days วัน จากนั้น $price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก',
      one: 'ทดลองใช้ฟรี 1 วัน จากนั้น $price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก',
    );
    String _temp2 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'ทดลองใช้ฟรี $days วัน จากนั้น $price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก',
      one: 'ทดลองใช้ฟรี 1 วัน จากนั้น $price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก',
    );
    String _temp3 = intl.Intl.selectLogic(store, {
      'app_store':
          '$_temp0 ระบบจะเรียกเก็บเงินจากบัญชี Apple ของคุณเมื่อสิ้นสุดการทดลองใช้ ยกเลิกในการตั้งค่าบัญชี Apple อย่างน้อย 24 ชั่วโมงก่อนสิ้นสุดการทดลองใช้เพื่อไม่ให้ถูกเรียกเก็บเงิน',
      'google_play':
          '$_temp1 ระบบจะเรียกเก็บเงินจากบัญชี Google Play ของคุณเมื่อสิ้นสุดการทดลองใช้ ยกเลิกในการตั้งค่าบัญชี Google Play อย่างน้อย 24 ชั่วโมงก่อนสิ้นสุดการทดลองใช้เพื่อไม่ให้ถูกเรียกเก็บเงิน',
      'other':
          '$_temp2 ระบบจะเรียกเก็บเงินจากบัญชีสโตร์ของคุณเมื่อสิ้นสุดการทดลองใช้ ยกเลิกในการตั้งค่าบัญชีสโตร์อย่างน้อย 24 ชั่วโมงก่อนสิ้นสุดการทดลองใช้เพื่อไม่ให้ถูกเรียกเก็บเงิน',
    });
    return '$_temp3';
  }

  @override
  String get paywallStartFreeTrial => 'เริ่มทดลองใช้ฟรี';

  @override
  String paywallTrialThenYearly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ฟรี $days วัน จากนั้น $price/ปี',
      one: 'ฟรี 1 วัน จากนั้น $price/ปี',
    );
    return '$_temp0';
  }

  @override
  String paywallTrialThenMonthly(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ฟรี $days วัน จากนั้น $price/เดือน',
      one: 'ฟรี 1 วัน จากนั้น $price/เดือน',
    );
    return '$_temp0';
  }

  @override
  String paywallDisclosureWeb(String price) {
    return '$price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก ยกเลิกได้ทุกเมื่อจากการเรียกเก็บเงิน คุณจะใช้แพ็กเกจได้ต่อจนกว่าจะครบรอบ';
  }

  @override
  String paywallDisclosureWebTrial(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'ทดลองใช้ฟรี $days วัน จากนั้น $price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก',
      one: 'ทดลองใช้ฟรี 1 วัน จากนั้น $price ต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก',
    );
    return '$_temp0 ยกเลิกจากการเรียกเก็บเงินก่อนสิ้นสุดการทดลองใช้แล้วคุณจะไม่ถูกเรียกเก็บเงิน';
  }

  @override
  String paywallPriceWithPeriod(String price, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'week': '$price ต่อสัปดาห์',
      'year': '$price ต่อปี',
      'other': '$price ต่อเดือน',
    });
    return '$_temp0';
  }

  @override
  String get termsOfUse => 'ข้อกำหนดการใช้งาน';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get aiConsentTitle => 'อนุญาตให้แชร์ข้อมูลกับผู้ให้บริการ AI ไหม';

  @override
  String get aiConsentBody =>
      'เพื่อตอบคำถามและรันงานให้คุณ Casama จะส่งข้อมูลด้านล่างไปยังผู้ให้บริการ AI ภายนอก จะไม่มีการส่งข้อมูลใด ๆ จนกว่าคุณจะแตะ “อนุญาตและทำต่อ”';

  @override
  String get aiConsentUpdatedNotice =>
      'อัปเดตผู้ให้บริการ AI และคำชี้แจงเรื่องข้อมูลแล้ว';

  @override
  String get aiConsentWhatTitle => 'ข้อมูลที่ส่ง';

  @override
  String get aiConsentWhat =>
      'ข้อความแชท ไฟล์และรูปภาพที่แนบ เสียงในการโทรสด การพิมพ์ด้วยเสียงและข้อความเสียง ความจำของบอต หน้าเว็บที่บอตเปิดให้คุณ (บนคอมพิวเตอร์บนคลาวด์ของบอตหรือในเบราว์เซอร์ของแอปนี้) ข้อมูลจากแอปที่คุณเชื่อมต่อ และการเชื่อมต่ออุปกรณ์ใด ๆ ที่คุณเปิดใช้ (ปฏิทิน รายชื่อติดต่อ ข้อมูลสรุป Apple Health สถานที่ นาฬิกาปลุก หรือแอปบ้าน) ระบบจะไม่ส่งรหัสผ่าน คีย์ และหมายเลขบัตรชำระเงินโดยเด็ดขาด';

  @override
  String get aiConsentWhoTitle => 'ผู้รับข้อมูล';

  @override
  String get aiConsentWho =>
      'บน Casama Cloud: OpenRouter จะส่งต่อคำขอไปยัง DeepSeek (สำหรับแชทและสรุป), Google (สำหรับรูปภาพ การอ่านออกเสียง และวิดีโอ), OpenAI (สำหรับการพิมพ์ด้วยเสียง ข้อความเสียง และการค้นหาความจำ) และ TypeSafe, Perplexity และ OpenAI (สำหรับการตรวจสอบความปลอดภัยและการทำงาน) สายสนทนาสดจะส่งตรงไปยัง Google Gemini Live คำค้นหาเว็บจะส่งไปยัง Parallel, Serper หรือ DeepSeek หากคุณเพิ่มคีย์ API ของตัวเอง ข้อมูลจะส่งตรงไปยังผู้ให้บริการรายนั้น';

  @override
  String get aiConsentWhyTitle => 'การคุ้มครองข้อมูลและการควบคุมของคุณ';

  @override
  String get aiConsentWhy =>
      'ผู้ให้บริการใช้ข้อมูลนี้เพื่อสร้างคำตอบของบอตเท่านั้น ไม่นำไปใช้ฝึกโมเดล AI หรือแสดงโฆษณา และให้ความคุ้มครองระดับเดียวกันหรือเทียบเท่าตามที่ระบุในนโยบายความเป็นส่วนตัวของเรา คุณถอนความยินยอมได้ทุกเมื่อในการตั้งค่า › ความเป็นส่วนตัว › ผู้ให้บริการ AI';

  @override
  String get aiConsentAgree => 'อนุญาตและทำต่อ';

  @override
  String get aiConsentDecline => 'ปฏิเสธและออกจากระบบ';

  @override
  String get dictationConsentTitle => 'ส่งเสียงป้อนตามคำบอกไปยัง OpenAI ไหม';

  @override
  String get dictationConsentBody =>
      'เพื่อถอดความเสียงพูดอย่างแม่นยำ Casama จะส่งไฟล์บันทึกเสียงของคุณไปยัง OpenAI (ผ่าน OpenRouter) เพื่อแปลงเป็นข้อความเท่านั้น ไม่นำไปใช้ฝึก AI ภายใต้การคุ้มครองข้อมูลเดียวกันตามที่ระบุในนโยบายความเป็นส่วนตัวของเรา จะไม่มีการส่งข้อมูลใด ๆ จนกว่าคุณจะตกลง และคุณถอนความยินยอมได้ทุกเมื่อที่ การตั้งค่า › ความเป็นส่วนตัว';

  @override
  String get dictationConsentAgree => 'ตกลงและป้อนตามคำบอก';

  @override
  String get dictationConsentNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String deviceAiConsentTitle(String kind) {
    return 'แชร์ $kind กับบอต AI ไหม';
  }

  @override
  String deviceAiConsentBody(String kind, String summary) {
    return 'เมื่อคุณอนุญาตให้บอตอ่าน $kind ($summary) ข้อมูลนั้นอาจถูกส่งไปยังผู้ให้บริการ AI ภายนอกของ Casama Cloud ได้แก่ OpenRouter และ DeepSeek (รวมถึง TypeSafe, Perplexity และ OpenAI เพื่อตรวจสอบความปลอดภัย) เพื่อตอบคำขอของคุณเท่านั้น ไม่นำไปใช้ฝึก AI หรือโฆษณา ภายใต้การคุ้มครองข้อมูลระดับเดียวกัน คุณจำกัดให้ใช้เฉพาะโมเดลส่วนตัวหรือปิดได้ทุกเมื่อ';
  }

  @override
  String get deviceAiConsentAgree => 'อนุญาตและทำต่อ';

  @override
  String get deviceAiConsentNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get deviceSummaryCalendar => 'สรุปกิจกรรมประจำวัน';

  @override
  String get deviceSummaryContacts => 'ชื่อ เบอร์โทรศัพท์ และที่อยู่อีเมล';

  @override
  String get deviceSummaryHealth =>
      'สรุปรายวันของการนอนหลับ กิจกรรม การออกกำลังกาย และหัวใจจาก Apple Health — ข้อมูลดิบยังคงอยู่บนอุปกรณ์และ Casama จะไม่เขียนข้อมูลลงใน Apple Health';

  @override
  String get deviceSummaryPlaces => 'เวลาเข้าและออกจากสถานที่ที่ตั้งชื่อไว้';

  @override
  String get deviceSummaryAlarms => 'นาฬิกาปลุกและตัวจับเวลาของคุณ';

  @override
  String get deviceSummaryHome =>
      'สถานะแอปบ้าน HomeKit และการกระทำที่คุณอนุมัติ';

  @override
  String get deviceSummaryGeneric => 'ข้อมูลอุปกรณ์ที่คุณเลือก';

  @override
  String get watchAiConsentTitle => 'อนุญาตผู้ให้บริการ AI ไหม';

  @override
  String get watchAiConsentBody =>
      'ในการตอบกลับ Casama จะส่งเสียงและข้อความของคุณไปยัง OpenRouter (OpenAI สำหรับแปลงเสียงเป็นข้อความ, DeepSeek สำหรับคำตอบ และ TypeSafe, Perplexity และ OpenAI สำหรับตรวจสอบความปลอดภัย) ภายใต้การคุ้มครองข้อมูลระดับเดียวกัน และจะไม่นำไปใช้ฝึก AI จัดการได้ในการตั้งค่าบน iPhone';

  @override
  String get watchAiConsentAgree => 'อนุญาต';

  @override
  String get watchAiConsentDecline => 'ปฏิเสธ';

  @override
  String get aiConsentTile => 'ผู้ให้บริการ AI';

  @override
  String get aiConsentTileOn =>
      'อนุญาตแล้ว สิ่งที่คุณแชร์กับบอตจะส่งไปยังผู้ให้บริการ AI ภายนอกเพื่อสร้างคำตอบ';

  @override
  String get aiConsentWithdrawQuestion =>
      'หยุดการแชร์ข้อมูลกับผู้ให้บริการ AI ไหม';

  @override
  String get aiConsentWithdrawBody =>
      'บอตจะตอบกลับไม่ได้หากไม่มีผู้ให้บริการเหล่านี้ Casama จะถามคุณอีกครั้งก่อนส่งข้อมูลใด ๆ ออกไป';

  @override
  String get aiConsentWithdraw => 'หยุดแชร์';

  @override
  String get planChanged => 'เปลี่ยนแพ็กเกจแล้ว';

  @override
  String get purchasesRestored => 'กู้คืนการซื้อแล้ว';

  @override
  String get creditsAdded => 'เพิ่มเครดิตแล้ว';

  @override
  String get purchasePending =>
      'กำลังรอการอนุมัติการซื้อ เครดิตจะเข้าทันทีเมื่ออนุมัติแล้ว';

  @override
  String get purchaseFailed => 'การซื้อไม่สำเร็จ และคุณไม่ถูกเรียกเก็บเงิน';

  @override
  String get purchaseVerifyFailed =>
      'ยังยืนยันการซื้อของคุณไม่ได้ ระบบจะลองใหม่เอง หากรายการยังไม่ขึ้นในอีกสักพัก ให้แตะ “กู้คืนการซื้อ”';

  @override
  String paywallTitleFor(String plan) {
    return 'ขยายทีมของคุณด้วย $plan';
  }

  @override
  String paywallWelcomePlan(String plan) {
    return 'ยินดีต้อนรับสู่ $plan!';
  }

  @override
  String paywallMonthsFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ฟรี $n เดือน',
    );
    return '$_temp0';
  }

  @override
  String paywallSwitchTo(String plan) {
    return 'เปลี่ยนเป็น $plan';
  }

  @override
  String subscribedThroughStoreNote(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'คุณสมัครสมาชิกผ่าน App Store หากต้องการเปลี่ยนแพ็กเกจ ให้ใช้ App Store บนอุปกรณ์ที่คุณใช้สมัครสมาชิก',
      'google_play': 'คุณสมัครสมาชิกผ่าน Google Play หากต้องการเปลี่ยนแพ็กเกจ ให้ใช้ Google Play บนอุปกรณ์ที่คุณใช้สมัครสมาชิก',
      'other': 'คุณสมัครสมาชิกผ่านแอปสโตร์ หากต้องการเปลี่ยนแพ็กเกจ ให้ใช้สโตร์นั้นบนอุปกรณ์ที่คุณใช้สมัครสมาชิก',
    });
    return '$_temp0';
  }

  @override
  String get subscribedOnWebNote =>
      'คุณสมัครสมาชิกบนเว็บ เปลี่ยนแพ็กเกจที่นี่ด้วยหน้าชำระเงินบนเว็บ หรือจัดการการสมัครสมาชิกของคุณ';

  @override
  String get subscribedOutsideAppNote =>
      'การสมัครสมาชิกของคุณเรียกเก็บเงินนอกแอปนี้ จึงเปลี่ยนที่นี่ไม่ได้';

  @override
  String get outOfCreditsTitle => 'เครดิตของคุณหมดแล้ว';

  @override
  String get outOfCreditsPaidBody =>
      'บอตของคุณจะหยุดชั่วคราวจนกว่าคุณจะเพิ่มเครดิต แพ็กเครดิตจาก App Store หรือ Google Play ไม่มีวันหมดอายุ ส่วนแพ็กเครดิตที่ซื้อบนเว็บมีอายุ 12 เดือน';

  @override
  String get outOfCreditsFreeBody =>
      'อัปเกรดเพื่อรับเครดิตต่อเดือนมากขึ้น บอตมากขึ้น และเวลาคอมพิวเตอร์มากขึ้น';

  @override
  String get addCredits => 'เพิ่มเครดิต';

  @override
  String get seePlansButton => 'ดูแพ็กเกจ';

  @override
  String get paywallAskAdmin =>
      'มีเพียงเจ้าของและผู้ดูแลพื้นที่ทำงานเท่านั้นที่เปลี่ยนแพ็กเกจได้ ขอให้ใครคนใดคนหนึ่งในกลุ่มนี้อัปเกรด';

  @override
  String get upgradeToPro => 'อัปเกรดเป็น Pro';

  @override
  String get upgradeToProBody =>
      'บอตมากขึ้น เวลาคอมพิวเตอร์มากขึ้น และเครดิตรายเดือน';

  @override
  String get manageTab => 'จัดการ';

  @override
  String get vitalsCpu => 'CPU';

  @override
  String get vitalsMemory => 'หน่วยความจำ';

  @override
  String get vitalsDisk => 'ดิสก์';

  @override
  String get fixItTitle => 'ทำงานผิดปกติไหม';

  @override
  String get fixItSubtitle => 'ลองทำตามลำดับนี้ แต่ละขั้นจะรีเซ็ตลึกขึ้น';

  @override
  String get fixRestart => 'รีสตาร์ท';

  @override
  String get fixRestartHelp => 'ประมาณ 20 วินาที · ไม่มีข้อมูลสูญหาย';

  @override
  String get fixResetSystem => 'รีเซ็ตระบบ';

  @override
  String get fixResetSystemHelp => 'ระบบใหม่ · ไฟล์ของคุณยังคงอยู่';

  @override
  String get fixErase => 'ลบทุกอย่าง';

  @override
  String get fixEraseHelp => 'เหมือนเครื่องใหม่ · เลิกทำได้ภายใน 7 วัน';

  @override
  String get fixResetAction => 'รีเซ็ต…';

  @override
  String get fixEraseAction => 'ลบข้อมูล…';

  @override
  String get computerRestarting => 'กำลังรีสตาร์ท…';

  @override
  String get computerRestarted => 'รีสตาร์ทแล้ว ไฟล์ทั้งหมดของคุณยังอยู่ครบ';

  @override
  String get computerUpdateTitle => 'มีอัปเดตพร้อมใช้งาน';

  @override
  String get computerUpdateBody =>
      'มีเครื่องมือและการแก้ไขใหม่พร้อมแล้ว การอัปเดตจะรีสตาร์ทคอมพิวเตอร์นี้: ไฟล์ของคุณยังอยู่ หน้าต่างที่เปิดและโปรแกรมที่รันอยู่จะปิดลง';

  @override
  String get computerUpdateBotWorking =>
      'มีบอตกำลังทำงานบนคอมพิวเตอร์เครื่องนี้อยู่ การอัปเดตจะหยุดสิ่งที่บอตทำอยู่';

  @override
  String get computerUpdateNow => 'อัปเดตเลย';

  @override
  String get computerUpdateLater => 'ไว้ทีหลัง';

  @override
  String get computerUpdateConfirmTitle => 'อัปเดตคอมพิวเตอร์เครื่องนี้ไหม';

  @override
  String get computerUpdateMenu => 'อัปเดตคอมพิวเตอร์';

  @override
  String get computerUpdating => 'กำลังอัปเดต…';

  @override
  String get computerUpdated => 'อัปเดตแล้ว ไฟล์ทั้งหมดของคุณยังอยู่ครบ';

  @override
  String get computerUpdateBusyTitle => 'มีคำสั่งกำลังรันอยู่';

  @override
  String get computerUpdateBusyBody =>
      'การอัปเดตตอนนี้จะหยุดคำสั่งนั้น รอให้เสร็จก่อน หรืออัปเดตเลย';

  @override
  String get computerUpdateAnyway => 'อัปเดตเลย';

  @override
  String resetSheetTitle(String name) {
    return 'รีเซ็ต $name';
  }

  @override
  String resetSheetBusy(String bots) {
    return '$bots จะใช้งานไม่ได้ประมาณ 1 นาที';
  }

  @override
  String get resetSheetBusyNone => 'จะใช้งานไม่ได้ประมาณ 1 นาที';

  @override
  String get resetOptionSystem => 'รีเซ็ตระบบ โดยเก็บไฟล์ของฉันไว้';

  @override
  String get resetOptionSystemHelp =>
      'แก้ไขการติดตั้งที่เสียหาย การตั้งค่า และโปรแกรมที่ค้าง';

  @override
  String get resetOptionErase => 'ลบทุกอย่าง';

  @override
  String get resetOptionEraseHelp => 'กลับไปเป็นคอมพิวเตอร์ใหม่เอี่ยม';

  @override
  String get resetKept => 'สิ่งที่เก็บไว้';

  @override
  String get resetRemoved => 'สิ่งที่นำออก';

  @override
  String get resetKeptFiles => 'ไฟล์ของคุณใน workspace';

  @override
  String get resetKeptSettings => 'ชื่อ การตั้งค่า และบอต';

  @override
  String get resetKeptRestorePoints => 'จุดคืนค่า';

  @override
  String get resetRemovedApps => 'แอปและเครื่องมือที่คุณติดตั้ง';

  @override
  String get resetRemovedPrograms => 'โปรแกรมที่กำลังรัน';

  @override
  String get resetRemovedCaches => 'แคชและการตั้งค่าในโฟลเดอร์โฮม';

  @override
  String get resetRemovedFiles => 'ทุกไฟล์ รวมถึงในพื้นที่ทำงาน';

  @override
  String get resetSavePoint => 'บันทึกจุดคืนค่าก่อน';

  @override
  String get resetSavePointHelp => 'เพื่อให้คุณย้อนกลับได้ภายใน 7 วัน';

  @override
  String eraseTypeName(String name) {
    return 'พิมพ์ $name เพื่อยืนยัน';
  }

  @override
  String get resetConfirmSystem => 'รีเซ็ตระบบ';

  @override
  String get resetConfirmErase => 'ลบทุกอย่าง';

  @override
  String get resetStepSaving => 'กำลังบันทึกจุดคืนค่า';

  @override
  String get resetStepWipingSystem => 'กำลังนำแอปและการตั้งค่าออก';

  @override
  String get resetStepWipingErase => 'กำลังลบทุกไฟล์';

  @override
  String get resetStepRestarting => 'กำลังเริ่มระบบใหม่';

  @override
  String resettingStatus(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'กำลังรีเซ็ต… ขั้นตอนที่ $stepString จาก $totalString';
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

    return 'กำลังลบ… ขั้นตอนที่ $stepString จาก $totalString';
  }

  @override
  String get resetLeaveHint => 'คุณออกจากหน้าจอนี้ได้ ระบบจะทำงานต่อเอง';

  @override
  String get resetDone => 'ระบบใหม่พร้อมใช้งานแล้ว';

  @override
  String get eraseDone => 'ลบข้อมูลคอมพิวเตอร์แล้ว';

  @override
  String get resetFailed => 'การรีเซ็ตไม่เสร็จสมบูรณ์';

  @override
  String get resetUndoHint =>
      'การเลิกทำจะคืนค่าทุกอย่างกลับเป็นเหมือนเดิม จุดคืนค่าจะเก็บไว้ 7 วัน';

  @override
  String get restoredPrevious => 'คืนค่ากลับเป็นเหมือนเดิมแล้ว';

  @override
  String get usageThisMonth => 'เดือนนี้';

  @override
  String usageDuration(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$hoursString ชม. $minutesString นาที';
  }

  @override
  String get usageCostNote =>
      'คิดค่าใช้จ่ายเฉพาะตอนเปิดเครื่องเท่านั้น ขณะพักเครื่องไม่มีค่าใช้จ่าย';

  @override
  String get usageNone => 'ยังไม่ได้ใช้งานในเดือนนี้';

  @override
  String get sleepTimerTitle => 'พักเครื่องหลังจาก';

  @override
  String sleepTimerMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString นาที';
  }

  @override
  String get sleepTimerHour => '1 ชั่วโมง';

  @override
  String get sleepTimerHelp =>
      'ไม่พักเครื่องขณะบอตกำลังทำงานหรือคุณกำลังใช้งาน การรอนานขึ้นจะเปิดเครื่องไว้นานขึ้น ซึ่งมีค่าใช้จ่ายมากขึ้น';

  @override
  String sleepTimerSaved(String label) {
    return 'พักเครื่องหลังไม่มีการใช้งาน $label';
  }

  @override
  String get storageTitle => 'พื้นที่จัดเก็บ';

  @override
  String storageOf(String total) {
    return 'จาก $total';
  }

  @override
  String get storageFiles => 'ไฟล์ของคุณ';

  @override
  String get storageApps => 'แอปและเครื่องมือ';

  @override
  String get storageCaches => 'แคช';

  @override
  String get storageBrowser => 'เบราว์เซอร์';

  @override
  String get storageOther => 'อื่น ๆ';

  @override
  String get storageFree => 'พื้นที่ว่าง';

  @override
  String storageFreeUp(String size) {
    return 'เพิ่มพื้นที่ว่าง $size';
  }

  @override
  String get storageNothingToClean => 'ไม่มีแคชให้ล้าง';

  @override
  String storageFreed(String size) {
    return 'คืนพื้นที่ว่าง $size แล้ว';
  }

  @override
  String get storageAsleep => 'ปลุกคอมพิวเตอร์เพื่อดูว่าอะไรใช้พื้นที่อยู่';

  @override
  String get processesTitle => 'กำลังรันตอนนี้';

  @override
  String get processesNone => 'ไม่มีอะไรรันอยู่นอกจากตัวคอมพิวเตอร์เอง';

  @override
  String get processesAsleep => 'ไม่มีอะไรรันขณะพักเครื่อง';

  @override
  String get processStop => 'หยุด';

  @override
  String processStopTitle(String name) {
    return 'หยุด $name ไหม';
  }

  @override
  String get processStopMessage => 'สิ่งที่ยังไม่ได้บันทึกจะหายไป';

  @override
  String processStopped(String name) {
    return 'หยุด $name แล้ว';
  }

  @override
  String processLine(String duration, String cpu, String memory) {
    return '$duration · CPU $cpu% · $memory';
  }

  @override
  String get usedByTitle => 'ใช้งานโดย';

  @override
  String get usedByNone => 'ยังไม่มีบอตใช้คอมพิวเตอร์เครื่องนี้';

  @override
  String botLastActive(String when) {
    return 'ใช้งานล่าสุด $when';
  }

  @override
  String get botNeverActive => 'ยังไม่เคยใช้งาน';

  @override
  String get restorePointsTitle => 'จุดคืนค่า';

  @override
  String get restorePointsNone =>
      'ยังไม่มีรายการ บอตจะบันทึกไว้ให้ก่อนทำการเปลี่ยนแปลงที่มีความเสี่ยง';

  @override
  String get restorePointSaveNow => 'บันทึกจุดคืนค่าตอนนี้';

  @override
  String get restorePointSaveTitle => 'บันทึกจุดคืนค่า';

  @override
  String get restorePointDefaultLabel => 'บันทึกด้วยตัวเอง';

  @override
  String get restorePointSaved => 'บันทึกจุดคืนค่าแล้ว';

  @override
  String restorePointsShowAll(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return 'แสดงทั้งหมด $nString';
  }

  @override
  String get historyTitle => 'ประวัติ';

  @override
  String get historyNone => 'ยังไม่มีอะไรเกิดขึ้น';

  @override
  String get historyStarted => 'ตื่นขึ้น';

  @override
  String get historySlept => 'เข้าสู่โหมดพักเครื่อง';

  @override
  String get historySleptIdle => 'เข้าสู่โหมดพักเครื่อง (ไม่มีการใช้งาน)';

  @override
  String get historyRestarted => 'รีสตาร์ทแล้ว';

  @override
  String get historyReset => 'รีเซ็ตระบบแล้ว';

  @override
  String get historyErased => 'ลบทุกอย่างแล้ว';

  @override
  String get historyCheckpointCreated => 'บันทึกจุดคืนค่าแล้ว';

  @override
  String get historyCheckpointRestored => 'คืนค่าจุดคืนค่าแล้ว';

  @override
  String historyStorageCleaned(String size) {
    return 'คืนพื้นที่ว่าง $size แล้ว';
  }

  @override
  String get historyStorageCleanedPlain => 'คืนพื้นที่ว่างแล้ว';

  @override
  String historyProcessStopped(String name) {
    return 'หยุด $name แล้ว';
  }

  @override
  String get historyUpdated => 'เปลี่ยนการตั้งค่าแล้ว';

  @override
  String get historyYou => 'คุณ';

  @override
  String get yourDataTitle => 'ข้อมูลของคุณ';

  @override
  String get downloadAllFiles => 'ดาวน์โหลดไฟล์ทั้งหมด';

  @override
  String get downloadAllFilesHelp => 'ไฟล์ .zip ของทุกอย่างในพื้นที่ทำงาน';

  @override
  String get downloadNothing => 'ยังไม่มีไฟล์ให้ดาวน์โหลด';

  @override
  String get deleteComputerHelp => 'ลบเครื่องนี้และจุดคืนค่าของเครื่อง';

  @override
  String get manageComputer => 'จัดการ';

  @override
  String get restartComputer => 'รีสตาร์ท';

  @override
  String get resetComputerMenu => 'รีเซ็ต…';

  @override
  String get moreFixes => 'การแก้ไขเพิ่มเติม';

  @override
  String durationMinutes(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString นาที';
  }

  @override
  String durationHours(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString ชม.';
  }

  @override
  String durationDays(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString วัน';
  }

  @override
  String get remoteUpdateTitle => 'ถึงเวลาอัปเดต Casama แล้ว';

  @override
  String get remoteUpdateBody =>
      'Casama เวอร์ชันนี้ไม่รองรับแล้ว อัปเดตเพื่อใช้งานต่อ';

  @override
  String get remoteUpdateNoLink =>
      'Casama เวอร์ชันนี้ไม่รองรับแล้ว อัปเดตจากแหล่งที่คุณติดตั้ง';

  @override
  String get remoteMaintenanceTitle => 'Casama กำลังปิดปรับปรุงระบบ';

  @override
  String get openLink => 'เปิด';

  @override
  String get routineIdeas => 'ไอเดีย';

  @override
  String get routineIdeasHelp => 'เริ่มจากไอเดีย แล้วปรับเปลี่ยนได้ทุกอย่าง';

  @override
  String get pluginDirectory => 'ปลั๊กอินที่ตรวจสอบแล้ว';

  @override
  String get pluginDirectoryHelp =>
      'ตรวจสอบโดย Casama และปักหมุดไว้ที่เวอร์ชันที่ผ่านการตรวจ';

  @override
  String get pluginOrPaste => 'หรือเพิ่มจากลิงก์ GitHub';

  @override
  String byAuthor(String name) {
    return 'โดย $name';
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
  String get paywallBillingPeriod => 'รอบการเรียกเก็บเงิน';

  @override
  String get paywallNotSoldTitle => 'ไม่มีแพ็กเกจบนเซิร์ฟเวอร์นี้';

  @override
  String get paywallNotSoldBody =>
      'เซิร์ฟเวอร์นี้ไม่ได้จำหน่ายแพ็กเกจ จึงไม่มีแพ็กเกจให้อัปเกรดที่นี่';

  @override
  String get paywallPlansFailedTitle => 'โหลดแพ็กเกจไม่สำเร็จ';

  @override
  String get paywallPlansFailedBody => 'ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String paywallStoreEmptyTitle(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'App Store ไม่แสดงแพ็กเกจ',
      'google_play': 'Google Play ไม่แสดงแพ็กเกจ',
      'other': 'สโตร์ไม่แสดงแพ็กเกจ',
    });
    return '$_temp0';
  }

  @override
  String paywallStoreEmptyBody(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'ตรวจสอบว่าคุณลงชื่อเข้าใช้ App Store บนอุปกรณ์นี้แล้ว แล้วลองอีกครั้ง',
      'google_play': 'ตรวจสอบว่าคุณลงชื่อเข้าใช้ Google Play บนอุปกรณ์นี้แล้ว แล้วลองอีกครั้ง',
      'other':
          'ตรวจสอบว่าคุณลงชื่อเข้าใช้สโตร์บนอุปกรณ์นี้แล้ว แล้วลองอีกครั้ง',
    });
    return '$_temp0';
  }

  @override
  String paywallSaveUpTo(int pct) {
    return 'ประหยัดสูงสุด $pct%';
  }

  @override
  String get paywallMostPopular => 'ยอดนิยมที่สุด';

  @override
  String get paywallTaglinePlus => 'สำหรับคุณและบอตไม่กี่ตัว';

  @override
  String get paywallTaglinePro => 'สำหรับบอตที่งานยุ่งและทีมขนาดเล็ก';

  @override
  String get paywallTaglineMax => 'สำหรับทีมที่มีบอตทำงานตลอดวัน';

  @override
  String get paywallPerMonthShort => '/เดือน';

  @override
  String paywallBilledYearly(String price) {
    return 'เรียกเก็บ $price รายปี';
  }

  @override
  String paywallWorksOutTo(String price) {
    return 'เฉลี่ย $price/เดือน';
  }

  @override
  String get paywallBilledMonthly => 'เรียกเก็บรายเดือน';

  @override
  String get paywallBilledWeekly => 'เรียกเก็บรายสัปดาห์';

  @override
  String get paywallPerWeekShort => '/สัปดาห์';

  @override
  String paywallPerWeekWorksOut(String price) {
    return 'ตกสัปดาห์ละ $price';
  }

  @override
  String get paywallBilledYearlyPlain => 'เรียกเก็บรายปี';

  @override
  String get paywallPerYearShort => '/ปี';

  @override
  String paywallStartTrial(int n) {
    return 'เริ่มทดลองใช้ฟรี $n วัน';
  }

  @override
  String paywallGetPlan(String plan) {
    return 'สมัครสมาชิก $plan';
  }

  @override
  String paywallPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คน',
    );
    return '$_temp0';
  }

  @override
  String paywallFactHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '$hoursString ชั่วโมงคอมพิวเตอร์';
  }

  @override
  String paywallFactRuns(int runs, String credits) {
    final intl.NumberFormat runsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runsString = runsNumberFormat.format(runs);

    return 'ประมาณ $runsString คำตอบต่อเดือน ($credits)';
  }

  @override
  String get billingChangePlan => 'เปลี่ยนแพ็กเกจ';

  @override
  String get billingChangePlanBody =>
      'เปรียบเทียบทุกแพ็กเกจ ทั้งรายเดือนและรายปี';

  @override
  String paywallWhatYouGet(String plan) {
    return 'สิ่งที่คุณจะได้รับใน $plan';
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
  String get updatesRow => 'อัปเดต';

  @override
  String get updatesRowSubtitle => 'ข่าวสารจากพื้นที่ทำงานของคุณ';

  @override
  String get updatesEmpty => 'ไม่มีอัปเดต';

  @override
  String get updatesEmptyHelp =>
      'ประกาศของพื้นที่ทำงานและหน้าเว็บใหม่จะแสดงที่นี่ ส่วนสิ่งที่บอตส่งถึงคุณจะอยู่ในแชทของบอต';

  @override
  String chatsNeedsYou(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'มี $n รายการรอคุณอยู่',
      one: 'มี 1 รายการรอคุณอยู่',
    );
    return '$_temp0';
  }

  @override
  String suggestionInTopic(String title) {
    return 'กำลังจัดการ: $title';
  }

  @override
  String suggestionClosed(String title) {
    return 'ไม่ใช่ตอนนี้: $title';
  }

  @override
  String openTopic(String title) {
    return 'เปิด $title';
  }

  @override
  String get newTopic => 'หัวข้อใหม่';

  @override
  String get topics => 'หัวข้อ';

  @override
  String get olderTopics => 'เก่ากว่า';

  @override
  String get generalChat => 'ทั่วไป';

  @override
  String get allTopics => 'หัวข้อทั้งหมด';

  @override
  String get cardSecrets => 'ข้อมูลลับ';

  @override
  String get cardApproval => 'การอนุมัติ';

  @override
  String get cardTakeover => 'เข้าควบคุม';

  @override
  String get cardDevice => 'การเข้าถึงอุปกรณ์';

  @override
  String get cardSuggestion => 'คำแนะนำ';

  @override
  String get formBack => 'ย้อนกลับ';

  @override
  String get formNext => 'ถัดไป';

  @override
  String get formSkip => 'ข้าม';

  @override
  String formStep(int n, int total) {
    return 'คำถามที่ $n จาก $total';
  }

  @override
  String get cardSuggestions => 'คำแนะนำ';

  @override
  String suggestionsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'พบ $n เรื่องที่น่าดู',
      one: 'พบ 1 เรื่องที่น่าดู',
    );
    return '$_temp0';
  }

  @override
  String suggestionStarted(String when) {
    return 'เริ่มเมื่อ $when';
  }

  @override
  String get suggestionStartedPlain => 'เริ่มแล้ว';

  @override
  String get suggestionPutAway => 'เก็บไว้ก่อน';

  @override
  String get suggestionExpired => 'หมดอายุแล้ว';

  @override
  String suggestionExpiredTitle(String title) {
    return 'หมดอายุแล้ว: $title';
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
      other: 'หมดอายุใน $nString นาที',
      one: 'หมดอายุใน 1 นาที',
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
      other: 'หมดอายุใน $nString ชั่วโมง',
      one: 'หมดอายุใน 1 ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String suggestionsHandled(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'จัดการคำแนะนำแล้ว $n รายการ',
    );
    return '$_temp0';
  }

  @override
  String get casamaLink => 'Casama Link';

  @override
  String get linkRow => 'ใช้เซิร์ฟเวอร์นี้บนโทรศัพท์ของคุณ';

  @override
  String get linkIntro =>
      'มอบที่อยู่ให้เซิร์ฟเวอร์นี้เพื่อให้โทรศัพท์ของคุณเข้าถึงได้จากทุกที่ ไม่ต้องตั้งค่าโดเมนหรือเราเตอร์';

  @override
  String get linkIntroDetails =>
      'เชื่อมต่อเซิร์ฟเวอร์นี้กับบัญชี Casama Cloud ฟรี การรับส่งข้อมูลจากโทรศัพท์จะผ่าน Cloudflare มายังคอมพิวเตอร์เครื่องนี้โดยตรง ไม่ผ่านเซิร์ฟเวอร์ของ Casama';

  @override
  String get linkTurnOn => 'ใช้งานบนโทรศัพท์ของคุณ';

  @override
  String get linkSignupsNote =>
      'ปิดรับการสมัครใช้งานใหม่ขณะเปิดใช้ตัวเลือกนี้ มีเพียงผู้ที่มีบัญชีที่นี่อยู่แล้วเท่านั้นที่ลงชื่อเข้าใช้ได้';

  @override
  String get linkStepSignIn => 'เชื่อมโยงเซิร์ฟเวอร์นี้';

  @override
  String get linkSignInBody =>
      'อนุมัติรหัสนี้บนหน้าเว็บที่เพิ่งเปิดในเบราว์เซอร์ของคุณ ตรวจสอบว่าหน้าเว็บแสดงรหัสเดียวกัน';

  @override
  String get linkSignInOpen => 'เปิดหน้าเว็บอีกครั้ง';

  @override
  String get linkStepAddress => 'รับที่อยู่';

  @override
  String get linkStepRestart => 'รีสตาร์ทเซิร์ฟเวอร์';

  @override
  String get linkStepConnect => 'เชื่อมต่อ';

  @override
  String get linkStateOnline => 'ออนไลน์';

  @override
  String get linkStateStarting => 'กำลังเริ่ม';

  @override
  String get linkStateOffline => 'ออฟไลน์';

  @override
  String get linkStateAttention => 'ต้องตรวจสอบ';

  @override
  String get linkStateOff => 'ปิด';

  @override
  String get linkAddress => 'ที่อยู่';

  @override
  String get linkLocalAddress => 'บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get linkShowCode => 'แสดงรหัสลงชื่อเข้าใช้';

  @override
  String get linkCheck => 'ตรวจสอบอีกครั้ง';

  @override
  String get linkTurnOff => 'ปิด';

  @override
  String get linkTurnOffConfirm =>
      'ปิดการเข้าถึงระยะไกลไหม ที่อยู่จะหยุดทำงาน และโทรศัพท์จะเชื่อมต่อเซิร์ฟเวอร์นี้ไม่ได้จนกว่าคุณจะเปิดอีกครั้ง โดยจะได้ที่อยู่เดิมกลับมา';

  @override
  String get linkTurningOff => 'กำลังปิด';

  @override
  String get linkNeedsOwner =>
      'มีเพียงเจ้าของเซิร์ฟเวอร์นี้เท่านั้นที่เปิดใช้ได้';

  @override
  String get linkTwoStepTip =>
      'ตอนนี้เข้าถึงเซิร์ฟเวอร์นี้จากอินเทอร์เน็ตได้แล้ว การลงชื่อเข้าใช้แบบ 2 ขั้นตอนช่วยให้การเดารหัสผ่านไม่เพียงพอที่จะเข้าใช้งาน';

  @override
  String get linkProblemNotLinked =>
      'เซิร์ฟเวอร์นี้ยังไม่ได้เชื่อมโยงกับ Casama Cloud เปิดใช้งานอีกครั้งเพื่อเชื่อมโยง';

  @override
  String get linkProblemCloudUnreachable =>
      'ติดต่อ Casama Cloud ไม่ได้ในขณะนี้ หากที่อยู่ใช้งานได้อยู่ ก็จะยังใช้งานได้ตามเดิม';

  @override
  String get linkProblemKeyRejected =>
      'Casama Cloud ไม่ยอมรับคีย์ของเซิร์ฟเวอร์นี้แล้ว เปิดใช้งานอีกครั้งเพื่อเชื่อมโยง';

  @override
  String get linkProblemSuspended =>
      'Casama Cloud ปิดการเข้าถึงระยะไกลสำหรับเซิร์ฟเวอร์นี้แล้ว';

  @override
  String get linkProblemRemoved =>
      'เซิร์ฟเวอร์นี้ถูกลบออกจากพื้นที่ทำงานใน Casama Cloud แล้ว เปิดใช้งานอีกครั้งเพื่อเชื่อมโยง';

  @override
  String get linkProblemPlanLimit =>
      'แพ็กเกจ Casama Cloud ของคุณเชื่อมต่อเซิร์ฟเวอร์ได้น้อยกว่านี้ นำเซิร์ฟเวอร์ออกที่นั่น หรืออัปเกรด';

  @override
  String get linkProblemUnknownServer =>
      'Casama Cloud ไม่มีที่อยู่ของเซิร์ฟเวอร์นี้แล้ว เปิดใช้งานอีกครั้ง';

  @override
  String get linkProblemAddressChanged =>
      'ที่อยู่ของเซิร์ฟเวอร์นี้เปลี่ยนไป เปิดใช้งานอีกครั้งเพื่อใช้ที่อยู่ใหม่';

  @override
  String get connectProblemConnectorMissing =>
      'ตัวเชื่อมต่อไม่ได้ทำงานอยู่ ตรวจสอบว่า Docker กำลังทำงานอยู่ แล้วตรวจสอบอีกครั้ง';

  @override
  String get connectProblemConnectorBlocked =>
      'เครือข่ายนี้บล็อกการเชื่อมต่อ สาเหตุทั่วไปคือ VPN หรือไฟร์วอลล์ที่เข้มงวด (พอร์ตขาออก 7844)';

  @override
  String get linkProblemAddressUnanswered =>
      'เชื่อมต่อทุกอย่างแล้ว แต่ที่อยู่ยังไม่ตอบสนอง ที่อยู่ใหม่อาจใช้เวลาประมาณ 1 นาที';

  @override
  String get linkServers => 'เซิร์ฟเวอร์ที่เชื่อมโยง';

  @override
  String linkServersHelp(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'แพ็กเกจของคุณเชื่อมต่อได้ $limit เซิร์ฟเวอร์',
    );
    return '$_temp0';
  }

  @override
  String get linkServersNone =>
      'ยังไม่มีเซิร์ฟเวอร์ที่เชื่อมโยง บนเซิร์ฟเวอร์ของคุณเอง เปิด การตั้งค่า แล้วเลือก Casama Link';

  @override
  String linkServerRemoveConfirm(String name) {
    return 'นำ $name ออกไหม ที่อยู่ของเซิร์ฟเวอร์จะหยุดทำงาน และเชื่อมโยงใหม่ได้ภายหลัง';
  }

  @override
  String get linkStatusActive => 'มีที่อยู่แล้ว';

  @override
  String get linkStatusParked => 'ไม่พบสัญญาณเมื่อเร็ว ๆ นี้';

  @override
  String get linkStatusSuspended => 'ถูกระงับ';

  @override
  String get pairDevice => 'ลงชื่อเข้าใช้บนอุปกรณ์อื่น';

  @override
  String get pairDeviceRow => 'แสดงโค้ดให้โทรศัพท์ของคุณสแกน';

  @override
  String get otherDevicesTitle => 'รับ Casama บนอุปกรณ์อื่น';

  @override
  String get otherDevicesRowApple =>
      'iPhone, iPad, Mac, Apple Watch, Safari และเว็บ';

  @override
  String get otherDevicesRowAll =>
      'โทรศัพท์ นาฬิกา เดสก์ท็อป เบราว์เซอร์ และเว็บ';

  @override
  String get otherDevicesIntro =>
      'แชท บอต การอนุมัติ และคลังของคุณจะซิงค์กันในทุกอุปกรณ์';

  @override
  String get otherDevicesScanQr => 'สแกนบนโทรศัพท์เพื่อเปิด casama.ai/download';

  @override
  String get otherDevicesAllDownloads => 'ดาวน์โหลดทั้งหมด';

  @override
  String get otherDevicesItemMacTitle => 'Mac';

  @override
  String get otherDevicesItemMacSubtitle =>
      'แอป Mac เนทีฟสำหรับเดสก์ท็อปของคุณ';

  @override
  String get otherDevicesItemIosTitle => 'iPhone & iPad';

  @override
  String get otherDevicesItemIosSubtitle =>
      'แชท การโทรด้วยเสียง และการอนุมัติได้ทุกที่';

  @override
  String get otherDevicesItemIosWatchTitle => 'iPhone, iPad & Apple Watch';

  @override
  String get otherDevicesItemIosAppStoreSubtitle => 'ดาวน์โหลดได้ที่ App Store';

  @override
  String get otherDevicesItemIosDownloadSubtitle =>
      'ดาวน์โหลดผ่าน casama.ai/download';

  @override
  String get otherDevicesItemIosMacTitle => 'iPhone, iPad & Mac';

  @override
  String get otherDevicesItemIosMacSubtitle => 'แอปมือถือ นาฬิกา และ Mac';

  @override
  String get otherDevicesItemAppleWatchTitle => 'Apple Watch';

  @override
  String get otherDevicesItemAppleWatchSubtitle =>
      'สั่งงานด้วยเสียง การอนุมัติ และกลไกหน้าปัดบนข้อมือ';

  @override
  String get otherDevicesItemSafariTitle => 'ส่วนขยาย Safari';

  @override
  String get otherDevicesItemSafariSubtitle =>
      'ถามเกี่ยวกับแท็บใดก็ได้โดยตรงใน Safari';

  @override
  String get otherDevicesItemWebTitle => 'เว็บแอป';

  @override
  String get otherDevicesItemWebSubtitle =>
      'เปิดพื้นที่ทำงานของคุณที่ app.casama.ai';

  @override
  String get otherDevicesItemWearOsTitle => 'นาฬิกา Wear OS';

  @override
  String get otherDevicesItemWearOsSubtitle =>
      'เสียง ไทล์ และการอนุมัติบนข้อมือ';

  @override
  String get otherDevicesItemAndroidTitle => 'Android & Wear OS';

  @override
  String get otherDevicesItemAndroidSubtitle =>
      'โทรศัพท์ แท็บเล็ต และนาฬิกาบน Google Play';

  @override
  String get otherDevicesItemWindowsTitle => 'Windows';

  @override
  String get otherDevicesItemWindowsSubtitle =>
      'รับ Casama จาก Microsoft Store';

  @override
  String get otherDevicesItemLinuxTitle => 'Linux';

  @override
  String get otherDevicesItemLinuxSubtitle => 'AppImage, tarball และ Snap';

  @override
  String get otherDevicesItemChromeTitle => 'ส่วนขยาย Chrome';

  @override
  String get otherDevicesItemChromeSubtitle =>
      'แผงด้านข้างสำหรับ Chrome, Brave, Arc และ Vivaldi';

  @override
  String get otherDevicesItemEdgeTitle => 'ส่วนขยาย Edge';

  @override
  String get otherDevicesItemEdgeSubtitle =>
      'ถามเกี่ยวกับแท็บใดก็ได้โดยตรงจาก Edge';

  @override
  String get otherDevicesItemEdgeFirefoxTitle => 'ส่วนขยาย Edge และ Firefox';

  @override
  String get otherDevicesItemEdgeFirefoxSubtitle =>
      'ดาวน์โหลดได้ที่ Edge Add-ons และ Firefox Add-ons';

  @override
  String get otherDevicesItemFirefoxTitle => 'ส่วนเสริม Firefox';

  @override
  String get otherDevicesItemFirefoxSubtitle =>
      'แถบด้านข้างสำหรับ Firefox บนเดสก์ท็อปและ Android';

  @override
  String get webGetAppRailLabel => 'ดาวน์โหลดแอป';

  @override
  String get webGetAppSidebarMac => 'ดาวน์โหลดแอป Mac';

  @override
  String get webGetAppSidebarWindows => 'ดาวน์โหลดแอป Windows';

  @override
  String get webGetAppSidebarLinux => 'ดาวน์โหลดแอป Linux';

  @override
  String webGetAppSheetTitle(String os) {
    return 'ดาวน์โหลด Casama สำหรับ $os';
  }

  @override
  String get webGetAppSheetSubtitle =>
      'บอต แชท ไฟล์ และกิจวัตรชุดเดิม เร็วขึ้นและอยู่ใกล้มือเสมอ';

  @override
  String get webGetAppPerkDock => 'อยู่ใน Dock พร้อมการแจ้งเตือนแบบเนทีฟ';

  @override
  String get webGetAppPerkBrowser => 'แคชออฟไลน์เร็วขึ้นและมีเบราว์เซอร์ในแอป';

  @override
  String get webGetAppPerkComputer =>
      'จับคู่คอมพิวเตอร์ของคุณเอง หรือโฮสต์เองได้ในคลิกเดียว';

  @override
  String get webGetAppDownloadMac => 'ดาวน์โหลดสำหรับ Mac';

  @override
  String get webGetAppDownloadWindows => 'ดาวน์โหลดจาก Microsoft Store';

  @override
  String get webGetAppDownloadLinux => 'ดาวน์โหลดสำหรับ Linux';

  @override
  String get webGetAppDownloadAndroid => 'ดาวน์โหลดบน Google Play';

  @override
  String get webGetAppDownloadIosStore => 'ดาวน์โหลดบน App Store';

  @override
  String get webGetAppDownloadIosBeta => 'เข้าร่วมเบต้า iPhone (TestFlight)';

  @override
  String get webGetAppSecondaryHomebrew => 'หรือติดตั้งผ่าน Homebrew';

  @override
  String get webGetAppSecondaryWindowsInstaller => 'ตัวติดตั้งโดยตรง';

  @override
  String get webGetAppSecondarySnap => 'ติดตั้งจาก Snap Store';

  @override
  String get webGetAppPhoneQrTitle => 'ใช้บนโทรศัพท์ด้วย';

  @override
  String get webGetAppPhoneQrBody =>
      'สแกนเพื่อดาวน์โหลดสำหรับ Android หรือ iPhone และอนุมัติขั้นตอนได้ในแตะเดียว';

  @override
  String get webGetAppAllPlatforms => 'ทุกอุปกรณ์และส่วนขยายเบราว์เซอร์';

  @override
  String get webGetAppHideSidebar => 'ซ่อนจากแถบด้านข้าง';

  @override
  String webNativeCardTitle(String os) {
    return 'ดาวน์โหลด Casama สำหรับ $os';
  }

  @override
  String get webNativeCardDesktopBody =>
      'การแจ้งเตือนแบบเนทีฟ เข้าถึงจาก Dock ทำงานออฟไลน์เร็ว และมีเบราว์เซอร์ในแอป';

  @override
  String get webNativeCardMobileBody =>
      'การแจ้งเตือนแบบพุชสำหรับสรุปช่วงเช้า การอนุมัติในแตะเดียว และการโทรด้วยเสียง';

  @override
  String webNativeCardPrimary(String os) {
    return 'ดาวน์โหลดแอป $os';
  }

  @override
  String get webNativeCardAllDevices => 'ทุกอุปกรณ์';

  @override
  String get webOpenInAppLabel => 'เปิดในแอป Casama';

  @override
  String webNotificationsNativeFallback(String os) {
    return 'หรือดาวน์โหลด Casama สำหรับ $os เพื่อรับการแจ้งเตือนที่เชื่อถือได้';
  }

  @override
  String get pairDeviceHelp =>
      'สแกนด้วยกล้องโทรศัพท์ของคุณ หรือใน Casama บนโทรศัพท์: ลงชื่อเข้าใช้ แล้วสแกนโค้ด';

  @override
  String get pairDeviceWarning =>
      'ใครก็ตามที่สแกนโค้ดนี้จะลงชื่อเข้าใช้เป็นคุณ ใช้ได้ครั้งเดียวในเวลาไม่กี่นาที';

  @override
  String pairDeviceServer(String host) {
    return 'ลงชื่อเข้าใช้ $host';
  }

  @override
  String get pairDeviceNewCode => 'โค้ดใหม่';

  @override
  String get pairDeviceExpired => 'โค้ดนี้หมดอายุแล้ว';

  @override
  String get pairDeviceNotReachable =>
      'เซิร์ฟเวอร์นี้ตอบสนองเฉพาะบนคอมพิวเตอร์เครื่องนี้ โทรศัพท์จึงยังเชื่อมต่อไม่ได้';

  @override
  String get pairDeviceNotReachableOther =>
      'ที่อยู่ของเซิร์ฟเวอร์นี้ใช้ได้เฉพาะในเครือข่ายของตัวเอง ขอที่อยู่ที่คนอื่นเข้าถึงได้จากผู้ดูแลเซิร์ฟเวอร์';

  @override
  String get pairDeviceCopyLink => 'คัดลอกลิงก์';

  @override
  String get pairDeviceLinkCopied =>
      'คัดลอกลิงก์แล้ว วางลงใน Casama for Chrome หรือบนอุปกรณ์อื่น';

  @override
  String get pairDeviceConnectChrome => 'เชื่อมต่อ Chrome';

  @override
  String get pairDeviceChromeDone => 'Casama for Chrome ลงชื่อเข้าใช้แล้ว';

  @override
  String get pairDeviceChromeFinish =>
      'ทำต่อให้เสร็จในแท็บ Casama for Chrome ที่เปิดขึ้น';

  @override
  String get pairDeviceChromeMissing =>
      'ยังไม่ได้ติดตั้ง Casama for Chrome ในเบราว์เซอร์นี้';

  @override
  String pairDeviceChromeFailed(String error) {
    return 'Casama for Chrome ลงชื่อเข้าใช้ไม่สำเร็จ $error';
  }

  @override
  String get scanToSignIn => 'สแกนโค้ดจากคอมพิวเตอร์ของคุณ';

  @override
  String get scanToSignInTitle => 'สแกนโค้ด';

  @override
  String get scanToSignInHelp =>
      'บนคอมพิวเตอร์ที่คุณลงชื่อเข้าใช้อยู่ เปิด การตั้งค่า แล้วเลือก ลงชื่อเข้าใช้บนอุปกรณ์อื่น';

  @override
  String pairSignInTo(String host) {
    return 'ลงชื่อเข้าใช้ $host ไหม';
  }

  @override
  String get pairSignInBody =>
      'โค้ดนี้จะลงชื่อเข้าใช้อุปกรณ์นี้ด้วยบัญชีที่แสดงโค้ด';

  @override
  String pairSwitchServerBody(String current, String host) {
    return 'อุปกรณ์นี้กำลังใช้ $current อยู่ การลงชื่อเข้าใช้ $host จะสลับไปใช้เซิร์ฟเวอร์นั้นแทน';
  }

  @override
  String get pairSigningIn => 'กำลังลงชื่อเข้าใช้';

  @override
  String get pairCodeInvalid =>
      'โค้ดนั้นใช้งานไม่ได้แล้ว แสดงโค้ดใหม่แล้วสแกนอีกครั้ง';

  @override
  String get pairLinkInvalid => 'นี่ไม่ใช่โค้ดลงชื่อเข้าใช้ Casama';

  @override
  String get linkServerTitle => 'เชื่อมโยงเซิร์ฟเวอร์';

  @override
  String linkServerBody(String name) {
    return '$name ต้องการเชื่อมต่อกับบัญชี Casama Cloud ของคุณ';
  }

  @override
  String get linkServerCode => 'รหัสบนเซิร์ฟเวอร์';

  @override
  String get linkServerCheck =>
      'เชื่อมโยงเฉพาะเมื่อคุณเริ่มขั้นตอนนี้บนเซิร์ฟเวอร์ของคุณเองและแสดงรหัสเดียวกัน';

  @override
  String get linkServerWhat =>
      'เซิร์ฟเวอร์จะได้ที่อยู่สาธารณะและส่งการแจ้งเตือนถึงคุณได้ แต่ใช้เครดิตของคุณไม่ได้';

  @override
  String get linkServerApprove => 'เชื่อมโยง';

  @override
  String get linkServerDone => 'เชื่อมโยงแล้ว';

  @override
  String linkServerDoneBody(String name) {
    return 'กลับไปที่ $name ระบบจะดำเนินการต่อเอง';
  }

  @override
  String get linkServerInvalid =>
      'รหัสนั้นใช้งานไม่ได้แล้ว เริ่มใหม่อีกครั้งบนเซิร์ฟเวอร์ของคุณ';

  @override
  String get linkServerEnterCode => 'รหัสที่เซิร์ฟเวอร์ของคุณแสดง';

  @override
  String get linkServerFind => 'ค้นหา';

  @override
  String get linkServerNeedAdmin =>
      'มีเพียงเจ้าของและผู้ดูแลพื้นที่ทำงานเท่านั้นที่เชื่อมโยงเซิร์ฟเวอร์ได้';

  @override
  String get localDockerStopped =>
      'Docker ไม่ได้ทำงานอยู่ เซิร์ฟเวอร์ของคุณจึงหยุดอยู่';

  @override
  String get localDockerStoppedBody =>
      'เซิร์ฟเวอร์ Casama ของคุณรันใน Docker บนคอมพิวเตอร์เครื่องนี้ เปิด Docker แล้ว Casama จะเชื่อมต่อใหม่อัตโนมัติเมื่อเซิร์ฟเวอร์กลับมาทำงาน ซึ่งอาจใช้เวลาประมาณ 1 นาที';

  @override
  String get serverOfflineTitle => 'เซิร์ฟเวอร์ของคุณออฟไลน์อยู่';

  @override
  String get serverOfflineBody =>
      'คอมพิวเตอร์ที่รันเซิร์ฟเวอร์เปิดอยู่และไม่พักเครื่องใช่ไหม ระบบจะเชื่อมต่อใหม่อัตโนมัติ';

  @override
  String get signUpsClosed =>
      'เซิร์ฟเวอร์นี้ไม่รับบัญชีใหม่ ลงชื่อเข้าใช้ด้วยบัญชีที่คุณมีที่นี่อยู่แล้ว';

  @override
  String get signUpsByInvitation =>
      'บัญชีใหม่ที่นี่ต้องได้รับคำเชิญ ใช้อีเมลที่ได้รับคำเชิญ';

  @override
  String get linkPrivateNotifications => 'การแจ้งเตือนแบบส่วนตัว';

  @override
  String get linkPrivateNotificationsHelp =>
      'การแจ้งเตือนจะส่งถึงโทรศัพท์ของคุณผ่าน Casama Cloud เมื่อเปิดตัวเลือกนี้ การแจ้งเตือนจะไม่มีข้อความและแสดงเพียง “กิจกรรมใหม่” จากนั้นแอปจะโหลดรายละเอียดจากเซิร์ฟเวอร์นี้';

  @override
  String get linkInvites => 'อนุญาตให้ผู้ได้รับเชิญสมัครใช้งาน';

  @override
  String get linkInvitesHelp =>
      'ปิดอยู่: ไม่มีใครสร้างบัญชีใหม่ได้ เปิดอยู่: คนที่คุณเชิญทางอีเมลสร้างได้ การเปลี่ยนค่านี้จะรีสตาร์ทเซิร์ฟเวอร์';

  @override
  String get stayAwakeTitle => 'ไม่ให้คอมพิวเตอร์เครื่องนี้หลับ';

  @override
  String get stayAwakeOff => 'ปิด';

  @override
  String get stayAwakePluggedIn => 'เสียบปลั๊ก';

  @override
  String get stayAwakeLidClosed => 'ปิดฝา';

  @override
  String get stayAwakeHelpOff =>
      'บอตและโทรศัพท์ของคุณจะเข้าถึงคอมพิวเตอร์เครื่องนี้ได้เฉพาะขณะที่เครื่องตื่นอยู่ \"เสียบปลั๊ก\" จะไม่ให้เครื่องหลับเอง ส่วน \"ปิดฝา\" จะให้เครื่องทำงานต่อแม้ปิดฝาอยู่';

  @override
  String get stayAwakeNotNeeded =>
      'เริ่มทำงานเมื่อเปิด \"ใช้คอมพิวเตอร์เครื่องนี้สำหรับบอต\" หรือเซิร์ฟเวอร์ Casama ของคุณ';

  @override
  String get stayAwakeHoldingPlugged =>
      'เปิด: คอมพิวเตอร์เครื่องนี้จะไม่หลับขณะเสียบปลั๊ก หน้าจอยังอาจดับได้';

  @override
  String get stayAwakeHoldingLid =>
      'เปิด: คอมพิวเตอร์เครื่องนี้จะทำงานต่อแม้ปิดฝาขณะเสียบปลั๊ก ถอดปลั๊กแล้วเครื่องจะหลับตามปกติ วางไว้ในที่ที่ระบายความร้อนได้ดี';

  @override
  String get stayAwakePaused =>
      'หยุดชั่วคราวขณะใช้แบตเตอรี่ และจะกลับมาทำงานเมื่อคุณเสียบปลั๊ก';

  @override
  String get stayAwakeNeedsApproval =>
      'หากต้องการให้ทำงานต่อขณะปิดฝา ให้อนุญาต Casama ใน การตั้งค่าระบบ → ทั่วไป → รายการเข้าสู่ระบบ จนกว่าจะทำเช่นนั้น เครื่องจะตื่นอยู่เฉพาะตอนเปิดฝา';

  @override
  String get stayAwakeOpenLoginItems => 'เปิดรายการเข้าสู่ระบบ';

  @override
  String get stayAwakeHelperMissing =>
      'Casama เวอร์ชันนี้ไม่สามารถทำงานต่อขณะปิดฝาได้ ให้ใช้เวอร์ชันที่ดาวน์โหลดจาก casama.ai แทน เครื่องจะตื่นอยู่ขณะเปิดฝา';

  @override
  String get stayAwakeFailed =>
      'เปลี่ยนการตั้งค่าการสลีปของคอมพิวเตอร์เครื่องนี้ไม่ได้ เครื่องจึงอาจยังหลับอยู่';

  @override
  String get linkLiveView => 'มุมมองสดเมื่ออยู่นอกสถานที่';

  @override
  String get linkLiveViewIncluded =>
      'รวมอยู่ในแพ็กเกจของคุณแล้ว เมื่ออยู่นอกคอมพิวเตอร์เครื่องนี้ หน้าจอของบอตจะเล่นแบบสดผ่านรีเลย์ของ Casama Cloud';

  @override
  String get linkLiveViewPlan =>
      'มาพร้อมแพ็กเกจ Plus ขึ้นไปบน Casama Cloud เมื่ออยู่นอกคอมพิวเตอร์เครื่องนี้ คุณจะเห็นหน้าจอบอตประมาณวินาทีละครั้ง ส่วนบนเครื่องนี้จะเป็นแบบสดเสมอ';

  @override
  String get liveAwayNeedsPlan =>
      'เมื่ออยู่นอกคอมพิวเตอร์ของเซิร์ฟเวอร์ วิดีโอสดจะใช้งานได้ในแพ็กเกจ Plus ขึ้นไปบน Casama Cloud ระหว่างนี้หน้าจอจะอัปเดตประมาณวินาทีละครั้ง';

  @override
  String get chatShareExport => 'แชร์หรือส่งออก';

  @override
  String get chatShareExportHelp =>
      'บันทึกแชทนี้เป็นไฟล์ หรือสร้างลิงก์แบบอ่านอย่างเดียว';

  @override
  String get chatExportMarkdown => 'ส่งออกเป็น Markdown';

  @override
  String get chatExportMarkdownHelp => 'ไฟล์ข้อความที่ใครก็อ่านได้';

  @override
  String get chatExportJson => 'ส่งออกเป็น JSON';

  @override
  String get chatExportJsonHelp => 'สำหรับแอปและสคริปต์อื่น';

  @override
  String get chatShareLink => 'แชร์ลิงก์แบบอ่านอย่างเดียว';

  @override
  String get chatShareLinkHelp => 'ทุกคนที่มีลิงก์จะอ่านแชทนี้ได้';

  @override
  String get chatStopSharing => 'หยุดแชร์ลิงก์';

  @override
  String get chatStopSharingHelp => 'ลิงก์จะหยุดทำงาน';

  @override
  String get chatMakePublicTitle => 'แชร์แชทนี้ด้วยลิงก์ไหม';

  @override
  String get chatMakePublicBody =>
      'ทุกคนที่มีลิงก์จะอ่านแชทนี้ได้ตามที่คุณเห็น ไฟล์ที่แนบจะแสดงเฉพาะชื่อไฟล์ ไม่ได้แชร์ตัวไฟล์ คุณหยุดแชร์ได้ทุกเมื่อ';

  @override
  String get chatMakePublic => 'สร้างลิงก์';

  @override
  String get chatLinkTitle => 'ลิงก์แบบอ่านอย่างเดียว';

  @override
  String get chatLinkBody =>
      'คัดลอกแล้ว ลิงก์นี้ไม่แสดงในเครื่องมือค้นหา การสร้างลิงก์ใหม่จะปิดใช้งานลิงก์นี้';

  @override
  String get chatSharingStopped => 'ลิงก์ใช้งานไม่ได้แล้ว';

  @override
  String get creationDuplicate => 'ทำสำเนา';

  @override
  String creationDuplicated(String title) {
    return 'สร้างสำเนาแล้ว: “$title”';
  }

  @override
  String get slackInstall => 'เพิ่มไปยัง Slack';

  @override
  String slackInstallHelp(String bot) {
    return 'เชื่อมต่อพื้นที่ทำงาน Slack ในขั้นตอนเดียว $bot จะตอบการ @เอ่ยถึงและข้อความส่วนตัวที่นั่น';
  }

  @override
  String get slackInstallFinish => 'ทำต่อใน Slack ให้เสร็จ แล้วกลับมาที่นี่';

  @override
  String get helpAndSupport => 'ความช่วยเหลือและสนับสนุน';

  @override
  String get helpAndSupportRow => 'ถาม Casama Help, ติดต่อเรา, คู่มือ';

  @override
  String get casamaHelp => 'Casama Help';

  @override
  String get casamaHelpPitch =>
      'คำตอบทันทีจากคู่มือและบัญชีของคุณ ติดต่อเจ้าหน้าที่ได้ในแตะเดียว';

  @override
  String get supportIntro =>
      'มีคำถาม ปัญหาเรื่องการซื้อ หรือมีอะไรใช้งานไม่ได้ใช่ไหม เขียนหาเราได้เลย';

  @override
  String supportSelfHosted(String host) {
    return 'พื้นที่ทำงานของคุณรันบน $host สำหรับเรื่องการลงชื่อเข้าใช้ บัญชี และแพ็กเกจ ให้ถามผู้ดูแลเซิร์ฟเวอร์นั้น ส่วนตัวแอปเราช่วยคุณได้';
  }

  @override
  String get supportTalkToPerson => 'คุยกับเจ้าหน้าที่';

  @override
  String get contactSupport => 'ติดต่อฝ่ายสนับสนุน';

  @override
  String contactSupportRow(String email) {
    return 'เขียนหาทีมของเราที่ $email';
  }

  @override
  String get sendFeedback => 'ส่งข้อเสนอแนะ';

  @override
  String get sendFeedbackRow => 'ไอเดีย สิ่งที่ชอบและไม่ชอบ เราอ่านทุกข้อความ';

  @override
  String get feedbackHelp =>
      'บอกเราว่าคุณอยากให้ Casama ทำอะไรได้บ้าง ชอบอะไร หรือติดขัดตรงไหน';

  @override
  String get feedbackKindPrompt => 'ข้อเสนอแนะเกี่ยวกับอะไร';

  @override
  String get feedbackKindIdea => 'ไอเดีย';

  @override
  String get feedbackKindLike => 'สิ่งที่ชอบ';

  @override
  String get feedbackKindDislike => 'สิ่งที่ไม่ชอบ';

  @override
  String get feedbackKindConfusing => 'ชวนสับสน';

  @override
  String get feedbackMessageLabel => 'ข้อเสนอแนะของคุณ';

  @override
  String get feedbackMessageHint => 'เช่น อยากปักหมุดแชทไว้ด้านบนสุดได้';

  @override
  String get feedbackContactOk => 'ติดต่อฉันเกี่ยวกับเรื่องนี้ได้';

  @override
  String get feedbackContactOkHelp =>
      'ทีมงานอาจส่งอีเมลมาถามเพิ่มเติม หรือแจ้งเมื่อทำเสร็จ';

  @override
  String get feedbackNote =>
      'เวอร์ชันแอปและแพ็กเกจของคุณจะถูกส่งไปด้วย หากมีปัญหาเกี่ยวกับบัญชีหรือการซื้อ ใช้ “ติดต่อฝ่ายสนับสนุน” แทน';

  @override
  String get feedbackThanks => 'ขอบคุณ เราอ่านทุกข้อความ';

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
  String get supportIdeasBoard => 'บอร์ดไอเดีย';

  @override
  String get supportIdeasBoardHelp =>
      'ดูสิ่งที่คนอื่นขอไว้ แล้วโหวตสิ่งที่คุณอยากได้ถัดไป';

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
      'เล่าให้เราฟังว่าเกิดอะไรขึ้น เราจะตอบกลับทางอีเมล';

  @override
  String get contactSupportHelpMail =>
      'เล่าให้เราฟังว่าเกิดอะไรขึ้น ระบบจะเปิดแอปอีเมลของคุณพร้อมกรอกรายละเอียดให้';

  @override
  String get supportSend => 'ส่ง';

  @override
  String get supportWriteEmail => 'เปิดอีเมล';

  @override
  String get supportTopicPrompt => 'เรื่องอะไร';

  @override
  String get supportTopicBilling => 'การเรียกเก็บเงินและการซื้อ';

  @override
  String get supportTopicBroken => 'มีบางอย่างใช้งานไม่ได้';

  @override
  String get supportTopicAccount => 'บัญชีและการลงชื่อเข้าใช้';

  @override
  String get supportTopicQuestion => 'คำถามหรือไอเดีย';

  @override
  String get supportTopicOther => 'เรื่องอื่น ๆ';

  @override
  String get supportMessageLabel => 'ข้อความของคุณ';

  @override
  String get supportMessageHint => 'เกิดอะไรขึ้น และคุณคาดหวังผลลัพธ์แบบใด';

  @override
  String get supportMessageMore =>
      'เพิ่มรายละเอียดอีกสักหนึ่งหรือสองประโยคว่าคุณกำลังทำอะไรอยู่และเกิดปัญหาใด';

  @override
  String get supportIncludeChat => 'แนบการสนทนาของฉันกับ Casama Help';

  @override
  String get supportIncludeChatHelp => 'เพื่อที่คุณจะได้ไม่ต้องอธิบายซ้ำ';

  @override
  String get supportDetailsNote =>
      'เราจะเพิ่มเวอร์ชันแอป รวมถึง ID พื้นที่ทำงานและ ID บัญชีของคุณเพื่อค้นหาบัญชีให้เจอ โดยไม่รวมแชทของคุณ';

  @override
  String get supportSentTitle => 'ส่งข้อความแล้ว';

  @override
  String supportSentBody(String email, String reference) {
    return 'เราจะตอบกลับไปยัง $email หมายเลขอ้างอิงของคุณคือ $reference';
  }

  @override
  String supportNoMailApp(String email) {
    return 'ไม่พบแอปอีเมล จึงคัดลอกข้อความของคุณไว้ให้แล้ว วางลงในอีเมลถึง $email';
  }

  @override
  String get supportGuides => 'คู่มือและคำถามที่พบบ่อย';

  @override
  String get supportGuidesHelp => 'คำแนะนำทีละขั้นสำหรับทุกอย่างใน Casama';

  @override
  String get introVideoTitle => 'ดูการทำงานของ Casama';

  @override
  String get introVideoSubtitle => 'วิดีโอสั้น 1 นาทีครึ่ง';

  @override
  String get supportIntroVideo => 'ดูวิดีโอแนะนำ';

  @override
  String get introVideoFailed =>
      'เล่นวิดีโอไม่สำเร็จ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get introVideoOnYoutube => 'ดูบน YouTube';

  @override
  String get introVideoReplay => 'เล่นซ้ำ';

  @override
  String get supportIntroVideoHelp =>
      'ดูว่า Casama ทำอะไรได้บ้างใน 1 นาทีครึ่ง';

  @override
  String get supportRate => 'ให้คะแนน Casama';

  @override
  String get supportRateHelp => 'บอกคนอื่นว่าคุณคิดอย่างไรบนหน้าเว็บร้านค้าแอป';

  @override
  String get supportIds => 'รหัสสำหรับฝ่ายสนับสนุน';

  @override
  String get supportIdsHelp =>
      'ฝ่ายสนับสนุนอาจขอรหัสเหล่านี้ เพื่อค้นหาบัญชีและการซื้อของคุณ โดยไม่ให้สิทธิ์เข้าถึงแก่ใคร';

  @override
  String supportWorkspaceId(String name) {
    return 'ID พื้นที่ทำงาน · $name';
  }

  @override
  String get supportWorkspaceIdHelp =>
      'ใช้เป็นรหัสการซื้อของคุณใน App Store และ Google Play ด้วย';

  @override
  String get supportAccountId => 'ID บัญชี';

  @override
  String get supportCopyAll => 'คัดลอกรายละเอียดทั้งหมด';

  @override
  String get supportCopyAllHelp =>
      'เวอร์ชันแอป แพลตฟอร์ม และ ID ต่าง ๆ เพื่อนำไปวางในข้อความ';

  @override
  String get supportNewChat => 'การสนทนาใหม่';

  @override
  String get supportAskHint => 'ถามอะไรเกี่ยวกับ Casama ก็ได้';

  @override
  String get supportAiNote =>
      'Casama Help เป็น AI และอาจผิดพลาดได้ โดยจะเห็นแพ็กเกจและข้อผิดพลาดของบอตของคุณ แต่ไม่เห็นแชทของคุณ';

  @override
  String get supportGreeting =>
      'สวัสดี ฉันคือ Casama Help ถามฉันเกี่ยวกับ Casama แพ็กเกจของคุณ หรือปัญหาที่คุณพบได้เลย หากฉันแก้ไม่ได้ ฉันจะส่งต่อให้ทีมสนับสนุนของเรา';

  @override
  String get supportStarterPurchase => 'การซื้อของฉันไม่สำเร็จ';

  @override
  String get supportStarterCancel => 'ฉันจะยกเลิกแพ็กเกจได้อย่างไร';

  @override
  String get supportStarterBot => 'บอตของฉันไม่ตอบกลับ';

  @override
  String get supportStarterHowTo => 'บอตของฉันทำอะไรได้บ้าง';

  @override
  String get supportAskPerson => 'ถามเจ้าหน้าที่';

  @override
  String get supportHandoffTitle => 'ส่งเรื่องนี้ให้ทีมสนับสนุนของเราไหม';

  @override
  String get supportHandoffButton => 'ตรวจสอบและส่ง';

  @override
  String get supportThinking => 'กำลังตรวจสอบให้…';

  @override
  String get supportAssistantError =>
      'Casama Help ตอบไม่ได้ ลองอีกครั้ง หรือถามเจ้าหน้าที่';

  @override
  String get supportAssistantLimit =>
      'Casama Help ตอบเพิ่มไม่ได้ในตอนนี้ เจ้าหน้าที่ช่วยคุณได้';

  @override
  String get purchaseHelp => 'มีปัญหาเรื่องการซื้อใช่ไหม รับความช่วยเหลือ';

  @override
  String get adminReports => 'Reports';

  @override
  String get adminSupport => 'Support';

  @override
  String get report => 'รายงาน';

  @override
  String get reportAndBlock => 'รายงานและบล็อก';

  @override
  String get reportReply => 'รายงานคำตอบ';

  @override
  String get reportBot => 'รายงานบอต';

  @override
  String get reportBotRow => 'มีบางอย่างในชื่อ คำอธิบาย หรือคำตอบที่ไม่เหมาะสม';

  @override
  String get reportPerson => 'รายงานบุคคล';

  @override
  String get reportGalleryItem => 'รายงานรายการในแกลเลอรี';

  @override
  String get reportGalleryRequest => 'รายงานคำขอ';

  @override
  String get reportWorkspace => 'รายงานพื้นที่ทำงาน';

  @override
  String get reportHelp =>
      'แจ้งปัญหาให้ผู้ดูแลเซิร์ฟเวอร์นี้ทราบ ผู้ดูแลจะตรวจสอบทุกรายงาน';

  @override
  String get reportPersonHelp =>
      'แจ้งเหตุการณ์ที่เกิดขึ้นให้ผู้ดูแลเซิร์ฟเวอร์นี้ทราบ เราจะบล็อกคนนี้ให้คุณด้วย';

  @override
  String get reportNote => 'รายละเอียดเพิ่มเติมที่ควรทราบ (ไม่บังคับ)';

  @override
  String reportAlsoBlock(String name) {
    return 'บล็อก $name ด้วย';
  }

  @override
  String get reportSent => 'ขอบคุณ ส่งรายงานของคุณเพื่อตรวจสอบแล้ว';

  @override
  String get reportReasonSpam => 'สแปมหรือการหลอกลวง';

  @override
  String get reportReasonSexual => 'เนื้อหาทางเพศ';

  @override
  String get reportReasonViolence => 'ความรุนแรงหรือการข่มขู่';

  @override
  String get reportReasonHarassment => 'การคุกคามหรือความเกลียดชัง';

  @override
  String get reportReasonIllegal => 'ผิดกฎหมายหรือเป็นอันตราย';

  @override
  String get reportReasonImpersonation => 'แอบอ้างเป็นบุคคลอื่น';

  @override
  String get reportReasonOther => 'เรื่องอื่น ๆ';

  @override
  String get thisPerson => 'บุคคลนี้';

  @override
  String blockPerson(String name) {
    return 'บล็อก $name';
  }

  @override
  String blocked(String name) {
    return 'บล็อก $name แล้ว';
  }

  @override
  String get blockHelp =>
      'คนที่ถูกบล็อกจะเชิญคุณเข้าพื้นที่ทำงานไม่ได้ และคุณจะไม่ได้รับการติดต่อจากพวกเขา';

  @override
  String get blockedPeople => 'รายชื่อที่บล็อก';

  @override
  String get blockedPeopleRow => 'คนที่เชิญหรือติดต่อคุณไม่ได้';

  @override
  String get noBlockedPeople => 'ยังไม่ได้บล็อกใคร';

  @override
  String get unblock => 'เลิกบล็อก';

  @override
  String get emailTips => 'เคล็ดลับและข่าวสารทางอีเมล';

  @override
  String get emailTipsHelp =>
      'เคล็ดลับเริ่มต้นใช้งานและอัปเดตเป็นครั้งคราว ส่วนอีเมลเกี่ยวกับแพ็กเกจและบัญชีของคุณจะส่งให้เสมอ';

  @override
  String get reportsInApp => 'ที่รายงานในแอป';

  @override
  String get reportsNone =>
      'ไม่มีรายงานที่เปิดอยู่ รายงานที่ผู้ใช้ส่งจากในแอปจะแสดงที่นี่';

  @override
  String get reportsPublicLinks => 'ลิงก์สาธารณะที่ถูกรายงาน';

  @override
  String get reportsNoLinks => 'ไม่มีลิงก์สาธารณะที่ถูกรายงาน';

  @override
  String reportsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายงาน',
    );
    return '$_temp0';
  }

  @override
  String get reportsTakeDown => 'นำออก';

  @override
  String get reportsRestore => 'กู้คืน';

  @override
  String get reportKindReply => 'คำตอบของบอต';

  @override
  String get reportKindBot => 'บอต';

  @override
  String get reportKindPerson => 'บุคคล';

  @override
  String get reportKindGallery => 'รายการในแกลเลอรี';

  @override
  String get reportKindWorkspace => 'พื้นที่ทำงาน';

  @override
  String get reportMarkActioned => 'จัดการแล้ว';

  @override
  String reportSuspendWorkspace(String name) {
    return 'ระงับพื้นที่ทำงาน $name';
  }

  @override
  String get reportDismiss => 'ปิดรายงาน: ไม่มีสิ่งผิดปกติ';

  @override
  String get supportWebTitle => 'Casama Help บนเว็บไซต์';

  @override
  String get supportWebOn => 'เปิด';

  @override
  String get supportWebOff => 'ปิด';

  @override
  String supportWebPaused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ระงับชั่วคราว $count ที่อยู่ IP',
    );
    return '$_temp0';
  }

  @override
  String supportWebGaps(int count) {
    return 'แสดง $count คำถามที่ยังไม่มีคำตอบ';
  }

  @override
  String get ticketsOpen => 'เปิดอยู่';

  @override
  String get ticketsClosed => 'ปิดแล้ว';

  @override
  String get ticketsAll => 'ทั้งหมด';

  @override
  String get ticketsNone => 'ไม่มีข้อความที่นี่';

  @override
  String get ticketClose => 'ปิด';

  @override
  String get ticketReopen => 'เปิดอีกครั้ง';

  @override
  String get serviceStatus => 'สถานะ';

  @override
  String get supportStatus => 'สถานะ Casama Cloud';

  @override
  String get supportStatusHelp => 'ตรวจสอบว่ามีบริการใดขัดข้องในขณะนี้หรือไม่';

  @override
  String get galleryChatSuggestionLabel => 'จากแกลเลอรี';

  @override
  String get galleryChatAdd => 'เพิ่ม';

  @override
  String galleryChatAdded(String name) {
    return 'เพิ่ม $name แล้ว';
  }

  @override
  String galleryChatReads(String things) {
    return 'อ่าน: $things';
  }

  @override
  String get galleryChatRunsCode => 'รันโค้ด';

  @override
  String get galleryChatComputer => 'ใช้คอมพิวเตอร์';

  @override
  String galleryChatNeeds(String apps) {
    return 'ต้องใช้: $apps';
  }

  @override
  String get galleryChatDraftLabel => 'แบบร่างสกิล';

  @override
  String get galleryChatShowInstructions => 'แสดงคำสั่ง';

  @override
  String get galleryChatHideInstructions => 'ซ่อนคำสั่ง';

  @override
  String get galleryChatSaveSkill => 'บันทึกลงในสกิลของฉัน';

  @override
  String get galleryChatSaved => 'บันทึกแล้ว';

  @override
  String get galleryChatSavedSkill => 'บันทึกลงในสกิลของคุณแล้ว';

  @override
  String get galleryChatSubmit => 'ส่งไปยังแกลเลอรี';

  @override
  String galleryChatSubmitTitle(String name) {
    return 'ส่ง $name ไปยังแกลเลอรีไหม';
  }

  @override
  String get galleryChatSubmitBody =>
      'ผู้ดูแลจะตรวจสอบก่อน เมื่อได้รับการอนุมัติแล้ว ทุกคนจะค้นหาและใช้งานได้ ชื่อที่แสดงของคุณจะปรากฏเป็นผู้สร้าง โดยไม่แสดงอีเมลของคุณ';

  @override
  String get galleryChatSent => 'ส่งแล้ว';

  @override
  String get galleryChatSubmitted => 'ส่งไปยังแกลเลอรีเพื่อตรวจสอบแล้ว';

  @override
  String get galleryChatSubmissionsOff =>
      'เซิร์ฟเวอร์นี้ไม่รับรายการส่งไปยังแกลเลอรี';

  @override
  String get galleryPicksTitle => 'คัดสรรสำหรับคุณ';

  @override
  String get galleryPicksHelp =>
      'เริ่มต้นด้วยชุดสกิล แอป และกิจวัตรที่ลงตัว คุณแก้ไขทุกอย่างได้ภายหลัง';

  @override
  String get galleryPicksAdd => 'เพิ่มชุดนี้';

  @override
  String get galleryPicksSkip => 'ข้ามไปก่อน';

  @override
  String galleryPicksAddNamed(String name) {
    return 'เพิ่ม $name';
  }

  @override
  String get galleryPicksBestMatch => 'ตรงที่สุด';

  @override
  String get galleryPicksInside => 'สิ่งที่มีข้างใน';

  @override
  String galleryPicksBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บอต',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สกิล',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count กิจวัตร',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แอป',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksPlugins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ปลั๊กอิน',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สไตล์',
    );
    return '$_temp0';
  }

  @override
  String galleryPicksAdded(String name) {
    return 'เพิ่ม $name แล้ว';
  }

  @override
  String galleryPicksAddedNeedsApps(String name, String apps) {
    return 'เพิ่ม $name แล้ว เชื่อมต่อ $apps ในเมนูแอปเพื่อเสร็จสิ้น';
  }

  @override
  String galleryPicksPending(String name) {
    return 'ผู้ดูแลจะตรวจสอบ $name ก่อนเพิ่ม';
  }

  @override
  String get galleryPolicyTitle => 'แกลเลอรี';

  @override
  String get galleryPolicyRow => 'สิ่งที่สมาชิกที่นี่เพิ่มจากแกลเลอรีได้';

  @override
  String get galleryPolicyMode => 'ผู้ที่เพิ่มได้';

  @override
  String get galleryPolicyOpen => 'เปิดกว้าง';

  @override
  String get galleryPolicyOpenHelp =>
      'ทุกคนที่นี่เพิ่มอะไรก็ได้ที่ไม่ได้ถูกบล็อก';

  @override
  String get galleryPolicyApproval => 'ถามก่อน';

  @override
  String get galleryPolicyApprovalHelp =>
      'การเพิ่มต้องถามผู้ดูแลก่อน สำหรับประเภทที่คุณเลือกด้านล่าง';

  @override
  String get galleryPolicyAllowlist => 'เฉพาะรายการที่อนุญาต';

  @override
  String get galleryPolicyAllowlistHelp =>
      'ผู้คนเพิ่มได้เฉพาะรายการที่อยู่ในรายชื่อที่อนุญาต';

  @override
  String get galleryPolicyApprovalFor => 'ถามก่อนสำหรับ';

  @override
  String get galleryPolicyRunsCode => 'สิ่งที่รันโค้ด';

  @override
  String get galleryPolicyApps => 'สิ่งที่เชื่อมต่อแอป';

  @override
  String get galleryPolicyAll => 'ทุกอย่าง';

  @override
  String get galleryPolicyAllowed => 'อนุญาตแล้ว';

  @override
  String get galleryPolicyAllowedHelp =>
      'เพิ่มโดยไม่ต้องถาม เมื่อเลือก “เฉพาะรายการที่อนุญาต” จะเพิ่มได้เฉพาะรายการเหล่านี้';

  @override
  String get galleryPolicyBlocked => 'บล็อกแล้ว';

  @override
  String get galleryPolicyBlockedHelp => 'ไม่มีใครที่นี่เพิ่มรายการเหล่านี้ได้';

  @override
  String get galleryPolicyAddItem => 'เพิ่มจากแกลเลอรี';

  @override
  String get galleryPolicyNone => 'ยังไม่มีรายการ';

  @override
  String get galleryPolicySearch => 'ค้นหาในแกลเลอรี';

  @override
  String get galleryPolicyNoResults => 'ไม่มีรายการในแกลเลอรีที่ตรงกัน';

  @override
  String get galleryPolicySaved => 'บันทึกกฎแกลเลอรีแล้ว';

  @override
  String galleryPolicyRemove(String name) {
    return 'นำ $name ออก';
  }

  @override
  String get galleryPolicyAdminsOnly =>
      'มีเพียงผู้ดูแลและเจ้าของเท่านั้นที่เปลี่ยนการตั้งค่านี้ได้';

  @override
  String get galleryPolicyWaiting => 'รอการอนุมัติ';

  @override
  String galleryPolicyRequestedBy(String name) {
    return '$name เป็นผู้ขอ';
  }

  @override
  String get galleryPolicyApprove => 'อนุมัติ';

  @override
  String get galleryPolicyDecline => 'ปฏิเสธ';

  @override
  String galleryPolicyApproved(String name) {
    return 'อนุมัติและเพิ่ม $name แล้ว';
  }

  @override
  String galleryPolicyDeclined(String name) {
    return 'ปฏิเสธ $name แล้ว';
  }

  @override
  String galleryPolicyApproveFailed(String name, String error) {
    return 'อนุมัติแล้ว แต่เพิ่ม $name ไม่สำเร็จ $error';
  }

  @override
  String get galleryDigestEmails => 'รายการคัดสรรประจำเดือนจากแกลเลอรี';

  @override
  String get galleryDigestHelp =>
      'สูงสุด 6 สกิล แอป และกิจวัตรใหม่ที่เหมาะกับสิ่งที่คุณใช้ เดือนละครั้ง';

  @override
  String get newsletterTitle => 'อีเมลรายเดือนจาก Casama';

  @override
  String get newsletterHelp =>
      'มีอะไรใหม่และสิ่งที่จะมาเร็ว ๆ นี้ ไม่เกินเดือนละครั้ง';

  @override
  String get newsletterSignUp =>
      'ส่งอีเมลรายเดือนจาก Casama ให้ฉัน: มีอะไรใหม่และสิ่งที่จะมาเร็ว ๆ นี้ ไม่เกินเดือนละครั้ง';

  @override
  String get newsletterCardTitle => 'รับอีเมลรายเดือนจาก Casama ไหม';

  @override
  String get newsletterCardBody =>
      'มีอะไรใหม่และสิ่งที่จะมาเร็ว ๆ นี้ ไม่เกินเดือนละครั้ง ยกเลิกได้ทุกเมื่อ';

  @override
  String get newsletterCardYes => 'ตกลง ส่งมาได้เลย';

  @override
  String get newsletterCardNo => 'ไม่เป็นไร ขอบคุณ';

  @override
  String get newsletterCardDone =>
      'คุณอยู่ในรายชื่อแล้ว ปิดรับได้ทุกเมื่อในการตั้งค่า';

  @override
  String get galleryKindApp => 'แอป';

  @override
  String get galleryKindApps => 'แอป';

  @override
  String get galleryKindBot => 'บอตเริ่มต้น';

  @override
  String get galleryKindBots => 'บอตเริ่มต้น';

  @override
  String get galleryKindRoutine => 'กิจวัตร';

  @override
  String get galleryKindRoutines => 'กิจวัตร';

  @override
  String get galleryKindPlugin => 'ปลั๊กอิน';

  @override
  String get galleryKindPlugins => 'ปลั๊กอิน';

  @override
  String get galleryKindSet => 'ชุดเริ่มต้น';

  @override
  String get galleryKindSets => 'ชุดเริ่มต้น';

  @override
  String get galleryTabBrowse => 'เลือกดู';

  @override
  String get galleryTabInstalled => 'ติดตั้งแล้ว';

  @override
  String get gallerySearchEverything => 'ค้นหาทุกอย่าง';

  @override
  String get galleryNewBadge => 'ใหม่';

  @override
  String get galleryRowPicks => 'คัดสรร';

  @override
  String get galleryRowNew => 'ใหม่';

  @override
  String get galleryRowTrending => 'ยอดฮิตสัปดาห์นี้';

  @override
  String get galleryRowMostUsed => 'ใช้บ่อยที่สุด';

  @override
  String get galleryRowWorksWith => 'ใช้งานร่วมกับสิ่งที่คุณมีได้';

  @override
  String get galleryRowSets => 'ชุดเริ่มต้น';

  @override
  String get galleryRowSeasonal => 'ตามฤดูกาล';

  @override
  String get galleryFilterFree => 'ฟรี';

  @override
  String get galleryFilterPlan => 'ใช้เครดิต';

  @override
  String get galleryFilterSelfHosted => 'ใช้แบบโฮสต์เองได้';

  @override
  String get galleryFilterComputer => 'ต้องใช้คอมพิวเตอร์';

  @override
  String get galleryNoFilterMatches => 'ไม่มีรายการใดตรงกับตัวกรองเหล่านี้';

  @override
  String get galleryClearFilters => 'ล้างตัวกรอง';

  @override
  String get galleryRequestThis => 'ขอให้สร้างสิ่งนี้';

  @override
  String get galleryAskCasama => 'ให้ Casama ช่วยสร้างให้';

  @override
  String galleryAskPrompt(String query) {
    return 'สร้างอะไรให้ฉันสำหรับเรื่องนี้หน่อย: $query';
  }

  @override
  String get galleryAccessTitle => 'สิ่งที่เข้าถึงได้';

  @override
  String galleryAccessReads(String things) {
    return 'อ่าน: $things';
  }

  @override
  String get galleryAccessRunsCode => 'รันโค้ด';

  @override
  String get galleryAccessComputer => 'ใช้คอมพิวเตอร์';

  @override
  String get galleryAccessNothing => 'ไม่อ่านหรือแก้ไขข้อมูลใด ๆ ของคุณ';

  @override
  String get galleryCreditsNone => 'ไม่ใช้เครดิต';

  @override
  String get galleryCreditsLow => 'ใช้เครดิตน้อย';

  @override
  String get galleryCreditsMedium => 'ใช้เครดิตปานกลาง';

  @override
  String get galleryCreditsHigh => 'ใช้เครดิตมาก';

  @override
  String get galleryTryIt => 'ลองใช้งาน';

  @override
  String galleryUsedBy(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้งานโดย $shown คน',
      one: 'ใช้งานโดย 1 คน',
    );
    return '$_temp0';
  }

  @override
  String galleryRunsFinish(int percent) {
    return '$percent% ของรอบการทำงานเสร็จสมบูรณ์';
  }

  @override
  String get galleryAbout => 'เกี่ยวกับ';

  @override
  String get galleryMadeByCasama => 'สร้างโดย Casama';

  @override
  String get galleryMadeByCommunity => 'สร้างโดยชุมชนผู้ใช้';

  @override
  String get galleryMadeReviewed => 'ตรวจสอบแล้ว';

  @override
  String get galleryReviewedHelp => 'ผ่านการทดสอบสำหรับเวอร์ชันนี้แล้ว';

  @override
  String galleryMoreFrom(String name) {
    return 'เพิ่มเติมจาก $name';
  }

  @override
  String galleryVersion(int version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String galleryUpdatedOn(String date) {
    return 'อัปเดตเมื่อ $date';
  }

  @override
  String galleryRemixOf(String name) {
    return 'ดัดแปลงจาก $name';
  }

  @override
  String galleryChangesTitle(String name) {
    return 'สิ่งที่เปลี่ยนใน $name';
  }

  @override
  String get galleryBreaking => 'ทำงานต่างไปจากเดิม';

  @override
  String galleryAuthorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการในแกลเลอรี',
    );
    return '$_temp0';
  }

  @override
  String get galleryAuthorEmpty => 'ยังไม่มีรายการในแกลเลอรีจากผู้สร้างรายนี้';

  @override
  String get galleryInstalledWorkspace => 'ในพื้นที่ทำงานนี้';

  @override
  String get galleryInstalledDevice => 'สไตล์บนอุปกรณ์นี้';

  @override
  String get galleryInstalledEmptyTitle => 'ยังไม่ได้เพิ่มอะไร';

  @override
  String get galleryInstalledEmpty =>
      'สกิล แอป กิจวัตร และสไตล์ที่คุณเพิ่มจากแกลเลอรีจะแสดงที่นี่พร้อมอัปเดต';

  @override
  String get galleryInstalledError => 'โหลดรายการที่ติดตั้งไว้ไม่สำเร็จ';

  @override
  String galleryUpdatesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count อัปเดต',
    );
    return '$_temp0';
  }

  @override
  String get galleryUpdate => 'อัปเดต';

  @override
  String galleryUpdated(String name) {
    return 'อัปเดต $name แล้ว';
  }

  @override
  String galleryUpdateFromTo(int from, int to) {
    return 'เวอร์ชัน $from → $to';
  }

  @override
  String galleryUpdateAskTitle(String name) {
    return 'อัปเดต $name ไหม';
  }

  @override
  String get galleryUpdateAccessHelp => 'เวอร์ชันใหม่ทำอะไรได้มากขึ้นกว่าเดิม:';

  @override
  String get galleryUpdateBreakingHelp =>
      'เวอร์ชันใหม่ทำงานต่างออกไป ควรตรวจสอบหลังอัปเดต';

  @override
  String galleryUpdateNowReads(String things) {
    return 'ตอนนี้อ่าน: $things';
  }

  @override
  String galleryUpdateNowWrites(String action) {
    return 'ตอนนี้ทำได้: $action';
  }

  @override
  String get galleryUpdateNowRunsCode => 'ตอนนี้รันโค้ดได้';

  @override
  String get galleryUpdateNowComputer => 'ตอนนี้ใช้คอมพิวเตอร์ได้';

  @override
  String get galleryRemove => 'นำออก';

  @override
  String galleryRemoveTitle(String name) {
    return 'นำ $name ออกไหม';
  }

  @override
  String get galleryRemoveHelp =>
      'รายการนี้จะถูกนำออกจากพื้นที่ทำงานนี้ คุณเพิ่มใหม่ได้จากแกลเลอรี';

  @override
  String galleryRemoved(String name) {
    return 'นำ $name ออกแล้ว';
  }

  @override
  String get galleryRetired => 'ไม่มีอยู่ในแกลเลอรีแล้ว';

  @override
  String get galleryRetiredReplaced =>
      'ไม่มีอยู่ในแกลเลอรีแล้ว แต่มีรายการทดแทน';

  @override
  String get gallerySeeReplacement => 'ดูรายการทดแทน';

  @override
  String get galleryForgetLook => 'นำออกจากรายการนี้';

  @override
  String galleryWizardTitle(String name) {
    return 'เพิ่ม $name';
  }

  @override
  String get galleryWizardAdd => 'เพิ่ม';

  @override
  String get galleryWizardRequired => 'กรอกข้อมูลนี้';

  @override
  String galleryWizardSetIncludes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รวม $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get galleryWizardNeeds => 'สิ่งที่ต้องใช้';

  @override
  String galleryWizardNeedsSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สกิล เพิ่มให้คุณแล้ว',
    );
    return '$_temp0';
  }

  @override
  String galleryWizardNeedsApps(String apps) {
    return 'แอปที่ต้องเชื่อมต่อ: $apps';
  }

  @override
  String get galleryWizardBot => 'เพิ่มให้บอตตัวไหน';

  @override
  String get galleryWizardPickBot => 'เลือกบอต';

  @override
  String get galleryWizardSetBotHelp =>
      'ตำแหน่งที่เก็บกิจวัตรของชุดนี้ หากไม่เลือก กิจวัตรจะไม่ถูกเพิ่ม';

  @override
  String get galleryWizardSetNotAdded => 'ไม่ได้เพิ่ม';

  @override
  String get galleryWizardNeedsTitle => 'เชื่อมต่อแอปของคุณ';

  @override
  String galleryWizardNeedsHelp(String name) {
    return '$name จะใช้งานได้เมื่อเชื่อมต่อแอปเหล่านี้แล้ว';
  }

  @override
  String get galleryWizardSkillAdded => 'เพิ่มแล้ว';

  @override
  String get galleryWizardConnected => 'เชื่อมต่อแล้ว';

  @override
  String get galleryWizardConnect => 'เชื่อมต่อ';

  @override
  String galleryWizardConnectInApps(String name) {
    return 'เชื่อมต่อ $name ใน การตั้งค่า → แอป';
  }

  @override
  String get galleryWizardContinue => 'ทำต่อ';

  @override
  String get galleryWizardSkip => 'ไว้ทีหลัง';

  @override
  String galleryWizardDoneTitle(String name) {
    return '$name พร้อมใช้งานแล้ว';
  }

  @override
  String get galleryWizardDoneHelp =>
      'คุณจะพบรายการนี้รวมอยู่กับรายการอื่นของคุณ';

  @override
  String galleryWizardDoneMissing(String apps) {
    return 'หากต้องการให้ทำงานได้เต็มที่ ต้องเชื่อมต่อแอปเหล่านี้: $apps';
  }

  @override
  String get galleryWizardPendingTitle => 'รอการอนุมัติ';

  @override
  String get galleryWizardPendingHelp =>
      'พื้นที่ทำงานของคุณต้องถามผู้ดูแลก่อน รายการจะถูกเพิ่มเมื่อผู้ดูแลอนุมัติ';

  @override
  String get galleryRequestsTitle => 'คำขอ';

  @override
  String get galleryRequestsHelp =>
      'ไอเดียสำหรับแกลเลอรี โหวตสิ่งที่คุณต้องการ ผู้สร้างจะเลือกพัฒนาจากอันดับต้น ๆ';

  @override
  String get galleryRequestsLinkHelp => 'ขอสิ่งที่ยังไม่มีที่นี่ หรือร่วมโหวต';

  @override
  String get galleryRequestsTop => 'ยอดนิยม';

  @override
  String get galleryRequestsNew => 'ใหม่';

  @override
  String get galleryRequestsEmpty => 'ยังไม่มีคำขอ เริ่มขอเป็นคนแรกเลย';

  @override
  String get galleryRequestsError => 'โหลดคำขอไม่สำเร็จ';

  @override
  String get galleryRequestNew => 'คำขอใหม่';

  @override
  String get galleryRequestNewHelp =>
      'บอกสิ่งที่คุณอยากให้มีคนสร้าง คำขอที่คล้ายกันจะถูกรวมเข้าด้วยกัน';

  @override
  String get galleryRequestKind => 'ประเภท';

  @override
  String get galleryRequestTitleLabel => 'ควรทำอะไรได้บ้าง';

  @override
  String get galleryRequestTitleLength => 'ใช้ 4 ถึง 80 ตัวอักษร';

  @override
  String get galleryRequestDetails => 'รายละเอียด (ไม่บังคับ)';

  @override
  String get galleryRequestSend => 'ส่งคำขอ';

  @override
  String get galleryRequestSent => 'ส่งคำขอแล้ว';

  @override
  String galleryRequestSimilar(String title) {
    return 'มีคนขอ “$title” ไว้แล้ว คะแนนโหวตของคุณจึงถูกรวมไปยังคำขอนั้น';
  }

  @override
  String get galleryRequestMine => 'ของคุณ';

  @override
  String get galleryRequestVote => 'โหวต';

  @override
  String get galleryRequestOpen => 'เปิดอยู่';

  @override
  String get galleryRequestPlanned => 'วางแผนแล้ว';

  @override
  String get galleryRequestDone => 'เสร็จแล้ว';

  @override
  String get galleryRequestDeclined => 'ไม่รับพิจารณา';

  @override
  String get gallerySubmitStart => 'ส่งไปยังแกลเลอรี';

  @override
  String get gallerySubmissionsLinkHelp =>
      'แชร์สไตล์ สกิล กิจวัตร หรือบอตที่คุณสร้าง';

  @override
  String get gallerySubmitPick => 'คุณต้องการแชร์อะไร';

  @override
  String get gallerySubmitPickHelp =>
      'เลือกสิ่งที่คุณสร้าง ระบบจะตรวจสอบก่อนแสดงในแกลเลอรี';

  @override
  String get galleryLooksMine => 'สไตล์ของคุณ';

  @override
  String get gallerySubmitCurrentScheme => 'ชุดสีที่ใช้อยู่';

  @override
  String get gallerySubmitCurrentWallpaper => 'วอลเปเปอร์ที่ใช้อยู่';

  @override
  String get gallerySubmitMyWallpaper => 'วอลเปเปอร์ของฉัน';

  @override
  String gallerySubmitKindTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'app': 'ส่งแอป',
      'bot': 'ส่งบอตเริ่มต้น',
      'routine': 'ส่งกิจวัตร',
      'plugin': 'ส่งปลั๊กอิน',
      'set': 'ส่งชุดเริ่มต้น',
      'theme': 'ส่งธีม',
      'scheme': 'ส่งชุดสี',
      'wallpaper': 'ส่งวอลเปเปอร์',
      'other': 'ส่งสกิล',
    });
    return '$_temp0';
  }

  @override
  String get gallerySubmitHelp =>
      'ชื่อที่แสดงของคุณจะปรากฏเป็นผู้สร้าง อีเมลของคุณจะไม่มีวันถูกแชร์';

  @override
  String get gallerySubmitName => 'ชื่อ';

  @override
  String get gallerySubmitNameLength => 'ใช้ 1 ถึง 60 ตัวอักษร';

  @override
  String get gallerySubmitTags => 'แท็ก';

  @override
  String get gallerySubmitTagsHelp => 'สูงสุด 6 แท็ก คั่นด้วยจุลภาค';

  @override
  String get gallerySubmitLicense => 'สัญญาอนุญาต';

  @override
  String gallerySubmitRemix(String name) {
    return 'ให้เครดิตต้นฉบับ: $name';
  }

  @override
  String get gallerySubmitRemixUnnamed => 'ให้เครดิตผลงานต้นฉบับจากแกลเลอรี';

  @override
  String get gallerySubmitSend => 'ส่ง';

  @override
  String get gallerySubmitted => 'ส่งเพื่อตรวจสอบแล้ว';

  @override
  String get gallerySubmissionsTitle => 'รายการที่ฉันส่ง';

  @override
  String get gallerySubmissionsHelp =>
      'สิ่งที่คุณส่งไปยังแกลเลอรีและสถานะล่าสุด';

  @override
  String get gallerySubmissionsSent => 'ส่งแล้ว';

  @override
  String get gallerySubmissionsEmpty => 'ยังไม่ได้ส่งอะไร';

  @override
  String get gallerySubmissionsError => 'โหลดรายการที่ส่งไม่สำเร็จ';

  @override
  String get gallerySubmissionOpen => 'อยู่ระหว่างตรวจสอบ';

  @override
  String get gallerySubmissionMerged => 'อยู่ในแกลเลอรีแล้ว';

  @override
  String get gallerySubmissionClosed => 'ไม่ได้รับเลือก';

  @override
  String get gallerySubmissionFailed => 'ส่งไม่สำเร็จ';

  @override
  String get galleryMyItems => 'รายการของคุณในแกลเลอรี';

  @override
  String galleryReportsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายงานที่เปิดอยู่',
    );
    return '$_temp0';
  }

  @override
  String get islandBot => 'บอต';

  @override
  String get islandNeedsOk => 'รอคุณตกลง';

  @override
  String get islandTakeOver => 'อยากให้คุณเข้าควบคุม';

  @override
  String get islandWriting => 'กำลังเขียนคำตอบ';

  @override
  String get islandWorking => 'กำลังทำงาน';

  @override
  String get islandFinished => 'เสร็จแล้ว';

  @override
  String get islandStoppedProblem => 'หยุดทำงานเพราะมีปัญหา';

  @override
  String get islandOnThisMac => 'บน Mac เครื่องนี้';

  @override
  String get islandStale => 'เปิด Casama เพื่อดูข้อมูลล่าสุด';

  @override
  String get islandOpen => 'เปิด';

  @override
  String get islandStop => 'หยุด';

  @override
  String get islandAllow => 'อนุญาต';

  @override
  String get islandDeny => 'ปฏิเสธ';

  @override
  String get islandReview => 'ตรวจสอบ';

  @override
  String get islandNothing => 'ยังไม่มีบอตทำงานอยู่ตอนนี้';

  @override
  String get islandQuickAsk => 'ถามด่วน…';

  @override
  String get islandOpenCasama => 'เปิด Casama';

  @override
  String get islandSettings => 'การตั้งค่า…';

  @override
  String get islandQuit => 'ปิด Casama';

  @override
  String get islandAskHint => 'ถามบอต…';

  @override
  String get islandNeedsYou => 'รอคุณ';

  @override
  String get islandDropHere => 'วางเพื่อถามบอต';

  @override
  String get siriSignedOut => 'ลงชื่อเข้าใช้ Casama ก่อน';

  @override
  String get siriOpenToFinish => 'เปิด Casama เพื่อทำต่อให้เสร็จ';

  @override
  String get siriTooMany =>
      'ถามบ่อยเกินไปในหนึ่งนาที เปิด Casama เพื่อใช้งานต่อ';

  @override
  String get siriNoCredits =>
      'เครดิตของคุณหมดแล้ว เปิด Casama เพื่อเพิ่มเครดิต';

  @override
  String get siriOffline => 'Casama เชื่อมต่ออินเทอร์เน็ตไม่ได้ในขณะนี้';

  @override
  String siriNeedsYou(String bot) {
    return '$bot รอคุณตกลงก่อน เปิด Casama เพื่อตรวจสอบ';
  }

  @override
  String siriBotFailed(String bot) {
    return '$bot พบปัญหา เปิด Casama เพื่อดูว่าเกิดอะไรขึ้น';
  }

  @override
  String siriRepliedHidden(String bot) {
    return '$bot ตอบแล้ว เปิด Casama เพื่ออ่าน';
  }

  @override
  String siriStillWorking(String bot) {
    return '$bot ยังทำงานนี้อยู่ คุณจะได้รับการแจ้งเตือนเมื่อเสร็จ';
  }

  @override
  String siriAnsweredBy(String bot) {
    return '$bot ตอบแล้ว';
  }

  @override
  String siriRoutineStarted(String routine) {
    return 'เริ่ม $routine แล้ว';
  }

  @override
  String get siriNothingNeedsYou => 'ยังไม่มีรายการที่รอคุณตอนนี้';

  @override
  String siriThingsNeedYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count รายการรอคุณอยู่',
      one: 'มี 1 รายการรอคุณอยู่',
    );
    return '$_temp0';
  }

  @override
  String siriNeedsYouBots(String bots) {
    return 'รอคุณอยู่: $bots';
  }

  @override
  String get siriComputersUnavailable =>
      'คอมพิวเตอร์ไม่พร้อมใช้งานสำหรับบัญชีนี้';

  @override
  String get siriNoComputers => 'คุณยังไม่มีคอมพิวเตอร์ในพื้นที่ทำงานนี้';

  @override
  String siriStartingComputer(String computer) {
    return 'กำลังเริ่ม $computer';
  }

  @override
  String get siriComputerFailed => 'เริ่มคอมพิวเตอร์ไม่สำเร็จในขณะนี้';

  @override
  String get siriWhichBotToStop => 'ให้หยุดบอตตัวไหน';

  @override
  String get siriBotNotRunning => 'บอตนั้นไม่ได้ทำงานอยู่ในขณะนี้';

  @override
  String get siriStopped => 'หยุดแล้ว';

  @override
  String get siriStopFailed => 'หยุดบอตไม่สำเร็จในขณะนี้';

  @override
  String get focusFilterShowingAll => 'ฟิลเตอร์โฟกัส · แสดงทั้งหมด';

  @override
  String focusFilterShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ฟิลเตอร์โฟกัส · แสดง $count',
    );
    return '$_temp0';
  }

  @override
  String get under13Title => 'Casama สำหรับผู้ที่มีอายุ 13 ปีขึ้นไป';

  @override
  String get under13Body =>
      'บัญชีนี้ใช้งาน Casama ไม่ได้ตามช่วงอายุที่แจ้งไว้ คุณออกจากระบบ หรือส่งออกข้อมูลของคุณจากบัญชีอื่นได้';

  @override
  String get siriSpotlightSetting => 'แสดงใน Spotlight และ Siri';

  @override
  String get siriSpotlightSettingHelp =>
      'ชื่อบอต ชื่อกิจวัตร และชื่อแชทจะปรากฏใน Spotlight และ Siri บนอุปกรณ์นี้ โดยไม่แสดงข้อความในแชท ตัวเลือกนี้จะปิดเมื่อเปิดล็อกแอป';

  @override
  String get geminiSetting => 'ให้ Gemini ใช้ Casama';

  @override
  String get geminiSettingHelp =>
      'เมื่อคุณสั่งให้ Gemini ใช้ Casama ก็จะถามบอต ดูสิ่งที่รอคุณ และรันกิจวัตรของคุณบนโทรศัพท์เครื่องนี้ได้ โดยจะไม่อนุมัติอะไรแทนคุณ และคำขอจะเปิดที่นี่ คำตอบจะถูกซ่อนในพื้นที่ทำงานส่วนตัว เมื่อเปิด “ซ่อนข้อความตอบกลับ” หรือเปิดล็อกแอป';

  @override
  String get geminiOff =>
      'ปิดการใช้งาน Gemini สำหรับ Casama บนโทรศัพท์เครื่องนี้อยู่ เปิดใช้งานได้ใน Casama: การตั้งค่า ความเป็นส่วนตัว';

  @override
  String get islandBotWorking => 'มีบอตกำลังทำงาน';

  @override
  String get islandOnThisComputer => 'บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get islandOnACall => 'กำลังโทร';

  @override
  String get islandStartElsewhere => 'บอตที่คุณเริ่มจากที่อื่น';

  @override
  String get islandStartElsewhereHelp =>
      'แสดงสิ่งที่คุณเริ่มบนอุปกรณ์อื่น เช่น Mac บนหน้าจอล็อกของโทรศัพท์เครื่องนี้ด้วย';

  @override
  String get islandBotsAtWork => 'บอตที่กำลังทำงาน';

  @override
  String islandSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ขั้นตอน',
    );
    return '$_temp0';
  }

  @override
  String get showBotsInNotch => 'แสดงบอตในรอยบาก';

  @override
  String get showBotsInNotchHelp =>
      'สิ่งที่บอตของคุณทำอยู่ รอบบริเวณกล้อง ไอคอนแถบเมนูจะแสดงอยู่แล้วไม่ว่าจะเปิดหรือไม่';

  @override
  String get notchOnHover => 'เปิดรอยบากเมื่อชี้เมาส์';

  @override
  String get notchOnHoverHelp => 'ปิดอยู่: คลิกที่รอยบากเพื่อเปิด';

  @override
  String get sitePublishToWeb => 'เผยแพร่บนเว็บ';

  @override
  String get sitePublishToWebHelp => 'ตั้งที่อยู่เว็บของตัวเอง';

  @override
  String get siteAddressName => 'ชื่อที่อยู่';

  @override
  String get siteAddressRules =>
      'ตัวอักษรพิมพ์เล็ก ตัวเลข และขีดกลาง 3 ถึง 40 ตัว เริ่มต้นและลงท้ายด้วยตัวอักษรหรือตัวเลข';

  @override
  String get siteAddressChecking => 'กำลังตรวจสอบ…';

  @override
  String get siteAddressAvailable => 'ใช้ได้';

  @override
  String get siteAddressTaken => 'ชื่อนี้ใช้งานไม่ได้';

  @override
  String get siteAnyoneCanOpen => 'ทุกคนที่มีที่อยู่นี้จะเปิดดูได้';

  @override
  String get sitePublish => 'เผยแพร่';

  @override
  String get siteOnTheWeb => 'บนเว็บ';

  @override
  String get siteSearchEngines => 'ให้เครื่องมือค้นหาค้นพบได้';

  @override
  String get siteSearchEnginesHelp =>
      'แสดงรายการใน Google และเครื่องมือค้นหาอื่น';

  @override
  String get siteSearchEnginesPaid => 'ต้องใช้แพ็กเกจแบบชำระเงิน';

  @override
  String get siteUseOwnDomain => 'ใช้โดเมนของคุณเอง';

  @override
  String get siteUnpublish => 'เลิกเผยแพร่';

  @override
  String get siteUnpublishTitle => 'เลิกเผยแพร่เว็บไซต์นี้ไหม';

  @override
  String get siteUnpublishBody =>
      'เว็บไซต์จะหยุดเปิดที่ที่อยู่เว็บของมัน แต่จะยังคงอยู่ในคลังของคุณ';

  @override
  String get siteHostLive => 'ออนไลน์';

  @override
  String get siteHostWaitingForDns => 'กำลังรอ DNS';

  @override
  String get siteHostGettingCertificate => 'กำลังรับใบรับรอง';

  @override
  String get siteHostNeedsAttention => 'ต้องตรวจสอบ';

  @override
  String get siteHostPaused => 'หยุดชั่วคราว';

  @override
  String get siteHostSuspended => 'ถูกระงับ';

  @override
  String get settingsDomains => 'โดเมน';

  @override
  String get settingsDomainsHelp =>
      'เปิดเว็บไซต์ของคุณบนโดเมนที่คุณเป็นเจ้าของ';

  @override
  String get settingsSearchHint => 'ค้นหาการตั้งค่า';

  @override
  String settingsSearchNone(String query) {
    return 'ไม่มีการตั้งค่าที่ตรงกับ “$query”';
  }

  @override
  String get domainsEmpty =>
      'เชื่อมต่อโดเมนที่คุณเป็นเจ้าของ เช่น bakery.com แล้วเว็บไซต์ของคุณจะเปิดที่นั่น';

  @override
  String get domainsConnectOwn => 'เชื่อมต่อโดเมนที่คุณเป็นเจ้าของ';

  @override
  String get domainStateLive => 'ออนไลน์';

  @override
  String get domainStateWaitingDns => 'กำลังรอ DNS';

  @override
  String get domainStateWaitingCert => 'กำลังรับใบรับรอง';

  @override
  String get domainStatePaused => 'หยุดชั่วคราว';

  @override
  String get domainStateNeedsAttention => 'ต้องตรวจสอบ';

  @override
  String get domainNoSite => 'ยังไม่มีเว็บไซต์';

  @override
  String get domainConnectField => 'โดเมนของคุณ';

  @override
  String get domainConnectHelp =>
      'พิมพ์เช่น bakery.com, www.bakery.com หรือ shop.bakery.com';

  @override
  String get domainConnectSite => 'เว็บไซต์ที่จะแสดง';

  @override
  String get domainSiteNone => 'ไม่มี';

  @override
  String get domainSiteNoneHelp => 'โดเมนจะไม่แสดงอะไรจนกว่าคุณจะเลือกเว็บไซต์';

  @override
  String get domainConnect => 'เชื่อมต่อ';

  @override
  String get domainClaimTitle => 'แสดงความเป็นเจ้าของ';

  @override
  String get domainClaimBody =>
      'พื้นที่ทำงานอื่นเชื่อมต่อโดเมนนี้อยู่ เพิ่มระเบียนนี้เพื่อยืนยันว่าเป็นของคุณ แล้วแตะ “เชื่อมต่อ” อีกครั้ง';

  @override
  String get domainRecordType => 'ประเภท';

  @override
  String get domainRecordName => 'ชื่อ';

  @override
  String get domainRecordValue => 'ค่า';

  @override
  String get domainSite => 'เว็บไซต์';

  @override
  String get domainPickSite => 'เลือกเว็บไซต์';

  @override
  String get domainHosts => 'ที่อยู่';

  @override
  String get domainPrimary => 'หลัก';

  @override
  String get domainPrimaryHelp =>
      'ผู้เข้าชมจะมาที่หน้านี้ ส่วนที่อยู่อื่นจะส่งต่อมายังที่นี่';

  @override
  String get domainMakePrimary => 'ตั้งเป็นหลัก';

  @override
  String get domainRecordsTitle => 'ระเบียนที่ต้องเพิ่ม';

  @override
  String get domainRecordsAtCloudflare =>
      'เพิ่มระเบียนเหล่านี้ที่ Cloudflare โดยตั้งค่าระเบียนเป็น DNS only';

  @override
  String domainRecordsAt(String provider) {
    return 'เพิ่มระเบียนเหล่านี้ในการตั้งค่า DNS ของคุณที่ $provider';
  }

  @override
  String get domainRecordsGeneric =>
      'เพิ่มระเบียนเหล่านี้ในที่จัดการ DNS ของโดเมน ซึ่งมักจะเป็นบริษัทที่คุณซื้อโดเมนมา';

  @override
  String get domainRecordsNone => 'ไม่ต้องเพิ่มอะไร คุณพร้อมแล้ว';

  @override
  String get domainRecordOptional => 'ไม่บังคับ';

  @override
  String domainRecordForward(String from, String to) {
    return 'เปิดการส่งต่อจาก $from ไปยัง $to ที่บริษัทที่คุณซื้อโดเมนมา';
  }

  @override
  String get domainRecordFound => 'พบแล้ว';

  @override
  String get domainRecordNotFound => 'ยังไม่พบ';

  @override
  String get domainCheckAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String get domainCheckTooSoon =>
      'เพิ่งตรวจสอบไป ลองอีกครั้งในอีกไม่กี่วินาที';

  @override
  String get domainChecksItself =>
      'เราจะตรวจสอบให้อัตโนมัติด้วย คุณออกจากหน้าจอนี้ได้';

  @override
  String get domainHistory => 'ประวัติ';

  @override
  String get domainEventConnected => 'เชื่อมต่อแล้ว';

  @override
  String get domainEventProved => 'พบระเบียนแล้ว';

  @override
  String get domainEventLive => 'ออนไลน์';

  @override
  String get domainEventNeedsDns => 'ยังรอ DNS อยู่';

  @override
  String get domainEventFailed => 'ตั้งค่าไม่สำเร็จ';

  @override
  String get domainEventDisconnected =>
      'ระเบียนถูกลบออก จึงตัดการเชื่อมต่อแล้ว';

  @override
  String get domainEventPaused => 'หยุดชั่วคราว: แพ็กเกจของคุณไม่ครอบคลุม';

  @override
  String get domainEventResumed => 'กลับมาเปิดใช้งานแล้ว';

  @override
  String get domainEventRemoved => 'ตัดการเชื่อมต่อแล้ว';

  @override
  String get domainEventClaim => 'ขอให้ยืนยันความเป็นเจ้าของ';

  @override
  String get domainEventClaimAttempt =>
      'พื้นที่ทำงานอื่นพยายามเชื่อมต่อโดเมนนี้';

  @override
  String get domainEventOverLimit => 'เกินขีดจำกัดของแพ็กเกจคุณ';

  @override
  String get domainEventSuspended => 'ถูกระงับ';

  @override
  String get domainEventOther => 'อัปเดตแล้ว';

  @override
  String domainDisconnectTitle(String name) {
    return 'ตัดการเชื่อมต่อ $name ไหม';
  }

  @override
  String get domainDisconnectBody =>
      'เว็บไซต์ของคุณจะหยุดเปิดที่โดเมนนี้ คุณลบระเบียนออกที่ผู้ให้บริการ DNS ของคุณได้ในภายหลัง';

  @override
  String get domainsFind => 'ค้นหาโดเมน';

  @override
  String get domainsEmptyBuy =>
      'ซื้อโดเมนสำหรับเว็บไซต์ของคุณ หรือเชื่อมต่อโดเมนที่คุณเป็นเจ้าของ';

  @override
  String get domainFindField => 'ชื่อหรือคำค้นหาสั้น ๆ';

  @override
  String get domainFindHint => 'เบเกอรี';

  @override
  String get domainFindHelp => 'ราคาเป็นรายปีและยังไม่รวมภาษี';

  @override
  String get domainFindNone => 'ไม่พบชื่อโดเมน ลองใช้คำอื่น';

  @override
  String get domainFindNotOffered =>
      'การซื้อโดเมนยังไม่พร้อมใช้งานในแอปนี้ คุณยังเชื่อมต่อโดเมนที่คุณเป็นเจ้าของได้';

  @override
  String domainPricePerYear(String price) {
    return '$price ต่อปี (ยังไม่รวมภาษี)';
  }

  @override
  String domainRenewsAt(String price) {
    return 'ต่ออายุที่ $price';
  }

  @override
  String get domainReasonTaken => 'มีคนใช้แล้ว';

  @override
  String get domainReasonPremium => 'ชื่อพรีเมียม ไม่มีจำหน่ายที่นี่';

  @override
  String get domainReasonNotSold => 'ไม่มีจำหน่ายที่นี่';

  @override
  String get domainBuy => 'ซื้อ';

  @override
  String domainBuyTitle(String name) {
    return 'ซื้อ $name';
  }

  @override
  String domainBuyPrice(String price, String renew) {
    return 'ปีแรก $price จากนั้น $renew ต่อปี (ยังไม่รวมภาษี)';
  }

  @override
  String get domainBuyFinal =>
      'เมื่อจดทะเบียนโดเมนแล้ว จะไม่สามารถขอคืนเงินได้ หากจดทะเบียนไม่สำเร็จ คุณจะได้รับเงินคืนเต็มจำนวน';

  @override
  String get domainBuyTerms => 'ฉันยอมรับข้อกำหนดของโดเมน';

  @override
  String get domainBuyReadTerms => 'อ่านข้อกำหนด';

  @override
  String get domainRenewAuto => 'ต่ออายุอัตโนมัติ';

  @override
  String get domainRenewAutoHelp =>
      'เรียกเก็บเงินจากวิธีการชำระเงินที่บันทึกไว้ประมาณ 2 สัปดาห์ก่อนหมดอายุ';

  @override
  String get domainBuySite => 'เว็บไซต์ที่จะแสดง';

  @override
  String get domainBuyPayInBrowser =>
      'ชำระเงินในเบราว์เซอร์ให้เสร็จสิ้น หน้าจอนี้จะอัปเดตตาม';

  @override
  String get domainContactTitle => 'ข้อมูลติดต่อ';

  @override
  String get domainContactHelp =>
      'บุคคลหรือธุรกิจที่จดทะเบียนโดเมนในนามนั้น นายทะเบียนจะเก็บข้อมูลนี้เป็นส่วนตัว';

  @override
  String get domainContactFirstName => 'ชื่อ';

  @override
  String get domainContactLastName => 'นามสกุล';

  @override
  String get domainContactOrganization => 'ธุรกิจ (ไม่บังคับ)';

  @override
  String get domainContactAddress1 => 'ที่อยู่';

  @override
  String get domainContactAddress2 => 'ที่อยู่บรรทัดที่ 2 (ไม่บังคับ)';

  @override
  String get domainContactCity => 'เมือง';

  @override
  String get domainContactState => 'รัฐหรือภูมิภาค';

  @override
  String get domainContactZip => 'รหัสไปรษณีย์';

  @override
  String get domainContactCountry => 'รหัสประเทศ';

  @override
  String get domainContactCountryHint => 'US';

  @override
  String get domainContactPhone => 'โทรศัพท์';

  @override
  String get domainContactPhoneHint => '+1 415 555 0100';

  @override
  String get domainContactEmail => 'อีเมล';

  @override
  String get domainContactRequired => 'จำเป็น';

  @override
  String get domainContactCountryInvalid => 'ใช้รหัสประเทศ 2 ตัวอักษร เช่น US';

  @override
  String get domainContactPhoneInvalid => 'ใช้รูปแบบสากล เช่น +1 415 555 0100';

  @override
  String get domainContactEmailInvalid => 'กรอกอีเมลที่ถูกต้อง';

  @override
  String get domainContactSave => 'บันทึก';

  @override
  String get domainContactSaved => 'บันทึกข้อมูลติดต่อแล้ว';

  @override
  String get domainContactChangeNote =>
      'การเปลี่ยนแปลงจะมีผลกับทุกโดเมนที่พื้นที่ทำงานนี้ซื้อไว้ และต้องยืนยันอีเมลใหม่อีกครั้ง';

  @override
  String get domainOrderTitle => 'คำสั่งซื้อของคุณ';

  @override
  String get domainOrderWaitingPayment => 'กำลังรอการชำระเงินในเบราว์เซอร์';

  @override
  String domainOrderRegistering(String name) {
    return 'กำลังจดทะเบียน $name…';
  }

  @override
  String domainOrderSettingUp(String name) {
    return 'กำลังตั้งค่า $name…';
  }

  @override
  String domainOrderRefunding(String name) {
    return 'จดทะเบียน $name ไม่ได้ กำลังคืนเงินให้…';
  }

  @override
  String domainOrderRefunded(String name) {
    return 'จดทะเบียน $name ไม่ได้ จึงคืนเงินให้เต็มจำนวนแล้ว';
  }

  @override
  String get domainOrderAbandoned =>
      'ยังไม่ได้ชำระเงินในรายการนี้ จึงไม่มีการเรียกเก็บเงิน';

  @override
  String get domainOrderNeedsAttention =>
      'คำสั่งซื้อนี้เกิดข้อผิดพลาด เราได้รับแจ้งแล้วและจะช่วยจัดการให้';

  @override
  String domainOrderDone(String name) {
    return '$name เป็นของคุณแล้ว';
  }

  @override
  String get domainOrderLeave =>
      'ออกจากหน้านี้ได้เลย แล้วเราจะแจ้งให้ทราบเมื่อพร้อม';

  @override
  String get domainOrderBack => 'กลับไปที่โดเมน';

  @override
  String domainRenewsOn(String date) {
    return 'ต่ออายุวันที่ $date';
  }

  @override
  String domainExpiresOn(String date) {
    return 'หมดอายุวันที่ $date';
  }

  @override
  String domainRenewPrice(String price) {
    return '$price ต่อปี (ยังไม่รวมภาษี)';
  }

  @override
  String get domainRenewNow => 'ต่ออายุตอนนี้';

  @override
  String get domainRenewPayInBrowser =>
      'ชำระเงินให้เสร็จในเบราว์เซอร์ วันที่ใหม่จะแสดงที่นี่หลังชำระเรียบร้อย';

  @override
  String get domainRenewCharged =>
      'ต่ออายุแล้ว วันที่ใหม่จะแสดงที่นี่ในอีกสักครู่';

  @override
  String get domainRegistration => 'การจดทะเบียน';

  @override
  String domainExpired(String date) {
    return 'หมดอายุเมื่อวันที่ $date ต่ออายุภายใน 25 วันนับจากวันนั้นเพื่อเก็บโดเมนไว้';
  }

  @override
  String get domainLapsed =>
      'โดเมนนี้พ้นระยะต่ออายุแล้ว ติดต่อฝ่ายสนับสนุนเพื่อสอบถามเรื่องการกู้คืนได้ แต่ไม่สามารถรับประกันว่าจะกู้คืนได้';

  @override
  String get domainSuspendedLine =>
      'โดเมนนี้ถูกระงับชั่วคราว ติดต่อฝ่ายสนับสนุนเพื่อสอบถามสาเหตุได้';

  @override
  String get domainVerifyTitle => 'ยืนยันอีเมลผู้จดทะเบียน';

  @override
  String get domainVerifyBody =>
      'นายทะเบียนโดเมนส่งอีเมลไปยังที่อยู่ของผู้จดทะเบียนแล้ว เปิดอีเมลเพื่อยืนยัน ไม่อย่างนั้นโดเมนจะหยุดทำงาน';

  @override
  String get domainVerifySendAgain => 'ส่งอีกครั้ง';

  @override
  String get domainVerifySent => 'ส่งแล้ว เช็กกล่องข้อความของผู้จดทะเบียน';

  @override
  String get domainDnsRecords => 'ระเบียน DNS';

  @override
  String get domainDnsRecordsHelp => 'อีเมล ซับโดเมน และการตรวจสอบเว็บไซต์';

  @override
  String get domainMoveOut => 'ย้ายไปนายทะเบียนอื่น';

  @override
  String domainMoveOutAfter(String date) {
    return 'ย้ายได้หลังวันที่ $date';
  }

  @override
  String get domainMoveOutHelp => 'รับรหัสย้ายโดเมนสำหรับนายทะเบียนอื่น';

  @override
  String domainMoveOutTitle(String name) {
    return 'ย้าย $name ไหม';
  }

  @override
  String domainMoveOutBody(String name) {
    return 'ขั้นตอนนี้จะปลดล็อกโดเมนและแสดงรหัสย้ายเพียงครั้งเดียว พิมพ์ $name เพื่อยืนยัน';
  }

  @override
  String get domainMoveOutConfirm => 'รับรหัสย้ายโดเมน';

  @override
  String domainMoveOutLocked(String date) {
    return 'ย้ายได้หลังวันที่ $date';
  }

  @override
  String get domainTransferCodeTitle => 'รหัสย้ายโดเมน';

  @override
  String get domainTransferCodeBody =>
      'นำรหัสนี้ไปให้นายทะเบียนใหม่ รหัสจะแสดงแค่ครั้งนี้เท่านั้น คัดลอกเก็บไว้เลย';

  @override
  String get domainTransferCode => 'รหัส';

  @override
  String get domainUnlocked => 'ปลดล็อกสำหรับย้ายแล้ว';

  @override
  String get domainLockAgain => 'ล็อกอีกครั้ง';

  @override
  String get domainLocked => 'ล็อกอีกครั้งแล้ว';

  @override
  String get domainReauthTitle => 'เข้าสู่ระบบอีกครั้ง';

  @override
  String get domainReauthSendCode => 'ส่งรหัสมาทางอีเมล';

  @override
  String domainReauthCodeSent(String email) {
    return 'ส่งรหัสไปที่ $email แล้ว';
  }

  @override
  String get domainReauthCode => 'รหัสจากอีเมล';

  @override
  String get domainReauthSignIn => 'เข้าสู่ระบบ';

  @override
  String get domainReauthSignOut =>
      'ออกจากระบบแล้วเข้าสู่ระบบใหม่ จากนั้นลองอีกครั้ง';

  @override
  String get dnsRecordsEmpty => 'ยังไม่มีระเบียน';

  @override
  String get dnsRecordAdd => 'เพิ่มระเบียน';

  @override
  String get dnsRecordEdit => 'แก้ไขระเบียน';

  @override
  String get dnsRecordManaged => 'ใช้สำหรับเว็บไซต์ Casama ของคุณ';

  @override
  String get dnsRecordType => 'ประเภท';

  @override
  String get dnsRecordHost => 'ชื่อ';

  @override
  String dnsRecordHostHelp(String name) {
    return 'เว้นว่างไว้สำหรับ $name โดยตรง หรือพิมพ์ www, shop…';
  }

  @override
  String get dnsRecordAnswer => 'ค่า';

  @override
  String get dnsRecordTtl => 'TTL (วินาที)';

  @override
  String get dnsRecordPriority => 'ลำดับความสำคัญ';

  @override
  String get dnsRecordSave => 'บันทึก';

  @override
  String get dnsRecordDeleteTitle => 'ลบระเบียนนี้ไหม';

  @override
  String dnsRecordDeleteBody(String type, String host, String answer) {
    return '$type $host → $answer';
  }

  @override
  String get dnsRecordTtlInvalid => '300 วินาทีขึ้นไป';

  @override
  String get dnsRecordAnswerRequired => 'ต้องกรอก';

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
  String get deleteAccountDomains => 'โดเมนที่ซื้อไว้ในพื้นที่ทำงาน';

  @override
  String get deleteAccountDomainsBody =>
      'โดเมนเหล่านี้จะยังจดทะเบียนอยู่จนกว่าจะหมดอายุ แต่จะไม่ต่ออายุอัตโนมัติ และเว็บไซต์ที่ใช้โดเมนจะออฟไลน์';

  @override
  String get whatsNew010Sites =>
      'นำหน้าเว็บขึ้นออนไลน์ด้วยที่อยู่เฉพาะของตัวเอง และใช้โดเมนของคุณเองได้';

  @override
  String get inAppAlertOpen => 'เปิด';

  @override
  String get pushPrefsTitle => 'การแจ้งเตือน';

  @override
  String get pushPrefsHelp =>
      'เลือกเรื่องที่จะแจ้งเตือนไปยังอุปกรณ์ ทุกอย่างจะยังอยู่ในกล่องข้อความเหมือนเดิม';

  @override
  String get pushAllOn => 'เปิดทั้งหมด';

  @override
  String pushKindOff(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'replies': 'ปิดคำตอบแล้ว',
      'needsYou': 'ปิดรอคุณแล้ว',
      'routines': 'ปิดกิจวัตรและข้อมูลสรุปแล้ว',
      'suggestions': 'ปิดคำแนะนำและข้อความทักทายแล้ว',
      'other': 'ปิดบัญชีแล้ว',
    });
    return '$_temp0';
  }

  @override
  String pushSomeOff(int count) {
    return 'ปิด $count ประเภท';
  }

  @override
  String get pushReplies => 'คำตอบ';

  @override
  String get pushRepliesHelp =>
      'เมื่อบอตตอบสิ่งที่คุณถามไว้ ในกรณีที่คุณออกจากหน้าแชตไปแล้ว';

  @override
  String get pushNeedsYou => 'รอคุณ';

  @override
  String get pushNeedsYouHelp =>
      'การอนุมัติ รหัสผ่าน และการเข้าควบคุมที่บอตกำลังรอคุณอยู่';

  @override
  String get pushNeedsYouOffWarning => 'ปิดอยู่: บอตจะรอจนกว่าคุณจะเปิดแอป';

  @override
  String get pushRoutines => 'กิจวัตรและข้อมูลสรุป';

  @override
  String get pushRoutinesHelp => 'ผลลัพธ์ของกิจวัตรและข้อมูลสรุปตอนเช้าของคุณ';

  @override
  String get pushSuggestions => 'คำแนะนำและข้อความทักทาย';

  @override
  String get pushSuggestionsHelp => 'สิ่งที่บอตเสนอทำให้คุณ';

  @override
  String get pushAccount => 'บัญชี';

  @override
  String get pushAccountHelp => 'เครดิตใกล้หมด โปรเจกต์ และเซิร์ฟเวอร์ของคุณ';

  @override
  String get pushHideReplyText => 'ซ่อนข้อความตอบกลับ';

  @override
  String get pushHideReplyTextHelp =>
      'การแจ้งเตือนจะบอกแค่ว่าบอตตอบกลับแล้ว โดยไม่แสดงข้อความ';

  @override
  String get reactToMessage => 'แสดงความรู้สึก';

  @override
  String get moreReactions => 'ความรู้สึกเพิ่มเติม';

  @override
  String get reactionsTitle => 'การแสดงความรู้สึก';

  @override
  String get reactionsAll => 'ทั้งหมด';

  @override
  String get reactionsYou => 'คุณ';

  @override
  String get reactionsTapToRemove => 'แตะเพื่อลบ';

  @override
  String get reactionsNone => 'ยังไม่มีการแสดงความรู้สึก';

  @override
  String get reactionsLoadFailed => 'โหลดรายชื่อผู้แสดงความรู้สึกไม่ได้';

  @override
  String get searchEmoji => 'ค้นหาอีโมจิ';

  @override
  String reactionChip(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รีแอ็กชัน',
    );
    return '$emoji, $_temp0';
  }

  @override
  String reactionChipMine(String emoji, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รีแอ็กชัน',
    );
    return '$emoji, $_temp0 รวมถึงของคุณ';
  }

  @override
  String reactionQuick(String emoji) {
    return 'แสดงความรู้สึกด้วย $emoji';
  }

  @override
  String reactionRemove(String emoji) {
    return 'ลบความรู้สึก $emoji ของคุณ';
  }

  @override
  String get packsShelfTitle => 'ชุดรวม';

  @override
  String get packsShelfHelp =>
      'บอต สกิล และกิจวัตรที่ทำงานร่วมกัน เพิ่มได้ในครั้งเดียว';

  @override
  String get packReviewed => 'ตรวจสอบแล้ว';

  @override
  String get packNotReviewed => 'Casama ยังไม่ได้ตรวจสอบ';

  @override
  String packCountBots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บอต',
    );
    return '$_temp0';
  }

  @override
  String packCountSkills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สกิล',
    );
    return '$_temp0';
  }

  @override
  String packCountRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count กิจวัตร',
    );
    return '$_temp0';
  }

  @override
  String packCountApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แอป',
    );
    return '$_temp0';
  }

  @override
  String packCountLooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สไตล์',
    );
    return '$_temp0';
  }

  @override
  String packCountTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เครื่องมือ',
    );
    return '$_temp0';
  }

  @override
  String packCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get packStarterSet => 'ชุดเริ่มต้น';

  @override
  String get packAddFromLink => 'เพิ่มชุดรวมจากลิงก์';

  @override
  String get packAddFromLinkHelp =>
      'วางลิงก์ GitHub ของชุดรวมแล้วดูก่อนว่าจะเพิ่มอะไรบ้าง';

  @override
  String get packAddFromFile => 'เพิ่มจากไฟล์';

  @override
  String get packAddFromFileHelp => 'เลือกไฟล์ .zip ของชุดรวม';

  @override
  String get packLinkLabel => 'ลิงก์ GitHub';

  @override
  String get packFileUnreadable => 'ไฟล์นั้นไม่ใช่ไฟล์ .zip ของชุดรวม';

  @override
  String get packFileTooBig => 'ไฟล์นั้นใหญ่เกินไปสำหรับชุดรวม';

  @override
  String packSource(String where, String commit) {
    return '$where ที่ $commit';
  }

  @override
  String get packFromFile => 'จากไฟล์';

  @override
  String get packFromShare => 'แชร์กับคุณ';

  @override
  String get packAlreadyHere => 'พื้นที่ทำงานนี้มีชุดรวมนี้อยู่แล้ว';

  @override
  String get packOpenInstalled => 'ดูชุดรวมที่ติดตั้งแล้ว';

  @override
  String get packAdd => 'เพิ่มชุดรวม';

  @override
  String packWizardTitle(String name) {
    return 'เพิ่ม $name';
  }

  @override
  String get packWhatsInside => 'สิ่งที่อยู่ข้างใน';

  @override
  String get packWhatsInsideHelp => 'ติ๊กออกได้ถ้าไม่ต้องการรายการไหน';

  @override
  String get packSectionBots => 'บอต';

  @override
  String get packSectionSkills => 'สกิล';

  @override
  String get packSectionRoutines => 'กิจวัตร';

  @override
  String get packSectionApps => 'แอป';

  @override
  String get packSectionLooks => 'สไตล์';

  @override
  String get packSectionIncludes => 'จากแกลเลอรี';

  @override
  String get packSectionTools => 'เครื่องมือ';

  @override
  String get packSkillRunsScripts => 'รันสคริปต์บนคอมพิวเตอร์ของบอต';

  @override
  String get packSkillForWorkspace => 'สำหรับทั้งพื้นที่ทำงาน';

  @override
  String packRoutineRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รันประมาณสัปดาห์ละ $count ครั้ง',
      one: 'รันประมาณสัปดาห์ละ 1 ครั้ง',
      zero: 'รันเป็นครั้งคราว',
    );
    return '$_temp0';
  }

  @override
  String packAppHost(String host) {
    return 'ติดต่อกับ $host';
  }

  @override
  String packToolRemote(String url) {
    return 'เชื่อมต่อกับ $url';
  }

  @override
  String get packIncludeMissing => 'ไม่พบในแกลเลอรี';

  @override
  String get packLookHelp => 'ใช้บนอุปกรณ์นี้ได้หลังเพิ่มแล้ว';

  @override
  String get packNothingTicked => 'เลือกอย่างน้อย 1 รายการที่จะเพิ่ม';

  @override
  String get packQuestions => 'คำถามเล็กน้อย';

  @override
  String get packQuestionsHelp =>
      'ชุดรวมจะนำคำตอบเหล่านี้ไปใส่ให้บอตและกิจวัตรข้างใน';

  @override
  String get packSecretsTitle => 'คีย์และการตั้งค่า';

  @override
  String get packSecretsHelp =>
      'เครื่องมือของชุดรวมต้องใช้สิ่งเหล่านี้จึงจะทำงานได้';

  @override
  String get packReachTitle => 'สิ่งที่เข้าถึงได้';

  @override
  String get packReachHelp => 'Casama วิเคราะห์จากไฟล์ของชุดรวม';

  @override
  String get packReachRunsCode => 'รันโค้ด';

  @override
  String get packReachComputer => 'ใช้คอมพิวเตอร์ของบอต';

  @override
  String packReachHosts(String hosts) {
    return 'ติดต่อกับ $hosts';
  }

  @override
  String get packReachNoHosts => 'ไม่ติดต่อกับเว็บไซต์อื่น';

  @override
  String packReachSecrets(String names) {
    return 'ใช้คีย์: $names';
  }

  @override
  String packReachRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รอบการทำงานที่ตั้งเวลาไว้ประมาณสัปดาห์ละ $count ครั้ง',
      zero: 'ไม่มีรอบการทำงานที่ตั้งเวลาไว้',
    );
    return '$_temp0';
  }

  @override
  String get packUnreviewedWarning =>
      'Casama ยังไม่ได้ตรวจสอบชุดรวมนี้ เพิ่มเฉพาะเมื่อคุณไว้ใจแหล่งที่มาเท่านั้น กิจวัตรข้างในจะเริ่มต้นแบบปิดอยู่';

  @override
  String get packPickBotTitle => 'ให้บอตตัวไหนใช้ดี';

  @override
  String get packPickBotHelp =>
      'ชุดรวมนี้ไม่มีบอตมาด้วย เลือกบอตหนึ่งตัวสำหรับกิจวัตรและเครื่องมือของชุดรวม';

  @override
  String packDoneTitle(String name) {
    return 'เพิ่ม $name แล้ว';
  }

  @override
  String get packDoneHelp => 'นี่คือรายการที่เพิ่มเข้ามา';

  @override
  String get packPendingHelp =>
      'ส่งคำขอให้ผู้ดูแลแล้ว ระบบจะเพิ่มชุดรวมให้เมื่อผู้ดูแลอนุมัติ';

  @override
  String get packStatusInstalled => 'เพิ่มแล้ว';

  @override
  String get packStatusPending => 'รอผู้ดูแล';

  @override
  String get packStatusSkipped => 'ข้ามแล้ว';

  @override
  String get packStatusFailed => 'ไม่สำเร็จ';

  @override
  String get packStatusDevice => 'บนอุปกรณ์นี้';

  @override
  String get packConnectTitle => 'เชื่อมต่อแอปของชุดรวม';

  @override
  String get packConnectHelp =>
      'บอตจะทำงานได้เต็มที่เมื่อเชื่อมต่อแอปเหล่านี้แล้ว';

  @override
  String get packLooksTitle => 'ใช้สไตล์บนอุปกรณ์นี้ไหม';

  @override
  String get packUseLook => 'ใช้';

  @override
  String get packLookInUse => 'กำลังใช้อยู่';

  @override
  String get packInstalledTitle => 'มีชุดรวมนี้อยู่แล้ว';

  @override
  String get packsInstalledTitle => 'ชุดรวมที่ติดตั้งแล้ว';

  @override
  String get packsInstalledRow =>
      'ชุดรวมที่พื้นที่ทำงานนี้เพิ่มไว้ พร้อมอัปเดต';

  @override
  String get packsInstalledEmpty =>
      'ยังไม่มีชุดรวม ลองเลือกดูในชั้นวางชุดรวม หรือเพิ่มจากลิงก์';

  @override
  String get packEditedBadge => 'คุณแก้ไขแล้ว';

  @override
  String get packRemove => 'นำออก';

  @override
  String get packUpToDate => 'ชุดรวมนี้เป็นเวอร์ชันล่าสุดแล้ว';

  @override
  String get packCantCheck => 'ชุดรวมนี้มาจากไฟล์หรือลิงก์ จึงเช็กอัปเดตไม่ได้';

  @override
  String packUpdateTitle(String name) {
    return 'อัปเดต $name';
  }

  @override
  String packDiffAdded(String names) {
    return 'ใหม่: $names';
  }

  @override
  String packDiffRemoved(String names) {
    return 'นำออกแล้ว: $names';
  }

  @override
  String packDiffChanged(String name) {
    return 'เปลี่ยนแปลง: $name';
  }

  @override
  String packDiffHosts(String hosts) {
    return 'เว็บไซต์ใหม่ที่ติดต่อด้วย: $hosts';
  }

  @override
  String packDiffSecrets(String names) {
    return 'คีย์ใหม่ที่ต้องใช้: $names';
  }

  @override
  String packDiffSchedules(String names) {
    return 'กำหนดการใหม่: $names';
  }

  @override
  String packDiffRuns(String from, String to) {
    return 'รอบการทำงานที่ตั้งเวลาไว้ต่อสัปดาห์: $from → $to';
  }

  @override
  String get packDiffNone => 'ไม่มีอะไรเปลี่ยนแปลงจนสังเกตได้';

  @override
  String get packEditedTitle => 'สิ่งที่คุณแก้ไขไว้';

  @override
  String get packEditedHelp =>
      'เวอร์ชันของคุณจะยังอยู่เหมือนเดิม เว้นแต่คุณจะเปลี่ยนไปใช้อันใหม่';

  @override
  String get packTakeTheirs => 'ใช้เวอร์ชันของชุดรวม';

  @override
  String get packReachGrewTitle => 'เข้าถึงได้มากขึ้น';

  @override
  String get packReachGrewHelp =>
      'เวอร์ชันใหม่เข้าถึงสิ่งต่าง ๆ ได้มากกว่าเวอร์ชันที่คุณมี';

  @override
  String get packReachConfirm => 'ฉันตรวจสอบสิ่งที่เข้าถึงได้ในตอนนี้แล้ว';

  @override
  String packUpdated(String name) {
    return 'อัปเดต $name แล้ว';
  }

  @override
  String packRemoveTitle(String name) {
    return 'นำ $name ออกไหม';
  }

  @override
  String get packRemoveBody =>
      'เครื่องมือ คีย์ รวมถึงสกิลและกิจวัตรที่คุณไม่ได้แก้ไขจะหายไป ส่วนการเชื่อมต่อแอปจะยังอยู่';

  @override
  String get packRemoveBots => 'ลบบอตที่ชุดรวมนี้สร้างไว้ด้วย';

  @override
  String packRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำชุดรวมออกแล้ว เหลือไว้ $count รายการที่คุณแก้ไข',
      zero: 'นำชุดรวมออกแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get sharePackTitle => 'แชร์เป็นชุดรวม';

  @override
  String get sharePackRow => 'รวมบอตและสกิลให้คนอื่นใช้งานต่อ';

  @override
  String get sharePackHelp =>
      'คีย์ แชต ความจำ ข้อมูลเกี่ยวกับคุณ และตัวเลือกโมเดลจะไม่รวมไปด้วย';

  @override
  String get sharePackBots => 'บอต';

  @override
  String get sharePackBotsHelp =>
      'เลือกได้สูงสุด 5 ตัว แต่ละตัวจะมาพร้อมคำสั่ง สกิล และกิจวัตรของตัวเอง';

  @override
  String get sharePackSkills => 'สกิลของพื้นที่ทำงาน';

  @override
  String get sharePackName => 'ชื่อ';

  @override
  String get sharePackSummary => 'คำอธิบายสั้น ๆ 1 บรรทัด';

  @override
  String get sharePackLook => 'รวมธีมของอุปกรณ์นี้ด้วย';

  @override
  String get sharePackCheck => 'ตรวจสอบแล้วแชร์';

  @override
  String get sharePackFindingsTitle => 'มีบางบรรทัดที่ดูเหมือนคีย์';

  @override
  String get sharePackFindingsHelp =>
      'ตรวจดูก่อนแชร์ ย้อนกลับไปแก้ไข หรือแชร์ต่อได้เลยถ้าปลอดภัย';

  @override
  String sharePackFinding(String path, int line, String what) {
    return '$path, บรรทัด $line: $what';
  }

  @override
  String get sharePackGoBack => 'ย้อนกลับ';

  @override
  String get sharePackAnyway => 'แชร์ต่อไป';

  @override
  String get sharePackLinkTitle => 'ลิงก์ชุดรวมของคุณ';

  @override
  String sharePackLinkHelp(String date) {
    return 'ใครก็ตามที่เข้าสู่ระบบ Casama สามารถเปิดดูได้จนถึงวันที่ $date';
  }

  @override
  String get sharePackShare => 'แชร์';

  @override
  String get sharePackSaveFile => 'บันทึกเป็นไฟล์';

  @override
  String get sharePackLinkCopied => 'คัดลอกลิงก์แล้ว';

  @override
  String get sharePackStop => 'หยุดแชร์';

  @override
  String get sharePackStopped => 'ลิงก์นี้ใช้งานไม่ได้แล้ว';

  @override
  String pluginFromPack(String pack) {
    return 'จากชุดรวม $pack';
  }

  @override
  String get pluginFromPackHelp =>
      'อัปเดตหรือนำออกพร้อมชุดรวมได้ที่ แกลเลอรี → ชุดรวมที่ติดตั้งแล้ว';

  @override
  String get pluginSettings => 'การตั้งค่า';

  @override
  String get pluginEditSettings => 'แก้ไขการตั้งค่า';

  @override
  String get pluginSettingsSaved => 'บันทึกการตั้งค่าแล้ว';

  @override
  String get galleryPolicyKeyHelp =>
      'พิมพ์ชื่อที่เก็บโค้ด (repo/owner:name) หรือชุดรวม (pack/name) ก็ได้';

  @override
  String galleryPolicyUseKey(String key) {
    return 'เพิ่ม $key';
  }

  @override
  String galleryApprovalPack(String name) {
    return 'ชุดรวม: $name';
  }

  @override
  String get reportPackShare => 'รายงานชุดรวมนี้';

  @override
  String get appLock => 'ล็อกแอป';

  @override
  String get appLockRow => 'ให้ยืนยันตัวตนเพื่อปลดล็อก Casama เมื่อเปิดแอป';

  @override
  String get appLockHelp =>
      'Casama จะขอให้ปลดล็อกเมื่อเปิดแอปและหลังไม่ได้ใช้งานสักพัก ระหว่างที่เปิดไว้ ข้อมูลการเข้าสู่ระบบจะเก็บอยู่ในพวงกุญแจของอุปกรณ์นี้';

  @override
  String get appLockSwitch => 'ล็อก Casama';

  @override
  String get appLockLocked => 'Casama ล็อกอยู่';

  @override
  String get appLockUnlock => 'ปลดล็อก';

  @override
  String get appLockUnlockWithPasskey => 'ปลดล็อกด้วยพาสคีย์';

  @override
  String get appLockUnlockReason => 'ปลดล็อก Casama';

  @override
  String get appLockTurnOnReason => 'เปิดล็อกแอป';

  @override
  String get appLockConfirmReason => 'ยืนยันว่าเป็นคุณ';

  @override
  String get appLockConfirmTitle => 'ยืนยันว่าเป็นคุณ';

  @override
  String get approvalConfirmTitle => 'อนุมัติไหม';

  @override
  String get approvalConfirmBody =>
      'นี่เป็นคำขอที่มีความเสี่ยงสูง ให้บอตทำต่อไหม';

  @override
  String get approvalConfirmAllow => 'อนุมัติ';

  @override
  String appLockUnlockWith(String method) {
    return 'ใช้ $method';
  }

  @override
  String get appLockDeviceIos => 'Face ID, Touch ID หรือรหัสผ่านเครื่อง';

  @override
  String get appLockDeviceAndroid => 'ลายนิ้วมือ ใบหน้า หรือการล็อกหน้าจอ';

  @override
  String get appLockDeviceMac => 'Touch ID หรือรหัสผ่าน Mac';

  @override
  String get appLockDeviceWindows => 'Windows Hello';

  @override
  String get appLockDeviceOther => 'การล็อกหน้าจอของอุปกรณ์';

  @override
  String appLockMethodDevice(String method) {
    return 'ปลดล็อกด้วย $method';
  }

  @override
  String get appLockMethodPin => 'ปลดล็อกด้วย PIN 6 หลัก';

  @override
  String get appLockMethodPasskey => 'ปลดล็อกด้วยพาสคีย์';

  @override
  String get appLockPinHint => 'ใส่ PIN';

  @override
  String appLockPinWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN ไม่ถูกต้อง เหลือโอกาสอีก $count ครั้ง',
      zero: 'PIN ไม่ถูกต้อง',
    );
    return '$_temp0';
  }

  @override
  String get appLockPinStopped =>
      'ใส่ PIN ผิดหลายครั้งเกินไป ออกจากระบบแล้วเข้าสู่ระบบใหม่เพื่อเปิด Casama';

  @override
  String get appLockFailed => 'ไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get appLockUnavailable =>
      'อุปกรณ์นี้ปลดล็อก Casama ไม่ได้ในตอนนี้ ออกจากระบบแล้วเข้าสู่ระบบใหม่เพื่อกลับเข้ามา';

  @override
  String get appLockSignOutConfirm =>
      'การออกจากระบบจะปิดล็อกแอปบนอุปกรณ์นี้ เข้าสู่ระบบใหม่เพื่อเปิด Casama';

  @override
  String get appLockCallRinging => 'มีสายเรียกเข้า ปลดล็อกเพื่อรับสาย';

  @override
  String get appLockRequiredTitle => 'เปิดล็อกแอป';

  @override
  String appLockRequiredBody(String workspace) {
    return '$workspace กำหนดให้ต้องล็อกแอปบนทุกอุปกรณ์ที่เปิด Casama';
  }

  @override
  String get appLockRequiredNoWay =>
      'เบราว์เซอร์นี้ใช้พาสคีย์กับเซิร์ฟเวอร์นี้ไม่ได้ จึงล็อก Casama ไม่ได้ เปิด Casama ในแอปบนโทรศัพท์หรือคอมพิวเตอร์ของคุณแทน';

  @override
  String appLockRequiredBy(String workspace) {
    return 'เปิดอยู่ ($workspace บังคับใช้)';
  }

  @override
  String get appLockTurnOn => 'เปิด';

  @override
  String get appLockTurnedOn => 'เปิดล็อกแอปแล้ว';

  @override
  String get appLockNoWayHere =>
      'เบราว์เซอร์นี้ใช้พาสคีย์กับเซิร์ฟเวอร์นี้ไม่ได้ จึงล็อก Casama ที่นี่ไม่ได้';

  @override
  String get appLockNotChecked => 'ยืนยันว่าเป็นคุณไม่สำเร็จ';

  @override
  String get appLockPinSetupTitle => 'ตั้งรหัส PIN';

  @override
  String get appLockPinAgainTitle => 'ใส่ PIN อีกครั้ง';

  @override
  String get appLockPinSetupBody => 'ตัวเลข 6 หลัก สำหรับใช้ใส่เวลาเปิด Casama';

  @override
  String get appLockPinNext => 'ทำต่อ';

  @override
  String get appLockPinMismatch => 'PIN ไม่ตรงกัน ตั้งใหม่อีกครั้ง';

  @override
  String get appLockPinNotSaved => 'บันทึก PIN บนอุปกรณ์นี้ไม่ได้';

  @override
  String get appLockPinChanged => 'เปลี่ยน PIN แล้ว';

  @override
  String get appLockChangePin => 'เปลี่ยน PIN';

  @override
  String get appLockAfter => 'ล็อกหลังจาก';

  @override
  String get appLockAfterHelp =>
      'ระยะเวลาเมื่อแอปอยู่เบื้องหลัง พับลง หรืออยู่หลังแอปอื่นบนคอมพิวเตอร์';

  @override
  String get appLockAfterImmediately => 'ทันที';

  @override
  String get appLockAfterOneMinute => '1 นาที';

  @override
  String get appLockAfterFiveMinutes => '5 นาที';

  @override
  String get appLockAfterFifteenMinutes => '15 นาที';

  @override
  String get appLockAfterOneHour => '1 ชั่วโมง';

  @override
  String get appLockBlockScreenshots => 'บล็อกการจับภาพหน้าจอ';

  @override
  String get appLockBlockScreenshotsHelp =>
      'ภาพหน้าจอ การบันทึกหน้าจอ และการแชร์หน้าจอจะไม่เห็นเนื้อหาของ Casama';

  @override
  String get appLockLockNow => 'ล็อกตอนนี้';

  @override
  String get appLockPrivacySection => 'ความเป็นส่วนตัวเพิ่มเติม';

  @override
  String get appLockAskBeforeRisky => 'ยืนยันการทำรายการที่มีความเสี่ยง';

  @override
  String get appLockAskBeforeRiskyHelp =>
      'ปลดล็อกอีกครั้งก่อนลบบัญชี สร้างคีย์ เปลี่ยนการเรียกเก็บเงิน ส่งออกข้อมูล อนุมัติคำขอความเสี่ยงสูง และเข้าควบคุมคอมพิวเตอร์';

  @override
  String get requireAppLock => 'บังคับใช้ล็อกแอป';

  @override
  String get requireAppLockHelp =>
      'สมาชิกต้องล็อก Casama บนทุกอุปกรณ์ก่อนเปิดใช้งาน บนเว็บจะต้องใช้พาสคีย์';

  @override
  String get requireAppLockOwnFirst => 'เปิดล็อกแอปบนอุปกรณ์นี้ก่อน';

  @override
  String get permLocation => 'ตำแหน่งที่ตั้ง';

  @override
  String get permLocationAlways => 'ตำแหน่งที่ตั้งในเบื้องหลัง';

  @override
  String get permCamera => 'กล้อง';

  @override
  String get permMicrophone => 'ไมโครโฟน';

  @override
  String get permSpeech => 'การรู้จำเสียงพูด';

  @override
  String get permPhotos => 'รูปภาพ';

  @override
  String get permContacts => 'รายชื่อ';

  @override
  String get permCalendar => 'ปฏิทิน';

  @override
  String get permHealth => 'สุขภาพ';

  @override
  String get permNotifications => 'การแจ้งเตือน';

  @override
  String get permNotificationAccess => 'การเข้าถึงการแจ้งเตือน';

  @override
  String get permAccessibility => 'การช่วยการเข้าถึง';

  @override
  String get permScreenRecording => 'การบันทึกหน้าจอ';

  @override
  String get permAutomation => 'การทำงานอัตโนมัติ';

  @override
  String get permFullDisk => 'การเข้าถึงดิสก์เต็มรูปแบบ';

  @override
  String get permSharedFolders => 'โฟลเดอร์ที่แชร์';

  @override
  String get permLocalTools => 'เครื่องมือในเครื่อง';

  @override
  String get cardPermissions => 'สิทธิ์';

  @override
  String permissionsTitle(String device) {
    return 'เปิดสิทธิ์เหล่านี้ให้ $device';
  }

  @override
  String get permStateOn => 'เปิด';

  @override
  String get permStateOff => 'ปิด';

  @override
  String get permStateNotAsked => 'ยังไม่เคยขอ';

  @override
  String get permStateLimited => 'จำกัด';

  @override
  String get permStateUnknown => 'ไม่ทราบ';

  @override
  String get permStateUnavailable => 'ไม่มีบนอุปกรณ์นี้';

  @override
  String get permStateUpdate => 'อัปเดต Casama เพื่อเปิดสิทธิ์นี้ที่นี่';

  @override
  String get permTurnOn => 'เปิด';

  @override
  String get permOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get permOpenHealth => 'เปิดแอปสุขภาพ';

  @override
  String get permHealthIosHow =>
      'ในแอปสุขภาพ แตะรูปของคุณ จากนั้นเลือก แอป แล้วเลือก Casama และเปิดสิ่งที่อนุญาตให้บอตอ่านได้';

  @override
  String get permChoose => 'เลือก';

  @override
  String get permRestart => 'รีสตาร์ท Casama';

  @override
  String get permRestartToFinish => 'รีสตาร์ท Casama เพื่อตั้งค่าให้เสร็จ';

  @override
  String permOpenedOn(String device) {
    return 'เปิดบน $device แล้ว';
  }

  @override
  String permSentTo(String device) {
    return 'ส่งไปที่ $device แล้ว แตะการแจ้งเตือนบนอุปกรณ์นั้น';
  }

  @override
  String permOffline(String device) {
    return '$device ออฟไลน์อยู่';
  }

  @override
  String permRestarting(String device) {
    return 'กำลังรีสตาร์ท Casama บน $device';
  }

  @override
  String permOnlyOwner(String device) {
    return 'เฉพาะเจ้าของ $device เท่านั้นที่เปิดสิทธิ์เหล่านี้ได้';
  }

  @override
  String get permNotNowLine => 'ไม่ใช่ตอนนี้';

  @override
  String get permContinue => 'ทำต่อ';

  @override
  String get permContinueMessage => 'เปิดให้แล้ว ทำต่อได้เลย';

  @override
  String get permContinuedLine => 'เปิดแล้ว';

  @override
  String get permissionsScreenTitle => 'สิทธิ์';

  @override
  String get permissionsScreenHelp =>
      'สิ่งที่บอตใช้ได้บนอุปกรณ์นี้ ระบบจะไม่ขอสิทธิ์จนกว่าคุณจะแตะ';

  @override
  String get permissionsRowHelp =>
      'ตำแหน่งที่ตั้ง หน้าจอ ไมโครโฟน และอื่น ๆ บนอุปกรณ์นี้';

  @override
  String permOtherDevice(String device) {
    return 'รายการนี้สำหรับ $device เปิด Casama บนอุปกรณ์นั้นเพื่อเปิดสิทธิ์';
  }

  @override
  String get permAnotherDevice => 'อุปกรณ์อื่น';

  @override
  String get permissionsNone => 'ไม่มีสิทธิ์ที่ต้องเปิดบนอุปกรณ์นี้';

  @override
  String get widgetNeedsYou => 'รอคุณ';

  @override
  String get widgetAllClear => 'เรียบร้อยดี';

  @override
  String get widgetAllow => 'อนุญาต';

  @override
  String get widgetDeny => 'ปฏิเสธ';

  @override
  String get widgetReview => 'ตรวจดู';

  @override
  String get widgetOpen => 'เปิด';

  @override
  String get widgetDoIt => 'ทำเลย';

  @override
  String get widgetRunNow => 'รันเลย';

  @override
  String get widgetStarted => 'เริ่มแล้ว';

  @override
  String get widgetStop => 'หยุด';

  @override
  String get widgetAsk => 'ถาม';

  @override
  String widgetAskBot(String bot) {
    return 'ถาม $bot';
  }

  @override
  String get widgetTalk => 'คุย';

  @override
  String get widgetTry => 'ลองดู';

  @override
  String get widgetUpNext => 'ถัดไป';

  @override
  String get widgetNoRoutines => 'ยังไม่มีกิจวัตร';

  @override
  String get widgetWorking => 'กำลังทำงาน';

  @override
  String get widgetWaiting => 'รอคุณอยู่';

  @override
  String get widgetIdle => 'ว่างอยู่';

  @override
  String widgetRepliedAt(String time) {
    return 'ตอบเมื่อ $time';
  }

  @override
  String get widgetBrief => 'ข้อมูลสรุป';

  @override
  String widgetBriefAt(String time) {
    return 'ข้อมูลสรุป $time';
  }

  @override
  String get widgetNoBrief => 'ยังไม่มีข้อมูลสรุป';

  @override
  String get widgetToday => 'วันนี้';

  @override
  String get widgetCredits => 'เครดิต';

  @override
  String widgetCreditsLeft(String amount) {
    return 'เหลือ $amount';
  }

  @override
  String widgetSpentToday(String amount) {
    return 'วันนี้ $amount';
  }

  @override
  String widgetUsedPct(String n) {
    return 'ใช้แล้ว $n%';
  }

  @override
  String widgetResetsAt(String time) {
    return 'รีเซ็ต $time';
  }

  @override
  String get widgetFinished => 'เสร็จแล้ว';

  @override
  String get widgetLibrary => 'คลัง';

  @override
  String get widgetNoCreations => 'ยังไม่มีอะไรที่สร้าง';

  @override
  String get widgetTasks => 'งาน';

  @override
  String get widgetTodo => 'ต้องทำ';

  @override
  String get widgetInProgress => 'กำลังทำ';

  @override
  String get widgetInReview => 'รอตรวจ';

  @override
  String get widgetBlocked => 'ติดขัด';

  @override
  String get widgetSignIn => 'เปิด Casama เพื่อเข้าสู่ระบบ';

  @override
  String get widgetNoBots => 'พบกับบอตตัวแรกของคุณ';

  @override
  String widgetAsOf(String time) {
    return 'เมื่อ $time';
  }

  @override
  String get widgetUpdateServer =>
      'อัปเดตเซิร์ฟเวอร์ Casama เพื่อใช้วิดเจ็ตนี้';

  @override
  String widgetNeedsOkFrom(String bot) {
    return '$bot รอคุณยืนยัน';
  }

  @override
  String widgetSuggests(String bot) {
    return '$bot แนะนำ';
  }

  @override
  String widgetTakeOver(String bot) {
    return '$bot ให้คุณเข้าควบคุม';
  }

  @override
  String widgetNextBrief(String time) {
    return 'ข้อมูลสรุปถัดไป $time';
  }

  @override
  String get widgetNothingNext => 'ไม่มีรายการตั้งเวลา';

  @override
  String get widgetsTitle => 'วิดเจ็ต';

  @override
  String get widgetsRow => 'บอตของคุณบนหน้าจอโฮมและหน้าจอล็อก';

  @override
  String get widgetsIntro =>
      'วิดเจ็ตแสดงสิ่งที่บอตกำลังทำและสิ่งที่รอคุณอยู่ โดยไม่ต้องเปิดแอป Casama';

  @override
  String get widgetNameBot => 'บอต';

  @override
  String get widgetNameRoutines => 'กิจวัตร';

  @override
  String get widgetDescNeedsYou => 'ดูว่าบอตตัวไหนกำลังรอคุณอยู่';

  @override
  String get widgetDescBot => 'ดูว่าบอตตัวหนึ่งกำลังทำอะไรอยู่';

  @override
  String get widgetDescAsk => 'ถามหรือคุยกับบอตได้ในแตะเดียว';

  @override
  String get widgetDescRoutines => 'ดูกิจวัตรถัดไปและกดรันเลยได้';

  @override
  String get widgetDescToday => 'ดูภาพรวมทั้งวันบนวิดเจ็ตขนาดใหญ่';

  @override
  String get widgetDescBrief => 'อ่านข้อมูลสรุปตอนเช้าของคุณ';

  @override
  String get widgetDescLibrary => 'ดูสิ่งที่บอตสร้างขึ้นล่าสุด';

  @override
  String get widgetDescTasks => 'ดูสถานะบอร์ดงานล่าสุด';

  @override
  String get widgetDescCredits => 'ติดตามยอดเครดิตของคุณ';

  @override
  String get widgetsAddToHome => 'เพิ่มลงหน้าจอโฮม';

  @override
  String get widgetsPinUnsupported =>
      'ตัวเปิดแอปของคุณเพิ่มวิดเจ็ตจากตรงนี้ไม่ได้ แตะค้างที่ว่างบนหน้าจอโฮม แตะ วิดเจ็ต แล้วเลือก Casama';

  @override
  String get widgetsHowToAdd => 'วิธีเพิ่ม';

  @override
  String get widgetsHowToIos =>
      'แตะค้างที่ว่างบนหน้าจอโฮม แตะ แก้ไข แล้วแตะ เพิ่มวิดเจ็ต จากนั้นเลือก Casama';

  @override
  String get widgetsHowToMac =>
      'คลิกวันที่และเวลาบนแถบเมนู เลือก แก้ไขวิดเจ็ต แล้วเลือก Casama หรือคลิกขวาบนเดสก์ท็อปแล้วเลือก แก้ไขวิดเจ็ต';

  @override
  String get widgetsLockScreen => 'หน้าจอล็อกและตัวควบคุม';

  @override
  String get widgetsLockScreenHelp =>
      'แตะค้างที่หน้าจอล็อก แตะ ปรับแต่ง แล้วเลือก หน้าจอล็อก จากนั้นแตะพื้นที่ใต้นาฬิกาเพื่อเพิ่ม รอคุณ ถัดไป บอต หรือ เครดิต คำขอจะซ่อนไว้จนกว่าคุณจะปลดล็อก';

  @override
  String get widgetsControlsHelp =>
      'เปิดศูนย์ควบคุม แตะค้างไว้ แตะ เพิ่มตัวควบคุม แล้วเลือก ถาม Casama คุยกับบอต หรือ รันกิจวัตร และยังนำไปใส่มุมหน้าจอล็อกหรือปุ่ม Action ได้ด้วย';

  @override
  String get widgetsShowDetails => 'แสดงรายละเอียดในวิดเจ็ต';

  @override
  String get widgetsShowDetailsHelp =>
      'เมื่อเปิดล็อกแอป วิดเจ็ตจะแสดงแค่ตัวเลขและชื่อบอต และปุ่มต่าง ๆ จะเปิด Casama เปิดสวิตช์นี้เพื่อแสดงคำขอ ข้อความ และชื่อกิจวัตรด้วย';

  @override
  String get widgetsShowDetailsNoLock =>
      'มีผลเฉพาะตอนที่เปิดล็อกแอปเท่านั้น ถ้าปิดอยู่ วิดเจ็ตจะแสดงรายละเอียดอยู่แล้ว';

  @override
  String widgetsShowDetailsRequired(String workspace) {
    return '$workspace กำหนดให้ต้องล็อกแอป วิดเจ็ตจึงซ่อนรายละเอียดไว้';
  }

  @override
  String get widgetsPinBot => 'ปักหมุดบอตไว้ที่หน้าจอโฮม';

  @override
  String get widgetsPinBotHelp =>
      'วางบอตไว้บนหน้าจอโฮมเป็นไอคอนเฉพาะ แตะเพื่อเริ่มแชตได้เลย';

  @override
  String get widgetsPin => 'ปักหมุด';

  @override
  String get widgetNudgeNeedsYou => 'ตอบคำขอจากหน้าจอโฮมได้ด้วยวิดเจ็ต รอคุณ';

  @override
  String get widgetNudgeRoutines =>
      'รันกิจวัตรจากหน้าจอโฮมได้ด้วยวิดเจ็ต กิจวัตร';

  @override
  String get widgetNameCanvas => 'Canvas';

  @override
  String get widgetDescCanvas =>
      'แสดงสิ่งที่บอตนำมาวางไว้ เช่น ข้อความประจำวันหรือตัวนับถอยหลัง';

  @override
  String get canvasEmpty => 'บอกให้บอตนำอะไรมาวางที่นี่';

  @override
  String get canvasTry => 'ลองพิมพ์: ใส่ข้อคิดประจำวันบนหน้าจอล็อกให้หน่อย';

  @override
  String get canvasAutomatic => 'อัตโนมัติ';

  @override
  String canvasIn(String time) {
    return 'อีก $time';
  }

  @override
  String canvasSince(String time) {
    return 'ผ่านมาแล้ว $time';
  }

  @override
  String get canvasNow => 'ตอนนี้';

  @override
  String canvasLeft(String n) {
    return 'เหลือ $n';
  }

  @override
  String get canvasLeftUnit => 'เหลือ';

  @override
  String canvasDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วัน',
    );
    return '$_temp0';
  }

  @override
  String get canvasCardLabel => 'วิดเจ็ต';

  @override
  String canvasPreviewAsk(String bot) {
    return '$bot อยากแสดงสิ่งนี้บนวิดเจ็ตของคุณ';
  }

  @override
  String canvasPreviewAskHelp(String bot) {
    return 'เมื่อคุณตกลง $bot จะเปลี่ยนข้อมูลนี้ได้โดยไม่ต้องถามอีก ปิดได้ทุกเมื่อที่ การตั้งค่า → วิดเจ็ต';
  }

  @override
  String canvasPreviewSet(String bot) {
    return '$bot วางสิ่งนี้บนวิดเจ็ตของคุณแล้ว';
  }

  @override
  String get canvasShow => 'แสดงบนวิดเจ็ต';

  @override
  String get canvasShowing => 'กำลังแสดงบนวิดเจ็ต';

  @override
  String canvasNotShown(String bot) {
    return 'ไม่ได้แสดง $bot สามารถขอใหม่อีกครั้งวันหลังได้';
  }

  @override
  String get canvasGone => 'ไม่ได้แสดงบนวิดเจ็ตแล้ว';

  @override
  String get canvasNotPlaced => 'เพิ่มวิดเจ็ต Canvas เพื่อดูสิ่งนี้';

  @override
  String get canvasHowToIos =>
      'แตะค้างที่หน้าจอโฮมหรือหน้าจอล็อก แตะ แก้ไข แล้วแตะ เพิ่มวิดเจ็ต เลือก Casama แล้วเลือก Canvas';

  @override
  String get canvasHowToMac =>
      'คลิกขวาบนเดสก์ท็อป เลือก แก้ไขวิดเจ็ต เลือก Casama แล้วเลือก Canvas';

  @override
  String get canvasHowToElsewhere =>
      'เพิ่มวิดเจ็ต Canvas ของ Casama บนโทรศัพท์หรือ Mac เพื่อดูบนอุปกรณ์นั้น';

  @override
  String get canvasAdded => 'เพิ่มวิดเจ็ต Canvas แล้ว';

  @override
  String get canvasLockScreen => 'บนหน้าจอล็อก';

  @override
  String get widgetsFromBots => 'จากบอตของคุณ';

  @override
  String get widgetsFromBotsEmpty =>
      'ยังไม่มีอะไร ลองบอกบอตประมาณว่า “ใส่ข้อคิดประจำวันบนหน้าจอล็อกให้หน่อย”';

  @override
  String canvasSetAt(String time) {
    return 'ตั้งค่าเมื่อ $time';
  }

  @override
  String canvasOnDevices(String devices) {
    return 'แสดงบน $devices';
  }

  @override
  String get canvasNoWidget => 'ยังไม่ได้วางวิดเจ็ต Canvas';

  @override
  String get canvasPausedLine => 'หยุดชั่วคราว';

  @override
  String get canvasWaitingLine => 'รอคุณตกลง';

  @override
  String get canvasHideLocked => 'ซ่อนเมื่อโทรศัพท์ล็อกอยู่';

  @override
  String get canvasPause => 'หยุดชั่วคราว';

  @override
  String get canvasResume => 'แสดงต่อ';

  @override
  String get canvasClear => 'ล้าง';

  @override
  String canvasClearTitle(String name) {
    return 'ล้าง $name ไหม';
  }

  @override
  String canvasClearMessage(String bot) {
    return 'รายการนี้จะหายไปจากวิดเจ็ต $bot ยังนำสิ่งใหม่มาวางอีกได้';
  }

  @override
  String get canvasAllowedBots => 'บอตบนวิดเจ็ตของคุณ';

  @override
  String get canvasMayShow => 'แสดงข้อมูลบนวิดเจ็ตได้';

  @override
  String canvasStopTitle(String bot) {
    return 'หยุด $bot ไหม';
  }

  @override
  String canvasStopMessage(String bot) {
    return 'สิ่งที่ $bot แสดงบนวิดเจ็ตจะถูกล้างออก และบอตจะต้องขออนุญาตใหม่';
  }

  @override
  String get canvasStop => 'หยุด';

  @override
  String get canvasDeviceIos => 'iPhone';

  @override
  String get canvasDeviceAndroid => 'โทรศัพท์ Android';

  @override
  String get canvasDeviceMac => 'Mac';

  @override
  String get widgetNudgeAction => 'ดูวิธี';

  @override
  String get widgetLowRisk => 'ความเสี่ยงต่ำ';

  @override
  String get widgetThisMonth => 'เดือนนี้';

  @override
  String get watchNow => 'ตอนนี้';

  @override
  String get watchAsk => 'ถาม';

  @override
  String watchAskBot(String bot) {
    return 'ถาม $bot';
  }

  @override
  String get watchBots => 'บอต';

  @override
  String get watchUpNext => 'ถัดไป';

  @override
  String get watchBrief => 'ข้อมูลสรุป';

  @override
  String get watchSettings => 'การตั้งค่า';

  @override
  String get watchChat => 'แชต';

  @override
  String get watchTalk => 'คุย';

  @override
  String get watchCredits => 'เครดิต';

  @override
  String get watchNeedsYou => 'รอคุณ';

  @override
  String get watchNeedsYouOne => '1 รายการรอคุณ';

  @override
  String watchNeedsYouMany(String count) {
    return '$count รายการรอคุณ';
  }

  @override
  String get watchNeedsOk => 'รอคุณยืนยัน';

  @override
  String watchNeedsOkFrom(String bot) {
    return '$bot รอคุณยืนยัน';
  }

  @override
  String watchSuggests(String bot) {
    return '$bot แนะนำ';
  }

  @override
  String get watchTakeOver => 'ให้คุณเข้าควบคุม';

  @override
  String get watchAllClear => 'เรียบร้อยดี';

  @override
  String get watchNothingWaiting => 'ไม่มีอะไรรอคุณ';

  @override
  String get watchAllow => 'อนุญาต';

  @override
  String get watchDeny => 'ปฏิเสธ';

  @override
  String get watchHoldToAllow => 'กดค้างเพื่ออนุญาต';

  @override
  String get watchHoldHint => 'อนุญาตไหม แตะสองครั้งเพื่ออนุญาต';

  @override
  String get watchReview => 'ตรวจดู';

  @override
  String get watchReviewOnIphone => 'ดูบน iPhone';

  @override
  String get watchReviewOnPhone => 'ดูบนโทรศัพท์';

  @override
  String get watchWhyHighRisk => 'เสี่ยงสูง: ตอบบนโทรศัพท์';

  @override
  String get watchWhyPayment => 'การจ่ายเงินต้องตอบบนโทรศัพท์';

  @override
  String get watchWhySetting => 'การตั้งค่าของคุณให้ตอบบนโทรศัพท์';

  @override
  String get watchWhyWorkspace => 'พื้นที่ทำงานให้ตอบบนโทรศัพท์';

  @override
  String get watchWhyNotYours => 'เฉพาะผู้ที่เริ่มแชตนี้เท่านั้นที่อนุญาตได้';

  @override
  String get watchHighRisk => 'ความเสี่ยงสูง';

  @override
  String get watchMediumRisk => 'ความเสี่ยงปานกลาง';

  @override
  String get watchLowRisk => 'ความเสี่ยงต่ำ';

  @override
  String get watchAllowed => 'อนุญาตแล้ว';

  @override
  String get watchDenied => 'ปฏิเสธแล้ว';

  @override
  String get watchDone => 'เสร็จแล้ว';

  @override
  String get watchAlreadyAnswered => 'ตอบไปแล้ว';

  @override
  String get watchLockToAllow => 'ตั้งรหัสผ่านบนนาฬิกาเพื่ออนุญาตจากตรงนี้';

  @override
  String get watchDoIt => 'ทำเลย';

  @override
  String get watchNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get watchOpenOnIphone => 'เปิดบน iPhone';

  @override
  String get watchOpenOnPhone => 'เปิดบนโทรศัพท์';

  @override
  String get watchSentToPhone => 'ส่งไปที่โทรศัพท์แล้ว';

  @override
  String get watchWorking => 'กำลังทำงาน';

  @override
  String watchIsWorking(String bot) {
    return '$bot กำลังทำงาน';
  }

  @override
  String get watchWaitingForYou => 'รอคุณอยู่';

  @override
  String watchRepliedAt(String time) {
    return 'ตอบเมื่อ $time';
  }

  @override
  String get watchIdle => 'ว่างอยู่';

  @override
  String get watchOff => 'ปิด';

  @override
  String watchStepCount(String count) {
    return 'ขั้นตอนที่ $count';
  }

  @override
  String get watchStop => 'หยุด';

  @override
  String get watchStopped => 'หยุดแล้ว';

  @override
  String get watchFinished => 'เสร็จแล้ว';

  @override
  String get watchProblem => 'หยุดเพราะมีปัญหา';

  @override
  String get watchCouldntFinish => 'ทำไม่สำเร็จ';

  @override
  String get watchListening => 'กำลังฟัง…';

  @override
  String get watchTapToStop => 'แตะเพื่อหยุด';

  @override
  String get watchTypeInstead => 'พิมพ์แทน';

  @override
  String get watchSending => 'กำลังส่ง…';

  @override
  String get watchHeard => 'ได้ยินแล้ว';

  @override
  String get watchUndo => 'เลิกทำ';

  @override
  String get watchKeptOffline => 'บันทึกไว้แล้ว จะส่งเมื่อกลับมาออนไลน์';

  @override
  String watchKeptOld(String time) {
    return 'ส่งสิ่งที่ถามไว้ตอน $time ไหม';
  }

  @override
  String get watchSend => 'ส่ง';

  @override
  String get watchDiscard => 'ทิ้ง';

  @override
  String get watchMicDenied => 'อนุญาตไมโครโฟนในการตั้งค่าเพื่อถามด้วยเสียง';

  @override
  String get watchNoDictation => 'เซิร์ฟเวอร์นี้ไม่มีบริการเสียง ใช้ พิมพ์แทน';

  @override
  String get watchDidntCatch => 'ฟังไม่ถนัด ลองอีกครั้ง';

  @override
  String get watchReply => 'ตอบ';

  @override
  String get watchReadAloud => 'อ่านออกเสียง';

  @override
  String get watchStopReading => 'หยุดอ่าน';

  @override
  String get watchContinuesOnIphone => 'อ่านต่อบน iPhone';

  @override
  String get watchContinuesOnPhone => 'อ่านต่อบนโทรศัพท์';

  @override
  String get watchReplyReady => 'มีคำตอบแล้ว';

  @override
  String get watchYou => 'คุณ';

  @override
  String get watchQuickYes => 'ได้';

  @override
  String get watchQuickNo => 'ไม่';

  @override
  String get watchQuickTellMore => 'เล่าเพิ่มหน่อย';

  @override
  String get watchQuickNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get watchRunNow => 'รันเลย';

  @override
  String get watchStarted => 'เริ่มแล้ว';

  @override
  String watchInMinutes(String minutes) {
    return 'ในอีก $minutes นาที';
  }

  @override
  String get watchNoRoutines => 'ยังไม่มีกิจวัตร';

  @override
  String watchBriefAt(String time) {
    return 'ข้อมูลสรุป $time';
  }

  @override
  String watchBriefTomorrow(String time) {
    return 'ข้อมูลสรุปพรุ่งนี้ $time';
  }

  @override
  String get watchNoBrief => 'ยังไม่ได้ตั้งค่าข้อมูลสรุป';

  @override
  String get watchNoBots => 'ยังไม่มีบอต สร้างได้บนโทรศัพท์';

  @override
  String get watchSigningIn => 'กำลังเข้าสู่ระบบให้คุณ';

  @override
  String watchSignedInAs(String name) {
    return 'เข้าสู่ระบบในชื่อ $name';
  }

  @override
  String get watchOpenPhoneToFinishIphone =>
      'เปิด Casama บน iPhone เพื่อทำต่อให้เสร็จ';

  @override
  String get watchOpenPhoneToFinish =>
      'เปิด Casama บนโทรศัพท์เพื่อทำต่อให้เสร็จ';

  @override
  String get watchUseCode => 'เข้าสู่ระบบด้วยรหัส';

  @override
  String get watchCodeHelp =>
      'พิมพ์รหัสนี้ใน Casama บนโทรศัพท์หรือคอมพิวเตอร์: การตั้งค่า → นาฬิกา';

  @override
  String get watchNewCode => 'รหัสใหม่';

  @override
  String get watchSignedOut => 'นาฬิกานี้ออกจากระบบอยู่';

  @override
  String get watchOpenToSignIn => 'เปิด Casama เพื่อเข้าสู่ระบบ';

  @override
  String watchAsOf(String time) {
    return 'เมื่อ $time';
  }

  @override
  String get watchOffline => 'ออฟไลน์';

  @override
  String get watchCouldntReach => 'เชื่อมต่อ Casama ไม่ได้';

  @override
  String get watchTryAgain => 'ลองอีกครั้ง';

  @override
  String get watchServerTooOld => 'อัปเดตเซิร์ฟเวอร์ Casama เพื่อใช้นาฬิกา';

  @override
  String get watchOutOfCredits => 'เครดิตหมดแล้ว';

  @override
  String get watchDailyLimitReached => 'ใช้งานถึงขีดจำกัดวันนี้แล้ว';

  @override
  String get watchPlanLimitReached => 'ใช้งานถึงขีดจำกัดแพ็กเกจแล้ว';

  @override
  String get watchTalkOnPhone => 'กำลังเริ่มการโทรบนโทรศัพท์';

  @override
  String get watchSignOut => 'ออกจากระบบบนนาฬิกานี้';

  @override
  String get watchHideDetails => 'ซ่อนรายละเอียดเมื่อลดข้อมือลง';

  @override
  String get watchReadRepliesAloud => 'อ่านคำตอบออกเสียง';

  @override
  String get watchAskUses => 'บอตสำหรับถาม';

  @override
  String get watchWorkspace => 'พื้นที่ทำงาน';

  @override
  String get watchSignedInAsLabel => 'เข้าสู่ระบบในชื่อ';

  @override
  String get watchCompNeedsYou => 'รอคุณ';

  @override
  String get watchCompAsk => 'ถามบอต';

  @override
  String get watchCompBot => 'บอต';

  @override
  String get watchCompUpNext => 'ถัดไป';

  @override
  String get watchCompCasama => 'Casama';

  @override
  String get watchCompDescNeedsYou => 'จำนวนคำขอที่รออยู่ และรายการแรก';

  @override
  String get watchCompDescAsk => 'ถามบอตด้วยเสียงในแตะเดียว';

  @override
  String get watchCompDescBot => 'สถานะของบอตและสิ่งที่กำลังทำอยู่';

  @override
  String get watchCompDescUpNext => 'กิจวัตรถัดไปและเวลาที่จะรัน';

  @override
  String get watchCompDescCredits => 'เครดิตที่ใช้ไปในรอบนี้';

  @override
  String get watchNeedYouShort => 'รอคุณ';

  @override
  String get watchControlAsk => 'ถาม Casama';

  @override
  String get watchControlTalk => 'คุยกับบอต';

  @override
  String get watchControlRun => 'รันกิจวัตร';

  @override
  String watchSiriNeeds(String count, String text) {
    return '$count รายการรอคุณ อันแรก: $text';
  }

  @override
  String get watchPhoneTitle => 'นาฬิกา';

  @override
  String get watchPhoneIntro =>
      'ตอบบอต ถามด้วยเสียง และดูว่าบอตตัวไหนกำลังทำงานอยู่ จากข้อมือของคุณ';

  @override
  String get watchPhoneWatches => 'นาฬิกาที่เข้าสู่ระบบแล้ว';

  @override
  String get watchPhoneNone =>
      'ยังไม่มีนาฬิกาที่เข้าสู่ระบบ เปิด Casama บนนาฬิกาแล้วระบบจะเข้าสู่ระบบให้เอง';

  @override
  String watchPhoneLastUsed(String time) {
    return 'ใช้ล่าสุด $time';
  }

  @override
  String get watchPhoneNeverUsed => 'ยังไม่เคยใช้งาน';

  @override
  String get watchPhoneRemove => 'นำออก';

  @override
  String watchPhoneRemoveTitle(String name) {
    return 'นำ $name ออกไหม';
  }

  @override
  String get watchPhoneRemoveBody =>
      'นาฬิกาจะออกจากระบบทันที คุณเข้าสู่ระบบใหม่ได้ไว้ทีหลัง';

  @override
  String get watchPhoneUseCode => 'เข้าสู่ระบบนาฬิกาด้วยรหัส';

  @override
  String get watchPhoneCodeHint => 'รหัสบนนาฬิกาของคุณ';

  @override
  String watchPhoneCodeAsk(String name) {
    return 'เข้าสู่ระบบ $name ไหม';
  }

  @override
  String watchPhoneCodeAskBody(String workspace) {
    return 'นาฬิกาจะเข้าสู่ระบบใน $workspace ในนามของคุณ อนุญาตเฉพาะรหัสที่แสดงบนนาฬิกาของคุณเองเท่านั้น';
  }

  @override
  String get watchPhoneCodeAllow => 'เข้าสู่ระบบให้เลย';

  @override
  String get watchPhoneCodeWrong => 'รหัสนั้นใช้ไม่ได้ ลองเช็กบนนาฬิกาอีกที';

  @override
  String get watchPhoneCodeTaken =>
      'นาฬิกานี้ยังเข้าสู่ระบบในบัญชีอื่นอยู่ นำออกที่ การตั้งค่า → นาฬิกา ในบัญชีนั้น แล้วขอรหัสใหม่';

  @override
  String watchPhoneElsewhere(String workspace) {
    return 'เข้าสู่ระบบอยู่ใน $workspace';
  }

  @override
  String get watchPhoneElsewhereUnknown => 'เข้าสู่ระบบอยู่ในพื้นที่ทำงานอื่น';

  @override
  String watchPhoneSignedIn(String name) {
    return '$name เข้าสู่ระบบแล้ว';
  }

  @override
  String get watchPhoneAllowTitle => 'การอนุญาตจากนาฬิกา';

  @override
  String get watchPhoneAllowMedium => 'ความเสี่ยงต่ำและปานกลาง';

  @override
  String get watchPhoneAllowMediumBody =>
      'ความเสี่ยงต่ำแตะครั้งเดียว ความเสี่ยงปานกลางกดค้าง ส่วนความเสี่ยงสูงและการจ่ายเงินต้องใช้โทรศัพท์เสมอ';

  @override
  String get watchPhoneAllowLow => 'ความเสี่ยงต่ำเท่านั้น';

  @override
  String get watchPhoneAllowNone => 'ไม่อนุญาตเลย';

  @override
  String get watchPhoneDetails => 'แสดงรายละเอียดบนนาฬิกา';

  @override
  String get watchPhoneDetailsBody =>
      'เมื่อปิด: นาฬิกาจะแสดงแค่จำนวนและชื่อบอต ไม่แสดงข้อความที่บอตเขียน';

  @override
  String get watchPhoneQuickReplies => 'ข้อความตอบด่วน';

  @override
  String get watchPhoneQuickRepliesBody =>
      'คำตอบสั้น ๆ ที่ส่งได้จากแถบแจ้งเตือน เพิ่มได้สูงสุด 6 รายการ';

  @override
  String get watchPhoneQuickAdd => 'เพิ่มข้อความตอบด่วน';

  @override
  String get watchPhoneQuickReset => 'ใช้ข้อความเริ่มต้น';

  @override
  String get watchPhoneHowTo => 'เพิ่ม Casama บนหน้าปัดนาฬิกา';

  @override
  String get watchPhoneHowToApple =>
      'แตะหน้าปัดนาฬิกาค้างไว้ แตะ แก้ไข แล้วเลือก Casama สำหรับกลไกหน้าปัด หมุน Digital Crown บนหน้าปัดเพื่อหา Casama ใน วิดเจ็ตซ้อนอัจฉริยะ';

  @override
  String get watchPhoneHowToWear =>
      'แตะหน้าปัดนาฬิกาค้างไว้เพื่อเพิ่มกลไกหน้าปัด Casama ปัดซ้ายจากหน้าปัดแล้วแตะ + เพื่อเพิ่มไทล์ Casama';

  @override
  String watchPhoneSigningInBanner(String name) {
    return 'กำลังเข้าสู่ระบบให้ $name…';
  }

  @override
  String get watchPhoneLockAsk => 'เข้าสู่ระบบนาฬิกาของคุณไหม';

  @override
  String get watchPhoneNudge =>
      'Casama ใช้งานบนนาฬิกาได้ด้วย ตอบบอตจากข้อมือคุณได้เลย';

  @override
  String get watchPhoneHandoffTitle => 'จากนาฬิกาของคุณ';

  @override
  String get watchPhoneRow => 'บอตของคุณบน Apple Watch หรือนาฬิกา Wear OS';

  @override
  String get watchPhoneAllowLowBody =>
      'ความเสี่ยงต่ำแตะครั้งเดียว นอกนั้นต้องใช้โทรศัพท์';

  @override
  String get watchPhoneAllowNoneBody =>
      'นาฬิกาทำได้แค่ปฏิเสธ หากต้องการอนุญาตให้ทำบนโทรศัพท์';

  @override
  String get watchPhoneDetailsLockOff =>
      'ปิดอยู่เพราะเปิดล็อกแอปไว้ นาฬิกาจึงไม่แสดงข้อความจากแชต เปิดสวิตช์นี้หากต้องการดู';

  @override
  String get watchPhoneQuickHint => 'คำตอบสั้น ๆ';

  @override
  String get watchPhoneQuickTooLong => 'ไม่เกิน 40 ตัวอักษร';

  @override
  String get watchPhoneQuickMoveUp => 'เลื่อนขึ้น';

  @override
  String get watchPhoneQuickMoveDown => 'เลื่อนลง';

  @override
  String get watchPhoneQuickDelete => 'ลบข้อความตอบนี้';

  @override
  String get watchPhoneCodeBody =>
      'เปิด Casama บนนาฬิกา แล้วเลือก เข้าสู่ระบบด้วยรหัส';

  @override
  String get watchPhoneAppleWatch => 'Apple Watch';

  @override
  String get watchPhoneWearOs => 'Wear OS';

  @override
  String get watchCompDescWorking => 'บอตตัวไหนทำงานอยู่และกำลังทำอะไร';

  @override
  String get watchCompDescBrief => 'ข้อมูลสรุปตอนเช้าวันนี้';

  @override
  String get watchCodeWaiting => 'กำลังรอรับรหัส…';

  @override
  String watchCodeA11y(String code) {
    return 'รหัสเข้าสู่ระบบ $code';
  }

  @override
  String get watchChooseBot => 'เลือกบอต';

  @override
  String get watchChannelRequests => 'คำขอ';

  @override
  String get watchChannelReplies => 'คำตอบ';

  @override
  String get watchChannelRuns => 'บอตที่กำลังทำงาน';

  @override
  String get watchChannelOther => 'อื่น ๆ';

  @override
  String get watchOtherWorkspace =>
      'รายการนี้อยู่ในพื้นที่ทำงานอื่น ตอบบนโทรศัพท์ของคุณ';

  @override
  String get watchReplySent => 'ส่งแล้ว';

  @override
  String get watchReplyNotSent => 'ส่งคำตอบของคุณไม่ได้';

  @override
  String watchAskDropped(String time) {
    return 'ส่งสิ่งที่ถามไว้ตอน $time ไม่ได้';
  }

  @override
  String get watchNeedsHttps =>
      'นาฬิกานี้เชื่อมต่อเซิร์ฟเวอร์ของคุณได้เฉพาะผ่าน https หรือในเครือข่ายบ้านเท่านั้น';

  @override
  String get watchSignIn => 'เข้าสู่ระบบ';

  @override
  String get watchNotOnWatch =>
      'นาฬิกานี้ตอบรายการนี้ไม่ได้ เปิดดูบนโทรศัพท์ของคุณ';

  @override
  String watchMoreOnPhone(String count) {
    return 'อีก $count รายการบนโทรศัพท์';
  }

  @override
  String get watchShareCrashReports => 'แชร์รายงานข้อผิดพลาด';

  @override
  String get showList => 'แสดงรายการ';

  @override
  String get hideList => 'ซ่อนรายการ';

  @override
  String get panePickLibrary => 'เลือกบางอย่างจากคลังเพื่อดูที่นี่';

  @override
  String get panePickSetting => 'เลือกการตั้งค่าเพื่อดูที่นี่';

  @override
  String get trackpad => 'แทร็กแพด';

  @override
  String get trackpadHint =>
      'หนึ่งนิ้วเลื่อนตัวชี้ สองนิ้วเลื่อนหน้าจอ แตะเพื่อคลิก';

  @override
  String get trackpadTakeControl => 'เข้าควบคุมเพื่อใช้งานแทร็กแพด';

  @override
  String get foldScreenTitle => 'หน้าจอพับได้';

  @override
  String get foldRowHelp => 'สิ่งที่ Casama มองเห็นจากหน้าจอของอุปกรณ์นี้';

  @override
  String get foldScreenHelp =>
      'วิธีจับถือและตำแหน่งรอยพับของอุปกรณ์ตามที่ Casama มองเห็นในตอนนี้ ลองกาง ปิด หรือพับเครื่องแล้วตัวเลขจะเปลี่ยนตาม คัดลอกค่าเหล่านี้ได้หากหน้าจอดูผิดปกติ';

  @override
  String get foldPose => 'ท่าพับ';

  @override
  String get foldWindow => 'หน้าต่าง';

  @override
  String get foldInsets => 'พื้นที่ปลอดภัย';

  @override
  String get foldStrip => 'แถบข้าง';

  @override
  String get foldFold => 'รอยพับ';

  @override
  String get foldHinge => 'บานพับ';

  @override
  String get foldSystemSays => 'สิ่งที่ระบบรายงาน';

  @override
  String get inviteGateLine => 'ตอนนี้ Casama Cloud เปิดเฉพาะผู้ที่ได้รับเชิญ';

  @override
  String get inviteGateSelfHost =>
      'การรัน Casama บนเซิร์ฟเวอร์ของคุณเองเปิดกว้างสำหรับทุกคน';

  @override
  String get joinTheWaitlist => 'ลงชื่อเข้าคิวรอ';

  @override
  String get iHaveAnInvite => 'ฉันมีคำเชิญ';

  @override
  String get waitlistSubtitle =>
      'เราเปิดรับทีละกลุ่ม เมื่อถึงคิวของคุณ คุณจะได้รับอีเมลแจ้งหนึ่งฉบับ';

  @override
  String get waitlistNote => 'คุณอยากให้บอตช่วยทำอะไรเป็นอย่างแรก';

  @override
  String get waitlistNoteHint => 'ไม่บังคับ';

  @override
  String get waitlistSelfHosting => 'ฉันรัน Casama บนเซิร์ฟเวอร์ของตัวเอง';

  @override
  String get waitlistNewsletter =>
      'ส่งอีเมลข่าวสารรายเดือนของ Casama ให้ฉันด้วย (มากสุดเดือนละ 1 ฉบับ)';

  @override
  String get waitlistAppleRelay =>
      'นี่คืออีเมลส่วนตัวที่ Apple สร้างให้คุณ เก็บไว้ได้เลยถ้าคุณจะเข้าสู่ระบบด้วย Apple โดย Apple จะส่งต่ออีเมลของเราไปยังกล่องข้อความของคุณ';

  @override
  String get waitlistJoinedTitle => 'คุณอยู่ในคิวรอแล้ว';

  @override
  String get waitlistJoinedBody =>
      'เราเปิดรับทีละกลุ่ม คุณจะได้รับอีเมลหนึ่งฉบับเมื่อถึงคิว และจะไม่มีอีเมลอื่นนอกจากคุณเลือกขอรับข่าวสารรายเดือน รู้จักคนที่ใช้ Casama อยู่ไหม ใช้คำเชิญจากเพื่อนเพื่อเข้าใช้งานได้ทันทีเลย';

  @override
  String get waitlistJoinedCode => 'มีรหัสเชิญแล้วใช่ไหม กรอกที่นี่ได้เลย';

  @override
  String get waitlistJoinedSelfHost =>
      'ไม่อยากรอใช่ไหม Casama เป็นโอเพนซอร์ส รันบนคอมพิวเตอร์ของคุณเองได้ตั้งแต่วันนี้';

  @override
  String get waitlistRunItYourself => 'รันด้วยตัวเอง';

  @override
  String get inviteSubtitle => 'ใส่รหัสเชิญ หรือวางลิงก์คำเชิญ';

  @override
  String get inviteCodeLabel => 'รหัสเชิญ';

  @override
  String get inviteNotFound =>
      'รหัสนี้ไม่ตรงกับคำเชิญใด ๆ ตรวจสอบแล้วลองอีกครั้ง';

  @override
  String inviteFromName(String name) {
    return '$name ชวนคุณมาใช้ Casama';
  }

  @override
  String get inviteFromFriend => 'เพื่อนคนหนึ่งชวนคุณมาใช้ Casama';

  @override
  String inviteFromCampaign(String label) {
    return 'คำเชิญของคุณ: $label';
  }

  @override
  String get inviteFromCasama => 'คำเชิญเข้าสู่ Casama ของคุณ';

  @override
  String get inviteChooseSignIn =>
      'ตอนนี้เลือกวิธีเข้าสู่ระบบ ใช้ที่อยู่อีเมลที่คุณต้องการสำหรับบัญชีของคุณ';

  @override
  String get inviteGoneHelp =>
      'คำเชิญรอบนี้หมดแล้ว ใส่อีเมลของคุณไว้เพื่อเข้าคิวรอในลำดับต้น ๆ';

  @override
  String get inviteEmailHelp =>
      'เราจะเปิดสิทธิ์ให้ที่อยู่อีเมลนี้ จากนั้นส่งลิงก์เข้าสู่ระบบไปให้';

  @override
  String inviteCheckInbox(String email) {
    return 'คุณเข้าใช้งานได้แล้ว เช็ก $email เพื่อดูลิงก์เข้าสู่ระบบ หรือพิมพ์รหัสจากอีเมลที่นี่';
  }

  @override
  String get inviteWaitlistedTitle => 'คุณอยู่ในคิวรอ';

  @override
  String get inviteWaitlisted =>
      'คำเชิญรอบนี้หมดแล้ว แต่คุณอยู่ในคิวลำดับต้น ๆ แล้ว';

  @override
  String get inviteUseEmailHere =>
      'บนอุปกรณ์นี้ ให้ใช้ ดำเนินการต่อด้วยอีเมล ส่วน Apple และ Google ใช้กับคำเชิญได้ในแอป iPhone, Mac และ Android';

  @override
  String get inviteDifferentCode => 'ใช้รหัสอื่น';

  @override
  String get inviteRefusedHelp =>
      'ลงชื่อเข้าคิวรอ แล้วเราจะส่งอีเมลแจ้งเมื่อถึงคิวของคุณ หรือใส่รหัสเชิญถ้าคุณมี';

  @override
  String get inviteRefusedWaitlisted =>
      'ตอนนี้ Casama Cloud เปิดให้เข้าเฉพาะผู้ได้รับเชิญเท่านั้น เราจะส่งอีเมลแจ้งเมื่อถึงคิวของคุณ มีรหัสเชิญอยู่แล้วใช่ไหม ใช้ได้เลยตอนนี้';

  @override
  String inviteFriendsInvitesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เหลือคำเชิญ $count สิทธิ์',
      zero: 'ไม่มีคำเชิญเหลือ',
    );
    return '$_temp0';
  }

  @override
  String inviteFriendsInvitesUsed(int used, int total) {
    return 'ใช้ไปแล้ว $used จาก $total สิทธิ์ แต่ละสิทธิ์ให้เพื่อนสร้างบัญชีได้';
  }

  @override
  String get inviteFriendsInvitesLocked =>
      'คำเชิญของคุณจะปลดล็อกหลังจากคุยแชทแรกจบ';

  @override
  String get inviteWaitingTitle => 'รอคำเชิญจากคุณอยู่';

  @override
  String get inviteWaitingUses =>
      'การกดรับเข้าใช้งานจะใช้คำเชิญของคุณ 1 สิทธิ์';

  @override
  String get inviteWaitingNoneLeft =>
      'คุณจะได้คำเชิญคืน 1 สิทธิ์เมื่อเพื่อนที่คุณชวนคุยแชตแรกจบ';

  @override
  String get inviteWaitingLetIn => 'รับเข้าใช้งาน';

  @override
  String inviteWaitingLetInLabel(String email) {
    return 'รับ $email เข้าใช้งาน';
  }

  @override
  String get inviteWaitingDone =>
      'เพื่อนจะได้รับอีเมลสำหรับสมัครใช้งานในอีกไม่กี่นาที';

  @override
  String inviteShareSaved(int count, String link) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ฉันเก็บหนึ่งในคำเชิญ Casama ที่มีอยู่ $count สิทธิ์ไว้ให้คุณนะ',
      one: 'ฉันเก็บคำเชิญ Casama ไว้ให้คุณนะ',
    );
    return '$_temp0 ตอนนี้ Casama ยังเข้าได้เฉพาะผู้มีคำเชิญเท่านั้น กดลิงก์นี้เข้าใช้งานได้เลย: $link';
  }

  @override
  String inviteShareSavedBonus(int count, String link, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ฉันเก็บหนึ่งในคำเชิญ Casama ที่มีอยู่ $count สิทธิ์ไว้ให้คุณนะ',
      one: 'ฉันเก็บคำเชิญ Casama ไว้ให้คุณนะ',
    );
    return '$_temp0 ตอนนี้ Casama ยังเข้าได้เฉพาะผู้มีคำเชิญ กดลิงก์นี้เข้าใช้งานได้เลย และคุณจะได้รับโควตาการใช้งานฟรี $amount หลังจบแชตแรก: $link';
  }

  @override
  String inviteShareNamed(String name, String text) {
    return '$name, $text';
  }

  @override
  String get inviteNameTitle => 'ส่งให้ใคร';

  @override
  String get inviteNameHelp =>
      'ใส่ชื่อของเพื่อน แล้วหน้าคำเชิญจะทักทายด้วยชื่อนั้น เว้นว่างไว้ก็ได้';

  @override
  String get inviteNameHint => 'ชื่อจริง';

  @override
  String get inviteNameShare => 'แชร์คำเชิญ';

  @override
  String get inviteAskTitle => 'ยังมีใครอีกที่น่าจะได้ใช้';

  @override
  String inviteAskBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'คุณมีคำเชิญเข้า Casama อยู่ $count สิทธิ์ แต่ละสิทธิ์ชวนเพื่อนเข้าใช้งานได้ทันที',
      one:
          'คุณมีคำเชิญเข้า Casama อยู่ 1 สิทธิ์ ใช้ชวนเพื่อนเข้าใช้งานได้ทันที',
    );
    return '$_temp0';
  }

  @override
  String inviteAskRewardBoth(String amount) {
    return 'คุณและเพื่อนจะได้รับโควตาการใช้งานฟรีคนละ $amount หลังเพื่อนคุยแชตแรกจบ';
  }

  @override
  String inviteAskReward(String amount) {
    return 'คุณจะได้รับโควตาการใช้งานฟรี $amount หลังเพื่อนคุยแชตแรกจบ';
  }

  @override
  String get inviteAskSend => 'ส่งคำเชิญ';

  @override
  String get inviteAskNotNow => 'ไม่ใช่ตอนนี้';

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
      other: 'สิทธิ์รีเซ็ตที่บันทึกไว้ $count ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String savedResetExpiry(String date) {
    return 'ใช้ภายในวันที่ $date';
  }

  @override
  String get savedResetUse => 'ใช้รีเซ็ต';

  @override
  String get savedResetConfirmTitle => 'ใช้สิทธิ์รีเซ็ตนี้ไหม';

  @override
  String get savedResetConfirmDaily =>
      'ล้างขีดจำกัดของวันนี้เพื่อให้บอตทำงานต่อได้วันนี้ ทำแล้วจะย้อนกลับไม่ได้';

  @override
  String get savedResetConfirmComputer =>
      'คืนชั่วโมงคอมพิวเตอร์ของเดือนนี้ให้ ทำแล้วจะย้อนกลับไม่ได้';

  @override
  String get savedResetOwnerRequired =>
      'เฉพาะเจ้าของพื้นที่ทำงานเท่านั้นที่ใช้ได้';

  @override
  String get savedResetPaused => 'หยุดพักไว้ชั่วคราว ลองกลับมาดูใหม่ไว้ทีหลัง';

  @override
  String get savedResetPeriodLimit =>
      'คุณใช้สิทธิ์รีเซ็ตของรอบนี้ไปแล้ว ใช้สิทธิ์นี้ได้อีกครั้งในรอบถัดไป';

  @override
  String get savedResetNothingToRefill =>
      'ยังไม่มีส่วนที่ต้องเติม เก็บไว้ใช้ตอนใกล้หมดนะ';

  @override
  String get savedResetNoBillingPeriod =>
      'ใช้ได้เมื่อแพ็กเกจของคุณตั้งค่าเสร็จแล้ว';

  @override
  String get savedResetUnavailable => 'ไม่พร้อมใช้งานในตอนนี้';

  @override
  String savedResetDone(String amount) {
    return 'ใช้รีเซ็ตแล้ว: เติม $amount แล้ว';
  }

  @override
  String get savedResetDoneNoCredits => 'ใช้รีเซ็ตแล้ว';

  @override
  String savedResetConfirm(String amount) {
    return 'เติมเครดิตที่รวมในแพ็กเกจของรอบนี้ $amount ทำแล้วจะย้อนกลับไม่ได้';
  }

  @override
  String get adminResets => 'Resets';

  @override
  String get resetsEnabled => 'เปิดใช้สิทธิ์รีเซ็ตที่บันทึกไว้';

  @override
  String get resetsOffNote =>
      'ปิดอยู่: จะไม่มีใครได้รับสิทธิ์รีเซ็ตที่บันทึกไว้';

  @override
  String get resetsDecrease => 'ลดจำนวน';

  @override
  String get resetsIncrease => 'เพิ่มจำนวน';

  @override
  String get resetsSettings => 'การตั้งค่า';

  @override
  String get resetsCampaigns => 'แคมเปญ';

  @override
  String get resetsStatLive => 'เปิดอยู่';

  @override
  String get resetsStatGiven => 'มอบแล้ว';

  @override
  String get resetsStatUsed => 'ใช้แล้ว';

  @override
  String get resetsStatRefilled => 'เติมแล้ว';

  @override
  String get resetsFilterActive => 'กำลังใช้งาน';

  @override
  String get resetsFilterEnded => 'สิ้นสุดแล้ว';

  @override
  String get resetsFilterAll => 'ทั้งหมด';

  @override
  String get resetsStateDraft => 'ฉบับร่าง';

  @override
  String get resetsStateScheduled => 'ตั้งเวลาไว้';

  @override
  String get resetsStateLive => 'กำลังใช้งาน';

  @override
  String get resetsStatePaused => 'หยุดชั่วคราว';

  @override
  String get resetsStateEnded => 'สิ้นสุดแล้ว';

  @override
  String get resetsStateCancelled => 'ยกเลิกแล้ว';

  @override
  String resetsBudgetUsed(String used, String budget) {
    return 'ใช้งบไปแล้ว $used จาก $budget';
  }

  @override
  String resetsGivenN(String count) {
    return 'มอบแล้ว $count';
  }

  @override
  String resetsUsedN(String count) {
    return 'ใช้แล้ว $count';
  }

  @override
  String resetsStartsEnds(String start, String end) {
    return 'เริ่ม $start · สิ้นสุด $end';
  }

  @override
  String get resetsToday => 'วันนี้';

  @override
  String get resetsTomorrow => 'พรุ่งนี้';

  @override
  String get resetsYesterday => 'เมื่อวาน';

  @override
  String get resetsAudienceEveryone => 'ทุกพื้นที่ทำงาน';

  @override
  String resetsAudienceWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count พื้นที่ทำงาน',
    );
    return '$_temp0';
  }

  @override
  String resetsAudienceJoinedBefore(String date) {
    return 'สมัครใช้งานก่อน $date';
  }

  @override
  String resetsAudienceLimited(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ใช้ถึงขีดจำกัดในช่วง $days วันที่ผ่านมา',
      one: 'ใช้ถึงขีดจำกัดวันนี้',
    );
    return '$_temp0';
  }

  @override
  String get resetsCancelCampaign => 'ยกเลิกแคมเปญ';

  @override
  String get resetsCancelConfirm => 'ยกเลิกแคมเปญนี้ไหม';

  @override
  String get resetsCancelConfirmBody =>
      'จะหยุดมอบสิทธิ์รีเซ็ตที่บันทึกไว้ทันที ทำแล้วจะย้อนกลับไม่ได้';

  @override
  String get resetsDeleteConfirm => 'ลบแคมเปญนี้ไหม';

  @override
  String get resetsDeleteConfirmBody => 'ฉบับร่างจะถูกลบถาวร';

  @override
  String get resetsNoCampaigns =>
      'ยังไม่มีแคมเปญ เริ่มสร้างแคมเปญเพื่อมอบสิทธิ์รีเซ็ตที่บันทึกไว้ให้หลายพื้นที่ทำงานพร้อมกัน';

  @override
  String get resetsNoMatches => 'ไม่มีแคมเปญในหน้านี้';

  @override
  String get resetsEditCampaign => 'แก้ไขแคมเปญ';

  @override
  String get resetsSectionBasics => 'ข้อมูลพื้นฐาน';

  @override
  String get resetsSectionAudience => 'กลุ่มเป้าหมาย';

  @override
  String get resetsSectionTiming => 'ช่วงเวลา';

  @override
  String get resetsSectionRefill => 'การเติม';

  @override
  String get resetsSectionWhat => 'สิ่งที่จะรีเซ็ต';

  @override
  String get resetsSectionNotify => 'การแจ้งเตือน';

  @override
  String get resetsPreviewLabel => 'สิ่งที่ผู้รับจะเห็น';

  @override
  String get resetsMonthly => 'รายเดือน';

  @override
  String get resetsYearly => 'รายปี';

  @override
  String get resetsPlanPlus => 'Plus';

  @override
  String get resetsPlanPro => 'Pro';

  @override
  String get resetsPlanMax => 'Max';

  @override
  String get resetsPlansLabel => 'แพ็กเกจ';

  @override
  String get resetsPlansHint => 'ไม่เลือกรายการใดเพื่อรวมทุกแพ็กเกจ';

  @override
  String get resetsWorkspacesLabel => 'พื้นที่ทำงาน';

  @override
  String get resetsWorkspacesHint => 'เว้นว่างไว้เพื่อรวมทุกพื้นที่ทำงาน';

  @override
  String get resetsSearchWorkspaces => 'ค้นหาพื้นที่ทำงานตามชื่อ';

  @override
  String get resetsNoWorkspaceMatch => 'ไม่มีพื้นที่ทำงานที่ตรงกัน';

  @override
  String resetsOnlyWorkspace(String name) {
    return 'เฉพาะ $name';
  }

  @override
  String get resetsJoinedBefore => 'สมัครใช้งานก่อน';

  @override
  String get resetsLimitedDaysLabel => 'ใช้ถึงขีดจำกัดในช่วง N วันที่ผ่านมา';

  @override
  String get resetsStartsLabel => 'เริ่ม';

  @override
  String get resetsEndsLabel => 'หมดอายุ';

  @override
  String resetsPercentValue(int percent) {
    return 'เติม $percent% ของเครดิตที่รวมในแพ็กเกจ';
  }

  @override
  String get resetsCapLabel => 'สูงสุดต่อการใช้ 1 ครั้ง';

  @override
  String get resetsBudgetLabel => 'งบประมาณรวม';

  @override
  String get resetsOptional => 'ไม่บังคับ';

  @override
  String resetsEstimate(int count, String credits, String cost) {
    return 'เข้าถึงประมาณ $count พื้นที่ทำงาน · เครดิตรวม $credits · ต้นทุนประมาณ $cost';
  }

  @override
  String get resetsEstimating => 'กำลังคำนวณจำนวนที่เข้าถึง…';

  @override
  String get resetsEstimateNeedsFields =>
      'กรอกข้อมูลให้ครบเพื่อดูจำนวนที่เข้าถึง';

  @override
  String get resetsLockedNote =>
      'แคมเปญนี้กำลังทำงานอยู่ แก้ไขได้เฉพาะข้อความ วันหมดอายุ งบประมาณ และการแจ้งเตือน';

  @override
  String get resetsRequired => 'ต้องกรอก';

  @override
  String get resetsTooLong => 'ไม่เกิน 120 ตัวอักษร';

  @override
  String get resetsDaysInvalid => 'ใส่ 1 ถึง 365 วัน';

  @override
  String get resetsMoneyInvalid => 'ใส่ 0 ขึ้นไป';

  @override
  String get resetsExpiryBeforeStart => 'เลือกเวลาสิ้นสุดหลังเวลาเริ่มต้น';

  @override
  String resetsGivenTo(String name) {
    return 'มอบสิทธิ์รีเซ็ตที่บันทึกไว้ให้ $name แล้ว';
  }

  @override
  String get resetsCampaignSaved => 'บันทึกแคมเปญแล้ว';

  @override
  String get resetsDefaultMessage =>
      'สิทธิ์รีเซ็ตที่บันทึกไว้จาก Casama ใช้ได้เมื่อคุณใช้ถึงขีดจำกัด';

  @override
  String resetsGiveName(String name) {
    return 'สิทธิ์รีเซ็ตที่บันทึกไว้สำหรับ $name';
  }

  @override
  String get resetsOneWorkspace => 'พื้นที่ทำงานเดียว';

  @override
  String get resetsPickWorkspace =>
      'เลือกพื้นที่ทำงานเพื่อดูสิทธิ์รีเซ็ตที่บันทึกไว้ของพื้นที่นั้น';

  @override
  String get resetsAllHistory => 'ประวัติทั้งหมด';

  @override
  String get resetsAllWorkspaces => 'ทุกพื้นที่ทำงาน';

  @override
  String get resetsNoEvents => 'ยังไม่มีรายการ';

  @override
  String get resetsEventGiven => 'มอบสิทธิ์รีเซ็ตที่บันทึกไว้แล้ว';

  @override
  String get resetsEventUsed => 'ใช้สิทธิ์รีเซ็ตที่บันทึกไว้แล้ว';

  @override
  String get resetsEventRevoked => 'เรียกคืนแล้ว';

  @override
  String get resetsEventUndone => 'ยกเลิกการเติมแล้ว';

  @override
  String get resetsEventExpired => 'หมดอายุโดยไม่ได้ใช้';

  @override
  String get resetsEventCreated => 'สร้างแคมเปญแล้ว';

  @override
  String get resetsEventEdited => 'แก้ไขแคมเปญแล้ว';

  @override
  String get resetsEventStarted => 'เริ่มแคมเปญแล้ว';

  @override
  String get resetsEventEnded => 'จบแคมเปญแล้ว';

  @override
  String get resetsEventScheduled => 'ตั้งเวลาแคมเปญแล้ว';

  @override
  String get resetsEventPaused => 'หยุดแคมเปญชั่วคราวแล้ว';

  @override
  String get resetsEventResumed => 'ทำแคมเปญต่อแล้ว';

  @override
  String get resetsEventCancelled => 'ยกเลิกแคมเปญแล้ว';

  @override
  String get resetsEventDeleted => 'ลบแคมเปญแล้ว';

  @override
  String get resetsEventSettings => 'เปลี่ยนการตั้งค่าแล้ว';

  @override
  String get resetsRevokeConfirm => 'เรียกคืนสิทธิ์รีเซ็ตที่บันทึกไว้นี้ไหม';

  @override
  String get resetsRevokeConfirmBody =>
      'พื้นที่ทำงานจะเสียสิทธิ์นี้ก่อนได้ใช้งาน';

  @override
  String get resetsUndoConfirm => 'ยกเลิกการเติมนี้ไหม';

  @override
  String get resetsUndoConfirmBody => 'ระบบจะหักเครดิตที่เติมไว้คืน';

  @override
  String get resetsPerPeriod => 'จำนวนครั้งที่ใช้ได้ต่อพื้นที่ทำงานต่อรอบ';

  @override
  String get resetsMaxHeld => 'จำนวนสิทธิ์รีเซ็ตที่บันทึกไว้สูงสุด';

  @override
  String get resetsNotifyOwners => 'แจ้งเตือนเจ้าของอินสแตนซ์';

  @override
  String get resetsNewCampaign => 'แคมเปญใหม่';

  @override
  String get resetsName => 'ชื่อ';

  @override
  String get resetsMessage => 'ข้อความถึงผู้รับ';

  @override
  String get resetsPlans =>
      'รหัสแพ็กเกจ คั่นด้วยเครื่องหมายจุลภาค (เว้นว่างหมายถึงทั้งหมด)';

  @override
  String get resetsWorkspaces =>
      'ID พื้นที่ทำงาน คั่นด้วยเครื่องหมายจุลภาค (เว้นว่างหมายถึงทั้งหมด)';

  @override
  String get resetsBefore => 'สร้างก่อน (วันและเวลา ไม่บังคับ)';

  @override
  String get resetsLimitedDays =>
      'ใช้ถึงขีดจำกัดในช่วง N วันที่ผ่านมา (ไม่บังคับ)';

  @override
  String get resetsStart => 'เริ่ม (วันและเวลา)';

  @override
  String get resetsExpiry => 'หมดอายุ (วันและเวลา)';

  @override
  String get resetsPercent => 'เครดิตที่รวมในแพ็กเกจที่จะเติม (%)';

  @override
  String get resetsCap => 'จำนวนเงินสูงสุดต่อครั้งเป็นดอลลาร์ (ไม่บังคับ)';

  @override
  String get resetsBudget => 'งบประมาณเครดิตรวมเป็นดอลลาร์ (ไม่บังคับ)';

  @override
  String get resetsDaily => 'ล้างขีดจำกัดโมเดลของวันนี้';

  @override
  String get resetsComputer => 'เติมชั่วโมงคอมพิวเตอร์ของเดือนนี้';

  @override
  String get resetsArrival => 'แจ้งเตือนเมื่อได้รับ';

  @override
  String get resetsReminder => 'เตือนก่อนหมดอายุ';

  @override
  String get resetsPreviewSave => 'ดูตัวอย่างและบันทึก';

  @override
  String get resetsSchedule => 'ตั้งเวลา';

  @override
  String get resetsPause => 'หยุดชั่วคราว';

  @override
  String get resetsResume => 'ทำต่อ';

  @override
  String resetsPreviewMessage(int count, String credits, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count พื้นที่ทำงาน · เติมสูงสุด $credits · ค่าใช้จ่ายโดยประมาณ $cost',
    );
    return '$_temp0';
  }

  @override
  String get resetsWorkspace =>
      'ID พื้นที่ทำงาน (เว้นว่างเพื่อดูประวัติทั้งหมด)';

  @override
  String get resetsHistory => 'โหลดประวัติ';

  @override
  String get resetsGive => 'มอบสิทธิ์รีเซ็ตที่บันทึกไว้';

  @override
  String get resetsCopyCsv => 'คัดลอก CSV';

  @override
  String get resetsRevoke => 'เรียกคืน';

  @override
  String get resetsUndo => 'ยกเลิกการเติมที่ยังไม่ได้ใช้';

  @override
  String get adminVendors => 'Vendors';

  @override
  String get vendorNeedsAttention => 'บริการภายนอกต้องได้รับการดูแล';

  @override
  String get vendorNotSetUp => 'ยังไม่ได้ตั้งค่า';

  @override
  String get vendorCheckNow => 'ตรวจตอนนี้';

  @override
  String get vendorLimit => 'ขีดจำกัดหรือยอดที่เติมล่วงหน้า';

  @override
  String get vendorWarnAt => 'เตือนเมื่อถึง';

  @override
  String get vendorExpiry => 'หมดอายุ';

  @override
  String vendorMonthlyRenewals(String amount) {
    return 'ต่ออายุ: $amount ต่อเดือน';
  }

  @override
  String vendorRunsOutIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ที่ความเร็วนี้จะหมดในอีกประมาณ $days วัน',
      zero: 'ที่ความเร็วนี้จะหมดวันนี้',
    );
    return '$_temp0';
  }

  @override
  String vendorHistoryShowAll(int count) {
    return 'แสดงทั้งหมด $count รายการ';
  }

  @override
  String get vendorHistory => 'ค่าที่อ่านได้ล่าสุด';

  @override
  String get vendorSave => 'บันทึก';

  @override
  String get vendorEnabled => 'เปิดการเฝ้าติดตามแล้ว';

  @override
  String get vendorUnknown => 'ไม่ทราบ';

  @override
  String get vendorLow => 'ใกล้หมด';

  @override
  String get vendorOut => 'หมด';

  @override
  String get vendorOk => 'ปกติ';

  @override
  String get vendorNoReading => 'ยังไม่มีค่าที่อ่านได้';

  @override
  String vendorSummaryAttention(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการต้องตรวจสอบ',
    );
    return '$_temp0';
  }

  @override
  String vendorSummaryOk(int count) {
    return '$count รายการปกติ';
  }

  @override
  String vendorSummaryIdle(int count) {
    return '$count รายการยังไม่ได้ตั้งค่า';
  }

  @override
  String get vendorNoVendors => 'ยังไม่มีบริการให้ติดตาม';

  @override
  String get vendorCheckAll => 'ตรวจทั้งหมด';

  @override
  String vendorCheckingProgress(int done, int total) {
    return 'กำลังตรวจ $done จาก $total';
  }

  @override
  String vendorCheckedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ตรวจสอบแล้ว $count บริการ',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ตรวจสอบไม่สำเร็จ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get vendorGroupAttention => 'ต้องดูแล';

  @override
  String get vendorGroupHealthy => 'ปกติ';

  @override
  String get vendorGroupIdle => 'ยังไม่ได้ตั้งค่าหรือปิดอยู่';

  @override
  String vendorShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แสดงอีก $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get vendorShowLess => 'แสดงน้อยลง';

  @override
  String get vendorOff => 'ปิด';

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
    return 'เหลือ $amount';
  }

  @override
  String vendorWarnBelowCaption(String amount) {
    return 'เตือนเมื่อต่ำกว่า $amount';
  }

  @override
  String vendorResetsWhen(String when) {
    return 'รีเซ็ต $when';
  }

  @override
  String vendorRenewsOn(String date) {
    return 'ต่ออายุ $date';
  }

  @override
  String vendorExpiredOn(String date) {
    return 'หมดอายุ $date';
  }

  @override
  String vendorInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count นาที',
    );
    return '$_temp0';
  }

  @override
  String vendorInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String vendorInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count วัน',
    );
    return '$_temp0';
  }

  @override
  String vendorCheckedAgo(String when) {
    return 'ตรวจเมื่อ $when';
  }

  @override
  String get vendorSourceApi => 'จากบริการ';

  @override
  String get vendorSourceOwnCount => 'Casama นับเอง';

  @override
  String get vendorSourceManual => 'กรอกด้วยตัวเอง';

  @override
  String vendorReadingError(String error) {
    return 'การตรวจล่าสุดล้มเหลว: $error';
  }

  @override
  String get vendorNotSetUpHint => 'เพิ่มคีย์บนเซิร์ฟเวอร์เพื่อเริ่มตรวจสอบ';

  @override
  String get vendorOffHint => 'ปิดการเฝ้าติดตามอยู่';

  @override
  String get vendorPickOne => 'เลือกบริการเพื่อดูรายละเอียด';

  @override
  String get vendorSectionStatus => 'สถานะ';

  @override
  String get vendorSectionActions => 'การจัดการ';

  @override
  String get vendorSectionAlerts => 'การแจ้งเตือน';

  @override
  String get vendorSectionPlan => 'แพ็กเกจ';

  @override
  String vendorWarnAtValue(int percent) {
    return 'เตือนเมื่อใช้ไป $percent%';
  }

  @override
  String get vendorWarnAtHelp => 'แถบวัดจะเปลี่ยนเป็นสีเหลืองอำพันที่จุดนี้';

  @override
  String get vendorPeriod => 'รอบเวลา';

  @override
  String get vendorPeriodNone => 'ไม่ได้ตั้ง';

  @override
  String get vendorPeriodDay => 'รายวัน';

  @override
  String get vendorPeriodMonth => 'รายเดือน';

  @override
  String get vendorPeriodBilling => 'ทุกรอบบิล';

  @override
  String get vendorPeriodPrepaid => 'เติมเงินล่วงหน้า';

  @override
  String get vendorDateNotSet => 'ไม่ได้ตั้ง';

  @override
  String get vendorClearDate => 'ล้างวันที่';

  @override
  String get vendorLimitInvalid => 'ใส่ตัวเลขที่มากกว่า 0';

  @override
  String get vendorAmountInvalid => 'ใส่ 0 ขึ้นไป';

  @override
  String get vendorMonthsInvalid => 'ใส่ 1 ถึง 120 เดือน';

  @override
  String get vendorWarnAtInvalid => 'เลือกจุดแจ้งเตือนระหว่าง 1% ถึง 100%';

  @override
  String get vendorSaved => 'บันทึกการตั้งค่าแล้ว';

  @override
  String get vendorCheckDone => 'ตรวจแล้ว';

  @override
  String get vendorHistoryEmpty => 'ยังไม่มีค่าที่อ่านได้';

  @override
  String get vendorCheckFailed => 'ตรวจไม่สำเร็จ';

  @override
  String get vendorResets => 'รีเซ็ต';

  @override
  String get vendorSource => 'แหล่งที่มา';

  @override
  String get vendorBilling => 'การเรียกเก็บเงินและการเติม';

  @override
  String get vendorBalanceWarning => 'เตือนเมื่อยอดคงเหลือต่ำกว่า';

  @override
  String get vendorPeriodStart => 'วันเริ่มต้นรอบ';

  @override
  String get vendorInvalidSettings =>
      'ใส่ขีดจำกัดที่เป็นค่าบวก ค่าเตือนระหว่าง 0 ถึง 1 และวันที่ที่ถูกต้อง';

  @override
  String get card24hRange => 'ช่วง 24 ชั่วโมง';

  @override
  String get card52wRange => 'ช่วง 52 สัปดาห์';

  @override
  String get cardAgain => 'อีกครั้ง';

  @override
  String get cardAgoSuffix => 'ที่แล้ว';

  @override
  String get cardAirQuality => 'คุณภาพอากาศ';

  @override
  String get cardAqiAdviceBad =>
      'ทุกคนควรลดกิจกรรมกลางแจ้งที่ใช้แรงมากหรือใช้เวลานาน และปิดหน้าต่างไว้';

  @override
  String get cardAqiAdviceGood => 'วันที่เหมาะจะออกไปข้างนอก';

  @override
  String get cardAqiAdviceModerate =>
      'เหมาะสำหรับคนส่วนใหญ่ ผู้ที่ไวต่อมลพิษมากอาจต้องระวังตัวเล็กน้อย';

  @override
  String get cardAqiAdviceSensitive =>
      'เด็ก ผู้สูงอายุ และผู้ที่เป็นโรคหอบหืดควรจำกัดการทำกิจกรรมกลางแจ้งเป็นเวลานาน';

  @override
  String get cardAqiGood => 'ดี';

  @override
  String get cardAqiHazardous => 'อันตราย';

  @override
  String get cardAqiModerate => 'ปานกลาง';

  @override
  String get cardAqiSensitive => 'เริ่มมีผลกระทบต่อกลุ่มเสี่ยง';

  @override
  String get cardAqiUnhealthy => 'ไม่ดีต่อสุขภาพ';

  @override
  String get cardAqiVeryUnhealthy => 'ไม่ดีต่อสุขภาพอย่างยิ่ง';

  @override
  String get cardBaggage => 'สัมภาระ';

  @override
  String get cardCalcAmount => 'จำนวนเงิน';

  @override
  String get cardCalcBill => 'ยอดบิล';

  @override
  String get cardCalcDiscount => 'ส่วนลด';

  @override
  String get cardCalcDiscountTitle => 'ส่วนลด';

  @override
  String get cardCalcGross => 'รวมภาษี';

  @override
  String get cardCalcGrowth => 'การเติบโต';

  @override
  String get cardCalcInterest => 'ดอกเบี้ย';

  @override
  String get cardCalcLoan => 'เงินกู้';

  @override
  String get cardCalcMonthly => 'ต่อเดือน';

  @override
  String get cardCalcMonthlyPayment => 'ค่างวดรายเดือน';

  @override
  String get cardCalcNet => 'ก่อนภาษี';

  @override
  String get cardCalcPeople => 'จำนวนคน';

  @override
  String get cardCalcPerPerson => 'จ่ายคนละ';

  @override
  String get cardCalcPrice => 'ราคา';

  @override
  String get cardCalcPrincipal => 'เงินต้น';

  @override
  String get cardCalcRate => 'อัตรารายปี';

  @override
  String get cardCalcSavings => 'เงินออม';

  @override
  String get cardCalcStart => 'เริ่มต้นด้วย';

  @override
  String get cardCalcTax => 'ภาษี';

  @override
  String get cardCalcTaxIncluded => 'รวมภาษีแล้ว';

  @override
  String get cardCalcTaxRate => 'อัตราภาษี';

  @override
  String get cardCalcTip => 'ทิป';

  @override
  String get cardCalcTipAmount => 'ทิป';

  @override
  String get cardCalcTipSplit => 'คำนวณทิปและหารบิล';

  @override
  String get cardCalcTotal => 'ยอดรวม';

  @override
  String get cardCalcTotalInterest => 'ดอกเบี้ยรวม';

  @override
  String get cardCalcTotalPaid => 'ยอดจ่ายทั้งหมด';

  @override
  String get cardCalcUnits => 'แปลงหน่วย';

  @override
  String get cardCalcValue => 'ค่า';

  @override
  String get cardCalcVat => 'ภาษี';

  @override
  String get cardCalcYears => 'จำนวนปี';

  @override
  String get cardCalcYouPay => 'คุณจ่าย';

  @override
  String get cardCalcYouPutIn => 'เงินที่คุณใส่';

  @override
  String get cardCalcYouSave => 'คุณประหยัดได้';

  @override
  String get cardCall => 'โทร';

  @override
  String get cardCaloriesWord => 'แคลอรี';

  @override
  String get cardComparison => 'การเปรียบเทียบ';

  @override
  String get cardCondClear => 'ท้องฟ้าโปร่ง';

  @override
  String get cardCondCloudy => 'มีเมฆมาก';

  @override
  String get cardCondDrizzle => 'ฝนปรอย';

  @override
  String get cardCondFog => 'มีหมอก';

  @override
  String get cardCondHail => 'ลูกเห็บตก';

  @override
  String get cardCondHeavyRain => 'ฝนตกหนัก';

  @override
  String get cardCondHeavySnow => 'หิมะตกหนัก';

  @override
  String get cardCondLightRain => 'ฝนตกเล็กน้อย';

  @override
  String get cardCondLightSnow => 'หิมะตกเล็กน้อย';

  @override
  String get cardCondMostlyClear => 'ท้องฟ้าโปร่งเป็นส่วนใหญ่';

  @override
  String get cardCondPartlyCloudy => 'มีเมฆบางส่วน';

  @override
  String get cardCondRain => 'ฝนตก';

  @override
  String get cardCondShowers => 'ฝนตกเป็นช่วง ๆ';

  @override
  String get cardCondSleet => 'ฝนปนหิมะ';

  @override
  String get cardCondSnow => 'หิมะตก';

  @override
  String get cardCondThunder => 'พายุฝนฟ้าคะนอง';

  @override
  String get cardCons => 'ข้อเสีย';

  @override
  String get cardCopied => 'คัดลอกแล้ว';

  @override
  String get cardCopy => 'คัดลอกเป็นข้อความ';

  @override
  String get cardCouldntUpdate => 'อัปเดตไม่ได้';

  @override
  String get cardCurrency => 'สกุลเงิน';

  @override
  String get cardDayLength => 'ความยาวกลางวัน';

  @override
  String get cardDayRange => 'ช่วงอุณหภูมิของวัน';

  @override
  String get cardDays => 'วัน';

  @override
  String get cardDelay => 'ล่าช้า';

  @override
  String get cardDictionary => 'พจนานุกรม';

  @override
  String get cardEmail => 'อีเมล';

  @override
  String get cardFlightCancelled => 'ยกเลิกแล้ว';

  @override
  String get cardFlightDiverted => 'เปลี่ยนเส้นทาง';

  @override
  String get cardFlightInAir => 'กำลังบินอยู่';

  @override
  String get cardFlightIncident => 'มีเหตุขัดข้อง';

  @override
  String get cardFlightLanded => 'ลงจอดแล้ว';

  @override
  String get cardFlightScheduled => 'ตรงเวลา';

  @override
  String cardStaysFromNight(String price) {
    return 'เริ่มต้น $price ต่อคืน';
  }

  @override
  String get cardStaysANight => 'ต่อคืน';

  @override
  String cardStaysNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n คืน',
    );
    return '$_temp0';
  }

  @override
  String cardStaysGuests(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ผู้เข้าพัก $n คน',
    );
    return '$_temp0';
  }

  @override
  String cardStaysRooms(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ห้อง',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysSortBest => 'แนะนำที่สุด';

  @override
  String get cardStaysSortCheapest => 'ถูกที่สุด';

  @override
  String get cardStaysSortTopRated => 'คะแนนสูงสุด';

  @override
  String get cardStaysSortClosest => 'ใกล้ที่สุด';

  @override
  String get cardStaysFilterFreeCancel => 'ยกเลิกฟรี';

  @override
  String get cardStaysFilterBreakfast => 'อาหารเช้า';

  @override
  String get cardStaysFilterPayAtHotel => 'จ่ายที่โรงแรม';

  @override
  String get cardStaysFilterStars => '4 ดาวขึ้นไป';

  @override
  String get cardStaysFilterRated => 'คะแนน 8+';

  @override
  String get cardStaysList => 'รายการ';

  @override
  String get cardStaysMap => 'แผนที่';

  @override
  String get cardStaysEdit => 'แก้ไข';

  @override
  String cardStaysRating(String value, String max) {
    return '$value จาก $max';
  }

  @override
  String cardStaysKm(String km) {
    return 'ห่างจากใจกลาง $km กม.';
  }

  @override
  String cardStaysStars(int n) {
    return '$n ดาว';
  }

  @override
  String cardStaysTotalNights(String price, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$price สำหรับ $n คืน',
    );
    return '$_temp0';
  }

  @override
  String cardStaysMoreSites(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+$n เว็บไซต์เพิ่มเติม',
    );
    return '$_temp0';
  }

  @override
  String get cardStaysViewDeal => 'ดูดีล';

  @override
  String get cardStaysView => 'ดู';

  @override
  String cardStaysShowAll(int n) {
    return 'แสดงทั้งหมด $n รายการ';
  }

  @override
  String get cardStaysShowFewer => 'แสดงน้อยลง';

  @override
  String get cardStaysNone => 'ไม่มีรายการที่ตรงกับตัวกรองนี้';

  @override
  String get cardStaysNoMap => 'ไม่มีสถานที่ใดในนี้ที่มีตำแหน่งบนแผนที่';

  @override
  String get cardStaysNoDeals => 'ไม่มีราคาสำหรับวันเหล่านี้';

  @override
  String get cardStaysCheck => 'ระบบจะตรวจสอบราคาอีกครั้งบนเว็บไซต์จองที่พัก';

  @override
  String cardStaysCompare(int n) {
    return 'เปรียบเทียบ ($n)';
  }

  @override
  String get cardStaysCompareHint => 'เลือกได้สูงสุด 4 รายการเพื่อเปรียบเทียบ';

  @override
  String get cardStaysComparePick => 'เลือกเพื่อเปรียบเทียบ';

  @override
  String get cardStaysCompareTitle => 'เปรียบเทียบ';

  @override
  String get cardStaysRowNight => 'ราคาต่อคืน';

  @override
  String get cardStaysRowTotal => 'รวม';

  @override
  String get cardStaysRowRating => 'คะแนน';

  @override
  String get cardStaysRowStars => 'ระดับดาว';

  @override
  String get cardStaysRowDistance => 'ระยะทาง';

  @override
  String get cardStaysYes => 'มี';

  @override
  String get cardStaysNo => 'ไม่มี';

  @override
  String get cardStaysTermFreeCancel => 'ยกเลิกฟรี';

  @override
  String get cardStaysTermBreakfast => 'รวมอาหารเช้า';

  @override
  String get cardStaysTermNoBreakfast => 'ไม่รวมอาหารเช้า';

  @override
  String get cardStaysTermPayAtHotel => 'จ่ายที่โรงแรม';

  @override
  String get cardStaysTermNonRefundable => 'คืนเงินไม่ได้';

  @override
  String get cardStaysDetailsTitle => 'ที่พัก';

  @override
  String get cardStaysCheapest => 'ถูกที่สุด';

  @override
  String get cardStaysAmenities => 'สิ่งอำนวยความสะดวก';

  @override
  String cardStaysCheckIn(String time) {
    return 'เช็คอิน $time';
  }

  @override
  String cardStaysCheckOut(String time) {
    return 'เช็คเอาต์ $time';
  }

  @override
  String get cardStaysNearby => 'ใกล้เคียง';

  @override
  String get cardStaysHotelSite => 'เว็บไซต์โรงแรม';

  @override
  String get cardStaysBook => 'จองให้หน่อย';

  @override
  String cardStaysBookLabel(String name, String site) {
    return 'จอง $name บน $site';
  }

  @override
  String cardStaysPhoto(int n, int total) {
    return 'รูปที่ $n จาก $total';
  }

  @override
  String cardStaysTrendTitle(String place) {
    return '$place · ราคาตามเดือน';
  }

  @override
  String cardStaysTrendClass(int n) {
    return '$n★';
  }

  @override
  String cardStaysTrendCheapest(String month, String price) {
    return 'ถูกที่สุด: $month ประมาณ $price ต่อคืน';
  }

  @override
  String get cardStaysTrendNote => 'เป็นการคาดการณ์ ไม่ใช่ราคาจริง ณ ปัจจุบัน';

  @override
  String get cardStaysTrendPick => 'เลือกวัน';

  @override
  String get cardStaysSearchTitle => 'ค้นหาที่พัก';

  @override
  String get cardStaysSearchWhere => 'ที่ไหน';

  @override
  String get cardStaysSearchWhereHint => 'เมือง ย่าน หรือโรงแรม';

  @override
  String get cardStaysSearchDates => 'เลือกวัน';

  @override
  String get cardStaysSearchAdults => 'ผู้ใหญ่';

  @override
  String get cardStaysSearchRooms => 'จำนวนห้อง';

  @override
  String get cardStaysSearchBudget => 'งบต่อคืน (ไม่บังคับ)';

  @override
  String get cardStaysSearchNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get cardStaysSearchGo => 'ค้นหาที่พัก';

  @override
  String get cardStaysSearchSent => 'กำลังค้นหา';

  @override
  String cardStaysSearchLabel(String where, String dates) {
    return 'ที่พักใน $where, $dates';
  }

  @override
  String cardStaysFewer(String label) {
    return 'น้อยลง: $label';
  }

  @override
  String cardStaysMore(String label) {
    return 'เพิ่มเติม: $label';
  }

  @override
  String get cardStaysAmenityPool => 'สระว่ายน้ำ';

  @override
  String get cardStaysAmenityParking => 'ที่จอดรถ';

  @override
  String get cardStaysAmenityPets => 'นำสัตว์เลี้ยงเข้าพักได้';

  @override
  String get cardStaysAmenityGym => 'ฟิตเนส';

  @override
  String get cardStaysAmenitySpa => 'สปา';

  @override
  String get cardStaysAmenityKitchen => 'ห้องครัว';

  @override
  String get cardStaysAmenityWifi => 'WiFi';

  @override
  String get cardStaysAmenityAirCon => 'เครื่องปรับอากาศ';

  @override
  String get cardProductsTitle => 'สินค้าที่น่าซื้อ';

  @override
  String cardProductsFrom(String price) {
    return 'เริ่มต้น $price';
  }

  @override
  String cardProductsUnder(String price) {
    return 'ไม่เกิน $price';
  }

  @override
  String get cardProductsSortBest => 'แนะนำที่สุด';

  @override
  String get cardProductsSortCheapest => 'ถูกที่สุด';

  @override
  String get cardProductsSortTopRated => 'คะแนนสูงสุด';

  @override
  String get cardProductsOnSale => 'ลดราคาอยู่';

  @override
  String get cardProductsRated => 'คะแนน 4+';

  @override
  String cardProductsOff(int pct) {
    return '−$pct%';
  }

  @override
  String get cardProductsOtherStores => 'และร้านค้าอื่น ๆ';

  @override
  String cardProductsShowAll(int n) {
    return 'แสดงทั้งหมด $n รายการ';
  }

  @override
  String get cardProductsShowFewer => 'แสดงน้อยลง';

  @override
  String get cardProductsShowMore => 'แสดงเพิ่มเติม';

  @override
  String get cardProductsNone => 'ไม่มีรายการที่ตรงกับตัวกรองนี้';

  @override
  String get cardProductsCheck => 'ระบบจะตรวจสอบราคาอีกครั้งที่ร้านค้า';

  @override
  String get cardProductsBuy => 'ซื้อ';

  @override
  String get cardProductsCompareStores => 'เปรียบเทียบร้านค้า';

  @override
  String cardProductsCompareLabel(String title) {
    return 'เปรียบเทียบร้านค้าสำหรับ $title';
  }

  @override
  String get cardProductsBuyForMe => 'ซื้อให้หน่อย';

  @override
  String cardProductsBuyLabel(String title, String store) {
    return 'ซื้อ $title ที่ $store';
  }

  @override
  String get cardProductsRowPrice => 'ราคา';

  @override
  String get cardProductsRowStore => 'ร้านค้า';

  @override
  String get cardProductsRowRating => 'คะแนน';

  @override
  String get cardProductsRowDelivery => 'การจัดส่ง';

  @override
  String cardProductsDelivery(String text) {
    return 'การจัดส่ง: $text';
  }

  @override
  String cardProductsBy(String brand) {
    return 'โดย $brand';
  }

  @override
  String get cardProductsOffers => 'ร้านค้า';

  @override
  String get cardProductsLowest => 'ยอดรวมต่ำสุด';

  @override
  String cardProductsTotal(String price) {
    return 'รวม $price';
  }

  @override
  String get cardProductsOutOfStock => 'สินค้าหมด';

  @override
  String get cardProductsFeatures => 'รายละเอียด';

  @override
  String get cardProductsReviews => 'ความเห็นจากผู้ซื้อ';

  @override
  String get cardCheckoutTitle => 'ตรวจสอบก่อนจ่ายเงิน';

  @override
  String get cardCheckoutTotal => 'ยอดรวม';

  @override
  String cardCheckoutQty(int n) {
    return '× $n';
  }

  @override
  String get cardCheckoutOpen => 'เปิดหน้าเว็บ';

  @override
  String get cardCheckoutCancel => 'ยกเลิก';

  @override
  String get cardCheckoutChange => 'เปลี่ยน';

  @override
  String get cardCheckoutConfirm => 'ยืนยันและจ่าย';

  @override
  String get cardCheckoutCancelLabel => 'ยกเลิกรายการนี้';

  @override
  String get cardCheckoutChangeLabel => 'เปลี่ยนแปลงบางอย่าง';

  @override
  String cardCheckoutConfirmLabel(String total, String seller) {
    return 'ยืนยันยอด $total ที่ $seller';
  }

  @override
  String cardCheckoutConfirmNoSellerLabel(String total) {
    return 'ยืนยันยอด $total';
  }

  @override
  String get cardCheckoutConfirmed => 'ยืนยันแล้ว';

  @override
  String get cardCheckoutChanging => 'กำลังเปลี่ยน';

  @override
  String get cardCheckoutCancelled => 'ยกเลิกแล้ว';

  @override
  String get cardBookingTitle => 'การจองของคุณ';

  @override
  String cardBookingWith(String site) {
    return 'จองผ่าน $site';
  }

  @override
  String get cardBookingCheckIn => 'เช็คอิน';

  @override
  String get cardBookingCheckOut => 'เช็คเอาต์';

  @override
  String get cardBookingConfirmation => 'หมายเลขยืนยันการจอง';

  @override
  String get cardBookingCopy => 'คัดลอกหมายเลขยืนยันการจอง';

  @override
  String get cardBookingPaid => 'จ่ายแล้ว';

  @override
  String get cardBookingPayAtHotel => 'จ่ายที่โรงแรม';

  @override
  String cardBookingCancelBy(String date) {
    return 'ยกเลิกฟรีได้ถึงวันที่ $date';
  }

  @override
  String get cardBookingDirections => 'เส้นทาง';

  @override
  String get cardBookingManage => 'จัดการการจอง';

  @override
  String get cardBookingCalendar => 'เพิ่มลงปฏิทิน';

  @override
  String cardBookingCalendarLabel(String name) {
    return 'เพิ่ม $name ลงในปฏิทิน';
  }

  @override
  String cardOrderNumber(String id) {
    return 'คำสั่งซื้อ $id';
  }

  @override
  String cardOrderPlaced(String date) {
    return 'สั่งซื้อเมื่อ $date';
  }

  @override
  String get cardOrderStepOrdered => 'สั่งซื้อแล้ว';

  @override
  String get cardOrderStepShipped => 'จัดส่งแล้ว';

  @override
  String get cardOrderStepOut => 'กำลังนำส่ง';

  @override
  String get cardOrderStepDelivered => 'จัดส่งสำเร็จ';

  @override
  String get cardOrderCancelled => 'ยกเลิกแล้ว';

  @override
  String get cardOrderReturned => 'ส่งคืนแล้ว';

  @override
  String cardOrderArrives(String date) {
    return 'คาดว่าจะได้รับ $date';
  }

  @override
  String get cardOrderTracking => 'หมายเลขติดตามพัสดุ';

  @override
  String get cardOrderCopy => 'คัดลอกหมายเลขติดตามพัสดุ';

  @override
  String get cardOrderTrack => 'ติดตามพัสดุ';

  @override
  String cardOrderTrackLabel(String number) {
    return 'ติดตามพัสดุ $number';
  }

  @override
  String get cardOrderPage => 'หน้าคำสั่งซื้อ';

  @override
  String get cardFaresBest => 'ดีที่สุด';

  @override
  String get cardFaresCheapest => 'ถูกที่สุด';

  @override
  String get cardFaresFastest => 'เร็วที่สุด';

  @override
  String get cardFaresDirectOnly => 'บินตรงเท่านั้น';

  @override
  String get cardFaresDirect => 'บินตรง';

  @override
  String cardFaresStops(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'แวะพัก $n ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresBook => 'จอง';

  @override
  String cardFaresFromPrice(String price) {
    return 'เริ่มต้น $price';
  }

  @override
  String cardFaresTravellers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ผู้เดินทาง $n คน',
    );
    return '$_temp0';
  }

  @override
  String cardFaresNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n คืน',
    );
    return '$_temp0';
  }

  @override
  String get cardFaresEconomy => 'ชั้นประหยัด';

  @override
  String get cardFaresPremium => 'ชั้นประหยัดพรีเมียม';

  @override
  String get cardFaresBusiness => 'ชั้นธุรกิจ';

  @override
  String get cardFaresFirst => 'ชั้นหนึ่ง';

  @override
  String cardFaresTypical(String low, String high) {
    return 'ปกติ $low–$high สำหรับทริปนี้';
  }

  @override
  String get cardFaresLevelLow => 'ตอนนี้ราคาต่ำ';

  @override
  String get cardFaresLevelTypical => 'ตอนนี้ราคาปกติ';

  @override
  String get cardFaresLevelHigh => 'ตอนนี้ราคาสูง';

  @override
  String cardFaresShowAll(int n) {
    return 'แสดงทั้งหมด $n เที่ยวบิน';
  }

  @override
  String get cardFaresShowFewer => 'แสดงน้อยลง';

  @override
  String get cardFaresNoDirect => 'ไม่มีเที่ยวบินตรงในการค้นหานี้';

  @override
  String get cardFaresOutboundOnly =>
      'ราคาที่แสดงเป็นราคาตลอดทริป เลือกเที่ยวบินขากลับได้บน Google Flights';

  @override
  String get cardFaresSeeAll => 'ดูทั้งหมดบน Google Flights';

  @override
  String get cardFaresCheck =>
      'ราคาสำหรับผู้เดินทางทุกคน และจะตรวจสอบอีกครั้งบนเว็บไซต์จองตั๋ว';

  @override
  String cardFaresBags(int cabin, int checked) {
    return 'กระเป๋าถือขึ้นเครื่อง $cabin ใบ, สัมภาระโหลดใต้ท้องเครื่อง $checked ใบ';
  }

  @override
  String get cardFaresAffiliate =>
      'Casama อาจได้รับค่าคอมมิชชันเมื่อคุณจองผ่านลิงก์เหล่านี้ โดยไม่ทำให้ราคาเปลี่ยนแปลง';

  @override
  String cardFaresCompare(String site) {
    return 'เปรียบเทียบบน $site';
  }

  @override
  String get cardFaresWatch => 'ติดตามราคา';

  @override
  String cardFaresWatching(String date) {
    return 'กำลังติดตาม · สิ้นสุด $date';
  }

  @override
  String cardFaresWatchingBelow(String price, String date) {
    return 'ติดตามเมื่อไม่เกิน $price · สิ้นสุด $date';
  }

  @override
  String get cardFaresWatchStop => 'หยุด';

  @override
  String get cardFaresWatchTitle => 'ติดตามราคานี้';

  @override
  String get cardFaresWatchBody =>
      'Casama จะเช็กราคานี้วันละหลายครั้งและแจ้งเตือนคุณเมื่อราคาลดลง โดยจะหยุดติดตามอัตโนมัติเมื่อเลยวันเดินทางหรือครบ 60 วัน';

  @override
  String get cardFaresWatchTarget => 'แจ้งเตือนเมื่อต่ำกว่า (ไม่บังคับ)';

  @override
  String get cardFaresWatchAnyDrop => 'เว้นว่างไว้เพื่อรับแจ้งเมื่อราคาลดลงมาก';

  @override
  String get cardFaresWatchStart => 'ติดตาม';

  @override
  String get cardFaresWatchStarted =>
      'กำลังติดตามราคานี้ คุณจะได้รับการแจ้งเตือนเมื่อราคาลดลง';

  @override
  String get cardFaresWatchStopped => 'หยุดติดตามราคานี้แล้ว';

  @override
  String get cardFaresWatchFull =>
      'คุณติดตามครบ 10 ราคาแล้ว หยุดติดตามสักรายการใน การตั้งค่า → การ์ด ก่อน';

  @override
  String get cardFaresWatchFailed => 'เปลี่ยนการติดตามราคาไม่ได้ ลองอีกครั้ง';

  @override
  String get cardFaresFlagSeparate => 'ตั๋วแยกใบ';

  @override
  String get cardFaresFlagOvernight => 'ต่อเครื่องข้ามคืน';

  @override
  String get cardFaresFlagAirport => 'เปลี่ยนสนามบิน';

  @override
  String get cardFaresFlagShort => 'เวลาต่อเครื่องสั้น';

  @override
  String get cardFaresFlagLong => 'เวลาต่อเครื่องนาน';

  @override
  String get cardFaresNoteSeparate =>
      'ใช้คนละสายการบินในขาเดียว จึงอาจเป็นตั๋วแยกใบ หากพลาดเที่ยวบินต่อเครื่อง เที่ยวบินถัดไปอาจไม่ได้รับความคุ้มครอง ตรวจสอบรายละเอียดบนเว็บไซต์จองตั๋ว';

  @override
  String get cardFaresNoteOvernight => 'มีการต่อเครื่องข้ามคืน';

  @override
  String get cardFaresNoteAirport => 'เที่ยวบินต่อเครื่องออกจากคนละสนามบิน';

  @override
  String get cardFaresNoteShort => 'เวลาต่อเครื่องน้อยกว่า 1 ชั่วโมง';

  @override
  String get cardFaresNoteLong => 'เวลาต่อเครื่องนานกว่า 8 ชั่วโมง';

  @override
  String get cardFaresOutbound => 'ขาไป';

  @override
  String get cardFaresReturn => 'ขากลับ';

  @override
  String cardFaresEmissions(int kg) {
    return 'ปล่อย CO₂ ประมาณ $kg กก. ต่อผู้เดินทาง';
  }

  @override
  String cardFaresLayover(String time, String place) {
    return 'ต่อเครื่อง $time ที่ $place';
  }

  @override
  String cardFaresLeaveFrom(String place) {
    return 'เที่ยวบินถัดไปออกจาก $place';
  }

  @override
  String get cardFaresViewFailed => 'โหลดค่าโดยสารเหล่านี้ไม่ได้';

  @override
  String get cardFaresTryAgain => 'ลองอีกครั้ง';

  @override
  String get cardFaresMorning => 'เช้า';

  @override
  String get cardFaresAfternoon => 'บ่าย';

  @override
  String get cardFaresEvening => 'เย็น';

  @override
  String get cardFaresNight => 'กลางคืน';

  @override
  String get cardFaresTime => 'เวลา';

  @override
  String get cardFaresAirlines => 'สายการบิน';

  @override
  String get cardFaresBagIncluded => 'รวมสัมภาระ';

  @override
  String get cardFaresNoMatch => 'ไม่มีเที่ยวบินที่ตรงกับตัวกรองนี้';

  @override
  String get cardFaresOpenInChat => 'เปิดในแชต';

  @override
  String cardFaresOpenLabel(String route, String date) {
    return 'แสดงเที่ยวบิน $route วันที่ $date';
  }

  @override
  String get cardFaresEdit => 'แก้ไขการค้นหา';

  @override
  String get cardFaresDetails => 'รายละเอียด';

  @override
  String get cardFaresSinceStart => 'ตั้งแต่เริ่มติดตาม';

  @override
  String get cardFareCalOneWay => 'เที่ยวเดียว';

  @override
  String cardFareCalReturn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'กลับหลัง $n คืน',
    );
    return '$_temp0';
  }

  @override
  String get cardFareCalLow => 'ต่ำ';

  @override
  String get cardFareCalUsual => 'ปกติ';

  @override
  String get cardFareCalHigh => 'สูง';

  @override
  String cardFareCalCheapest(String day, String price) {
    return 'ถูกที่สุด: $day · $price';
  }

  @override
  String get cardFareCalSeeFares => 'ดูค่าโดยสาร';

  @override
  String cardFareCalDay(String day, String price) {
    return '$day: $price';
  }

  @override
  String cardFareCalNoPrice(String day) {
    return '$day: ไม่มีราคา';
  }

  @override
  String cardFareExploreAnywhere(String from) {
    return 'จาก $from · ทุกที่';
  }

  @override
  String cardFareExploreAbroad(String from) {
    return 'จาก $from · ต่างประเทศ';
  }

  @override
  String cardFareExploreDomestic(String from) {
    return 'จาก $from · ในประเทศเดียวกัน';
  }

  @override
  String cardFareExploreCountry(String from, String country) {
    return '$from → $country';
  }

  @override
  String cardFareExploreUnder(String price) {
    return 'ไม่เกิน $price';
  }

  @override
  String get cardFlightSearchTitle => 'ค้นหาเที่ยวบิน';

  @override
  String get cardFlightSearchReturn => 'ไป-กลับ';

  @override
  String get cardFlightSearchOneWay => 'เที่ยวเดียว';

  @override
  String get cardFlightSearchFrom => 'จาก';

  @override
  String get cardFlightSearchTo => 'ถึง';

  @override
  String get cardFlightSearchPlaceHint => 'เมืองหรือสนามบิน';

  @override
  String get cardFlightSearchAnywhere => 'ที่ไหนก็ได้';

  @override
  String get cardFlightSearchSwap => 'สลับต้นทาง-ปลายทาง';

  @override
  String get cardFlightSearchPickDates => 'เลือกวัน';

  @override
  String get cardFlightSearchPickDate => 'เลือกวันที่';

  @override
  String get cardFlightSearchWholeMonth => 'ทั้งเดือน';

  @override
  String get cardFlightSearchNights => 'จำนวนคืนที่พัก';

  @override
  String get cardFlightSearchAdults => 'ผู้ใหญ่';

  @override
  String get cardFlightSearchChildren => 'เด็ก (2 ถึง 11 ปี)';

  @override
  String get cardFlightSearchInfants => 'ทารก (ต่ำกว่า 2 ปี)';

  @override
  String get cardFlightSearchNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get cardFlightSearchSent => 'กำลังค้นหา…';

  @override
  String cardFlightSearchLabel(String route, String dates) {
    return 'เที่ยวบิน $route, $dates';
  }

  @override
  String get cardFareTrendNow => 'ถูกที่สุดตอนนี้';

  @override
  String cardFareTrendHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n วันล่าสุด',
    );
    return '$_temp0';
  }

  @override
  String cardFareTrendSeen(String low, String high) {
    return 'ตั้งแต่ $low ถึง $high';
  }

  @override
  String get cardFareTrendNote =>
      'นี่คือประวัติราคาที่ผ่านมา ไม่ใช่การคาดการณ์ ราคาเปลี่ยนแปลงได้ตลอดเวลา';

  @override
  String get cardFareWatchesTitle => 'รายการติดตามราคา';

  @override
  String get cardFareWatchesNone =>
      'คุณยังไม่ได้ติดตามราคาใด ๆ แตะ ติดตามราคา บนการ์ดค่าโดยสารเพื่อเริ่มต้น';

  @override
  String get cardFareWatchesNoPrice => 'ยังไม่มีราคา';

  @override
  String cardFareWatchesTarget(String price) {
    return 'เป้าหมาย $price';
  }

  @override
  String get cardFareWatchesAnyDrop => 'เมื่อราคาลดลงมาก';

  @override
  String cardFareWatchesLow(String price) {
    return 'ต่ำสุด $price';
  }

  @override
  String cardFareWatchesEnds(String date) {
    return 'สิ้นสุด $date';
  }

  @override
  String get cardsFareWatches => 'รายการติดตามราคา';

  @override
  String get cardsFareWatchesNone =>
      'ยังไม่มีรายการติดตามราคา แตะ ติดตามราคา บนการ์ดค่าโดยสารเที่ยวบินเพื่อรับการแจ้งเตือนเมื่อราคาลดลง';

  @override
  String cardsFareWatchLine(String price, String date) {
    return 'ตอนนี้ $price · สิ้นสุด $date';
  }

  @override
  String get cardFromBot => 'เขียนโดยบอต ข้อมูลอาจคลาดเคลื่อนได้';

  @override
  String get cardFullRecipe => 'สูตรเต็ม';

  @override
  String get cardGate => 'ประตูขึ้นเครื่อง';

  @override
  String get cardGo => 'เริ่ม';

  @override
  String get cardHeads => 'หัว';

  @override
  String get cardHolidays => 'วันหยุดราชการ';

  @override
  String get cardHoursShort => 'ชม.';

  @override
  String get cardHumidity => 'ความชื้น';

  @override
  String get cardItsTime => 'ได้เวลาแล้ว!';

  @override
  String get cardJustNow => 'เมื่อสักครู่';

  @override
  String get cardLast24h => '24 ชั่วโมงที่ผ่านมา';

  @override
  String get cardLast30Days => '30 วันที่ผ่านมา';

  @override
  String get cardListen => 'ฟัง';

  @override
  String get cardLiveNow => 'ตอนนี้';

  @override
  String get cardLongWeekend => 'วันหยุดยาว';

  @override
  String get cardLostShort => 'แพ้';

  @override
  String get cardMarket24h => '24/7';

  @override
  String get cardMarketCap => 'มูลค่าตลาด';

  @override
  String get cardMarketClosed => 'ปิดตลาด';

  @override
  String get cardMarketOpen => 'เปิดตลาด';

  @override
  String get cardMarketPost => 'นอกเวลาทำการ';

  @override
  String get cardMarketPre => 'ก่อนเปิดตลาด';

  @override
  String get cardMessage => 'ข้อความ';

  @override
  String get cardMinutesShort => 'นาที';

  @override
  String get cardMoonFirstQuarter => 'จันทร์ครึ่งดวงข้างขึ้น';

  @override
  String get cardMoonFull => 'จันทร์เพ็ญ';

  @override
  String get cardMoonLastQuarter => 'จันทร์ครึ่งดวงข้างแรม';

  @override
  String get cardMoonNew => 'จันทร์ดับ';

  @override
  String get cardMoonWaningCrescent => 'จันทร์เสี้ยวข้างแรม';

  @override
  String get cardMoonWaningGibbous => 'จันทร์ค่อนดวงข้างแรม';

  @override
  String get cardMoonWaxingCrescent => 'จันทร์เสี้ยวข้างขึ้น';

  @override
  String get cardMoonWaxingGibbous => 'จันทร์ค่อนดวงข้างขึ้น';

  @override
  String get cardMore => 'เพิ่มเติม';

  @override
  String get cardNext24h => '24 ชั่วโมงข้างหน้า';

  @override
  String get cardNoAlerts => 'ไม่มีการแจ้งเตือน';

  @override
  String get cardNoAlertsLong => 'ไม่มีประกาศเตือนสภาพอากาศในพื้นที่นี้ตอนนี้';

  @override
  String get cardNoChart => 'ไม่มีกราฟสำหรับช่วงเวลานี้';

  @override
  String get cardNoGames => 'ไม่มีการแข่งขัน';

  @override
  String get cardNoHolidays => 'ไม่มีวันหยุดราชการเหลือในปีนี้แล้ว';

  @override
  String get cardNoQuakes => 'ไม่มีแผ่นดินไหวขนาดดังกล่าวในช่วงที่ผ่านมา';

  @override
  String get cardNoStorms => 'ไม่มีพายุที่ก่อตัว';

  @override
  String get cardNoStormsLong =>
      'ไม่มีพายุหมุนเขตร้อนที่กำลังเคลื่อนตัวอยู่ในตอนนี้';

  @override
  String get cardNotAdvice => 'ไม่ใช่คำแนะนำทางการเงิน';

  @override
  String get cardNow => 'ตอนนี้';

  @override
  String get cardNutritionFacts => 'ข้อมูลโภชนาการ';

  @override
  String get cardOpen => 'เปิด';

  @override
  String get cardOpenSource => 'ดูแหล่งที่มา';

  @override
  String get cardParcel => 'พัสดุ';

  @override
  String get cardParcelDelivered => 'จัดส่งสำเร็จ';

  @override
  String get cardParcelInTransit => 'อยู่ระหว่างขนส่ง';

  @override
  String get cardParcelOrdered => 'สร้างใบปะหน้าแล้ว';

  @override
  String get cardParcelOut => 'กำลังนำส่ง';

  @override
  String get cardParcelProblem => 'เกิดปัญหา';

  @override
  String get cardParcelNoLive =>
      'ไม่มีสถานะล่าสุดสำหรับหมายเลขนี้ หน้าเว็บของผู้ให้บริการขนส่งจะมีข้อมูลล่าสุด';

  @override
  String cardParcelTrackOn(String site) {
    return 'ติดตามบน $site';
  }

  @override
  String get cardPin => 'ปักหมุดไปยังวิดเจ็ต';

  @override
  String get cardPinFailed => 'ปักหมุดการ์ดนี้ไม่ได้';

  @override
  String get cardPinned => 'ปักหมุดไปยังวิดเจ็ตแล้ว';

  @override
  String get cardPinnedWaiting =>
      'ปักหมุดแล้ว อนุญาตให้บอตนี้แสดงบนวิดเจ็ตเพื่อดูได้เลย';

  @override
  String get cardPlayedShort => 'แข่ง';

  @override
  String get cardPointsShort => 'คะแนน';

  @override
  String get cardPrevClose => 'ราคาปิดก่อนหน้า';

  @override
  String get cardPros => 'ข้อดี';

  @override
  String get cardProsCons => 'ข้อดีและข้อเสีย';

  @override
  String get cardQuiz => 'แบบทดสอบ';

  @override
  String get cardRain => 'ฝน';

  @override
  String get cardRainChance => 'โอกาสเกิดฝน';

  @override
  String get cardRandom => 'สุ่ม';

  @override
  String get cardReadMore => 'อ่านต่อ';

  @override
  String get cardReferenceRates => 'อัตราอ้างอิงจากธนาคารกลาง เผยแพร่รายวัน';

  @override
  String get cardRefresh => 'รีเฟรช';

  @override
  String get cardReport => 'แจ้งข้อมูลผิดพลาด';

  @override
  String get cardReported => 'ขอบคุณ เราจะตรวจสอบให้';

  @override
  String get cardSameTime => 'เวลาเดียวกัน';

  @override
  String get cardScores => 'ผลคะแนน';

  @override
  String get cardSecondsShort => 'วินาที';

  @override
  String get cardServings => 'สำหรับกี่ที่';

  @override
  String get cardShareImage => 'แชร์เป็นรูปภาพ';

  @override
  String cardShowMore(int count) {
    return 'แสดงอีก $count รายการ';
  }

  @override
  String get cardShowLess => 'แสดงน้อยลง';

  @override
  String cardSourcesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n แหล่งที่มา',
    );
    return '$_temp0';
  }

  @override
  String get cardSourcesTitle => 'แหล่งที่มา';

  @override
  String get cardViewFullTable => 'ดูตารางเต็ม';

  @override
  String get cardCopyTable => 'คัดลอกตาราง';

  @override
  String get cardStandings => 'อันดับตาราง';

  @override
  String get cardStorms => 'พายุหมุนเขตร้อน';

  @override
  String get cardSunMoon => 'ดวงอาทิตย์และดวงจันทร์';

  @override
  String get cardSunrise => 'ดวงอาทิตย์ขึ้น';

  @override
  String get cardSunset => 'ดวงอาทิตย์ตก';

  @override
  String get cardSwap => 'สลับ';

  @override
  String get cardSynonyms => 'คล้ายกัน:';

  @override
  String get cardTails => 'ก้อย';

  @override
  String get cardTeam => 'ทีม';

  @override
  String get cardTerminal => 'อาคารผู้โดยสาร';

  @override
  String get cardTimeIn => 'เวลาในแต่ละสถานที่';

  @override
  String get cardTimeline => 'ไทม์ไลน์';

  @override
  String get cardToday => 'วันนี้';

  @override
  String get cardTomorrow => 'พรุ่งนี้';

  @override
  String get cardTranslation => 'คำแปล';

  @override
  String get cardTsunami => 'สึนามิ';

  @override
  String get cardUnpin => 'นำออกจากวิดเจ็ต';

  @override
  String get cardUnpinned => 'นำออกจากวิดเจ็ตแล้ว';

  @override
  String get cardUv => 'UV';

  @override
  String get cardUvExtreme => 'สูงจัด';

  @override
  String get cardUvHigh => 'สูง';

  @override
  String get cardUvLow => 'ต่ำ';

  @override
  String get cardUvModerate => 'ปานกลาง';

  @override
  String get cardUvVeryHigh => 'สูงมาก';

  @override
  String get cardVolume => 'ปริมาณซื้อขาย';

  @override
  String get cardWatchlist => 'รายการเฝ้าดู';

  @override
  String get cardWeather => 'สภาพอากาศ';

  @override
  String get cardWeatherAlerts => 'เตือนภัยสภาพอากาศ';

  @override
  String get cardWebsite => 'เว็บไซต์';

  @override
  String get cardWind => 'ลม';

  @override
  String get cardWonShort => 'ชนะ';

  @override
  String get cardWorldClock => 'นาฬิกาโลก';

  @override
  String get cardYesterday => 'เมื่อวาน';

  @override
  String get cardQuakesWorld => 'แผ่นดินไหวรุนแรงที่สุดวันนี้';

  @override
  String cardMinutesAgo(int n) {
    return '$n นาทีที่แล้ว';
  }

  @override
  String cardHoursAgo(int n) {
    return '$n ชม. ที่แล้ว';
  }

  @override
  String cardStale(String ago) {
    return 'อัปเดตไม่ได้ · ข้อมูลเมื่อ $ago';
  }

  @override
  String cardUpdated(String ago) {
    return 'อัปเดตเมื่อ $ago';
  }

  @override
  String cardDelayed(int minutes) {
    return 'ล่าช้า $minutes นาที';
  }

  @override
  String cardHighLow(String high, String low) {
    return 'สูง $high  ต่ำ $low';
  }

  @override
  String cardFeelsLike(String temp) {
    return 'รู้สึกเหมือน $temp';
  }

  @override
  String cardNextDays(int n) {
    return '$n วัน';
  }

  @override
  String cardUntil(String when) {
    return 'ถึง $when';
  }

  @override
  String cardAlertCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'การแจ้งเตือนที่มีผล $n รายการ',
    );
    return '$_temp0';
  }

  @override
  String cardAqiMainPollutant(String pollutant) {
    return 'ส่วนใหญ่เป็น $pollutant';
  }

  @override
  String cardPollenKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'alder': 'ละอองเกสรอัลเดอร์',
      'birch': 'ละอองเกสรเบิร์ช',
      'grass': 'ละอองเกสรหญ้า',
      'mugwort': 'ละอองเกสรมักเวิร์ต',
      'olive': 'ละอองเกสรมะกอก',
      'ragweed': 'ละอองเกสรแร็กวีด',
      'other': 'ละอองเกสร',
    });
    return '$_temp0';
  }

  @override
  String cardDuration(int h, int m) {
    return '$h ชม. $m นาที';
  }

  @override
  String cardGoldenHour(String time) {
    return 'แสงสีทองตั้งแต่ $time';
  }

  @override
  String cardMoonLit(int pct) {
    return 'สว่าง $pct%';
  }

  @override
  String cardMoonrise(String time) {
    return 'ขึ้น $time';
  }

  @override
  String cardMoonset(String time) {
    return 'ตก $time';
  }

  @override
  String cardRangeChange(String range) {
    return 'เปลี่ยนแปลงในช่วง $range';
  }

  @override
  String cardUpDown(int up, int down) {
    return 'ขึ้น $up · ลง $down';
  }

  @override
  String cardRatesOf(String date) {
    return 'อัตรา ณ วันที่ $date';
  }

  @override
  String cardAtTime(String when) {
    return 'ณ $when';
  }

  @override
  String cardInDays(int n) {
    return 'ในอีก $n วัน';
  }

  @override
  String cardPercentThere(int pct) {
    return 'ถึงแล้ว $pct%';
  }

  @override
  String cardQuakesNear(String place) {
    return 'แผ่นดินไหวใกล้ $place';
  }

  @override
  String cardQuakeCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'แผ่นดินไหว $n ครั้ง',
      zero: 'ไม่มี',
    );
    return '$_temp0';
  }

  @override
  String cardDepth(String depth) {
    return 'ลึก $depth';
  }

  @override
  String cardAway(String distance) {
    return 'ห่างออกไป $distance';
  }

  @override
  String cardStormCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'กำลังเกิดขึ้น $n รายการ',
    );
    return '$_temp0';
  }

  @override
  String cardAlertLevel(String level) {
    return 'แจ้งเตือนระดับ $level';
  }

  @override
  String cardGameCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n เกม',
    );
    return '$_temp0';
  }

  @override
  String cardLiveCount(int n) {
    return 'ถ่ายทอดสด $n คู่';
  }

  @override
  String cardMinutes(int n) {
    return '$n นาที';
  }

  @override
  String cardExpected(String date) {
    return 'คาดว่า $date';
  }

  @override
  String cardCalories(int n) {
    return '$n กิโลแคลอรี';
  }

  @override
  String cardStepsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ขั้นตอน',
    );
    return '$_temp0';
  }

  @override
  String cardWins(int n) {
    return 'ชนะ $n';
  }

  @override
  String cardServingSize(String size) {
    return 'หนึ่งหน่วยบริโภค: $size';
  }

  @override
  String cardChecksPassed(int passed, int total) {
    return 'ผ่าน $passed จาก $total รายการ';
  }

  @override
  String cardTotal(int n) {
    return 'รวม $n';
  }

  @override
  String cardCalcAfterYears(int n) {
    return 'หลังจาก $n ปี';
  }

  @override
  String get cardsSettingsTitle => 'การ์ด';

  @override
  String get cardsSettingsRow => 'เมืองหลัก หน่วย และแหล่งข้อมูล';

  @override
  String get cardsSettingsIntro =>
      'บอตตอบเรื่องสภาพอากาศ ราคา อัตราแลกเปลี่ยน เวลา และอีกมากมายด้วยการ์ดข้อมูลจริงที่อัปเดตเสมอ เมืองหลักของคุณจะถูกใช้เมื่อคุณถามโดยไม่ได้ระบุสถานที่';

  @override
  String get cardsSettingsSaveFailed => 'บันทึกไม่ได้ ลองอีกครั้ง';

  @override
  String get cardsHomeCity => 'เมืองหลัก';

  @override
  String get cardsHomeClear => 'ล้าง';

  @override
  String get cardsHomeNone =>
      'ยังไม่ได้ตั้งค่า บอตจะใช้เมืองหลักในเขตเวลาของคุณจนกว่าคุณจะเลือกเมือง';

  @override
  String get cardsHomeSearch => 'ค้นหาเมืองของคุณ';

  @override
  String get cardsHomePrivacy =>
      'เก็บเฉพาะชื่อเมือง ไม่เก็บที่อยู่ของคุณ โดยส่งเป็นพิกัดแบบปัดเศษไปยังบริการสภาพอากาศ';

  @override
  String get cardsUnits => 'หน่วย';

  @override
  String get cardsTemperature => 'อุณหภูมิ';

  @override
  String get cardsWind => 'ลม';

  @override
  String get cardsRain => 'ฝน';

  @override
  String get cardsDistance => 'ระยะทาง';

  @override
  String get cardsPrices => 'ราคา';

  @override
  String get cardsRedUp => 'สีแดงหมายถึงขึ้น';

  @override
  String get cardsRedUpHint =>
      'แสดงราคาที่เพิ่มขึ้นเป็นสีแดงและราคาที่ลดลงเป็นสีเขียว ตามแบบตลาดในจีน ญี่ปุ่น และเกาหลี';

  @override
  String get cardsSources => 'แหล่งข้อมูล';

  @override
  String get cardsSourcesIntro =>
      'การ์ดจะระบุที่มาและเวลาของข้อมูล บริการต่อไปนี้เป็นผู้ให้ข้อมูล:';

  @override
  String get cardFewerServings => 'ลดจำนวนที่';

  @override
  String get cardMoreServings => 'เพิ่มจำนวนที่';

  @override
  String get cropTitle => 'ย้ายและปรับขนาด';

  @override
  String get cropDone => 'เสร็จสิ้น';

  @override
  String get cropPosition => 'ตำแหน่งรูปภาพ';

  @override
  String get cropMoveUp => 'เลื่อนขึ้น';

  @override
  String get cropMoveDown => 'เลื่อนลง';

  @override
  String get cropMoveLeft => 'เลื่อนซ้าย';

  @override
  String get cropMoveRight => 'เลื่อนขวา';

  @override
  String get cropRotate => 'หมุน';

  @override
  String get cropMirror => 'กลับด้าน';

  @override
  String get cropReset => 'รีเซ็ต';

  @override
  String get cropZoom => 'ซูม';

  @override
  String get cropZoomIn => 'ซูมเข้า';

  @override
  String get cropZoomOut => 'ซูมออก';

  @override
  String get cropSoft => 'ซูมเข้ามาก: รูปอาจดูไม่คมชัด';

  @override
  String get cropAnimatedStill => 'รูปเคลื่อนไหวจะแสดงเป็นภาพนิ่ง';

  @override
  String get cropBackground => 'พื้นหลัง';

  @override
  String get cropBackgroundNone => 'ไม่มี';

  @override
  String cropBackgroundBot(String name) {
    return 'สีของ $name';
  }

  @override
  String get cropBackgroundWhite => 'สีขาว';

  @override
  String get cropBackgroundBlack => 'สีดำ';

  @override
  String get cropUnreadable =>
      'เปิดรูปนี้ที่นี่ไม่ได้ ลองใช้ไฟล์ JPEG หรือ PNG';

  @override
  String cropTooBig(String size) {
    return 'ไฟล์นี้มีขนาด $size ซึ่งเกินขีดจำกัด 40 MB';
  }

  @override
  String get botPicture => 'รูปภาพ';

  @override
  String botPictureTitle(String name) {
    return 'รูปภาพของ $name';
  }

  @override
  String botPictureChange(String name) {
    return 'เปลี่ยนรูปภาพของ $name';
  }

  @override
  String get botPicturePaste => 'วางรูปภาพ';

  @override
  String get botPictureDraw => 'สร้างด้วย AI';

  @override
  String get botPictureDrawHelp => 'Casama วาดให้เลือก 2 แบบ';

  @override
  String get botPictureRecrop => 'ครอบตัดใหม่';

  @override
  String get botPictureMascot => 'ใช้มาสคอตแทน';

  @override
  String get botPictureRemove => 'ลบรูปภาพ';

  @override
  String get botPictureRecent => 'ล่าสุด';

  @override
  String get botPictureUpdated => 'อัปเดตรูปภาพแล้ว';

  @override
  String get botPictureRemoved => 'ลบรูปภาพแล้ว';

  @override
  String get botPictureFailed => 'บันทึกรูปภาพไม่ได้';

  @override
  String botPictureDrop(String name) {
    return 'วางเพื่อใช้เป็นรูปภาพของ $name';
  }

  @override
  String botPictureUseAs(String name) {
    return 'ใช้เป็นรูปภาพของ $name';
  }

  @override
  String get botPictureUseAsBot => 'ใช้เป็นรูปภาพของบอต';

  @override
  String get botPictureWhichBot => 'ให้บอตตัวไหนใช้รูปภาพนี้';

  @override
  String botDrawTitle(String name) {
    return 'รูปภาพสำหรับ $name';
  }

  @override
  String get botDrawIntro =>
      'เลือกสไตล์ เพิ่มคำอธิบายสั้น ๆ ถ้าต้องการ แล้ว Casama จะวาดรูปให้เลือก 2 แบบ';

  @override
  String get botDrawDescribe => 'อธิบายลักษณะรูป (ไม่บังคับ)';

  @override
  String get botDrawHint => 'นกฮูกท่าทางใจดีสวมแว่นอ่านหนังสือ';

  @override
  String get botDrawMake => 'สร้าง 2 รูป';

  @override
  String get botDrawMore => 'สร้างเพิ่มอีก 2 รูป';

  @override
  String get botDrawPick => 'แตะเพื่อเลือกใช้';

  @override
  String get botDrawCost =>
      'รูปภาพแต่ละรูปใช้เครดิตรูปภาพเหมือนทุกรูปที่ Casama สร้าง';

  @override
  String get botDrawWorking => 'กำลังวาด…';

  @override
  String get botDrawStyleCloud => 'Casama Cloud';

  @override
  String get botDrawStyleSoft3d => '3D นุ่มนวล';

  @override
  String get botDrawStyleWatercolor => 'สีน้ำ';

  @override
  String get botDrawStyleFlat => 'ไอคอนแบนราบ';

  @override
  String get botDrawStylePixel => 'พิกเซลอาร์ต';

  @override
  String get botDrawStyleLine => 'ลายเส้น';

  @override
  String get botDrawStylePhoto => 'ภาพถ่าย';

  @override
  String get sharePictureStays =>
      'รูปภาพจะยังคงอยู่ในพื้นที่ทำงานนี้ ตัวที่คัดลอกไปจะได้มาสคอตเดิมหรือตัวอักษรย่อแทน';

  @override
  String savedResetRefills(String amount) {
    return 'เติมเครดิต $amount';
  }

  @override
  String get savedResetClearsDaily => 'ล้างขีดจำกัดวันนี้';

  @override
  String get savedResetGivesHours => 'คืนชั่วโมงคอมพิวเตอร์';

  @override
  String savedResetDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เหลือ $count วัน',
      zero: 'หมดอายุวันนี้',
    );
    return '$_temp0';
  }

  @override
  String get modelsTitle => 'โมเดล';

  @override
  String get modelsRowHelp => 'โมเดลของ Casama หรือคีย์ของคุณเอง';

  @override
  String get modelsIntro =>
      'เลือกว่าจะให้ Casama รันบอตของคุณ หรือเชื่อมต่อคีย์โมเดลของคุณเอง คีย์จะถูกเก็บแบบเข้ารหัสและไม่แสดงอีก';

  @override
  String get whoRunsYourBots => 'ใครเป็นคนรันบอตของคุณ';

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
      'รวมอยู่ในแพ็กเกจของคุณ ใช้เครดิตของพื้นที่ทำงาน';

  @override
  String get whoRunsCasamaOffHelp => 'หยุดชั่วคราวในแพ็กเกจปัจจุบันของคุณ';

  @override
  String get whoRunsOwn => 'ผู้ให้บริการของคุณเอง';

  @override
  String get whoRunsOwnHelp =>
      'ผู้ให้บริการของคุณเรียกเก็บเงินโดยตรง ไม่ใช้เครดิต Casama';

  @override
  String get whoRunsCasamaShort => 'โมเดลของ Casama รวมอยู่ในแพ็กเกจของคุณ';

  @override
  String get whoRunsCasamaCost => 'ใช้เครดิต';

  @override
  String get whoRunsOwnShort => 'คีย์ของคุณเอง ผู้ให้บริการของคุณเรียกเก็บเงิน';

  @override
  String get whoRunsOwnCost => 'ไม่ใช้เครดิต Casama';

  @override
  String get whoRunsOwnNeedsKey =>
      'หากต้องการใช้ผู้ให้บริการของคุณเอง ให้เพิ่มคีย์แชตจากผู้ให้บริการนั้นในส่วน เพิ่มคีย์ ด้านล่างก่อน';

  @override
  String get whoRunsOwnNeedsModel => 'เลือกโมเดลสำหรับคีย์นี้ด้านล่างเพื่อสลับ';

  @override
  String get whoRunsAdminOnly =>
      'เฉพาะผู้ดูแลพื้นที่ทำงานเท่านั้นที่เปลี่ยนผู้รันบอตได้';

  @override
  String get botModelSource => 'แหล่งที่มาของโมเดล';

  @override
  String get botModelSourceWorkspace => 'ค่าเริ่มต้นของพื้นที่ทำงาน';

  @override
  String get botModelSourceCasama => 'Casama';

  @override
  String get botModelSourceOwn => 'หนึ่งในคีย์ของคุณเอง';

  @override
  String get useCasamaFallback =>
      'ถ้าผู้ให้บริการของฉันใช้งานไม่ได้ ให้ใช้โมเดลของ Casama';

  @override
  String get useCasamaFallbackHelp =>
      'เมื่อคีย์ของคุณชนขีดจำกัดความถี่หรือโควตา ให้สลับไปใช้โมเดลของ Casama โดยใช้เครดิตของพื้นที่ทำงาน';

  @override
  String get keyCoversOpenRouter =>
      'แชต รูปภาพ วิดีโอ อ่านออกเสียง ข้อความเสียง และพิมพ์ด้วยเสียง';

  @override
  String get keyCoversGoogle => 'แชตและการโทรแบบสด';

  @override
  String get keyCoversOpenAi => 'แชตและการค้นหาความจำ';

  @override
  String get keyCoversChat => 'แชต';

  @override
  String get ownProviderPrivacyNote =>
      'เมื่อใช้ผู้ให้บริการของคุณเอง เงื่อนไขของผู้ให้บริการนั้นจะมีผลกับสิ่งที่บอตส่งไป การตั้งค่าไม่นำข้อมูลไปฝึกของ Casama มีผลเฉพาะเมื่อใช้คีย์ของ Casama เท่านั้น';

  @override
  String get creditsOwnProviderNote =>
      'โมเดลบนผู้ให้บริการของคุณเองไม่ใช้เครดิต';

  @override
  String get routineWaitingForModel => 'กำลังรอโมเดล';

  @override
  String get ownProviderRequiredTitle => 'เชื่อมต่อโมเดลเพื่อแชตต่อ';

  @override
  String get ownProviderRequiredBody =>
      'โมเดลของ Casama ยังไม่พร้อมใช้งานในแพ็กเกจนี้ตอนนี้ เพิ่มคีย์โมเดลของคุณเองหรืออัปเกรดแพ็กเกจ';

  @override
  String get modelNoToolsWarning =>
      'โมเดลนี้ไม่รองรับเครื่องมือ บอตจึงตอบเป็นข้อความได้เท่านั้น';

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
  String get appBrowserTitle => 'เบราว์เซอร์บนโทรศัพท์เครื่องนี้';

  @override
  String get appBrowserTitleMac => 'เบราว์เซอร์บน Mac เครื่องนี้';

  @override
  String get appBrowserTitleLinux => 'เบราว์เซอร์บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get appBrowserTitleWindows => 'เบราว์เซอร์บน PC เครื่องนี้';

  @override
  String get appBrowserHelp =>
      'เบราว์เซอร์ขนาดเล็กใน Casama ที่บอตที่คุณอนุญาตใช้ได้ระหว่างที่คุณดูอยู่ เฉพาะตอนที่เปิดแชตของบอตนั้นค้างไว้บนโทรศัพท์เครื่องนี้ ข้อมูลเข้าสู่ระบบของคุณจะอยู่บนโทรศัพท์เครื่องนี้เท่านั้น';

  @override
  String get appBrowserHelpMac =>
      'เบราว์เซอร์ขนาดเล็กใน Casama ที่บอตที่คุณอนุญาตใช้ได้ระหว่างที่คุณดูอยู่ ระหว่างที่เปิด Casama บน Mac เครื่องนี้ ข้อมูลเข้าสู่ระบบของคุณจะอยู่บน Mac เครื่องนี้เท่านั้น';

  @override
  String get appBrowserHelpLinux =>
      'เบราว์เซอร์ขนาดเล็กใน Casama ที่บอตที่คุณอนุญาตใช้ได้ระหว่างที่คุณดูอยู่ ระหว่างที่เปิด Casama บนคอมพิวเตอร์เครื่องนี้ ข้อมูลเข้าสู่ระบบของคุณจะอยู่บนคอมพิวเตอร์เครื่องนี้เท่านั้น';

  @override
  String get appBrowserHelpWindows =>
      'เบราว์เซอร์ขนาดเล็กใน Casama ที่บอตที่คุณอนุญาตใช้ได้ระหว่างที่คุณดูอยู่ ระหว่างที่เปิด Casama บน PC เครื่องนี้ ข้อมูลเข้าสู่ระบบของคุณจะอยู่บน PC เครื่องนี้เท่านั้น';

  @override
  String get appBrowserSwitchHelp =>
      'บอตที่คุณอนุญาตเปิดหน้าเว็บที่นี่ได้ระหว่างที่เปิดแชตของบอตนั้นบนโทรศัพท์เครื่องนี้';

  @override
  String get appBrowserSwitchHelpMac =>
      'บอตที่คุณอนุญาตเปิดหน้าเว็บที่นี่ได้ระหว่างที่เปิด Casama บน Mac เครื่องนี้';

  @override
  String get appBrowserSwitchHelpLinux =>
      'บอตที่คุณอนุญาตเปิดหน้าเว็บที่นี่ได้ระหว่างที่เปิด Casama บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get appBrowserSwitchHelpWindows =>
      'บอตที่คุณอนุญาตเปิดหน้าเว็บที่นี่ได้ระหว่างที่เปิด Casama บน PC เครื่องนี้';

  @override
  String get appBrowserOn => 'เปิด';

  @override
  String get appBrowserOff => 'ปิด';

  @override
  String appBrowserSwitchedOff(String reason) {
    return 'ปิดอยู่: $reason';
  }

  @override
  String get appBrowserReasonOff => 'ยังไม่พร้อมใช้งาน';

  @override
  String get appBrowserReasonNotTester => 'สำหรับผู้ทดสอบเท่านั้นในตอนนี้';

  @override
  String get appBrowserReasonSystemOff => 'ยังไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get appBrowserReasonWorkspaceOff =>
      'ผู้ดูแลปิดใช้งานสำหรับพื้นที่ทำงานนี้แล้ว';

  @override
  String get appBrowserReasonUnavailable =>
      'เซิร์ฟเวอร์นี้ไม่มีการเชื่อมต่ออุปกรณ์';

  @override
  String get appBrowserReasonUnsupported =>
      'เบราว์เซอร์ของอุปกรณ์นี้ใช้งานไม่ได้';

  @override
  String get appBrowserReasonNeedsMacos14 => 'ต้องใช้ macOS 14 ขึ้นไป';

  @override
  String appBrowserReasonNeedsWebkitgtk(String command) {
    return 'ติดตั้ง WebKitGTK เพื่อใช้เบราว์เซอร์ที่นี่: $command';
  }

  @override
  String get appBrowserReasonNeedsWebview2 =>
      'ติดตั้งหรืออัปเดต Microsoft Edge WebView2 เพื่อใช้เบราว์เซอร์ที่นี่';

  @override
  String get appBrowserGetWebview2 => 'ดาวน์โหลด WebView2';

  @override
  String get appBrowserReasonNoToken =>
      'จับคู่ไว้จากการติดตั้งก่อนหน้า เปิดสวิตช์อีกครั้งเพื่อจับคู่อุปกรณ์นี้';

  @override
  String get appBrowserAllBots => 'บอตทั้งหมดของคุณ';

  @override
  String get appBrowserAllBotsHelp =>
      'บอตทุกตัวที่คุณแชตด้วยได้จะใช้เบราว์เซอร์นี้ได้ ปิดเพื่อเลือกบอตทีละตัว';

  @override
  String get appBrowserModeHeader => 'เมื่อบอตต้องใช้เบราว์เซอร์';

  @override
  String get appBrowserModeAlways => 'ใช้อุปกรณ์นี้เสมอ';

  @override
  String get appBrowserModeAlwaysHelp =>
      'บอตเปิดทุกหน้าเว็บที่นี่ระหว่างที่คุณเปิดแชตค้างไว้ คอมพิวเตอร์ของบอตจะใช้เฉพาะเมื่อคุณสั่งเท่านั้น';

  @override
  String get appBrowserOpenTooltip => 'เปิดเบราว์เซอร์';

  @override
  String get appBrowserBotsBrowseHere => 'บอตท่องเว็บที่นี่';

  @override
  String get appBrowserBotsBrowseHereHelp =>
      'ทุกหน้าเว็บในแชตของคุณจะเปิดในเบราว์เซอร์นี้ระหว่างที่คุณดูอยู่';

  @override
  String get appBrowserModeAsk => 'ถามเมื่อจำเป็น';

  @override
  String get appBrowserModeAskHelp =>
      'ให้คุณเลือกเมื่อเว็บไซต์ต้องเข้าสู่ระบบหรือบล็อกคอมพิวเตอร์ของบอต';

  @override
  String get appBrowserModeComputer => 'ใช้คอมพิวเตอร์ของบอตเสมอ';

  @override
  String get appBrowserModeComputerHelp =>
      'ไม่ต้องเสนอให้ใช้เบราว์เซอร์ของอุปกรณ์นี้ ยกเว้นตอนที่คุณขอในแชต';

  @override
  String get appBrowserModeDevice => 'ใช้อุปกรณ์นี้เป็นหลัก';

  @override
  String get appBrowserModeDeviceHelp =>
      'ใช้เบราว์เซอร์ของอุปกรณ์นี้สำหรับการเข้าสู่ระบบและเว็บไซต์ที่ถูกบล็อกโดยไม่ต้องถาม';

  @override
  String get appBrowserNeverAsk => 'คอมพิวเตอร์ของบอต (ไม่ต้องถาม)';

  @override
  String get appBrowserDeviceMac => 'Mac';

  @override
  String get appBrowserDeviceLinux => 'คอมพิวเตอร์ Linux';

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
      'กำลังรอคุณ เปิดแชตนี้ค้างไว้เพื่อใช้งานต่อในเบราว์เซอร์ของคุณ';

  @override
  String browserWaitingSite(String site) {
    return 'กำลังรอคุณ เปิดแชตนี้ค้างไว้เพื่อทำต่อบน $site ในเบราว์เซอร์ของคุณ';
  }

  @override
  String get browserWaitEnded => 'หยุดรอเบราว์เซอร์ของคุณแล้ว';

  @override
  String get browserHandBackWaiting =>
      'ตาคุณในเบราว์เซอร์แล้ว ทำขั้นตอนบนหน้าเว็บให้เสร็จ แล้วแตะ คืนการควบคุม';

  @override
  String browserHandBackWaitingSite(String site) {
    return 'ตาคุณบน $site แล้ว ทำขั้นตอนบนหน้าเว็บให้เสร็จ แล้วแตะ คืนการควบคุม';
  }

  @override
  String get browserHandBackEnded => 'หยุดรอให้คุณคืนการควบคุมเบราว์เซอร์แล้ว';

  @override
  String get browserChoiceCardLabel => 'เลือกเบราว์เซอร์';

  @override
  String browserChoiceTitle(String bot, String site) {
    return 'ให้ $bot เปิด $site ที่ไหน';
  }

  @override
  String get browserChoiceSubtitleSignIn =>
      'เว็บไซต์นี้ต้องใช้การเข้าสู่ระบบของคุณ';

  @override
  String browserChoiceSubtitleBlocked(String bot) {
    return 'เว็บไซต์นี้บล็อกคอมพิวเตอร์ของ $bot';
  }

  @override
  String get browserChoiceOnPhone => 'บนโทรศัพท์เครื่องนี้';

  @override
  String get browserChoiceOnMac => 'บน Mac เครื่องนี้';

  @override
  String get browserChoiceOnLinux => 'บนคอมพิวเตอร์เครื่องนี้';

  @override
  String get browserChoiceOnWindows => 'บน PC เครื่องนี้';

  @override
  String get browserChoiceOnDeviceHelp =>
      'คุณดูอยู่และเข้าสู่ระบบเองได้ สิ่งที่บอตอ่านจะส่งไปยัง AI';

  @override
  String get browserChoiceInChrome => 'ใน Chrome ของคุณ';

  @override
  String get browserChoiceInChromeHelp => 'เข้าสู่ระบบเว็บไซต์ต่าง ๆ ไว้แล้ว';

  @override
  String browserChoiceOnComputer(String bot) {
    return 'บนคอมพิวเตอร์ของ $bot';
  }

  @override
  String get browserChoiceOnComputerHelp => 'ทำงานต่อแม้คุณจะออกจากหน้านี้';

  @override
  String browserChoiceRemember(String site) {
    return 'จำค่านี้สำหรับ $site';
  }

  @override
  String browserChoicePickedPhone(String site) {
    return 'เปิด $site บนโทรศัพท์เครื่องนี้แล้ว';
  }

  @override
  String browserChoicePickedMac(String site) {
    return 'เปิด $site บน Mac เครื่องนี้แล้ว';
  }

  @override
  String browserChoicePickedLinux(String site) {
    return 'เปิด $site บนคอมพิวเตอร์เครื่องนี้แล้ว';
  }

  @override
  String browserChoicePickedWindows(String site) {
    return 'เปิด $site บน PC เครื่องนี้แล้ว';
  }

  @override
  String browserChoicePickedChrome(String site) {
    return 'เปิด $site ใน Chrome ของคุณแล้ว';
  }

  @override
  String browserChoicePickedComputer(String site, String bot) {
    return 'เปิด $site บนคอมพิวเตอร์ของ $bot แล้ว';
  }

  @override
  String browserChoiceExpired(String bot) {
    return 'ไม่ได้ตอบทันเวลา จึงใช้งานต่อบนคอมพิวเตอร์ของ $bot';
  }

  @override
  String get appBrowserConsentTitle =>
      'อนุญาตให้บอตใช้เบราว์เซอร์ใน Casama ไหม';

  @override
  String get appBrowserConsentPages =>
      'หน้าเว็บที่บอตอ่านที่นี่จะถูกส่งไปยัง Casama และโมเดล AI ของบอต เช่นเดียวกับหน้าเว็บที่อ่านบนคอมพิวเตอร์ของบอตเอง';

  @override
  String get appBrowserConsentSignIns =>
      'ข้อมูลลงชื่อเข้าใช้จะอยู่บนอุปกรณ์นี้ บอตจะไม่เห็นรหัสผ่าน หมายเลขบัตร หรือรหัสต่าง ๆ เพราะคุณเป็นผู้กรอกเอง';

  @override
  String get appBrowserConsentWatch =>
      'ใช้งานได้เฉพาะตอนที่คุณเปิดแชทของบอตค้างไว้ที่นี่ คุณดู เข้าควบคุม หรือหยุดได้ทุกเมื่อ';

  @override
  String get appBrowserConsentYours =>
      'สิ่งที่คุณเปิดดูเองจะไม่ถูกส่งไปที่ไหนเลย';

  @override
  String get appBrowserBots => 'บอตที่ใช้เบราว์เซอร์ได้';

  @override
  String get appBrowserBotsHelp =>
      'เฉพาะบอตที่เปิดสวิตช์ไว้ที่นี่เท่านั้นที่ใช้เบราว์เซอร์บนอุปกรณ์นี้ได้';

  @override
  String get appBrowserNoBots => 'ยังไม่มีบอต';

  @override
  String get appBrowserSites => 'เว็บไซต์';

  @override
  String get appBrowserSitesHelp =>
      'เว็บไซต์ที่คุณเคยเลือก เสมอ หรือ ไม่เลย นำออกได้ถ้าอยากให้ถามใหม่ครั้งหน้า';

  @override
  String get appBrowserNoSites =>
      'ยังไม่มีเว็บไซต์ บอตจะถามในครั้งแรกที่เปิดเว็บไซต์';

  @override
  String appBrowserRemoveSite(String site) {
    return 'นำ $site ออก';
  }

  @override
  String get appBrowserKinds => 'เว็บไซต์ที่ปิดไว้เสมอ';

  @override
  String get appBrowserKindsHelp =>
      'เว็บไซต์ประเภทนี้จะปิดไว้จนกว่าคุณจะเปิดอนุญาต และถึงจะเปิดไว้ บอตก็ยังต้องถามคุณทุกครั้ง';

  @override
  String get appBrowserKindBanking => 'ธนาคารและการชำระเงิน';

  @override
  String get appBrowserKindHealth => 'สุขภาพ';

  @override
  String get appBrowserKindPasswords => 'ตัวจัดการรหัสผ่าน';

  @override
  String get appBrowserKindGovernment => 'เว็บไซต์ราชการและบัตรประจำตัว';

  @override
  String get appBrowserSignIn => 'เข้าสู่ระบบเว็บไซต์';

  @override
  String get appBrowserSignInHelp =>
      'เปิดเว็บไซต์แล้วเข้าสู่ระบบด้วยตัวเอง จากนั้นค่อยให้บอตใช้งาน สิ่งที่คุณทำบนหน้านั้นจะไม่ถูกส่งไปที่ไหน';

  @override
  String get appBrowserClearData => 'ล้างข้อมูลการท่องเว็บ';

  @override
  String get appBrowserClearDataHelp =>
      'ออกจากระบบทุกเว็บไซต์ในเบราว์เซอร์นี้และล้างข้อมูลที่เว็บไซต์บันทึกไว้';

  @override
  String get appBrowserClearDataConfirm =>
      'ล้างข้อมูลการเข้าสู่ระบบและข้อมูลเว็บไซต์ของเบราว์เซอร์นี้ไหม';

  @override
  String get appBrowserClearDataDone => 'ล้างข้อมูลการท่องเว็บแล้ว';

  @override
  String get appBrowserUnpair => 'เลิกจับคู่อุปกรณ์นี้';

  @override
  String get appBrowserUnpairConfirm =>
      'เลิกจับคู่เบราว์เซอร์ของอุปกรณ์นี้ไหม บอตจะใช้ไม่ได้จนกว่าคุณจะเปิดสวิตช์อีกครั้ง';

  @override
  String appBrowserWorking(String bot) {
    return '$bot กำลังทำงาน';
  }

  @override
  String get appBrowserTakeOver => 'เข้าควบคุม';

  @override
  String get appBrowserHandBack => 'คืนการควบคุม';

  @override
  String get appBrowserYourTurn => 'ตาคุณแล้ว';

  @override
  String appBrowserPaused(String bot) {
    return '$bot หยุดรอระหว่างที่คุณใช้งานหน้าเว็บ';
  }

  @override
  String get appBrowserAway => 'หยุดชั่วคราว: ไม่ได้เปิดหน้าแชตอยู่';

  @override
  String appBrowserDone(String bot) {
    return '$bot ทำเสร็จแล้ว';
  }

  @override
  String appBrowserDoneFailed(String bot) {
    return '$bot หยุดก่อนทำเสร็จ';
  }

  @override
  String get appBrowserDoneHint =>
      'คำตอบอยู่ในแชตของคุณ หน้าเว็บนี้ยังเปิดค้างไว้เผื่อคุณอยากดูต่อ';

  @override
  String get appBrowserBackToChat => 'กลับไปที่แชต';

  @override
  String get appBrowserStayHere => 'อยู่หน้านี้ต่อ';

  @override
  String get appBrowserAddress => 'ที่อยู่เว็บไซต์';

  @override
  String get appBrowserBack => 'ย้อนกลับ';

  @override
  String get appBrowserForward => 'ไปข้างหน้า';

  @override
  String get appBrowserReload => 'โหลดซ้ำ';

  @override
  String get appBrowserAllowSite => 'ให้บอตใช้เว็บไซต์นี้ได้';

  @override
  String appBrowserSiteAdded(String site) {
    return 'เพิ่ม $site แล้ว บอตของคุณใช้ที่นี่ได้';
  }

  @override
  String get appBrowserAddressRefused => 'เปิดที่อยู่นี้ที่นี่ไม่ได้';

  @override
  String get appBrowserSecure => 'การเชื่อมต่อปลอดภัย';

  @override
  String get appBrowserNotSecure => 'ไม่ปลอดภัย';

  @override
  String get appBrowserCardLabel => 'เบราว์เซอร์ในแอป';

  @override
  String appBrowserSiteAskTitle(String bot, String site) {
    return '$bot ต้องการเปิด $site';
  }

  @override
  String get appBrowserSiteAskHelp =>
      'ใน Casama บนอุปกรณ์นี้ พร้อมข้อมูลเข้าสู่ระบบของคุณ หากเลือก เสมอ จะเปิดเว็บไซต์นี้ได้ตลอดนับจากนี้';

  @override
  String get appBrowserSiteAskHelpMac =>
      'บน Mac เครื่องนี้ พร้อมข้อมูลเข้าสู่ระบบของคุณ หากเลือก เสมอ จะเปิดเว็บไซต์นี้ได้ตลอดนับจากนี้';

  @override
  String get appBrowserSiteAskHelpLinux =>
      'บนคอมพิวเตอร์เครื่องนี้ พร้อมข้อมูลเข้าสู่ระบบของคุณ หากเลือก เสมอ จะเปิดเว็บไซต์นี้ได้ตลอดนับจากนี้';

  @override
  String get appBrowserSiteAskHelpWindows =>
      'บน PC เครื่องนี้ พร้อมข้อมูลเข้าสู่ระบบของคุณ หากเลือก เสมอ จะเปิดเว็บไซต์นี้ได้ตลอดนับจากนี้';

  @override
  String appBrowserSiteKindAsks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'banking': 'เว็บไซต์ธนาคารและการชำระเงิน บอตจะถามทุกครั้ง',
      'health': 'เว็บไซต์สุขภาพ บอตจะถามทุกครั้ง',
      'passwords': 'เว็บไซต์ตัวจัดการรหัสผ่าน บอตจะถามทุกครั้ง',
      'government': 'เว็บไซต์ราชการและบัตรประจำตัว บอตจะถามทุกครั้ง',
      'other': 'เว็บไซต์ประเภทนี้ บอตจะถามทุกครั้ง',
    });
    return '$_temp0';
  }

  @override
  String get appBrowserOnce => 'ครั้งเดียว';

  @override
  String get appBrowserAlways => 'เสมอ';

  @override
  String get appBrowserNever => 'ไม่เลย';

  @override
  String appBrowserStepAskTitle(String bot) {
    return 'อนุญาตให้ $bot ทำสิ่งนี้ไหม';
  }

  @override
  String get appBrowserStepAskHelp =>
      'ใน Casama บนอุปกรณ์นี้ พร้อมข้อมูลเข้าสู่ระบบของคุณ';

  @override
  String get appBrowserStepAskHelpMac =>
      'บน Mac เครื่องนี้ พร้อมข้อมูลเข้าสู่ระบบของคุณ';

  @override
  String get appBrowserStepAskHelpLinux =>
      'บนคอมพิวเตอร์เครื่องนี้ พร้อมข้อมูลเข้าสู่ระบบของคุณ';

  @override
  String get appBrowserStepAskHelpWindows =>
      'บน PC เครื่องนี้ พร้อมข้อมูลเข้าสู่ระบบของคุณ';

  @override
  String appBrowserStepClick(String name) {
    return 'แตะ “$name”';
  }

  @override
  String appBrowserStepType(String name) {
    return 'พิมพ์ลงใน “$name”';
  }

  @override
  String appBrowserStepPress(String name) {
    return 'กดปุ่มใน “$name”';
  }

  @override
  String appBrowserStepUpload(String name) {
    return 'อัปโหลดไฟล์ไปยัง “$name”';
  }

  @override
  String appBrowserStepOn(String step, String name) {
    return '$step: “$name”';
  }

  @override
  String get appBrowserDontAllow => 'ไม่อนุญาต';

  @override
  String get appBrowserDeviceIos => 'iPhone';

  @override
  String get appBrowserDeviceAndroid => 'โทรศัพท์ Android';

  @override
  String get toolOnThisPhone => 'บนอุปกรณ์นี้';

  @override
  String get appBrowserWorkspaceSwitch => 'บอตในเบราว์เซอร์ในแอปของสมาชิก';

  @override
  String get appBrowserWorkspaceSwitchHelp =>
      'สมาชิกให้บอตใช้เบราว์เซอร์ใน Casama บนโทรศัพท์หรือคอมพิวเตอร์ของตัวเองระหว่างที่ดูอยู่ได้';

  @override
  String appBrowserAwaySummary(String bot, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps ขั้นตอน',
    );
    return '$bot ทำงานต่อระหว่างที่คุณไม่อยู่ · $_temp0';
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
    return '$bot รอคุณอยู่';
  }

  @override
  String get appBrowserNeedsYouBody => 'เปิด Casama เพื่อทำต่อ';

  @override
  String appBrowserStillUsingTitle(String bot) {
    return '$bot ยังใช้เบราว์เซอร์ของคุณอยู่';
  }

  @override
  String get appBrowserStillUsingBody => 'กลับมาเพื่อให้บอตทำต่อให้เสร็จ';

  @override
  String appBrowserFinishedTitle(String bot) {
    return '$bot ทำเสร็จแล้ว';
  }

  @override
  String appBrowserFinishedOnSiteTitle(String bot, String site) {
    return '$bot ทำงานบน $site เสร็จแล้ว';
  }

  @override
  String get appBrowserFinishedBody => 'แตะเพื่อดู';

  @override
  String get appBrowserKeepGoing => 'ทำงานต่อเมื่อฉันออกจากแอป';

  @override
  String get appBrowserKeepGoingHelp =>
      'ทำงานในเบราว์เซอร์ให้เสร็จในเบื้องหลังพร้อมการแจ้งเตือนแบบเงียบ (สูงสุด 10 นาที และหยุดพักเมื่อแบตเตอรี่ต่ำ)';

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
  String get vendorRenewalUsd => 'ค่าต่ออายุ (USD)';

  @override
  String get vendorRenewalMonths => 'จำนวนเดือนที่การต่ออายุครอบคลุม';

  @override
  String get vendorSeeSpend => 'ดูยอดใช้จ่าย';

  @override
  String get costSpent => 'ใช้จ่าย';

  @override
  String get costCharged => 'เรียกเก็บ';

  @override
  String get costMargin => 'ส่วนต่างกำไร';

  @override
  String get costMarginNone => 'ไม่มีการเรียกเก็บเงิน';

  @override
  String get costNotRecorded => 'ไม่ได้บันทึกไว้';

  @override
  String get costNotRecordedHint =>
      'แสดงความหมายของรายการนี้และบริการที่เกี่ยวข้อง';

  @override
  String get costNotRecordedHelp =>
      'บางบริการรายงานยอดรวมของตัวเอง เมื่อยอดของบริการสูงกว่าที่เซิร์ฟเวอร์นี้บันทึกไว้ ส่วนต่างจะแสดงที่นี่ ซึ่งเป็นยอดใช้จ่ายจริงที่ยังไม่ได้ผูกกับฟีเจอร์ คีย์ หรือพื้นที่ทำงานใด';

  @override
  String get costNotRecordedWhy => 'สิ่งที่บริการรายงานเพิ่มเติมนอกเหนือจากนี้';

  @override
  String get costNotRecordedNone => 'ตรงกับที่บริการต่าง ๆ รายงาน';

  @override
  String get costNotRecordedAllMatch =>
      'ทุกบริการที่รายงานยอดรวมตรงกับที่เซิร์ฟเวอร์นี้บันทึกไว้';

  @override
  String get costNotRecordedNoList =>
      'ตอนนี้ยังโหลดรายชื่อบริการไม่ได้ ลองอีกครั้งในอีกสักครู่';

  @override
  String get costNoVendorFigures => 'ไม่มีบริการใดรายงานยอดรวม';

  @override
  String get costNoVendorFiguresHelp =>
      'ไม่มีบริการใดรายงานยอดรวมของตัวเองสำหรับช่วงเวลานี้ จึงไม่มีข้อมูลให้เปรียบเทียบ';

  @override
  String costNoFigureFrom(String names) {
    return 'ไม่มียอดรวมจาก: $names';
  }

  @override
  String costServicesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บริการ',
    );
    return '$_temp0';
  }

  @override
  String costTheySayWeRecorded(String theirs, String ours) {
    return 'ฝั่งบริการแจ้ง $theirs · เราบันทึกไว้ $ours';
  }

  @override
  String costReported(String theirs, String ours, String gap) {
    return 'ฝั่งบริการแจ้ง $theirs · เราบันทึกไว้ $ours · ไม่ได้บันทึก $gap';
  }

  @override
  String costReportedMatch(String theirs, String ours) {
    return 'ฝั่งบริการแจ้ง $theirs · เราบันทึกไว้ $ours · ครบถ้วน';
  }

  @override
  String get costNoVendorFigure =>
      'บริการนี้ไม่ได้แจ้งยอดรวมของตัวเองสำหรับช่วงเวลานี้';

  @override
  String get costNoVendorFigureKind => 'บริการนี้ไม่ได้รายงานยอดรวมของตัวเอง';

  @override
  String costUpdated(String when) {
    return 'อัปเดตเมื่อ $when';
  }

  @override
  String costVsBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เทียบกับ $days วันก่อนหน้า',
      one: 'เทียบกับวันก่อนหน้า',
    );
    return '$_temp0';
  }

  @override
  String get costChangeUnknown => 'ไม่มีช่วงก่อนหน้าให้เปรียบเทียบ';

  @override
  String get costChangeNew => 'ใหม่';

  @override
  String get costChangeNewSpoken => 'ใหม่ในช่วงเวลานี้';

  @override
  String get costChangeFlat => 'ไม่เปลี่ยนแปลง';

  @override
  String costChangeUp(String amount) {
    return 'เพิ่มขึ้น $amount';
  }

  @override
  String costChangeDown(String amount) {
    return 'ลดลง $amount';
  }

  @override
  String costPoints(String count) {
    return '$count จุด';
  }

  @override
  String get costOther => 'อื่น ๆ';

  @override
  String get costNotLabelled => 'ไม่ได้ติดป้ายกำกับ';

  @override
  String get costNotLabelledHelp =>
      'ค่าใช้จ่ายเหล่านี้ถูกบันทึกโดยไม่มีป้ายกำกับสำหรับการจัดกลุ่มนี้ จึงแยกย่อยต่อไม่ได้ แต่ยังคงรวมอยู่ในยอดทั้งหมด';

  @override
  String get costGroupService => 'บริการ';

  @override
  String get costGroupKey => 'คีย์';

  @override
  String get costGroupApp => 'แอปและ MCP';

  @override
  String get costGroupFeature => 'ฟีเจอร์';

  @override
  String get costGroupModel => 'โมเดล';

  @override
  String get costGroupWorkspace => 'พื้นที่ทำงาน';

  @override
  String get costGroupBy => 'จัดกลุ่มตาม';

  @override
  String get costFilters => 'ตัวกรอง';

  @override
  String get costNoFilters =>
      'ไม่มี เปิดแถวใดแถวหนึ่งแล้วเลือก แสดงในตาราง เพื่อกรองมุมมองให้แคบลง';

  @override
  String costFilterChip(String group, String value) {
    return '$group: $value';
  }

  @override
  String costRemoveFilter(String name) {
    return 'นำตัวกรอง $name ออก';
  }

  @override
  String get costIncludeFixed => 'รวมบิลค่าใช้จ่ายประจำ';

  @override
  String get costIncludeFixedHelp =>
      'เพิ่มค่าการสมัครสมาชิกและการต่ออายุลงในยอดใช้จ่าย โดยเฉลี่ยตามจำนวนวันที่ครอบคลุม';

  @override
  String get costOptions => 'ช่วงเวลาและตัวกรอง';

  @override
  String get costPeriod => 'ช่วงเวลา';

  @override
  String costPeriodDays(int days) {
    return '$days วัน';
  }

  @override
  String get costPeriodCustom => 'กำหนดเอง';

  @override
  String costLastDays(int days) {
    return '$days วันที่ผ่านมา';
  }

  @override
  String get costChangeDates => 'เปลี่ยนวันที่';

  @override
  String get costDone => 'เสร็จสิ้น';

  @override
  String get costDaysUtc => 'วันนับตามเวลา UTC';

  @override
  String get costDailySpend => 'รายจ่ายรายวัน';

  @override
  String costStackedBy(String group) {
    return 'เรียงซ้อนตาม $group: รายการใหญ่สุดก่อน แล้วตามด้วย อื่น ๆ';
  }

  @override
  String costChartSemantics(
    int days,
    String total,
    String peakDay,
    String peakAmount,
  ) {
    return 'กราฟรายจ่ายรายวัน $days วัน รวมทั้งหมด $total วันที่จ่ายสูงสุดคือ $peakDay ยอด $peakAmount';
  }

  @override
  String costChartSemanticsEmpty(int days) {
    return 'กราฟรายจ่ายรายวัน $days วัน ไม่มียอดใช้จ่าย';
  }

  @override
  String get costSourceMetered => 'คิดตามการใช้งานจริง';

  @override
  String get costSourceCounted => 'นับโดยระบบ';

  @override
  String get costSourceFixed => 'คงที่';

  @override
  String get costSourceEstimated => 'ประมาณการ';

  @override
  String get costSourceMeteredHelp =>
      'ต้นทุนจริงที่บันทึกไว้สำหรับการเรียกใช้แต่ละครั้ง';

  @override
  String get costSourceCountedHelp =>
      'จำนวนที่เซิร์ฟเวอร์นี้นับได้เองคูณด้วยราคาต่อหน่วย';

  @override
  String get costSourceFixedHelp =>
      'บิลที่เฉลี่ยเท่า ๆ กันตลอดจำนวนวันที่ครอบคลุม';

  @override
  String get costSourceEstimatedHelp =>
      'คำนวณจากความยาวข้อความ ต้นทุนจริงไม่น้อยกว่าจำนวนนี้';

  @override
  String get costEstimated => 'โดยประมาณ';

  @override
  String get costColShare => 'สัดส่วน';

  @override
  String get costColChange => 'เปลี่ยนแปลง';

  @override
  String get costColCalls => 'จำนวนครั้ง';

  @override
  String get costColSource => 'แหล่งที่มา';

  @override
  String get costColFailed => 'ล้มเหลว';

  @override
  String get costColFees => 'ค่าธรรมเนียมผู้ให้บริการ';

  @override
  String get costColTokens => 'ต้นทุนโทเค็น';

  @override
  String get costTokenCost => 'ต้นทุนโทเค็น';

  @override
  String get costFailureRate => 'อัตราล้มเหลว';

  @override
  String costSortBy(String column) {
    return 'เรียงตาม $column';
  }

  @override
  String costSortedAscending(String column) {
    return '$column เรียงจากน้อยไปมาก';
  }

  @override
  String costSortedDescending(String column) {
    return '$column เรียงจากมากไปน้อย';
  }

  @override
  String get costOpenRowHint => 'เปิดรายละเอียด';

  @override
  String costSpokenSpent(String amount) {
    return 'ใช้จ่าย $amount';
  }

  @override
  String costSpokenFees(String amount) {
    return 'ค่าธรรมเนียมผู้ให้บริการ $amount';
  }

  @override
  String costSpokenShare(String share) {
    return '$share ของทั้งหมด';
  }

  @override
  String costSpokenCalls(String count) {
    return '$count ครั้ง';
  }

  @override
  String costSpokenFailed(String rate) {
    return 'ล้มเหลว $rate';
  }

  @override
  String costSpokenTokens(String amount) {
    return 'ต้นทุนโทเค็นโดยประมาณ $amount';
  }

  @override
  String costSpokenCharged(String amount) {
    return 'เรียกเก็บ $amount';
  }

  @override
  String costCallsCount(String count) {
    return '$count ครั้ง';
  }

  @override
  String costFailedShare(String rate) {
    return 'ล้มเหลว $rate';
  }

  @override
  String costTokensEstimated(String amount) {
    return '$amount โทเค็น (ประมาณการ)';
  }

  @override
  String get costOpenBilling => 'เปิดหน้าการเรียกเก็บเงิน';

  @override
  String get costByDay => 'รายวัน';

  @override
  String get costSplitBy => 'แยกตาม';

  @override
  String get costShowInTable => 'แสดงในตาราง';

  @override
  String costShowInTableHelp(String name, String group) {
    return 'กรองตารางเฉพาะ $name และจัดกลุ่มตาม $group';
  }

  @override
  String get costNothingRecorded => 'ยังไม่มีรายการบันทึกในช่วงเวลานี้';

  @override
  String costLastUsed(String when) {
    return 'ใช้ล่าสุด $when';
  }

  @override
  String costMoreRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'และอีก $count รายการ แสดงในตาราง',
    );
    return '$_temp0';
  }

  @override
  String get costKeyPurpose => 'ใช้ทำอะไร';

  @override
  String get costKeyService => 'บริการ';

  @override
  String get costKeySetting => 'การตั้งค่า';

  @override
  String get costKeySetIn => 'ตำแหน่งที่ตั้งค่า';

  @override
  String get costKeyVault => 'รายการในตู้นิรภัย';

  @override
  String get costKeyStatus => 'สถานะ';

  @override
  String get costKeyConfigured => 'ตั้งค่าแล้ว';

  @override
  String get costKeyNotConfigured => 'ยังไม่ได้ตั้ง';

  @override
  String get costKeyLastUsed => 'ใช้ล่าสุด';

  @override
  String get costKeyNotUsed => 'ไม่ได้ใช้ในช่วงเวลานี้';

  @override
  String get costKeyCap => 'เพดานการใช้จ่าย';

  @override
  String costKeyCapLeft(String left, String cap) {
    return 'เหลือ $left จาก $cap';
  }

  @override
  String costKeyCapUsed(String share) {
    return 'ใช้เพดานไปแล้ว $share';
  }

  @override
  String get costKeyNoCap => 'ไม่มี';

  @override
  String costEmptyDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ไม่มียอดใช้จ่ายในช่วง $days วันนี้',
      one: 'ไม่มียอดใช้จ่ายในวันนี้',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyRange => 'ไม่มียอดใช้จ่ายในช่วงวันนี้';

  @override
  String get costEmptyFiltered => 'ไม่มียอดใช้จ่ายที่ตรงกับตัวกรองนี้';

  @override
  String get costEmptyGroup => 'ไม่มีรายการสำหรับการจัดกลุ่มนี้';

  @override
  String get costAppsNote =>
      'แอปและเซิร์ฟเวอร์ MCP: ยอดใช้จ่ายคือยอดที่ผู้ให้บริการเรียกเก็บ ส่วนต้นทุนโทเค็นคือประมาณการค่าโทเค็นของโมเดลจากผลลัพธ์ของบริการนั้น ซึ่งรวมอยู่ในยอดใช้จ่ายของโมเดลแล้ว';

  @override
  String costFixedLeftOut(String amount) {
    return 'ไม่รวมบิลค่าใช้จ่ายประจำจำนวน $amount ของช่วงเวลานี้ เปิด รวมบิลค่าใช้จ่ายประจำ เพื่อนำมารวมด้วย';
  }

  @override
  String costOwnKeys(String amount) {
    return 'พื้นที่ทำงานต่าง ๆ จ่าย $amount ผ่านคีย์ของตัวเอง ซึ่งไม่ใช่เงินของเซิร์ฟเวอร์นี้ จึงไม่ได้นำมารวมไว้';
  }

  @override
  String get costOlderServerTitle => 'เซิร์ฟเวอร์นี้ต้องอัปเดต';

  @override
  String get costOlderServer =>
      'ข้อมูลต้นทุนแยกตามบริการ คีย์ และแอปมีให้ใช้ในเซิร์ฟเวอร์เวอร์ชันใหม่กว่า อัปเดตเซิร์ฟเวอร์แล้วลองตรวจอีกครั้ง';

  @override
  String get costCheckAgain => 'ตรวจอีกครั้ง';

  @override
  String get costSpendCardTitle => 'ยอดใช้จ่าย 30 วันที่ผ่านมา';

  @override
  String get costSpendCardOpen => 'ต้นทุน';

  @override
  String get costSpendCardHint => 'เปิดแท็บต้นทุน';

  @override
  String costSpendCardSemantics(String spent, String charged, String margin) {
    return 'ยอดใช้จ่ายใน 30 วันที่ผ่านมา: ใช้จ่าย $spent เรียกเก็บ $charged ส่วนต่างกำไร $margin';
  }

  @override
  String get costSort => 'เรียงตาม';

  @override
  String get costSortName => 'ชื่อ';

  @override
  String get costByWorkspace => 'ตามพื้นที่ทำงาน';

  @override
  String get costTopTools => 'เครื่องมือที่ใช้บ่อยสุด';

  @override
  String get costToolList => 'รายการเครื่องมือที่ส่งให้โมเดล';

  @override
  String costMoreTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'และอีก $count เครื่องมือ',
    );
    return '$_temp0';
  }

  @override
  String get telegramUseCasama => 'ใช้บอต Telegram ของ Casama';

  @override
  String telegramUseCasamaHelp(String bot) {
    return 'คุยกับ $bot ใน Telegram แตะครั้งเดียว ไม่ต้องตั้งค่าอะไรเพิ่ม';
  }

  @override
  String get telegramOtherWorkspace =>
      'Telegram ของคุณเชื่อมต่ออยู่ในพื้นที่ทำงานอื่น การเชื่อมต่อที่นี่จะย้ายมาที่พื้นที่ทำงานนี้แทน';

  @override
  String telegramLinkedTitle(String name) {
    return 'Telegram: $name';
  }

  @override
  String telegramGoesTo(String bot) {
    return 'ข้อความของคุณในนั้นจะส่งไปยัง $bot';
  }

  @override
  String telegramGoesElsewhere(String other, String bot) {
    return 'ข้อความของคุณในนั้นกำลังส่งไปยัง $other แตะเพื่อเปลี่ยนให้ส่งไปยัง $bot';
  }

  @override
  String telegramNowGoesTo(String bot) {
    return 'ข้อความจาก Telegram จะส่งไปยัง $bot แล้ว';
  }

  @override
  String get telegramFinish => 'ทำต่อให้เสร็จใน Telegram';

  @override
  String get telegramFinishHelp =>
      'กด Start ใน Telegram ใช้กับบัญชี Telegram ของคุณเองเท่านั้น หน้านี้จะอัปเดตเมื่อเชื่อมต่อเสร็จ';

  @override
  String get telegramOpenAgain => 'เปิด Telegram อีกครั้ง';

  @override
  String get telegramConnected => 'เชื่อมต่อ Telegram แล้ว';

  @override
  String telegramConnectedHelp(String name) {
    return 'เชื่อมต่อในชื่อ $name แล้ว ส่งข้อความหาบอตใน Telegram ได้ทุกเมื่อ และแชตจะแสดงที่นี่ใน ทั่วไป ด้วย';
  }

  @override
  String get telegramConnectedHelpPlain =>
      'ส่งข้อความหาบอตใน Telegram ได้ทุกเมื่อ และแชตจะแสดงที่นี่ใน ทั่วไป ด้วย';

  @override
  String get telegramConnect => 'เชื่อมต่อ Telegram';

  @override
  String get telegramDisconnect => 'ยกเลิกการเชื่อมต่อ Telegram';

  @override
  String get telegramDisconnectConfirm => 'ยกเลิกการเชื่อมต่อ Telegram ไหม';

  @override
  String get telegramDisconnectHelp =>
      'บอตของคุณจะหยุดตอบใน Telegram แต่ประวัติแชตจะยังอยู่ที่นี่';

  @override
  String get telegramPickBot => 'ข้อความจาก Telegram ส่งไปยัง';

  @override
  String get telegramNeedsBot => 'สร้างบอตก่อน แล้วค่อยเชื่อมต่อ Telegram';

  @override
  String get telegramNotOffered =>
      'เซิร์ฟเวอร์นี้ไม่มีบอต Telegram ของตัวเอง คุณเชื่อมต่อบอตของตัวเองได้จากหน้า แอปแชท ของบอตแต่ละตัว';

  @override
  String get chatAppsSettingsHelp =>
      'คุยกับบอตจากแอปแชทที่คุณใช้อยู่แล้ว ข้อความจะมาอยู่ที่แชต ทั่วไป เพื่อให้คุณคุยต่อที่นี่ได้';

  @override
  String get chatAppsPerBot =>
      'อีเมลและบอตของคุณเองต้องตั้งค่าทีละบอต: เปิดบอตแล้วเลือก แอปแชท';

  @override
  String get chatAppsRowHelp => 'Telegram, Discord, Slack และอื่น ๆ';

  @override
  String get chatAppsSlackHelp =>
      'Slack จะเพิ่มแยกตามพื้นที่ทำงาน Slack สำหรับบอต 1 ตัว เลือกบอตแล้วกด เพิ่มไปยัง Slack';

  @override
  String get chatAppsSlackPickBot => 'เพิ่ม Slack สำหรับ';

  @override
  String get slackAnyoneInWorkspace => 'ทุกคนในพื้นที่ทำงาน Slack นี้';

  @override
  String get slackAnyoneInWorkspaceHelp =>
      'ทุกคนในพื้นที่ทำงานคุยกับบอตได้ ไม่จำกัดแค่รายชื่อที่ระบุไว้ แต่การอนุมัติยังต้องมาจากคนที่มีชื่ออยู่ในรายการ';

  @override
  String get discordUseCasama => 'ใช้บอต Discord ของ Casama';

  @override
  String discordUseCasamaHelp(String bot) {
    return 'คุยกับ $bot ใน Discord เข้าสู่ระบบด้วย Discord ครั้งเดียว แล้วส่งข้อความหาบอตหรือใช้คำสั่ง /ask ได้ทุกที่';
  }

  @override
  String get discordOtherWorkspace =>
      'Discord ของคุณเชื่อมต่ออยู่ในพื้นที่ทำงานอื่น การเชื่อมต่อที่นี่จะย้ายมาที่พื้นที่ทำงานนี้แทน';

  @override
  String discordLinkedTitle(String name) {
    return 'Discord: $name';
  }

  @override
  String discordNowGoesTo(String bot) {
    return 'ข้อความจาก Discord จะส่งไปยัง $bot แล้ว';
  }

  @override
  String get discordFinish => 'ทำต่อให้เสร็จใน Discord';

  @override
  String get discordFinishHelp =>
      'เข้าสู่ระบบ Discord ในเบราว์เซอร์แล้วกดอนุญาต Casama ใช้กับบัญชี Discord ของคุณเองเท่านั้น หน้านี้จะอัปเดตเมื่อเชื่อมต่อเสร็จ';

  @override
  String get discordOpenAgain => 'เปิดหน้าเข้าสู่ระบบ Discord อีกครั้ง';

  @override
  String get discordConnected => 'เชื่อมต่อ Discord แล้ว';

  @override
  String discordConnectedHelp(String name) {
    return 'เชื่อมต่อในชื่อ $name แล้ว ส่งข้อความหาบอต Casama ใน Discord หรือใช้ /ask ได้ทุกที่ และแชตจะแสดงที่นี่ใน ทั่วไป ด้วย';
  }

  @override
  String get discordConnectedHelpPlain =>
      'ส่งข้อความหาบอต Casama ใน Discord หรือใช้ /ask ได้ทุกที่ และแชตจะแสดงที่นี่ใน ทั่วไป ด้วย';

  @override
  String get discordConnect => 'เชื่อมต่อ Discord';

  @override
  String get discordDisconnect => 'ยกเลิกการเชื่อมต่อ Discord';

  @override
  String get discordDisconnectConfirm => 'ยกเลิกการเชื่อมต่อ Discord ไหม';

  @override
  String get discordDisconnectHelp =>
      'บอตของคุณจะหยุดตอบใน Discord แต่ประวัติแชตจะยังอยู่ที่นี่';

  @override
  String get discordPickBot => 'ข้อความจาก Discord ส่งไปยัง';

  @override
  String get discordNeedsBot => 'สร้างบอตก่อน แล้วค่อยเชื่อมต่อ Discord';

  @override
  String get discordNotOffered =>
      'เซิร์ฟเวอร์นี้ไม่มีแอป Discord ของตัวเอง คุณเชื่อมต่อแอป Discord ของตัวเองได้จากหน้า แอปแชท ของบอตแต่ละตัว';

  @override
  String get inactiveAccountsNote =>
      'หากคุณหยุดใช้ Casama: หลัง 30 วัน กิจวัตรและตัวติดตามจะหยุดพักชั่วคราวจนกว่าคุณจะกลับมา หลัง 6 เดือน ไฟล์ที่บันทึกไว้ในคอมพิวเตอร์จะถูกลบ และหลัง 12 เดือน (24 เดือนหากเคยชำระเงิน) บัญชีจะถูกลบ เราจะส่งอีเมลแจ้งก่อนลบอะไรออกเสมอ บัญชีที่ใช้แพ็กเกจแบบเสียเงินจะไม่ได้รับผลกระทบ';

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
  String get inactivityModeOff => 'ปิด';

  @override
  String get inactivityModeReport => 'รายงานเท่านั้น';

  @override
  String get inactivityModeOn => 'เปิด';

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
    return 'ใช้งานล่าสุด $when';
  }

  @override
  String get inactivityStateResting => 'พักอยู่';

  @override
  String get inactivityStateFilesSoon => 'ใกล้ลบไฟล์แล้ว';

  @override
  String get inactivityStateRemovalSoon => 'ใกล้ลบบัญชีแล้ว';

  @override
  String get inactivityStateRemoving => 'กำลังลบ';

  @override
  String get inactivityKept => 'คงไว้แล้ว';

  @override
  String get keepAccount => 'เก็บบัญชีนี้ไว้';

  @override
  String get keepAccountHelp => 'ไม่หยุดพักหรือไม่ลบเมื่อไม่ได้ใช้งาน';

  @override
  String get computerFilesRemoved => 'ลบไฟล์ที่บันทึกไว้แล้ว';

  @override
  String computerFilesRemovedHelp(String date) {
    return 'ไม่ได้ใช้งานคอมพิวเตอร์เครื่องนี้มา 6 เดือน ไฟล์ที่บันทึกไว้จึงถูกลบไปเมื่อ $date เครื่องจะเริ่มต้นใหม่';
  }

  @override
  String get downloadSavedFiles => 'ดาวน์โหลดไฟล์ที่บันทึกไว้';

  @override
  String get downloadSavedFilesHelp =>
      'ไฟล์ .tar.gz ของโฟลเดอร์หลัก โดยไม่ต้องปลุกเครื่องขึ้นมาทำงาน';

  @override
  String get liveActivity => 'กิจกรรมสด';

  @override
  String get liveRowHelp => 'คิวรอ การสมัครใช้งาน และการดาวน์โหลดแบบเรียลไทม์';

  @override
  String get liveRefresh => 'รีเฟรช';

  @override
  String get liveTabActivity => 'กิจกรรม';

  @override
  String get liveTabAlerts => 'การแจ้งเตือน';

  @override
  String get liveGroupAll => 'ทั้งหมด';

  @override
  String get liveGroupWaitlist => 'คิวรอ';

  @override
  String get liveGroupAccounts => 'บัญชี';

  @override
  String get liveGroupMoney => 'การเงิน';

  @override
  String get liveGroupWebsite => 'เว็บไซต์';

  @override
  String get liveGroupGrowth => 'การเติบโต';

  @override
  String get liveGroupSupport => 'ฝ่ายสนับสนุน';

  @override
  String get liveKindWaitlistJoined => 'ลงชื่อเข้าคิวรอแล้ว';

  @override
  String get liveKindWaitlistAdmitted => 'รับเข้าใช้งานจากคิวรอแล้ว';

  @override
  String get liveKindSignup => 'บัญชีใหม่';

  @override
  String get liveKindSignupRefused => 'ปฏิเสธการสมัครใช้งาน';

  @override
  String get liveKindFirstChat => 'แชตแรก';

  @override
  String get liveKindMilestone =>
      'ก้าวแรกอื่น ๆ (บอต คอมพิวเตอร์ การโทร กิจวัตร)';

  @override
  String get liveKindSubscription => 'การสมัครสมาชิกใหม่';

  @override
  String get liveKindSubscriptionEnded => 'การสมัครสมาชิกสิ้นสุดลง';

  @override
  String get liveKindPurchase => 'ซื้อเครดิตแล้ว';

  @override
  String get liveKindSupportTicket => 'ทิกเก็ตสนับสนุน';

  @override
  String get liveKindFeedback => 'ความคิดเห็น';

  @override
  String get liveKindAccountDeleted => 'ลบบัญชีแล้ว';

  @override
  String get liveKindDownloadClick => 'คลิกดาวน์โหลด';

  @override
  String get liveKindQrOpen => 'เปิด QR โค้ดดาวน์โหลดแล้ว';

  @override
  String get liveKindStartClick => 'คลิกเริ่มใช้ฟรี';

  @override
  String get liveKindInviteOpen => 'เปิดลิงก์คำเชิญแล้ว';

  @override
  String get liveNow => 'ตอนนี้';

  @override
  String liveMinutesAgo(int minutes) {
    return '$minutes นาที';
  }

  @override
  String liveHoursAgo(int hours) {
    return '$hours ชม.';
  }

  @override
  String get liveTestSent => 'ส่งการแจ้งเตือนทดสอบไปยังอุปกรณ์ของคุณแล้ว';

  @override
  String get liveTodayWaitlist => 'ลงชื่อเข้าวันนี้';

  @override
  String get liveTodaySignups => 'บัญชีวันนี้';

  @override
  String get liveTodayDownloads => 'ดาวน์โหลดวันนี้';

  @override
  String get liveTodayMoney => 'ยอดเงินวันนี้';

  @override
  String get liveRetry => 'ลองอีกครั้ง';

  @override
  String get liveEmpty =>
      'ยังไม่มีรายการ กิจกรรมใหม่จะแสดงที่นี่ภายในไม่กี่วินาที';

  @override
  String get liveOlder => 'แสดงรายการเก่า';

  @override
  String get liveAlertsHelp =>
      'เลือกสิ่งที่ต้องการให้แจ้งเตือนไปยังโทรศัพท์ Mac และเบราว์เซอร์ของคุณ เมื่อมีหลายเหตุการณ์พร้อมกัน ระบบจะรวมเป็นสรุปเดียวแทนการส่งแยกทีละรายการ';

  @override
  String get livePauseAll => 'พักการแจ้งเตือนทั้งหมด';

  @override
  String get livePauseAllHelp => 'กิจกรรมจะยังคงแสดงที่นี่';

  @override
  String get liveSendTest => 'ส่งการแจ้งเตือนทดสอบ';

  @override
  String get liveSendTestHelp => 'ตรวจดูว่าข้อความแจ้งเตือนมาถึงอุปกรณ์นี้ไหม';

  @override
  String get liveAlertsFooter =>
      'การแจ้งเตือนจะรอระหว่างเวลาเงียบของคุณ (การตั้งค่า → การแจ้งเตือน) แล้วรวมส่งเป็นสรุปเดียวหลังจากนั้น หากใช้บนเบราว์เซอร์ ให้เปิดอนุญาตการแจ้งเตือนสำหรับเว็บไซต์นี้เพื่อรับแจ้งเตือนที่นี่';

  @override
  String get liveStatusOn => 'สด: อัปเดตทุกไม่กี่วินาที';

  @override
  String get liveStatusPaused => 'สด พักการแจ้งเตือนอยู่';

  @override
  String get liveGroupApp => 'แอป';

  @override
  String get liveKindAppFirstOpen => 'เปิดแอปเป็นครั้งแรก';

  @override
  String get liveKindAppReinstall => 'ติดตั้งแอปใหม่อีกครั้ง';

  @override
  String get liveKindSigninStarted => 'เริ่มเข้าสู่ระบบ';

  @override
  String get liveKindTrialStarted => 'เริ่มทดลองใช้ฟรีแล้ว';

  @override
  String get liveKindRenewal => 'ต่ออายุการสมัครสมาชิกแล้ว';

  @override
  String get liveKindRefund => 'คืนเงิน';

  @override
  String get liveKindDisputeOpened => 'เปิดข้อพิพาท';

  @override
  String get liveKindPlanCancelFailed => 'ยกเลิกแพ็กเกจไม่สำเร็จ';

  @override
  String get liveKindStoreReview => 'รีวิวบนสโตร์';

  @override
  String get liveKindStoreCrashes => 'รายงานการขัดข้องจากสโตร์';

  @override
  String get liveKindDay2Return => 'กลับมาในวันที่ 2';

  @override
  String get liveKindWeek1Return => 'กลับมาในสัปดาห์ที่ 1';

  @override
  String get liveKindDeviceGone => 'คาดว่าลบแอปไปแล้ว';

  @override
  String get liveKindPartnerInterest => 'ครีเอเตอร์สนใจโปรแกรมพาร์ตเนอร์';

  @override
  String get liveKindCreatorOpen => 'เปิดลิงก์ครีเอเตอร์แล้ว';

  @override
  String get liveKindPartnerClaimed => 'ใช้รหัสครีเอเตอร์แล้ว';

  @override
  String get liveKindGiftOpen => 'เปิดลิงก์ของขวัญแล้ว';

  @override
  String get liveKindCompRedeemed => 'แลกใช้แพ็กเกจของขวัญแล้ว';

  @override
  String get liveKindReferralRewarded => 'คำเชิญสร้างผลตอบแทนแล้ว';

  @override
  String get liveKindNewsletterConfirmed => 'สมัครรับข่าวสารแล้ว';

  @override
  String get liveKindTestimonialSubmitted => 'มีรีวิวจากผู้ใช้รอตรวจสอบ';

  @override
  String get liveKindMultiAccountCluster => 'มีหลายบัญชีบนอุปกรณ์เดียวกัน';

  @override
  String get liveKindAbuseAutoAction => 'กักเครดิตบัญชีส่วนเกินไว้แล้ว';

  @override
  String get liveDailyDigest => 'สรุปช่วงเช้า';

  @override
  String get liveDailyDigestHelp =>
      'สรุปการเปลี่ยนเป็นผู้ใช้งานและการดาวน์โหลดของเมื่อวาน เวลา 09:00 น. ตามเขตเวลาของคุณ';

  @override
  String get liveFunnelClicks => 'คลิก';

  @override
  String get liveFunnelOpens => 'เปิดครั้งแรก';

  @override
  String get liveFunnelSignups => 'บัญชี';

  @override
  String get liveFunnelChats => 'แชตแรก';

  @override
  String get liveFunnelPaying => 'จ่ายเงินแล้ว';

  @override
  String liveFunnelRate(String label, int percent) {
    return '$label · $percent%';
  }

  @override
  String get liveByPerson => 'รายบุคคล';

  @override
  String get liveSearch => 'ค้นหาอีเมล ประเทศ แหล่งที่มา';

  @override
  String get liveNoMatches => 'ไม่มีรายการที่ตรงกับการค้นหา';

  @override
  String liveSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ขั้นตอน',
    );
    return '$_temp0';
  }

  @override
  String get liveLikely => 'น่าจะใช่';

  @override
  String get liveStepClick => 'คลิกดาวน์โหลด';

  @override
  String get liveStepOpen => 'เปิดแอป';

  @override
  String get liveStepSignup => 'สร้างบัญชี';

  @override
  String get liveStepChat => 'แชตแรก';

  @override
  String get liveStepPaying => 'กำลังจ่ายเงิน';

  @override
  String get liveJourneyTitle => 'สิ่งที่เกิดขึ้น';

  @override
  String get liveJourneyVisitor => 'ผู้เยี่ยมชม';

  @override
  String get liveJourneyWho => 'ใคร';

  @override
  String get liveJourneyFrom => 'มาจากไหน';

  @override
  String get liveJourneyDevice => 'อุปกรณ์';

  @override
  String get liveJourneyTimeline => 'ไทม์ไลน์';

  @override
  String get liveJourneyNow => 'ตอนนี้';

  @override
  String get liveJourneySource => 'แหล่งที่มา';

  @override
  String get liveJourneyCampaign => 'แคมเปญ';

  @override
  String get liveJourneyLanding => 'หน้าเว็บแรก';

  @override
  String get liveJourneyClickedFrom => 'คลิกบน';

  @override
  String get liveJourneyPlatform => 'แพลตฟอร์ม';

  @override
  String get liveJourneyStore => 'จาก';

  @override
  String get liveJourneyVersion => 'เวอร์ชัน';

  @override
  String get liveJourneyCountry => 'ประเทศ';

  @override
  String get liveJourneyLikelyHelp =>
      'จับคู่กับการคลิกบนเว็บไซต์ตามอุปกรณ์ ประเทศ และเวลา ไม่ได้มาจากลิงก์โดยตรง ให้ถือว่าเป็นการคาดคะเนที่ดี';

  @override
  String get liveJourneyPlan => 'แพ็กเกจ';

  @override
  String get liveJourneyMessages => 'ข้อความที่ส่ง';

  @override
  String get liveJourneyBots => 'บอต';

  @override
  String get liveJourneyDevices => 'เข้าสู่ระบบบน';

  @override
  String get liveJourneyLastActive => 'ใช้งานล่าสุด';

  @override
  String get liveJourneyJoined => 'สร้างบัญชีเมื่อ';

  @override
  String liveJourneyAfter(String gap) {
    return '$gap ต่อมา';
  }

  @override
  String get liveJourneyNone => 'ยังไม่มีข้อมูลเพิ่มเติมเกี่ยวกับผู้ใช้รายนี้';

  @override
  String get liveJourneyCopyEmail => 'คัดลอกอีเมล';

  @override
  String get liveJourneyCopied => 'คัดลอกอีเมลแล้ว';

  @override
  String get liveJourneyOpenAdmin => 'เปิดในผู้ดูแลระบบ';

  @override
  String get liveJourneyFullProfile => 'โปรไฟล์และการใช้งานแบบเต็ม';

  @override
  String get liveJourneyGone =>
      'รายการนี้เก่ากว่า 30 วัน ข้อมูลรายละเอียดจึงถูกลบออกแล้ว';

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
  String get planChangeTitle => 'ยืนยันการเปลี่ยนแพ็กเกจ';

  @override
  String planChangeSwitchTo(String plan) {
    return 'เปลี่ยนเป็น $plan';
  }

  @override
  String get planChangeChargedNow => 'ยอดเรียกเก็บตอนนี้';

  @override
  String planChangeTaxIncluded(String tax) {
    return 'รวมภาษี $tax แล้ว';
  }

  @override
  String get planChangeCredit => 'ส่วนลดสำหรับเวลาที่ยังไม่ได้ใช้';

  @override
  String planChangeThen(String amount, String period) {
    return 'จากนั้น $amount / $period (ก่อนภาษี)';
  }

  @override
  String planChangeNextBilling(String date) {
    return 'รอบบิลถัดไปวันที่ $date';
  }

  @override
  String get planChangeConfirmAndPay => 'ยืนยันและจ่าย';

  @override
  String get planChangeHaveCode => 'มีรหัสส่วนลดไหม';

  @override
  String get planChangeCodeLabel => 'รหัสส่วนลด';

  @override
  String get planChangeCodeHint => 'ใส่รหัส';

  @override
  String get planChangeApply => 'ใช้รหัส';

  @override
  String get planChangeRemove => 'นำออก';

  @override
  String get planChangeDiscountApplied => 'ใช้ส่วนลดแล้ว';

  @override
  String planChangePercentEveryRenewal(String percent) {
    return 'ลด $percent% ทุกรอบต่ออายุ';
  }

  @override
  String planChangePercentForRenewals(String percent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลด $percent% สำหรับการต่ออายุ $count ครั้ง',
      one: 'ลด $percent% สำหรับการต่ออายุ 1 ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String planChangeAmountEveryRenewal(String amount) {
    return 'ลด $amount ทุกรอบต่ออายุ';
  }

  @override
  String planChangeAmountForRenewals(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลด $amount สำหรับการต่ออายุ $count ครั้ง',
      one: 'ลด $amount สำหรับการต่ออายุ 1 ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String planChangePercentUntilPlanChange(String percent) {
    return 'ลด $percent% ทุกรอบต่ออายุ และจะสิ้นสุดหากเปลี่ยนแพ็กเกจอีก';
  }

  @override
  String planChangeAmountUntilPlanChange(String amount) {
    return 'ลด $amount ทุกรอบต่ออายุ และจะสิ้นสุดหากเปลี่ยนแพ็กเกจอีก';
  }

  @override
  String get planChangeInvalidCode => 'รหัสนี้ใช้กับแพ็กเกจนี้ไม่ได้';

  @override
  String get planChangeCodeCostsMore =>
      'รหัสนี้จะแทนที่ส่วนลดเดิมและทำให้ต้องจ่ายมากขึ้น';

  @override
  String get planChangeCodeEndsLasting =>
      'รหัสนี้จะทำให้ส่วนลดต่อเนื่องที่คุณมีอยู่สิ้นสุดลง';

  @override
  String get planChangeCodeNotBetter =>
      'คุณมีส่วนลดที่เท่ากันหรือคุ้มกว่านี้อยู่แล้ว';

  @override
  String planChangeReplacesPercent(String percent) {
    return 'แทนที่ส่วนลด $percent% ที่ใช้อยู่';
  }

  @override
  String get planChangeReplacesDiscount => 'แทนที่ส่วนลดที่ใช้อยู่';

  @override
  String get planChangePriceMoved =>
      'ยอดรวมมีการเปลี่ยนแปลงตั้งแต่คุณเปิดหน้านี้ ตรวจสอบยอดอัปเดตแล้วยืนยันอีกครั้ง';

  @override
  String get planChangePeriodWeek => 'สัปดาห์';

  @override
  String get planChangePeriodMonth => 'เดือน';

  @override
  String get planChangePeriodYear => 'ปี';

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
  String get partnerSection => 'พาร์ตเนอร์ Casama';

  @override
  String get partnerProgramTitle =>
      'ทำวิดีโอ โพสต์ หรือจดหมายข่าวอยู่หรือเปล่า';

  @override
  String get partnerProgramSubtitle =>
      'รับส่วนแบ่ง 30% จากยอดที่ผู้ที่คุณแนะนำจ่าย เป็นเวลา 1 ปี';

  @override
  String get partnerYourCode => 'รหัสครีเอเตอร์ของคุณ';

  @override
  String get partnerPaused => 'หยุดชั่วคราว';

  @override
  String get partnerPortal => 'รายได้และการจ่ายเงิน';

  @override
  String partnerShareText(String link, String code) {
    return 'ลองใช้ Casama เพื่อนร่วมทีม AI ที่ทำงานแทนคุณ ใส่รหัสของฉัน $code ตอนสมัครใช้งาน: $link';
  }

  @override
  String partnerSentBy(String name) {
    return '$name แนะนำให้คุณมาใช้ Casama';
  }

  @override
  String get partnerClaimed => 'เพิ่มรหัสครีเอเตอร์แล้ว ยินดีต้อนรับสู่ Casama';

  @override
  String partnerClaimedFrom(String name) {
    return 'ขอบคุณที่สนับสนุน $name ยินดีต้อนรับสู่ Casama';
  }

  @override
  String get partnerErrNotFound =>
      'ไม่พบรหัสครีเอเตอร์นี้ ตรวจสอบแล้วลองอีกครั้ง';

  @override
  String get partnerErrOwnCode =>
      'นั่นเป็นรหัสของคุณเอง นำไปแชร์ให้ผู้ติดตามของคุณใช้แทนนะ';

  @override
  String get partnerErrWindowClosed =>
      'รหัสครีเอเตอร์ใส่ได้เฉพาะช่วงวันแรก ๆ หลังสมัครใช้งานเท่านั้น';

  @override
  String get partnerErrAlreadyPaying =>
      'รหัสครีเอเตอร์ใช้ได้สำหรับบัญชีใหม่ ก่อนการชำระเงินครั้งแรกเท่านั้น';

  @override
  String get partnerErrAlready => 'คุณใส่รหัสครีเอเตอร์ไปแล้ว';

  @override
  String get partnerErrReferred =>
      'คุณสมัครใช้งานด้วยคำเชิญของเพื่อน จึงเพิ่มรหัสครีเอเตอร์ไม่ได้';

  @override
  String get partnerErrOff => 'รหัสครีเอเตอร์ใช้ไม่ได้บนเซิร์ฟเวอร์นี้';

  @override
  String get referralHaveCodeAny => 'มีรหัสไหม';

  @override
  String get referralCodeHintAny => 'รหัสของเพื่อนหรือครีเอเตอร์';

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
  String get testimonialStateLive => 'เผยแพร่อยู่';

  @override
  String get testimonialStateDraft => 'ฉบับร่าง';

  @override
  String get testimonialStateHidden => 'ซ่อนอยู่';

  @override
  String get testimonialStateWithdrawn => 'ถอนออกแล้ว';

  @override
  String get testimonialPlaceSiteHome => 'หน้าแรก casama.ai';

  @override
  String get testimonialPlaceSitePricing => 'หน้าราคา casama.ai';

  @override
  String get testimonialPlaceAppPaywall => 'แพ็กเกจในแอป';

  @override
  String get testimonialPlaceAppSignin => 'หน้าเข้าสู่ระบบในแอป';

  @override
  String get testimonialSourceEmail => 'อีเมล';

  @override
  String get testimonialSourceInApp => 'ในแอป';

  @override
  String get testimonialSourceOther => 'อื่น ๆ';

  @override
  String testimonialStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ดาว',
    );
    return '$_temp0';
  }

  @override
  String get testimonialsLabel => 'เสียงจากผู้ใช้งาน Casama';

  @override
  String get testimonialAskTitle => 'ชอบ Casama ไหม';

  @override
  String get testimonialAskSubtitle => 'เล่าให้ฟังสั้น ๆ สักประโยค';

  @override
  String get testimonialAskHint => 'คุณชอบอะไรใน Casama';

  @override
  String testimonialAskConsent(String name) {
    return 'Casama อ้างอิงข้อความของฉันบน casama.ai และในแอปในชื่อ $name ได้';
  }

  @override
  String get testimonialAskConsentAnonymous =>
      'Casama อ้างอิงข้อความของฉันบน casama.ai และในแอปในฐานะผู้ใช้ Casama ได้';

  @override
  String get testimonialAskSend => 'ส่ง';

  @override
  String get testimonialAskNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get testimonialAskThanks => 'ขอบคุณ ทีมงานอ่านทุกข้อความ';

  @override
  String get communityTitle => 'ชุมชน';

  @override
  String get communitySentence =>
      'Casama เป็นโอเพนซอร์ส ถ้าคุณเห็นว่ามีประโยชน์ การกดติดดาวบน GitHub จะช่วยให้คนอื่นค้นพบได้ง่ายขึ้น';

  @override
  String get communityStarOnGitHub => 'กดติดดาวบน GitHub';

  @override
  String get communityDiscord => 'Discord';

  @override
  String get communityDiscordHelp =>
      'พูดคุยกับทีมงานและผู้ใช้งาน Casama คนอื่น ๆ';

  @override
  String get starAskTitle => 'Casama บน GitHub';

  @override
  String get starAskNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get starAskHeadline => 'Casama เป็นโอเพนซอร์ส';

  @override
  String get starAskBody =>
      'โค้ดทุกบรรทัดของแอปอยู่บน GitHub ให้ทุกคนอ่านได้ ถ้า Casama มีประโยชน์สำหรับคุณ การกดติดดาวที่นั่นจะช่วยให้คนอื่นค้นพบได้ง่ายขึ้น';

  @override
  String get starAskRepoLine => 'แอป, SDK, CLI และเซิร์ฟเวอร์ MCP';

  @override
  String get starAskFootnote =>
      'เปิด GitHub การกดติดดาวต้องใช้บัญชี GitHub ฟรี';

  @override
  String get cloudSignInTitle => 'เข้าสู่ระบบด้วยบัญชี Casama ของคุณ';

  @override
  String get cloudSignInBody =>
      'สิทธิ์การใช้งานรุ่นส่วนตัวฟรีมาจากบัญชี Casama ของคุณ โดยส่งเฉพาะสิทธิ์การใช้งานมายังเซิร์ฟเวอร์นี้ แชตของคุณจะยังอยู่ที่นี่';

  @override
  String get cloudSignInEmail => 'อีเมล';

  @override
  String get cloudSignInSendCode => 'ส่งรหัส';

  @override
  String get cloudSignInCode => 'รหัสจากอีเมล';

  @override
  String get cloudSignInVerify => 'เข้าสู่ระบบ';

  @override
  String cloudSignInCodeSent(String email) {
    return 'ส่งรหัสไปที่ $email แล้ว นำมาใส่ที่นี่';
  }

  @override
  String get licenseSetupTitle => 'รับสิทธิ์การใช้งานรุ่นส่วนตัวฟรี';

  @override
  String get licenseSetupBody =>
      'เซิร์ฟเวอร์นี้ต้องมีสิทธิ์การใช้งานก่อนบอตจึงจะทำงานได้ การใช้งานส่วนตัวสำหรับคนเดียวใช้ฟรี เพียงเข้าสู่ระบบด้วยบัญชี Casama แล้วสิทธิ์จะต่ออายุออนไลน์เองทุก 30 วัน';

  @override
  String get licensePersonalButton => 'รับรุ่นส่วนตัวฟรี';

  @override
  String get licensePersonalNote =>
      'ส่วนตัว: สำหรับคนเดียว ใช้งานส่วนตัว บนคอมพิวเตอร์ของคุณเองหรือเซิร์ฟเวอร์';

  @override
  String get licenseBusinessTitle => 'หรือกรอกคีย์รุ่นธุรกิจ';

  @override
  String get licenseBusinessHint => 'วางคีย์สิทธิ์การใช้งาน';

  @override
  String get licenseBusinessSave => 'ใช้คีย์นี้';

  @override
  String licenseBusinessPrices(
    String monthlyPrice,
    String yearlyMonthlyPrice,
    String email,
  ) {
    return 'ใช้ Casama ที่ทำงานหรือกับทีมใช่ไหม รุ่นธุรกิจราคา $monthlyPrice ต่อผู้ใช้ที่ใช้งานจริงต่อเดือน ($yearlyMonthlyPrice เมื่อจ่ายรายปี) ติดต่อ $email';
  }

  @override
  String get licenseActivated =>
      'เปิดใช้สิทธิ์การใช้งานแล้ว บอตของคุณพร้อมทำงาน';

  @override
  String get licenseOtherServer => 'ใช้เซิร์ฟเวอร์อื่น';

  @override
  String get licenseRenew => 'ต่ออายุ';

  @override
  String get licenseRenewTitle => 'ต่ออายุสิทธิ์การใช้งานของเซิร์ฟเวอร์นี้';

  @override
  String licenseGraceBanner(String date) {
    return 'สิทธิ์การใช้งานของเซิร์ฟเวอร์นี้หมดอายุแล้ว บอตจะยังทำงานได้ถึงวันที่ $date ต่ออายุก่อนวันนั้นนะ';
  }

  @override
  String get licenseGraceBannerSoon =>
      'สิทธิ์การใช้งานของเซิร์ฟเวอร์นี้หมดอายุแล้ว ต่ออายุเร็ว ๆ นี้เพื่อให้บอตทำงานต่อได้';

  @override
  String get licenseExpiredBanner =>
      'สิทธิ์การใช้งานของเซิร์ฟเวอร์นี้หมดอายุแล้ว รอบการทำงานใหม่ของบอตจึงหยุดไว้ก่อน ข้อมูลของคุณยังปลอดภัย: เข้าสู่ระบบ อ่าน และส่งออกข้อมูลได้เหมือนเดิม ต่ออายุเพื่อให้บอตกลับมาทำงานอีกครั้ง';

  @override
  String get licenseErrorRequired =>
      'เซิร์ฟเวอร์นี้ต้องมีสิทธิ์การใช้งานก่อน รับรุ่นส่วนตัวฟรีหรือกรอกคีย์รุ่นธุรกิจ';

  @override
  String licenseErrorSeats(String email) {
    return 'สิทธิ์ผู้ใช้ในสิทธิ์การใช้งานของเซิร์ฟเวอร์นี้ถูกใช้เต็มแล้ว หากต้องการเพิ่มคนต้องใช้รุ่นธุรกิจ: ติดต่อ $email';
  }

  @override
  String get licenseErrorExpired =>
      'สิทธิ์การใช้งานของเซิร์ฟเวอร์นี้หมดอายุแล้ว รอบการทำงานใหม่ของบอตจึงหยุดไว้ก่อน ข้อมูลของคุณยังปลอดภัย ต่ออายุสิทธิ์การใช้งานเพื่อให้บอตกลับมาทำงานอีกครั้ง';

  @override
  String get licenseEditionPersonal => 'ส่วนตัว';

  @override
  String get licenseEditionTrial => 'ทดลองใช้';

  @override
  String get licenseEditionBusiness => 'ธุรกิจ';

  @override
  String get licenseFeatureSso => 'SSO';

  @override
  String get licenseFeatureAuditExport => 'ส่งออกบันทึกการตรวจสอบ';

  @override
  String get licenseFeatureAuditForwarding => 'ส่งต่อบันทึกการตรวจสอบ';

  @override
  String get licenseFeatureRoles => 'บทบาทขั้นสูง';

  @override
  String get setupLicenseTitle => 'สิทธิ์การใช้งานรุ่นส่วนตัวฟรี';

  @override
  String get setupLicenseBody =>
      'เข้าสู่ระบบด้วยบัญชี Casama เพื่อรับสิทธิ์การใช้งานรุ่นส่วนตัวฟรีสำหรับเซิร์ฟเวอร์นี้: 1 คน ใช้งานส่วนตัว จะทำไว้ทีหลังก็ได้';

  @override
  String get setupLicenseSignIn => 'เข้าสู่ระบบด้วย Casama';

  @override
  String get setupLicenseReady =>
      'สิทธิ์การใช้งานรุ่นส่วนตัวฟรีมาพร้อมกับเซิร์ฟเวอร์ของคุณ';

  @override
  String setupLicenseReadyFor(String email) {
    return 'เข้าสู่ระบบในชื่อ $email สิทธิ์การใช้งานรุ่นส่วนตัวฟรีมาพร้อมกับเซิร์ฟเวอร์ของคุณ';
  }

  @override
  String get setupLicenseSkipped =>
      'ยังไม่มีสิทธิ์การใช้งาน เซิร์ฟเวอร์จะขอเมื่อเริ่มต้นทำงาน';

  @override
  String setupLicenseFailed(String error) {
    return 'สร้างสิทธิ์การใช้งานรุ่นส่วนตัวไม่ได้ ($error) เซิร์ฟเวอร์จะขอเมื่อเริ่มต้นทำงาน';
  }

  @override
  String get setupDockerMissingBodyWindows =>
      'เซิร์ฟเวอร์ Casama ทำงานอยู่ใน Docker Desktop ซึ่งเป็นแอปฟรีที่ใช้ WSL 2 เพื่อแยกการทำงานออกจากส่วนอื่นของ PC';

  @override
  String get setupDockerStep1Windows =>
      'เปิดใช้งานตัวติดตั้งที่ดาวน์โหลดมา และเปิด “Use WSL 2” ค้างไว้';

  @override
  String localUpdateAvailable(String version) {
    return 'มีอัปเดตเซิร์ฟเวอร์พร้อมติดตั้ง: $version';
  }

  @override
  String get localUpdateButton => 'อัปเดต';

  @override
  String get localUpdateLater => 'ไว้ทีหลัง';

  @override
  String localUpdateTitle(String version) {
    return 'อัปเดตเซิร์ฟเวอร์เป็น $version';
  }

  @override
  String get localUpdateBody =>
      'ระบบจะสำรองฐานข้อมูลไว้ก่อน หากเวอร์ชันใหม่เปิดไม่ขึ้น เซิร์ฟเวอร์จะย้อนกลับไปใช้เวอร์ชันปัจจุบันให้เอง';

  @override
  String localUpdateDone(String version) {
    return 'อัปเดตเป็น $version แล้ว';
  }

  @override
  String get localUpdateRolledBack =>
      'เวอร์ชันใหม่เปิดไม่ขึ้น เซิร์ฟเวอร์จึงย้อนกลับไปใช้เวอร์ชันเดิม ไม่มีข้อมูลสูญหายและบันทึกไฟล์สำรองฐานข้อมูลไว้ให้แล้ว';

  @override
  String localUpdateFailed(String detail) {
    return 'อัปเดตไม่สำเร็จ: $detail';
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
  String get shCloudScreenTitle => 'โมเดล Casama Cloud';

  @override
  String get shCloudPitch =>
      'โมเดลของ Casama ไม่ต้องจัดการคีย์เอง จ่ายผ่านแพ็กเกจ Casama Cloud';

  @override
  String get shCloudTurnOn => 'เปิดใช้งาน';

  @override
  String shCloudOnPaidBy(String workspace) {
    return 'เปิดอยู่ · จ่ายโดย $workspace';
  }

  @override
  String shCloudMemberState(String workspace) {
    return 'Casama Cloud จ่ายโดย $workspace';
  }

  @override
  String get shCloudMemberOff =>
      'ยังไม่เปิด มีเพียงผู้ดูแลเซิร์ฟเวอร์นี้เท่านั้นที่เปิดได้';

  @override
  String get shCloudManage => 'จัดการ';

  @override
  String get shCloudSignInBody =>
      'เข้าสู่ระบบด้วยบัญชี Casama เพื่อเลือกว่าใครเป็นผู้จ่ายค่าโมเดล Casama Cloud บอต แชท และความจำจะยังอยู่บนเซิร์ฟเวอร์นี้';

  @override
  String shCloudSignedInAs(String email) {
    return 'เข้าสู่ระบบ Casama Cloud ในชื่อ $email';
  }

  @override
  String get shCloudOtherAccount => 'ใช้บัญชีอื่น';

  @override
  String get shCloudContinue => 'ทำต่อ';

  @override
  String get shCloudPayerTitle => 'ใครเป็นผู้จ่าย';

  @override
  String get shCloudPayerBody =>
      'ค่าโมเดล Casama Cloud จะจ่ายผ่านพื้นที่ทำงาน Casama Cloud ที่คุณเป็นเจ้าของหรือดูแลอยู่ โดยแชร์แพ็กเกจ โควตาการใช้งาน และขีดจำกัดรายวันร่วมกับทุกส่วนที่พื้นที่ทำงานนั้นใช้';

  @override
  String get shCloudPayerNone =>
      'คุณยังไม่ได้ดูแลพื้นที่ทำงาน Casama Cloud ใด ๆ สร้างพื้นที่ทำงานใหม่สำหรับจ่ายเงินได้เลย โดยจะเริ่มต้นแบบว่าง';

  @override
  String get shCloudCreateWorkspace => 'สร้างเลย';

  @override
  String shCloudWorkspaceNamed(String name) {
    return 'พื้นที่ทำงานของ $name';
  }

  @override
  String get shCloudNoPlan => 'ยังไม่มีแพ็กเกจ';

  @override
  String shCloudCovered(String plan) {
    return 'แพ็กเกจ $plan ของคุณครอบคลุมส่วนนี้';
  }

  @override
  String get shCloudPlanTitle => 'เลือกแพ็กเกจ';

  @override
  String get shCloudPlanBody =>
      'โมเดล Casama Cloud มาพร้อมกับทุกแพ็กเกจของ Casama Cloud ได้โควตาการใช้งาน ขีดจำกัดรายวัน และการเติมเครดิตเหมือนบน Cloud ทุกอย่าง ไม่มีค่าบริการแยกสำหรับการโฮสต์เอง';

  @override
  String get shCloudTryFirst => 'ทดลองใช้ก่อน';

  @override
  String shCloudTryFirstBody(String amount) {
    return 'โควตาการใช้งานฟรีสำหรับทดลองใช้: ส่งข้อความได้ประมาณ $amount ใช้ได้ 1 ครั้งต่อบัญชี Casama ไม่ต้องซื้ออะไร';
  }

  @override
  String get shCloudTrialUsed =>
      'โควตาการใช้งานฟรีสำหรับทดลองใช้บนบัญชี Casama นี้หมดแล้ว เลือกแพ็กเกจเพื่อใช้งานต่อ';

  @override
  String get shCloudIntervalWeek => 'รายสัปดาห์';

  @override
  String get shCloudIntervalMonth => 'รายเดือน';

  @override
  String get shCloudIntervalYear => 'รายปี';

  @override
  String get shCloudWaitingForPlan =>
      'ชำระเงินให้เสร็จในเบราว์เซอร์ หน้านี้จะไปต่อเองเมื่อแพ็กเกจมาถึง';

  @override
  String get shCloudWaitingTimedOut =>
      'แพ็กเกจยังไม่เข้า การชำระเงินอาจใช้เวลาสักครู่ในการอัปเดต';

  @override
  String get shCloudCheckAgain => 'ตรวจอีกครั้ง';

  @override
  String get shCloudGiftCode => 'มีรหัสของขวัญไหม';

  @override
  String get shCloudGiftCodeLabel => 'รหัสของขวัญ';

  @override
  String get shCloudRedeem => 'แลกใช้';

  @override
  String get shCloudNoWayToBuy =>
      'ซื้อแพ็กเกจในแอปนี้ไม่ได้ ซื้อบน casama.ai ด้วยบัญชีเดียวกัน แล้วกดตรวจอีกครั้งที่นี่';

  @override
  String get shCloudPurchasePending =>
      'รายการซื้อของคุณกำลังรอการอนุมัติ หน้านี้จะไปต่อเมื่อการซื้อผ่านเรียบร้อย';

  @override
  String get shCloudPurchaseFailed => 'การซื้อไม่สำเร็จ ไม่มีการเรียกเก็บเงิน';

  @override
  String get shCloudConnecting =>
      'กำลังเชื่อมต่อเซิร์ฟเวอร์นี้กับ Casama Cloud…';

  @override
  String get shCloudLoading => 'กำลังโหลด…';

  @override
  String get shCloudReviewTitle => 'ตรวจสอบก่อนเปิดใช้งาน';

  @override
  String get shCloudReviewPays => 'ผู้จ่าย';

  @override
  String shCloudReviewPaysLine(String plan, String workspace, String email) {
    return '$plan บน $workspace ($email)';
  }

  @override
  String shCloudReviewTrialLine(String workspace, String email) {
    return 'โควตาการใช้งานฟรีสำหรับทดลองใช้บน $workspace ($email)';
  }

  @override
  String get shCloudReviewBots => 'บอตตัวไหนเปลี่ยนบ้าง';

  @override
  String get shCloudReviewAll => 'บอตทุกตัว';

  @override
  String get shCloudReviewNoKey => 'เฉพาะบอตที่ยังไม่มีคีย์ที่ใช้งานได้';

  @override
  String get shCloudReviewPick => 'เลือกบอต';

  @override
  String get shCloudReviewNoBots =>
      'เซิร์ฟเวอร์นี้ยังไม่มีบอต บอตใหม่สามารถใช้ Casama Cloud ได้เลย';

  @override
  String get shCloudReviewDefault => 'บอตใหม่จะใช้ Casama Cloud ด้วย';

  @override
  String shCloudFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String shCloudToCloud(String model) {
    return '$model (Casama Cloud)';
  }

  @override
  String get shCloudCloudModel => 'โมเดลของ Casama Cloud';

  @override
  String get shCloudNoKeyYet => 'ยังไม่มีคีย์ที่ใช้งานได้';

  @override
  String shCloudStepDown(String from) {
    return 'คำตอบอาจสั้นลงหรือละเอียดน้อยกว่า $from ลองใช้กับบอตสักตัวก่อนนะ';
  }

  @override
  String get shCloudReviewJobs => 'ความจำ รูปภาพ และเสียง';

  @override
  String get shCloudJobMemory => 'การค้นหาความจำ';

  @override
  String get shCloudJobImages => 'รูปภาพ';

  @override
  String get shCloudJobTts => 'อ่านออกเสียง';

  @override
  String get shCloudJobStt => 'พิมพ์ด้วยเสียง';

  @override
  String get shCloudJobOwnKey => 'คีย์ของคุณเอง';

  @override
  String get shCloudJobMemoryOptIn => 'ใช้ Casama Cloud กับความจำด้วย';

  @override
  String get shCloudJobMemoryOptInHelp =>
      'ระบบจะจัดทำดัชนีความจำใหม่ในเบื้องหลัง ระหว่างนี้ยังค้นหาได้ตามปกติ';

  @override
  String get shCloudJobLiveNote =>
      'เสียงสนทนาสด การโทร และวิดีโอจะยังคงใช้คีย์ของคุณเอง';

  @override
  String get shCloudWhatGoes => 'สิ่งที่จะส่งไปยัง Casama Cloud';

  @override
  String get shCloudReviewPrivacy =>
      'ข้อความที่ส่งถึงโมเดลจะผ่าน Casama Cloud โดยไม่ถูกจัดเก็บไว้ ยอดการใช้งาน (โมเดล โทเค็น ต้นทุน) จะแสดงในบิล Cloud ของคุณ ส่วนบอต แชท ความจำ ไฟล์ และคอมพิวเตอร์จะยังคงอยู่บนเซิร์ฟเวอร์นี้';

  @override
  String get shCloudWhatGoesLink => 'สิ่งที่เซิร์ฟเวอร์นี้ส่งไป';

  @override
  String get shCloudFallback =>
      'หาก Casama Cloud หมดโควตาหรือเชื่อมต่อไม่ได้ ให้ใช้คีย์ของฉันเอง';

  @override
  String get shCloudFallbackHelp =>
      'คำตอบทุกข้อที่ใช้คีย์ของคุณเองจะมีข้อความบอกไว้';

  @override
  String shCloudSeatsNote(int used, String plan, int seats) {
    final intl.NumberFormat usedNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String usedString = usedNumberFormat.format(used);
    final intl.NumberFormat seatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String seatsString = seatsNumberFormat.format(seats);

    return 'มีผู้ใช้เซิร์ฟเวอร์นี้ $usedString คน และแพ็กเกจ $plan ครอบคลุม $seatsString คน ส่วนที่เกินแต่ละคนจะคิดค่าบริการตามราคาผู้ใช้เพิ่มเติมของ Casama Cloud';
  }

  @override
  String get shCloudApply => 'เปิดใช้ Casama Cloud';

  @override
  String get shCloudPickOne =>
      'เลือกบอตอย่างน้อย 1 ตัว หรือเปิดให้บอตใหม่ใช้งาน';

  @override
  String get shCloudPolicyTitle => 'ใครใช้ได้บ้าง';

  @override
  String get shCloudPolicyEveryone => 'ทุกคนบนเซิร์ฟเวอร์นี้';

  @override
  String get shCloudPolicyChosen => 'เฉพาะคนที่เลือก';

  @override
  String shCloudPolicyChosenCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกไว้ $countString คน',
      zero: 'ยังไม่ได้เลือกใคร',
    );
    return '$_temp0';
  }

  @override
  String get shCloudDailyLimit => 'ขีดจำกัดรายวันต่อคน';

  @override
  String get shCloudNoLimit => 'ไม่จำกัด';

  @override
  String shCloudDailyLimitValue(String amount) {
    return '$amount ต่อวัน';
  }

  @override
  String get shCloudPolicySaved => 'บันทึกแล้ว';

  @override
  String get shCloudDoneTitle => 'เปิดใช้ Casama Cloud แล้ว';

  @override
  String shCloudDoneBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ตอนนี้บอต $countString ตัวใช้ Casama Cloud แล้ว',
      zero: 'บอตใหม่จะใช้ Casama Cloud',
    );
    return '$_temp0 ยอดการใช้งานจะแสดงในหน้า การใช้งาน ของเซิร์ฟเวอร์นี้และในบิล Cloud ของคุณ';
  }

  @override
  String shCloudSayHi(String bot) {
    return 'ทักทาย $bot';
  }

  @override
  String get shCloudDone => 'เสร็จสิ้น';

  @override
  String get shCloudUsageTitle => 'การใช้งาน';

  @override
  String shCloudIncludedLeft(String amount) {
    return 'เหลือโควตาการใช้งานเดือนนี้ $amount';
  }

  @override
  String shCloudToday(String spend, String cap) {
    return 'วันนี้: $spend จาก $cap';
  }

  @override
  String shCloudTodayNoCap(String spend) {
    return 'วันนี้: $spend';
  }

  @override
  String shCloudCredits(String amount) {
    return 'เครดิต $amount';
  }

  @override
  String shCloudTrialLeft(String amount) {
    return 'เหลือโควตาการใช้งานฟรีสำหรับทดลองใช้ $amount';
  }

  @override
  String get shCloudPriceNote =>
      'ตามราคาที่ Casama Cloud คิดค่าบริการ การเรียกใช้เหล่านี้จะแสดงในบิล Cloud ภายใต้ชื่อเซิร์ฟเวอร์นี้';

  @override
  String shCloudYourToday(String spend, String limit) {
    return 'คุณวันนี้: $spend จาก $limit';
  }

  @override
  String get shCloudWarnIncluded =>
      'Casama Cloud ใช้โควตาการใช้งานของเดือนนี้ไปแล้ว 80%';

  @override
  String get shCloudWarnDaily => 'Casama Cloud ใช้ขีดจำกัดของวันนี้ไปแล้ว 80%';

  @override
  String get shCloudTopUp => 'เติมเครดิต';

  @override
  String get shCloudUseOwnKey => 'ใช้คีย์ของฉันเอง';

  @override
  String get shCloudStopOutOfCredits =>
      'โควตาการใช้งาน Casama Cloud สำหรับเดือนนี้หมดแล้ว';

  @override
  String shCloudStopDailyCap(String time) {
    return 'ขีดจำกัด Casama Cloud วันนี้ใช้หมดแล้ว จะรีเซ็ตเวลา $time';
  }

  @override
  String get shCloudStopDailyCapSoon =>
      'ขีดจำกัด Casama Cloud วันนี้ใช้หมดแล้ว จะรีเซ็ตพรุ่งนี้';

  @override
  String shCloudStopPlanRequired(String workspace) {
    return 'Casama Cloud ต้องมีแพ็กเกจบน $workspace';
  }

  @override
  String shCloudStopPlanEnded(String workspace) {
    return 'แพ็กเกจ Casama Cloud บน $workspace สิ้นสุดลงแล้ว';
  }

  @override
  String shCloudStopSeats(String workspace) {
    return 'แพ็กเกจบน $workspace ไม่ครอบคลุมทุกคนที่ใช้ Casama Cloud ที่นี่';
  }

  @override
  String get shCloudStopMemberLimit =>
      'คุณใช้ถึงขีดจำกัด Casama Cloud วันนี้บนเซิร์ฟเวอร์นี้แล้ว';

  @override
  String get shCloudStopMemberNotAllowed =>
      'ผู้ดูแลของคุณยังไม่ได้เปิดใช้ Casama Cloud ให้คุณ';

  @override
  String get shCloudStopDisconnected =>
      'ยกเลิกการเชื่อมต่อ Casama Cloud จากเซิร์ฟเวอร์นี้แล้ว';

  @override
  String get shCloudStopUnreachable =>
      'เชื่อมต่อ Casama Cloud ไม่ได้ในตอนนี้ กำลังลองใหม่';

  @override
  String get shCloudSeePlans => 'ดูแพ็กเกจ';

  @override
  String get shCloudRenew => 'ต่ออายุ';

  @override
  String get shCloudAskAdmin => 'ถามผู้ดูแลระบบ';

  @override
  String get shCloudAskAdminBody =>
      'มีเพียงผู้ดูแลเซิร์ฟเวอร์นี้เท่านั้นที่เปลี่ยนการตั้งค่า Casama Cloud ได้ ลองแจ้งผู้ดูแลสักคน เมื่อแก้ไขแล้วบอตและกิจวัตรจะทำงานต่อเอง';

  @override
  String get shCloudReconnect => 'เชื่อมต่อใหม่';

  @override
  String get shCloudFallbackActive =>
      'ระหว่างนี้ระบบกำลังใช้คีย์ของคุณเองในการตอบ และทุกคำตอบจะมีข้อความบอกไว้';

  @override
  String get shCloudUseOwnKeyTitle => 'ใช้คีย์ของคุณเองไปพลาง ๆ ไหม';

  @override
  String get shCloudUseOwnKeyBody =>
      'ระหว่างที่ Casama Cloud ตอบไม่ได้ บอตจะตอบด้วยคีย์ของคุณเองแทน และคำตอบลักษณะนี้จะมีข้อความบอกไว้ ปิดได้ทุกเมื่อบนหน้าจอนี้';

  @override
  String get shCloudAddKeyFirst => 'เพิ่มคีย์ของคุณเองในหน้า โมเดล ก่อน';

  @override
  String get shCloudRoutinesWait =>
      'กิจวัตรจะรอและทำงานต่อเองเมื่อกลับมาใช้งานได้';

  @override
  String shCloudMemoryCatchingUp(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'ความจำกำลังตามข้อมูลอยู่: $doneString จาก $totalString';
  }

  @override
  String get shCloudMemoryCatchingUpHelp =>
      'การค้นหาจะใช้การจับคู่คำสำหรับความจำที่ยังไม่ได้จัดทำดัชนีใหม่';

  @override
  String shCloudMemberNotice(String workspace) {
    return 'ตอนนี้ข้อความถึงโมเดลจะผ่าน Casama Cloud โดย $workspace เป็นผู้จ่าย';
  }

  @override
  String get shCloudGotIt => 'รับทราบ';

  @override
  String shCloudChipPaidBy(String workspace) {
    return 'จ่ายโดย $workspace';
  }

  @override
  String get shCloudPaidBy => 'จ่ายโดย';

  @override
  String get shCloudChangePayer => 'เปลี่ยน';

  @override
  String get shCloudChangeBots => 'เปลี่ยนบอต';

  @override
  String get shCloudFallbackSection => 'เมื่อ Casama Cloud ตอบไม่ได้';

  @override
  String get shCloudTurnOff => 'ปิด';

  @override
  String get shCloudOffTitle => 'ปิด Casama Cloud ไหม';

  @override
  String get shCloudOffBody =>
      'บอตเหล่านี้จะกลับไปใช้คีย์ก่อนหน้าถ้ายังใช้ได้ มิฉะนั้นจะใช้คีย์เริ่มต้นของพื้นที่ทำงาน ไม่มีอะไรอื่นเปลี่ยนแปลง และเปิดใหม่ได้ทุกเมื่อ';

  @override
  String get shCloudOffBotsNone => 'ไม่มีบอตที่ใช้ Casama Cloud อยู่ตอนนี้';

  @override
  String get shCloudOffDoneTitle => 'ปิด Casama Cloud แล้ว';

  @override
  String shCloudOffBackTo(String key) {
    return 'กลับไปใช้ $key';
  }

  @override
  String get shCloudOffNeedsKey => 'ต้องใช้คีย์';

  @override
  String get shCloudAddKey => 'เพิ่มคีย์';

  @override
  String get shCloudSignInAgain =>
      'เซสชัน Casama Cloud ของคุณหมดอายุแล้ว เข้าสู่ระบบอีกครั้งเพื่อทำต่อ';

  @override
  String get cloudAccountSection => 'บัญชี Casama Cloud';

  @override
  String cloudAccountRow(String email) {
    return 'เข้าสู่ระบบในชื่อ $email';
  }

  @override
  String get cloudAccountRowHelp =>
      'ใช้สำหรับสิทธิ์การใช้งานของเซิร์ฟเวอร์นี้และโมเดล Casama Cloud';

  @override
  String get cloudAccountSignOut => 'ออกจากระบบ Casama Cloud';

  @override
  String get cloudAccountSignOutBody =>
      'อุปกรณ์นี้จะลืมการเข้าสู่ระบบ Casama Cloud ของคุณ แต่เซิร์ฟเวอร์ สิทธิ์การใช้งาน และโมเดล Casama Cloud จะยังทำงานต่อไป';

  @override
  String get cloudAccountDelete => 'ลบบัญชี Casama Cloud';

  @override
  String get cloudAccountDeleteHelp =>
      'ลบบัญชีของคุณบน Casama Cloud เซิร์ฟเวอร์นี้และข้อมูลบนเครื่องจะยังคงอยู่';

  @override
  String cloudAccountDeleteConfirm(String email) {
    return 'พิมพ์ $email เพื่อลบบัญชี Casama Cloud ของคุณ พื้นที่ทำงานบน Cloud ที่คุณเป็นเจ้าของเพียงคนเดียวจะถูกลบไปด้วย และโมเดล Casama Cloud จะหยุดทำงานบนเซิร์ฟเวอร์ที่พื้นที่ทำงานเหล่านั้นจ่ายค่าใช้งานอยู่ แพ็กเกจที่ซื้อบนเว็บจะถูกยกเลิกให้อัตโนมัติ ส่วนแพ็กเกจที่ซื้อใน App Store หรือ Google Play จะไม่ถูกยกเลิกให้ ต้องไปยกเลิกในสโตร์นั้นเอง';
  }

  @override
  String cloudAccountDeleted(String date) {
    return 'ลบบัญชี Casama Cloud ของคุณแล้ว ข้อมูลจะถูกลบถาวรในวันที่ $date';
  }

  @override
  String get wsMoveSettingsToCloud => 'ย้ายไป Casama Cloud';

  @override
  String get wsMoveSettingsToServer => 'ย้ายไปเซิร์ฟเวอร์ของฉันเอง';

  @override
  String get wsMoveSettingsHelp =>
      'นำบอต แชต ความจำ และไฟล์ของพื้นที่ทำงานนี้ไปยังเซิร์ฟเวอร์อื่น';

  @override
  String get wsMoveTitle => 'ย้ายพื้นที่ทำงานนี้';

  @override
  String get wsMoveIntro =>
      'ทุกอย่างจะตามไปด้วย: บอต แชต ความจำ กิจวัตร ไฟล์ และคอมพิวเตอร์ เมื่อย้ายไปถึงแล้ว สำเนานี้จะยังเปิดอ่านได้แต่หยุดทำงาน';

  @override
  String get wsMoveCloudOption => 'ย้ายไป Casama Cloud';

  @override
  String get wsMoveCloudOptionHelp =>
      'เข้าสู่ระบบด้วยบัญชี Casama ของคุณแล้วเลือกว่าจะย้ายไปที่ไหน';

  @override
  String get wsMoveServerOption => 'ย้ายไปเซิร์ฟเวอร์ของฉันเอง';

  @override
  String get wsMoveServerOptionHelp =>
      'บนเซิร์ฟเวอร์นั้น เปิด การตั้งค่า › นำพื้นที่ทำงานมาที่นี่ แล้วคัดลอกรหัสการย้าย';

  @override
  String get wsMoveInstallServer => 'ติดตั้ง Casama Server';

  @override
  String get wsMoveInstallServerHelp =>
      'ยังไม่มีเซิร์ฟเวอร์ใช่ไหม รันเซิร์ฟเวอร์บนคอมพิวเตอร์เครื่องนี้ก่อนได้เลย';

  @override
  String get wsMoveReceiveOption => 'นำพื้นที่ทำงานมาที่นี่';

  @override
  String get wsMoveReceiveOptionHelp =>
      'รับรหัสการย้ายสำหรับพื้นที่ทำงานนี้ เพื่อนำไปใช้บนเซิร์ฟเวอร์ที่พื้นที่ทำงานอื่นอยู่ตอนนี้';

  @override
  String get wsMoveOwnerOnly => 'เฉพาะเจ้าของพื้นที่ทำงานเท่านั้นที่ย้ายได้';

  @override
  String get wsMoveCloudPickTitle => 'ให้ย้ายไปที่ไหน';

  @override
  String get wsMoveCloudNew => 'พื้นที่ทำงานใหม่';

  @override
  String wsMoveCloudNewHelp(String name) {
    return 'เริ่มต้นแบบว่างบน Casama Cloud ชื่อ $name';
  }

  @override
  String get wsMoveCloudExistingHelp =>
      'รายการที่ย้ายมาจะอยู่ร่วมกับข้อมูลที่มีอยู่แล้ว ชื่อที่ซ้ำกันจะต่อท้ายด้วย “(moved)”';

  @override
  String get wsMoveServerTitle => 'ย้ายไปเซิร์ฟเวอร์ของคุณเอง';

  @override
  String get wsMoveServerAddress => 'ที่อยู่เซิร์ฟเวอร์';

  @override
  String get wsMoveServerCode => 'รหัสการย้าย';

  @override
  String get wsMoveCheckButton => 'ตรวจสอบ';

  @override
  String get wsMoveReceiveTitle => 'นำพื้นที่ทำงานมาที่นี่';

  @override
  String wsMoveReceiveBody(String time, String name) {
    return 'บนเซิร์ฟเวอร์ที่พื้นที่ทำงานอยู่ตอนนี้ เปิด การตั้งค่า › ย้ายไปเซิร์ฟเวอร์ของฉันเอง แล้วกรอกที่อยู่และรหัสนี้ รหัสใช้ได้ครั้งเดียวจนถึง $time และจะนำทุกอย่างเข้ามาใน $name';
  }

  @override
  String get wsMoveReceiveAddress => 'ที่อยู่ของเซิร์ฟเวอร์นี้';

  @override
  String get wsMoveReceiveCode => 'รหัสการย้าย';

  @override
  String get wsMoveCopy => 'คัดลอก';

  @override
  String get wsMoveCopied => 'คัดลอกแล้ว';

  @override
  String get wsMoveCheckTitle => 'พร้อมย้ายแล้ว';

  @override
  String wsMoveCheckTo(String name) {
    return 'ไปยัง $name';
  }

  @override
  String wsMoveCheckSize(String size, int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString นาที',
    );
    return 'ต้องคัดลอก $size ใช้เวลาประมาณ $_temp0';
  }

  @override
  String wsMoveCheckPause(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString นาที',
    );
    return 'ช่วงท้าย บอตจะหยุดพักประมาณ $_temp0 แล้วทำงานต่อที่นั่น';
  }

  @override
  String get wsMoveCheckLongPause =>
      'เป็นการหยุดพักที่นาน เลือกเวลาที่ไม่ได้ใช้งานหนาแน่นนะ';

  @override
  String get wsMoveCheckComes => 'สิ่งที่จะตามไปด้วย';

  @override
  String wsMoveCountBots(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString บอต',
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
      other: '$nString แชท',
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
      other: '$nString รายการความจำ',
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
      other: '$nString กิจวัตร',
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
      other: '$nString ไฟล์',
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
      other: '$nString คอมพิวเตอร์',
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
      other: '$nString คน',
    );
    return '$_temp0';
  }

  @override
  String get wsMoveCheckAfter => 'สิ่งที่ต้องทำต่อหลังจากนี้';

  @override
  String wsMoveReconnect(String names) {
    return 'เข้าสู่ระบบแอปเหล่านี้อีกครั้งที่นั่น: $names';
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
      other: '$nString คน',
    );
    return '$_temp0 จะได้รับคำเชิญทางอีเมล';
  }

  @override
  String chatMovedAuthorInvited(String name) {
    return '$name (เชิญแล้ว)';
  }

  @override
  String get wsMoveChatgptPlans =>
      'แพ็กเกจ ChatGPT จะไม่ตามไปด้วย เข้าสู่ระบบ ChatGPT อีกครั้งที่นั่น';

  @override
  String wsMoveComputersNote(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'คอมพิวเตอร์ $nString เครื่อง',
    );
    return '$_temp0 จะเริ่มต้นใหม่ที่นั่น พร้อมกู้คืนโฟลเดอร์โฮมกลับมาให้';
  }

  @override
  String get wsMoveResetNote =>
      'การอนุมัติ สิทธิ์เข้าถึงเต็มรูปแบบ และการเข้าถึงอุปกรณ์จะเริ่มต้นจากค่าเริ่มต้นของเซิร์ฟเวอร์ใหม่';

  @override
  String get wsMoveBringKeys => 'นำคีย์ของฉันไปด้วย';

  @override
  String wsMoveBringKeysHelp(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString คีย์',
    );
    String _temp1 = intl.Intl.pluralLogic(n, locale: localeName, other: 'ได้');
    return 'นำ $_temp0 ไปด้วย โดยปิดผนึกไว้ให้เฉพาะเซิร์ฟเวอร์ใหม่อ่าน$_temp1';
  }

  @override
  String get wsMoveNoKeysHelp =>
      'คุณจะต้องเพิ่มคีย์โมเดลและแอปแชตใหม่อีกครั้งที่นั่น';

  @override
  String get wsMoveDoesntFit =>
      'พื้นที่ทำงานนี้เกินขีดจำกัดของแพ็กเกจที่ปลายทาง';

  @override
  String wsMoveNeedsPlan(String plan) {
    return 'แพ็กเกจ $plan รองรับได้ เลือกบน Casama Cloud แล้วกดตรวจสอบอีกครั้ง';
  }

  @override
  String wsMoveOverLine(String what, String have, String limit) {
    return '$what: $have จาก $limit';
  }

  @override
  String get wsMoveOverPeople => 'ผู้คน';

  @override
  String get wsMoveOverBots => 'บอต';

  @override
  String get wsMoveOverComputers => 'คอมพิวเตอร์';

  @override
  String get wsMoveOverStorage => 'พื้นที่เก็บข้อมูล';

  @override
  String get wsMoveUpdateSource =>
      'อัปเดตเซิร์ฟเวอร์นี้ก่อน เพราะเก่ากว่าเซิร์ฟเวอร์ที่คุณกำลังจะย้ายไป';

  @override
  String get wsMoveUpdateTarget =>
      'เซิร์ฟเวอร์ที่คุณกำลังจะย้ายไปต้องอัปเดตก่อน';

  @override
  String get wsMoveStart => 'เริ่มย้าย';

  @override
  String get wsMoveCheckAgain => 'ตรวจสอบอีกครั้ง';

  @override
  String get wsMoveProgressTitle => 'กำลังย้าย';

  @override
  String get wsMoveStepStarting => 'กำลังเตรียมความพร้อม';

  @override
  String get wsMoveStepCopying =>
      'กำลังคัดลอกไฟล์ระหว่างที่ทุกอย่างยังทำงานตามปกติ';

  @override
  String get wsMoveStepPausing =>
      'กำลังพักการทำงานของบอตเพื่อคัดลอกการเปลี่ยนแปลงล่าสุด';

  @override
  String get wsMoveStepFinishing => 'กำลังส่งแชต ความจำ และการตั้งค่า';

  @override
  String get wsMoveStepImporting => 'เซิร์ฟเวอร์ใหม่กำลังนำข้อมูลเข้า';

  @override
  String wsMoveProgressBytes(String done, String total) {
    return '$done จาก $total';
  }

  @override
  String get wsMoveProgressLeave =>
      'ปิดแอปได้เลย การย้ายจะทำต่อในเบื้องหลัง และคุณจะได้รับการแจ้งเตือนเมื่อเสร็จ';

  @override
  String get wsMoveFailedTitle => 'การย้ายหยุดลงแล้ว';

  @override
  String get wsMoveFailedBody =>
      'ไม่มีอะไรเปลี่ยนแปลงที่นี่ พื้นที่ทำงานนี้ยังคงใช้งานได้ตามปกติ';

  @override
  String get wsMoveTryAgain => 'ลองอีกครั้ง';

  @override
  String get wsMoveNewCodeNeeded =>
      'หากต้องการลองอีกครั้ง ให้รับรหัสการย้ายใหม่';

  @override
  String get wsMoveDoneTitle => 'ย้ายแล้ว';

  @override
  String wsMoveDoneBody(String server) {
    return 'ทุกอย่างมาถึงที่ $server แล้ว';
  }

  @override
  String get wsMoveDoneNeeds => 'มีบางอย่างที่รอให้คุณทำต่อที่นั่น:';

  @override
  String get wsMoveOpenThere => 'เปิดที่นั่น';

  @override
  String wsMoveAfterReconnect(String name) {
    return 'เข้าสู่ระบบ $name อีกครั้ง';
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
      other: 'ส่งคำเชิญทางอีเมลให้ $nString คนแล้ว',
    );
    return '$_temp0';
  }

  @override
  String wsMoveAfterChatApp(String name) {
    return 'เชื่อมต่อ $name ใหม่';
  }

  @override
  String wsMoveAfterWebhook(String name) {
    return 'แจ้งที่อยู่ webhook ใหม่ให้ผู้ส่งของ $name';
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
      other: '$nString วัน',
    );
    return 'หากยังมีเว็บฮุกส่งมาที่นี่ ระบบจะส่งต่อให้อีก $_temp0';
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
      other: 'บอต $nString ตัว',
    );
    return 'ตรวจสอบการอนุมัติของ $_temp0';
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
      other: 'บอต $nString ตัว',
    );
    return 'เชื่อมต่อโมเดล Casama Cloud ในการตั้งค่า หรือเลือกโมเดลอื่นสำหรับ $_temp0';
  }

  @override
  String get wsMoveAfterKeys => 'เพิ่มคีย์โมเดลของคุณที่นั่น';

  @override
  String wsMoveAfterRenamed(int n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nString รายการ',
    );
    return 'เติม “(moved)” ท้ายชื่อ $_temp0 แล้ว';
  }

  @override
  String get wsMoveAfterReindex => 'การค้นหาความจำจะอัปเดตตามทันในไม่กี่นาที';

  @override
  String get wsMoveAfterNothing => 'ไม่มีอะไรต้องทำเพิ่มแล้ว';

  @override
  String get wsMoveSubTitle => 'การสมัครสมาชิกของคุณ';

  @override
  String get wsMoveSubToCloud =>
      'บอตบน Casama Cloud จะรันด้วยแพ็กเกจ Cloud ของคุณ หากคุณจ่ายเงินซื้อสิทธิ์การใช้งานรุ่นธุรกิจไว้สำหรับเซิร์ฟเวอร์นี้ ให้ยกเลิกเมื่อไม่ต้องการใช้แล้ว';

  @override
  String get wsMoveSubFromCloud =>
      'แพ็กเกจ Casama Cloud ของคุณจะยังต่ออายุต่อไป ยกเลิกได้เมื่อย้ายมาอยู่บนเซิร์ฟเวอร์ของตัวเองเรียบร้อยแล้ว';

  @override
  String get wsMoveSubManage => 'จัดการแพ็กเกจ';

  @override
  String get wsMovedTitle => 'พื้นที่ทำงานนี้ย้ายไปแล้ว';

  @override
  String get wsMovedBodyCloud =>
      'ตอนนี้อยู่บน Casama Cloud แล้ว เข้าสู่ระบบที่นั่นเพื่อใช้งานต่อ สำเนานี้เปิดอ่านได้อย่างเดียว';

  @override
  String wsMovedBodyServer(String host) {
    return 'ตอนนี้อยู่บน $host แล้ว เข้าสู่ระบบที่นั่นเพื่อใช้งานต่อ สำเนานี้เปิดอ่านได้อย่างเดียว';
  }

  @override
  String get wsMovedSignInCloud => 'เข้าสู่ระบบ Casama Cloud';

  @override
  String wsMovedOpenServer(String host) {
    return 'เปิด $host';
  }

  @override
  String get wsMovedViewOld => 'ดูสำเนาเดิม';

  @override
  String get languageDevice => 'ภาษาของอุปกรณ์';

  @override
  String get shortcutQuickAsk => 'ถามด่วน';

  @override
  String shortcutAskBot(String name) {
    return 'ถาม $name';
  }

  @override
  String shortcutRunRoutine(String name) {
    return 'รัน $name';
  }

  @override
  String get settingsWordsWorkspace =>
      'พื้นที่ทำงาน สลับ เปลี่ยน ทีม องค์กร บทบาท workspace switch change team org role';

  @override
  String get settingsWordsAboutYou =>
      'โปรไฟล์ ชื่อ รูป รูปภาพ อวาตาร์ สรรพนาม เกี่ยวกับฉัน สไตล์การตอบ ข้อเท็จจริง ความจำ profile name photo picture avatar about me memory';

  @override
  String get settingsWordsPeople =>
      'สมาชิก เชิญ ทีม ผู้ใช้ ผู้ดูแล บทบาท ลิงก์เชิญ รหัส สมัครใช้งาน เข้าร่วม ลบ members invite team users admins roles link code join remove';

  @override
  String get settingsWordsWorkspaceSettings =>
      'พื้นที่ทำงาน ชื่อ ไอคอน โลโก้ เข้ารหัส ความจำ จ่ายเงิน การ์ด บัตร ตัวจัดการรหัสผ่าน บอต ส่วนขยาย chrome แกลเลอรี สิทธิ์เข้าถึงเต็มรูปแบบ สิทธิ์ การอนุมัติ ถาม ข้าม workspace encryption memory stripe gallery full access permissions approvals';

  @override
  String get settingsWordsSettingsDomains =>
      'โดเมน เว็บไซต์ กำหนดเอง dns ซื้อ เชื่อมต่อ เว็บ domain website custom dns buy connect sites';

  @override
  String get settingsWordsUsage =>
      'ต้นทุน ค่าใช้จ่าย ใช้จ่าย เงิน เครดิต โทเค็น ขีดจำกัด cost spend money credits tokens limits';

  @override
  String get settingsWordsBilling =>
      'แพ็กเกจ สมัครสมาชิก อัปเกรด pro plus max ชำระเงิน ใบแจ้งหนี้ บัตร ราคา plan subscription upgrade payment invoice card pricing';

  @override
  String get settingsWordsInviteFriends =>
      'แนะนำเพื่อน เครดิต รางวัล แชร์ referral credit reward share';

  @override
  String get settingsWordsAdminConsole =>
      'คอนโซลผู้ดูแล ผู้ดูแลระบบ admin console';

  @override
  String get settingsWordsAppearance =>
      'ธีม โหมดมืด โหมดสว่าง กลางคืน สี ฟอนต์ ขนาดตัวอักษร พื้นหลัง วอลเปเปอร์ ลักษณะ สไตล์ เอฟเฟกต์ ภาพเคลื่อนไหว การสั่น แทร็กแพด theme dark light colors fonts background wallpaper style trackpad';

  @override
  String get settingsWordsQuietHours =>
      'ห้ามรบกวน นอนหลับ ปิดเสียง เงียบ การแจ้งเตือน ตารางเวลา do not disturb dnd sleep mute silence notifications schedule';

  @override
  String get settingsWordsPushPrefsTitle =>
      'แจ้งเตือน พุช การแจ้งเตือน คำตอบ เสียง notifications push alerts replies sounds';

  @override
  String get settingsWordsCallFullScreenTitle =>
      'โทร สาย โทรศัพท์ ดัง หน้าจอล็อก เต็มจอ สายเข้า รับสาย calls phone ring lock screen full screen incoming answer';

  @override
  String get settingsWordsEmailTips =>
      'อีเมล จดหมายข่าว เคล็ดลับ ข่าว ยกเลิกการรับ email newsletter tips news unsubscribe';

  @override
  String get settingsWordsGalleryDigestEmails =>
      'อีเมล แกลเลอรี สรุป รายเดือน แนะนำ email gallery digest monthly picks';

  @override
  String get settingsWordsNewsletterTitle =>
      'อีเมล จดหมายข่าว รายเดือน ข่าวสาร อัปเดต สมัครสมาชิก ยกเลิก email newsletter monthly news updates subscribe unsubscribe';

  @override
  String get settingsWordsWakeWord =>
      'เสียง แฮนด์ฟรี ไมโครโฟน ไมค์ ฟัง voice hey hands free microphone mic listen';

  @override
  String get settingsWordsShowBotSteps =>
      'ขั้นตอน เครื่องมือ รายละเอียด ความคืบหน้า steps tools details progress';

  @override
  String get settingsWordsShowReplyUsage =>
      'ต้นทุน โทเค็น ราคา การใช้งาน ต่อคำตอบ cost tokens price usage per reply';

  @override
  String get settingsWordsCheckForUpdates =>
      'อัปเดต เวอร์ชัน อัปเกรด ดาวน์โหลด อัตโนมัติ update updates version upgrade download automatic';

  @override
  String get settingsWordsOpenAtLogin =>
      'เปิดเครื่อง เริ่มต้น เข้าสู่ระบบ เปิดอัตโนมัติ startup launch login boot start automatically';

  @override
  String get settingsWordsIslandStartElsewhere =>
      'กิจกรรมสด หน้าจอล็อก อุปกรณ์อื่น live activity dynamic island lock screen other devices';

  @override
  String get settingsWordsShowBotsInNotch =>
      'รอยบาก แถบเมนู notch menu bar dynamic island';

  @override
  String get settingsWordsNotchOnHover => 'รอยบาก ชี้ เมาส์ notch hover mouse';

  @override
  String get settingsWordsLanguage =>
      'ภาษา ท้องถิ่น ไทย อังกฤษ คำแปล language locale english thai translation';

  @override
  String get settingsWordsIntegrations =>
      'แอป เชื่อมต่อ การเชื่อมต่อ gmail google slack ปฏิทิน ปลั๊กอิน เครื่องมือ mcp apps connect connections calendar plugins tools';

  @override
  String get settingsWordsSkills =>
      'สกิล แค็ตตาล็อก ความสามารถ คำสั่ง skills catalog abilities instructions';

  @override
  String get settingsWordsCasamaLink =>
      'เข้าถึงระยะไกล ที่อยู่ โฮสต์เอง โทรศัพท์ remote access address tunnel self host phone';

  @override
  String get settingsWordsServiceKeys =>
      'คีย์ api ค้นหา แผนที่ ข้อมูล api keys search maps data';

  @override
  String get settingsWordsModelsTitle =>
      'คีย์ api openai anthropic openrouter gemini โมเดล ผู้ให้บริการ ollama โมเดลในเครื่อง api keys models providers local';

  @override
  String get settingsWordsModelKeys =>
      'คีย์ api openai anthropic openrouter gemini โมเดล ผู้ให้บริการ ollama โมเดลในเครื่อง api keys models providers local';

  @override
  String get settingsWordsAccount =>
      'อีเมล เปลี่ยนอีเมล รหัสผ่าน ออกจากระบบทุกที่ เข้าสู่ระบบ email change password sign out everywhere login';

  @override
  String get settingsWordsTwoStepSignIn =>
      'ยืนยันสองขั้นตอน รหัสความปลอดภัย 2fa mfa two factor authenticator totp otp security code';

  @override
  String get settingsWordsPairDevice =>
      'คิวอาร์โค้ด สแกน เข้าสู่ระบบ จับคู่ โทรศัพท์ อุปกรณ์อื่น qr code scan sign in pair phone another device';

  @override
  String get settingsWordsOtherDevices =>
      'ดาวน์โหลด แอป อุปกรณ์ นาฬิกา เดสก์ท็อป ส่วนขยาย เว็บ คู่หู download apps devices watch desktop extension web companion';

  @override
  String get settingsWordsPasskeys =>
      'พาสคีย์ สแกนใบหน้า ลายนิ้วมือ ไบโอเมตริก passkey face id touch id fingerprint biometric';

  @override
  String get settingsWordsWidgetsTitle =>
      'วิดเจ็ต หน้าจอโฮม หน้าจอล็อก ตัวควบคุม ปักหมุด ทางลัด widgets home screen lock screen controls control center glance pin shortcut';

  @override
  String get settingsWordsCardsSettingsTitle =>
      'การ์ด สภาพอากาศ หน่วย เซลเซียส ฟาเรนไฮต์ เมืองหลัก ตำแหน่ง สกุลเงิน หุ้น แดง เขียว แหล่งข้อมูล cards weather units celsius fahrenheit home city location currency stocks data sources';

  @override
  String get settingsWordsAppLock =>
      'ล็อกแอป รหัส pin รหัสผ่าน สแกนหน้า ลายนิ้วมือ จับภาพหน้าจอ ความเป็นส่วนตัว หน้าจอล็อก app lock passcode face id touch id fingerprint biometric windows hello screenshots privacy';

  @override
  String get settingsWordsPrivacy =>
      'ข้อมูล ส่งออก ดาวน์โหลด ลบบัญชี วิเคราะห์ ติดตาม ประวัติ บล็อก data export download delete account analytics tracking history retention blocked';

  @override
  String get settingsWordsSecrets =>
      'ความลับ รหัสผ่าน ข้อมูลเข้าสู่ระบบ ตู้นิรภัย ตัวแปรสภาพแวดล้อม secrets passwords credentials vault environment variables';

  @override
  String get settingsWordsComputers =>
      'คอมพิวเตอร์ เครื่อง docker sandbox เดสก์ท็อป computers machines desktop';

  @override
  String get settingsWordsDeviceConnections =>
      'อุปกรณ์ ตำแหน่งที่ตั้ง สุขภาพ สถานที่ โฟลเดอร์ แอป เบราว์เซอร์ ส่วนขยาย chrome โทรศัพท์ สิทธิ์ devices location health places folders watched apps browsers extension phone permissions';

  @override
  String get settingsWordsUseThisComputer =>
      'คอมพิวเตอร์เครื่องนี้ mac ไฟล์ในเครื่อง คอมพิวเตอร์ของคุณเอง companion this computer local files';

  @override
  String get settingsWordsHelpAndSupport =>
      'ช่วยเหลือ สนับสนุน ติดต่อ ทิกเก็ต รายงานบั๊ก ความคิดเห็น เอกสาร ชุมชน github ติดดาว โอเพนซอร์ส discord ไอเดีย สถานะ help support contact ticket bug report feedback docs community star open source ideas board status';

  @override
  String get settingsWordsSignOut => 'ออกจากระบบ log out logout sign out';

  @override
  String get notifDoIt => 'ทำเลย';

  @override
  String get notifNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get notifAllow => 'อนุญาต';

  @override
  String get notifDeny => 'ปฏิเสธ';

  @override
  String get notifApprove => 'อนุมัติ';

  @override
  String get notifReview => 'ตรวจดู';

  @override
  String get notifReply => 'ตอบ';

  @override
  String get notifSend => 'ส่ง';

  @override
  String get notifReplyPlaceholder => 'ตอบกลับ…';

  @override
  String get notifChannelReplies => 'คำตอบ';

  @override
  String get notifChannelRepliesDescription => 'เมื่อบอตตอบสิ่งที่คุณถามไว้';

  @override
  String get notifChannelNeedsYou => 'รอคุณ';

  @override
  String get notifChannelNeedsYouDescription =>
      'การอนุมัติ รหัสผ่าน และการเข้าควบคุมที่บอตกำลังรอคุณอยู่';

  @override
  String get notifChannelRoutines => 'กิจวัตรและข้อมูลสรุป';

  @override
  String get notifChannelRoutinesDescription =>
      'ผลลัพธ์ของกิจวัตรและสรุปช่วงเช้า';

  @override
  String get notifChannelSuggestions => 'คำแนะนำ';

  @override
  String get notifChannelSuggestionsDescription => 'สิ่งที่บอตเสนอทำให้คุณ';

  @override
  String get notifChannelAccount => 'บัญชี';

  @override
  String get notifChannelAccountDescription =>
      'เครดิต โปรเจกต์ และเซิร์ฟเวอร์ของคุณ';

  @override
  String get notifCallChannel => 'การโทร';

  @override
  String get notifCallLive => 'กำลังโทรอยู่';

  @override
  String get notifCallMuted => 'ปิดไมค์อยู่';

  @override
  String get notifCallReconnecting => 'กำลังเชื่อมต่อใหม่';

  @override
  String get notifCallMute => 'ปิดไมค์';

  @override
  String get notifCallUnmute => 'เปิดไมค์';

  @override
  String get notifCallEnd => 'วางสาย';

  @override
  String get notifFromYourWatch => 'จากนาฬิกาของคุณ';

  @override
  String get notifLiveOpen => 'เปิด';

  @override
  String get notifLiveStop => 'หยุด';

  @override
  String get notifLiveReview => 'ตรวจดู';

  @override
  String get notifLiveAllow => 'อนุญาต';

  @override
  String get notifLiveDeny => 'ปฏิเสธ';

  @override
  String get notifLiveNeedsOk => 'รอคุณยืนยัน';

  @override
  String get notifLiveNeedsYou => 'รอคุณ';

  @override
  String get notifLiveWorking => 'กำลังทำงาน';

  @override
  String get notifLiveTakeOver => 'ให้คุณเข้าควบคุม';

  @override
  String get notifLiveFinished => 'เสร็จแล้ว';

  @override
  String get notifLiveProblem => 'หยุดเพราะมีปัญหา';

  @override
  String get notifLiveBotWorking => 'บอตกำลังทำงาน';

  @override
  String get notifLiveBotsAtWork => 'บอตที่กำลังทำงาน';

  @override
  String get notifLiveStepOne => '1 ขั้นตอน';

  @override
  String notifLiveSteps(int count) {
    return '$count ขั้นตอน';
  }

  @override
  String get notifAlarmTitle => 'นาฬิกาปลุก Casama';

  @override
  String get notifAlarmStop => 'หยุด';

  @override
  String get widgetIosNeedsYouDescription =>
      'ดูว่าบอตตัวไหนกำลังรอคุณอยู่ และตอบรายการง่าย ๆ ได้เลย';

  @override
  String get widgetIosBotDescription =>
      'ติดตามว่าบอตตัวหนึ่งของคุณกำลังทำอะไรอยู่';

  @override
  String get widgetIosAskDescription =>
      'ถามบอตหรือเริ่มการโทรได้ในแตะเดียว พร้อมไอเดียให้ลอง';

  @override
  String get widgetIosRoutinesDescription =>
      'ดูกิจวัตรถัดไป และกดรันเลยได้ทันที';

  @override
  String get widgetIosTodayDescription =>
      'รวมวันของคุณไว้ในที่เดียว: สิ่งที่รอคุณ กิจวัตรถัดไป และเครดิตของคุณ';

  @override
  String get widgetIosBriefDescription =>
      'อ่านสิ่งที่บอตสรุปให้คุณเมื่อเช้านี้';

  @override
  String get widgetIosLibraryDescription => 'เปิดสิ่งที่บอตสร้างขึ้นล่าสุด';

  @override
  String get widgetIosTasksDescription =>
      'ดูสถานะบอร์ดงานล่าสุด โดยแสดงสิ่งที่รอคุณก่อน';

  @override
  String get widgetIosCreditsDescription => 'ตรวจดูว่าคุณใช้เครดิตไปเท่าไรแล้ว';

  @override
  String get widgetIosInlineDescription =>
      'ดูสิ่งสำคัญที่สุดเพียงอย่างเดียวเหนือเวลา';

  @override
  String get widgetIosCanvasDescription =>
      'แสดงสิ่งที่บอตนำมาวางที่นี่ เช่น ข้อคิด ตัวนับถอยหลัง สถิติต่อเนื่อง รายการ หรือรูปภาพ';

  @override
  String get widgetMacNeedsYouDescription => 'ดูว่าบอตตัวไหนกำลังรอคุณอยู่';

  @override
  String get widgetMacRoutinesDescription => 'ดูกิจวัตรถัดไป';

  @override
  String get widgetAskCasama => 'ถาม Casama';

  @override
  String get widgetControlAskDescription => 'เปิดถามด่วนพร้อมแป้นพิมพ์';

  @override
  String get widgetTalkToBot => 'คุยกับบอต';

  @override
  String widgetTalkToName(String name) {
    return 'คุยกับ $name';
  }

  @override
  String get widgetControlTalkDescription =>
      'เริ่มการโทรด้วยเสียงกับบอตที่คุณเลือก';

  @override
  String get widgetRunRoutine => 'รันกิจวัตร';

  @override
  String get widgetControlRunDescription =>
      'รันกิจวัตรที่คุณเลือก โดยไม่ต้องเปิด Casama';

  @override
  String widgetFallbackAskBot(String bot) {
    return 'ถาม $bot ได้ทุกเรื่อง';
  }

  @override
  String get widgetFallbackBrief => 'สรุปช่วงเช้า';

  @override
  String widgetFallbackFinished(String bot, String title) {
    return '$bot ทำ $title เสร็จแล้ว';
  }

  @override
  String widgetFallbackAsOf(String time) {
    return 'ข้อมูลเมื่อ $time';
  }

  @override
  String get widgetFallbackNothingNext => 'ไม่มีรายการถัดไป';

  @override
  String widgetFallbackWantsTakeOver(String bot) {
    return '$bot ให้คุณเข้าควบคุม';
  }

  @override
  String get widgetFallbackDay => 'วัน';

  @override
  String get widgetFallbackDays => 'วัน';

  @override
  String get widgetSampleVerse => 'จงนิ่งเสีย และรู้เถิดว่า เราคือพระเจ้า';

  @override
  String get widgetSampleVerseRef => 'สดด. 46:10';

  @override
  String get widgetSampleVerseShort =>
      'จงนิ่งเสีย และรู้เถิดว่า เราคือพระเจ้า · สดด. 46:10';

  @override
  String get widgetSampleVerseTiny => 'จงนิ่งเสีย และรู้เถิดว่า…';

  @override
  String get widgetSampleCanvasName => 'ข้อคิดประจำวัน';

  @override
  String get widgetSampleNeedFlights => 'ค้นหาเที่ยวบินไปลิสบอน';

  @override
  String get widgetSampleNeedDentist => 'เลื่อนนัดหมอฟันไปวันศุกร์ไหม';

  @override
  String get widgetSampleBotText =>
      'มีอีเมลรอตอบ 3 ฉบับ และใบแจ้งหนี้ของ Acme เกินกำหนดมา 2 วันแล้ว';

  @override
  String get widgetSampleStep => 'กำลังอ่านกล่องข้อความของคุณ';

  @override
  String get widgetSampleRoutineInbox => 'จัดระเบียบกล่องข้อความ';

  @override
  String get widgetSampleRoutineBrief => 'สรุปช่วงเช้า';

  @override
  String get widgetSampleRoutineWeekly => 'รายงานประจำสัปดาห์';

  @override
  String get widgetSampleWeekdays => 'วันธรรมดา';

  @override
  String get widgetSampleEveryDay => 'ทุกวัน';

  @override
  String get widgetSampleFridays => 'วันศุกร์ เวลา 16:00 น.';

  @override
  String get widgetSampleBrief =>
      'มีอีเมลรอตอบ 3 ฉบับ และใบแจ้งหนี้ของ Acme เกินกำหนดมา 2 วันแล้ว ฝนจะตกตั้งแต่ 15:00 น. ออกเร็วหน่อยสำหรับรับของตอน 16:30 น. นัดแรกของคุณคือ 10:00 น. กับ Dana';

  @override
  String get widgetSamplePricing => 'หน้าเว็บราคาไตรมาส 4';

  @override
  String get widgetSampleLogoIdeas => 'ไอเดียโลโก้';

  @override
  String get widgetSampleTripPlan => 'แผนการเดินทาง';

  @override
  String get widgetSampleLaunchPost => 'ร่างโพสต์เปิดตัว';

  @override
  String get widgetSampleStarterInbox => 'สรุปกล่องข้อความให้หน่อย';

  @override
  String get widgetSampleStarterFriday => 'วางแผนวันศุกร์ให้หน่อย';

  @override
  String get widgetSampleWorking => 'กำลังทำงาน · 2:14';

  @override
  String get widgetSampleCreditsLeft => 'เหลือ US\$5.70';

  @override
  String get widgetSampleSpentToday => 'วันนี้ US\$0.80';

  @override
  String get widgetSampleMorning =>
      'สวัสดีตอนเช้า วันนี้มีประชุม 2 นัด นัดแรก 10:00 น. กับทีมออกแบบ หลังบ่ายสามอาจมีฝนตก อย่าลืมพกเสื้อคลุม เที่ยวบินไปลิสบอนของคุณยืนยันแล้วสำหรับวันศุกร์';

  @override
  String get widgetSampleLisbonPlan => 'แผนเที่ยวลิสบอน';

  @override
  String get widgetSampleAgo => 'Milo · 2 ชม. ที่แล้ว';

  @override
  String get widgetSampleLaunchEmail => 'ร่างอีเมลเปิดตัว';

  @override
  String get widgetSampleInReviewBy => 'รอตรวจ · Ada';

  @override
  String get widgetSampleNeedAndroid =>
      'Milo ต้องการค้นหาราคาตั๋วเครื่องบินไปลิสบอน';

  @override
  String get widgetSampleUpNextAt => 'ถัดไป · 9:00 น.';

  @override
  String get widgetSampleInMinutes => 'Ada · อีก 18 นาที';

  @override
  String get widgetSampleDate => 'วันพุธที่ 18 พฤศจิกายน';

  @override
  String get widgetSampleNeedsCount => 'รอคุณ · 1';

  @override
  String get widgetSampleSearchFlights => 'ค้นหาราคาตั๋วเครื่องบินไปลิสบอน';

  @override
  String get widgetSampleAskAda => 'ถาม Ada';

  @override
  String get widgetSampleAskMilo => 'ถาม Milo';

  @override
  String get widgetSamplePlanDay => '☀️ วางแผนวันนี้ให้หน่อย';

  @override
  String get widgetSampleWhatsNew => '✉️ มีอะไรใหม่ในกล่องข้อความบ้าง';

  @override
  String get widgetAndroidBotDescription =>
      'ติดตามว่าบอตกำลังทำอะไรอยู่ในตอนนี้';

  @override
  String get widgetAndroidTodayDescription =>
      'รวมทั้งวันของคุณกับบอตไว้ในที่เดียว';

  @override
  String get widgetAndroidBriefDescription =>
      'อ่านสรุปช่วงเช้าของคุณได้อย่างรวดเร็ว';

  @override
  String get widgetAndroidLibraryDescription =>
      'เปิดดูสิ่งที่บอตสร้างขึ้นล่าสุด';

  @override
  String get widgetAndroidTasksDescription =>
      'ติดตามความคืบหน้าบนบอร์ดงานของคุณ';

  @override
  String get widgetAndroidCreditsDescription =>
      'ตรวจดูว่าคุณใช้งานไปเท่าไรแล้ว';

  @override
  String get widgetAndroidCanvasDescription =>
      'แสดงสิ่งที่บอตนำมาวางไว้ ตั้งแต่ข้อคิดประจำวันจนถึงตัวนับถอยหลัง';

  @override
  String get widgetConfigBotTitle => 'เลือกบอต';

  @override
  String get widgetConfigRoutinesTitle => 'เลือกกิจวัตร';

  @override
  String get widgetConfigRoutinesHint =>
      'เลือกได้สูงสุด 4 กิจวัตร สำหรับรายการที่คุณกดเริ่มเอง';

  @override
  String get widgetConfigAutomatic => 'อัตโนมัติ';

  @override
  String get widgetConfigAutomaticHint => 'รอบถัดไปของบอตทั้งหมดของคุณ';

  @override
  String get widgetConfigDone => 'เสร็จสิ้น';

  @override
  String get widgetConfigSignedOutTitle => 'ยังไม่มีรายการให้เลือก';

  @override
  String get widgetConfigSignedOut =>
      'เปิด Casama แล้วเข้าสู่ระบบ จากนั้นค่อยเลือกที่นี่';

  @override
  String get widgetConfigCanvasTitle => 'เลือก Canvas';

  @override
  String get widgetConfigCanvasAutomaticHint => 'รายการที่บอตตั้งค่าไว้ล่าสุด';

  @override
  String get widgetConfigCanvasNone =>
      'ยังไม่มี Canvas บอกให้บอตนำอะไรมาวางที่นี่ได้เลย';

  @override
  String get iosUsageTracking =>
      'หากคุณอนุญาต Casama จะแจ้ง Meta เมื่อคุณติดตั้ง สมัครใช้งาน หรือสมัครสมาชิกหลังจากเห็นโฆษณา Casama บน Facebook หรือ Instagram เพื่อใช้วัดผลว่าโฆษณาใดได้ผล Casama จะไม่แสดงโฆษณาและไม่แชร์แชทหรือไฟล์ของคุณเลย';

  @override
  String get iosUsageContacts =>
      'บอตของคุณจะค้นหาข้อมูลคนที่คุณรู้จักได้เฉพาะเมื่อคุณเปิด รายชื่อ ใน การเชื่อมต่ออุปกรณ์ เท่านั้น';

  @override
  String get iosUsagePhotoLibrary =>
      'Casama จะเปิดคลังรูปภาพของคุณเมื่อคุณเลือกรูปเพื่อส่งให้บอตหรือตั้งเป็นรูปโปรไฟล์';

  @override
  String get iosUsageLocationAlways =>
      'แจ้งให้บอตรู้เมื่อคุณมาถึงหรือออกจากสถานที่ที่คุณตั้งชื่อไว้ แม้ในขณะที่ปิด Casama อยู่ โดยแชร์เฉพาะชื่อสถานที่และเวลาเท่านั้น ไม่เคยแชร์เส้นทางของคุณ';

  @override
  String get iosUsageLocationWhenInUse =>
      'บันทึกสถานที่ที่คุณตั้งชื่อไว้ เช่น บ้าน หรือ ที่ทำงาน และให้บอตเตือนเมื่อถึงเวลาออกเดินทางไปนัดถัดไป โดยจะใช้เฉพาะเมื่อคุณเปิด สถานที่ ใน การเชื่อมต่ออุปกรณ์ เท่านั้น';

  @override
  String get iosUsageCamera =>
      'Casama จะใช้กล้องเมื่อคุณถ่ายรูปเพื่อส่งให้บอตหรือตั้งเป็นรูปโปรไฟล์';

  @override
  String get iosUsageCalendars =>
      'บอตของคุณจะตอบคำถามเกี่ยวกับตารางนัดและเพิ่มกิจกรรมได้เฉพาะเมื่อคุณเปิด ปฏิทิน ใน การเชื่อมต่ออุปกรณ์ เท่านั้น';

  @override
  String get iosUsageSpeech =>
      'เมื่อติดต่อบริการพิมพ์ด้วยเสียงของ Casama ไม่ได้ ระบบรู้จำเสียงพูดของอุปกรณ์จะแปลงคำพูดของคุณเป็นข้อความแทน';

  @override
  String get iosUsageAlarmKit =>
      'บอตของคุณจะตั้งนาฬิกาปลุกและตัวจับเวลาที่ดังทะลุโหมดเงียบได้เฉพาะเมื่อคุณอนุญาต นาฬิกาปลุก ใน การเชื่อมต่ออุปกรณ์ เท่านั้น';

  @override
  String get iosUsageHomeKit =>
      'บอตของคุณตรวจเช็กและควบคุมบ้าน HomeKit ได้เมื่อคุณอนุญาต บ้าน ใน การเชื่อมต่ออุปกรณ์ โดยการเปลี่ยนแปลงทุกครั้งจะขอการอนุมัติจากคุณก่อนเสมอ';

  @override
  String get iosUsageMicrophone =>
      'Casama ใช้ไมโครโฟนสำหรับการพิมพ์ด้วยเสียงและการโทรแบบสดกับบอตของคุณ เฉพาะเมื่อคุณตกลง เสียงของคุณจะถูกส่งไปยังผู้ให้บริการ AI เพื่อตอบกลับ: Google Gemini สำหรับการโทร และ OpenAI สำหรับแปลงเสียงพูดเป็นข้อความ';

  @override
  String get iosUsageHealthUpdate =>
      'Casama อ่านข้อมูลจากแอปสุขภาพของ Apple เท่านั้น และไม่เคยเขียนข้อมูลกลับเข้าไป';

  @override
  String get iosUsageFaceId =>
      'Casama ใช้ Face ID เพื่อปลดล็อกแอปเมื่อคุณเปิดล็อกแอป และเพื่อยืนยันการทำรายการที่มีความเสี่ยง';

  @override
  String get iosUsageHealthShare =>
      'บอตของคุณจะเห็นสรุปรายวันของการนอนหลับ กิจกรรม การออกกำลังกาย และหัวใจจากแอปสุขภาพของ Apple ได้เฉพาะเมื่อคุณเปิด แอปสุขภาพ ใน การเชื่อมต่ออุปกรณ์ เท่านั้น Casama ไม่เคยเขียนข้อมูลลงแอปสุขภาพและไม่เคยนำไปใช้กับการโฆษณา';

  @override
  String get iosUsageWatchMicrophone =>
      'Casama จะบันทึกเสียงของคุณเมื่อคุณถามอะไรบอต แล้วส่งไปยังเซิร์ฟเวอร์ Casama ของคุณ เพื่อให้ผู้ให้บริการ AI (OpenAI บน Casama Cloud) แปลงเป็นข้อความให้บอต';

  @override
  String get macUsageContacts =>
      'บอตของคุณจะค้นหาข้อมูลคนที่คุณรู้จักได้เฉพาะเมื่อคุณเปิด รายชื่อ ใน การเชื่อมต่ออุปกรณ์ เท่านั้น';

  @override
  String get macUsageSpeech =>
      'เมื่อติดต่อบริการพิมพ์ด้วยเสียงของ Casama ไม่ได้ ระบบรู้จำเสียงพูดของอุปกรณ์จะแปลงคำพูดของคุณเป็นข้อความแทน';

  @override
  String get macUsageMicrophone =>
      'Casama ใช้ไมโครโฟนสำหรับการพิมพ์ด้วยเสียงและการโทรแบบสดกับบอตของคุณ เฉพาะเมื่อคุณตกลง เสียงของคุณจะถูกส่งไปยังผู้ให้บริการ AI เพื่อตอบกลับ: Google Gemini สำหรับการโทร และ OpenAI สำหรับแปลงเสียงพูดเป็นข้อความ';

  @override
  String get macUsageAppleEvents =>
      'ถามด่วนจะอ่านชื่อหน้าต่างด้านหน้าสุดและแท็บปัจจุบันในเบราว์เซอร์ของคุณเฉพาะเมื่อคุณกดปุ่มลัดเท่านั้น';

  @override
  String get nativeNameFileProvider => 'คอมพิวเตอร์ Casama';

  @override
  String get nativeNameNotifications => 'การแจ้งเตือน Casama';

  @override
  String get nativeNameSafari => 'Casama สำหรับ Safari';

  @override
  String get nativeNameAskCasama => 'ถาม Casama';

  @override
  String get nativeComputer => 'คอมพิวเตอร์';

  @override
  String get nativeSafariSignInIos =>
      'เปิด Casama บนอุปกรณ์นี้ -> การตั้งค่า -> ลงชื่อเข้าใช้บนอุปกรณ์อื่น หรือวางลิงก์เข้าสู่ระบบด้านล่าง';

  @override
  String get nativeSafariSignInMac =>
      'เปิด Casama บน Mac เครื่องนี้ -> การตั้งค่า -> ลงชื่อเข้าใช้บนอุปกรณ์อื่น หรือวางลิงก์เข้าสู่ระบบด้านล่าง';

  @override
  String get linuxDesktopComment =>
      'บอตที่ช่วยทำงานให้คุณ บนทุกหน้าจอที่คุณใช้';

  @override
  String get linuxDesktopKeywords =>
      'AI;ผู้ช่วย;เอเจนต์;บอต;แชท;assistant;agent;bot;chat;';

  @override
  String macMenuAbout(String appName) {
    return 'เกี่ยวกับ $appName';
  }

  @override
  String get macMenuPreferences => 'การตั้งค่า…';

  @override
  String get macMenuServices => 'บริการ';

  @override
  String macMenuHide(String appName) {
    return 'ซ่อน $appName';
  }

  @override
  String get macMenuHideOthers => 'ซ่อนอื่น ๆ';

  @override
  String get macMenuShowAll => 'แสดงทั้งหมด';

  @override
  String macMenuQuit(String appName) {
    return 'ออกจาก $appName';
  }

  @override
  String get macMenuEdit => 'แก้ไข';

  @override
  String get macMenuUndo => 'เลิกทำ';

  @override
  String get macMenuRedo => 'ทำซ้ำ';

  @override
  String get macMenuCut => 'ตัด';

  @override
  String get macMenuCopy => 'คัดลอก';

  @override
  String get macMenuPaste => 'วาง';

  @override
  String get macMenuPasteAndMatchStyle => 'วางและปรับรูปแบบให้ตรงกัน';

  @override
  String get macMenuDelete => 'ลบ';

  @override
  String get macMenuSelectAll => 'เลือกทั้งหมด';

  @override
  String get macMenuFind => 'ค้นหา';

  @override
  String get macMenuFindEllipsis => 'ค้นหา…';

  @override
  String get macMenuFindAndReplace => 'ค้นหาและแทนที่…';

  @override
  String get macMenuFindNext => 'ค้นหาถัดไป';

  @override
  String get macMenuFindPrevious => 'ค้นหาก่อนหน้า';

  @override
  String get macMenuUseSelectionForFind => 'ใช้ที่เลือกเพื่อค้นหา';

  @override
  String get macMenuJumpToSelection => 'ข้ามไปยังส่วนที่เลือก';

  @override
  String get macMenuSpellingAndGrammar => 'การสะกดและไวยากรณ์';

  @override
  String get macMenuSpelling => 'การสะกด';

  @override
  String get macMenuShowSpelling => 'แสดงการสะกดและไวยากรณ์';

  @override
  String get macMenuCheckDocumentNow => 'ตรวจเอกสารตอนนี้';

  @override
  String get macMenuCheckSpellingWhileTyping => 'ตรวจการสะกดขณะพิมพ์';

  @override
  String get macMenuCheckGrammar => 'ตรวจไวยากรณ์พร้อมการสะกด';

  @override
  String get macMenuCorrectSpelling => 'แก้ไขการสะกดโดยอัตโนมัติ';

  @override
  String get macMenuSubstitutions => 'การแทนที่';

  @override
  String get macMenuShowSubstitutions => 'แสดงการแทนที่';

  @override
  String get macMenuSmartCopyPaste => 'คัดลอก/วางอัจฉริยะ';

  @override
  String get macMenuSmartQuotes => 'เครื่องหมายอัญประกาศอัจฉริยะ';

  @override
  String get macMenuSmartDashes => 'ยัติภังค์อัจฉริยะ';

  @override
  String get macMenuSmartLinks => 'ลิงก์อัจฉริยะ';

  @override
  String get macMenuDataDetectors => 'ตัวตรวจจับข้อมูล';

  @override
  String get macMenuTextReplacement => 'การแทนที่ข้อความ';

  @override
  String get macMenuTransformations => 'การแปลง';

  @override
  String get macMenuMakeUpperCase => 'เปลี่ยนเป็นตัวพิมพ์ใหญ่';

  @override
  String get macMenuMakeLowerCase => 'เปลี่ยนเป็นตัวพิมพ์เล็ก';

  @override
  String get macMenuCapitalize => 'ขึ้นต้นคำด้วยตัวพิมพ์ใหญ่';

  @override
  String get macMenuSpeech => 'การอ่านออกเสียง';

  @override
  String get macMenuStartSpeaking => 'เริ่มอ่านออกเสียง';

  @override
  String get macMenuStopSpeaking => 'หยุดอ่านออกเสียง';

  @override
  String get macMenuView => 'มุมมอง';

  @override
  String get macMenuEnterFullScreen => 'เข้าสู่โหมดเต็มหน้าจอ';

  @override
  String get macMenuWindow => 'หน้าต่าง';

  @override
  String get macMenuMinimize => 'ย่อหน้าต่างเก็บ';

  @override
  String get macMenuZoom => 'ย่อ/ขยาย';

  @override
  String get macMenuBringAllToFront => 'นำทั้งหมดมาไว้ข้างหน้า';

  @override
  String get macMenuHelp => 'วิธีใช้';

  @override
  String get macMenuCheckForUpdates => 'ตรวจหาอัปเดต…';

  @override
  String get macMenuSettings => 'การตั้งค่า…';

  @override
  String get macMenuFile => 'ไฟล์';

  @override
  String get macMenuNewChat => 'แชตใหม่';

  @override
  String get macMenuNewBot => 'บอตใหม่…';

  @override
  String get macMenuQuickAsk => 'ถามด่วน';

  @override
  String get macMenuSearch => 'ค้นหา…';

  @override
  String get macMenuCloseWindow => 'ปิดหน้าต่าง';

  @override
  String get macMenuGo => 'ไปที่';

  @override
  String get macMenuBots => 'บอต';

  @override
  String get macMenuInbox => 'กล่องข้อความ';

  @override
  String get macMenuBoard => 'บอร์ด';

  @override
  String get macMenuComputer => 'คอมพิวเตอร์';

  @override
  String get macMenuPages => 'หน้าเว็บ';

  @override
  String get macMenuCasamaHelp => 'ความช่วยเหลือ Casama';

  @override
  String get macMenuSendFeedback => 'ส่งความคิดเห็น…';

  @override
  String get siriBot => 'บอต';

  @override
  String get siriRoutine => 'กิจวัตร';

  @override
  String get siriRoutines => 'กิจวัตร';

  @override
  String get siriCanvas => 'Canvas';

  @override
  String get siriAutomatic => 'อัตโนมัติ';

  @override
  String get siriAutomaticSubtitle => 'รายการที่บอตตั้งค่าไว้ล่าสุด';

  @override
  String get siriChooseCanvas => 'เลือก Canvas';

  @override
  String get siriChooseCanvasDescription =>
      'แสดงรายการที่บอตตั้งค่าไว้ล่าสุด หรือ Canvas หนึ่งรายการ';

  @override
  String get siriChooseBot => 'เลือกบอต';

  @override
  String get siriChooseBotDescription => 'เลือกบอตที่วิดเจ็ตนี้แสดง';

  @override
  String get siriChooseRoutines => 'เลือกกิจวัตร';

  @override
  String get siriChooseRoutinesDescription =>
      'แสดงรอบถัดไป หรือกิจวัตรที่คุณเลือกได้สูงสุด 4 รายการ';

  @override
  String get siriOpenCasama => 'เปิด Casama';

  @override
  String get siriWhere => 'หน้าจอที่เปิด';

  @override
  String get siriTalkToBot => 'คุยกับบอต';

  @override
  String get siriTalkToBotDescription =>
      'เริ่มการโทรด้วยเสียงกับบอตที่คุณเลือก';

  @override
  String get siriRunRoutine => 'รันกิจวัตร';

  @override
  String get siriRunRoutineControlDescription =>
      'รันกิจวัตรที่คุณเลือก โดยไม่ต้องเปิด Casama';

  @override
  String get siriCallAction => 'สั่งการระหว่างสาย';

  @override
  String get siriAction => 'การทำงาน';

  @override
  String get siriStopBot => 'หยุดบอต';

  @override
  String get siriRun => 'รอบการทำงาน';

  @override
  String get siriAnswerRequest => 'ตอบคำขอของบอต';

  @override
  String get siriRequest => 'คำขอ';

  @override
  String get siriAllow => 'อนุญาต';

  @override
  String get siriFromWidget => 'จากวิดเจ็ต';

  @override
  String get siriRunRoutineNow => 'รันกิจวัตรตอนนี้';

  @override
  String get siriAcceptSuggestion => 'ทำตามที่บอตแนะนำ';

  @override
  String get siriSuggestion => 'คำแนะนำ';

  @override
  String get siriBotStatusDescription => 'สถานะของบอตและสิ่งที่กำลังทำอยู่';

  @override
  String get siriNextRoutineDescription => 'กิจวัตรถัดไปและเวลาที่จะรัน';

  @override
  String get siriAskCasama => 'ถาม Casama';

  @override
  String get siriAskVoiceDescription => 'ถามบอตด้วยเสียง';

  @override
  String get siriWhatWaiting => 'สิ่งที่รอคุณยืนยัน';

  @override
  String get siriAsk => 'ถาม';

  @override
  String get siriShortNeedsYou => 'รอคุณ';

  @override
  String get siriOpeningToFinish => 'กำลังเปิด Casama เพื่อทำต่อให้เสร็จ';

  @override
  String get siriName => 'ชื่อ';

  @override
  String get siriTitle => 'หัวข้อ';

  @override
  String get siriChat => 'แชต';

  @override
  String get siriBotSubtitle => 'บอตใน Casama ผู้ช่วย AI ที่คุณคุยด้วยได้';

  @override
  String siriRoutineSubtitle(String bot) {
    return 'กิจวัตรที่ $bot รันใน Casama';
  }

  @override
  String siriChatSubtitle(String bot) {
    return 'แชตกับ $bot ใน Casama';
  }

  @override
  String get siriBotInCasama => 'บอตใน Casama';

  @override
  String siriRoutineDot(String bot) {
    return 'กิจวัตร · $bot';
  }

  @override
  String siriChatWith(String bot) {
    return 'แชตกับ $bot';
  }

  @override
  String get siriKeywordBot => 'บอต';

  @override
  String get siriKeywordRoutine => 'กิจวัตร';

  @override
  String get siriKeywordChat => 'แชต';

  @override
  String get siriAskBot => 'ถามบอต';

  @override
  String get siriAskBotDescription =>
      'ส่งคำถามไปยังบอต Casama ของคุณ (ผู้ช่วย AI) ในแชทใหม่แล้วอ่านคำตอบกลับมา หากไม่ได้ระบุชื่อ บอตที่คุณคุยด้วยล่าสุดจะเป็นคนตอบ';

  @override
  String get siriCategoryBots => 'บอต';

  @override
  String get siriAskBotParamDescription =>
      'บอตที่จะถาม เว้นว่างไว้เพื่อถามบอตที่คุณคุยด้วยล่าสุด';

  @override
  String get siriQuestion => 'คำถาม';

  @override
  String get siriQuestionDescription =>
      'สิ่งที่ต้องการถามบอตด้วยคำพูดของคุณเอง';

  @override
  String get siriWhatShouldIAsk => 'ให้ฉันถามว่าอะไรดี';

  @override
  String siriSummaryAskBot(String bot, String question) {
    return 'ถาม $bot ว่า $question';
  }

  @override
  String get siriRestOnScreen => 'ส่วนที่เหลืออยู่บนหน้าจอ';

  @override
  String get siriRestOnScreenEllipsis => '… ส่วนที่เหลืออยู่บนหน้าจอ';

  @override
  String get siriRunRoutineDescription =>
      'รันกิจวัตรของบอต Casama ของคุณตอนนี้ ผลลัพธ์จะมาถึงในแอปและเป็นการแจ้งเตือน เหมือนตอนที่กิจวัตรทำงานเอง';

  @override
  String get siriRoutineParamDescription => 'กิจวัตรที่จะรันตอนนี้';

  @override
  String siriSummaryRun(String routine) {
    return 'รัน $routine';
  }

  @override
  String get siriWhatNeedsMe => 'สิ่งที่รอฉันอยู่';

  @override
  String get siriWhatNeedsMeDescription =>
      'บอกว่ามีกี่รายการใน Casama ที่กำลังรอคุณอยู่: คำขออนุมัติจากบอต การเข้าควบคุม หรือคำแนะนำ ตอบรายการเหล่านี้ได้ในแอป';

  @override
  String get siriOpenBot => 'เปิดบอต';

  @override
  String get siriOpenBotDescription => 'เปิดแชตของคุณกับบอต Casama ตัวหนึ่ง';

  @override
  String get siriOpenBotPersonDescription => 'เปิดแชตของบอต Casama';

  @override
  String get siriOpenChat => 'เปิดแชต';

  @override
  String get siriOpenChatDescription => 'เปิดแชตของคุณกับบอต Casama';

  @override
  String get siriOpenRoutine => 'เปิดบอตของกิจวัตร';

  @override
  String get siriOpenRoutineDescription => 'เปิดบอตที่รันกิจวัตร Casama ของคุณ';

  @override
  String get siriTalkDescription =>
      'เปิดโหมดเสียงกับบอต Casama ของคุณ ใช้ได้บนปุ่ม Action';

  @override
  String get siriAskGetReply => 'ถามบอตและรับคำตอบ';

  @override
  String get siriAskGetReplyDescription =>
      'ส่งคำถามไปยังบอต Casama แล้วส่งคืนข้อความคำตอบเพื่อใช้ต่อในแอปคำสั่งลัด';

  @override
  String get siriGetLastReply => 'รับคำตอบล่าสุด';

  @override
  String get siriGetLastReplyDescription =>
      'ส่งคืนข้อความตอบกลับล่าสุดจากแชตบอต Casama';

  @override
  String get siriStartComputer => 'เปิดใช้งานคอมพิวเตอร์';

  @override
  String get siriStartComputerDescription =>
      'ปลุกคอมพิวเตอร์ Casama หลังคุณยืนยัน';

  @override
  String get siriComputerName => 'ชื่อคอมพิวเตอร์';

  @override
  String get siriYourComputer => 'คอมพิวเตอร์ Casama ของคุณ';

  @override
  String siriStartConfirm(String computer) {
    return 'เปิดใช้งาน $computer ไหม';
  }

  @override
  String get siriOpenToStartComputer =>
      'เปิด Casama เพื่อเริ่มทำงานคอมพิวเตอร์ของคุณ';

  @override
  String get siriFocusTitle => 'ตั้งค่าฟิลเตอร์โฟกัส Casama';

  @override
  String get siriFocusDescription =>
      'แสดงเฉพาะบอตที่เลือก และพักข้อความทักทายไว้ระหว่างที่โหมดโฟกัสนี้ทำงานอยู่ได้';

  @override
  String get siriFocusBots => 'บอตที่จะแสดง';

  @override
  String get siriFocusHold => 'พักข้อความทักทาย';

  @override
  String get siriFocusShowOne => 'แสดงบอต 1 ตัว';

  @override
  String siriFocusShowMany(int count) {
    return 'แสดงบอต $count ตัว';
  }

  @override
  String get siriFocusHoldCheckIns => 'พักข้อความทักทาย';

  @override
  String get siriFocusAllowCheckIns => 'อนุญาตข้อความทักทาย';

  @override
  String get siriFocusAllBots => 'บอตทั้งหมด';

  @override
  String get siriFocusAllVisible => 'แสดงบอตทั้งหมด';

  @override
  String get siriToolAsk => 'ถามบอต Casama';

  @override
  String get siriToolAskDescription =>
      'ถามคำถามบอต Casama ตัวหนึ่งของคุณแล้วส่งคืนคำตอบ';

  @override
  String get siriCategoryAssistants => 'ผู้ช่วย';

  @override
  String get siriToolBotDescription => 'บอต Casama ที่จะถาม';

  @override
  String get siriToolQuestionDescription => 'สิ่งที่ต้องการถามบอต';

  @override
  String get siriToolRun => 'รันกิจวัตร Casama';

  @override
  String get siriToolRunDescription =>
      'รันกิจวัตร Casama ที่บันทึกไว้หลังจากยืนยันกับคุณ';

  @override
  String get siriCategoryAutomation => 'การทำงานอัตโนมัติ';

  @override
  String get siriToolRoutineDescription => 'กิจวัตรที่จะรัน';

  @override
  String siriRunWithConfirm(String routine, String bot) {
    return 'รัน $routine กับ $bot ไหม';
  }

  @override
  String get siriToolNeeds => 'สิ่งที่รอฉันอยู่ใน Casama';

  @override
  String get siriToolNeedsDescription =>
      'ตรวจดูว่ามีการอนุมัติ การเข้าควบคุม หรือคำแนะนำกี่รายการที่รออยู่ใน Casama';

  @override
  String get siriOpenToCheck => 'เปิด Casama เพื่อดูสิ่งที่รอคุณอยู่';

  @override
  String get siriToolStop => 'หยุดบอต Casama';

  @override
  String get siriToolStopDescription => 'หยุดบอตที่กำลังทำงานอยู่ใน Casama';

  @override
  String get siriToolStopBotDescription => 'บอตที่จะหยุด';

  @override
  String siriStoppedBot(String bot) {
    return 'หยุด $bot แล้ว';
  }

  @override
  String get siriToolCall => 'โทรหาบอต Casama';

  @override
  String get siriToolCallDescription =>
      'เปิด Casama แล้วเริ่มการโทรด้วยเสียงแบบสดกับบอตที่เลือก';

  @override
  String get siriCategoryCommunication => 'การสื่อสาร';

  @override
  String get siriToolCallBotDescription => 'บอตที่จะโทรหา';

  @override
  String siriCalling(String bot) {
    return 'กำลังโทรหา $bot';
  }

  @override
  String siriBotIn(String app) {
    return 'บอตใน $app';
  }

  @override
  String get siriMe => 'ฉัน';

  @override
  String get siriABot => 'บอต';

  @override
  String get siriFavorited => 'ติดดาวแล้ว';

  @override
  String siriSentTo(String bot) {
    return 'ส่งไปที่ $bot แล้ว';
  }

  @override
  String get siriMessage => 'ข้อความ';

  @override
  String get siriNone => 'ไม่มี';

  @override
  String get siriErrorOneBot =>
      'Casama ส่งได้ทีละ 1 บอต ต้องการส่งให้บอตตัวไหน';

  @override
  String get siriErrorTextOnly =>
      'Siri ส่งได้เฉพาะข้อความถึงบอต ถ้าจะเพิ่มไฟล์ รูปภาพ และสถานที่ ให้ทำใน Casama';

  @override
  String get siriErrorNoBot => 'ฉันหาบอตตัวนั้นใน Casama ไม่พบ';

  @override
  String get siriWhatShouldISend => 'ให้ฉันส่งข้อความว่าอะไรดี';

  @override
  String get siriAskCasamaBot => 'ถามบอต Casama';

  @override
  String siriAskName(String bot) {
    return 'ถาม $bot';
  }

  @override
  String get siriAskAboutThis => 'ถาม Casama เกี่ยวกับสิ่งนี้';

  @override
  String siriPhraseAsk(String app) {
    return 'ถาม $app';
  }

  @override
  String siriPhraseAskBotIn(String app) {
    return 'ถามบอตใน $app';
  }

  @override
  String siriPhraseAskNamed(String bot, String app) {
    return 'ถาม $bot ใน $app';
  }

  @override
  String siriPhraseTalkIn(String app) {
    return 'คุยกับบอตใน $app';
  }

  @override
  String siriPhraseTalkNamed(String bot, String app) {
    return 'คุยกับ $bot ใน $app';
  }

  @override
  String siriPhraseRunIn(String app) {
    return 'รันกิจวัตรใน $app';
  }

  @override
  String siriPhraseRunNamed(String routine, String app) {
    return 'รัน $routine ใน $app';
  }

  @override
  String siriPhraseNeedsIn(String app) {
    return 'มีอะไรรอฉันใน $app บ้าง';
  }

  @override
  String siriPhraseWaitingIn(String app) {
    return 'มีอะไรรออยู่ใน $app บ้าง';
  }

  @override
  String siriPhraseAskSomething(String app) {
    return 'ถาม $app หน่อย';
  }

  @override
  String siriPhraseRunMy(String routine, String app) {
    return 'รัน $routine ของฉันใน $app';
  }

  @override
  String get siriABotSubject => 'บอต';

  @override
  String siriBotNeedsOk(String bot) {
    return '$bot รอคุณยืนยัน';
  }

  @override
  String siriBotNeedsTakeOver(String bot) {
    return '$bot ให้คุณเข้าควบคุม';
  }

  @override
  String siriBotHasSuggestion(String bot) {
    return '$bot มีคำแนะนำ';
  }

  @override
  String siriBotNeedsYouLine(String bot) {
    return '$bot รอคุณอยู่';
  }

  @override
  String get siriOneThingNeedsYou => 'มี 1 รายการรอคุณอยู่';

  @override
  String siriCountThingsNeedYou(int count) {
    return 'มี $count รายการรอคุณอยู่';
  }

  @override
  String get siriUnlockPhone => 'ปลดล็อกโทรศัพท์แล้วลองอีกครั้ง';

  @override
  String get siriGeminiOff =>
      'ปิดใช้ Gemini สำหรับ Casama บนโทรศัพท์เครื่องนี้อยู่ (Casama → การตั้งค่า → ความเป็นส่วนตัว)';

  @override
  String get suggestionActionTurnOn => 'เปิดเลย';

  @override
  String suggestionActionRemindMe(String date) {
    return 'เตือน $date';
  }

  @override
  String get suggestionActionPickTime => 'เลือกเวลา';

  @override
  String get suggestionActionPutAwayAll => 'เก็บทั้งหมดไว้ก่อน';

  @override
  String suggestionActionPutAwayAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เก็บทั้งหมด $count ไอเดียไว้ก่อน',
      one: 'เก็บ 1 ไอเดียไว้ก่อน',
    );
    return '$_temp0';
  }

  @override
  String get suggestionActionOpen => 'เปิด';

  @override
  String get suggestionActionGotIt => 'รับทราบ';

  @override
  String get suggestionActionLater => 'ไว้ทีหลัง';

  @override
  String get suggestionActionSomethingElse => 'ตอบอย่างอื่น';

  @override
  String get suggestionTurnedOn => 'เปิดแล้ว';

  @override
  String suggestionReminderSet(String date) {
    return 'ตั้งเตือนสำหรับ $date แล้ว';
  }

  @override
  String get suggestionSnoozed => 'เก็บไว้ดูภายหลังแล้ว';

  @override
  String get suggestionSnoozedExpired => 'เก็บไว้ก่อนแล้ว — เลื่อนครบ 2 ครั้ง';

  @override
  String suggestionPutAwayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เก็บ $count ไอเดียไว้ก่อนแล้ว',
      one: 'เก็บ 1 ไอเดียไว้ก่อนแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get suggestionUndo => 'เลิกทำ';

  @override
  String get suggestionLaterTomorrow => 'พรุ่งนี้เช้า';

  @override
  String get suggestionLaterEvening => 'เย็นวันนี้';

  @override
  String get suggestionLaterNextWeek => 'สัปดาห์หน้า';

  @override
  String suggestionMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยังมีอีก $count ไอเดียรออยู่',
    );
    return '$_temp0';
  }

  @override
  String botIdeasGrouped(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count ไอเดีย',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutine(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · ผลลัพธ์กิจวัตรวันนี้ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNotice(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count อัปเดตวันนี้',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedRoutinePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผลลัพธ์กิจวัตรวันนี้ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String updatesGroupedNoticePlain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count อัปเดตวันนี้',
    );
    return '$_temp0';
  }

  @override
  String briefSinceYesterday(String summary) {
    return 'ตั้งแต่เมื่อวาน: $summary';
  }

  @override
  String briefSincePages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน้าเว็บ',
    );
    return '$_temp0';
  }

  @override
  String briefSinceRoutines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ผลลัพธ์กิจวัตร',
    );
    return '$_temp0';
  }

  @override
  String briefSinceUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count อัปเดต',
    );
    return '$_temp0';
  }

  @override
  String get notifTurnOn => 'เปิดเลย';

  @override
  String get notifOpen => 'เปิด';

  @override
  String get notifGotIt => 'รับทราบ';

  @override
  String get notifRemindMe => 'เตือนฉัน';

  @override
  String get notifLater => 'ไว้ทีหลัง';

  @override
  String get notifBrowserChannel => 'งานในเบราว์เซอร์';

  @override
  String notifBrowserUsing(String bot) {
    return '$bot กำลังใช้เบราว์เซอร์ของคุณ';
  }

  @override
  String notifBrowserUsingSite(String bot, String site) {
    return '$bot กำลังใช้เบราว์เซอร์ของคุณ · $site';
  }

  @override
  String get notifBrowserPausedBattery => 'หยุดพักเพื่อประหยัดแบตเตอรี่';

  @override
  String get notifBrowserPaused => 'พักงานในเบราว์เซอร์แล้ว';

  @override
  String get notifBrowserCarryOn => 'เปิด Casama เพื่อทำต่อ';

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
  String get watchTurnOn => 'เปิดเลย';

  @override
  String get watchGotIt => 'รับทราบ';

  @override
  String get watchRemindMe => 'เตือนฉัน';

  @override
  String get watchLater => 'ไว้ทีหลัง';

  @override
  String get watchOpen => 'เปิด';

  @override
  String get costModeLabel => 'มุมมองต้นทุน';

  @override
  String get costModePaid => 'จ่ายจริง';

  @override
  String get costModeEstimated => 'ประมาณการ';

  @override
  String get costPaid => 'จ่ายจริง';

  @override
  String get costEstimatedTitle => 'ประมาณการ';

  @override
  String get costMarginListPrices => 'ส่วนต่างกำไรจากราคาป้าย';

  @override
  String get costFreePlan => 'แพ็กเกจฟรี';

  @override
  String costFreePlanCalls(String count) {
    return 'แพ็กเกจฟรี · $count ครั้ง';
  }

  @override
  String costCapUsage(String used, String limit, String unit) {
    return '$used / $limit $unit';
  }

  @override
  String get costShareOfOwnServers => 'สัดส่วนของเซิร์ฟเวอร์ตัวเอง';

  @override
  String costIncludedCredit(String amount) {
    return 'รวม $amount/เดือน';
  }

  @override
  String costAtListPrices(String amount) {
    return '$amount ตามราคาป้าย';
  }

  @override
  String costEmptyPaidDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ไม่มียอดที่จ่ายในช่วง $days วันนี้',
      one: 'ไม่มียอดที่จ่ายในวันนี้',
    );
    return '$_temp0';
  }

  @override
  String get costEmptyPaidRange => 'ไม่มียอดที่จ่ายในช่วงวันนี้';

  @override
  String get costEmptyPaidFiltered => 'ไม่มียอดที่จ่ายที่ตรงกับตัวกรองนี้';

  @override
  String costSpokenPaid(String amount) {
    return 'จ่ายจริง $amount';
  }

  @override
  String costSpokenEstimated(String amount) {
    return 'ประมาณการ $amount';
  }

  @override
  String costSpendCardPaidSemantics(
    String paid,
    String charged,
    String margin,
  ) {
    return 'ยอดใช้จ่ายใน 30 วันที่ผ่านมา: จ่ายจริง $paid เรียกเก็บ $charged ส่วนต่างกำไรจากราคาป้าย $margin';
  }

  @override
  String get costTabConsumables => 'ใช้งานตามปริมาณ';

  @override
  String get costTabFixed => 'ต้นทุนคงที่';

  @override
  String get costSectionLabel => 'ประเภทต้นทุน';

  @override
  String get costCurrencyLabel => 'สกุลเงิน';

  @override
  String get costCurrencyUsd => 'USD';

  @override
  String get costCurrencyPhp => 'PHP';

  @override
  String costFxRateNote(String rate, String date) {
    return 'แปลงจาก USD ที่อัตรา 1 USD = ₱$rate ($date)';
  }

  @override
  String costFxRateFallback(String rate) {
    return 'แปลงจาก USD ที่อัตรา 1 USD = ₱$rate (อัตราโดยประมาณ)';
  }

  @override
  String get costFixedMonthlyTotal => 'ยอดรวมรายเดือน';

  @override
  String get costFixedYearlyTotal => 'ยอดรวมรายปี';

  @override
  String get costFixedSubscriptions => 'การสมัครสมาชิก';

  @override
  String get costFixedNextRenewal => 'ต่ออายุครั้งถัดไป';

  @override
  String get costFixedSummary => 'การสมัครสมาชิกและการต่ออายุแบบต่อเนื่อง';

  @override
  String get costFixedCycleMonthly => 'รายเดือน';

  @override
  String get costFixedCycleQuarterly => 'รายไตรมาส';

  @override
  String get costFixedCycleYearly => 'รายปี';

  @override
  String costFixedCycleMonths(int months) {
    return 'ทุก $months เดือน';
  }

  @override
  String costFixedPerMonth(String amount) {
    return '$amount/เดือน';
  }

  @override
  String costFixedPerYear(String amount) {
    return '$amount/ปี';
  }

  @override
  String costFixedPerPeriod(String amount, int months) {
    return '$amount / $months เดือน';
  }

  @override
  String costFixedRenewsOn(String date) {
    return 'ต่ออายุ $date';
  }

  @override
  String get costFixedNoPrice => 'ยังไม่ได้ตั้งราคา';

  @override
  String costFixedUnpricedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการที่ไม่มีราคา',
    );
    return '$_temp0';
  }

  @override
  String get costFixedColService => 'บริการ';

  @override
  String get costFixedColPeriod => 'รอบบิล';

  @override
  String get costFixedColRenews => 'ต่ออายุครั้งถัดไป';

  @override
  String get costFixedColAmount => 'จำนวนเงิน';

  @override
  String get costFixedEmpty =>
      'ยังไม่ได้ตั้งค่าการสมัครสมาชิกแบบคงที่ เพิ่มราคาต่ออายุได้ที่ ผู้ให้บริการ';

  @override
  String get costFixedNote =>
      'การสมัครสมาชิกแบบคงที่จัดการได้ใน ผู้ให้บริการ และแยกออกจากยอดใช้จ่ายตามปริมาณรายวัน';

  @override
  String get vendorBillingFree => 'แพ็กเกจฟรี';

  @override
  String get vendorBillingMetered => 'คิดตามการใช้งานจริง';

  @override
  String get vendorBillingFreeHelp =>
      'การใช้งานจะหยุดเมื่อถึงเพดานและนับยอดที่จ่ายเป็น \$0';

  @override
  String get vendorBillingMeteredHelp =>
      'การใช้งานจะถูกคิดเป็นยอดจ่ายตามต้นทุนที่บันทึกไว้';

  @override
  String get vendorIncludedUsd => 'เครดิตที่รวมในแพ็กเกจรายเดือน (USD)';

  @override
  String get vendorIncludedUsdHelp =>
      'การใช้งานไม่เกินยอดนี้ในแต่ละเดือนปฏิทินจะนับยอดที่จ่ายเป็น \$0';

  @override
  String upgradePromptIncludedIn(String plan) {
    return 'รวมอยู่ใน $plan ขึ้นไป';
  }

  @override
  String get upgradePromptBotsTitle => 'อยากได้บอตเพิ่มไหม';

  @override
  String upgradePromptBotsBody(int count) {
    return 'แพ็กเกจปัจจุบันของคุณใช้บอตได้สูงสุด $count ตัว อัปเกรดเพื่อสร้างบอตเพิ่มสำหรับโปรเจกต์ของคุณ';
  }

  @override
  String get upgradePromptComputersTitle =>
      'อยากได้คอมพิวเตอร์บนคลาวด์เพิ่มไหม';

  @override
  String upgradePromptComputersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คอมพิวเตอร์บนคลาวด์ $count เครื่อง',
    );
    return 'แพ็กเกจปัจจุบันของคุณมี $_temp0 อัปเกรดเพื่อรันคอมพิวเตอร์พร้อมกันได้มากขึ้น';
  }

  @override
  String get upgradePromptProactiveTitle => 'บอตที่ทักทายเองได้มากขึ้น';

  @override
  String upgradePromptProactiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บอต $count ตัว',
    );
    return 'แพ็กเกจปัจจุบันของคุณให้ $_temp0 ส่งข้อความทักทายเองได้ อัปเกรดเพื่อเปิดข้อความทักทายให้บอตเพิ่ม';
  }

  @override
  String get upgradePromptCheckinsTitle => 'ข้อความทักทายที่ถี่ขึ้น';

  @override
  String upgradePromptCheckinsBody(int hours) {
    return 'แพ็กเกจปัจจุบันของคุณส่งข้อความทักทายได้บ่อยสุดทุก $hours ชั่วโมง อัปเกรดเพื่อให้ตรวจสอบได้ถี่ขึ้น';
  }

  @override
  String get upgradePromptDomainsTitle => 'ใช้โดเมนของคุณเอง';

  @override
  String get upgradePromptDomainsFreeBody =>
      'เชื่อมต่อหรือซื้อโดเมนของคุณเองสำหรับเว็บไซต์ที่เผยแพร่';

  @override
  String upgradePromptDomainsLimitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'โดเมนกำหนดเอง $count โดเมน',
    );
    return 'แพ็กเกจปัจจุบันของคุณมี $_temp0 อัปเกรดเพื่อเพิ่มโดเมนได้อีก';
  }

  @override
  String get upgradePromptEmailTitle => 'อีเมลสำหรับบอตเพิ่มเติม';

  @override
  String get upgradePromptEmailAddressBody =>
      'คุณใช้ที่อยู่อีเมลของบอตครบขีดจำกัดของแพ็กเกจแล้ว อัปเกรดเพื่อให้บอตตัวอื่นมีกล่องข้อความของตัวเองด้วย';

  @override
  String get upgradePromptEmailOutboundTitle => 'ส่งอีเมลหาคนใหม่';

  @override
  String get upgradePromptEmailOutboundBody =>
      'ในแพ็กเกจฟรี บอตตอบกลับอีเมลที่ส่งเข้ามาเท่านั้น อัปเกรดเพื่อให้บอตเริ่มส่งอีเมลใหม่ได้';

  @override
  String get botEmailOutboundTitle => 'ส่งอีเมลใหม่';

  @override
  String get botEmailOutboundFreeSubtitle =>
      'ตอบกลับได้เท่านั้นในแพ็กเกจฟรี — อัปเกรดเพื่อส่งอีเมลหาคนใหม่';

  @override
  String get creditsLowSeePlans => 'เครดิตใกล้หมด · ดูแพ็กเกจ';

  @override
  String get paywallRolloverReassurance =>
      'เครดิตที่ใช้ไม่หมดจะทบไปเดือนถัดไปทุกเดือน ยกเลิกได้ทุกเมื่อ';

  @override
  String get payFeedbackTitle => 'คำถามสั้น ๆ';

  @override
  String get payFeedbackPrompt =>
      'อะไรจะทำให้คุณรู้สึกว่า Casama คุ้มค่าที่จะจ่ายเงิน';

  @override
  String get payFeedbackHint =>
      'ฟีเจอร์ ขีดจำกัด หรือการทำงานแบบไหนที่คุณยินดีจ่าย…';

  @override
  String get suggestBrowserLookup =>
      'ค้นหาข่าวเทคโนโลยีเด่นวันนี้ในเบราว์เซอร์แล้วสรุป 3 ข่าวที่ดีที่สุด';

  @override
  String get suggestMorningBrief =>
      'ตั้งค่าสรุปช่วงเช้าของฉันสำหรับพรุ่งนี้ 08:00 น. พร้อมเรื่องสำคัญและสภาพอากาศ';

  @override
  String bundleCardTitle(String bot) {
    return 'แผนการทำงานของ $bot';
  }

  @override
  String bundleCardSubtitle(String bot) {
    return 'เพื่อทำเรื่องนี้ให้เสร็จด้วยตัวเอง $bot ต้อง:';
  }

  @override
  String get bundleStillNeedsYou => 'ยังรอคุณอยู่:';

  @override
  String bundleNeverNote(String bot) {
    return '$bot จะไม่มีวันเปลี่ยนรหัสผ่านหรือการตั้งค่าสองขั้นตอน หรือจ่ายเงินโดยไม่ถาม';
  }

  @override
  String get bundleAllowedUntil => 'อนุญาตจนถึง';

  @override
  String get bundleAllowAllAndStart => 'อนุญาตทั้งหมดและเริ่มเลย';

  @override
  String bundleAllowSelected(int count) {
    return 'อนุญาต $count รายการและเริ่มเลย';
  }

  @override
  String get bundleEditLimits => 'แก้ไขขีดจำกัด';

  @override
  String get bundleRecipientsHint => 'ผู้รับ (อีเมลคั่นด้วยเครื่องหมายจุลภาค)';

  @override
  String get bundleDomainsHint =>
      'โดเมน (คั่นด้วยเครื่องหมายจุลภาค เช่น acme.com)';

  @override
  String get bundleFixConnect => 'เชื่อมต่อ';

  @override
  String get bundleFixKeepAwake => 'ตรวจสอบคอมพิวเตอร์';

  @override
  String get bundleFixPlans => 'ดูแพ็กเกจ';

  @override
  String bundleHoursOption(int hours) {
    return 'ในอีก $hours ชั่วโมง';
  }

  @override
  String get bundleActiveSection => 'สิทธิ์ชั่วคราว';

  @override
  String bundleEndsAt(String time) {
    return 'สิ้นสุด $time';
  }

  @override
  String get bundleEndNow => 'สิ้นสุดตอนนี้';

  @override
  String get bundleEndedNotice => 'สิทธิ์ชั่วคราวสิ้นสุดแล้ว';

  @override
  String bundleLimitOnlyTo(String list) {
    return 'เฉพาะถึง $list';
  }

  @override
  String bundleLimitDomains(String list) {
    return 'บน $list';
  }

  @override
  String bundleLimitFolders(String list) {
    return 'เฉพาะใน $list';
  }

  @override
  String get bundleFoldersHint =>
      'โฟลเดอร์ (เส้นทางหรือ ID โฟลเดอร์ Drive คั่นด้วยเครื่องหมายจุลภาค)';

  @override
  String bundleSummaryTitle(int done, int total) {
    return 'ทำเองเรียบร้อย: $done จาก $total ขั้นตอน';
  }

  @override
  String get bundleSummaryNothingWaited => 'ไม่มีขั้นตอนไหนต้องรอคุณเลย';

  @override
  String get bundleSummaryWaitedHeader => 'รอคุณอยู่';

  @override
  String bundleSummaryShowAll(int count) {
    return 'แสดงทั้งหมด $count รายการ';
  }

  @override
  String get bundleSummaryApproveFinish => 'อนุมัติและทำให้เสร็จ';

  @override
  String get bundleSummaryApproved => 'อนุมัติแล้ว กำลังทำให้เสร็จ';

  @override
  String previewCouldNotExtract(String name) {
    return 'แตกไฟล์ $name ไม่ได้';
  }

  @override
  String previewFilterFiles(int count) {
    return 'กรอง $count ไฟล์…';
  }

  @override
  String previewArchiveSummary(int count, String size) {
    return '$count ไฟล์ · $size';
  }

  @override
  String get previewNoFilesHere => 'ไม่มีไฟล์ที่นี่';

  @override
  String get previewGoToPage => 'ไปที่หน้า';

  @override
  String get previewCancel => 'ยกเลิก';

  @override
  String get previewGo => 'ไป';

  @override
  String get previewFindInDocument => 'ค้นหาในเอกสาร…';

  @override
  String get previewPrevMatch => 'รายการก่อนหน้า';

  @override
  String get previewNextMatch => 'รายการถัดไป';

  @override
  String get previewCloseSearch => 'ปิดการค้นหา';

  @override
  String get previewTocTooltip => 'สารบัญ (T)';

  @override
  String get previewThumbnailsTooltip => 'ภาพย่อของหน้า';

  @override
  String get previewSearchShortcutTooltip => 'ค้นหา (⌘F)';

  @override
  String get previewZoomOut => 'ซูมออก';

  @override
  String get previewZoomIn => 'ซูมเข้า';

  @override
  String get previewNightPaper => 'โหมดกระดาษกลางคืน';

  @override
  String get previewContents => 'สารบัญ';

  @override
  String get previewRotate90 => 'หมุน 90°';

  @override
  String get previewRotate => 'หมุน';

  @override
  String get previewRendered => 'แสดงผลแล้ว';

  @override
  String get previewSource => 'ต้นฉบับ';

  @override
  String previewCodeLines(int count, String lang) {
    return '$count บรรทัด$lang';
  }

  @override
  String get previewSearchCode => 'ค้นหาโค้ด';

  @override
  String get previewDisableWordWrap => 'ปิดการตัดคำ';

  @override
  String get previewEnableWordWrap => 'เปิดการตัดคำ';

  @override
  String get previewCopyAll => 'คัดลอกทั้งหมด';

  @override
  String get previewCopied => 'คัดลอกแล้ว';

  @override
  String previewCopiedItem(String item) {
    return 'คัดลอก $item แล้ว';
  }

  @override
  String get previewFilterLines => 'กรองบรรทัด…';

  @override
  String get previewRows => 'แถว';

  @override
  String get previewSchema => 'สคีมา';

  @override
  String previewCouldNotOpenAttachment(String name) {
    return 'เปิดไฟล์แนบ $name ไม่ได้';
  }

  @override
  String get previewMailFrom => 'จาก';

  @override
  String get previewMailTo => 'ถึง';

  @override
  String get previewMailCc => 'สำเนาถึง';

  @override
  String get previewMailDate => 'วันที่';

  @override
  String get previewEmptyMessageBody => '(ข้อความว่างเปล่า)';

  @override
  String previewEventNumber(int number) {
    return 'กิจกรรมที่ $number';
  }

  @override
  String get previewStarts => 'เริ่ม';

  @override
  String get previewEnds => 'สิ้นสุด';

  @override
  String get previewLocation => 'สถานที่';

  @override
  String get previewOrganizer => 'ผู้จัด';

  @override
  String get previewPhone => 'โทรศัพท์';

  @override
  String get previewEmail => 'อีเมล';

  @override
  String get previewWeb => 'เว็บ';

  @override
  String previewSearchTranscript(int count) {
    return 'ค้นหาคำบรรยาย ($count ช่วง)…';
  }

  @override
  String get previewTranscriptCopied => 'คัดลอกคำบรรยายแล้ว';

  @override
  String get previewLineCopied => 'คัดลอกบรรทัดแล้ว';

  @override
  String get previewPause => 'หยุดชั่วคราว';

  @override
  String get previewPlay => 'เล่น';

  @override
  String get previewTypeSampleText => 'พิมพ์ข้อความตัวอย่าง';

  @override
  String previewPxSize(int size) {
    return '$size px';
  }

  @override
  String get previewPreparingVideo => 'กำลังเตรียมตัวอย่างวิดีโอ…';

  @override
  String get previewPreparingAudio => 'กำลังเตรียมตัวอย่างเสียง…';

  @override
  String get previewVideoTruncatedNotice =>
      'ตัวอย่าง 5 นาทีแรก (720p) — กด เปิด หรือ บันทึก เพื่อดูไฟล์เต็ม';

  @override
  String previewMediaReady(String name, String size) {
    return '$name · ตัวอย่างขนาด $size พร้อมแล้ว';
  }

  @override
  String get previewPlayMp4 => 'เล่นตัวอย่าง MP4';

  @override
  String get previewPlayMp3 => 'เล่นตัวอย่าง MP3';

  @override
  String get previewTypeLabel => 'ประเภท';

  @override
  String get previewSizeLabel => 'ขนาด';

  @override
  String get previewCopy => 'คัดลอก';

  @override
  String previewLabelCopied(String label) {
    return 'คัดลอก $label แล้ว';
  }

  @override
  String get previewPreparingPresentation => 'กำลังเตรียมงานนำเสนอ…';

  @override
  String get previewPrevSlide => 'สไลด์ก่อนหน้า (←)';

  @override
  String get previewNextSlide => 'สไลด์ถัดไป (→)';

  @override
  String get previewFilmstrip => 'แถบภาพ (T)';

  @override
  String get previewSpeakerNotesTooltip => 'บันทึกผู้นำเสนอ (N)';

  @override
  String get previewSlides => 'สไลด์';

  @override
  String get previewAllPages => 'ทุกหน้า';

  @override
  String previewSpeakerNotesTitle(int number) {
    return 'บันทึกผู้นำเสนอ · สไลด์ที่ $number';
  }

  @override
  String get previewCopyNotes => 'คัดลอกบันทึก';

  @override
  String get previewNotesCopied => 'คัดลอกบันทึกแล้ว';

  @override
  String get previewNoSpeakerNotes => 'ไม่มีบันทึกผู้นำเสนอในสไลด์นี้';

  @override
  String previewSlideTitle(int number, String title) {
    return 'สไลด์ที่ $number$title';
  }

  @override
  String get previewCouldNotOpenSpreadsheet => 'เปิดสเปรดชีตไม่ได้';

  @override
  String get previewReturnToGrid => 'กลับไปที่ตารางแบบโต้ตอบได้';

  @override
  String get previewFilterRows => 'กรองแถว…';

  @override
  String get previewCopyCell => 'คัดลอกเซลล์';

  @override
  String get previewNoMatchingRows => 'ไม่มีแถวที่ตรงกัน';

  @override
  String get previewEmptySheet => 'ชีตว่างเปล่า';

  @override
  String previewLoadMoreRows(int loaded, int total) {
    return 'โหลดแถวเพิ่มเติม ($loaded จาก $total)';
  }

  @override
  String previewSheetStatus(int rows, int cols) {
    return '$rows แถว · $cols คอลัมน์';
  }

  @override
  String get previewGrid => 'ตาราง';

  @override
  String get previewPrintPdf => 'พิมพ์เป็น PDF';

  @override
  String get previewSearchSheet => 'ค้นหาในชีต (⌘F)';

  @override
  String get previewDiff => 'ส่วนต่าง';

  @override
  String get previewRaw => 'ข้อความดิบ';

  @override
  String get previewTree => 'โครงสร้าง';

  @override
  String get previewFilterKeys => 'กรองคีย์…';

  @override
  String get previewNotebook => 'โน้ตบุ๊ก';

  @override
  String get previewRawJson => 'JSON ดิบ';

  @override
  String get previewCellCopied => 'คัดลอกเซลล์แล้ว';

  @override
  String previewBackTo(String name) {
    return 'กลับไปที่ $name';
  }

  @override
  String get previewFullScreen => 'เต็มหน้าจอ (F)';

  @override
  String get previewExitFullScreen => 'ออกจากเต็มหน้าจอ (Esc)';

  @override
  String approvalAccountLabel(String account) {
    return 'บัญชี: $account';
  }

  @override
  String get accountsSectionTitle => 'บัญชี';

  @override
  String get botsWithAccessTitle => 'บอตที่มีสิทธิ์เข้าถึง';

  @override
  String get accountDefaultBadge => 'ค่าเริ่มต้น';

  @override
  String get accountRenameAction => 'เปลี่ยนชื่อ';

  @override
  String get accountSetDefaultAction => 'ตั้งเป็นค่าเริ่มต้น';

  @override
  String get accountRenameTitle => 'เปลี่ยนชื่อบัญชี';

  @override
  String get accountLabelField => 'ชื่อกำกับบัญชี';

  @override
  String get accountLabelOptionalField => 'ชื่อกำกับบัญชี (ไม่บังคับ)';

  @override
  String get accountLabelHint => 'เช่น ที่ทำงาน, ส่วนตัว, ทีม';

  @override
  String addAnotherAppAccount(String app) {
    return 'เพิ่มบัญชี $app อื่น';
  }

  @override
  String disconnectAccountTitle(String name) {
    return 'ยกเลิกการเชื่อมต่อ $name ไหม';
  }

  @override
  String disconnectAccountBody(String sharedNote, String otherNote) {
    return 'บอตจะเข้าถึงบัญชีนี้ไม่ได้อีก$sharedNote$otherNote';
  }

  @override
  String disconnectAllAccountsTitle(int count, String app) {
    return 'ยกเลิกการเชื่อมต่อบัญชี $app ทั้งหมด $count บัญชีไหม';
  }

  @override
  String disconnectAllAccountsBody(String app) {
    return 'บอตจะเข้าถึงบัญชี $app ที่เชื่อมต่อไว้ไม่ได้ทั้งหมด';
  }

  @override
  String disconnectAllAccountsButton(int count) {
    return 'ยกเลิกการเชื่อมต่อทั้งหมด $count บัญชี';
  }

  @override
  String get noConnectedAccountsForApp =>
      'ยังไม่มีบัญชีที่เชื่อมต่อสำหรับแอปนี้';

  @override
  String accountsSharedWithNote(String apps) {
    return 'บัญชีที่นี่แชร์ร่วมกับ $apps';
  }

  @override
  String botAccountAccessHelp(String app, String bot) {
    return 'เลือกว่า $bot ใช้บัญชี $app ใดได้บ้าง';
  }

  @override
  String allAppAccountsToggle(String app) {
    return 'บัญชี $app ทั้งหมด';
  }

  @override
  String accountIdentityConnected(String identity) {
    return 'เชื่อมต่อ $identity แล้ว';
  }

  @override
  String accountAlreadyConnectedMessage(String app) {
    return 'บัญชี $app นี้เชื่อมต่ออยู่แล้ว';
  }

  @override
  String get tryDifferentAccount => 'ลองบัญชีอื่น';

  @override
  String connectedCountBadge(int count) {
    return 'เชื่อมต่อแล้ว $count บัญชี';
  }

  @override
  String moreAccountsCount(int count) {
    return '+อีก $count บัญชี';
  }

  @override
  String get identityConfirmBody =>
      'นี่เป็นรายการที่ละเอียดอ่อน Casama จึงขอตรวจสอบกับคุณก่อน กดทำต่อเฉพาะเมื่อคุณเป็นคนเริ่มเท่านั้น หากอยากให้ถามรหัส PIN ที่นี่แทน ให้ตั้งค่าได้ใน ล็อกแอป';

  @override
  String get identityConfirmTakeControlBody =>
      'คุณกำลังจะเข้าควบคุมคอมพิวเตอร์เครื่องนี้ รวมถึงเว็บไซต์ที่เข้าสู่ระบบไว้และไฟล์ต่าง ๆ กดทำต่อเฉพาะเมื่อคุณตั้งใจเท่านั้น หากอยากให้ถามรหัส PIN ที่นี่แทน ให้ตั้งค่าได้ใน ล็อกแอป';

  @override
  String get identityConfirmContinue => 'ทำต่อ';

  @override
  String get identityCheckTimedOut =>
      'ไม่มีการเปลี่ยนแปลงใด ๆ: การตรวจสอบหมดเวลา';

  @override
  String get updateCheckChecking => 'กำลังตรวจหาอัปเดต…';

  @override
  String updateCheckUpToDate(String version) {
    return 'Casama เป็นเวอร์ชันล่าสุดแล้ว ($version)';
  }

  @override
  String get updateCheckFailed =>
      'ตรวจหาอัปเดตไม่ได้ ตรวจดูการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get cardProductsView => 'ดู';

  @override
  String cardProductsViewAt(String store) {
    return 'ดูที่ $store';
  }

  @override
  String connectedAccountNumbered(int n) {
    return 'บัญชี $n';
  }

  @override
  String get fullAppNeeded =>
      'ต้องใช้แอป Linux ตัวเต็ม (AppImage หรือ tar.gz) จาก casama.ai';

  @override
  String get fullAppNeededShort => 'แอปตัวเต็ม';

  @override
  String get snapMicNotAllowed =>
      'Casama ยังใช้ไมโครโฟนไม่ได้ อนุญาตใน App Center → Casama → Permissions หรือรัน: snap connect casama:audio-record';

  @override
  String get pinBot => 'ปักหมุด';

  @override
  String get unpinBot => 'เลิกปักหมุด';

  @override
  String get maxPinnedBots => 'คุณปักหมุดบอตได้สูงสุด 4 ตัว';

  @override
  String get navInbox => 'กล่องข้อความ';

  @override
  String needsYouUpdatesSuffix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n อัปเดต',
    );
    return '· $_temp0';
  }

  @override
  String askBotPlaceholder(String name) {
    return 'ถาม $name';
  }

  @override
  String get mentionTip => 'พิมพ์ @ เพื่อกล่าวถึงบอตหรือแอปอื่น';

  @override
  String get topicsSheetTitle => 'หัวข้อ';

  @override
  String get workingEllipsis => 'กำลังทำงาน…';

  @override
  String get settingsNotificationsTitle => 'การแจ้งเตือนและอีเมล';

  @override
  String get settingsNotificationsRow =>
      'เวลาเงียบ พุชแจ้งเตือน และอีเมลอัปเดต';

  @override
  String get settingsSecurityRow =>
      'บัญชี การยืนยันสองขั้นตอน พาสคีย์ และล็อกแอป';

  @override
  String get settingsAdvancedRow =>
      'คอมพิวเตอร์ ข้อมูลลับ คีย์ อุปกรณ์ และตัวเลือกแชต';

  @override
  String get settingsAdvancedInfraSection => 'โครงสร้างพื้นฐานและคีย์';

  @override
  String get settingsAdvancedDevicesSection => 'อุปกรณ์และหน้าจอใช้งาน';

  @override
  String get settingsAdvancedChatSection => 'พฤติกรรมแชตและแอป';

  @override
  String get settingsSandboxProviderTitle => 'ผู้ให้บริการ Sandbox';

  @override
  String get settingsSandboxProviderRow =>
      'เลือกว่าจะให้คอมพิวเตอร์ของบอตรันที่ไหน หรือนำคีย์ API ของคุณเองมาใช้';

  @override
  String get reachabilityOfflineTitle => 'เชื่อมต่อเซิร์ฟเวอร์ไม่ได้';

  @override
  String get reachabilityDockerTitle => 'Docker ไม่ได้ทำงานอยู่';

  @override
  String get reachabilityReconnecting => 'กำลังเชื่อมต่อใหม่…';

  @override
  String get reachabilityBackOnline => 'กลับมาออนไลน์แล้ว';

  @override
  String get reachabilityOfflineHint => 'กำลังลองใหม่อัตโนมัติ';

  @override
  String get reachabilityDockerHint =>
      'เปิด Docker เพื่อเริ่มต้นเซิร์ฟเวอร์ของคุณ';

  @override
  String get reachabilityServerOfflineHint =>
      'ตรวจดูว่าคอมพิวเตอร์หลักเปิดทำงานอยู่';

  @override
  String get reachabilityRetry => 'ลองใหม่';

  @override
  String get liveTrayWaitingForYou => 'รอคุณอยู่';

  @override
  String get liveTrayThinking => 'กำลังคิด…';

  @override
  String liveTrayReplyHint(String name) {
    return 'ตอบ $name…';
  }

  @override
  String get liveTrayStop => 'หยุด';

  @override
  String get liveTrayNoMessages => 'ยังไม่มีข้อความ';

  @override
  String get liveTrayExpand => 'แสดงข้อความล่าสุด';

  @override
  String get liveTrayCollapse => 'ซ่อนข้อความล่าสุด';

  @override
  String liveTrayOpening(String target) {
    return 'กำลังเปิด $target';
  }

  @override
  String liveTrayClicking(String target) {
    return 'กำลังคลิก $target';
  }

  @override
  String get liveTrayTyping => 'กำลังพิมพ์…';

  @override
  String get liveTrayReadingPage => 'กำลังอ่านหน้าเว็บ';

  @override
  String liveTrayPressing(String key) {
    return 'กำลังกด $key';
  }

  @override
  String get liveTrayUsingDesktop => 'กำลังใช้เดสก์ท็อป';

  @override
  String get appBrowserModeAuto => 'อัจฉริยะ (แนะนำ)';

  @override
  String get appBrowserModeAutoHelp =>
      'ใช้อุปกรณ์นี้เมื่อคุณอยู่ที่หน้าเดสก์ท็อป หรือเมื่อเว็บไซต์ต้องการคุณ และใช้คอมพิวเตอร์ของบอตสำหรับกิจวัตรและงานเบื้องหลัง';

  @override
  String get sidePanelBrowser => 'เบราว์เซอร์';

  @override
  String get liveStatusWorking => 'กำลังทำงาน';

  @override
  String get liveStatusInControl => 'กำลังควบคุมอยู่';

  @override
  String get liveStatusInteractive => 'โต้ตอบได้';

  @override
  String get appBrowserRequestMobileSite => 'ขอเว็บไซต์เวอร์ชันมือถือ';

  @override
  String get appBrowserRequestDesktopSite => 'ขอเว็บไซต์เวอร์ชันเดสก์ท็อป';

  @override
  String appBrowserRememberedFor(String host) {
    return 'จำค่าไว้สำหรับ $host';
  }

  @override
  String get appBrowserPageZoom => 'ซูมหน้าเว็บ';

  @override
  String get appBrowserFindInPageItem => 'ค้นหาในหน้านี้';

  @override
  String get appBrowserFindInPage => 'ค้นหาในหน้านี้';

  @override
  String get appBrowserCopyLink => 'คัดลอกลิงก์';

  @override
  String get appBrowserLinkCopied => 'คัดลอกลิงก์แล้ว';

  @override
  String get appBrowserSharePage => 'แชร์หน้าเว็บ';

  @override
  String get appBrowserOpenInSystemBrowser => 'เปิดในเบราว์เซอร์ของระบบ';

  @override
  String appBrowserClearDataFor(String host) {
    return 'ล้างข้อมูลสำหรับ $host…';
  }

  @override
  String appBrowserClearDataForTitle(String host) {
    return 'ล้างข้อมูลสำหรับ $host';
  }

  @override
  String get appBrowserSettingsItem => 'การตั้งค่าเบราว์เซอร์';

  @override
  String get appBrowserClearBrowserData => 'ล้างข้อมูลเบราว์เซอร์';

  @override
  String get appBrowserClearCache => 'ล้างแคช';

  @override
  String get appBrowserClearCacheHelp =>
      'แก้ปัญหาหน้าเว็บแสดงผลเก่า โดยยังเข้าสู่ระบบค้างไว้';

  @override
  String get appBrowserClearCookies => 'ล้างคุกกี้และการเข้าสู่ระบบ';

  @override
  String get appBrowserClearCookiesHelp => 'ออกจากระบบทุกเว็บไซต์';

  @override
  String get appBrowserClearStorage => 'ล้างพื้นที่เก็บข้อมูลของเว็บไซต์';

  @override
  String get appBrowserClearStorageHelp =>
      'Local storage, IndexedDB และ service workers';

  @override
  String get appBrowserClearEverything => 'ล้างทั้งหมด';

  @override
  String appBrowserClearEverythingHelp(String site) {
    return 'แคช คุกกี้ และพื้นที่เก็บข้อมูลสำหรับ $site';
  }

  @override
  String get appBrowserOptions => 'ตัวเลือกเบราว์เซอร์';

  @override
  String appBrowserExternalBlocked(String scheme) {
    return 'บล็อกการเปิดแอปภายนอก ($scheme://)';
  }

  @override
  String get appBrowserOpenAnyway => 'เปิด';

  @override
  String get appBrowserUserAgent => 'User-Agent';

  @override
  String get appBrowserCustomUserAgent => 'User-Agent แบบกำหนดเอง';

  @override
  String get appBrowserDefaultZoom => 'การซูมหน้าเว็บเริ่มต้น';

  @override
  String get appBrowserPageAppearance => 'ลักษณะหน้าเว็บ';

  @override
  String get appBrowserFollowCasama => 'ตามธีม Casama';

  @override
  String get appBrowserMediaAutoplay => 'การเล่นสื่ออัตโนมัติ';

  @override
  String get appBrowserAutoplayRequireTap => 'ต้องแตะเพื่อเล่น';

  @override
  String get appBrowserAutoplayAllowMuted => 'อนุญาตเมื่อปิดเสียง';

  @override
  String get appBrowserDisplayIdentity => 'การแสดงผลและข้อมูลระบุตัวตน';

  @override
  String get appBrowserDefaultSitesHelp =>
      'ค่าเริ่มต้นสำหรับทุกเว็บไซต์ (สลับแยกตามเว็บไซต์ได้ในเมนูเบราว์เซอร์)';

  @override
  String get appBrowserPrivacyContent => 'ความเป็นส่วนตัวและเนื้อหา';

  @override
  String get appBrowserBlockExternal => 'บล็อกลิงก์เปิดแอปภายนอก';

  @override
  String get appBrowserBlockExternalHelp =>
      'ป้องกันไม่ให้เว็บไซต์เปลี่ยนเส้นทางออกจาก Casama ไปยังแอปอื่น';

  @override
  String get appBrowserBlockPopups => 'บล็อกป๊อปอัป';

  @override
  String get appBrowserPopupsBlocked => 'บล็อกป๊อปอัปอยู่';

  @override
  String get appBrowserPopupsSameTab => 'ป๊อปอัปเปิดในแท็บเดียวกัน';

  @override
  String get appBrowserJavaScript => 'JavaScript';

  @override
  String get appBrowserJavaScriptHelp =>
      'จำเป็นสำหรับให้บอตอ่านและโต้ตอบกับหน้าเว็บ';

  @override
  String get appBrowserBlockThirdPartyCookies => 'บล็อกคุกกี้บุคคลที่สาม';

  @override
  String get appBrowserBlockThirdPartyCookiesHelp =>
      'จำกัดการติดตามข้ามเว็บไซต์';

  @override
  String get appBrowserSiteOverrides => 'การตั้งค่าเฉพาะเว็บไซต์';

  @override
  String get appBrowserResetOverride => 'รีเซ็ตการตั้งค่าเฉพาะเว็บ';

  @override
  String get sessionExpiredMessage =>
      'เซสชันของคุณหมดอายุแล้วหรือต้องเข้าสู่ระบบใหม่';

  @override
  String get outOfCreditsUnavailableTitle => 'เครดิตฟรีใช้งานไม่ได้';

  @override
  String get outOfCreditsUnavailableBody =>
      'คุณเพิ่มคีย์โมเดลของคุณเอง อัปเกรด หรือติดต่อฝ่ายสนับสนุนเพื่อขอความช่วยเหลือได้';

  @override
  String get liveClearBrowserData => 'ล้างข้อมูลเบราว์เซอร์…';

  @override
  String get liveGoToUrl => 'ไปที่ URL';

  @override
  String get liveGoToUrlHelp => 'เปิดที่อยู่นี้ในเบราว์เซอร์ของคอมพิวเตอร์';

  @override
  String get routineTriggerListening => 'กำลังรอรับเหตุการณ์';

  @override
  String get routineTriggerSettingUp => 'กำลังตั้งค่า…';

  @override
  String get routineTriggerRemoving => 'กำลังนำออก';

  @override
  String get routineConditionLabel => 'เฉพาะเมื่อ… (ไม่บังคับ)';

  @override
  String get routineConditionHintVip => 'เช่น บั๊กด่วนของลูกค้า หรือผู้ส่ง VIP';

  @override
  String get routineConditionHintInvoice =>
      'เช่น บั๊กด่วนของลูกค้า หรือใบแจ้งหนี้เกิน \$500';

  @override
  String get routineCooldown => 'ระยะรอระหว่างรอบ';

  @override
  String get routineTestTesting => 'กำลังทดสอบ…';

  @override
  String get routineTestTrigger => 'ทดสอบทริกเกอร์';

  @override
  String get routineTestMatched =>
      'อีเวนต์ทดสอบตรงเงื่อนไข — กิจวัตรนี้จะทำงาน';

  @override
  String routineTestSkipped(String reason) {
    return 'ข้ามอีเวนต์ทดสอบ ($reason)';
  }

  @override
  String get routineRevealSecret => 'ดูรหัสลับ';

  @override
  String get routineSecretCopiedOnce =>
      'คัดลอกรหัสลับสำหรับลงนามไปยังคลิปบอร์ดแล้ว (แสดงครั้งเดียว)';

  @override
  String get routineRotateSecret => 'สร้างรหัสลับใหม่';

  @override
  String get routineSecretRotated =>
      'คัดลอกรหัสลับสำหรับลงนามอันใหม่ไปยังคลิปบอร์ดแล้ว';

  @override
  String get routineRecentEvents => 'เหตุการณ์ล่าสุด';

  @override
  String get routineNoEvents => 'ยังไม่ได้รับเหตุการณ์ใด ๆ';

  @override
  String get routineNudgeEvent =>
      'ตอบสนองทันทีโดยไม่มีรอบการทำงานที่ว่างเปล่า — เปลี่ยนเป็นทริกเกอร์ตามเหตุการณ์ไหม';

  @override
  String get routineNudgeUse => 'ใช้เหตุการณ์';

  @override
  String get routineNoAppTriggers =>
      'เชื่อมต่อแอป (Gmail, GitHub, Slack, Typeform, HubSpot…) ใน แอป เพื่อทริกเกอร์กิจวัตรจากเหตุการณ์แอปแบบเรียลไทม์';

  @override
  String get routineAppEvent => 'เหตุการณ์จากแอป';

  @override
  String get routineDeviceEvent => 'เหตุการณ์จากอุปกรณ์';

  @override
  String get routineTargetPlace => 'ชื่อสถานที่ (เช่น บ้าน, ที่ทำงาน)';

  @override
  String get routineTargetApp => 'ชื่อแอป';

  @override
  String get routineTargetFolder => 'ชื่อโฟลเดอร์ (เช่น Downloads)';

  @override
  String get routineTargetSite => 'โฮสต์ของเว็บไซต์ (เช่น github.com)';

  @override
  String get routineTargetGeneric => 'เป้าหมาย';

  @override
  String get routineFilePattern => 'รูปแบบไฟล์ (ไม่บังคับ เช่น *.pdf)';

  @override
  String get routineWebhookFormat => 'รูปแบบ Webhook';

  @override
  String get routineWebhookStandard => 'Standard Webhooks (แนะนำ)';

  @override
  String get routineWebhookBearer => 'Bearer token';

  @override
  String get sandboxByoTitle => 'นำผู้ให้บริการ Sandbox ของคุณเองมาใช้';

  @override
  String get sandboxByoHelp =>
      'เลือกว่าคอมพิวเตอร์ใหม่ของบอตจะรันที่ไหน คอมพิวเตอร์ที่ใช้คีย์ API ของคุณเองจะถูกเรียกเก็บเงินโดยตรงจากผู้ให้บริการนั้น และใช้ชั่วโมงคอมพิวเตอร์ Casama \$0';

  @override
  String get sandboxByoDisabled =>
      'ขณะนี้ผู้ดูแลเซิร์ฟเวอร์นี้ปิดการนำผู้ให้บริการ Sandbox ของตัวเองมาใช้';

  @override
  String get sandboxRunOn => 'คอมพิวเตอร์ใหม่รันบน';

  @override
  String sandboxDefaultProvider(String provider) {
    return 'ค่าเริ่มต้น ($provider)';
  }

  @override
  String get sandboxHideManualKey => 'ซ่อนช่องกรอกคีย์ API ด้วยตัวเอง';

  @override
  String sandboxConnectWithKey(String provider) {
    return 'หรือเชื่อมต่อด้วยคีย์ API ของ $provider แทน';
  }

  @override
  String get sandboxTestConnection => 'ทดสอบการเชื่อมต่อ';

  @override
  String get sandboxSavedKeep => 'บันทึกไว้แล้ว — เว้นว่างไว้เพื่อใช้ค่าเดิม';

  @override
  String get sandboxAdminTitle => 'ผู้ให้บริการ Sandbox (คอมพิวเตอร์)';

  @override
  String get sandboxAdminAllowOwn =>
      'อนุญาตให้พื้นที่ทำงานนำคีย์ API Sandbox ของตัวเองมาใช้';

  @override
  String get sandboxAdminDefaultProvider =>
      'ผู้ให้บริการเริ่มต้นสำหรับคอมพิวเตอร์ใหม่';

  @override
  String get sandboxAdminDefaultDocker => 'ค่าเริ่มต้น (Docker / .env)';

  @override
  String get sandboxAdminSave => 'บันทึกการตั้งค่า Sandbox';

  @override
  String sandboxSignInWith(String provider) {
    return 'เข้าสู่ระบบด้วย $provider';
  }

  @override
  String sandboxReauthHelp(String provider) {
    return 'การเชื่อมต่อ $provider ของคุณหมดอายุหรือถูกยกเลิกแล้ว เข้าสู่ระบบด้วย $provider อีกครั้งเพื่อรันคอมพิวเตอร์ต่อ';
  }

  @override
  String sandboxConnectedHelp(String provider) {
    return 'Casama รีเฟรชสิทธิ์เข้าถึง $provider ให้โดยอัตโนมัติ ไม่ต้องคัดลอกหรือสลับคีย์ API เอง';
  }

  @override
  String sandboxConnectHelp(String provider) {
    return 'เชื่อมต่อบัญชี $provider ในคลิกเดียวโดยไม่ต้องคัดลอกคีย์ API คุณเลือกได้ว่าจะให้สิทธิ์ใดกับ Casama บ้าง';
  }

  @override
  String sandboxMissingScopes(String scopes) {
    return 'สิทธิ์ที่ขาดไป: $scopes เชื่อมต่อใหม่และคงสิทธิ์เหล่านี้ไว้เพื่อให้ Casama เปิดและหยุดคอมพิวเตอร์ได้';
  }

  @override
  String sandboxWaitingSignIn(String provider) {
    return 'กำลังรอการเข้าสู่ระบบ $provider ในเบราว์เซอร์ของคุณ…';
  }

  @override
  String sandboxReconnectWith(String provider) {
    return 'เชื่อมต่อใหม่ด้วย $provider';
  }

  @override
  String get openLinkInCasama => 'เปิดใน Casama';

  @override
  String limitOfferDaily(String plan, String to, String from) {
    return '$plan: $to ต่อวัน แทน $from';
  }

  @override
  String limitOfferSteps(String plan, int to, int from) {
    return '$plan: $to ขั้นตอนต่อรอบ แทน $from';
  }

  @override
  String limitOfferPerMonth(String price) {
    return '$price / เดือน';
  }

  @override
  String limitOfferGet(String plan) {
    return 'รับ $plan';
  }

  @override
  String limitOfferTry(String plan, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ทดลองใช้ $plan ฟรี $days วัน',
    );
    return '$_temp0';
  }

  @override
  String get limitOfferSeeAll => 'ดูแพ็กเกจทั้งหมด';

  @override
  String appBrowserOtherBotUsing(String bot) {
    return '$bot กำลังใช้เบราว์เซอร์นี้';
  }

  @override
  String appBrowserOtherBotNeedsYou(String bot) {
    return '$bot รอคุณอยู่ในเบราว์เซอร์นี้';
  }

  @override
  String appBrowserOtherBotWantsSite(String site) {
    return 'ต้องการเปิด $site';
  }

  @override
  String appBrowserLastUsedBy(String bot) {
    return 'ใช้ล่าสุดโดย $bot';
  }

  @override
  String appBrowserLastUsedByOn(String bot, String site) {
    return 'ใช้ล่าสุดโดย $bot บน $site';
  }

  @override
  String appBrowserOpenBotChat(String bot) {
    return 'เปิด $bot';
  }

  @override
  String get appBrowserShowPage => 'แสดงหน้าเว็บ';

  @override
  String get screenHeldYouInControl => 'คุณกำลังควบคุมอยู่';

  @override
  String screenHeldHandsBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'คืนการควบคุมอัตโนมัติใน $minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String get screenHeldHandsBackSoon => 'คืนการควบคุมเองในไม่ถึงหนึ่งนาที';

  @override
  String computerInUseOtherChat(String name) {
    return '$name กำลังใช้คอมพิวเตอร์นี้สำหรับแชตอื่น';
  }

  @override
  String get computerErrorSnapshotMissing =>
      'คอมพิวเตอร์กู้คืนสแนปช็อตล่าสุดไม่ได้ กด ลองอีกครั้ง เพื่อเริ่มต้นใหม่';

  @override
  String get computerErrorFileMissing =>
      'ไม่พบไฟล์ที่คอมพิวเตอร์นี้ต้องใช้ กด ลองอีกครั้ง เพื่อเริ่มต้นใหม่';

  @override
  String get updatesManagedByMicrosoftStore =>
      'การอัปเดตจัดการโดย Microsoft Store';

  @override
  String get linuxCloseConfirmTitle => 'ปิด Casama ไหม';

  @override
  String get linuxCloseConfirmBody =>
      'เดสก์ท็อปนี้ไม่มีซิสเต็มเทรย์ ดังนั้นการปิดหน้าต่างนี้จะเป็นการออกจาก Casama บอตที่รันอยู่บนเซิร์ฟเวอร์จะยังทำงานต่อ แต่คุณจะไม่เห็นอัปเดตสดหรือคำถามจนกว่าจะเปิด Casama ขึ้นมาใหม่';

  @override
  String get linuxCloseConfirmCancel => 'เปิดค้างไว้';

  @override
  String get inviteSheetTitle => 'ส่งคำเชิญของคุณ';

  @override
  String get inviteSheetSubtitle => 'เลือกวิธีส่ง';

  @override
  String inviteSheetSubtitleNamed(String name) {
    return 'สำหรับ $name เลือกวิธีส่ง';
  }

  @override
  String get inviteCardHeadline => 'คุณได้รับเชิญให้ใช้ Casama';

  @override
  String inviteCardHeadlineNamed(String name) {
    return '$name, คุณได้รับเชิญให้ใช้ Casama';
  }

  @override
  String inviteCardPerkBonus(String amount) {
    return 'และรับโควตาใช้งานฟรี $amount หลังแชตแรก';
  }

  @override
  String get inviteCardPerkScarce => 'ข้ามคิวรอแล้วเข้าใช้งานได้ทันที';

  @override
  String get inviteCardPerk => 'เพื่อนร่วมทีม AI ที่ช่วยทำงานให้คุณเสร็จ';

  @override
  String get inviteSendWhatsApp => 'WhatsApp';

  @override
  String get inviteSendTelegram => 'Telegram';

  @override
  String get inviteSendMessages => 'ข้อความ';

  @override
  String get inviteSendEmail => 'อีเมล';

  @override
  String get inviteSendMore => 'เพิ่มเติม';

  @override
  String get inviteSendFailed => 'เปิดแอปนั้นไม่ได้ ลองเลือกจาก เพิ่มเติม แทน';

  @override
  String get inviteEmailSubject => 'คำเชิญเข้าสู่ Casama ของคุณ';

  @override
  String get inviteStory => 'แชร์ลงสตอรี';

  @override
  String get inviteStoryHelp => 'รูปภาพพร้อม QR โค้ดของคุณ สำหรับสตอรีและสถานะ';

  @override
  String get inviteQr => 'แสดง QR โค้ด';

  @override
  String get inviteQrHelp => 'สำหรับเพื่อนที่อยู่ข้าง ๆ คุณ';

  @override
  String get inviteContacts => 'จากรายชื่อ';

  @override
  String get inviteContactsHelp =>
      'เลือกเพื่อน ข้อมูลของเพื่อนจะอยู่บนอุปกรณ์นี้เท่านั้น';

  @override
  String get inviteCopyLinkHelp => 'นำไปวางที่ไหนก็ได้';

  @override
  String get inviteWatchFilm => 'ดูวิดีโอแนะนำ Casama';

  @override
  String get inviteStoryHeadline => 'ฉันเก็บคำเชิญ Casama ไว้ให้คุณ';

  @override
  String inviteStoryHeadlineNamed(String name) {
    return '$name, ฉันเก็บคำเชิญ Casama ไว้ให้คุณ';
  }

  @override
  String get inviteStoryScan => 'สแกนเพื่อสมัครใช้งาน';

  @override
  String get inviteStoryShare => 'แชร์รูปภาพ';

  @override
  String get inviteStoryPick => 'ปัดเพื่อเลือกรูปภาพ';

  @override
  String get inviteStoryFailed => 'สร้างรูปภาพไม่ได้ ลองอีกครั้ง';

  @override
  String get inviteQrTitle => 'สแกนเพื่อสมัครใช้งาน Casama';

  @override
  String get inviteQrBody => 'ให้เพื่อนของคุณสแกนด้วยกล้องบนโทรศัพท์ได้เลย';

  @override
  String inviteQrCode(String code) {
    return 'รหัส $code';
  }

  @override
  String get inviteQrShare => 'แชร์ QR โค้ด';

  @override
  String get inviteQrClose => 'ปิด';

  @override
  String inviteContactsTitle(String name) {
    return 'ส่งให้ $name';
  }

  @override
  String get inviteContactsTitlePlain => 'ส่งคำเชิญของคุณ';

  @override
  String get inviteContactsBody =>
      'ชื่อของเพื่อนจะแสดงบนหน้าเว็บคำเชิญ ไม่มีข้อมูลอื่นถูกส่งออกจากอุปกรณ์นี้';

  @override
  String get inviteContactsNone =>
      'รายชื่อนี้ไม่มีหมายเลขโทรศัพท์หรืออีเมล เลือกวิธีส่งอื่น';

  @override
  String get inviteContactsDenied =>
      'Casama ยังดูรายชื่อของคุณไม่ได้ คุณเปิดอนุญาตได้ใน การตั้งค่า';

  @override
  String get inviteContactsOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get inviteStatJoined => 'สมัครใช้งานแล้ว';

  @override
  String get inviteStatQualified => 'ผ่านเกณฑ์แล้ว';

  @override
  String get inviteStatEarned => 'ได้รับแล้ว';

  @override
  String get inviteStatLeft => 'คำเชิญที่เหลือ';

  @override
  String get settingsFilm => 'ดูวิดีโอแนะนำ Casama';

  @override
  String get settingsWordsFilm =>
      'วิดีโอ แนะนำ หนัง ทัวร์ สาธิต ตัวอย่าง เกี่ยวกับ casama คืออะไร intro video movie tour demo trailer';

  @override
  String get madeWithCasama => 'สร้างด้วย Casama';

  @override
  String get runReelOffer => 'แชร์รีเพลย์';

  @override
  String runReelOfferHint(String bot) {
    return 'สร้างวิดีโอสั้น ๆ จากสิ่งที่ $bot ทำบนหน้าจอ';
  }

  @override
  String runReelSubtitle(String bot) {
    return 'วิดีโอสั้นแบบเร่งความเร็วขณะ $bot ทำงาน';
  }

  @override
  String runReelPrivacy(String bot) {
    return 'วิดีโอนี้แสดงสิ่งที่อยู่บนหน้าจอของ $bot ตรวจสอบให้เรียบร้อยก่อนแชร์';
  }

  @override
  String runReelMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ช่วงเวลา',
    );
    return '$_temp0';
  }

  @override
  String get runReelWide => 'แนวนอน';

  @override
  String get runReelTall => 'แนวตั้ง';

  @override
  String get runReelMake => 'สร้างวิดีโอ';

  @override
  String get runReelSending => 'กำลังส่งรูปภาพ…';

  @override
  String get runReelRendering => 'กำลังสร้างวิดีโอ…';

  @override
  String get runReelReady => 'รีเพลย์ของคุณพร้อมแล้ว';

  @override
  String get runReelShare => 'แชร์';

  @override
  String get runReelSave => 'บันทึก';

  @override
  String runReelShareText(String bot, String link) {
    return 'ดู $bot ทำให้ดูใน Casama มาลองใช้เองสิ: $link';
  }

  @override
  String runReelShareTextNoLink(String bot) {
    return 'ดู $bot ทำให้ดูใน Casama';
  }

  @override
  String get runReelLimit =>
      'สร้างรีเพลย์ครบโควตาของวันนี้แล้ว พรุ่งนี้ค่อยสร้างเพิ่มได้นะ';

  @override
  String get runReelFailed => 'สร้างวิดีโอไม่สำเร็จ ลองอีกครั้งในอีกสักครู่';

  @override
  String get runReelBusy =>
      'ระบบสร้างรีเพลย์กำลังมีคิวแน่น ลองอีกครั้งในอีกสักครู่';

  @override
  String get runReelOffline => 'คุณออฟไลน์อยู่ เชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get runReelUnavailable =>
      'สร้างวิดีโอที่นี่ไม่ได้ คุณจึงแชร์ภาพสุดท้ายแทนได้';

  @override
  String get runReelSharePicture => 'แชร์รูปภาพ';

  @override
  String get runReelTryAgain => 'ลองอีกครั้ง';

  @override
  String shareMomentTitle(String bot) {
    return 'อวดผลงานที่ $bot สร้างให้คนอื่นดูไหม';
  }

  @override
  String get shareMomentSiteBody => 'เว็บไซต์ของคุณออนไลน์แล้ว เปิดดูได้ทุกคน';

  @override
  String shareMomentFileBody(String name) {
    return '$name พร้อมแล้ว';
  }

  @override
  String shareMomentRunBody(String bot, int minutes) {
    return '$bot ทำงานบนหน้าจอไป $minutes นาที แชร์รีเพลย์ให้ดูสิ';
  }

  @override
  String get shareMomentShare => 'แชร์';

  @override
  String get shareMomentNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String shareMomentSiteText(String bot, String url) {
    return '$bot สร้างสิ่งนี้ให้ฉันใน Casama: $url';
  }

  @override
  String shareMomentFileText(String bot) {
    return '$bot สร้างสิ่งนี้ให้ฉันใน Casama';
  }

  @override
  String shareMadeWithCasama(String link) {
    return 'สร้างด้วย Casama: $link';
  }

  @override
  String get setappMembershipTitle => 'Casama บน Setapp';

  @override
  String get setappMembershipRow => 'รวมอยู่ในสมาชิก Setapp ของคุณ';

  @override
  String get setappMembershipIntro =>
      'Casama เป็นส่วนหนึ่งของสมาชิก Setapp ของคุณ จึงไม่ต้องซื้อเพิ่มและไม่ต้องเลือกแพ็กเกจที่นี่';

  @override
  String get setappIncludedTitle => 'สิ่งที่รวมอยู่ในสมาชิกของคุณ';

  @override
  String get setappIncludedLocal =>
      'โมเดลในเครื่อง: รัน Ollama, LM Studio หรือ vLLM บน Mac เครื่องนี้ได้ไม่จำกัดและไม่มีค่าใช้จ่าย';

  @override
  String get setappIncludedKeys =>
      'คีย์ของคุณเอง: ใช้ OpenAI, Anthropic, Gemini หรือ OpenRouter ตามราคาของแต่ละเจ้า';

  @override
  String get setappIncludedSandbox =>
      'Sandbox ของคุณเอง: รันคอมพิวเตอร์ของบอตบนผู้ให้บริการที่คุณจ่ายอยู่แล้ว';

  @override
  String get setappIncludedServer =>
      'เซิร์ฟเวอร์ของคุณเอง: ติดตั้ง Casama บน Mac เครื่องนี้หรือคอมพิวเตอร์เครื่องไหนก็ได้ที่คุณมี ในคลิกเดียว';

  @override
  String get setappIncludedCloud =>
      'โควตาฟรีของ Casama Cloud สำหรับทดลองใช้บอตและคอมพิวเตอร์โดยไม่ต้องตั้งค่าอะไรเลย';

  @override
  String get setappLimitTitle => 'คุณใช้โควตาฟรีของ Casama Cloud หมดแล้ว';

  @override
  String get setappLimitBody =>
      'สมาชิก Setapp ของคุณครอบคลุมตัวแอปอยู่แล้ว ส่วนโควตาฟรีของ Casama Cloud หมดลงชั่วคราว และจะเติมให้อัตโนมัติ หากอยากใช้งานต่อทันที ให้ใช้คีย์โมเดล โมเดลในเครื่อง หรือเซิร์ฟเวอร์ของคุณเอง';

  @override
  String setappLimitBodyReason(String reason) {
    return '$reason สมาชิก Setapp ของคุณครอบคลุมตัวแอปอยู่แล้ว หากอยากใช้งานต่อทันที ให้ใช้คีย์โมเดล โมเดลในเครื่อง หรือเซิร์ฟเวอร์ของคุณเอง';
  }

  @override
  String get setappAddKey => 'เพิ่มคีย์โมเดล';

  @override
  String get setappOwnSandbox => 'ใช้ Sandbox ของคุณเอง';

  @override
  String get setappOwnServer => 'รันเซิร์ฟเวอร์ของคุณเอง';

  @override
  String upgradeBannerTryPlus(int days) {
    return 'ทดลองใช้ Casama Plus ฟรี $days วัน';
  }

  @override
  String get upgradeBannerTryPlusBody =>
      'ความจุรายวันเพิ่มขึ้น 20 เท่า บอต 10 ตัว และเวลาคอมพิวเตอร์บนคลาวด์ 30 ชม.';

  @override
  String get upgradeBannerPlus => 'อัปเกรดเป็น Casama Plus';

  @override
  String get upgradeBannerPlusBody =>
      'ความจุรายวันมากขึ้น บอตสูงสุด 10 ตัว และเวลาคอมพิวเตอร์บนคลาวด์';

  @override
  String get paywallHeroLimitTitle => 'ไปต่อได้ด้วยพื้นที่รายวันที่มากขึ้น';

  @override
  String paywallHeroLimitSubtitleTrial(String plan, int days) {
    return '$plan ช่วยเพิ่มขีดจำกัดรายวันของคุณ พร้อมทดลองใช้ฟรี $days วัน';
  }

  @override
  String paywallHeroLimitSubtitle(String plan) {
    return '$plan ช่วยเพิ่มขีดจำกัดรายวัน เพื่อให้บอตของคุณทำงานที่ใช้เวลานานขึ้นจนเสร็จ';
  }

  @override
  String get paywallHeroOnboardingTitle => 'ปลดล็อกทีม AI เต็มรูปแบบของคุณ';

  @override
  String get paywallHeroOnboardingSubtitle =>
      'ให้บอตของคุณมีคอมพิวเตอร์บนคลาวด์ของตัวเอง กิจวัตรประจำวัน และพื้นที่ทำงานมากขึ้น 20 เท่า';

  @override
  String paywallHeroFeatureTitle(String plan) {
    return 'ปลดล็อกด้วย $plan';
  }

  @override
  String get paywallHeroDefaultTitle => 'พื้นที่มากขึ้นให้บอตของคุณทำงาน';

  @override
  String get paywallHeroDefaultSubtitle =>
      'ขีดจำกัดรายวันที่สูงขึ้น คอมพิวเตอร์บนคลาวด์เฉพาะตัว และกิจวัตรเชิงรุกที่ทำงานขณะคุณไม่อยู่';

  @override
  String paywallFactDailyLimit(String amount) {
    return 'ขีดจำกัดรายวัน $amount/วัน';
  }

  @override
  String paywallFactDailyLimitMultiple(int mult, String amount) {
    return 'ขีดจำกัดรายวัน $mult เท่า ($amount/วัน)';
  }

  @override
  String paywallFactTasks(int count) {
    return '~$count งาน / เดือน';
  }

  @override
  String paywallFactProactive(int count) {
    return 'เชิงรุก $count ตัว';
  }

  @override
  String get paywallDiffHeaderFeature => 'สิ่งที่รวมอยู่';

  @override
  String get paywallDiffHeaderFree => 'ฟรี';

  @override
  String get paywallDiffDailyLimit => 'ขีดจำกัดคลาวด์รายวัน';

  @override
  String get paywallDiffBots => 'บอต';

  @override
  String get paywallDiffComputer => 'คอมพิวเตอร์บนคลาวด์';

  @override
  String get paywallDiffCheckins => 'การทักทายเชิงรุก';

  @override
  String paywallEveryHours(int hours) {
    return 'ทุก $hours ชม.';
  }

  @override
  String get paywallTimelineTitle => 'การทดลองใช้ฟรีทำงานอย่างไร';

  @override
  String get paywallTimelineTodayTitle => 'วันนี้ — ชำระ \$0';

  @override
  String paywallTimelineTodayBody(String plan) {
    return 'เข้าถึง $plan ได้ทันที: ขีดจำกัดรายวันที่สูงขึ้น บอตมากขึ้น และเวลาคอมพิวเตอร์บนคลาวด์';
  }

  @override
  String paywallTimelineMidTitle(int day) {
    return 'วันที่ $day — ไร้ความกดดัน';
  }

  @override
  String get paywallTimelineMidBodyWeb =>
      'ยกเลิกได้ทุกเมื่อใน 1 แตะก่อนหมดช่วงทดลองใช้ โดยไม่ต้องจ่ายอะไรเลย';

  @override
  String get paywallTimelineMidBodyStore =>
      'ยกเลิกได้ทุกเมื่อในการตั้งค่าร้านค้าก่อนต่ออายุ';

  @override
  String paywallTimelineEndTitle(int days) {
    return 'วันที่ $days — แพ็กเกจเริ่มใช้งาน';
  }

  @override
  String paywallTimelineEndBody(String price) {
    return '$price เว้นแต่คุณจะยกเลิกก่อนหน้านี้';
  }

  @override
  String paywallTimelineTrialCapNote(String trialCap, String paidCap) {
    return 'ช่วงทดลองใช้มีเพดานคลาวด์ $trialCap/วัน และ $paidCap/วัน เมื่อสมัครสมาชิกแล้ว';
  }

  @override
  String get paywallTrustTrial =>
      'วันนี้ชำระ \$0 · ยกเลิกได้ทุกเมื่อ · เก็บบอตและประวัติของคุณไว้';

  @override
  String get paywallTrustPaid =>
      'ยกเลิกได้ทุกเมื่อ · เครดิตที่เหลือทบยอดได้ · เก็บประวัติของคุณไว้';

  @override
  String get onboardingSkip => 'ข้าม';

  @override
  String get onboardingNext => 'ถัดไป';

  @override
  String get onboardingGetStarted => 'เลือกเป้าหมายแรกของฉัน';

  @override
  String get onboardingIntroSlide1Title => 'บอตที่มีคอมพิวเตอร์ของตัวเอง';

  @override
  String get onboardingIntroSlide1Body =>
      'Casama ไม่ได้แค่ตอบข้อความ บอตของคุณเปิดเว็บไซต์จริง รันโค้ด และสร้างหน้าเว็บได้บนคอมพิวเตอร์คลาวด์ของตัวเอง';

  @override
  String get onboardingIntroChipBrowser => 'เบราว์เซอร์สด';

  @override
  String get onboardingIntroChipComputer => 'คอมพิวเตอร์บนคลาวด์';

  @override
  String get onboardingIntroChipDocs => 'เอกสารและหน้าเว็บ';

  @override
  String get onboardingIntroSlide2Title => 'เชื่อมต่อกับเครื่องมือจริงของคุณ';

  @override
  String get onboardingIntroSlide2Body =>
      'เชื่อมต่อ Gmail, Calendar, GitHub, Slack หรือ Drive ได้ในแตะเดียว เพื่อให้บอตอ่าน ร่าง และจัดระเบียบงานจริงได้';

  @override
  String get onboardingIntroSlide3Title => 'ทำงานให้คุณแม้ตอนคุณไม่อยู่';

  @override
  String get onboardingIntroSlide3Body =>
      'ตั้งค่าสรุปยามเช้า การติดตามราคา หรือการตรวจกล่องข้อความเพียงครั้งเดียว ทีมของคุณจะรันตามตารางและแจ้งเตือนเมื่อมีเรื่องสำคัญ';

  @override
  String get onboardingIntroChipBrief => 'สรุปยามเช้า';

  @override
  String get onboardingIntroChipPrice => 'ติดตามราคา';

  @override
  String get onboardingIntroChipInbox => 'ตรวจกล่องข้อความ';

  @override
  String get onboardingGoalTitle => 'อยากให้บอตตัวแรกช่วยเรื่องอะไร?';

  @override
  String get onboardingGoalSubtitle =>
      'เลือกหนึ่งข้อเพื่อให้เราตั้งค่างานเริ่มต้นให้คุณ คุณทำทั้งหมดนี้ได้ทุกเมื่อ';

  @override
  String get onboardingGoalMorningTitle => 'จัดการวันและกล่องข้อความของฉัน';

  @override
  String get onboardingGoalMorningBody =>
      'สรุปตอนเช้า เตรียมปฏิทิน และสรุปอีเมล';

  @override
  String get onboardingGoalResearchTitle => 'ท่องเว็บและค้นคว้าให้ฉัน';

  @override
  String get onboardingGoalResearchBody =>
      'เปรียบเทียบตัวเลือก เช็กเว็บจริง และติดตามราคา';

  @override
  String get onboardingGoalBuildTitle => 'สร้างหน้าเว็บ เอกสาร และโค้ด';

  @override
  String get onboardingGoalBuildBody => 'สร้างสไลด์ เว็บไซต์ สคริปต์ และ PDF';

  @override
  String get onboardingGoalOrganizeTitle => 'จัดระเบียบชีวิตของฉัน';

  @override
  String get onboardingGoalOrganizeBody =>
      'การเตือนความจำ การเดินทาง พัสดุ และสิ่งที่ต้องทำประจำวัน';

  @override
  String get postValueOfferTitle =>
      'ชอบไหม? ให้บอตของคุณมีพื้นที่เพิ่มขึ้น 20 เท่า';

  @override
  String postValueOfferSubtitle(int days) {
    return 'แพ็กเกจฟรีรวม \$0.25/วัน ทดลองใช้ Plus ฟรี $days วันเพื่อปลดล็อกทีมเต็มรูปแบบ';
  }

  @override
  String get postValueOfferSubtitleNoTrial =>
      'แพ็กเกจฟรีรวม \$0.25/วัน อัปเกรดเป็น Plus เพื่อปลดล็อกทีมเต็มรูปแบบ';

  @override
  String get postValueOfferBullet1 =>
      'ความจุรายวันสูงขึ้น 20 เท่า (\$5/วัน, \$1/วัน ระหว่างทดลองใช้)';

  @override
  String get postValueOfferBullet1NoTrial =>
      'ความจุรายวันสูงขึ้น 20 เท่า (\$5/วัน เทียบกับ \$0.25/วัน ในแพ็กเกจฟรี)';

  @override
  String get postValueOfferBullet2 =>
      'คอมพิวเตอร์บนคลาวด์และเบราว์เซอร์สด 30 ชั่วโมงทุกเดือน';

  @override
  String get postValueOfferBullet3 =>
      'บอตสูงสุด 10 ตัวและกิจวัตรเชิงรุกทุก 3 ชั่วโมง';

  @override
  String postValueOfferPrimaryTrial(int days) {
    return 'เริ่มทดลองใช้ฟรี $days วัน';
  }

  @override
  String get postValueOfferPrimary => 'ดูแพ็กเกจ Plus';

  @override
  String get postValueOfferSecondary => 'ใช้งานฟรีต่อไป';

  @override
  String get usagePillTryPlus => 'ลอง Plus';

  @override
  String get usagePillUpgrade => 'อัปเกรด';

  @override
  String usagePillNearCap(int pct) {
    return 'วันนี้ $pct% · ลอง Plus';
  }

  @override
  String usagePillNearCapNoTrial(int pct) {
    return 'วันนี้ $pct% · อัปเกรด';
  }

  @override
  String get firstReplyConnectNudge =>
      'เชื่อมต่อ Gmail หรือ Calendar เพื่อให้บอตทำงานร่วมกับตารางเวลาจริงของคุณ';

  @override
  String get firstReplyConnectAction => 'เชื่อมต่อแอป';

  @override
  String upgradePromptTryTier(String tier, int days) {
    return 'ทดลองใช้ $tier ฟรี $days วัน';
  }

  @override
  String get onboardingIntroChipApprovals => 'ถามก่อนลงมือ';

  @override
  String get onboardingWatchOverview => 'ดูภาพรวม 60 วินาที';

  @override
  String onboardingWatchDemo(int seconds) {
    return 'ดูเดโม $seconds วินาที';
  }

  @override
  String get notificationsPrimerContextualBody =>
      'คุณจะได้รับการแจ้งเตือนเมื่อบอตทำงานเสร็จ รันกิจวัตร หรือต้องการให้คุณอนุมัติ';

  @override
  String get paywallContinueFree => 'ใช้งานแบบฟรีต่อ';

  @override
  String get paywallHeroGoalMorningTitle =>
      'ให้สรุปข่าวตอนเช้าและกล่องจดหมายทำงานอัตโนมัติ';

  @override
  String get paywallHeroGoalResearchTitle =>
      'ให้บอทของคุณท่องเว็บสดได้ 30 ชั่วโมง';

  @override
  String get paywallHeroGoalBuildTitle =>
      'สร้างและเผยแพร่ด้วยโควตารายวันที่มากขึ้น 20 เท่า';

  @override
  String get paywallHeroGoalOrganizeTitle => 'จัดระเบียบทั้งสัปดาห์ให้ราบรื่น';

  @override
  String get starterCapDailyRoutine => 'กิจวัตร';

  @override
  String get starterCapConnectsGmail => 'Gmail';

  @override
  String get starterCapGoogleCalendar => 'ปฏิทิน';

  @override
  String get starterCapLiveBrowser => 'เบราว์เซอร์สด';

  @override
  String get starterCapPriceWatch => 'ติดตามราคา';

  @override
  String get starterCapDeepResearch => 'ค้นคว้า';

  @override
  String get starterCapLiveWebsite => 'เว็บไซต์';

  @override
  String get starterCapSlidesPdf => 'สไลด์';

  @override
  String get starterCapConnectsGithub => 'GitHub';

  @override
  String get starterCapSmartReminders => 'ตั้งเวลา';

  @override
  String get starterCrewsCardTitle => 'สำรวจชุดเริ่มต้น';

  @override
  String get starterCrewsCardSubtitle =>
      'เพิ่มบอตสำเร็จรูปสำหรับงาน การค้นคว้า หรือชีวิตประจำวัน';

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
  String get paywallCoreBestValue => 'คุ้มค่าที่สุด';

  @override
  String paywallCoreSavePercent(int percent) {
    return 'ประหยัด $percent%';
  }

  @override
  String get paywallCoreTrialToggleOn => 'เปิดใช้งานช่วงทดลองใช้ฟรีแล้ว';

  @override
  String get paywallCoreTrialToggleOff => 'เปิดใช้งานช่วงทดลองใช้ฟรี';

  @override
  String get paywallCoreMorePlans => 'แผนเพิ่มเติม';

  @override
  String get paywallCoreFewerPlans => 'แสดงแผนน้อยลง';

  @override
  String get paywallCoreCancelAnytime => 'ยกเลิกได้ทุกเมื่อ';

  @override
  String paywallCoreTrialFreeShort(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ฟรี $days วัน',
      one: 'ฟรี 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String paywallCorePricePerWeek(String price) {
    return '$price/สัปดาห์';
  }

  @override
  String paywallCorePricePerMonth(String price) {
    return '$price/เดือน';
  }

  @override
  String paywallCorePricePerYear(String price) {
    return '$price/ปี';
  }

  @override
  String paywallCoreStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เริ่มทดลองใช้ฟรี $days วัน',
      one: 'เริ่มทดลองใช้ฟรี 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String get paywallCoreStartTrialGeneric => 'เริ่มทดลองใช้ฟรี';

  @override
  String paywallCoreCtaTrialTerms(String zero, String price) {
    return 'วันนี้ $zero จากนั้น $price ยกเลิกได้ทุกเมื่อ';
  }

  @override
  String paywallCoreCtaRenewingTerms(String price) {
    return '$price ยกเลิกได้ทุกเมื่อ';
  }

  @override
  String get paywallCoreTimelineToday => 'วันนี้';

  @override
  String get paywallCoreTimelineTodayBody => 'ปลดล็อกการเข้าถึงทั้งหมดแล้ว';

  @override
  String paywallCoreTimelineDay(int day) {
    return 'วันที่ $day';
  }

  @override
  String paywallCoreTimelineBillingBody(String price) {
    return 'เรียกเก็บ $price ยกเลิกก่อนหน้านั้นเพื่อไม่ต้องจ่าย';
  }

  @override
  String get paywallCorePrivacy => 'ความเป็นส่วนตัว';

  @override
  String get paywallCoreTerms => 'ข้อกำหนด';

  @override
  String get paywallCoreDisclosureFreeTier =>
      'ฟีเจอร์พื้นฐานใช้งานได้ฟรี ต้องชำระเงินเฉพาะฟีเจอร์พรีเมียมเท่านั้น';

  @override
  String paywallCoreDisclosure(
    String charge,
    String price,
    String cancellation,
  ) {
    return '$charge การสมัครสมาชิกจะต่ออายุอัตโนมัติในราคา $price เว้นแต่จะยกเลิกก่อนสิ้นสุดช่วงทดลองใช้ฟรีหรือรอบบิลปัจจุบัน คุณสามารถยกเลิกได้ทุกเมื่อผ่าน $cancellation เพื่อหลีกเลี่ยงการเรียกเก็บเงินครั้งถัดไป ราคาต่อวันหรือราคาเทียบเท่าอื่น ๆ ใช้เพื่อเปรียบเทียบเท่านั้น โดยจะเรียกเก็บเงินเต็มจำนวนตามรอบบิลที่ระบุไว้ข้างต้น';
  }

  @override
  String paywallCoreDisclosureTrialCharge(int days, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'ทดลองใช้ฟรี $days วัน จากนั้น $price ไม่มีการเรียกเก็บเงินระหว่างช่วงทดลองใช้ฟรี',
      one:
          'ทดลองใช้ฟรี 1 วัน จากนั้น $price ไม่มีการเรียกเก็บเงินระหว่างช่วงทดลองใช้ฟรี',
    );
    return '$_temp0';
  }

  @override
  String paywallCoreDisclosurePurchaseCharge(String price) {
    return 'ระบบจะเรียกเก็บเงิน $price ตั้งแต่เวลาที่ซื้อ';
  }

  @override
  String paywallCoreCancelStore(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'app_store': 'การตั้งค่าการสมัครใช้บริการ App Store ของคุณ',
      'google_play': 'การจัดการการสมัครใช้บริการใน Google Play',
      'other': 'การตั้งค่าการสมัครใช้บริการของร้านค้า',
    });
    return '$_temp0';
  }

  @override
  String get defaultAssistant => 'ผู้ช่วยเริ่มต้น';

  @override
  String get defaultAssistantHelp =>
      'ตั้งค่า Casama เป็นผู้ช่วย AI เริ่มต้นบน Android';

  @override
  String get defaultAssistantActive =>
      'Casama เป็นผู้ช่วยดิจิทัลเริ่มต้นของคุณ';
}
