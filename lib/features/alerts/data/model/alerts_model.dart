import 'package:synora/features/access/data/model/access_model.dart';
import 'package:synora/features/motion/data/model/motion_model.dart';
import 'package:synora/features/safety/data/model/safety_model.dart';
import 'package:synora/features/climate/data/model/climate_model.dart';
import 'package:synora/features/lighting/data/model/lighting_model.dart';



enum AlertSeverity { critical, warning }

class AlertItem {
  const AlertItem({
    required this.severity,
    required this.module,
    required this.title,
    required this.subtitle,
  });

  final AlertSeverity severity;
  final String module;
  final String title;
  final String subtitle;
}

class AlertEvent {
  const AlertEvent({
    required this.module,
    required this.text,
    required this.timestamp,
  });

  final String module;
  final String text;
  final int timestamp;

  String get hourMinute {
    final time = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }
}

class AlertsModel {
  const AlertsModel({required this.active, required this.events});

  final List<AlertItem> active;
  final List<AlertEvent> events;

  static const _modules = {
    'climate': 'Climate',
    'lighting': 'Lighting',
    'motion': 'Motion',
    'safety': 'Safety',
    'access': 'Access',
  };

  factory AlertsModel.fromMaps({
    Map<dynamic, dynamic>? devices,
    Map<dynamic, dynamic>? user,
    required DateTime now,
  }) {
    final nowSec = now.millisecondsSinceEpoch ~/ 1000;
    bool online(int? lastSeen) => lastSeen != null && nowSec - lastSeen < 60;

    final warningsEnabled =
        _section(_section(user, 'prefs'), '')['warningsEnabled'] as bool? ??
            _section(user, 'prefs')['warningsEnabled'] as bool? ??
            true;

    final climate = ClimateModel.fromMap(_section(devices, 'climate'));
    final lighting = LightingModel.fromMap(_section(devices, 'lighting'));
    final motion = MotionModel.fromMap(_section(devices, 'motion'));
    final safety = SafetyModel.fromMap(_section(devices, 'safety'));
    final access = AccessModel.fromMap(_section(devices, 'access'));

    final all = <AlertItem>[];

    // High temperature (critical)
    final temp = climate.temperature;
    final tempLimit = climate.fanThresholdC ?? 35;
    if (temp != null && temp > tempLimit) {
      all.add(AlertItem(
        severity: AlertSeverity.critical,
        module: 'Climate',
        title: 'High temperature',
        subtitle: '${temp.toStringAsFixed(1)}°C · above ${tempLimit.round()}°C',
      ));
    }

    // Motion while armed (warning)
    if (motion.detected == true && (motion.armed ?? true)) {
      all.add(AlertItem(
        severity: AlertSeverity.warning,
        module: 'Motion',
        title: 'Motion while armed',
        subtitle: motion.room ?? 'Unknown room',
      ));
    }

    // Safety (critical)
    if (safety.flameDetected == true) {
      all.add(const AlertItem(
        severity: AlertSeverity.critical,
        module: 'Safety',
        title: 'Flame detected',
        subtitle: 'Check the safety module now',
      ));
    }

    final gas = safety.gasRaw;
    final gasLimit = safety.gasThreshold ?? 1600;
    if (gas != null && gas >= gasLimit) {
      all.add(AlertItem(
        severity: AlertSeverity.critical,
        module: 'Safety',
        title: 'Gas level high',
        subtitle: '${gas.round()} raw · limit ${gasLimit.round()}',
      ));
    }

    if (safety.alarmState == 'ALARM') {
      all.add(const AlertItem(
        severity: AlertSeverity.critical,
        module: 'Safety',
        title: 'Alarm active',
        subtitle: 'Buzzer is sounding',
      ));
    }

    // Offline modules (warning)
    final lastSeenByModule = <String, int?>{
      'Climate': climate.lastSeen,
      'Lighting': lighting.lastSeen,
      'Motion': motion.lastSeen,
      'Safety': safety.lastSeen,
      'Access': access.lastSeen,
    };
    lastSeenByModule.forEach((name, lastSeen) {
      if (!online(lastSeen)) {
        all.add(AlertItem(
          severity: AlertSeverity.warning,
          module: name,
          title: '$name offline',
          subtitle: 'No update in the last minute',
        ));
      }
    });

    final active = all
        .where((a) => warningsEnabled || a.severity == AlertSeverity.critical)
        .toList();

    // Recent events from every module
    final events = <AlertEvent>[];
    _modules.forEach((key, label) {
      final raw = _section(devices, key)['events'];
      if (raw is! Map) return;
      raw.forEach((eventKey, value) {
        final map = value is Map ? value : const {};
        final text = (map['text'] ?? map['room'])?.toString() ?? 'Event';
        events.add(AlertEvent(
          module: label,
          text: text,
          timestamp: int.tryParse(eventKey.toString()) ?? 0,
        ));
      });
    });
    events.sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return AlertsModel(active: active, events: events.take(20).toList());
  }

  static Map<dynamic, dynamic> _section(Map<dynamic, dynamic>? root, String key) {
    final value = root?[key];
    return value is Map ? value : const {};
  }
}