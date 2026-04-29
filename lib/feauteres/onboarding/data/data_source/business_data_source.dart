import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';
import 'package:farmer/feauteres/onboarding/data/model/crop_req_model.dart';

import '../model/breed_model.dart';
import '../model/live_stock_req_model.dart';
import '../repository/business_repository.dart';

class BusinessDataSource extends AuthorizedDataSource
    implements BusinessRepository {
  @override
  Future<List<BreedModel>> getBreed(int directionId) async {
    final resp = await dio.get('/sections/all/by/$directionId');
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
  Future<void> saveLiveStock(List<LiveStockReqModel> reqModel) async {
    List<Map<String, dynamic>> mapList = [];
    for (int i = 0; i < reqModel.length; i++) {
      mapList.add(reqModel[i].toJson());
    }
    final resp = await dio.post(
      '/user-pets/save',
      data: mapList,
    );
    validateResponse(resp);
  }

  @override
  Future<void> saveCrop(List<CropReqModel> reqModel) async {
    List<Map<String, dynamic>> mapList = [];
    for (int i = 0; i < reqModel.length; i++) {
      mapList.add(reqModel[i].toJson());
    }
    final resp = await dio.post(
      '/user-pets/save',
      data: mapList,
    );
    validateResponse(resp);
  }
}
