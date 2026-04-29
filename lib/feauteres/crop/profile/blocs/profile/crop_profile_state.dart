part of 'crop_profile_bloc.dart';

@freezed
class CropProfileState with _$CropProfileState {
  const factory CropProfileState.initial() = CropProfileInitial;
  const factory CropProfileState.loading() = CropProfileLoading;
  const factory CropProfileState.error(String message) = CropProfileError;
  const factory CropProfileState.fetched({
    required int data,
  }) = CropProfileFetched;
}
