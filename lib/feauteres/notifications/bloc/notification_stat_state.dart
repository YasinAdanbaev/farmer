part of 'notification_stat_bloc.dart';

@freezed
class NotificationStatState with _$NotificationStatState {
  const factory NotificationStatState.initial() = NotificationStatInitial;
  const factory NotificationStatState.loading() = NotificationStatLoading;
  const factory NotificationStatState.error({
    required String errorMessage,
  }) = NotificationStatError;
  const factory NotificationStatState.loaded({
    required NotificationStatisticsModel notificationStatisticsModel,
    required bool isNotificationEnabledOnLogin,
  }) = NotificationStatLoaded;
}
