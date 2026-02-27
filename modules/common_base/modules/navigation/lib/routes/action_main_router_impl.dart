import 'package:action_main/action_main.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class ActionMainRouterImpl implements ActionMainRouter {
  @override
  void navigateToOrders(BuildContext context) =>
      context.router.navigate(OrdersPageRoute());

  @override
  void navigateToHome(BuildContext context) =>
      context.router.navigate(HomePageRoute());

  @override
  void navigateToAttendance(BuildContext context) =>
      context.router.navigate(AttendancePageRoute());

  @override
  void navigateToProfile(BuildContext context) =>
      context.router.navigate(ProfilePageRoute());

  @override
  void navigateToRecipe(BuildContext context) =>
      context.router.navigate(RecipePageRoute());

  @override
  void navigateToNoConnection(BuildContext context) => context.router.push(
        NoConnectionPageRoute(),
      );
}
