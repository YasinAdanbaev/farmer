import 'package:auto_route/annotations.dart';
import 'package:flutter/widgets.dart';

import '../view/faq_view.dart';

@RoutePage(name: 'Faq')
class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FaqView();
  }
}
