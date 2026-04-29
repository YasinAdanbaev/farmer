import 'dart:core';

import 'package:farmer/core/environments.dart';

class AppConfig {
  /// Dynamic environment variable to determine request hosts.
  /// When store user logged in, this variable changes to development.
  /// When change user triggered, this variable changes according to
  /// [defaultEnvironment].
  ///
  /// ***Should be same with default environment.***
  ///
  /// {@template Constants.env}
  /// Don't prefer modify by hand, use environment script:
  ///   - To set environment as development, run make env dev
  ///   - To set environment as production, run make env prod
  /// {@endtemplate}
  static Environment environment = Environment.development;

  /// Application's default environment. Used to determine which environment
  /// should use after change user.
  ///
  /// This is a constant variable, never changes according to conditions.
  ///
  /// Set this variable to prod before production releases.
  ///
  /// {@macro Constants.env}
  static const defaultEnvironment = Environment.development;

  /// Sets dio requests printed to console or not.
  static const debugRequests = true;

  /// Controls the security of the application enabled or not.
  static const enableSecurity = false;

  static String workflowInstanceId = '';

  static const String fingerprint =
      'eaec26c9e99ad57138422981f86fc72973b705a053e66f57aa30dfc182c1bf8b';
}
