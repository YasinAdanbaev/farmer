import 'package:farmer/feauteres/onboarding/data/data_source/auth_data_source.dart';
import 'package:farmer/feauteres/onboarding/data/model/requests/auth_request_body/auth_request_body.dart';
import 'package:farmer/feauteres/onboarding/data/model/response/set_new_password/set_new_password_response.dart';

import '../model/login_req_model.dart';
import '../model/login_resp_model.dart';
import '../model/register_req_model.dart';

abstract class AuthRepository {
  factory AuthRepository() => _AuthRepositoryImpl();

  Future<void> sendOtp(AuthRequestBody authRequestBody);
  Future<(String, String)?> validateOtp(AuthRequestBody authRequestBody);
  Future<SetNewPasswordResponse> setNewPassword(
    AuthRequestBody authRequestBody,
  );
  Future<LoginRespModel> login(LoginReqModel authRequestBody);
  Future<LoginRespModel> register(RegisterReqModel authRequestBody);
  Future<void> revoke();
}

class _AuthRepositoryImpl implements AuthRepository {
  final _dataSource = AuthDataSource();

  @override
  Future<LoginRespModel> login(LoginReqModel authRequestBody) {
    return _dataSource.login(authRequestBody);
  }

  @override
  Future<LoginRespModel> register(RegisterReqModel authRequestBody) {
    return _dataSource.register(authRequestBody);
  }

  @override
  Future<void> sendOtp(AuthRequestBody authRequestBody) {
    return _dataSource.sendOtp(authRequestBody);
  }

  @override
  Future<SetNewPasswordResponse> setNewPassword(
    AuthRequestBody authRequestBody,
  ) async {
    final res = await _dataSource.setNewPassword(authRequestBody);

    return res;
  }

  @override
  Future<(String, String)?> validateOtp(AuthRequestBody authRequestBody) {
    return _dataSource.validateOtp(authRequestBody);
  }

  @override
  Future<void> revoke() => _dataSource.revoke();
}
