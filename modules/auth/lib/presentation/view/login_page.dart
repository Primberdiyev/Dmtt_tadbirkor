import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    required this.router,
  });
  final LoginRouter router;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final assets = Assets.icons;
    final locale = context.appLocale;
    final size24H = 24.h;
    // final size24W = 24.w;

    return SafeArea(
      child: Scaffold(
        // appBar: CustomTopBar(
        //   isTabWithIndicator: true,
        //   arwBack: Assets.icons.light.outline.arrowLeft.svg(),
        // ),
        body: Padding(
          padding: const EdgeInsets.only(
            right: 24,
            left: 24,
            bottom: 48,
            top: 100,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: assets.uiElements.logo.svg(
                  width: 120.h,
                  height: 120.h,
                ),
              ),
              Text(
                locale.signInTitle,
                style: textStyle.heading.head3,
              ),
              SizedBox(
                height: 50.h,
              ),
              CustomInputField(
                iconPath: assets.bold.profile,
                hintText: locale.username,
                controller: usernameController,
              ),
              SizedBox(
                height: size24H,
              ),
              CustomInputField(
                iconPath: assets.bold.lock,
                obscureText: true,
                hintText: locale.password,
                controller: passwordController,
              ),
              SizedBox(
                height: 40,
              ),
              BlocConsumer<AuthBloc, AuthState>(
                listenWhen: (previous, current) => previous != current,
                buildWhen: (previous, current) => previous != current,
                listener: (context, state) {
                  if (state.loginStatus.isSuccess) {
                    widget.router.navigateToHome(context);
                  } else if (state.loginStatus.isError) {
                    AppSnackBarService.showText(
                      context,
                      state.error?.message,
                    );
                  }
                },
                builder: (context, state) {
                  return DmttTextButton(
                    isLoading: state.loginStatus.isLoading,
                    borderRadius: 100.r,
                    onPressed: () {
                      context.read<AuthBloc>().add(SetLoginEvent(
                            username: usernameController.text,
                            password: passwordController.text,
                          ));
                    },
                    text: Text(
                      locale.signIn,
                      style: textStyle.body.bLBody16.copyWith(
                        color: colors.textColors.whiteTextColor,
                      ),
                    ),
                    foregroundColor: colors.button.secondaryBorder,
                    buttonColor: colors.button.bgPrimary,
                  );
                },
              ),
              Spacer(),
              // Padding(
              //   padding: EdgeInsets.only(
              //     top: 50.h,
              //     bottom: 42.h,
              //   ),
              //   child: Text(
              //     locale.continueWithBelow,
              //     style: textStyle.body.sbXLBody18,
              //   ),
              // ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     WSocialButtons(
              //       icon: assets.uiElements.facebook.svg(
              //         width: size24W,
              //         height: size24H,
              //       ),
              //       onTap: () {},
              //     ),
              //     WSocialButtons(
              //       icon: assets.uiElements.google.svg(
              //         width: size24W,
              //         height: size24H,
              //       ),
              //       onTap: () {},
              //     ),
              //     WSocialButtons(
              //       icon: assets.uiElements.apple.svg(
              //         width: size24W,
              //         height: size24H,
              //       ),
              //       onTap: () {},
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
