import 'package:isar/isar.dart';

part 'event_log_entry.g.dart';

@collection
class EventLogEntry {
  Id id = Isar.autoIncrement;
  DateTime timestamp = DateTime.now();
  String eventType = '';
  String details = '';
}
