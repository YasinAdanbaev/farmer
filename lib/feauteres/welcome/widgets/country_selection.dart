import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CountrySelection extends StatelessWidget {
  const CountrySelection({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoActionSheet(
      title: Text(
        context.tr("country-selection-title"),
        style: Theme.of(context).textTheme.titleMedium,
      ),
      actions: <CupertinoActionSheetAction>[
        CupertinoActionSheetAction(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                AppIcons.nertherlandsFlag,
                width: 50,
                alignment: Alignment.center,
              ),
              32.horizontalSpace,
              Text(context.tr('netherlands')),
            ],
          ),
          onPressed: () {
            context.router.push(
              NewCustomerWebview(
                url:
                    "https://netbanking.dhbbank.com/Application/SaveOnline/Enter.aspx",
              ),
            );
          },
        ),
        CupertinoActionSheetAction(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                AppIcons.deutschlandFlag,
                width: 50,
                alignment: Alignment.center,
              ),
              32.horizontalSpace,
              Text(context.tr('deutschland')),
            ],
          ),
          onPressed: () {
            context.router.push(
              NewCustomerWebview(
                url:
                    "https://netbanking.dhbbank.com/Application/NetSpar/Enter.aspx",
              ),
            );
          },
        ),
      ],
    );
  }
}
