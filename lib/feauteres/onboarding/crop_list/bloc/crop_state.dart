part of 'crop_bloc.dart';

@freezed
class CropState with _$CropState {
  const factory CropState.initial() = CropInitial;
  const factory CropState.loading() = CropLoading;
  const factory CropState.error(String message) = CropError;
  const factory CropState.fetched() = CropFetched;
}
