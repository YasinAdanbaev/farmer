import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/localization/app_localizations.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/feauteres/dialogs/confirmation_dialog.dart';
import 'package:flutter/material.dart';

@RoutePage()
class SessionExpireDialog extends StatelessWidget {
  const SessionExpireDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return ConfirmationDialog(
      title: AppLocalizations.of(context)!.translate('session-expire-title'),
      text: AppLocalizations.of(context)!.translate('session-expire-desc'),
      svgPath: AppIcons.cancelOutlined,
      confirmText: AppLocalizations.of(context)!.translate('continue'),
      cancelButton: false,
      onConfirm: () => router.replaceAll([const Login()]),
    );
  }
}
