import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

part 'validata_username_password_iban.freezed.dart';
part 'validata_username_password_iban.g.dart';

@freezed
sealed class ValidateUsernamePasswordIban with _$ValidateUsernamePasswordIban {
  const factory ValidateUsernamePasswordIban({
    String? workflowInstanceId,
    String? workflowState,
  }) = _ValidateUsernamePasswordIban;

  factory ValidateUsernamePasswordIban.fromJson(Map<String, dynamic> json) =>
      _$ValidateUsernamePasswordIbanFromJson(json);
}
