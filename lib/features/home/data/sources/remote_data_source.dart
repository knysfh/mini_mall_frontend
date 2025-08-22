import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/home/data/models/points_task_model.dart';

class PointsTaskRemoteDataSource {
  final Dio dio;
  static const int _limit = 10;

  PointsTaskRemoteDataSource({required this.dio});

  Future<Either<AppError, List<PointsTaskModel>>> getPointsTasks({
    required int page,
  }) async {
    final response = await dio.get(
      '/points-shop/tasks',
      queryParameters: {'page': page, 'limit': _limit},
    );

    if (response.statusCode == 200 &&
        response.data != null &&
        response.data['tasks'] is List) {
      final tasks = (response.data['tasks'] as List)
          .map((taskJson) => PointsTaskModel.fromJson(taskJson))
          .toList();
      return Right(tasks);
    } else {
      throw DioException(requestOptions: response.requestOptions);
    }
  }
}
