import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/model/live_stock_list_model.dart';
import '../../data/model/live_stock_req_model.dart';
import '../bloc/live_stock_bloc.dart';
import '../widgets/live_stock_list_item.dart';

class LiveStockListView extends StatefulWidget {
  const LiveStockListView({super.key});

  @override
  State<LiveStockListView> createState() => _LiveStockListViewState();
}

class _LiveStockListViewState extends State<LiveStockListView> {
  List<LiveStockListModel> list = [];

  final storage = Storage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: AutoLeadingButton(color: Colors.black),
        title: Text('Малдын санын көрсөтүңүз'),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Expanded(
              child: list.isEmpty
                  ? Column(
                      children: [
                        const Spacer(),
                        Center(
                          child: Text('Малдардын тизмеси бош'),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Color(0xFFF0F0F3),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Эгер сизде башка дагы породалар бар болсо бул кнопканы басыңыз',
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              CustomButton(
                                textColor: AppColors.mainGreen,
                                color: Colors.white,
                                title: 'Порода кошуу',
                                onPressed: () async {
                                  final resp = await router
                                      .push(const LiveStockCategory());
                                  if (resp is Map) {
                                    final model = LiveStockListModel(
                                      categoryId: resp['categoryId'],
                                      liveStockId: resp['selectedBreed'],
                                      ageId: resp['selectedAge'],
                                      amount: resp['amount'],
                                      liveStockName: resp['selectedBreedName'],
                                    );
                                    setState(() {
                                      list.add(model);
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        )
                      ],
                    )
                  : Column(
                      children: [
                        Expanded(
                          child: ListView.separated(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            itemBuilder: (context, ind) {
                              return LiveStockListItem(
                                data: list[ind],
                                index: ind,
                                onDelete: () {
                                  setState(() {
                                    list.removeAt(ind);
                                  });
                                },
                              );
                            },
                            separatorBuilder: (context, ind) {
                              return 10.verticalSpace;
                            },
                            itemCount: list.length,
                          ),
                        ),

                        Divider(height: 1),
                        10.verticalSpace,
                        // Extra‑breed info box
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Color(0xFFF0F0F3),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Эгер сизде башка дагы породалар бар болсо бул кнопканы басыңыз',
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              CustomButton(
                                textColor: AppColors.mainGreen,
                                color: Colors.white,
                                title: 'Дагы бир порода кошуу',
                                onPressed: () async {
                                  final resp = await router
                                      .push(const LiveStockCategory());
                                  if (resp is Map) {
                                    final model = LiveStockListModel(
                                      categoryId: resp['categoryId'],
                                      liveStockId: resp['selectedBreed'],
                                      liveStockName: resp['selectedBreedName'],
                                      ageId: resp['selectedAge'],
                                      amount: resp['amount'],
                                    );
                                    setState(() {
                                      list.add(model);
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
            20.verticalSpace,
            BlocConsumer<LiveStockBloc, LiveStockState>(
              listener: (context, state) async {
                if (state is LiveStockFetched) {
                  await storage.setIsLiveStock(true);
                  router.replaceAll([const Main()]);
                } else if (state is LiveStockError) {
                  showErrorPopup(
                    context,
                    message: state.message,
                    onButtonTap: () {},
                  );
                }
              },
              builder: (context, state) {
                return SizedBox(
                  height: 50,
                  child: CustomButton(
                    title: 'Сактоо',
                    verticalPadding: 2,
                    loadingColor: Colors.white,
                    isLoading: state is LiveStockLoading,
                    onPressed: () async {
                      if (list.isEmpty) {
                        // showErrorPopup(
                        //   context,
                        //   message: 'Малдар кошулган жок',
                        //   onButtonTap: () {},
                        // );
                        await storage.setIsLiveStock(true);
                        router.replaceAll([const Main()]);
                      } else {
                        List<LiveStockReqModel> reqList = [];
                        for (int i = 0; i < list.length; i++) {
                          reqList.add(LiveStockReqModel(
                            sectionsId: list[i].liveStockId,
                            directionId: list[i].categoryId,
                            quantity: list[i].amount,
                            month: list[i].ageId,
                          ));
                        }
                        context
                            .read<LiveStockBloc>()
                            .add(LiveStockEvent.start(list: reqList));
                      }
                    },
                  ),
                );
              },
            ),
            50.verticalSpace,
          ],
        ),
      ),
    );
  }
}
