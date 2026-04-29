import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/exp_inc_sum_direction/exp_inc_sum_direction_bloc.dart';
import '../blocs/profitability/profitability_bloc.dart';
import '../blocs/rec_list/rec_list_bloc.dart';
import '../blocs/user_breed/user_breed_bloc.dart';
import '../views/crop_home_view.dart';

@RoutePage(name: 'CropHome')
class CropHomePage extends StatelessWidget {
  const CropHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ProfitabilityBloc()..add(ProfitabilityEvent.get(directionId: 3)),
        ),
        BlocProvider(
          create: (context) =>
              UserBreedBloc()..add(UserBreedEvent.get(directionId: 3)),
        ),
        BlocProvider(
          create: (context) => ExpIncSumBloc(),
        ),
        BlocProvider(
          create: (context) => ExpIncSumDirectionBloc(),
        ),
        BlocProvider(
          create: (context) => RecListBloc(),
        ),
      ],
      child: const CropHomeView(),
    );
  }
}
