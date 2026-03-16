import 'package:isar/isar.dart';

part 'player_profile.g.dart';

@collection
class PlayerProfile {
  Id id = 1;
  int currentWorld = 1;
  int saveVersion = 1;
  int bossesDefeated = 0;
  int totalEggsCollected = 0;
  int currentWorldDistance = 0;
}
