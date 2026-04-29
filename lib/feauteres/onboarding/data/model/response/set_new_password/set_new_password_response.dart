// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'set_new_password_response.freezed.dart';
part 'set_new_password_response.g.dart';

@freezed
sealed class SetNewPasswordResponse with _$SetNewPasswordResponse {
  const factory SetNewPasswordResponse({
    String? error,
    @JsonKey(name: 'error_description') String? errorDescription,
    @JsonKey(name: 'access_token') String? accessToken,
    @JsonKey(name: 'token_type') String? tokenType,
    @JsonKey(name: 'expires_in') int? expiresIn,
    @JsonKey(name: 'refresh_token') String? refreshToken,
  }) = _SetNewPasswordResponse;

  factory SetNewPasswordResponse.fromJson(Map<String, Object?> json) =>
      _$SetNewPasswordResponseFromJson(json);
}
