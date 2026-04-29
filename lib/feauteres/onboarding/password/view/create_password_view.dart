import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/core/theme/theme_util.dart';
import 'package:farmer/feauteres/onboarding/password/bloc/create_password_bloc.dart';
import 'package:farmer/feauteres/onboarding/password/view/confirm_password_view.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:farmer/feauteres/widgets/custom_keyboard.dart';
import 'package:farmer/feauteres/widgets/sine_clipper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreatePasswordView extends StatefulWidget {
  const CreatePasswordView({super.key});

  @override
  State<CreatePasswordView> createState() => _CreatePasswordViewState();
}

class _CreatePasswordViewState extends State<CreatePasswordView> {
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.tr('activation'),
      backgroundColor: context.th.canvasColor,
      body: Column(
        children: [
          ClipPath(
            clipper: SineClipper(),
            child: Container(
              height: MediaQuery.of(context).size.height * .22,
              color:
                  isDark(context)
                      ? AppColors.dark.lightVaweBlue
                      : AppColors.light.lightVaweBlue,
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      context.tr('create-password.title'),
                      style: context.textTh.headlineLarge!.copyWith(
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    10.verticalSpace,
                    Text(
                      context.tr('create-password.subtitle'),
                      style: context.textTh.bodyLarge!.copyWith(
                        color: context.th.hintColor,
                      ),
                    ),
                    50.verticalSpace,
                  ],
                ),
              ),
            ),
          ),
          10.verticalSpace,
          Text(
            context.tr('create-password.enter-password'),
            style: context.textTh.titleMedium,
          ),
          10.verticalSpace,
          Expanded(
            child: CustomKeyboard(
              validator: (_) => null,
              onCompleted: (value) {
                context.router.pushNativeRoute(
                  MaterialPageRoute(
                    builder:
                        (_) => BlocProvider(
                          create: (context) => CreatePasswordBloc(),
                          child: ConfirmPasswordView(password: value),
                        ),
                    maintainState: false,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
