import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/recommendation_item/recommendation_item_bloc.dart';

// 3) A row with a text label on the left and a custom checkbox on the right
class RecommendationAddItemView extends StatefulWidget {
  final int recommendationId;
  final String name;
  final int userPetId;
  final String text;
  final ValueChanged<bool> onChanged;
  final bool isChecked;

  const RecommendationAddItemView({
    super.key,
    required this.recommendationId,
    required this.name,
    required this.userPetId,
    required this.text,
    required this.onChanged,
    required this.isChecked,
  });

  @override
  State<RecommendationAddItemView> createState() =>
      _RecommendationAddItemViewState();
}

class _RecommendationAddItemViewState extends State<RecommendationAddItemView> {
  late TextEditingController _controller;
  bool isChecked = false;
  Future _showAddAmountDialog(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Сумма',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Input box with green border
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: '0 с',
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    enabledBorder: OutlineInputBorder(
                      borderSide:
                          const BorderSide(color: Colors.green, width: 2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide:
                          const BorderSide(color: Colors.green, width: 2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Helper texts
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Канча сом кеткенин жазыңыз',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Эгер 0 с болсо жөн эле кошууну басыңыз',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ),

                const SizedBox(height: 16),

                // Add button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(
                        int.tryParse(_controller.text.trim()) ?? 0,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text(
                      'Кошуу',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    _controller = TextEditingController(text: '0');
    isChecked = widget.isChecked;
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RecommendationItemBloc, RecommendationItemState>(
      listener: (context, state) {
        if (state is RecommendationItemFetched) {
          setState(() {
            isChecked = true;
          });
        }
      },
      child: InkWell(
        onTap: isChecked
            ? null
            : () async {
                final resp = await _showAddAmountDialog(context);
                if (resp is int && resp >= 0 && context.mounted) {
                  context.read<RecommendationItemBloc>().add(
                        RecommendationItemEvent.start(
                          userPetsId: widget.userPetId,
                          recommendationId: widget.recommendationId,
                          price: resp,
                          name: widget.name,
                          quantity: 1,
                        ),
                      );
                  context.read<ExpIncSumBloc>().add(
                        ExpIncSumEvent.get(
                          userPetId: widget.userPetId,
                        ),
                      );
                }
              },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: isChecked ? AppColors.greenBg : Colors.transparent,
                  border: Border.all(
                    color: AppColors.greenBg,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                // child: null,
                child: isChecked
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
