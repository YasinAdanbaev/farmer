import 'dart:async';

// import 'package:farmer/core/local_storage/storage.dart';
// import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/services/google_services.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// final _storage = Storage();

/// Calls [runApp] to run the app and catches any errors thrown by the Flutter
/// framework or dart.
class ErrorHandler {
  ErrorHandler({required ZonedBuilder builder}) {
    FlutterError.onError = _handleFlutterError;
    PlatformDispatcher.instance.onError = (error, stack) {
      if (GoogleServices.isAvailable) {
        // FirebaseCrashlytics.instance.setCustomKey(
        //   'page_id',
        //   router.current.name,
        // );
        // FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      }

      return true;
    };

    runZonedGuarded(() async {
      final child = await builder();
      runApp(child);
    }, _handleError);
  }

  /// Handles errors caught by the Flutter framework.
  ///
  /// Prints error to the console
  Future<void> _handleFlutterError(FlutterErrorDetails details) async {
    if (GoogleServices.isAvailable) {
      debugPrint(details.toString());
      // await FirebaseCrashlytics.instance.setCustomKey(
      //   'page_id',
      //   router.current.name,
      // );

      // FirebaseCrashlytics.instance.setCustomKey(
      //   'session_id',
      //   _storage.sessionId,
      // );
      // FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    }

    FlutterError.dumpErrorToConsole(details);
  }

  // / Prints the error
  Future<void> _handleError(Object error, StackTrace stackTrace) async {
    if (GoogleServices.isAvailable) {
      debugPrint(error.toString());
      // await FirebaseCrashlytics.instance.setCustomKey(
      //   'page_id',
      //   router.current.name,
      // );
      // final stackStr = stackTrace.toString();
      // FirebaseCrashlytics.instance.setCustomKey(
      //   'session_id',
      //   _storage.sessionId,
      // );
      // if (stackStr.contains('validateResponse')) return;
      // FirebaseCrashlytics.instance.recordError(error, stackTrace, fatal: true);
    }

    if (error is! StateError) {}
  }
}

typedef ZonedBuilder = FutureOr<Widget> Function();
