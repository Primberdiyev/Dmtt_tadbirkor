import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:profile/profile.dart';

class ProfileRouterImpl implements ProfileRouter {
  @override
  void navigateToSplash(BuildContext context) => context.router.replaceAll(
        [
          SplashPageRoute(),
        ],
      );

  @override
  void navigateToProfileDetail(BuildContext context) => context.router.push(
        ProfileDetailPageRoute(),
      );

  @override
  void pop(BuildContext context) => context.router.pop();
}
