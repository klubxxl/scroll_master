import 'package:isar/isar.dart';

part 'item_instance.g.dart';

@collection
class ItemInstance {
  Id id = Isar.autoIncrement;
  String itemId = '';
  int quantity = 1;
}
