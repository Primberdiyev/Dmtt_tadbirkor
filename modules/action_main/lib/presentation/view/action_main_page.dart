import 'dart:async';
import 'package:action_main/action_main.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:navigation/navigation.dart';
import 'package:network/network.dart';

@RoutePage()
class ActionMainPage extends StatefulWidget {
  const ActionMainPage({
    super.key,
    required this.router,
    this.homeDiModule = const HomeDiModule(),
  });
  final ActionMainRouter router;
  final HomeDiModule homeDiModule;

  @override
  State<ActionMainPage> createState() => _BottomNavigationPageState();
}

class _BottomNavigationPageState extends State<ActionMainPage> {
  final PageController pageController = PageController();
  late Stream<bool> networkStream;
  late StreamSubscription<bool> networkSubscription;

  @override
  void initState() {
    super.initState();
    networkStream = widget.homeDiModule.get<NetworkInfoService>().listener;
    networkSubscription = networkStream.listen((isConnected) {
      if (!isConnected && mounted) {
        if (context.router.current.name != NoConnectionPageRoute.name) {
          widget.router.navigateToNoConnection(context);
        }
      }
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  int value = 0;
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final assets = Assets.icons;
    final locale = context.appLocale;
    return SafeArea(
      child: AutoTabsScaffold(
        extendBody: true,
        backgroundColor: color.backgroundColors.scaffoldColor,
        routes: [
          HomePageRoute(),
          OrdersPageRoute(),
          RecipePageRoute(),
       ///   AttendancePageRoute(),
          ProfilePageRoute(),
        ],
        bottomNavigationBuilder: (_, tabsRouter) {
          return SizedBox(
            height: 90,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color.backgroundColors.scaffoldColor,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  NavBarItem(
                    label: locale.main,
                    selected: value == 0,
                    onTap: () {
                      value = 0;
                      widget.router.navigateToHome(context);
                    },
                    passiveIconPath: assets.light.border.home.svg(
                      colorFilter: ColorFilter.mode(
                        color.button.iconInactive,
                        BlendMode.srcIn,
                      ),
                    ),
                    activeIconPath: assets.bold.home.svg(
                      colorFilter: ColorFilter.mode(
                        color.button.iconPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                    activeTextStyle: textStyle.body.bXSBody10.copyWith(
                      color: color.button.iconPrimary,
                    ),
                    passiveTextStyle: textStyle.body.mXSBody10.copyWith(
                      color: color.button.iconInactive,
                    ),
                  ),
                  NavBarItem(
                    label: locale.order,
                    selected: value == 1,
                    onTap: () {
                      value = 1;
                      widget.router.navigateToOrders(context);
                    },
                    passiveIconPath: assets.light.border.document.svg(
                      colorFilter: ColorFilter.mode(
                        color.button.iconInactive,
                        BlendMode.srcIn,
                      ),
                    ),
                    activeIconPath: assets.bold.document.svg(
                      colorFilter: ColorFilter.mode(
                        color.button.iconPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                    activeTextStyle: textStyle.body.bXSBody10.copyWith(
                      color: color.button.iconPrimary,
                    ),
                    passiveTextStyle: textStyle.body.mXSBody10.copyWith(
                      color: color.button.iconInactive,
                    ),
                  ),
                  // NavBarItem(
                  //   label: locale.attendance,
                  //   selected: value == 2,
                  //   onTap: () {
                  //     value = 2;
                  //     widget.router.navigateToAttendance(context);
                  //   },
                  //   passiveIconPath: assets.light.outline.chart.svg(
                  //     colorFilter: ColorFilter.mode(
                  //       color.button.iconInactive,
                  //       BlendMode.srcIn,
                  //     ),
                  //   ),
                  //   activeIconPath: assets.bold.chart.svg(
                  //     colorFilter: ColorFilter.mode(
                  //       color.button.iconPrimary,
                  //       BlendMode.srcIn,
                  //     ),
                  //   ),
                  //   activeTextStyle: textStyle.body.bXSBody10.copyWith(
                  //     color: color.button.iconPrimary,
                  //   ),
                  //   passiveTextStyle: textStyle.body.mXSBody10.copyWith(
                  //     color: color.button.iconInactive,
                  //   ),
                  // ),
                  NavBarItem(
                    label: locale.profile,
                    selected: value == 2,
                    onTap: () {
                      value = 2;
                      widget.router.navigateToProfile(context);
                    },
                    passiveIconPath: assets.light.border.profile.svg(
                      colorFilter: ColorFilter.mode(
                        color.button.iconInactive,
                        BlendMode.srcIn,
                      ),
                    ),
                    activeIconPath: assets.bold.profile.svg(
                      colorFilter: ColorFilter.mode(
                        color.button.iconPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                    activeTextStyle: textStyle.body.bXSBody10.copyWith(
                      color: color.button.iconPrimary,
                    ),
                    passiveTextStyle: textStyle.body.mXSBody10.copyWith(
                      color: color.button.iconInactive,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
