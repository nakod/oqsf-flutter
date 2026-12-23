import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';

class InstitutionSelected extends StatelessWidget {
  const InstitutionSelected({super.key,required this.institutionItem,
  required this.remove});
  
  final Institution institutionItem;
  final VoidCallback remove;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
          leading: CircleAvatar(
            child: ClipOval(
              child: Assets.images.png.oqsfLogo.image()
            ),
          ),
          title: Text(institutionItem.shortName!),
          trailing:  IconButton(icon: Icon(Icons.clear,size: 20),color: AppColors.primaryColor,
          onPressed: remove,),
        ),
      ),
    );
  }
}
