part of 'profitability_bloc.dart';

@freezed
sealed class ProfitabilityEvent
    with _$ProfitabilityEvent
    implements GenericEvent {
  const factory ProfitabilityEvent.get({
    required int directionId,
  }) = _Get;
}
