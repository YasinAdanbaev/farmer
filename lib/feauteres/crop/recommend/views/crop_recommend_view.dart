import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/rec_list/rec_list_bloc.dart';
import '../blocs/user_breed/user_breed_bloc.dart';
import '../widgets/breed_selector.dart';
import '../widgets/recommendation_item.dart';

class CropRecommendView extends StatefulWidget {
  const CropRecommendView({super.key});

  @override
  State<CropRecommendView> createState() => _CropRecommendViewState();
}

class _CropRecommendViewState extends State<CropRecommendView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedDirection = 1;
  int _selectedBreed = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _selectedDirection = 3;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Сунуштар',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          bottom: TabBar(
            controller: _tabController,
            labelColor: AppColors.mainGreen,
            unselectedLabelColor: Colors.black,
            indicatorColor: AppColors.mainGreen,
            // indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.tab,
            labelStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.mainGreen,
            ),
            tabs: const [
              Tab(text: 'Бир жылдык'),
              Tab(text: 'Көп жылдык'),
              Tab(text: 'Техникалык'),
            ],

            onTap: (value) {
              _selectedDirection = value + 3;
              context.read<UserBreedBloc>().add(UserBreedEvent.get(
                    directionId: value + 3,
                  ));
            },
          ),
        ),
        body: Column(
          children: [
            const SizedBox(height: 12),
            // ─── Breed selector ───────────────────────────
            BreedSelector(
              onSelected: (i, name, sectionId) {
                _selectedBreed = sectionId;
                context.read<RecListBloc>().add(RecListEvent.get(
                      directionId: _selectedDirection,
                      sectionId: _selectedBreed,
                    ));
              },
              onEmpty: () {
                context.read<RecListBloc>().add(RecListEvent.get(
                      directionId: _selectedDirection,
                      sectionId: -1,
                    ));
              },
            ),
            const SizedBox(height: 16),

            // Expanded TabBarView
            Expanded(
              child: BlocBuilder<RecListBloc, RecListState>(
                builder: (context, state) {
                  if (state is RecListFetched && state.list.isNotEmpty) {
                    return ListView.separated(
                      itemBuilder: (context, ind) {
                        return RecommendationItem(
                          recommendation: state.list[ind],
                        );
                      },
                      separatorBuilder: (context, ind) {
                        return const SizedBox(height: 10);
                      },
                      itemCount: state.list.length,
                    );
                  } else if (state is RecListLoading) {
                    return const Center(
                      child: CupertinoActivityIndicator(),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
