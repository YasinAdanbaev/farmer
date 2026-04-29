import 'package:freezed_annotation/freezed_annotation.dart';

import 'recommendation_model.dart';

part 'recommendation_group_model.freezed.dart';
part 'recommendation_group_model.g.dart';

@freezed
sealed class RecommendationGroupModel with _$RecommendationGroupModel {
  const factory RecommendationGroupModel({
    required int id,
    required String name,
    required String description,
    required List<RecommendationModel> recommendations,
  }) = _RecommendationGroupModel;

  factory RecommendationGroupModel.fromJson(Map<String, dynamic> json) =>
      _$RecommendationGroupModelFromJson(json);
}
