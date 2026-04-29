import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_info_model.freezed.dart';
part 'device_info_model.g.dart';

@freezed
sealed class DeviceInfoModel with _$DeviceInfoModel {
  const factory DeviceInfoModel({
    required String id,
    String? model,
    String? platform,
    String? version,
    String? manufacturer,
    String? description,
    bool? faceEnabled,
    bool? fingerprintEnabled,
    String? deviceId,
  }) = _DeviceInfoModel;

  factory DeviceInfoModel.fromJson(Map<String, Object?> json) =>
      _$DeviceInfoModelFromJson(json);
}
