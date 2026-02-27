import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AlertMessageColors {
  //--success alert--//

  Color get alertSuccessIcon => DmttThemeColors.green;
  Color get alertSuccessText => DmttThemeColors.green;
  Color get alertSuccessBg => DmttThemeColors.primary500.withValues(
        alpha: 0.2,
      );

  //--info alert--//
  Color get alertInfoIcon => DmttThemeColors.crayolaBlue;
  Color get alertInfoText => DmttThemeColors.crayolaBlue;
  Color get alertInfoBg => DmttThemeColors.crayolaBlue.withValues(
        alpha: 0.2,
      );

  //--warning alert--//
  Color get alertWarningIcon => DmttThemeColors.orange;
  Color get alertWarningText => DmttThemeColors.orange;
  Color get alertWarningBg => DmttThemeColors.jonquilYellow.withValues(
        alpha: 0.2,
      );

  //--error alert--//

  Color get alertErrorIcon => DmttThemeColors.sunsetOrange;
  Color get alertErrorText => DmttThemeColors.sunsetOrange;
  Color get alertErrorBg => DmttThemeColors.sunsetOrange.withValues(
        alpha: 0.2,
      );
}
