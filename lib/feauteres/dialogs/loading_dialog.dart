import 'package:farmer/core/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({this.isDialog = false, super.key});

  final bool isDialog;

  @override
  Widget build(BuildContext context) {
    return OverflowBox(
      minHeight: 1000,
      maxHeight: 1000,
      maxWidth: 1000,
      minWidth: 1000,
      child: Container(
        color: isDialog ? Colors.black12 : null,
        alignment: Alignment.center,
        child: CupertinoActivityIndicator(
          color:
              isDialog ? context.th.canvasColor : context.th.primaryColorDark,
        ),
      ),
    );
  }
}

void showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    useSafeArea: false,
    builder: (context) {
      return const LoadingDialog(isDialog: true);
    },
  );
}
