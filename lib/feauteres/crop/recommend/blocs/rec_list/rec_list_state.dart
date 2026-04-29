part of 'rec_list_bloc.dart';

@freezed
class RecListState with _$RecListState {
  const factory RecListState.initial() = RecListInitial;
  const factory RecListState.loading() = RecListLoading;
  const factory RecListState.error(String message) = RecListError;
  const factory RecListState.fetched({
    required List<RecommendationGroupModel> list,
  }) = RecListFetched;
}
