import 'package:envied/envied.dart';

part 'api_constants.g.dart';

@Envied(path: '.env')
abstract class ApiConstants {
  @EnviedField(varName: 'BASE_URL', obfuscate: true)
  static final String baseUrl = _ApiConstants.baseUrl;
  @EnviedField(varName: 'SIGNUP_ENDPOINT', obfuscate: true)
  static final String signupEndpoint = _ApiConstants.signupEndpoint;
  @EnviedField(varName: 'LOGIN_ENDPOINT', obfuscate: true)
  static final String loginEndpoint = _ApiConstants.loginEndpoint;
  @EnviedField(varName: 'FORGET_PASSWORD_ENDPOINT', obfuscate: true)
  static final String forgetPasswordEndpoint =
      _ApiConstants.forgetPasswordEndpoint;
  @EnviedField(varName: 'OTP_VERIFY_ENDPOINT', obfuscate: true)
  static final String otpVerifyEndpoint = _ApiConstants.otpVerifyEndpoint;
  @EnviedField(varName: 'CREATE_NEW_OTP_ENDPOINT', obfuscate: true)
  static final String createNewOtpEndpoint = _ApiConstants.createNewOtpEndpoint;
  @EnviedField(varName: 'CREATE_NEW_PASSWORD_ENDPOINT', obfuscate: true)
  static final String createNewPasswordEndpoint =
      _ApiConstants.createNewPasswordEndpoint;
  @EnviedField(varName: 'GENERATE_NEW_ACCESS_TOKEN_ENDPOINT', obfuscate: true)
  static final String generateNewAccessTokenEndpoint =
      _ApiConstants.generateNewAccessTokenEndpoint;
  @EnviedField(varName: 'ALL_CATEGORIES_ENDPOINT', obfuscate: true)
  static final String allCategoriesEndpoint =
      _ApiConstants.allCategoriesEndpoint;
}
