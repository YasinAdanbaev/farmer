part of 'profile_livestock_bloc.dart';

@freezed
sealed class ProfileLiveStockEvent
    with _$ProfileLiveStockEvent
    implements GenericEvent {
  const factory ProfileLiveStockEvent.get() = _Get;
}
