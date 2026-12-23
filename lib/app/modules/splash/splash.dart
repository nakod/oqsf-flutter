import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/providers/auth_provider.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/signin_view.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_view.dart';
import 'package:provider/provider.dart';
import 'package:oqsf_flutter_app/app/modules/boarding/boarding.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  static String routeName = 'splash';
  static String pathName = '/splash';

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback( (_) async{
        Future.delayed(const Duration(
          seconds: 5
        ),() async{
          var authProvider = Provider.of<AuthProvider>(context,listen: false);
          await authProvider.initializeAuth(context);
          bool isOnboarding = await authProvider.isOnboarding();
          bool? isLoggedIn = authProvider.isLoggedIn;
          if(!isOnboarding && !isLoggedIn! && mounted){
            context.go(OnBoardingPage.pathName);
            return;
          }
          if(isLoggedIn!){
            context.go(ClaimView.pathName);
            return;
          }
          context.go(SigninView.pathName);
        });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: Assets.images.png.logoTwo.image(),
            ).animate().fadeIn(duration: 1200.ms).scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1)) // zoom
                .slide(begin: const Offset(0, 0.2)),
            const SizedBox(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: const Text(
                textAlign: TextAlign.center,
                AppStrings.appDescription,style: TextStyle(
              ),)
                  .animate()
                  .fadeIn(duration: 1000.ms, delay: 800.ms)
                  .slide(begin: const Offset(0, 0.5)),
            ),
            const SizedBox(
              height: 10
            ),
            const CircularProgressIndicator(
              strokeWidth: 3,
              color: AppColors.primaryColor,
            )
          ],
        ),
      ),
    );
  }
}
