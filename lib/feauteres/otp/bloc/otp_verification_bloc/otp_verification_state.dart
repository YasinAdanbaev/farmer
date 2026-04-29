part of 'otp_verification_bloc.dart';

@freezed
class OtpVerificationState with _$OtpVerificationState {
  const factory OtpVerificationState.initial() = OtpVerificationInitial;
  const factory OtpVerificationState.loading() = OtpVerificationLoading;
  const factory OtpVerificationState.success() = OtpVerificationSuccess;
  const factory OtpVerificationState.error(String message, bool isBlocked) =
      OtpVerificationError;
}
