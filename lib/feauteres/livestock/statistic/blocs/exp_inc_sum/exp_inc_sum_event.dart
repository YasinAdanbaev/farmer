part of 'exp_inc_sum_bloc.dart';

@freezed
sealed class ExpIncSumEvent with _$ExpIncSumEvent implements GenericEvent {
  const factory ExpIncSumEvent.get({
    required int userPetId,
  }) = _Get;
}
