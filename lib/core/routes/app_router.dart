import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

@AutoRouterConfig(replaceInRouteName: 'Page, Screen', deferredLoading: true)
class AppRouter extends RootStackRouter {
  final _barrierColor = const Color(0x73000000);

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
        AdaptiveRoute(page: Welcome.page, path: '/welcome'),
        AdaptiveRoute(page: Splash.page, path: '/splash', initial: true),
        AdaptiveRoute(page: Login.page, path: '/login'),
        AdaptiveRoute(page: Otp.page, path: '/otp'),
        AdaptiveRoute(page: OtpVerification.page, path: '/otpVerification'),
        AdaptiveRoute(
            page: LoginTechnicalError.page, path: '/loginTechnicalError'),
        AdaptiveRoute(page: Completed.page, path: '/completed'),
        // AdaptiveRoute(page: PdfViewer.page, path: '/pdf-viewer'),
        AdaptiveRoute(page: Register.page, path: '/register'),
        AdaptiveRoute(
            page: MaintenanceWarnDialog.page, path: "/maintenance-warn"),
        AdaptiveRoute(
            page: CustomNotification.page, path: "/custom-notification"),
        AdaptiveRoute(page: Faq.page, path: "/faq"),
        AdaptiveRoute(page: BusinessType.page, path: "/business-type"),
        AdaptiveRoute(page: CropAdd.page, path: "/crop-add"),
        AdaptiveRoute(page: CropCategory.page, path: "/crop-category"),
        AdaptiveRoute(page: CropList.page, path: "/crop-list"),
        AdaptiveRoute(page: LiveStockAdd.page, path: "/livestock-add"),
        AdaptiveRoute(
            page: LiveStockCategory.page, path: "/livestock-category"),
        AdaptiveRoute(page: LiveStockList.page, path: "/livestock-list"),
        AdaptiveRoute(page: Weather.page, path: "/weather"),
        AdaptiveRoute(
          page: Main.page,
          path: '/main',
          children: [
            AdaptiveRoute(page: LiveStockHome.page, path: 'livestockhome'),
            AdaptiveRoute(
                page: LiveStockStatistic.page, path: 'livestockstatistic'),
            AdaptiveRoute(
                page: LiveStockRecommend.page, path: 'livestockrecommend'),
            AdaptiveRoute(
                page: LiveStockProfile.page, path: 'livestockprofile'),
            AdaptiveRoute(page: CropHome.page, path: 'crophome'),
            AdaptiveRoute(page: CropStatistic.page, path: 'cropstatistic'),
            AdaptiveRoute(page: CropRecommend.page, path: 'croprecommend'),
            AdaptiveRoute(page: CropProfile.page, path: 'cropprofile'),
            AdaptiveRoute(page: Calculator.page, path: 'cropcalculator'),
          ],
        ),
        CustomRoute(
          page: SessionExpireDialog.page,
          opaque: false,
          barrierDismissible: false,
          barrierLabel: 'session expired dialog',
          barrierColor: _barrierColor,
        ),
        CustomRoute(
          page: DeviceUnregistered.page,
          opaque: false,
          barrierDismissible: false,
          barrierLabel: 'device unregistered dialog',
          barrierColor: _barrierColor,
        ),
        RedirectRoute(path: '*', redirectTo: '/login'),
      ];
}

final router = AppRouter();
