import 'package:farmer/core/local_storage/storage.dart';
import 'package:dio/dio.dart';

class AuthorizedInterceptor extends Interceptor {
  AuthorizedInterceptor(this.dio);

  final Dio dio;

  @override
  void onRequest(options, handler) async {
    final storage = Storage();
    options.headers['Authorization'] = 'Bearer ${storage.accessToken}';

    handler.next(options);
  }
}
