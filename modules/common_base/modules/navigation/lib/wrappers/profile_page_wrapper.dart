import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:profile/profile.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class ProfilePageWrapper extends StatelessWidget {
  const ProfilePageWrapper({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ProfilePage(
      router: ProfileRouterImpl(),
    );
  }
}
