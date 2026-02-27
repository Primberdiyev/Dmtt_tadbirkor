import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

abstract class TraditionalElementBgColors {
  final Color dark = DmttThemeColors.dark2;
  final Color light = DmttThemeColors.white;
  Color get restaurantMenuBG;
  Color get searchedFoodCardBG;
  Color get orderSummaryCardBG;
  Color get cardListBG;
  Color get orderListBG;
  Color get foodsCardBG;
  Color get promoCardBG;
  Color get orderAmountBG;
  Color get addressListBG;
  Color get paymentDiscountBG;
  Color get discountBG;
  Color get transactionBG;
}
