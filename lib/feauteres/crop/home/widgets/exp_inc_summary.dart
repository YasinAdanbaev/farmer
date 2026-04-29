import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../data/model/exp_inc_sum_model.dart';

class ExpIncSummary extends StatelessWidget {
  const ExpIncSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpIncSumBloc, ExpIncSumState>(
      builder: (context, state) {
        final ExpIncSumModel? model =
            state is ExpIncSumFetched ? state.data : null;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.bgBlack,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Чыгаша: ${model?.expenses ?? '-0'} с',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                Text(
                  'Киреше: ${model?.expenses ?? '-0'} с',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
