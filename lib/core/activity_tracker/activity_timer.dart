import 'dart:async';

import 'package:farmer/core/activity_tracker/inactivity_dialog.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/services/auth/auth_service.dart';
import 'package:farmer/core/tokens.dart';
import 'package:flutter/material.dart';

/// Starts a timer to show inactivity message after 4.5 minutes inactivity.
class ActivityTimer {
  factory ActivityTimer() => _instance;
  ActivityTimer._();
  static final _instance = ActivityTimer._();

  bool isAppInBackground = false;
  Timer? _timer;

  void start() {
    _timer ??= Timer(const Duration(seconds: 30, minutes: 4), () {
      if (!AuthService().isAuthorized) return;

      final context = router.navigatorKey.currentContext;
      // final context = router.;

      if (isAppInBackground || context == null) {
        Tokens.reset();
        router.replaceAll([const Login()]);
      } else {
        showGeneralDialog(
          context: context,
          pageBuilder: (context, anim1, anim2) {
            return const InactivityDialog();
          },
        );
      }
    });
  }

  void reset() {
    stop();
    start();
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  bool get isStarted => _timer != null;
}
