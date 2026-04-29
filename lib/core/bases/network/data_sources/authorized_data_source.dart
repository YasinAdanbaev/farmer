import 'package:farmer/core/app_config.dart';
import 'package:farmer/core/bases/network/data_sources/base_data_source.dart';
import 'package:farmer/core/bases/network/interceptors/authorized_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// {@macro DataSource.secureClient}
class AuthorizedDataSource extends BaseDataSource {
  AuthorizedDataSource({
    super.useSecureClient = true,
    this.extraHeaders,
    this.useBaseHeader = true,
  }) {
    dio.options.headers =
        (useBaseHeader ? {'lang': 'en'} : <String, dynamic>{})
          ..addAll(extraHeaders ?? {});

    dio.interceptors.addAll({
      AuthorizedInterceptor(dio),
      if (AppConfig.debugRequests)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: true,
        ),
    });
  }

  final Map<String, dynamic>? extraHeaders;
  final bool useBaseHeader;
}
