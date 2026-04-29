
import '../data_source/crop_rec_data_source.dart';
import '../model/breed_model.dart';
import '../model/recommendation_group_model.dart';

abstract class CropRecRepository {
  factory CropRecRepository() => _CropRecRepositoryImpl();

  Future<List<RecommendationGroupModel>> getRecommendationList({
    required int directionId,
    required int sectionId,
  });
  Future<List<BreedModel>> getUserBreed(int directionId);
}

class _CropRecRepositoryImpl implements CropRecRepository {
  final _dataSource = CropRecDataSource();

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

  @override
  Future<List<BreedModel>> getUserBreed(int directionId) {
    return _dataSource.getUserBreed(directionId);
  }
}
