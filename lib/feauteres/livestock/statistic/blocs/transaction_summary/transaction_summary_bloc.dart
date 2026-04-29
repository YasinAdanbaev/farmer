import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:intl/intl.dart';

import '../../data/model/transaction_summary_req_model.dart';
import '../../data/model/transaction_summary_resp_model.dart';
import '../../data/repository/live_stock_statistic_repository.dart';

part 'transaction_summary_event.dart';
part 'transaction_summary_state.dart';
part 'transaction_summary_bloc.freezed.dart';

class TransactionSummaryBloc
    extends AutoBloc<TransactionSummaryEvent, TransactionSummaryState> {
  TransactionSummaryBloc() : super(const TransactionSummaryState.initial()) {
    on<_Get>((event, emit) async {
      emit(const TransactionSummaryState.loading());

      final DateFormat df = DateFormat('yyyy-MM-dd');
      final startDate = event.startDate;
      final endDate = event.endDate;
      final resp = await _repo.getTransactionSummary(
        directionId: event.directionId,
        reqModel: TransactionSummaryReqModel(
          sectionId: event.sectionId,
          startDate: startDate != null ? df.format(startDate) : null,
          endDate: endDate != null ? df.format(endDate) : null,
        ),
      );

      emit(TransactionSummaryState.fetched(data: resp));
    });

    on<ResetEvent>(
        (event, emit) => emit(const TransactionSummaryState.initial()));
  }

  final _repo = LiveStockStatisticRepository();

  @override
  TransactionSummaryState errorFactory(String message) {
    return TransactionSummaryState.error(message);
  }
}
