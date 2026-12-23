import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:animator/animator.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/signin_view.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';

class OnBoardingPage extends StatelessWidget {

  static String routeName = 'onboarding-view';
  static String pathName = '/onboarding-view';

  @override
  Widget build(BuildContext context) {
    return Animator<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      cycles: null,
      repeats: null,
      curve: Curves.easeInOut,
      duration: const Duration(seconds: 1),
      builder: (context, state, child) => Opacity(
        opacity: state.value,
        child: IntroductionScreen(
          nextStyle: ButtonStyle(),
          globalBackgroundColor: Colors.white,
          pages: [
            pageView(
              title: AppStrings.onboardingTitleOne,
              body: AppStrings.onboardingBodyOne,
              icon: Assets.images.jpg.plainte01.image() ,
              color: Colors.blue,
            ),
            pageView(
              title: AppStrings.onboardingTitleTwo,
              body: AppStrings.onboardingBodyTwo,
              icon: Assets.images.jpg.plainte02.image() ,
              color: Colors.orange,
            ),
            pageView(
              title: AppStrings.onboardingTitleThree,
              body: AppStrings.onboardingBodyThree,
              icon: Assets.images.jpg.plainte02.image() ,
              color: Colors.green,
            ),
          ],
          onDone: () {
            context.go(SigninView.pathName);
          },
          onSkip: () {
            context.go(SigninView.pathName);
          },
          showSkipButton: true,
          skip: Text(AppStrings.skip,style: TextStyle(
            color: AppColors.primaryColor
          ),),
          next: Icon(Icons.arrow_forward),
          done: Text(
            AppStrings.start,
            style: TextStyle(fontWeight: FontWeight.w400,
                color: AppColors.primaryColor),
          ),
        ),
      ),
    );
  }
}

PageViewModel pageView({
  required String title,
  required String body,
  required Widget icon,
  required Color color,
}) {
  return PageViewModel(
    decoration: PageDecoration(
      imagePadding: EdgeInsets.only(bottom: 1.0),
      bodyPadding: EdgeInsets.only(top: 1.0),
      imageFlex: 2,
      titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
      color: AppColors.blackOpaqueColor),
      bodyTextStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.grey[800],
      ),
    ),
    title: title,
    body: body,
    image: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          constraints: BoxConstraints(
            maxHeight: 300,
            minWidth: 300,
            maxWidth: 300
          ),
          child: icon,
        ),
      ],)
  );
}
