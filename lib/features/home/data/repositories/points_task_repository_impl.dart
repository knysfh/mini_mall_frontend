import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/home/data/models/points_task_model.dart';
import 'package:mini_mall_frontend/features/home/data/sources/remote_data_source.dart';
import 'package:mini_mall_frontend/features/home/domain/entities/points_task.dart';
import 'package:mini_mall_frontend/features/home/domain/repositories/points_task_repository.dart';

class PointsTaskRepositoryImpl implements PointsTaskRepository {
  final PointsTaskRemoteDataSource pointsTaskRemoteDataSource;

  PointsTaskRepositoryImpl({required this.pointsTaskRemoteDataSource});

  @override
  Future<Either<AppError, List<PointsTask>>> getPointsTasks({
    required int page,
  }) async {
    try {
      final result = await pointsTaskRemoteDataSource.getPointsTasks(
        page: page,
      );
      return result.fold(
        (appError) {
          return Left(appError);
        },
        (pointsTaskModels) {
          final pointsTasks = pointsTaskModels
              .map((model) => _mapToEntity(model))
              .toList();
          return Right(pointsTasks);
        },
      );
    } catch (e) {
      return Left(UnknownDataError());
    }
  }

  PointsTask _mapToEntity(PointsTaskModel model) {
    return PointsTask(
      id: model.id,
      taskName: model.taskName,
      description: model.description,
      categoryId: model.categoryId,
      categoryName: model.categoryName,
      platformLogoUrl: model.platformLogoUrl,
      pointsReward: model.pointsReward,
      availableStock: model.availableStock,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      expirationTime: model.expirationTime,
    );
  }
}
