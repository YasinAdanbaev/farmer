import 'package:farmer/core/app_config.dart';
import 'package:farmer/core/bases/network/data_sources/base_data_source.dart';
import 'package:farmer/core/bases/network/interceptors/client_token_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// {@macro DataSource.secureClient}
class ClientTokenDataSource extends BaseDataSource {
  ClientTokenDataSource({super.useSecureClient = true, this.contentType}) {
    dio.interceptors.addAll([
      ClientTokenInterceptor(dio: dio),
      if (AppConfig.debugRequests)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: true,
        ),
    ]);
    dio.options.contentType = contentType ?? Headers.jsonContentType;
  }

  final String? contentType;
}
