// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Klunki';

  @override
  String get appSubtitle => 'collection de jeux';

  @override
  String get menuLanguage => 'Langue';

  @override
  String get languagePickerTitle => 'Choisir la langue';

  @override
  String get languageSystem => 'Système';

  @override
  String get menuChooseGame => 'Choisis un jeu';

  @override
  String get menuDebugConsole => 'Console de débogage';

  @override
  String get menuGameConnect4 => 'Quatre en ligne';

  @override
  String get menuGameMuehle => 'Jeu du moulin';

  @override
  String get menuGameQuartettTrumpf => 'Quartett (Atouts)';

  @override
  String get menuGameQuartettSets => 'Quartett (Familles)';

  @override
  String get menuGameSchiffe => 'Bataille navale';

  @override
  String get menuDescConnect4 =>
      'Quatre en ligne – horizontale, verticale ou diagonale.';

  @override
  String get menuDescMuehle =>
      'Forme des lignes de trois et capture les pions adverses.';

  @override
  String get menuDescQuartettTrumpf =>
      'Comparez les valeurs – la meilleure remporte les deux cartes.';

  @override
  String get menuDescQuartettSets =>
      'Demande des cartes et réunis des familles complètes de quatre.';

  @override
  String get menuDescSchiffe => 'Cachez vos flottes et tirez à tour de rôle.';

  @override
  String get menuSectionNetwork => 'Jouer avec d’autres appareils';

  @override
  String get menuPlayOnOneDevice => 'Un appareil';

  @override
  String get menuPlayWithOthers => 'Avec d’autres';

  @override
  String get hotSeatPassDeviceHint =>
      'Passez-vous l’appareil – ce qui est caché reste secret.';

  @override
  String get roomStartSubtitle => 'Les autres entrent avec le code de salle';

  @override
  String get roomJoinSubtitle => 'Scanne ou saisis le code';

  @override
  String get roomAdvanced => 'Avancé';

  @override
  String get roomDirectWaitingHint =>
      'Les autres touchent « Rejoindre une salle » et scannent ce code QR. Les appareils du même Wi-Fi trouvent aussi la salle sous « Salles à proximité ».';

  @override
  String get roomViaRelay => 'Ouvrir la salle via un serveur';

  @override
  String get roomViaRelayHelper =>
      'Avec un code de salle, aussi pour les joueurs dans un navigateur. Il faut un serveur (par exemple un ordinateur qui exécute « klunki relay »). Désactivé, la salle tourne sur cet appareil et les appareils du même Wi-Fi la trouvent tout seuls.';

  @override
  String get roomTypeCode => 'Saisir le code de salle';

  @override
  String shellToMove(String player) {
    return 'À $player de jouer';
  }

  @override
  String shellHasWon(String player) {
    return '$player a gagné';
  }

  @override
  String get shellYourTurn => 'À toi de jouer';

  @override
  String shellWaitingFor(String player) {
    return 'On attend $player…';
  }

  @override
  String get shellYouHaveWon => 'Tu as gagné';

  @override
  String get shellDraw => 'Match nul';

  @override
  String shellWins(String player) {
    return '$player gagne !';
  }

  @override
  String get shellYouWin => 'Tu gagnes !';

  @override
  String get shellMenu => 'Menu';

  @override
  String get shellPlayAgain => 'Rejouer';

  @override
  String get shellUndo => 'Annuler le coup';

  @override
  String get shellTakeBack => 'Reprendre';

  @override
  String get undoAllowedSetting => 'Autoriser à reprendre un coup';

  @override
  String get shellNewGame => 'Nouvelle partie';

  @override
  String get shellNewGameTitle => 'Nouvelle partie ?';

  @override
  String get shellNewGameBody => 'La partie en cours sera abandonnée.';

  @override
  String get shellCancel => 'Annuler';

  @override
  String get shellRestart => 'Recommencer';

  @override
  String get shellMoves => 'Coups';

  @override
  String get shellNoMoves => 'Aucun coup pour l’instant.';

  @override
  String shellHistoryEntry(String player, String move) {
    return '$player : $move';
  }

  @override
  String shellHandoverPass(String player) {
    return 'Passe l’appareil à $player';
  }

  @override
  String shellHandoverContinue(String player) {
    return 'Je suis $player – continuer';
  }

  @override
  String connect4Column(int column) {
    return 'Colonne $column';
  }

  @override
  String get connect4HintTapColumn => 'Touche une colonne';

  @override
  String get muehlePhasePlacing => 'Pose';

  @override
  String get muehlePhaseMoving => 'Déplacement';

  @override
  String get muehlePhaseFlying => 'Saut';

  @override
  String muehleMovePlace(int point) {
    return 'pose sur $point';
  }

  @override
  String muehleMoveRemove(int point) {
    return 'retire le pion sur $point';
  }

  @override
  String muehleMoveMove(int from, int to) {
    return 'déplace $from→$to';
  }

  @override
  String muehleMoveFly(int from, int to) {
    return 'saute $from→$to';
  }

  @override
  String muehleHintRemove(String player) {
    return 'Moulin ! Retire un pion à $player';
  }

  @override
  String get muehleHintPlace => 'Pose un pion';

  @override
  String get muehleHintTarget =>
      'Choisis une case (ou touche à nouveau le pion pour le désélectionner)';

  @override
  String get muehleHintSelectFly => 'Choisis un pion à faire sauter';

  @override
  String get muehleHintSelectMove => 'Choisis un pion à déplacer';

  @override
  String muehlePointEmpty(int point) {
    return 'Point $point, vide';
  }

  @override
  String muehlePointOwned(int point, String player) {
    return 'Point $point, $player';
  }

  @override
  String muehleCounts(int hand, int board) {
    return 'Main : $hand · Plateau : $board';
  }

  @override
  String muehleCaptured(int count) {
    return 'Pris : $count';
  }

  @override
  String get quartettNoGame => 'Pas une partie de Quartett';

  @override
  String get quartettContinue => 'Continuer';

  @override
  String get quartettHigherWins => 'le plus haut gagne';

  @override
  String get quartettLowerWins => 'le plus bas gagne';

  @override
  String get quartettCardBack => 'QUARTETT';

  @override
  String quartettCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: '$count carte',
    );
    return '$_temp0';
  }

  @override
  String quartettPlayerCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: '$count carte',
    );
    return '$player : $_temp0';
  }

  @override
  String quartettTrumpfMovePick(String stat) {
    return 'choisit $stat';
  }

  @override
  String get quartettTrumpfHintPick => 'Choisis une valeur de ta carte';

  @override
  String quartettTrumpfPot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: '$count carte',
    );
    return 'Pot : $_temp0';
  }

  @override
  String quartettTrumpfOpponentStack(String player) {
    return 'Pile adverse ($player)';
  }

  @override
  String quartettTrumpfYourCard(String player) {
    return 'Ta carte ($player)';
  }

  @override
  String get quartettTrumpfTie => 'Égalité – départage !';

  @override
  String quartettTrumpfWinsTrick(String player) {
    return '$player remporte la manche';
  }

  @override
  String get quartettTrumpfOutcomeWin => 'gagne';

  @override
  String get quartettTrumpfOutcomeLose => 'perd';

  @override
  String get quartettTrumpfOutcomeTie => 'égalité';

  @override
  String quartettTrumpfSideOutcome(String player, String outcome) {
    return '$player – $outcome';
  }

  @override
  String quartettTrumpfPicked(String player, String stat) {
    return '$player choisit $stat';
  }

  @override
  String quartettTrumpfPotAgain(int count, String player) {
    return 'Les cartes vont au pot (maintenant $count), $player choisit encore';
  }

  @override
  String quartettTrumpfHintWaiting(String player) {
    return '$player choisit …';
  }

  @override
  String get quartettTrumpfLastTrick => 'Manche précédente';

  @override
  String quartettTrumpfGraceSeconds(int seconds) {
    return 'Suite dans $seconds s';
  }

  @override
  String quartettTrumpfQueuedPick(String player, String stat) {
    return '$player a choisi : $stat';
  }

  @override
  String quartettTrumpfNextPicker(String player) {
    return '$player choisit ensuite';
  }

  @override
  String quartettTrumpfPicksAgain(String player) {
    return '$player choisit encore';
  }

  @override
  String quartettTrumpfContinuePicker(String player) {
    return 'Continuer – $player choisit';
  }

  @override
  String get quartettTrumpfYouPickNext => 'Tu choisis ensuite';

  @override
  String quartettTrumpfTricksBehind(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'encore $count manches',
      many: 'encore $count de manches',
      one: 'encore $count manche',
    );
    return '$_temp0';
  }

  @override
  String quartettTrumpfHandoverReason(String player) {
    return '$player a remporté la manche';
  }

  @override
  String quartettTrumpfChooseOwn(int count) {
    return 'Il ne te reste que $count cartes – choisis-en une.';
  }

  @override
  String quartettTrumpfChooseDefend(String player, String stat) {
    return '$player joue $stat. Choisis ta carte.';
  }

  @override
  String get quartettTrumpfMoveChoose => 'choisit une carte';

  @override
  String quartettTrumpfHintDefending(String player) {
    return '$player choisit une carte …';
  }

  @override
  String get quartettSetsHit => 'Touché';

  @override
  String get quartettSetsMiss => 'Pioche';

  @override
  String quartettSetsMoveAsk(String card, String result) {
    return 'demande $card : $result';
  }

  @override
  String quartettSetsMoveAskQuartet(String card, String result, String set) {
    return 'demande $card : $result – famille $set';
  }

  @override
  String quartettSetsHintContinue(String player) {
    return 'Touche « Continuer » et passe l’appareil à $player';
  }

  @override
  String get quartettSetsHintAsk =>
      'Touche une carte manquante pour la demander';

  @override
  String get quartettSetsNoQuartet => 'pas encore de famille';

  @override
  String quartettSetsStock(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: '$count carte',
    );
    return 'Pioche : $_temp0';
  }

  @override
  String quartettSetsScore(String nameA, String nameB, int a, int b) {
    return 'Familles $nameA $a : $b $nameB';
  }

  @override
  String quartettSetsOtherAsked(String player, String card, String result) {
    return '$player demande $card : $result';
  }

  @override
  String quartettSetsHitGives(String player, String card) {
    return 'Touché ! $player te donne $card';
  }

  @override
  String get quartettSetsMissDraw => 'Pioche – tu tires une carte';

  @override
  String get quartettSetsMissEmpty => 'Pioche – la pioche est vide';

  @override
  String get quartettSetsAskAgain => 'Tu peux redemander.';

  @override
  String quartettSetsNotHeld(String player, String card) {
    return '$player n’a pas $card.';
  }

  @override
  String quartettSetsQuartetLaid(String set) {
    return 'Famille complète ! $set posée';
  }

  @override
  String get quartettSetsDrawn => 'Tiré :';

  @override
  String quartettSetsYourCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: '$count carte',
    );
    return 'Tes cartes ($player) : $_temp0';
  }

  @override
  String quartettSetsProgress(int have, int missing) {
    return '$have/4 – manque : $missing';
  }

  @override
  String get quartettSetsAskSlot => 'demander';

  @override
  String get quartettSetsMissingSlot => 'manque';

  @override
  String get schiffeHintSetup => 'Touche la mer pour placer le navire.';

  @override
  String get schiffeHintAllSunk => 'Tous les navires sont coulés.';

  @override
  String schiffeHintWaiting(String player) {
    return 'On attend $player…';
  }

  @override
  String get schiffeHintExtraShot =>
      'Touché ! Encore – touche une case de la mer adverse.';

  @override
  String get schiffeHintFire =>
      'Touche une case inconnue de la mer adverse pour tirer.';

  @override
  String get schiffeLookWater => 'eau';

  @override
  String get schiffeLookShip => 'navire';

  @override
  String get schiffeLookMiss => 'raté';

  @override
  String get schiffeLookShipHit => 'navire touché';

  @override
  String get schiffeLookHit => 'touché';

  @override
  String get schiffeLookSunk => 'coulé';

  @override
  String get schiffeLookUnknown => 'inconnu';

  @override
  String schiffeCellLabel(String cell, String state) {
    return '$cell $state';
  }

  @override
  String get schiffeFleetComplete => 'Flotte complète';

  @override
  String schiffeShipWithLength(String ship, int length) {
    return '$ship ($length)';
  }

  @override
  String schiffeShipPlaced(String ship, int length) {
    return '$ship ($length) · placé';
  }

  @override
  String get schiffeHorizontal => 'Horizontal';

  @override
  String get schiffeVertical => 'Vertical';

  @override
  String get schiffeRandom => 'Au hasard';

  @override
  String get schiffeFleet => 'Flotte';

  @override
  String schiffeExtraShotSunk(String ship) {
    return '$ship coulé – touché ! Encore';
  }

  @override
  String get schiffeExtraShot => 'Touché ! Encore';

  @override
  String schiffeRemaining(int own, String player, int opponent) {
    return 'Ta flotte : $own · Adversaire ($player) : $opponent navires restants';
  }

  @override
  String schiffeIncoming(String player, String cell, String result) {
    return '$player a tiré en dernier sur $cell : $result';
  }

  @override
  String get schiffeTargetSection => 'Adversaire';

  @override
  String get schiffeOwnSection => 'Ta mer';

  @override
  String get schiffeMovePlace => 'place un navire';

  @override
  String schiffeMoveAutoplace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'place $count navires au hasard',
      many: 'place $count de navires au hasard',
      one: 'place $count navire au hasard',
    );
    return '$_temp0';
  }

  @override
  String schiffeMoveFire(String cell, String result) {
    return 'tire sur $cell : $result';
  }

  @override
  String get schiffeRotate => 'Tourner';

  @override
  String schiffeRotateSemantics(String orientation) {
    return 'Tourner, actuellement $orientation';
  }

  @override
  String get schiffeRemove => 'Retirer';

  @override
  String get schiffeRemoveTooltip => 'Retour au port';

  @override
  String get schiffeReset => 'Réinitialiser';

  @override
  String get schiffeDone => 'Terminé';

  @override
  String schiffeSetupCount(int placed, int total, String player) {
    return '$placed navires sur $total placés · $player place';
  }

  @override
  String schiffeHintSelected(String ship) {
    return '$ship sélectionné : glisse pour déplacer, touche encore pour tourner.';
  }

  @override
  String get schiffeHintReady =>
      'Flotte prête. Touche un navire pour le déplacer ou le tourner – ou « Terminé ».';

  @override
  String schiffeHintEarly(String player) {
    return 'Tu peux déjà placer tes navires. « Terminé » fonctionne quand $player aura fini.';
  }

  @override
  String get schiffeInvalidPlace =>
      'Ça ne rentre pas : les navires doivent être entièrement sur la mer et ne pas se toucher.';

  @override
  String get schiffeInvalidRotate =>
      'Impossible de tourner ici – pas assez de place.';

  @override
  String get schiffeSubmitFailed =>
      'Le placement n’a pas été accepté. Touche à nouveau « Terminé ».';

  @override
  String get schiffeSelected => 'sélectionné';

  @override
  String get schiffeHarbour => 'Port';

  @override
  String get schiffeHintSetupMore =>
      'Touche la mer pour le navire suivant. Touche un navire pour le déplacer ou le tourner.';

  @override
  String get schiffeCoachTap => 'Touche-le : déplacer ou tourner';

  @override
  String schiffeDoneLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'encore $count navires',
      one: 'encore 1 navire',
    );
    return '$_temp0';
  }

  @override
  String schiffePreviewSemantics(String ship, String orientation) {
    return 'Aperçu : $ship, $orientation. Touche pour le tourner.';
  }

  @override
  String schiffePreviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'encore $count de ce type',
      one: 'le dernier de ce type',
    );
    return '$_temp0';
  }

  @override
  String get schiffeInvalidTouch =>
      'Les navires ne doivent pas se toucher, même par un coin – laisse une case libre entre eux.';

  @override
  String get schiffeInvalidOffBoard => 'Ne rentre pas sur le plateau.';

  @override
  String schiffeShipSunk(String ship) {
    return '$ship coulé';
  }

  @override
  String get debugConsoleTitle => 'Console de débogage';

  @override
  String get debugUndo => 'undo';

  @override
  String get debugMenu => 'Jeu / démo';

  @override
  String debugNewGame(String game) {
    return 'Nouveau : $game';
  }

  @override
  String get debugLegalMoves => 'Coups légaux';

  @override
  String get debugAutoPlay => 'Jouer jusqu’au bout (au hasard)';

  @override
  String get debugDemo => 'Démo : tous les jeux';

  @override
  String get pairingDeviceNameHelper =>
      'C’est ainsi que l’autre joueur te voit';

  @override
  String get pairingDeviceNameHelperTable =>
      'C’est ainsi que les autres joueurs te voient';

  @override
  String get playerNameTitle => 'Comment tu t’appelles ?';

  @override
  String get playerNameLabel => 'Ton nom';

  @override
  String playerLabel(String name, String mark) {
    return '$name ($mark)';
  }

  @override
  String get playerDefaultNameA => 'Anne';

  @override
  String get playerDefaultNameB => 'Hugo';

  @override
  String get hotSeatStartTitle => 'Qui joue ?';

  @override
  String get hotSeatStartPlay => 'Jouer';

  @override
  String get hotSeatNamesTitle => 'Noms des joueurs';

  @override
  String hotSeatNameLabel(int number) {
    return 'Joueur $number';
  }

  @override
  String get hotSeatStartsHint => 'commence';

  @override
  String get hotSeatNamesHelper => 'Laisse vide pour garder le nom par défaut.';

  @override
  String get pairingChooseGame => 'Choisis un jeu';

  @override
  String get roomStart => 'Ouvrir une salle';

  @override
  String roomStartFailed(String error) {
    return 'Impossible d’ouvrir la salle : $error';
  }

  @override
  String get pairingNotAdvertised =>
      'Pas visible automatiquement – les autres scannent le code QR.';

  @override
  String get pairingNoDiscoveryHost =>
      'Pas de recherche automatique sur cet appareil – les autres scannent le code QR.';

  @override
  String roomOfPlayer(String name, String game) {
    return 'Chez $name : $game';
  }

  @override
  String pairingNoAddress(int port) {
    return 'Aucune adresse Wi-Fi trouvée. L’appareil est-il connecté au Wi-Fi ? Port : $port';
  }

  @override
  String get pairingAddresses => 'Adresses (à saisir) :';

  @override
  String get pairingProbablyWifi => 'probablement le Wi-Fi';

  @override
  String get pairingWaitingForGuest => 'En attente de l’autre joueur…';

  @override
  String tableWaitingFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il manque encore $count joueurs…',
      one: 'Il manque encore un joueur…',
    );
    return '$_temp0';
  }

  @override
  String get tableSeatFree => 'Place libre';

  @override
  String get tableSeatAway => 'hors ligne';

  @override
  String tablePaused(String players) {
    return 'Pause : il manque $players…';
  }

  @override
  String tableLetLeave(String player) {
    return 'Continuer sans $player';
  }

  @override
  String get tableLobbyTitle => 'Joueurs présents';

  @override
  String get tableAllHere => 'Tout le monde est là !';

  @override
  String get tableStartsIn => 'La partie commence dans…';

  @override
  String get seatPausedStatus => 'Pause';

  @override
  String get tableRelayTooOld =>
      'Ce serveur ne peut pas accueillir de parties à plus de deux.';

  @override
  String get pairingCancel => 'Annuler';

  @override
  String get roomNearby => 'Salles à proximité';

  @override
  String get pairingNoDiscoveryJoin =>
      'La recherche automatique n’est pas disponible sur cet appareil. Scanne le code QR ou saisis l’adresse sous « Avancé ».';

  @override
  String get pairingBrowseFailed =>
      'Impossible de chercher sur le réseau. Scanne le code QR ou saisis l’adresse sous « Avancé ».';

  @override
  String get pairingSearching => 'Recherche de salles…';

  @override
  String get pairingOtherVersion => 'autre version de Klunki';

  @override
  String get pairingManualLabel => 'IP, IP:port ou lien klunki://';

  @override
  String get pairingInvalidAddress =>
      'Adresse invalide. Exemple : 192.168.1.20 ou 192.168.1.20:4747';

  @override
  String get pairingConnect => 'Connecter';

  @override
  String pairingConnecting(String host) {
    return 'Connexion à $host…';
  }

  @override
  String get pairingTimeout => 'Délai dépassé';

  @override
  String pairingJoinFailed(String host, String error) {
    return 'Échec de la connexion à $host ($error).';
  }

  @override
  String get pairingJoinHints =>
      'Conseils : les deux appareils sont-ils sur le même Wi-Fi ? Les réseaux invités bloquent souvent les connexions entre appareils. iOS : « Réseau local » est-il autorisé pour Klunki (Réglages › Confidentialité) ?';

  @override
  String pairingStatus(String name, String peer) {
    return 'Toi : $name · Adversaire : $peer';
  }

  @override
  String netBarYou(String name) {
    return 'Toi : $name';
  }

  @override
  String netBarOpponent(String peer) {
    return 'Adversaire : $peer';
  }

  @override
  String get pairingOpponent => 'Adversaire';

  @override
  String pairingPeerLeft(String peer) {
    return '$peer a quitté la partie';
  }

  @override
  String pairingPeerLost(String peer) {
    return 'Connexion avec $peer perdue';
  }

  @override
  String pairingWaitForRejoin(String reason) {
    return '$reason. En attente de son retour…';
  }

  @override
  String get pairingReconnecting => 'Reconnexion…';

  @override
  String get pairingReconnect => 'Se reconnecter';

  @override
  String get networkVerificationFailed =>
      'Le déroulement de la partie n\'a pas pu être confirmé';

  @override
  String get pairingReconnectFailed =>
      'La reconnexion a échoué. L’autre appareil est-il encore dans la partie ?';

  @override
  String get pairingBrowserJoin =>
      'Rejoindre depuis un navigateur (saisir l’adresse ou coller le lien) :';

  @override
  String get pairingCopyLink => 'Copier le lien';

  @override
  String get pairingLinkCopied => 'Lien copié';

  @override
  String get webJoinHttpsWarning =>
      'Dans un navigateur en https, Klunki ne peut joindre que des serveurs sécurisés (wss://) – utilise l’app ou la version http locale.';

  @override
  String get webJoinAddressLabel => 'IP, IP:port, lien ws:// ou klunki://';

  @override
  String webJoinAddressHelper(int port) {
    return 'Le port est le port navigateur (WebSocket) de l’autre appareil ; $port par défaut.';
  }

  @override
  String get webJoinInvalidAddress =>
      'Adresse invalide. Exemple : 192.168.1.20, 192.168.1.20:4748 ou klunki://join?h=…';

  @override
  String get webJoinHints =>
      'Conseils : cet appareil est-il sur le même Wi-Fi que l’appareil de la salle ? Les réseaux invités bloquent souvent les connexions entre appareils. La page doit être ouverte en http://, pas en https://. L’autre appareil doit utiliser une version de Klunki compatible avec les navigateurs (elle affiche « Rejoindre depuis un navigateur »).';

  @override
  String get engineReasonConnect4FourInARow => 'Quatre alignés';

  @override
  String get engineReasonConnect4BoardFull => 'Plateau plein';

  @override
  String get engineReasonMuehleFewerThanThree =>
      'L’adversaire a moins de 3 pions';

  @override
  String get engineReasonMuehleBlocked => 'L’adversaire ne peut plus bouger';

  @override
  String engineReasonMuehleNoRemovalLimit(int moves) {
    return '$moves coups sans prise';
  }

  @override
  String get engineReasonQuartettBothStacksEmpty => 'Les deux piles sont vides';

  @override
  String get engineReasonQuartettAllCards => 'L’adversaire n’a plus de cartes';

  @override
  String engineReasonQuartettTrickLimitEqual(int a, int b) {
    return 'Limite de manches atteinte, autant de cartes ($a:$b)';
  }

  @override
  String engineReasonQuartettTrickLimitMoreCards(int a, int b) {
    return 'Limite de manches atteinte, plus de cartes ($a:$b)';
  }

  @override
  String engineReasonQuartettAllQuartetsEqual(int a, int b) {
    return 'Toutes les familles posées, $a:$b';
  }

  @override
  String engineReasonQuartettMostQuartets(int a, int b) {
    return 'Plus de familles ($a:$b)';
  }

  @override
  String get engineReasonSchiffeAllSunk => 'Tous les navires coulés';

  @override
  String get engineReasonGostrategyFlagCaptured => 'Drapeau capturé';

  @override
  String get engineReasonGostrategyNoMoves =>
      'L’adversaire n’a plus aucun coup';

  @override
  String get engineReasonGostrategyBothBlocked => 'Aucun camp ne peut jouer';

  @override
  String engineReasonGostrategyMoveLimit(int moves) {
    return '$moves coups sans combat';
  }

  @override
  String get menuGameGoStrategy => 'GoStrategy';

  @override
  String get menuDescGoStrategy =>
      'Armées cachées – trouve et prends le drapeau adverse.';

  @override
  String get goPieceMarshal => 'Maréchal';

  @override
  String get goPieceGeneral => 'Général';

  @override
  String get goPieceColonel => 'Colonel';

  @override
  String get goPieceMajor => 'Commandant';

  @override
  String get goPieceCaptain => 'Capitaine';

  @override
  String get goPieceLieutenant => 'Lieutenant';

  @override
  String get goPieceSergeant => 'Sergent';

  @override
  String get goPieceMiner => 'Démineur';

  @override
  String get goPieceScout => 'Éclaireur';

  @override
  String get goPieceSpy => 'Espion';

  @override
  String get goPieceBomb => 'Bombe';

  @override
  String get goPieceFlag => 'Drapeau';

  @override
  String goPieceRank(String piece, String rank) {
    return '$piece ($rank)';
  }

  @override
  String goSetupTitle(String player) {
    return 'Place ton armée ($player)';
  }

  @override
  String get goSetupHint =>
      'Touche deux pièces ou fais-en glisser une sur une autre case de tes quatre rangées pour les échanger. Puis « Terminé ».';

  @override
  String goSetupSelected(String piece) {
    return '$piece choisi – touche une autre case de tes quatre rangées pour échanger.';
  }

  @override
  String get goSetupShuffle => 'Mélanger';

  @override
  String get goSetupDone => 'Terminé';

  @override
  String goSetupFirst(String player) {
    return '$player se place en premier – tu peux déjà préparer.';
  }

  @override
  String goWaitingSetup(String player) {
    return 'Placement en cours : $player …';
  }

  @override
  String get goLegendTitle => 'Pièces';

  @override
  String get goLegendRules =>
      'Le rang le plus élevé gagne ; à égalité, les deux tombent. L’espion bat le maréchal s’il attaque. Seuls les démineurs désamorcent les bombes. Les éclaireurs avancent en ligne droite aussi loin qu’ils veulent. Les bombes et le drapeau ne bougent pas.';

  @override
  String get goHintSelect => 'Touche une de tes pièces, puis une case marquée.';

  @override
  String goHintSelected(String piece) {
    return '$piece – touche une case marquée.';
  }

  @override
  String goHintNoTargets(String piece) {
    return '$piece ne peut pas bouger pour l’instant.';
  }

  @override
  String goHintWaiting(String player) {
    return 'On attend $player …';
  }

  @override
  String goMoveLimit(String moves) {
    return 'Encore $moves coups sans combat et c’est match nul.';
  }

  @override
  String get goArmyOwn => 'Ton armée';

  @override
  String goArmyEnemy(String player) {
    return 'Adversaire – $player';
  }

  @override
  String goArmyLeft(String left, String total) {
    return '$left sur $total restantes';
  }

  @override
  String goFightBy(String player) {
    return 'Attaque par $player';
  }

  @override
  String goFightBeats(String winner, String loser) {
    return '$winner bat $loser';
  }

  @override
  String get goFightBoth => 'Les deux tombent';

  @override
  String goFightDefused(String piece) {
    return '$piece désamorce la bombe';
  }

  @override
  String goFightBomb(String piece) {
    return '$piece saute sur une bombe';
  }

  @override
  String get goFightFlag => 'Drapeau pris !';

  @override
  String get goMoveSetup => 'place son armée';

  @override
  String goMoveStep(String from, String to) {
    return 'joue $from–$to';
  }

  @override
  String goMoveAttack(String from, String to, String result) {
    return 'attaque ($from–$to) – $result';
  }

  @override
  String goCellLabel(String cell, String content) {
    return '$cell – $content';
  }

  @override
  String get goCellFree => 'libre';

  @override
  String get goCellLake => 'lac';

  @override
  String goCellHidden(String player) {
    return 'pièce cachée ($player)';
  }

  @override
  String goCellPiece(String piece, String player) {
    return '$piece ($player)';
  }

  @override
  String goCellMoved(String content) {
    return '$content, déplacée';
  }

  @override
  String gameNotInApp(String game) {
    return '$game n’est pas encore disponible dans l’application.';
  }

  @override
  String get engineSetA => 'Supersportives';

  @override
  String get engineSetB => 'Hypersportives';

  @override
  String get engineSetC => 'Classiques';

  @override
  String get engineSetD => 'Muscle cars';

  @override
  String get engineSetE => 'Légendes du rallye';

  @override
  String get engineSetF => 'Grand tourisme';

  @override
  String get engineSetG => 'Électriques';

  @override
  String get engineSetH => 'Petites bombes';

  @override
  String get engineStatPs => 'Puis­sance';

  @override
  String get engineStatKmh => 'Vitesse max.';

  @override
  String get engineStatCcm => 'Cylin­drée';

  @override
  String get engineStatKg => 'Poids';

  @override
  String get engineStatSec0to100 => '0–100 km/h';

  @override
  String get engineUnitPs => 'ch';

  @override
  String get engineUnitKmh => 'km/h';

  @override
  String get engineUnitCcm => 'cm³';

  @override
  String get engineUnitKg => 'kg';

  @override
  String get engineUnitSec => 's';

  @override
  String get engineShip5 => 'Cuirassé';

  @override
  String get engineShip4 => 'Croiseur';

  @override
  String get engineShip3 => 'Contre-torpilleur';

  @override
  String get engineShip2 => 'Sous-marin';

  @override
  String get engineShipOther => 'Navire';

  @override
  String get roomStartIntro =>
      'Les autres touchent « Rejoindre une salle » et saisissent le code de salle.';

  @override
  String get relayRoomCode => 'Code de salle';

  @override
  String get relayWaitingHint =>
      'Les autres touchent « Rejoindre une salle » et scannent le code QR ou saisissent le code de salle. Ou ils ouvrent le lien.';

  @override
  String relayInfo(String address) {
    return 'Serveur : $address';
  }

  @override
  String get roomCodeHelper =>
      '5 caractères – l’autre appareil affiche le code avec sa salle.';

  @override
  String get relayCodeInvalid =>
      'Code de salle invalide : 5 lettres ou chiffres (sans 0, O, 1, I, L).';

  @override
  String get roomJoin => 'Rejoindre une salle';

  @override
  String relayJoining(String code) {
    return 'Connexion à la salle $code…';
  }

  @override
  String get relayAddressLabel => 'Serveur';

  @override
  String get relayAddressHelper =>
      'Adresse du serveur, p. ex. 192.168.1.20:4749 (sur le Wi-Fi) ou wss://spiele.example (sur Internet)';

  @override
  String get relayAddressInvalid =>
      'Adresse de serveur invalide. Exemple : 192.168.1.20:4749';

  @override
  String relayErrorUnknownCode(String code) {
    return 'Aucune salle avec le code $code. Le code est-il juste, et la salle est-elle encore ouverte ?';
  }

  @override
  String relayErrorRoomFull(String code) {
    return 'La salle $code est déjà pleine : deux joueurs y jouent.';
  }

  @override
  String relayErrorHostAway(String code) {
    return 'L’appareil qui a ouvert la salle $code est injoignable pour le moment. Réessaie dans un instant.';
  }

  @override
  String get relayErrorRoomClosed =>
      'La salle a été fermée : la personne qui l’a ouverte est partie. La partie est terminée.';

  @override
  String get relayErrorExpired =>
      'La salle a expiré (10 minutes sans activité).';

  @override
  String relayErrorUnreachable(String address) {
    return 'Aucun serveur joignable à $address.';
  }

  @override
  String get relayErrorLost => 'La connexion au serveur a été perdue.';

  @override
  String get relayStartHint =>
      'Les salles avec code ont besoin d’un serveur. Lance-le sur un ordinateur du Wi-Fi et ouvre Klunki depuis son adresse :';

  @override
  String relayRoomLost(String reason) {
    return '$reason Ouvre une nouvelle salle.';
  }

  @override
  String relayFromLink(String address) {
    return 'Serveur du lien : $address';
  }

  @override
  String get relayLinkSaveDefault => 'Enregistrer par défaut';

  @override
  String get relayLinkUseSaved => 'Utiliser le serveur enregistré';

  @override
  String get relayLinkForeign =>
      'Attention : ce lien mène à un autre serveur, pas à celui de cette page. Ne rejoins que si tu fais confiance à l’expéditeur : un serveur étranger voit tous les coups.';

  @override
  String get pairingSeatTaken =>
      'Place occupée : quelqu’un joue déjà cette partie. Seul le joueur qui l’a rejointe en premier peut revenir.';

  @override
  String get qrScanButton => 'Scanner le QR code';

  @override
  String get qrScanHint =>
      'Pointe la caméra vers le code QR de l’autre appareil.';

  @override
  String get qrScanNotKlunki =>
      'Ce n’est pas un code Klunki. Scanne le code QR que l’autre appareil affiche avec sa salle.';

  @override
  String get qrScanTorchOn => 'Allumer la lumière';

  @override
  String get qrScanTorchOff => 'Éteindre la lumière';

  @override
  String get qrScanPermissionDenied =>
      'Klunki n\'a pas le droit d\'utiliser la caméra.';

  @override
  String get qrScanPermissionHint =>
      'Tu peux autoriser l\'accès à la caméra pour Klunki dans les réglages de l\'appareil.';

  @override
  String get qrScanUnavailable => 'La caméra n\'est pas disponible.';

  @override
  String get qrScanTypeInstead => 'Saisir le code';

  @override
  String get relayChange => 'modifier';

  @override
  String get relayNotSet => 'Aucun serveur configuré – saisis une adresse';

  @override
  String relayUseDefault(String address) {
    return 'Par défaut : $address';
  }

  @override
  String get relaySave => 'Appliquer';

  @override
  String get relayClubCodeLabel => 'Code du club';

  @override
  String get relayClubCodeHelper =>
      'Enregistré seulement pour ce serveur. Le code du club n’est jamais mis dans les liens ni les QR codes des salles.';

  @override
  String get relayErrorClubMissing =>
      'Ce serveur demande un code du club. Demande à la personne qui gère le serveur.';

  @override
  String get relayErrorClubWrong =>
      'Ce serveur ne connaît pas ce code du club. Demande à la personne qui gère le serveur.';

  @override
  String get serverKindLan =>
      'Serveur sur le Wi-Fi (un ordinateur qui exécute « klunki relay »)';

  @override
  String get serverKindInternet => 'Serveur sur Internet';

  @override
  String get serverHelpLink => 'Comment ça marche ?';

  @override
  String get serverClubCodeRemove => 'Supprimer le code du club';

  @override
  String get serverClubCodeRetry => 'Essayer avec le code';

  @override
  String get helpTitle => 'Jouer ensemble, mode d’emploi';

  @override
  String get helpSectionRoomsTitle => 'Jouer avec d’autres';

  @override
  String get helpSectionRoomsBody =>
      'Une personne touche « Ouvrir une salle » et choisit un jeu. Klunki affiche alors un code de salle et un QR code.\n\nL’autre personne touche « Rejoindre une salle » et scanne le QR code ou saisit le code de salle. Et c’est parti.';

  @override
  String get helpSectionWifiTitle => 'Sur le même Wi-Fi';

  @override
  String get helpSectionWifiBody =>
      'L’un de vous a l’app ? Alors pas besoin de serveur sur le Wi-Fi : l’app est elle-même le serveur, aussi pour les joueurs dans un navigateur (QR code).\n\nLes appareils du même Wi-Fi se trouvent tout seuls.';

  @override
  String get helpSectionServerTitle => 'Quand faut-il un serveur ?';

  @override
  String get helpSectionServerBody =>
      'Seulement si tout le monde joue dans un navigateur ou si vous n’êtes pas sur le même Wi-Fi. Le serveur transmet les coups entre vos appareils.\n\nKlunki reconnaît à l’adresse de quel serveur il s’agit : « Serveur sur le Wi-Fi » ou « Serveur sur Internet ».';

  @override
  String get helpSectionOwnServerTitle => 'Votre propre serveur sur le Wi-Fi';

  @override
  String get helpSectionOwnServerBody =>
      'Vous pouvez aussi faire tourner votre propre serveur sur un ordinateur du Wi-Fi. Un programme prêt à l’emploi pour Mac, Windows et Linux est en préparation. Vous saisissez ensuite son adresse dans Klunki sous « Avancé » avec « modifier ».';

  @override
  String get helpSectionComingTitle => 'Bientôt plus simple (en préparation)';

  @override
  String get helpSectionComingBody =>
      'Ces façons d’avoir un serveur sont en préparation :\n• Serveur sur Internet pour un cercle d’amis (avec Cloudflare, gratuit)\n• Programme prêt à télécharger pour Mac, Windows et Linux\n• Docker pour NAS ou Raspberry Pi\n\nLes serveurs sur Internet sont le plus souvent protégés par un code du club.';

  @override
  String get helpSectionClubTitle => 'C’est quoi, un code du club ?';

  @override
  String get helpSectionClubBody =>
      'Un code du club, c’est comme une clé pour un serveur : seuls ceux qui le connaissent peuvent y ouvrir ou rejoindre des salles. Tu le reçois de la personne qui gère le serveur.\n\nKlunki ne le demande que si un serveur en a besoin, et le garde pour ce serveur.';

  @override
  String get helpSectionDataTitle => 'Que deviennent mes données ?';

  @override
  String get helpSectionDataBody =>
      'Le serveur ne fait que transmettre les coups et n’en garde rien durablement. Si vous jouez directement sur le même Wi-Fi, rien ne passe par un serveur extérieur.\n\nLe code du club reste sur ton appareil et n’est jamais mis dans les liens ni les QR codes des salles. Avec « modifier » à côté du serveur, tu peux le voir, le changer ou le supprimer.';

  @override
  String get joinDirectTitle => 'Se connecter directement à un appareil';

  @override
  String get joinDirectHelper =>
      'Pour un appareil sur lequel la salle tourne directement (appli ou terminal) : saisis son adresse (IP).';

  @override
  String get shellResign => 'Abandonner';

  @override
  String get shellResignTitle => 'Vraiment abandonner ?';

  @override
  String shellResignBody(String player) {
    return 'La partie se termine pour vous deux – $player gagne.';
  }

  @override
  String get shellLeaveTitle => 'Quitter la partie ?';

  @override
  String get shellLeaveBody =>
      'La connexion sera coupée et la partie se termine pour vous deux.';

  @override
  String get shellLeave => 'Quitter';

  @override
  String get shellPauseOrAbortBody =>
      'En pause, Klunki garde la partie : tu peux la reprendre plus tard dans « Continuer ». Si tu arrêtes, la partie est finie et effacée.';

  @override
  String get shellPauseGame => 'Mettre en pause';

  @override
  String get shellAbortGame => 'Arrêter la partie';

  @override
  String get shellBackToGame => 'Retour à la partie';

  @override
  String get shellResignWho =>
      'Qui abandonne ? La partie se termine maintenant et l’autre camp gagne.';

  @override
  String shellResignPlayer(String player) {
    return '$player abandonne';
  }

  @override
  String engineReasonCommonResigned(String player) {
    return '$player a abandonné';
  }

  @override
  String get engineReasonCommonYouResigned => 'Tu as abandonné';

  @override
  String get quartettDeckCars => 'Voitures';

  @override
  String get quartettDeckTrains => 'Trains';

  @override
  String get quartettDeckRockets => 'Fusées';

  @override
  String get quartettDeckPlanes => 'Avions';

  @override
  String get quartettSetTrainsA => 'ICE';

  @override
  String get quartettSetTrainsB => 'Shinkansen';

  @override
  String get quartettSetTrainsC => 'TGV';

  @override
  String get quartettSetTrainsD => 'Les rapides d\'Europe';

  @override
  String get quartettSetTrainsE => 'Asie & Amérique';

  @override
  String get quartettSetTrainsF => 'Locomotives électriques';

  @override
  String get quartettSetTrainsG => 'Légendes de la vapeur';

  @override
  String get quartettSetTrainsH => 'Géants du fret';

  @override
  String get quartettSetRocketsA => 'Fusées lunaires';

  @override
  String get quartettSetRocketsB => 'Réutilisables';

  @override
  String get quartettSetRocketsC => 'Europe';

  @override
  String get quartettSetRocketsD => 'Classiques américains';

  @override
  String get quartettSetRocketsE => 'Russie';

  @override
  String get quartettSetRocketsF => 'Chine';

  @override
  String get quartettSetRocketsG => 'Japon & Inde';

  @override
  String get quartettSetRocketsH => 'Petits lanceurs';

  @override
  String get quartettSetPlanesA => 'Gros-porteurs';

  @override
  String get quartettSetPlanesB => 'Moyen-courriers';

  @override
  String get quartettSetPlanesC => 'Supersoniques';

  @override
  String get quartettSetPlanesD => 'Classiques à hélice';

  @override
  String get quartettSetPlanesE => 'Géants du cargo';

  @override
  String get quartettSetPlanesF => 'Affaires & loisirs';

  @override
  String get quartettSetPlanesG => 'Pionniers';

  @override
  String get quartettSetPlanesH => 'Records insolites';

  @override
  String get quartettStatKw => 'Puis­sance';

  @override
  String get quartettStatLengthM => 'Lon­gueur';

  @override
  String get quartettStatMassT => 'Poids';

  @override
  String get quartettStatTractiveKn => 'Effort de trac­tion';

  @override
  String get quartettStatHeightM => 'Hauteur';

  @override
  String get quartettStatThrustKn => 'Pous­sée au décol­lage';

  @override
  String get quartettStatLeoT => 'Charge utile (LEO)';

  @override
  String get quartettStatLaunchMassT => 'Masse au lance­ment';

  @override
  String get quartettStatFlights => 'Lance­ments';

  @override
  String get quartettStatRangeKm => 'Auto­nomie';

  @override
  String get quartettStatWingspanM => 'Enver­gure';

  @override
  String get quartettStatMtowT => 'Masse max. au décol­lage';

  @override
  String get quartettDeckPickerTitle => 'Choisir un jeu de cartes';

  @override
  String get quartettDeckLabel => 'Jeu de cartes';

  @override
  String quartettDeckSets(int sets) {
    return '$sets familles de 4 cartes';
  }

  @override
  String get quartettDeckPlay => 'Jouer';

  @override
  String get quartettGalleryOpen => 'Voir les cartes';

  @override
  String get quartettGalleryTitle => 'Cartes du Quartett';

  @override
  String quartettGalleryCardOf(int index, int total) {
    return 'Carte $index sur $total';
  }

  @override
  String get quartettGalleryPrevious => 'Carte précédente';

  @override
  String get quartettGalleryNext => 'Carte suivante';

  @override
  String get quartettGalleryTopMenu => 'Top 5 par valeur';

  @override
  String quartettGalleryTopTitle(String stat) {
    return 'Top 5 : $stat';
  }

  @override
  String quartettCardSemantics(String id, String name, String set) {
    return 'Carte $id : $name, famille $set';
  }

  @override
  String get quartettStatBuilt => 'Cons­truits';

  @override
  String get quartettStatSuccessPct => 'Taux de réussite';

  @override
  String get quartettUnitBuilt => 'ex.';

  @override
  String get quartettDeckAnimals => 'Animaux';

  @override
  String get quartettStatLifeYears => 'Espérance de vie';

  @override
  String get quartettStatGestationD => 'Gesta­tion / incu­bation';

  @override
  String get quartettUnitYears => 'ans';

  @override
  String get quartettUnitDays => 'jours';

  @override
  String get quartettSetAnimalsA => 'Grands félins';

  @override
  String get quartettSetAnimalsB => 'Ours';

  @override
  String get quartettSetAnimalsC => 'Grands singes';

  @override
  String get quartettSetAnimalsD => 'Savane';

  @override
  String get quartettSetAnimalsE => 'Baleines et dauphins';

  @override
  String get quartettSetAnimalsF => 'Requins';

  @override
  String get quartettSetAnimalsG => 'Oiseaux';

  @override
  String get quartettSetAnimalsH => 'Reptiles';

  @override
  String get quartettAnimalA1 => 'Guépard';

  @override
  String get quartettAnimalA2 => 'Lion';

  @override
  String get quartettAnimalA3 => 'Tigre';

  @override
  String get quartettAnimalA4 => 'Léopard';

  @override
  String get quartettAnimalB1 => 'Ours polaire';

  @override
  String get quartettAnimalB2 => 'Ours brun';

  @override
  String get quartettAnimalB3 => 'Panda géant';

  @override
  String get quartettAnimalB4 => 'Ours malais';

  @override
  String get quartettAnimalC1 => 'Gorille';

  @override
  String get quartettAnimalC2 => 'Orang-outan';

  @override
  String get quartettAnimalC3 => 'Chimpanzé';

  @override
  String get quartettAnimalC4 => 'Gibbon à mains blanches';

  @override
  String get quartettAnimalD1 => 'Éléphant d\'Afrique';

  @override
  String get quartettAnimalD2 => 'Girafe';

  @override
  String get quartettAnimalD3 => 'Hippo­potame';

  @override
  String get quartettAnimalD4 => 'Rhino­céros blanc';

  @override
  String get quartettAnimalE1 => 'Baleine bleue';

  @override
  String get quartettAnimalE2 => 'Baleine boréale';

  @override
  String get quartettAnimalE3 => 'Orque';

  @override
  String get quartettAnimalE4 => 'Grand dauphin';

  @override
  String get quartettAnimalF1 => 'Grand requin blanc';

  @override
  String get quartettAnimalF2 => 'Requin-tigre';

  @override
  String get quartettAnimalF3 => 'Requin bleu';

  @override
  String get quartettAnimalF4 => 'Requin mako';

  @override
  String get quartettAnimalG1 => 'Autruche';

  @override
  String get quartettAnimalG2 => 'Faucon pèlerin';

  @override
  String get quartettAnimalG3 => 'Manchot empereur';

  @override
  String get quartettAnimalG4 => 'Albatros hurleur';

  @override
  String get quartettAnimalH1 => 'Crocodile marin';

  @override
  String get quartettAnimalH2 => 'Dragon de Komodo';

  @override
  String get quartettAnimalH3 => 'Tortue géante d\'Aldabra';

  @override
  String get quartettAnimalH4 => 'Mamba noir';

  @override
  String quartettPhotoCredit(String author, String license) {
    return 'Photo : $author, $license';
  }

  @override
  String get quartettPhotoCreditTitle => 'Crédit photo';

  @override
  String get quartettPhotoCreditTooltip => 'Afficher le crédit photo';

  @override
  String get quartettPhotoModified => 'Réduite pour l’application.';

  @override
  String get quartettPhotoShareAlike =>
      'La version réduite est sous la même licence.';

  @override
  String get quartettPhotoLicense => 'Licence';

  @override
  String get quartettPhotoSource => 'Source';

  @override
  String get quartettPhotoClose => 'Fermer';

  @override
  String get quartettWikipediaRead => 'Lire sur Wikipédia';

  @override
  String get quartettImageCreditsTitle => 'Crédits photos';

  @override
  String get quartettImageCreditsIntro =>
      'Les photos proviennent de Wikimedia Commons et sont sous licences libres. Elles sont incluses dans l’application ; seuls les liens nécessitent Internet.';

  @override
  String get quartettLegalTitle => 'Informations juridiques';

  @override
  String get quartettLegalTrademarks =>
      'Les noms de fabricants et de produits sur les cartes servent seulement à les désigner. Ils peuvent être des marques de leurs propriétaires. Klunki n’a aucun lien avec ces fabricants et n’est pas soutenu par eux.';

  @override
  String get quartettLegalPhotos =>
      'Les photos des cartes proviennent de Wikimedia Commons et sont sous licences libres. Les auteurs figurent dans les crédits photos.';

  @override
  String get quartettLegalDrawings =>
      'Les petits dessins à côté du nom et au dos des cartes ont été faits par Klunki. Ce ne sont pas des logos de fabricants.';

  @override
  String get quartettLinkFailed => 'Le lien n’a pas pu être ouvert.';

  @override
  String relayLoopbackHint(String host, String example, String mdnsExample) {
    return 'Remarque : les autres appareils ne peuvent pas joindre « $host ». Ouvre la page via l’adresse Wi-Fi de cet ordinateur (p. ex. $example) ou son nom .local (p. ex. $mdnsExample) pour que le lien et le code QR fonctionnent sur les autres appareils.';
  }

  @override
  String relayLoopbackShort(String host) {
    return '« $host » ne fonctionne que sur cet appareil – les autres appareils ont besoin de l’adresse Wi-Fi ou du nom .local de cet ordinateur.';
  }

  @override
  String get loopbackHowTitle => 'Comment trouver l’adresse ?';

  @override
  String get loopbackHowMacSettings =>
      'Réglages Système › Wi-Fi › Détails… › Adresse IP. Ou dans le Terminal :';

  @override
  String get loopbackHowMacMdns =>
      'Le nom .local se trouve dans Réglages Système › Général › Partage (« Nom d’hôte local »).';

  @override
  String get loopbackHowWindowsSettings =>
      'Paramètres › Réseau et Internet › Wi-Fi › propriétés (adresse IPv4). Ou dans l’invite de commandes (cmd), « Adresse IPv4 » de la carte Wi-Fi :';

  @override
  String get loopbackHowWindowsMdns =>
      'Sous Windows 10/11, le nom .local est <nom de l’ordinateur>.local.';

  @override
  String get loopbackHowLinuxTerminal => 'Dans un terminal :';

  @override
  String get loopbackHowLinuxSettings =>
      'Ou Paramètres › Réseau › Wi-Fi › détails. Le nom .local est <nom d’hôte>.local si Avahi est actif.';

  @override
  String loopbackHowRelay(String command) {
    return 'Astuce : la console de « $command » affiche ces adresses au démarrage.';
  }

  @override
  String get loopbackHowCopy => 'Copier la commande';

  @override
  String get loopbackHowCopied => 'Commande copiée';

  @override
  String get goSetupInvalid =>
      'Seules tes quatre rangées du bas acceptent des pièces.';

  @override
  String get versionMismatchBoth =>
      'Les versions du jeu ne correspondent pas – mets à jour les deux applis (navigateur : recharge la page).';

  @override
  String get versionMismatchUpdateOther =>
      'Les versions du jeu ne correspondent pas : l’autre appareil a une version plus ancienne. Mets à jour l’appli sur cet appareil (navigateur : recharge la page).';

  @override
  String get versionMismatchUpdateThis =>
      'Les versions du jeu ne correspondent pas : cet appareil a une version plus ancienne. Mets à jour cette appli (navigateur : recharge la page).';

  @override
  String versionMismatchGuestRefused(String reason) {
    return 'Un appareil a voulu rejoindre la partie mais a été refusé : $reason';
  }

  @override
  String menuVersion(String version) {
    return 'Version $version';
  }

  @override
  String aboutBuildDetails(String build, String protocol, String games) {
    return 'Numéro de build $build · protocole $protocol · données de jeu $games';
  }

  @override
  String versionMismatchVersions(
    String nameA,
    String versionA,
    String nameB,
    String versionB,
  ) {
    return '$nameA a $versionA, $nameB a $versionB.';
  }

  @override
  String versionMismatchVersionsDevices(String versionA, String versionB) {
    return 'Cet appareil a $versionA, l\'autre appareil a $versionB.';
  }

  @override
  String get aboutTitle => 'À propos de Klunki';

  @override
  String get aboutPrivacy => 'Confidentialité';

  @override
  String get aboutImpressum => 'Mentions légales (Impressum)';

  @override
  String get aboutSupport => 'Assistance';

  @override
  String get aboutLicense =>
      'Klunki est un logiciel libre sous licence GNU AGPL 3.0.';

  @override
  String get aboutSourceCode => 'Code source';

  @override
  String get aboutLicenses => 'Licences open source';

  @override
  String get aboutOpenInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get aboutPrivacyOffline =>
      'Cette version est enregistrée dans l’app pour être lue sans internet (en anglais). La page web fait foi :';

  @override
  String get menuGameChess => 'Échecs';

  @override
  String get menuDescChess =>
      'Le classique : mets le roi adverse échec et mat.';

  @override
  String get chessWhite => 'Blancs';

  @override
  String get chessBlack => 'Noirs';

  @override
  String get chessColorLabel => 'Ta couleur';

  @override
  String get chessColorRandom => 'Au hasard';

  @override
  String get chessColorHelper =>
      'Les Blancs commencent. « Au hasard » laisse le sort décider.';

  @override
  String get chessYouPlayWhite => 'Tu joues les Blancs.';

  @override
  String get chessYouPlayBlack => 'Tu joues les Noirs.';

  @override
  String get chessCheck => 'Échec !';

  @override
  String get chessHintSelect => 'Touche une pièce pour la déplacer.';

  @override
  String get chessHintTarget => 'Touche une case en surbrillance.';

  @override
  String get chessPromotionTitle => 'Promouvoir le pion en …';

  @override
  String get chessFlipBoard => 'Tourner l’échiquier';

  @override
  String get chessAutoFlip => 'Tourner l’échiquier vers le camp au trait';

  @override
  String chessSquareEmpty(String square) {
    return '$square : vide';
  }

  @override
  String chessSquarePiece(String square, String piece, String side) {
    return '$square : $piece ($side)';
  }

  @override
  String get chessPieceKing => 'Roi';

  @override
  String get chessPieceQueen => 'Dame';

  @override
  String get chessPieceRook => 'Tour';

  @override
  String get chessPieceBishop => 'Fou';

  @override
  String get chessPieceKnight => 'Cavalier';

  @override
  String get chessPiecePawn => 'Pion';

  @override
  String get chessOfferDraw => 'Proposer la nulle';

  @override
  String get chessOfferDrawTitle => 'Proposer la nulle ?';

  @override
  String chessOfferDrawBody(String player) {
    return '$player peut accepter ou refuser. Si elle est acceptée, la partie est nulle.';
  }

  @override
  String get chessOfferDrawConfirm => 'Proposer';

  @override
  String get chessDrawOfferTitle => 'Proposition de nulle';

  @override
  String chessDrawOfferBody(String player) {
    return '$player propose la nulle. Si tu acceptes, la partie est nulle.';
  }

  @override
  String get chessDrawAccept => 'Accepter';

  @override
  String get chessDrawDecline => 'Refuser';

  @override
  String chessHintDrawOffered(String player) {
    return 'Nulle proposée – $player décide.';
  }

  @override
  String chessHintDrawDeclined(String player) {
    return '$player refuse la nulle.';
  }

  @override
  String get chessMoveDrawOffer => 'Nulle proposée';

  @override
  String get chessMoveDrawDecline => 'Nulle refusée';

  @override
  String get chessMoveDrawAccept => 'Nulle acceptée';

  @override
  String get engineReasonChessDrawAgreed => 'Nulle par accord mutuel';

  @override
  String get engineReasonChessCheckmate => 'Échec et mat';

  @override
  String get engineReasonChessStalemate => 'Pat';

  @override
  String get engineReasonChessInsufficientMaterial =>
      'Matériel insuffisant pour mater';

  @override
  String engineReasonChessSeventyFiveMoves(int moves) {
    return '$moves coups sans prise ni coup de pion';
  }

  @override
  String engineReasonChessThreefoldRepetition(int times) {
    return 'Même position $times fois';
  }

  @override
  String get menuGameWordTiles => 'As des mots';

  @override
  String get menuDescWordTiles => 'Former des mots avec des lettres';

  @override
  String menuPreviewGame(String game) {
    return 'Aperçu : $game';
  }

  @override
  String get wordtilesPlay => 'Jouer';

  @override
  String get wordtilesRecall => 'Reprendre toutes les tuiles';

  @override
  String get wordtilesShuffle => 'Mélanger les tuiles';

  @override
  String get wordtilesExchange => 'Échanger';

  @override
  String wordtilesExchangeConfirm(int count) {
    return 'Échanger $count';
  }

  @override
  String get wordtilesPass => 'Passer';

  @override
  String get wordtilesZoomIn => 'Agrandir';

  @override
  String get wordtilesZoomOut => 'Plateau entier';

  @override
  String wordtilesBag(int count) {
    return 'Sac : $count tuiles';
  }

  @override
  String wordtilesScore(String player, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$player : $_temp0';
  }

  @override
  String get wordtilesHintPlace =>
      'Glisse des tuiles sur le plateau, ou touche une tuile puis une case.';

  @override
  String get wordtilesHintFirst =>
      'Le premier mot doit passer par l’étoile au centre.';

  @override
  String wordtilesHintZoom(String hint) {
    return '$hint Avec deux doigts, tu zoomes.';
  }

  @override
  String get wordtilesHintSelected => 'Touche une case libre.';

  @override
  String get wordtilesHintExchange =>
      'Choisis les tuiles à remettre dans le sac.';

  @override
  String get wordtilesHintAnswer => 'Accepte le mot ou conteste-le.';

  @override
  String wordtilesExchangeNotNow(int count) {
    return 'Échange possible seulement s’il reste au moins $count tuiles dans le sac.';
  }

  @override
  String wordtilesPreview(String words, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$words : $_temp0';
  }

  @override
  String wordtilesPreviewBingo(String words, int score, int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$words : $_temp0 (dont $bonus de bonus pour toutes les tuiles)';
  }

  @override
  String get wordtilesErrorLine =>
      'Les tuiles doivent être sur une seule ligne ou colonne.';

  @override
  String get wordtilesErrorGap => 'Il reste une case vide entre les tuiles.';

  @override
  String get wordtilesErrorShort =>
      'Le premier mot doit avoir au moins deux lettres.';

  @override
  String get wordtilesErrorConnect =>
      'Les tuiles doivent toucher un mot du plateau.';

  @override
  String get wordtilesErrorUnknownWord =>
      'Un mot n’est pas dans le dictionnaire.';

  @override
  String get wordtilesErrorAnswerFirst =>
      'Accepte ou conteste d’abord le dernier mot.';

  @override
  String get wordtilesErrorOther => 'Tu ne peux pas poser les tuiles ainsi.';

  @override
  String wordtilesOpenPlacement(String player, String words, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$player a posé $words pour $_temp0.';
  }

  @override
  String get wordtilesAccept => 'Accepter';

  @override
  String get wordtilesChallenge => 'Contester';

  @override
  String get wordtilesChallengeTitle => 'Contester le mot ?';

  @override
  String wordtilesChallengeBodyFree(String player) {
    return 'Sans dictionnaire, ta contestation l’emporte : $player reprend ses tuiles et ne marque aucun point. Ensuite, c’est à toi.';
  }

  @override
  String get wordtilesChallengeBodyDict =>
      'Le dictionnaire tranche. Si le mot y figure, tu perds ton tour.';

  @override
  String wordtilesEndPending(String player) {
    return '$player a posé toutes ses tuiles. Si tu acceptes, la partie est finie.';
  }

  @override
  String wordtilesMovePlace(String words, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$words pour $_temp0';
  }

  @override
  String wordtilesMoveExchange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuiles échangées',
      many: '$count de tuiles échangées',
      one: '$count tuile échangée',
    );
    return '$_temp0';
  }

  @override
  String get wordtilesMovePass => 'a passé';

  @override
  String wordtilesMoveChallengeWithdrawn(String words) {
    return 'contesté : $words repris';
  }

  @override
  String get wordtilesMoveChallengeFailed =>
      'contesté, mais les mots sont valables';

  @override
  String get wordtilesMoveAccept => 'accepté';

  @override
  String get wordtilesBlankTitle => 'Quelle lettre pour le joker ?';

  @override
  String get wordtilesPremiumDoubleLetter => '2L';

  @override
  String get wordtilesPremiumTripleLetter => '3L';

  @override
  String get wordtilesPremiumDoubleWord => '2M';

  @override
  String get wordtilesPremiumTripleWord => '3M';

  @override
  String get wordtilesOptionTiles => 'Lettres';

  @override
  String get wordtilesOptionRtl =>
      'Les mots horizontaux se lisent de droite à gauche.';

  @override
  String get wordtilesOptionDictionary => 'Vérifier dans le dictionnaire';

  @override
  String get wordtilesOptionDictionaryOn =>
      'Chaque mot posé est vérifié. S’il n’y est pas : le reprendre ou l’accepter quand même – c’est la personne qui joue ensuite qui décide.';

  @override
  String get wordtilesOptionDictionaryOff =>
      'Sans dictionnaire, vous jugez vous-mêmes : un mot peut être contesté.';

  @override
  String get wordtilesOptionsNext => 'Suivant';

  @override
  String get wordtilesDictLoading => 'Chargement du dictionnaire…';

  @override
  String get wordtilesDictLoadFailed =>
      'Impossible de charger le dictionnaire.';

  @override
  String get wordtilesUnknownTitle => 'Pas dans le dictionnaire';

  @override
  String wordtilesUnknownBody(String words, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '« $words » ne sont pas dans le dictionnaire.',
      one: '« $words » n’est pas dans le dictionnaire.',
    );
    return '$_temp0';
  }

  @override
  String get wordtilesUnknownWithdraw => 'Reprendre';

  @override
  String get wordtilesUnknownAllow => 'Accepter quand même';

  @override
  String wordtilesMovePlaceAllowed(String words, int score, String allowed) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$words pour $_temp0 (accepté : $allowed)';
  }

  @override
  String get wordtilesBench => 'Banc d’essai';

  @override
  String get wordtilesBenchClear => 'Remettre toutes les lettres du banc';

  @override
  String get wordtilesBenchHint =>
      'Glisse des lettres ici pour essayer des mots.';

  @override
  String get wordtilesCoachBench1 =>
      'Le banc d’essai est ton brouillon : glisse des lettres ici et essaie des mots.';

  @override
  String get wordtilesCoachBench2 =>
      'Il compte seulement les points des lettres. Il ne vérifie pas si c’est un vrai mot.';

  @override
  String get wordtilesCoachBench3 =>
      'Ce bouton remet toutes les lettres en place. Personne d’autre ne voit ton banc.';

  @override
  String wordtilesCoachStep(int step, int count) {
    return '$step sur $count';
  }

  @override
  String get wordtilesCoachNext => 'Suivant';

  @override
  String get wordtilesCoachDone => 'Compris';

  @override
  String get wordtilesCoachSkip => 'Ignorer';

  @override
  String get wordtilesPassTitle => 'Passer ?';

  @override
  String wordtilesPassBody(int count, int limit) {
    return 'Ton tour se termine sans points. Tours sans points d’affilée : $count sur $limit. À $limit, la partie se termine.';
  }

  @override
  String get wordtilesBlankScore => 'Le joker vaut 0 point.';

  @override
  String get wordtilesHelpGoal =>
      'Posez des mots comme dans des mots croisés. Chaque lettre a des points (le petit chiffre). Le premier mot passe par l’étoile au milieu, chaque mot suivant s’y raccroche.';

  @override
  String get wordtilesHelpPremium => 'Cases bonus';

  @override
  String get wordtilesHelpDoubleLetter => 'Lettre compte double';

  @override
  String get wordtilesHelpTripleLetter => 'Lettre compte triple';

  @override
  String get wordtilesHelpDoubleWord => 'Mot entier compte double';

  @override
  String get wordtilesHelpTripleWord => 'Mot entier compte triple';

  @override
  String get wordtilesHelpPremiumOnce =>
      'Les cases bonus ne comptent qu’au tour où une lettre y est posée.';

  @override
  String wordtilesHelpBingo(int count, int bonus) {
    return 'Les $count lettres posées en un seul tour : $bonus points en plus.';
  }

  @override
  String get wordtilesHelpBlank =>
      'Le joker (lettre blanche) devient la lettre de ton choix mais vaut 0 point. Il affiche un petit 0.';

  @override
  String wordtilesHelpSwap(int count) {
    return 'Échanger : remettre des lettres dans le sac et en piocher de nouvelles. Possible seulement tant qu’il reste au moins $count lettres dans le sac ; cela prend le tour.';
  }

  @override
  String wordtilesHelpPass(int limit) {
    return 'Passer : tu sautes un tour. Après $limit tours d’affilée sans points, la partie se termine.';
  }

  @override
  String get wordtilesHelpDictionary =>
      'Avec « Vérifier dans le dictionnaire », chaque mot est vérifié à la pose. S’il manque, reprenez les lettres ou demandez avec « Accepter quand même » : la personne qui joue ensuite décide. Les mots acceptés figurent dans l’historique.';

  @override
  String get wordtilesHelpChallenge =>
      'Sans dictionnaire, le dernier mot peut être contesté : les lettres sont reprises et ne rapportent rien.';

  @override
  String get wordtilesHelpBench =>
      'Sur le banc d’essai, tu essaies des mots. Il n’affiche que les points des lettres, pas si c’est un mot.';

  @override
  String get wordtilesHelpZoom =>
      'Avec deux doigts, tu zoomes sur le plateau et tu le déplaces. Fais glisser une tuile que tu viens de poser pour la déplacer ; un toucher la reprend.';

  @override
  String get wordtilesHelpEnd =>
      'La partie se termine quand le sac est vide et que quelqu’un a posé toutes ses lettres. Les points des lettres restantes sont retirés ; qui a fini les reçoit en plus.';

  @override
  String get wordtilesHelpEndNoRest =>
      'La partie se termine quand le sac est vide et que quelqu’un a posé toutes ses lettres. Les lettres restantes ne comptent pas.';

  @override
  String wordtilesResultRack(String points) {
    return 'Lettres restantes : $points';
  }

  @override
  String wordtilesResultBestWord(String word, String player, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return 'Meilleur mot : $word ($player, $_temp0)';
  }

  @override
  String wordtilesResultAllowed(String words) {
    return 'Acceptés quand même : $words';
  }

  @override
  String engineReasonWordtilesPlayedOut(int a, int b) {
    return 'Toutes les tuiles posées, score final $a : $b';
  }

  @override
  String engineReasonWordtilesScoreless(int turns, int a, int b) {
    return '$turns tours sans points, score final $a : $b';
  }

  @override
  String get engineReasonWordtilesPlayedOutSeats => 'Toutes les tuiles posées';

  @override
  String engineReasonWordtilesScorelessSeats(int turns) {
    return '$turns tours sans points';
  }

  @override
  String get webBetaBadge => 'Bêta';

  @override
  String get aboutWebBeta =>
      'Version web bêta – les parties sur plusieurs appareils se jouent dans l\'app.';

  @override
  String get networkUnavailableWeb =>
      'Pas encore disponible dans le navigateur – avec l\'app, vous pouvez jouer sur plusieurs appareils.';

  @override
  String get appBetaTeaser => 'Bêta de l\'app en préparation.';

  @override
  String get appBetaIos => 'Essayer l\'app pour iPhone et iPad';

  @override
  String get appBetaAndroid => 'Obtenir l\'app Android';

  @override
  String wordtilesOptionsSummaryDict(String language) {
    return '$language · avec dictionnaire';
  }

  @override
  String wordtilesOptionsSummaryFree(String language) {
    return '$language · sans dictionnaire';
  }

  @override
  String wordtilesOpenPlacementJoker(String player, String words, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$player a posé $words pour $_temp0 (joker échangé).';
  }

  @override
  String get wordtilesOptionJoker => 'Échanger le joker';

  @override
  String get wordtilesOptionJokerExplain =>
      'Variante de règle : si tu as la lettre que remplace un joker sur le plateau, tu peux la poser à sa place et prendre le joker. Ensuite, tu poses encore des lettres dans le même tour.';

  @override
  String get wordtilesOptionRest => 'Déduire les lettres restantes';

  @override
  String get wordtilesOptionRestExplain =>
      'Variante : à la fin, chacun perd les points des lettres qui lui restent ; qui a posé toutes ses lettres les reçoit en plus. Désactivé : seuls les mots posés comptent.';

  @override
  String wordtilesOptionsSummaryJoker(String summary) {
    return '$summary · échange du joker';
  }

  @override
  String wordtilesOptionsSummaryNoRest(String summary) {
    return '$summary · sans déduction des restes';
  }

  @override
  String get wordtilesHintJoker =>
      'Glisse la bonne lettre sur un joker du plateau pour prendre le joker.';

  @override
  String get wordtilesJokerStaged =>
      'Joker pris. Pose maintenant des lettres, sinon l’échange ne compte pas.';

  @override
  String wordtilesMoveJoker(String move) {
    return '$move (joker échangé)';
  }

  @override
  String wordtilesUnknownAskNet(String player) {
    return 'Tu peux reprendre les lettres ou demander à $player si le mot compte quand même.';
  }

  @override
  String wordtilesUnknownDeclinedBefore(String player) {
    return '$player a déjà refusé. Reprends les lettres.';
  }

  @override
  String get wordtilesAllowTitle => 'Accepter quand même ?';

  @override
  String wordtilesAllowBody(String player, String words) {
    return '$player voudrait faire accepter « $words » – d’accord ?';
  }

  @override
  String get wordtilesAllowAccept => 'Accepter';

  @override
  String get wordtilesAllowDecline => 'Refuser';

  @override
  String wordtilesAllowDeciding(String player) {
    return '$player décide…';
  }

  @override
  String get wordtilesAllowYouDecide => 'À toi de décider';

  @override
  String wordtilesAllowLine(String player, String words, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$player voudrait faire accepter « $words » ($_temp0).';
  }

  @override
  String wordtilesAllowDeclined(String player, String words) {
    return '$player refuse « $words ».';
  }

  @override
  String wordtilesMoveAllowRequest(String words, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return 'demande d’accepter $words ($_temp0)';
  }

  @override
  String wordtilesMoveAllowAccept(String words, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return 'd’accord : $words compte ($_temp0)';
  }

  @override
  String wordtilesMoveAllowDecline(String words) {
    return 'refusé : $words';
  }

  @override
  String get menuGameMauMau => 'Mau-Mau';

  @override
  String get menuDescMauMau =>
      'Poser des cartes qui vont jusqu’à ne plus en avoir';

  @override
  String get engineReasonMaumauEmptyHand => 'Toutes les cartes posées';

  @override
  String get maumauSuitClubs => 'trèfle';

  @override
  String get maumauSuitSpades => 'pique';

  @override
  String get maumauSuitHearts => 'cœur';

  @override
  String get maumauSuitDiamonds => 'carreau';

  @override
  String get maumauRankJack => 'valet';

  @override
  String get maumauRankQueen => 'dame';

  @override
  String get maumauRankKing => 'roi';

  @override
  String get maumauRankAce => 'as';

  @override
  String get maumauRankLetterJack => 'V';

  @override
  String get maumauRankLetterQueen => 'D';

  @override
  String get maumauRankLetterKing => 'R';

  @override
  String get maumauRankLetterAce => 'A';

  @override
  String maumauCardName(String suit, String rank) {
    return '$rank de $suit';
  }

  @override
  String get maumauOptionsIntro => 'Avec quelles règles voulez-vous jouer ?';

  @override
  String get maumauOptionsNext => 'Suivant';

  @override
  String get maumauOptionSeven => '7 : piocher deux';

  @override
  String get maumauOptionSevenExplain => 'Après un 7, l’autre pioche 2 cartes.';

  @override
  String get maumauOptionStack => '7 sur 7';

  @override
  String get maumauOptionStackExplain =>
      'Qui a un 7 le pose dessus. L’autre pioche alors 4 cartes.';

  @override
  String get maumauOptionEight => '8 : passer son tour';

  @override
  String get maumauOptionEightExplain => 'Après un 8, l’autre passe son tour.';

  @override
  String get maumauOptionJackInfo =>
      'Valet : va presque partout. Qui le pose choisit une couleur.';

  @override
  String get maumauOptionJackOnJack => 'Valet sur valet';

  @override
  String get maumauOptionJackOnJackExplain =>
      'Un valet peut aussi aller sur un valet.';

  @override
  String get maumauOptionAce => 'As : rejouer';

  @override
  String get maumauOptionAceExplain => 'Qui pose un as rejoue tout de suite.';

  @override
  String get maumauOptionMau => 'Dire « Mau ! »';

  @override
  String get maumauOptionMauExplain =>
      'À l’avant-dernière carte, appuie d’abord sur « Mau ! ». En cas d’oubli, on pioche une carte de pénalité.';

  @override
  String maumauOpponentCards(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: '$count carte',
    );
    return '$player : $_temp0';
  }

  @override
  String maumauYourCards(int count) {
    return 'Tes cartes ($count)';
  }

  @override
  String maumauStock(int count) {
    return 'Pioche : $count';
  }

  @override
  String maumauStockLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: '$count carte',
    );
    return 'Pioche, $_temp0';
  }

  @override
  String get maumauDiscard => 'Défausse';

  @override
  String maumauWish(String suit) {
    return 'Couleur : $suit';
  }

  @override
  String get maumauDraw => 'Piocher';

  @override
  String maumauDrawPenalty(int count) {
    return 'Piocher $count cartes';
  }

  @override
  String get maumauKeep => 'Garder';

  @override
  String get maumauPass => 'Passer';

  @override
  String get maumauMauButton => 'Mau !';

  @override
  String get maumauContinue => 'Continuer';

  @override
  String get maumauPickSuitTitle => 'Quelle couleur veux-tu ?';

  @override
  String get maumauDrewNoFit => 'Carte piochée : elle ne va pas.';

  @override
  String maumauDrewPenalty(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: '$count carte',
    );
    return 'Tu as pioché $_temp0. Nouveau dans ta main :';
  }

  @override
  String get maumauHintPlay => 'Pose une carte qui va, ou pioche.';

  @override
  String maumauHintWish(String suit) {
    return 'Couleur demandée : $suit. Pose une telle carte ou pioche.';
  }

  @override
  String maumauHintPenalty(int count) {
    return 'Tu dois piocher $count cartes.';
  }

  @override
  String maumauHintPenaltyStack(int count) {
    return 'Pose un 7 ou pioche $count cartes.';
  }

  @override
  String get maumauHintDrawn => 'La carte piochée va. Pose-la ou garde-la.';

  @override
  String get maumauHintPass => 'Plus rien à piocher. Tu dois passer.';

  @override
  String get maumauHintMau =>
      'Avant-dernière carte : appuie d’abord sur « Mau ! », puis pose.';

  @override
  String maumauLastPlayed(String player, String card) {
    return '$player a posé $card.';
  }

  @override
  String maumauLastPlayedWish(String player, String card, String suit) {
    return '$player a posé $card et demande $suit.';
  }

  @override
  String maumauLastDrew(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: 'une carte',
    );
    return '$player a pioché $_temp0.';
  }

  @override
  String maumauLastDrewPenalty(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes de pénalité',
      many: '$count de cartes de pénalité',
      one: 'une carte de pénalité',
    );
    return '$player a pioché $_temp0.';
  }

  @override
  String maumauLastKept(String player) {
    return '$player a pioché une carte et l’a gardée.';
  }

  @override
  String maumauLastPassed(String player) {
    return '$player a passé son tour.';
  }

  @override
  String maumauExtraMau(String player) {
    return '$player dit « Mau ! ».';
  }

  @override
  String maumauExtraForgotMau(String player) {
    return '$player a oublié « Mau ! » et pioche une carte de pénalité.';
  }

  @override
  String maumauExtraPenalty(String player, int count) {
    return 'À $player de piocher $count cartes.';
  }

  @override
  String get coachNext => 'Suivant';

  @override
  String get coachDone => 'C’est parti !';

  @override
  String get coachSkip => 'Ignorer';

  @override
  String get maumauCoachPlay =>
      'Touche une carte qui va pour la poser. Les cartes qui vont sont plus hautes et encadrées.';

  @override
  String get maumauCoachDraw =>
      'Aucune ne va ? Touche la pioche pour piocher une carte.';

  @override
  String get maumauCoachWin => 'Qui n’a plus de cartes en premier gagne.';

  @override
  String get maumauCoachWinMau =>
      'Qui n’a plus de cartes en premier gagne. Avant l’avant-dernière carte, appuie sur « Mau ! ».';

  @override
  String maumauChainBadge(String sum, int count) {
    return 'Piocher $sum = $count cartes';
  }

  @override
  String maumauExtraPenaltyStacked(String player, int count) {
    return 'Les 7 s’additionnent : à $player de piocher $count cartes.';
  }

  @override
  String maumauExtraAgain(String player) {
    return '$player passe son tour.';
  }

  @override
  String maumauExtraAce(String player) {
    return '$player rejoue tout de suite.';
  }

  @override
  String get maumauExtraReshuffled =>
      'La défausse a été mélangée en une nouvelle pioche.';

  @override
  String maumauMovePlay(String card) {
    return 'pose $card';
  }

  @override
  String maumauMovePlayWish(String card, String suit) {
    return 'pose $card, demande $suit';
  }

  @override
  String maumauMoveDraw(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      many: '$count de cartes',
      one: 'une carte',
    );
    return 'pioche $_temp0';
  }

  @override
  String get maumauMovePass => 'passe';

  @override
  String get maumauMoveKeep => 'garde la carte piochée';

  @override
  String get menuGameMaexchen => 'Mia';

  @override
  String get menuDescMaexchen => 'Lancer les dés, bluffer, démasquer';

  @override
  String get engineReasonMaexchenNoLives => 'Plus aucune vie';

  @override
  String get maexchenOptionLives => 'Vies au départ';

  @override
  String get maexchenOptionDouble => 'Mia double';

  @override
  String get maexchenOptionDoubleExplain =>
      'Tout ce qui touche au Mia compte double : douter d’un vrai Mia ou être pris avec un faux coûte 2 vies.';

  @override
  String get maexchenOptionsNext => 'Suivant';

  @override
  String get maexchenRoll => 'Lancer';

  @override
  String get maexchenPeek => 'Regarder';

  @override
  String get maexchenCover => 'Couvrir';

  @override
  String get maexchenPickTitle => 'Qu’annonces-tu ?';

  @override
  String maexchenAnnounce(String value) {
    return 'Annoncer $value';
  }

  @override
  String get maexchenOrder =>
      'Du plus petit au plus grand : 31, 32 … 65, puis les doubles 11 … 66, puis Mia (21).';

  @override
  String get maexchenBelieve => 'Croire';

  @override
  String get maexchenDoubt => 'Douter';

  @override
  String get maexchenGiveUp => 'Céder une vie';

  @override
  String maexchenAnnounced(String player, String value) {
    return '$player annonce $value';
  }

  @override
  String get maexchenNewRound => 'Nouvelle manche : toute valeur est permise';

  @override
  String get maexchenHintRoll =>
      'Touche Lancer, puis regarde sous le gobelet en cachette.';

  @override
  String maexchenHintBelieved(String value) {
    return 'Tu crois au $value. Lance et annonce plus que $value.';
  }

  @override
  String get maexchenHintAnnounceFirst =>
      'Regarde en cachette et annonce une valeur. Bluffer est permis !';

  @override
  String maexchenHintAnnounceHigher(String value) {
    return 'Annonce plus que $value. Bluffer est permis !';
  }

  @override
  String maexchenHintRespond(String player, String value) {
    return '$player annonce $value. Tu y crois ?';
  }

  @override
  String maexchenHintRespondMaexchen(String player) {
    return '$player annonce Mia ! Rien ne bat ça : douter ou céder une vie ?';
  }

  @override
  String maexchenUnderCup(String value) {
    return 'Sous le gobelet : $value';
  }

  @override
  String maexchenVerdictBluff(String player) {
    return 'Bluff ! $player perd une vie.';
  }

  @override
  String maexchenVerdictTrue(String player) {
    return 'C’était vrai ! $player perd une vie.';
  }

  @override
  String maexchenVerdictTrueTwo(String player) {
    return 'Un vrai Mia ! $player perd 2 vies.';
  }

  @override
  String maexchenVerdictBluffTwo(String player) {
    return 'Un faux Mia ! $player perd 2 vies.';
  }

  @override
  String maexchenVerdictGaveUp(String player) {
    return '$player cède une vie. Le gobelet reste fermé.';
  }

  @override
  String maexchenLivesOf(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vies',
      one: '1 vie',
    );
    return '$player : $_temp0';
  }

  @override
  String maexchenRoundLabel(int round) {
    return 'Manche $round';
  }

  @override
  String get maexchenMoveRoll => 'lance les dés';

  @override
  String maexchenMoveAnnounce(String value) {
    return 'annonce $value';
  }

  @override
  String get maexchenMoveBelieve => 'y croit';

  @override
  String get maexchenMoveDoubt => 'doute';

  @override
  String get maexchenMoveGiveUp => 'cède une vie';

  @override
  String get maexchenMaexchenName => 'Mia';

  @override
  String get maexchenMaexchenCall => 'Mia !';

  @override
  String get maexchenAnnouncedLabel => 'Annoncé';

  @override
  String get maexchenPickFirst => 'Choisis un nombre';

  @override
  String get maexchenShakeHint => 'ou secoue le téléphone';

  @override
  String get shakeToRollSetting => 'Secouer pour lancer';

  @override
  String get shakeToRollExplain =>
      'Secoue le téléphone comme un gobelet à dés au lieu de toucher Lancer.';

  @override
  String get confirmMoveSetting => 'Confirmer le coup';

  @override
  String get confirmMoveHelper => 'Un coup ne compte qu’après « Jouer ».';

  @override
  String get confirmMoveCommit => 'Jouer';

  @override
  String get confirmMoveBack => 'Autre coup';

  @override
  String get confirmMoveHint =>
      'C’est le bon coup ? Touche « Jouer » ou « Autre coup ».';

  @override
  String get confirmMoveOn => 'Confirmer le coup : activé.';

  @override
  String get confirmMoveOff => 'Confirmer le coup : désactivé.';

  @override
  String get rulesButton => 'Règles';

  @override
  String get menuCards => 'Cartes';

  @override
  String rulesTitle(String game) {
    return 'Règles : $game';
  }

  @override
  String playerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count joueurs',
      one: '1 joueur',
    );
    return '$_temp0';
  }

  @override
  String playerCountRange(int min, int max) {
    return 'De $min à $max joueurs';
  }

  @override
  String get rulesGoal => 'But du jeu';

  @override
  String get rulesTurn => 'Comment se joue un tour';

  @override
  String get rulesSpecial => 'Règles';

  @override
  String get rulesHouse => 'Variantes de règles';

  @override
  String get rulesHouseInGame => 'Variantes de règles dans cette partie';

  @override
  String get rulesHouseMenuNote =>
      'Voici ce qui est proposé. Avant la partie, vous pouvez changer les variantes de règles.';

  @override
  String get rulesNewHere => 'Première fois ? Voici comment jouer';

  @override
  String get rulesCoachHere => 'Tu trouves toutes les règles ici.';

  @override
  String get rulesConnect4Goal =>
      'Aligne 4 de tes jetons : à l’horizontale, à la verticale ou en diagonale.';

  @override
  String get rulesConnect4Turn =>
      'Touche une colonne. Ton jeton tombe sur la case libre la plus basse.\nEnsuite, c’est à l’autre.\nJoueur 1 commence.';

  @override
  String get rulesConnect4Special =>
      'Le plateau a 7 colonnes et 6 rangées.\nUne colonne pleine ne prend plus de jeton.\nSi le plateau est plein et que personne n’a aligné 4 jetons, c’est match nul.';

  @override
  String get rulesMuehleGoal =>
      'Prends des pions à l’autre jusqu’à ce qu’il ne lui en reste que 2. Ou bloque ses pions pour qu’ils ne puissent plus bouger.';

  @override
  String get rulesMuehleTurn =>
      'Chacun a 9 pions. Joueur 1 commence.\nD’abord, vous posez à tour de rôle un pion sur un point libre.\nQuand tous les pions sont posés, tu fais glisser un pion le long d’une ligne vers le point libre voisin.\nS’il ne te reste que 3 pions, tu peux sauter : sur n’importe quel point libre.';

  @override
  String get rulesMuehleMill =>
      '3 pions sur une même ligne forment un moulin. Tu retires alors un pion à l’autre.';

  @override
  String get rulesMuehleSpecial =>
      'Les pions d’un moulin sont protégés. Tu ne peux en prendre un que si tous les pions de l’autre sont dans des moulins.\nSi tu ouvres un moulin et que tu le refermes, il compte à nouveau.\n50 coups d’affilée sans prise (les deux joueurs comptés ensemble) : match nul.';

  @override
  String get rulesTrumpfGoal =>
      'Gagne toutes les cartes. Qui n’a plus de carte perd.';

  @override
  String get rulesTrumpfTurn =>
      'Chacun reçoit 16 cartes en une pile face cachée. On joue toujours la carte du dessus.\nQui a le tour choisit une valeur de sa carte, par exemple la vitesse.\nLa meilleure valeur gagne la manche. Le plus souvent, la plus haute est la meilleure, pour certaines c’est la plus basse. C’est écrit sur la carte.\nQui gagne la manche met les deux cartes sous sa pile et choisit ensuite.\nJoueur 1 choisit en premier.';

  @override
  String get rulesTrumpfSpecial =>
      'Même valeur : départage ! Les deux cartes vont au pot, et qui a choisi choisit encore. Qui gagne la manche suivante reçoit aussi tout le pot.\nAprès 200 manches, qui a le plus de cartes gagne. À nombre égal, c’est match nul.\nSi les deux piles sont vides, c’est aussi match nul.';

  @override
  String get rulesTrumpfPickLow => '3 cartes ou moins : choisir';

  @override
  String get rulesTrumpfPickLowText =>
      'S’il ne te reste que 2 ou 3 cartes, tu les vois toutes et tu choisis laquelle jouer. Qui choisit prend d’abord la carte, puis la valeur. L’autre choisit sa carte une fois la valeur connue.';

  @override
  String get rulesSetsGoal =>
      'Complète des familles : les 4 cartes d’une famille. Qui a le plus de familles à la fin gagne.';

  @override
  String get rulesSetsTurn =>
      'Chacun reçoit 8 cartes. Les 16 autres forment la pioche, face cachée.\nDemande à l’autre une carte qui te manque. Tu dois déjà avoir une carte de cette famille.\nSi l’autre a la carte, elle t’est donnée, et tu peux redemander.\nSinon, c’est « Pioche » : tu tires une carte de la pioche, et c’est à l’autre.\nJoueur 1 demande en premier.';

  @override
  String get rulesSetsSpecial =>
      'Dès que tu as les 4 cartes d’une famille, tu poses la famille.\nSi tu tires de la pioche la carte demandée, c’est quand même à l’autre.\nSi tu n’as plus de cartes, tu en tires une de la pioche.\nQuand les 8 familles sont posées, la partie est finie. À 4 contre 4, c’est match nul.';

  @override
  String get rulesSchiffeGoal =>
      'Coule tous les navires de l’autre avant que l’autre coule les tiens.';

  @override
  String get rulesSchiffeTurn =>
      'D’abord, chacun place sa flotte en secret sur sa mer de 10 sur 10 cases. Joueur 1 commence.\nEnsuite, vous tirez à tour de rôle : touche une case de la mer de l’autre.\nTu ne tires qu’une fois sur chaque case.';

  @override
  String get rulesSchiffeMiss =>
      'Dans l’eau : raté. C’est maintenant à l’autre.';

  @override
  String get rulesSchiffeHit => 'Touché ! Tu peux tirer encore une fois.';

  @override
  String get rulesSchiffeSunk =>
      'Coulé : toutes les cases du navire sont touchées. Tu apprends quel navire c’était.';

  @override
  String get rulesSchiffeFleet => 'La flotte';

  @override
  String rulesSchiffeShip(int count, String ship, int length) {
    return '$count × $ship ($length cases)';
  }

  @override
  String get rulesSchiffeSpecial =>
      'Les navires sont posés tout droit : à l’horizontale ou à la verticale.\nLes navires ne doivent pas se toucher, même par un coin.';

  @override
  String get rulesGoGoal =>
      'Prends le drapeau de l’autre. Tu gagnes aussi si l’autre ne peut plus bouger.';

  @override
  String get rulesGoTurn =>
      'D’abord, chacun place en secret ses 40 pièces sur ses 4 rangées. Seul le propriétaire voit le rang d’une pièce.\nJoueur 1 se place en premier et joue en premier.\nÀ ton tour, tu déplaces une pièce de 1 case vers l’avant, l’arrière, la gauche ou la droite. Jamais en diagonale.\nAucune pièce ne peut aller dans les deux lacs du milieu.';

  @override
  String get rulesGoFightTitle => 'Qui bat qui ?';

  @override
  String get rulesGoFight =>
      'Si tu vas sur une pièce de l’autre, les deux pièces se battent. Ensuite, les deux joueurs voient quelles pièces c’étaient.\nLe rang le plus élevé gagne. La pièce perdante sort du jeu.\nMême rang : les deux sortent du jeu.';

  @override
  String get rulesGoPieces => 'Les pièces';

  @override
  String rulesGoRank(int rank) {
    return 'Rang $rank';
  }

  @override
  String rulesGoCount(int count) {
    return '$count ×';
  }

  @override
  String get rulesGoMarshal =>
      'La pièce la plus forte. Ne perd que contre l’espion, quand l’espion attaque.';

  @override
  String get rulesGoScout =>
      'Avance tout droit aussi loin qu’il veut sur des cases libres et peut attaquer à la fin. S’il avance de plus de 1 case, les deux joueurs voient que c’est un éclaireur.';

  @override
  String get rulesGoMiner =>
      'Désamorce les bombes : s’il en attaque une, il prend sa place.';

  @override
  String get rulesGoSpy =>
      'La pièce la plus faible. Mais si l’espion attaque le maréchal, l’espion gagne.';

  @override
  String get rulesGoBomb =>
      'Ne bouge jamais. Qui l’attaque sort du jeu, la bombe reste. Seul le démineur la désamorce.';

  @override
  String get rulesGoFlag => 'Ne bouge jamais. Qui l’attaque gagne la partie.';

  @override
  String get rulesGoSpecial =>
      'Une pièce peut faire l’aller-retour entre les deux mêmes cases au plus 3 fois d’affilée.\nQuand une pièce a bougé, l’autre le sait : ce n’est ni une bombe ni le drapeau.\n200 coups d’affilée sans combat : match nul. De même si plus personne ne peut bouger.';

  @override
  String get rulesGoZoom =>
      'Avec deux doigts, tu zoomes sur le plateau et tu le déplaces. La loupe zoome sur la pièce choisie ; touche-la encore pour revoir tout le plateau.';

  @override
  String get rulesChessGoal =>
      'Fais échec et mat au roi de l’autre : il est attaqué et ne peut plus s’échapper.';

  @override
  String get rulesChessTurn =>
      'Les Blancs commencent, puis vous jouez à tour de rôle.\nTouche une de tes pièces, puis une case. Si une pièce de l’autre s’y trouve, tu la prends.\nSeul le cavalier peut sauter par-dessus d’autres pièces.';

  @override
  String get rulesChessPieces => 'Comment bougent les pièces';

  @override
  String get rulesChessKing => '1 case dans n’importe quelle direction.';

  @override
  String get rulesChessQueen =>
      'Aussi loin que tu veux, tout droit ou en diagonale.';

  @override
  String get rulesChessRook => 'Aussi loin que tu veux, tout droit.';

  @override
  String get rulesChessBishop => 'Aussi loin que tu veux, en diagonale.';

  @override
  String get rulesChessKnight =>
      'Comme un L : 2 cases tout droit, puis 1 sur le côté. Il saute par-dessus les pièces.';

  @override
  String get rulesChessPawn =>
      '1 case vers l’avant, aussi 2 à son premier coup. Il prend à 1 case en diagonale vers l’avant.';

  @override
  String get rulesChessSpecial =>
      'Échec : ton roi est attaqué. Tu dois le sauver tout de suite. Un coup qui laisse ton roi en échec est interdit.\nÉchec et mat : le roi est en échec et ne peut pas être sauvé. Qui fait échec et mat gagne.\nRoque : le roi et la tour n’ont pas encore bougé, et tout est libre entre eux. Le roi va de 2 cases vers la tour, la tour saute à côté de lui. Interdit si le roi est en échec ou s’il doit passer par une case attaquée.\nPrise en passant : si un pion avance de 2 cases et arrive à côté de ton pion, tu peux le prendre en diagonale juste au coup suivant, comme s’il n’avait avancé que de 1 case.\nPromotion : quand un pion atteint la dernière rangée, il devient une dame, une tour, un fou ou un cavalier. C’est toi qui choisis.';

  @override
  String get rulesChessDrawTitle => 'Partie nulle';

  @override
  String get rulesChessDraw =>
      'Pat : qui doit jouer ne peut pas bouger, mais n’est pas en échec.\nIl reste trop peu de pièces pour faire échec et mat.\nLa même position revient pour la 3e fois.\n75 coups de chaque joueur sans prise ni coup de pion.\nNulle d’un commun accord : qui doit jouer peut proposer la nulle. L’autre accepte ou refuse. Qui propose peut quand même jouer un coup : la proposition est alors retirée.';

  @override
  String get rulesWordtilesWin => 'Qui a le plus de points à la fin gagne.';

  @override
  String get rulesWordtilesTurn =>
      'Tu as 7 tuiles sur ton chevalet.\nPose de 1 à 7 tuiles sur une seule ligne ou colonne, sans trou.\nTu marques les points de tous les nouveaux mots, aussi ceux formés en travers.\nEnsuite, tu pioches des tuiles dans le sac jusqu’à en avoir de nouveau 7.';

  @override
  String get rulesWordtilesChallengeAfter =>
      'Qui a contesté joue ensuite son tour normalement.';

  @override
  String get rulesWordtilesPlayers =>
      'À deux, trois ou quatre sur un appareil : chacun joue à son tour. Dans une salle, vous jouez à deux.';

  @override
  String get rulesWordtilesChallengeNext =>
      'Seule la personne qui joue juste après peut contester.';

  @override
  String get rulesWordtilesScoreless =>
      'Si la partie se termine parce que plus personne ne marque de points, chacun perd les points de ses tuiles restantes.';

  @override
  String get rulesWordtilesNoRestTitle => 'Sans déduction des restes';

  @override
  String get rulesWordtilesNoRest =>
      'Rien n’est déduit ni ajouté à la fin : seuls les mots posés comptent.';

  @override
  String get rulesMaumauGoal =>
      'Débarrasse-toi de toutes tes cartes avant l’autre.';

  @override
  String get rulesMaumauTurn =>
      'Il y a 32 cartes. Chacun en reçoit 5, une est posée face visible au milieu. Joueur 1 commence.\nPose dessus une carte de même couleur ou de même valeur, par exemple cœur sur cœur ou 9 sur 9.\nSi aucune carte ne va ou si tu ne veux pas en poser, tu pioches 1 carte. Si elle va, tu peux la poser ou la garder. Sinon, c’est à l’autre.\nQuand la pioche est vide, les cartes posées sont mélangées et forment une nouvelle pioche.';

  @override
  String get rulesMaumauJack =>
      'Valet : va sur toutes les cartes sauf sur un valet. Tu demandes une couleur. Ensuite, il faut jouer cette couleur ou un valet.';

  @override
  String get rulesMaumauSpecial =>
      'La première carte du milieu ne compte pas comme carte spéciale.\n9, 10, dame et roi sont des cartes normales.\nQui pose sa dernière carte gagne – même avec une carte spéciale.';

  @override
  String get rulesMaexchenGoal =>
      'Ne perds pas toutes tes vies. Qui a encore des vies à la fin gagne.';

  @override
  String get rulesMaexchenTurn =>
      'Lance 2 dés sous le gobelet. Personne d’autre ne les voit.\nAnnonce une valeur. Elle doit être plus haute que l’annonce précédente. Tu peux aussi bluffer !\nL’autre te croit ou doute.\nSi l’autre te croit, c’est à son tour de lancer et d’annoncer encore plus haut.\nEn cas de doute, on soulève le gobelet. Si le lancer est plus bas que l’annonce, qui a annoncé perd une vie. Sinon, qui a douté en perd une.';

  @override
  String get rulesMaexchenOrderTitle => 'Quel lancer est le plus haut ?';

  @override
  String get rulesMaexchenOrder =>
      'Le dé le plus haut compte en premier : 3 et 1 font 31.\nDu plus petit au plus grand : 31, 32, 41, 42, 43 et ainsi de suite jusqu’à 65.\nPlus hauts encore : les doubles 11, 22, 33, 44, 55, 66.\nLe plus haut de tous est 21 : Mia !';

  @override
  String get rulesMaexchenSpecial =>
      'La première annonce d’une manche peut être n’importe quelle valeur.\nSi Mia est annoncé, tu ne peux pas y croire. Tu doutes ou tu cèdes une vie sans regarder.\nQui perd une vie commence la manche suivante.\nSecouer : au lieu de toucher « Lancer », tu peux secouer le téléphone comme un gobelet.';

  @override
  String rulesMaexchenLives(int count) {
    return 'Nombre de vies au départ : $count.';
  }

  @override
  String get shakeConsentTitle => 'Lancer en secouant ?';

  @override
  String get shakeConsentBody =>
      'Ton navigateur va demander si Klunki peut sentir les mouvements du téléphone. Nous l’utilisons seulement pour lancer les dés, et cela reste sur l’appareil.';

  @override
  String get shakeConsentYes => 'Oui, autoriser la secousse';

  @override
  String get shakeConsentNo => 'Non, juste toucher';

  @override
  String get wordtilesHelp => 'Comment jouer';

  @override
  String get wordtilesHelpJoker =>
      'Échanger le joker (variante de règle) : si tu as la lettre que remplace un joker sur le plateau, glisse-la sur le joker. Le joker rejoint tes lettres, et tu poses encore des lettres dans le même tour (le joker peut en faire partie). Sans pose, l’échange ne compte pas. L’ancien mot et ses points restent.';

  @override
  String get wordtilesHelpJokerOn => 'Activée dans cette partie.';

  @override
  String get wordtilesHelpJokerOff =>
      'Désactivée dans cette partie. Vous pouvez l’activer avant une partie.';

  @override
  String get menuGameDiceSheet => 'Coup de dés';

  @override
  String get menuDescDiceSheet => 'Cinq dés, une feuille, jusqu’à quatre';

  @override
  String get engineReasonDicesheetAllFilled => 'Toutes les cases sont remplies';

  @override
  String get playerDefaultNameC => 'Chloé';

  @override
  String get playerDefaultNameD => 'Damien';

  @override
  String get seatPlayerCount => 'Combien de joueurs ?';

  @override
  String get seatResignWho => 'Qui abandonne ? Les autres continuent.';

  @override
  String get seatOut => 'abandon';

  @override
  String seatPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points points',
      one: '$points point',
      zero: '0 point',
    );
    return '$_temp0';
  }

  @override
  String get seatSharedFirst => 'Égalité pour la première place !';

  @override
  String get seatReasonOthersResigned => 'Tous les autres ont abandonné';

  @override
  String get dicesheetBoxOnes => 'As';

  @override
  String get dicesheetBoxTwos => 'Deux';

  @override
  String get dicesheetBoxThrees => 'Trois';

  @override
  String get dicesheetBoxFours => 'Quatre';

  @override
  String get dicesheetBoxFives => 'Cinq';

  @override
  String get dicesheetBoxSixes => 'Six';

  @override
  String get dicesheetBoxThreeKind => 'Brelan';

  @override
  String get dicesheetBoxFourKind => 'Carré';

  @override
  String get dicesheetBoxFullHouse => 'Full';

  @override
  String get dicesheetBoxSmallStraight => 'Petite suite';

  @override
  String get dicesheetBoxLargeStraight => 'Grande suite';

  @override
  String get dicesheetBoxFiveKind => 'Cinq pareils';

  @override
  String get dicesheetBoxChance => 'Chance';

  @override
  String dicesheetMoveRoll(String dice) {
    return 'lance $dice';
  }

  @override
  String dicesheetMoveRollKeep(String dice, int count) {
    return 'lance $dice (garde $count)';
  }

  @override
  String dicesheetMoveScore(String box, int points) {
    return '$box : $points';
  }

  @override
  String dicesheetMoveScoreBonus(String box, int points, int bonus) {
    return '$box : $points (+$bonus)';
  }

  @override
  String dicesheetLastScore(String player, String box, int points) {
    return '$player : $points en $box.';
  }

  @override
  String get dicesheetHintRoll => 'Touche Lancer.';

  @override
  String get dicesheetHintKeep =>
      'Touche les dés à garder et relance. Ou choisis une case sur la feuille.';

  @override
  String get dicesheetHintPick => 'Choisis une case sur la feuille.';

  @override
  String get dicesheetHintJoker =>
      'Cinq pareils en joker : inscris-le dans une des cases permises.';

  @override
  String dicesheetRollButton(int count) {
    return 'Lancer (encore $count)';
  }

  @override
  String get dicesheetPickBox => 'Choisis une case';

  @override
  String dicesheetDie(int value) {
    return 'Dé $value';
  }

  @override
  String dicesheetDieKept(int value) {
    return 'Dé $value, gardé';
  }

  @override
  String get dicesheetKept => 'gardé';

  @override
  String dicesheetRound(int round, int total) {
    return 'Tour $round/$total';
  }

  @override
  String dicesheetScoreAction(String box, int points) {
    return 'Inscrire $points en $box';
  }

  @override
  String get dicesheetBonus => 'Prime';

  @override
  String dicesheetBonusRule(String bonus, int at) {
    return '$bonus dès $at';
  }

  @override
  String get dicesheetExtraFives => 'Cinq pareils en plus';

  @override
  String get dicesheetTotal => 'Total';

  @override
  String get dicesheetOptionExtraFives =>
      'Cinq pareils en plus (variante de règle)';

  @override
  String get dicesheetOptionExtraFivesExplain =>
      'Un nouveau Cinq pareils quand la case contient déjà 50 : 100 points en plus. C’est alors un joker, d’abord dans la case du haut de son chiffre.';

  @override
  String get rulesDicesheetGoal =>
      'Marque le plus de points possible sur ta feuille avec cinq dés.\nAprès 13 tours, toutes les cases sont remplies. Le plus de points gagne. À égalité, vous partagez la place.';

  @override
  String get rulesDicesheetTurn =>
      'De 2 à 4 joueurs sur un seul appareil, chacun son tour.\nLance les cinq dés. Tu peux lancer jusqu’à trois fois.\nAvant le 2e et le 3e lancer, touche les dés à garder. Relance les autres.\nPuis inscris ce que valent les dés dans une seule case vide de ta feuille. La feuille te montre combien de points rapporte chaque case.\nSi rien ne va, barre une case : elle vaut 0.';

  @override
  String get rulesDicesheetUpperTitle => 'En haut : As à Six';

  @override
  String get rulesDicesheetUpper =>
      'Seuls les dés qui montrent le chiffre de la case comptent, additionnés.';

  @override
  String rulesDicesheetBonus(int at, int bonus) {
    return 'Avec $at points ou plus en haut, tu gagnes une prime de $bonus points.';
  }

  @override
  String get rulesDicesheetLowerTitle => 'En bas';

  @override
  String get rulesDicesheetThreeKind =>
      'Au moins 3 pareils. Tous les dés comptent.';

  @override
  String get rulesDicesheetFourKind =>
      'Au moins 4 pareils. Tous les dés comptent.';

  @override
  String rulesDicesheetFullHouse(int points) {
    return '3 pareils et 2 pareils : $points points.';
  }

  @override
  String rulesDicesheetSmallStraight(int points) {
    return '4 chiffres qui se suivent : $points points.';
  }

  @override
  String rulesDicesheetLargeStraight(int points) {
    return '5 chiffres qui se suivent : $points points.';
  }

  @override
  String rulesDicesheetFiveKind(int points) {
    return '5 pareils : $points points.';
  }

  @override
  String get rulesDicesheetChance => 'Va toujours. Tous les dés comptent.';

  @override
  String get rulesDicesheetSpecial =>
      'Tu remplis chaque case une seule fois.\nUn lancer compte tout de suite. « Annuler le coup » reprend seulement ce que tu as inscrit, tant que personne n’a relancé.\nQui abandonne est éliminé. Les autres continuent.\nSecouer : au lieu de toucher « Lancer », tu peux secouer le téléphone.';

  @override
  String rulesDicesheetExtraFives(int bonus) {
    return 'Un nouveau Cinq pareils quand la case contient déjà 50 : $bonus points en plus. Dès que la case Cinq pareils est remplie (même avec 0), un Cinq pareils est un joker : d’abord dans la case du haut de son chiffre ; si elle est pleine, dans une case libre du bas avec tous les points ; sinon avec 0 dans une case du haut.';
  }

  @override
  String get dicesheetStartTitle => 'Qui commence ?';

  @override
  String get dicesheetStartFirst => 'Premier joueur';

  @override
  String get dicesheetStartOrder => 'Choisir l’ordre';

  @override
  String get dicesheetStartRandom => 'Hasard';

  @override
  String get dicesheetStartFirstExplain =>
      'Le nom en haut de la liste commence. Ensuite, chacun son tour.';

  @override
  String get dicesheetStartOrderExplain =>
      'À l’étape suivante, vous mettez les noms dans votre ordre.';

  @override
  String get dicesheetStartRandomExplain =>
      'Le jeu tire au sort qui commence. Ensuite, chacun son tour.';

  @override
  String get seatOrderHint =>
      'Vous jouez dans l’ordre des noms ici. Change l’ordre avec les flèches.';

  @override
  String get seatMoveUp => 'Monter';

  @override
  String get seatMoveDown => 'Descendre';

  @override
  String get seatRandomStartHint => 'Le jeu tire au sort qui commence.';

  @override
  String seatStarts(String player) {
    return 'C’est parti : $player commence.';
  }

  @override
  String seatStartsRandom(String player) {
    return 'Tirage au sort : $player commence !';
  }

  @override
  String get rulesDicesheetStart =>
      'Avant la partie, vous choisissez qui commence : le nom en haut de la liste, votre propre ordre ou le hasard.';

  @override
  String get maumauOptionMustPlay => 'Poser si possible';

  @override
  String get maumauOptionMustPlayExplain =>
      'Tu ne peux piocher que si aucune carte ne va. Après un 7, tu peux toujours prendre les cartes.';

  @override
  String get maumauHintMustPlay => 'Tu as une carte qui va – pose-la.';

  @override
  String get maumauHintNoFit => 'Aucune carte ne va. Pioche une carte.';

  @override
  String get rulesMaumauTurnMustPlay =>
      'Il y a 32 cartes. Chacun en reçoit 5, une est posée face visible au milieu. Joueur 1 commence.\nPose dessus une carte de même couleur ou de même valeur, par exemple cœur sur cœur ou 9 sur 9.\nSi aucune carte ne va, tu pioches 1 carte. Si elle va, tu peux la poser ou la garder. Sinon, c’est à l’autre.\nQuand la pioche est vide, les cartes posées sont mélangées et forment une nouvelle pioche.';

  @override
  String get dicesheetBeginnerOption => 'Mode débutant';

  @override
  String get dicesheetBeginnerExplain =>
      'La case qui va bien maintenant s’allume sur la feuille. Tu peux quand même choisir n’importe quelle case.';

  @override
  String get dicesheetTipsOption => 'Conseils';

  @override
  String get dicesheetTipsExplain =>
      'Une bulle dit quelle case va bien maintenant et pourquoi, et quels dés garder.';

  @override
  String get dicesheetTipLabel => 'Conseil';

  @override
  String get dicesheetTipShow => 'Voir le conseil';

  @override
  String dicesheetTipBonus(String box, int points, int goal) {
    return 'Conseil : $box – $points points t’aident pour la prime ($goal).';
  }

  @override
  String dicesheetTipAllDice(String box, int points) {
    return 'Conseil : $box – tous les dés comptent, ça fait $points points.';
  }

  @override
  String dicesheetTipFixed(String box, int points) {
    return 'Conseil : $box – ça fait $points points. Prends-les !';
  }

  @override
  String dicesheetTipPoints(String box, int points) {
    return 'Conseil : $box – ça fait $points points.';
  }

  @override
  String dicesheetTipLeastLoss(String box, int points) {
    return 'Conseil : pas de bonne case ? $box ne donne que $points points, mais c’est là que tu perds le moins.';
  }

  @override
  String dicesheetTipStrike(String box) {
    return 'Conseil : pas de bonne case ? Barre $box, c’est là que tu perds le moins.';
  }

  @override
  String dicesheetTipRicher(String box, int points) {
    return '$box donnerait $points points maintenant, mais la case vaudra davantage plus tard.';
  }

  @override
  String get dicesheetTipSaveChance => 'Garde la case Chance pour plus tard.';

  @override
  String get dicesheetTipOnce =>
      'Chaque case ne sert qu’une fois – la Chance aussi.';

  @override
  String get dicesheetTipKeep =>
      'Conseil : garde ces dés et relance les autres :';

  @override
  String get dicesheetTipRerollAll =>
      'Conseil : rien ne va bien ensemble. Relance tous les dés.';

  @override
  String get dicesheetTipStop =>
      'Super lancer ! Tu n’as plus besoin de relancer.';

  @override
  String get dicesheetTipsEnd => 'Désactiver les conseils';

  @override
  String get dicesheetTipsEnded =>
      'Conseils désactivés. Tu peux les réactiver dans les options.';

  @override
  String dicesheetFreeBoxes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'encore $count cases libres',
      one: 'encore 1 case libre',
    );
    return '$_temp0';
  }

  @override
  String rulesDicesheetOnce(int count) {
    return 'Tu remplis chaque case une seule fois. $count cases, $count tours.';
  }

  @override
  String get rulesDicesheetBeginner =>
      'Mode débutant (activé pendant la première partie) : la case qui va bien maintenant s’allume sur la feuille. Conseils (activés pendant les 5 premières parties) : une bulle dit pourquoi et quels dés garder. Les deux s’activent ou se désactivent dans les options. Tu peux quand même choisir n’importe quelle case.';

  @override
  String dicesheetCoachRoll(int count) {
    return 'Tu as jusqu’à $count lancers par tour.';
  }

  @override
  String get dicesheetCoachKeep => 'Touche les dés qui doivent rester.';

  @override
  String get dicesheetCoachSheet =>
      'Puis tu inscris le lancer dans une case. Le nombre montre combien de points elle rapporte.';

  @override
  String dicesheetCoachOnce(int count) {
    return 'Chaque case une seule fois – $count cases, $count tours. Le plus de points gagne.';
  }

  @override
  String get dicesheetCoachReplay => 'Visite rapide';

  @override
  String get menuGameProperty => 'Le Grand Bâtisseur';

  @override
  String get menuDescProperty => 'Acheter des rues, encaisser, construire';

  @override
  String get engineReasonPropertyLastSolvent =>
      'Tous les autres sont en faillite ou hors jeu';

  @override
  String engineReasonPropertyRoundLimit(int rounds) {
    return 'Après $rounds tours, la plus grande fortune gagne';
  }

  @override
  String propertyMoney(int amount) {
    return '$amount écus';
  }

  @override
  String get propertyOptionsBoard => 'Plateau';

  @override
  String get propertyThemeBerlin => 'Berlin';

  @override
  String get propertyThemeFantasie => 'Ville imaginaire';

  @override
  String get propertyThemeGermanNote =>
      'Les noms de rues et les cartes sont pour l’instant en allemand.';

  @override
  String get propertyOptionsLength => 'Durée';

  @override
  String get propertyOptionsUntilEnd => 'Jusqu’à ce qu’il n’en reste qu’un';

  @override
  String propertyOptionsRounds(int rounds) {
    return '$rounds tours';
  }

  @override
  String get propertyOptionsRoundsExplain =>
      'Avec une limite de tours, la plus grande fortune gagne à la fin.';

  @override
  String get propertyOptionsVariants => 'Variantes de règles';

  @override
  String propertyFreeTitle(String square) {
    return 'Sur « $square »';
  }

  @override
  String get propertyFreeNone => 'Il ne se passe rien';

  @override
  String get propertyFreePot => 'Cagnotte des taxes et amendes';

  @override
  String propertyFreePotSeed(String amount) {
    return 'Cagnotte, commence à $amount';
  }

  @override
  String propertyFreeBonus(String amount) {
    return '$amount fixes';
  }

  @override
  String get propertyFreeExplain =>
      'Cagnotte : les taxes et amendes vont au milieu. Qui tombe sur la case prend tout.';

  @override
  String propertyFreeBonusExplain(String square, String amount) {
    return 'Tomber sur « $square » rapporte $amount.';
  }

  @override
  String get propertyRuleDoubleStart => 'Double salaire sur Départ';

  @override
  String propertyRuleDoubleStartExplain(String amount) {
    return 'Tomber pile sur Départ rapporte $amount.';
  }

  @override
  String get propertyRuleNoRentInPause => 'Pas de loyer pendant la pause';

  @override
  String get propertyRuleNoRentInPauseExplain =>
      'Qui est en pause ne touche pas de loyer.';

  @override
  String get propertyRuleBankruptAuction => 'Enchères en cas de faillite';

  @override
  String get propertyRuleBankruptAuctionExplain =>
      'Quand quelqu’un fait faillite envers la banque, ses rues sont mises aux enchères.';

  @override
  String get propertyRoll => 'Lancer';

  @override
  String propertyBuy(String amount) {
    return 'Acheter pour $amount';
  }

  @override
  String get propertyDecline => 'Ne pas acheter – enchères';

  @override
  String get propertyTooPoor => 'Pas assez d’argent pour acheter';

  @override
  String propertyFreeToBuy(String square) {
    return '$square n’appartient encore à personne.';
  }

  @override
  String propertyAuctionTitle(String square) {
    return 'Enchères : $square';
  }

  @override
  String propertyAuctionHigh(String amount, String player) {
    return 'Meilleure offre : $amount par $player';
  }

  @override
  String get propertyAuctionNone => 'Pas encore d’offre';

  @override
  String propertyAuctionTurn(String player) {
    return 'À $player d’enchérir.';
  }

  @override
  String propertyBid(String amount) {
    return 'Offrir $amount';
  }

  @override
  String get propertyPass => 'Abandonner';

  @override
  String get propertyEndTurn => 'Fin du tour';

  @override
  String propertyPayBail(String amount) {
    return 'Payer $amount et sortir';
  }

  @override
  String get propertyUseCard => 'Utiliser la carte';

  @override
  String propertyInPause(String player, String square) {
    return 'Pause « $square » pour $player : faire un double, payer ou utiliser une carte.';
  }

  @override
  String get propertyManage => 'Mes rues';

  @override
  String propertyManageOf(String player) {
    return 'Rues : $player';
  }

  @override
  String propertyDebt(String player, String amount, String cash) {
    return 'Dette pour $player : $amount, en caisse seulement $cash. Vendre des bâtiments ou hypothéquer des rues.';
  }

  @override
  String get propertyBankrupt => 'Déclarer faillite';

  @override
  String propertyBuild(String amount) {
    return 'Construire ($amount)';
  }

  @override
  String propertySell(String amount) {
    return 'Vendre (+$amount)';
  }

  @override
  String propertyMortgage(String amount) {
    return 'Hypothéquer (+$amount)';
  }

  @override
  String propertyUnmortgage(String amount) {
    return 'Lever l’hypothèque ($amount)';
  }

  @override
  String get propertyManageEmpty => 'Pas encore de rues.';

  @override
  String get propertyMortgaged => 'hypothéquée';

  @override
  String propertyOwnerLine(String player) {
    return 'Appartient à $player';
  }

  @override
  String get propertyOwnerNone => 'Appartient encore à la banque';

  @override
  String propertyPrice(String amount) {
    return 'Prix : $amount';
  }

  @override
  String propertyRent(String amount) {
    return 'Loyer : $amount';
  }

  @override
  String propertyHouseCost(String amount) {
    return 'Chaque bâtiment coûte $amount';
  }

  @override
  String get propertyStationRents => 'Loyer selon le nombre de gares';

  @override
  String propertyTax(String amount) {
    return 'À payer : $amount';
  }

  @override
  String propertyCardSquare(String deck) {
    return 'Tirer une carte : $deck';
  }

  @override
  String propertyStartSquare(String amount) {
    return 'Passer ici rapporte $amount.';
  }

  @override
  String get propertyPauseSquare =>
      'Pause : on sort avec un double, de l’argent ou une carte. En simple visite ? Rien ne se passe.';

  @override
  String get propertyGoToPauseSquare => 'Direction la pause !';

  @override
  String get propertyOut => 'hors jeu';

  @override
  String propertyStreets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rues',
      one: '1 rue',
      zero: 'aucune rue',
    );
    return '$_temp0';
  }

  @override
  String get propertyCoachRoll =>
      'Lance les dés et avance ton pion sur le plateau.';

  @override
  String get propertyCoachBoard =>
      'Tombe sur une rue libre et tu peux l’acheter. Qui tombe sur ta rue te paie un loyer. Touche une case pour en savoir plus.';

  @override
  String get propertyCoachPlayers =>
      'Ici, tu vois l’argent de chacun. Qui n’a plus d’argent fait faillite.';

  @override
  String get propertyCoachManage =>
      'Si tu possèdes toute une couleur, tu construis ici – le loyer grimpe alors fortement.';

  @override
  String get propertyCoachReplay => 'Visite rapide';

  @override
  String propertyEvRolled(String player, int a, int b) {
    return 'Lancer de $player : $a + $b';
  }

  @override
  String propertyEvSalary(String player, String amount) {
    return 'Salaire pour $player : $amount';
  }

  @override
  String propertyEvCard(String text) {
    return 'Carte : « $text »';
  }

  @override
  String propertyEvCollected(String player, String amount) {
    return 'Pour $player : $amount';
  }

  @override
  String propertyEvPot(String player, String amount) {
    return 'Cagnotte pour $player : $amount';
  }

  @override
  String propertyEvPaidBank(String player, String amount) {
    return '$player paie $amount à la banque';
  }

  @override
  String propertyEvPaidPot(String player, String amount) {
    return '$player met $amount dans la cagnotte';
  }

  @override
  String propertyEvPaid(String player, String amount, String other) {
    return '$player paie $amount à $other';
  }

  @override
  String propertyEvBought(String player, String square, String amount) {
    return '$player achète $square pour $amount';
  }

  @override
  String propertyEvBid(String player, String amount) {
    return '$player offre $amount';
  }

  @override
  String propertyEvPassed(String player) {
    return '$player abandonne';
  }

  @override
  String propertyEvUnsold(String square) {
    return 'Aucune offre : $square reste à la banque';
  }

  @override
  String propertyEvBuilt(String player, String building, String square) {
    return '$player construit $building sur $square';
  }

  @override
  String propertyEvSold(String player, String square, String amount) {
    return '$player vend sur $square : +$amount';
  }

  @override
  String propertyEvMortgaged(String player, String square, String amount) {
    return '$player hypothèque $square : +$amount';
  }

  @override
  String propertyEvUnmortgaged(String player, String square, String amount) {
    return '$player lève l’hypothèque sur $square : −$amount';
  }

  @override
  String propertyEvToPause(String player, String square) {
    return 'Direction « $square » pour $player';
  }

  @override
  String get propertyEvThreeDoubles => 'Trois doubles de suite !';

  @override
  String propertyEvLeftPause(String player) {
    return '$player est de nouveau libre';
  }

  @override
  String propertyEvStayInPause(String player, int tries) {
    return 'Pas de double : $player reste en pause ($tries/3)';
  }

  @override
  String propertyEvBankrupt(String player) {
    return 'Faillite pour $player';
  }

  @override
  String propertyEvResigned(String player) {
    return '$player abandonne la partie';
  }

  @override
  String get rulesPropertyGoal =>
      'Achète des rues, encaisse des loyers et construis.\nLe dernier encore en jeu gagne. Avec une limite de tours, la plus grande fortune gagne à la fin.';

  @override
  String rulesPropertyTurn(String salary) {
    return 'Lance deux dés et avance d’autant de cases.\nSur une rue libre, tu peux l’acheter. Sinon, elle est mise aux enchères : la meilleure offre l’emporte.\nSi la rue appartient à quelqu’un d’autre, tu paies un loyer.\nAvec un double, tu rejoues.\nPasser par Départ rapporte $salary.';
  }

  @override
  String rulesPropertySpecial(String bail) {
    return 'Avec tout un groupe de couleur, le loyer double et tu peux construire : de façon égale, d’abord 4 petits, puis 1 grand bâtiment par rue.\nLes cartes rapportent, coûtent ou t’envoient ailleurs sur le plateau.\nTrois doubles de suite t’envoient en pause. On en sort avec un double, avec $bail ou avec une carte.\nPas assez d’argent ? Vends des bâtiments à moitié prix ou hypothèque des rues. La faillite arrive seulement si cela ne suffit pas.\nL’hypothèque rapporte la moitié du prix ; la lever coûte 10 % de plus. Une rue hypothéquée ne rapporte pas de loyer.';
  }

  @override
  String get propertyDeedRent => 'Loyer';

  @override
  String get propertyDeedRentGroup => 'Avec tout le groupe';

  @override
  String get propertyDeedMortgageValue => 'Valeur d\'hypothèque';

  @override
  String propertyDeedStations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gares',
      one: '1 gare',
    );
    return '$_temp0';
  }

  @override
  String get propertyDeedUtilityOne => 'Avec l\'un des deux';

  @override
  String get propertyDeedUtilityBoth => 'Avec les deux';

  @override
  String propertyDeedDiceTimes(int factor) {
    return 'Total des dés × $factor';
  }

  @override
  String get maexchenOptionUnlimited => 'Vies illimitées';

  @override
  String get maexchenOptionUnlimitedExplain =>
      'Personne n’est éliminé. Chaque vie perdue est comptée. Vous jouez jusqu’à ce que vous arrêtiez la partie : qui a perdu le moins de vies gagne.';

  @override
  String get maexchenEndGame => 'Terminer la partie';

  @override
  String get maexchenEndGameTitle => 'Terminer la partie ?';

  @override
  String get maexchenEndGameBody =>
      'Qui a perdu le moins de vies gagne. En cas d’égalité, vous partagez la place.';

  @override
  String get maexchenEndGameConfirm => 'Terminer';

  @override
  String get engineReasonMaexchenEnded =>
      'Vous avez terminé la partie. Qui a perdu le moins de vies gagne.';

  @override
  String maexchenLostOf(String player, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vies perdues',
      one: '1 vie perdue',
    );
    return '$player : $_temp0';
  }

  @override
  String maexchenResultLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vies perdues',
      one: '1 vie perdue',
    );
    return '$_temp0';
  }

  @override
  String maexchenResultLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'encore $count vies',
      one: 'encore 1 vie',
    );
    return '$_temp0';
  }

  @override
  String get maexchenResultOut => 'hors jeu';

  @override
  String get rulesMaexchenPlayers =>
      'À deux, trois ou quatre sur un appareil. Le gobelet fait le tour de la table : on annonce toujours à la personne suivante. Qui n’a plus de vies est hors jeu et on passe son tour.';

  @override
  String get rulesMaexchenGoalUnlimited =>
      'Perds le moins de vies possible. Vous jouez jusqu’à ce que vous arrêtiez la partie.';

  @override
  String get rulesMaexchenEndHow =>
      '« Terminer la partie » se trouve dans le menu aux trois points.';

  @override
  String get rulesMaexchenEndNetwork =>
      'Sur deux appareils, l’autre appareil est d’abord consulté. Seul « Terminer » sur cet appareil met fin à la partie ; avec « Continuer », elle continue.';

  @override
  String propertyInPausePhrase(String player, String place) {
    return '$player $place : faire un double, payer ou utiliser une carte.';
  }

  @override
  String propertyEvToPausePhrase(String player, String place) {
    return 'Direction $place pour $player';
  }

  @override
  String get propertyTrade => 'Échanger';

  @override
  String get propertyTradeTitle => 'Proposer un échange';

  @override
  String get propertyTradeWith => 'Avec qui ?';

  @override
  String get propertyTradeGive => 'Tu donnes';

  @override
  String get propertyTradeGet => 'Tu reçois';

  @override
  String get propertyTradeMoney => 'Argent';

  @override
  String get propertyTradeMoneyReset => 'Remettre à 0';

  @override
  String get propertyTradeFreeCards => 'Cartes de sortie';

  @override
  String propertyTradeCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes de sortie',
      one: '1 carte de sortie',
    );
    return '$_temp0';
  }

  @override
  String get propertyTradeNothing => 'rien';

  @override
  String get propertyTradeNoStreets => 'Aucune rue';

  @override
  String get propertyTradeOffer => 'Faire l’offre';

  @override
  String propertyTradeOffersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count offres ce tour-ci',
      one: 'Encore 1 offre ce tour-ci',
    );
    return '$_temp0';
  }

  @override
  String get propertyTradeEmpty => 'Choisis ce que vous échangez.';

  @override
  String get propertyTradeHouses =>
      'Bâtiments dans la couleur : pas échangeable';

  @override
  String propertyTradeTooMany(int count) {
    return 'Déjà $count offres ce tour-ci.';
  }

  @override
  String get propertyTradeNotNow => 'Pas d’échange pour l’instant.';

  @override
  String get propertyTradeNoMoney => 'Pas assez d’argent.';

  @override
  String propertyTradeOfferFor(String player, String other) {
    return 'Offre d’échange : $player → $other';
  }

  @override
  String get propertyTradeAccept => 'Accepter';

  @override
  String get propertyTradeDecline => 'Refuser';

  @override
  String propertyEvTradeOffered(
    String player,
    String other,
    String give,
    String get,
  ) {
    return 'Offre d’échange $player → $other : $give contre $get';
  }

  @override
  String propertyEvTraded(String player) {
    return '$player accepte l’échange';
  }

  @override
  String propertyEvTradeDeclined(String player) {
    return '$player refuse l’échange';
  }

  @override
  String get propertyCoachTrade =>
      'Il te manque une rue pour toute une couleur ? Propose un échange ici.';

  @override
  String rulesPropertyTrade(int count) {
    return 'À ton tour, tu peux proposer un échange avant ou après le lancer : rues, argent et cartes de sortie, jusqu’à $count offres par tour.\nUne rue avec des bâtiments dans sa couleur ne s’échange pas : vends d’abord les bâtiments. Une rue hypothéquée le reste.\nL’appareil passe à l’autre personne, qui accepte ou refuse. Un échange qui a reçu une réponse ne peut pas être annulé.';
  }

  @override
  String get propertyTradeShowBoard => 'Voir le plateau';

  @override
  String get propertyTradeShowOffer => 'Retour à l’offre';

  @override
  String get chessClockLabel => 'Pendule';

  @override
  String get chessClockNone => 'Sans pendule';

  @override
  String chessClockMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chessClockMinutesIncrement(int minutes, int seconds) {
    return '$minutes min + $seconds s';
  }

  @override
  String get chessClockHelper =>
      'La pendule tourne pour le camp qui doit jouer. Quand le temps est écoulé, la partie est perdue.';

  @override
  String chessClockSemantics(String player, String time) {
    return 'Pendule – $player : $time';
  }

  @override
  String get chessClockPause => 'Pause';

  @override
  String get chessClockPausedTitle => 'Pause – les pendules sont arrêtées';

  @override
  String get chessClockResume => 'Reprendre';

  @override
  String chessClockPauseAsk(String player) {
    return 'Demande de pause : $player.';
  }

  @override
  String chessClockResumeAsk(String player) {
    return 'Demande de reprise : $player.';
  }

  @override
  String chessClockWaiting(String player) {
    return 'Demande envoyée – décision : $player.';
  }

  @override
  String chessClockRefusedHint(String player) {
    return 'Refus : $player.';
  }

  @override
  String get chessMoveTimeout => 'Temps écoulé';

  @override
  String get chessMovePauseAsk => 'Pause demandée';

  @override
  String get chessMoveResumeAsk => 'Reprise demandée';

  @override
  String get chessMovePaused => 'Pause';

  @override
  String get chessMoveResumed => 'Reprise';

  @override
  String get chessMoveClockRefused => 'Refusé';

  @override
  String engineReasonChessTimeout(String player) {
    return 'Temps écoulé – $player';
  }

  @override
  String engineReasonChessTimeoutDraw(String player) {
    return 'Temps écoulé – $player, mais un roi seul ne peut pas mater';
  }

  @override
  String rulesChessClockTitle(String time) {
    return 'Pendule : $time';
  }

  @override
  String get rulesChessClock =>
      'Chaque camp a son propre temps de réflexion. La pendule tourne pour le camp qui doit jouer et change à chaque coup – avec « Confirmer le coup », seulement sur « Jouer ».\nQuand le temps est écoulé, l’autre camp gagne. S’il ne lui reste que le roi, c’est nulle.\nLa pause arrête les deux pendules ; en réseau seulement si les deux sont d’accord.\nAnnuler un coup remet aussi la pendule en arrière.';

  @override
  String rulesChessClockIncrement(int seconds) {
    return '$seconds secondes de plus après chaque coup joué.';
  }

  @override
  String maexchenSummaryLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vies',
      one: '1 vie',
    );
    return '$_temp0';
  }

  @override
  String maexchenEndAsk(String player) {
    return 'Demande de fin de partie : $player.';
  }

  @override
  String get maexchenEndContinue => 'Continuer';

  @override
  String maexchenEndWaiting(String player) {
    return 'Demande envoyée – décision : $player.';
  }

  @override
  String maexchenEndRefused(String player) {
    return '$player veut continuer à jouer.';
  }

  @override
  String get maexchenMoveEndRequest => 'demande la fin de la partie';

  @override
  String roomRuleOff(String rule) {
    return 'sans $rule';
  }

  @override
  String get savesTitle => 'Continuer';

  @override
  String savesMenuCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parties en cours',
      many: '$count de parties en cours',
      one: '$count partie en cours',
    );
    return '$_temp0';
  }

  @override
  String savesMoveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coups',
      many: '$count de coups',
      one: '$count coup',
    );
    return '$_temp0';
  }

  @override
  String get savesCannotResume => 'Impossible de continuer';

  @override
  String get savesCannotResumeBody =>
      'Cette partie ne correspond pas à cette version de Klunki. Tu peux la supprimer.';

  @override
  String get savesDelete => 'Supprimer';

  @override
  String get savesDeleteTitle => 'Supprimer la partie ?';

  @override
  String savesDeleteBody(String game) {
    return 'La partie en cours « $game » sera supprimée.';
  }

  @override
  String get savesEmpty => 'Aucune partie en cours.';

  @override
  String get savesHint =>
      'Klunki garde la dernière partie commencée de chaque jeu, jusqu’à ce qu’elle soit finie ou arrêtée. Si tu relances le même jeu, Klunki demande : continuer ou nouvelle partie ? Une nouvelle partie remplace l’ancienne dès le premier coup.';

  @override
  String get savesAskTitle => 'Partie commencée';

  @override
  String get savesAskBody =>
      'Continuer ou commencer une nouvelle partie ? La nouvelle partie remplace l’ancienne dès le premier coup.';

  @override
  String get shellResultShowBoard => 'Voir le plateau';

  @override
  String get shellResultBoardNote => 'Voici la fin de la partie.';

  @override
  String get shellResultShowResult => 'Voir le résultat';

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
      other: 'Derniers mots',
      one: 'Dernier mot',
    );
    String _temp1 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '$score point',
    );
    return '$_temp0 : $player pose $words pour $_temp1';
  }

  @override
  String get wordtilesResultAllPassed => 'À la fin, tout le monde a passé.';

  @override
  String get shellUndoConfirmTitle => 'Veux-tu reprendre le coup ?';

  @override
  String get shellUndoConfirmYes => 'Reprendre';

  @override
  String get shellUndoConfirmKeep => 'Non';

  @override
  String get wordtilesUndoConfirmBody =>
      'Les lettres du dernier coup reviennent, les lettres piochées retournent dans le sac.';

  @override
  String get quartettDeckMotorcycles => 'Motos';

  @override
  String get quartettStatNm => 'Couple';

  @override
  String get quartettStatRangeKmBike => 'Auto­nomie';

  @override
  String get quartettStatValueEur => 'Valeur';

  @override
  String get quartettUnitNm => 'Nm';

  @override
  String get quartettUnitEur => '€';

  @override
  String get quartettSetMotorcyclesA => 'Sportives';

  @override
  String get quartettSetMotorcyclesB => 'Roadsters';

  @override
  String get quartettSetMotorcyclesC => 'Trails';

  @override
  String get quartettSetMotorcyclesD => 'Customs';

  @override
  String get quartettSetMotorcyclesE => 'Classiques';

  @override
  String get quartettSetMotorcyclesF => 'Tout-terrain';

  @override
  String get quartettSetMotorcyclesG => 'Scooters';

  @override
  String get quartettSetMotorcyclesH => 'Électriques';

  @override
  String get menuGameLudo => 'Petits chevaux';

  @override
  String get menuDescLudo =>
      'Lancer, avancer, renvoyer : qui rentre ses quatre pions en premier ?';

  @override
  String get engineReasonLudoAllHome => 'Les quatre pions sont arrivés';

  @override
  String get ludoRoll => 'Lancer';

  @override
  String ludoPawn(String player) {
    return 'Pion : $player';
  }

  @override
  String get ludoHintRoll => 'Touche le dé.';

  @override
  String ludoHintNeedSix(int tries) {
    return 'Il te faut un 6. Tu as $tries essais.';
  }

  @override
  String ludoHintTriesLeft(int tries) {
    String _temp0 = intl.Intl.pluralLogic(
      tries,
      locale: localeName,
      other: 'Encore $tries essais.',
      one: 'Encore un essai.',
    );
    return 'Pas de 6. $_temp0';
  }

  @override
  String get ludoHintSixAgain => 'Un 6 ! Tu rejoues.';

  @override
  String ludoHintMove(int value) {
    return 'Tu as fait $value. Touche un pion qui brille.';
  }

  @override
  String get ludoHintMustCapture => 'Tu dois renvoyer un pion à la maison.';

  @override
  String get ludoHintBringOut => 'Avec un 6, un pion sort de la maison.';

  @override
  String get ludoHintClearStart =>
      'D’abord, la case de départ doit être libérée.';

  @override
  String ludoHintNoMove(String player, int value) {
    return '$player a fait $value : aucun coup possible.';
  }

  @override
  String ludoHintCaptured(String player) {
    return 'Renvoyé ! Un pion appartenant à $player retourne à la maison.';
  }

  @override
  String ludoMoveRoll(int value) {
    return 'fait $value';
  }

  @override
  String ludoMoveRollNoMove(int value) {
    return 'fait $value, aucun coup';
  }

  @override
  String get ludoMoveOut => 'sort un pion';

  @override
  String ludoMoveStep(int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: 'avance de $steps cases',
      one: 'avance d’une case',
    );
    return '$_temp0';
  }

  @override
  String get ludoMoveHome => 'rentre un pion à l’arrivée';

  @override
  String ludoMoveCapture(String player) {
    return 'renvoie à la maison un pion appartenant à $player';
  }

  @override
  String ludoResultHome(int count) {
    return '$count à l’arrivée';
  }

  @override
  String get rulesLudoGoal =>
      'Amène tes quatre pions à l’arrivée. Le premier qui y arrive gagne.\nLes autres sont classés selon leurs pions arrivés.';

  @override
  String get rulesLudoTurn =>
      'De 2 à 4 sur un appareil, chacun son tour.\nTouche le dé. Puis touche un pion qui brille : il avance d’autant de cases que le dé indique.\nAvec un 6, un pion sort de la maison sur ta case de départ.\nSi tu tombes sur le pion de quelqu’un d’autre, il retourne à sa maison.\nTu ne peux pas aller sur ton propre pion. Tu peux sauter par-dessus les pions, sauf dans le chemin d’arrivée.\nPour entrer à l’arrivée, il faut le nombre exact.';

  @override
  String get rulesLudoSpecial =>
      'Un lancer compte tout de suite. « Reprendre » n’annule que le déplacement du pion, jusqu’au prochain lancer.\nQui abandonne est éliminé. Les autres continuent.';

  @override
  String get ludoRuleTries => '3 essais pour un 6';

  @override
  String get rulesLudoTries =>
      'Si aucun pion ne peut avancer sans un 6 (tous à la maison ou bloqués à l’arrivée), tu peux lancer jusqu’à trois fois.';

  @override
  String get ludoRuleCapture => 'Prise obligatoire';

  @override
  String get rulesLudoCapture =>
      'Si tu peux renvoyer un pion à la maison, tu dois le faire. Seuls les pions qui le peuvent brillent alors.';

  @override
  String get ludoRuleStart => 'Libérer la case de départ';

  @override
  String get rulesLudoStart =>
      'Tant que des pions attendent à la maison, un pion sur ta case de départ doit d’abord avancer. Si un de tes pions lui bloque le chemin, c’est ce pion qui doit avancer d’abord.';

  @override
  String get ludoRuleSix => '6 = on rejoue';

  @override
  String get rulesLudoSix => 'Après un 6, tu rejoues.';

  @override
  String get quartettDeckSpecial => 'Véhicules spéciaux';

  @override
  String get quartettSetSpecialA => 'Pompiers';

  @override
  String get quartettSetSpecialB => 'Chantier';

  @override
  String get quartettSetSpecialC => 'Grues';

  @override
  String get quartettSetSpecialD => 'Agriculture';

  @override
  String get quartettSetSpecialE => 'Secours';

  @override
  String get quartettSetSpecialF => 'Aéroport';

  @override
  String get quartettSetSpecialG => 'Propreté urbaine';

  @override
  String get quartettSetSpecialH => 'Convoi exceptionnel';

  @override
  String get quartettSpecialE1 => 'Ambulance Sprinter';

  @override
  String get quartettSpecialE2 => 'Véhicule médical Kodiaq';

  @override
  String get quartettSpecialE4 => 'Canot de sauvetage Hermann Marwede';
}
