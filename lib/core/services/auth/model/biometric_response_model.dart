import 'package:freezed_annotation/freezed_annotation.dart';

part 'biometric_response_model.freezed.dart';
part 'biometric_response_model.g.dart';

enum BiometricAuthStatus { failure, success }

@freezed
sealed class BiometricResponseModel with _$BiometricResponseModel {
  const factory BiometricResponseModel({
    required BiometricAuthStatus biometricAuthStatus,
    String? errorMessage,
    String? biometricKey,
  }) = _BiometricResponseModel;

  factory BiometricResponseModel.fromJson(Map<String, Object?> json) =>
      _$BiometricResponseModelFromJson(json);
}
