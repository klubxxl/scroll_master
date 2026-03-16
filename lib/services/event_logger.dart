import 'package:isar/isar.dart';
import '../models/event_log_entry.dart';
import '../utils/constants.dart';

class EventLogger {
  final Isar _isar;

  EventLogger(this._isar);

  Future<void> log(String eventType, Map<String, dynamic> details) async {
    final entry = EventLogEntry()
      ..timestamp = DateTime.now()
      ..eventType = eventType
      ..details = details.toString();

    await _isar.writeTxn(() async {
      await _isar.eventLogEntrys.put(entry);

      // Trim old entries if over limit
      final count = await _isar.eventLogEntrys.count();
      if (count > maxEventLogEntries) {
        final oldest = await _isar.eventLogEntrys
            .where()
            .sortByTimestamp()
            .limit(count - maxEventLogEntries)
            .findAll();
        final ids = oldest.map((e) => e.id).toList();
        await _isar.eventLogEntrys.deleteAll(ids);
      }
    });

    print('[EVENT] $eventType: $details');
  }

  Future<List<EventLogEntry>> getRecentEvents(int count) async {
    return await _isar.eventLogEntrys
        .where()
        .sortByTimestampDesc()
        .limit(count)
        .findAll();
  }
}
