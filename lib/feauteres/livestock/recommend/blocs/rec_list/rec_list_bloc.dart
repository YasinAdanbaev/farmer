import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/model/recommendation_group_model.dart';
import '../../data/repository/live_stock_rec_repository.dart';

part 'rec_list_event.dart';
part 'rec_list_state.dart';
part 'rec_list_bloc.freezed.dart';

class RecListBloc extends AutoBloc<RecListEvent, RecListState> {
  RecListBloc() : super(const RecListState.initial()) {
    on<_Get>((event, emit) async {
      emit(const RecListState.loading());

      final resp = await _repo.getRecommendationList(
        directionId: event.directionId,
        sectionId: event.sectionId,
      );
      // List<RecommendationGroupModel> newList = [];
      // for (int i = 0; i < resp.length; i++) {
      //   if (resp[i].name.trim().isNotEmpty) {
      //     final recs =  resp[i].recommendations;
      //     newList.add(resp[i]);
      //   }
      // }

      emit(RecListState.fetched(list: resp));
    });

    on<ResetEvent>((event, emit) => emit(const RecListState.initial()));
  }

  final _repo = LiveStockRecRepository();

  @override
  RecListState errorFactory(String message) {
    return RecListState.error(message);
  }
}
