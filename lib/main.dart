import 'package:farmer/core/services/error_handler.dart';
import 'package:farmer/core/services/google_services.dart';
import 'package:farmer/core/theme/bloc/theme_bloc.dart';
import 'package:farmer/feauteres/widgets/security_checker.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:farmer/core/bases/auto_bloc/global_bloc_observer.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/localization/app_localizations_setup.dart';
import 'package:farmer/core/localization/data/data_source/language_data_source.dart';
import 'package:farmer/core/localization/locale_bloc/locale_bloc.dart';
import 'package:farmer/core/mobile_info/mobile_info.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/routes/route_aware_widget.dart';
import 'package:farmer/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  ErrorHandler(
    builder: () async {
      WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
      FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
      await initializeDateFormatting();
      await Storage().initialize();
      await initialize();
      await GoogleServices.initialize();
      Bloc.observer = GlobalBlocObserver();
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      return const MyApp();
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LocaleBloc(langDataSource: LanguageDataSource())
            ..add(const LocaleEvent.init()),
        ),
        BlocProvider(
          create: (context) => ThemeBloc()..add(const ThemeEvent.get()),
        ),
      ],
      child: ScreenUtilInit(
        useInheritedMediaQuery: true,
        designSize: const Size(393, 852),
        child: BlocBuilder<LocaleBloc, LocaleState>(
          builder: (context, localeState) {
            if (localeState is LocaleSet) {
              return BlocBuilder<ThemeBloc, ThemeState>(
                builder: (context, state) {
                  return MaterialApp.router(
                    routerConfig: router.config(
                      navigatorObservers: () => [routeAwareObserver],
                    ),
                    locale: localeState.locale,
                    debugShowCheckedModeBanner: false,
                    supportedLocales: AppLocalizationsSetup.supportedLocales,
                    localizationsDelegates:
                        AppLocalizationsSetup.localizationsDelegates,
                    localeResolutionCallback:
                        AppLocalizationsSetup.localeResolutionCallback,
                    theme: AppTheme.lightTheme,
                    darkTheme: AppTheme.darkTheme,
                    themeMode: ThemeMode.light,
                    // themeMode: state.themeMode.title,
                    builder: (context, child) {
                      return SecurityChecker(child: child!);
                    },
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
