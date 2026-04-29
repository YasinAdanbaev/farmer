import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/localization/app_localizations.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:farmer/feauteres/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/login_bloc.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    if (kDebugMode) {
      // _usernameController.text = "testuser";
      _usernameController.text = "testuser2";
      // _usernameController.text = "someregister";
      _passwordController.text = "testpassword2";
      // _passwordController.text = "somepassword";
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFFF0F0F3),
      body: SafeArea(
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
                24.verticalSpace,
                Text(
                  '${context.tr('welcome')}!',
                  style: context.textTh.headlineMedium?.copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                143.verticalSpace,
                CustomTextField(
                  isLogin: true,
                  hint: context.tr('login.username-hint'),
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
                  isLogin: true,
                  hint: context.tr('login.password-hint'),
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
                24.verticalSpace,
                BlocConsumer<LoginBloc, LoginState>(
                  listener: (context, state) {
                    if (state is LoginFetched) {
                      context.router.push(const BusinessType());
                    } else if (state is LoginError) {
                      showErrorPopup(
                        context,
                        message: state.message,
                        onButtonTap: () {},
                      );
                    }
                  },
                  builder: (context, state) {
                    return SizedBox(
                      height: 50,
                      child: CustomButton(
                        title: context.tr('Кирүү'),
                        verticalPadding: 2,
                        isLoading: state is LoginLoading,
                        loadingColor: Colors.white,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<LoginBloc>().add(
                                  LoginEvent.start(
                                    username: _usernameController.text,
                                    password: _passwordController.text,
                                  ),
                                );
                          }
                        },
                      ),
                    );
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
                        const TextSpan(text: 'У вас нет аккаунта? '),
                        TextSpan(
                          text: 'Зарегистрируйтесь',
                          style: context.textTh.bodyMedium!.copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.mainGreen,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.router.replace(Register());
                            },
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
