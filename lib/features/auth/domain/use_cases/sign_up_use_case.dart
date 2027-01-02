import 'package:flowery/config/base_response/base_response.dart';
import 'package:flowery/features/auth/domain/entities/auth_entity.dart';
import 'package:flowery/features/auth/domain/repo/auth_repo.dart';
import 'package:flowery/features/auth/domain/request_params/sign_up_request.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpUseCase {
  final AuthRepo _authRepo;
  SignUpUseCase(this._authRepo);

  Future<BaseResponse<AuthEntity>> signUpCall(SignUpRequest userData) {
    return _authRepo.signUp(userData: userData);
  }

}