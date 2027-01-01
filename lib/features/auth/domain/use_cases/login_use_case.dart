import 'package:flowery/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {
  AuthRepo _authRepo;
  LoginUseCase(this._authRepo);
}