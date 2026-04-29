import 'package:freezed_annotation/freezed_annotation.dart';

import 'notification_model.dart';

part 'notification_list_model.freezed.dart';
part 'notification_list_model.g.dart';

@freezed
sealed class NotificationListModel with _$NotificationListModel {
  const factory NotificationListModel({
    required int totalCount,
    required int unreadCount,
    required int currentPage,
    required int pageSize,
    required int pageCount,
    required List<NotificationModel> items,
  }) = _NotificationListModel;

  factory NotificationListModel.fromJson(Map<String, Object?> json) =>
      _$NotificationListModelFromJson(json);
}
