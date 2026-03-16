import 'package:isar/isar.dart';

part 'egg_instance.g.dart';

@collection
class EggInstance {
  Id id = Isar.autoIncrement;
  String eggTypeId = '';
  DateTime collectedAt = DateTime.now();
}
