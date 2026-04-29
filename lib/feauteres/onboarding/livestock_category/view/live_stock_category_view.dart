import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class LiveStockCategoryView extends StatelessWidget {
  const LiveStockCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Багытыңызды тандаңыз'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 24,
        ),
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            DirectionCard(
              imageAsset: 'assets/images/milk.jpeg',
              title: 'Сүт багыты',
              description:
                  'Эгер сиз мал багуу жана сүт сату у менен алектенсеңиз сүт багытын тандаңыз',
              onTap: () async {
                final resp = await router.push(LiveStockAdd(
                  directionId: 1,
                ));
                if (resp is Map) {
                  router.maybePop({
                    'selectedBreed': resp['selectedBreed'],
                    'selectedAge': resp['selectedAge'],
                    'amount': resp['amount'],
                    'categoryId': 1,
                    'selectedBreedName': resp['selectedBreedName']
                  });
                }
              },
            ),
            const SizedBox(height: 24),
            DirectionCard(
              imageAsset: 'assets/images/meat.jpeg',
              title: 'Эт багыты',
              description:
                  'Эгер сиз мал багуу жана эт сату у менен алектенсеңиз эт багытын тандаңыз',
              onTap: () async {
                final resp = await router.push(LiveStockAdd(
                  directionId: 2,
                ));
                if (resp is Map) {
                  router.maybePop({
                    'selectedBreed': resp['selectedBreed'],
                    'selectedAge': resp['selectedAge'],
                    'amount': resp['amount'],
                    'categoryId': 2,
                    'selectedBreedName': resp['selectedBreedName']
                  });
                }
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      title: 'Сүт багыты',
                      onPressed: () async {
                        final resp = await router.push(LiveStockAdd(
                          directionId: 1,
                        ));
                        if (resp is Map) {
                          router.maybePop({
                            'selectedBreed': resp['selectedBreed'],
                            'selectedAge': resp['selectedAge'],
                            'amount': resp['amount'],
                            'categoryId': 1,
                            'selectedBreedName': resp['selectedBreedName']
                          });
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      title: 'Эт багыты',
                      onPressed: () async {
                        final resp = await router.push(LiveStockAdd(
                          directionId: 2,
                        ));
                        if (resp is Map) {
                          router.maybePop({
                            'selectedBreed': resp['selectedBreed'],
                            'selectedAge': resp['selectedAge'],
                            'amount': resp['amount'],
                            'categoryId': 2,
                            'selectedBreedName': resp['selectedBreedName']
                          });
                        }
                      },
                    ),
                  ),
                ],
              ),
              // const SizedBox(height: 16),
              // CustomButton(
              //   title: 'Экое тең',
              //   onPressed: () async {
              //     final resp = await router.push(LiveStockAdd());
              //     if (resp is Map) {
              //       router.maybePop({
              //         'selectedBreed': resp['selectedBreed'],
              //         'selectedAge': resp['selectedAge'],
              //         'amount': resp['amount'],
              //         'categoryId': null,
              //       });
              //     }
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class DirectionCard extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String description;
  final VoidCallback onTap;

  const DirectionCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // image
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                imageAsset,
                height: 160,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            // title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                description,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
