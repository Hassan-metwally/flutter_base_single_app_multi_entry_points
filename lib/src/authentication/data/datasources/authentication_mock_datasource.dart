import '../../domain/usecases/_client_register_use_case.dart';
import '../../domain/usecases/_provider_register_use_case.dart';
import '../../domain/usecases/can_update_phone_use_case.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/resend_otp_use_case.dart';
import '../../domain/usecases/verify_otp_use_case.dart';
import 'authentication_datasource.dart';

// @Injectable(as: AuthenticationDatasource)
class AuthenticationMockDatasource extends AuthenticationDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  static Map<String, dynamic> get _mockUser => {
        'id': 1,
        'name': 'Mock User',
        'phone': '500000000',
        'avatar': null,
        'is_verified': true,
      };

  static Map<String, dynamic> get _loggedUserData => {
        'token': 'mock_access_token',
        'user': _mockUser,
      };

  static Map<String, dynamic> get _successResponse => {
        'message': 'Success',
        'data': null,
      };

  @override
  Future<dynamic> login(LoginParams params) async {
    await Future<void>.delayed(_delay);
    return {
      'message': 'OTP sent successfully',
      'data': _loggedUserData,
    };
  }

  @override
  Future<dynamic> clientRegister(ClientRegisterParams params) async {
    await Future<void>.delayed(_delay);
    return _successResponse;
  }

  @override
  Future<dynamic> providerRegister(ProviderRegisterParams params) async {
    await Future<void>.delayed(_delay);
    return _successResponse;
  }

  @override
  Future<dynamic> verifyOtp(VerifyOtpParams params) async {
    await Future<void>.delayed(_delay);
    return {
      'message': 'OTP verified successfully',
      'data': _loggedUserData,
    };
  }

  @override
  Future<dynamic> resendOtp(ResendOtpParams params) async {
    await Future<void>.delayed(_delay);
    return _successResponse;
  }

  @override
  Future<dynamic> logOut() async {
    await Future<void>.delayed(_delay);
    return _successResponse;
  }

  @override
  Future<dynamic> deleteAccount() async {
    await Future<void>.delayed(_delay);
    return _successResponse;
  }

  @override
  Future<dynamic> canUpdateMobile(CanUpdatePhoneParams params) async {
    await Future<void>.delayed(_delay);
    return _successResponse;
  }
}
