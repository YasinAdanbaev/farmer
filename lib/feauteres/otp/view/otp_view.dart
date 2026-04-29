import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_user.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:farmer/feauteres/dialogs/loading_dialog.dart';
import 'package:farmer/feauteres/otp/bloc/otp_bloc/otp_bloc.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:farmer/feauteres/widgets/custom_phone_chose.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpView extends StatefulWidget {
  const OtpView({super.key});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final _countryController = TextEditingController(text: "+31");
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _countryController.text = AppUser.fromNL ? "+31" : "+49";
    if (kDebugMode) _controller.text = "624369561";

    super.initState();
  }

  @override
  void dispose() {
    _countryController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.tr('otp.appbar-title'),
      body: BlocConsumer<OtpBloc, OtpState>(
        listener: (context, state) {
          if (state is OtpLoading) {
            showLoadingDialog(context);
          } else if (state is OtpError) {
            showErrorPopup(
              context,
              title: context.tr("error"),
              message: state.message,
              onButtonTap: () {
                context.read<OtpBloc>().add(const ResetEvent());
                context.router.maybePop();
              },
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.tr('otp.mobile-phone-question')),
                    20.verticalSpace,
                    CustomPhoneChoose(
                      controller: _controller,
                      countryController: _countryController,
                      formKey: _formKey,
                    ),
                    const Spacer(),
                    CustomButton(
                      title: context.tr('continue'),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final phone =
                              "${_countryController.text}${_controller.text}";
                          AppUser.otpPhoneNumber = phone;
                          context.read<OtpBloc>().add(
                            OtpEvent.send(phoneNumber: phone),
                          );
                        }
                      },
                    ),
                    10.verticalSpace,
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
