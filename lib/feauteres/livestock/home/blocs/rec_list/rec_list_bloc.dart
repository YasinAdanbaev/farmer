import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../../recommend/data/model/recommendation_group_model.dart';
import '../../data/repository/live_stock_home_repository.dart';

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

      emit(RecListState.fetched(list: resp));
    });

    on<ResetEvent>((event, emit) => emit(const RecListState.initial()));
  }

  final _repo = LiveStockHomeRepository();

  @override
  RecListState errorFactory(String message) {
    return RecListState.error(message);
  }
}
