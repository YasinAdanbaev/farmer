import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/blocs/user_breed/user_breed_bloc.dart';
import '../blocs/rec_list/rec_list_bloc.dart';
import '../views/livestock_recommend_view.dart';

@RoutePage(name: 'LiveStockRecommend')
class LiveStockRecommendPage extends StatelessWidget {
  const LiveStockRecommendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              UserBreedBloc()..add(UserBreedEvent.get(directionId: 1)),
        ),
        BlocProvider(
          create: (context) => RecListBloc(),
        ),
      ],
      child: const LiveStockRecommendView(),
    );
  }
}
