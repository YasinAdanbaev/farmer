import 'package:farmer/core/app_config.dart';
import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/feauteres/onboarding/data/model/requests/auth_request_body/auth_request_body.dart';
import 'package:farmer/feauteres/onboarding/data/repository/auth_repository.dart';
export 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

part 'otp_event.dart';
part 'otp_state.dart';
part 'otp_bloc.freezed.dart';

class OtpBloc extends AutoBloc<OtpEvent, OtpState> {
  OtpBloc() : super(const OtpState.initial()) {
    on<OtpEvent>((event, emit) async {
      emit(const OtpState.loading());

      await _repo.sendOtp(
        AuthRequestBody.sendOtp(
          workflowInstanceId: AppConfig.workflowInstanceId,
          phoneNumber: event.phoneNumber,
        ),
      );

      emit(const OtpState.initial());
    });

    on<ResetEvent>((event, emit) {
      emit(const OtpState.initial());
    });
  }

  final _repo = AuthRepository();

  @override
  OtpState errorFactory(String message) {
    return OtpState.error(message);
  }
}
