import 'package:equatable/equatable.dart';
import 'package:synora/features/lighting/data/model/lighting_model.dart';


enum LightingStatus { initial, loading, loaded, error }

class LightingState extends Equatable {
  const LightingState({
    this.status = LightingStatus.initial,
    this.lighting,
    this.errorMessage,
  });

  final LightingStatus status;
  final LightingModel? lighting;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, lighting, errorMessage];
}