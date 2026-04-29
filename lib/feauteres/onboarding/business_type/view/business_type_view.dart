import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BusinessTypeView extends StatefulWidget {
  const BusinessTypeView({super.key});

  @override
  State<BusinessTypeView> createState() => _BusinessTypeViewState();
}

class _BusinessTypeViewState extends State<BusinessTypeView> {
  final storage = Storage();

  @override
  void initState() {
    debugPrint(storage.accessToken);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: AutoLeadingButton(color: Colors.black),
        title: Text(
          'Багытыңызды тандаңыз',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),

            // Мал чарбасы option
            _OptionCard(
              title: 'Мал чарбасы',
              imageAsset: 'assets/images/livestock.jpeg',
              onTap: () {
                router.push(const LiveStockList());
              },
            ),
            const SizedBox(height: 24),

            // Өсүмдүк өстүрүү option
            _OptionCard(
              title: 'Өсүмдүк өстүрүү',
              imageAsset: 'assets/images/crops.jpeg',
              onTap: () {
                router.push(const CropList());
              },
            ),

            const Spacer(),

            // Buttons
            CustomButton(
              title: 'Мал чарбасы',
              onPressed: () async {
                router.push(const LiveStockList());
              },
            ),
            24.verticalSpace,
            CustomButton(
              title: 'Өсүмдүк өстүрүү',
              onPressed: () async {
                router.push(const CropList());
              },
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final String title;
  final String imageAsset;
  final VoidCallback onTap;

  const _OptionCard({
    required this.title,
    required this.imageAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.green, width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                imageAsset,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
