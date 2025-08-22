import 'package:equatable/equatable.dart';

abstract class PointsTaskEvent extends Equatable {
  const PointsTaskEvent();

  @override
  List<Object?> get props => [];
}

// 用于初次加载或下拉刷新
class PointsTaskFetched extends PointsTaskEvent {}

// 用于上拉加载更多
class PointsTaskFetchMore extends PointsTaskEvent {}
