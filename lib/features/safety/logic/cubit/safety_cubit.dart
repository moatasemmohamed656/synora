import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/features/safety/data/model/safety_model.dart';
import 'package:synora/features/safety/logic/cubit/safety_state.dart';
import 'package:synora/features/safety/data/repo/safety_repository.dart';


class SafetyCubit extends Cubit<SafetyState> {
  SafetyCubit({required SafetyRepository repository})
      : _repository = repository,
        super(const SafetyState());

  final SafetyRepository _repository;
  StreamSubscription<SafetyModel>? _safetySub;
  StreamSubscription<List<SafetyEvent>>? _eventsSub;

  void start() {
    emit(SafetyState(status: SafetyStatus.loading, events: state.events));
    _safetySub?.cancel();
    _eventsSub?.cancel();

    _safetySub = _repository.watchSafety().listen(
      (safety) => emit(
        SafetyState(
          status: SafetyStatus.loaded,
          safety: safety,
          events: state.events,
        ),
      ),
      onError: (Object _) => emit(
        SafetyState(
          status: SafetyStatus.error,
          safety: state.safety,
          events: state.events,
          errorMessage: 'Cannot read safety data.',
        ),
      ),
    );

    _eventsSub = _repository.watchEvents().listen(
      (events) => emit(
        SafetyState(
          status: state.status,
          safety: state.safety,
          events: events,
          errorMessage: state.errorMessage,
        ),
      ),
      onError: (Object _) {},
    );
  }

  Future<void> setVentilationAuto(bool value) =>
      _repository.setVentilationAuto(value);

  Future<void> testBuzzer() => _repository.testBuzzer();

  @override
  Future<void> close() async {
    await _safetySub?.cancel();
    await _eventsSub?.cancel();
    return super.close();
  }
}