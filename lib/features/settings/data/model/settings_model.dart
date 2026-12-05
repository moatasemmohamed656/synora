class SettingsModel {
  const SettingsModel({
    required this.fanAuto,
    required this.fanThresholdC,
    required this.ledAuto,
    required this.lightThresholdLux,
    required this.motionLight,
    required this.gasAlert,
    required this.gasThreshold,
    required this.warnings,
    required this.role,
  });

  final bool fanAuto;
  final double fanThresholdC;
  final bool ledAuto;
  final double lightThresholdLux;
  final bool motionLight;
  final bool gasAlert;
  final double gasThreshold;
  final bool warnings;
  final String role;

  factory SettingsModel.fromMaps(
    Map<dynamic, dynamic>? devices,
    Map<dynamic, dynamic>? user,
  ) {
    final climate = _section(_section(devices, 'climate'), 'settings');
    final lighting = _section(_section(devices, 'lighting'), 'settings');
    final motion = _section(_section(devices, 'motion'), 'settings');
    final safety = _section(_section(devices, 'safety'), 'settings');
    final prefs = _section(user, 'prefs');

    return SettingsModel(
      fanAuto: climate['fanAutoEnabled'] as bool? ?? true,
      fanThresholdC: _toDouble(climate['fanThresholdC']) ?? 35,
      ledAuto: lighting['ledAutoEnabled'] as bool? ?? true,
      lightThresholdLux: _toDouble(lighting['lightThresholdLux']) ?? 300,
      motionLight: motion['lightOnMotion'] as bool? ?? true,
      gasAlert: safety['gasAlertEnabled'] as bool? ?? true,
      gasThreshold: _toDouble(safety['gasThreshold']) ?? 1600,
      warnings: prefs['warningsEnabled'] as bool? ?? true,
      role: user?['role'] as String? ?? 'Member',
    );
  }

  static Map<dynamic, dynamic> _section(Map<dynamic, dynamic>? root, String key) {
    final value = root?[key];
    return value is Map ? value : const {};
  }

  static double? _toDouble(Object? value) => value is num ? value.toDouble() : null;
}