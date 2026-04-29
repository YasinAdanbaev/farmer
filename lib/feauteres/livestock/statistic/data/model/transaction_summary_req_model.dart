import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_summary_req_model.freezed.dart';
part 'transaction_summary_req_model.g.dart';

@freezed
sealed class TransactionSummaryReqModel with _$TransactionSummaryReqModel {
  const factory TransactionSummaryReqModel({
    required int sectionId,
    String? startDate,
    String? endDate,
  }) = _TransactionSummaryReqModel;

  factory TransactionSummaryReqModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionSummaryReqModelFromJson(json);
}
