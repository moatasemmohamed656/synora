import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/features/climate/data/model/climate_model.dart';
import 'package:synora/features/climate/logic/cubit/climate_state.dart';
import 'package:synora/features/climate/data/repo/climate_repository.dart';


// Climate business logic: listens to the repository and exposes ClimateState.


class ClimateCubit extends Cubit<ClimateState> {
  ClimateCubit({required ClimateRepository repository})
      : _repository = repository,
        super(const ClimateState());

  final ClimateRepository _repository;
  StreamSubscription<ClimateModel>? _subscription;

  /// Starts listening to live Climate data.
  void start() {
    emit(state.copyWith(status: ClimateStatus.loading));
    _subscription?.cancel();
    _subscription = _repository.watchClimate().listen(
      (climate) => emit(
        state.copyWith(status: ClimateStatus.loaded, climate: climate),
      ),
      onError: (Object _) => emit(
        state.copyWith(
          status: ClimateStatus.error,
          errorMessage: 'Cannot read climate data.',
        ),
      ),
    );
  }

  Future<void> setFanCommand(String value) {
    return _repository.setFanCommand(value);
  }

  Future<void> setFanThreshold(double value) {
    return _repository.setFanThreshold(value);
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}