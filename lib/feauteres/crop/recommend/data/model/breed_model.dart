import 'package:freezed_annotation/freezed_annotation.dart';

part 'breed_model.freezed.dart';
part 'breed_model.g.dart';

@freezed
sealed class BreedModel with _$BreedModel {
  const factory BreedModel({
    required int id,
    required String name,
    String? description,
    required int userPetsId,
  }) = _BreedModel;

  factory BreedModel.fromJson(Map<String, dynamic> json) =>
      _$BreedModelFromJson(json);
}
