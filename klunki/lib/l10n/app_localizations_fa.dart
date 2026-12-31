// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Klunki';

  @override
  String get appSubtitle => 'مجموعه بازی';

  @override
  String get menuLanguage => 'زبان';

  @override
  String get languagePickerTitle => 'انتخاب زبان';

  @override
  String get languageSystem => 'زبان سیستم';

  @override
  String get menuChooseGame => 'یک بازی انتخاب کن';

  @override
  String get menuDebugConsole => 'کنسول اشکال‌زدایی';

  @override
  String get menuGameConnect4 => 'چهار در یک ردیف';

  @override
  String get menuGameMuehle => 'دوز نُه‌مهره';

  @override
  String get menuGameQuartettTrumpf => 'کوارتت (مقایسه)';

  @override
  String get menuGameQuartettSets => 'کوارتت (دسته‌ها)';

  @override
  String get menuGameSchiffe => 'نبرد دریایی';

  @override
  String get menuDescConnect4 => 'چهار در یک ردیف – افقی، عمودی یا مورب.';

  @override
  String get menuDescMuehle => 'ردیف‌های سه‌تایی بساز و مهره‌های حریف را بگیر.';

  @override
  String get menuDescQuartettTrumpf =>
      'مقدارها را مقایسه کنید – مقدار بهتر هر دو کارت را می‌برد.';

  @override
  String get menuDescQuartettSets =>
      'کارت بخواه و دسته‌های کامل چهارتایی جمع کن.';

  @override
  String get menuDescSchiffe => 'ناوگان‌تان را پنهان کنید و به نوبت شلیک کنید.';

  @override
  String get menuSectionNetwork => 'بازی با دستگاه‌های دیگر';

  @override
  String get menuPlayOnOneDevice => 'روی یک دستگاه';

  @override
  String get menuPlayWithOthers => 'با دیگران';

  @override
  String get hotSeatPassDeviceHint =>
      'دستگاه را دست‌به‌دست می‌کنید – چیزهای پنهان مخفی می‌مانند.';

  @override
  String get roomStartSubtitle => 'بقیه با کد اتاق می‌آیند';

  @override
  String get roomJoinSubtitle => 'کد را اسکن یا تایپ کن';

  @override
  String get roomAdvanced => 'پیشرفته';

  @override
  String get roomDirectWaitingHint =>
      'بقیه «ورود به اتاق» را می‌زنند و این کد QR را اسکن می‌کنند. دستگاه‌های همان Wi-Fi اتاق را در «اتاق‌های نزدیک» هم پیدا می‌کنند.';

  @override
  String get roomViaRelay => 'باز کردن اتاق از راه سرور';

  @override
  String get roomViaRelayHelper =>
      'با کد اتاق، برای بازیکنان در مرورگر هم. به یک سرور نیاز دارد (مثلاً رایانه‌ای که «klunki relay» روی آن اجرا شود). وقتی خاموش است، اتاق روی همین دستگاه اجرا می‌شود و دستگاه‌های همان Wi-Fi خودشان آن را پیدا می‌کنند.';

  @override
  String get roomTypeCode => 'تایپ کد اتاق';

  @override
  String shellToMove(String player) {
    return 'نوبت $player';
  }

  @override
  String shellHasWon(String player) {
    return '$player برنده شد';
  }

  @override
  String get shellYourTurn => 'نوبت توست';

  @override
  String shellWaitingFor(String player) {
    return 'در انتظار $player…';
  }

  @override
  String get shellYouHaveWon => 'تو برنده شدی';

  @override
  String get shellDraw => 'مساوی';

  @override
  String shellWins(String player) {
    return '$player می‌برد!';
  }

  @override
  String get shellYouWin => 'تو می‌بری!';

  @override
  String get shellMenu => 'منو';

  @override
  String get shellPlayAgain => 'دوباره';

  @override
  String get shellUndo => 'برگرداندن حرکت';

  @override
  String get shellTakeBack => 'برگشت';

  @override
  String get undoAllowedSetting => 'اجازهٔ برگشت حرکت';

  @override
  String get shellNewGame => 'بازی جدید';

  @override
  String get shellNewGameTitle => 'بازی جدید؟';

  @override
  String get shellNewGameBody => 'بازی فعلی رها می‌شود.';

  @override
  String get shellCancel => 'لغو';

  @override
  String get shellRestart => 'شروع دوباره';

  @override
  String get shellMoves => 'حرکت‌ها';

  @override
  String get shellNoMoves => 'هنوز حرکتی نیست.';

  @override
  String shellHistoryEntry(String player, String move) {
    return '$player: $move';
  }

  @override
  String shellHandoverPass(String player) {
    return 'دستگاه را به $player بده';
  }

  @override
  String shellHandoverContinue(String player) {
    return 'من $player هستم – ادامه';
  }

  @override
  String connect4Column(int column) {
    return 'ستون $column';
  }

  @override
  String get connect4HintTapColumn => 'روی یک ستون بزن';

  @override
  String get muehlePhasePlacing => 'چیدن';

  @override
  String get muehlePhaseMoving => 'حرکت';

  @override
  String get muehlePhaseFlying => 'پرش';

  @override
  String muehleMovePlace(int point) {
    return 'می‌گذارد روی $point';
  }

  @override
  String muehleMoveRemove(int point) {
    return 'مهرهٔ $point را برمی‌دارد';
  }

  @override
  String muehleMoveMove(int from, int to) {
    return 'حرکت $from→$to';
  }

  @override
  String muehleMoveFly(int from, int to) {
    return 'پرش $from→$to';
  }

  @override
  String muehleHintRemove(String player) {
    return 'دوز! یک مهره از $player بردار';
  }

  @override
  String get muehleHintPlace => 'یک مهره بگذار';

  @override
  String get muehleHintTarget =>
      'مقصد را انتخاب کن (یا برای لغو دوباره روی مهره بزن)';

  @override
  String get muehleHintSelectFly => 'مهره‌ای برای پرش انتخاب کن';

  @override
  String get muehleHintSelectMove => 'مهره‌ای برای حرکت انتخاب کن';

  @override
  String muehlePointEmpty(int point) {
    return 'خانهٔ $point، خالی';
  }

  @override
  String muehlePointOwned(int point, String player) {
    return 'خانهٔ $point، $player';
  }

  @override
  String muehleCounts(int hand, int board) {
    return 'در دست: $hand · روی صفحه: $board';
  }

  @override
  String muehleCaptured(int count) {
    return 'گرفته‌شده: $count';
  }

  @override
  String get quartettNoGame => 'بازی کوارتت نیست';

  @override
  String get quartettContinue => 'ادامه';

  @override
  String get quartettHigherWins => 'بیشتر می‌برد';

  @override
  String get quartettLowerWins => 'کمتر می‌برد';

  @override
  String get quartettCardBack => 'کوارتت';

  @override
  String quartettCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return '$_temp0';
  }

  @override
  String quartettPlayerCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return '$player: $_temp0';
  }

  @override
  String quartettTrumpfMovePick(String stat) {
    return '$stat را انتخاب می‌کند';
  }

  @override
  String get quartettTrumpfHintPick => 'یکی از ویژگی‌های کارتت را انتخاب کن';

  @override
  String quartettTrumpfPot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return 'پاتیل: $_temp0';
  }

  @override
  String quartettTrumpfOpponentStack(String player) {
    return 'دستهٔ $player';
  }

  @override
  String quartettTrumpfYourCard(String player) {
    return 'کارت تو ($player)';
  }

  @override
  String get quartettTrumpfTie => 'مساوی – دور تعیین‌کننده!';

  @override
  String quartettTrumpfWinsTrick(String player) {
    return '$player این دور را می‌برد';
  }

  @override
  String get quartettTrumpfOutcomeWin => 'می‌برد';

  @override
  String get quartettTrumpfOutcomeLose => 'می‌بازد';

  @override
  String get quartettTrumpfOutcomeTie => 'مساوی';

  @override
  String quartettTrumpfSideOutcome(String player, String outcome) {
    return '$player – $outcome';
  }

  @override
  String quartettTrumpfPicked(String player, String stat) {
    return '$player $stat را انتخاب می‌کند';
  }

  @override
  String quartettTrumpfPotAgain(int count, String player) {
    return 'کارت‌ها به پاتیل می‌روند (اکنون $count)، $player دوباره انتخاب می‌کند';
  }

  @override
  String quartettTrumpfHintWaiting(String player) {
    return '$player انتخاب می‌کند …';
  }

  @override
  String get quartettTrumpfLastTrick => 'دور قبلی';

  @override
  String quartettTrumpfGraceSeconds(int seconds) {
    return 'ادامه تا $seconds ثانیه';
  }

  @override
  String quartettTrumpfQueuedPick(String player, String stat) {
    return '$player انتخاب کرد: $stat';
  }

  @override
  String quartettTrumpfNextPicker(String player) {
    return 'انتخاب بعدی با $player';
  }

  @override
  String quartettTrumpfPicksAgain(String player) {
    return '$player دوباره انتخاب می‌کند';
  }

  @override
  String quartettTrumpfContinuePicker(String player) {
    return 'ادامه – $player انتخاب می‌کند';
  }

  @override
  String get quartettTrumpfYouPickNext => 'انتخاب بعدی با توست';

  @override
  String quartettTrumpfTricksBehind(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دور دیگر',
      one: 'یک دور دیگر',
    );
    return '$_temp0';
  }

  @override
  String quartettTrumpfHandoverReason(String player) {
    return '$player این دور را برد';
  }

  @override
  String quartettTrumpfChooseOwn(int count) {
    return 'فقط $count کارت برایت مانده – یکی را انتخاب کن.';
  }

  @override
  String quartettTrumpfChooseDefend(String player, String stat) {
    return '$player $stat را بازی می‌کند. کارتت را انتخاب کن.';
  }

  @override
  String get quartettTrumpfMoveChoose => 'یک کارت انتخاب می‌کند';

  @override
  String quartettTrumpfHintDefending(String player) {
    return '$player یک کارت انتخاب می‌کند …';
  }

  @override
  String get quartettSetsHit => 'دارد';

  @override
  String get quartettSetsMiss => 'ندارد';

  @override
  String quartettSetsMoveAsk(String card, String result) {
    return '$card را می‌خواهد: $result';
  }

  @override
  String quartettSetsMoveAskQuartet(String card, String result, String set) {
    return '$card را می‌خواهد: $result – کوارتت $set';
  }

  @override
  String quartettSetsHintContinue(String player) {
    return 'روی «ادامه» بزن و دستگاه را به $player بده';
  }

  @override
  String get quartettSetsHintAsk => 'روی کارت گم‌شده بزن تا آن را بخواهی';

  @override
  String get quartettSetsNoQuartet => 'هنوز کوارتتی نیست';

  @override
  String quartettSetsStock(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return 'دسته: $_temp0';
  }

  @override
  String quartettSetsScore(String nameA, String nameB, int a, int b) {
    return 'کوارتت‌ها $nameA $a : $b $nameB';
  }

  @override
  String quartettSetsOtherAsked(String player, String card, String result) {
    return '$player $card را می‌خواهد: $result';
  }

  @override
  String quartettSetsHitGives(String player, String card) {
    return 'دارد! $player $card را به تو می‌دهد';
  }

  @override
  String get quartettSetsMissDraw => 'ندارد – یک کارت برمی‌داری';

  @override
  String get quartettSetsMissEmpty => 'ندارد – دسته خالی است';

  @override
  String get quartettSetsAskAgain => 'می‌توانی دوباره بخواهی.';

  @override
  String quartettSetsNotHeld(String player, String card) {
    return '$player $card را ندارد.';
  }

  @override
  String quartettSetsQuartetLaid(String set) {
    return 'کوارتت! $set زمین گذاشته شد';
  }

  @override
  String get quartettSetsDrawn => 'برداشته‌شده:';

  @override
  String quartettSetsYourCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return 'کارت‌های تو ($player): $_temp0';
  }

  @override
  String quartettSetsProgress(int have, int missing) {
    return '$have/4 – کم: $missing';
  }

  @override
  String get quartettSetsAskSlot => 'بخواه';

  @override
  String get quartettSetsMissingSlot => 'کم';

  @override
  String get schiffeHintSetup => 'روی دریا بزن تا کشتی را بگذاری.';

  @override
  String get schiffeHintAllSunk => 'همهٔ کشتی‌ها غرق شدند.';

  @override
  String schiffeHintWaiting(String player) {
    return 'منتظر $player…';
  }

  @override
  String get schiffeHintExtraShot =>
      'اصابت! دوباره – روی خانه‌ای در دریای حریف بزن.';

  @override
  String get schiffeHintFire =>
      'برای شلیک روی یک خانهٔ ناشناخته در دریای حریف بزن.';

  @override
  String get schiffeLookWater => 'آب';

  @override
  String get schiffeLookShip => 'کشتی';

  @override
  String get schiffeLookMiss => 'خطا';

  @override
  String get schiffeLookShipHit => 'کشتی آسیب‌دیده';

  @override
  String get schiffeLookHit => 'اصابت';

  @override
  String get schiffeLookSunk => 'غرق شد';

  @override
  String get schiffeLookUnknown => 'ناشناخته';

  @override
  String schiffeCellLabel(String cell, String state) {
    return '$cell $state';
  }

  @override
  String get schiffeFleetComplete => 'ناوگان کامل است';

  @override
  String schiffeShipWithLength(String ship, int length) {
    return '$ship ($length)';
  }

  @override
  String schiffeShipPlaced(String ship, int length) {
    return '$ship ($length) · چیده شد';
  }

  @override
  String get schiffeHorizontal => 'افقی';

  @override
  String get schiffeVertical => 'عمودی';

  @override
  String get schiffeRandom => 'تصادفی';

  @override
  String get schiffeFleet => 'ناوگان';

  @override
  String schiffeExtraShotSunk(String ship) {
    return '$ship غرق شد – اصابت! دوباره';
  }

  @override
  String get schiffeExtraShot => 'اصابت! دوباره';

  @override
  String schiffeRemaining(int own, String player, int opponent) {
    return 'ناوگان تو: $own · حریف ($player): $opponent کشتی مانده';
  }

  @override
  String schiffeIncoming(String player, String cell, String result) {
    return 'آخرین شلیک $player به $cell: $result';
  }

  @override
  String get schiffeTargetSection => 'حریف';

  @override
  String get schiffeOwnSection => 'دریای تو';

  @override
  String get schiffeMovePlace => 'یک کشتی می‌گذارد';

  @override
  String schiffeMoveAutoplace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کشتی را تصادفی می‌گذارد',
      one: 'یک کشتی را تصادفی می‌گذارد',
    );
    return '$_temp0';
  }

  @override
  String schiffeMoveFire(String cell, String result) {
    return 'شلیک به $cell: $result';
  }

  @override
  String get schiffeRotate => 'چرخاندن';

  @override
  String schiffeRotateSemantics(String orientation) {
    return 'چرخاندن، اکنون $orientation';
  }

  @override
  String get schiffeRemove => 'برداشتن';

  @override
  String get schiffeRemoveTooltip => 'بازگشت به بندر';

  @override
  String get schiffeReset => 'بازنشانی';

  @override
  String get schiffeDone => 'تمام';

  @override
  String schiffeSetupCount(int placed, int total, String player) {
    return '$placed از $total کشتی گذاشته شد · $player می‌چیند';
  }

  @override
  String schiffeHintSelected(String ship) {
    return '$ship انتخاب شد: بکش برای جابه‌جایی، دوباره بزن برای چرخاندن.';
  }

  @override
  String get schiffeHintReady =>
      'ناوگان آماده است. روی کشتی بزن تا جابه‌جا یا چرخانده شود، یا «تمام».';

  @override
  String schiffeHintEarly(String player) {
    return 'می‌توانی از حالا بچینی. «تمام» وقتی کار می‌کند که $player تمام کرده باشد.';
  }

  @override
  String get schiffeInvalidPlace =>
      'آنجا جا نمی‌شود: کشتی‌ها باید کامل روی دریا باشند و به هم نچسبند.';

  @override
  String get schiffeInvalidRotate => 'اینجا نمی‌شود چرخاند؛ جا کافی نیست.';

  @override
  String get schiffeSubmitFailed => 'چیدمان پذیرفته نشد. دوباره «تمام» را بزن.';

  @override
  String get schiffeSelected => 'انتخاب‌شده';

  @override
  String get schiffeHarbour => 'بندر';

  @override
  String get schiffeHintSetupMore =>
      'برای کشتی بعدی روی دریا بزن. روی کشتی بزن تا جابه‌جا یا چرخانده شود.';

  @override
  String get schiffeCoachTap => 'رویش بزن: جابه‌جا یا چرخاندن';

  @override
  String schiffeDoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کشتی مانده',
      one: 'یک کشتی مانده',
    );
    return '$_temp0';
  }

  @override
  String schiffePreviewSemantics(String ship, String orientation) {
    return 'پیش‌نمایش: $ship، $orientation. بزن تا بچرخد.';
  }

  @override
  String schiffePreviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تا از این نوع مانده',
      one: 'آخرین از این نوع',
    );
    return '$_temp0';
  }

  @override
  String get schiffeInvalidTouch =>
      'کشتی‌ها نباید به هم بچسبند، حتی از گوشه – یک خانهٔ خالی بینشان بگذار.';

  @override
  String get schiffeInvalidOffBoard => 'در صفحه جا نمی‌شود.';

  @override
  String schiffeShipSunk(String ship) {
    return '$ship غرق شد';
  }

  @override
  String get debugConsoleTitle => 'کنسول اشکال‌زدایی';

  @override
  String get debugUndo => 'undo';

  @override
  String get debugMenu => 'بازی / نمایش';

  @override
  String debugNewGame(String game) {
    return 'جدید: $game';
  }

  @override
  String get debugLegalMoves => 'حرکت‌های مجاز';

  @override
  String get debugAutoPlay => 'بازی تا آخر (تصادفی)';

  @override
  String get debugDemo => 'نمایش: همهٔ بازی‌ها';

  @override
  String get pairingDeviceNameHelper => 'بازیکن دیگر تو را با این نام می‌بیند';

  @override
  String get pairingDeviceNameHelperTable =>
      'بازیکنان دیگر تو را با این نام می‌بینند';

  @override
  String get playerNameTitle => 'اسمت چیست؟';

  @override
  String get playerNameLabel => 'نام تو';

  @override
  String playerLabel(String name, String mark) {
    return '$name ($mark)';
  }

  @override
  String get playerDefaultNameA => 'آرزو';

  @override
  String get playerDefaultNameB => 'بابک';

  @override
  String get hotSeatStartTitle => 'چه کسی بازی می‌کند؟';

  @override
  String get hotSeatStartPlay => 'شروع';

  @override
  String get hotSeatNamesTitle => 'نام بازیکنان';

  @override
  String hotSeatNameLabel(int number) {
    return 'بازیکن $number';
  }

  @override
  String get hotSeatStartsHint => 'شروع می‌کند';

  @override
  String get hotSeatNamesHelper => 'خالی بگذار تا نام پیش‌فرض استفاده شود.';

  @override
  String get pairingChooseGame => 'انتخاب بازی';

  @override
  String get roomStart => 'باز کردن اتاق';

  @override
  String roomStartFailed(String error) {
    return 'اتاق باز نشد: $error';
  }

  @override
  String get pairingNotAdvertised =>
      'به‌طور خودکار دیده نمی‌شود – بقیه کد QR را اسکن می‌کنند.';

  @override
  String get pairingNoDiscoveryHost =>
      'جستجوی خودکار روی این دستگاه نیست – بقیه کد QR را اسکن می‌کنند.';

  @override
  String roomOfPlayer(String name, String game) {
    return 'اتاق $name: $game';
  }

  @override
  String pairingNoAddress(int port) {
    return 'نشانی Wi-Fi پیدا نشد. آیا دستگاه به Wi-Fi وصل است؟ پورت: $port';
  }

  @override
  String get pairingAddresses => 'نشانی‌ها (برای تایپ):';

  @override
  String get pairingProbablyWifi => 'احتمالاً Wi-Fi';

  @override
  String get pairingWaitingForGuest => 'منتظر بازیکن دیگر…';

  @override
  String tableWaitingFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منتظر $count بازیکن دیگر…',
      one: 'منتظر یک بازیکن دیگر…',
    );
    return '$_temp0';
  }

  @override
  String get tableSeatFree => 'جای خالی';

  @override
  String get tableSeatAway => 'وصل نیست';

  @override
  String tablePaused(String players) {
    return 'مکث: منتظر $players…';
  }

  @override
  String tableLetLeave(String player) {
    return 'ادامهٔ بازی بدون $player';
  }

  @override
  String get tableLobbyTitle => 'بازیکنان در اتاق';

  @override
  String get tableAllHere => 'همه آمده‌اند!';

  @override
  String get tableStartsIn => 'بازی به‌زودی شروع می‌شود…';

  @override
  String get seatPausedStatus => 'مکث';

  @override
  String get tableRelayTooOld =>
      'این سرور بازی‌های بیش از دو نفر را پشتیبانی نمی‌کند.';

  @override
  String get pairingCancel => 'لغو';

  @override
  String get roomNearby => 'اتاق‌های نزدیک';

  @override
  String get pairingNoDiscoveryJoin =>
      'جستجوی خودکار روی این دستگاه در دسترس نیست. کد QR را اسکن کن یا نشانی را در «پیشرفته» وارد کن.';

  @override
  String get pairingBrowseFailed =>
      'جستجو در شبکه ممکن نیست. کد QR را اسکن کن یا نشانی را در «پیشرفته» وارد کن.';

  @override
  String get pairingSearching => 'در حال جستجوی اتاق‌ها…';

  @override
  String get pairingOtherVersion => 'نسخهٔ دیگری از Klunki';

  @override
  String get pairingManualLabel => 'IP، IP:پورت یا پیوند klunki://';

  @override
  String get pairingInvalidAddress =>
      'نشانی نامعتبر. نمونه: 192.168.1.20 یا 192.168.1.20:4747';

  @override
  String get pairingConnect => 'اتصال';

  @override
  String pairingConnecting(String host) {
    return 'در حال اتصال به $host…';
  }

  @override
  String get pairingTimeout => 'مهلت تمام شد';

  @override
  String pairingJoinFailed(String host, String error) {
    return 'اتصال به $host ناموفق بود ($error).';
  }

  @override
  String get pairingJoinHints =>
      'نکته‌ها: آیا هر دو دستگاه روی یک Wi-Fi هستند؟ شبکه‌های مهمان اغلب اتصال بین دستگاه‌ها را مسدود می‌کنند. iOS: آیا «شبکهٔ محلی» برای Klunki مجاز است (تنظیمات › حریم خصوصی)؟';

  @override
  String pairingStatus(String name, String peer) {
    return 'تو: $name · حریف: $peer';
  }

  @override
  String netBarYou(String name) {
    return 'تو: $name';
  }

  @override
  String netBarOpponent(String peer) {
    return 'حریف: $peer';
  }

  @override
  String get pairingOpponent => 'حریف';

  @override
  String pairingPeerLeft(String peer) {
    return '$peer بازی را ترک کرد';
  }

  @override
  String pairingPeerLost(String peer) {
    return 'اتصال با $peer قطع شد';
  }

  @override
  String pairingWaitForRejoin(String reason) {
    return '$reason. منتظر بازگشت او…';
  }

  @override
  String get pairingReconnecting => 'اتصال دوباره…';

  @override
  String get pairingReconnect => 'اتصال دوباره';

  @override
  String get networkVerificationFailed => 'تأیید روند بازی ممکن نشد';

  @override
  String get pairingReconnectFailed =>
      'اتصال دوباره ناموفق بود. آیا دستگاه دیگر هنوز در بازی است؟';

  @override
  String get pairingBrowserJoin =>
      'پیوستن از مرورگر (نشانی را بنویس یا پیوند را جای‌گذاری کن):';

  @override
  String get pairingCopyLink => 'رونوشت پیوند';

  @override
  String get pairingLinkCopied => 'پیوند رونوشت شد';

  @override
  String get webJoinHttpsWarning =>
      'در مرورگر با https، Klunki فقط به سرورهای امن (wss://) دسترسی دارد – از اپ یا نسخهٔ http محلی استفاده کن.';

  @override
  String get webJoinAddressLabel => 'IP، IP:پورت، پیوند ws:// یا klunki://';

  @override
  String webJoinAddressHelper(int port) {
    return 'درگاه، درگاه مرورگر (WebSocket) دستگاه دیگر است؛ اگر ننویسی $port.';
  }

  @override
  String get webJoinInvalidAddress =>
      'نشانی نامعتبر. نمونه: 192.168.1.20، 192.168.1.20:4748 یا klunki://join?h=…';

  @override
  String get webJoinHints =>
      'نکته‌ها: آیا این دستگاه با دستگاهِ اتاق روی یک Wi-Fi است؟ شبکه‌های مهمان اغلب اتصال بین دستگاه‌ها را مسدود می‌کنند. صفحه باید با http:// باز شود، نه https://. روی دستگاه دیگر باید نسخه‌ای از Klunki با پشتیبانی از مرورگر اجرا شود (که «پیوستن از مرورگر» را نشان می‌دهد).';

  @override
  String get engineReasonConnect4FourInARow => 'چهار در یک ردیف';

  @override
  String get engineReasonConnect4BoardFull => 'صفحه پر است';

  @override
  String get engineReasonMuehleFewerThanThree => 'حریف کمتر از 3 مهره دارد';

  @override
  String get engineReasonMuehleBlocked => 'حریف نمی‌تواند حرکت کند';

  @override
  String engineReasonMuehleNoRemovalLimit(int moves) {
    return '$moves حرکت بدون گرفتن مهره';
  }

  @override
  String get engineReasonQuartettBothStacksEmpty => 'هر دو دسته خالی است';

  @override
  String get engineReasonQuartettAllCards => 'حریف دیگر کارتی ندارد';

  @override
  String engineReasonQuartettTrickLimitEqual(int a, int b) {
    return 'سقف دورها، کارت برابر ($a:$b)';
  }

  @override
  String engineReasonQuartettTrickLimitMoreCards(int a, int b) {
    return 'سقف دورها، کارت بیشتر ($a:$b)';
  }

  @override
  String engineReasonQuartettAllQuartetsEqual(int a, int b) {
    return 'همهٔ کوارتت‌ها زمین گذاشته شد، $a:$b';
  }

  @override
  String engineReasonQuartettMostQuartets(int a, int b) {
    return 'کوارتت بیشتر ($a:$b)';
  }

  @override
  String get engineReasonSchiffeAllSunk => 'همهٔ کشتی‌ها غرق شدند';

  @override
  String get engineReasonGostrategyFlagCaptured => 'پرچم تصرف شد';

  @override
  String get engineReasonGostrategyNoMoves => 'حریف دیگر هیچ حرکتی ندارد';

  @override
  String get engineReasonGostrategyBothBlocked =>
      'هیچ‌یک از دو طرف نمی‌تواند حرکت کند';

  @override
  String engineReasonGostrategyMoveLimit(int moves) {
    return '$moves حرکت بدون نبرد';
  }

  @override
  String get menuGameGoStrategy => 'GoStrategy';

  @override
  String get menuDescGoStrategy =>
      'ارتش‌های پنهان – پرچم حریف را پیدا کن و تصرف کن.';

  @override
  String get goPieceMarshal => 'مارشال';

  @override
  String get goPieceGeneral => 'ژنرال';

  @override
  String get goPieceColonel => 'سرهنگ';

  @override
  String get goPieceMajor => 'سرگرد';

  @override
  String get goPieceCaptain => 'سروان';

  @override
  String get goPieceLieutenant => 'ستوان';

  @override
  String get goPieceSergeant => 'گروهبان';

  @override
  String get goPieceMiner => 'مین‌یاب';

  @override
  String get goPieceScout => 'دیده‌بان';

  @override
  String get goPieceSpy => 'جاسوس';

  @override
  String get goPieceBomb => 'بمب';

  @override
  String get goPieceFlag => 'پرچم';

  @override
  String goPieceRank(String piece, String rank) {
    return '$piece ($rank)';
  }

  @override
  String goSetupTitle(String player) {
    return 'ارتشت را بچین ($player)';
  }

  @override
  String get goSetupHint =>
      'دو مهره را لمس کن یا یکی را روی خانهٔ دیگری از چهار ردیف خودت بکش تا جابه‌جا شوند، سپس «تمام».';

  @override
  String goSetupSelected(String piece) {
    return '$piece انتخاب شد – خانهٔ دیگری از چهار ردیف خودت را برای جابه‌جایی لمس کن.';
  }

  @override
  String get goSetupShuffle => 'چیدمان تصادفی';

  @override
  String get goSetupDone => 'تمام';

  @override
  String goSetupFirst(String player) {
    return '$player اول می‌چیند – تو هم می‌توانی آماده شوی.';
  }

  @override
  String goWaitingSetup(String player) {
    return 'در انتظار چیدمان $player …';
  }

  @override
  String get goLegendTitle => 'مهره‌ها';

  @override
  String get goLegendRules =>
      'درجهٔ بالاتر می‌برد و با درجهٔ برابر هر دو می‌افتند. جاسوس اگر حمله کند مارشال را می‌زند. فقط مین‌یاب‌ها بمب را خنثی می‌کنند. دیده‌بان‌ها هر قدر بخواهند در خط مستقیم می‌روند. بمب‌ها و پرچم حرکت نمی‌کنند.';

  @override
  String get goHintSelect =>
      'یکی از مهره‌هایت را لمس کن، بعد یک خانهٔ علامت‌دار را.';

  @override
  String goHintSelected(String piece) {
    return '$piece: یک خانهٔ علامت‌دار را لمس کن.';
  }

  @override
  String goHintNoTargets(String piece) {
    return '$piece الان نمی‌تواند حرکت کند.';
  }

  @override
  String goHintWaiting(String player) {
    return 'در انتظار $player …';
  }

  @override
  String goMoveLimit(String moves) {
    return '$moves حرکت دیگر بدون نبرد، بازی مساوی می‌شود.';
  }

  @override
  String get goArmyOwn => 'ارتش تو';

  @override
  String goArmyEnemy(String player) {
    return 'حریف: $player';
  }

  @override
  String goArmyLeft(String left, String total) {
    return '$left از $total مانده';
  }

  @override
  String goFightBy(String player) {
    return 'حمله از طرف $player';
  }

  @override
  String goFightBeats(String winner, String loser) {
    return '$winner $loser را می‌زند';
  }

  @override
  String get goFightBoth => 'هر دو می‌افتند';

  @override
  String goFightDefused(String piece) {
    return '$piece بمب را خنثی می‌کند';
  }

  @override
  String goFightBomb(String piece) {
    return '$piece روی بمب می‌رود';
  }

  @override
  String get goFightFlag => 'پرچم تصرف شد!';

  @override
  String get goMoveSetup => 'ارتش را می‌چیند';

  @override
  String goMoveStep(String from, String to) {
    return 'حرکت $from–$to';
  }

  @override
  String goMoveAttack(String from, String to, String result) {
    return 'حمله ($from–$to): $result';
  }

  @override
  String goCellLabel(String cell, String content) {
    return '$cell: $content';
  }

  @override
  String get goCellFree => 'خالی';

  @override
  String get goCellLake => 'دریاچه';

  @override
  String goCellHidden(String player) {
    return 'مهرهٔ پنهان $player';
  }

  @override
  String goCellPiece(String piece, String player) {
    return '$piece از $player';
  }

  @override
  String goCellMoved(String content) {
    return '$content، حرکت‌کرده';
  }

  @override
  String gameNotInApp(String game) {
    return '$game هنوز در برنامه در دسترس نیست.';
  }

  @override
  String get engineSetA => 'سوپراسپرت‌ها';

  @override
  String get engineSetB => 'هایپرکارها';

  @override
  String get engineSetC => 'کلاسیک‌ها';

  @override
  String get engineSetD => 'ماسل‌کارها';

  @override
  String get engineSetE => 'اسطوره‌های رالی';

  @override
  String get engineSetF => 'گرن‌توریسموها';

  @override
  String get engineSetG => 'برقی‌ها';

  @override
  String get engineSetH => 'کوچک‌های تندرو';

  @override
  String get engineStatPs => 'قدرت';

  @override
  String get engineStatKmh => 'حداکثر سرعت';

  @override
  String get engineStatCcm => 'حجم موتور';

  @override
  String get engineStatKg => 'وزن';

  @override
  String get engineStatSec0to100 => '0–100 km/h';

  @override
  String get engineUnitPs => 'اسب';

  @override
  String get engineUnitKmh => 'km/h';

  @override
  String get engineUnitCcm => 'cm³';

  @override
  String get engineUnitKg => 'kg';

  @override
  String get engineUnitSec => 's';

  @override
  String get engineShip5 => 'ناو جنگی';

  @override
  String get engineShip4 => 'رزمناو';

  @override
  String get engineShip3 => 'ناوشکن';

  @override
  String get engineShip2 => 'زیردریایی';

  @override
  String get engineShipOther => 'کشتی';

  @override
  String get roomStartIntro =>
      'بقیه «ورود به اتاق» را می‌زنند و کد اتاق را وارد می‌کنند.';

  @override
  String get relayRoomCode => 'کد اتاق';

  @override
  String get relayWaitingHint =>
      'بقیه «ورود به اتاق» را می‌زنند و کد QR را اسکن می‌کنند یا کد اتاق را وارد می‌کنند. یا پیوند را باز می‌کنند.';

  @override
  String relayInfo(String address) {
    return 'سرور: $address';
  }

  @override
  String get roomCodeHelper =>
      '۵ نویسه – دستگاه دیگر کد را کنار اتاقش نشان می‌دهد.';

  @override
  String get relayCodeInvalid =>
      'کد اتاق نامعتبر است: ۵ حرف یا رقم (بدون 0، O، 1، I، L).';

  @override
  String get roomJoin => 'ورود به اتاق';

  @override
  String relayJoining(String code) {
    return 'در حال ورود به اتاق $code…';
  }

  @override
  String get relayAddressLabel => 'سرور';

  @override
  String get relayAddressHelper =>
      'نشانی سرور، مثلاً 192.168.1.20:4749 (در Wi-Fi) یا wss://spiele.example (در اینترنت)';

  @override
  String get relayAddressInvalid =>
      'نشانی سرور نامعتبر است. نمونه: 192.168.1.20:4749';

  @override
  String relayErrorUnknownCode(String code) {
    return 'اتاقی با کد $code وجود ندارد. آیا کد درست است و اتاق هنوز باز است؟';
  }

  @override
  String relayErrorRoomFull(String code) {
    return 'اتاق $code پر است: دو نفر در آن بازی می‌کنند.';
  }

  @override
  String relayErrorHostAway(String code) {
    return 'دستگاهی که اتاق $code را باز کرده، الان در دسترس نیست. کمی بعد دوباره امتحان کن.';
  }

  @override
  String get relayErrorRoomClosed =>
      'اتاق بسته شد: کسی که آن را باز کرده بود رفت. بازی تمام شد.';

  @override
  String get relayErrorExpired => 'اتاق منقضی شد (۱۰ دقیقه بدون فعالیت).';

  @override
  String relayErrorUnreachable(String address) {
    return 'هیچ سروری در $address در دسترس نیست.';
  }

  @override
  String get relayErrorLost => 'اتصال به سرور قطع شد.';

  @override
  String get relayStartHint =>
      'اتاق‌های کددار به سرور نیاز دارند. آن را روی رایانه‌ای در Wi-Fi اجرا کن و Klunki را از نشانی آن باز کن:';

  @override
  String relayRoomLost(String reason) {
    return '$reason یک اتاق تازه باز کن.';
  }

  @override
  String relayFromLink(String address) {
    return 'سرور از پیوند: $address';
  }

  @override
  String get relayLinkSaveDefault => 'ذخیره به‌عنوان پیش‌فرض';

  @override
  String get relayLinkUseSaved => 'استفاده از سرور ذخیره‌شده';

  @override
  String get relayLinkForeign =>
      'توجه: این پیوند به سرور دیگری اشاره می‌کند، نه به سرور این صفحه. فقط اگر به فرستنده اعتماد داری بپیوند: سرور بیگانه همه حرکت‌ها را می‌بیند.';

  @override
  String get pairingSeatTaken =>
      'جا پر است: کسی از قبل این بازی را بازی می‌کند. فقط کسی که اول پیوسته می‌تواند دوباره وارد شود.';

  @override
  String get qrScanButton => 'اسکن کد QR';

  @override
  String get qrScanHint => 'دوربین را به سمت کد QR دستگاه دیگر بگیر.';

  @override
  String get qrScanNotKlunki =>
      'این کد Klunki نیست. کد QR را که دستگاه دیگر کنار اتاقش نشان می‌دهد اسکن کن.';

  @override
  String get qrScanTorchOn => 'روشن کردن چراغ';

  @override
  String get qrScanTorchOff => 'خاموش کردن چراغ';

  @override
  String get qrScanPermissionDenied =>
      'Klunki اجازهٔ استفاده از دوربین را ندارد.';

  @override
  String get qrScanPermissionHint =>
      'می‌توانی دسترسی Klunki به دوربین را در تنظیمات دستگاه مجاز کنی.';

  @override
  String get qrScanUnavailable => 'دوربین در دسترس نیست.';

  @override
  String get qrScanTypeInstead => 'کد را وارد کن';

  @override
  String get relayChange => 'تغییر';

  @override
  String get relayNotSet => 'هیچ سروری تنظیم نشده – نشانی را وارد کن';

  @override
  String relayUseDefault(String address) {
    return 'پیش‌فرض: $address';
  }

  @override
  String get relaySave => 'اعمال';

  @override
  String get relayClubCodeLabel => 'کد باشگاه';

  @override
  String get relayClubCodeHelper =>
      'فقط برای همین سرور ذخیره می‌شود. کد باشگاه هرگز در پیوند یا کد QR اتاق نمی‌آید.';

  @override
  String get relayErrorClubMissing =>
      'این سرور کد باشگاه می‌خواهد. از کسی که سرور را اداره می‌کند بپرس.';

  @override
  String get relayErrorClubWrong =>
      'این سرور این کد باشگاه را نمی‌شناسد. از کسی که سرور را اداره می‌کند بپرس.';

  @override
  String get serverKindLan =>
      'سرور در Wi-Fi (رایانه‌ای که «klunki relay» روی آن اجرا می‌شود)';

  @override
  String get serverKindInternet => 'سرور در اینترنت';

  @override
  String get serverHelpLink => 'چطور کار می‌کند؟';

  @override
  String get serverClubCodeRemove => 'حذف کد باشگاه';

  @override
  String get serverClubCodeRetry => 'امتحان با کد باشگاه';

  @override
  String get helpTitle => 'چطور با هم بازی کنید';

  @override
  String get helpSectionRoomsTitle => 'بازی با دیگران';

  @override
  String get helpSectionRoomsBody =>
      'یک نفر «باز کردن اتاق» را می‌زند و یک بازی انتخاب می‌کند. Klunki سپس یک کد اتاق و یک کد QR نشان می‌دهد.\n\nنفر دیگر «ورود به اتاق» را می‌زند و کد QR را اسکن می‌کند یا کد اتاق را تایپ می‌کند. بازی شروع می‌شود.';

  @override
  String get helpSectionWifiTitle => 'در همان Wi-Fi';

  @override
  String get helpSectionWifiBody =>
      'یکی از شما اپ را دارد؟ پس در Wi-Fi به سرور نیازی ندارید: خود اپ سرور است، حتی برای بازیکنان در مرورگر (کد QR).\n\nدستگاه‌های همان Wi-Fi خودشان همدیگر را پیدا می‌کنند.';

  @override
  String get helpSectionServerTitle => 'کی به سرور نیاز دارید؟';

  @override
  String get helpSectionServerBody =>
      'فقط وقتی همه در مرورگر بازی می‌کنند یا در یک Wi-Fi نیستید. سرور حرکت‌ها را بین دستگاه‌های شما جابه‌جا می‌کند.\n\nKlunki از روی نشانی می‌فهمد چه سروری است: «سرور در Wi-Fi» یا «سرور در اینترنت».';

  @override
  String get helpSectionOwnServerTitle => 'سرور خودتان در Wi-Fi';

  @override
  String get helpSectionOwnServerBody =>
      'می‌توانید سرور خودتان را هم روی رایانه‌ای در Wi-Fi اجرا کنید. یک برنامهٔ آماده برای Mac، Windows و Linux در دست آماده‌سازی است. سپس نشانی آن را در Klunki در «پیشرفته» با «تغییر» وارد کنید.';

  @override
  String get helpSectionComingTitle => 'به‌زودی ساده‌تر (در دست آماده‌سازی)';

  @override
  String get helpSectionComingBody =>
      'این راه‌ها برای داشتن سرور در دست آماده‌سازی‌اند:\n• سرور در اینترنت برای گروه دوستان (با Cloudflare، رایگان)\n• برنامهٔ آماده برای دانلود برای Mac، Windows و Linux\n• Docker برای NAS یا Raspberry Pi\n\nسرورهای اینترنتی معمولاً با کد باشگاه محافظت می‌شوند.';

  @override
  String get helpSectionClubTitle => 'کد باشگاه چیست؟';

  @override
  String get helpSectionClubBody =>
      'کد باشگاه مثل کلید یک سرور است: فقط کسی که آن را می‌داند می‌تواند آنجا اتاق باز کند یا وارد اتاق شود. آن را از کسی می‌گیری که سرور را اداره می‌کند.\n\nKlunki فقط وقتی سروری به آن نیاز دارد آن را می‌پرسد و برای همان سرور به خاطر می‌سپارد.';

  @override
  String get helpSectionDataTitle => 'با داده‌های من چه می‌شود؟';

  @override
  String get helpSectionDataBody =>
      'سرور فقط حرکت‌ها را جابه‌جا می‌کند و چیزی از آن‌ها را برای همیشه نگه نمی‌دارد. اگر مستقیم در همان Wi-Fi بازی کنید، هیچ چیز از سرور غریبه نمی‌گذرد.\n\nکد باشگاه روی دستگاه تو می‌ماند و هرگز در پیوند یا کد QR اتاق نمی‌آید. با «تغییر» کنار سرور می‌توانی آن را ببینی، عوض کنی یا حذف کنی.';

  @override
  String get joinDirectTitle => 'اتصال مستقیم به یک دستگاه';

  @override
  String get joinDirectHelper =>
      'برای دستگاهی که اتاق مستقیم روی آن اجرا می‌شود (برنامه یا ترمینال): نشانی آن (IP) را وارد کن.';

  @override
  String get shellResign => 'تسلیم';

  @override
  String get shellResignTitle => 'واقعاً تسلیم می‌شوی؟';

  @override
  String shellResignBody(String player) {
    return 'بازی برای هر دو نفر تمام می‌شود و $player برنده می‌شود.';
  }

  @override
  String get shellLeaveTitle => 'از بازی خارج می‌شوید؟';

  @override
  String get shellLeaveBody =>
      'اتصال قطع می‌شود و بازی برای هر دو نفر تمام می‌شود.';

  @override
  String get shellLeave => 'خروج';

  @override
  String get shellPauseOrAbortBody =>
      'با توقف موقت، Klunki بازی را نگه می‌دارد و بعداً می‌توانی از «ادامهٔ بازی» آن را ادامه بدهی. با پایان دادن، بازی تمام و پاک می‌شود.';

  @override
  String get shellPauseGame => 'توقف موقت بازی';

  @override
  String get shellAbortGame => 'پایان دادن به بازی';

  @override
  String get shellBackToGame => 'بازگشت به بازی';

  @override
  String get shellResignWho =>
      'چه کسی تسلیم می‌شود؟ بازی همین حالا تمام می‌شود و طرف مقابل برنده می‌شود.';

  @override
  String shellResignPlayer(String player) {
    return '$player تسلیم می‌شود';
  }

  @override
  String engineReasonCommonResigned(String player) {
    return '$player تسلیم شد';
  }

  @override
  String get engineReasonCommonYouResigned => 'تو تسلیم شدی';

  @override
  String get quartettDeckCars => 'خودروها';

  @override
  String get quartettDeckTrains => 'قطارها';

  @override
  String get quartettDeckRockets => 'موشک‌ها';

  @override
  String get quartettDeckPlanes => 'هواپیماها';

  @override
  String get quartettSetTrainsA => 'ICE';

  @override
  String get quartettSetTrainsB => 'شینکانسن';

  @override
  String get quartettSetTrainsC => 'TGV';

  @override
  String get quartettSetTrainsD => 'سریع‌های اروپا';

  @override
  String get quartettSetTrainsE => 'آسیا و آمریکا';

  @override
  String get quartettSetTrainsF => 'لوکوموتیوهای برقی';

  @override
  String get quartettSetTrainsG => 'اسطوره‌های بخار';

  @override
  String get quartettSetTrainsH => 'غول‌های باری';

  @override
  String get quartettSetRocketsA => 'موشک‌های ماه';

  @override
  String get quartettSetRocketsB => 'قابل استفاده مجدد';

  @override
  String get quartettSetRocketsC => 'اروپا';

  @override
  String get quartettSetRocketsD => 'کلاسیک‌های آمریکا';

  @override
  String get quartettSetRocketsE => 'روسیه';

  @override
  String get quartettSetRocketsF => 'چین';

  @override
  String get quartettSetRocketsG => 'ژاپن و هند';

  @override
  String get quartettSetRocketsH => 'پرتابگرهای کوچک';

  @override
  String get quartettSetPlanesA => 'پهن‌پیکرها';

  @override
  String get quartettSetPlanesB => 'میان‌برد';

  @override
  String get quartettSetPlanesC => 'مافوق صوت';

  @override
  String get quartettSetPlanesD => 'کلاسیک‌های ملخی';

  @override
  String get quartettSetPlanesE => 'غول‌های باری هوایی';

  @override
  String get quartettSetPlanesF => 'تجاری و ورزشی';

  @override
  String get quartettSetPlanesG => 'پیشگامان';

  @override
  String get quartettSetPlanesH => 'عجایب رکورددار';

  @override
  String get quartettStatKw => 'توان';

  @override
  String get quartettStatLengthM => 'طول';

  @override
  String get quartettStatMassT => 'وزن';

  @override
  String get quartettStatTractiveKn => 'نیروی کشش';

  @override
  String get quartettStatHeightM => 'ارتفاع';

  @override
  String get quartettStatThrustKn => 'رانش برخاست';

  @override
  String get quartettStatLeoT => 'محموله (LEO)';

  @override
  String get quartettStatLaunchMassT => 'جرم پرتاب';

  @override
  String get quartettStatFlights => 'پرتاب‌ها';

  @override
  String get quartettStatRangeKm => 'برد';

  @override
  String get quartettStatWingspanM => 'طول بال';

  @override
  String get quartettStatMtowT => 'وزن برخاست';

  @override
  String get quartettDeckPickerTitle => 'دسته کارت را انتخاب کن';

  @override
  String get quartettDeckLabel => 'دسته کارت';

  @override
  String quartettDeckSets(int sets) {
    return '$sets سری 4 کارتی';
  }

  @override
  String get quartettDeckPlay => 'بازی کن';

  @override
  String get quartettGalleryOpen => 'دیدن کارت‌ها';

  @override
  String get quartettGalleryTitle => 'کارت‌های کوارتت';

  @override
  String quartettGalleryCardOf(int index, int total) {
    return 'کارت $index از $total';
  }

  @override
  String get quartettGalleryPrevious => 'کارت قبلی';

  @override
  String get quartettGalleryNext => 'کارت بعدی';

  @override
  String get quartettGalleryTopMenu => '5 برتر بر اساس مقدار';

  @override
  String quartettGalleryTopTitle(String stat) {
    return '5 برتر: $stat';
  }

  @override
  String quartettCardSemantics(String id, String name, String set) {
    return 'کارت $id: $name، سری $set';
  }

  @override
  String get quartettStatBuilt => 'تعداد ساخت';

  @override
  String get quartettStatSuccessPct => 'نرخ موفقیت';

  @override
  String get quartettUnitBuilt => 'عدد';

  @override
  String get quartettDeckAnimals => 'حیوانات';

  @override
  String get quartettStatLifeYears => 'طول عمر';

  @override
  String get quartettStatGestationD => 'بارداری / جوجه‌کشی';

  @override
  String get quartettUnitYears => 'سال';

  @override
  String get quartettUnitDays => 'روز';

  @override
  String get quartettSetAnimalsA => 'گربه‌سانان بزرگ';

  @override
  String get quartettSetAnimalsB => 'خرس‌ها';

  @override
  String get quartettSetAnimalsC => 'میمون‌های انسان‌نما';

  @override
  String get quartettSetAnimalsD => 'ساوانا';

  @override
  String get quartettSetAnimalsE => 'نهنگ‌ها و دلفین‌ها';

  @override
  String get quartettSetAnimalsF => 'کوسه‌ها';

  @override
  String get quartettSetAnimalsG => 'پرندگان';

  @override
  String get quartettSetAnimalsH => 'خزندگان';

  @override
  String get quartettAnimalA1 => 'یوزپلنگ';

  @override
  String get quartettAnimalA2 => 'شیر';

  @override
  String get quartettAnimalA3 => 'ببر';

  @override
  String get quartettAnimalA4 => 'پلنگ';

  @override
  String get quartettAnimalB1 => 'خرس قطبی';

  @override
  String get quartettAnimalB2 => 'خرس قهوه‌ای';

  @override
  String get quartettAnimalB3 => 'پاندای غول‌پیکر';

  @override
  String get quartettAnimalB4 => 'خرس مالایی';

  @override
  String get quartettAnimalC1 => 'گوریل';

  @override
  String get quartettAnimalC2 => 'اورانگوتان';

  @override
  String get quartettAnimalC3 => 'شامپانزه';

  @override
  String get quartettAnimalC4 => 'گیبون دست‌سفید';

  @override
  String get quartettAnimalD1 => 'فیل آفریقایی';

  @override
  String get quartettAnimalD2 => 'زرافه';

  @override
  String get quartettAnimalD3 => 'اسب آبی';

  @override
  String get quartettAnimalD4 => 'کرگدن سفید';

  @override
  String get quartettAnimalE1 => 'نهنگ آبی';

  @override
  String get quartettAnimalE2 => 'نهنگ گرینلندی';

  @override
  String get quartettAnimalE3 => 'نهنگ قاتل';

  @override
  String get quartettAnimalE4 => 'دلفین بینی‌بطری';

  @override
  String get quartettAnimalF1 => 'کوسه سفید بزرگ';

  @override
  String get quartettAnimalF2 => 'کوسه ببری';

  @override
  String get quartettAnimalF3 => 'کوسه آبی';

  @override
  String get quartettAnimalF4 => 'کوسه ماکو';

  @override
  String get quartettAnimalG1 => 'شترمرغ';

  @override
  String get quartettAnimalG2 => 'شاهین';

  @override
  String get quartettAnimalG3 => 'پنگوئن امپراتور';

  @override
  String get quartettAnimalG4 => 'آلباتروس سرگردان';

  @override
  String get quartettAnimalH1 => 'تمساح آب شور';

  @override
  String get quartettAnimalH2 => 'اژدهای کومودو';

  @override
  String get quartettAnimalH3 => 'لاک‌پشت غول‌پیکر آلدابرا';

  @override
  String get quartettAnimalH4 => 'مامبای سیاه';

  @override
  String quartettPhotoCredit(String author, String license) {
    return 'عکس: $author، $license';
  }

  @override
  String get quartettPhotoCreditTitle => 'منبع تصویر';

  @override
  String get quartettPhotoCreditTooltip => 'نمایش منبع تصویر';

  @override
  String get quartettPhotoModified => 'برای برنامه کوچک شده است.';

  @override
  String get quartettPhotoShareAlike => 'نسخهٔ کوچک‌شده تحت همان مجوز است.';

  @override
  String get quartettPhotoLicense => 'مجوز';

  @override
  String get quartettPhotoSource => 'منبع';

  @override
  String get quartettPhotoClose => 'بستن';

  @override
  String get quartettWikipediaRead => 'خواندن در ویکی‌پدیا';

  @override
  String get quartettImageCreditsTitle => 'منابع تصاویر';

  @override
  String get quartettImageCreditsIntro =>
      'عکس‌ها از ویکی‌مدیا کامنز هستند و مجوز آزاد دارند. آن‌ها در برنامه گنجانده شده‌اند؛ فقط پیوندها به اینترنت نیاز دارند.';

  @override
  String get quartettLegalTitle => 'نکات حقوقی';

  @override
  String get quartettLegalTrademarks =>
      'نام سازندگان و محصولات روی کارت‌ها فقط برای نام‌بردن است. ممکن است این نام‌ها علامت تجاری صاحبانشان باشند. Klunki هیچ ارتباطی با این سازندگان ندارد و از سوی آن‌ها پشتیبانی نمی‌شود.';

  @override
  String get quartettLegalPhotos =>
      'عکس‌های روی کارت‌ها از ویکی‌مدیا کامنز هستند و مجوز آزاد دارند. نام عکاسان در منابع تصاویر آمده است.';

  @override
  String get quartettLegalDrawings =>
      'تصویرهای کوچک کنار نام و پشت کارت‌ها را خود Klunki کشیده است. این‌ها نشان سازندگان نیستند.';

  @override
  String get quartettLinkFailed => 'پیوند باز نشد.';

  @override
  String relayLoopbackHint(String host, String example, String mdnsExample) {
    return 'توجه: دستگاه‌های دیگر نمی‌توانند به «$host» دسترسی داشته باشند. صفحه را از طریق نشانی وای‌فای این رایانه (مثلاً $example) یا نام .local آن (مثلاً $mdnsExample) باز کن تا پیوند و کد QR روی دستگاه‌های دیگر کار کند.';
  }

  @override
  String relayLoopbackShort(String host) {
    return '«$host» فقط روی همین دستگاه کار می‌کند – دستگاه‌های دیگر به نشانی وای‌فای یا نام .local این رایانه نیاز دارند.';
  }

  @override
  String get loopbackHowTitle => 'چطور نشانی را پیدا کنم؟';

  @override
  String get loopbackHowMacSettings =>
      'تنظیمات سیستم › Wi-Fi › جزئیات… › نشانی IP. یا در ترمینال:';

  @override
  String get loopbackHowMacMdns =>
      'نام .local در تنظیمات سیستم › عمومی › اشتراک‌گذاری («نام میزبان محلی») است.';

  @override
  String get loopbackHowWindowsSettings =>
      'تنظیمات › شبکه و اینترنت › Wi-Fi › ویژگی‌ها (نشانی IPv4). یا در خط فرمان (cmd)، «نشانی IPv4» آداپتور Wi-Fi:';

  @override
  String get loopbackHowWindowsMdns =>
      'در Windows 10/11 نام .local برابر <نام رایانه>.local است.';

  @override
  String get loopbackHowLinuxTerminal => 'در ترمینال:';

  @override
  String get loopbackHowLinuxSettings =>
      'یا تنظیمات › شبکه › Wi-Fi › جزئیات. اگر Avahi در حال اجرا باشد، نام .local برابر <نام میزبان>.local است.';

  @override
  String loopbackHowRelay(String command) {
    return 'نکته: کنسول «$command» این نشانی‌ها را هنگام شروع نشان می‌دهد.';
  }

  @override
  String get loopbackHowCopy => 'کپی فرمان';

  @override
  String get loopbackHowCopied => 'فرمان کپی شد';

  @override
  String get goSetupInvalid => 'فقط چهار ردیف پایینِ خودت مهره می‌پذیرند.';

  @override
  String get versionMismatchBoth =>
      'نسخه‌های بازی با هم سازگار نیستند – لطفاً هر دو برنامه را به‌روز کن (مرورگر: صفحه را دوباره بارگیری کن).';

  @override
  String get versionMismatchUpdateOther =>
      'نسخه‌های بازی با هم سازگار نیستند: دستگاه دیگر نسخهٔ قدیمی‌تری دارد. لطفاً برنامه را آنجا به‌روز کن (مرورگر: صفحه را دوباره بارگیری کن).';

  @override
  String get versionMismatchUpdateThis =>
      'نسخه‌های بازی با هم سازگار نیستند: این دستگاه نسخهٔ قدیمی‌تری دارد. لطفاً این برنامه را به‌روز کن (مرورگر: صفحه را دوباره بارگیری کن).';

  @override
  String versionMismatchGuestRefused(String reason) {
    return 'دستگاهی خواست بپیوندد اما رد شد: $reason';
  }

  @override
  String menuVersion(String version) {
    return 'نسخه $version';
  }

  @override
  String aboutBuildDetails(String build, String protocol, String games) {
    return 'شمارهٔ ساخت $build · پروتکل $protocol · داده‌های بازی $games';
  }

  @override
  String versionMismatchVersions(
    String nameA,
    String versionA,
    String nameB,
    String versionB,
  ) {
    return 'نسخهٔ $nameA: $versionA، نسخهٔ $nameB: $versionB.';
  }

  @override
  String versionMismatchVersionsDevices(String versionA, String versionB) {
    return 'نسخهٔ این دستگاه: $versionA، نسخهٔ دستگاه دیگر: $versionB.';
  }

  @override
  String get aboutTitle => 'درباره Klunki';

  @override
  String get aboutPrivacy => 'حریم خصوصی';

  @override
  String get aboutImpressum => 'اطلاعات حقوقی (Impressum)';

  @override
  String get aboutSupport => 'پشتیبانی';

  @override
  String get aboutLicense => 'Klunki نرم‌افزار آزاد تحت مجوز GNU AGPL 3.0 است.';

  @override
  String get aboutSourceCode => 'کد منبع';

  @override
  String get aboutLicenses => 'مجوزهای متن‌باز';

  @override
  String get aboutOpenInBrowser => 'باز کردن در مرورگر';

  @override
  String get aboutPrivacyOffline =>
      'این نسخه (به انگلیسی) در برنامه ذخیره شده تا بدون اینترنت هم بخوانی. مرجع، صفحهٔ وب است:';

  @override
  String get menuGameChess => 'شطرنج';

  @override
  String get menuDescChess => 'بازی کلاسیک: شاه حریف را مات کن.';

  @override
  String get chessWhite => 'سفید';

  @override
  String get chessBlack => 'سیاه';

  @override
  String get chessColorLabel => 'رنگ تو';

  @override
  String get chessColorRandom => 'تصادفی';

  @override
  String get chessColorHelper =>
      'سفید شروع می‌کند. با «تصادفی» قرعه تصمیم می‌گیرد.';

  @override
  String get chessYouPlayWhite => 'تو با سفید بازی می‌کنی.';

  @override
  String get chessYouPlayBlack => 'تو با سیاه بازی می‌کنی.';

  @override
  String get chessCheck => 'کیش!';

  @override
  String get chessHintSelect => 'روی یک مهره بزن تا آن را حرکت دهی.';

  @override
  String get chessHintTarget => 'روی یک خانهٔ علامت‌دار بزن.';

  @override
  String get chessPromotionTitle => 'ارتقای پیاده به …';

  @override
  String get chessFlipBoard => 'چرخاندن صفحه';

  @override
  String get chessAutoFlip => 'چرخاندن صفحه به سمت نوبت';

  @override
  String chessSquareEmpty(String square) {
    return '$square: خالی';
  }

  @override
  String chessSquarePiece(String square, String piece, String side) {
    return '$square: $piece ($side)';
  }

  @override
  String get chessPieceKing => 'شاه';

  @override
  String get chessPieceQueen => 'وزیر';

  @override
  String get chessPieceRook => 'رخ';

  @override
  String get chessPieceBishop => 'فیل';

  @override
  String get chessPieceKnight => 'اسب';

  @override
  String get chessPiecePawn => 'پیاده';

  @override
  String get chessOfferDraw => 'پیشنهاد مساوی';

  @override
  String get chessOfferDrawTitle => 'پیشنهاد مساوی بدهی؟';

  @override
  String chessOfferDrawBody(String player) {
    return '$player می‌تواند بپذیرد یا رد کند. با پذیرفتن، بازی مساوی تمام می‌شود.';
  }

  @override
  String get chessOfferDrawConfirm => 'پیشنهاد بده';

  @override
  String get chessDrawOfferTitle => 'پیشنهاد مساوی';

  @override
  String chessDrawOfferBody(String player) {
    return '$player پیشنهاد مساوی داده است. اگر بپذیری، بازی مساوی تمام می‌شود.';
  }

  @override
  String get chessDrawAccept => 'پذیرفتن';

  @override
  String get chessDrawDecline => 'رد کردن';

  @override
  String chessHintDrawOffered(String player) {
    return 'مساوی پیشنهاد شد؛ $player تصمیم می‌گیرد.';
  }

  @override
  String chessHintDrawDeclined(String player) {
    return '$player پیشنهاد مساوی را رد کرد.';
  }

  @override
  String get chessMoveDrawOffer => 'پیشنهاد مساوی';

  @override
  String get chessMoveDrawDecline => 'رد مساوی';

  @override
  String get chessMoveDrawAccept => 'پذیرش مساوی';

  @override
  String get engineReasonChessDrawAgreed => 'مساوی با توافق';

  @override
  String get engineReasonChessCheckmate => 'کیش و مات';

  @override
  String get engineReasonChessStalemate => 'پات';

  @override
  String get engineReasonChessInsufficientMaterial =>
      'مهرهٔ کافی برای مات وجود ندارد';

  @override
  String engineReasonChessSeventyFiveMoves(int moves) {
    return '$moves حرکت بدون گرفتن مهره یا حرکت پیاده';
  }

  @override
  String engineReasonChessThreefoldRepetition(int times) {
    return 'تکرار یک وضعیت $times بار';
  }

  @override
  String get menuGameWordTiles => 'سخنور';

  @override
  String get menuDescWordTiles => 'با حروف واژه بساز';

  @override
  String menuPreviewGame(String game) {
    return 'پیش‌نمایش: $game';
  }

  @override
  String get wordtilesPlay => 'بگذار';

  @override
  String get wordtilesRecall => 'برگرداندن همهٔ کاشی‌ها';

  @override
  String get wordtilesShuffle => 'بُر زدن کاشی‌ها';

  @override
  String get wordtilesExchange => 'تعویض';

  @override
  String wordtilesExchangeConfirm(int count) {
    return 'تعویض $count';
  }

  @override
  String get wordtilesPass => 'پاس';

  @override
  String get wordtilesZoomIn => 'بزرگ‌نمایی';

  @override
  String get wordtilesZoomOut => 'کل صفحه';

  @override
  String wordtilesBag(int count) {
    return 'کیسه: $count کاشی';
  }

  @override
  String wordtilesScore(String player, int score) {
    return '$player: $score امتیاز';
  }

  @override
  String get wordtilesHintPlace =>
      'کاشی‌ها را روی صفحه بکش، یا یک کاشی و بعد یک خانه را لمس کن.';

  @override
  String get wordtilesHintFirst => 'واژهٔ اول باید از ستارهٔ وسط بگذرد.';

  @override
  String wordtilesHintZoom(String hint) {
    return '$hint با دو انگشت صفحه را بزرگ و کوچک کن.';
  }

  @override
  String get wordtilesHintSelected => 'یک خانهٔ خالی را لمس کن.';

  @override
  String get wordtilesHintExchange =>
      'کاشی‌هایی را که به کیسه برمی‌گردند انتخاب کن.';

  @override
  String get wordtilesHintAnswer => 'واژه را بپذیر یا به آن اعتراض کن.';

  @override
  String wordtilesExchangeNotNow(int count) {
    return 'تعویض فقط وقتی ممکن است که دست‌کم $count کاشی در کیسه باشد.';
  }

  @override
  String wordtilesPreview(String words, int score) {
    return '$words: $score امتیاز';
  }

  @override
  String wordtilesPreviewBingo(String words, int score, int bonus) {
    return '$words: $score امتیاز (با $bonus امتیاز جایزه برای همهٔ کاشی‌ها)';
  }

  @override
  String get wordtilesErrorLine => 'کاشی‌ها باید در یک ردیف یا یک ستون باشند.';

  @override
  String get wordtilesErrorGap => 'بین کاشی‌ها یک خانهٔ خالی مانده است.';

  @override
  String get wordtilesErrorShort => 'واژهٔ اول دست‌کم دو حرف لازم دارد.';

  @override
  String get wordtilesErrorConnect =>
      'کاشی‌ها باید به واژه‌ای روی صفحه وصل باشند.';

  @override
  String get wordtilesErrorUnknownWord => 'یکی از واژه‌ها در واژه‌نامه نیست.';

  @override
  String get wordtilesErrorAnswerFirst =>
      'اول واژهٔ قبلی را بپذیر یا به آن اعتراض کن.';

  @override
  String get wordtilesErrorOther => 'نمی‌توانی کاشی‌ها را این‌طور بگذاری.';

  @override
  String wordtilesOpenPlacement(String player, String words, int score) {
    return '$player $words را با $score امتیاز گذاشت.';
  }

  @override
  String get wordtilesAccept => 'پذیرفتن';

  @override
  String get wordtilesChallenge => 'اعتراض';

  @override
  String get wordtilesChallengeTitle => 'به واژه اعتراض می‌کنی؟';

  @override
  String wordtilesChallengeBodyFree(String player) {
    return 'بدون واژه‌نامه نظر تو تعیین می‌کند: $player کاشی‌ها را پس می‌گیرد و امتیازی نمی‌گیرد. بعد نوبت توست.';
  }

  @override
  String get wordtilesChallengeBodyDict =>
      'واژه‌نامه تعیین می‌کند. اگر واژه در آن باشد، نوبتت را از دست می‌دهی.';

  @override
  String wordtilesEndPending(String player) {
    return '$player همهٔ کاشی‌هایش را گذاشت. اگر بپذیری، بازی تمام می‌شود.';
  }

  @override
  String wordtilesMovePlace(String words, int score) {
    return '$words با $score امتیاز';
  }

  @override
  String wordtilesMoveExchange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کاشی عوض شد',
      one: 'یک کاشی عوض شد',
    );
    return '$_temp0';
  }

  @override
  String get wordtilesMovePass => 'پاس داد';

  @override
  String wordtilesMoveChallengeWithdrawn(String words) {
    return 'اعتراض کرد: $words پس گرفته شد';
  }

  @override
  String get wordtilesMoveChallengeFailed => 'اعتراض کرد، ولی واژه‌ها درست‌اند';

  @override
  String get wordtilesMoveAccept => 'پذیرفت';

  @override
  String get wordtilesBlankTitle => 'کاشی خالی کدام حرف باشد؟';

  @override
  String get wordtilesPremiumDoubleLetter => 'ح×2';

  @override
  String get wordtilesPremiumTripleLetter => 'ح×3';

  @override
  String get wordtilesPremiumDoubleWord => 'و×2';

  @override
  String get wordtilesPremiumTripleWord => 'و×3';

  @override
  String get wordtilesOptionTiles => 'حروف';

  @override
  String get wordtilesOptionRtl =>
      'کلمه‌های افقی از راست به چپ خوانده می‌شوند.';

  @override
  String get wordtilesOptionDictionary => 'بررسی با واژه‌نامه';

  @override
  String get wordtilesOptionDictionaryOn =>
      'هر واژه‌ای که گذاشته شود در واژه‌نامه جست‌وجو می‌شود. اگر نبود: پس گرفتن یا پذیرفتن به‌هرحال؛ تصمیم با بازیکن بعدی است.';

  @override
  String get wordtilesOptionDictionaryOff =>
      'بدون واژه‌نامه خودتان داوری می‌کنید: می‌توان به یک واژه اعتراض کرد.';

  @override
  String get wordtilesOptionsNext => 'بعدی';

  @override
  String get wordtilesDictLoading => 'در حال بارگذاری واژه‌نامه…';

  @override
  String get wordtilesDictLoadFailed => 'واژه‌نامه بارگذاری نشد.';

  @override
  String get wordtilesUnknownTitle => 'در واژه‌نامه نیست';

  @override
  String wordtilesUnknownBody(String words, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '«$words» در واژه‌نامه نیست.',
    );
    return '$_temp0';
  }

  @override
  String get wordtilesUnknownWithdraw => 'پس گرفتن';

  @override
  String get wordtilesUnknownAllow => 'به‌هرحال بپذیر';

  @override
  String wordtilesMovePlaceAllowed(String words, int score, String allowed) {
    return '$words با $score امتیاز (پذیرفته: $allowed)';
  }

  @override
  String get wordtilesBench => 'نیمکت تمرین';

  @override
  String get wordtilesBenchClear => 'برگرداندن همه حرف‌ها از نیمکت';

  @override
  String get wordtilesBenchHint =>
      'حرف‌ها را اینجا بکشید تا واژه‌ها را امتحان کنید.';

  @override
  String get wordtilesCoachBench1 =>
      'نیمکت تمرین مثل دفترچهٔ یادداشت شماست: حرف‌ها را اینجا بکشید و واژه‌ها را امتحان کنید.';

  @override
  String get wordtilesCoachBench2 =>
      'فقط امتیاز حرف‌ها را جمع می‌زند و بررسی نمی‌کند که واژه درست است یا نه.';

  @override
  String get wordtilesCoachBench3 =>
      'با این دکمه همهٔ حرف‌ها برمی‌گردند. نیمکت شما را فقط خودتان می‌بینید.';

  @override
  String wordtilesCoachStep(int step, int count) {
    return '$step از $count';
  }

  @override
  String get wordtilesCoachNext => 'بعدی';

  @override
  String get wordtilesCoachDone => 'فهمیدم';

  @override
  String get wordtilesCoachSkip => 'رد شدن';

  @override
  String get wordtilesPassTitle => 'نوبت را رد می‌کنی؟';

  @override
  String wordtilesPassBody(int count, int limit) {
    return 'نوبتت بدون امتیاز تمام می‌شود. نوبت‌های پشت‌سرهم بدون امتیاز: $count از $limit. با $limit بازی تمام می‌شود.';
  }

  @override
  String get wordtilesBlankScore => 'کاشی خالی 0 امتیاز دارد.';

  @override
  String get wordtilesHelpGoal =>
      'مثل جدول کلمات متقاطع واژه بگذارید. هر حرف امتیاز دارد (عدد کوچک). واژهٔ اول از روی ستارهٔ وسط می‌گذرد و هر واژهٔ بعدی به واژه‌های روی صفحه وصل می‌شود.';

  @override
  String get wordtilesHelpPremium => 'خانه‌های جایزه';

  @override
  String get wordtilesHelpDoubleLetter => 'امتیاز حرف دوبرابر';

  @override
  String get wordtilesHelpTripleLetter => 'امتیاز حرف سه‌برابر';

  @override
  String get wordtilesHelpDoubleWord => 'امتیاز کل واژه دوبرابر';

  @override
  String get wordtilesHelpTripleWord => 'امتیاز کل واژه سه‌برابر';

  @override
  String get wordtilesHelpPremiumOnce =>
      'خانه‌های جایزه فقط در نوبتی حساب می‌شوند که کاشی روی آن‌ها گذاشته شود.';

  @override
  String wordtilesHelpBingo(int count, int bonus) {
    return 'هر $count کاشی در یک نوبت: $bonus امتیاز اضافه.';
  }

  @override
  String get wordtilesHelpBlank =>
      'کاشی خالی هر حرفی می‌شود که انتخاب کنی، اما 0 امتیاز دارد. یک 0 کوچک رویش دیده می‌شود.';

  @override
  String wordtilesHelpSwap(int count) {
    return 'عوض کردن: کاشی‌ها را به کیسه برگردان و کاشی تازه بردار. فقط تا وقتی که دست‌کم $count کاشی در کیسه باشد، و نوبت را می‌گیرد.';
  }

  @override
  String wordtilesHelpPass(int limit) {
    return 'رد کردن: یک نوبت را رد می‌کنی. بعد از $limit نوبت پشت‌سرهم بدون امتیاز، بازی تمام می‌شود.';
  }

  @override
  String get wordtilesHelpDictionary =>
      'با «بررسی با واژه‌نامه» هر واژه هنگام گذاشتن جست‌وجو می‌شود. اگر نبود، کاشی‌ها را پس بگیرید یا «به‌هرحال بپذیر» را بزنید؛ تصمیم با بازیکن بعدی است. واژه‌های پذیرفته‌شده در تاریخچه می‌آیند.';

  @override
  String get wordtilesHelpChallenge =>
      'بدون واژه‌نامه می‌توان به واژهٔ آخر اعتراض کرد: کاشی‌ها پس گرفته می‌شوند و امتیازی ندارند.';

  @override
  String get wordtilesHelpBench =>
      'روی نیمکت تمرین واژه‌ها را امتحان می‌کنی. فقط امتیاز حرف‌ها را نشان می‌دهد، نه این‌که واژه هست یا نه.';

  @override
  String get wordtilesHelpZoom =>
      'با دو انگشت صفحه را بزرگ و کوچک و جابه‌جا می‌کنی. کاشی‌ای را که تازه گذاشته‌ای مستقیم بکش تا جابه‌جا شود؛ یک لمس آن را برمی‌گرداند.';

  @override
  String get wordtilesHelpEnd =>
      'بازی وقتی تمام می‌شود که کیسه خالی باشد و کسی همهٔ کاشی‌هایش را گذاشته باشد. امتیاز کاشی‌های باقی‌مانده کم می‌شود و کسی که تمام کرده آن را می‌گیرد.';

  @override
  String get wordtilesHelpEndNoRest =>
      'بازی وقتی تمام می‌شود که کیسه خالی باشد و کسی همهٔ کاشی‌هایش را گذاشته باشد. کاشی‌های باقی‌مانده حساب نمی‌شوند.';

  @override
  String wordtilesResultRack(String points) {
    return 'کاشی‌های باقی‌مانده: $points';
  }

  @override
  String wordtilesResultBestWord(String word, String player, int score) {
    return 'بهترین واژه: $word ($player، $score امتیاز)';
  }

  @override
  String wordtilesResultAllowed(String words) {
    return 'پذیرفته‌شده به‌هرحال: $words';
  }

  @override
  String engineReasonWordtilesPlayedOut(int a, int b) {
    return 'همهٔ کاشی‌ها گذاشته شد، نتیجهٔ نهایی $a : $b';
  }

  @override
  String engineReasonWordtilesScoreless(int turns, int a, int b) {
    return '$turns نوبت بدون امتیاز، نتیجهٔ نهایی $a : $b';
  }

  @override
  String get engineReasonWordtilesPlayedOutSeats => 'همهٔ کاشی‌ها گذاشته شد';

  @override
  String engineReasonWordtilesScorelessSeats(int turns) {
    return '$turns نوبت بدون امتیاز';
  }

  @override
  String get webBetaBadge => 'آزمایشی';

  @override
  String get aboutWebBeta =>
      'نسخهٔ آزمایشی وب – بازی روی چند دستگاه در اپ ممکن است.';

  @override
  String get networkUnavailableWeb =>
      'هنوز در مرورگر در دسترس نیست – با اپ می‌شود روی چند دستگاه بازی کرد.';

  @override
  String get appBetaTeaser => 'نسخهٔ آزمایشی اپ در حال آماده‌سازی است.';

  @override
  String get appBetaIos => 'امتحان اپ برای iPhone و iPad';

  @override
  String get appBetaAndroid => 'دریافت اپ برای Android';

  @override
  String wordtilesOptionsSummaryDict(String language) {
    return '$language · با واژه‌نامه';
  }

  @override
  String wordtilesOptionsSummaryFree(String language) {
    return '$language · بدون واژه‌نامه';
  }

  @override
  String wordtilesOpenPlacementJoker(String player, String words, int score) {
    return '$player $words را با $score امتیاز گذاشت (با عوض کردن کاشی خالی).';
  }

  @override
  String get wordtilesOptionJoker => 'عوض کردن کاشی خالی';

  @override
  String get wordtilesOptionJokerExplain =>
      'قانون جایگزین: اگر حرفی را داری که یک کاشی خالیِ روی صفحه به جای آن است، می‌توانی آن را همان‌جا بگذاری و کاشی خالی را برداری. بعد در همان نوبت کاشی هم می‌گذاری.';

  @override
  String get wordtilesOptionRest => 'کم کردن کاشی‌های باقی‌مانده';

  @override
  String get wordtilesOptionRestExplain =>
      'قاعدهٔ جایگزین: در پایان امتیاز کاشی‌های باقی‌ماندهٔ هر کس کم می‌شود و کسی که همهٔ کاشی‌هایش را گذاشته آن را می‌گیرد. خاموش: فقط کلمه‌های گذاشته‌شده حساب می‌شوند.';

  @override
  String wordtilesOptionsSummaryJoker(String summary) {
    return '$summary · عوض کردن کاشی خالی';
  }

  @override
  String wordtilesOptionsSummaryNoRest(String summary) {
    return '$summary · بدون کم کردن باقی‌مانده';
  }

  @override
  String get wordtilesHintJoker =>
      'حرف همانند را روی یک کاشی خالیِ صفحه بکش تا کاشی خالی را برداری.';

  @override
  String get wordtilesJokerStaged =>
      'کاشی خالی برداشته شد. حالا کاشی هم بگذار، وگرنه تعویض حساب نمی‌شود.';

  @override
  String wordtilesMoveJoker(String move) {
    return '$move (با عوض کردن کاشی خالی)';
  }

  @override
  String wordtilesUnknownAskNet(String player) {
    return 'می‌توانی حرف‌ها را پس بگیری یا از $player بپرسی که به‌هرحال حساب شود یا نه.';
  }

  @override
  String wordtilesUnknownDeclinedBefore(String player) {
    return '$player قبلاً رد کرده است. حرف‌ها را پس بگیر.';
  }

  @override
  String get wordtilesAllowTitle => 'به‌هرحال پذیرفته شود؟';

  @override
  String wordtilesAllowBody(String player, String words) {
    return '$player می‌خواهد «$words» پذیرفته شود؛ موافقی؟';
  }

  @override
  String get wordtilesAllowAccept => 'پذیرفتن';

  @override
  String get wordtilesAllowDecline => 'رد کردن';

  @override
  String wordtilesAllowDeciding(String player) {
    return '$player تصمیم می‌گیرد…';
  }

  @override
  String get wordtilesAllowYouDecide => 'تصمیم با توست';

  @override
  String wordtilesAllowLine(String player, String words, int score) {
    return '$player می‌خواهد «$words» پذیرفته شود ($score امتیاز).';
  }

  @override
  String wordtilesAllowDeclined(String player, String words) {
    return '$player «$words» را رد کرد.';
  }

  @override
  String wordtilesMoveAllowRequest(String words, int score) {
    return 'درخواست پذیرش $words ($score امتیاز)';
  }

  @override
  String wordtilesMoveAllowAccept(String words, int score) {
    return 'موافقت: $words حساب شد ($score امتیاز)';
  }

  @override
  String wordtilesMoveAllowDecline(String words) {
    return 'رد شد: $words';
  }

  @override
  String get menuGameMauMau => 'Mau-Mau';

  @override
  String get menuDescMauMau => 'کارت‌های جور بازی کن تا دستت خالی شود';

  @override
  String get engineReasonMaumauEmptyHand => 'همهٔ کارت‌ها بازی شد';

  @override
  String get maumauSuitClubs => 'خاج';

  @override
  String get maumauSuitSpades => 'پیک';

  @override
  String get maumauSuitHearts => 'دل';

  @override
  String get maumauSuitDiamonds => 'خشت';

  @override
  String get maumauRankJack => 'سرباز';

  @override
  String get maumauRankQueen => 'بی‌بی';

  @override
  String get maumauRankKing => 'شاه';

  @override
  String get maumauRankAce => 'آس';

  @override
  String get maumauRankLetterJack => 'J';

  @override
  String get maumauRankLetterQueen => 'Q';

  @override
  String get maumauRankLetterKing => 'K';

  @override
  String get maumauRankLetterAce => 'A';

  @override
  String maumauCardName(String suit, String rank) {
    return '$rank $suit';
  }

  @override
  String get maumauOptionsIntro => 'با کدام قانون‌ها بازی کنیم؟';

  @override
  String get maumauOptionsNext => 'بعدی';

  @override
  String get maumauOptionSeven => '7: دو کارت برداشتن';

  @override
  String get maumauOptionSevenExplain =>
      'بعد از 7، طرف مقابل 2 کارت برمی‌دارد.';

  @override
  String get maumauOptionStack => '7 روی 7';

  @override
  String get maumauOptionStackExplain =>
      'هر کس 7 دارد، آن را رویش می‌گذارد. آن‌وقت طرف مقابل 4 کارت برمی‌دارد.';

  @override
  String get maumauOptionEight => '8: یک نوبت رد';

  @override
  String get maumauOptionEightExplain => 'بعد از 8، نوبت طرف مقابل رد می‌شود.';

  @override
  String get maumauOptionJackInfo =>
      'سرباز: تقریباً همیشه جور است. هر کس آن را بازی کند، یک خال می‌خواهد.';

  @override
  String get maumauOptionJackOnJack => 'سرباز روی سرباز';

  @override
  String get maumauOptionJackOnJackExplain =>
      'سرباز را می‌شود روی سرباز هم گذاشت.';

  @override
  String get maumauOptionAce => 'آس: دوباره';

  @override
  String get maumauOptionAceExplain =>
      'هر کس آس بازی کند، فوراً دوباره نوبت دارد.';

  @override
  String get maumauOptionMau => 'گفتن «Mau!»';

  @override
  String get maumauOptionMauExplain =>
      'با کارت یکی‌مانده‌به‌آخر اول «Mau!» را بزن. اگر یادت برود، یک کارت جریمه برمی‌داری.';

  @override
  String maumauOpponentCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return '$player: $_temp0';
  }

  @override
  String maumauYourCards(int count) {
    return 'کارت‌های تو ($count)';
  }

  @override
  String maumauStock(int count) {
    return 'دسته: $count';
  }

  @override
  String maumauStockLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return 'دستهٔ برداشتن، $_temp0';
  }

  @override
  String get maumauDiscard => 'کارت‌های بازی‌شده';

  @override
  String maumauWish(String suit) {
    return 'خواسته: $suit';
  }

  @override
  String get maumauDraw => 'یک کارت بردار';

  @override
  String maumauDrawPenalty(int count) {
    return '$count کارت بردار';
  }

  @override
  String get maumauKeep => 'نگه دار';

  @override
  String get maumauPass => 'رد کن';

  @override
  String get maumauMauButton => 'Mau!';

  @override
  String get maumauContinue => 'ادامه';

  @override
  String get maumauPickSuitTitle => 'کدام خال را می‌خواهی؟';

  @override
  String get maumauDrewNoFit => 'این کارت را برداشتی. جور نیست.';

  @override
  String maumauDrewPenalty(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return '$_temp0 برداشتی. کارت‌های تازه در دستت:';
  }

  @override
  String get maumauHintPlay => 'یک کارت جور بازی کن یا یک کارت بردار.';

  @override
  String maumauHintWish(String suit) {
    return 'خال خواسته‌شده: $suit. از همین خال بازی کن یا کارت بردار.';
  }

  @override
  String maumauHintPenalty(int count) {
    return 'باید $count کارت برداری.';
  }

  @override
  String maumauHintPenaltyStack(int count) {
    return 'یک 7 بازی کن یا $count کارت بردار.';
  }

  @override
  String get maumauHintDrawn => 'کارت برداشته جور است. بازی‌اش کن یا نگهش دار.';

  @override
  String get maumauHintPass => 'چیزی برای برداشتن نمانده. باید رد کنی.';

  @override
  String get maumauHintMau =>
      'کارت یکی‌مانده‌به‌آخر: اول «Mau!» را بزن، بعد بازی کن.';

  @override
  String maumauLastPlayed(String player, String card) {
    return '$player $card را بازی کرد.';
  }

  @override
  String maumauLastPlayedWish(String player, String card, String suit) {
    return '$player $card را بازی کرد و $suit می‌خواهد.';
  }

  @override
  String maumauLastDrew(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return '$player $_temp0 برداشت.';
  }

  @override
  String maumauLastDrewPenalty(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت جریمه',
      one: 'یک کارت جریمه',
    );
    return '$player $_temp0 برداشت.';
  }

  @override
  String maumauLastKept(String player) {
    return '$player یک کارت برداشت و نگهش داشت.';
  }

  @override
  String maumauLastPassed(String player) {
    return '$player رد کرد.';
  }

  @override
  String maumauExtraMau(String player) {
    return '$player می‌گوید «Mau!».';
  }

  @override
  String maumauExtraForgotMau(String player) {
    return '$player «Mau!» را فراموش کرد و یک کارت جریمه برمی‌دارد.';
  }

  @override
  String maumauExtraPenalty(String player, int count) {
    return '$player باید $count کارت بردارد.';
  }

  @override
  String get coachNext => 'بعدی';

  @override
  String get coachDone => 'شروع کنیم!';

  @override
  String get coachSkip => 'رد شدن';

  @override
  String get maumauCoachPlay =>
      'روی یک کارت جور بزن تا بازی‌اش کنی. کارت‌های جور بالاترند و قاب دارند.';

  @override
  String get maumauCoachDraw =>
      'هیچ‌کدام جور نیست؟ روی دستهٔ برداشتن بزن و یک کارت بردار.';

  @override
  String get maumauCoachWin =>
      'هر کس زودتر همهٔ کارت‌هایش تمام شود، برنده است.';

  @override
  String get maumauCoachWinMau =>
      'هر کس زودتر همهٔ کارت‌هایش تمام شود، برنده است. پیش از کارت یکی‌مانده‌به‌آخر «Mau!» را بزن.';

  @override
  String maumauChainBadge(String sum, int count) {
    return '$sum = $count کارت بردار';
  }

  @override
  String maumauExtraPenaltyStacked(String player, int count) {
    return '7‌ها روی هم جمع می‌شوند: $player حالا باید $count کارت بردارد.';
  }

  @override
  String maumauExtraAgain(String player) {
    return 'نوبت $player رد می‌شود.';
  }

  @override
  String maumauExtraAce(String player) {
    return '$player دوباره نوبت دارد.';
  }

  @override
  String get maumauExtraReshuffled =>
      'کارت‌های بازی‌شده بُر خوردند و دستهٔ تازه شدند.';

  @override
  String maumauMovePlay(String card) {
    return '$card را بازی کرد';
  }

  @override
  String maumauMovePlayWish(String card, String suit) {
    return '$card را بازی کرد، $suit می‌خواهد';
  }

  @override
  String maumauMoveDraw(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت',
      one: 'یک کارت',
    );
    return '$_temp0 برداشت';
  }

  @override
  String get maumauMovePass => 'رد کرد';

  @override
  String get maumauMoveKeep => 'کارت برداشته را نگه داشت';

  @override
  String get menuGameMaexchen => 'میا';

  @override
  String get menuDescMaexchen => 'تاس بیندازید، بلوف بزنید، دست را رو کنید';

  @override
  String get engineReasonMaexchenNoLives => 'دیگر جانی نمانده';

  @override
  String get maexchenOptionLives => 'جان‌ها در شروع';

  @override
  String get maexchenOptionDouble => 'میای دوبل';

  @override
  String get maexchenOptionDoubleExplain =>
      'هر چیزی دربارهٔ میا دوبل حساب می‌شود: شک به یک میای واقعی یا لو رفتن یک میای تقلبی 2 جان می‌گیرد.';

  @override
  String get maexchenOptionsNext => 'بعدی';

  @override
  String get maexchenRoll => 'تاس بینداز';

  @override
  String get maexchenPeek => 'نگاه کن';

  @override
  String get maexchenCover => 'بپوشان';

  @override
  String get maexchenPickTitle => 'چه اعلام می‌کنی؟';

  @override
  String maexchenAnnounce(String value) {
    return '$value را اعلام کن';
  }

  @override
  String get maexchenOrder =>
      'از کوچک به بزرگ: 31، 32 … 65، بعد جفت‌ها 11 … 66، بعد میا (21).';

  @override
  String get maexchenBelieve => 'باور می‌کنم';

  @override
  String get maexchenDoubt => 'شک دارم';

  @override
  String get maexchenGiveUp => 'یک جان بده';

  @override
  String maexchenAnnounced(String player, String value) {
    return '$player می‌گوید $value';
  }

  @override
  String get maexchenNewRound => 'دور جدید: هر عددی مجاز است';

  @override
  String get maexchenHintRoll =>
      'تاس بینداز را بزن، بعد یواشکی زیر لیوان را نگاه کن.';

  @override
  String maexchenHintBelieved(String value) {
    return '$value را باور کردی. تاس بینداز و بیشتر از $value اعلام کن.';
  }

  @override
  String get maexchenHintAnnounceFirst =>
      'یواشکی نگاه کن و یک عدد اعلام کن. بلوف زدن مجاز است!';

  @override
  String maexchenHintAnnounceHigher(String value) {
    return 'بیشتر از $value اعلام کن. بلوف زدن مجاز است!';
  }

  @override
  String maexchenHintRespond(String player, String value) {
    return '$player می‌گوید $value. باور می‌کنی؟';
  }

  @override
  String maexchenHintRespondMaexchen(String player) {
    return '$player می‌گوید میا! بالاتر از این نیست: شک می‌کنی یا یک جان می‌دهی؟';
  }

  @override
  String maexchenUnderCup(String value) {
    return 'زیر لیوان: $value';
  }

  @override
  String maexchenVerdictBluff(String player) {
    return 'بلوف بود! $player یک جان از دست می‌دهد.';
  }

  @override
  String maexchenVerdictTrue(String player) {
    return 'راست بود! $player یک جان از دست می‌دهد.';
  }

  @override
  String maexchenVerdictTrueTwo(String player) {
    return 'میای واقعی! $player 2 جان از دست می‌دهد.';
  }

  @override
  String maexchenVerdictBluffTwo(String player) {
    return 'میای تقلبی! $player 2 جان از دست می‌دهد.';
  }

  @override
  String maexchenVerdictGaveUp(String player) {
    return '$player یک جان می‌دهد. لیوان بسته می‌ماند.';
  }

  @override
  String maexchenLivesOf(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جان',
    );
    return '$player: $_temp0';
  }

  @override
  String maexchenRoundLabel(int round) {
    return 'دور $round';
  }

  @override
  String get maexchenMoveRoll => 'تاس می‌اندازد';

  @override
  String maexchenMoveAnnounce(String value) {
    return '$value را اعلام می‌کند';
  }

  @override
  String get maexchenMoveBelieve => 'باور می‌کند';

  @override
  String get maexchenMoveDoubt => 'شک می‌کند';

  @override
  String get maexchenMoveGiveUp => 'یک جان می‌دهد';

  @override
  String get maexchenMaexchenName => 'میا';

  @override
  String get maexchenMaexchenCall => 'میا!';

  @override
  String get maexchenAnnouncedLabel => 'اعلام‌شده';

  @override
  String get maexchenPickFirst => 'یک عدد انتخاب کن';

  @override
  String get maexchenShakeHint => 'یا گوشی را تکان بده';

  @override
  String get shakeToRollSetting => 'تکان دادن برای ریختن تاس';

  @override
  String get shakeToRollExplain =>
      'گوشی را مثل لیوان تاس تکان بده، به جای زدن روی «تاس بینداز».';

  @override
  String get confirmMoveSetting => 'تأیید حرکت';

  @override
  String get confirmMoveHelper => 'حرکت فقط بعد از زدن «حرکت بده» حساب می‌شود.';

  @override
  String get confirmMoveCommit => 'حرکت بده';

  @override
  String get confirmMoveBack => 'حرکت دیگر';

  @override
  String get confirmMoveHint =>
      'این حرکت درست است؟ روی «حرکت بده» یا «حرکت دیگر» بزن.';

  @override
  String get confirmMoveOn => 'تأیید حرکت: روشن است.';

  @override
  String get confirmMoveOff => 'تأیید حرکت: خاموش است.';

  @override
  String get rulesButton => 'قانون‌ها';

  @override
  String get menuCards => 'کارت‌ها';

  @override
  String rulesTitle(String game) {
    return 'قانون‌های بازی: $game';
  }

  @override
  String playerCount(int count) {
    return '$count بازیکن';
  }

  @override
  String playerCountRange(int min, int max) {
    return '$min تا $max بازیکن';
  }

  @override
  String get rulesGoal => 'هدف';

  @override
  String get rulesTurn => 'یک نوبت چطور پیش می‌رود';

  @override
  String get rulesSpecial => 'قانون‌ها';

  @override
  String get rulesHouse => 'قانون‌های جایگزین';

  @override
  String get rulesHouseInGame => 'قانون‌های جایگزین در این بازی';

  @override
  String get rulesHouseMenuNote =>
      'این‌ها پیشنهاد ما هستند. پیش از بازی می‌توانید قانون‌های جایگزین را تغییر دهید.';

  @override
  String get rulesNewHere => 'تازه آمده‌ای؟ روش بازی';

  @override
  String get rulesCoachHere => 'همهٔ قانون‌ها را اینجا پیدا می‌کنی.';

  @override
  String get rulesConnect4Goal =>
      '4 تا از مهره‌هایت را در یک ردیف بچین: افقی، عمودی یا مورب.';

  @override
  String get rulesConnect4Turn =>
      'روی یک ستون بزن. مهره‌ات پایین می‌افتد، روی پایین‌ترین جای خالی.\nبعد نوبت طرف مقابل است.\nبازیکن 1 شروع می‌کند.';

  @override
  String get rulesConnect4Special =>
      'صفحه 7 ستون و 6 ردیف دارد.\nدر ستونِ پر دیگر مهره‌ای جا نمی‌شود.\nاگر صفحه پر شود و هیچ‌کس 4 تا در یک ردیف نداشته باشد، بازی مساوی است.';

  @override
  String get rulesMuehleGoal =>
      'آن‌قدر از مهره‌های طرف مقابل بردار تا فقط 2 تا برایش بماند. یا مهره‌هایش را طوری گیر بینداز که دیگر نتواند حرکت کند.';

  @override
  String get rulesMuehleTurn =>
      'هر بازیکن 9 مهره دارد. بازیکن 1 شروع می‌کند.\nاول به نوبت هر بار یک مهره روی یک خانهٔ خالی می‌گذارید.\nوقتی همهٔ مهره‌ها گذاشته شد، یک مهره را در امتداد یک خط به خانهٔ خالیِ کنارش می‌بری.\nاگر فقط 3 مهره برایت مانده باشد، می‌توانی بپری: به هر خانهٔ خالی.';

  @override
  String get rulesMuehleMill =>
      '3 مهره روی یک خط یک دوز می‌سازند. آن‌وقت یک مهره از طرف مقابل برمی‌داری.';

  @override
  String get rulesMuehleSpecial =>
      'مهره‌هایی که در دوز هستند در امان‌اند. فقط اگر همهٔ مهره‌های طرف مقابل در دوز باشند، می‌توانی یکی از آن‌ها را برداری.\nاگر یک دوز را باز کنی و دوباره ببندی، باز هم حساب می‌شود.\n50 حرکت پشت‌سرهم بدون برداشتن مهره (حرکت‌های هر دو بازیکن با هم): مساوی.';

  @override
  String get rulesTrumpfGoal =>
      'همهٔ کارت‌ها را ببر. هر کس کارتش تمام شود، می‌بازد.';

  @override
  String get rulesTrumpfTurn =>
      'هر بازیکن 16 کارت به‌صورت یک دستهٔ وارو می‌گیرد. همیشه کارتِ رویی بازی می‌شود.\nکسی که نوبتش است، یکی از ویژگی‌های کارتش را انتخاب می‌کند، مثلاً سرعت.\nمقدار بهتر این دور را می‌برد. بیشتر وقت‌ها بیشتر بهتر است، برای بعضی ویژگی‌ها کمتر. این روی کارت نوشته شده است.\nبرندهٔ دور هر دو کارت را زیر دسته‌اش می‌گذارد و انتخاب بعدی با اوست.\nاول بازیکن 1 انتخاب می‌کند.';

  @override
  String get rulesTrumpfSpecial =>
      'مقدار برابر: دور تعیین‌کننده! هر دو کارت به پاتیل می‌روند و همان کسی که انتخاب کرده بود دوباره انتخاب می‌کند. برندهٔ دور بعد کل پاتیل را هم می‌گیرد.\nبعد از 200 دور، هر کس کارت بیشتری دارد می‌برد. اگر تعدادشان برابر باشد، مساوی است.\nاگر هر دو دسته خالی شوند، باز هم مساوی است.';

  @override
  String get rulesTrumpfPickLow => 'با 3 کارت یا کمتر: انتخاب کن';

  @override
  String get rulesTrumpfPickLowText =>
      'اگر فقط 2 یا 3 کارت برایت مانده باشد، همه را می‌بینی و انتخاب می‌کنی کدام را بازی کنی. کسی که انتخاب می‌کند، اول کارت و بعد ویژگی را انتخاب می‌کند. طرف مقابل وقتی ویژگی را دانست، کارتش را انتخاب می‌کند.';

  @override
  String get rulesSetsGoal =>
      'کوارتت جمع کن: هر 4 کارتِ یک سری. هر کس در پایان کوارتت بیشتری داشته باشد، می‌برد.';

  @override
  String get rulesSetsTurn =>
      'هر بازیکن 8 کارت می‌گیرد. 16 کارت دیگر وارو در دسته می‌مانند.\nکارتی را که کم داری از طرف مقابل بخواه. باید از همان سری دست‌کم یک کارت داشته باشی.\nاگر طرف مقابل آن کارت را داشته باشد، آن را به تو می‌دهد و می‌توانی دوباره بخواهی.\nاگر نداشته باشد، یعنی «ندارد»: یک کارت از دسته برمی‌داری و نوبت طرف مقابل می‌شود.\nاول بازیکن 1 کارت می‌خواهد.';

  @override
  String get rulesSetsSpecial =>
      'وقتی هر 4 کارتِ یک سری را داری، کوارتت را فوراً زمین می‌گذاری.\nاگر همان کارتی را که خواسته بودی از دسته برداری، باز هم نوبت طرف مقابل است.\nاگر دیگر کارتی نداری، یکی از دسته برمی‌داری.\nوقتی هر 8 کوارتت زمین گذاشته شد، بازی تمام است. 4 به 4 مساوی است.';

  @override
  String get rulesSchiffeGoal =>
      'همهٔ کشتی‌های طرف مقابل را غرق کن، پیش از آن‌که کشتی‌های تو را غرق کند.';

  @override
  String get rulesSchiffeTurn =>
      'اول هر بازیکن ناوگانش را پنهانی روی دریای خودش می‌چیند که 10 در 10 خانه دارد. بازیکن 1 شروع می‌کند.\nبعد به نوبت شلیک می‌کنید: روی یک خانه در دریای طرف مقابل بزن.\nبه هر خانه فقط یک بار شلیک می‌کنی.';

  @override
  String get rulesSchiffeMiss => 'آب: خطا. حالا نوبت طرف مقابل است.';

  @override
  String get rulesSchiffeHit => 'اصابت! می‌توانی دوباره شلیک کنی.';

  @override
  String get rulesSchiffeSunk =>
      'غرق شد: به همهٔ خانه‌های کشتی اصابت شده است. می‌فهمی کدام کشتی بود.';

  @override
  String get rulesSchiffeFleet => 'ناوگان';

  @override
  String rulesSchiffeShip(int count, String ship, int length) {
    return '$count × $ship ($length خانه)';
  }

  @override
  String get rulesSchiffeSpecial =>
      'کشتی‌ها صاف قرار می‌گیرند: افقی یا عمودی.\nکشتی‌ها نباید به هم بچسبند، حتی از گوشه.';

  @override
  String get rulesGoGoal =>
      'پرچم طرف مقابل را تصرف کن. اگر طرف مقابل دیگر نتواند حرکت کند هم می‌بری.';

  @override
  String get rulesGoTurn =>
      'اول هر بازیکن 40 مهره‌اش را پنهانی روی 4 ردیف خودش می‌چیند. درجهٔ هر مهره را فقط صاحبش می‌بیند.\nبازیکن 1 اول می‌چیند و اول حرکت می‌کند.\nدر نوبتت یک مهره را 1 خانه به جلو، عقب، چپ یا راست می‌بری. هرگز مورب.\nهیچ مهره‌ای نمی‌تواند وارد دو دریاچهٔ وسط شود.';

  @override
  String get rulesGoFightTitle => 'کدام مهره کدام را می‌زند؟';

  @override
  String get rulesGoFight =>
      'اگر روی مهرهٔ طرف مقابل بروی، با هم می‌جنگند. بعد هر دو بازیکن می‌بینند کدام مهره‌ها بودند.\nدرجهٔ بالاتر می‌برد. بازنده بیرون می‌افتد.\nدرجهٔ برابر: هر دو بیرون می‌افتند.';

  @override
  String get rulesGoPieces => 'مهره‌ها';

  @override
  String rulesGoRank(int rank) {
    return 'درجهٔ $rank';
  }

  @override
  String rulesGoCount(int count) {
    return '$count ×';
  }

  @override
  String get rulesGoMarshal =>
      'قوی‌ترین مهره. فقط به جاسوس می‌بازد، آن هم وقتی جاسوس حمله کند.';

  @override
  String get rulesGoScout =>
      'در خط مستقیم هر قدر بخواهد از روی خانه‌های خالی می‌رود و در پایان می‌تواند حمله کند. اگر بیشتر از 1 خانه برود، هر دو بازیکن می‌بینند که دیده‌بان است.';

  @override
  String get rulesGoMiner =>
      'بمب‌ها را خنثی می‌کند: اگر به یکی حمله کند، جای آن را می‌گیرد.';

  @override
  String get rulesGoSpy =>
      'ضعیف‌ترین مهره. ولی اگر جاسوس به مارشال حمله کند، جاسوس می‌برد.';

  @override
  String get rulesGoBomb =>
      'هرگز حرکت نمی‌کند. هر مهره‌ای به آن حمله کند بیرون می‌افتد و بمب می‌ماند. فقط مین‌یاب آن را خنثی می‌کند.';

  @override
  String get rulesGoFlag =>
      'هرگز حرکت نمی‌کند. هر کس به آن حمله کند، بازی را می‌برد.';

  @override
  String get rulesGoSpecial =>
      'یک مهره حداکثر 3 بار پشت‌سرهم می‌تواند بین همان دو خانه رفت‌وبرگشت کند.\nوقتی مهره‌ای حرکت کرد، طرف مقابل می‌داند: نه بمب است و نه پرچم.\n200 حرکت پشت‌سرهم بدون نبرد: مساوی. همین‌طور وقتی هیچ‌کس دیگر نتواند حرکت کند.';

  @override
  String get rulesGoZoom =>
      'با دو انگشت صفحه را بزرگ و کوچک و جابه‌جا می‌کنی. ذره‌بین روی مهرهٔ انتخاب‌شده بزرگ‌نمایی می‌کند؛ یک لمس دیگر کل صفحه را نشان می‌دهد.';

  @override
  String get rulesChessGoal =>
      'شاه طرف مقابل را مات کن: شاه زیر حمله است و دیگر راه فرار ندارد.';

  @override
  String get rulesChessTurn =>
      'سفید شروع می‌کند، بعد به نوبت حرکت می‌کنید.\nروی یکی از مهره‌هایت بزن و بعد روی یک خانه. اگر مهرهٔ طرف مقابل آنجا باشد، آن را می‌زنی.\nفقط اسب می‌تواند از روی مهره‌های دیگر بپرد.';

  @override
  String get rulesChessPieces => 'مهره‌ها چطور حرکت می‌کنند';

  @override
  String get rulesChessKing => '1 خانه به هر طرف.';

  @override
  String get rulesChessQueen => 'هر قدر بخواهد، مستقیم یا مورب.';

  @override
  String get rulesChessRook => 'هر قدر بخواهد، مستقیم.';

  @override
  String get rulesChessBishop => 'هر قدر بخواهد، مورب.';

  @override
  String get rulesChessKnight =>
      'به شکل L: یعنی 2 خانه مستقیم، بعد 1 خانه به کنار. از روی مهره‌ها می‌پرد.';

  @override
  String get rulesChessPawn =>
      '1 خانه به جلو، در اولین حرکتش 2 خانه هم می‌تواند. 1 خانه مورب به جلو مهره می‌زند.';

  @override
  String get rulesChessSpecial =>
      'کیش: شاهت زیر حمله است. باید فوراً نجاتش بدهی. حرکتی که بعد از آن شاهت در کیش بماند مجاز نیست.\nمات: شاه در کیش است و نمی‌شود نجاتش داد. هر کس مات کند، می‌برد.\nقلعه‌رفتن: شاه و رخ هنوز حرکت نکرده‌اند و بینشان خالی است. شاه 2 خانه به سمت رخ می‌رود و رخ می‌پرد کنارش. وقتی شاه در کیش است یا باید از خانه‌ای زیر حمله بگذرد، مجاز نیست.\nآن‌پاسان: اگر پیاده‌ای 2 خانه برود و کنار پیادهٔ تو بایستد، می‌توانی درست در حرکت بعدی‌ات آن را مورب بزنی، انگار فقط 1 خانه رفته بود.\nارتقا: وقتی پیاده به ردیف آخر برسد، وزیر، رخ، فیل یا اسب می‌شود. خودت انتخاب می‌کنی.';

  @override
  String get rulesChessDrawTitle => 'مساوی';

  @override
  String get rulesChessDraw =>
      'پات: کسی که نوبتش است نمی‌تواند حرکت کند، ولی در کیش نیست.\nمهره‌های کافی برای مات کردن نمانده است.\nهمان وضعیت برای بار 3 پیش می‌آید.\n75 حرکت از هر بازیکن بدون زدن مهره و بدون حرکت پیاده.\nمساوی توافقی: کسی که نوبتش است می‌تواند مساوی پیشنهاد بدهد. طرف مقابل می‌پذیرد یا رد می‌کند. کسی که پیشنهاد داده هم می‌تواند به‌جای آن حرکت کند؛ آن‌وقت پیشنهاد لغو می‌شود.';

  @override
  String get rulesWordtilesWin =>
      'هر کس در پایان بیشترین امتیاز را داشته باشد، می‌برد.';

  @override
  String get rulesWordtilesTurn =>
      '7 کاشی در دست داری.\n1 تا 7 کاشی را در یک ردیف یا یک ستون بگذار، بدون خانهٔ خالی بینشان.\nامتیاز همهٔ واژه‌های تازه را می‌گیری، حتی واژه‌هایی که در جهت دیگر ساخته می‌شوند.\nبعد از کیسه کاشی برمی‌داری تا دوباره 7 تا داشته باشی.';

  @override
  String get rulesWordtilesChallengeAfter =>
      'کسی که اعتراض کرده، بعد از آن مثل همیشه نوبتش را بازی می‌کند.';

  @override
  String get rulesWordtilesPlayers =>
      'دو تا چهار نفر روی یک دستگاه، به نوبت بازی می‌کنند. در اتاق دو نفره بازی می‌کنید.';

  @override
  String get rulesWordtilesChallengeNext =>
      'فقط کسی که نوبت بعدی با اوست می‌تواند اعتراض کند.';

  @override
  String get rulesWordtilesScoreless =>
      'اگر بازی تمام شود چون دیگر کسی امتیاز نمی‌گیرد، امتیاز کاشی‌های باقی‌ماندهٔ هر کس از امتیازش کم می‌شود.';

  @override
  String get rulesWordtilesNoRestTitle => 'بدون کم کردن باقی‌مانده';

  @override
  String get rulesWordtilesNoRest =>
      'در پایان چیزی کم یا اضافه نمی‌شود: فقط کلمه‌های گذاشته‌شده حساب می‌شوند.';

  @override
  String get rulesMaumauGoal => 'اولین کسی باش که همهٔ کارت‌هایش تمام می‌شود.';

  @override
  String get rulesMaumauTurn =>
      '32 کارت هست. هر بازیکن 5 کارت می‌گیرد و یک کارت رو به بالا وسط قرار می‌گیرد. بازیکن 1 شروع می‌کند.\nکارتی با همان خال یا همان ارزش رویش بگذار، مثلاً دل روی دل یا 9 روی 9.\nاگر هیچ کارتی جور نیست یا نمی‌خواهی کارتی بگذاری، 1 کارت برمی‌داری. اگر جور باشد، می‌توانی بازی‌اش کنی یا نگهش داری. اگر جور نباشد، نوبت طرف مقابل است.\nوقتی دسته خالی شود، کارت‌های بازی‌شده بُر می‌خورند و دستهٔ تازه می‌شوند.';

  @override
  String get rulesMaumauJack =>
      'سرباز: روی هر کارتی جور است جز سرباز. یک خال می‌خواهی. بعد باید همان خال بیاید یا یک سرباز.';

  @override
  String get rulesMaumauSpecial =>
      'اولین کارت وسط، کارت ویژه حساب نمی‌شود.\n9، 10، بی‌بی و شاه کارت‌های معمولی‌اند.\nهر کس آخرین کارتش را بازی کند می‌برد، حتی با یک کارت ویژه.';

  @override
  String get rulesMaexchenGoal =>
      'همهٔ جان‌هایت را از دست نده. هر کس در پایان هنوز جان داشته باشد، می‌برد.';

  @override
  String get rulesMaexchenTurn =>
      '2 تاس را زیر لیوان بینداز. فقط تو آن‌ها را می‌بینی.\nیک عدد اعلام کن. باید بیشتر از اعلام قبلی باشد. بلوف زدن هم مجاز است!\nطرف مقابل باورت می‌کند یا شک می‌کند.\nاگر باور کند، خودش تاس می‌اندازد و باید عدد بیشتری اعلام کند.\nاگر شک کند، لیوان برداشته می‌شود. اگر تاس‌ها کمتر از عدد اعلام‌شده باشند، اعلام‌کننده یک جان از دست می‌دهد. وگرنه شک‌کننده یک جان از دست می‌دهد.';

  @override
  String get rulesMaexchenOrderTitle => 'کدام پرتاب بالاتر است؟';

  @override
  String get rulesMaexchenOrder =>
      'تاسِ بزرگ‌تر اول خوانده می‌شود: 3 و 1 می‌شود 31.\nاز کوچک به بزرگ: 31، 32، 41، 42، 43 و همین‌طور تا 65.\nجفت‌ها بالاترند: 11، 22، 33، 44، 55، 66.\nاز همه بالاتر 21 است: میا!';

  @override
  String get rulesMaexchenSpecial =>
      'اولین اعلام هر دور می‌تواند هر عددی باشد.\nاگر میا اعلام شود، نمی‌توانی باور کنی. یا شک می‌کنی یا بدون نگاه کردن یک جان می‌دهی.\nهر کس جان از دست بدهد، دور بعد را شروع می‌کند.\nتکان دادن: به جای زدن روی «تاس بینداز»، می‌توانی گوشی را مثل لیوان تکان بدهی.';

  @override
  String rulesMaexchenLives(int count) {
    return 'هر بازیکن با $count جان شروع می‌کند.';
  }

  @override
  String get shakeConsentTitle => 'تاس انداختن با تکان دادن؟';

  @override
  String get shakeConsentBody =>
      'مرورگر الان می‌پرسد که آیا Klunki می‌تواند حرکت گوشی را حس کند. ما فقط برای انداختن تاس از آن استفاده می‌کنیم و روی دستگاه می‌ماند.';

  @override
  String get shakeConsentYes => 'بله، تکان دادن مجاز';

  @override
  String get shakeConsentNo => 'نه، فقط لمس';

  @override
  String get wordtilesHelp => 'روش بازی';

  @override
  String get wordtilesHelpJoker =>
      'عوض کردن کاشی خالی (قانون جایگزین): اگر حرفی را داری که یک کاشی خالیِ روی صفحه به جای آن است، آن را روی کاشی خالی بکش. کاشی خالی به کاشی‌های تو می‌آید و در همان نوبت کاشی هم می‌گذاری (کاشی خالی هم می‌تواند جزو آن‌ها باشد). بدون گذاشتن کاشی، تعویض حساب نمی‌شود. واژهٔ قبلی و امتیازش می‌ماند.';

  @override
  String get wordtilesHelpJokerOn => 'در این بازی روشن است.';

  @override
  String get wordtilesHelpJokerOff =>
      'در این بازی خاموش است. می‌توانید پیش از بازی روشنش کنید.';

  @override
  String get menuGameDiceSheet => 'تاس‌بازی';

  @override
  String get menuDescDiceSheet => 'پنج تاس، یک برگه، تا چهار نفر';

  @override
  String get engineReasonDicesheetAllFilled => 'همه‌ی خانه‌ها پر شده‌اند';

  @override
  String get playerDefaultNameC => 'سارا';

  @override
  String get playerDefaultNameD => 'کاوه';

  @override
  String get seatPlayerCount => 'چند نفر بازی می‌کنند؟';

  @override
  String get seatResignWho => 'چه کسی کنار می‌کشد؟ بقیه ادامه می‌دهند.';

  @override
  String get seatOut => 'کنار کشید';

  @override
  String seatPoints(int points) {
    return '$points امتیاز';
  }

  @override
  String get seatSharedFirst => 'تساوی در جای اول!';

  @override
  String get seatReasonOthersResigned => 'همه‌ی بقیه کنار کشیدند';

  @override
  String get dicesheetBoxOnes => 'یک‌ها';

  @override
  String get dicesheetBoxTwos => 'دوها';

  @override
  String get dicesheetBoxThrees => 'سه‌ها';

  @override
  String get dicesheetBoxFours => 'چهارها';

  @override
  String get dicesheetBoxFives => 'پنج‌ها';

  @override
  String get dicesheetBoxSixes => 'شش‌ها';

  @override
  String get dicesheetBoxThreeKind => 'سه‌تایی';

  @override
  String get dicesheetBoxFourKind => 'چهارتایی';

  @override
  String get dicesheetBoxFullHouse => 'فول';

  @override
  String get dicesheetBoxSmallStraight => 'ردیف کوچک';

  @override
  String get dicesheetBoxLargeStraight => 'ردیف بزرگ';

  @override
  String get dicesheetBoxFiveKind => 'پنج‌تایی';

  @override
  String get dicesheetBoxChance => 'شانس';

  @override
  String dicesheetMoveRoll(String dice) {
    return 'تاس: $dice';
  }

  @override
  String dicesheetMoveRollKeep(String dice, int count) {
    return 'تاس: $dice ($count نگه داشته)';
  }

  @override
  String dicesheetMoveScore(String box, int points) {
    return '$box: $points';
  }

  @override
  String dicesheetMoveScoreBonus(String box, int points, int bonus) {
    return '$box: $points (+$bonus)';
  }

  @override
  String dicesheetLastScore(String player, String box, int points) {
    return '$player: $points در $box.';
  }

  @override
  String get dicesheetHintRoll => 'روی «بینداز» بزن.';

  @override
  String get dicesheetHintKeep =>
      'روی تاس‌هایی که می‌خواهی نگه داری بزن و دوباره بینداز. یا یک خانه در برگه انتخاب کن.';

  @override
  String get dicesheetHintPick => 'یک خانه در برگه انتخاب کن.';

  @override
  String get dicesheetHintJoker =>
      'پنج‌تایی به‌عنوان جوکر: آن را در یکی از خانه‌های مجاز بنویس.';

  @override
  String dicesheetRollButton(int count) {
    return 'بینداز ($count بار دیگر)';
  }

  @override
  String get dicesheetPickBox => 'یک خانه انتخاب کن';

  @override
  String dicesheetDie(int value) {
    return 'تاس $value';
  }

  @override
  String dicesheetDieKept(int value) {
    return 'تاس $value، نگه داشته';
  }

  @override
  String get dicesheetKept => 'نگه‌دار';

  @override
  String dicesheetRound(int round, int total) {
    return 'دور $round/$total';
  }

  @override
  String dicesheetScoreAction(String box, int points) {
    return '$points را در $box بنویس';
  }

  @override
  String get dicesheetBonus => 'جایزه';

  @override
  String dicesheetBonusRule(String bonus, int at) {
    return '$bonus از $at';
  }

  @override
  String get dicesheetExtraFives => 'پنج‌تایی اضافه';

  @override
  String get dicesheetTotal => 'جمع';

  @override
  String get dicesheetOptionExtraFives => 'پنج‌تایی اضافه (قانون جایگزین)';

  @override
  String get dicesheetOptionExtraFivesExplain =>
      'پنج‌تایی دیگر وقتی در خانه‌اش ۵۰ نوشته شده: ۱۰۰ امتیاز اضافه. آن وقت جوکر است و اول به خانه‌ی بالای همان عدد می‌رود.';

  @override
  String get rulesDicesheetGoal =>
      'با پنج تاس تا جایی که می‌توانی امتیاز در برگه‌ات جمع کن.\nبعد از ۱۳ دور همه‌ی خانه‌ها پر می‌شوند. هر کس بیشترین امتیاز را داشته باشد برنده است. با امتیاز برابر، جایگاه را با هم شریک می‌شوید.';

  @override
  String get rulesDicesheetTurn =>
      '۲ تا ۴ نفر روی یک دستگاه، به نوبت بازی می‌کنند.\nهر پنج تاس را بینداز. تا سه بار می‌توانی تاس بیندازی.\nپیش از بار دوم و سوم، روی تاس‌هایی که می‌خواهی نگه داری بزن. بقیه را دوباره بینداز.\nبعد امتیاز تاس‌ها را فقط در یک خانه‌ی خالی برگه‌ات بنویس. برگه نشان می‌دهد هر خانه چند امتیاز می‌دهد.\nاگر هیچ‌کدام جور نیست، یک خانه را خط بزن: ۰ می‌گیرد.';

  @override
  String get rulesDicesheetUpperTitle => 'بالا: یک‌ها تا شش‌ها';

  @override
  String get rulesDicesheetUpper =>
      'فقط تاس‌هایی که عدد آن خانه را نشان می‌دهند حساب می‌شوند، با هم جمع می‌شوند.';

  @override
  String rulesDicesheetBonus(int at, int bonus) {
    return 'اگر بخش بالا به $at امتیاز یا بیشتر برسد، $bonus امتیاز جایزه می‌گیری.';
  }

  @override
  String get rulesDicesheetLowerTitle => 'پایین';

  @override
  String get rulesDicesheetThreeKind =>
      'دست‌کم ۳ تاس یکسان. همه‌ی تاس‌ها حساب می‌شوند.';

  @override
  String get rulesDicesheetFourKind =>
      'دست‌کم ۴ تاس یکسان. همه‌ی تاس‌ها حساب می‌شوند.';

  @override
  String rulesDicesheetFullHouse(int points) {
    return '۳ یکسان و ۲ یکسان: $points امتیاز.';
  }

  @override
  String rulesDicesheetSmallStraight(int points) {
    return '۴ عدد پشت سر هم: $points امتیاز.';
  }

  @override
  String rulesDicesheetLargeStraight(int points) {
    return '۵ عدد پشت سر هم: $points امتیاز.';
  }

  @override
  String rulesDicesheetFiveKind(int points) {
    return '۵ یکسان: $points امتیاز.';
  }

  @override
  String get rulesDicesheetChance =>
      'همیشه جور است. همه‌ی تاس‌ها حساب می‌شوند.';

  @override
  String get rulesDicesheetSpecial =>
      'هر خانه را فقط یک بار پر می‌کنی.\nهر انداختن بی‌درنگ حساب می‌شود. «برگرداندن حرکت» فقط چیزی را که در برگه نوشتی برمی‌گرداند، تا وقتی کسی دوباره تاس نینداخته.\nهر کس تسلیم شود بیرون می‌رود. بقیه ادامه می‌دهند.\nتکان دادن: به جای زدن روی «بینداز»، می‌توانی گوشی را تکان بدهی.';

  @override
  String rulesDicesheetExtraFives(int bonus) {
    return 'اگر وقتی در خانه‌ی پنج‌تایی ۵۰ نوشته شده دوباره پنج‌تایی بیاوری: $bonus امتیاز اضافه. وقتی خانه‌ی پنج‌تایی پر شده باشد (حتی با ۰)، پنج‌تایی جوکر است: اول در خانه‌ی بالای همان عدد؛ اگر پر است، در یک خانه‌ی خالی پایین با امتیاز کامل؛ وگرنه با ۰ در یک خانه‌ی بالا.';
  }

  @override
  String get dicesheetStartTitle => 'چه کسی شروع می‌کند؟';

  @override
  String get dicesheetStartFirst => 'بازیکن اول';

  @override
  String get dicesheetStartOrder => 'تعیین ترتیب';

  @override
  String get dicesheetStartRandom => 'تصادفی';

  @override
  String get dicesheetStartFirstExplain =>
      'نامی که بالای فهرست است شروع می‌کند. بعد به نوبت.';

  @override
  String get dicesheetStartOrderExplain =>
      'در مرحله‌ی بعد نام‌ها را به ترتیب دلخواهتان می‌چینید.';

  @override
  String get dicesheetStartRandomExplain =>
      'بازی با قرعه تعیین می‌کند چه کسی شروع کند. بعد به نوبت.';

  @override
  String get seatOrderHint =>
      'به ترتیب نام‌های اینجا بازی می‌کنید. با فلش‌ها ترتیب را عوض کن.';

  @override
  String get seatMoveUp => 'بالا ببر';

  @override
  String get seatMoveDown => 'پایین ببر';

  @override
  String get seatRandomStartHint =>
      'بازی با قرعه تعیین می‌کند چه کسی شروع کند.';

  @override
  String seatStarts(String player) {
    return 'شروع: نوبت اول با $player.';
  }

  @override
  String seatStartsRandom(String player) {
    return 'قرعه: نوبت اول با $player!';
  }

  @override
  String get rulesDicesheetStart =>
      'پیش از بازی انتخاب می‌کنید چه کسی شروع کند: نام بالای فهرست، ترتیب خودتان یا قرعه.';

  @override
  String get maumauOptionMustPlay => 'اگر می‌شود، کارت بگذار';

  @override
  String get maumauOptionMustPlayExplain =>
      'فقط وقتی می‌توانی کارت برداری که هیچ کارتی جور نباشد. بعد از ۷ همیشه می‌توانی کارت‌ها را برداری.';

  @override
  String get maumauHintMustPlay => 'کارت جوری داری – آن را بگذار.';

  @override
  String get maumauHintNoFit => 'هیچ کارتی جور نیست. یک کارت از دسته بردار.';

  @override
  String get rulesMaumauTurnMustPlay =>
      '32 کارت هست. هر بازیکن 5 کارت می‌گیرد و یک کارت رو به بالا وسط قرار می‌گیرد. بازیکن 1 شروع می‌کند.\nکارتی با همان خال یا همان ارزش رویش بگذار، مثلاً دل روی دل یا 9 روی 9.\nاگر هیچ کارتی جور نیست، 1 کارت برمی‌داری. اگر جور باشد، می‌توانی بازی‌اش کنی یا نگهش داری. اگر جور نباشد، نوبت طرف مقابل است.\nوقتی دسته خالی شود، کارت‌های بازی‌شده بُر می‌خورند و دستهٔ تازه می‌شوند.';

  @override
  String get dicesheetBeginnerOption => 'حالت مبتدی';

  @override
  String get dicesheetBeginnerExplain =>
      'خانه‌ای که الان خوب است روشن می‌شود. باز هم می‌توانی هر خانه‌ای را انتخاب کنی.';

  @override
  String get dicesheetTipsOption => 'نکته‌ها';

  @override
  String get dicesheetTipsExplain =>
      'یک حباب می‌گوید الان کدام خانه خوب است و چرا، و کدام تاس‌ها را نگه داری.';

  @override
  String get dicesheetTipLabel => 'نکته';

  @override
  String get dicesheetTipShow => 'نمایش نکته';

  @override
  String dicesheetTipBonus(String box, int points, int goal) {
    return 'نکته: $box – $points امتیاز برای جایزه ($goal) به تو کمک می‌کند.';
  }

  @override
  String dicesheetTipAllDice(String box, int points) {
    return 'نکته: $box – همه‌ی تاس‌ها حساب می‌شوند، $points امتیاز می‌دهد.';
  }

  @override
  String dicesheetTipFixed(String box, int points) {
    return 'نکته: $box – $points امتیاز می‌دهد. بگیرش!';
  }

  @override
  String dicesheetTipPoints(String box, int points) {
    return 'نکته: $box – $points امتیاز می‌دهد.';
  }

  @override
  String dicesheetTipLeastLoss(String box, int points) {
    return 'نکته: خانه‌ی خوبی نیست؟ $box فقط $points امتیاز می‌دهد، اما آنجا کمترین ضرر را می‌کنی.';
  }

  @override
  String dicesheetTipStrike(String box) {
    return 'نکته: خانه‌ی خوبی نیست؟ $box را خط بزن، آنجا کمترین ضرر را می‌کنی.';
  }

  @override
  String dicesheetTipRicher(String box, int points) {
    return '$box الان $points امتیاز می‌دهد، اما بعدًا ارزش بیشتری دارد.';
  }

  @override
  String get dicesheetTipSaveChance => 'شانس را برای بعد نگه دار.';

  @override
  String get dicesheetTipOnce =>
      'هر خانه فقط یک بار استفاده می‌شود، شانس هم همین‌طور.';

  @override
  String get dicesheetTipKeep =>
      'نکته: این تاس‌ها را نگه دار و بقیه را دوباره بینداز:';

  @override
  String get dicesheetTipRerollAll =>
      'نکته: هیچ‌چیز خوب جور نیست. همه را دوباره بینداز.';

  @override
  String get dicesheetTipStop => 'تاس عالی! دیگر لازم نیست بیندازی.';

  @override
  String get dicesheetTipsEnd => 'خاموش کردن نکته‌ها';

  @override
  String get dicesheetTipsEnded =>
      'نکته‌ها خاموش شد. می‌توانی آن‌ها را در گزینه‌ها دوباره روشن کنی.';

  @override
  String dicesheetFreeBoxes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه‌ی خالی مانده',
    );
    return '$_temp0';
  }

  @override
  String rulesDicesheetOnce(int count) {
    return 'هر خانه را فقط یک بار پر می‌کنی. $count خانه، $count دور.';
  }

  @override
  String get rulesDicesheetBeginner =>
      'حالت مبتدی (در بازی اول روشن است): خانه‌ای که الان خوب است روشن می‌شود. نکته‌ها (در ۵ بازی اول روشن است): یک حباب می‌گوید چرا و کدام تاس‌ها را نگه داری. هر دو را در گزینه‌ها روشن یا خاموش می‌کنی. باز هم می‌توانی هر خانه‌ای را انتخاب کنی.';

  @override
  String dicesheetCoachRoll(int count) {
    return 'در هر دور تا $count بار می‌توانی تاس بیندازی.';
  }

  @override
  String get dicesheetCoachKeep => 'روی تاس‌هایی که باید بمانند بزن.';

  @override
  String get dicesheetCoachSheet =>
      'بعد نتیجه را در یک خانه می‌نویسی. عدد نشان می‌دهد چند امتیاز می‌دهد.';

  @override
  String dicesheetCoachOnce(int count) {
    return 'هر خانه فقط یک بار: $count خانه، $count دور. بیشترین امتیاز برنده است.';
  }

  @override
  String get dicesheetCoachReplay => 'آشنایی سریع';

  @override
  String get menuGameProperty => 'سلطان ساخت‌وساز';

  @override
  String get menuDescProperty => 'خرید خیابان، گرفتن اجاره، ساختن';

  @override
  String get engineReasonPropertyLastSolvent =>
      'بقیه ورشکست شده‌اند یا بیرون رفته‌اند';

  @override
  String engineReasonPropertyRoundLimit(int rounds) {
    return 'بعد از $rounds دور، بیشترین دارایی برنده است';
  }

  @override
  String propertyMoney(int amount) {
    return '$amount سکه';
  }

  @override
  String get propertyOptionsBoard => 'صفحه بازی';

  @override
  String get propertyThemeBerlin => 'برلین';

  @override
  String get propertyThemeFantasie => 'شهر خیالی';

  @override
  String get propertyThemeGermanNote =>
      'نام خیابان‌ها و کارت‌ها فعلاً آلمانی است.';

  @override
  String get propertyOptionsLength => 'مدت بازی';

  @override
  String get propertyOptionsUntilEnd => 'تا وقتی فقط یک نفر بماند';

  @override
  String propertyOptionsRounds(int rounds) {
    return '$rounds دور';
  }

  @override
  String get propertyOptionsRoundsExplain =>
      'با محدودیت دور، در پایان کسی که بیشترین دارایی را دارد برنده است.';

  @override
  String get propertyOptionsVariants => 'قانون‌های جایگزین';

  @override
  String propertyFreeTitle(String square) {
    return 'روی «$square»';
  }

  @override
  String get propertyFreeNone => 'هیچ اتفاقی نمی‌افتد';

  @override
  String get propertyFreePot => 'قلک مالیات‌ها و جریمه‌ها';

  @override
  String propertyFreePotSeed(String amount) {
    return 'قلک، شروع با $amount';
  }

  @override
  String propertyFreeBonus(String amount) {
    return '$amount ثابت';
  }

  @override
  String get propertyFreeExplain =>
      'قلک: مالیات‌ها و جریمه‌های کارت وسط می‌رود؛ هر کس روی آن خانه بیاید همه را برمی‌دارد.';

  @override
  String propertyFreeBonusExplain(String square, String amount) {
    return 'ایستادن روی «$square» $amount می‌دهد.';
  }

  @override
  String get propertyRuleDoubleStart => 'حقوق دوبرابر روی شروع';

  @override
  String propertyRuleDoubleStartExplain(String amount) {
    return 'دقیقاً روی شروع ایستادن $amount می‌دهد.';
  }

  @override
  String get propertyRuleNoRentInPause => 'در استراحت اجاره نیست';

  @override
  String get propertyRuleNoRentInPauseExplain =>
      'کسی که در استراحت است اجاره نمی‌گیرد.';

  @override
  String get propertyRuleBankruptAuction => 'حراج هنگام ورشکستگی';

  @override
  String get propertyRuleBankruptAuctionExplain =>
      'اگر کسی در برابر بانک ورشکست شود، خیابان‌هایش حراج می‌شوند.';

  @override
  String get propertyRoll => 'تاس بینداز';

  @override
  String propertyBuy(String amount) {
    return 'خرید با $amount';
  }

  @override
  String get propertyDecline => 'نخر – حراج';

  @override
  String get propertyTooPoor => 'پول برای خرید کافی نیست';

  @override
  String propertyFreeToBuy(String square) {
    return '$square هنوز مال کسی نیست.';
  }

  @override
  String propertyAuctionTitle(String square) {
    return 'حراج: $square';
  }

  @override
  String propertyAuctionHigh(String amount, String player) {
    return 'بالاترین پیشنهاد: $amount از $player';
  }

  @override
  String get propertyAuctionNone => 'هنوز پیشنهادی نیست';

  @override
  String propertyAuctionTurn(String player) {
    return 'نوبت پیشنهاد: $player';
  }

  @override
  String propertyBid(String amount) {
    return 'پیشنهاد $amount';
  }

  @override
  String get propertyPass => 'کنار کشیدن';

  @override
  String get propertyEndTurn => 'پایان نوبت';

  @override
  String propertyPayBail(String amount) {
    return '$amount بده و بیرون بیا';
  }

  @override
  String get propertyUseCard => 'استفاده از کارت آزادی';

  @override
  String propertyInPause(String player, String square) {
    return '$player در «$square» است: جفت بینداز، پول بده یا کارت آزادی.';
  }

  @override
  String get propertyManage => 'خیابان‌های من';

  @override
  String propertyManageOf(String player) {
    return 'خیابان‌ها: $player';
  }

  @override
  String propertyDebt(String player, String amount, String cash) {
    return '$player باید $amount بدهد ولی فقط $cash دارد. ساختمان بفروش یا خیابان گرو بگذار.';
  }

  @override
  String get propertyBankrupt => 'اعلام ورشکستگی';

  @override
  String propertyBuild(String amount) {
    return 'ساختن ($amount)';
  }

  @override
  String propertySell(String amount) {
    return 'فروش (+$amount)';
  }

  @override
  String propertyMortgage(String amount) {
    return 'گرو گذاشتن (+$amount)';
  }

  @override
  String propertyUnmortgage(String amount) {
    return 'آزاد کردن ($amount)';
  }

  @override
  String get propertyManageEmpty => 'هنوز خیابانی نیست.';

  @override
  String get propertyMortgaged => 'گرو';

  @override
  String propertyOwnerLine(String player) {
    return 'مال $player';
  }

  @override
  String get propertyOwnerNone => 'هنوز مال بانک است';

  @override
  String propertyPrice(String amount) {
    return 'قیمت: $amount';
  }

  @override
  String propertyRent(String amount) {
    return 'اجاره: $amount';
  }

  @override
  String propertyHouseCost(String amount) {
    return 'هر ساختمان $amount';
  }

  @override
  String get propertyStationRents => 'اجاره بر اساس تعداد ایستگاه‌ها';

  @override
  String propertyTax(String amount) {
    return 'پرداخت: $amount';
  }

  @override
  String propertyCardSquare(String deck) {
    return 'یک کارت بکش: $deck';
  }

  @override
  String propertyStartSquare(String amount) {
    return 'عبور $amount می‌دهد.';
  }

  @override
  String get propertyPauseSquare =>
      'استراحت: با جفت، پول یا کارت بیرون بیا. فقط بازدید؟ اتفاقی نمی‌افتد.';

  @override
  String get propertyGoToPauseSquare => 'برو به استراحت!';

  @override
  String get propertyOut => 'بیرون';

  @override
  String propertyStreets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خیابان',
      zero: 'بدون خیابان',
    );
    return '$_temp0';
  }

  @override
  String get propertyCoachRoll => 'تاس بینداز و مهره‌ات را روی صفحه جلو ببر.';

  @override
  String get propertyCoachBoard =>
      'روی خیابان خالی بایستی، می‌توانی آن را بخری. هر کس روی خیابان تو بایستد به تو اجاره می‌دهد. برای جزئیات روی خانه بزن.';

  @override
  String get propertyCoachPlayers =>
      'اینجا پول همه را می‌بینی. هر کس پولش تمام شود ورشکست است.';

  @override
  String get propertyCoachManage =>
      'اگر یک رنگ کامل مال تو باشد، اینجا می‌سازی و اجاره خیلی بالا می‌رود.';

  @override
  String get propertyCoachReplay => 'معرفی کوتاه';

  @override
  String propertyEvRolled(String player, int a, int b) {
    return 'تاس $player: $a + $b';
  }

  @override
  String propertyEvSalary(String player, String amount) {
    return 'حقوق $player: $amount';
  }

  @override
  String propertyEvCard(String text) {
    return 'کارت: «$text»';
  }

  @override
  String propertyEvCollected(String player, String amount) {
    return '$player $amount می‌گیرد';
  }

  @override
  String propertyEvPot(String player, String amount) {
    return 'قلک برای $player: $amount';
  }

  @override
  String propertyEvPaidBank(String player, String amount) {
    return '$player $amount به بانک می‌دهد';
  }

  @override
  String propertyEvPaidPot(String player, String amount) {
    return '$player $amount در قلک می‌گذارد';
  }

  @override
  String propertyEvPaid(String player, String amount, String other) {
    return '$player $amount به $other می‌دهد';
  }

  @override
  String propertyEvBought(String player, String square, String amount) {
    return '$player $square را با $amount می‌خرد';
  }

  @override
  String propertyEvBid(String player, String amount) {
    return 'پیشنهاد $player: $amount';
  }

  @override
  String propertyEvPassed(String player) {
    return '$player کنار می‌کشد';
  }

  @override
  String propertyEvUnsold(String square) {
    return 'بی‌پیشنهاد: $square پیش بانک می‌ماند';
  }

  @override
  String propertyEvBuilt(String player, String building, String square) {
    return '$player روی $square $building می‌سازد';
  }

  @override
  String propertyEvSold(String player, String square, String amount) {
    return '$player در $square می‌فروشد: +$amount';
  }

  @override
  String propertyEvMortgaged(String player, String square, String amount) {
    return '$player $square را گرو می‌گذارد: +$amount';
  }

  @override
  String propertyEvUnmortgaged(String player, String square, String amount) {
    return '$player $square را آزاد می‌کند: −$amount';
  }

  @override
  String propertyEvToPause(String player, String square) {
    return '$player باید به «$square» برود';
  }

  @override
  String get propertyEvThreeDoubles => 'سه جفت پشت سر هم!';

  @override
  String propertyEvLeftPause(String player) {
    return '$player دوباره آزاد است';
  }

  @override
  String propertyEvStayInPause(String player, int tries) {
    return 'جفت نیامد: $player در استراحت می‌ماند ($tries/3)';
  }

  @override
  String propertyEvBankrupt(String player) {
    return '$player ورشکست شد';
  }

  @override
  String propertyEvResigned(String player) {
    return '$player بازی را رها می‌کند';
  }

  @override
  String get rulesPropertyGoal =>
      'خیابان بخر، اجاره بگیر و رویشان بساز.\nآخرین کسی که در بازی می‌ماند برنده است. با محدودیت دور، در پایان بیشترین دارایی برنده است.';

  @override
  String rulesPropertyTurn(String salary) {
    return 'دو تاس بینداز و به همان تعداد خانه جلو برو.\nروی خیابان خالی می‌توانی آن را بخری؛ اگر نخری حراج می‌شود و بالاترین پیشنهاد آن را می‌برد.\nاگر خیابان مال کس دیگری باشد، اجاره می‌دهی.\nبا جفت دوباره تاس می‌اندازی.\nعبور از شروع $salary می‌دهد.';
  }

  @override
  String rulesPropertySpecial(String bail) {
    return 'اگر یک گروه رنگی کامل مال تو باشد، اجاره دوبرابر است و می‌توانی بسازی: یکنواخت، اول 4 ساختمان کوچک، بعد 1 ساختمان بزرگ برای هر خیابان.\nکارت‌ها پول می‌دهند، پول می‌گیرند یا تو را روی صفحه جابه‌جا می‌کنند.\nسه جفت پشت سر هم تو را به استراحت می‌فرستد. با جفت، با $bail یا با کارت آزادی بیرون می‌آیی.\nپول کم داری؟ ساختمان‌ها را نصف قیمت بفروش یا خیابان‌ها را گرو بگذار. فقط وقتی این هم کافی نباشد ورشکست می‌شوی.\nگرو گذاشتن نصف قیمت را می‌دهد؛ آزاد کردن 10 % بیشتر هزینه دارد. خیابان گرو اجاره نمی‌آورد.';
  }

  @override
  String get propertyDeedRent => 'اجاره';

  @override
  String get propertyDeedRentGroup => 'با کل گروه رنگی';

  @override
  String get propertyDeedMortgageValue => 'ارزش گرو';

  @override
  String propertyDeedStations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ایستگاه',
    );
    return '$_temp0';
  }

  @override
  String get propertyDeedUtilityOne => 'با یکی از دو تا';

  @override
  String get propertyDeedUtilityBoth => 'با هر دو';

  @override
  String propertyDeedDiceTimes(int factor) {
    return 'جمع تاس × $factor';
  }

  @override
  String get maexchenOptionUnlimited => 'جان نامحدود';

  @override
  String get maexchenOptionUnlimitedExplain =>
      'هیچ‌کس بیرون نمی‌رود. هر جانی که از دست برود شمرده می‌شود. تا وقتی بازی را تمام کنید بازی می‌کنید: هر کس کمترین جان را از دست داده باشد، می‌برد.';

  @override
  String get maexchenEndGame => 'پایان بازی';

  @override
  String get maexchenEndGameTitle => 'بازی تمام شود؟';

  @override
  String get maexchenEndGameBody =>
      'هر کس کمترین جان را از دست داده باشد، می‌برد. اگر برابر باشد، رتبه را با هم شریک می‌شوید.';

  @override
  String get maexchenEndGameConfirm => 'تمام کن';

  @override
  String get engineReasonMaexchenEnded =>
      'بازی را تمام کردید. هر کس کمترین جان را از دست داده باشد، می‌برد.';

  @override
  String maexchenLostOf(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جان از دست رفته',
    );
    return '$player: $_temp0';
  }

  @override
  String maexchenResultLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جان از دست رفته',
    );
    return '$_temp0';
  }

  @override
  String maexchenResultLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جان مانده',
    );
    return '$_temp0';
  }

  @override
  String get maexchenResultOut => 'بیرون';

  @override
  String get rulesMaexchenPlayers =>
      'دو، سه یا چهار نفر روی یک دستگاه. لیوان دور میز می‌چرخد: همیشه به نفر بعدی اعلام می‌کنی. هر کس جانی برایش نمانده باشد، بیرون می‌رود و نوبتش رد می‌شود.';

  @override
  String get rulesMaexchenGoalUnlimited =>
      'تا می‌توانی کمتر جان از دست بده. تا وقتی بازی را تمام کنید بازی می‌کنید.';

  @override
  String get rulesMaexchenEndHow => '«پایان بازی» در منوی سه‌نقطه است.';

  @override
  String get rulesMaexchenEndNetwork =>
      'در بازی روی دو دستگاه، اول از دستگاه دیگر پرسیده می‌شود. بازی فقط با «تمام کن» در آنجا تمام می‌شود و با «ادامه بازی» ادامه پیدا می‌کند.';

  @override
  String propertyInPausePhrase(String player, String place) {
    return '$player $place: جفت بینداز، پول بده یا کارت آزادی.';
  }

  @override
  String propertyEvToPausePhrase(String player, String place) {
    return '$player باید $place برود';
  }

  @override
  String get propertyTrade => 'معامله';

  @override
  String get propertyTradeTitle => 'پیشنهاد معامله';

  @override
  String get propertyTradeWith => 'با چه کسی؟';

  @override
  String get propertyTradeGive => 'می‌دهی';

  @override
  String get propertyTradeGet => 'می‌گیری';

  @override
  String get propertyTradeMoney => 'پول';

  @override
  String get propertyTradeMoneyReset => 'صفر کردن';

  @override
  String get propertyTradeFreeCards => 'کارت‌های آزادی';

  @override
  String propertyTradeCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت آزادی',
    );
    return '$_temp0';
  }

  @override
  String get propertyTradeNothing => 'هیچ';

  @override
  String get propertyTradeNoStreets => 'بدون خیابان';

  @override
  String get propertyTradeOffer => 'ارسال پیشنهاد';

  @override
  String propertyTradeOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پیشنهاد دیگر در این نوبت',
    );
    return '$_temp0';
  }

  @override
  String get propertyTradeEmpty => 'چیزی برای معامله انتخاب کن.';

  @override
  String get propertyTradeHouses => 'این رنگ ساختمان دارد: قابل معامله نیست';

  @override
  String propertyTradeTooMany(int count) {
    return 'در این نوبت $count پیشنهاد داده شده است.';
  }

  @override
  String get propertyTradeNotNow => 'الان معامله ممکن نیست.';

  @override
  String get propertyTradeNoMoney => 'پول کافی نیست.';

  @override
  String propertyTradeOfferFor(String player, String other) {
    return 'پیشنهاد معامله از $player به $other';
  }

  @override
  String get propertyTradeAccept => 'پذیرفتن';

  @override
  String get propertyTradeDecline => 'رد کردن';

  @override
  String propertyEvTradeOffered(
    String player,
    String other,
    String give,
    String get,
  ) {
    return 'پیشنهاد معامله از $player به $other: $give در برابر $get';
  }

  @override
  String propertyEvTraded(String player) {
    return '$player معامله را می‌پذیرد';
  }

  @override
  String propertyEvTradeDeclined(String player) {
    return '$player معامله را رد می‌کند';
  }

  @override
  String get propertyCoachTrade =>
      'یک خیابان تا یک رنگ کامل کم داری؟ اینجا معامله پیشنهاد بده.';

  @override
  String rulesPropertyTrade(int count) {
    return 'در نوبت خودت می‌توانی قبل یا بعد از تاس انداختن معامله پیشنهاد بدهی: خیابان، پول و کارت آزادی، تا $count پیشنهاد در هر نوبت.\nخیابان‌هایی که در رنگشان ساختمان هست معامله نمی‌شوند: اول ساختمان‌ها را بفروش. خیابان گرو، گرو می‌ماند.\nدستگاه به طرف مقابل می‌رسد تا بپذیرد یا رد کند. معامله‌ای که جواب گرفته برنمی‌گردد.';
  }

  @override
  String get propertyTradeShowBoard => 'دیدن صفحه';

  @override
  String get propertyTradeShowOffer => 'بازگشت به پیشنهاد';

  @override
  String get chessClockLabel => 'ساعت شطرنج';

  @override
  String get chessClockNone => 'بدون ساعت';

  @override
  String chessClockMinutes(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String chessClockMinutesIncrement(int minutes, int seconds) {
    return '$minutes دقیقه + $seconds ثانیه';
  }

  @override
  String get chessClockHelper =>
      'ساعتِ طرفی که نوبتش است کار می‌کند. اگر وقت تمام شود، بازی باخته است.';

  @override
  String chessClockSemantics(String player, String time) {
    return 'ساعت $player: $time';
  }

  @override
  String get chessClockPause => 'توقف';

  @override
  String get chessClockPausedTitle => 'توقف – ساعت‌ها ایستاده‌اند';

  @override
  String get chessClockResume => 'ادامه';

  @override
  String chessClockPauseAsk(String player) {
    return '$player می‌خواهد کمی استراحت کند.';
  }

  @override
  String chessClockResumeAsk(String player) {
    return '$player می‌خواهد بازی را ادامه دهد.';
  }

  @override
  String chessClockWaiting(String player) {
    return 'درخواست فرستاده شد – تصمیم با $player است.';
  }

  @override
  String chessClockRefusedHint(String player) {
    return '$player موافق نیست.';
  }

  @override
  String get chessMoveTimeout => 'وقت تمام شد';

  @override
  String get chessMovePauseAsk => 'درخواست توقف';

  @override
  String get chessMoveResumeAsk => 'درخواست ادامه';

  @override
  String get chessMovePaused => 'توقف';

  @override
  String get chessMoveResumed => 'ادامه';

  @override
  String get chessMoveClockRefused => 'رد شد';

  @override
  String engineReasonChessTimeout(String player) {
    return 'وقت $player تمام شد';
  }

  @override
  String engineReasonChessTimeoutDraw(String player) {
    return 'وقت $player تمام شد، ولی شاه تنها نمی‌تواند مات کند';
  }

  @override
  String rulesChessClockTitle(String time) {
    return 'ساعت شطرنج: $time';
  }

  @override
  String get rulesChessClock =>
      'هر طرف وقت فکر کردن خودش را دارد. ساعتِ طرفی که نوبتش است کار می‌کند و با هر حرکت عوض می‌شود – با «تأیید حرکت» فقط بعد از «حرکت بده».\nاگر وقت تمام شود، طرف مقابل می‌برد. اگر برای آن طرف فقط شاه مانده باشد، مساوی است.\nتوقف هر دو ساعت را نگه می‌دارد؛ در شبکه فقط وقتی هر دو موافق باشند.\nبرگرداندن حرکت، ساعت را هم برمی‌گرداند.';

  @override
  String rulesChessClockIncrement(int seconds) {
    return 'بعد از هر حرکت خودت $seconds ثانیه اضافه می‌شود.';
  }

  @override
  String maexchenSummaryLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جان',
    );
    return '$_temp0';
  }

  @override
  String maexchenEndAsk(String player) {
    return '$player می‌خواهد بازی را تمام کند.';
  }

  @override
  String get maexchenEndContinue => 'ادامه بازی';

  @override
  String maexchenEndWaiting(String player) {
    return 'درخواست فرستاده شد – تصمیم با $player است.';
  }

  @override
  String maexchenEndRefused(String player) {
    return '$player می‌خواهد بازی را ادامه دهد.';
  }

  @override
  String get maexchenMoveEndRequest => 'می‌خواهد بازی را تمام کند';

  @override
  String roomRuleOff(String rule) {
    return 'بدون $rule';
  }

  @override
  String get savesTitle => 'ادامهٔ بازی';

  @override
  String savesMenuCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بازی نیمه‌تمام',
      one: 'یک بازی نیمه‌تمام',
    );
    return '$_temp0';
  }

  @override
  String savesMoveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حرکت',
      one: 'یک حرکت',
    );
    return '$_temp0';
  }

  @override
  String get savesCannotResume => 'ادامه ممکن نیست';

  @override
  String get savesCannotResumeBody =>
      'این بازی با این نسخهٔ Klunki جور نیست. می‌توانی آن را پاک کنی.';

  @override
  String get savesDelete => 'پاک کردن';

  @override
  String get savesDeleteTitle => 'بازی پاک شود؟';

  @override
  String savesDeleteBody(String game) {
    return 'بازی نیمه‌تمام «$game» پاک می‌شود.';
  }

  @override
  String get savesEmpty => 'هیچ بازی نیمه‌تمامی نیست.';

  @override
  String get savesHint =>
      'Klunki از هر نوع بازی، آخرین بازی نیمه‌تمام را نگه می‌دارد تا وقتی تمام شود یا به آن پایان بدهی. اگر همان بازی را دوباره شروع کنی، Klunki می‌پرسد: ادامهٔ بازی یا بازی جدید؟ بازی جدید با اولین حرکت جای بازی قبلی را می‌گیرد.';

  @override
  String get savesAskTitle => 'بازی نیمه‌تمام';

  @override
  String get savesAskBody =>
      'ادامهٔ بازی یا شروع یک بازی جدید؟ بازی جدید با اولین حرکت جای بازی نیمه‌تمام را می‌گیرد.';

  @override
  String get shellResultShowBoard => 'دیدن صفحه';

  @override
  String get shellResultBoardNote => 'بازی این‌طور تمام شد.';

  @override
  String get shellResultShowResult => 'دیدن نتیجه';

  @override
  String wordtilesResultLastWord(
    int count,
    String player,
    String words,
    int score,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آخرین واژه‌ها',
      one: 'آخرین واژه',
    );
    return '$_temp0: $words از $player با $score امتیاز';
  }

  @override
  String get wordtilesResultAllPassed => 'در پایان همه پاس دادند.';

  @override
  String get shellUndoConfirmTitle => 'می‌خواهی حرکت را برگردانی؟';

  @override
  String get shellUndoConfirmYes => 'برگرداندن';

  @override
  String get shellUndoConfirmKeep => 'نه';

  @override
  String get wordtilesUndoConfirmBody =>
      'کاشی‌های حرکت آخر برمی‌گردند و کاشی‌های تازه‌برداشته به کیسه برمی‌گردند.';

  @override
  String get quartettDeckMotorcycles => 'موتورسیکلت‌ها';

  @override
  String get quartettStatNm => 'گشتاور';

  @override
  String get quartettStatRangeKmBike => 'برد';

  @override
  String get quartettStatValueEur => 'ارزش';

  @override
  String get quartettUnitNm => 'Nm';

  @override
  String get quartettUnitEur => '€';

  @override
  String get quartettSetMotorcyclesA => 'اسپرت‌ها';

  @override
  String get quartettSetMotorcyclesB => 'خیابانی‌ها';

  @override
  String get quartettSetMotorcyclesC => 'ماجراجویی';

  @override
  String get quartettSetMotorcyclesD => 'کروزرها';

  @override
  String get quartettSetMotorcyclesE => 'کلاسیک‌ها';

  @override
  String get quartettSetMotorcyclesF => 'آفرود';

  @override
  String get quartettSetMotorcyclesG => 'اسکوترها';

  @override
  String get quartettSetMotorcyclesH => 'برقی‌ها';

  @override
  String get menuGameLudo => 'لودو';

  @override
  String get menuDescLudo =>
      'تاس بینداز، جلو برو، مهره‌ها را به خانه برگردان: چه کسی اول هر چهار مهره را به مقصد می‌رساند؟';

  @override
  String get engineReasonLudoAllHome => 'هر چهار مهره به مقصد رسیدند';

  @override
  String get ludoRoll => 'بینداز';

  @override
  String ludoPawn(String player) {
    return 'مهرهٔ $player';
  }

  @override
  String get ludoHintRoll => 'روی تاس بزن.';

  @override
  String ludoHintNeedSix(int tries) {
    return 'به 6 نیاز داری. $tries بار فرصت داری.';
  }

  @override
  String ludoHintTriesLeft(int tries) {
    String _temp0 = intl.Intl.pluralLogic(
      tries,
      locale: localeName,
      other: '$tries فرصت دیگر.',
    );
    return '6 نیامد. $_temp0';
  }

  @override
  String get ludoHintSixAgain => '6 آمد! دوباره بینداز.';

  @override
  String ludoHintMove(int value) {
    return 'تاس: $value. روی یک مهرهٔ درخشان بزن.';
  }

  @override
  String get ludoHintMustCapture => 'باید یک مهره را به خانه برگردانی.';

  @override
  String get ludoHintBringOut => 'با 6 یک مهره از خانه بیرون می‌آید.';

  @override
  String get ludoHintClearStart => 'اول باید خانهٔ شروع خالی شود.';

  @override
  String ludoHintNoMove(String player, int value) {
    return 'تاس $player: $value، حرکتی ممکن نیست.';
  }

  @override
  String ludoHintCaptured(String player) {
    return 'برگشت به خانه! یک مهرهٔ $player به خانه برمی‌گردد.';
  }

  @override
  String ludoMoveRoll(int value) {
    return 'تاس: $value';
  }

  @override
  String ludoMoveRollNoMove(int value) {
    return 'تاس: $value، بدون حرکت';
  }

  @override
  String get ludoMoveOut => 'یک مهره وارد بازی شد';

  @override
  String ludoMoveStep(int steps) {
    return '$steps خانه جلو';
  }

  @override
  String get ludoMoveHome => 'یک مهره به مقصد رسید';

  @override
  String ludoMoveCapture(String player) {
    return 'مهرهٔ $player به خانه برگشت';
  }

  @override
  String ludoResultHome(int count) {
    return '$count در مقصد';
  }

  @override
  String get rulesLudoGoal =>
      'هر چهار مهره‌ات را به مقصد برسان. هر کس اول برساند برنده است.\nبقیه بر اساس تعداد مهره‌هایشان در مقصد رتبه می‌گیرند.';

  @override
  String get rulesLudoTurn =>
      '2 تا 4 نفر روی یک دستگاه به نوبت بازی می‌کنند.\nروی تاس بزن. بعد روی یک مهرهٔ درخشان بزن: به اندازهٔ عدد تاس جلو می‌رود.\nبا 6 یک مهره از خانه به خانهٔ شروع تو می‌آید.\nاگر روی مهرهٔ کس دیگری بنشینی، آن مهره به خانه‌اش برمی‌گردد.\nروی مهرهٔ خودت نمی‌توانی بروی. می‌توانی از روی مهره‌ها بپری، ولی نه در راه مقصد.\nبرای رسیدن به مقصد عدد دقیق لازم است.';

  @override
  String get rulesLudoSpecial =>
      'هر انداختن بی‌درنگ حساب می‌شود. «برگشت» فقط حرکت مهره را برمی‌گرداند، تا پیش از انداختن بعدی.\nهر کس تسلیم شود بیرون می‌رود. بقیه ادامه می‌دهند.';

  @override
  String get ludoRuleTries => '3 فرصت برای 6';

  @override
  String get rulesLudoTries =>
      'اگر هیچ مهره‌ای بدون 6 نتواند حرکت کند (همه در خانه یا گیر کرده در مقصد)، تا سه بار می‌توانی تاس بیندازی.';

  @override
  String get ludoRuleCapture => 'زدن اجباری';

  @override
  String get rulesLudoCapture =>
      'اگر بتوانی مهره‌ای را به خانه برگردانی، باید این کار را بکنی. آن وقت فقط مهره‌هایی که می‌توانند، می‌درخشند.';

  @override
  String get ludoRuleStart => 'خالی کردن خانهٔ شروع';

  @override
  String get rulesLudoStart =>
      'تا وقتی مهره‌هایی در خانه منتظرند، مهره‌ای که روی خانهٔ شروع است باید اول حرکت کند. اگر یکی از مهره‌های خودت جلویش را گرفته باشد، اول همان مهره باید حرکت کند.';

  @override
  String get ludoRuleSix => '6 = دوباره بینداز';

  @override
  String get rulesLudoSix => 'بعد از 6 دوباره تاس می‌اندازی.';

  @override
  String get quartettDeckSpecial => 'خودروهای ویژه';

  @override
  String get quartettSetSpecialA => 'آتش‌نشانی';

  @override
  String get quartettSetSpecialB => 'ساختمانی';

  @override
  String get quartettSetSpecialC => 'جرثقیل‌ها';

  @override
  String get quartettSetSpecialD => 'کشاورزی';

  @override
  String get quartettSetSpecialE => 'امداد';

  @override
  String get quartettSetSpecialF => 'فرودگاه';

  @override
  String get quartettSetSpecialG => 'پاکبانی';

  @override
  String get quartettSetSpecialH => 'حمل سنگین';

  @override
  String get quartettSpecialE1 => 'آمبولانس Sprinter';

  @override
  String get quartettSpecialE2 => 'خودروی پزشک Kodiaq';

  @override
  String get quartettSpecialE4 => 'قایق نجات Hermann Marwede';
}
