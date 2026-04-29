import 'dart:developer';
import 'dart:io';

import 'package:android_id/android_id.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:farmer/core/mobile_info/ios_product_info.dart';
import 'package:farmer/core/mobile_info/mobile_info_model.dart';
import 'package:package_info_plus/package_info_plus.dart';

MobileInfoModel? _deviceInfo;
MobileInfoModel get deviceInfo => _deviceInfo!;

Future<void> initialize() async {
  try {
    final packageInfo = await PackageInfo.fromPlatform();

    if (Platform.isAndroid) {
      final androidDeviceInfo = await DeviceInfoPlugin().androidInfo;
      String id = await const AndroidId().getId() ?? androidDeviceInfo.id;

      _deviceInfo = MobileInfoModel(
        platform: 'Android',
        id: id,
        manifacturer: androidDeviceInfo.manufacturer,
        model: androidDeviceInfo.model,
        deviceVersion: androidDeviceInfo.model,
        systemVersion: androidDeviceInfo.version.release,
        userAgent: 'Android/${packageInfo.version}.${packageInfo.buildNumber}',
        appVersion: packageInfo.version,
        packageName: packageInfo.packageName,
        sdkInt: androidDeviceInfo.version.sdkInt,
      );
    } else {
      final iosDeviceInfo = await DeviceInfoPlugin().iosInfo;

      _deviceInfo = MobileInfoModel(
        platform: 'iOS',
        id: iosDeviceInfo.identifierForVendor,
        manifacturer: 'Apple',
        model: iosDeviceInfo.model,
        deviceVersion: iosDeviceInfo.utsname.machine.iOSProductName,
        systemVersion: iosDeviceInfo.systemVersion,
        userAgent: 'iOS/${packageInfo.version}.${packageInfo.buildNumber}',
        appVersion: packageInfo.version,
        packageName: packageInfo.packageName,
      );
    }
  } catch (e, st) {
    log('error while loading package info', stackTrace: st);
  }
}

Map<String, dynamic> getInfo(String? installId) {
  assert(_deviceInfo != null, _initMes);

  return {
    'X-Device-Id': _deviceInfo!.id,
    if (installId != null) 'X-Device-Installation-Id': installId,
    'X-Device-Model': _deviceInfo!.model,
    'X-Device-Platform': _deviceInfo!.platform,
    'X-Device-Version': _deviceInfo!.deviceVersion,
    'X-Device-Manufacturer': _deviceInfo!.manifacturer,
    'X-Device-System-Version': _deviceInfo!.systemVersion,
    'X-Device-App-Version': _deviceInfo!.appVersion,
  };
}

String get deviceId {
  assert(_deviceInfo != null, _initMes);

  return _deviceInfo!.id;
}

String get clientId => Platform.isIOS ? "ib_ios_app" : "ib_android_app";

String get clientSecret =>
    Platform.isIOS ? "Z.cZM{X/RfrB_/-_S}*Q" : "Z.cZM{X/RfrB_/-_S}*Q";

const clientScope =
    "openid offline_access profile gateway_api roles email phone";

const _initMes = "Call initialize first!";
