import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/activation_view.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/signin_view.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/signup_view.dart';
import 'package:oqsf_flutter_app/app/modules/boarding/boarding.dart';
import 'package:oqsf_flutter_app/app/modules/check/views/check_response.dart';
import 'package:oqsf_flutter_app/app/modules/check/views/check_view.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/add_claim.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_detail.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_history.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_view.dart';
import 'package:oqsf_flutter_app/app/modules/member/views/edit_profile_view.dart';
import 'package:oqsf_flutter_app/app/modules/member/views/profile_view.dart';
import 'package:oqsf_flutter_app/app/modules/splash/splash.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<ScaffoldMessengerState> scaffoldKey = GlobalKey<ScaffoldMessengerState>();

class AppRouter {
  GoRouter get router => _goRouter;
  AppRouter();

  late final GoRouter _goRouter = GoRouter(
    initialLocation: Splash.pathName,
    navigatorKey: navigatorKey,
    routes: <GoRoute>[
      GoRoute(
        path: Splash.pathName,
        name: Splash.routeName,
        builder: (context, state) => Splash(),
      ),
      GoRoute(
        path: SignupView.pathName,
        name: SignupView.routeName,
        builder: (context, state) => SignupView(),
      ),
      GoRoute(
        path: CheckResponse.pathName,
        name: CheckResponse.routeName,
        builder: (context, state) => CheckResponse(),
      ),
      GoRoute(
        path: OnBoardingPage.pathName,
        name: OnBoardingPage.routeName,
        builder: (context, state) => OnBoardingPage(),
      ),
      GoRoute(
        path: EditProfileView.pathName,
        name: EditProfileView.routeName,
        builder: (context, state) => EditProfileView(),
      ),
      GoRoute(
        path: ProfileScreen.pathName,
        name: ProfileScreen.routeName,
        builder: (context, state) => ProfileScreen(),
      ),
      GoRoute(
        path: ClaimDetail.pathName,
        name: ClaimDetail.routeName,
        builder: (context, state) => const ClaimDetail(),
      ),
      GoRoute(
        path: AddClaim.pathName,
        name: AddClaim.routeName,
        builder: (context, state) => const AddClaim(),
      ),
      GoRoute(
        path: SigninView.pathName,
        name: SigninView.routeName,
        builder: (context, state) => const SigninView(),
      ),
      GoRoute(
        path: ActivationView.pathName,
        name: ActivationView.routeName,
        builder: (context, state) => const ActivationView(),
      ),
      GoRoute(
        path: CheckView.pathName,
        name: CheckView.routeName,
        builder: (context, state) => const CheckView(),
      ),
      GoRoute(
        path: ClaimView.pathName,
        name: ClaimView.routeName,
        builder: (context, state) => const ClaimView(),
      ),
      GoRoute(
        path: ClaimHistory.pathName,
        name: ClaimHistory.routeName,
        builder: (context, state) => const ClaimHistory(),
      ),
    ],
    errorBuilder: (context, state) => Container());
}