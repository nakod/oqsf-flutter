import 'package:animator/animator.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/signin_view.dart';
import 'package:oqsf_flutter_app/app/modules/check/views/check_response.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_view.dart';
import 'package:oqsf_flutter_app/app/shared/components/forms/input_form.dart';
import 'package:oqsf_flutter_app/app/shared/components/buttons/elevation_button.dart';
import 'package:oqsf_flutter_app/app/utils/device/device.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:provider/provider.dart';

class CheckView extends StatefulWidget {
  const CheckView({Key? key}) : super(key: key);

  static String routeName = 'check';
  static String pathName = '/check';

  @override
  State<CheckView> createState() => _CheckViewState();
}

class _CheckViewState extends State<CheckView> {
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  FormState get form => key.currentState!;
  bool isLoading = false;
  bool hidePassword = false;
  String? error;
  FocusNode referenceFocus = FocusNode();
  FocusNode cinFocus = FocusNode();
  String? reference;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    referenceFocus.dispose();
    cinFocus.dispose();
    super.dispose();
  }

  Future<void> check() async {
    setState(() {
      isLoading = true;
    });
    if (form.validate() && reference != null && reference!.isNotEmpty) {
      form.save();
      DeviceUtils.hideKeyboard(context);
      var claimProvider = Provider.of<ClaimProvider>(context, listen: false);
      var search = await claimProvider.searchClaimByReference(reference!);
      if (search != null) {
        context.go(CheckResponse.pathName);
      } else {
        DeviceUtils.showSnackBar(
          'La réclamation n\'a pas été trouvée',
          context,
        );
        setState(() {
          isLoading = false;
        });
      }
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
        title: Text(
          AppStrings.checkClaim,
          style: TextStyle(
            fontFamily: FontFamily.montserrat,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: AppColors.white),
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 250, // ✅ hauteur fixe
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // 🔹 Image de fond
                            Assets.images.jpg.suivi.image(
                              fit: BoxFit.cover, // ✅ "background-size: cover"
                            ),
                            // 🔹 Overlay optionnel (pour meilleure lisibilité du texte)
                            Container(color: Colors.black.withOpacity(0.5)),
                            // 🔹 Contenu centré
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    AppStrings.checkYourClaim,
                                    style: TextStyle(
                                      fontFamily: FontFamily.montserrat,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    textAlign: TextAlign.center,
                                    AppStrings.consulteClaim,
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
                  /*Center(
                    child: SizedBox(
                      height: 200,
                      width: 200,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Assets.images.png.logoTwo.image(),
                      ),
                    ),
                  ),*/
                  /* const SizedBox(heig ht: 20),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                    constraints: BoxConstraints(minHeight: 80),
                    decoration: BoxDecoration(
                      color: AppColors.primaryOpacityColor,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.checkMyDemand,
                          style: TextStyle(
                            color: AppColors.blackOpaqueColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w700 ,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),*/
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      children: [
                        /**/
                        Form(
                          key: key,
                          child: Column(
                            children: [
                              InputFormWidget(
                                showLabel: true,
                                filled: AppColors.lightGray,
                                focusNode: referenceFocus,
                                errorText:
                                    '${AppStrings.reference} ${AppStrings.required}',

                                initialValue: AppStrings.reference,
                                isRequired: true,
                                showAxteris: true,
                                fieldSubmit: (_) => FocusScope.of(
                                  context,
                                ).requestFocus(referenceFocus),
                                hintText: AppStrings.reference,
                                onValidate: (String? value) {
                                  if (value == null || value.isEmpty) {
                                    return '${AppStrings.identityNumber} ${AppStrings.required}';
                                  }
                                  return null;
                                },
                                textInputType: TextInputType.text,
                                onSaved: (newValue) {
                                  reference = newValue;
                                },
                                onChange: (String? newValue) {
                                  reference = newValue;
                                  return null;
                                },
                                requestFocus: null,
                              ),
                              const SizedBox(height: AppFontSize.small),
                              InputFormWidget(
                                showLabel: true,
                                filled: AppColors.lightGray,
                                focusNode: referenceFocus,
                                errorText:
                                    '${AppStrings.identityNumber} ${AppStrings.required}',
                                initialValue: AppStrings.reference,
                                isRequired: true,
                                showAxteris: true,
                                fieldSubmit: (_) => FocusScope.of(
                                  context,
                                ).requestFocus(referenceFocus),
                                hintText: AppStrings.identityNumber,
                                onValidate: (String? value) {
                                  if (value == null || value.isEmpty) {
                                    return '${AppStrings.identityNumber} ${AppStrings.required}';
                                  }
                                  return null;
                                },
                                textInputType: TextInputType.text,
                                onSaved: (newValue) {
                                  reference = newValue;
                                },
                                onChange: (String? newValue) {
                                  reference = newValue;
                                  return null;
                                },
                                requestFocus: null,
                              ),
                              const SizedBox(height: AppFontSize.xxxLarge),
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                                width: isLoading ? 100 : double.infinity,
                                height: isLoading ? 60 : 50,
                                constraints: BoxConstraints(
                                  minWidth: isLoading
                                      ? 100
                                      : MediaQuery.of(context).size.width - 30,
                                  maxWidth: isLoading
                                      ? 100
                                      : MediaQuery.of(context).size.width - 30,
                                  minHeight: isLoading ? 60 : 40,
                                  maxHeight: isLoading ? 60 : 50,
                                ),
                                child: ElevationButtonWidget(
                                  onPressed: check,
                                  radius: 30,
                                  elevation: 0,
                                  text: AppStrings.search,
                                  disable: isLoading,
                                  backgroundColor: !isLoading
                                      ? AppColors.primaryColor
                                      : AppColors.primaryColor,
                                  textStyle: const TextStyle(
                                    fontFamily: FontFamily.montserrat,
                                    color: Colors.white,
                                  ),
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
          ),
        ),
      ),
    );
  }
}
