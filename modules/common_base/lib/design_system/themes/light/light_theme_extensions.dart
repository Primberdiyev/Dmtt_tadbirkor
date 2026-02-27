import 'package:common_base/common_base.dart';

final lightThemeExtension = DmttThemeExtension(
  colors: AppThemeColors(
    inputField: LightInputFieldColors(),
    button: LightButtonColors(),
    toggleColor:LightToggleBtnColors(),
    searchColors: LightSearchFieldColors(),
    tagColors: LightTagColors(),
    dropDownColors: LightDropDown(),
    userAvatar: UserAvatarColors(),
    checkBoxColors: CheckBoxColors(),
    radioBtnColors: RadioBtnColors(),
    alertColors: AlertMessageColors(),
    chipsColors: ChipsColors(),
    bottomBarsColors: LightBottomBarColors(),
    traditionalElementBgColors: LightTraditionalBgColors(),
    messagesColors: LightMessageColors(),
    backgroundColors: LightBackgroundColors(),
    dotColors: LightDotColors(),
    textColors: LightTextColors(),
    iconColors: LightIconColors(),
    dividerColor: LightDividerColors(),
  ),
  textStyles: const AppThemeTextStyles(
    heading: LightThemeHeadingTextStyles(),
    body: LightThemeBodyTextStyles(),
  ),
);
