import 'package:freezed_annotation/freezed_annotation.dart';

import '../enums.dart';

part 'register_req_model.freezed.dart';
part 'register_req_model.g.dart';

@freezed
sealed class RegisterReqModel with _$RegisterReqModel {
  const factory RegisterReqModel({
    required String username,
    required String password,
    @Default(UserRoleEnum.ADMIN) UserRoleEnum role,
  }) = _RegisterReqModel;

  factory RegisterReqModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterReqModelFromJson(json);
}
