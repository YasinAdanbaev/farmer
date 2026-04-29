import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({required this.message, this.onButtonTap, super.key});

  final String message;
  final FutureOr<void> Function()? onButtonTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          alignment: Alignment.center,
          height: 200.h,
          decoration: BoxDecoration(
            color: context.th.inputDecorationTheme.fillColor,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: kElevationToShadow[3],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                message,
                style: TextStyle(
                  fontSize: 18.sp,
                  color: context.th.primaryColorDark,
                ),
                textAlign: TextAlign.center,
              ),
              20.verticalSpace,
              CustomButton(
                title: context.tr("dialog.back"),
                onPressed: () async {
                  if (onButtonTap != null) {
                    await onButtonTap!();
                  }
                  if (context.mounted) context.router.maybePop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showErrorDialog(
  BuildContext context, {
  required String message,
  required FutureOr<void> Function() onButtonTap,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: 'error dialog',
    builder: (context) {
      return ErrorDialog(message: message, onButtonTap: onButtonTap);
    },
  );
}
