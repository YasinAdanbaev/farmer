part of 'crop_profile_bloc.dart';

@freezed
sealed class CropProfileEvent with _$CropProfileEvent implements GenericEvent {
  const factory CropProfileEvent.get({
    required int directionId,
  }) = _Get;
}
