import 'package:auto_route/annotations.dart';
import 'package:flutter/widgets.dart';

import '../view/calculator_view.dart';

@RoutePage(name: "Calculator")
class CalculatorPage extends StatelessWidget {
  const CalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const CalculatorView();
  }
}
