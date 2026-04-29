import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_resp_model.freezed.dart';
part 'login_resp_model.g.dart';

@freezed
sealed class LoginRespModel with _$LoginRespModel {
  const factory LoginRespModel({
    required int id,
    required String username,
    required String token,
    required String role,
  }) = _LoginRespModel;

  factory LoginRespModel.fromJson(Map<String, dynamic> json) =>
      _$LoginRespModelFromJson(json);
}
