import 'package:flowery/config/base_response/base_response.dart';
import 'package:flowery/features/auth/data/models/auth_response.dart';
import 'package:flowery/features/auth/domain/request_params/sign_up_request.dart';

abstract interface class AuthRemoteDataSource {

  Future<BaseResponse<AuthResponse>> signUp(SignUpRequest user);



}