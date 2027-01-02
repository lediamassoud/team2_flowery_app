import 'package:flowery/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class VerifyResetCode {
  final AuthRepo _authRepo;
  VerifyResetCode(this._authRepo);
}