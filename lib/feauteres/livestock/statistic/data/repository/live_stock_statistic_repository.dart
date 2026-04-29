import '../data_source/live_stock_statistic_data_source.dart';
import '../model/exp_inc_sum_model.dart';
import '../model/transaction_summary_req_model.dart';
import '../model/transaction_summary_resp_model.dart';

abstract class LiveStockStatisticRepository {
  factory LiveStockStatisticRepository() => _LiveStockStatisticRepositoryImpl();

  Future<List<TransactionSummaryRespModel>> getTransactionSummary({
    required int directionId,
    required TransactionSummaryReqModel reqModel,
  });
  Future<ExpIncSumModel> getExpIncSummary(int userPetId);
  Future<void> addRecommendationExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
    required String name,
    required int quantity,
  });
  Future<void> addRecommendationIncome({
    required int userPetsId,
    required bool isDecreas,
    required int price,
    required String name,
    required int quantity,
  });
  Future<void> getCount({
    required String directionId,
  });
}

class _LiveStockStatisticRepositoryImpl
    implements LiveStockStatisticRepository {
  final _dataSource = LiveStockStatisticDataSource();

  @override
  Future<List<TransactionSummaryRespModel>> getTransactionSummary({
    required int directionId,
    required TransactionSummaryReqModel reqModel,
  }) {
    return _dataSource.getTransactionSummary(
      directionId: directionId,
      reqModel: reqModel,
    );
  }

  @override
  Future<ExpIncSumModel> getExpIncSummary(int userPetId) {
    return _dataSource.getExpIncSummary(userPetId);
  }

  @override
  Future<void> addRecommendationExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
    required String name,
    required int quantity,
  }) {
    return _dataSource.addRecommendationExpense(
      userPetsId: userPetsId,
      recommendationId: recommendationId,
      price: price,
      name: name,
      quantity: quantity,
    );
  }

  @override
  Future<void> addRecommendationIncome({
    required int userPetsId,
    required bool isDecreas,
    required int price,
    required String name,
    required int quantity,
  }) {
    return _dataSource.addRecommendationIncome(
      userPetsId: userPetsId,
      isDecreas: isDecreas,
      price: price,
      name: name,
      quantity: quantity,
    );
  }

  @override
  Future<void> getCount({
    required String directionId,
  }) {
    return _dataSource.getCount(directionId: directionId);
  }
}
