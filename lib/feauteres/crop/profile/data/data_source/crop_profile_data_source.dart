import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';
import 'package:farmer/feauteres/livestock/profile/data/model/profile_model.dart';

import '../repository/crop_profile_repository.dart';

class CropProfileDataSource extends AuthorizedDataSource
    implements CropProfileRepository {
  @override
  Future<ProfileModel> getProfile() async {
    final resp = await dio.get('/v1/auth/profile');
    validateResponse(resp);

    final model = ProfileModel.fromJson(resp.data);
    return model;
  }
}
