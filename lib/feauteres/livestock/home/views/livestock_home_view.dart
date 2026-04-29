import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/profitability/profitability_bloc.dart';
import '../blocs/rec_list/rec_list_bloc.dart';
import '../blocs/user_breed/user_breed_bloc.dart';
import '../widgets/breed_selector.dart';
import '../widgets/exp_inc_summary.dart';
import '../widgets/info_items.dart';
import '../widgets/mountain_item.dart';
import '../widgets/profitability_item.dart';
import '../widgets/recommendation_add_item.dart';
import '../widgets/weather_item.dart';

class LiveStockHomeView extends StatefulWidget {
  const LiveStockHomeView({super.key});
  @override
  State<LiveStockHomeView> createState() => _LiveStockHomeViewState();
}

class _LiveStockHomeViewState extends State<LiveStockHomeView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  bool someValueChecked = true;
  bool improveConditionsChecked = false;
  bool newFeedChecked = false;
  bool stelnostFeedChecked = false;
  int _directionId = 1;
  int _userPetId = 1;

  final storage = Storage();

  @override
  void initState() {
    super.initState();
    debugPrint(storage.accessToken);
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = (MediaQuery.sizeOf(context).width - 30);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/icons/png/login.png', height: 40),
            Row(
              children: [
                Image.asset('assets/icons/png/eu_flag.png', height: 32),
                const SizedBox(width: 8),
                Image.asset('assets/icons/png/enactus_logo.png', height: 32),
              ],
            ),
          ],
        ),
      ),

      // We use a Column so we can pin the header + TabBar, and let the body expand.
      body: Column(
        children: [
          // 1) Your clipped header
          Stack(
            children: [
              MountainItem(),
              Positioned(
                top: 50,
                left: 24,
                right: 24,
                child: WeatherItem(),
              ),
              Positioned(
                bottom: 5,
                left: 15,
                child: ProfitabilityItem(width: width),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // 3) The tab bar
          TabBar(
            controller: _tabController,
            labelStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            unselectedLabelStyle:
                TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            labelColor: AppColors.mainGreen,
            unselectedLabelColor: Colors.black,
            indicatorColor: AppColors.mainGreen,
            // indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: const [
              Tab(text: 'Сүт'),
              Tab(text: 'Эт'),
            ],
            onTap: (value) {
              if (_directionId != value + 1) {
                _directionId = value + 1;
                context
                    .read<ProfitabilityBloc>()
                    .add(ProfitabilityEvent.get(directionId: _directionId));

                context.read<UserBreedBloc>().add(UserBreedEvent.get(
                      directionId: _directionId,
                    ));
              }
            },
          ),

          // 4) And finally the expanding TabBarView
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                children: [
                  // breed selector
                  BreedSelector(
                    onSelected: (userPetId, name, sectionId) {
                      context
                          .read<ExpIncSumBloc>()
                          .add(ExpIncSumEvent.get(userPetId: userPetId));
                      _userPetId = userPetId;
                      context.read<RecListBloc>().add(RecListEvent.get(
                            directionId: _directionId,
                            sectionId: sectionId,
                          ));
                    },
                  ),
                  const SizedBox(height: 24),

                  // “Жаңы порода кошуу” button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: CustomButton(
                      title: 'Жаңы порода кошуу',
                      onPressed: () async {
                        router.push(LiveStockList());
                      },
                    ),
                  ),

                  BlocBuilder<UserBreedBloc, UserBreedState>(
                    builder: (context, state) {
                      if (state is UserBreedFetched && state.list.isNotEmpty) {
                        return Column(
                          children: [
                            const SizedBox(height: 16),
                            // Expense / Income summary
                            ExpIncSummary(),

                            const SizedBox(height: 16),

                            // Add items
                            BlocBuilder<RecListBloc, RecListState>(
                              builder: (context, state) {
                                if (state is RecListFetched &&
                                    state.list.isNotEmpty) {
                                  final recList = state.list;
                                  return ListView.separated(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder: (context, ind) {
                                      return Column(
                                        children: [
                                          SectionHeader(
                                              title: recList[ind].name),
                                          ...List.generate(
                                            recList[ind].recommendations.length,
                                            (i) {
                                              return RecommendationAddItem(
                                                text: recList[ind]
                                                    .recommendations[i]
                                                    .name,
                                                recommendationId: recList[ind]
                                                    .recommendations[i]
                                                    .id,
                                                name: recList[ind]
                                                    .recommendations[i]
                                                    .name,
                                                userPetId: _userPetId,
                                                isChecked: recList[ind]
                                                    .recommendations[i]
                                                    .did,
                                                onChanged: (v) {
                                                  setState(() =>
                                                      someValueChecked = v);
                                                },
                                              );
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                    separatorBuilder: (context, ind) {
                                      return const SizedBox(height: 15);
                                    },
                                    itemCount: state.list.length,
                                  );
                                  // Column(
                                  //   children: [
                                  //     SectionHeader(title: 'До стельности'),
                                  //     RecommendationAddItem(
                                  //       text: 'Новый корм',
                                  //       // checked: someValueChecked,
                                  //       onChanged: (v) {
                                  //         setState(() => someValueChecked = v);
                                  //       },
                                  //     ),
                                  //     RecommendationAddItem(
                                  //       text: 'Улучшить условия',
                                  //       // checked: improveConditionsChecked,
                                  //       onChanged: (v) => setState(
                                  //           () => improveConditionsChecked = v),
                                  //     ),
                                  //     RecommendationAddItem(
                                  //       text: 'Новый корм',
                                  //       // checked: newFeedChecked,
                                  //       onChanged: (v) =>
                                  //           setState(() => newFeedChecked = v),
                                  //     ),
                                  //     SectionHeader(title: 'Стельность'),
                                  //     RecommendationAddItem(
                                  //       text: 'Новый корм',
                                  //       // checked: stelnostFeedChecked,
                                  //       onChanged: (v) => setState(
                                  //           () => stelnostFeedChecked = v),
                                  //     ),
                                  //     const SizedBox(height: 32),
                                  //   ],
                                  // );
                                } else if (state is RecListLoading) {
                                  return const Center(
                                    child: CupertinoActivityIndicator(),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ],
                        );
                      } else if (state is UserBreedLoading) {
                        return const Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(height: 50),
                            CupertinoActivityIndicator(),
                          ],
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
