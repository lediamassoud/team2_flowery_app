import 'package:dio/dio.dart';
import 'package:flowery/config/di/di.dart';
import 'package:flowery/config/router/app_router.dart';
import 'package:flowery/config/router/app_routes.dart';
import 'package:flowery/config/services/session_manager.dart';
import 'package:flowery/config/services/token_service.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthInterceptor extends Interceptor {
  final TokenService _tokenService;
  String? _accessToken;

  AuthInterceptor(this._tokenService);

  void setToken(String token) => _accessToken = token;
  void clearToken() => _accessToken = null;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = _accessToken ?? await _tokenService.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['token'] = token;
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      clearToken();
      await _tokenService.deleteToken();
      getIt<SessionManager>().notifySessionExpired();
      appRouter.go(AppRoutes.signIn);
    }
    handler.next(err);
  }
}
