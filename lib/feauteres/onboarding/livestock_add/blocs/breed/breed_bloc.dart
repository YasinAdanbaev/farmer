import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../../data/model/breed_model.dart';
import '../../../data/repository/business_repository.dart';

part 'breed_event.dart';
part 'breed_state.dart';
part 'breed_bloc.freezed.dart';

class BreedBloc extends AutoBloc<BreedEvent, BreedState> {
  BreedBloc() : super(const BreedState.initial()) {
    on<_Get>((event, emit) async {
      emit(const BreedState.loading());

      final resp = await _repo.getBreed(event.directionId);

      emit(BreedState.fetched(list: resp));
    });

    on<ResetEvent>((event, emit) => emit(const BreedState.initial()));
  }

  final _repo = BusinessRepository();

  @override
  BreedState errorFactory(String message) {
    return BreedState.error(message);
  }
}
