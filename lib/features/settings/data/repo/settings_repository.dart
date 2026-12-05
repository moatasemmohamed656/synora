import 'package:firebase_database/firebase_database.dart';

class SettingsRepository {
  SettingsRepository({required this.uid, FirebaseDatabase? database})
      : _db = database ?? FirebaseDatabase.instance;

  final String uid;
  final FirebaseDatabase _db;

  Stream<Map<dynamic, dynamic>?> watchDevices() {
    return _db.ref('devices').onValue.map((event) {
      final value = event.snapshot.value;
      return value is Map ? value : null;
    });
  }

  Stream<Map<dynamic, dynamic>?> watchUser() {
    return _db.ref('users/$uid').onValue.map((event) {
      final value = event.snapshot.value;
      return value is Map ? value : null;
    });
  }

  // path example: "climate/settings/fanAutoEnabled"
  Future<void> setDeviceSetting(String path, bool value) =>
      _db.ref('devices/$path').set(value);

  Future<void> setWarnings(bool value) =>
      _db.ref('users/$uid/prefs/warningsEnabled').set(value);
}