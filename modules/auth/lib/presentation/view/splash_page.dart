import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({
    super.key,
    required this.router,
  });
  final SplashRouter router;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    initialize();
  }

  Future<void> initialize() async {
    await Future.delayed(Duration(seconds: 3));
    if (mounted) {
      context.read<AuthBloc>().add(CheckInitialStatusEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final themeTextStyles = theme.textStyles;
    final locale = context.appLocale;

    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          previous.authStatus != current.authStatus,
      listener: (context, state) {
        if (state.authStatus == AuthStatuses.registered) {
          widget.router.navigateToHome(context);
        } else if (state.authStatus == AuthStatuses.notRegistered) {
          final installingStatus = state.isInstalled ?? false;
          if (installingStatus) {
            widget.router.navigateToLogin(context);
          } else {
            context.read<AuthBloc>().add(SaveInstallingValueEvent());
            widget.router.navigateToWelcome(context);
          }
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.icons.uiElements.logo.svg(
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(width: 16.w),
                    Text(
                      textAlign: TextAlign.center,
                      locale.appName,
                      style: themeTextStyles.heading.head1,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 70.h,
                right: 0,
                left: 0,
                child: Center(
                  child: Lottie.asset(
                    Assets.animations.loader,
                    height: 130.h,
                    width: 130.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
