import 'package:equatable/equatable.dart';
import 'package:synora/features/safety/data/model/safety_model.dart';


enum SafetyStatus { initial, loading, loaded, error }

class SafetyState extends Equatable {
  const SafetyState({
    this.status = SafetyStatus.initial,
    this.safety,
    this.events = const [],
    this.errorMessage,
  });

  final SafetyStatus status;
  final SafetyModel? safety;
  final List<SafetyEvent> events;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, safety, events, errorMessage];
}