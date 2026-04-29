import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../data/model/recommendation_group_model.dart';

class RecommendationItem extends StatefulWidget {
  const RecommendationItem({
    super.key,
    required this.recommendation,
  });

  final RecommendationGroupModel recommendation;

  @override
  State<RecommendationItem> createState() => _RecommendationItemState();
}

class _RecommendationItemState extends State<RecommendationItem> {
  Widget _buildRecommendationCard(String title, String subtitle) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgBlack,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  late RecommendationGroupModel recommendation;

  @override
  void initState() {
    recommendation = widget.recommendation;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: Text(
          recommendation.name,
          style: TextStyle(
            color: AppColors.mainGreen,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Column(
              children: List.generate(
                recommendation.recommendations.length,
                (ind) {
                  return _buildRecommendationCard(
                    recommendation.recommendations[ind].name,
                    recommendation.recommendations[ind].description,
                  );
                },
              ),
              // [
              //   _buildRecommendationCard(
              //     'Внесение минеральных удобрений',
              //     'Аммофос – 200кг',
              //   ),
              //   _buildRecommendationCard(
              //     'Раннее весеннее боронование люцерны',
              //     'Боронование в 2 следа',
              //   ),
              //   _buildRecommendationCard(
              //     'Обработка гербицидами против сорняков',
              //     'Пивот (фабиан, зелек)',
              //   ),
              // ],
            ),
          ),
        ],
      ),
    );
  }
}
