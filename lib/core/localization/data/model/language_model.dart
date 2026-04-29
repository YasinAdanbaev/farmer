import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'language_model.freezed.dart';
part 'language_model.g.dart';

@freezed
sealed class LanguageModel with _$LanguageModel {
  const factory LanguageModel({
    required String? culture,
    Map<String, dynamic>? localizations,
  }) = _LanguageModel;

  factory LanguageModel.fromJson(Map<String, dynamic> json) =>
      _$LanguageModelFromJson(json);
}

List<LanguageModel> languageModelFromJson(String str) =>
    List<LanguageModel>.from(
      json.decode(str).map((x) => LanguageModel.fromJson(x)),
    );
