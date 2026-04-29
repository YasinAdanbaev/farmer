part of 'static_add_sum_bloc.dart';

@freezed
sealed class StaticAddSumEvent
    with _$StaticAddSumEvent
    implements GenericEvent {
  const factory StaticAddSumEvent.addExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
    required String name,
    required int quantity,
  }) = _AddExpense;

  const factory StaticAddSumEvent.addIncome({
    required int userPetsId,
    required bool isDecreas,
    required int price,
    required String name,
    required int quantity,
  }) = _AddIncome;
}
