import 'package:synora/features/access/data/model/access_model.dart';
import 'package:synora/features/motion/data/model/motion_model.dart';
import 'package:synora/features/safety/data/model/safety_model.dart';
import 'package:synora/features/climate/data/model/climate_model.dart';
import 'package:synora/features/lighting/data/model/lighting_model.dart';

// One room card: text to show, whether it is online, and whether it is in alert.

class ModuleSummary {
  const ModuleSummary({
    required this.value,
    required this.subtitle,
    required this.online,
    required this.alert,
  });

  final String value;
  final String subtitle;
  final bool online;
  final bool alert;
}

class HomeSummary {
  const HomeSummary({
    required this.climate,
    required this.lighting,
    required this.motion,
    required this.safety,
    required this.access,
  });

  final ModuleSummary climate;
  final ModuleSummary lighting;
  final ModuleSummary motion;
  final ModuleSummary safety;
  final ModuleSummary access;

  List<ModuleSummary> get all => [climate, lighting, motion, safety, access];

  int get onlineCount => all.where((m) => m.online).length;

  int get alertCount => all.where((m) => m.alert).length;

  factory HomeSummary.fromDevices(Map<dynamic, dynamic>? root, DateTime now) {
    final nowSec = now.millisecondsSinceEpoch ~/ 1000;

    // A module is online if it wrote lastSeen in the last 60 seconds.
    bool online(int? lastSeen) => lastSeen != null && nowSec - lastSeen < 60;

    Map<dynamic, dynamic> section(String key) {
      final value = root?[key];
      return value is Map ? value : const {};
    }

    final c = ClimateModel.fromMap(section('climate'));
    final temp = c.temperature;
    final tempThreshold = c.fanThresholdC ?? 35;
    final fanOn = c.fanCommand == 'ON' ||
        (c.fanCommand != 'OFF' && temp != null && temp > tempThreshold);

    final climate = ModuleSummary(
      value: temp == null ? '--°C' : '${temp.toStringAsFixed(1)}°C',
      subtitle: fanOn
          ? 'Fan on · above ${tempThreshold.round()}°'
          : 'Fan off · below ${tempThreshold.round()}°',
      online: online(c.lastSeen),
      alert: temp != null && temp > tempThreshold,
    );

    final l = LightingModel.fromMap(section('lighting'));
    final lux = l.lightLevel;
    final luxThreshold = l.lightThresholdLux ?? 300;
    final ledCommand = l.ledCommand ?? 'AUTO';
    final ledOn = ledCommand == 'ON' ||
        (ledCommand == 'AUTO' && lux != null && lux < luxThreshold);

    final lighting = ModuleSummary(
      value: lux == null ? '-- lux' : '${lux.round()} lux',
      subtitle: 'LED ${ledOn ? 'on' : 'off'} · $ledCommand',
      online: online(l.lastSeen),
      alert: false,
    );

    final mo = MotionModel.fromMap(section('motion'));
    final armed = mo.armed ?? true;
    final detected = mo.detected == true;

    final motion = ModuleSummary(
      value: detected ? 'Detected' : 'Clear',
      subtitle: armed ? 'Armed' : 'Disarmed',
      online: online(mo.lastSeen),
      alert: detected && armed,
    );

    final s = SafetyModel.fromMap(section('safety'));
    final gas = s.gasRaw;
    final gasThreshold = s.gasThreshold ?? 1600;
    final flame = s.flameDetected == true;
    final gasAlert = gas != null && gas >= gasThreshold;
    final alarm = s.alarmState == 'ALARM';

    final safety = ModuleSummary(
      value: gas == null ? 'Gas --' : 'Gas ${gas.round()}',
      subtitle: flame ? 'Flame detected' : 'Flame clear',
      online: online(s.lastSeen),
      alert: flame || gasAlert || alarm,
    );

    final a = AccessModel.fromMap(section('access'));
    final String lockText;
    if (a.lockState == 'LOCKED') {
      lockText = 'Locked';
    } else if (a.lockState == 'UNLOCKED') {
      lockText = 'Unlocked';
    } else {
      lockText = '--';
    }

    final access = ModuleSummary(
      value: lockText,
      subtitle: a.autoLock == true
          ? 'Auto-lock ${a.autoLockDelaySec ?? 10} s'
          : 'Auto-lock off',
      online: online(a.lastSeen),
      alert: false,
    );

    return HomeSummary(
      climate: climate,
      lighting: lighting,
      motion: motion,
      safety: safety,
      access: access,
    );
  }
}