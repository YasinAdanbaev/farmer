import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../blocs/exp_inc_sum/exp_inc_sum_bloc.dart';
import '../blocs/profitability/profitability_bloc.dart';
import '../blocs/rec_list/rec_list_bloc.dart';
import '../blocs/user_breed/user_breed_bloc.dart';
import '../data/model/exp_inc_sum_model.dart';
import '../widgets/breed_selector.dart';
import '../widgets/info_items.dart';
import '../widgets/recommendation_add_item.dart';

class CropHomeView extends StatefulWidget {
  const CropHomeView({super.key});

  @override
  State<CropHomeView> createState() => _CropHomeViewState();
}

class _CropHomeViewState extends State<CropHomeView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  bool someValueChecked = true;
  bool improveConditionsChecked = false;
  bool newFeedChecked = false;
  bool stelnostFeedChecked = false;
  int _directionId = 3;
  int _userPetId = 1;

  final storage = Storage();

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

  Widget _weatherCard(String label, String icon, int low, int high) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 7),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SvgPicture.asset(
                icon,
                width: 24.w,
                height: 24.w,
              ),
            ),
            const SizedBox(width: 8),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '+$low°',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '+$high°',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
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
          SizedBox(
            height: 300,
            child: Stack(
              children: [
                ClipPath(
                  clipper: TopMountainClipper(),
                  child: SizedBox(
                    height: 296,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Image.asset(
                          'assets/images/crops.jpeg',
                          fit: BoxFit.cover,
                        ),
                        Container(
                          color: Colors.black45,
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 24,
                  right: 24,
                  child: InkWell(
                    onTap: () {
                      router.push(Weather());
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _weatherCard('Бүгүн', AppIcons.rainyFlash, 12, 22),
                        _weatherCard('Эртең', AppIcons.rainyFlash, 12, 22),
                        _weatherCard('14.11', AppIcons.sun, 12, 22),
                        _weatherCard('15.11', AppIcons.sun, 12, 22),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.greenBg.withValues(
                        alpha: 0.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            BlocBuilder<ProfitabilityBloc, ProfitabilityState>(
                              builder: (context, state) {
                                return Text(
                                  'Рентабилдүүлүгү: ${state is ProfitabilityFetched ? state.data : '0'}%',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 80),
                        // BlocBuilder<ExpIncSumDirectionBloc,
                        //     ExpIncSumDirectionState>(
                        //   builder: (context, state) {
                        //     final ExpIncSumModel? model =
                        //         state is ExpIncSumDirectionFetched
                        //             ? state.data
                        //             : null;
                        //     return Row(
                        //       children: [
                        //         Expanded(
                        //           child: Column(
                        //             crossAxisAlignment:
                        //                 CrossAxisAlignment.start,
                        //             children: [
                        //               Text(
                        //                 'Сиздин чыгаша:',
                        //                 style: TextStyle(
                        //                   fontSize: 16,
                        //                   fontWeight: FontWeight.w500,
                        //                   color: Colors.white,
                        //                 ),
                        //               ),
                        //               SizedBox(height: 4),
                        //               SizedBox(
                        //                 width: double.infinity,
                        //                 child: Container(
                        //                   padding: EdgeInsets.symmetric(
                        //                     vertical: 12,
                        //                     horizontal: 16,
                        //                   ),
                        //                   decoration: BoxDecoration(
                        //                       color: AppColors.textPrimary,
                        //                       borderRadius:
                        //                           BorderRadius.circular(12)),
                        //                   child: Text(
                        //                     '${model?.expenses ?? 0} c',
                        //                     style: TextStyle(
                        //                       fontSize: 16,
                        //                       fontWeight: FontWeight.w500,
                        //                       color: Colors.white,
                        //                     ),
                        //                   ),
                        //                 ),
                        //               )
                        //             ],
                        //           ),
                        //         ),
                        //         SizedBox(width: 15),
                        //         Expanded(
                        //           child: Column(
                        //             crossAxisAlignment:
                        //                 CrossAxisAlignment.start,
                        //             children: [
                        //               Text(
                        //                 'Сиздин киреше:',
                        //                 style: TextStyle(
                        //                   fontSize: 16,
                        //                   fontWeight: FontWeight.w500,
                        //                   color: Colors.white,
                        //                 ),
                        //               ),
                        //               SizedBox(height: 4),
                        //               SizedBox(
                        //                 width: double.infinity,
                        //                 child: Container(
                        //                   padding: EdgeInsets.symmetric(
                        //                     vertical: 12,
                        //                     horizontal: 16,
                        //                   ),
                        //                   decoration: BoxDecoration(
                        //                       color: AppColors.textPrimary,
                        //                       borderRadius:
                        //                           BorderRadius.circular(12)),
                        //                   child: Text(
                        //                     '${model?.income ?? 0} c',
                        //                     style: TextStyle(
                        //                       fontSize: 16,
                        //                       fontWeight: FontWeight.w500,
                        //                       color: Colors.white,
                        //                     ),
                        //                   ),
                        //                 ),
                        //               )
                        //             ],
                        //           ),
                        //         )
                        //       ],
                        //     );
                        //   },
                        // ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 3) The tab bar
          SizedBox(
            height: 40,
            child: TabBar(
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
                context
                    .read<ProfitabilityBloc>()
                    .add(ProfitabilityEvent.get(directionId: _directionId));

                context.read<UserBreedBloc>().add(UserBreedEvent.get(
                      directionId: _directionId,
                    ));
              },
            ),
          ),

          // 4) And finally the expanding TabBarView
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // ── FIRST TAB: “Бир жылдык” ───────────────────────
                buildTabBarView(),

                // ── SECOND TAB: “Коп жыл” ───────────────────────
                buildTabBarView(),

                // ── SECOND TAB: “Техникалык” ───────────────────────
                buildTabBarView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTabBarView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'Сиздин өсүмдүкө сунуштар',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    // IconButton(
                    //   onPressed: () {},
                    //   icon: Icon(
                    //     Icons.close,
                    //     color: Colors.black,
                    //   ), //TODO: change icon
                    // )
                  ],
                ),
                Text(
                  'Аткарылган сунуштардын жанына галочка кою керек жана кеткен чыгашаны көрсөтүү керек',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textWrite,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),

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

          // BlocBuilder<UserBreedBloc, UserBreedState>(
          //   builder: (context, state) {
          //     if (state is UserBreedFetched && state.list.isNotEmpty) {
          //       // Expense / Income summary
          //       return ;
          //     } else if (state is UserBreedLoading) {
          //       return const Column(
          //         crossAxisAlignment: CrossAxisAlignment.stretch,
          //         children: [
          //           SizedBox(height: 50),
          //           CupertinoActivityIndicator(),
          //         ],
          //       );
          //     } else {
          //       return const SizedBox.shrink();
          //     }
          //   },
          // ),
          BlocBuilder<ExpIncSumBloc, ExpIncSumState>(
            builder: (context, state) {
              final ExpIncSumModel? model =
                  state is ExpIncSumFetched ? state.data : null;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.bgBlack,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Чыгаша: ${model?.expenses ?? '0'} с',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                      Text(
                        'Киреше: ${model?.income ?? '0'} с',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // Add items
          BlocBuilder<RecListBloc, RecListState>(
            builder: (context, state) {
              if (state is RecListFetched && state.list.isNotEmpty) {
                final recList = state.list;
                return ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, ind) {
                    return Column(
                      children: [
                        SectionHeader(title: recList[ind].name),
                        ...List.generate(
                          recList[ind].recommendations.length,
                          (i) {
                            return RecommendationAddItem(
                              text: recList[ind].recommendations[i].name,
                              recommendationId:
                                  recList[ind].recommendations[i].id,
                              userPetId: _userPetId,
                              isChecked: recList[ind].recommendations[i].did,
                              onChanged: (v) {
                                // setState(() => someValueChecked = v);
                                context.read<ExpIncSumBloc>().add(
                                    ExpIncSumEvent.get(userPetId: _userPetId));
                                context.read<ProfitabilityBloc>().add(
                                    ProfitabilityEvent.get(
                                        directionId: _directionId));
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
              } else if (state is RecListLoading) {
                return const Center(
                  child: CupertinoActivityIndicator(),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

/// A simple mountain‐shaped clipper—tweak the points to match your design exactly.
class TopMountainClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // swapped so slope runs left (deeper) → right (higher)
    final leftBottomY = size.height;
    final rightBottomY = size.height;

    return Path()
      ..moveTo(0, size.height * 0.20)
      ..lineTo(size.width * 0.15, size.height * 0.10)
      ..lineTo(size.width * 0.30, size.height * 0.18)
      ..lineTo(size.width * 0.45, size.height * 0.05)
      ..lineTo(size.width * 0.60, size.height * 0.15)
      ..lineTo(size.width * 0.75, size.height * 0.08)
      ..lineTo(size.width * 0.90, size.height * 0.18)
      ..lineTo(size.width, size.height * 0.12)
      // now drop to the new right‐bottom (higher up)
      ..lineTo(size.width, rightBottomY)
      // then back to the new left‐bottom (closer to the true bottom)
      ..lineTo(0, leftBottomY)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> old) => false;
}
