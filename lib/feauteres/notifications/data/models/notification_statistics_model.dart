import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_statistics_model.freezed.dart';
part 'notification_statistics_model.g.dart';

@freezed
sealed class NotificationStatisticsModel with _$NotificationStatisticsModel {
  const factory NotificationStatisticsModel({
    required int totalCount,
    required int unreadCount,
  }) = _NotificationStatisticsModel;

  factory NotificationStatisticsModel.fromJson(Map<String, Object?> json) =>
      _$NotificationStatisticsModelFromJson(json);
}
