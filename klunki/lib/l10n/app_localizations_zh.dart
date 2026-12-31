// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Klunki';

  @override
  String get appSubtitle => '游戏合集';

  @override
  String get menuLanguage => '语言';

  @override
  String get languagePickerTitle => '选择语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get menuChooseGame => '选择游戏';

  @override
  String get menuDebugConsole => '调试控制台';

  @override
  String get menuGameConnect4 => '四子棋';

  @override
  String get menuGameMuehle => '九子棋';

  @override
  String get menuGameQuartettTrumpf => '四张卡（比大小）';

  @override
  String get menuGameQuartettSets => '四张卡（集套）';

  @override
  String get menuGameSchiffe => '海战棋';

  @override
  String get menuDescConnect4 => '四子连成一线就能获胜。';

  @override
  String get menuDescMuehle => '连成三子一线，吃掉对方的棋子。';

  @override
  String get menuDescQuartettTrumpf => '选一项属性，胜者赢得两张牌。';

  @override
  String get menuDescQuartettSets => '向对方要牌，集齐四张同系列的牌。';

  @override
  String get menuDescSchiffe => '布置舰队，轮流开火。';

  @override
  String get menuSectionNetwork => '与其他设备一起玩';

  @override
  String get menuPlayOnOneDevice => '一台设备';

  @override
  String get menuPlayWithOthers => '和其他人一起';

  @override
  String get hotSeatPassDeviceHint => '轮流传递设备——隐藏的牌不能给对方看。';

  @override
  String get roomStartSubtitle => '其他人用房间码加入';

  @override
  String get roomJoinSubtitle => '扫码或输入房间码';

  @override
  String get roomAdvanced => '高级';

  @override
  String get roomDirectWaitingHint =>
      '其他人点“加入房间”并扫描这个二维码。同一 Wi-Fi 下的设备也能在“附近的房间”中找到它。';

  @override
  String get roomViaRelay => '通过服务器创建房间';

  @override
  String get roomViaRelayHelper =>
      '使用房间码，浏览器里的玩家也能加入。需要一个服务器（例如一台运行“klunki relay”的电脑）。关闭时，房间直接在本设备上运行，同一 Wi-Fi 下的设备会自动找到它。';

  @override
  String get roomTypeCode => '输入房间码';

  @override
  String shellToMove(String player) {
    return '轮到 $player';
  }

  @override
  String shellHasWon(String player) {
    return '$player 获胜';
  }

  @override
  String get shellYourTurn => '轮到你了';

  @override
  String shellWaitingFor(String player) {
    return '等待 $player…';
  }

  @override
  String get shellYouHaveWon => '你获胜了';

  @override
  String get shellDraw => '平局';

  @override
  String shellWins(String player) {
    return '$player 赢了！';
  }

  @override
  String get shellYouWin => '你赢了！';

  @override
  String get shellMenu => '菜单';

  @override
  String get shellPlayAgain => '再来一局';

  @override
  String get shellUndo => '悔棋';

  @override
  String get shellTakeBack => '悔棋';

  @override
  String get undoAllowedSetting => '允许悔棋';

  @override
  String get shellNewGame => '新游戏';

  @override
  String get shellNewGameTitle => '开始新游戏？';

  @override
  String get shellNewGameBody => '当前对局将被放弃。';

  @override
  String get shellCancel => '取消';

  @override
  String get shellRestart => '重新开始';

  @override
  String get shellMoves => '走法记录';

  @override
  String get shellNoMoves => '还没有走法。';

  @override
  String shellHistoryEntry(String player, String move) {
    return '$player：$move';
  }

  @override
  String shellHandoverPass(String player) {
    return '请把设备交给 $player';
  }

  @override
  String shellHandoverContinue(String player) {
    return '我是 $player – 继续';
  }

  @override
  String connect4Column(int column) {
    return '第 $column 列';
  }

  @override
  String get connect4HintTapColumn => '点击一列';

  @override
  String get muehlePhasePlacing => '布子';

  @override
  String get muehlePhaseMoving => '走子';

  @override
  String get muehlePhaseFlying => '飞子';

  @override
  String muehleMovePlace(int point) {
    return '落子于 $point';
  }

  @override
  String muehleMoveRemove(int point) {
    return '吃掉 $point 的棋子';
  }

  @override
  String muehleMoveMove(int from, int to) {
    return '走子 $from→$to';
  }

  @override
  String muehleMoveFly(int from, int to) {
    return '飞子 $from→$to';
  }

  @override
  String muehleHintRemove(String player) {
    return '成三！吃掉 $player 的一枚棋子';
  }

  @override
  String get muehleHintPlace => '放一枚棋子';

  @override
  String get muehleHintTarget => '选择目标（或再次点击棋子取消选择）';

  @override
  String get muehleHintSelectFly => '选择要飞的棋子';

  @override
  String get muehleHintSelectMove => '选择要走的棋子';

  @override
  String muehlePointEmpty(int point) {
    return '点 $point，空';
  }

  @override
  String muehlePointOwned(int point, String player) {
    return '点 $point，$player';
  }

  @override
  String muehleCounts(int hand, int board) {
    return '手中：$hand · 盘上：$board';
  }

  @override
  String muehleCaptured(int count) {
    return '吃子：$count';
  }

  @override
  String get quartettNoGame => '不是四张卡游戏';

  @override
  String get quartettContinue => '继续';

  @override
  String get quartettHigherWins => '大者胜';

  @override
  String get quartettLowerWins => '小者胜';

  @override
  String get quartettCardBack => '四张卡';

  @override
  String quartettCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '$_temp0';
  }

  @override
  String quartettPlayerCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '$player：$_temp0';
  }

  @override
  String quartettTrumpfMovePick(String stat) {
    return '选择 $stat';
  }

  @override
  String get quartettTrumpfHintPick => '选择你这张牌的一项属性';

  @override
  String quartettTrumpfPot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '奖池：$_temp0';
  }

  @override
  String quartettTrumpfOpponentStack(String player) {
    return '$player 的牌堆';
  }

  @override
  String quartettTrumpfYourCard(String player) {
    return '你的牌（$player）';
  }

  @override
  String get quartettTrumpfTie => '平手 – 加赛！';

  @override
  String quartettTrumpfWinsTrick(String player) {
    return '$player 赢得这一轮';
  }

  @override
  String get quartettTrumpfOutcomeWin => '胜';

  @override
  String get quartettTrumpfOutcomeLose => '负';

  @override
  String get quartettTrumpfOutcomeTie => '平';

  @override
  String quartettTrumpfSideOutcome(String player, String outcome) {
    return '$player – $outcome';
  }

  @override
  String quartettTrumpfPicked(String player, String stat) {
    return '$player 选择 $stat';
  }

  @override
  String quartettTrumpfPotAgain(int count, String player) {
    return '牌进入奖池（现有 $count 张），$player 再选一次';
  }

  @override
  String quartettTrumpfHintWaiting(String player) {
    return '$player 正在选择 …';
  }

  @override
  String get quartettTrumpfLastTrick => '上一轮';

  @override
  String quartettTrumpfGraceSeconds(int seconds) {
    return '$seconds 秒后继续';
  }

  @override
  String quartettTrumpfQueuedPick(String player, String stat) {
    return '$player 已选择：$stat';
  }

  @override
  String quartettTrumpfNextPicker(String player) {
    return '下一个由 $player 选择';
  }

  @override
  String quartettTrumpfPicksAgain(String player) {
    return '$player 再选一次';
  }

  @override
  String quartettTrumpfContinuePicker(String player) {
    return '继续 – $player 选择';
  }

  @override
  String get quartettTrumpfYouPickNext => '下一个由你选择';

  @override
  String quartettTrumpfTricksBehind(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还有 $count 轮',
    );
    return '$_temp0';
  }

  @override
  String quartettTrumpfHandoverReason(String player) {
    return '$player 赢得了这一轮';
  }

  @override
  String quartettTrumpfChooseOwn(int count) {
    return '你只剩 $count 张牌了 – 选一张。';
  }

  @override
  String quartettTrumpfChooseDefend(String player, String stat) {
    return '$player 选了 $stat。选择你的牌。';
  }

  @override
  String get quartettTrumpfMoveChoose => '选择一张牌';

  @override
  String quartettTrumpfHintDefending(String player) {
    return '$player 正在选牌 …';
  }

  @override
  String get quartettSetsHit => '有';

  @override
  String get quartettSetsMiss => '没有';

  @override
  String quartettSetsMoveAsk(String card, String result) {
    return '要 $card：$result';
  }

  @override
  String quartettSetsMoveAskQuartet(String card, String result, String set) {
    return '要 $card：$result – 集齐 $set';
  }

  @override
  String quartettSetsHintContinue(String player) {
    return '点击“继续”，然后把设备交给 $player';
  }

  @override
  String get quartettSetsHintAsk => '点击缺少的牌来索要';

  @override
  String get quartettSetsNoQuartet => '还没有集齐一套';

  @override
  String quartettSetsStock(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '牌堆：$_temp0';
  }

  @override
  String quartettSetsScore(String nameA, String nameB, int a, int b) {
    return '套数 $nameA $a : $b $nameB';
  }

  @override
  String quartettSetsOtherAsked(String player, String card, String result) {
    return '$player 要 $card：$result';
  }

  @override
  String quartettSetsHitGives(String player, String card) {
    return '有！$player 给你 $card';
  }

  @override
  String get quartettSetsMissDraw => '没有 – 你摸一张牌';

  @override
  String get quartettSetsMissEmpty => '没有 – 牌堆已空';

  @override
  String get quartettSetsAskAgain => '你可以再要一次。';

  @override
  String quartettSetsNotHeld(String player, String card) {
    return '$player 没有 $card。';
  }

  @override
  String quartettSetsQuartetLaid(String set) {
    return '集齐一套！已放下 $set';
  }

  @override
  String get quartettSetsDrawn => '摸到：';

  @override
  String quartettSetsYourCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '你的牌（$player）：$_temp0';
  }

  @override
  String quartettSetsProgress(int have, int missing) {
    return '$have/4 – 缺：$missing';
  }

  @override
  String get quartettSetsAskSlot => '索要';

  @override
  String get quartettSetsMissingSlot => '缺少';

  @override
  String get schiffeHintSetup => '点击海面放置舰船。';

  @override
  String get schiffeHintAllSunk => '所有舰船已被击沉。';

  @override
  String schiffeHintWaiting(String player) {
    return '等待 $player…';
  }

  @override
  String get schiffeHintExtraShot => '命中！再来 – 点击对方海域的一格。';

  @override
  String get schiffeHintFire => '点击对方海域中未知的一格开火。';

  @override
  String get schiffeLookWater => '水';

  @override
  String get schiffeLookShip => '舰船';

  @override
  String get schiffeLookMiss => '未命中';

  @override
  String get schiffeLookShipHit => '舰船被击中';

  @override
  String get schiffeLookHit => '命中';

  @override
  String get schiffeLookSunk => '击沉';

  @override
  String get schiffeLookUnknown => '未知';

  @override
  String schiffeCellLabel(String cell, String state) {
    return '$cell $state';
  }

  @override
  String get schiffeFleetComplete => '舰队已就位';

  @override
  String schiffeShipWithLength(String ship, int length) {
    return '$ship（$length）';
  }

  @override
  String schiffeShipPlaced(String ship, int length) {
    return '$ship（$length）· 已放置';
  }

  @override
  String get schiffeHorizontal => '横向';

  @override
  String get schiffeVertical => '纵向';

  @override
  String get schiffeRandom => '随机';

  @override
  String get schiffeFleet => '舰队';

  @override
  String schiffeExtraShotSunk(String ship) {
    return '$ship被击沉 – 命中！再来';
  }

  @override
  String get schiffeExtraShot => '命中！再来';

  @override
  String schiffeRemaining(int own, String player, int opponent) {
    return '你的舰队：$own · 对手（$player）：剩 $opponent 艘';
  }

  @override
  String schiffeIncoming(String player, String cell, String result) {
    return '$player 上一炮打在 $cell：$result';
  }

  @override
  String get schiffeTargetSection => '对手';

  @override
  String get schiffeOwnSection => '你的海域';

  @override
  String get schiffeMovePlace => '放置了一艘船';

  @override
  String schiffeMoveAutoplace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '随机放置了 $count 艘船',
    );
    return '$_temp0';
  }

  @override
  String schiffeMoveFire(String cell, String result) {
    return '炮击 $cell：$result';
  }

  @override
  String get schiffeRotate => '旋转';

  @override
  String schiffeRotateSemantics(String orientation) {
    return '旋转，当前$orientation';
  }

  @override
  String get schiffeRemove => '移除';

  @override
  String get schiffeRemoveTooltip => '放回港口';

  @override
  String get schiffeReset => '重置';

  @override
  String get schiffeDone => '完成';

  @override
  String schiffeSetupCount(int placed, int total, String player) {
    return '已放置 $placed/$total 艘 · $player 布阵中';
  }

  @override
  String schiffeHintSelected(String ship) {
    return '已选中$ship：拖动来移动，再点一次转向。';
  }

  @override
  String get schiffeHintReady => '舰队已就位。点击舰船可移动或转向，或点“完成”。';

  @override
  String schiffeHintEarly(String player) {
    return '你可以先布阵。$player 完成后即可点“完成”。';
  }

  @override
  String get schiffeInvalidPlace => '放不下：舰船必须完全在海面上，且不能相邻。';

  @override
  String get schiffeInvalidRotate => '这里无法旋转：空间不够。';

  @override
  String get schiffeSubmitFailed => '布阵未被接受。请再点一次“完成”。';

  @override
  String get schiffeSelected => '已选中';

  @override
  String get schiffeHarbour => '港口';

  @override
  String get schiffeHintSetupMore => '点击海面放置下一艘。点击舰船可移动或转向。';

  @override
  String get schiffeCoachTap => '点它：移动或转向';

  @override
  String schiffeDoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还有 $count 艘',
    );
    return '$_temp0';
  }

  @override
  String schiffePreviewSemantics(String ship, String orientation) {
    return '$ship，$orientation。点击可转向。';
  }

  @override
  String schiffePreviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这样的还剩 $count 艘',
    );
    return '$_temp0';
  }

  @override
  String get schiffeInvalidTouch => '舰船之间不能相邻，中间要空出一格。';

  @override
  String get schiffeInvalidOffBoard => '放不下，超出海面了。';

  @override
  String schiffeShipSunk(String ship) {
    return '$ship被击沉';
  }

  @override
  String get debugConsoleTitle => '调试控制台';

  @override
  String get debugUndo => 'undo';

  @override
  String get debugMenu => '游戏 / 演示';

  @override
  String debugNewGame(String game) {
    return '新建：$game';
  }

  @override
  String get debugLegalMoves => '合法走法';

  @override
  String get debugAutoPlay => '随机下到结束';

  @override
  String get debugDemo => '演示：所有游戏';

  @override
  String get pairingDeviceNameHelper => '对方会看到这个名字';

  @override
  String get pairingDeviceNameHelperTable => '其他玩家会看到这个名字';

  @override
  String get playerNameTitle => '你叫什么名字？';

  @override
  String get playerNameLabel => '你的名字';

  @override
  String playerLabel(String name, String mark) {
    return '$name（$mark）';
  }

  @override
  String get playerDefaultNameA => '小红';

  @override
  String get playerDefaultNameB => '小明';

  @override
  String get hotSeatStartTitle => '谁来玩？';

  @override
  String get hotSeatStartPlay => '开始';

  @override
  String get hotSeatNamesTitle => '玩家名字';

  @override
  String hotSeatNameLabel(int number) {
    return '玩家 $number';
  }

  @override
  String get hotSeatStartsHint => '先走';

  @override
  String get hotSeatNamesHelper => '留空则使用默认名字。';

  @override
  String get pairingChooseGame => '选择游戏';

  @override
  String get roomStart => '创建房间';

  @override
  String roomStartFailed(String error) {
    return '无法创建房间：$error';
  }

  @override
  String get pairingNotAdvertised => '无法被自动发现——其他人请扫描二维码。';

  @override
  String get pairingNoDiscoveryHost => '此设备不支持自动查找——其他人请扫描二维码。';

  @override
  String roomOfPlayer(String name, String game) {
    return '$name 的房间：$game';
  }

  @override
  String pairingNoAddress(int port) {
    return '找不到 Wi-Fi 地址。设备是否已连接 Wi-Fi？端口：$port';
  }

  @override
  String get pairingAddresses => '地址（手动输入）：';

  @override
  String get pairingProbablyWifi => '可能是 Wi-Fi';

  @override
  String get pairingWaitingForGuest => '等待对方加入…';

  @override
  String tableWaitingFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还在等待 $count 名玩家…',
      one: '还在等待 1 名玩家…',
    );
    return '$_temp0';
  }

  @override
  String get tableSeatFree => '空位';

  @override
  String get tableSeatAway => '未连接';

  @override
  String tablePaused(String players) {
    return '已暂停：等待 $players…';
  }

  @override
  String tableLetLeave(String player) {
    return '不等 $player，继续玩';
  }

  @override
  String get tableLobbyTitle => '房间里的玩家';

  @override
  String get tableAllHere => '大家都到齐了！';

  @override
  String get tableStartsIn => '游戏马上开始…';

  @override
  String get seatPausedStatus => '暂停';

  @override
  String get tableRelayTooOld => '这个服务器不支持两人以上的游戏。';

  @override
  String get pairingCancel => '取消';

  @override
  String get roomNearby => '附近的房间';

  @override
  String get pairingNoDiscoveryJoin => '此设备不支持自动查找。请扫描二维码，或在“高级”中输入地址。';

  @override
  String get pairingBrowseFailed => '无法在网络中查找。请扫描二维码，或在“高级”中输入地址。';

  @override
  String get pairingSearching => '正在查找房间…';

  @override
  String get pairingOtherVersion => 'Klunki 版本不同';

  @override
  String get pairingManualLabel => 'IP、IP:端口或 klunki:// 链接';

  @override
  String get pairingInvalidAddress =>
      '地址无效。例如：192.168.1.20 或 192.168.1.20:4747';

  @override
  String get pairingConnect => '连接';

  @override
  String pairingConnecting(String host) {
    return '正在连接 $host…';
  }

  @override
  String get pairingTimeout => '连接超时';

  @override
  String pairingJoinFailed(String host, String error) {
    return '连接 $host 失败（$error）。';
  }

  @override
  String get pairingJoinHints =>
      '提示：两台设备是否在同一 Wi-Fi 下？访客网络常会阻止设备之间的连接。iOS：是否已允许 Klunki 使用“本地网络”（设置 › 隐私）？';

  @override
  String pairingStatus(String name, String peer) {
    return '你：$name · 对手：$peer';
  }

  @override
  String netBarYou(String name) {
    return '你：$name';
  }

  @override
  String netBarOpponent(String peer) {
    return '对手：$peer';
  }

  @override
  String get pairingOpponent => '对手';

  @override
  String pairingPeerLeft(String peer) {
    return '$peer 已离开对局';
  }

  @override
  String pairingPeerLost(String peer) {
    return '与 $peer 的连接已中断';
  }

  @override
  String pairingWaitForRejoin(String reason) {
    return '$reason。等待对方重新加入…';
  }

  @override
  String get pairingReconnecting => '正在重新连接…';

  @override
  String get pairingReconnect => '重新连接';

  @override
  String get networkVerificationFailed => '无法确认对局记录';

  @override
  String get pairingReconnectFailed => '重新连接失败。另一台设备还在游戏中吗？';

  @override
  String get pairingBrowserJoin => '在浏览器中加入（输入地址或粘贴链接）：';

  @override
  String get pairingCopyLink => '复制链接';

  @override
  String get pairingLinkCopied => '链接已复制';

  @override
  String get webJoinHttpsWarning =>
      '在浏览器中通过 https 打开时，Klunki 只能连接安全的服务器（wss://）——请使用应用或本地 http 版本。';

  @override
  String get webJoinAddressLabel => 'IP、IP:端口、ws:// 或 klunki:// 链接';

  @override
  String webJoinAddressHelper(int port) {
    return '端口是另一台设备的浏览器端口（WebSocket），不填则为 $port。';
  }

  @override
  String get webJoinInvalidAddress =>
      '地址无效。例如：192.168.1.20、192.168.1.20:4748 或 klunki://join?h=…';

  @override
  String get webJoinHints =>
      '提示：此设备与房间所在的设备是否在同一 Wi-Fi 下？访客网络常会阻止设备之间的连接。页面必须通过 http:// 打开，而不是 https://。另一台设备必须运行支持浏览器的 Klunki 版本（会显示“在浏览器中加入”）。';

  @override
  String get engineReasonConnect4FourInARow => '四子连线';

  @override
  String get engineReasonConnect4BoardFull => '棋盘已满';

  @override
  String get engineReasonMuehleFewerThanThree => '对手棋子少于 3 枚';

  @override
  String get engineReasonMuehleBlocked => '对手无路可走';

  @override
  String engineReasonMuehleNoRemovalLimit(int moves) {
    return '$moves 步内无吃子';
  }

  @override
  String get engineReasonQuartettBothStacksEmpty => '双方牌堆都已空';

  @override
  String get engineReasonQuartettAllCards => '对手没有牌了';

  @override
  String engineReasonQuartettTrickLimitEqual(int a, int b) {
    return '达到轮数上限，牌数相同（$a:$b）';
  }

  @override
  String engineReasonQuartettTrickLimitMoreCards(int a, int b) {
    return '达到轮数上限，牌数更多（$a:$b）';
  }

  @override
  String engineReasonQuartettAllQuartetsEqual(int a, int b) {
    return '所有套牌已放下，$a:$b';
  }

  @override
  String engineReasonQuartettMostQuartets(int a, int b) {
    return '套数更多（$a:$b）';
  }

  @override
  String get engineReasonSchiffeAllSunk => '所有舰船已被击沉';

  @override
  String get engineReasonGostrategyFlagCaptured => '军旗被夺';

  @override
  String get engineReasonGostrategyNoMoves => '对手已无棋可走';

  @override
  String get engineReasonGostrategyBothBlocked => '双方都无法移动';

  @override
  String engineReasonGostrategyMoveLimit(int moves) {
    return '$moves 步内无交战';
  }

  @override
  String get menuGameGoStrategy => 'GoStrategy';

  @override
  String get menuDescGoStrategy => '暗藏的军队——找到并夺取对方的军旗。';

  @override
  String get goPieceMarshal => '元帅';

  @override
  String get goPieceGeneral => '将军';

  @override
  String get goPieceColonel => '上校';

  @override
  String get goPieceMajor => '少校';

  @override
  String get goPieceCaptain => '上尉';

  @override
  String get goPieceLieutenant => '中尉';

  @override
  String get goPieceSergeant => '中士';

  @override
  String get goPieceMiner => '工兵';

  @override
  String get goPieceScout => '侦察兵';

  @override
  String get goPieceSpy => '间谍';

  @override
  String get goPieceBomb => '炸弹';

  @override
  String get goPieceFlag => '军旗';

  @override
  String goPieceRank(String piece, String rank) {
    return '$piece（$rank）';
  }

  @override
  String goSetupTitle(String player) {
    return '布阵（$player）';
  }

  @override
  String get goSetupHint => '点两个棋子，或把一个棋子拖到你四行中的另一格，即可交换，然后点“完成”。';

  @override
  String goSetupSelected(String piece) {
    return '已选$piece——再点你四行中的另一格来交换。';
  }

  @override
  String get goSetupShuffle => '随机重排';

  @override
  String get goSetupDone => '完成';

  @override
  String goSetupFirst(String player) {
    return '$player先布阵——你可以先做准备。';
  }

  @override
  String goWaitingSetup(String player) {
    return '等待$player布阵……';
  }

  @override
  String get goLegendTitle => '棋子';

  @override
  String get goLegendRules =>
      '军衔高者胜，军衔相同则同归于尽。间谍主动进攻时可击败元帅。只有工兵能排除炸弹。侦察兵可沿直线移动任意格。炸弹和军旗不能移动。';

  @override
  String get goHintSelect => '点你的一个棋子，再点一个标记的格子。';

  @override
  String goHintSelected(String piece) {
    return '$piece：点一个标记的格子。';
  }

  @override
  String goHintNoTargets(String piece) {
    return '$piece现在不能移动。';
  }

  @override
  String goHintWaiting(String player) {
    return '等待$player……';
  }

  @override
  String goMoveLimit(String moves) {
    return '再走$moves步无交战即为平局。';
  }

  @override
  String get goArmyOwn => '你的军队';

  @override
  String goArmyEnemy(String player) {
    return '对手：$player';
  }

  @override
  String goArmyLeft(String left, String total) {
    return '剩余 $left/$total';
  }

  @override
  String goFightBy(String player) {
    return '$player发起进攻';
  }

  @override
  String goFightBeats(String winner, String loser) {
    return '$winner击败$loser';
  }

  @override
  String get goFightBoth => '同归于尽';

  @override
  String goFightDefused(String piece) {
    return '$piece排除了炸弹';
  }

  @override
  String goFightBomb(String piece) {
    return '$piece踩中了炸弹';
  }

  @override
  String get goFightFlag => '夺得军旗！';

  @override
  String get goMoveSetup => '布阵';

  @override
  String goMoveStep(String from, String to) {
    return '从$from走到$to';
  }

  @override
  String goMoveAttack(String from, String to, String result) {
    return '进攻（$from–$to）：$result';
  }

  @override
  String goCellLabel(String cell, String content) {
    return '$cell：$content';
  }

  @override
  String get goCellFree => '空';

  @override
  String get goCellLake => '湖';

  @override
  String goCellHidden(String player) {
    return '$player的暗子';
  }

  @override
  String goCellPiece(String piece, String player) {
    return '$player的$piece';
  }

  @override
  String goCellMoved(String content) {
    return '$content，已移动';
  }

  @override
  String gameNotInApp(String game) {
    return '应用中暂未提供$game。';
  }

  @override
  String get engineSetA => '超级跑车';

  @override
  String get engineSetB => '极限超跑';

  @override
  String get engineSetC => '经典车';

  @override
  String get engineSetD => '肌肉车';

  @override
  String get engineSetE => '拉力传奇';

  @override
  String get engineSetF => '豪华 GT';

  @override
  String get engineSetG => '电动车';

  @override
  String get engineSetH => '小钢炮';

  @override
  String get engineStatPs => '功率';

  @override
  String get engineStatKmh => '最高时速';

  @override
  String get engineStatCcm => '排量';

  @override
  String get engineStatKg => '重量';

  @override
  String get engineStatSec0to100 => '0–100 km/h';

  @override
  String get engineUnitPs => '马力';

  @override
  String get engineUnitKmh => 'km/h';

  @override
  String get engineUnitCcm => 'cm³';

  @override
  String get engineUnitKg => 'kg';

  @override
  String get engineUnitSec => 's';

  @override
  String get engineShip5 => '战列舰';

  @override
  String get engineShip4 => '巡洋舰';

  @override
  String get engineShip3 => '驱逐舰';

  @override
  String get engineShip2 => '潜艇';

  @override
  String get engineShipOther => '舰船';

  @override
  String get roomStartIntro => '其他人点“加入房间”并输入房间码。';

  @override
  String get relayRoomCode => '房间码';

  @override
  String get relayWaitingHint => '其他人点“加入房间”，扫描二维码或输入房间码。也可以打开链接。';

  @override
  String relayInfo(String address) {
    return '服务器：$address';
  }

  @override
  String get roomCodeHelper => '5 个字符——另一台设备会在它的房间里显示房间码。';

  @override
  String get relayCodeInvalid => '房间码无效：5 个字母或数字（不含 0、O、1、I、L）。';

  @override
  String get roomJoin => '加入房间';

  @override
  String relayJoining(String code) {
    return '正在加入房间 $code…';
  }

  @override
  String get relayAddressLabel => '服务器';

  @override
  String get relayAddressHelper =>
      '服务器地址，例如 192.168.1.20:4749（Wi-Fi 中）或 wss://spiele.example（网上）';

  @override
  String get relayAddressInvalid => '服务器地址无效。示例：192.168.1.20:4749';

  @override
  String relayErrorUnknownCode(String code) {
    return '没有房间码为 $code 的房间。请确认房间码正确，且房间仍然开着。';
  }

  @override
  String relayErrorRoomFull(String code) {
    return '房间 $code 已满：已有两人在玩。';
  }

  @override
  String relayErrorHostAway(String code) {
    return '开启房间 $code 的设备暂时连不上，请等一下再试。';
  }

  @override
  String get relayErrorRoomClosed => '房间已关闭：创建房间的人已离开。游戏结束。';

  @override
  String get relayErrorExpired => '房间已过期（10 分钟无活动）。';

  @override
  String relayErrorUnreachable(String address) {
    return '无法连接 $address 上的服务器。';
  }

  @override
  String get relayErrorLost => '与服务器的连接已断开。';

  @override
  String get relayStartHint =>
      '带房间码的房间需要一个服务器。请在同一 Wi-Fi 的电脑上启动它，并通过它的地址打开 Klunki：';

  @override
  String relayRoomLost(String reason) {
    return '$reason请创建新房间。';
  }

  @override
  String relayFromLink(String address) {
    return '链接中的服务器：$address';
  }

  @override
  String get relayLinkSaveDefault => '设为默认';

  @override
  String get relayLinkUseSaved => '使用已保存的服务器';

  @override
  String get relayLinkForeign =>
      '注意：此链接指向另一个服务器，而不是本页面的服务器。只有信任发送者时才加入：外部服务器能看到每一步棋。';

  @override
  String get pairingSeatTaken => '位置已被占用：已有人在玩这局游戏。只有最先加入的玩家才能重新加入。';

  @override
  String get qrScanButton => '扫描二维码';

  @override
  String get qrScanHint => '将摄像头对准另一台设备上的二维码。';

  @override
  String get qrScanNotKlunki => '不是 Klunki 二维码。请扫描另一台设备在房间里显示的二维码。';

  @override
  String get qrScanTorchOn => '打开手电筒';

  @override
  String get qrScanTorchOff => '关闭手电筒';

  @override
  String get qrScanPermissionDenied => 'Klunki 无权使用摄像头。';

  @override
  String get qrScanPermissionHint => '你可以在设备设置中允许 Klunki 使用摄像头。';

  @override
  String get qrScanUnavailable => '摄像头不可用。';

  @override
  String get qrScanTypeInstead => '输入代码';

  @override
  String get relayChange => '更改';

  @override
  String get relayNotSet => '未设置服务器，请输入地址';

  @override
  String relayUseDefault(String address) {
    return '默认：$address';
  }

  @override
  String get relaySave => '应用';

  @override
  String get relayClubCodeLabel => '通行码';

  @override
  String get relayClubCodeHelper => '只为这个服务器保存。通行码不会出现在房间链接或二维码里。';

  @override
  String get relayErrorClubMissing => '这个服务器需要通行码。请问运行服务器的人。';

  @override
  String get relayErrorClubWrong => '这个服务器不接受这个通行码。请问运行服务器的人。';

  @override
  String get serverKindLan => 'Wi-Fi 中的服务器（一台运行“klunki relay”的电脑）';

  @override
  String get serverKindInternet => '网上的服务器';

  @override
  String get serverHelpLink => '如何使用？';

  @override
  String get serverClubCodeRemove => '移除通行码';

  @override
  String get serverClubCodeRetry => '用通行码再试一次';

  @override
  String get helpTitle => '一起玩的方法';

  @override
  String get helpSectionRoomsTitle => '和其他人一起玩';

  @override
  String get helpSectionRoomsBody =>
      '一个人点“创建房间”并选择游戏。Klunki 会显示房间码和二维码。\n\n另一个人点“加入房间”，扫描二维码或输入房间码。就可以开始了。';

  @override
  String get helpSectionWifiTitle => '在同一个 Wi-Fi 中';

  @override
  String get helpSectionWifiBody =>
      '你们中有人有这个应用吗？那么在 Wi-Fi 中就不需要服务器：应用就是服务器，浏览器里的玩家也能用（二维码）。\n\n同一 Wi-Fi 中的设备会自动找到对方。';

  @override
  String get helpSectionServerTitle => '何时需要服务器？';

  @override
  String get helpSectionServerBody =>
      '只有大家都在浏览器里玩，或者不在同一个 Wi-Fi 中时才需要。服务器在你们的设备之间传递每一步棋。\n\nKlunki 会按照地址看出是什么样的服务器：“Wi-Fi 中的服务器”或“网上的服务器”。';

  @override
  String get helpSectionOwnServerTitle => 'Wi-Fi 中你们的服务器';

  @override
  String get helpSectionOwnServerBody =>
      '你们也可以在 Wi-Fi 中的一台电脑上运行你们的服务器。适用于 Mac、Windows 和 Linux 的现成应用正在准备中。然后在 Klunki 的“高级”里点“更改”，输入它的地址。';

  @override
  String get helpSectionComingTitle => '即将更简单（准备中）';

  @override
  String get helpSectionComingBody =>
      '这些获得服务器的方法正在准备中：\n• 给一些人一起用的网上服务器（用 Cloudflare，0 元）\n• 可以下载的现成应用，适用于 Mac、Windows 和 Linux\n• 用于 NAS 或 Raspberry Pi 的 Docker\n\n网上的服务器通常需要通行码。';

  @override
  String get helpSectionClubTitle => '什么是通行码？';

  @override
  String get helpSectionClubBody =>
      '通行码就像服务器的入口码：只有知道它的人才能在那里创建或加入房间。你可以向运行服务器的人要。\n\nKlunki 只在服务器需要时才会问，并为这个服务器保存它。';

  @override
  String get helpSectionDataTitle => '我的信息会如何？';

  @override
  String get helpSectionDataBody =>
      '服务器只传递每一步棋，不会长期保存。你们在同一个 Wi-Fi 中直接玩时，什么都不经过其他人的服务器。\n\n通行码只留在你的设备上，不会出现在房间链接或二维码里。你可以在服务器那里点“更改”查看、更改或移除它。';

  @override
  String get joinDirectTitle => '直接连接设备';

  @override
  String get joinDirectHelper => '适用于房间直接运行在其上的设备（应用或终端）：输入它的地址（IP）。';

  @override
  String get shellResign => '认输';

  @override
  String get shellResignTitle => '确定要认输吗？';

  @override
  String shellResignBody(String player) {
    return '对局对双方都结束，$player 获胜。';
  }

  @override
  String get shellLeaveTitle => '离开对局？';

  @override
  String get shellLeaveBody => '连接将断开，对局对双方都结束。';

  @override
  String get shellLeave => '离开';

  @override
  String get shellPauseOrAbortBody =>
      '暂停：Klunki 会保存这局游戏，之后可以在“继续游戏”里接着玩。结束：这局游戏就结束了，并会被删除。';

  @override
  String get shellPauseGame => '暂停游戏';

  @override
  String get shellAbortGame => '结束游戏';

  @override
  String get shellBackToGame => '返回游戏';

  @override
  String get shellResignWho => '谁认输？对局立即结束，另一方获胜。';

  @override
  String shellResignPlayer(String player) {
    return '$player 认输';
  }

  @override
  String engineReasonCommonResigned(String player) {
    return '$player 已认输';
  }

  @override
  String get engineReasonCommonYouResigned => '你已认输';

  @override
  String get quartettDeckCars => '汽车';

  @override
  String get quartettDeckTrains => '火车';

  @override
  String get quartettDeckRockets => '火箭';

  @override
  String get quartettDeckPlanes => '飞机';

  @override
  String get quartettSetTrainsA => 'ICE';

  @override
  String get quartettSetTrainsB => '新干线';

  @override
  String get quartettSetTrainsC => 'TGV';

  @override
  String get quartettSetTrainsD => '欧洲高速列车';

  @override
  String get quartettSetTrainsE => '亚洲与美洲';

  @override
  String get quartettSetTrainsF => '电力机车';

  @override
  String get quartettSetTrainsG => '蒸汽传奇';

  @override
  String get quartettSetTrainsH => '货运巨人';

  @override
  String get quartettSetRocketsA => '登月火箭';

  @override
  String get quartettSetRocketsB => '可重复使用';

  @override
  String get quartettSetRocketsC => '欧洲';

  @override
  String get quartettSetRocketsD => '美国经典';

  @override
  String get quartettSetRocketsE => '俄罗斯';

  @override
  String get quartettSetRocketsF => '中国';

  @override
  String get quartettSetRocketsG => '日本与印度';

  @override
  String get quartettSetRocketsH => '小型运载火箭';

  @override
  String get quartettSetPlanesA => '宽体客机';

  @override
  String get quartettSetPlanesB => '中程客机';

  @override
  String get quartettSetPlanesC => '超音速';

  @override
  String get quartettSetPlanesD => '螺旋桨经典';

  @override
  String get quartettSetPlanesE => '货运巨无霸';

  @override
  String get quartettSetPlanesF => '公务与运动';

  @override
  String get quartettSetPlanesG => '先驱';

  @override
  String get quartettSetPlanesH => '纪录奇机';

  @override
  String get quartettStatKw => '功率';

  @override
  String get quartettStatLengthM => '长度';

  @override
  String get quartettStatMassT => '重量';

  @override
  String get quartettStatTractiveKn => '起动牵引力';

  @override
  String get quartettStatHeightM => '高度';

  @override
  String get quartettStatThrustKn => '起飞推力';

  @override
  String get quartettStatLeoT => '近地轨道运载能力';

  @override
  String get quartettStatLaunchMassT => '起飞质量';

  @override
  String get quartettStatFlights => '发射次数';

  @override
  String get quartettStatRangeKm => '航程';

  @override
  String get quartettStatWingspanM => '翼展';

  @override
  String get quartettStatMtowT => '起飞重量';

  @override
  String get quartettDeckPickerTitle => '选择卡组';

  @override
  String get quartettDeckLabel => '卡组';

  @override
  String quartettDeckSets(int sets) {
    return '$sets 组，每组 4 张';
  }

  @override
  String get quartettDeckPlay => '开始游戏';

  @override
  String get quartettGalleryOpen => '浏览卡牌';

  @override
  String get quartettGalleryTitle => '卡牌图鉴';

  @override
  String quartettGalleryCardOf(int index, int total) {
    return '第 $index 张，共 $total 张';
  }

  @override
  String get quartettGalleryPrevious => '上一张';

  @override
  String get quartettGalleryNext => '下一张';

  @override
  String get quartettGalleryTopMenu => '按数值前 5 名';

  @override
  String quartettGalleryTopTitle(String stat) {
    return '前 5 名：$stat';
  }

  @override
  String quartettCardSemantics(String id, String name, String set) {
    return '卡牌 $id：$name，$set';
  }

  @override
  String get quartettStatBuilt => '建造数量';

  @override
  String get quartettStatSuccessPct => '成功率';

  @override
  String get quartettUnitBuilt => '台';

  @override
  String get quartettDeckAnimals => '动物';

  @override
  String get quartettStatLifeYears => '寿命';

  @override
  String get quartettStatGestationD => '孕期 / 孵化期';

  @override
  String get quartettUnitYears => '年';

  @override
  String get quartettUnitDays => '天';

  @override
  String get quartettSetAnimalsA => '大型猫科动物';

  @override
  String get quartettSetAnimalsB => '熊';

  @override
  String get quartettSetAnimalsC => '猿类';

  @override
  String get quartettSetAnimalsD => '热带草原';

  @override
  String get quartettSetAnimalsE => '鲸与海豚';

  @override
  String get quartettSetAnimalsF => '鲨鱼';

  @override
  String get quartettSetAnimalsG => '鸟类';

  @override
  String get quartettSetAnimalsH => '爬行动物';

  @override
  String get quartettAnimalA1 => '猎豹';

  @override
  String get quartettAnimalA2 => '狮子';

  @override
  String get quartettAnimalA3 => '老虎';

  @override
  String get quartettAnimalA4 => '花豹';

  @override
  String get quartettAnimalB1 => '北极熊';

  @override
  String get quartettAnimalB2 => '棕熊';

  @override
  String get quartettAnimalB3 => '大熊猫';

  @override
  String get quartettAnimalB4 => '马来熊';

  @override
  String get quartettAnimalC1 => '大猩猩';

  @override
  String get quartettAnimalC2 => '红毛猩猩';

  @override
  String get quartettAnimalC3 => '黑猩猩';

  @override
  String get quartettAnimalC4 => '白掌长臂猿';

  @override
  String get quartettAnimalD1 => '非洲象';

  @override
  String get quartettAnimalD2 => '长颈鹿';

  @override
  String get quartettAnimalD3 => '河马';

  @override
  String get quartettAnimalD4 => '白犀牛';

  @override
  String get quartettAnimalE1 => '蓝鲸';

  @override
  String get quartettAnimalE2 => '弓头鲸';

  @override
  String get quartettAnimalE3 => '虎鲸';

  @override
  String get quartettAnimalE4 => '宽吻海豚';

  @override
  String get quartettAnimalF1 => '大白鲨';

  @override
  String get quartettAnimalF2 => '鼬鲨';

  @override
  String get quartettAnimalF3 => '大青鲨';

  @override
  String get quartettAnimalF4 => '尖吻鲭鲨';

  @override
  String get quartettAnimalG1 => '鸵鸟';

  @override
  String get quartettAnimalG2 => '游隼';

  @override
  String get quartettAnimalG3 => '帝企鹅';

  @override
  String get quartettAnimalG4 => '漂泊信天翁';

  @override
  String get quartettAnimalH1 => '湾鳄';

  @override
  String get quartettAnimalH2 => '科莫多巨蜥';

  @override
  String get quartettAnimalH3 => '亚达伯拉象龟';

  @override
  String get quartettAnimalH4 => '黑曼巴蛇';

  @override
  String quartettPhotoCredit(String author, String license) {
    return '照片：$author，$license';
  }

  @override
  String get quartettPhotoCreditTitle => '图片来源';

  @override
  String get quartettPhotoCreditTooltip => '显示图片来源';

  @override
  String get quartettPhotoModified => '已为应用缩小。';

  @override
  String get quartettPhotoShareAlike => '缩小后的版本采用相同的许可证。';

  @override
  String get quartettPhotoLicense => '许可证';

  @override
  String get quartettPhotoSource => '来源';

  @override
  String get quartettPhotoClose => '关闭';

  @override
  String get quartettWikipediaRead => '在维基百科上阅读';

  @override
  String get quartettImageCreditsTitle => '图片来源列表';

  @override
  String get quartettImageCreditsIntro =>
      '照片来自维基共享资源，采用自由许可证。它们已包含在应用中；只有链接需要联网。';

  @override
  String get quartettLegalTitle => '权属提示';

  @override
  String get quartettLegalTrademarks =>
      '卡牌上的制造方和款式名称仅用于识别。它们可能是其各自所有者受保护的标识。Klunki 与这些制造方没有任何关系，也没有得到它们的支持。';

  @override
  String get quartettLegalPhotos => '卡牌上的照片来自维基共享资源，采用自由许可证。拍摄者列在图片来源列表中。';

  @override
  String get quartettLegalDrawings => '名称旁边和卡牌背面的小图是 Klunki 自己做的，不是制造方的标识。';

  @override
  String get quartettLinkFailed => '无法打开链接。';

  @override
  String relayLoopbackHint(String host, String example, String mdnsExample) {
    return '提示：其他设备无法访问“$host”。请通过这台电脑的 Wi-Fi 地址（例如 $example）或其 .local 名称（例如 $mdnsExample）打开页面，这样链接和二维码才能在其他设备上使用。';
  }

  @override
  String relayLoopbackShort(String host) {
    return '“$host”仅在本设备上可用——其他设备需要这台电脑的 Wi-Fi 地址或 .local 名称。';
  }

  @override
  String get loopbackHowTitle => '如何找到地址？';

  @override
  String get loopbackHowMacSettings => '系统设置 › Wi-Fi › 详细信息… › IP 地址。或在终端中运行：';

  @override
  String get loopbackHowMacMdns => '.local 名称见系统设置 › 通用 › 共享（“本地主机名”）。';

  @override
  String get loopbackHowWindowsSettings =>
      '设置 › 网络和 Internet › WLAN › 属性（IPv4 地址）。或在命令提示符（cmd）中查看 WLAN 适配器的“IPv4 地址”：';

  @override
  String get loopbackHowWindowsMdns =>
      '在 Windows 10/11 上，.local 名称为 <计算机名>.local。';

  @override
  String get loopbackHowLinuxTerminal => '在终端中：';

  @override
  String get loopbackHowLinuxSettings =>
      '或 设置 › 网络 › Wi-Fi › 详细信息。如果 Avahi 正在运行，.local 名称为 <主机名>.local。';

  @override
  String loopbackHowRelay(String command) {
    return '提示：“$command”控制台启动时会显示这些地址。';
  }

  @override
  String get loopbackHowCopy => '复制命令';

  @override
  String get loopbackHowCopied => '命令已复制';

  @override
  String get goSetupInvalid => '只有你下方的四行可以放棋子。';

  @override
  String get versionMismatchBoth => '游戏版本不匹配——请更新两台设备上的应用（浏览器：重新加载页面）。';

  @override
  String get versionMismatchUpdateOther =>
      '游戏版本不匹配：另一台设备的版本较旧。请在那台设备上更新应用（浏览器：重新加载页面）。';

  @override
  String get versionMismatchUpdateThis =>
      '游戏版本不匹配：本设备的版本较旧。请更新此应用（浏览器：重新加载页面）。';

  @override
  String versionMismatchGuestRefused(String reason) {
    return '有设备尝试加入，但被拒绝：$reason';
  }

  @override
  String menuVersion(String version) {
    return '版本 $version';
  }

  @override
  String aboutBuildDetails(String build, String protocol, String games) {
    return '内部版本 $build · 网络版本 $protocol · 游戏版本 $games';
  }

  @override
  String versionMismatchVersions(
    String nameA,
    String versionA,
    String nameB,
    String versionB,
  ) {
    return '$nameA：$versionA，$nameB：$versionB。';
  }

  @override
  String versionMismatchVersionsDevices(String versionA, String versionB) {
    return '本设备：$versionA，另一台设备：$versionB。';
  }

  @override
  String get aboutTitle => '关于 Klunki';

  @override
  String get aboutPrivacy => '隐私';

  @override
  String get aboutImpressum => '法定信息（Impressum）';

  @override
  String get aboutSupport => '支持';

  @override
  String get aboutLicense => 'Klunki 是自由开源的应用，许可证为 GNU AGPL 3.0。';

  @override
  String get aboutSourceCode => '源代码';

  @override
  String get aboutLicenses => '开源许可证';

  @override
  String get aboutOpenInBrowser => '在浏览器中打开';

  @override
  String get aboutPrivacyOffline => '此版本（English）保存在应用中，无需联网即可阅读。以网页为准：';

  @override
  String get menuGameChess => '国际象棋';

  @override
  String get menuDescChess => '经典棋局：将死对方的王。';

  @override
  String get chessWhite => '白方';

  @override
  String get chessBlack => '黑方';

  @override
  String get chessColorLabel => '选一方';

  @override
  String get chessColorRandom => '随机';

  @override
  String get chessColorHelper => '白方先走。选“随机”时，会随机分配。';

  @override
  String get chessYouPlayWhite => '你是白方。';

  @override
  String get chessYouPlayBlack => '你是黑方。';

  @override
  String get chessCheck => '将军！';

  @override
  String get chessHintSelect => '点一个棋子来走棋。';

  @override
  String get chessHintTarget => '点一个标记的格子。';

  @override
  String get chessPromotionTitle => '兵升变为……';

  @override
  String get chessFlipBoard => '翻转棋盘';

  @override
  String get chessAutoFlip => '棋盘转向走棋一方';

  @override
  String chessSquareEmpty(String square) {
    return '$square：空';
  }

  @override
  String chessSquarePiece(String square, String piece, String side) {
    return '$square：$piece（$side）';
  }

  @override
  String get chessPieceKing => '王';

  @override
  String get chessPieceQueen => '后';

  @override
  String get chessPieceRook => '车';

  @override
  String get chessPieceBishop => '象';

  @override
  String get chessPieceKnight => '马';

  @override
  String get chessPiecePawn => '兵';

  @override
  String get chessOfferDraw => '提和';

  @override
  String get chessOfferDrawTitle => '要提和吗？';

  @override
  String chessOfferDrawBody(String player) {
    return '$player 可以接受或拒绝。接受后对局以平局结束。';
  }

  @override
  String get chessOfferDrawConfirm => '提和';

  @override
  String get chessDrawOfferTitle => '和棋';

  @override
  String chessDrawOfferBody(String player) {
    return '$player 提和。接受后对局以平局结束。';
  }

  @override
  String get chessDrawAccept => '接受';

  @override
  String get chessDrawDecline => '拒绝';

  @override
  String chessHintDrawOffered(String player) {
    return '已提和，等待 $player 回应。';
  }

  @override
  String chessHintDrawDeclined(String player) {
    return '$player 拒绝了和棋。';
  }

  @override
  String get chessMoveDrawOffer => '提和';

  @override
  String get chessMoveDrawDecline => '拒绝和棋';

  @override
  String get chessMoveDrawAccept => '接受和棋';

  @override
  String get engineReasonChessDrawAgreed => '双方同意和棋';

  @override
  String get engineReasonChessCheckmate => '将死';

  @override
  String get engineReasonChessStalemate => '逼和';

  @override
  String get engineReasonChessInsufficientMaterial => '子力不足，无法将死';

  @override
  String engineReasonChessSeventyFiveMoves(int moves) {
    return '$moves回合没有吃子或走兵';
  }

  @override
  String engineReasonChessThreefoldRepetition(int times) {
    return '同一局面出现$times次';
  }

  @override
  String get menuGameWordTiles => '文字高手';

  @override
  String get menuDescWordTiles => '用字母牌在棋盘上组字得分';

  @override
  String menuPreviewGame(String game) {
    return '试玩：$game';
  }

  @override
  String get wordtilesPlay => '出牌';

  @override
  String get wordtilesRecall => '取回所有牌';

  @override
  String get wordtilesShuffle => '重排字母牌';

  @override
  String get wordtilesExchange => '换牌';

  @override
  String wordtilesExchangeConfirm(int count) {
    return '换 $count 张';
  }

  @override
  String get wordtilesPass => '过';

  @override
  String get wordtilesZoomIn => '放大';

  @override
  String get wordtilesZoomOut => '全盘';

  @override
  String wordtilesBag(int count) {
    return '牌堆：$count 张';
  }

  @override
  String wordtilesScore(String player, int score) {
    return '$player：$score 分';
  }

  @override
  String get wordtilesHintPlace => '把字母牌拖到棋盘上，或先点一张牌再点一个格。';

  @override
  String get wordtilesHintFirst => '第一组字必须经过中间格。';

  @override
  String wordtilesHintZoom(String hint) {
    return '$hint用两指可以缩放棋盘。';
  }

  @override
  String get wordtilesHintSelected => '点一个空格。';

  @override
  String get wordtilesHintExchange => '选出要放回牌堆的牌。';

  @override
  String get wordtilesHintAnswer => '接受或否认这组字。';

  @override
  String wordtilesExchangeNotNow(int count) {
    return '牌堆不少于 $count 张牌时才能换牌。';
  }

  @override
  String wordtilesPreview(String words, int score) {
    return '$words：$score 分';
  }

  @override
  String wordtilesPreviewBingo(String words, int score, int bonus) {
    return '$words：$score 分（含全部出牌奖 $bonus 分）';
  }

  @override
  String get wordtilesErrorLine => '牌必须在同一横行或同一纵列。';

  @override
  String get wordtilesErrorGap => '牌之间还有空格。';

  @override
  String get wordtilesErrorShort => '第一组字不能少于两个字母。';

  @override
  String get wordtilesErrorConnect => '牌必须与棋盘上的字相连。';

  @override
  String get wordtilesErrorUnknownWord => '有字不在字典里。';

  @override
  String get wordtilesErrorAnswerFirst => '请先接受或否认上一组字。';

  @override
  String get wordtilesErrorOther => '不能这样出牌。';

  @override
  String wordtilesOpenPlacement(String player, String words, int score) {
    return '$player 出了 $words，得 $score 分。';
  }

  @override
  String get wordtilesAccept => '接受';

  @override
  String get wordtilesChallenge => '否认';

  @override
  String get wordtilesChallengeTitle => '否认这组字？';

  @override
  String wordtilesChallengeBodyFree(String player) {
    return '没有字典时以你为准：$player 取回这些牌，不得分。然后轮到你。';
  }

  @override
  String get wordtilesChallengeBodyDict => '以字典为准。字典里有这组字时，你本轮不能出牌。';

  @override
  String wordtilesEndPending(String player) {
    return '$player 已出完所有牌。如果你接受，本局结束。';
  }

  @override
  String wordtilesMovePlace(String words, int score) {
    return '$words，$score 分';
  }

  @override
  String wordtilesMoveExchange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '换了 $count 张牌',
    );
    return '$_temp0';
  }

  @override
  String get wordtilesMovePass => '过了本轮';

  @override
  String wordtilesMoveChallengeWithdrawn(String words) {
    return '否认：$words 已取回';
  }

  @override
  String get wordtilesMoveChallengeFailed => '否认，但这组字有效';

  @override
  String get wordtilesMoveAccept => '接受了';

  @override
  String get wordtilesBlankTitle => '空白牌是什么字母？';

  @override
  String get wordtilesPremiumDoubleLetter => '字×2';

  @override
  String get wordtilesPremiumTripleLetter => '字×3';

  @override
  String get wordtilesPremiumDoubleWord => '组×2';

  @override
  String get wordtilesPremiumTripleWord => '组×3';

  @override
  String get wordtilesOptionTiles => '字母';

  @override
  String get wordtilesOptionRtl => '横向的词从右向左读。';

  @override
  String get wordtilesOptionDictionary => '查字典';

  @override
  String get wordtilesOptionDictionaryOn =>
      '每组字出牌后查字典。字典里没有时：取回，或者仍然接受——由下一位玩家决定。';

  @override
  String get wordtilesOptionDictionaryOff => '没有字典时以你们为准：可以否认一组字。';

  @override
  String get wordtilesOptionsNext => '下一步';

  @override
  String get wordtilesDictLoading => '正在载入字典……';

  @override
  String get wordtilesDictLoadFailed => '无法载入字典。';

  @override
  String get wordtilesUnknownTitle => '字典里没有';

  @override
  String wordtilesUnknownBody(String words, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '字典里没有“$words”。',
    );
    return '$_temp0';
  }

  @override
  String get wordtilesUnknownWithdraw => '取回';

  @override
  String get wordtilesUnknownAllow => '仍然接受';

  @override
  String wordtilesMovePlaceAllowed(String words, int score, String allowed) {
    return '$words，$score 分（仍然接受：$allowed）';
  }

  @override
  String get wordtilesBench => '试牌';

  @override
  String get wordtilesBenchClear => '取回试牌上的所有牌';

  @override
  String get wordtilesBenchHint => '把牌拖到这里试试组字。';

  @override
  String get wordtilesCoachBench1 => '试牌就像你的小本子：把牌拖到这里，试试组字。';

  @override
  String get wordtilesCoachBench2 => '这里只算字母的分数，不看是不是对的字。';

  @override
  String get wordtilesCoachBench3 => '点这个图标，所有的牌都会回来。只有你能看到你的试牌。';

  @override
  String wordtilesCoachStep(int step, int count) {
    return '$step/$count';
  }

  @override
  String get wordtilesCoachNext => '下一步';

  @override
  String get wordtilesCoachDone => '知道了';

  @override
  String get wordtilesCoachSkip => '关闭';

  @override
  String get wordtilesPassTitle => '过本轮？';

  @override
  String wordtilesPassBody(int count, int limit) {
    return '本轮不得分。连续不得分的轮数：$count/$limit。到 $limit 时本局结束。';
  }

  @override
  String get wordtilesBlankScore => '空白牌 0 分。';

  @override
  String get wordtilesHelpGoal =>
      '像填字一样出牌组字。每张牌有分数（小数字）。第一组字必须经过中间格，之后每组字都要与棋盘上的字相连。';

  @override
  String get wordtilesHelpPremium => '奖分格';

  @override
  String get wordtilesHelpDoubleLetter => '字母分数×2';

  @override
  String get wordtilesHelpTripleLetter => '字母分数×3';

  @override
  String get wordtilesHelpDoubleWord => '全组字分数×2';

  @override
  String get wordtilesHelpTripleWord => '全组字分数×3';

  @override
  String get wordtilesHelpPremiumOnce => '奖分格只在放上牌的那一轮算数。';

  @override
  String wordtilesHelpBingo(int count, int bonus) {
    return '一轮出完全部 $count 张牌：另加 $bonus 分。';
  }

  @override
  String get wordtilesHelpBlank => '空白牌可以是你选的任何字母，但只算 0 分。牌上有一个小 0。';

  @override
  String wordtilesHelpSwap(int count) {
    return '换牌：把牌放回牌堆，再取新牌。牌堆不少于 $count 张时才能换，并用掉本轮。';
  }

  @override
  String wordtilesHelpPass(int limit) {
    return '过：本轮不出牌。连续 $limit 轮不得分时本局结束。';
  }

  @override
  String get wordtilesHelpDictionary =>
      '选了“查字典”时，每组字出牌后查字典。字典里没有时，取回这些牌，或选“仍然接受”，由下一位玩家决定。接受的字会记在记录里。';

  @override
  String get wordtilesHelpChallenge => '没有字典时可以否认上一组字：这些牌被取回，不得分。';

  @override
  String get wordtilesHelpBench => '在试牌上可以试试组字。只显示字母的分数，不显示是不是字。';

  @override
  String get wordtilesHelpZoom => '用两指可以缩放和移动棋盘。本轮放下的牌可以直接拖动；点一下就取回。';

  @override
  String get wordtilesHelpEnd => '牌堆空了且有人出完所有牌时，本局结束。剩余的牌按分数失分；出完牌的人得到这些分数。';

  @override
  String get wordtilesHelpEndNoRest => '牌堆空了且有人出完所有牌时，本局结束。剩余的牌不计分。';

  @override
  String wordtilesResultRack(String points) {
    return '剩余牌：$points';
  }

  @override
  String wordtilesResultBestWord(String word, String player, int score) {
    return '最高分的字：$word（$player，$score 分）';
  }

  @override
  String wordtilesResultAllowed(String words) {
    return '仍然接受：$words';
  }

  @override
  String engineReasonWordtilesPlayedOut(int a, int b) {
    return '所有牌已出完，比分 $a : $b';
  }

  @override
  String engineReasonWordtilesScoreless(int turns, int a, int b) {
    return '连续 $turns 轮没有得分，比分 $a : $b';
  }

  @override
  String get engineReasonWordtilesPlayedOutSeats => '所有牌已出完';

  @override
  String engineReasonWordtilesScorelessSeats(int turns) {
    return '连续 $turns 轮没有得分';
  }

  @override
  String get webBetaBadge => '试用版';

  @override
  String get aboutWebBeta => '网页试用版 – 多设备对战请使用应用。';

  @override
  String get networkUnavailableWeb => '浏览器中暂不可用 – 使用应用可在多台设备上玩。';

  @override
  String get appBetaTeaser => '应用试用版即将推出。';

  @override
  String get appBetaIos => '试用 iPhone 和 iPad 应用';

  @override
  String get appBetaAndroid => '下载 Android 应用';

  @override
  String wordtilesOptionsSummaryDict(String language) {
    return '$language · 查字典';
  }

  @override
  String wordtilesOptionsSummaryFree(String language) {
    return '$language · 不查字典';
  }

  @override
  String wordtilesOpenPlacementJoker(String player, String words, int score) {
    return '$player 出了 $words，得 $score 分（换了空白牌）。';
  }

  @override
  String get wordtilesOptionJoker => '换空白牌';

  @override
  String get wordtilesOptionJokerExplain =>
      '规则变体：如果你有棋盘上空白牌代表的字母，可以把它放到那里，取走空白牌。然后本轮还要出牌。';

  @override
  String get wordtilesOptionRest => '扣除剩余牌分';

  @override
  String get wordtilesOptionRestExplain =>
      '规则变体：结束时，每人扣掉手里剩余牌的分数；出完所有牌的人得到这些分数。关闭时：只算摆出的单词。';

  @override
  String wordtilesOptionsSummaryJoker(String summary) {
    return '$summary · 换空白牌';
  }

  @override
  String wordtilesOptionsSummaryNoRest(String summary) {
    return '$summary · 不扣剩余牌分';
  }

  @override
  String get wordtilesHintJoker => '把相同的字母牌拖到棋盘上的空白牌上，就能取走空白牌。';

  @override
  String get wordtilesJokerStaged => '已取走空白牌。现在还要出牌，不然不算换。';

  @override
  String wordtilesMoveJoker(String move) {
    return '$move（换了空白牌）';
  }

  @override
  String wordtilesUnknownAskNet(String player) {
    return '可以取回这些牌，或者问 $player 是否仍然算数。';
  }

  @override
  String wordtilesUnknownDeclinedBefore(String player) {
    return '$player 已经拒绝了。请取回这些牌。';
  }

  @override
  String get wordtilesAllowTitle => '仍然接受？';

  @override
  String wordtilesAllowBody(String player, String words) {
    return '$player 要接受“$words”，同意吗？';
  }

  @override
  String get wordtilesAllowAccept => '接受';

  @override
  String get wordtilesAllowDecline => '拒绝';

  @override
  String wordtilesAllowDeciding(String player) {
    return '等待 $player 回应…';
  }

  @override
  String get wordtilesAllowYouDecide => '轮到你回应';

  @override
  String wordtilesAllowLine(String player, String words, int score) {
    return '$player 要接受“$words”（$score 分）。';
  }

  @override
  String wordtilesAllowDeclined(String player, String words) {
    return '$player 拒绝了“$words”。';
  }

  @override
  String wordtilesMoveAllowRequest(String words, int score) {
    return '要接受 $words（$score 分）';
  }

  @override
  String wordtilesMoveAllowAccept(String words, int score) {
    return '同意：$words 算数（$score 分）';
  }

  @override
  String wordtilesMoveAllowDecline(String words) {
    return '拒绝：$words';
  }

  @override
  String get menuGameMauMau => 'Mau-Mau';

  @override
  String get menuDescMauMau => '出能接上的牌，先出完的人赢';

  @override
  String get engineReasonMaumauEmptyHand => '所有牌都出完了';

  @override
  String get maumauSuitClubs => '梅花';

  @override
  String get maumauSuitSpades => '黑桃';

  @override
  String get maumauSuitHearts => '红心';

  @override
  String get maumauSuitDiamonds => '方块';

  @override
  String get maumauRankJack => 'J';

  @override
  String get maumauRankQueen => 'Q';

  @override
  String get maumauRankKing => 'K';

  @override
  String get maumauRankAce => 'A';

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
    return '$suit$rank';
  }

  @override
  String get maumauOptionsIntro => '要用哪些规则？';

  @override
  String get maumauOptionsNext => '下一步';

  @override
  String get maumauOptionSeven => '7：摸两张';

  @override
  String get maumauOptionSevenExplain => '出 7 后，对方要摸 2 张牌。';

  @override
  String get maumauOptionStack => '7 叠 7';

  @override
  String get maumauOptionStackExplain => '有 7 的人可以叠上去，这样对方要摸 4 张牌。';

  @override
  String get maumauOptionEight => '8：停一轮';

  @override
  String get maumauOptionEightExplain => '出 8 后，对方停一轮。';

  @override
  String get maumauOptionJackInfo => 'J：几乎总能出。出 J 的人可以指定一种花色。';

  @override
  String get maumauOptionJackOnJack => 'J 上出 J';

  @override
  String get maumauOptionJackOnJackExplain => 'J 也可以出在 J 上面。';

  @override
  String get maumauOptionAce => 'A：再出一次';

  @override
  String get maumauOptionAceExplain => '出 A 的人马上再出一次。';

  @override
  String get maumauOptionMau => '喊“Mau！”';

  @override
  String get maumauOptionMauExplain => '出倒数第二张牌时先按“Mau！”。忘了就要摸一张罚牌。';

  @override
  String maumauOpponentCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '$player：$_temp0';
  }

  @override
  String maumauYourCards(int count) {
    return '你的牌（$count）';
  }

  @override
  String maumauStock(int count) {
    return '牌堆：$count';
  }

  @override
  String maumauStockLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '摸牌堆，$_temp0';
  }

  @override
  String get maumauDiscard => '弃牌';

  @override
  String maumauWish(String suit) {
    return '指定：$suit';
  }

  @override
  String get maumauDraw => '摸一张牌';

  @override
  String maumauDrawPenalty(int count) {
    return '摸 $count 张牌';
  }

  @override
  String get maumauKeep => '留着';

  @override
  String get maumauPass => '跳过';

  @override
  String get maumauMauButton => 'Mau！';

  @override
  String get maumauContinue => '继续';

  @override
  String get maumauPickSuitTitle => '你想要哪种花色？';

  @override
  String get maumauDrewNoFit => '你摸到这张牌，不能出。';

  @override
  String maumauDrewPenalty(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '你摸了 $_temp0。新牌在你手里：';
  }

  @override
  String get maumauHintPlay => '出一张能接上的牌，或者摸一张。';

  @override
  String maumauHintWish(String suit) {
    return '指定的花色是$suit。出这种花色的牌，或者摸一张。';
  }

  @override
  String maumauHintPenalty(int count) {
    return '你要摸 $count 张牌。';
  }

  @override
  String maumauHintPenaltyStack(int count) {
    return '出一张 7，或者摸 $count 张牌。';
  }

  @override
  String get maumauHintDrawn => '摸到的牌能出。出掉或者留着。';

  @override
  String get maumauHintPass => '没有牌可摸了。你只能跳过。';

  @override
  String get maumauHintMau => '倒数第二张牌：先按“Mau！”，再出牌。';

  @override
  String maumauLastPlayed(String player, String card) {
    return '$player 出了$card。';
  }

  @override
  String maumauLastPlayedWish(String player, String card, String suit) {
    return '$player 出了$card，指定$suit。';
  }

  @override
  String maumauLastDrew(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '$player 摸了 $_temp0。';
  }

  @override
  String maumauLastDrewPenalty(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张罚牌',
    );
    return '$player 摸了 $_temp0。';
  }

  @override
  String maumauLastKept(String player) {
    return '$player 摸了一张牌并留着。';
  }

  @override
  String maumauLastPassed(String player) {
    return '$player 跳过了。';
  }

  @override
  String maumauExtraMau(String player) {
    return '$player 喊“Mau！”。';
  }

  @override
  String maumauExtraForgotMau(String player) {
    return '$player 忘了喊“Mau！”，摸一张罚牌。';
  }

  @override
  String maumauExtraPenalty(String player, int count) {
    return '$player 要摸 $count 张牌。';
  }

  @override
  String get coachNext => '下一步';

  @override
  String get coachDone => '开始吧！';

  @override
  String get coachSkip => '跳过';

  @override
  String get maumauCoachPlay => '点一张能接上的牌就能出牌。能出的牌更高，并有边框。';

  @override
  String get maumauCoachDraw => '没有能出的牌？点摸牌堆摸一张。';

  @override
  String get maumauCoachWin => '谁先出完所有的牌，谁就赢。';

  @override
  String get maumauCoachWinMau => '谁先出完所有的牌，谁就赢。出倒数第二张牌前，先按“Mau！”。';

  @override
  String maumauChainBadge(String sum, int count) {
    return '摸 $sum = $count 张牌';
  }

  @override
  String maumauExtraPenaltyStacked(String player, int count) {
    return '7 叠加了：$player 现在要摸 $count 张牌。';
  }

  @override
  String maumauExtraAgain(String player) {
    return '$player 停一轮。';
  }

  @override
  String maumauExtraAce(String player) {
    return '$player 再出一次。';
  }

  @override
  String get maumauExtraReshuffled => '弃牌已洗成新的牌堆。';

  @override
  String maumauMovePlay(String card) {
    return '出了$card';
  }

  @override
  String maumauMovePlayWish(String card, String suit) {
    return '出了$card，指定$suit';
  }

  @override
  String maumauMoveDraw(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张牌',
    );
    return '摸了 $_temp0';
  }

  @override
  String get maumauMovePass => '跳过';

  @override
  String get maumauMoveKeep => '留下摸到的牌';

  @override
  String get menuGameMaexchen => '吹牛骰子';

  @override
  String get menuDescMaexchen => '摇骰子、吹牛、抓住对方吹牛';

  @override
  String get engineReasonMaexchenNoLives => '没有命了';

  @override
  String get maexchenOptionLives => '开始时的命数';

  @override
  String get maexchenOptionDouble => '王牌加倍';

  @override
  String get maexchenOptionDoubleExplain =>
      '王牌的输赢都加倍：怀疑真的王牌，或者假王牌被识破，都要输掉 2 条命。';

  @override
  String get maexchenOptionsNext => '下一步';

  @override
  String get maexchenRoll => '摇骰子';

  @override
  String get maexchenPeek => '偷看';

  @override
  String get maexchenCover => '盖上';

  @override
  String get maexchenPickTitle => '你要报多少？';

  @override
  String maexchenAnnounce(String value) {
    return '报 $value';
  }

  @override
  String get maexchenOrder => '从小到大：31、32 … 65，然后对子 11 … 66，最大的是王牌 (21)。';

  @override
  String get maexchenBelieve => '相信';

  @override
  String get maexchenDoubt => '怀疑';

  @override
  String get maexchenGiveUp => '认输一条命';

  @override
  String maexchenAnnounced(String player, String value) {
    return '$player 报 $value';
  }

  @override
  String get maexchenNewRound => '新一轮：报什么都可以';

  @override
  String get maexchenHintRoll => '点“摇骰子”，然后偷偷看杯子下面。';

  @override
  String maexchenHintBelieved(String value) {
    return '你相信了 $value。摇骰子，再报比 $value 大的数。';
  }

  @override
  String get maexchenHintAnnounceFirst => '偷偷看一眼，然后报一个数。可以吹牛！';

  @override
  String maexchenHintAnnounceHigher(String value) {
    return '报一个比 $value 大的数。可以吹牛！';
  }

  @override
  String maexchenHintRespond(String player, String value) {
    return '$player 报了 $value。你相信吗？';
  }

  @override
  String maexchenHintRespondMaexchen(String player) {
    return '$player 报了王牌！没有更大的了：怀疑，还是认输一条命？';
  }

  @override
  String maexchenUnderCup(String value) {
    return '杯子下面：$value';
  }

  @override
  String maexchenVerdictBluff(String player) {
    return '吹牛被抓！$player 输掉一条命。';
  }

  @override
  String maexchenVerdictTrue(String player) {
    return '是真的！$player 输掉一条命。';
  }

  @override
  String maexchenVerdictTrueTwo(String player) {
    return '真的王牌！$player 输掉 2 条命。';
  }

  @override
  String maexchenVerdictBluffTwo(String player) {
    return '假王牌！$player 输掉 2 条命。';
  }

  @override
  String maexchenVerdictGaveUp(String player) {
    return '$player 认输一条命。杯子不打开。';
  }

  @override
  String maexchenLivesOf(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条命',
    );
    return '$player：$_temp0';
  }

  @override
  String maexchenRoundLabel(int round) {
    return '第 $round 轮';
  }

  @override
  String get maexchenMoveRoll => '摇骰子';

  @override
  String maexchenMoveAnnounce(String value) {
    return '报 $value';
  }

  @override
  String get maexchenMoveBelieve => '相信';

  @override
  String get maexchenMoveDoubt => '怀疑';

  @override
  String get maexchenMoveGiveUp => '认输一条命';

  @override
  String get maexchenMaexchenName => '王牌';

  @override
  String get maexchenMaexchenCall => '王牌！';

  @override
  String get maexchenAnnouncedLabel => '已报';

  @override
  String get maexchenPickFirst => '选一个数字';

  @override
  String get maexchenShakeHint => '或者摇一摇手机';

  @override
  String get shakeToRollSetting => '摇一摇掷骰子';

  @override
  String get shakeToRollExplain => '像摇骰盅一样摇手机，不用点“摇骰子”。';

  @override
  String get confirmMoveSetting => '确认走棋';

  @override
  String get confirmMoveHelper => '点“走棋”后，这一步才算数。';

  @override
  String get confirmMoveCommit => '走棋';

  @override
  String get confirmMoveBack => '重选';

  @override
  String get confirmMoveHint => '这一步对吗？点“走棋”或“重选”。';

  @override
  String get confirmMoveOn => '确认走棋：开';

  @override
  String get confirmMoveOff => '确认走棋：关';

  @override
  String get rulesButton => '规则';

  @override
  String get menuCards => '卡牌';

  @override
  String rulesTitle(String game) {
    return '游戏规则：$game';
  }

  @override
  String playerCount(int count) {
    return '$count名玩家';
  }

  @override
  String playerCountRange(int min, int max) {
    return '$min到$max名玩家';
  }

  @override
  String get rulesGoal => '目标';

  @override
  String get rulesTurn => '轮到你时怎么做';

  @override
  String get rulesSpecial => '规则';

  @override
  String get rulesHouse => '规则变体';

  @override
  String get rulesHouseInGame => '本局的规则变体';

  @override
  String get rulesHouseMenuNote => '这是建议的设置。开局前你们可以更改规则变体。';

  @override
  String get rulesNewHere => '第一次玩？看看怎么玩';

  @override
  String get rulesCoachHere => '所有规则都在这里。';

  @override
  String get rulesConnect4Goal => '把你的 4 枚棋子连成一线：横着、竖着或斜着都可以。';

  @override
  String get rulesConnect4Turn => '点一列。你的棋子会落到最下面的空位。\n然后轮到对方。\n玩家 1 先走。';

  @override
  String get rulesConnect4Special =>
      '棋盘有 7 列 6 行。\n一列满了，就不能再放棋子。\n棋盘满了，谁都没有连成 4 个，就是平局。';

  @override
  String get rulesMuehleGoal => '吃掉对方的棋子，直到对方只剩 2 枚。或者围住对方的棋子，让对方无路可走。';

  @override
  String get rulesMuehleTurn =>
      '每人有 9 枚棋子。玩家 1 先走。\n先轮流把棋子一枚一枚放到空点上。\n所有棋子都放好后，沿着线把一枚棋子走到旁边的空点。\n只剩 3 枚棋子时，可以飞：飞到任何一个空点。';

  @override
  String get rulesMuehleMill => '3 枚棋子在一条线上，就是成三。这时你吃掉对方的一枚棋子。';

  @override
  String get rulesMuehleSpecial =>
      '成三的棋子受保护。只有对方所有棋子都在成三里时，才可以吃其中一枚。\n把成三打开再合上，又算一次。\n连续 50 步没有吃子（两人加起来）：平局。';

  @override
  String get rulesTrumpfGoal => '赢得所有的牌。谁没有牌了，谁就输。';

  @override
  String get rulesTrumpfTurn =>
      '每人拿 16 张牌，背面朝上叠成一堆。每次都出最上面的那张牌。\n轮到的人从自己的牌上选一项属性，比如速度。\n数值更好的赢这一轮。通常大的好，有些属性是小的好。牌上会写明。\n赢这一轮的人把两张牌都放到自己牌堆的下面，并选下一项。\n玩家 1 先选。';

  @override
  String get rulesTrumpfSpecial =>
      '数值一样：加赛！两张牌都进奖池，刚才选的人再选一次。谁赢下一轮，谁也拿走整个奖池。\n200 轮后，牌多的人赢。牌一样多就是平局。\n两个人的牌堆都空了，也是平局。';

  @override
  String get rulesTrumpfPickLow => '剩 3 张牌或更少：自己选';

  @override
  String get rulesTrumpfPickLowText =>
      '只剩 2 或 3 张牌时，你能看到所有的牌，自己选出哪一张。选属性的人先选牌，再选属性。另一个人知道属性后，再选自己的牌。';

  @override
  String get rulesSetsGoal => '集齐成套的牌：一套有 4 张。最后套数多的人赢。';

  @override
  String get rulesSetsTurn =>
      '每人拿 8 张牌。另外 16 张背面朝上，叠成牌堆。\n向对方要一张你缺少的牌。这一套里你必须已经有一张牌。\n对方有这张牌，就要给你，你可以再要一次。\n对方没有，就是“没有”：你从牌堆摸一张牌，然后轮到对方。\n玩家 1 先要。';

  @override
  String get rulesSetsSpecial =>
      '集齐一套的 4 张牌后，马上把这一套放下。\n就算摸到了你要的那张牌，也轮到对方。\n你没有牌了，就从牌堆摸一张。\n8 套都放下后，游戏结束。4 比 4 是平局。';

  @override
  String get rulesSchiffeGoal => '在对方击沉你的舰船之前，击沉对方所有的舰船。';

  @override
  String get rulesSchiffeTurn =>
      '先由每人偷偷把舰队放在自己 10 × 10 格的海面上。玩家 1 先开始。\n然后轮流开炮：点对方海域里的一格。\n每一格只能打一次。';

  @override
  String get rulesSchiffeMiss => '水：没打中。现在轮到对方。';

  @override
  String get rulesSchiffeHit => '命中！你可以再打一炮。';

  @override
  String get rulesSchiffeSunk => '击沉：舰船的每一格都被打中了。你会知道是哪一艘舰船。';

  @override
  String get rulesSchiffeFleet => '舰队';

  @override
  String rulesSchiffeShip(int count, String ship, int length) {
    return '$count × $ship（$length 格）';
  }

  @override
  String get rulesSchiffeSpecial => '舰船是直的：横放或竖放。\n舰船之间不能相邻，斜角也不行。';

  @override
  String get rulesGoGoal => '夺取对方的军旗。对方无路可走时，你也赢。';

  @override
  String get rulesGoTurn =>
      '先由每人偷偷把 40 个棋子摆在自己的 4 行上。只有主人能看到棋子的军衔。\n玩家 1 先摆，也先走。\n轮到你时，把一个棋子向前、后、左或右走 1 格。不能斜着走。\n中间的两个湖里不能走棋子。';

  @override
  String get rulesGoFightTitle => '谁能打败谁？';

  @override
  String get rulesGoFight =>
      '走到对方的棋子上时，两个棋子交战。之后双方都能看到是哪两个棋子。\n军衔高的赢。输的棋子出局。\n军衔相同：两个都出局。';

  @override
  String get rulesGoPieces => '棋子';

  @override
  String rulesGoRank(int rank) {
    return '军衔 $rank';
  }

  @override
  String rulesGoCount(int count) {
    return '$count ×';
  }

  @override
  String get rulesGoMarshal => '最强的棋子。只会输给主动进攻的间谍。';

  @override
  String get rulesGoScout => '可以沿直线走过任意多个空格，最后还可以进攻。走超过 1 格时，双方都会看到它是侦察兵。';

  @override
  String get rulesGoMiner => '能排除炸弹：进攻炸弹时，会占据它的位置。';

  @override
  String get rulesGoSpy => '最弱的棋子。但间谍进攻元帅时，间谍赢。';

  @override
  String get rulesGoBomb => '从不移动。进攻它的棋子出局，炸弹留下。只有工兵能排除它。';

  @override
  String get rulesGoFlag => '从不移动。谁进攻它，谁就赢得游戏。';

  @override
  String get rulesGoSpecial =>
      '一个棋子在同样的两格之间来回走，最多连续 3 次。\n一个棋子走过之后，对方就知道：它不是炸弹，也不是军旗。\n连续 200 步没有交战：平局。谁都不能走时，也是平局。';

  @override
  String get rulesGoZoom => '用两指可以缩放和移动棋盘。放大镜会放大你选中的棋子；再点一下就显示整个棋盘。';

  @override
  String get rulesChessGoal => '将死对方的王：王被攻击，而且逃不掉。';

  @override
  String get rulesChessTurn =>
      '白方先走，然后轮流走棋。\n点你的一个棋子，再点一个格子。那里有对方的棋子，就吃掉它。\n只有马可以跳过其他棋子。';

  @override
  String get rulesChessPieces => '棋子怎么走';

  @override
  String get rulesChessKing => '向任何方向走 1 格。';

  @override
  String get rulesChessQueen => '直走或斜走，格数不限。';

  @override
  String get rulesChessRook => '直走，格数不限。';

  @override
  String get rulesChessBishop => '斜走，格数不限。';

  @override
  String get rulesChessKnight => '走“日”字：直走 2 格，再向旁边走 1 格。可以跳过棋子。';

  @override
  String get rulesChessPawn => '向前走 1 格，第一步也可以走 2 格。吃子时向斜前方走 1 格。';

  @override
  String get rulesChessSpecial =>
      '将军：你的王被攻击了。你必须马上救它。走完后王还被将军，这一步就不允许。\n将死：王被将军，而且救不了。将死对方的人赢。\n王车易位：王和车都还没走过，中间也都是空的。王向车走 2 格，车跳到王的旁边。王被将军时不行，王要经过被攻击的格子时也不行。\n吃过路兵：对方的兵走 2 格，停在你的兵旁边，你可以在紧接着的下一步斜着吃掉它，就像它只走了 1 格。\n兵升变：兵走到最后一行时，变成后、车、象或马。由你来选。';

  @override
  String get rulesChessDrawTitle => '平局（和棋）';

  @override
  String get rulesChessDraw =>
      '逼和：轮到的人不能走，但没有被将军。\n剩下的棋子太少，谁都不能将死对方。\n同一个局面第 3 次出现。\n双方各走 75 步，没有吃子，也没有走兵。\n提和：轮到的人可以提和。对方接受或拒绝。提和的人也可以直接走棋，这样提和就取消了。';

  @override
  String get rulesWordtilesWin => '最后分数最多的人赢。';

  @override
  String get rulesWordtilesTurn =>
      '你手里有 7 张牌。\n把 1 到 7 张牌放在同一横行或同一纵列，中间不能有空格。\n所有新组成的字都算分，和它交叉的字也算。\n然后从牌堆摸牌，直到你又有 7 张。';

  @override
  String get rulesWordtilesChallengeAfter => '否认的人之后照常出牌。';

  @override
  String get rulesWordtilesPlayers => '两到四人在一台设备上轮流玩。在房间里两人对战。';

  @override
  String get rulesWordtilesChallengeNext => '只有下一位玩家可以否认。';

  @override
  String get rulesWordtilesScoreless => '如果因为没人再得分而结束，每个人都要减去自己剩余牌的分数。';

  @override
  String get rulesWordtilesNoRestTitle => '不扣剩余牌分';

  @override
  String get rulesWordtilesNoRest => '结束时不扣分也不加分：只算摆出的单词。';

  @override
  String get rulesMaumauGoal => '争取第一个出完手里所有的牌。';

  @override
  String get rulesMaumauTurn =>
      '一共有 32 张牌。每人拿 5 张，中间翻开一张。玩家 1 先出。\n出一张花色相同或点数相同的牌放上去，比如红心接红心，9 接 9。\n没有能接上的牌，或者你不想出，就摸 1 张牌。能接上，你可以出掉或者留着。接不上，就轮到对方。\n牌堆空了，弃牌会洗成新的牌堆。';

  @override
  String get rulesMaumauJack => 'J：除了 J 以外，能接在任何牌上。你指定一种花色。接下来必须出这种花色，或者出 J。';

  @override
  String get rulesMaumauSpecial =>
      '中间的第一张牌不算特殊牌。\n9、10、Q 和 K 都是普通牌。\n谁出掉最后一张牌，谁就赢，用特殊牌也算。';

  @override
  String get rulesMaexchenGoal => '别把命都输光。最后还有命的人赢。';

  @override
  String get rulesMaexchenTurn =>
      '在杯子下面摇 2 个骰子。只有你能看到。\n报一个数。它必须比上一次报的大。你也可以吹牛！\n对方相信你，或者怀疑。\n相信的话，对方自己摇骰子，而且要报更大的数。\n怀疑的话，就打开杯子。骰子比报的小，报数的人输一条命。不然怀疑的人输一条命。';

  @override
  String get rulesMaexchenOrderTitle => '哪个点数更大？';

  @override
  String get rulesMaexchenOrder =>
      '大的骰子算在前面：3 和 1 是 31。\n从小到大：31、32、41、42、43，一直到 65。\n对子更大：11、22、33、44、55、66。\n最大的是 21：王牌！';

  @override
  String get rulesMaexchenSpecial =>
      '每一轮第一次报数，报什么都可以。\n有人报王牌时，你不能相信。你要怀疑，或者不看杯子，认输一条命。\n输了一条命的人，开始下一轮。\n摇一摇：不点“摇骰子”，也可以像摇杯子一样摇手机。';

  @override
  String rulesMaexchenLives(int count) {
    return '每人开始时有 $count 条命。';
  }

  @override
  String get shakeConsentTitle => '摇手机掷骰子？';

  @override
  String get shakeConsentBody =>
      '浏览器马上会问：Klunki 能不能感知手机的移动？我们只用它来摇骰子，数据只留在设备上。';

  @override
  String get shakeConsentYes => '好，允许摇动';

  @override
  String get shakeConsentNo => '不，只点按';

  @override
  String get wordtilesHelp => '玩法';

  @override
  String get wordtilesHelpJoker =>
      '换空白牌（规则变体）：如果你有棋盘上空白牌代表的字母，把它拖到空白牌上。空白牌回到你手里，本轮你还要出牌（可以用这张空白牌）。不出牌就不算换。之前的字和分数不变。';

  @override
  String get wordtilesHelpJokerOn => '本局已打开。';

  @override
  String get wordtilesHelpJokerOff => '本局没有打开。可以在开局前打开。';

  @override
  String get menuGameDiceSheet => '掷骰计分';

  @override
  String get menuDescDiceSheet => '五颗骰子一张表，最多四人';

  @override
  String get engineReasonDicesheetAllFilled => '所有格子都填满了';

  @override
  String get playerDefaultNameC => '小刚';

  @override
  String get playerDefaultNameD => '小丽';

  @override
  String get seatPlayerCount => '几个人玩？';

  @override
  String get seatResignWho => '谁放弃？其他人继续玩。';

  @override
  String get seatOut => '已放弃';

  @override
  String seatPoints(int points) {
    return '$points 分';
  }

  @override
  String get seatSharedFirst => '并列第一！';

  @override
  String get seatReasonOthersResigned => '其他人都放弃了';

  @override
  String get dicesheetBoxOnes => '一点';

  @override
  String get dicesheetBoxTwos => '二点';

  @override
  String get dicesheetBoxThrees => '三点';

  @override
  String get dicesheetBoxFours => '四点';

  @override
  String get dicesheetBoxFives => '五点';

  @override
  String get dicesheetBoxSixes => '六点';

  @override
  String get dicesheetBoxThreeKind => '三条';

  @override
  String get dicesheetBoxFourKind => '四条';

  @override
  String get dicesheetBoxFullHouse => '葫芦';

  @override
  String get dicesheetBoxSmallStraight => '小顺';

  @override
  String get dicesheetBoxLargeStraight => '大顺';

  @override
  String get dicesheetBoxFiveKind => '五同';

  @override
  String get dicesheetBoxChance => '机会';

  @override
  String dicesheetMoveRoll(String dice) {
    return '掷出 $dice';
  }

  @override
  String dicesheetMoveRollKeep(String dice, int count) {
    return '掷出 $dice（留 $count 颗）';
  }

  @override
  String dicesheetMoveScore(String box, int points) {
    return '$box：$points';
  }

  @override
  String dicesheetMoveScoreBonus(String box, int points, int bonus) {
    return '$box：$points（+$bonus）';
  }

  @override
  String dicesheetLastScore(String player, String box, int points) {
    return '$player：$box 记 $points 分。';
  }

  @override
  String get dicesheetHintRoll => '点“掷骰子”。';

  @override
  String get dicesheetHintKeep => '点一下要留下的骰子再掷一次。或者在表上选一格。';

  @override
  String get dicesheetHintPick => '在表上选一格。';

  @override
  String get dicesheetHintJoker => '五同作为百搭：填进一个允许的格子。';

  @override
  String dicesheetRollButton(int count) {
    return '掷骰子（还剩 $count 次）';
  }

  @override
  String get dicesheetPickBox => '在表上选一格';

  @override
  String dicesheetDie(int value) {
    return '骰子 $value';
  }

  @override
  String dicesheetDieKept(int value) {
    return '骰子 $value，已留下';
  }

  @override
  String get dicesheetKept => '留下';

  @override
  String dicesheetRound(int round, int total) {
    return '第 $round/$total 轮';
  }

  @override
  String dicesheetScoreAction(String box, int points) {
    return '在 $box 记 $points 分';
  }

  @override
  String get dicesheetBonus => '奖励';

  @override
  String dicesheetBonusRule(String bonus, int at) {
    return '满 $at 得 $bonus';
  }

  @override
  String get dicesheetExtraFives => '额外五同';

  @override
  String get dicesheetTotal => '总分';

  @override
  String get dicesheetOptionExtraFives => '额外五同（规则变体）';

  @override
  String get dicesheetOptionExtraFivesExplain =>
      '五同格已有 50 分时再掷出五同：额外加 100 分。它变成百搭，先填该点数的上半格。';

  @override
  String get rulesDicesheetGoal =>
      '用五颗骰子在你的计分表上尽量多得分。\n13 轮后所有格子都填满。得分最多的人获胜。分数相同就并列。';

  @override
  String get rulesDicesheetTurn =>
      '2 到 4 人在一台设备上轮流玩。\n掷全部五颗骰子。最多可以掷三次。\n第 2 次和第 3 次掷之前，点一下想留下的骰子。其余的重新掷。\n然后在计分表的一个空格里写下这些骰子的得分。计分表会显示每一格能得多少分。\n如果都不合适，就划掉一格：这一格得 0 分。';

  @override
  String get rulesDicesheetUpperTitle => '上半部分：一点到六点';

  @override
  String get rulesDicesheetUpper => '只算显示这一格点数的骰子，加在一起。';

  @override
  String rulesDicesheetBonus(int at, int bonus) {
    return '上半部分达到 $at 分或以上，奖励 $bonus 分。';
  }

  @override
  String get rulesDicesheetLowerTitle => '下半部分';

  @override
  String get rulesDicesheetThreeKind => '至少 3 个相同。所有骰子的点数都算。';

  @override
  String get rulesDicesheetFourKind => '至少 4 个相同。所有骰子的点数都算。';

  @override
  String rulesDicesheetFullHouse(int points) {
    return '3 个相同加 2 个相同：$points 分。';
  }

  @override
  String rulesDicesheetSmallStraight(int points) {
    return '4 个连续的点数：$points 分。';
  }

  @override
  String rulesDicesheetLargeStraight(int points) {
    return '5 个连续的点数：$points 分。';
  }

  @override
  String rulesDicesheetFiveKind(int points) {
    return '5 个相同：$points 分。';
  }

  @override
  String get rulesDicesheetChance => '总是可以填。所有骰子的点数都算。';

  @override
  String get rulesDicesheetSpecial =>
      '每一格只能填一次。\n掷出就算数。“悔棋”只收回你在计分表上写的分数，前提是还没有人再掷骰子。\n认输的人出局。其他人继续玩。\n摇一摇：不点“掷骰子”，也可以摇手机。';

  @override
  String rulesDicesheetExtraFives(int bonus) {
    return '五同格已有 50 分时再掷出五同：额外加 $bonus 分。五同格一旦填过（包括 0 分），再掷出五同就是百搭：先填该点数的上半格；若已填，可按满分填任一空的下半格；否则在一个上半格里写 0。';
  }

  @override
  String get dicesheetStartTitle => '谁先开始？';

  @override
  String get dicesheetStartFirst => '第一位玩家';

  @override
  String get dicesheetStartOrder => '自定顺序';

  @override
  String get dicesheetStartRandom => '随机';

  @override
  String get dicesheetStartFirstExplain => '名单最上面的人先开始。然后轮流进行。';

  @override
  String get dicesheetStartOrderExplain => '下一步你们把名字排成自己的顺序。';

  @override
  String get dicesheetStartRandomExplain => '由游戏抽签决定谁先开始。然后轮流进行。';

  @override
  String get seatOrderHint => '按照这里名字的顺序轮流玩。用箭头可以改变顺序。';

  @override
  String get seatMoveUp => '上移';

  @override
  String get seatMoveDown => '下移';

  @override
  String get seatRandomStartHint => '由游戏抽签决定谁先开始。';

  @override
  String seatStarts(String player) {
    return '开始：$player 先来。';
  }

  @override
  String seatStartsRandom(String player) {
    return '抽签结果：$player 先来！';
  }

  @override
  String get rulesDicesheetStart => '游戏前选择谁先开始：名单最上面的人、你们自定的顺序，或者随机。';

  @override
  String get maumauOptionMustPlay => '能出就出';

  @override
  String get maumauOptionMustPlayExplain => '只有没有能出的牌时才可以摸牌。出 7 之后，你总是可以摸那些牌。';

  @override
  String get maumauHintMustPlay => '你有能出的牌，出牌吧。';

  @override
  String get maumauHintNoFit => '没有能出的牌。从牌堆摸一张。';

  @override
  String get rulesMaumauTurnMustPlay =>
      '一共有 32 张牌。每人拿 5 张，中间翻开一张。玩家 1 先出。\n出一张花色相同或点数相同的牌放上去，比如红心接红心，9 接 9。\n没有能接上的牌，就摸 1 张牌。能接上，你可以出掉或者留着。接不上，就轮到对方。\n牌堆空了，弃牌会洗成新的牌堆。';

  @override
  String get dicesheetBeginnerOption => '新手模式';

  @override
  String get dicesheetBeginnerExplain => '现在合适的那一格会亮起来。你仍然可以选任何一格。';

  @override
  String get dicesheetTipsOption => '提示';

  @override
  String get dicesheetTipsExplain => '一个对话框会告诉你现在哪一格合适、为什么，以及该留下哪些骰子。';

  @override
  String get dicesheetTipLabel => '提示';

  @override
  String get dicesheetTipShow => '显示提示';

  @override
  String dicesheetTipBonus(String box, int points, int goal) {
    return '提示：$box – $points 分能帮你拿到奖励（$goal）。';
  }

  @override
  String dicesheetTipAllDice(String box, int points) {
    return '提示：$box – 所有骰子都算分，能得 $points 分。';
  }

  @override
  String dicesheetTipFixed(String box, int points) {
    return '提示：$box – 能得 $points 分。就选它！';
  }

  @override
  String dicesheetTipPoints(String box, int points) {
    return '提示：$box – 能得 $points 分。';
  }

  @override
  String dicesheetTipLeastLoss(String box, int points) {
    return '提示：没有好格子？$box 只得 $points 分，但损失最小。';
  }

  @override
  String dicesheetTipStrike(String box) {
    return '提示：没有好格子？划掉$box，这样损失最小。';
  }

  @override
  String dicesheetTipRicher(String box, int points) {
    return '$box 现在能得 $points 分，但留到以后更有用。';
  }

  @override
  String get dicesheetTipSaveChance => '把机会留到以后。';

  @override
  String get dicesheetTipOnce => '每一格只能用一次，机会也一样。';

  @override
  String get dicesheetTipKeep => '提示：留下这些骰子，其余的再掷一次：';

  @override
  String get dicesheetTipRerollAll => '提示：没有好的组合。全部再掷一次。';

  @override
  String get dicesheetTipStop => '好骰子！不用再掷了。';

  @override
  String get dicesheetTipsEnd => '关闭提示';

  @override
  String get dicesheetTipsEnded => '提示已关闭。你可以在选项里重新打开。';

  @override
  String dicesheetFreeBoxes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还剩 $count 格',
    );
    return '$_temp0';
  }

  @override
  String rulesDicesheetOnce(int count) {
    return '每一格只能填一次。$count 格，$count 轮。';
  }

  @override
  String get rulesDicesheetBeginner =>
      '新手模式（第一局是开着的）：现在合适的那一格会亮起来。提示（前 5 局是开着的）：一个对话框会告诉你为什么，以及该留下哪些骰子。两者都可以在选项里打开或关闭。你仍然可以选任何一格。';

  @override
  String dicesheetCoachRoll(int count) {
    return '每轮最多可以掷 $count 次。';
  }

  @override
  String get dicesheetCoachKeep => '点一下要留下的骰子。';

  @override
  String get dicesheetCoachSheet => '然后把这次的结果填进一格。数字表示能得多少分。';

  @override
  String dicesheetCoachOnce(int count) {
    return '每一格只能用一次：$count 格，$count 轮。得分最多的人获胜。';
  }

  @override
  String get dicesheetCoachReplay => '快速导览';

  @override
  String get menuGameProperty => '建筑大王';

  @override
  String get menuDescProperty => '买街道、收租金、盖房子';

  @override
  String get engineReasonPropertyLastSolvent => '其他人都破产或退出了';

  @override
  String engineReasonPropertyRoundLimit(int rounds) {
    return '$rounds 轮后，财富最多者获胜';
  }

  @override
  String propertyMoney(int amount) {
    return '$amount 金币';
  }

  @override
  String get propertyOptionsBoard => '棋盘';

  @override
  String get propertyThemeBerlin => '柏林';

  @override
  String get propertyThemeFantasie => '幻想城';

  @override
  String get propertyThemeGermanNote => '街道名称和卡片暂时是德语。';

  @override
  String get propertyOptionsLength => '游戏时长';

  @override
  String get propertyOptionsUntilEnd => '直到只剩一人';

  @override
  String propertyOptionsRounds(int rounds) {
    return '$rounds 轮';
  }

  @override
  String get propertyOptionsRoundsExplain => '设定轮数时，最后拥有最多的人获胜。';

  @override
  String get propertyOptionsVariants => '规则变体';

  @override
  String propertyFreeTitle(String square) {
    return '停在“$square”';
  }

  @override
  String get propertyFreeNone => '什么也不发生';

  @override
  String get propertyFreePot => '税款和罚款进奖池';

  @override
  String propertyFreePotSeed(String amount) {
    return '奖池，初始 $amount';
  }

  @override
  String propertyFreeBonus(String amount) {
    return '固定得 $amount';
  }

  @override
  String get propertyFreeExplain => '奖池：税款和卡牌罚款放到中间，停在该格的人全部拿走。';

  @override
  String propertyFreeBonusExplain(String square, String amount) {
    return '停在“$square”得 $amount。';
  }

  @override
  String get propertyRuleDoubleStart => '停在起点得双倍工资';

  @override
  String propertyRuleDoubleStartExplain(String amount) {
    return '正好停在起点得 $amount。';
  }

  @override
  String get propertyRuleNoRentInPause => '暂停期间不收租';

  @override
  String get propertyRuleNoRentInPauseExplain => '处于暂停中的玩家收不到租金。';

  @override
  String get propertyRuleBankruptAuction => '破产时拍卖';

  @override
  String get propertyRuleBankruptAuctionExplain => '有人欠银行破产时，其街道会被拍卖，而不是还给银行。';

  @override
  String get propertyRoll => '掷骰子';

  @override
  String propertyBuy(String amount) {
    return '以 $amount 购买';
  }

  @override
  String get propertyDecline => '不买 – 拍卖';

  @override
  String get propertyTooPoor => '钱不够买';

  @override
  String propertyFreeToBuy(String square) {
    return '$square 还没有主人。';
  }

  @override
  String propertyAuctionTitle(String square) {
    return '拍卖：$square';
  }

  @override
  String propertyAuctionHigh(String amount, String player) {
    return '最高出价：$player 出 $amount';
  }

  @override
  String get propertyAuctionNone => '还没有出价';

  @override
  String propertyAuctionTurn(String player) {
    return '轮到 $player 出价。';
  }

  @override
  String propertyBid(String amount) {
    return '出价 $amount';
  }

  @override
  String get propertyPass => '退出竞拍';

  @override
  String get propertyEndTurn => '结束回合';

  @override
  String propertyPayBail(String amount) {
    return '付 $amount 出来';
  }

  @override
  String get propertyUseCard => '使用免费卡';

  @override
  String propertyInPause(String player, String square) {
    return '$player 在“$square”里：掷出对子、付钱或用免费卡。';
  }

  @override
  String get propertyManage => '我的街道';

  @override
  String propertyManageOf(String player) {
    return '街道：$player';
  }

  @override
  String propertyDebt(String player, String amount, String cash) {
    return '$player 要付 $amount，但只有 $cash。卖掉建筑或抵押街道。';
  }

  @override
  String get propertyBankrupt => '宣布破产';

  @override
  String propertyBuild(String amount) {
    return '建造（$amount）';
  }

  @override
  String propertySell(String amount) {
    return '出售（+$amount）';
  }

  @override
  String propertyMortgage(String amount) {
    return '抵押（+$amount）';
  }

  @override
  String propertyUnmortgage(String amount) {
    return '赎回（$amount）';
  }

  @override
  String get propertyManageEmpty => '还没有街道。';

  @override
  String get propertyMortgaged => '已抵押';

  @override
  String propertyOwnerLine(String player) {
    return '属于 $player';
  }

  @override
  String get propertyOwnerNone => '仍属于银行';

  @override
  String propertyPrice(String amount) {
    return '价格：$amount';
  }

  @override
  String propertyRent(String amount) {
    return '租金：$amount';
  }

  @override
  String propertyHouseCost(String amount) {
    return '每栋建筑 $amount';
  }

  @override
  String get propertyStationRents => '租金取决于拥有的车站数';

  @override
  String propertyTax(String amount) {
    return '支付：$amount';
  }

  @override
  String propertyCardSquare(String deck) {
    return '抽一张卡：$deck';
  }

  @override
  String propertyStartSquare(String amount) {
    return '经过得 $amount。';
  }

  @override
  String get propertyPauseSquare => '暂停：掷对子、付钱或用卡出来。只是路过？什么都不发生。';

  @override
  String get propertyGoToPauseSquare => '去暂停！';

  @override
  String get propertyOut => '出局';

  @override
  String propertyStreets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条街',
    );
    return '$_temp0';
  }

  @override
  String get propertyCoachRoll => '掷骰子，让你的棋子在棋盘上前进。';

  @override
  String get propertyCoachBoard => '停在无主的街道上就可以买下。别人停在你的街道上要付你租金。点一下格子查看详情。';

  @override
  String get propertyCoachPlayers => '这里显示每个人有多少钱。钱用光就破产。';

  @override
  String get propertyCoachManage => '拥有一整组同色街道就可以在这里建造，租金会大涨。';

  @override
  String get propertyCoachReplay => '快速导览';

  @override
  String propertyEvRolled(String player, int a, int b) {
    return '$player 掷出 $a + $b';
  }

  @override
  String propertyEvSalary(String player, String amount) {
    return '$player 领取 $amount 工资';
  }

  @override
  String propertyEvCard(String text) {
    return '卡片：“$text”';
  }

  @override
  String propertyEvCollected(String player, String amount) {
    return '$player 得到 $amount';
  }

  @override
  String propertyEvPot(String player, String amount) {
    return '$player 拿走奖池：$amount';
  }

  @override
  String propertyEvPaidBank(String player, String amount) {
    return '$player 向银行支付 $amount';
  }

  @override
  String propertyEvPaidPot(String player, String amount) {
    return '$player 向奖池放入 $amount';
  }

  @override
  String propertyEvPaid(String player, String amount, String other) {
    return '$player 付给 $other $amount';
  }

  @override
  String propertyEvBought(String player, String square, String amount) {
    return '$player 以 $amount 买下 $square';
  }

  @override
  String propertyEvBid(String player, String amount) {
    return '$player 出价 $amount';
  }

  @override
  String propertyEvPassed(String player) {
    return '$player 退出竞拍';
  }

  @override
  String propertyEvUnsold(String square) {
    return '无人出价：$square 仍归银行';
  }

  @override
  String propertyEvBuilt(String player, String building, String square) {
    return '$player 在 $square 建了 $building';
  }

  @override
  String propertyEvSold(String player, String square, String amount) {
    return '$player 在 $square 出售：+$amount';
  }

  @override
  String propertyEvMortgaged(String player, String square, String amount) {
    return '$player 抵押 $square：+$amount';
  }

  @override
  String propertyEvUnmortgaged(String player, String square, String amount) {
    return '$player 赎回 $square：−$amount';
  }

  @override
  String propertyEvToPause(String player, String square) {
    return '$player 进入“$square”';
  }

  @override
  String get propertyEvThreeDoubles => '连续三次对子！';

  @override
  String propertyEvLeftPause(String player) {
    return '$player 重获自由';
  }

  @override
  String propertyEvStayInPause(String player, int tries) {
    return '没有对子：$player 继续暂停（$tries/3）';
  }

  @override
  String propertyEvBankrupt(String player) {
    return '$player 破产了';
  }

  @override
  String propertyEvResigned(String player) {
    return '$player 放弃了';
  }

  @override
  String get rulesPropertyGoal =>
      '买街道、收租金、在上面盖房子。\n最后留在游戏中的人获胜。设定轮数时，最后财富最多的人获胜。';

  @override
  String rulesPropertyTurn(String salary) {
    return '掷两个骰子，前进相应的格数。\n停在无主的街道上可以买下；不买就拍卖，出价最高者得。\n街道属于别人时，你要付租金。\n掷出对子再掷一次。\n经过起点得 $salary。';
  }

  @override
  String rulesPropertySpecial(String bail) {
    return '拥有整组同色街道时租金翻倍，并且可以建造：平均建造，每条街先 4 座小建筑，再 1 座大建筑。\n卡片会给钱、扣钱或让你在棋盘上移动。\n连续三次对子会让你进入暂停。掷出对子、付 $bail 或用免费卡可以出来。\n钱不够？半价卖掉建筑或抵押街道。只有这样还不够时才算破产。\n抵押得到一半价格；赎回要多付 10%。被抵押的街道不收租金。';
  }

  @override
  String get propertyDeedRent => '租金';

  @override
  String get propertyDeedRentGroup => '拥有整组同色';

  @override
  String get propertyDeedMortgageValue => '抵押价值';

  @override
  String propertyDeedStations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个车站',
    );
    return '$_temp0';
  }

  @override
  String get propertyDeedUtilityOne => '拥有其中一个';

  @override
  String get propertyDeedUtilityBoth => '两个都有';

  @override
  String propertyDeedDiceTimes(int factor) {
    return '骰子点数 × $factor';
  }

  @override
  String get maexchenOptionUnlimited => '无限条命';

  @override
  String get maexchenOptionUnlimitedExplain =>
      '没有人出局。每输掉一条命都记下来。你们一直玩到结束游戏为止：输掉的命最少的人赢。';

  @override
  String get maexchenEndGame => '结束游戏';

  @override
  String get maexchenEndGameTitle => '结束游戏吗？';

  @override
  String get maexchenEndGameBody => '输掉的命最少的人赢。一样多就并列。';

  @override
  String get maexchenEndGameConfirm => '结束';

  @override
  String get engineReasonMaexchenEnded => '你们结束了游戏。输掉的命最少的人赢。';

  @override
  String maexchenLostOf(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '输了 $count 条命',
    );
    return '$player：$_temp0';
  }

  @override
  String maexchenResultLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '输了 $count 条命',
    );
    return '$_temp0';
  }

  @override
  String maexchenResultLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还剩 $count 条命',
    );
    return '$_temp0';
  }

  @override
  String get maexchenResultOut => '出局';

  @override
  String get rulesMaexchenPlayers =>
      '两到四人用一台设备玩。骰盅按顺序传：你总是向下一位报数。没有命的人出局，轮到时跳过。';

  @override
  String get rulesMaexchenGoalUnlimited => '尽量少输命。你们一直玩到结束游戏为止。';

  @override
  String get rulesMaexchenEndHow => '“结束游戏”在三个点的菜单里。';

  @override
  String get rulesMaexchenEndNetwork =>
      '在两台设备上玩时，会先询问另一台设备。只有在那里点“结束”，游戏才会结束；点“继续玩”就接着玩。';

  @override
  String propertyInPausePhrase(String player, String place) {
    return '$player $place：掷出对子、付钱或用免费卡。';
  }

  @override
  String propertyEvToPausePhrase(String player, String place) {
    return '$player 进入$place';
  }

  @override
  String get propertyTrade => '交换';

  @override
  String get propertyTradeTitle => '提出交换';

  @override
  String get propertyTradeWith => '和谁交换？';

  @override
  String get propertyTradeGive => '你给出';

  @override
  String get propertyTradeGet => '你得到';

  @override
  String get propertyTradeMoney => '钱';

  @override
  String get propertyTradeMoneyReset => '归零';

  @override
  String get propertyTradeFreeCards => '免费卡';

  @override
  String propertyTradeCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张免费卡',
    );
    return '$_temp0';
  }

  @override
  String get propertyTradeNothing => '无';

  @override
  String get propertyTradeNoStreets => '没有街道';

  @override
  String get propertyTradeOffer => '发出报价';

  @override
  String propertyTradeOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本回合还可报价 $count 次',
    );
    return '$_temp0';
  }

  @override
  String get propertyTradeEmpty => '请选择要交换的东西。';

  @override
  String get propertyTradeHouses => '该色组有建筑，不能交换';

  @override
  String propertyTradeTooMany(int count) {
    return '本回合已经报价 $count 次。';
  }

  @override
  String get propertyTradeNotNow => '现在不能交换。';

  @override
  String get propertyTradeNoMoney => '钱不够。';

  @override
  String propertyTradeOfferFor(String player, String other) {
    return '$player 向 $other 提出交换';
  }

  @override
  String get propertyTradeAccept => '接受';

  @override
  String get propertyTradeDecline => '拒绝';

  @override
  String propertyEvTradeOffered(
    String player,
    String other,
    String give,
    String get,
  ) {
    return '$player 向 $other 提出交换：$give 换 $get';
  }

  @override
  String propertyEvTraded(String player) {
    return '$player 接受了交换';
  }

  @override
  String propertyEvTradeDeclined(String player) {
    return '$player 拒绝了交换';
  }

  @override
  String get propertyCoachTrade => '差一条街就能凑齐一整组颜色？在这里提出交换。';

  @override
  String rulesPropertyTrade(int count) {
    return '轮到你时，可以在掷骰前或后提出交换：街道、钱和免费卡，每回合最多报价 $count 次。\n同色组里有建筑的街道不能交换：先卖掉建筑。被抵押的街道交换后仍是抵押状态。\n设备交给对方，由对方接受或拒绝。已经回答的交换不能撤销。';
  }

  @override
  String get propertyTradeShowBoard => '查看棋盘';

  @override
  String get propertyTradeShowOffer => '回到报价';

  @override
  String get chessClockLabel => '棋钟';

  @override
  String get chessClockNone => '不计时';

  @override
  String chessClockMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String chessClockMinutesIncrement(int minutes, int seconds) {
    return '$minutes 分钟 + $seconds 秒';
  }

  @override
  String get chessClockHelper => '轮到哪一方走，哪一方的钟就在走。时间用完就输棋。';

  @override
  String chessClockSemantics(String player, String time) {
    return '$player 的棋钟：$time';
  }

  @override
  String get chessClockPause => '暂停';

  @override
  String get chessClockPausedTitle => '暂停：棋钟已停';

  @override
  String get chessClockResume => '继续';

  @override
  String chessClockPauseAsk(String player) {
    return '$player 想暂停一下。';
  }

  @override
  String chessClockResumeAsk(String player) {
    return '$player 想继续下棋。';
  }

  @override
  String chessClockWaiting(String player) {
    return '已询问，由 $player 决定。';
  }

  @override
  String chessClockRefusedHint(String player) {
    return '$player 不同意。';
  }

  @override
  String get chessMoveTimeout => '超时';

  @override
  String get chessMovePauseAsk => '请求暂停';

  @override
  String get chessMoveResumeAsk => '请求继续';

  @override
  String get chessMovePaused => '暂停';

  @override
  String get chessMoveResumed => '继续';

  @override
  String get chessMoveClockRefused => '拒绝';

  @override
  String engineReasonChessTimeout(String player) {
    return '$player 超时';
  }

  @override
  String engineReasonChessTimeoutDraw(String player) {
    return '$player 超时，但只剩一个王无法将死';
  }

  @override
  String rulesChessClockTitle(String time) {
    return '棋钟：$time';
  }

  @override
  String get rulesChessClock =>
      '每一方都有自己的思考时间。轮到哪一方走，哪一方的钟就在走，每走一步就换边；开启“确认走棋”时，点“走棋”才换。\n时间用完，对方获胜。如果对方只剩一个王，就是和棋。\n暂停会停下两边的钟；联网时要双方都同意。\n悔棋时，棋钟也会回到之前的时间。';

  @override
  String rulesChessClockIncrement(int seconds) {
    return '每走一步加 $seconds 秒。';
  }

  @override
  String maexchenSummaryLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条命',
    );
    return '$_temp0';
  }

  @override
  String maexchenEndAsk(String player) {
    return '$player 想结束游戏。';
  }

  @override
  String get maexchenEndContinue => '继续玩';

  @override
  String maexchenEndWaiting(String player) {
    return '已询问，由 $player 决定。';
  }

  @override
  String maexchenEndRefused(String player) {
    return '$player 想继续玩。';
  }

  @override
  String get maexchenMoveEndRequest => '想结束游戏';

  @override
  String roomRuleOff(String rule) {
    return '取消：$rule';
  }

  @override
  String get savesTitle => '继续游戏';

  @override
  String savesMenuCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 局未完成的游戏',
    );
    return '$_temp0';
  }

  @override
  String savesMoveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 步',
    );
    return '$_temp0';
  }

  @override
  String get savesCannotResume => '无法继续';

  @override
  String get savesCannotResumeBody => '这局游戏与当前版本的 Klunki 不匹配。你可以删除它。';

  @override
  String get savesDelete => '删除';

  @override
  String get savesDeleteTitle => '删除这局游戏？';

  @override
  String savesDeleteBody(String game) {
    return '未完成的游戏“$game”将被删除。';
  }

  @override
  String get savesEmpty => '没有未完成的游戏。';

  @override
  String get savesHint =>
      'Klunki 会为每种游戏保存最近一局未完成的游戏，直到它下完或被结束。再次开始同一种游戏时，Klunki 会问你：继续游戏还是开始新游戏？新的一局走出第一步时会替换它。';

  @override
  String get savesAskTitle => '未完成的游戏';

  @override
  String get savesAskBody => '继续游戏还是开始新游戏？新的一局走出第一步时会替换未完成的这一局。';

  @override
  String get shellResultShowBoard => '查看棋盘';

  @override
  String get shellResultBoardNote => '这就是终局。';

  @override
  String get shellResultShowResult => '查看结果';

  @override
  String wordtilesResultLastWord(
    int count,
    String player,
    String words,
    int score,
  ) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '');
    return '最后一步：$player 摆出 $words，$score 分$_temp0';
  }

  @override
  String get wordtilesResultAllPassed => '最后大家都过了本轮。';

  @override
  String get shellUndoConfirmTitle => '要悔棋吗？';

  @override
  String get shellUndoConfirmYes => '悔棋';

  @override
  String get shellUndoConfirmKeep => '不';

  @override
  String get wordtilesUndoConfirmBody => '上一步的牌会回来，新取的牌放回牌堆。';

  @override
  String get quartettDeckMotorcycles => '摩托车';

  @override
  String get quartettStatNm => '扭矩';

  @override
  String get quartettStatRangeKmBike => '续航';

  @override
  String get quartettStatValueEur => '价值';

  @override
  String get quartettUnitNm => 'Nm';

  @override
  String get quartettUnitEur => '€';

  @override
  String get quartettSetMotorcyclesA => '超级跑车';

  @override
  String get quartettSetMotorcyclesB => '街车';

  @override
  String get quartettSetMotorcyclesC => '探险车';

  @override
  String get quartettSetMotorcyclesD => '巡航车';

  @override
  String get quartettSetMotorcyclesE => '经典车';

  @override
  String get quartettSetMotorcyclesF => '越野车';

  @override
  String get quartettSetMotorcyclesG => '踏板车';

  @override
  String get quartettSetMotorcyclesH => '电动车';

  @override
  String get menuGameLudo => '飞行棋';

  @override
  String get menuDescLudo => '掷骰子、走棋、把棋子送回家：谁先让四颗棋子都到终点？';

  @override
  String get engineReasonLudoAllHome => '四颗棋子都到终点了';

  @override
  String get ludoRoll => '掷骰子';

  @override
  String ludoPawn(String player) {
    return '棋子：$player';
  }

  @override
  String get ludoHintRoll => '点一下骰子。';

  @override
  String ludoHintNeedSix(int tries) {
    return '你需要掷出 6。你有 $tries 次机会。';
  }

  @override
  String ludoHintTriesLeft(int tries) {
    String _temp0 = intl.Intl.pluralLogic(
      tries,
      locale: localeName,
      other: '还有 $tries 次机会。',
    );
    return '没有 6。$_temp0';
  }

  @override
  String get ludoHintSixAgain => '掷出 6！再掷一次。';

  @override
  String ludoHintMove(int value) {
    return '你掷出了 $value。点一颗发光的棋子。';
  }

  @override
  String get ludoHintMustCapture => '你必须把一颗棋子送回家。';

  @override
  String get ludoHintBringOut => '掷出 6 时，一颗棋子从家里出来。';

  @override
  String get ludoHintClearStart => '先要让出起点。';

  @override
  String ludoHintNoMove(String player, int value) {
    return '$player 掷出了 $value：没有可走的棋。';
  }

  @override
  String ludoHintCaptured(String player) {
    return '送回家！$player 的一颗棋子回到家里。';
  }

  @override
  String ludoMoveRoll(int value) {
    return '掷出 $value';
  }

  @override
  String ludoMoveRollNoMove(int value) {
    return '掷出 $value，没有可走的棋';
  }

  @override
  String get ludoMoveOut => '让一颗棋子出发';

  @override
  String ludoMoveStep(int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '走 $steps 格',
    );
    return '$_temp0';
  }

  @override
  String get ludoMoveHome => '让一颗棋子进入终点';

  @override
  String ludoMoveCapture(String player) {
    return '把 $player 的一颗棋子送回家';
  }

  @override
  String ludoResultHome(int count) {
    return '$count 颗到终点';
  }

  @override
  String get rulesLudoGoal => '把四颗棋子都走到终点。谁先做到谁就赢。\n其他人按到终点的棋子数排名。';

  @override
  String get rulesLudoTurn =>
      '2 到 4 人在一台设备上轮流玩。\n点一下骰子。然后点一颗发光的棋子：骰子是几，它就走几格。\n掷出 6 时，一颗棋子从家里走到你的起点。\n走到别人的棋子上，就把它送回家。\n不能走到自己的棋子上。可以跳过棋子，但在终点通道里不行。\n进终点需要正好的点数。';

  @override
  String get rulesLudoSpecial => '掷出就算数。“悔棋”只收回走棋，前提是还没有再掷骰子。\n认输的人出局。其他人继续玩。';

  @override
  String get ludoRuleTries => '掷 6 有 3 次机会';

  @override
  String get rulesLudoTries => '如果没有 6 就没有棋子能走（都在家里或在终点里走不动），你最多可以掷三次。';

  @override
  String get ludoRuleCapture => '必须吃子';

  @override
  String get rulesLudoCapture => '如果你能把一颗棋子送回家，就必须这样做。这时只有能这样做的棋子会发光。';

  @override
  String get ludoRuleStart => '让出起点';

  @override
  String get rulesLudoStart =>
      '只要家里还有棋子在等，起点上的棋子必须先走开。如果它要走到的格子上是自己的棋子，就先走那颗棋子。';

  @override
  String get ludoRuleSix => '6 = 再掷一次';

  @override
  String get rulesLudoSix => '掷出 6 后可以再掷一次。';

  @override
  String get quartettDeckSpecial => '特种车辆';

  @override
  String get quartettSetSpecialA => '消防';

  @override
  String get quartettSetSpecialB => '工地';

  @override
  String get quartettSetSpecialC => '起重机';

  @override
  String get quartettSetSpecialD => '农业';

  @override
  String get quartettSetSpecialE => '救援';

  @override
  String get quartettSetSpecialF => '机场';

  @override
  String get quartettSetSpecialG => '环卫';

  @override
  String get quartettSetSpecialH => '重型运输';

  @override
  String get quartettSpecialE1 => '救护车 Sprinter';

  @override
  String get quartettSpecialE2 => '急救医生车 Kodiaq';

  @override
  String get quartettSpecialE4 => '救生船 Hermann Marwede';
}
