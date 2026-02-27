import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:profile/profile.dart';

@RoutePage()
class ProfileDetailPageWrapper extends StatelessWidget {
  const ProfileDetailPageWrapper({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ProfileDetailPage();
  }
}
