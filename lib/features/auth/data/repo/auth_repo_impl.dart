import 'package:flowery/config/base_response/base_response.dart';
import 'package:flowery/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:flowery/features/auth/data/models/auth_response.dart';
import 'package:flowery/features/auth/domain/entities/auth_entity.dart';
import 'package:flowery/features/auth/domain/repo/auth_repo.dart';
import 'package:flowery/features/auth/domain/request_params/sign_up_request.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource _authRemoteDataSource;

  AuthRepoImpl(this._authRemoteDataSource);

  @override
  Future<BaseResponse<AuthEntity>> signUp({
    required SignUpRequest userData,
  }) async {
    final response = await _authRemoteDataSource.signUp(userData);

    switch (response) {
      case SuccessBaseResponse<AuthResponse>():
        return SuccessBaseResponse<AuthEntity>(data: response.data.toEntity());
      case ErrorBaseResponse<AuthResponse>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }
}