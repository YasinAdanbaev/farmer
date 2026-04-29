import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

import '../view/crop_category_view.dart';

@RoutePage(name: 'CropCategory')
class CropCategoryPage extends StatelessWidget {
  const CropCategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const CropCategoryView();
  }
}
