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

import '../../data/model/crop_list_model.dart';
import '../../data/model/crop_req_model.dart';
import '../bloc/crop_bloc.dart';
import '../widgets/crop_list_item.dart';

class CropListView extends StatefulWidget {
  const CropListView({super.key});

  @override
  State<CropListView> createState() => _CropListViewState();
}

class _CropListViewState extends State<CropListView> {
  List<CropListModel> list = [];

  final storage = Storage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: AutoLeadingButton(color: Colors.black),
        title: Text('Өсүмдүктү көрсөтүңүз'),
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
                          child: Text('Өсүмдүктүн тизмеси бош'),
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
                                'Эгер сизде башка дагы породалар бар болсо бул белгини басыңыз',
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
                                title: 'Өсүмдүк кошуу',
                                onPressed: () async {
                                  final resp =
                                      await router.push(const CropCategory());
                                  if (resp is Map) {
                                    final model = CropListModel(
                                      categoryId: resp['categoryId'],
                                      cropId: resp['selectedBreed'],
                                      amount: resp['amount'],
                                      cropName: resp['selectedBreedName'],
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
                              return CropListItem(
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
                                'Эгер сизде башка дагы породалар бар болсо бул белгини басыңыз',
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
                                title: 'Дагы бир өсүмдүк кошуу',
                                onPressed: () async {
                                  final resp =
                                      await router.push(const CropCategory());
                                  if (resp is Map) {
                                    final model = CropListModel(
                                      categoryId: resp['categoryId'],
                                      cropId: resp['selectedBreed'],
                                      cropName: resp['selectedBreedName'],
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
            BlocConsumer<CropBloc, CropState>(
              listener: (context, state) async {
                if (state is CropFetched) {
                  await storage.setIsLiveStock(false);
                  router.replaceAll([const Main()]);
                } else if (state is CropError) {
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
                    isLoading: state is CropLoading,
                    onPressed: () async {
                      if (list.isEmpty) {
                        // showErrorPopup(
                        //   context,
                        //   message: 'Өсүмдүктөр кошулган жок',
                        //   onButtonTap: () {},
                        // );
                        await storage.setIsLiveStock(false);
                        router.replaceAll([const Main()]);
                      } else {
                        List<CropReqModel> reqList = [];
                        for (int i = 0; i < list.length; i++) {
                          reqList.add(CropReqModel(
                            sectionsId: list[i].cropId,
                            directionId: list[i].categoryId,
                            quantity: list[i].amount,
                          ));
                        }
                        context
                            .read<CropBloc>()
                            .add(CropEvent.start(list: reqList));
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
