import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/model/exp_inc_sum_model.dart';
import '../../data/repository/crop_home_repository.dart';

part 'exp_inc_sum_direction_event.dart';
part 'exp_inc_sum_direction_state.dart';
part 'exp_inc_sum_direction_bloc.freezed.dart';

class ExpIncSumDirectionBloc
    extends AutoBloc<ExpIncSumDirectionEvent, ExpIncSumDirectionState> {
  ExpIncSumDirectionBloc() : super(const ExpIncSumDirectionState.initial()) {
    on<_Get>((event, emit) async {
      emit(const ExpIncSumDirectionState.loading());

      final resp = await _repo.getExpIncSummaryDirection(event.directionId);

      emit(ExpIncSumDirectionState.fetched(data: resp));
    });

    on<ResetEvent>(
        (event, emit) => emit(const ExpIncSumDirectionState.initial()));
  }

  final _repo = CropHomeRepository();

  @override
  ExpIncSumDirectionState errorFactory(String message) {
    return ExpIncSumDirectionState.error(message);
  }
}
