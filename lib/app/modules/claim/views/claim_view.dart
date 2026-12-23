import 'package:flutter/material.dart';
import 'package:animator/animator.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/add_claim.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_history.dart';
import 'package:oqsf_flutter_app/app/modules/member/views/profile_view.dart';
import 'package:oqsf_flutter_app/app/shared/components/forms/input_form.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';
import 'package:provider/provider.dart';

class ClaimView extends StatefulWidget {
  const ClaimView({super.key});

  static String routeName = 'claim-view';
  static String pathName = '/claim-view';

  @override
  State<ClaimView> createState() => _ClaimViewState();
}

class _ClaimViewState extends State<ClaimView> {
  void _showClaim(ClaimDetail detail) {
    showModalBottomSheet(
      useSafeArea: false,
      constraints: BoxConstraints(maxHeight: 200, minHeight: 200),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (__) {
        var claimProvider = Provider.of<ClaimProvider>(context, listen: false);
        return Animator<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          cycles: null,
          repeats: null,
          curve: Curves.easeIn,
          duration: const Duration(seconds: 1),
          builder: (context, state, child) => Opacity(
            opacity: state.value,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    height: 7,
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 2),
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.primaryOpacityColor,
                          ),
                          onPressed: () {
                            print(detail.claimer!.lastname);
                            context.pop();
                            claimProvider.setSelectedClaimDetail(detail);
                            claimProvider.notifier();
                            context.push(ClaimHistory.pathName);
                          },
                          icon: Icon(
                            Icons.history,
                            color: AppColors.blackOpaqueColor,
                          ),
                          label: Text(
                            AppStrings.checkMyDemand,
                            style: TextStyle(color: AppColors.blackOpaqueColor),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 2),
                        width: double.infinity,
                        height: 50,
                        child: TextButton.icon(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.blackOpaqueColor,
                          ),
                          icon: Icon(
                            Icons.remove_red_eye,
                            color: AppColors.white,
                          ),
                          onPressed: () {
                            print(detail.claimer!.lastname);
                            claimProvider.setSelectedClaimDetail(detail);
                            claimProvider.notifier();
                            context.push(ClaimHistory.pathName);
                          },
                          label: Text(
                            AppStrings.seeClaim,
                            style: TextStyle(color: AppColors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  bool isLoad = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      var claimProvider = Provider.of<ClaimProvider>(context, listen: false);
      claimProvider.init();
      await claimProvider.fetUserClaims();
      setState(() {
        isLoad = false;
      });
    });
  }

  void _goToProfile() {
    context.push(ProfileScreen.pathName);
  }

  void _onChange(value) {
    var claimProvider = Provider.of<ClaimProvider>(context, listen: false);
    claimProvider.searchClaimBySentence(value);
  }

  @override
  Widget build(BuildContext context) {
    var claimProvider = Provider.of<ClaimProvider>(context, listen: true);
    return Scaffold(
      appBar: AppBar(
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
          AppStrings.claims,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 19,
            fontWeight: FontWeight.bold,
            fontFamily: FontFamily.montserrat,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
              onTap: _goToProfile,
              child: SizedBox(
                width: 32,
                height: 32,
                child: CircleAvatar(
                  backgroundColor: AppColors.white,
                  child: Icon(
                    Icons.account_circle_rounded,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Animator<double>(
            tween: Tween<double>(begin: 0.0, end: 1.0),
            cycles: null,
            repeats: null,
            curve: Curves.easeInOut,
            duration: const Duration(seconds: 1),
            builder: (context, state, child) => Opacity(
              opacity: state.value,
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: 20,
                  top: 10,
                  left: 10,
                  right: 10,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    const SizedBox(height: 10),
                    _searchClaimForm(context, _onChange),
                    const SizedBox(height: 10),
                    _filterClaim(),
                    isLoad
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 100),
                              CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            ],
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              /*  _filterClaim(),*/
                              const SizedBox(height: 10),
                              claimProvider.myClaims.isEmpty
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        const SizedBox(height: 100),
                                        Text(
                                          AppStrings.noClaim,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            fontFamily: FontFamily.montserrat,
                                            color: AppColors.blackOpaqueColor,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          AppStrings.clickPlus,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: FontFamily.montserrat,
                                            color: AppColors.gray,
                                          ),
                                        ),
                                      ],
                                    )
                                  : _claimList(
                                      context,
                                      _showClaim,
                                      claimProvider.myClaims,
                                    ),
                              const SizedBox(height: 10),
                            ],
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: claimProvider.isLoad
          ? null
          : FloatingActionButton(
              shape: CircleBorder(),
              backgroundColor: AppColors.primaryColor,
              elevation: 1,
              child: Icon(Icons.add, color: AppColors.white),
              onPressed: () {
                context.push(AddClaim.pathName);
              },
            ),
    );
  }
}

Widget _claimList(BuildContext context, Function showClaim, List claims) {
  return Container(
    padding: EdgeInsets.only(bottom: 20),
    height: MediaQuery.of(context).size.height,
    child: ListView.separated(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      itemCount: claims.length,
      separatorBuilder: (context, index) {
        return Divider(color: AppColors.backgroundColor);
      },
      itemBuilder: (context, index) {
        var claim = claims[index];
        return _buildClaimItemWidget(
          index,
          context,
          () => showClaim(claim),
          claim,
        );
      },
    ),
  );
}

Widget _filterClaim() {
  return Consumer<ClaimProvider>(
    builder: (context, claimProvider, child) {
      return Center(
        child: Card(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color: AppColors.lightGray,
          child: Container(
            width: double.infinity,
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: (claimProvider.status
                  .map(
                    (s) => GestureDetector(
                      onTap: () {
                        claimProvider.setSelectedStatus(s);
                      },
                      child: _buildFilterClaimItem(
                        s,
                        claimProvider.selectedStatus == s,
                        claimProvider.statusColors,
                      ),
                    ),
                  )
                  .toList()),
            ),
          ),
        ),
      );
    },
  );
}

Widget _searchClaimForm(context, onChange) {
  return Stack(
    children: [
      InputFormWidget(
        showLabel: false,
        defaultValue: '',
        enabled: true,
        filled: AppColors.lightGray,
        focusNode: null,
        initialValue: AppStrings.findClaim,
        isRequired: true,
        showAxteris: true,
        fieldSubmit: (_) => FocusScope.of(context).requestFocus(null),
        hintText: AppStrings.findClaim,
        onValidate: (String? value) {
          if (value == null || value.isEmpty) {}
          return null;
        },
        onChange: (value) {
          onChange(value);
        },
        textInputType: TextInputType.text,
        onSaved: (newValue) {},
        requestFocus: null,
      ),
      Positioned(
        right: 6,
        top: 22,
        child: Center(
          child: Icon(Icons.search, color: AppColors.blackOpaqueColor),
        ),
      ),
    ],
  );
}

Widget _buildFilterClaimItem(
  String title,
  bool selected,
  Map<String, Map<String, Color>> colors,
) {
  return Card(
    elevation: selected ? 4 : 0,
    color: selected ? AppColors.primaryColor : AppColors.lightGray,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Center(
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontFamily: FontFamily.montserrat,
                fontSize: 13,
                color: selected ? AppColors.white : AppColors.blackOpaqueColor,
              ),
            ),
            Container(
              width: 17,
              margin: EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(5)),
                color: selected ? AppColors.white : colors[title]!['color'],
              ),
              child: Center(
                child: Text(
                  '1',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                    color: selected
                        ? AppColors.blackOpaqueColor
                        : colors[title]!['backgroundColor'],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildClaimItemWidget(
  int index,
  context,
  VoidCallback showClaim,
  ClaimDetail claim,
) {
  final activeTreatment = (claim.treatments ?? [])
      .where((t) => t['active'] == true) // direct, pas de bool.parse
      .toList();
  dynamic active;
  /*if (activeTreatment.isNotEmpty && (activeTreatment.first['workflow'] as List<Map<String,dynamic>>).isNotEmpty ) {
    int len = (activeTreatment.first['workflow'] as List<Map<String,dynamic>>).length;
    active = activeTreatment.first['workflow'][len-1]['action'];
  }*/
  return InkWell(
    onTap: showClaim,
    highlightColor: AppColors.lightGray,
    child: Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
      color: Colors.white,
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Assets.images.png.logoTwo.image(),
              ),
            ),
            Expanded(
              flex: 6,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment:
                    CrossAxisAlignment.start, // centre horizontalement
                children: [
                  FittedBox(
                    child: Text(
                      claim.reference!,
                      style: TextStyle(
                        color: AppColors.black,
                        fontFamily: FontFamily.montserrat,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text.rich(
                    textAlign: TextAlign.start,
                    style: const TextStyle(color: AppColors.lightGray),
                    TextSpan(
                      children: [
                        TextSpan(
                          text: AppStrings.claimObjet,
                          style: Theme.of(context).textTheme.headlineMedium!
                              .copyWith(
                                color: AppColors.blackGray,
                                fontSize: 12,
                                fontFamily: FontFamily.montserrat,
                              ),
                        ),
                        const TextSpan(text: ' '),
                        TextSpan(
                          text: claim.claimObject != null
                              ? claim.claimObject!.label
                              : '',
                          style: Theme.of(context).textTheme.headlineMedium!
                              .copyWith(
                                color: AppColors.black,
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
          ],
        ),
      ),
    ),
  );
}
