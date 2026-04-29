import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';

/// Defines widgets which are to used as DropDown Date Picker
class DatePickerDropdown extends StatefulWidget {
  DatePickerDropdown({
    required this.onDateChanged,
    DateTime? initialDate,
    DateTime? startDate,
    DateTime? endDate,
    this.textStyle,
    this.icon,
    this.width = 12.0,
    this.isDropdownHideUnderline = false,
    this.hintMonth = 'Month',
    this.hintDay = 'Day',
    this.hintYear = 'Year',
    this.hintTextStyle,
    this.isExpanded = true,
    this.locale = 'en',
    this.monthFlex = 6,
    this.dayFlex = 3,
    this.yearFlex = 4,
    this.disableWeekends = false,
    this.showInitialDate = true,
    this.disabledDates,
    super.key,
  }) : initialDate = initialDate ?? DateTime.now(),
       startDate = startDate ?? DateTime.now(),
       endDate = endDate ?? DateTime(DateTime.now().year + 10),
       assert(["en", "de_DE", "nl_NL", "de", "nl"].contains(locale));

  final bool showInitialDate;

  ///DropDown select text style
  final TextStyle? textStyle;

  ///DropDown expand icon
  final Icon? icon;

  ///width between each drop down
  ///Default is 12.0
  final double width;

  final ValueChanged<DateTime> onDateChanged;

  ///Hint for Month drop down
  ///Default is "Month"
  final String hintMonth;

  ///Hint for Year drop down
  ///Default is "Year"
  final String hintYear;

  ///Hint for Day drop down
  ///Default is "Day"
  final String hintDay;

  ///Hint Textstyle for drop down
  final TextStyle? hintTextStyle;

  ///Is Expanded for dropdown
  ///Default is true
  final bool isExpanded;

  ///Default [isDropdownHideUnderline] = false. Wrap with DropdownHideUnderline for the dropdown to hide the underline.
  final bool isDropdownHideUnderline;

  final String locale;

  /// month expanded flex
  final int monthFlex;

  /// day expanded flex
  final int dayFlex;

  /// year expanded flex
  final int yearFlex;

  final DateTime startDate;

  final DateTime endDate;

  final DateTime initialDate;

  final bool disableWeekends;

  final List<DateTime>? disabledDates;

  @override
  State<DatePickerDropdown> createState() => _DatePickerDropdownState();
}

class _DatePickerDropdownState extends State<DatePickerDropdown> {
  late DateTime _selectedDate;
  late Set<int> _dayList;
  late Set<int> _yearList;
  late Map<int, String> _monthList;
  final _inputDecoration = const InputDecoration(
    contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 4),
    iconColor: AppColors.dhbBlue,
  );

  @override
  void initState() {
    assert(
      widget.initialDate.isBefore(widget.endDate) ||
          widget.initialDate.isSameDay(widget.endDate),
      "initialDate shouldn't be later fronm endDate",
    );
    assert(
      widget.initialDate.isAfter(widget.startDate) ||
          widget.initialDate.isSameDay(widget.startDate),
      "initialDate shouldn't be before startDate",
    );
    _setDate(widget.initialDate);
    super.initState();
  }

  @override
  void didUpdateWidget(DatePickerDropdown oldWidget) {
    if (!widget.initialDate.isSameDay(oldWidget.initialDate) ||
        !widget.startDate.isSameDay(oldWidget.startDate) ||
        !widget.endDate.isSameDay(oldWidget.endDate)) {
      _setDate(widget.initialDate);
    }

    super.didUpdateWidget(oldWidget);
  }

  void _setDate(DateTime date) {
    DateTime newDate = date;
    if (date.isAfter(widget.endDate)) {
      newDate = widget.endDate;
    } else if (date.isBefore(widget.startDate)) {
      newDate = widget.startDate;
    }

    _selectedDate = newDate;
    _setYearList();
    _setMonthList();
    _setDayList();
  }

  void _setDayList() {
    final daysInMonth = _selectedDate.daysInMonth;
    List<int> dayList = List.generate(daysInMonth, (index) => index + 1);
    final isStartMonth =
        _selectedDate.year == widget.startDate.year &&
        _selectedDate.month == widget.startDate.month;
    final isEndMonth =
        _selectedDate.year == widget.endDate.year &&
        _selectedDate.month == widget.endDate.month;

    if (isStartMonth) {
      dayList = dayList.skip(widget.startDate.day - 1).toList();
    } else if (isEndMonth) {
      dayList = dayList.take(widget.endDate.day).toList();
    }

    _dayList = dayList.toSet();
  }

  void _setMonthList() {
    final monthList = _months[widget.locale]!;

    if (_selectedDate.year == widget.startDate.year) {
      final startMonth = widget.startDate.month;
      _monthList = Map.fromEntries(monthList.entries.skip(startMonth - 1));
    } else if (_selectedDate.year == widget.endDate.year) {
      final endMonth = widget.endDate.month;
      _monthList = Map.fromEntries(monthList.entries.take(endMonth));
    } else {
      _monthList = monthList;
    }
  }

  void _setYearList() {
    _yearList =
        List.generate(
          (widget.endDate.year - widget.startDate.year) + 1,
          (index) => widget.startDate.year + index,
        ).toSet();
  }

  void _update() {
    if (!_dayList.contains(_selectedDate.day)) {
      if (_selectedDate.day - _dayList.first < 0) {
        _selectedDate = DateTime(
          _selectedDate.year,
          _selectedDate.month,
          _dayList.first,
        );
      } else {
        _selectedDate = DateTime(
          _selectedDate.year,
          _selectedDate.month,
          _dayList.last,
        );
      }
    }

    if (!_yearList.contains(_selectedDate.year)) {
      if (_selectedDate.year - _yearList.first < 0) {
        _selectedDate = DateTime(
          _yearList.first,
          _selectedDate.month,
          _selectedDate.year,
        );
      } else {
        _selectedDate = DateTime(
          _selectedDate.year,
          _selectedDate.month,
          _dayList.last,
        );
      }
    }

    setState(() {});

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onDateChanged(_selectedDate);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: context.th.copyWith(
        canvasColor: context.th.inputDecorationTheme.fillColor,
      ),
      child: Row(
        children: [
          _dayWidget(),
          _w(widget.width),
          _monthWidget(),
          _w(widget.width),
          _yearWidget(),
          _w(widget.width),
        ],
      ),
    );
  }

  Widget _yearWidget() {
    return Expanded(
      flex: widget.yearFlex,
      child: SizedBox(
        child: ButtonTheme(
          alignedDropdown: true,
          child:
              widget.isDropdownHideUnderline
                  ? DropdownButtonHideUnderline(child: _yearDropdown())
                  : _yearDropdown(),
        ),
      ),
    );
  }

  Widget _dayWidget() {
    return Expanded(
      flex: widget.dayFlex,
      child: SizedBox(
        child: ButtonTheme(
          alignedDropdown: true,
          child:
              widget.isDropdownHideUnderline
                  ? DropdownButtonHideUnderline(child: _dayDropdown())
                  : _dayDropdown(),
        ),
      ),
    );
  }

  Widget _monthWidget() {
    return Expanded(
      flex: widget.monthFlex,
      child: SizedBox(
        child: ButtonTheme(
          alignedDropdown: true,
          child:
              widget.isDropdownHideUnderline
                  ? DropdownButtonHideUnderline(child: _monthDropdown())
                  : _monthDropdown(),
        ),
      ),
    );
  }

  DropdownButtonFormField<String> _monthDropdown() {
    return DropdownButtonFormField<String>(
      decoration: _inputDecoration,
      isExpanded: widget.isExpanded,
      hint: Text(widget.hintMonth, style: widget.hintTextStyle),
      icon: widget.icon ?? const Icon(Icons.expand_more, color: Colors.grey),
      value: _monthList[_selectedDate.month] ?? _monthList.values.first,
      onChanged: (monthName) {
        final monthNum =
            _monthList.entries
                .firstWhere((element) => element.value == monthName)
                .key;
        final date = DateTime(_selectedDate.year, monthNum, 1);
        int day = _selectedDate.day;

        if (_selectedDate.day > date.daysInMonth) {
          day = DateTime(_selectedDate.year, monthNum).daysInMonth;
        }

        _setDate(_selectedDate.copyWith(month: monthNum, day: day));
        _update();
      },
      items:
          _monthList.entries.map((item) {
            return DropdownMenuItem<String>(
              value: item.value,
              child: Text(
                item.value,
                style:
                    widget.textStyle ??
                    TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: context.th.primaryColorDark,
                    ),
              ),
            );
          }).toList(),
    );
  }

  DropdownButtonFormField<int> _yearDropdown() {
    return DropdownButtonFormField<int>(
      decoration: _inputDecoration,
      hint: Text(widget.hintYear, style: widget.hintTextStyle),
      isExpanded: widget.isExpanded,
      icon: widget.icon ?? const Icon(Icons.expand_more, color: Colors.grey),
      value: _selectedDate.year,
      onChanged: (yearNum) {
        _setDate(_selectedDate.copyWith(year: yearNum));
        _update();
      },
      items:
          _yearList.map((item) {
            return DropdownMenuItem<int>(
              value: item,
              child: Text(
                item.toString(),
                style:
                    widget.textStyle ??
                    TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: context.th.primaryColorDark,
                    ),
              ),
            );
          }).toList(),
    );
  }

  DropdownButtonFormField<int> _dayDropdown() {
    return DropdownButtonFormField<int>(
      decoration: _inputDecoration,
      hint: Text(widget.hintDay, style: widget.hintTextStyle),
      isExpanded: widget.isExpanded,
      icon: widget.icon ?? const Icon(Icons.expand_more, color: Colors.grey),
      value: _selectedDate.day,
      onChanged: (dayNum) {
        _setDate(_selectedDate.copyWith(day: dayNum));
        _update();
      },
      items:
          _dayList.map((item) {
            bool enabled = true;
            final day = DateTime(_selectedDate.year, _selectedDate.month, item);

            if (widget.disableWeekends &&
                (day.weekday == DateTime.saturday ||
                    day.weekday == DateTime.sunday)) {
              enabled = false;
            }

            if (widget.disabledDates != null &&
                widget.disabledDates!.isNotEmpty) {
              for (final disabledDay in widget.disabledDates!) {
                if (disabledDay.isSameDay(day)) {
                  enabled = false;
                }
              }
            }

            return DropdownMenuItem<int>(
              value: item,
              enabled: enabled,
              child: GestureDetector(
                onTap:
                    enabled
                        ? null
                        : () {
                          ToastContext().init(context);
                          Toast.show(
                            context.tr("payments.date-is-not-selectable"),
                            backgroundColor: AppColors.dhbBlue,
                            backgroundRadius: 12.r,
                            duration: 3,
                          );
                        },
                child: Text(
                  item.toString(),
                  style:
                      widget.textStyle ??
                      TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color:
                            enabled
                                ? context.th.primaryColorDark
                                : context.th.hintColor,
                      ),
                ),
              ),
            );
          }).toList(),
    );
  }

  /* This code creates a blank space that is count pixels wide. */
  Widget _w(double count) => SizedBox(width: count);
}

extension _DateTimeExtension on DateTime {
  int get daysInMonth {
    return DateTimeRange(
      start: DateTime(year, month, 1),
      end: DateTime(year, month + 1, 1),
    ).duration.inDays;
  }
}

const _months = <String, Map<int, String>>{
  "en": {
    1: "January",
    2: "February",
    3: "March",
    4: "April",
    5: "May",
    6: "June",
    7: "July",
    8: "August",
    9: "September",
    10: "October",
    11: "November",
    12: "December",
  },
  "nl_NL": {
    1: "Januari",
    2: "Februari",
    3: "Maart",
    4: "April",
    5: "Mei",
    6: "Juni",
    7: "Juli",
    8: "Augustus",
    9: "September",
    10: "Oktober",
    11: "November",
    12: "December",
  },
  "nl": {
    1: "Januari",
    2: "Februari",
    3: "Maart",
    4: "April",
    5: "Mei",
    6: "Juni",
    7: "Juli",
    8: "Augustus",
    9: "September",
    10: "Oktober",
    11: "November",
    12: "December",
  },
  "de_DE": {
    1: "Januar",
    2: "Februar",
    3: "März",
    4: "April",
    5: "Mai",
    6: "Juni",
    7: "Juli",
    8: "August",
    9: "September",
    10: "Oktober",
    11: "November",
    12: "Dezember",
  },
  "de": {
    1: "Januar",
    2: "Februar",
    3: "März",
    4: "April",
    5: "Mai",
    6: "Juni",
    7: "Juli",
    8: "August",
    9: "September",
    10: "Oktober",
    11: "November",
    12: "Dezember",
  },
};
