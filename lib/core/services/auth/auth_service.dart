import 'package:farmer/core/activity_tracker/activity_timer.dart';
import 'package:farmer/core/app_config.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/tokens.dart';
import 'package:farmer/feauteres/onboarding/data/repository/auth_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:local_auth/local_auth.dart';

class AuthService {
  factory AuthService() => _instance;
  AuthService._();

  static final AuthService _instance = AuthService._();

  bool isAuthorized = false;
  bool isBiometricsAvailable = false;

  Future<void> startFlow() async {
    final storage = Storage();
    Tokens.reset();
    if (storage.isFirstRun) {
      await storage.clear();
      storage.setRunned();
    }

    final installId = storage.installId;
    if (installId == null) await storage.generateInstallId();
    bool isKnownUser = (await storage.customerId) != null;
    bool? isBusinessTypeSet = storage.isLiveStock;

    router.replaceAll([
      isKnownUser
          // ? BusinessType()

          ? isBusinessTypeSet == null
              ? BusinessType()
              : const Main()
          : const Login()
    ]);
    FlutterNativeSplash.remove();
  }

  Future<void> unauthorize() async {
    AppConfig.workflowInstanceId = '';
    isAuthorized = false;
    ActivityTimer().stop();
    try {
      await AuthRepository().revoke();
    } catch (e) {
      debugPrint(e.toString());
    }
    Tokens.reset();
  }

  /// Checks biometric availability, doesn't interrupt app running if an error
  /// occured biometric auth will be disabled in this situation.
  Future<void> checkBioAvailibility({bool fetchKey = false}) async {
    try {
      final canAuthenticateWithBiometrics =
          await LocalAuthentication().canCheckBiometrics;

      if (canAuthenticateWithBiometrics) {}

      isBiometricsAvailable = canAuthenticateWithBiometrics;
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
