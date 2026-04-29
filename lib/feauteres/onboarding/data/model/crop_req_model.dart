import 'package:freezed_annotation/freezed_annotation.dart';

part 'crop_req_model.freezed.dart';
part 'crop_req_model.g.dart';

@freezed
sealed class CropReqModel with _$CropReqModel {
  const factory CropReqModel({
    required int sectionsId,
    required int directionId,
    required int quantity,
  }) = _CropReqModel;

  factory CropReqModel.fromJson(Map<String, dynamic> json) =>
      _$CropReqModelFromJson(json);
}
