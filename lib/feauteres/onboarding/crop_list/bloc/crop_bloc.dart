import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../../data/model/crop_req_model.dart';
import '../../data/repository/business_repository.dart';

part 'crop_event.dart';
part 'crop_state.dart';
part 'crop_bloc.freezed.dart';

class CropBloc extends AutoBloc<CropEvent, CropState> {
  CropBloc() : super(const CropState.initial()) {
    on<_Start>((event, emit) async {
      emit(const CropState.loading());

      await _repo.saveCrop(event.list);

      emit(CropState.fetched());
    });

    on<ResetEvent>((event, emit) => emit(const CropState.initial()));
  }

  final _repo = BusinessRepository();

  @override
  CropState errorFactory(String message) {
    return CropState.error(message);
  }
}
