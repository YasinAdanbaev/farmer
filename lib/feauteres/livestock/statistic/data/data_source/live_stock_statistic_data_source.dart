import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';
import 'package:farmer/feauteres/livestock/statistic/data/model/exp_inc_sum_model.dart';

import '../model/transaction_summary_req_model.dart';
import '../model/transaction_summary_resp_model.dart';
import '../repository/live_stock_statistic_repository.dart';

class LiveStockStatisticDataSource extends AuthorizedDataSource
    implements LiveStockStatisticRepository {
  @override
  Future<List<TransactionSummaryRespModel>> getTransactionSummary({
    required int directionId,
    required TransactionSummaryReqModel reqModel,
  }) async {
    final resp = await dio.get(
      '/transactions/search/$directionId',
      queryParameters: reqModel.toJson(),
    );
    validateResponse(resp);

    List<TransactionSummaryRespModel> list = [];

    final data = resp.data as List;
    for (int i = 0; i < data.length; i++) {
      final model = TransactionSummaryRespModel.fromJson(data[i]);
      list.add(model);
    }
    return list;
  }

  @override
  Future<ExpIncSumModel> getExpIncSummary(int userPetId) async {
    final resp = await dio.get('/transactions/percent/$userPetId');
    validateResponse(resp);

    final model = ExpIncSumModel.fromJson(resp.data);
    return model;
  }

  @override
  Future<void> addRecommendationExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
    required String name,
    required int quantity,
  }) async {
    final resp = await dio.post(
      '/transactions/expense/$userPetsId',
      queryParameters: {
        'recommendationId': recommendationId,
      },
      data: {
        'price': price,
        'description': name,
        'quantity': quantity,
      },
    );
    validateResponse(resp);

    return;
  }

  @override
  Future<void> addRecommendationIncome({
    required int userPetsId,
    required bool isDecreas,
    required int price,
    required String name,
    required int quantity,
  }) async {
    final resp = await dio.post(
      '/transactions/income/$userPetsId',
      queryParameters: {
        'decreases': isDecreas,
      },
      data: {
        'price': price,
        'description': name,
        'quantity': quantity,
      },
    );
    validateResponse(resp);

    return;
  }

  @override
  Future<void> getCount({
    required String directionId,
  }) async {
    final resp = await dio.get('/sections/count/$directionId');
    validateResponse(resp);

    return;
  }
}
