import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:synora/features/climate/data/model/climate_model.dart';

class ClimateRepository {
  ClimateRepository({FirebaseDatabase? database})
    : _ref = (database ?? FirebaseDatabase.instance).ref('devices/climate');

  final DatabaseReference _ref;

  /// Emits a new model every time anything under /devices/climate changes.
  Stream<ClimateModel> watchClimate() {
    return _ref.onValue.map((event) {
      debugPrint('Climate raw: ${event.snapshot.value}');
      return ClimateModel.fromMap(event.snapshot.value as Map?);
    });
  }

  /// Writes the fan command ('ON', 'OFF' or 'AUTO').
  Future<void> setFanCommand(String value) {
    return _ref.child('commands/fan').set(value);
  }

  /// Writes the temperature threshold that turns the fan on.
  Future<void> setFanThreshold(double value) {
    return _ref.child('settings/fanThresholdC').set(value);
  }
}
