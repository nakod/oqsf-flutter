import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:provider/provider.dart';
import 'package:timelines_plus/timelines_plus.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';

class CheckResponse extends StatelessWidget {
  const CheckResponse({super.key});

  static String routeName = 'check-response';
  static String pathName = '/check-response';

  @override
  Widget build(BuildContext context) {
    var claimProvider = Provider.of<ClaimProvider>(context, listen: true);
     return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        backgroundColor: AppColors.blackOpaqueColor,
        actionsPadding: EdgeInsets.symmetric(horizontal: 10),
        centerTitle: false,
        title: Text(
          AppStrings.claimHistory,
          style: TextStyle(
            fontFamily: FontFamily.montserrat,
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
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
                decoration: BoxDecoration(color: AppColors.backgroundColor),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text.rich(
                      textAlign: TextAlign.start,
                      style: const TextStyle(color: AppColors.blackOpaqueColor),
                      TextSpan(
                        children: [
                          TextSpan(
                            text: AppStrings.folderNumber,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                              color: Color(0xFF333333),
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
                              color: Color(0xFF333333),
                              fontSize: 12,
                              fontFamily: FontFamily.montserrat,
                            ),
                          ),
                          TextSpan(text: ' : '),
                          TextSpan(
                            text: claimProvider.claimDetail!.institution!.shortName,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                              fontSize: 12,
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
                              color: Color(0xFF333333),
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
                              color: Color(0xFF333333),
                              fontSize: 12,
                              fontFamily: FontFamily.montserrat,
                            ),
                          ),
                          TextSpan(text: ' : '),
                          TextSpan(
                            text: claimProvider.claimDetail!.createdAt!.toString(),
                            style: Theme.of(context).textTheme.headlineMedium!
                                .copyWith(
                              fontSize: 12,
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
                    menuItem(
                      Icons.person,
                      AppStrings.client,
                      AppStrings.clientDescription,
                      true,
                     _clientWidget(claimProvider.claimDetail)
                    ),
                    menuItem(
                      Icons.assignment,
                      AppStrings.claim,
                      AppStrings.claimDescription,
                      false,
                      _claimWidget(claimProvider.claimDetail)
                    ),
                    menuItem(
                      Icons.attach_file,
                      AppStrings.attach_file,
                      AppStrings.attach_fileDescription,
                      false,
                      _fileWidget(claimProvider.claimDetail)
                    ),
                    menuItem(
                      Icons.checklist,
                      AppStrings.checklist,
                      AppStrings.checklistDescription,
                      false,
                      SizedBox(
                        height: 500,
                        child: Align(
                          child: FixedTimeline.tileBuilder(
                            mainAxisSize: MainAxisSize.max,
                            textDirection: TextDirection.ltr,
                            builder: TimelineTileBuilder.connectedFromStyle(
                              connectionDirection: ConnectionDirection.after,
                              connectorStyleBuilder: (context, index) {
                                return (index == 1)
                                    ? ConnectorStyle.dashedLine
                                    : ConnectorStyle.solidLine;
                              },
                              contentsBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text.rich(
                                    textAlign: TextAlign.start,
                                    style: const TextStyle(color: AppColors.lightGray),
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text: '27/05/09',
                                          style: Theme.of(context).textTheme.headlineMedium!
                                              .copyWith(
                                            color: AppColors.blackGray,
                                            fontSize: 12,
                                            fontFamily: FontFamily.montserrat,
                                          ),
                                        ),
                                        TextSpan(text: ' : '),
                                        TextSpan(
                                          text: index % 2 == 1
                                              ? 'Création de la réclamation'
                                              : 'Dossier en cours de traitement',
                                          style: Theme.of(context).textTheme.headlineMedium!
                                              .copyWith(
                                            fontSize: 12,
                                            fontFamily: FontFamily.montserrat,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              indicatorStyleBuilder: (context, index) => IndicatorStyle.dot,
                              itemExtent: 80.0,
                              itemCount: 3,
                            ),
                          ),
                        ),
                      ),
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
              fontWeight: FontWeight.bold,
              fontFamily: FontFamily.montserrat,
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Text(
            value,
            style: TextStyle(fontFamily: FontFamily.montserrat,),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    ),
  );
}

Widget _fileWidget(ClaimDetail? claimDetail){
  return SizedBox(
    height: 300,
    child: ListView(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      children: claimDetail!.attachments!.map((toElement) =>
        _row('Fichier','')).toList(),

    ),
  );
}

Widget _clientWidget(ClaimDetail? claimDetail){
  return SizedBox(
    height: 300,
    child: ListView(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      children: [
        _row(AppStrings.firstname,claimDetail!.claimer!.firstname?? 'N/A'),
        _row(AppStrings.lastname,claimDetail.claimer!.firstname?? 'N/A'),
        _row(AppStrings.email,claimDetail.claimer!.email?? 'N/A'),
        _row(AppStrings.phoneNumber,claimDetail.claimer!.phone?? 'N/A'),
        _row(AppStrings.address,claimDetail.claimer!.address?? 'N/A'),
        _row(AppStrings.education,claimDetail.claimer!.education?? 'N/A'),
        _row(AppStrings.typeOfId,claimDetail.claimer!.cardIdType?? 'N/A'),
        _row(AppStrings.account_number,claimDetail.claimer!.cardIdNumber?? 'N/A'),
      ],
    ),
  );
}

Widget _claimWidget(ClaimDetail? claimDetail){
  return SizedBox(
    height: 300,
    child: ListView(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      children: [
        _row(AppStrings.claimObjet,claimDetail!.claimObject!.label ?? 'N/A'),
        _row(AppStrings.description,claimDetail!.description ?? 'N/A'),
        _row(AppStrings.expectation,claimDetail!.claimerExceptation ?? 'N/A'),
        _row(AppStrings.etablissement,claimDetail!.institution!.name ?? 'N/A'),
        _row(AppStrings.account_number,claimDetail!.accountNumber ?? 'N/A'),
     ],
    ),
  );
}


Widget menuItem(
    IconData icon,
    String title,
    String subtitle,
    bool selected,Widget content, {
      String? badge,

    }) {
  return ExpansionTile(
    title: ListTile(
      selected: selected,
      leading: Icon(icon, color: AppColors.blackOpaqueColor),
      title: Text(title,

          style: const TextStyle(fontWeight: FontWeight.w500,
              color: AppColors.blackOpaqueColor)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12,
          color: AppColors.blackOpaqueColor)),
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
    children: [
      content
    ],
  );
}
