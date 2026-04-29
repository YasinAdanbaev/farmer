part of 'transaction_summary_bloc.dart';

@freezed
class TransactionSummaryState with _$TransactionSummaryState {
  const factory TransactionSummaryState.initial() = TransactionSummaryInitial;
  const factory TransactionSummaryState.loading() = TransactionSummaryLoading;
  const factory TransactionSummaryState.error(String message) =
      TransactionSummaryError;
  const factory TransactionSummaryState.fetched({
    required List<TransactionSummaryRespModel> data,
  }) = TransactionSummaryFetched;
}
