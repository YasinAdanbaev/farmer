part of 'profitability_bloc.dart';

@freezed
class ProfitabilityState with _$ProfitabilityState {
  const factory ProfitabilityState.initial() = ProfitabilityInitial;
  const factory ProfitabilityState.loading() = ProfitabilityLoading;
  const factory ProfitabilityState.error(String message) = ProfitabilityError;
  const factory ProfitabilityState.fetched({
    required int data,
  }) = ProfitabilityFetched;
}
