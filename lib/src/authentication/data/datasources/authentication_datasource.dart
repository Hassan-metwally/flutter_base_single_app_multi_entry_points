import 'package:injectable/injectable.dart';

import '../../../../core/core.dart';
import '../../domain/usecases/_client_register_use_case.dart';
import '../../domain/usecases/_provider_register_use_case.dart';
import '../../domain/usecases/can_update_phone_use_case.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/resend_otp_use_case.dart';
import '../../domain/usecases/verify_otp_use_case.dart';

abstract class AuthenticationDatasource {
  Future<dynamic> login(LoginParams params);
  Future<dynamic> clientRegister(ClientRegisterParams params);
  Future<dynamic> providerRegister(ProviderRegisterParams params);
  Future<dynamic> verifyOtp(VerifyOtpParams params);
  Future<dynamic> resendOtp(ResendOtpParams params);
  Future<dynamic> logOut();
  Future<dynamic> deleteAccount();
  Future<dynamic> canUpdateMobile(CanUpdatePhoneParams params);
}

@Injectable(as: AuthenticationDatasource)
class AuthenticationDatasourceImpl extends AuthenticationDatasource {
  final DioHelper _apiHelper;

  AuthenticationDatasourceImpl(this._apiHelper);

  @override
  Future<dynamic> login(LoginParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/login"), body: await params.toMap);
  }

  @override
  Future<dynamic> clientRegister(ClientRegisterParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/register"), body: await params.toMap);
  }

  @override
  Future<dynamic> providerRegister(ProviderRegisterParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/register"), body: await params.toMap);
  }

  @override
  Future<dynamic> verifyOtp(VerifyOtpParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/verify-otp"), body: await params.toMap);
  }

  @override
  Future<dynamic> resendOtp(ResendOtpParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/resend-otp"), body: await params.toMap);
  }

  @override
  Future<dynamic> logOut() async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/logout"));
  }

  @override
  Future<dynamic> deleteAccount() async {
    return await _apiHelper.delete(url: ApiConstants.addToApiUrlPath("profile"));
  }

  @override
  Future<dynamic> canUpdateMobile(CanUpdatePhoneParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("profile/change-phone"), body: params.toMap);
  }
}
