import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:profile/profile.dart';

class UserData extends StatelessWidget {
  const UserData({
    super.key,
    required this.userModel,
    required this.router,
  });
  final UserEntity userModel;
  final ProfileRouter router;

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final textStyles = theme.textStyles;
    final colors = theme.colors;

    return Row(
      children: [
        BuildCachedImage(
          imageUrl: userModel.imageUrl ?? '',
          height: 80.h,
          width: 80.w,
        ),
        SizedBox(
          width: 20,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                "${userModel.firstName} ${userModel.lastName}",
                style: textStyles.heading.head6,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
              ),
              SizedBox(
                height: 12.h,
              ),
              Text(
                userModel.phoneNumber,
                style: textStyles.body.mLBody16,
                maxLines: 1,
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            router.navigateToProfileDetail(context);
          },
          icon: Assets.icons.bold.edit.svg(
            height: 24.h,
            width: 24.w,
            colorFilter: ColorFilter.mode(
              colors.iconColors.graphColor,
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
    );
  }
}
