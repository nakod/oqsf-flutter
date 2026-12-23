import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:provider/provider.dart';

class FilesForm extends StatefulWidget {
  const FilesForm({super.key, required this.formKey});
  final GlobalKey<FormState> formKey;
  @override
  State<FilesForm> createState() => _FilesFormState();
}

class _FilesFormState extends State<FilesForm> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ClaimProvider>(
      builder: (_, _, child) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: GestureDetector(
                onTap: () {},
                child: ListTile(
                  title: Text(
                    AppStrings.takePhoto,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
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
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: GestureDetector(
                onTap: () {},
                child: ListTile(
                  title: Text(
                    AppStrings.takeFiles,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
                      fontFamily: FontFamily.montserrat,
                    ),
                  ),
                  trailing: Icon(
                    Icons.attach_file,
                    color: AppColors.primaryColor,
                    size: 23,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
