import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

class NoConnectionPage extends StatelessWidget {
  const NoConnectionPage({super.key, required this.module});
  final CoreDiModule module;

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;
    final locale = context.appLocale;
    return SafeArea(
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Assets.images.offline.image(),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                locale.noInternet,
                style: textStyles.heading.head5,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                textAlign: TextAlign.center,
                locale.internetInfo,
                style: textStyles.body.mLBody16,
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: 50,
              right: 20,
              left: 20,
            ),
            child: DmttTextButton(
              onPressed: () {
                module.get<NetworkInfoService>().isConnected.then((isConnected) {
                  if (isConnected) {
                    final router = module.get<AppRouter>();
                    if (router.current.name == NoConnectionPageRoute.name) {
                      router.maybePop();
                    }
                  }
                });
              },
              foregroundColor: colors.textColors.whiteTextColor,
              text: Text(
                locale.retry,
                style: textStyles.heading.head6.copyWith(
                  color: colors.textColors.whiteTextColor,
                ),
              ),
              buttonColor: colors.button.bgPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
