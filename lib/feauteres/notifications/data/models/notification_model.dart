// ignore_for_file: invalid_annotation_target

import 'package:farmer/core/helpers.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
sealed class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required int id,
    required String content,
    bool? read,
    @JsonKey(
      name: "createDate",
      fromJson: dateTimeFromJson,
      toJson: dateTimeToJson,
    )
    required DateTime? createDate,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, Object?> json) =>
      _$NotificationModelFromJson(json);
}
