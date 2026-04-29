import 'package:auto_route/auto_route.dart';
import 'package:farmer/feauteres/onboarding/data/model/response/otp_option/otp_option_model.dart';
import 'package:farmer/feauteres/otp/bloc/otp_bloc/otp_bloc.dart';
import 'package:farmer/feauteres/otp/bloc/otp_verification_bloc/otp_verification_bloc.dart';
import 'package:farmer/feauteres/otp/view/otp_verification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage(name: "otpVerification")
class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({required this.otpModel, super.key});

  final OtpOptionModel otpModel;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OtpVerificationBloc>(
          create: (context) => OtpVerificationBloc(otpModel: otpModel),
        ),
        BlocProvider(create: (_) => OtpBloc()),
      ],
      child: const OtpVerificationView(),
    );
  }
}
