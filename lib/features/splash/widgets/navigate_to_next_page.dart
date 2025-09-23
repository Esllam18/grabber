import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grabber/core/router/route_names.dart';

void navigateToNextPage(AnimationController controller, BuildContext context) {
  controller.addStatusListener((status) {
    if (status == AnimationStatus.completed) {
      GoRouter.of(context).push(RouteNames.home);
    }
  });
}
