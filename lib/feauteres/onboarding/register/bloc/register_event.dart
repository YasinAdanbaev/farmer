part of 'register_bloc.dart';

@freezed
sealed class RegisterEvent with _$RegisterEvent implements GenericEvent {
  const factory RegisterEvent.start({
    required String username,
    required String password,
    UserRoleEnum? userRole,
  }) = _Start;
}
