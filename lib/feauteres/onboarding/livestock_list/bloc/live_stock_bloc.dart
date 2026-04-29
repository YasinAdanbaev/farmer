import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/model/live_stock_req_model.dart';
import '../../data/repository/business_repository.dart';

part 'live_stock_event.dart';
part 'live_stock_state.dart';
part 'live_stock_bloc.freezed.dart';

class LiveStockBloc extends AutoBloc<LiveStockEvent, LiveStockState> {
  LiveStockBloc() : super(const LiveStockState.initial()) {
    on<_Start>((event, emit) async {
      emit(const LiveStockState.loading());

      await _repo.saveLiveStock(event.list);

      emit(LiveStockState.fetched());
    });

    on<ResetEvent>((event, emit) => emit(const LiveStockState.initial()));
  }

  final _repo = BusinessRepository();

  @override
  LiveStockState errorFactory(String message) {
    return LiveStockState.error(message);
  }
}
