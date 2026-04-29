import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ErrorPopup extends StatelessWidget {
  const ErrorPopup({
    required this.message,
    required this.onButtonTap,
    this.title,
    this.hasCloseButton = false,
    this.hasButton = true,
    this.buttonText,
    super.key,
  });

  final String? title;
  final String message;
  final FutureOr<void> Function() onButtonTap;
  final bool hasCloseButton;
  final bool hasButton;
  final String? buttonText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250.h,
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: context.th.scaffoldBackgroundColor,
      ),
      child: Column(
        children: [
          4.verticalSpace,
          if (hasCloseButton)
            GestureDetector(
              onTap: () => context.router.maybePop(),
              child: Align(
                alignment: Alignment.centerRight,
                child: SvgPicture.asset(AppIcons.cancel, height: 24),
              ),
            ),
          12.verticalSpace,
          SvgPicture.asset(AppIcons.error),
          if (title != null) ...[
            8.verticalSpace,
            Text(title!, style: context.textTh.titleLarge),
          ],
          8.verticalSpace,
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.textTh.bodyMedium,
          ),
          if (hasButton) ...[
            const Spacer(),
            CustomButton(
              title: buttonText ?? context.tr("dialog.back"),
              onPressed: () async {
                await onButtonTap();
                if (context.mounted) context.router.maybePop();
              },
            ),
          ],
          SizedBox(height: context.bottomPadding),
        ],
      ),
    );
  }
}

Future<void> showErrorPopup(
  BuildContext context, {
  required String message,
  required FutureOr<void> Function() onButtonTap,
  String? title,
  String? buttonText,
  bool hasButton = true,
  bool hasCloseButton = true,
}) {
  return showGeneralDialog(
    context: context,
    pageBuilder: (context, anim1, anim2) {
      return SizedBox(
        height: 300.h,
        child: Align(
          alignment: Alignment.center,
          child: Material(
            color: Colors.transparent,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: ErrorPopup(
                title: title,
                message: message,
                onButtonTap: onButtonTap,
                buttonText: buttonText,
                hasButton: hasButton,
                hasCloseButton: hasCloseButton,
              ),
            ),
          ),
        ),
      );
    },
  );
  // return showCupertinoModalPopup(
  //   context: context,
  //   barrierDismissible: false,
  //   barrierColor: Colors.black26,
  //   builder: (context) {
  //     return SizedBox(
  //       height: 300.h,
  //       child: Align(
  //         alignment: Alignment.topCenter,
  //         child: Material(
  //           color: Colors.transparent,
  //           child: Padding(
  //             padding: EdgeInsets.symmetric(horizontal: 12.w),
  //             child: ErrorPopup(
  //               title: title,
  //               message: message,
  //               onButtonTap: onButtonTap,
  //               buttonText: buttonText,
  //               hasButton: hasButton,
  //               hasCloseButton: hasCloseButton,
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   },
  // );
}
