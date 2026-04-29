import '../data_source/live_stock_rec_data_source.dart';
import '../model/recommendation_group_model.dart';

abstract class LiveStockRecRepository {
  factory LiveStockRecRepository() => _LiveStockRecRepositoryImpl();

  Future<List<RecommendationGroupModel>> getRecommendationList({
    required int directionId,
    required int sectionId,
  });
}

class _LiveStockRecRepositoryImpl implements LiveStockRecRepository {
  final _dataSource = LiveStockRecDataSource();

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
