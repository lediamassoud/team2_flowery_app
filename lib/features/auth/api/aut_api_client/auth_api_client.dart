import 'package:dio/dio.dart';
import 'package:flowery/core/constants/app_endpoints.dart';
import 'package:flowery/features/auth/data/models/auth_response.dart';
import 'package:flowery/features/auth/domain/request_params/sign_up_request.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'auth_api_client.g.dart';
@singleton
@RestApi()
abstract class AuthApiClient {
  @factoryMethod
  factory AuthApiClient(Dio dio) = _AuthApiClient;

  @POST(AppEndpoints.signUpEndpoint)
  Future<AuthResponse> signUP(@Body() SignUpRequest request);


}