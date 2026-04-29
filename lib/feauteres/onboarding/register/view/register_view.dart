import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/localization/app_localizations.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:farmer/feauteres/dialogs/loading_dialog.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:farmer/feauteres/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/register_bloc.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void initState() {
    if (kDebugMode) {
      _usernameController.text = "testuser1";
      _passwordController.text = "testpassword1";
      _confirmController.text = "testpassword1";
      // _usernameController.text = "someregister";
      // _passwordController.text = "somepassword";
    }

    super.initState();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      resizeToAvoidBottomInset: false,
      body: BlocConsumer<RegisterBloc, RegisterState>(
        listener: (context, state) {
          if (state is RegisterLoading) {
            showLoadingDialog(context);
          } else if (state is RegisterError) {
            showErrorPopup(
              context,
              title: context.tr("error"),
              message: state.message,
              onButtonTap: () {
                context.read<RegisterBloc>().add(const ResetEvent());
              },
            );
          } else if (state is RegisterSuccess) {
            router.replaceAll([const BusinessType()]);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    20.verticalSpace,
                    Center(
                      child: Image.asset(
                        'assets/icons/png/login.png',
                        width: 130.w,
                        height: 125.h,
                      ),
                    ),
                    143.verticalSpace,
                    CustomTextField(
                      hint: context.tr('register.username-hint'),
                      controller: _usernameController,
                      maxLength: 50,
                      validator: (p0) {
                        if (p0 == null || p0.isEmpty) {
                          return AppLocalizations.of(
                            context,
                          )!
                              .translate('please-fill-field');
                        }

                        return null;
                      },
                    ),
                    20.verticalSpace,
                    CustomTextField(
                      hint: context.tr('register.password-hint'),
                      controller: _passwordController,
                      maxLength: 24,
                      canObscure: true,
                      validator: (p0) {
                        if (p0 == null || p0.isEmpty) {
                          return AppLocalizations.of(
                            context,
                          )!
                              .translate('please-fill-field');
                        }

                        return null;
                      },
                    ),
                    20.verticalSpace,
                    CustomTextField(
                      hint: context.tr('register.password-hint'),
                      controller: _confirmController,
                      maxLength: 24,
                      canObscure: true,
                      validator: (p0) {
                        if (p0 == null || p0.isEmpty) {
                          return AppLocalizations.of(
                            context,
                          )!
                              .translate('please-fill-field');
                        } else {
                          final password = _passwordController.text.trim();
                          final confirm = _confirmController.text.trim();
                          if (password != confirm) {
                            return 'Купуя сөздөр дал келген жок';
                          }
                        }

                        return null;
                      },
                    ),
                    20.verticalSpace,
                    CustomButton(
                      title: context.tr('register'),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<RegisterBloc>().add(
                                RegisterEvent.start(
                                  username: _usernameController.text,
                                  password: _passwordController.text,
                                  // iban: _ibanController.text.toUpperCase(),
                                ),
                              );
                          // context.router.replaceAll([const Main()]);
                        }
                      },
                    ),
                    40.verticalSpace,
                    Center(
                      child: RichText(
                        text: TextSpan(
                          style: context.textTh.bodyMedium!.copyWith(
                            fontSize: 16.sp,
                          ),
                          children: [
                            const TextSpan(text: 'У вас есть аккаунт? '),
                            TextSpan(
                              text: 'Залогинтесь',
                              style: context.textTh.bodyMedium!.copyWith(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.mainGreen,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  context.router.replace(const Login());
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                    20.verticalSpace,
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
