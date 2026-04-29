import 'package:auto_route/annotations.dart';
import 'package:farmer/feauteres/crop/statistic/blocs/recommendation_item/recommendation_item_bloc.dart';
import 'package:farmer/feauteres/crop/statistic/blocs/transaction_summary/transaction_summary_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/user_breed/user_breed_bloc.dart';
import '../views/crop_statistic_view.dart';

@RoutePage(name: 'CropStatistic')
class CropStatisticPage extends StatelessWidget {
  const CropStatisticPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              UserBreedBloc()..add(UserBreedEvent.get(directionId: 3)),
        ),
        BlocProvider(
          create: (context) => ExpIncSumBloc(),
        ),
        BlocProvider(
          create: (context) => RecommendationItemBloc(),
        ),
        BlocProvider(
          create: (context) => TransactionSummaryBloc(),
        )
      ],
      child: const CropStatisticView(),
    );
  }
}
