import 'package:freezed_annotation/freezed_annotation.dart';

part 'live_stock_req_model.freezed.dart';
part 'live_stock_req_model.g.dart';

@freezed
sealed class LiveStockReqModel with _$LiveStockReqModel {
  const factory LiveStockReqModel({
    required int sectionsId,
    required int directionId,
    required int quantity,
    required int month,
  }) = _LiveStockReqModel;

  factory LiveStockReqModel.fromJson(Map<String, dynamic> json) =>
      _$LiveStockReqModelFromJson(json);
}
