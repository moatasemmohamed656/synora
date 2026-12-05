import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/features/motion/data/model/motion_model.dart';
import 'package:synora/features/motion/logic/cubit/motion_state.dart';
import 'package:synora/features/motion/data/repo/motion_repository.dart';


class MotionCubit extends Cubit<MotionState> {
  MotionCubit({required MotionRepository repository})
      : _repository = repository,
        super(const MotionState());

  final MotionRepository _repository;
  StreamSubscription<MotionModel>? _motionSub;
  StreamSubscription<List<MotionEvent>>? _eventsSub;

  void start() {
    emit(MotionState(status: MotionStatus.loading, events: state.events));
    _motionSub?.cancel();
    _eventsSub?.cancel();

    _motionSub = _repository.watchMotion().listen(
      (motion) => emit(
        MotionState(
          status: MotionStatus.loaded,
          motion: motion,
          events: state.events,
        ),
      ),
      onError: (Object _) => emit(
        MotionState(
          status: MotionStatus.error,
          motion: state.motion,
          events: state.events,
          errorMessage: 'Cannot read motion data.',
        ),
      ),
    );

    _eventsSub = _repository.watchEvents().listen(
      (events) => emit(
        MotionState(
          status: state.status,
          motion: state.motion,
          events: events,
          errorMessage: state.errorMessage,
        ),
      ),
      onError: (Object _) {},
    );
  }

  Future<void> setArmed(bool value) => _repository.setArmed(value);

  Future<void> setLightOnMotion(bool value) =>
      _repository.setLightOnMotion(value);

  Future<void> setHoldMinutes(int value) => _repository.setHoldMinutes(value);

  @override
  Future<void> close() async {
    await _motionSub?.cancel();
    await _eventsSub?.cancel();
    return super.close();
  }
}