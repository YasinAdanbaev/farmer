import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/model/exp_inc_sum_model.dart';
import '../../data/repository/live_stock_statistic_repository.dart';

part 'livestock_count_event.dart';
part 'livestock_count_state.dart';
part 'livestock_count_bloc.freezed.dart';

class LiveStockCountBloc
    extends AutoBloc<LiveStockCountEvent, LiveStockCountState> {
  LiveStockCountBloc() : super(const LiveStockCountState.initial()) {
    on<_Get>((event, emit) async {
      emit(const LiveStockCountState.loading());

      final resp = await _repo.getCount(directionId: event.directionId);

      emit(LiveStockCountState.fetched());
    });

    on<ResetEvent>((event, emit) => emit(const LiveStockCountState.initial()));
  }

  final _repo = LiveStockStatisticRepository();

  @override
  LiveStockCountState errorFactory(String message) {
    return LiveStockCountState.error(message);
  }
}
