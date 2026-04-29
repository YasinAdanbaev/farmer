part of 'recommendation_item_bloc.dart';

@freezed
sealed class RecommendationItemEvent
    with _$RecommendationItemEvent
    implements GenericEvent {
  const factory RecommendationItemEvent.start({
    required int userPetsId,
    required int recommendationId,
    required int price,
  }) = _Start;
}
