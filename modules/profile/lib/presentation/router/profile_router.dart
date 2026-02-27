import 'package:flutter/material.dart';

abstract class ProfileRouter {
  void navigateToSplash(
    BuildContext context,
  );

  void navigateToProfileDetail(BuildContext context);

  void pop(BuildContext context);
}
