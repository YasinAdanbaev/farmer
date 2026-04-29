part of 'crop_bloc.dart';

@freezed
sealed class CropEvent with _$CropEvent implements GenericEvent {
  const factory CropEvent.start({
    required List<CropReqModel> list,
  }) = _Start;
}
