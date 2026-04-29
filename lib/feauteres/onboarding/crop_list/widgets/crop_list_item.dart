import 'package:flutter/material.dart';

import '../../data/model/crop_list_model.dart';

class CropListItem extends StatelessWidget {
  const CropListItem({
    super.key,
    required this.data,
    required this.onDelete,
    required this.index,
  });

  final CropListModel data;
  final VoidCallback onDelete;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      // fill horizontal space
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
      decoration: BoxDecoration(
        color: const Color(0xFF191919),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [
          // The text, left‑aligned
          Expanded(
            child: Text(
              '${index + 1} - ${data.cropName}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // The delete icon, right‑aligned
          GestureDetector(
            onTap: onDelete,
            child: const Icon(
              Icons.delete,
              color: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }
}
