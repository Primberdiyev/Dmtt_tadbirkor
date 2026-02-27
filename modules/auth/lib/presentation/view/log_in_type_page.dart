import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

@RoutePage()
class LogInTypePage extends StatelessWidget {
  const LogInTypePage({
    super.key,
    required this.router,
  });
  final LoginInTypeRouter router;
  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final locale = context.appLocale;
    final assets = Assets.icons.uiElements;
    final colorBgQuat = colors.button.bgQuaternary;
    final textStyle = context.themes.textStyles;
    final body16 = textStyle.body.sbLBody16;
    final borderPlatform = colors.button.borderPlatform;

    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w,vertical: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: assets.loginGirl.svg(
                  width: 237.w,
                  height: 200.h,
                ),
              ),
              Text(
                textAlign: TextAlign.center,
                locale.login,
                style: textStyle.heading.head1,
              ),
              SizedBox(
                height: 49.h,
              ),
              DmttLoginButton(
                onPressed: () {},
                buttonColor: colorBgQuat,
                icon: assets.facebook.svg(),
                borderColor: borderPlatform,
                text: Text(
                  locale.continueWithFacebook,
                  style: body16,
                ),
                spacing: 12,
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: DmttLoginButton(
                  onPressed: () {},
                  buttonColor: colorBgQuat,
                  icon: assets.apple.svg(
                    colorFilter: ColorFilter.mode(
                      colors.iconColors.arrowBackIcon,
                      BlendMode.srcIn,
                    ),
                  ),
                  borderColor: borderPlatform,
                  text: Text(
                    locale.continueWithGoogle,
                    style: body16,
                  ),
                  spacing: 12,
                ),
              ),
              DmttLoginButton(
                onPressed: () {},
                buttonColor: colorBgQuat,
                borderColor: borderPlatform,
                icon: assets.google.svg(),
                text: Text(
                  locale.continueWithApple,
                  style: body16,
                ),
                spacing: 12,
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 24.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomDivider(
                        indent: 0,
                        endIndent: 16,
                        thickness: 1,
                      ),
                    ),
                    Text(
                      locale.or,
                      style: textStyle.body.sbXLBody18,
                    ),
                    Expanded(
                      child: CustomDivider(
                        indent: 16,
                        endIndent: 0,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
              ),
              DmttTextButton(
                borderRadius: 100,
                onPressed: () {
                  router.navigateToLogin(context);
                },
                text: Text(
                  locale.continueWithUsername,
                  style: textStyle.body.bLBody16.copyWith(
                    color: colors.textColors.whiteTextColor,
                  ),
                ),
                buttonColor: colors.button.bgPrimary,
                foregroundColor: null,
              ),
              SizedBox(
                height: 48.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
