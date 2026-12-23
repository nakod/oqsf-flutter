import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:provider/provider.dart';

class ChoiceInstitution extends StatelessWidget {
  const ChoiceInstitution({
    super.key,
    required this.chooseInstitution,
    required this.institutions,
    required this.selected,
  });

  final void Function(Institution? value) chooseInstitution;
  final Institution? selected;

  final List<Institution> institutions;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var claimProvider = Provider.of<ClaimProvider>(context, listen: true);
    return SingleChildScrollView(
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            hint: Text(
              AppStrings.institutionCategoryPlaceholder,
              style: TextStyle(fontFamily: FontFamily.montserrat),
            ),
            value: claimProvider.institutionCategory,
            decoration: InputDecoration(
              hintText: AppStrings.institutionCategory,
              labelText: AppStrings.institutionCategory,
            ),
            icon: Icon(Icons.arrow_drop_down),
            isExpanded: true,
            items: claimProvider.institutionCategoryList.map((
              InstitutionCategory value,
            ) {
              return DropdownMenuItem<String>(
                value: value.id,
                child: Text(
                  value.description!,
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
              );
            }).toList(),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return '${AppStrings.institutionCategory} ${AppStrings.required}';
              }
              return null;
            },
            onSaved: (newValue) {
              claimProvider.institutionCategory = newValue!;
            },
            onChanged: (newValue) {
              claimProvider.institutionCategoryChange(newValue);
              claimProvider.institutionCategory = newValue;
            },
          ),

          if (claimProvider.institutionsFilter.isNotEmpty)
            const SizedBox(height: 30),

          if (claimProvider.institutionsFilter.isNotEmpty)
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                AppStrings.chooseInstitution_v2,
                textAlign: TextAlign.left,
                style: TextStyle(fontFamily: FontFamily.montserrat),
              ),
            ),

          if (claimProvider.institutionsFilter.isNotEmpty)
            const SizedBox(height: 30),

          if (claimProvider.institutionsFilter.isNotEmpty)
            SizedBox(
              height: 300,
              child: GridView.builder(
                itemCount: claimProvider.institutionsFilter.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 140,
                ),
                itemBuilder: (context, index) {
                  var institution = claimProvider.institutionsFilter[index];
                  return GestureDetector(
                    onTap: () {
                      chooseInstitution(institution);
                    },
                    child: _institutionItem(
                      institution.shortName,
                      Assets.images.png.oqsfLogo.image(),
                      selected != null &&
                          selected != null &&
                          selected!.id == institution.id,
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

Widget _institutionItem(dynamic title, dynamic logo, bool selected) {
  return Card(
    color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    elevation: 0,
    child: Stack(
      alignment: Alignment.center,
      children: [
        if (selected)
          Align(
            alignment: Alignment.topRight,
            child: Container(
              width: 30,
              height: 30,
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
              ),
              child: Center(child: Icon(Icons.check, color: Colors.white)),
            ),
          ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: ClipOval(child: logo),
            ),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(fontFamily: FontFamily.montserrat)),
          ],
        ),
      ],
    ),
  );
}
