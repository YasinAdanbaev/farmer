part of 'notification_stat_bloc.dart';

@freezed
class NotificationStatEvent
    with _$NotificationStatEvent
    implements GenericEvent {
  const factory NotificationStatEvent.get() = _NotificationStatGet;
}
