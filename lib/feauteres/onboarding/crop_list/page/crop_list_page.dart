import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/crop_bloc.dart';
import '../view/crop_list_view.dart';

@RoutePage(name: 'CropList')
class CropListPage extends StatelessWidget {
  const CropListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CropBloc(),
      child: const CropListView(),
    );
  }
}
