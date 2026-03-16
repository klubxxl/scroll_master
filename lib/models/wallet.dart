import 'package:isar/isar.dart';

part 'wallet.g.dart';

@collection
class Wallet {
  Id id = 1;
  int coins = 0;
  int gems = 0;
}
