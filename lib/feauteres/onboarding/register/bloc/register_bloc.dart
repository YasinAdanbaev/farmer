import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/feauteres/onboarding/data/repository/auth_repository.dart';

import '../../data/enums.dart';
import '../../data/model/register_req_model.dart';

part 'register_event.dart';
part 'register_state.dart';
part 'register_bloc.freezed.dart';

class RegisterBloc extends AutoBloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(const RegisterState.initial()) {
    on<_Start>((event, emit) async {
      emit(const RegisterState.loading());

      final resp = await _repo.register(
        RegisterReqModel(
          username: event.username,
          password: event.password,
          role: event.userRole ?? UserRoleEnum.ADMIN,
        ),
      );

      final storage = Storage();
      if (resp.token.isNotEmpty) {
        storage.saveAccessToken(resp.token);
        storage.saveCustomerId(resp.id);
        storage.saveUserName(resp.username);
        storage.saveUserRole(resp.role);
      }

      emit(const RegisterState.success());
    });

    on<ResetEvent>((event, emit) => emit(const RegisterState.initial()));
  }

  final _repo = AuthRepository();

  @override
  RegisterState errorFactory(String message) {
    return RegisterState.error(message);
  }
}
