import 'package:farmer/core/app_config.dart';
import 'package:farmer/feauteres/onboarding/data/model/requests/auth_request_body/auth_request_body.dart';
import 'package:farmer/feauteres/onboarding/data/repository/auth_repository.dart';
import 'package:farmer/feauteres/otp/bloc/otp_bloc/otp_bloc.dart';

part 'create_password_event.dart';
part 'create_password_state.dart';
part 'create_password_bloc.freezed.dart';

class CreatePasswordBloc
    extends AutoBloc<CreatePasswordEvent, CreatePasswordState> {
  CreatePasswordBloc() : super(const CreatePasswordState.initial()) {
    on<_Create>((event, emit) async {
      emit(const CreatePasswordState.loading());

      await _repo.setNewPassword(
        AuthRequestBody.setNewPassword(
          workflowInstanceId: AppConfig.workflowInstanceId,
          newPassword: event.password,
          newPasswordConfirm: event.password,
        ),
      );

      emit(const CreatePasswordState.success());
    });

    on<ResetEvent>((event, emit) => emit(const CreatePasswordState.initial()));
  }

  final _repo = AuthRepository();

  @override
  CreatePasswordState errorFactory(String message) {
    return CreatePasswordState.error(message);
  }
}
