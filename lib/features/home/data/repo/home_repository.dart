import 'package:firebase_database/firebase_database.dart';

class HomeRepository {
  HomeRepository({FirebaseDatabase? database})
      : _ref = (database ?? FirebaseDatabase.instance).ref('devices');

  final DatabaseReference _ref;

  Stream<Map<dynamic, dynamic>?> watchDevices() {
    return _ref.onValue.map((event) {
      final value = event.snapshot.value;
      return value is Map ? value : null;
    });
  }
}