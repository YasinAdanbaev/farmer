import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_option_model.freezed.dart';
part 'otp_option_model.g.dart';

@freezed
sealed class OtpOptionModel with _$OtpOptionModel {
  const factory OtpOptionModel({
    String? identifier,
    String? description,
    bool? isDefault,
    bool? codeSent,
    String? code,
    int? codeExpireInSeconds,
    DesiredOtpMethodEnum? method,
  }) = _OtpOptionModel;

  factory OtpOptionModel.fromJson(Map<String, Object?> json) =>
      _$OtpOptionModelFromJson(json);
}

enum DesiredOtpMethodEnum {
  smsOtp('smsOtp'),
  ivnOtp('ivnOtp'),
  pushOtp('pushOtp'),
  emailOtp('emailOtp'),
  deviceOtp('deviceOtp'),
  faceRecognition('faceRecognition'),
  fingerprintRecognition('fingerprintRecognition'),
  none('none');

  const DesiredOtpMethodEnum(this.title);
  final String title;
}
