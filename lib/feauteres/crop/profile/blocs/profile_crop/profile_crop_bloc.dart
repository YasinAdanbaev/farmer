import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/feauteres/livestock/profile/data/model/profile_model.dart';

import '../../data/repository/crop_profile_repository.dart';

part 'profile_crop_event.dart';
part 'profile_crop_state.dart';
part 'profile_crop_bloc.freezed.dart';

class ProfileCropBloc extends AutoBloc<ProfileCropEvent, ProfileCropState> {
  ProfileCropBloc() : super(const ProfileCropState.initial()) {
    on<_Get>((event, emit) async {
      emit(const ProfileCropState.loading());

      final resp = await _repo.getProfile();

      emit(ProfileCropState.fetched(data: resp));
    });

    on<ResetEvent>((event, emit) => emit(const ProfileCropState.initial()));
  }

  final _repo = CropProfileRepository();

  @override
  ProfileCropState errorFactory(String message) {
    return ProfileCropState.error(message);
  }
}
