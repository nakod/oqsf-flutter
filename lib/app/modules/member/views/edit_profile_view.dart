import 'package:flutter/material.dart';
import 'package:animator/animator.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/domain/claimer/claimer.dart';
import 'package:oqsf_flutter_app/app/shared/components/buttons/elevation_button.dart';
import 'package:provider/provider.dart';
import 'package:oqsf_flutter_app/app/core/providers/auth_provider.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/modules/member/widgets/image_with_icon.dart';
import 'package:oqsf_flutter_app/app/shared/components/forms/input_form.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';

const tFormHeight = 30.0;

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  static String routeName = 'edit-profile-view';
  static String pathName = '/edit-profile-view';

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {

  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    var authProvider = Provider.of<AuthProvider>(context, listen: true);
    var claimProvider = Provider.of<ClaimProvider>(context, listen: false);
    ClaimerEditModel model = ClaimerEditModel.defaultFrom(authProvider.accountModel);
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(
        leading: IconButton(
          onPressed: (){
            context.pop();
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          AppStrings.myInfo,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [],
      ),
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
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const ImageWithIcon(),
                      const SizedBox(height: 40),
                      /**/
                      Form(
                        key: _formKey,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8,
                              vertical: 10),
                          child: Column(
                            children: [
                              DropdownButtonFormField<String>(
                                value: model.gender,
                                decoration: InputDecoration(
                                  hintText: AppStrings.gender,
                                  labelText: AppStrings.gender,
                                ),
                                icon: Icon(Icons.arrow_drop_down),
                                isExpanded: true,
                                items: ['M','Mme'].map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(
                                      value,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: FontFamily.montserrat,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return '';
                                  }
                                  return null;
                                },
                                onSaved: (newValue){
                                  authProvider.editModel.gender = newValue!;
                                },
                                onChanged: (newValue) {
                                  authProvider.editModel.gender = newValue!;
                                },
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: InputFormWidget(
                                      showLabel: true,
                                      filled: AppColors.white,
                                      defaultValue: model.firstname,
                                      focusNode: null,
                                      initialValue: model.firstname,
                                      isRequired: true,
                                      showAxteris: true,
                                      fieldSubmit: (_) =>
                                          FocusScope.of(context).requestFocus(null),
                                      hintText: AppStrings.firstname,
                                      onValidate: (String? value) {
                                        if (value == null || value.isEmpty) {}
                                        return null;
                                      },
                                      onChange: (newValue){
                                        authProvider.editModel.firstname = newValue;
                                        authProvider.notifier();
                                      },
                                      textInputType: TextInputType.text,
                                      onSaved: (newValue) {
                                        authProvider.editModel.firstname = newValue;
                                      },
                                      requestFocus: null,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: InputFormWidget(
                                      showLabel: true,
                                      filled: AppColors.white,
                                      focusNode: null,
                                      defaultValue: model.lastname,
                                      initialValue: model.lastname,
                                      isRequired: true,
                                      showAxteris: true,
                                      fieldSubmit: (_) =>
                                          FocusScope.of(context).requestFocus(null),
                                      hintText: AppStrings.lastname,
                                      onValidate: (String? value) {
                                        if (value == null || value.isEmpty) {}
                                        return null;
                                      },
                                      onChange: (newValue){
                                        authProvider.editModel.lastname = newValue;
                                        authProvider.notifier();
                                      },
                                      textInputType: TextInputType.text,
                                      onSaved: (newValue) {
                                        authProvider.editModel.lastname = newValue;
                                      },
                                      requestFocus: null,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              InputFormWidget(
                                showLabel: true,
                                filled: AppColors.white,
                                focusNode: null,
                                initialValue: model.email,
                                defaultValue: model.email,
                                isRequired: true,
                                enabled: true,
                                showAxteris: true,
                                fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
                                hintText: AppStrings.email,
                                onValidate: (String? value) {
                                  if (value == null || value.isEmpty) {}
                                  return null;
                                },
                                textInputType: TextInputType.text,
                                onSaved: (newValue) {
                                  authProvider.editModel.email = newValue;
                                },
                                onChange: (newValue){
                                  authProvider.editModel.email = newValue;
                                  authProvider.notifier();
                                },
                                requestFocus: null,
                              ),
                              const SizedBox(height: 10),
                              InputFormWidget(
                                showLabel: true,
                                filled: AppColors.white,
                                focusNode: null,
                                defaultValue: model.phone,
                                initialValue: model.phone,
                                isRequired: true,
                                showAxteris: true,
                                fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
                                hintText: AppStrings.phoneNumber,
                                onValidate: (String? value) {
                                  if (value == null || value.isEmpty) {}
                                  return null;
                                },
                                textInputType: TextInputType.text,
                                onSaved: (newValue) {
                                  authProvider.editModel.phone = newValue;
                                },
                                onChange: (newValue){
                                  authProvider.editModel.phone = newValue;
                                  return null;
                                },
                                requestFocus: null,
                              ),
                              const SizedBox(height: 25),
                             /* DropdownButtonFormField<String>(
                                value: authProvider.editModel.cardIdType,
                                decoration: InputDecoration(
                                  hintText: AppStrings.typeOfId,
                                  labelText: AppStrings.typeOfId,
                                ),
                                icon: Icon(Icons.arrow_drop_down),
                                isExpanded: true,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return '';
                                  }
                                  return null;
                                },
                                items: claimProvider.cardIdTypes.map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(
                                      value,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: FontFamily.montserrat,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onSaved: (newValue){
                                  authProvider.editModel.cardIdType = newValue;
                                },
                                onChanged: (newValue) {
                                  claimProvider.claimAdd.typeOfId = newValue;
                                  claimProvider.notifier();
                                },
                              ),*/
                              /*const SizedBox(height: 10),
                              InputFormWidget(
                                showLabel: true,
                                filled: AppColors.white,
                                focusNode: null,
                                defaultValue: model.cardIdNumber,
                                initialValue: model.cardIdNumber,
                                isRequired: true,
                                showAxteris: true,
                                fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
                                hintText: AppStrings.cni,
                                onValidate: (String? value) {
                                  if (value == null || value.isEmpty) {}
                                  return null;
                                },
                                textInputType: TextInputType.text,
                                onSaved: (newValue) {
                                  authProvider.editModel.cardIdNumber = newValue;
                                },
                                requestFocus: null,
                              ),*/
                              const SizedBox(height: 10),
                              InputFormWidget(
                                maxLines: 2,
                                showLabel: true,
                                filled: AppColors.white,
                                focusNode: null,
                                defaultValue: model.address,
                                initialValue: model.address,
                                isRequired: true,
                                showAxteris: true,
                                fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
                                hintText: AppStrings.address,
                                onValidate: (String? value) {
                                  if (value == null || value.isEmpty) {}
                                  return null;
                                },
                                textInputType: TextInputType.text,
                                onSaved: (newValue) {
                                  authProvider.editModel.address = newValue;
                                },
                                onChange: (newValue){
                                  authProvider.editModel.address = newValue;
                                },
                                requestFocus: null,
                              ),
                              const SizedBox(height: AppFontSize.xxxLarge),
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
                                        onPressed: (){
                                            authProvider.update(context, _formKey);
                                        },
                                        radius: 30,
                                        elevation: 0,
                                        text: AppStrings.update,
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
                      )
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
}
