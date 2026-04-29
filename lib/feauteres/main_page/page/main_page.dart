import 'package:auto_route/auto_route.dart';
import 'package:farmer/feauteres/main_page/view/main_view.dart';
import 'package:flutter/material.dart';

@RoutePage(name: "Main")
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainView();
  }
}
