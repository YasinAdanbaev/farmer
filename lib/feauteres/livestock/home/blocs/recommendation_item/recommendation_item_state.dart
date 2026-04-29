part of 'recommendation_item_bloc.dart';

@freezed
class RecommendationItemState with _$RecommendationItemState {
  const factory RecommendationItemState.initial() = RecommendationItemInitial;
  const factory RecommendationItemState.loading() = RecommendationItemLoading;
  const factory RecommendationItemState.error(String message) =
      RecommendationItemError;
  const factory RecommendationItemState.fetched() = RecommendationItemFetched;
}
