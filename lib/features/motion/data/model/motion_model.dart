class MotionModel {
  const MotionModel({
    this.detected,
    this.lastMotionAt,
    this.room,
    this.armed,
    this.lightOnMotion,
    this.holdMinutes,
    this.lastSeen,
  });

  final bool? detected;
  final int? lastMotionAt;
  final String? room;
  final bool? armed;
  final bool? lightOnMotion;
  final int? holdMinutes;
  final int? lastSeen;

  factory MotionModel.fromMap(Map<dynamic, dynamic>? root) {
    final sensors = _asMap(root?['sensors']);
    final settings = _asMap(root?['settings']);
    final status = _asMap(root?['status']);

    return MotionModel(
      detected: sensors['motion'] as bool?,
      lastMotionAt: _toInt(sensors['lastMotionAt']),
      room: sensors['room'] as String?,
      armed: settings['armed'] as bool?,
      lightOnMotion: settings['lightOnMotion'] as bool?,
      holdMinutes: _toInt(settings['lightHoldMinutes']),
      lastSeen: _toInt(status['lastSeen']),
    );
  }

  static Map<dynamic, dynamic> _asMap(Object? value) =>
      value is Map ? value : const {};

  static int? _toInt(Object? value) => value is num ? value.toInt() : null;
}

class MotionEvent {
  const MotionEvent({required this.timestamp, required this.room});

  final int timestamp;
  final String room;

  factory MotionEvent.fromEntry(String key, Object? value) {
    final map = value is Map ? value : const {};
    return MotionEvent(
      timestamp: int.tryParse(key) ?? 0,
      room: map['room'] as String? ?? 'Unknown',
    );
  }
}

// Formats epoch seconds as HH:mm in local time.
String formatHourMinute(int seconds) {
  final time = DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
  return '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';
}