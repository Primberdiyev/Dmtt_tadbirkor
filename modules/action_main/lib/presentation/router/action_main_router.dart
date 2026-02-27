import 'package:flutter/material.dart';

abstract interface class ActionMainRouter {
  void navigateToHome(BuildContext context);

  void navigateToOrders(BuildContext context);

  void navigateToRecipe(BuildContext context);

  void navigateToAttendance(BuildContext context);

  void navigateToProfile(BuildContext context);

  void navigateToNoConnection(BuildContext context);
}
