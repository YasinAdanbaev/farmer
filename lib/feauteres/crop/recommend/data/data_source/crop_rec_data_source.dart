import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';

import '../model/breed_model.dart';
import '../model/recommendation_group_model.dart';
import '../repository/crop_rec_repository.dart';


class CropRecDataSource extends AuthorizedDataSource
    implements CropRecRepository {
  @override
  Future<List<RecommendationGroupModel>> getRecommendationList({
    required int directionId,
    required int sectionId,
  }) async {
    final resp = await dio.get('/recommendations/$directionId/$sectionId');
    validateResponse(resp);
    List<RecommendationGroupModel> list = [];

    final data = resp.data as List;
    for (int i = 0; i < data.length; i++) {
      final model = RecommendationGroupModel.fromJson(data[i]);
      list.add(model);
    }
    return list;
  }

  @override
  Future<List<BreedModel>> getUserBreed(int directionId) async {
    final resp = await dio.get('/sections/user/$directionId');
    validateResponse(resp);
    List<BreedModel> list = [];

    final data = resp.data as List;
    for (int i = 0; i < data.length; i++) {
      final model = BreedModel.fromJson(data[i]);
      list.add(model);
    }
    return list;
  }
}
