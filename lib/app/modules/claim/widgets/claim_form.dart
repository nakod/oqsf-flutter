import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/modules/claim/widgets/institution_selected.dart';
import 'package:oqsf_flutter_app/app/shared/components/forms/input_form.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:provider/provider.dart';

class ClaimForm extends StatefulWidget {
  const ClaimForm({
    super.key,
    required this.formKey,
    required this.institutionItem,
    required this.removeInstitution,
    required this.remove,
  });

  final GlobalKey<FormState> formKey;
  final Institution? institutionItem;
  final VoidCallback removeInstitution;
  final bool remove;

  @override
  State<ClaimForm> createState() => _ClaimFormState();
}

class _ClaimFormState extends State<ClaimForm> {
  TextEditingController _dateController = TextEditingController();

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
      String formattedDate = pickedDate.toIso8601String();
      setState(() {
        _dateController.text = formattedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var claimProvider = Provider.of<ClaimProvider>(context, listen: true);
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          if (!widget.remove && widget.institutionItem != null)
            InstitutionSelected(
              institutionItem: widget.institutionItem!,
              remove: widget.removeInstitution,
            ),
          const SizedBox(height: 20),
          /* DropdownButtonFormField<dynamic>(
            isExpanded: true,
            value: claimProvider.,
            decoration: InputDecoration(
              hintText: AppStrings.institutionCategory,
              labelText: AppStrings.institutionCategory,
            ),
            icon: Icon(Icons.arrow_drop_down),
            items: institutionTypeList.map((String value) {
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
            onChanged: (newValue) {
              setState(() {
                institutionTypeSelected = newValue!;
              });
            },
          ),
          const SizedBox(height: 20),*/
          /*  DropdownButtonFormField<String>(
            value: institutionSelected,
            decoration: InputDecoration(
              hintText: AppStrings.institution,
              labelText: AppStrings.institution,
            ),
            icon: Icon(Icons.arrow_drop_down),
            isExpanded: true,
            items: institutions.map((String value) {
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
            onChanged: (newValue) {
              setState(() {
                institutionSelected = newValue!;
              });
            },
          ),
          const SizedBox(height: 20),*/
          DropdownButtonFormField<String>(
            value: claimProvider.claimAdd.customer_relationship_id,
            decoration: InputDecoration(
              hintText: AppStrings.relationship,
              labelText: AppStrings.relationship,
            ),
            icon: Icon(Icons.arrow_drop_down),
            isExpanded: true,
            hint: Text(
              AppStrings.relationshipPlaceholder,
              style: TextStyle(fontFamily: FontFamily.montserrat),
            ),
            items: claimProvider.customerRelationships.map((
              CustomerRelationship value,
            ) {
              return DropdownMenuItem<String>(
                value: value.id,
                child: Text(
                  value.name!,
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
              );
            }).toList(),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.relationship} ${AppStrings.required}';
              }
              return null;
            },
            onChanged: (newValue) {
              claimProvider.claimAdd.customer_relationship_id = newValue;
            },
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            value: claimProvider.claimAdd.claim_category_id,
            decoration: InputDecoration(
              hintText: AppStrings.claimCategory,
              labelText: AppStrings.claimCategory,
            ),
            hint: Text(
              AppStrings.claimCategoryPlaceholder,
              style: TextStyle(fontFamily: FontFamily.montserrat),
            ),
            icon: Icon(Icons.arrow_drop_down),
            isExpanded: true,
            items: claimProvider.claimCategories.map((ClaimCategory value) {
              return DropdownMenuItem<String>(
                value: value.id,
                child: Text(
                  value.label!,
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
              );
            }).toList(),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.claimCategory} ${AppStrings.required}';
              }
              return null;
            },
            onChanged: (newValue) {
              claimProvider.claimAdd.claim_category_id = newValue;
              claimProvider.loadClaimObjectByCategory(newValue);
            },
          ),
          const SizedBox(height: 25),
          DropdownButtonFormField<String>(
            value: claimProvider.claimAdd.claim_object_id,
            decoration: InputDecoration(
              hintText: AppStrings.claimObjet,
              labelText: AppStrings.claimObjet,
            ),
            icon: Icon(Icons.arrow_drop_down),
            isExpanded: true,
            hint: Text(
              AppStrings.claimObjectPlaceholder,
              style: TextStyle(fontFamily: FontFamily.montserrat),
            ),
            items: claimProvider.claimObjetsList.map((ClaimObject value) {
              return DropdownMenuItem<String>(
                value: value.id,
                child: Text(
                  value.label!,
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
              );
            }).toList(),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.claimObjet} ${AppStrings.required}';
              }
              return null;
            },
            onChanged: (newValue) {
              claimProvider.claimAdd.claim_object_id = newValue;
            },
          ),
          const SizedBox(height: 15),
          InputFormWidget(
            showLabel: true,
            filled: AppColors.white,
            focusNode: null,
            initialValue: claimProvider.claimAdd.amountInvolded,
            isRequired: false,
            showAxteris: true,
            errorText: '${AppStrings.claimObjet} ${AppStrings.required}',

            fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
            hintText: AppStrings.amountDisputedPlaceholder,
            onValidate: (String? value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.claimObjet} ${AppStrings.required}';
              }
              return null;
            },
            textInputType: TextInputType.number,
            onSaved: (newValue) {
              claimProvider.claimAdd.amountInvolded = newValue;
            },
            onChange: (newValue) {
              claimProvider.claimAdd.amountInvolded = newValue;
            },
            requestFocus: null,
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            value: claimProvider.claimAdd.amountCurrency,
            decoration: InputDecoration(
              hintText: AppStrings.currency,
              labelText: AppStrings.currency,
            ),
            icon: Icon(Icons.arrow_drop_down),
            hint: Text(
              AppStrings.amountCurrencyPlaceholder,
              style: TextStyle(fontFamily: FontFamily.montserrat),
            ),
            isExpanded: true,
            items: claimProvider.currencies.map((Currency value) {
              return DropdownMenuItem<String>(
                value: value.slug,
                child: Text(
                  value.name!.toUpperCase(),
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
              );
            }).toList(),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.currency} ${AppStrings.required}';
              }
              return null;
            },
            onChanged: (newValue) {
              claimProvider.claimAdd.amountCurrency = newValue;
            },
          ),
          const SizedBox(height: 20),
          InputFormWidget(
            maxLines: 1,
            showLabel: true,
            filled: AppColors.white,
            focusNode: null,
            initialValue: claimProvider.claimAdd.account_number,
            isRequired: false,
            errorText: '${AppStrings.account_number} ${AppStrings.required}',

            showAxteris: true,
            fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
            hintText: AppStrings.account_numberPlaceholder,
            onValidate: (String? value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.account_number} ${AppStrings.required}';
              }
              return null;
            },
            textInputType: TextInputType.text,
            onSaved: (newValue) {
              claimProvider.claimAdd.account_number = newValue;
            },
            onChange: (newValue) {
              claimProvider.claimAdd.account_number = newValue;
            },
            requestFocus: null,
          ),
          const SizedBox(height: 25),
          DropdownButtonFormField<String>(
            value: claimProvider.claimAdd.response_channel,
            decoration: InputDecoration(
              hintText: AppStrings.responseChannel,
              labelText: AppStrings.responseChannel,
            ),
            icon: Icon(Icons.arrow_drop_down),
            hint: Text(
              AppStrings.responseChannelPlaceholder,
              style: TextStyle(fontFamily: FontFamily.montserrat),
            ),
            isExpanded: true,
            items: claimProvider.channelResponse.map((Channel value) {
              return DropdownMenuItem<String>(
                value: value.slug,
                child: Text(
                  value.label!.toUpperCase(),
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
              );
            }).toList(),
            onChanged: (newValue) {
              claimProvider.claimAdd.response_channel = newValue;
            },
          ),
          const SizedBox(height: 15),
          InputFormWidget(
            showLabel: true,
            enabled: true,
            controller: _dateController,
            filled: AppColors.white,
            focusNode: null,
            errorText: '${AppStrings.eventOccuredAt} ${AppStrings.required}',
            onTap: _pickDate,
            isRequired: true,
            showAxteris: true,
            fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
            hintText: AppStrings.eventOccuredAtPlaceholder,
            onValidate: (String? value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.eventOccuredAt} ${AppStrings.required}';
              }
              return null;
            },
            textInputType: TextInputType.text,
            onSaved: (newValue) {
              claimProvider.claimAdd.event_occured_At = _dateController.text;
            },
            onChange: (newValue) {
              claimProvider.claimAdd.event_occured_At = _dateController.text;
            },
            requestFocus: null,
          ),
          const SizedBox(height: 15),
          InputFormWidget(
            showLabel: true,
            defaultValue: claimProvider.claimAdd.branch,
            enabled: true,
            filled: AppColors.white,
            errorText: '${AppStrings.eventWhereAt} ${AppStrings.required}',

            focusNode: null,
            initialValue: claimProvider.claimAdd.branch,
            isRequired: true,
            showAxteris: true,
            fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
            hintText: AppStrings.eventWhereAtPlaceholder,
            onValidate: (String? value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.eventWhereAt} ${AppStrings.required}';
              }
              return null;
            },
            onChange: (newValue) {
              claimProvider.claimAdd.branch = newValue;
            },
            textInputType: TextInputType.text,
            onSaved: (newValue) {
              claimProvider.claimAdd.branch = newValue;
            },
            requestFocus: null,
          ),
          const SizedBox(height: 15),
          InputFormWidget(
            maxLines: 3,
            showLabel: true,
            filled: AppColors.white,
            focusNode: null,
            errorText: '${AppStrings.description} ${AppStrings.required}',

            initialValue: claimProvider.claimAdd.description,
            isRequired: true,
            showAxteris: true,
            fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
            hintText: AppStrings.description,
            onValidate: (String? value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.description} ${AppStrings.required}';
              }
              return null;
            },
            textInputType: TextInputType.text,
            onSaved: (newValue) {
              claimProvider.claimAdd.description = newValue;
              claimProvider.notifier();
            },
            onChange: (newValue) {
              claimProvider.claimAdd.description = newValue;
            },
            requestFocus: null,
          ),
          const SizedBox(height: 15),
          InputFormWidget(
            maxLines: 3,
            showLabel: true,
            filled: AppColors.white,
            focusNode: null,
            initialValue: claimProvider.claimAdd.exceptation,
            isRequired: false,
            showAxteris: true,
            errorText: '${AppStrings.expectation} ${AppStrings.required}',

            fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
            hintText: AppStrings.exceptationPlaceholder,
            onValidate: (String? value) {
              if (value == null || value.isEmpty) {}
              return '';
            },
            textInputType: TextInputType.text,
            onSaved: (newValue) {
              claimProvider.claimAdd.exceptation = newValue;
            },
            onChange: (newValue) {
              claimProvider.claimAdd.exceptation = newValue;
            },
            requestFocus: null,
          ),

          Column(
            children: [
              /* Padding(
                padding: const EdgeInsets.symmetric(vertical: 1.0),
                child: GestureDetector(
                  onTap: () {
                    claimProvider.takePictures(ImageSource.gallery);
                  },
                  child: ListTile(
                    contentPadding: null,
                    title: Text(
                      AppStrings.takePhoto,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      softWrap: false,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontFamily: FontFamily.montserrat,
                      ),
                    ),
                    trailing: Icon(
                      Icons.camera,
                      color: AppColors.primaryColor,
                      size: 23,
                    ),
                  ),
                ),
              ),
              claimProvider.filePickedList.isEmpty
                  ? Container()
                  : Stack(
                      children: <Widget>[
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          width: 100,
                          height: 100,
                          child: Image.file(
                            claimProvider.filePickedList[0],
                            fit: BoxFit.fill,
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: IconButton(
                            icon: Icon(
                              Icons.close,
                              color: AppColors.primaryColor,
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),*/
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 1.0),
                child: GestureDetector(
                  onTap: () {
                    claimProvider.files.isNotEmpty
                        ? claimProvider.showFiles(context, claimProvider.files)
                        : claimProvider.pickMultipleFiles(context);
                  },
                  child: ListTile(
                    contentPadding: null,
                    title: Text(
                      claimProvider.files.isNotEmpty
                          ? AppStrings.showFiles
                          : AppStrings.takeFiles,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      softWrap: false,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontFamily: FontFamily.montserrat,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (claimProvider.files.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              claimProvider.pickMultipleFiles(context);
                            },
                            child: Icon(
                              Icons.attach_file,
                              color: AppColors.primaryColor,
                              size: 23,
                            ),
                          ),

                        if(claimProvider.files.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              claimProvider.showFiles(context,claimProvider.files);
                            },
                            child: Icon( Icons.remove_red_eye,
                              color: AppColors.primaryColorVariant,
                              size: 23,
                            ),
                          ),
                      ],
                    ),
                    ),
                  ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
