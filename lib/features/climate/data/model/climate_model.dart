
class ClimateModel {
  const ClimateModel({
    this.temperature,
    this.humidity,
    this.fanCommand,
    this.fanThresholdC,
    this.lastSeen,
  });

  final double? temperature;
  final int? humidity;
  final String? fanCommand; 
  final double? fanThresholdC;
  final int? lastSeen;

  /// Builds the model from the raw map at /devices/climate.
  factory ClimateModel.fromMap(Map<dynamic, dynamic>? root) {
    final sensors = root?['sensors'] as Map<dynamic, dynamic>?;
    final commands = root?['commands'] as Map<dynamic, dynamic>?;
    final settings = root?['settings'] as Map<dynamic, dynamic>?;
    final status = root?['status'] as Map<dynamic, dynamic>?;

    return ClimateModel(
      temperature: (sensors?['temperature'] as num?)?.toDouble(),
      humidity: (sensors?['humidity'] as num?)?.toInt(),
      fanCommand: commands?['fan'] as String?,
      fanThresholdC: (settings?['fanThresholdC'] as num?)?.toDouble(),
      lastSeen: (status?['lastSeen'] as num?)?.toInt(),
    );
  }
}