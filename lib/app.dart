import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:dmtt/app_localizations.dart';
import 'package:dmtt/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:orders/orders.dart';
import 'package:profile/profile.dart';

class App extends StatefulWidget {
  const App({
    required this.coreDiModule,
    required this.profileDiModule,
    required this.ordersDiModule,
    super.key,
  });

  final CoreDiModule coreDiModule;
  final ProfileDiModule profileDiModule;
  final OrdersDiModule ordersDiModule;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = widget.coreDiModule.get<AppRouter>();

    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final delegate = _appRouter.delegate();
    return ScreenUtilInit(
      designSize: const Size(428, 926),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<ThemeCubit>(
              create: (context) => ThemeCubit(),
            ),
            BlocProvider<ProfileBloc>(
              create: (context) => widget.coreDiModule.get<ProfileBloc>(),
            ),
            BlocProvider<OrdersBloc>(
              create: (context) => widget.ordersDiModule.get<OrdersBloc>(),
            ),
          ],
          child: BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, currentMode) {
              final extension = currentMode == ThemeMode.light
                  ? lightThemeExtension
                  : darkThemeExtension;
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                routerDelegate: AutoRouterDelegate(delegate.controller),
                localizationsDelegates: AppLocalizations.delegates,
                supportedLocales: AppLocalizations.supportedLocales,
                darkTheme: ThemeData(
                  extensions: [extension],
                  scaffoldBackgroundColor:
                      lightThemeExtension.colors.backgroundColors.scaffoldColor,
                ),
                theme: ThemeData(
                  extensions: [extension],
                  scaffoldBackgroundColor:
                      extension.colors.backgroundColors.scaffoldColor,
                ),
                themeMode: currentMode,
                routeInformationProvider: _appRouter.routeInfoProvider(),
                routeInformationParser: _appRouter.defaultRouteParser(),
              );
            },
          ),
        );
      },
    );
  }
}
