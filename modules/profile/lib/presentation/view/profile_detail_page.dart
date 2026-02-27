import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:profile/profile.dart';

class ProfileDetailPage extends StatefulWidget {
  const ProfileDetailPage({super.key});

  @override
  State<ProfileDetailPage> createState() => _ProfileDetailPageState();
}

class _ProfileDetailPageState extends State<ProfileDetailPage> {
  late final TextEditingController nameController;
  late final TextEditingController lastNameController;
  late final TextEditingController phoneNumberController;
  late UserEntity? userModel;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    lastNameController = TextEditingController();
    phoneNumberController = TextEditingController();

    context.read<ProfileBloc>().add(GetUserDataEvent());
  }

  @override
  void dispose() {
    nameController.dispose();
    lastNameController.dispose();
    phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;

    return SafeArea(
      child: Scaffold(
        backgroundColor: colors.backgroundColors.scaffoldColor,
        appBar: AppBar(
          backgroundColor: colors.backgroundColors.scaffoldColor,
          surfaceTintColor: colors.backgroundColors.scaffoldColor,
          title: Text(
            locale.profile,
            style: textStyles.heading.head4.copyWith(
              color: colors.dropDownColors.dropDownIcon,
            ),
          ),
        ),
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listenWhen: (previous, current) =>
              previous.getUserDataStatus != current.getUserDataStatus &&
              current.getUserDataStatus.isSuccess,
          listener: (context, state) {
            userModel = state.user;
            if (userModel != null) {
              nameController.text = userModel?.firstName ?? '';
              lastNameController.text = userModel?.lastName ?? '';
              phoneNumberController.text = userModel?.phoneNumber ?? '';
            }
            if (state.updateUserDataStatus.isSuccess) {
              AppSnackBarService.showText(context, locale.dataUpdated);
              context.read<ProfileBloc>().add(const ResetUpdateStatusEvent());
            }
          },
          buildWhen: (previous, current) =>
              previous.getUserDataStatus != current.getUserDataStatus ||
              previous.user != current.user,
          builder: (context, state) {
            if (state.getUserDataStatus.isError) {
              return const ShowErrorText();
            }
            if (state.getUserDataStatus.isSuccess) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: CustomUserAvatar(
                          imageUrl: state.user?.imageUrl ?? "",
                          status: AvatarStatus.edit,
                          height: 100,
                          width: 100,
                        ),
                      ),
                    ),
                    CustomInputField(
                      controller: nameController,
                      textStyle: textStyles.body.sbMBody14,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: CustomInputField(
                        controller: lastNameController,
                        textStyle: textStyles.body.sbMBody14,
                      ),
                    ),
                    CustomInputField(
                      controller: phoneNumberController,
                      textStyle: textStyles.body.sbMBody14,
                      imagePath: Assets.images.uz,
                    ),
                  ],
                ),
              );
            }
            return const ShowLoader();
          },
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: 36,
              right: 24,
              left: 24,
            ),
            child: DmttTextButton(
              horizontalPadding: 0,
              verticalPadding: 0,
              onPressed: () {
                if (userModel == null) return;
      
                final updatedModel = userModel?.copyWith(
                  firstName: nameController.text,
                  lastName: lastNameController.text,
                  phoneNumber: phoneNumberController.text,
                );
      
                if (updatedModel != null) {
                  final hasChanges =
                      updatedModel.firstName != userModel!.firstName ||
                          updatedModel.lastName != userModel!.lastName ||
                          updatedModel.phoneNumber != userModel!.phoneNumber;
      
                  if (hasChanges) {
                    context
                        .read<ProfileBloc>()
                        .add(UpdateUserDataEvent(userModel: updatedModel));
                  }
                }
              },
              foregroundColor: colors.textColors.whiteTextColor,
              text: Text(
                locale.update,
                style: textStyles.body.bLBody16.copyWith(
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
