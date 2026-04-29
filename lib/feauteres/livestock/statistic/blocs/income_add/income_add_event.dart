part of 'income_add_bloc.dart';

@freezed
sealed class IncomeAddEvent with _$IncomeAddEvent implements GenericEvent {
  const factory IncomeAddEvent.start({
    required int userPetsId,
    required bool isDecreas,
    required int price,
    required String name,
    required int quantity,
  }) = _Start;
}
