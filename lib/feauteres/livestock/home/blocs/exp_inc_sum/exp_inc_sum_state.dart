part of 'exp_inc_sum_bloc.dart';

@freezed
class ExpIncSumState with _$ExpIncSumState {
  const factory ExpIncSumState.initial() = ExpIncSumInitial;
  const factory ExpIncSumState.loading() = ExpIncSumLoading;
  const factory ExpIncSumState.error(String message) = ExpIncSumError;
  const factory ExpIncSumState.fetched({
    required ExpIncSumModel data,
  }) = ExpIncSumFetched;
}
