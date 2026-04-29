import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/blocs/user_breed/user_breed_bloc.dart';
import '../../home/widgets/breed_selector.dart';
import '../blocs/rec_list/rec_list_bloc.dart';
import '../widgets/recommendation_item.dart';

class LiveStockRecommendView extends StatefulWidget {
  const LiveStockRecommendView({super.key});

  @override
  State<LiveStockRecommendView> createState() => _LiveStockRecommendViewState();
}

class _LiveStockRecommendViewState extends State<LiveStockRecommendView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedBreed = -1;
  int _selectedDirection = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double tabHeight = 56;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Рекомендации',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(tabHeight + 10),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 0,
                  ),
                  child: Container(
                    height: tabHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      // light grey background behind both tabs
                      color: AppColors.bgBlack,
                    ),
                    padding: EdgeInsets.zero,
                    child: TabBar(
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorWeight: 0,
                      dividerHeight: 0,
                      indicator: BoxDecoration(
                        color: AppColors.greenBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      dividerColor: Colors.transparent,
                      indicatorColor: Colors.transparent,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.black87,
                      padding: EdgeInsets.zero,
                      labelPadding: EdgeInsets.zero,
                      onTap: (value) {
                        _selectedDirection = value + 1;
                        context.read<UserBreedBloc>().add(UserBreedEvent.get(
                              directionId: value + 1,
                            ));
                      },
                      tabs: [
                        Tab(
                          iconMargin: EdgeInsets.zero,
                          height: tabHeight,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Сүт',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Tab(
                          iconMargin: EdgeInsets.zero,
                          height: tabHeight,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Эт',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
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
                            recommendation: state.list[ind]);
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
