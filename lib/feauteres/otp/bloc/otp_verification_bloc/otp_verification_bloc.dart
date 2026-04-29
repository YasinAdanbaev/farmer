import 'package:farmer/core/app_config.dart';
import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/feauteres/onboarding/data/model/requests/auth_request_body/auth_request_body.dart';
import 'package:farmer/feauteres/onboarding/data/model/response/otp_option/otp_option_model.dart';
import 'package:farmer/feauteres/onboarding/data/repository/auth_repository.dart';

part 'otp_verification_event.dart';
part 'otp_verification_state.dart';
part 'otp_verification_bloc.freezed.dart';

class OtpVerificationBloc
    extends AutoBloc<OtpVerificationEvent, OtpVerificationState> {
  OtpVerificationBloc({required this.otpModel})
    : super(const OtpVerificationState.initial()) {
    on<_Validate>((event, emit) async {
      emit(const OtpVerificationState.loading());

      final res = await _repository.validateOtp(
        AuthRequestBody.validateOtp(
          workflowInstanceId: AppConfig.workflowInstanceId,
          identifier: otpModel.identifier!,
          code: event.code,
        ),
      );

      if (res == null) {
        emit(const OtpVerificationState.success());
      } else {
        emit(
          OtpVerificationState.error(
            res.$2,
            res.$1 == "SecondFactorUserOtpLocked",
          ),
        );
      }
    });

    on<ResetEvent>((event, emit) => emit(const OtpVerificationState.initial()));
  }

  final _repository = AuthRepository();
  final OtpOptionModel otpModel;

  @override
  OtpVerificationState errorFactory(String message) {
    return OtpVerificationState.error(message, false);
  }
}
