import 'package:common_base/common_base.dart';

final darkThemeExtension = DmttThemeExtension(
  colors: AppThemeColors(
    inputField: DarkInputFieldColors(),
    button: DarkButtonColors(),
    userAvatar: UserAvatarColors(),
    toggleColor: DarkToggleBtnColors(),
    searchColors: DarkSearchFieldColors(),
    tagColors: DarkTagColors(),
    dropDownColors: DarkDropDown(),
    alertColors: AlertMessageColors(),
    checkBoxColors: CheckBoxColors(),
    chipsColors: ChipsColors(),
    radioBtnColors: RadioBtnColors(),
    bottomBarsColors: DarkBottomBarColors(),
    traditionalElementBgColors: DarkTraditionalBgColors(),
    messagesColors: DarkMessageColor(),
    backgroundColors: DarkBackgroundColor(),
    dotColors: DarkDotColors(),
    textColors: DarkTextColors(),
    iconColors: DarkIconColors(),
    dividerColor: DarkDividerColor(),
  ),
  textStyles: const AppThemeTextStyles(
    heading: DarkThemeHeadingTextStyles(),
    body: DarkThemeBodyTextStyles(),
  ),
);
