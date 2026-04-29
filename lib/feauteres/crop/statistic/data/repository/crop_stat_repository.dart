import '../data_source/crop_rec_data_source.dart';
import '../model/breed_model.dart';
import '../model/exp_inc_sum_model.dart';
import '../model/transaction_summary_req_model.dart';
import '../model/transaction_summary_resp_model.dart';

abstract class CropStatisticRepository {
  factory CropStatisticRepository() => _CropStatRepositoryImpl();

  Future<List<BreedModel>> getUserBreed(int directionId);
  Future<ExpIncSumModel> getExpIncSummary(int userPetId);
  Future<List<TransactionSummaryRespModel>> getTransactionSummary({
    required int directionId,
    required TransactionSummaryReqModel reqModel,
  });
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
}

class _CropStatRepositoryImpl implements CropStatisticRepository {
  final _dataSource = CropStatDataSource();

  @override
  Future<List<BreedModel>> getUserBreed(int directionId) {
    return _dataSource.getUserBreed(directionId);
  }

  @override
  Future<ExpIncSumModel> getExpIncSummary(int userPetId) {
    return _dataSource.getExpIncSummary(userPetId);
  }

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
}
