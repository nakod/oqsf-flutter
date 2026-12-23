import 'package:animator/animator.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/account_model.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/signin_view.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_view.dart';
import 'package:oqsf_flutter_app/app/shared/components/buttons/elevation_button.dart';
import 'package:oqsf_flutter_app/app/shared/components/forms/input_form.dart';
import 'package:oqsf_flutter_app/app/utils/device/device.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:oqsf_flutter_app/app/core/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class ActivationView extends StatefulWidget {
  const ActivationView({Key? key}) : super(key: key);

  static String routeName = 'activation';
  static String pathName = '/activation';

  @override
  State<ActivationView> createState() => _ActivationViewState();
}

class _ActivationViewState extends State<ActivationView> {
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  FormState get form => key.currentState!;
  //late CheckModel model;
  final List<FocusNode> nodes = [
    FocusNode(),
    FocusNode(),
    FocusNode(),
    FocusNode(),
    FocusNode(),
    FocusNode(),
  ];

  final List<TextEditingController> editing = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];

  Future<void> verify() async {
    String code = editing.map((edit) => edit.text).join('');
    print(code);
    var authProvider = Provider.of<AuthProvider>(context, listen: false);
    authProvider.activationModel.code = code;
    if (form.validate() && code.isNotEmpty && int.parse(code) > 0){
      form.save();
      DeviceUtils.hideKeyboard(context);
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      /// Check user with information provide
      final response = await authProvider.check(context);
      if (response == false) {
        context.go(ClaimView.pathName);
      } else {
        DeviceUtils.showSnackBar('Code invalide', context);
      }
    }
  }


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var authProvider = Provider.of<AuthProvider>(context, listen: true);
    AccountModel? model = AccountModel.defaultFrom(authProvider.accountModel);
    authProvider.activationModel.code = '';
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
        title: Text(AppStrings.activationCode,style: TextStyle(
            fontFamily: FontFamily.montserrat,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white
        ),),
        leading: IconButton(
          onPressed: () {
            context.go(SigninView.pathName);
          },
          icon: Icon(Icons.arrow_back, color: AppColors.white),
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Animator<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              cycles: null,
              repeats: null,
              curve: Curves.easeInOut,
              duration: const Duration(seconds: 1),
              builder: (context, state, child) => Opacity(
                opacity: state.value,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        textAlign: TextAlign.center,
                         'Saisissez le code à 6 chiffres que nous avons envoyé à ${model.email} pour terminer votre connexion.',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.blackOpaqueColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            fontFamily: FontFamily.montserrat
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        AppStrings.activationCodeDescription,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      Center(
                        child: Form(
                          key: key,
                          child:   SizedBox(
                            height: 120,
                            child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: nodes.length,
                                itemBuilder: (context, index) {
                                  return _buildValidateCodeWidget(index);
                                }),
                          ),
                        ),
                      ),
                      Consumer<AuthProvider>(
                          builder: (context, authProvider, child) {
                            return  AnimatedContainer(
                              duration: const Duration(milliseconds: 600),
                              curve: Curves.easeInOut,
                              width: authProvider.isLoading! ? 100 : double.infinity,
                              height: authProvider.isLoading! ? 60 : 50,
                              constraints: BoxConstraints(
                                minWidth: authProvider.isLoading!
                                    ? 100
                                    : MediaQuery.of(context).size.width - 30,
                                maxWidth: authProvider.isLoading!
                                    ? 100
                                    : MediaQuery.of(context).size.width - 30,
                                minHeight: authProvider.isLoading! ? 60 : 40,
                                maxHeight: authProvider.isLoading! ? 60 : 50,
                              ),
                              child: ElevationButtonWidget(
                                onPressed: verify,
                                radius: 30,
                                elevation: 0,
                                text: AppStrings.send,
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
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildValidateCodeWidget(int index) {
    var authProvider = Provider.of<AuthProvider>(context, listen: false);
    var edit = editing[index];
    return Container(
      width: 50,
      height: 80,
      margin:  const EdgeInsets.all(4),
      decoration:  const BoxDecoration(
          shape: BoxShape.circle),
      child: InputFormWidget(
        controller: edit,
        centerText: TextAlign.center,
        filled: Colors.grey.shade200,
        fontSize: AppFontSize.large,
        hintText: '',
        maxLines: 1,
        isRequired: true,
        showAxteris: false,
        onValidate: (String? value) {
          if (value == null || value.isEmpty) {
            return '';
          }
          return null;
        },
        focusNode: nodes[index],
        onChange: (String? value){
          if (value == null || value.isEmpty) {
            return AppStrings.codeRequired;
          }
          editing[index].text = int.parse(value).toString();
          if(index < nodes.length - 1){
            FocusScope.of(context).requestFocus(nodes[index + 1]);
          }else{
            verify();
          }
        },
        textInputType: TextInputType.number,
        requestFocus: null,
      ),
    );
  }
}
