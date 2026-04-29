part of 'profile_crop_bloc.dart';

@freezed
sealed class ProfileCropEvent with _$ProfileCropEvent implements GenericEvent {
  const factory ProfileCropEvent.get() = _Get;
}
