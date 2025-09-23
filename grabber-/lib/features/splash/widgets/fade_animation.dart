import 'package:flutter/material.dart';
import 'package:grabber/core/consts/app_durations.dart';

class FadeAnimationBundle {
  final AnimationController controller;
  final Animation<double> opacityAnimation;
  final Animation<double> scaleAnimation;

  FadeAnimationBundle({
    required this.controller,
    required this.opacityAnimation,
    required this.scaleAnimation,
  });
}

FadeAnimationBundle fadeAnimation(TickerProvider vsync) {
  final controller = AnimationController(
    vsync: vsync,
    duration: AppDurations.extraLong,
  );

  final opacityAnimation = TweenSequence([
    TweenSequenceItem(
      tween: Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.easeIn)),
      weight: 1,
    ),
    TweenSequenceItem(tween: ConstantTween<double>(1.0), weight: 1),
    TweenSequenceItem(
      tween: Tween<double>(
        begin: 1.0,
        end: 0.0,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 1,
    ),
  ]).animate(controller);

  final scaleAnimation = TweenSequence([
    TweenSequenceItem(
      tween: Tween<double>(
        begin: 0.8,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.easeOutBack)),
      weight: 1,
    ),
    TweenSequenceItem(tween: ConstantTween<double>(1.0), weight: 1),
    TweenSequenceItem(
      tween: Tween<double>(
        begin: 1.0,
        end: 0.8,
      ).chain(CurveTween(curve: Curves.easeIn)),
      weight: 1,
    ),
  ]).animate(controller);

  controller.forward();

  return FadeAnimationBundle(
    controller: controller,
    opacityAnimation: opacityAnimation,
    scaleAnimation: scaleAnimation,
  );
}
