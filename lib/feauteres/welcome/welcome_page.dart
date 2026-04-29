import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../widgets/lang_select_widget.dart';

@RoutePage(name: "welcome")
class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(children: [const Spacer(), LangSelectWidgetItem()]),
              70.verticalSpace,
              Image.asset(
                'assets/images/logo.png',
                width: 250.w,
                height: 241.h,
              ),
              40.verticalSpace,
              Text(
                context.tr('welcome'),
                style: context.textTh.headlineMedium?.copyWith(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              10.verticalSpace,
              Text(
                context.tr('welcome.subTitle'),
                style: context.textTh.bodyMedium?.copyWith(fontSize: 17.sp),
                textAlign: TextAlign.center,
              ),
              60.verticalSpace,
              CustomButton(
                title: context.tr("welcome.existing-user-button"),
                onPressed: () {
                  context.router.push(const Login());
                },
              ),
              15.verticalSpace,
              Builder(
                builder: (context) {
                  return CustomButton(
                    title: context.tr("welcome.new-user-button"),
                    onPressed: () {
                      context.router.push(const Register());
                    },
                    color: AppColors.grayBackground,
                    textColor: AppColors.sClubMainText,
                  );
                },
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  context.router.replaceAll([const Main()]);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/icons/login.svg'),
                    14.horizontalSpace,
                    Text(
                      'welcome.login-without',
                      style: context.textTh.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              15.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
