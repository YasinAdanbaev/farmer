part of 'exp_inc_sum_direction_bloc.dart';

@freezed
class ExpIncSumDirectionState with _$ExpIncSumDirectionState {
  const factory ExpIncSumDirectionState.initial() = ExpIncSumDirectionInitial;
  const factory ExpIncSumDirectionState.loading() = ExpIncSumDirectionLoading;
  const factory ExpIncSumDirectionState.error(String message) = ExpIncSumDirectionError;
  const factory ExpIncSumDirectionState.fetched({
    required ExpIncSumModel data,
  }) = ExpIncSumDirectionFetched;
}
