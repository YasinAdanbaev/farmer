import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/bases/network/interceptors/host_interceptor.dart';
import 'package:farmer/core/bases/network/interceptors/info_interceptor.dart';
import 'package:farmer/core/bases/network/interceptors/response_interceptor.dart';
import 'package:farmer/core/bases/network/interceptors/token_interceptor.dart';
import 'package:dio/dio.dart';

/// Base class for data sources.
/// To add interceptor or set any other dio param, use sub class constructor.
abstract class BaseDataSource {
  BaseDataSource({this.useSecureClient = false}) {
    dio = createDio(
      BaseOptions(
        // receiveTimeout: const Duration(milliseconds: 1000),
        // connectTimeout: const Duration(milliseconds: 1000),
        // sendTimeout: const Duration(milliseconds: 1000),
        receiveTimeout: const Duration(milliseconds: 60000),
        connectTimeout: const Duration(milliseconds: 60000),
        sendTimeout: const Duration(milliseconds: 60000),
        validateStatus: (status) {
          return status! <= 503;
        },
      ),
    );
  }

  late Dio dio;
  final bool useSecureClient;

  Dio createDio(BaseOptions baseOptions) {
    final dio = Dio(baseOptions);

    dio.interceptors.addAll([
      HostInterceptor(),
      InfoInterceptor(),
      TokenInterceptor(),
      ResponseInterceptor(),
    ]);

    return dio;
  }

  void validateResponse(
    Response response, {
    List<int> successCodes = const [200, 201],
  }) {
    if (successCodes.contains(response.statusCode)) return;

    String message = response.data.toString();
    final data = response.data;
    if (data is Map) {
      if (data['message'] is String) {
        message = data['message'];
      } else if (data['message'] != null) {
        message = data['message'].toString();
      }
    }

    throw ResponseError(
      message: message,
      statusCode: response.statusCode,
      data: response.data,
    );
  }
}
