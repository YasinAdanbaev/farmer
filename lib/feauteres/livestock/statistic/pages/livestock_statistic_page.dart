import 'package:auto_route/annotations.dart';
import 'package:farmer/feauteres/livestock/statistic/blocs/static_add_sum/static_add_sum_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/blocs/user_breed/user_breed_bloc.dart';
import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/livestock_count/livestock_count_bloc.dart';
import '../blocs/transaction_summary/transaction_summary_bloc.dart';
import '../views/livestock_statistic_view.dart';

@RoutePage(name: 'LiveStockStatistic')
class LiveStockStatisticPage extends StatelessWidget {
  const LiveStockStatisticPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              UserBreedBloc()..add(UserBreedEvent.get(directionId: 1)),
        ),
        BlocProvider(
          create: (context) => TransactionSummaryBloc(),
        ),
        BlocProvider(
          create: (context) => ExpIncSumBloc(),
        ),
        BlocProvider(
          create: (context) => StaticAddSumBloc(),
        ),
        BlocProvider(
          create: (context) => LiveStockCountBloc()
            ..add(LiveStockCountEvent.get(directionId: '1')),
        ),
      ],
      child: const LiveStockStatisticView(),
    );
  }
}
