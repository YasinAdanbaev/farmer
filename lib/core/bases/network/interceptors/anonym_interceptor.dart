import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/mobile_info/mobile_info.dart';
import 'package:dio/dio.dart';

class AnonymInterceptor extends Interceptor {
  AnonymInterceptor({required this.dio});

  final Dio dio;
  final storage = Storage();

  @override
  void onRequest(options, handler) async {
    if (options.data is Map) {
      options.data['client_id'] = clientId;
      options.data['client_secret'] = clientSecret;
      if (options.data["grant_type"] != "authorization_code") {
        options.data['scope'] = clientScope;
      }
    }

    handler.next(options);
  }
}
