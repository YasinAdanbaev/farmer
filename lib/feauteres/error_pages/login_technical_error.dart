import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:flutter/material.dart';

@RoutePage()
class LoginTechnicalError extends StatelessWidget {
  const LoginTechnicalError({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(
        child: Text(
          message.isNotEmpty ? message : context.tr("something-went-wrong"),
          style: context.textTh.titleLarge,
        ),
      ),
    );
  }
}
