part of 'breed_bloc.dart';

@freezed
class BreedState with _$BreedState {
  const factory BreedState.initial() = BreedInitial;
  const factory BreedState.loading() = BreedLoading;
  const factory BreedState.error(String message) = BreedError;
  const factory BreedState.fetched({
    required List<BreedModel> list,
  }) = BreedFetched;
}
