import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/app_assets/app_images.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

@RoutePage(name: "completed")
class CompletedScreen extends StatelessWidget {
  const CompletedScreen({
    required this.description,
    required this.onButtonTap,
    this.title,
    this.onCloseTap,
    this.isPending = false,
    super.key,
  });

  final String description;
  final String? title;
  final VoidCallback onButtonTap;
  final VoidCallback? onCloseTap;
  final bool isPending;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      hasBackButton: false,
      trailing: GestureDetector(
        onTap:
            onCloseTap ??
            () {
              context.router.maybePop();
            },
        child: SvgPicture.asset(isPending ? AppIcons.pending : AppIcons.done),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * .1),
          SvgPicture.asset(AppImages.group),
          20.verticalSpace,
          SizedBox(
            width: MediaQuery.of(context).size.width * .7,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppIcons.done),
                10.horizontalSpace,
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title ?? context.tr('congratulations'),
                      textAlign: TextAlign.center,
                      style: context.textTh.headlineLarge!.copyWith(
                        color: AppColors.light.doneColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          10.verticalSpace,
          Text(
            description,
            style: context.textTh.bodyLarge!.copyWith(
              color: context.th.hintColor,
            ),
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.only(
              left: 20.w,
              right: 20.w,
              bottom: context.bottomPadding,
            ),
            child: CustomButton(
              title: context.tr('done'),
              onPressed: onButtonTap,
            ),
          ),
        ],
      ),
    );
  }
}
