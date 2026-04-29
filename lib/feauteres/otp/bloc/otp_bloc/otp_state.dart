part of 'otp_bloc.dart';

@freezed
class OtpState with _$OtpState {
  const factory OtpState.initial() = OtpInitial;
  const factory OtpState.loading() = OtpLoading;
  const factory OtpState.error(String message) = OtpError;
}
