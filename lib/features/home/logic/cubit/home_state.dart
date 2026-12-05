import 'package:synora/features/home/data/model/home_summary.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState {
  const HomeState({
    this.status = HomeStatus.initial,
    this.summary,
    this.userName = 'User',
    this.errorMessage,
  });

  final HomeStatus status;
  final HomeSummary? summary;
  final String userName;
  final String? errorMessage;
}