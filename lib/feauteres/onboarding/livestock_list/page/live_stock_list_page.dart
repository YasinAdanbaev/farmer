import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/live_stock_bloc.dart';
import '../view/live_stock_list_view.dart';

@RoutePage(name: 'LiveStockList')
class LiveStockListPage extends StatelessWidget {
  const LiveStockListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LiveStockBloc(),
        ),
      ],
      child: const LiveStockListView(),
    );
  }
}
