part of 'transaction_summary_bloc.dart';

@freezed
sealed class TransactionSummaryEvent
    with _$TransactionSummaryEvent
    implements GenericEvent {
  const factory TransactionSummaryEvent.get({
    required int directionId,
    required int sectionId,
    DateTime? startDate,
    DateTime? endDate,
  }) = _Get;
}
