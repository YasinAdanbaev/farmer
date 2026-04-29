import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

import '../view/live_stock_category_view.dart';

@RoutePage(name: 'LiveStockCategory')
class LiveStockCategoryPage extends StatelessWidget {
  const LiveStockCategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const LiveStockCategoryView();
  }
}
