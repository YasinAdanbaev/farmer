import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/mobile_info/mobile_info.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:dio/dio.dart';

/// Adds required headers to the requests.
class InfoInterceptor extends Interceptor {
  @override
  void onRequest(options, handler) async {
    final storage = Storage();

    String? installId = await storage.installId;
    if (installId == null || installId.isEmpty) {
      installId = await storage.generateInstallId();
    }
    final info = getInfo(installId);
    final lang = storage.selectedLocale;
    options.headers.addAll({
      'User-Agent': deviceInfo.userAgent,
      'lang': lang,
      ...info,
    });
    options.headers['X-Page-Id'] = router.current.name;
    DateTime dateTime = DateTime.now();
    final timeOffset = dateTime.timeZoneOffset.inHours;
    options.headers['X-Client-Time-Zone'] = timeOffset;

    handler.next(options);
  }
}
