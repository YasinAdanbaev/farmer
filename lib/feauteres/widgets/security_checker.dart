import 'package:farmer/core/app_config.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:flutter/material.dart';
import 'package:farmer/core/security/security.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecurityChecker extends StatefulWidget {
  const SecurityChecker({required this.child, super.key});

  final Widget child;

  @override
  State<SecurityChecker> createState() => _SecurityCheckerState();
}

class _SecurityCheckerState extends State<SecurityChecker> {
  Threat? _threat;

  @override
  void initState() {
    super.initState();
    () async {
      if (AppConfig.enableSecurity) {
        try {
          await checkInstallationSource();
          await checkDeviceType();
          await checkDeviceAuthenticity();
          await checkDeveloperMode();
        } on Threat catch (threat) {
          _setThreat(threat);
        }
      }
    }();
  }

  void _setThreat(Threat threat) {
    if (_threat == threat) return;

    bool shouldUpdate =
        !(_threat != null && threat.severity.index <= _threat!.severity.index);
    if (shouldUpdate) setState(() => _threat = threat);
  }

  Widget _buildThreatDialog() {
    FlutterNativeSplash.remove();

    return Container(
      color: Colors.black.withOpacity(0.6),
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        height: 300.h,
        child: Align(
          alignment: Alignment.topCenter,
          child: Material(
            color: Colors.transparent,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: ErrorPopup(
                message: context.tr(_threat!.message),
                hasButton: !_threat!.severity.shouldBlockApp,
                hasCloseButton: !_threat!.severity.shouldBlockApp,
                buttonText: context.tr('continue'),
                onButtonTap: () => setState(() => _threat = null),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_threat == null) return widget.child;

    return Stack(
      fit: StackFit.expand,
      children: [widget.child, _buildThreatDialog()],
    );
  }
}
