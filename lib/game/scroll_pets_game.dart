import 'dart:math';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../services/game_service.dart';
import '../utils/constants.dart';
import '../utils/palette.dart';
import '../utils/tile_generator.dart';
import 'world_tile.dart';
import 'egg.dart';

class ScrollPetsGame extends FlameGame {
  final LocalAuthoritativeGameService gameService;
  late TileGenerator tileGenerator;

  final List<WorldTile> _tiles = [];
  EggComponent? _currentEgg;

  double _scrollY = 0;
  bool _paused = false;
  bool _bossTriggered = false;

  int _tileCount = 0;
  final Random _random = Random();

  // Callbacks for UI
  VoidCallback? onBossReady;
  void Function(String eggType, String petName)? onEggHatched;
  VoidCallback? onStateChanged;

  ScrollPetsGame({required this.gameService});

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _initTileGenerator();
    _generateInitialTiles();
  }

  void _initTileGenerator() {
    final world = gameService.currentWorldDef;
    final topColor = world != null ? hexToColor(world.colorTop) : Colors.green;
    final bottomColor = world != null ? hexToColor(world.colorBottom) : Colors.blue;

    tileGenerator = TileGenerator(
      themeTop: topColor,
      themeBottom: bottomColor,
    );

    _tileCount = 0;
    _bossTriggered = false;
  }

  void _generateInitialTiles() {
    // Generate enough tiles to fill screen + buffer
    final tilesNeeded = (size.y / tileHeight).ceil() + 2;
    for (int i = 0; i < tilesNeeded; i++) {
      _addNewTile();
    }
  }

  void _addNewTile() {
    final world = gameService.currentWorldDef;
    final (topColor, bottomColor) = tileGenerator.generateNextTileColors();

    final yPos = _tiles.isEmpty
        ? 0.0
        : _tiles.last.position.y + tileHeight;

    final hasDecoration = tileGenerator.shouldSpawnDecoration();

    final tile = WorldTile(
      topColor: topColor,
      bottomColor: bottomColor,
      position: Vector2(0, yPos),
      size: Vector2(size.x, tileHeight + 1), // +1 to avoid gap
      hasDecoration: hasDecoration,
      decorationType: _random.nextInt(4),
      worldTheme: world?.theme ?? 'forest',
    );

    _tiles.add(tile);
    add(tile);
    _tileCount++;

    gameService.onTileGenerated();

    // Check if we should spawn an egg
    if (_currentEgg == null &&
        _tileCount > 1 &&
        _tileCount % eggSpawnInterval == 0 &&
        !_bossTriggered) {
      _spawnEgg(tile);
    }
  }

  void _spawnEgg(WorldTile onTile) {
    final eggTypeId = gameService.spawnEgg();
    if (eggTypeId == null) return;

    final egg = EggComponent(
      eggTypeId: eggTypeId,
      position: Vector2(
        size.x / 2,
        onTile.position.y + tileHeight / 2,
      ),
      onCollected: _onEggCollected,
    );

    _currentEgg = egg;
    add(egg);
  }

  void _onEggCollected(EggComponent egg) async {
    final pet = await gameService.collectEgg(egg.eggTypeId);
    remove(egg);
    _currentEgg = null;

    if (pet != null) {
      final petDef = gameService.dataManager.getPet(pet.speciesId);
      onEggHatched?.call(egg.eggTypeId, petDef?.name ?? pet.speciesId);
    }
    onStateChanged?.call();
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_paused || _bossTriggered) return;

    // Auto-scroll
    final scrollAmount = scrollSpeed * dt;
    _scrollY += scrollAmount;

    // Move all tiles and eggs upward
    for (final tile in _tiles) {
      tile.position.y -= scrollAmount;
    }
    if (_currentEgg != null) {
      _currentEgg!.position.y -= scrollAmount;
    }

    // Remove tiles that scrolled off top
    while (_tiles.isNotEmpty && _tiles.first.position.y + tileHeight < -50) {
      final old = _tiles.removeAt(0);
      remove(old);
    }

    // Remove egg if scrolled off
    if (_currentEgg != null && _currentEgg!.position.y < -100) {
      remove(_currentEgg!);
      _currentEgg = null;
    }

    // Add new tiles at bottom
    while (_tiles.isEmpty ||
        _tiles.last.position.y < size.y + tileHeight) {
      _addNewTile();
    }

    // Check boss condition
    if (gameService.shouldStartBossBattle() && !_bossTriggered) {
      _bossTriggered = true;
      onBossReady?.call();
    }
  }

  void pauseScrolling() {
    _paused = true;
  }

  void resumeScrolling() {
    _paused = false;
  }

  /// Called after defeating boss or choosing to continue after loss
  void changeWorld() {
    // Remove all current objects
    for (final tile in _tiles) {
      remove(tile);
    }
    _tiles.clear();
    if (_currentEgg != null) {
      remove(_currentEgg!);
      _currentEgg = null;
    }

    _scrollY = 0;
    _bossTriggered = false;

    _initTileGenerator();
    _generateInitialTiles();
    _paused = false;
    onStateChanged?.call();
  }

  /// Reset after boss loss (restart same world scroll)
  void resetAfterBossLoss() {
    for (final tile in _tiles) {
      remove(tile);
    }
    _tiles.clear();
    if (_currentEgg != null) {
      remove(_currentEgg!);
      _currentEgg = null;
    }

    _scrollY = 0;
    _bossTriggered = false;
    _tileCount = 0;

    _initTileGenerator();
    _generateInitialTiles();
    _paused = false;
    onStateChanged?.call();
  }
}
