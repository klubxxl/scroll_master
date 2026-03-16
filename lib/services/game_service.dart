import 'dart:async';
import 'dart:math';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/player_profile.dart';
import '../models/wallet.dart';
import '../models/pet_instance.dart';
import '../models/egg_instance.dart';
import '../models/item_instance.dart';
import '../models/event_log_entry.dart';
import '../utils/constants.dart';
import 'data_manager.dart';
import 'event_logger.dart';

class BattleResult {
  final bool won;
  final int rewardCoins;
  final String? rewardEgg;
  final String bossName;

  BattleResult({
    required this.won,
    this.rewardCoins = 0,
    this.rewardEgg,
    required this.bossName,
  });
}

class LocalAuthoritativeGameService {
  static final LocalAuthoritativeGameService _instance =
      LocalAuthoritativeGameService._internal();
  factory LocalAuthoritativeGameService() => _instance;
  LocalAuthoritativeGameService._internal();

  late Isar _isar;
  late DataManager dataManager;
  late EventLogger eventLogger;

  PlayerProfile? _profile;
  Wallet? _wallet;
  List<PetInstance> playerPets = [];

  bool inBattle = false;
  bool _initialized = false;
  int distanceTraveled = 0;

  final _stateController = StreamController<String>.broadcast();
  Stream<String> get stateStream => _stateController.stream;

  PlayerProfile get profile => _profile!;
  Wallet get wallet => _wallet!;
  bool get isInitialized => _initialized;

  WorldDef? get currentWorldDef => dataManager.getWorld(_profile?.currentWorld ?? 1);

  Future<void> initialize() async {
    if (_initialized) return;

    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [
        PlayerProfileSchema,
        WalletSchema,
        PetInstanceSchema,
        EggInstanceSchema,
        ItemInstanceSchema,
        EventLogEntrySchema,
      ],
      directory: dir.path,
    );

    dataManager = DataManager();
    await dataManager.loadAll();

    eventLogger = EventLogger(_isar);

    await _loadOrCreateProfile();
    await _checkMigration();

    _initialized = true;
    print('[GameService] Initialized. World: ${_profile!.currentWorld}, '
        'Pets: ${playerPets.length}, Coins: ${_wallet!.coins}');
  }

  Future<void> _loadOrCreateProfile() async {
    _profile = await _isar.playerProfiles.get(1);
    if (_profile == null) {
      _profile = PlayerProfile();
      _wallet = Wallet();
      await _isar.writeTxn(() async {
        await _isar.playerProfiles.put(_profile!);
        await _isar.wallets.put(_wallet!);
      });
      print('[GameService] Created new profile');
    } else {
      _wallet = await _isar.wallets.get(1);
      if (_wallet == null) {
        _wallet = Wallet();
        await _isar.writeTxn(() async {
          await _isar.wallets.put(_wallet!);
        });
      }
    }

    playerPets = await _isar.petInstances.where().findAll();
    distanceTraveled = _profile!.currentWorldDistance;
  }

  Future<void> _checkMigration() async {
    if (_profile!.saveVersion < saveVersion) {
      // Migration from version 1 to current
      // Currently at version 1, no migration needed
      _profile!.saveVersion = saveVersion;
      await _isar.writeTxn(() async {
        await _isar.playerProfiles.put(_profile!);
      });
      print('[GameService] Migrated save to version $saveVersion');
    }
  }

  /// Determine which egg type to spawn in the current world
  String? spawnEgg() {
    final world = currentWorldDef;
    if (world == null || world.eggTypes.isEmpty) return null;

    final random = Random();
    final eggTypeId = world.eggTypes[random.nextInt(world.eggTypes.length)];
    print('[GameService] Spawning egg: $eggTypeId');
    return eggTypeId;
  }

  /// Collect an egg and immediately hatch it
  Future<PetInstance?> collectEgg(String eggTypeId) async {
    _profile!.totalEggsCollected++;
    await eventLogger.log('EggCollected', {
      'eggType': eggTypeId,
      'world': _profile!.currentWorld,
    });

    // Immediate hatch
    final pet = await hatchEgg(eggTypeId);
    await _saveProfile();
    _stateController.add('egg_collected');
    return pet;
  }

  /// Hatch an egg into a pet
  Future<PetInstance?> hatchEgg(String eggTypeId) async {
    final eggDef = dataManager.getEgg(eggTypeId);
    if (eggDef == null) {
      print('[GameService] Unknown egg type: $eggTypeId');
      return null;
    }

    // Pick a pet species based on probabilities
    final random = Random();
    String speciesId = eggDef.possiblePets.first;
    final roll = random.nextDouble();
    double cumulative = 0;
    for (int i = 0; i < eggDef.possiblePets.length; i++) {
      cumulative += (i < eggDef.probabilities.length)
          ? eggDef.probabilities[i]
          : (1.0 / eggDef.possiblePets.length);
      if (roll <= cumulative) {
        speciesId = eggDef.possiblePets[i];
        break;
      }
    }

    final petDef = dataManager.getPet(speciesId);
    if (petDef == null) {
      print('[GameService] Unknown pet species: $speciesId');
      return null;
    }

    final newPet = PetInstance()
      ..speciesId = speciesId
      ..level = 1
      ..attack = petDef.baseAttack
      ..health = petDef.baseHealth;

    await _isar.writeTxn(() async {
      await _isar.petInstances.put(newPet);
    });
    playerPets.add(newPet);

    await eventLogger.log('EggHatched', {
      'petSpecies': speciesId,
      'petName': petDef.name,
      'eggType': eggTypeId,
    });

    print('[GameService] Hatched ${petDef.name} (Lv.1) from $eggTypeId');
    _stateController.add('pet_hatched');
    return newPet;
  }

  /// Merge two pets of the same species and level
  Future<PetInstance?> mergePets(PetInstance p1, PetInstance p2) async {
    // Validate
    if (p1.speciesId != p2.speciesId) {
      print('[GameService] Cannot merge: different species');
      return null;
    }
    if (p1.level != p2.level) {
      print('[GameService] Cannot merge: different levels');
      return null;
    }
    if (p1.id == p2.id) {
      print('[GameService] Cannot merge: same pet');
      return null;
    }

    final petDef = dataManager.getPet(p1.speciesId);
    if (petDef == null) return null;

    final newLevel = p1.level + 1;
    final newPet = PetInstance()
      ..speciesId = p1.speciesId
      ..level = newLevel
      ..attack = petDef.attackAtLevel(newLevel)
      ..health = petDef.healthAtLevel(newLevel);

    await _isar.writeTxn(() async {
      await _isar.petInstances.delete(p1.id);
      await _isar.petInstances.delete(p2.id);
      await _isar.petInstances.put(newPet);
    });

    playerPets.removeWhere((p) => p.id == p1.id || p.id == p2.id);
    playerPets.add(newPet);

    await eventLogger.log('PetMerged', {
      'species': p1.speciesId,
      'newLevel': newLevel,
    });

    print('[GameService] Merged ${petDef.name} -> Lv.$newLevel');
    _stateController.add('pet_merged');
    return newPet;
  }

  /// Find merge pairs: returns list of (pet, matchCount) for pets that have at least one pair
  List<(PetInstance, int)> findMergePairs() {
    final groups = <String, List<PetInstance>>{};
    for (final pet in playerPets) {
      final key = '${pet.speciesId}_${pet.level}';
      groups.putIfAbsent(key, () => []).add(pet);
    }
    final result = <(PetInstance, int)>[];
    for (final group in groups.values) {
      if (group.length >= 2) {
        for (final pet in group) {
          result.add((pet, group.length));
        }
      }
    }
    return result;
  }

  /// Update distance traveled and check if boss should appear
  void onTileGenerated() {
    distanceTraveled++;
    _profile!.currentWorldDistance = distanceTraveled;
  }

  /// Check if conditions for boss battle are met
  bool shouldStartBossBattle() {
    if (inBattle) return false;
    final world = currentWorldDef;
    if (world == null) return false;
    return distanceTraveled >= world.tilesToBoss;
  }

  /// Start boss battle
  Future<BattleResult> performBattle() async {
    inBattle = true;
    final world = currentWorldDef;
    if (world == null) {
      inBattle = false;
      return BattleResult(won: false, bossName: 'Unknown');
    }

    final bossDef = dataManager.getBoss(world.bossId);
    if (bossDef == null) {
      inBattle = false;
      return BattleResult(won: false, bossName: 'Unknown');
    }

    await eventLogger.log('BossEncounter', {
      'bossId': bossDef.id,
      'bossName': bossDef.name,
      'world': world.id,
    });

    // Calculate total pet power
    int totalAttack = 0;
    for (final pet in playerPets) {
      totalAttack += pet.attack;
    }

    // Simple battle: compare total attack vs boss HP
    final won = totalAttack >= bossDef.hp;

    final result = BattleResult(
      won: won,
      rewardCoins: won ? bossDef.rewardCoins : 0,
      rewardEgg: won ? bossDef.rewardEgg : null,
      bossName: bossDef.name,
    );

    await completeBattle(result);
    return result;
  }

  /// Complete the battle and apply results
  Future<void> completeBattle(BattleResult result) async {
    if (result.won) {
      // Add reward coins
      _wallet!.coins += result.rewardCoins;

      // Advance to next world
      final nextWorldId = _profile!.currentWorld + 1;
      final nextWorld = dataManager.getWorld(nextWorldId);
      if (nextWorld != null) {
        _profile!.currentWorld = nextWorldId;
      }
      // If no next world exists, stay at current (player has beaten all worlds)

      _profile!.bossesDefeated++;
      distanceTraveled = 0;
      _profile!.currentWorldDistance = 0;

      await _isar.writeTxn(() async {
        await _isar.playerProfiles.put(_profile!);
        await _isar.wallets.put(_wallet!);
      });

      // Hatch reward egg if any
      if (result.rewardEgg != null) {
        await hatchEgg(result.rewardEgg!);
      }

      await eventLogger.log('BossDefeated', {
        'bossName': result.bossName,
        'world': _profile!.currentWorld - 1,
        'rewardCoins': result.rewardCoins,
      });

      print('[GameService] Boss defeated! Advanced to world ${_profile!.currentWorld}');
    } else {
      // Reset distance so player can grind more
      distanceTraveled = 0;
      _profile!.currentWorldDistance = 0;
      await _saveProfile();

      await eventLogger.log('BossLost', {
        'bossName': result.bossName,
        'world': _profile!.currentWorld,
      });

      print('[GameService] Boss fight lost. Keep grinding!');
    }

    inBattle = false;
    _stateController.add('battle_complete');
  }

  /// Get total power of all pets
  int getTotalPower() {
    int total = 0;
    for (final pet in playerPets) {
      total += pet.attack;
    }
    return total;
  }

  /// Add coins
  Future<void> gainCoins(int amount) async {
    _wallet!.coins += amount;
    await _isar.writeTxn(() async {
      await _isar.wallets.put(_wallet!);
    });
    _stateController.add('coins_changed');
  }

  Future<void> _saveProfile() async {
    await _isar.writeTxn(() async {
      await _isar.playerProfiles.put(_profile!);
    });
  }

  Future<void> saveGame() async {
    _profile!.currentWorldDistance = distanceTraveled;
    await _isar.writeTxn(() async {
      await _isar.playerProfiles.put(_profile!);
      await _isar.wallets.put(_wallet!);
    });
    print('[GameService] Game saved');
  }

  void dispose() {
    _stateController.close();
  }
}
