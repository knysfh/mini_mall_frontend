import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/home/domain/entities/points_task.dart';
import 'package:mini_mall_frontend/features/home/domain/repositories/points_task_repository.dart';

class GetPointsTasksUsecase {
  final PointsTaskRepository repository;

  GetPointsTasksUsecase(this.repository);

  Future<Either<AppError, List<PointsTask>>> call({required int page}) async {
    return await repository.getPointsTasks(page: page);
  }
}
