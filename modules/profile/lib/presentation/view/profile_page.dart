import 'package:common_base/common_base.dart';
import 'package:dmtt/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:profile/profile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.router,
  });
  final ProfileRouter router;

  @override
  Widget build(BuildContext context) {
    final icons = Assets.icons.curved;
    final locale = context.appLocale;

    final menuItems = [
      MenuTileModel.divider(),
      MenuTileModel(icon: icons.chart, text: locale.investments),
      MenuTileModel(icon: icons.camera, text: locale.electronicControl),
      MenuTileModel(icon: icons.folder, text: locale.productCertificates),
      MenuTileModel.divider(),
      MenuTileModel(icon: icons.notification, text: locale.notifications),
      MenuTileModel(icon: icons.shieldDone, text: locale.security),
      MenuTileModel(
        icon: icons.moreCircle,
        text: locale.uzbekLanguage,
        rightText: locale.uzbekLanguage,
      ),
      MenuTileModel(
        icon: icons.show,
        text: locale.nightMode,
        suffixWidget: CustomToggleSwitcher(
          onTap: () {},
          onChanged: (value) {
            context.read<ThemeCubit>().changeTheme();
          },
          initialValue: false,
        ),
        isShowSuffixWidget: true,
      ),
      MenuTileModel(
          icon: icons.logout,
          text: locale.logOut,
          isShowSuffixWidget: true,
          onTap: () => LogoutWarningDialog.showDialog(context, router)),
    ];

    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        final user = state.user;
        if (state.getUserDataStatus.isLoading) {
          return ShowLoader();
        } else if (state.getUserDataStatus.isSuccess && user != null) {
          return Padding(
            padding: const EdgeInsets.only(
              left: 24,
              right: 24,
              top: 36,
            ),
            child: Column(
              children: [
                const ProfileHeader(),
                Padding(
                  padding: EdgeInsets.only(
                    top: 22.5.h,
                    bottom: 24.h,
                  ),
                  child: UserData(
                    userModel: user,
                    router: router,
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: menuItems.length,
                    separatorBuilder: (_, __) => SizedBox(height: 21.h),
                    itemBuilder: (context, index) {
                      final item = menuItems[index];
                      if (item.isDivider) {
                        return const CustomDivider(
                          indent: 1,
                          endIndent: 1,
                          thickness: 1,
                        );
                      }
                      return MenuTile(
                        iconPath:
                            item.icon ?? Assets.icons.light.border.arrowRight2,
                        text: item.text!,
                        rightText: item.rightText,
                        suffixWidget: item.suffixWidget,
                        isShowSuffixWidget: item.isShowSuffixWidget,
                        onTap: item.onTap,
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        }
        return ShowErrorText();
      },
    );
  }
}
