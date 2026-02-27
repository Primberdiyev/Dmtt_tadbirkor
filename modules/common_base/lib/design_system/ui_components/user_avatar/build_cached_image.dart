import 'package:cached_network_image/cached_network_image.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class BuildCachedImage extends StatelessWidget {
  const BuildCachedImage({
    super.key,
    this.loaderColor,
    required this.imageUrl,
    this.height,
    this.width,
  });
  final String imageUrl;
  final Color? loaderColor;
  final double? height;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      height: height ?? 58.h,
      width: width ?? 48.w,
      placeholder: (context, imageProvider) => Center(
        child: Lottie.asset(
          Assets.animations.imageLoader,
        ),
      ),
      errorWidget: (
        context,
        url,
        error,
      ) =>
          Icon(Icons.error),
    );
  }
}
