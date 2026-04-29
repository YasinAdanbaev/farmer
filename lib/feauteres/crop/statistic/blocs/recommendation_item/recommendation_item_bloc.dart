import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/repository/crop_stat_repository.dart';

part 'recommendation_item_event.dart';
part 'recommendation_item_state.dart';
part 'recommendation_item_bloc.freezed.dart';

class RecommendationItemBloc
    extends AutoBloc<RecommendationItemEvent, RecommendationItemState> {
  RecommendationItemBloc() : super(const RecommendationItemState.initial()) {
    on<_AddExpense>((event, emit) async {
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

    on<_AddIncome>((event, emit) async {
      emit(const RecommendationItemState.loading());

      await _repo.addRecommendationIncome(
        userPetsId: event.userPetsId,
        isDecreas: event.isDecreas,
        price: event.price,
        name: event.name,
        quantity: event.quantity,
      );

      emit(const RecommendationItemState.fetched());
    });

    on<ResetEvent>(
        (event, emit) => emit(const RecommendationItemState.initial()));
  }

  final _repo = CropStatisticRepository();

  @override
  RecommendationItemState errorFactory(String message) {
    return RecommendationItemState.error(message);
  }
}
