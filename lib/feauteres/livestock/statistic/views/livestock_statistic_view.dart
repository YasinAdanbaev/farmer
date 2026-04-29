import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/livestock/statistic/blocs/static_add_sum/static_add_sum_bloc.dart';
import 'package:farmer/feauteres/livestock/statistic/blocs/transaction_summary/transaction_summary_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/blocs/user_breed/user_breed_bloc.dart';
import '../../home/widgets/breed_selector.dart';
import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/livestock_count/livestock_count_bloc.dart';
import '../data/model/exp_inc_sum_model.dart';
import '../data/model/transaction_summary_resp_model.dart';
import '../widgets/big_stat_card.dart';
import '../widgets/full_width_button.dart';
import '../widgets/small_info_card.dart';
import 'livestock_add_expense_view.dart';
import 'livestock_add_income_view.dart';

class LiveStockStatisticView extends StatefulWidget {
  const LiveStockStatisticView({super.key});

  @override
  State<LiveStockStatisticView> createState() => _LiveStockStatisticViewState();
}

class _LiveStockStatisticViewState extends State<LiveStockStatisticView> {
  // 2) Which breed is selected?
  // final _breeds = [
  //   'Местный',
  //   'Швед',
  //   'Голланд',
  //   'Айршир',
  //   'Джерсейская',
  //   'Симментальская'
  // ];
  int _sectionId = 1;
  int _directionId = 1;
  int _userPetId = 1;
  DateTime startDate = DateTime(2025);
  DateTime endDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final double tabHeight = 80;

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
                'Статистика',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              // IconButton(
              //   icon: const Icon(Icons.calendar_today_outlined,
              //       color: Colors.black87),
              //   onPressed: () {
              //     // TODO: date picker
              //   },
              // ),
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
                    child: BlocBuilder<LiveStockCountBloc, LiveStockCountState>(
                      builder: (context, state) {
                        return TabBar(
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
                                  Text(
                                    '35 уй',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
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
                                  Text(
                                    '35 уй',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          onTap: (value) {
                            _directionId = value + 1;
                            context
                                .read<UserBreedBloc>()
                                .add(UserBreedEvent.get(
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
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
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

              const SizedBox(height: 24),

              // ─── Big summary cards ─────────────────────────
              BlocBuilder<ExpIncSumBloc, ExpIncSumState>(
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
              ),

              const SizedBox(height: 24),

              // ─── Action buttons ────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    FullWidthButton(
                      text: 'Жаңы киреше кошуу',
                      onTap: () async {
                        final staticAddSumBloc =
                            context.read<StaticAddSumBloc>();

                        final result = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => BlocProvider.value(
                              value: staticAddSumBloc,
                              child: LivestockAddIncomeView(
                                userPetId: _userPetId,
                                selectedDirectionId: _directionId,
                              ),
                            ),
                          ),
                        );

                        if (result == true && context.mounted) {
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
                    ),
                    const SizedBox(height: 12),
                    FullWidthButton(
                      text: 'Кошумча чыгаша кошуу',
                      onTap: () async {
                        final staticAddSumBloc =
                            context.read<StaticAddSumBloc>();

                        final result = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => BlocProvider.value(
                              value: staticAddSumBloc,
                              child: LivestockAddExpenseView(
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
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ─── Grid of small info cards ──────────────────
              BlocBuilder<TransactionSummaryBloc, TransactionSummaryState>(
                builder: (context, state) {
                  final List<TransactionSummaryRespModel>? list =
                      state is TransactionSummaryFetched ? state.data : null;
                  return Wrap(
                    spacing: 21,
                    runSpacing: 24,
                    children: List.generate(list?.length ?? 0, (index) {
                      final model = list![index];
                      return SizedBox(
                        width:
                            (MediaQuery.of(context).size.width - 16 * 2 - 21) /
                                2,
                        child: SmallInfoCard(
                          title: model.description,
                          subtitle: model.quantity.toString(),
                          footerLabel:
                              model.profit == 'EXPENSES' ? 'Чыгаша' : 'Киреше',
                          footerAmount: model.price.toString(),
                        ),
                      );
                    }),
                  );
                },
              ),
              const SizedBox(height: 150),
            ],
          ),
        ),
      ),
    );
  }
}
