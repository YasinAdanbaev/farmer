import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/activity_tracker/activity_timer.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/services/auth/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InactivityDialog extends StatefulWidget {
  const InactivityDialog({super.key});

  @override
  State<InactivityDialog> createState() => _InactivityDialogState();
}

class _InactivityDialogState extends State<InactivityDialog> {
  final _duration = const Duration(seconds: 30);
  Timer? _countdownTimer;
  String _secs = "30";

  void startTimer() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (timer.tick >= 30) {
        _countdownTimer?.cancel();
        _countdownTimer = null;
        try {
          AuthService().unauthorize();
        } catch (_) {}
        context.router.replaceAll([const Login()]);
      } else {
        if (_countdownTimer != null) {
          if (mounted) {
            setState(() {
              _secs = (_duration.inSeconds - _countdownTimer!.tick).toString();
            });
          }
        }
      }
    });
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => startTimer());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Center(
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              height: 220,
              alignment: Alignment.center,
              margin: EdgeInsets.symmetric(horizontal: 32.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: context.th.inputDecorationTheme.fillColor,
              ),
              constraints: const BoxConstraints(maxWidth: 350),
              child: Material(
                color: context.th.inputDecorationTheme.fillColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 40,
                      child: FittedBox(
                        child: Text(
                          _secs,
                          style: context.textTh.titleMedium!.copyWith(
                            color: context.th.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      context.tr("inactivity-message"),
                      textAlign: TextAlign.center,
                      style: context.textTh.bodyMedium,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          style: ButtonStyle(
                            overlayColor: WidgetStateColor.resolveWith(
                              (states) => Colors.transparent,
                            ),
                          ),
                          onPressed: () {
                            _countdownTimer!.cancel();
                            ActivityTimer().reset();
                            context.router.popForced();
                          },
                          child: Text(
                            context.tr('continue'),
                            style: TextStyle(
                              color: context.th.primaryColorDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
