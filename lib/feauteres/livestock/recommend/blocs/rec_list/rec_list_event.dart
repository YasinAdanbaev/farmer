part of 'rec_list_bloc.dart';

@freezed
sealed class RecListEvent with _$RecListEvent implements GenericEvent {
  const factory RecListEvent.get({
    required int directionId,
    required int sectionId,
  }) = _Get;
}
