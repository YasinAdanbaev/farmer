import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/crop/profile/widgets/full_width_button.dart';
import 'package:flutter/material.dart';

class LiveStockCategoryChangeView extends StatefulWidget {
  const LiveStockCategoryChangeView({super.key});

  @override
  State<LiveStockCategoryChangeView> createState() =>
      _LiveStockCategoryChangeViewState();
}

class _LiveStockCategoryChangeViewState
    extends State<LiveStockCategoryChangeView> {
  Future<bool> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String content,
    String confirmText = 'Ооба',
    String cancelText = 'Жок',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        backgroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.black,
            ),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.mainGreen,
            ),
            child: Text(confirmText),
          ),
        ],
      ),
    );

    return result ?? false; // If dismissed, return false
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Багыттын түрүн өзгөртүү',
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Text(
                  'Багытыңыздын азыркы түрү',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.greenBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Мал чарбасы',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.done,
                          size: 24,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Жаңы түрү',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                FullWidthButton(
                  text: 'Өсүмдүк чарбасы',
                  onTap: () async {
                    // router.push(const LiveStockCategory());
                    final confirmed = await showConfirmationDialog(
                      context,
                      // title: 'Багытыңыздын түрүн өзгөртуу',
                      title: 'Багытты алмаштыруу',
                      content: 'Багытыңыздын түрүн алмаштырганга макулсузбу?',
                    );

                    if (confirmed) {
                      final storage = Storage();
                      await storage.setIsLiveStock(false);
                      await router.pushAndPopUntil(
                        const Main(),
                        predicate: (_) => false,
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
