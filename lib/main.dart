import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'services/game_service.dart';
import 'game/scroll_pets_game.dart';
import 'ui/screens/main_menu.dart';
import 'ui/screens/game_overlay.dart';
import 'ui/screens/pets_screen.dart';
import 'ui/screens/battle_screen.dart';
import 'ui/screens/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final gameService = LocalAuthoritativeGameService();
  await gameService.initialize();

  runApp(ScrollPetsApp(gameService: gameService));
}

class ScrollPetsApp extends StatelessWidget {
  final LocalAuthoritativeGameService gameService;

  const ScrollPetsApp({super.key, required this.gameService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scroll Pets',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: AppNavigator(gameService: gameService),
    );
  }
}

class AppNavigator extends StatefulWidget {
  final LocalAuthoritativeGameService gameService;

  const AppNavigator({super.key, required this.gameService});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> with WidgetsBindingObserver {
  bool _inGame = false;
  ScrollPetsGame? _game;
  final GlobalKey<GameOverlayState> _overlayKey = GlobalKey();

  LocalAuthoritativeGameService get gs => widget.gameService;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    gs.saveGame();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      gs.saveGame();
    }
  }

  void _startGame() {
    _game = ScrollPetsGame(gameService: gs);
    _game!.onBossReady = _onBossReady;
    _game!.onEggHatched = _onEggHatched;
    _game!.onStateChanged = () {
      _overlayKey.currentState?.refresh();
    };
    setState(() => _inGame = true);
  }

  void _onBossReady() {
    _game?.pauseScrolling();
    _openBattleScreen();
  }

  void _onEggHatched(String eggType, String petName) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.egg, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Hatched: $petName!',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF43A047),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(bottom: 80, left: 16, right: 16),
      ),
    );
    _overlayKey.currentState?.refresh();
  }

  void _openPetsScreen() {
    _game?.pauseScrolling();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PetsScreen(gameService: gs),
      ),
    ).then((_) {
      _game?.resumeScrolling();
      _overlayKey.currentState?.refresh();
    });
  }

  void _openSettingsScreen() {
    _game?.pauseScrolling();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsScreen(gameService: gs),
      ),
    ).then((_) {
      _game?.resumeScrolling();
    });
  }

  void _openBattleScreen() {
    Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => BattleScreen(gameService: gs),
      ),
    ).then((won) {
      if (won == true) {
        _game?.changeWorld();
      } else {
        _game?.resetAfterBossLoss();
      }
      _overlayKey.currentState?.refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_inGame) {
      return MainMenuScreen(onPlay: _startGame);
    }

    return Scaffold(
      body: Stack(
        children: [
          GameWidget(game: _game!),
          GameOverlay(
            key: _overlayKey,
            gameService: gs,
            onOpenPets: _openPetsScreen,
            onOpenSettings: _openSettingsScreen,
          ),
        ],
      ),
    );
  }
}
