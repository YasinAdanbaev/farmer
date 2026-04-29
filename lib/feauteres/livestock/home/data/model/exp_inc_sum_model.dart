import 'package:freezed_annotation/freezed_annotation.dart';

part 'exp_inc_sum_model.freezed.dart';
part 'exp_inc_sum_model.g.dart';

@freezed
sealed class ExpIncSumModel with _$ExpIncSumModel {
  const factory ExpIncSumModel({
    required int expenses,
    required int income,
    required int performance,
  }) = _ExpIncSumModel;

  factory ExpIncSumModel.fromJson(Map<String, dynamic> json) =>
      _$ExpIncSumModelFromJson(json);
}
