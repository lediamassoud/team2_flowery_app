import 'package:flowery/config/base_response/base_response.dart';
import 'package:flowery/features/auth/domain/entities/auth_entity.dart';
import 'package:flowery/features/auth/domain/request_params/sign_up_request.dart';

abstract interface class AuthRepo {
  Future<BaseResponse<AuthEntity>> signUp({required SignUpRequest userData});
}