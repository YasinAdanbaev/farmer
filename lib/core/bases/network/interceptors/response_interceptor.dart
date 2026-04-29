import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/services/auth/auth_service.dart';
import 'package:farmer/core/tokens.dart';
import 'package:dio/dio.dart';

/// Intercepts responses to check token expiration.
class ResponseInterceptor extends Interceptor {
  @override
  void onResponse(response, handler) async {
    final code = response.statusCode;
    final excepts = [SessionExpireDialog.name, DeviceUnregistered.name];

    if (code == 401) {
      final path = response.realUri.path;
      if (path.contains('sign-in') || path.contains('sign-up')) {
        handler.next(response);
        return;
      }
      if (excepts.contains(router.current.name)) return;
      AuthService().unauthorize();
      Tokens.reset();
      if (router.current.name != SessionExpireDialog.name) {
        router.push(const SessionExpireDialog());
      }
    } else if (code == 502) {
      router.push(const MaintenanceWarnDialog());
    } else {
      handler.next(response);
    }
  }
}
