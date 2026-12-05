class AccessModel {
  const AccessModel({
    this.lockState,
    this.distanceCm,
    this.autoLock,
    this.autoLockDelaySec,
    this.lastSeen,
  });

  final String? lockState;
  final double? distanceCm;
  final bool? autoLock;
  final int? autoLockDelaySec;
  final int? lastSeen;

  factory AccessModel.fromMap(Map<dynamic, dynamic>? root) {
    final sensors = _asMap(root?['sensors']);
    final status = _asMap(root?['status']);
    final settings = _asMap(root?['settings']);

    return AccessModel(
      lockState: status['lockState'] as String?,
      distanceCm: _toDouble(sensors['distanceCm']),
      autoLock: settings['autoLock'] as bool?,
      autoLockDelaySec: _toInt(settings['autoLockDelaySec']),
      lastSeen: _toInt(status['lastSeen']),
    );
  }

  static Map<dynamic, dynamic> _asMap(Object? value) =>
      value is Map ? value : const {};

  static double? _toDouble(Object? value) =>
      value is num ? value.toDouble() : null;

  static int? _toInt(Object? value) => value is num ? value.toInt() : null;
}

class AccessEvent {
  const AccessEvent({required this.timestamp, required this.text});

  final int timestamp;
  final String text;

  factory AccessEvent.fromEntry(String key, Object? value) {
    final map = value is Map ? value : const {};
    return AccessEvent(
      timestamp: int.tryParse(key) ?? 0,
      text: map['text'] as String? ?? 'Unknown event',
    );
  }

  // Formats epoch seconds as HH:mm in local time.
  String get hourMinute {
    final time = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }
}