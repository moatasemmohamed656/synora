import 'package:synora/features/settings/data/model/settings_model.dart';

class SettingsState {
  const SettingsState({this.data, this.errorMessage});

  final SettingsModel? data;
  final String? errorMessage;
}