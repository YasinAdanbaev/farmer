part of 'notification_bloc.dart';

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState.initial() = NotificationInitial;
  const factory NotificationState.loading() = NotificationLoading;
  const factory NotificationState.error({
    required String errorMessage,
  }) = NotificationError;
  const factory NotificationState.loaded({
    required int totalCount,
    required int unreadCount,
    required int pageKey,
    required List<NotificationModel> notificationList,
  }) = NotificationLoaded;
  const factory NotificationState.cleared() = NotificationCleared;
  const factory NotificationState.readAll() = NotificationReadAllState;
  const factory NotificationState.refresh() = NotificationRefresh;
  const factory NotificationState.deleted({
    required int id,
  }) = NotificationDeleted;
  const factory NotificationState.selected({
    required int id,
  }) = NotificationSelected;
  const factory NotificationState.unselect({
    required int id,
  }) = NotificationUnSelected;
}
