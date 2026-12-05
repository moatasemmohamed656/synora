import 'package:equatable/equatable.dart';
import 'package:synora/features/access/data/model/access_model.dart';


enum AccessStatus { initial, loading, loaded, error }

class AccessState extends Equatable {
  const AccessState({
    this.status = AccessStatus.initial,
    this.access,
    this.events = const [],
    this.errorMessage,
  });

  final AccessStatus status;
  final AccessModel? access;
  final List<AccessEvent> events;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, access, events, errorMessage];
}