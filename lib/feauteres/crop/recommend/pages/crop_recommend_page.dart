import 'package:auto_route/annotations.dart';
import 'package:farmer/feauteres/crop/recommend/views/crop_recommend_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/rec_list/rec_list_bloc.dart';
import '../blocs/user_breed/user_breed_bloc.dart';



@RoutePage(name: 'CropRecommend')
class CropRecommendPage extends StatelessWidget {
  const CropRecommendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => RecListBloc(),
        ),
        BlocProvider(
          create: (context) =>
              UserBreedBloc()..add(UserBreedEvent.get(directionId: 3)),
        ),
      ],
      child: const CropRecommendView(),
    );
  }
}
