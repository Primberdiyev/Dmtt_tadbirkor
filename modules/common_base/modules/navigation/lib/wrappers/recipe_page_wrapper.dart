import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:recipe/recipe.dart';


@RoutePage()
class RecipePageWrapper extends StatelessWidget {
  const RecipePageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return RecipePage();
  }
}
