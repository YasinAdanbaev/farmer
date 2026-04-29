import 'package:auto_route/annotations.dart';
import 'package:farmer/feauteres/crop/profile/views/crop_profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/profile_crop/profile_crop_bloc.dart';

@RoutePage(name: 'CropProfile')
class CropProfilePage extends StatelessWidget {
  const CropProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCropBloc()..add(ProfileCropEvent.get()),
      child: const CropProfileView(),
    );
  }
}
