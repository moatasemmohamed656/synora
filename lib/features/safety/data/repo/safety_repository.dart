import 'package:firebase_database/firebase_database.dart';
import 'package:synora/features/safety/data/model/safety_model.dart';

class SafetyRepository {
  SafetyRepository({FirebaseDatabase? database})
    : _ref = (database ?? FirebaseDatabase.instance).ref('devices/safety');

  final DatabaseReference _ref;

  Stream<SafetyModel> watchSafety() {
    return _ref.onValue.map(
      (event) => SafetyModel.fromMap(event.snapshot.value as Map?),
    );
  }

  Stream<List<SafetyEvent>> watchEvents() {
    return _ref.child('events').orderByKey().limitToLast(10).onValue.map((
      event,
    ) {
      final raw = event.snapshot.value;
      if (raw is! Map) return <SafetyEvent>[];
      final events =
          raw.entries
              .map((e) => SafetyEvent.fromEntry(e.key.toString(), e.value))
              .toList()
            ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return events;
    });
  }

  Future<void> setVentilationAuto(bool value) =>
      _ref.child('settings/ventilationAuto').set(value);

  // The ESP32 sets this back to false after it plays the beep.
  Future<void> testBuzzer() => _ref.child('commands/buzzerTest').set(true);
}
