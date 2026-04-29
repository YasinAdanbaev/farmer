part of 'exp_inc_sum_direction_bloc.dart';

@freezed
sealed class ExpIncSumDirectionEvent
    with _$ExpIncSumDirectionEvent
    implements GenericEvent {
  const factory ExpIncSumDirectionEvent.get({
    required int directionId,
  }) = _Get;
}
