import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/home/domain/entities/points_task.dart';

abstract class PointsTaskRepository {
  Future<Either<AppError, List<PointsTask>>> getPointsTasks({
    required int page,
  });
}
