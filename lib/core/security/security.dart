import 'dart:async';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';
import 'package:farmer/core/security/threat.dart' as app_threat;
import 'package:store_checker/store_checker.dart';

export 'package:farmer/core/security/threat.dart';

Future<void> checkDeviceType() async {
  final deviceInfo = DeviceInfoPlugin();

  if (Platform.isAndroid) {
    final androidInfo = await deviceInfo.androidInfo;
    if (!androidInfo.isPhysicalDevice) throw app_threat.Threat.simulator;
  } else if (Platform.isIOS) {
    IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
    if (!iosInfo.isPhysicalDevice) throw app_threat.Threat.simulator;
  }
}

Future<void> checkDeviceAuthenticity() async {
  bool isBroken;
  try {
    isBroken = await FlutterJailbreakDetection.jailbroken;
  } catch (_) {
    isBroken = false;
  }

  if (isBroken) {
    throw Platform.isIOS ? app_threat.Threat.jailbreak : app_threat.Threat.root;
  }
}

Future<void> checkDeveloperMode() async {
  bool developerMode;
  try {
    developerMode = await FlutterJailbreakDetection.developerMode;
  } catch (_) {
    developerMode = false;
  }
  if (developerMode) throw app_threat.Threat.developerMode;
}

Future<void> checkInstallationSource() async {
  Source installationSource;

  try {
    installationSource = await StoreChecker.getSource;
  } catch (_) {
    return;
  }

  final allowedSources = [
    Source.IS_INSTALLED_FROM_APP_STORE,
    Source.IS_INSTALLED_FROM_TEST_FLIGHT,
    Source.IS_INSTALLED_FROM_PLAY_STORE,
    Source.IS_INSTALLED_FROM_HUAWEI_APP_GALLERY,
  ];

  if (!allowedSources.contains(installationSource)) {
    throw app_threat.Threat.untrustedInstallation;
  }
}
