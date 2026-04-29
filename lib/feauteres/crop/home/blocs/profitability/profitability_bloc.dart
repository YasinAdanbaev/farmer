import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/repository/crop_home_repository.dart';

part 'profitability_event.dart';
part 'profitability_state.dart';
part 'profitability_bloc.freezed.dart';

class ProfitabilityBloc
    extends AutoBloc<ProfitabilityEvent, ProfitabilityState> {
  ProfitabilityBloc() : super(const ProfitabilityState.initial()) {
    on<_Get>((event, emit) async {
      emit(const ProfitabilityState.loading());

      final resp = await _repo.getProfitability(event.directionId);

      emit(ProfitabilityState.fetched(data: resp));
    });

    on<ResetEvent>((event, emit) => emit(const ProfitabilityState.initial()));
  }

  final _repo = CropHomeRepository();

  @override
  ProfitabilityState errorFactory(String message) {
    return ProfitabilityState.error(message);
  }
}
