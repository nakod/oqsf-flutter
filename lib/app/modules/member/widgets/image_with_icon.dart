import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';

class ImageWithIcon extends StatelessWidget {
  const ImageWithIcon({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.grey.shade200
            )
          ),
          child: CircleAvatar(
            backgroundColor: AppColors.primaryColor,
            child: Icon(Icons.account_circle_rounded, color: AppColors.white,
            size: 100,),
          ),
        ),
       /* Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),
                color: AppColors.blackOpaqueColor),
            child: const Icon(Icons.edit, color: Colors.white, size: 20),
          ),
        ),*/
      ],
    );
  }
}
