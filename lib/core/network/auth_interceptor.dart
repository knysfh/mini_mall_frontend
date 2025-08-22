import 'package:dio/dio.dart';
import 'package:mini_mall_frontend/core/service_locator.dart';
import 'package:mini_mall_frontend/features/auth/data/storage/token_storage.dart';
import 'package:mini_mall_frontend/features/auth/domain/repositories/auth_repository.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_event.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';

class AuthInterceptor extends QueuedInterceptor {
  final Dio dio;
  final AuthRepository authRepository;
  final TokenStorage tokenStorage;

  AuthInterceptor({
    required this.dio,
    required this.authRepository,
    required this.tokenStorage,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // 刷新token的请求走authDio实例
    if (options.path.endsWith('/auth/tokens/refresh')) {
      return handler.next(options);
    }

    final accessToken = await tokenStorage.getAccessToken();
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // 只处理 401 错误，并且确保它不是来自刷新 Token 接口本身
    if (err.response?.statusCode == 401 &&
        !err.requestOptions.path.endsWith('/auth/tokens/refresh')) {
      try {
        final refreshToken = await tokenStorage.getRefreshToken();

        if (refreshToken == null) {
          _handleSessionExpired(); // 确保状态被更新为未认证
          return handler.reject(err); // 拒绝请求，避免进入刷新流程
        }

        // 调用 refreshToken，使用独立的 Dio，避免死锁
        final result = await authRepository.refreshToken();

        await result.fold(
          (error) async {
            // 刷新失败，意味着 refresh_token 无效，会话彻底结束
            _handleSessionExpired();
            // 用原始错误拒绝请求
            return handler.reject(err);
          },
          (userToken) async {
            // 刷新成功，用新的 access_token 重试原始请求
            final newAuthHeader = 'Bearer ${userToken.accessToken}';
            err.requestOptions.headers['Authorization'] = newAuthHeader;

            try {
              final response = await dio.fetch(err.requestOptions);
              // 用成功的结果解决原始请求的 Future
              return handler.resolve(response);
            } catch (e) {
              // 如果重试仍然失败，用原始错误拒绝
              return handler.reject(err);
            }
          },
        );
      } catch (e) {
        // 如果 refreshToken() 内部抛出任何未捕获的异常
        _handleSessionExpired();
        return handler.reject(err);
      }
    } else {
      // 对于非401错误，直接传递错误
      if (err.response?.statusCode == 401) {
        _handleSessionExpired();
      }
      return handler.next(err);
    }
  }

  void _handleSessionExpired() {
    // 处理会话过期逻辑
    // 确保只添加一次事件，避免不必要的重复
    if (sl<AuthBloc>().state is! AuthUnauthenticatedState) {
      sl<AuthBloc>().add(const AuthSessionExpiredEvent());
    }
  }
}
