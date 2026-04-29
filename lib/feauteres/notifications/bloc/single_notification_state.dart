part of 'single_notification_bloc.dart';

@freezed
class SingleNotificationState with _$SingleNotificationState {
  const factory SingleNotificationState.initial({
    required NotificationModel notificationModel,
  }) = SingleNotificationInitial;
  const factory SingleNotificationState.loading({
    required NotificationModel notificationModel,
  }) = SingleNotificationLoading;
  const factory SingleNotificationState.selected({
    required NotificationModel notificationModel,
  }) = SingleNotificationSelected;
  const factory SingleNotificationState.deleted() = SingleNotificationDeleted;
}
