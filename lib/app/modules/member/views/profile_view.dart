import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/providers/auth_provider.dart';

import 'package:oqsf_flutter_app/app/modules/claim/views/claim_view.dart';
import 'package:oqsf_flutter_app/app/modules/member/views/edit_profile_view.dart';
import 'package:oqsf_flutter_app/app/modules/member/widgets/image_with_icon.dart';
import 'package:oqsf_flutter_app/app/modules/member/widgets/widget_menu.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  static String routeName = 'profil-view';
  static String pathName = '/profil-view';

  @override
  Widget build(BuildContext context) {
    var authProvider = Provider.of<AuthProvider>(context, listen: true);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: (){
            context.go(ClaimView.pathName);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          '',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              /// -- IMAGE with ICON
              const ImageWithIcon(),
              const SizedBox(height: 20),
              Text('${authProvider.accountModel!.firstname} ${authProvider.accountModel!.lastname}', style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
                fontFamily: FontFamily.montserrat
              ) ),
              const SizedBox(height: 4),
              Text('${authProvider.accountModel!.email}', style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  fontFamily: FontFamily.montserrat
              ) ),

              const Divider(),
              const SizedBox(height: 40),
              /// -- MENU
              ProfileMenuWidget(
                title: AppStrings.myInfo,
                textColor: AppColors.blackOpaqueColor,
                iconColor: AppColors.primaryColor,
                icon: Icons.account_circle_rounded,
                onPress: () => {
                  context.push(EditProfileView.pathName)
                },
              ),
              const Divider(),
              ProfileMenuWidget(
                title: AppStrings.logout,
                textColor: Colors.red,
                icon: Icons.logout,
                iconColor: Colors.red,
                endIcon: false,
                onPress: () {
                  authProvider.logout(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
