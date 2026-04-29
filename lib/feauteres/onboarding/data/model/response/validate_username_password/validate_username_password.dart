// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'validate_username_password.freezed.dart';
part 'validate_username_password.g.dart';

@freezed
sealed class ValidateUsernamePassword with _$ValidateUsernamePassword {
  const factory ValidateUsernamePassword({
    String? workflowInstanceId,
    String? workflowState,
    String? error,
    bool? switchNextItem,
    @JsonKey(name: 'error_description') String? errorDescription,
    bool? requiresCaptcha,
    @JsonKey(name: 'access_token') String? accessToken,
    @JsonKey(name: 'token_type') String? tokenType,
    @JsonKey(name: 'expires_in') int? expiresIn,
    @JsonKey(name: 'id_token') String? idToken,
    @JsonKey(name: 'refresh_token') String? refreshToken,
  }) = _ValidateUsernamePassword;

  factory ValidateUsernamePassword.fromJson(Map<String, Object?> json) =>
      _$ValidateUsernamePasswordFromJson(json);
}
