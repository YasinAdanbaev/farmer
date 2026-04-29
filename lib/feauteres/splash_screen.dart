import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/services/auth/auth_service.dart';
// import 'package:farmer/core/services/notification_service.dart';
import 'package:farmer/core/services/google_services.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:flutter/cupertino.dart';

@RoutePage(name: "splash")
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _preset());
    super.initState();
  }

  Future<void> _preset() async {
    final storage = Storage();

    try {
      // if (GoogleServices.isAvailable) await NotificationService.start();
    } on PlatformFeatureException catch (e) {
      if (storage.isFirstRun && mounted) {
        showErrorPopup(
          context,
          message:
              e.message == null || e.message!.isNotEmpty
                  ? context.tr(e.message!)
                  : '',
          buttonText: context.tr("continue"),
          onButtonTap: () => context.router.maybePop(),
        );
      }
    } catch (_) {}
    await AuthService().checkBioAvailibility();

    AuthService().startFlow();
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox();
  }
}
