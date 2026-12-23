import 'package:flutter/material.dart';
import 'package:animator/animator.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/modules/claim/widgets/choice_institution.dart';
import 'package:oqsf_flutter_app/app/modules/claim/widgets/claim_form.dart';
import 'package:oqsf_flutter_app/app/modules/claim/widgets/identity_form.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:provider/provider.dart';

class AddClaim extends StatefulWidget {
  const AddClaim({super.key});

  static String routeName = 'claim-add';
  static String pathName = '/claim-add';

  @override
  State<AddClaim> createState() => _AddClaimState();
}

class _AddClaimState extends State<AddClaim> {
  final List<dynamic> _formKeys = [
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      var claimProvider = Provider.of<ClaimProvider>(context, listen: false);
      claimProvider.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    var claimProvider = Provider.of<ClaimProvider>(context, listen: true);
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
          AppStrings.addClaim,
          style: TextStyle(
            fontFamily: FontFamily.montserrat,
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: AppColors.white),
        ),
      ),

      backgroundColor: AppColors.lightGray,
      body: claimProvider.isLoad
          ? Center(
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: AppColors.blackOpaqueColor,
              ),
            )
          : SafeArea(
              child: SingleChildScrollView(
                child: Animator<double>(
                  tween: Tween<double>(begin: 0.0, end: 1.0),
                  cycles: null,
                  repeats: null,
                  curve: Curves.easeInOut,
                  duration: const Duration(seconds: 1),
                  builder: (context, state, child) => Opacity(
                    opacity: state.value,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 0,
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height - 200,
                            child: Stepper(
                              controlsBuilder:
                                (
                                BuildContext context,
                                ControlsDetails details,
                                ) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  left: 10,
                                  right: 0,
                                  top: 50,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.end,
                                  children: <Widget>[
                                    if (claimProvider.currentStep == 0)
                                      OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(4),
                                          ),
                                          backgroundColor: AppColors.red,
                                        ),
                                        icon: Icon(
                                          Icons.cancel,
                                          color: Colors.white,
                                        ),
                                        onPressed: details.onStepCancel,
                                        label: Text(
                                          AppStrings.cancel,
                                          style: TextStyle(
                                            color: AppColors.white,
                                          ),
                                        ),
                                      ),
                                    if (claimProvider.currentStep != 0)
                                      OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(4),
                                          ),
                                          backgroundColor: AppColors.red,
                                        ),
                                        icon: Icon(
                                          Icons.arrow_back,
                                          color: Colors.white,
                                        ),
                                        onPressed: details.onStepCancel,
                                        label: Text(
                                          AppStrings.back,
                                          style: TextStyle(
                                            color: AppColors.white,
                                          ),
                                        ),
                                      ),
                                    const SizedBox(width: 5),
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(4),
                                        ),
                                        backgroundColor:
                                        AppColors.primaryOpacityColor,
                                      ),
                                      icon: Icon(
                                        Icons.arrow_right_alt,
                                        color: Colors.black,
                                      ),
                                      onPressed: details.onStepContinue,
                                      label: Text(
                                        details.currentStep == 2
                                            ? AppStrings.go
                                            : AppStrings.next,
                                        style: TextStyle(
                                          color:
                                          AppColors.blackOpaqueColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                              },
                              elevation: 0,
                              type: StepperType.horizontal,
                              currentStep: claimProvider.currentStep,
                              onStepTapped: (step) =>
                                  claimProvider.setCurrentStep(step),
                              onStepContinue: () {
                                claimProvider.go(context);
                              },
                              onStepCancel: () {
                                if (claimProvider.currentStep == 0) {
                                  claimProvider.clearForm();
                                  context.pop();
                                }
                                if (claimProvider.currentStep > 0) {
                                  claimProvider.setCurrentStep(
                                    claimProvider.currentStep - 1,
                                  );
                                }
                              },
                              steps: [
                                _stepItem(
                                  AppStrings.chooseInstitution,
                                  claimProvider.currentStep == 0,
                                  ChoiceInstitution(
                                    chooseInstitution:
                                        claimProvider.setSelectedInstitution,
                                    institutions: claimProvider.institutions,
                                    selected: claimProvider.selectedInstitution,
                                  ),
                                  0,
                                  claimProvider.currentStep,
                                ),
                                _stepItem(
                                  AppStrings.identity,
                                  claimProvider.currentStep == 1,
                                  IdentityForm(
                                    formKey: claimProvider.formKeys[1],
                                    institutionItem:
                                        claimProvider.selectedInstitution !=
                                            null
                                        ? claimProvider.institutions
                                              .where(
                                                (i) =>
                                                    i.id ==
                                                    claimProvider
                                                        .selectedInstitution!
                                                        .id,
                                              )
                                              .first
                                        : null,
                                    removeInstitution:
                                        claimProvider.removeInstitution,
                                    remove: claimProvider.remove,
                                  ),
                                  1,
                                  claimProvider.currentStep,
                                ),

                                _stepItem(
                                  AppStrings.claim,
                                  claimProvider.currentStep == 2,
                                  ClaimForm(
                                    formKey: claimProvider.formKeys[2],
                                    institutionItem:
                                        claimProvider.selectedInstitution !=
                                            null
                                        ? claimProvider.institutions
                                              .where(
                                                (i) =>
                                                    i.id ==
                                                    claimProvider
                                                        .selectedInstitution!
                                                        .id,
                                              )
                                              .first
                                        : null,
                                    removeInstitution:
                                        claimProvider.removeInstitution,
                                    remove: claimProvider.remove,
                                  ),
                                  2,
                                  claimProvider.currentStep,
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
            ),
    );
  }
}

Step _stepItem(
  String title,
  bool active,
  Widget content,
  int index,
  int currentIndex,
) {
  return Step(
    stepStyle: StepStyle(
      errorColor: AppColors.red,
      connectorColor: AppColors.primaryColor,
      color: currentIndex > index
          ? AppColors.primaryColorVariant
          : AppColors.lightGray,
      indexStyle: currentIndex > index
          ? TextStyle(color: AppColors.white)
          : TextStyle(color: AppColors.blackOpaqueColor),
    ),
    title: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        title,
        style: TextStyle(fontSize: 12),
        overflow: TextOverflow.ellipsis,
      ),
    ),
    content: Padding(padding: EdgeInsets.only(top: 20), child: content),
    isActive: active,
  );
}
