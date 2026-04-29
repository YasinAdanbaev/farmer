import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BreedSelectorView extends StatelessWidget {
  /// The list of breed names to display.
  final List<String> breeds;

  /// Index of the currently selected breed.
  final int selectedIndex;

  /// Called when the user taps a breed.
  final ValueChanged<int> onSelected;

  const BreedSelectorView({
    super.key,
    required this.breeds,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: breeds.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, idx) {
          final bool isSelected = idx == selectedIndex;
          return GestureDetector(
            onTap: () => onSelected(idx),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.mainGreen : AppColors.bgBlack,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                breeds[idx],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
