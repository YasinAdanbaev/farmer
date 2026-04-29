import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';

import '../model/recommendation_group_model.dart';
import '../repository/live_stock_rec_repository.dart';

class LiveStockRecDataSource extends AuthorizedDataSource
    implements LiveStockRecRepository {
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
}
