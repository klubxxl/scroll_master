import 'dart:convert';
import 'package:flutter/services.dart';

class WorldDef {
  final int id;
  final String name;
  final String theme;
  final int bossId;
  final int tilesToBoss;
  final List<String> eggTypes;
  final String colorTop;
  final String colorBottom;

  WorldDef({
    required this.id,
    required this.name,
    required this.theme,
    required this.bossId,
    required this.tilesToBoss,
    required this.eggTypes,
    required this.colorTop,
    required this.colorBottom,
  });

  factory WorldDef.fromJson(Map<String, dynamic> json) {
    return WorldDef(
      id: json['id'] as int,
      name: json['name'] as String,
      theme: json['theme'] as String,
      bossId: json['bossId'] as int,
      tilesToBoss: json['tilesToBoss'] as int,
      eggTypes: List<String>.from(json['eggTypes'] as List),
      colorTop: json['colorTop'] as String,
      colorBottom: json['colorBottom'] as String,
    );
  }
}

class EggDef {
  final String id;
  final String name;
  final String rarity;
  final int hatchTime;
  final List<String> possiblePets;
  final List<double> probabilities;

  EggDef({
    required this.id,
    required this.name,
    required this.rarity,
    required this.hatchTime,
    required this.possiblePets,
    required this.probabilities,
  });

  factory EggDef.fromJson(Map<String, dynamic> json) {
    return EggDef(
      id: json['id'] as String,
      name: json['name'] as String,
      rarity: json['rarity'] as String,
      hatchTime: json['hatchTime'] as int? ?? 0,
      possiblePets: List<String>.from(json['possiblePets'] as List),
      probabilities: List<double>.from(
        (json['probabilities'] as List).map((e) => (e as num).toDouble()),
      ),
    );
  }
}

class PetDef {
  final String id;
  final String name;
  final int baseAttack;
  final int baseHealth;
  final int attackGrowth;
  final int healthGrowth;

  PetDef({
    required this.id,
    required this.name,
    required this.baseAttack,
    required this.baseHealth,
    required this.attackGrowth,
    required this.healthGrowth,
  });

  factory PetDef.fromJson(Map<String, dynamic> json) {
    return PetDef(
      id: json['id'] as String,
      name: json['name'] as String,
      baseAttack: json['baseAttack'] as int,
      baseHealth: json['baseHealth'] as int,
      attackGrowth: json['attackGrowth'] as int? ?? 0,
      healthGrowth: json['healthGrowth'] as int? ?? 0,
    );
  }

  int attackAtLevel(int level) => baseAttack + (level - 1) * attackGrowth;
  int healthAtLevel(int level) => baseHealth + (level - 1) * healthGrowth;
}

class BossDef {
  final int id;
  final String name;
  final int worldId;
  final int hp;
  final int attack;
  final int rewardCoins;
  final String? rewardEgg;

  BossDef({
    required this.id,
    required this.name,
    required this.worldId,
    required this.hp,
    required this.attack,
    required this.rewardCoins,
    this.rewardEgg,
  });

  factory BossDef.fromJson(Map<String, dynamic> json) {
    return BossDef(
      id: json['id'] as int,
      name: json['name'] as String,
      worldId: json['worldId'] as int,
      hp: json['hp'] as int,
      attack: json['attack'] as int,
      rewardCoins: json['rewardCoins'] as int,
      rewardEgg: json['rewardEgg'] as String?,
    );
  }
}

class DataManager {
  List<WorldDef> worlds = [];
  List<EggDef> eggs = [];
  List<PetDef> pets = [];
  List<BossDef> bosses = [];

  Map<String, EggDef> _eggMap = {};
  Map<String, PetDef> _petMap = {};
  Map<int, WorldDef> _worldMap = {};
  Map<int, BossDef> _bossMap = {};

  EggDef? getEgg(String id) => _eggMap[id];
  PetDef? getPet(String id) => _petMap[id];
  WorldDef? getWorld(int id) => _worldMap[id];
  BossDef? getBoss(int id) => _bossMap[id];

  Future<void> loadAll() async {
    try {
      final worldsJson = await rootBundle.loadString('assets/data/worlds.json');
      final worldsList = jsonDecode(worldsJson) as List;
      worlds = worldsList.map((e) => WorldDef.fromJson(e)).toList();
      _worldMap = {for (var w in worlds) w.id: w};

      final eggsJson = await rootBundle.loadString('assets/data/eggs.json');
      final eggsList = jsonDecode(eggsJson) as List;
      eggs = eggsList.map((e) => EggDef.fromJson(e)).toList();
      _eggMap = {for (var e in eggs) e.id: e};

      final petsJson = await rootBundle.loadString('assets/data/pets.json');
      final petsList = jsonDecode(petsJson) as List;
      pets = petsList.map((e) => PetDef.fromJson(e)).toList();
      _petMap = {for (var p in pets) p.id: p};

      final battleJson = await rootBundle.loadString('assets/data/battle.json');
      final battleList = jsonDecode(battleJson) as List;
      bosses = battleList.map((e) => BossDef.fromJson(e)).toList();
      _bossMap = {for (var b in bosses) b.id: b};

      print('[DataManager] Loaded ${worlds.length} worlds, ${eggs.length} eggs, '
          '${pets.length} pets, ${bosses.length} bosses');
    } catch (e) {
      print('[DataManager] Error loading data: $e');
    }
  }
}
