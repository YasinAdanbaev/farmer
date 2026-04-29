import 'package:farmer/core/app_config.dart';
import 'package:farmer/core/bases/network/interceptors/host_interceptor.dart';

enum Environment {
  development(
      "http://ec2-18-192-212-17.eu-central-1.compute.amazonaws.com:8080/api"),
  production(
      "http://ec2-18-192-212-17.eu-central-1.compute.amazonaws.com:8080/api");

  const Environment(this.url);

  /// Base request url of the environment. [HostInterceptor] uses this value
  /// to set Dio request url host.
  final String url;

  bool get isDev => this == Environment.development;

  /// Resets environment to it's default value.
  static void reset() {
    AppConfig.environment = AppConfig.defaultEnvironment;
  }
}
