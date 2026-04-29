import 'package:flutter/material.dart';

import '../../data/model/live_stock_list_model.dart';

class LiveStockListItem extends StatelessWidget {
  const LiveStockListItem({
    super.key,
    required this.data,
    required this.onDelete,
    required this.index,
  });

  final LiveStockListModel data;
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
              '${index + 1} - ${data.liveStockName}',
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
