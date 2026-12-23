import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:provider/provider.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';

class ClaimHistory extends StatelessWidget {
  const ClaimHistory({super.key});

  static String routeName = 'claim-history';
  static String pathName = '/claim-history';

  @override
  Widget build(BuildContext context) {
    var claimProvider = Provider.of<ClaimProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: AppColors.white),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF15383C), Color(0xFF11845A)],
            ),
          ),
        ),
        title: Text(
          AppStrings.claimHistory,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 19,
            fontWeight: FontWeight.w600,
            fontFamily: FontFamily.montserrat,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Center(
                child: SizedBox(
                  height: 100,
                  width: 100,
                  child: CircleAvatar(
                    child: ClipOval(child: Assets.images.png.logoTwo.image()),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                constraints: BoxConstraints(minHeight: 120),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF15383C), Color(0xFF11845A)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text.rich(
                      textAlign: TextAlign.start,
                      style: const TextStyle(color: AppColors.white),
                      TextSpan(
                        children: [
                          TextSpan(
                            text: AppStrings.folderNumber,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  color: AppColors.white,
                                  fontSize: 12,
                                  fontFamily: FontFamily.montserrat,
                                ),
                          ),
                          TextSpan(text: ' : '),
                          TextSpan(
                            text: claimProvider.claimDetail!.reference,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontFamily: FontFamily.montserrat,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Text.rich(
                      textAlign: TextAlign.start,
                      style: const TextStyle(color: AppColors.blackOpaqueColor),
                      TextSpan(
                        children: [
                          TextSpan(
                            text: AppStrings.etablissement,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  color: AppColors.white,
                                  fontSize: 12,
                                  fontFamily: FontFamily.montserrat,
                                ),
                          ),
                          TextSpan(text: ' : '),
                          TextSpan(
                            text: claimProvider
                                .claimDetail!
                                .institution!
                                .shortName,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontFamily: FontFamily.montserrat,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Text.rich(
                      textAlign: TextAlign.start,
                      style: const TextStyle(color: AppColors.blackOpaqueColor),
                      TextSpan(
                        children: [
                          TextSpan(
                            text: AppStrings.claimObjet,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  color: AppColors.white,
                                  fontSize: 12,
                                  fontFamily: FontFamily.montserrat,
                                ),
                          ),
                          TextSpan(text: ' : '),
                          TextSpan(
                            text: claimProvider.claimDetail!.claimObject!.label,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontFamily: FontFamily.montserrat,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Text.rich(
                      textAlign: TextAlign.start,
                      style: const TextStyle(color: AppColors.blackOpaqueColor),
                      TextSpan(
                        children: [
                          TextSpan(
                            text: AppStrings.receiveDate,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  color: AppColors.white,
                                  fontSize: 12,
                                  fontFamily: FontFamily.montserrat,
                                ),
                          ),
                          TextSpan(text: ' : '),
                          TextSpan(
                            text: claimProvider.claimDetail!.createdAt!
                                .toString(),
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontFamily: FontFamily.montserrat,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 500,
                child: ListView(
                  children: [
                    /*  menuItem(
                      Icons.person,
                      AppStrings.client,
                      AppStrings.clientDescription,
                      true,
                      _clientWidget(claimProvider.claimDetail),
                    ),*/
                    menuItem(
                      Icons.assignment,
                      AppStrings.claim,
                      AppStrings.claimDescription,
                      false,
                      _claimWidget(claimProvider.claimDetail),
                    ),
                    menuItem(
                      Icons.attach_file,
                      AppStrings.attach_file,
                      AppStrings.attach_fileDescription,
                      false,
                      _fileWidget(claimProvider.claimDetail),
                    ),
                    menuItem(
                      Icons.checklist,
                      AppStrings.checklist,
                      AppStrings.checklistDescription,
                      false,
                      _historyWidget(claimProvider.claimDetail),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _row(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 20),
    child: Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              fontFamily: FontFamily.montserrat,
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Text(
            value,
            style: TextStyle(fontFamily: FontFamily.montserrat),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    ),
  );
}

Widget _fileWidget(ClaimDetail? claimDetail) {
  if (claimDetail!.attachments != null && claimDetail.attachments!.isEmpty) {
    return SizedBox(
      height: 100,
      child: Center(
        child: Text(
          AppStrings.noFiles,
          style: TextStyle(
            color: Colors.black,
            fontFamily: FontFamily.montserrat,
          ),
        ),
      ),
    );
  }
  return SizedBox(
    height: 300,
    child: ListView(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      children: claimDetail!.attachments!
          .map((toElement) => _row('Fichier', ''))
          .toList(),
    ),
  );
}

Widget _clientWidget(ClaimDetail? claimDetail) {
  return SizedBox(
    height: 300,
    child: ListView(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      children: [
        _row(AppStrings.firstname, claimDetail!.claimer!.firstname ?? ''),
        _row(AppStrings.lastname, claimDetail.claimer!.firstname ?? ''),
        _row(AppStrings.email, claimDetail.claimer!.email ?? ''),
        _row(AppStrings.phoneNumber, claimDetail.claimer!.phone ?? ''),
        _row(AppStrings.address, claimDetail.claimer!.address ?? ''),
        _row(AppStrings.education, claimDetail.claimer!.education ?? ''),
        _row(AppStrings.typeOfId, claimDetail.claimer!.cardIdType ?? ''),
        _row(
          AppStrings.account_number,
          claimDetail.claimer!.cardIdNumber ?? '',
        ),
      ],
    ),
  );
}

Widget _claimWidget(ClaimDetail? claimDetail) {
  return SizedBox(
    height: 300,
    child: ListView(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      children: [
        _row(AppStrings.claimObjet, claimDetail!.claimObject!.label ?? ''),
        _row(AppStrings.description, claimDetail!.description ?? ''),
        _row(AppStrings.expectation, claimDetail!.claimerExceptation ?? ''),
        _row(AppStrings.etablissement, claimDetail!.institution!.name ?? ''),
        _row(AppStrings.account_number, claimDetail!.accountNumber ?? ''),
      ],
    ),
  );
}

Widget _historyWidget(ClaimDetail? claimDetail) {
  return SizedBox(
    height: 500,
    child: Stepper(
      controlsBuilder: (BuildContext context, ControlsDetails details) {
        return Container();
      },
      elevation: 0,
      type: StepperType.vertical,
      steps: [
        ...((claimDetail!.workflow ?? [])
            .map(
              (element) =>
                  _stepItem(element['action'], true,
                      chatBubble(message: element['action'], date: element['date'], isMe: false), 0, 0),
            )
            .toList()),
      ],
    ),
  );
}

Step _stepItem(
  String title,
  bool active,
  Widget content,
  int index,
  int currentIndex,
) {
  return Step(
    stepStyle: StepStyle(
      errorColor: AppColors.red,
      connectorColor: AppColors.primaryColor,
      color:AppColors.primaryColorVariant,
      indexStyle: currentIndex > index
          ? TextStyle(color: AppColors.white)
          : TextStyle(color: AppColors.white),
    ),
    title: FittedBox(
      fit: BoxFit.scaleDown,
      child: Padding(padding: EdgeInsets.only(top: 20), child: content),
    ),
    isActive: active,
    content: Container()
  );
}

Widget menuItem(
  IconData icon,
  String title,
  String subtitle,
  bool selected,
  Widget content, {
  String? badge,
}) {
  return ExpansionTile(
    backgroundColor: Colors.white,
    title: ListTile(
      selected: selected,
      leading: Icon(icon, color: AppColors.blackOpaqueColor),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          color: AppColors.blackOpaqueColor,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: AppColors.blackOpaqueColor),
      ),
      trailing: badge != null
          ? CircleAvatar(
              radius: 10,
              backgroundColor: Colors.teal,
              child: Text(
                badge,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            )
          : null,
    ),
    children: [content],
  );
}

Widget chatBubble({
  required String message,
  required String date,
  required bool isMe,
}) {
  return Align(
    alignment: Alignment.centerRight,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      decoration: BoxDecoration(
        color: isMe ? Colors.blueAccent : Colors.grey[300],
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
          bottomLeft: isMe ? const Radius.circular(12) : const Radius.circular(0),
          bottomRight: isMe ? const Radius.circular(0) : const Radius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: TextStyle(
              color: isMe ? Colors.white : Colors.black87,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(
              color: isMe ? Colors.white70 : Colors.black54,
              fontSize: 12,
            ),
          ),
        ],
      ),
    ),
  );
}


