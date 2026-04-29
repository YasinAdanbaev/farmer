import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/core/theme/theme_util.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:farmer/feauteres/onboarding/password/bloc/create_password_bloc.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:farmer/feauteres/widgets/custom_keyboard.dart';
import 'package:farmer/feauteres/widgets/sine_clipper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConfirmPasswordView extends StatefulWidget {
  const ConfirmPasswordView({required this.password, super.key});

  final String password;

  @override
  State<ConfirmPasswordView> createState() => _ConfirmPasswordViewState();
}

class _ConfirmPasswordViewState extends State<ConfirmPasswordView> {
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.tr('activation'),
      backgroundColor: context.th.canvasColor,
      body: BlocConsumer<CreatePasswordBloc, CreatePasswordState>(
        listener: (context, state) {
          if (state is CreatePasswordSuccess) {
            context.read<CreatePasswordBloc>().add(const ResetEvent());
            context.router.replaceAll([
              Completed(
                description: context.tr('completed.activated-application'),
                onButtonTap: () {
                  router.replaceAll([const Main()]);
                },
              ),
            ]);
          } else if (state is CreatePasswordError) {
            showErrorPopup(
              context,
              message: state.message,
              hasCloseButton: false,
              buttonText: context.tr("retry"),
              onButtonTap: () {
                context.router.replaceAll([
                  const CreatePassword(),
                ], updateExistingRoutes: false);
              },
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Column(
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
                              context.tr('confirm-password.title'),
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
                            const Spacer(),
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
                      onCompleted: (value) {
                        if (value != widget.password) {
                          showErrorPopup(
                            context,
                            title: context.tr(
                              'create-password.password-mismatch-title',
                            ),
                            message: context.tr(
                              'create-password.password-mismatch-description',
                            ),
                            buttonText: context.tr(
                              'create-password.create-new',
                            ),
                            onButtonTap: () {
                              context.router.maybePop();
                              context.router.replace(const CreatePassword());
                            },
                          );
                        } else {
                          context.read<CreatePasswordBloc>().add(
                            CreatePasswordEvent.create(value),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
              state is CreatePasswordLoading
                  ? const SizedBox.expand(
                    child: ColoredBox(
                      color: Colors.black12,
                      child: CupertinoActivityIndicator(color: Colors.white),
                    ),
                  )
                  : const SizedBox.shrink(),
            ],
          );
        },
      ),
    );
  }
}
