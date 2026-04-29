part of 'user_breed_bloc.dart';

@freezed
sealed class UserBreedEvent with _$UserBreedEvent implements GenericEvent {
  const factory UserBreedEvent.get({
    required int directionId,
  }) = _Get;
}
