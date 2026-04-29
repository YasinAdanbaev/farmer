part of 'livestock_count_bloc.dart';

@freezed
sealed class LiveStockCountEvent
    with _$LiveStockCountEvent
    implements GenericEvent {
  const factory LiveStockCountEvent.get({
    required String directionId,
  }) = _Get;
}
