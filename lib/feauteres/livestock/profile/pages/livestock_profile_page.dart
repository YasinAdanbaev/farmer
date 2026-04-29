import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/profile_livestock/profile_livestock_bloc.dart';
import '../views/livestock_profile_view.dart';

@RoutePage(name: 'LiveStockProfile')
class LiveStockProfilePage extends StatelessWidget {
  const LiveStockProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ProfileLiveStockBloc()..add(ProfileLiveStockEvent.get()),
        ),
      ],
      child: const LiveStockProfileView(),
    );
  }
}
