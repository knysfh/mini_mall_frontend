import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/features/home/domain/usecases/get_points_task_usecase.dart';
import 'package:mini_mall_frontend/features/home/presentation/blocs/points_task_event.dart';
import 'package:mini_mall_frontend/features/home/presentation/blocs/points_task_state.dart';
import 'package:stream_transform/stream_transform.dart';

EventTransformer<E> throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class PointsTaskBloc extends Bloc<PointsTaskEvent, PointsTaskState> {
  final GetPointsTasksUsecase getTasksUsecase;
  // 从数据源或常量类中获取每页数量
  static const int _limit = 10;

  PointsTaskBloc(this.getTasksUsecase) : super(PointsTaskInitial()) {
    on<PointsTaskFetched>(_onFetched);
    on<PointsTaskFetchMore>(
      _onFetchMore,
      // 使用 throttleDroppable 防止快速连续触发
      transformer: throttleDroppable(const Duration(milliseconds: 100)),
    );
  }

  int _currentPage = 1;

  Future<void> _onFetched(
    PointsTaskFetched event,
    Emitter<PointsTaskState> emit,
  ) async {
    _currentPage = 1;
    emit(const PointsTaskLoading());

    final result = await getTasksUsecase.call(page: _currentPage);

    result.fold(
      (error) => emit(PointsTaskError(message: ErrorMessage(error.messageKey))),
      (pointsTasks) => emit(
        PointsTaskLoaded(
          pointsTask: pointsTasks,
          // 如果返回的任务数小于每页限制，说明是最后一页了
          hasReachedMax: pointsTasks.length < _limit,
        ),
      ),
    );
  }

  Future<void> _onFetchMore(
    PointsTaskFetchMore event,
    Emitter<PointsTaskState> emit,
  ) async {
    // 如果当前状态不是Loaded，或者已经到达最大页数，则不执行任何操作
    if (state is! PointsTaskLoaded) return;
    final currentState = state as PointsTaskLoaded;
    if (currentState.hasReachedMax || currentState.isLoadingMore) return;

    emit(currentState.copyWith(isLoadingMore: true));

    _currentPage++;
    final result = await getTasksUsecase.call(page: _currentPage);

    result.fold(
      (error) {
        // 加载更多失败可以不改变UI状态，或者显示一个错误提示
        _currentPage--; // 失败了，页码回滚
        emit(currentState.copyWith(isLoadingMore: false));
      },
      (newTasks) {
        if (newTasks.isEmpty) {
          emit(
            currentState.copyWith(hasReachedMax: true, isLoadingMore: false),
          );
        } else {
          emit(
            currentState.copyWith(
              pointsTask: List.of(currentState.pointsTask)..addAll(newTasks),
              hasReachedMax: newTasks.length < _limit,
              isLoadingMore: false,
            ),
          );
        }
      },
    );
  }
}
