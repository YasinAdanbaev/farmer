import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/feauteres/livestock/profile/data/model/profile_model.dart';

import '../../data/repository/live_stock_profile_repository.dart';

part 'profile_livestock_event.dart';
part 'profile_livestock_state.dart';
part 'profile_livestock_bloc.freezed.dart';

class ProfileLiveStockBloc
    extends AutoBloc<ProfileLiveStockEvent, ProfileLiveStockState> {
  ProfileLiveStockBloc() : super(const ProfileLiveStockState.initial()) {
    on<_Get>((event, emit) async {
      emit(const ProfileLiveStockState.loading());

      final resp = await _repo.getProfile();

      emit(ProfileLiveStockState.fetched(data: resp));
    });

    on<ResetEvent>(
        (event, emit) => emit(const ProfileLiveStockState.initial()));
  }

  final _repo = LiveStockProfileRepository();

  @override
  ProfileLiveStockState errorFactory(String message) {
    return ProfileLiveStockState.error(message);
  }
}
