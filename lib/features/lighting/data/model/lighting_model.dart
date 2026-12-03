class LightingModel {
  const LightingModel({
    this.lightLevel,
    this.ledCommand,
    this.lightThresholdLux,
    this.lastSeen,
  });

  final double? lightLevel;
  final String? ledCommand;
  final double? lightThresholdLux;
  final int? lastSeen;

  factory LightingModel.fromMap(Map<dynamic, dynamic>? root) {
    final sensors = _asMap(root?['sensors']);
    final commands = _asMap(root?['commands']);
    final settings = _asMap(root?['settings']);
    final status = _asMap(root?['status']);

    return LightingModel(
      lightLevel: _toDouble(sensors['lightLevel']),
      ledCommand: commands['led'] as String?,
      lightThresholdLux: _toDouble(settings['lightThresholdLux']),
      lastSeen: _toInt(status['lastSeen']),
    );
  }

  static Map<dynamic, dynamic> _asMap(Object? value) =>
      value is Map ? value : const {};

  static double? _toDouble(Object? value) => value is num ? value.toDouble() : null;

  static int? _toInt(Object? value) => value is num ? value.toInt() : null;
}