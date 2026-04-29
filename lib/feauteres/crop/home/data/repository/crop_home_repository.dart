import '../../../recommend/data/model/recommendation_group_model.dart';
import '../data_source/crop_home_data_source.dart';
import '../model/breed_model.dart';
import '../model/exp_inc_sum_model.dart';

abstract class CropHomeRepository {
  factory CropHomeRepository() => _CropHomeRepositoryImpl();

  Future<int> getProfitability(int directionId);
  Future<List<BreedModel>> getUserBreed(int directionId);
  Future<ExpIncSumModel> getExpIncSummary(int userPetId);
  Future<ExpIncSumModel> getExpIncSummaryDirection(int directionId);
  Future<void> addRecommendationExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
  });
  Future<List<RecommendationGroupModel>> getRecommendationList({
    required int directionId,
    required int sectionId,
  });
}

class _CropHomeRepositoryImpl implements CropHomeRepository {
  final _dataSource = CropHomeDataSource();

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
  Future<ExpIncSumModel> getExpIncSummaryDirection(int directionId) {
    return _dataSource.getExpIncSummary(directionId);
  }

  @override
  Future<void> addRecommendationExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
  }) {
    return _dataSource.addRecommendationExpense(
      userPetsId: userPetsId,
      recommendationId: recommendationId,
      price: price,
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
