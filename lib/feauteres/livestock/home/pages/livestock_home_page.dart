import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/profitability/profitability_bloc.dart';
import '../blocs/rec_list/rec_list_bloc.dart';
import '../blocs/user_breed/user_breed_bloc.dart';
import '../views/livestock_home_view.dart';

@RoutePage(name: 'LiveStockHome')
class LiveStockHomePage extends StatelessWidget {
  const LiveStockHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ProfitabilityBloc()..add(ProfitabilityEvent.get(directionId: 1)),
        ),
        BlocProvider(
          create: (context) =>
              UserBreedBloc()..add(UserBreedEvent.get(directionId: 1)),
        ),
        BlocProvider(
          create: (context) => ExpIncSumBloc(),
        ),
        BlocProvider(
          create: (context) => RecListBloc(),
        ),
      ],
      child: const LiveStockHomeView(),
    );
  }
}
