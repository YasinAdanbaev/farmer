import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/repository/live_stock_statistic_repository.dart';

part 'static_add_sum_event.dart';
part 'static_add_sum_state.dart';
part 'static_add_sum_bloc.freezed.dart';

class StaticAddSumBloc extends AutoBloc<StaticAddSumEvent, StaticAddSumState> {
  StaticAddSumBloc() : super(const StaticAddSumState.initial()) {
    on<_AddExpense>((event, emit) async {
      emit(const StaticAddSumState.loading());

      await _repo.addRecommendationExpense(
        userPetsId: event.userPetsId,
        recommendationId: event.recommendationId,
        price: event.price,
        name: event.name,
        quantity: event.quantity,
      );

      emit(const StaticAddSumState.fetched());
    });

    on<_AddIncome>((event, emit) async {
      emit(const StaticAddSumState.loading());

      await _repo.addRecommendationIncome(
        userPetsId: event.userPetsId,
        isDecreas: event.isDecreas,
        price: event.price,
        name: event.name,
        quantity: event.quantity,
      );

      emit(const StaticAddSumState.fetched());
    });

    on<ResetEvent>((event, emit) => emit(const StaticAddSumState.initial()));
  }

  final _repo = LiveStockStatisticRepository();

  @override
  StaticAddSumState errorFactory(String message) {
    return StaticAddSumState.error(message);
  }
}
