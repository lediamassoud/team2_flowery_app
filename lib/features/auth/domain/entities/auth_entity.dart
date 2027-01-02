import 'package:flowery/features/auth/domain/entities/user_entity.dart';

class AuthEntity {
  final String message;
  final UserEntity user;
  final String token;

  AuthEntity({required this.message,
    required this.user,
    required this.token,});
}