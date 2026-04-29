import 'package:farmer/feauteres/onboarding/data/model/response/otp_option/otp_option_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_otp_response.freezed.dart';
part 'send_otp_response.g.dart';

@freezed
sealed class SendOtpResponse with _$SendOtpResponse {
  const factory SendOtpResponse({
    String? workflowInstanceId,
    String? workflowState,
    List<OtpOptionModel>? options,
  }) = _SendSecondOtpResponse;

  factory SendOtpResponse.fromJson(Map<String, Object?> json) =>
      _$SendOtpResponseFromJson(json);
}
