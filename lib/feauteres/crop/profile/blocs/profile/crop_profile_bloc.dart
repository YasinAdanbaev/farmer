import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/repository/crop_profile_repository.dart';

part 'crop_profile_event.dart';
part 'crop_profile_state.dart';
part 'crop_profile_bloc.freezed.dart';

class CropProfileBloc extends AutoBloc<CropProfileEvent, CropProfileState> {
  CropProfileBloc() : super(const CropProfileState.initial()) {
    on<_Get>((event, emit) async {
      emit(const CropProfileState.loading());

      // final resp = await _repo.getUserName();

      // emit(CropProfileState.fetched(data: resp.id));
    });

    on<ResetEvent>((event, emit) => emit(const CropProfileState.initial()));
  }

  final _repo = CropProfileRepository();

  @override
  CropProfileState errorFactory(String message) {
    return CropProfileState.error(message);
  }
}
