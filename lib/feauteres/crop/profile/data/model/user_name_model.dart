import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_name_model.freezed.dart';
part 'user_name_model.g.dart';

@freezed
sealed class UserNameModel with _$UserNameModel {
  const factory UserNameModel({
    required int id,
    required String name,
  }) = _UserNameModel;

  factory UserNameModel.fromJson(Map<String, dynamic> json) =>
      _$UserNameModelFromJson(json);
}
