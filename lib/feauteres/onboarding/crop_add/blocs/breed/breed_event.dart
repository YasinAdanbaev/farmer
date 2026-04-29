part of 'breed_bloc.dart';

@freezed
sealed class BreedEvent with _$BreedEvent implements GenericEvent {
  const factory BreedEvent.get({
    required int directionId,
  }) = _Get;
}
