import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/model/exp_inc_sum_model.dart';
import '../../data/repository/live_stock_statistic_repository.dart';

part 'exp_inc_sum_event.dart';
part 'exp_inc_sum_state.dart';
part 'exp_inc_sum_bloc.freezed.dart';

class ExpIncSumBloc extends AutoBloc<ExpIncSumEvent, ExpIncSumState> {
  ExpIncSumBloc() : super(const ExpIncSumState.initial()) {
    on<_Get>((event, emit) async {
      emit(const ExpIncSumState.loading());

      final resp = await _repo.getExpIncSummary(event.userPetId);

      emit(ExpIncSumState.fetched(data: resp));
    });

    on<ResetEvent>((event, emit) => emit(const ExpIncSumState.initial()));
  }

  final _repo = LiveStockStatisticRepository();

  @override
  ExpIncSumState errorFactory(String message) {
    return ExpIncSumState.error(message);
  }
}
