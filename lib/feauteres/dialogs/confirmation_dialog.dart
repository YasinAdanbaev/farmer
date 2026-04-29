import 'package:flutter/material.dart';

class ConfirmationDialog extends StatelessWidget {
  const ConfirmationDialog({
    required this.title,
    required this.text,
    required this.svgPath,
    this.svgColor,
    this.onConfirm,
    this.confirmText,
    this.declineText,
    this.cancelButton = true,
    super.key,
  });

  final String title;
  final String text;
  final bool cancelButton;
  final String? confirmText;
  final String? declineText;
  final String svgPath;
  final Color? svgColor;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return const SizedBox();
  }
}
