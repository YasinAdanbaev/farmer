import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/recommendation_item/recommendation_item_bloc.dart';
import '../views/recommendation_add_item_view.dart';

// 3) A row with a text label on the left and a custom checkbox on the right
class RecommendationAddItem extends StatelessWidget {
  final int recommendationId;
  final String name;
  final int userPetId;
  final String text;
  final ValueChanged<bool> onChanged;
  final bool isChecked;

  const RecommendationAddItem({
    super.key,
    required this.recommendationId,
    required this.name,
    required this.userPetId,
    required this.text,
    required this.onChanged,
    required this.isChecked,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RecommendationItemBloc(),
      child: RecommendationAddItemView(
        text: text,
        recommendationId: recommendationId,
        name: name,
        userPetId: userPetId,
        onChanged: onChanged,
        isChecked: isChecked,
      ),
    );
  }
}
