import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/features/lighting/data/model/lighting_model.dart';
import 'package:synora/features/lighting/logic/cubit/lighting_state.dart';
import 'package:synora/features/lighting/data/repo/lighting_repository.dart';



class LightingCubit extends Cubit<LightingState> {
  LightingCubit({required LightingRepository repository})
      : _repository = repository,
        super(const LightingState());

  final LightingRepository _repository;
  StreamSubscription<LightingModel>? _subscription;

  void start() {
    emit(LightingState(status: LightingStatus.loading, lighting: state.lighting));
    _subscription?.cancel();
    _subscription = _repository.watchLighting().listen(
      (lighting) => emit(
        LightingState(status: LightingStatus.loaded, lighting: lighting),
      ),
      onError: (Object error) => emit(
        LightingState(
          status: LightingStatus.error,
          lighting: state.lighting,
          errorMessage: 'Cannot read lighting data.',
        ),
      ),
    );
  }

  Future<void> setLedCommand(String value) =>
      _repository.setLedCommand(value);

  Future<void> setLightThreshold(double value) =>
      _repository.setLightThreshold(value);

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}