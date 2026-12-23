
import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_view.dart';
import 'package:oqsf_flutter_app/app/utils/device/device.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';

class HomeOQSF extends StatefulWidget {
  const HomeOQSF({Key? key}) : super(key: key);

  @override
  State<HomeOQSF> createState() => _HomeOQSFState();
}

class _HomeOQSFState extends State<HomeOQSF> {
  bool _isLoading = false;
  final List<NavBarItem> _navBarItems = [
    NavBarItem(label: AppStrings.home, icon: const Icon(Icons.home)),
    NavBarItem(label: AppStrings.claims, icon: const Icon(Icons.file_copy)),
  ];

  final List<Widget> _pages = [const ClaimView(), const ClaimView()];

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    setState(() {
      _isLoading = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              color: AppColors.blackOpaqueColor,
            ),
          ),
        );
  }
}
