import 'package:isar/isar.dart';

part 'pet_instance.g.dart';

@collection
class PetInstance {
  Id id = Isar.autoIncrement;
  String speciesId = '';
  int level = 1;
  int attack = 0;
  int health = 0;
}
