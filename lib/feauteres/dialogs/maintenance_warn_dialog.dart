import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/feauteres/dialogs/confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

@RoutePage()
class MaintenanceWarnDialog extends StatelessWidget {
  const MaintenanceWarnDialog({super.key});

  @override
  Widget build(BuildContext context) {
    FlutterNativeSplash.remove();

    return ConfirmationDialog(
      title: context.tr('maintenance-dialog-title'),
      text: context.tr('maintenance-dialog-desc'),
      svgPath: AppIcons.infoCircle,
      confirmText: context.tr('continue'),
      cancelButton: false,
      onConfirm: () => router.replaceAll([const Login()]),
    );
  }
}
