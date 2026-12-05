import 'package:equatable/equatable.dart';
import 'package:synora/features/motion/data/model/motion_model.dart';


enum MotionStatus { initial, loading, loaded, error }

class MotionState extends Equatable {
  const MotionState({
    this.status = MotionStatus.initial,
    this.motion,
    this.events = const [],
    this.errorMessage,
  });

  final MotionStatus status;
  final MotionModel? motion;
  final List<MotionEvent> events;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, motion, events, errorMessage];
}