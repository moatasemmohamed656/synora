import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/features/settings/data/model/settings_model.dart';
import 'package:synora/features/settings/logic/cubit/settings_state.dart';
import 'package:synora/features/settings/data/repo/settings_repository.dart';


class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({required SettingsRepository repository})
      : _repository = repository,
        super(const SettingsState());

  final SettingsRepository _repository;
  StreamSubscription<Map<dynamic, dynamic>?>? _devicesSub;
  StreamSubscription<Map<dynamic, dynamic>?>? _userSub;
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
        const SettingsState(errorMessage: 'Cannot read settings.'),
      ),
    );

    _userSub = _repository.watchUser().listen(
      (user) {
        _user = user;
        _publish();
      },
      onError: (Object _) {},
    );
  }

  void _publish() {
    emit(
      SettingsState(
        data: SettingsModel.fromMaps(_devices, _user),
      ),
    );
  }

  Future<void> setFanAuto(bool value) =>
      _repository.setDeviceSetting('climate/settings/fanAutoEnabled', value);

  Future<void> setLedAuto(bool value) =>
      _repository.setDeviceSetting('lighting/settings/ledAutoEnabled', value);

  Future<void> setMotionLight(bool value) =>
      _repository.setDeviceSetting('motion/settings/lightOnMotion', value);

  Future<void> setGasAlert(bool value) =>
      _repository.setDeviceSetting('safety/settings/gasAlertEnabled', value);

  Future<void> setWarnings(bool value) => _repository.setWarnings(value);

  @override
  Future<void> close() async {
    await _devicesSub?.cancel();
    await _userSub?.cancel();
    return super.close();
  }
}