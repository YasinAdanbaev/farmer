import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/crop/statistic/blocs/recommendation_item/recommendation_item_bloc.dart';
import 'package:farmer/feauteres/crop/statistic/views/crop_add_expense_view.dart';
import 'package:farmer/feauteres/crop/statistic/views/crop_add_income_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/transaction_summary/transaction_summary_bloc.dart';
import '../blocs/user_breed/user_breed_bloc.dart';
import '../data/model/exp_inc_sum_model.dart';
import '../data/model/transaction_summary_resp_model.dart';
import '../widgets/big_stat_card.dart';
import '../widgets/breed_selector.dart';
import '../widgets/small_info_card.dart';

class CropStatisticView extends StatefulWidget {
  const CropStatisticView({super.key});

  @override
  State<CropStatisticView> createState() => _CropStatisticViewState();
}

class _CropStatisticViewState extends State<CropStatisticView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  int _directionId = 3;
  int _userPetId = 1;
  int _sectionId = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Статистика',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            // IconButton(
            //   icon: const Icon(
            //     Icons.calendar_today_outlined,
            //     color: AppColors.greenBg,
            //   ),
            //   onPressed: () {
            //     // TODO: date picker
            //   },
            // ),
          ],
        ),

        //The tab bar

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
            _directionId = value + 3;
            context.read<UserBreedBloc>().add(UserBreedEvent.get(
                  directionId: _directionId,
                ));
            context.read<TransactionSummaryBloc>().add(
                  TransactionSummaryEvent.get(
                    directionId: _directionId,
                    sectionId: _sectionId,
                    startDate: DateTime(2024),
                    endDate: DateTime.now(),
                  ),
                );
          },
        ),
      ),

      // And finally the expanding TabBarView

      body: TabBarView(
        controller: _tabController,
        children: [
          buildDirectionView(),
          buildDirectionView(),
          buildDirectionView(),
        ],
      ),
    );
  }

  Widget buildDirectionView() {
    return SingleChildScrollView(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Text(
            'Өсүмдүк',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.mainGreen,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // ─── Breed selector ───────────────────────────
        BreedSelector(
          onSelected: (userPetId, name, sectionId) {
            context
                .read<ExpIncSumBloc>()
                .add(ExpIncSumEvent.get(userPetId: userPetId));
            _userPetId = userPetId;
            _sectionId = sectionId;
            context.read<TransactionSummaryBloc>().add(
                  TransactionSummaryEvent.get(
                    directionId: _directionId,
                    sectionId: sectionId,
                    startDate: DateTime(2024),
                    endDate: DateTime.now(),
                  ),
                );
          },
        ),
        const SizedBox(height: 16),

        // _____
        // Padding(
        //   padding: const EdgeInsets.symmetric(horizontal: 16),
        //   child: Row(
        //     children: [
        //       Container(
        //         padding: EdgeInsets.symmetric(vertical: 5, horizontal: 16),
        //         decoration: BoxDecoration(
        //           color: AppColors.bgBlack,
        //           borderRadius: BorderRadius.circular(8),
        //         ),
        //         child: Text(
        //           'Буудай',
        //           style: TextStyle(
        //             fontSize: 16,
        //             fontWeight: FontWeight.w700,
        //           ),
        //         ),
        //       ),
        //       Spacer(),
        //       Text(
        //         '100 гектар',
        //         style: TextStyle(
        //           fontSize: 16,
        //           fontWeight: FontWeight.w700,
        //         ),
        //       ),
        //     ],
        //   ),
        // ),

        // const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Text(
            'Өсүмдүктүн чыгаша кирешеси',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.mainGreen,
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ─── Big summary cards ─────────────────────────
        BlocBuilder<UserBreedBloc, UserBreedState>(
          builder: (context, state) {
            if (state is UserBreedFetched && state.list.isNotEmpty) {
              // Expense / Income summary
              return BlocBuilder<ExpIncSumBloc, ExpIncSumState>(
                builder: (context, state) {
                  final ExpIncSumModel? model =
                      state is ExpIncSumFetched ? state.data : null;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: BigStatCard(
                            label: 'Киреше',
                            subtitle: 'Сумма',
                            amount: '${model?.income ?? '0'} с',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: BigStatCard(
                            label: 'Чыгаша',
                            subtitle: 'Сумма',
                            amount: '${model?.expenses ?? '0'} с',
                          ),
                        ),
                      ],
                    ),
                  );
                },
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

        const SizedBox(height: 8),

        // ─── Action buttons ────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () async {
                    final recommendationBloc =
                        context.read<RecommendationItemBloc>();

                    final result = await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => BlocProvider.value(
                          value: recommendationBloc,
                          child: CropAddIncomeView(
                            userPetId: _userPetId,
                            selectedDirectionId: _directionId,
                          ),
                        ),
                      ),
                    );

                    if (result == true) {
                      context.read<ExpIncSumBloc>().add(
                            ExpIncSumEvent.get(userPetId: _userPetId),
                          );
                      context.read<TransactionSummaryBloc>().add(
                            TransactionSummaryEvent.get(
                              directionId: _directionId,
                              sectionId: _sectionId,
                              startDate: DateTime(2024),
                              endDate: DateTime.now(),
                            ),
                          );
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.textPrimary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Киреше кошуу',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: InkWell(
                  onTap: () async {
                    //TODO implement like auto route
                    final recommendationBloc =
                        context.read<RecommendationItemBloc>();

                    final result = await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => BlocProvider.value(
                          value: recommendationBloc,
                          child: CropAddExpenseView(
                            userPetId: _userPetId,
                          ),
                        ),
                      ),
                    );

                    if (result == true) {
                      context.read<ExpIncSumBloc>().add(
                            ExpIncSumEvent.get(userPetId: _userPetId),
                          );
                      context.read<TransactionSummaryBloc>().add(
                            TransactionSummaryEvent.get(
                              directionId: _directionId,
                              sectionId: _sectionId,
                              startDate: DateTime(2024),
                              endDate: DateTime.now(),
                            ),
                          );
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.textPrimary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Чыгаша кошуу',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Кошумча чыгым болсо сунуштан сырткары ушул жерден кошуңуз, жана өсумдук сатканда сумманы  да кошуңуз',
            style: TextStyle(
              color: AppColors.textWrite,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),

        const SizedBox(height: 24),

        // ─── Grid of small info cards ──────────────────
        BlocBuilder<TransactionSummaryBloc, TransactionSummaryState>(
          builder: (context, state) {
            final List<TransactionSummaryRespModel>? list =
                state is TransactionSummaryFetched ? state.data : null;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 21,
                runSpacing: 24,
                children: List.generate(list?.length ?? 0, (index) {
                  final model = list![index];
                  return SizedBox(
                    width:
                        (MediaQuery.of(context).size.width - 16 * 2 - 21) / 2,
                    child: SmallInfoCard(
                      title: model.description,
                      subtitle: model.quantity.toString(),
                      footerLabel:
                          model.profit == 'EXPENSES' ? 'Чыгаша' : 'Киреше',
                      footerAmount: model.price.toString(),
                    ),
                  );
                }),
              ),
            );
          },
        ),
        const SizedBox(height: 150),
      ]),
    );
  }
}
