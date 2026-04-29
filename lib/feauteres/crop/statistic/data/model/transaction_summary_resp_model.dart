import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_summary_resp_model.freezed.dart';
part 'transaction_summary_resp_model.g.dart';

@freezed
sealed class TransactionSummaryRespModel with _$TransactionSummaryRespModel {
  const factory TransactionSummaryRespModel({
    required int id,
    required String profit,
    required int price,
    required String description,
    required String transactionDate,
    required int userPetId,
    required int quantity,
    required int income,
    required int expense,
  }) = _TransactionSummaryRespModel;

  factory TransactionSummaryRespModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionSummaryRespModelFromJson(json);
}
