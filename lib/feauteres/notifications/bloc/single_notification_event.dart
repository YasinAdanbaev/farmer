part of 'single_notification_bloc.dart';

@freezed
class SingleNotificationEvent
    with _$SingleNotificationEvent
    implements GenericEvent {
  const factory SingleNotificationEvent.select() = _SingleNotificationSelect;
  const factory SingleNotificationEvent.unselect() =
      _SingleNotificationUnselect;
  const factory SingleNotificationEvent.delete({
    required String notificationId,
  }) = _SingleNotificationDelete;
}
