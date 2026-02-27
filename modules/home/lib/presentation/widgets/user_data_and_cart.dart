import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:orders/orders.dart';
import 'package:profile/profile.dart';

class UserDataAndCart extends StatefulWidget {
  const UserDataAndCart({
    super.key,
    required this.function,
  });
  final VoidCallback function;

  @override
  State<UserDataAndCart> createState() => _UserDataState();
}

class _UserDataState extends State<UserDataAndCart> {
  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final colors = context.themes.colors;
    final borderPlatformColor = colors.button.borderPlatform;
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) =>
          previous.getUserDataStatus != current.getUserDataStatus,
      builder: (context, state) {
        final user = state.user;
        if (state.getUserDataStatus.isSuccess && user != null) {
          return Row(
            children: [
              CustomUserAvatar(imageUrl: user.imageUrl ?? ''),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "${user.firstName} ${user.lastName}",
                      style: textStyles.body.rLBody16,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: false,
                    ),
                    Text(
                      "${user.dmtt}, ${user.district}",
                      style: textStyles.heading.head5,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              BlocBuilder<OrdersBloc, OrdersState>(
                buildWhen: (previous, current) =>
                    previous.getOrderedProductsStatus !=
                    current.getOrderedProductsStatus,
                builder: (context, state) {
                  return GestureDetector(
                    onTap: () {
                      widget.function();
                    },
                    child: Stack(children: [
                      Container(
                        height: 48.h,
                        width: 48.w,
                        margin: EdgeInsets.only(right: 16.w),
                        decoration: BoxDecoration(
                          color: colors.backgroundColors.scaffoldColor,
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 2.w,
                            color: borderPlatformColor,
                          ),
                        ),
                        child: Assets.icons.curved.bag.svg(
                          fit: BoxFit.none,
                          colorFilter: ColorFilter.mode(
                            colors.dropDownColors.dropDownIcon,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      state.orderedProducts.isNotEmpty
                          ? Positioned(
                              right: 30.w,
                              top: 15.h,
                              child: Container(
                                height: 6,
                                width: 6,
                                decoration: BoxDecoration(
                                  color: colors.textColors.rejectedColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )
                          : SizedBox.shrink(),
                    ]),
                  );
                },
              ),
              Container(
                height: 48.h,
                width: 48.w,
                decoration: BoxDecoration(
                  color: colors.backgroundColors.scaffoldColor,
                  border: Border.all(
                    width: 2.w,
                    color: borderPlatformColor,
                  ),
                  shape: BoxShape.circle,
                ),
                child: context.isDarkMode
                    ? Assets.icons.light.outline.notification.svg(
                        fit: BoxFit.none,
                        colorFilter: ColorFilter.mode(
                          colors.dropDownColors.dropDownIcon,
                          BlendMode.srcIn,
                        ),
                      )
                    : Assets.icons.curved.notification.svg(
                        fit: BoxFit.none,
                        colorFilter: ColorFilter.mode(
                          colors.dropDownColors.dropDownIcon,
                          BlendMode.srcIn,
                        ),
                      ),
              ),
            ],
          );
        } else if (state.getUserDataStatus.isError) {
          return ShowErrorText();
        }
        return ShowLoader();
      },
    );
  }
}
