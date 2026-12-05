import 'package:firebase_database/firebase_database.dart';
import 'package:synora/features/motion/data/model/motion_model.dart';


class MotionRepository {
  MotionRepository({FirebaseDatabase? database})
      : _ref = (database ?? FirebaseDatabase.instance).ref('devices/motion');

  final DatabaseReference _ref;

  Stream<MotionModel> watchMotion() {
    return _ref.onValue.map(
      (event) => MotionModel.fromMap(event.snapshot.value as Map?),
    );
  }

  Stream<List<MotionEvent>> watchEvents() {
    return _ref.child('events').orderByKey().limitToLast(10).onValue.map((event) {
      final raw = event.snapshot.value;
      if (raw is! Map) return <MotionEvent>[];
      final events = raw.entries
          .map((e) => MotionEvent.fromEntry(e.key.toString(), e.value))
          .toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return events;
    });
  }

  Future<void> setArmed(bool value) => _ref.child('settings/armed').set(value);

  Future<void> setLightOnMotion(bool value) =>
      _ref.child('settings/lightOnMotion').set(value);

  Future<void> setHoldMinutes(int value) =>
      _ref.child('settings/lightHoldMinutes').set(value);
}