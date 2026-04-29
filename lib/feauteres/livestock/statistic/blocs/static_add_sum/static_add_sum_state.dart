part of 'static_add_sum_bloc.dart';

@freezed
class StaticAddSumState with _$StaticAddSumState {
  const factory StaticAddSumState.initial() = StaticAddSumInitial;
  const factory StaticAddSumState.loading() = StaticAddSumLoading;
  const factory StaticAddSumState.error(String message) = StaticAddSumError;
  const factory StaticAddSumState.fetched() = StaticAddSumFetched;
}
