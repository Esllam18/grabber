import 'package:flutter/material.dart';
import 'package:grabber/core/utils/responsive_helper.dart';
import 'package:grabber/features/splash/widgets/fade_animation.dart';
import 'package:grabber/features/splash/widgets/navigate_to_next_page.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> opacityAnimation;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    final bundle = fadeAnimation(this);

    controller = bundle.controller;
    opacityAnimation = bundle.opacityAnimation;
    scaleAnimation = bundle.scaleAnimation;

    navigateToNextPage(controller, context);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: opacityAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: Image.asset(
              'assets/logo/Grabber.png',
              height: responsive.setHeight(81),
              width: responsive.setWidth(180),
            ),
          ),
        ),
      ),
    );
  }
}
