import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomUserAvatar extends StatelessWidget {
  const CustomUserAvatar({
    required this.imageUrl,
    this.status = AvatarStatus.normal,
    this.height = 60,
    this.width = 60,
    this.onTap,
    super.key,
  });
  final String imageUrl;
  final AvatarStatus status;
  final VoidCallback? onTap;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors.userAvatar;
    Widget avatar = ClipOval(
      child: BuildCachedImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
      ),
    );

    if (status == AvatarStatus.selected) {
      avatar = Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: color.statusIsNotViewed,
          ),
        ),
        child: avatar,
      );
    } else if (status == AvatarStatus.inactive) {
      avatar = Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: color.statusViewedBorder,
            width: 5,
          ),
        ),
        child: avatar,
      );
    }

    Widget? statusIcon;
    switch (status) {
      case AvatarStatus.online:
        statusIcon = _buildDot(color.online, color.offlineBorder);
        break;
      case AvatarStatus.offline:
        statusIcon = _buildDot(
          color.offline,
          color.offlineBorder,
        );
        break;
      case AvatarStatus.edit:
        statusIcon = _buildIcon(
          Assets.icons.bold.editSquare,
          color.online,
        );
        break;
      case AvatarStatus.add:
        statusIcon = _buildIcon(
          Assets.icons.bold.plus,
          color.online,
        );
        break;
      default:
        statusIcon = null;
    }

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          avatar,
          if (statusIcon != null)
            Positioned(
              bottom: 0,
              right: 0,
              child: statusIcon,
            ),
        ],
      ),
    );
  }

  Widget _buildDot(
    Color dotColor,
    Color borderColor,
  ) =>
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: dotColor,
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor,
            width: 2,
          ),
        ),
      );

  Widget _buildIcon(SvgGenImage icon, Color bgColor) => Container(
        width: 25,
        height: 25,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: icon.svg(
          colorFilter: ColorFilter.mode(
            bgColor,
            BlendMode.srcIn,
          ),
          width: 10,
          height: 10,
        ),
      );
}
