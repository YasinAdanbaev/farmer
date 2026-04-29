import 'package:freezed_annotation/freezed_annotation.dart';

part 'recommendation_model.freezed.dart';
part 'recommendation_model.g.dart';

@freezed
sealed class RecommendationModel with _$RecommendationModel {
  const factory RecommendationModel({
    required int id,
    required String name,
    required String description,
    required int sectionId,
    required int seasonId,
    required int durationMonths,
    required int directionId,
    required bool did,
  }) = _RecommendationModel;

  factory RecommendationModel.fromJson(Map<String, dynamic> json) =>
      _$RecommendationModelFromJson(json);
}
