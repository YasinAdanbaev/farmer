import 'package:farmer/core/app_config.dart';
import 'package:dio/dio.dart';

/// Adds base url to the requests.
class HostInterceptor extends Interceptor {
  @override
  void onRequest(options, handler) async {
    options.baseUrl = AppConfig.environment.url;
    handler.next(options);
  }
}
