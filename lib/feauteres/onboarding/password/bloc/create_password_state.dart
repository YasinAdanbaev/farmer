part of 'create_password_bloc.dart';

@freezed
class CreatePasswordState with _$CreatePasswordState {
  const factory CreatePasswordState.initial() = CreatePasswordInitial;
  const factory CreatePasswordState.loading() = CreatePasswordLoading;
  const factory CreatePasswordState.success() = CreatePasswordSuccess;
  const factory CreatePasswordState.error(String message) = CreatePasswordError;
}
