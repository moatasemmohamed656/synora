class SafetyModel {
  const SafetyModel({
    this.gasRaw,
    this.flameDetected,
    this.alarmState,
    this.gasThreshold,
    this.ventilationAuto,
    this.lastSeen,
  });

  final double? gasRaw;
  final bool? flameDetected;
  final String? alarmState;
  final double? gasThreshold;
  final bool? ventilationAuto;
  final int? lastSeen;

  factory SafetyModel.fromMap(Map<dynamic, dynamic>? root) {
    final sensors = _asMap(root?['sensors']);
    final status = _asMap(root?['status']);
    final settings = _asMap(root?['settings']);

    return SafetyModel(
      gasRaw: _toDouble(sensors['gasRaw']),
      flameDetected: sensors['flameDetected'] as bool?,
      alarmState: status['alarmState'] as String?,
      gasThreshold: _toDouble(settings['gasThreshold']),
      ventilationAuto: settings['ventilationAuto'] as bool?,
      lastSeen: _toInt(status['lastSeen']),
    );
  }

  static Map<dynamic, dynamic> _asMap(Object? value) =>
      value is Map ? value : const {};

  static double? _toDouble(Object? value) =>
      value is num ? value.toDouble() : null;

  static int? _toInt(Object? value) => value is num ? value.toInt() : null;
}

class SafetyEvent {
  const SafetyEvent({required this.timestamp, required this.text});

  final int timestamp;
  final String text;

  factory SafetyEvent.fromEntry(String key, Object? value) {
    final map = value is Map ? value : const {};
    return SafetyEvent(
      timestamp: int.tryParse(key) ?? 0,
      text: map['text'] as String? ?? 'Unknown event',
    );
  }

  String get hourMinute {
    final time = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }
}