import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

import '../view/business_type_view.dart';

@RoutePage(name: 'BusinessType')
class BusinessTypePage extends StatelessWidget {
  const BusinessTypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const BusinessTypeView();
  }
}
