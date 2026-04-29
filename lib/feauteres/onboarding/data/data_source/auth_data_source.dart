import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/bases/network/data_sources/anaonym_data_source.dart';
import 'package:farmer/core/tokens.dart';
import 'package:farmer/feauteres/onboarding/data/model/requests/auth_request_body/auth_request_body.dart';
import 'package:farmer/feauteres/onboarding/data/model/response/set_new_password/set_new_password_response.dart';
import 'package:farmer/feauteres/onboarding/data/repository/auth_repository.dart';

import '../model/login_req_model.dart';
import '../model/login_resp_model.dart';
import '../model/register_req_model.dart';

class AuthDataSource extends AnonymDataSource implements AuthRepository {
  final _url = "/connect/token";

  @override
  Future<LoginRespModel> login(LoginReqModel authRequestBody) async {
    final resp = await dio.post(
      '/v1/auth/sign-in',
      data: authRequestBody.toJson(),
    );
    validateResponse(resp);

    final model = LoginRespModel.fromJson(resp.data);
    return model;
  }

  @override
  Future<LoginRespModel> register(RegisterReqModel authRequestBody) async {
    final resp = await dio.post(
      '/v1/auth/sign-up',
      data: authRequestBody.toJson(),
    );
    validateResponse(resp);

    final model = LoginRespModel.fromJson(resp.data);
    return model;
  }

  @override
  Future<void> sendOtp(AuthRequestBody authRequestBody) async {
    final resp = await dio.post(
      _url,
      data: authRequestBody.toJson()..remove('runtimeType'),
    );
    validateResponse(resp);
  }

  @override
  Future<SetNewPasswordResponse> setNewPassword(
    AuthRequestBody authRequestBody,
  ) async {
    final resp = await dio.post(
      _url,
      data: authRequestBody.toJson()..remove('runtimeType'),
    );
    validateResponse(resp);

    if (resp.data is Map && resp.data['error_description'] != null) {
      throw ResponseError(message: resp.data['error_description']);
    }

    return SetNewPasswordResponse.fromJson(resp.data);
  }

  @override
  Future<(String, String)?> validateOtp(AuthRequestBody authRequestBody) async {
    final resp = await dio.post(
      _url,
      data: authRequestBody.toJson()..remove('runtimeType'),
    );
    validateResponse(resp);

    if (resp.data is Map && resp.data['error_description'] != null) {
      return (
        resp.data["error"] as String,
        resp.data["error_description"] as String,
      );
    }

    return null;
  }

  @override
  Future<void> revoke() async {
    await _revokeAccess();
    await _revokeRefresh();
  }

  Future<void> _revokeAccess() async {
    if (Tokens.access?.isNotEmpty ?? false) {
      final res = await dio.post(
        '/connect/revoke',
        data: {'token': Tokens.access, 'token_type_hint': 'access_token'},
      );

      validateResponse(res);
    }
  }

  Future<void> _revokeRefresh() async {
    if (Tokens.refresh?.isNotEmpty ?? false) {
      final res = await dio.post(
        '/connect/revoke',
        data: {'token': Tokens.refresh, 'token_type_hint': 'refresh_token'},
      );

      validateResponse(res);
    }
  }
}
