part of 'otp_bloc.dart';

@freezed
sealed class OtpEvent with _$OtpEvent implements GenericEvent {
  const factory OtpEvent.send({required String phoneNumber}) = _Send;
}
