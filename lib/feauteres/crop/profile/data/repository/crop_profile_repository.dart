import 'package:farmer/feauteres/livestock/profile/data/model/profile_model.dart';

import '../data_source/crop_profile_data_source.dart';

abstract class CropProfileRepository {
  factory CropProfileRepository() => _CropStatRepositoryImpl();

  Future<ProfileModel> getProfile();
}

class _CropStatRepositoryImpl implements CropProfileRepository {
  final _dataSource = CropProfileDataSource();

  @override
  Future<ProfileModel> getProfile() {
    return _dataSource.getProfile();
  }
}
