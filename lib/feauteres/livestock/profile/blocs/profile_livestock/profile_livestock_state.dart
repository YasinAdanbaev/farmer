part of 'profile_livestock_bloc.dart';

@freezed
class ProfileLiveStockState with _$ProfileLiveStockState {
  const factory ProfileLiveStockState.initial() = ProfileLiveStockInitial;
  const factory ProfileLiveStockState.loading() = ProfileLiveStockLoading;
  const factory ProfileLiveStockState.error(String message) =
      ProfileLiveStockError;
  const factory ProfileLiveStockState.fetched({
    required ProfileModel data,
  }) = ProfileLiveStockFetched;
}
