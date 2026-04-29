import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/livestock/profile/views/livestock_category_change_view.dart';
import 'package:farmer/feauteres/livestock/profile/views/livestock_communicate_view.dart';
import 'package:farmer/feauteres/livestock/profile/views/livestock_profile_data_view.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../blocs/profile_livestock/profile_livestock_bloc.dart';
import '../widgets/hold_container.dart';
import '../widgets/profile_item.dart';

class LiveStockProfileView extends StatefulWidget {
  const LiveStockProfileView({super.key});

  @override
  State<LiveStockProfileView> createState() => _LiveStockProfileViewState();
}

class _LiveStockProfileViewState extends State<LiveStockProfileView> {
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: AppColors.bgBlack,
        insetPadding: const EdgeInsets.symmetric(horizontal: 40),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              const Text(
                'Аккаунтан чыгуу',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // Buttons row
              Row(
                children: [
                  // “Чыгуу” — black
                  Expanded(
                    child: CustomButton(
                      title: 'Чыгуу',
                      color: Colors.black,
                      onPressed: () async {
                        final storage = Storage();
                        await storage.clear();
                        router.replaceAll([const Login()]);
                      },
                    ),
                  ),

                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      title: 'Артка',
                      onPressed: () {
                        Navigator.of(context).pop(); // close dialog
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // your project’s background color
    const bgColor = Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          'Профиль',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: SvgPicture.asset(AppIcons.profileExit),
            onPressed: () {
              _showLogoutDialog(context);
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: BlocBuilder<ProfileLiveStockBloc, ProfileLiveStockState>(
        builder: (context, state) {
          if (state is ProfileLiveStockFetched) {
            final data = state.data;
            return Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 16,
              ),
              child: Column(
                children: [
                  // ─── User header card ───────────────────────────
                  InkWell(
                    child: HoldContainer(
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.black87,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            data.username,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.greenBg,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ─── Menu card ───────────────────────────────────
                  HoldContainer(
                    child: Column(
                      children: [
                        // Profile info
                        ProfileItem(
                          title: 'Профилдин маалыматы',
                          icon: AppIcons.profileInfo,
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => LiveStockProfileDataView(
                                userName: data.username,
                              ),
                            ));
                          },
                        ),
                        ProfileItem(
                          title: 'Багытыңыздын түрүн өзгөртуу',
                          icon: AppIcons.profileType,
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  LiveStockCategoryChangeView(),
                            ));
                          },
                        ),
                        ProfileItem(
                          title: 'Жаңы породаны кошуу',
                          icon: AppIcons.profileAdd,
                          onTap: () {
                            router.push(LiveStockList());
                          },
                        ),
                        ProfileItem(
                          title: 'Байланышуу',
                          icon: AppIcons.profileChat,
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => LiveStockCommunicateView(),
                            ));
                          },
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // ─── Footer logos ───────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Image.asset('assets/icons/png/eu_flag.png', height: 32),
                        const Spacer(),
                        Image.asset('assets/icons/png/enactus_logo.png',
                            height: 32),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ─── Footer text ────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '«Жаштар санариптештирүү, лидерлик жана жашыл көндүмдөр үчүн» долбоорунун алкагында, '
                      'Европа Биримдигинин каржылык колдоосу менен Энактус Кыргызстан тарабынан ишке ашырылды.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black87.withOpacity(0.7),
                        height: 1.4,
                      ),
                    ),
                  ),

                  const SizedBox(height: 130),
                ],
              ),
            );
          } else if (state is ProfileLiveStockError) {
            return Center(
              child: Text(state.message),
            );
          } else if (state is ProfileLiveStockLoading) {
            return const Center(
              child: CupertinoActivityIndicator(),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
