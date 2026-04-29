import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LiveStockProfileDataView extends StatelessWidget {
  const LiveStockProfileDataView({
    super.key,
    required this.userName,
  });

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Профилдин маалыматы',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Аты жөнү:',
              style: TextStyle(
                color: AppColors.greenBg,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(left: 33, top: 16, bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.bgBlack,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                userName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
