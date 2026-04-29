part of 'create_password_bloc.dart';

@freezed
sealed class CreatePasswordEvent
    with _$CreatePasswordEvent
    implements GenericEvent {
  const factory CreatePasswordEvent.create(String password) = _Create;
}
