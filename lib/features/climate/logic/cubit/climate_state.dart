import 'package:equatable/equatable.dart';
import 'package:synora/features/climate/data/model/climate_model.dart';

// Climate screen state: loading, loaded data, or an error.


enum ClimateStatus { initial, loading, loaded, error }

class ClimateState extends Equatable {
  const ClimateState({
    this.status = ClimateStatus.initial,
    this.climate,
    this.errorMessage,
  });

  final ClimateStatus status;
  final ClimateModel? climate;
  final String? errorMessage;

  ClimateState copyWith({
    ClimateStatus? status,
    ClimateModel? climate,
    String? errorMessage,
  }) {
    return ClimateState(
      status: status ?? this.status,
      climate: climate ?? this.climate,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, climate, errorMessage];
}