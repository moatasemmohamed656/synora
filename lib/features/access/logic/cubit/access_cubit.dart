import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/features/access/data/model/access_model.dart';
import 'package:synora/features/access/logic/cubit/access_state.dart';
import 'package:synora/features/access/data/repo/access_repository.dart';


class AccessCubit extends Cubit<AccessState> {
  AccessCubit({required AccessRepository repository})
      : _repository = repository,
        super(const AccessState());

  final AccessRepository _repository;
  StreamSubscription<AccessModel>? _accessSub;
  StreamSubscription<List<AccessEvent>>? _eventsSub;

  void start() {
    emit(AccessState(status: AccessStatus.loading, events: state.events));
    _accessSub?.cancel();
    _eventsSub?.cancel();

    _accessSub = _repository.watchAccess().listen(
      (access) => emit(
        AccessState(
          status: AccessStatus.loaded,
          access: access,
          events: state.events,
        ),
      ),
      onError: (Object _) => emit(
        AccessState(
          status: AccessStatus.error,
          access: state.access,
          events: state.events,
          errorMessage: 'Cannot read access data.',
        ),
      ),
    );

    _eventsSub = _repository.watchEvents().listen(
      (events) => emit(
        AccessState(
          status: state.status,
          access: state.access,
          events: events,
          errorMessage: state.errorMessage,
        ),
      ),
      onError: (Object _) {},
    );
  }

  Future<void> sendLockCommand(String value) =>
      _repository.sendLockCommand(value);

  Future<void> setAutoLock(bool value) => _repository.setAutoLock(value);

  Future<void> setAutoLockDelay(int seconds) =>
      _repository.setAutoLockDelay(seconds);

  @override
  Future<void> close() async {
    await _accessSub?.cancel();
    await _eventsSub?.cancel();
    return super.close();
  }
}