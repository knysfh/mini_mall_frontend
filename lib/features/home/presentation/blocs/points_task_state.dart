import 'package:equatable/equatable.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/features/home/domain/entities/points_task.dart';

abstract class PointsTaskState extends Equatable {
  const PointsTaskState();

  @override
  List<Object?> get props => [];
}

class PointsTaskInitial extends PointsTaskState {}

class PointsTaskLoading extends PointsTaskState {
  final bool isFirstFetch;
  const PointsTaskLoading({this.isFirstFetch = true});

  @override
  List<Object?> get props => [isFirstFetch];
}

class PointsTaskLoaded extends PointsTaskState {
  final List<PointsTask> pointsTask;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const PointsTaskLoaded({
    required this.pointsTask,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  PointsTaskLoaded copyWith({
    List<PointsTask>? pointsTask,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return PointsTaskLoaded(
      pointsTask: pointsTask ?? this.pointsTask,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [pointsTask, hasReachedMax, isLoadingMore];
}

class PointsTaskError extends PointsTaskState {
  final Message message;
  const PointsTaskError({required this.message});

  @override
  List<Object?> get props => [message];
}
