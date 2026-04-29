part of 'otp_verification_bloc.dart';

@freezed
sealed class OtpVerificationEvent
    with _$OtpVerificationEvent
    implements GenericEvent {
  const factory OtpVerificationEvent.validate(String code) = _Validate;
}
