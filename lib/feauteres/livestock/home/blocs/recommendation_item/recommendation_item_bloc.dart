import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/repository/live_stock_home_repository.dart';

part 'recommendation_item_event.dart';
part 'recommendation_item_state.dart';
part 'recommendation_item_bloc.freezed.dart';

class RecommendationItemBloc
    extends AutoBloc<RecommendationItemEvent, RecommendationItemState> {
  RecommendationItemBloc() : super(const RecommendationItemState.initial()) {
    on<_Start>((event, emit) async {
      emit(const RecommendationItemState.loading());

      await _repo.addRecommendationExpense(
        userPetsId: event.userPetsId,
        recommendationId: event.recommendationId,
        price: event.price,
        name: event.name,
        quantity: event.quantity,
      );

      emit(const RecommendationItemState.fetched());
    });

    on<ResetEvent>(
        (event, emit) => emit(const RecommendationItemState.initial()));
  }

  final _repo = LiveStockHomeRepository();

  @override
  RecommendationItemState errorFactory(String message) {
    return RecommendationItemState.error(message);
  }
}
