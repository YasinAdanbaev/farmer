part of 'profile_crop_bloc.dart';

@freezed
class ProfileCropState with _$ProfileCropState {
  const factory ProfileCropState.initial() = ProfileCropInitial;
  const factory ProfileCropState.loading() = ProfileCropLoading;
  const factory ProfileCropState.error(String message) = ProfileCropError;
  const factory ProfileCropState.fetched({
    required ProfileModel data,
  }) = ProfileCropFetched;
}
