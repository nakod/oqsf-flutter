import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_view.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';

class ClaimDetail extends StatelessWidget {
  const ClaimDetail({super.key});

  static String routeName = 'claim-detail';
  static String pathName = '/claim-detail';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 2,
        actionsPadding: EdgeInsets.symmetric(horizontal: 10),
        leading: IconButton(
          onPressed: (){
            context.go(ClaimView.pathName);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        centerTitle: false,
        actions: [Icon(Icons.logout, color: Colors.white)],
        title: Text(
          AppStrings.claimDetail,
          style: TextStyle(
            fontFamily: FontFamily.montserrat,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(child: Center(child: SingleChildScrollView())),
    );
  }
}
