part of 'live_stock_bloc.dart';

@freezed
sealed class LiveStockEvent with _$LiveStockEvent implements GenericEvent {
  const factory LiveStockEvent.start({
    required List<LiveStockReqModel> list,
  }) = _Start;
}
