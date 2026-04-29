import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';

import '../../../recommend/data/model/recommendation_group_model.dart';
import '../model/breed_model.dart';
import '../model/exp_inc_sum_model.dart';
import '../repository/live_stock_home_repository.dart';

class LiveStockHomeDataSource extends AuthorizedDataSource
    implements LiveStockHomeRepository {
  @override
  Future<int> getProfitability(int directionId) async {
    final resp = await dio.get('/transactions/profitability/$directionId');
    validateResponse(resp);

    return resp.data as int;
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
