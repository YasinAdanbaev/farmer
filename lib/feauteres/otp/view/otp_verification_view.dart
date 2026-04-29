import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_user.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:farmer/feauteres/dialogs/loading_dialog.dart';
import 'package:farmer/feauteres/otp/bloc/otp_bloc/otp_bloc.dart';
import 'package:farmer/feauteres/otp/bloc/otp_verification_bloc/otp_verification_bloc.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:farmer/feauteres/widgets/custom_textfield.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpVerificationView extends StatefulWidget {
  const OtpVerificationView({super.key});

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  StreamSubscription<OtpState>? _otpBlocSubscription;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _controller.text =
          context.read<OtpVerificationBloc>().otpModel.code ?? '';
      _otpBlocSubscription = context.read<OtpBloc>().stream.listen((event) {
        if (!context.mounted) return;
        if (event is OtpInitial) {
          context.router.maybePop();
        } else if (event is OtpLoading) {
          showLoadingDialog(context);
        } else if (event is OtpError) {
          context.router.popForced();

          showErrorPopup(
            context,
            title: context.tr("error"),
            message: event.message,
            onButtonTap: () {
              _controller.clear();
              context.read<OtpVerificationBloc>().add(const ResetEvent());
              context.router.maybePop();
            },
          );
        }
      });
    });

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    _otpBlocSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.tr('otp-verification.appbar-title'),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: BlocConsumer<OtpVerificationBloc, OtpVerificationState>(
            listener: (context, state) {
              if (state is OtpVerificationLoading) {
                showLoadingDialog(context);
              } else if (state is OtpVerificationError) {
                context.router.popForced();

                showErrorPopup(
                  context,
                  title: context.tr("error"),
                  message: state.message,
                  hasCloseButton: !state.isBlocked,
                  onButtonTap: () {
                    _controller.clear();
                    context.read<OtpVerificationBloc>().add(const ResetEvent());
                    if (state.isBlocked) {
                      context.router.replaceAll([const Login()]);
                    } else {
                      context.router.popForced();
                    }
                  },
                );
              }
            },
            builder: (_, __) {
              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${context.tr('otp-verification.verification-code-send')}'
                      ' ${context.read<OtpVerificationBloc>().otpModel.description}'
                      ', ${context.tr('otp-verification.please-enter')}',
                      style: context.textTh.bodyLarge!.copyWith(
                        color: context.th.hintColor,
                      ),
                    ),
                    20.verticalSpace,
                    Text(
                      context.tr('otp-verification.code'),
                      style: context.textTh.bodyMedium!.copyWith(
                        color: context.th.primaryColor,
                      ),
                    ),
                    10.verticalSpace,
                    CustomTextField(
                      hint: context.tr('otp-verification.code'),
                      maxLength: 6,
                      controller: _controller,
                    ),
                    10.verticalSpace,
                    GestureDetector(
                      onTap: () {
                        context.read<OtpBloc>().add(
                              OtpEvent.send(
                                  phoneNumber: AppUser.otpPhoneNumber),
                            );
                      },
                      child: Text(
                        context.tr('otp-verification.did-not-receive'),
                        style: context.textTh.bodyMedium!.copyWith(
                          color: context.th.primaryColor,
                        ),
                      ),
                    ),
                    const Spacer(),
                    CustomButton(
                      title: context.tr('continue'),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<OtpVerificationBloc>().add(
                                OtpVerificationEvent.validate(_controller.text),
                              );
                        }
                      },
                    ),
                    10.verticalSpace,
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
