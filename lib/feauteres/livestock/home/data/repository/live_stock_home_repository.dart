import '../../../recommend/data/model/recommendation_group_model.dart';
import '../data_source/live_stock_home_data_source.dart';
import '../model/breed_model.dart';
import '../model/exp_inc_sum_model.dart';

abstract class LiveStockHomeRepository {
  factory LiveStockHomeRepository() => _LiveStockHomeRepositoryImpl();

  Future<int> getProfitability(int directionId);
  Future<List<BreedModel>> getUserBreed(int directionId);
  Future<ExpIncSumModel> getExpIncSummary(int userPetId);
  Future<void> addRecommendationExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
    required String name,
    required int quantity,
  });
  Future<List<RecommendationGroupModel>> getRecommendationList({
    required int directionId,
    required int sectionId,
  });
}

class _LiveStockHomeRepositoryImpl implements LiveStockHomeRepository {
  final _dataSource = LiveStockHomeDataSource();

  @override
  Future<int> getProfitability(int directionId) {
    return _dataSource.getProfitability(directionId);
  }

  @override
  Future<List<BreedModel>> getUserBreed(int directionId) {
    return _dataSource.getUserBreed(directionId);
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
  Future<List<RecommendationGroupModel>> getRecommendationList({
    required int directionId,
    required int sectionId,
  }) {
    return _dataSource.getRecommendationList(
      directionId: directionId,
      sectionId: sectionId,
    );
  }
}
