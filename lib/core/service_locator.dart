import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:mini_mall_frontend/core/network/auth_interceptor.dart';
import 'package:mini_mall_frontend/core/platform/platform_info_service.dart';
import 'package:mini_mall_frontend/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mini_mall_frontend/features/auth/data/sources/remote_data_sources.dart';
import 'package:mini_mall_frontend/features/auth/data/storage/token_storage.dart';
import 'package:mini_mall_frontend/features/auth/domain/repositories/auth_repository.dart';
import 'package:mini_mall_frontend/features/auth/domain/usecases/login_usecase.dart';
import 'package:mini_mall_frontend/features/auth/domain/usecases/register_usecase.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/home/data/repositories/points_task_repository_impl.dart';
import 'package:mini_mall_frontend/features/home/data/sources/remote_data_source.dart';
import 'package:mini_mall_frontend/features/home/domain/repositories/points_task_repository.dart';
import 'package:mini_mall_frontend/features/home/domain/usecases/get_points_task_usecase.dart';
import 'package:mini_mall_frontend/features/home/presentation/blocs/points_task_bloc.dart';
import 'package:mini_mall_frontend/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:mini_mall_frontend/features/profile/domain/repositories/profile_repository.dart';
import 'package:mini_mall_frontend/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:mini_mall_frontend/features/profile/sources/remote_data_sources.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  final baseUrl = '${dotenv.env['API_BASE_URL']}/api/v1';

  final tokenStorage = TokenStorage();
  sl.registerSingleton<TokenStorage>(tokenStorage);

  final deviceInfoService = DeviceInfoService();
  await deviceInfoService.initialize();

  sl.registerSingleton<DeviceInfoService>(deviceInfoService);

  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  sl.registerSingleton<Dio>(dio, instanceName: 'Dio');

  // 注册新的authDio实例，用于管理无需jwt认证的请求，避免认证逻辑死锁
  final authDio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );
  sl.registerSingleton<Dio>(authDio, instanceName: 'AuthDio');

  sl.registerSingleton<AuthRemoteDataSource>(
    AuthRemoteDataSource(dio: sl<Dio>(instanceName: 'AuthDio')),
  );
  sl.registerSingleton<ProfileRemoteDataSource>(
    ProfileRemoteDataSource(dio: sl<Dio>(instanceName: 'Dio')),
  );

  sl.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(sl<AuthRemoteDataSource>(), sl<TokenStorage>()),
  );
  sl.registerSingleton<ProfileRepository>(
    ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );
  sl.registerSingleton<AuthInterceptor>(
    AuthInterceptor(
      dio: sl<Dio>(instanceName: 'Dio'),
      authRepository: sl<AuthRepository>(),
      tokenStorage: sl<TokenStorage>(),
    ),
  );

  dio.interceptors.add(sl<AuthInterceptor>());
  sl.registerSingleton<RegisterUsecase>(RegisterUsecase(sl<AuthRepository>()));
  sl.registerSingleton<LoginUseCase>(LoginUseCase(sl<AuthRepository>()));

  sl.registerSingleton<GetProfileUsecase>(
    GetProfileUsecase(sl<ProfileRepository>()),
  );

  sl.registerLazySingleton<PointsTaskRemoteDataSource>(
    () => PointsTaskRemoteDataSource(dio: sl<Dio>(instanceName: 'Dio')),
  );

  sl.registerLazySingleton<PointsTaskRepository>(
    () => PointsTaskRepositoryImpl(
      pointsTaskRemoteDataSource: sl<PointsTaskRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<GetPointsTasksUsecase>(
    () => GetPointsTasksUsecase(sl<PointsTaskRepository>()),
  );

  sl.registerFactory<PointsTaskBloc>(
    () => PointsTaskBloc(sl<GetPointsTasksUsecase>()),
  );

  sl.registerLazySingleton<AuthBloc>(() => AuthBloc());
}
