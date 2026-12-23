import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/account_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart'  as ClaimPackage;
import 'package:oqsf_flutter_app/app/core/providers/auth_provider.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/modules/claim/widgets/institution_selected.dart';
import 'package:oqsf_flutter_app/app/shared/components/forms/input_form.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:provider/provider.dart';

class IdentityForm extends StatefulWidget {
  const IdentityForm({
    super.key,
    required this.formKey,
    required this.institutionItem,
    required this.removeInstitution,
    required this.remove,
  });

  final GlobalKey<FormState> formKey;
  final ClaimPackage.Institution? institutionItem;
  final VoidCallback removeInstitution;
  final bool remove;

  @override
  State<IdentityForm> createState() => _StateIdentityForm();
}

class _StateIdentityForm extends State<IdentityForm> {
  TextEditingController _dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      String formattedDate = DateFormat('dd/MM/yyyy').format(pickedDate);
      setState(() {
        _dateController.text = formattedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var claimProvider = Provider.of<ClaimProvider>(context, listen: true);
    var authProvider = Provider.of<AuthProvider>(context, listen: true);

    AccountModel? model = AccountModel.defaultFrom(authProvider.accountModel);
    return Form(
      key: widget.formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
        child: Column(
          children: [
            if (widget.institutionItem != null)
              InstitutionSelected(
                institutionItem: widget.institutionItem!,
                remove: widget.removeInstitution,
              ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              hint: Text(AppStrings.genrePlaceholder,style: TextStyle(
                fontFamily: FontFamily.montserrat
              ),),
              value: model.gender ?? claimProvider.claimAdd.gender,
              decoration: InputDecoration(
                hintText: AppStrings.gender,
                labelText: AppStrings.gender,
              ),
              icon: Icon(Icons.arrow_drop_down),
              isExpanded: true,
              items: ['M', 'Mme'].map((String value) {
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
                  return '${AppStrings.gender} ${AppStrings.required}';
                }
                return null;
              },
              onSaved: (newValue) {
                claimProvider.claimAdd.gender = newValue!;
              },
              onChanged: (newValue) {
                claimProvider.claimAdd.gender = newValue!;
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
                    errorText: '${AppStrings.firstname} ${AppStrings.required}',
                    focusNode: null,
                    initialValue: claimProvider.claimAdd.firstname,
                    isRequired: true,
                    showAxteris: true,
                    fieldSubmit: (_) =>
                        FocusScope.of(context).requestFocus(null),
                    hintText: AppStrings.firstnamePlaceholder,
                    onValidate: (String? value) {
                      if (value == null || value.isEmpty) {
                        return '${AppStrings.firstname} ${AppStrings.required}';
                      }
                      return null;
                    },
                    onChange: (newValue) {
                      claimProvider.claimAdd.firstname = newValue;
                      claimProvider.notifier();
                    },
                    textInputType: TextInputType.text,
                    onSaved: (newValue) {
                      claimProvider.claimAdd.firstname = newValue;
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
                    initialValue: claimProvider.claimAdd.lastname,
                    isRequired: true,
                    showAxteris: true,
                    errorText: '${AppStrings.lastname} ${AppStrings.required}',
                    fieldSubmit: (_) =>
                        FocusScope.of(context).requestFocus(null),
                    hintText: AppStrings.lastnamePlaceholder,
                    onValidate: (String? value) {
                      if (value == null || value.isEmpty) {
                        return '${AppStrings.lastname} ${AppStrings.required}';
                      }
                      return null;
                    },
                    onChange: (newValue) {
                      claimProvider.claimAdd.lastname = newValue;
                      claimProvider.notifier();
                    },
                    textInputType: TextInputType.text,
                    onSaved: (newValue) {
                      claimProvider.claimAdd.lastname = newValue;
                    },
                    requestFocus: null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            InputFormWidget(
              showLabel: true,
              enabled: true,
              controller: _dateController,
              filled: AppColors.white,
              focusNode: null,
              onTap: _pickDate,
              isRequired: true,
              errorText: '${AppStrings.dateOfBirthPlaceholder} ${AppStrings.required}',

              showAxteris: true,
              fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
              hintText: AppStrings.dateOfBirthPlaceholder,
              onValidate: (String? value) {
                if (value == null || value.isEmpty) {
                  return '${AppStrings.dateOfBirth} ${AppStrings.required}';
                }
                return null;
              },
              textInputType: TextInputType.text,
              onSaved: (newValue) {
                claimProvider.claimAdd.dateOfBirth = newValue;
              },
              onChange: (newValue) {
                claimProvider.claimAdd.dateOfBirth = newValue;
              },
              requestFocus: null,
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              padding: EdgeInsets.zero,
              value: null,
              decoration: InputDecoration(
                hintText: AppStrings.education,
                labelText: AppStrings.education,
                errorStyle: TextStyle(height: 0),
              ),
              hint: Text(AppStrings.educationPlaceholder,style: TextStyle(
                  fontFamily: FontFamily.montserrat
              ),),
              icon: Icon(Icons.arrow_drop_down),
              isExpanded: true,
              items: claimProvider.educations.map((String value) {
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
                  return '${AppStrings.education} ${AppStrings.required}';
                }
                return null;
              },
              onSaved: (newValue) {
                claimProvider.claimAdd.education = newValue!;
              },
              onChanged: (newValue) {
                claimProvider.claimAdd.education = newValue!;
              },
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: model.cardIdType ?? claimProvider.claimAdd.typeOfId,
              decoration: InputDecoration(
                hintText: AppStrings.typeOfId,
                labelText: AppStrings.typeOfId,
              ),
              hint: Text(AppStrings.typeofIdPlaceholder,style: TextStyle(
                  fontFamily: FontFamily.montserrat
              ),),
              icon: Icon(Icons.arrow_drop_down),
              isExpanded: true,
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
              onSaved: (newValue) {
                claimProvider.claimAdd.typeOfId = newValue;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '${AppStrings.typeOfId} ${AppStrings.required}';
                }
                return null;
              },
              onChanged: (newValue) {
                claimProvider.claimAdd.typeOfId = newValue;
                claimProvider.notifier();
              },
            ),
            const SizedBox(height: 10),
            InputFormWidget(
              showLabel: true,
              filled: AppColors.white,
              focusNode: null,
              errorText: '${AppStrings.cniPlaceholder} ${AppStrings.required}',
              defaultValue: model.cardIdNumber,
              initialValue: claimProvider.claimAdd.idNumber,
              isRequired: true,
              showAxteris: true,
              fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
              hintText: AppStrings.cniPlaceholder,
              onValidate: (String? value) {
                if (value == null || value.isEmpty) {
                  return '${AppStrings.cni} ${AppStrings.required}';
                }
                return null;
              },
              textInputType: TextInputType.text,
              onSaved: (newValue) {
                claimProvider.claimAdd.idNumber = newValue;
              },
              requestFocus: null,
            ),
            if (claimProvider.claimAdd.typeOfId != null)
              const SizedBox(height: 12),
            if (claimProvider.claimAdd.typeOfId != null)
              ListTile(
                contentPadding: null,
                title: Text(
                  claimProvider.rectoFile != null
                      ? AppStrings.seeRecto
                      : AppStrings.takeRecto,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                  style: TextStyle(
                    color: AppColors.blackOpaqueColor,
                    fontSize: 15,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
                trailing: Row(
                mainAxisSize: MainAxisSize.min,
                  children: [
                    if (claimProvider.rectoFile != null)
                       GestureDetector(
                          onTap: () {
                            claimProvider.rectoFile = null;
                            claimProvider.notifier();
                          },
                          child: Icon(
                            Icons.delete_forever,
                            color: AppColors.red,
                            size: 23,
                          ),
                        ),
                    GestureDetector(
                      onTap: () {
                        claimProvider.rectoFile != null
                            ? claimProvider.showFile(
                          context,
                          claimProvider.rectoFile!,
                        )
                            : claimProvider.pickRectoOrVerso(context, true);
                      },
                      child: Icon(
                        claimProvider.rectoFile != null
                            ? Icons.remove_red_eye
                            : Icons.upload,
                        color: AppColors.primaryColorVariant,
                        size: 23,
                      ),
                    ),

                  ],
                ),
              ),

            if (claimProvider.claimAdd.typeOfId != null &&
                claimProvider.claimAdd.typeOfId != AppStrings.passeport)
              ListTile(
                contentPadding: null,
                title: Text(
                  claimProvider.versoFile != null
                      ? AppStrings.seeVerso
                      : AppStrings.takeVerso,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                  style: TextStyle(
                    color: AppColors.blackOpaqueColor,
                    fontSize: 15,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                      if (claimProvider.versoFile != null)
                        GestureDetector(
                          onTap: () {
                            claimProvider.versoFile = null;
                            claimProvider.notifier();
                          },
                          child: Icon(
                            Icons.delete_forever,
                            color: Colors.red,
                            size: 23,
                          ),
                        ),
                      GestureDetector(
                        onTap: () {
                          claimProvider.versoFile != null
                              ? claimProvider.showFile(
                                  context,
                                  claimProvider.versoFile!,
                                )
                              : claimProvider.pickRectoOrVerso(context, false);
                        },
                        child: Icon(
                          claimProvider.versoFile != null
                              ? Icons.remove_red_eye
                              : Icons.upload,
                          color: AppColors.primaryColorVariant,
                          size: 23,
                        ),
                      ),



                  ],
                ),
              ),

            const SizedBox(height: 5),
            InputFormWidget(
              maxLines: 2,
              showLabel: true,
              filled: AppColors.white,
              focusNode: null,
              defaultValue: model.address,
              initialValue: claimProvider.claimAdd.address,
              isRequired: true,
              showAxteris: true,
              fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
              hintText: AppStrings.addressPlaceholder,
              onValidate: (String? value) {
                if (value == null || value.isEmpty) {}
                return null;
              },
              textInputType: TextInputType.text,
              onSaved: (newValue) {
                claimProvider.claimAdd.address = newValue;
              },
              onChange: (newValue) {
                claimProvider.claimAdd.address = newValue;
              },
              requestFocus: null,
            ),

            const SizedBox(height: 10),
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
                claimProvider.claimAdd.email = newValue;
              },
              onChange: (newValue) {
                claimProvider.claimAdd.email = newValue;
                claimProvider.notifier();
              },
              requestFocus: null,
            ),
            const SizedBox(height: 10),
            InputFormWidget(
              showLabel: true,
              filled: AppColors.white,
              focusNode: null,
              defaultValue: model.phone,
              initialValue: claimProvider.claimAdd.phone,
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
                claimProvider.claimAdd.phone = newValue;
              },
              onChange: (newValue) {
                claimProvider.claimAdd.phone = newValue;
                return null;
              },
              requestFocus: null,
            ),
          ],
        ),
      ),
    );
  }
}
