import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';

class AppBarSharing {
  PreferredSizeWidget display(
    String title,
    List<Widget> actions,
    IconData? leading, [
    Color backgroundColor = AppColors.primaryColor,
    double paddingHorizontal = 10.0,
  ]) {
    return AppBar(
      actionsPadding: EdgeInsets.symmetric(horizontal: paddingHorizontal),
      leading: leading != null ? Icon(leading, color: Colors.white) : null,
      title: Text(
        title,
        style: TextStyle(
          fontFamily: FontFamily.montserrat,
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      backgroundColor: backgroundColor,
      actions: actions,
    );
  }
}
