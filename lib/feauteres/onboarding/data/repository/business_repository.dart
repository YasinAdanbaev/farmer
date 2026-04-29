import '../data_source/business_data_source.dart';
import '../model/breed_model.dart';
import '../model/crop_req_model.dart';
import '../model/live_stock_req_model.dart';

abstract class BusinessRepository {
  factory BusinessRepository() => _BusinessRepositoryImpl();

  Future<List<BreedModel>> getBreed(int directionId);
  Future<void> saveLiveStock(List<LiveStockReqModel> reqModel);
  Future<void> saveCrop(List<CropReqModel> reqModel);
}

class _BusinessRepositoryImpl implements BusinessRepository {
  final _dataSource = BusinessDataSource();

  @override
  Future<List<BreedModel>> getBreed(int directionId) {
    return _dataSource.getBreed(directionId);
  }

  @override
  Future<void> saveLiveStock(List<LiveStockReqModel> reqModel) {
    return _dataSource.saveLiveStock(reqModel);
  }

  @override
  Future<void> saveCrop(List<CropReqModel> reqModel) {
    return _dataSource.saveCrop(reqModel);
  }
}
