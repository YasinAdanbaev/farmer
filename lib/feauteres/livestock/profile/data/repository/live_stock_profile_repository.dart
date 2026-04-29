import '../data_source/live_stock_profile_data_source.dart';
import '../model/profile_model.dart';

abstract class LiveStockProfileRepository {
  factory LiveStockProfileRepository() => _LiveStockProfileRepositoryImpl();

  Future<ProfileModel> getProfile();
}

class _LiveStockProfileRepositoryImpl implements LiveStockProfileRepository {
  final _dataSource = LiveStockProfileDataSource();

  @override
  Future<ProfileModel> getProfile() {
    return _dataSource.getProfile();
  }
}
