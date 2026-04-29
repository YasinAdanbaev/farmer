import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/breed/breed_bloc.dart';
import '../view/livestock_add_view.dart';

@RoutePage(name: 'LiveStockAdd')
class LiveStockAddPage extends StatelessWidget {
  const LiveStockAddPage({
    super.key,
    required this.directionId,
  });

  final int directionId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              BreedBloc()..add(BreedEvent.get(directionId: directionId)),
        ),
      ],
      child: const LiveStockAddView(),
    );
  }
}
