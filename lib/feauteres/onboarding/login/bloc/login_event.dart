part of 'login_bloc.dart';

@freezed
sealed class LoginEvent with _$LoginEvent implements GenericEvent {
  const factory LoginEvent.start({
    required String username,
    required String password,
  }) = _Start;
}
