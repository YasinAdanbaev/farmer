import 'dart:async';
import 'package:flutter/foundation.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'package:google_api_availability/google_api_availability.dart';
// import 'package:farmer/firebase_options.dart';

class GoogleServices {
  static bool isAvailable = false;

  static FutureOr<bool> initialize() async {
    return isAvailable = await _PlatformSetter.from(defaultTargetPlatform)();
  }
}

class _PlatformSetter {
  const _PlatformSetter._(this.platform, this.perform);

  factory _PlatformSetter.from(TargetPlatform platform) {
    if (platform == TargetPlatform.android) {
      return _PlatformSetter._(platform, () async {
        final available =
            (await GoogleApiAvailability.instance
                .checkGooglePlayServicesAvailability()) ==
            GooglePlayServicesAvailability.success;
        if (available) return (await _initGServices());

        throw PlatformFeatureException(message: 'no_gservice_message');
      });
    }

    return _PlatformSetter._(platform, _initGServices);
  }

  final TargetPlatform platform;
  final FutureOr<bool> Function() perform;

  Future<bool> call() async => perform();

  static FutureOr<bool> _initGServices() async {
    // await Firebase.initializeApp(
    //   options: DefaultFirebaseOptions.currentPlatform,
    // );

    return true;
  }
}

class PlatformFeatureException implements Exception {
  PlatformFeatureException({this.message});

  final String? message;

  @override
  String toString() => message ?? '';
}
