import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/model/recommendation_group_model.dart';
import '../../data/repository/crop_rec_repository.dart';

part 'rec_list_event.dart';
part 'rec_list_state.dart';
part 'rec_list_bloc.freezed.dart';

class RecListBloc extends AutoBloc<RecListEvent, RecListState> {
  RecListBloc() : super(const RecListState.initial()) {
    on<_Get>((event, emit) async {
      emit(const RecListState.loading());

      if (event.sectionId == -1) {
        emit(const RecListState.fetched(list: []));
        return;
      }

      final resp = await _repo.getRecommendationList(
        directionId: event.directionId,
        sectionId: event.sectionId,
      );

      emit(RecListState.fetched(list: resp));
    });

    on<ResetEvent>((event, emit) => emit(const RecListState.initial()));
  }

  final _repo = CropRecRepository();

  @override
  RecListState errorFactory(String message) {
    return RecListState.error(message);
  }
}
