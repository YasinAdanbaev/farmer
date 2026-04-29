import 'package:auto_route/auto_route.dart';
import 'package:farmer/feauteres/onboarding/password/view/create_password_view.dart';
import 'package:flutter/material.dart';

@RoutePage(name: "createPassword")
class CreatePasswordScreen extends StatelessWidget {
  const CreatePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CreatePasswordView();
  }
}
