import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/features/auth/data/auth_service.dart';
import 'package:synora/features/home/logic/cubit/home_state.dart';
import 'package:synora/features/home/data/model/home_summary.dart';
import 'package:synora/features/home/data/repo/home_repository.dart';



class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required HomeRepository repository, required AuthService auth})
      : _repository = repository,
        _auth = auth,
        super(const HomeState());

  final HomeRepository _repository;
  final AuthService _auth;
  StreamSubscription<Map<dynamic, dynamic>?>? _sub;
  Timer? _ticker;
  Map<dynamic, dynamic>? _lastRoot;

  void start() {
    emit(HomeState(status: HomeStatus.loading, userName: _auth.displayName));
    _sub?.cancel();
    _sub = _repository.watchDevices().listen(
      (root) {
        _lastRoot = root;
        _publish(HomeStatus.loaded);
      },
      onError: (Object _) => emit(
        HomeState(
          status: HomeStatus.error,
          userName: _auth.displayName,
          errorMessage: 'Cannot read home data.',
        ),
      ),
    );

    // Re-check online status every 15 seconds, even without new data.
    _ticker?.cancel();
    _ticker = Timer.periodic(
      const Duration(seconds: 15),
      (_) => _publish(state.status),
    );
  }

  void _publish(HomeStatus status) {
    emit(
      HomeState(
        status: status,
        userName: _auth.displayName,
        summary: HomeSummary.fromDevices(_lastRoot, DateTime.now()),
      ),
    );
  }

  @override
  Future<void> close() async {
    _ticker?.cancel();
    await _sub?.cancel();
    return super.close();
  }
}