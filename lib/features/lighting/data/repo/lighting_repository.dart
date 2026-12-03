import 'package:firebase_database/firebase_database.dart';
import 'package:synora/features/lighting/data/model/lighting_model.dart';


class LightingRepository {
  LightingRepository({FirebaseDatabase? database})
      : _ref = (database ?? FirebaseDatabase.instance).ref('devices/lighting');

  final DatabaseReference _ref;

  Stream<LightingModel> watchLighting() {
    return _ref.onValue.map(
      (event) => LightingModel.fromMap(event.snapshot.value as Map?),
    );
  }

  Future<void> setLedCommand(String value) =>
      _ref.child('commands/led').set(value);

  Future<void> setLightThreshold(double value) =>
      _ref.child('settings/lightThresholdLux').set(value);
}