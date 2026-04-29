import 'package:flutter/services.dart';

class AppLimits {
  static final inputLimit = LengthLimitingTextInputFormatter(50);
  static final descrLimit = LengthLimitingTextInputFormatter(80);
  static final phoneLimit = LengthLimitingTextInputFormatter(12);
  static final deMinPhoneLimit = LengthLimitingTextInputFormatter(10);
  static final deMaxPhoneLimit = LengthLimitingTextInputFormatter(12);
  static final nlPhoneLimit = LengthLimitingTextInputFormatter(9);
  static final defaultLimit = LengthLimitingTextInputFormatter(25);
}

extension AppLimitExtension on LengthLimitingTextInputFormatter {
  int get value => maxLength == null || maxLength == -1 ? 0 : maxLength!;
}
