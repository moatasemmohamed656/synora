import 'package:firebase_database/firebase_database.dart';
import 'package:synora/features/access/data/model/access_model.dart';


class AccessRepository {
  AccessRepository({FirebaseDatabase? database})
      : _ref = (database ?? FirebaseDatabase.instance).ref('devices/access');

  final DatabaseReference _ref;

  Stream<AccessModel> watchAccess() {
    return _ref.onValue.map(
      (event) => AccessModel.fromMap(event.snapshot.value as Map?),
    );
  }

  Stream<List<AccessEvent>> watchEvents() {
    return _ref
        .child('events')
        .orderByKey()
        .limitToLast(10)
        .onValue
        .map((event) {
      final raw = event.snapshot.value;
      if (raw is! Map) return <AccessEvent>[];
      final events = raw.entries
          .map((e) => AccessEvent.fromEntry(e.key.toString(), e.value))
          .toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return events;
    });
  }

  // value: "LOCK" or "UNLOCK"
  Future<void> sendLockCommand(String value) =>
      _ref.child('commands/lock').set(value);

  Future<void> setAutoLock(bool value) =>
      _ref.child('settings/autoLock').set(value);

  Future<void> setAutoLockDelay(int seconds) =>
      _ref.child('settings/autoLockDelaySec').set(seconds);
}