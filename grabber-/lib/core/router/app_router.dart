import 'package:go_router/go_router.dart';
import 'package:grabber/core/router/route_names.dart';
import 'package:grabber/features/auth/precentation/page/login_view.dart';
import 'package:grabber/features/auth/precentation/page/otp_view.dart';
import 'package:grabber/features/auth/precentation/page/signup_view.dart';
import 'package:grabber/features/home/views/pages/cart_page.dart';
import 'package:grabber/features/splash/splash_view.dart';
import 'package:grabber/root_page.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: RouteNames.splash, builder: (context, state) => SplashView()),

    GoRoute(path: RouteNames.login, builder: (context, state) => LoginView()),
    GoRoute(
      path: RouteNames.signUp,
      builder: (context, state) {
        final extra = state.extra as Map<String, String>?;
        return SignupView(prefilledPhone: extra?['phone']);
      },
    ),
    GoRoute(
      path: RouteNames.otp,
      builder: (context, state) {
        final extra = state.extra as Map<String, String>;
        return OtpView(
          phone: extra['phone']!,
          verificationId: extra['verificationId']!,
        );
      },
    ),
    GoRoute(path: RouteNames.home, builder: (context, state) => HomePage()),
    GoRoute(
      path: RouteNames.cart,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return CartPage(
          basketList: extra?['basketList'] ?? [],
          itemCounts: extra?['itemCounts'] ?? [],
        );
      },
    ),
  ],
);
