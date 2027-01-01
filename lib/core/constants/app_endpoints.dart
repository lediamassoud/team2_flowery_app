abstract final class AppEndpoints {
  static const String baseUrl = 'https://flower.elevateegy.com/api/v1';

  static const String forgetPasswordEndpoint = '/auth/forgotPassword';
  static const String verifyResetCode = '/auth/verifyResetCode';
  static const String resetPasswordEndpoint = '/auth/resetPassword';
  static const String signInEndpoint = '/auth/signin';
  static const String signUpEndpoint = '/auth/signup';
  static const String profileDataEndpoint = '/auth/profileData';
  static const String editProfileEndpoint = '/auth/editProfile';
  static const String changePasswordEndpoint = '/auth/changePassword';

  static const String genericErrorMsg =
      'Something went wrong. Please try again later.';
}
