part of 'income_add_bloc.dart';

@freezed
class IncomeAddState with _$IncomeAddState {
  const factory IncomeAddState.initial() = IncomeAddInitial;
  const factory IncomeAddState.loading() = IncomeAddLoading;
  const factory IncomeAddState.error(String message) = IncomeAddError;
  const factory IncomeAddState.fetched() = IncomeAddFetched;
}
