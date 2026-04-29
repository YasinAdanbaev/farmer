part of 'livestock_count_bloc.dart';

@freezed
class LiveStockCountState with _$LiveStockCountState {
  const factory LiveStockCountState.initial() = LiveStockCountInitial;
  const factory LiveStockCountState.loading() = LiveStockCountLoading;
  const factory LiveStockCountState.error(String message) = LiveStockCountError;
  const factory LiveStockCountState.fetched() = LiveStockCountFetched;
}
