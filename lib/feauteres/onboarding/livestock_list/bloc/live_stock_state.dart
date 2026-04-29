part of 'live_stock_bloc.dart';

@freezed
class LiveStockState with _$LiveStockState {
  const factory LiveStockState.initial() = LiveStockInitial;
  const factory LiveStockState.loading() = LiveStockLoading;
  const factory LiveStockState.error(String message) = LiveStockError;
  const factory LiveStockState.fetched() = LiveStockFetched;
}
