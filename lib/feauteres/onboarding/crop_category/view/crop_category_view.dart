import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class CropCategoryView extends StatelessWidget {
  const CropCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    // Helper for each section
    Widget buildSection({
      required String title,
      required String subtitle,
      required String buttonText,
      required VoidCallback onTap,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          // Subtitle
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textWrite,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          // Button
          SizedBox(
            height: 45,
            child: CustomButton(
              title: buttonText,
              verticalPadding: 5,
              onPressed: onTap,
            ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Өсүмдүктүн түрүн тандаңыз'),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        physics: const ClampingScrollPhysics(),
        children: [
          const SizedBox(height: 16),

          // Info banner
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Сиз өсумдүктүн түрүн тандаңыз',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 24),

          // Sections
          buildSection(
            title: 'Бир жылдык өсүмдүктөр',
            subtitle: 'Булaр буудай, арпа, сулу',
            buttonText: 'Бир жылдык',
            onTap: () async {
              final resp = await router.push(CropAdd(directionId: 3));
              if (resp is Map) {
                router.maybePop({
                  'selectedBreed': resp['selectedBreed'],
                  'amount': resp['amount'],
                  'categoryId': 3,
                  'selectedBreedName': resp['selectedBreedName'],
                });
              }
            },
          ),
          const SizedBox(height: 36),
          buildSection(
            title: 'Көп жылдык өсүмдүктөр',
            subtitle: 'Булaр алма, алча, алмурут, өрүк',
            buttonText: 'Көп жылдык',
            onTap: () async {
              final resp = await router.push(CropAdd(directionId: 4));
              if (resp is Map) {
                router.maybePop({
                  'selectedBreed': resp['selectedBreed'],
                  'amount': resp['amount'],
                  'categoryId': 4,
                  'selectedBreedName': resp['selectedBreedName'],
                });
              }
            },
          ),
          const SizedBox(height: 36),
          buildSection(
            title: 'Техникалык өсүмдүктөр',
            subtitle: 'Булaр кант кызылчасы, тамеки, жүгөрү, пахта',
            buttonText: 'Техникалык өсүмдүктөр',
            onTap: () async {
              final resp = await router.push(CropAdd(directionId: 5));
              if (resp is Map) {
                router.maybePop({
                  'selectedBreed': resp['selectedBreed'],
                  'amount': resp['amount'],
                  'categoryId': 5,
                  'selectedBreedName': resp['selectedBreedName'],
                });
              }
            },
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
