import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/localization/app_localizations.dart';
import 'package:farmer/core/localization/locale_bloc/locale_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'lang_select_item.dart';

class LangSelectWidget extends StatefulWidget {
  const LangSelectWidget({super.key, required this.initial});

  final AppLocalizationEnum initial;

  @override
  State<LangSelectWidget> createState() => _LangSelectWidgetState();
}

class _LangSelectWidgetState extends State<LangSelectWidget> {
  late AppLocalizationEnum selected;

  @override
  void initState() {
    selected = widget.initial;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      padding: EdgeInsets.all(16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(AppLocalizationEnum.values.length, (ind) {
          final cur = AppLocalizationEnum.values[ind];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              LangSelectItem<AppLocalizationEnum>(
                title: context.tr(cur.labelFull),
                groupValue: selected,
                value: cur,
                imagePath:
                    cur == AppLocalizationEnum.en
                        ? 'assets/icons/britain-flag.png'
                        : cur == AppLocalizationEnum.ru
                        ? 'assets/icons/netherlands-flag.png'
                        : null,
                onChanged: (value) {
                  setState(() {
                    selected = value;
                  });
                  context.read<LocaleBloc>().add(LocaleEvent.select(value));
                },
              ),
              if (ind == AppLocalizationEnum.values.length - 1)
                SizedBox(height: 30.h)
              else
                SizedBox(height: 6.h),
            ],
          );
        }),
      ),
    );
  }
}

class LangSelectWidgetItem extends StatefulWidget {
  const LangSelectWidgetItem({super.key});

  @override
  State<LangSelectWidgetItem> createState() => _LangSelectWidgetItemState();
}

class _LangSelectWidgetItemState extends State<LangSelectWidgetItem> {
  final Storage _storage = Storage();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (context) {
            return LangSelectWidget(
              initial: AppLocalizationEnum.values.firstWhere(
                (e) => e.label == _storage.selectedLocale,
                orElse: () => AppLocalizationEnum.en,
              ),
            );
          },
        );
      },
      icon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.language, size: 20),
          SizedBox(width: 4),
          Text(
            context.tr(
              AppLocalizationEnum.values
                  .firstWhere(
                    (e) => e.label == _storage.selectedLocale,
                    orElse: () => AppLocalizationEnum.en,
                  )
                  .label
                  .toUpperCase(),
            ),
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.sp),
          ),
          Icon(Icons.keyboard_arrow_down),
        ],
      ),
    );
  }
}
