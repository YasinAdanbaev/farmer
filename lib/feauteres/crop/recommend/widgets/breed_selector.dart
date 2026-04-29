import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/user_breed/user_breed_bloc.dart';
import '../data/model/breed_model.dart';

class BreedSelector extends StatefulWidget {
  /// Called when the user taps a breed.
  final Function(int id, String name, int sectionId) onSelected;
  final VoidCallback? onEmpty;

  const BreedSelector({
    super.key,
    required this.onSelected,
    this.onEmpty,
  });

  @override
  State<BreedSelector> createState() => _BreedSelectorState();
}

class _BreedSelectorState extends State<BreedSelector> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: BlocConsumer<UserBreedBloc, UserBreedState>(
        listener: (context, state) {
          if (state is UserBreedFetched) {
            final List<BreedModel> list = state.list;
            if (list.isEmpty) {
              if (widget.onEmpty != null) {
                widget.onEmpty!();
              }
            } else {
              widget.onSelected(list[0].userPetsId, list[0].name, list[0].id);
            }
          }
        },
        builder: (context, state) {
          final List<BreedModel> list =
              state is UserBreedFetched ? state.list : [];
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              if (list.isEmpty) return const SizedBox.shrink();
              final bool isSelected = idx == selectedIndex;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = idx;
                  });
                  widget.onSelected(
                      list[idx].userPetsId, list[idx].name, list[idx].id);
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.mainGreen : AppColors.bgBlack,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    list[idx].name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
