import 'package:auto_route/auto_route.dart';
import 'package:farmer/feauteres/otp/bloc/otp_bloc/otp_bloc.dart';
import 'package:farmer/feauteres/otp/view/otp_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage(name: "otp")
class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => OtpBloc(), child: const OtpView());
  }
}
