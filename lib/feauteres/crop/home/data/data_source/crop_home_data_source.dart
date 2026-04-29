import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';

import '../../../recommend/data/model/recommendation_group_model.dart';
import '../model/breed_model.dart';
import '../model/exp_inc_sum_model.dart';
import '../repository/crop_home_repository.dart';

class CropHomeDataSource extends AuthorizedDataSource
    implements CropHomeRepository {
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
  Future<ExpIncSumModel> getExpIncSummaryDirection(int directionId) async {
    final resp = await dio.get('/transactions/sum/by/$directionId');
    validateResponse(resp);

    final model = ExpIncSumModel.fromJson(resp.data);
    return model;
  }

  @override
  Future<void> addRecommendationExpense({
    required int userPetsId,
    required int recommendationId,
    required int price,
  }) async {
    final resp = await dio.post(
      '/transactions/expense/$userPetsId',
      queryParameters: {
        'recommendationId': recommendationId,
      },
      data: {
        'price': price,
        'description': 'description',
        'quantity': 1,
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
