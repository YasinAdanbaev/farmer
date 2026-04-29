import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/local_storage/storage.dart';

import '../../data/model/login_req_model.dart';
import '../../data/repository/auth_repository.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

class LoginBloc extends AutoBloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState.initial()) {
    on<_Start>((event, emit) async {
      emit(const LoginState.loading());

      final resp = await _repo.login(
        LoginReqModel(
          username: event.username,
          password: event.password,
        ),
      );
      if (resp.token.isNotEmpty) {
        final storage = Storage();
        await storage.saveUserName(resp.username);
        await storage.saveCustomerId(resp.id);
        await storage.saveAccessToken(resp.token);
        await storage.saveUserRole(resp.role);
      }

      emit(LoginState.fetched());
    });

    on<ResetEvent>((event, emit) => emit(const LoginState.initial()));
  }

  final _repo = AuthRepository();

  @override
  LoginState errorFactory(String message) {
    return LoginState.error(message);
  }
}
