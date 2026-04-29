import 'package:farmer/core/localization/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

extension ContextExtensions on BuildContext {
  String tr(String key) => AppLocalizations.of(this)!.translate(key);

  ThemeData get th => Theme.of(this);

  TextTheme get textTh => th.textTheme;

  double get bottomPadding {
    final bottomPadding = MediaQuery.of(this).padding.bottom;
    if (bottomPadding == 0) return 16.h;

    return bottomPadding;
  }

  String? decimalAmountValidator(
    String? value,
    TextEditingController controller,
  ) {
    if (value == null || value.isEmpty) {
      controller.text = "00";
      value = "00";
    }

    final val = int.parse(value);
    if (val < 0 || val > 99) {
      return tr("invalid-decimal-error");
    }

    return null;
  }
}

extension DateExtension on DateTime {
  bool get isToday {
    final now = DateTime.now();

    return day == now.day && month == now.month && year == now.year;
  }

  bool isSameDay(DateTime other) {
    return day == other.day && month == other.month && year == other.year;
  }

  String get asDisplayDate {
    final format = DateFormat('dd/MM/y');

    return format.format(this);
  }
}
