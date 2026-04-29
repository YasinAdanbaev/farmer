import 'package:farmer/core/app_config.dart';
import 'package:farmer/core/bases/network/data_sources/base_data_source.dart';
import 'package:farmer/core/bases/network/interceptors/anonym_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class AnonymDataSource extends BaseDataSource {
  AnonymDataSource({super.useSecureClient}) {
    dio.interceptors.addAll([
      AnonymInterceptor(dio: dio),
      if (AppConfig.debugRequests)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: true,
        ),
    ]);
  }
}
