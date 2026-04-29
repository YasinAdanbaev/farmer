import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';

import '../model/profile_model.dart';
import '../repository/live_stock_profile_repository.dart';

class LiveStockProfileDataSource extends AuthorizedDataSource
    implements LiveStockProfileRepository {
  @override
  Future<ProfileModel> getProfile() async {
    final resp = await dio.get('/v1/auth/profile');
    validateResponse(resp);

    final model = ProfileModel.fromJson(resp.data);
    return model;
  }
}
