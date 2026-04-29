import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/feauteres/crop/recommend/data/repository/crop_rec_repository.dart';

import '../../data/model/breed_model.dart';

part 'user_breed_event.dart';
part 'user_breed_state.dart';
part 'user_breed_bloc.freezed.dart';

class UserBreedBloc extends AutoBloc<UserBreedEvent, UserBreedState> {
  UserBreedBloc() : super(const UserBreedState.initial()) {
    on<_Get>((event, emit) async {
      emit(const UserBreedState.loading());

      final resp = await _repo.getUserBreed(event.directionId);

      emit(UserBreedState.fetched(list: resp));
    });

    on<ResetEvent>((event, emit) => emit(const UserBreedState.initial()));
  }

  final _repo = CropRecRepository();

  @override
  UserBreedState errorFactory(String message) {
    return UserBreedState.error(message);
  }
}
