import 'package:common_base/common_base.dart';

class AppThemeColors {
  const AppThemeColors({
    required this.inputField,
    required this.button,
    required this.userAvatar,
    required this.checkBoxColors,
    required this.radioBtnColors,
    required this.toggleColor,
    required this.alertColors,
    required this.searchColors,
    required this.tagColors,
    required this.dropDownColors,
    required this.chipsColors,
    required this.bottomBarsColors,
    required this.traditionalElementBgColors,
    required this.messagesColors,
    required this.backgroundColors,
    required this.dotColors,
    required this.textColors,
    required this.dividerColor,
    required this.iconColors,
  })  : accountColors = const AccountColors(),
        onboardingTitleColors = const OnboardingTitleColors(),
        splashGradientColors = const SplashGradientColors();

  final InputFieldColors inputField;
  final ButtonColors button;
  final UserAvatarColors userAvatar;
  final CheckBoxColors checkBoxColors;
  final RadioBtnColors radioBtnColors;
  final ToggleBtnColors toggleColor;
  final AlertMessageColors alertColors;
  final SearchFieldColors searchColors;
  final TagColors tagColors;
  final DropDownColors dropDownColors;
  final ChipsColors chipsColors;
  final AccountColors accountColors;
  final BottomBarsColors bottomBarsColors;
  final TraditionalElementBgColors traditionalElementBgColors;
  final MessagesColors messagesColors;
  final BackgroundColors backgroundColors;
  final DotColors dotColors;
  final OnboardingTitleColors onboardingTitleColors;
  final SplashGradientColors splashGradientColors;
  final IconColors iconColors;
  final TextColors textColors;
  final AppDividerColor dividerColor;
}
