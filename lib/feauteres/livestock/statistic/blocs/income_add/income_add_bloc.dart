import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/repository/live_stock_statistic_repository.dart';

part 'income_add_event.dart';
part 'income_add_state.dart';
part 'income_add_bloc.freezed.dart';

class IncomeAddBloc extends AutoBloc<IncomeAddEvent, IncomeAddState> {
  IncomeAddBloc() : super(const IncomeAddState.initial()) {
    on<_Start>((event, emit) async {
      emit(const IncomeAddState.loading());

      await _repo.addRecommendationIncome(
        userPetsId: event.userPetsId,
        isDecreas: event.isDecreas,
        price: event.price,
        name: event.name,
        quantity: event.quantity,
      );

      emit(const IncomeAddState.fetched());
    });

    on<ResetEvent>((event, emit) => emit(const IncomeAddState.initial()));
  }

  final _repo = LiveStockStatisticRepository();

  @override
  IncomeAddState errorFactory(String message) {
    return IncomeAddState.error(message);
  }
}
