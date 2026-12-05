import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/features/alerts/data/model/alerts_model.dart';
import 'package:synora/features/alerts/data/repo/alerts_repository.dart';


class AlertsState {
  const AlertsState({this.data, this.errorMessage});

  final AlertsModel? data;
  final String? errorMessage;
}

class AlertsCubit extends Cubit<AlertsState> {
  AlertsCubit({required AlertsRepository repository})
      : _repository = repository,
        super(const AlertsState());

  final AlertsRepository _repository;
  StreamSubscription<Map<dynamic, dynamic>?>? _devicesSub;
  StreamSubscription<Map<dynamic, dynamic>?>? _userSub;
  Timer? _ticker;
  Map<dynamic, dynamic>? _devices;
  Map<dynamic, dynamic>? _user;

  void start() {
    _devicesSub?.cancel();
    _userSub?.cancel();

    _devicesSub = _repository.watchDevices().listen(
      (devices) {
        _devices = devices;
        _publish();
      },
      onError: (Object _) => emit(
        const AlertsState(errorMessage: 'Cannot read alerts.'),
      ),
    );

    _userSub = _repository.watchUser().listen(
      (user) {
        _user = user;
        _publish();
      },
      onError: (Object _) {},
    );

    // Offline checks depend on the current time, so recompute every 15 seconds.
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 15), (_) => _publish());
  }

  void _publish() {
    emit(
      AlertsState(
        data: AlertsModel.fromMaps(
          devices: _devices,
          user: _user,
          now: DateTime.now(),
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    _ticker?.cancel();
    await _devicesSub?.cancel();
    await _userSub?.cancel();
    return super.close();
  }
}