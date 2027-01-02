import 'package:flowery/config/base_response/base_response.dart';
import 'package:flowery/core/utils/safe_call.dart';
import 'package:flowery/features/auth/api/aut_api_client/auth_api_client.dart';
import 'package:flowery/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:flowery/features/auth/data/models/auth_response.dart';
import 'package:flowery/features/auth/domain/request_params/sign_up_request.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {

  final AuthApiClient _apiClient;
  AuthRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<AuthResponse>> signUp(SignUpRequest user) {
    return safeCall(() => _apiClient.signUP(user));
  }

}