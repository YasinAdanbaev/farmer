part of 'notification_bloc.dart';

@freezed
class NotificationEvent with _$NotificationEvent implements GenericEvent {
  const factory NotificationEvent.get({
    required int pageKey,
    required int pageSize,
    required List<NotificationModel> notificationList,
  }) = _NotificationGet;
  const factory NotificationEvent.readAll() = _NotificationReadAll;
  const factory NotificationEvent.clear() = _NotificationClear;
  const factory NotificationEvent.select({
    required int id,
  }) = _NotificationSelect;
  const factory NotificationEvent.unselect({
    required int id,
  }) = _NotificationUnselect;
  const factory NotificationEvent.delete({
    required String notificationId,
  }) = _NotificationDelete;
}
