import 'package:animator/animator.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/account_model.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/activation_view.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/signup_view.dart';
import 'package:oqsf_flutter_app/app/modules/check/views/check_view.dart';
import 'package:oqsf_flutter_app/app/shared/components/forms/input_form.dart';
import 'package:oqsf_flutter_app/app/shared/components/buttons/elevation_button.dart';
import 'package:oqsf_flutter_app/app/utils/device/device.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:oqsf_flutter_app/app/core/providers/auth_provider.dart';

class SigninView extends StatefulWidget {
  const SigninView({Key? key}) : super(key: key);

  static String routeName = 'signin';
  static String pathName = '/signin';

  @override
  State<SigninView> createState() => _SigninViewState();
}

class _SigninViewState extends State<SigninView> {
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  FormState get form => key.currentState!;
  bool hidePassword = false;
  String? error;
  FocusNode emailFocus = FocusNode();
  FocusNode passwordFocus = FocusNode();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  Future<void> signIn() async {
    var authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (form.validate() && mounted) {
      form.save();
      DeviceUtils.hideKeyboard(context);

      /// Sign user with information provide
      final signResponse = await authProvider.signIn();
      if (signResponse is String) {
        DeviceUtils.showSnackBar(signResponse, context);
        authProvider.setIsLoading(false);
        return;
      }
      if (signResponse.lastConnectedAt == null) {
        context.go(SignupView.pathName);
      } else {
        context.go(ActivationView.pathName);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var authProvider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF15383C), Color(0xFF11845A)],
            ),
          ),
        ),
      ),
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Animator<double>(
            tween: Tween<double>(begin: 0.0, end: 1.0),
            cycles: null,
            repeats: null,
            curve: Curves.easeInOut,
            duration: const Duration(seconds: 1),
            builder: (context, state, child) => Opacity(
              opacity: state.value,
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.width * 0.5,
                    child: Stack(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 300, // ✅ hauteur fixe
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              // 🔹 Image de fond
                              Assets.images.jpg.slide.image(
                                fit: BoxFit.cover, // ✅ "background-size: cover"
                              ),
                              // 🔹 Overlay optionnel (pour meilleure lisibilité du texte)
                              Container(color: Colors.black.withOpacity(0.1)),
                              // 🔹 Contenu centré
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                width: MediaQuery.of(context).size.width * 0.7,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppStrings.slide,
                                      style: TextStyle(
                                        fontFamily: FontFamily.montserrat,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      textAlign: TextAlign.start,
                                      AppStrings.slideInfo,
                                      style: TextStyle(
                                        fontFamily: FontFamily.montserrat,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.width * 0.2),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Form(
                      key: key,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.welcome,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              color: AppColors.blackOpaqueColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: FontFamily.montserrat,
                            ),
                          ),
                          Text(
                            AppStrings.connexionPlease,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              color: AppColors.black,
                              fontSize: 14,
                              fontFamily: FontFamily.montserrat,
                            ),
                          ),
                          const SizedBox(height: 20),
                          InputFormWidget(
                            showLabel: false,
                            filled: AppColors.lightGray,
                            errorText: AppStrings.emailIsRequired,
                            focusNode: emailFocus,
                            initialValue: AppStrings.emailOrPhone,
                            isRequired: true,
                            showAxteris: true,
                            fieldSubmit: (_) => FocusScope.of(
                              context,
                            ).requestFocus(passwordFocus),
                            hintText: AppStrings.emailOrPhone,
                            onValidate: (String? value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.emailIsRequired;
                              }
                              return null;
                            },
                            textInputType: TextInputType.text,
                            onSaved: (newValue) {
                              authProvider.model.email = newValue!.trim();
                            },
                            requestFocus: null,
                          ),
                          const SizedBox(height: AppFontSize.xxxLarge),
                          Align(
                            alignment: Alignment.center,
                            child: Consumer<AuthProvider>(
                              builder: (context, authProvider, child) {
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 600),
                                  curve: Curves.easeInOut,
                                  width: authProvider.isLoading!
                                      ? 100
                                      : double.infinity,
                                  height: authProvider.isLoading! ? 60 : 50,
                                  constraints: BoxConstraints(
                                    minWidth: authProvider.isLoading!
                                        ? 100
                                        : MediaQuery.of(context).size.width -
                                              30,
                                    maxWidth: authProvider.isLoading!
                                        ? 100
                                        : MediaQuery.of(context).size.width -
                                              30,
                                    minHeight: authProvider.isLoading!
                                        ? 60
                                        : 40,
                                    maxHeight: authProvider.isLoading!
                                        ? 60
                                        : 50,
                                  ),
                                  child: ElevationButtonWidget(
                                    onPressed: signIn,
                                    radius: 30,
                                    elevation: 0,
                                    icon: Icons.login_rounded,
                                    text: AppStrings.accessToAccount,
                                    disable: authProvider.isLoading!,
                                    backgroundColor: !authProvider.isLoading!
                                        ? AppColors.primaryColor
                                        : AppColors.primaryColor,
                                    textStyle: const TextStyle(
                                      fontFamily: FontFamily.montserrat,
                                      color: Colors.white,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: AppFontSize.xxxLarge),
                          Align(
                            alignment: Alignment.center,
                            child: TextButton.icon(
                              onPressed: () {
                                form.reset();
                                setState(() {});
                                context.push(CheckView.pathName);
                              },
                              icon: const Icon(Icons.arrow_right_alt),
                              label: Text.rich(
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.lightGray,
                                ),
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: AppStrings.checkMyDemand,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineMedium!
                                          .copyWith(
                                            color: AppColors.blackGray,
                                            fontSize: 12,
                                            fontFamily: FontFamily.montserrat,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: AppFontSize.xxxLarge * 2),
                          const SizedBox(height: 5),
                          const SizedBox(height: AppFontSize.xxxLarge * 2),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
