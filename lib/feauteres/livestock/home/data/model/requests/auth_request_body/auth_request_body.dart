// ignore_for_file: invalid_annotation_target

import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

part 'auth_request_body.freezed.dart';
part 'auth_request_body.g.dart';

@freezed
sealed class AuthRequestBody with _$AuthRequestBody {
  const factory AuthRequestBody.validateUsernamePasswordIban({
    @JsonKey(name: 'grant_type')
    @Default("FlowIbSecurityEuropa.ValidateUserNamePasswordAndIban")
    String grantType,
    required String username,
    required String password,
    required String iban,
  }) = ValidateUsernamePasswordIban;

  const factory AuthRequestBody.validateUsernamePassword({
    @JsonKey(name: 'grant_type')
    @Default("FlowIbSecurityEuropa.ValidateUsernameAndPassword")
    String grantType,
    required String username,
    required String password,
    @Default(false) bool viaBioAuth,
  }) = ValidateUsernamePassword;

  const factory AuthRequestBody.sendOtp({
    @JsonKey(name: 'grant_type')
    @Default("FlowIbSecurityEuropa.SendOtp")
    String grantType,
    required String workflowInstanceId,
    required String phoneNumber,
  }) = SendOtp;

  const factory AuthRequestBody.validateOtp({
    @JsonKey(name: 'grant_type')
    @Default("FlowIbSecurityEuropa.ValidateOtp")
    String grantType,
    required String workflowInstanceId,
    required String identifier,
    required String code,
  }) = ValidateOtp;

  const factory AuthRequestBody.setNewPassword({
    @JsonKey(name: 'grant_type')
    @Default("FlowIbSecurityEuropa.SetNewPassword")
    String grantType,
    required String workflowInstanceId,
    required String newPassword,
    required String newPasswordConfirm,
  }) = SetNewPassword;

  const factory AuthRequestBody.login({
    @JsonKey(name: 'grant_type')
    @Default("FlowIbSecurityEuropa.ValidateUsernameAndPassword")
    String grantType,
    required String username,
    required String password,
  }) = Login;

  factory AuthRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AuthRequestBodyFromJson(json);
}
