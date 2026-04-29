part of 'recommendation_item_bloc.dart';

@freezed
sealed class RecommendationItemEvent
    with _$RecommendationItemEvent
    implements GenericEvent {
  const factory RecommendationItemEvent.addExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
    required String name,
    required int quantity,
  }) = _AddExpense;

  const factory RecommendationItemEvent.addIncome({
    required int userPetsId,
    required bool isDecreas,
    required int price,
    required String name,
    required int quantity,
  }) = _AddIncome;
}
