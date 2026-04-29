part of 'user_breed_bloc.dart';

@freezed
class UserBreedState with _$UserBreedState {
  const factory UserBreedState.initial() = UserBreedInitial;
  const factory UserBreedState.loading() = UserBreedLoading;
  const factory UserBreedState.error(String message) = UserBreedError;
  const factory UserBreedState.fetched({
    required List<BreedModel> list,
  }) = UserBreedFetched;
}
