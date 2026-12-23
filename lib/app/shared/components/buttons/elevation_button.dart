
import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';

class ElevationButtonWidget extends StatefulWidget {

  final String text;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final double? radius;
  final double? horizontalPadding;
  final double? verticalPadding;
  final Function()? onPressed;
  final double? elevation;
  final Color? borderColor;
  final double? borderWidth;
  final Color? shadowColor;
  final bool? disable;
  final IconData? icon;

  const ElevationButtonWidget({
    Key? key,
    required this.text,
    this.textStyle,
    this.backgroundColor,
    this.disable,
    this.radius,
    this.horizontalPadding,
    this.verticalPadding,
    this.onPressed,
    this.elevation,
    this.borderColor,
    this.borderWidth,
    this.shadowColor,
  this.icon,
  }) : super(key: key);

  @override
  State<ElevationButtonWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<ElevationButtonWidget> {
  @override
  Widget build(BuildContext context) {
    TextStyle textStyle = Theme.of(context).textTheme.bodySmall!.copyWith(
          color: Colors.white,
        );

    return ElevatedButton(
      onPressed: widget.disable != null && widget.disable == false
          ? widget.onPressed ?? () {}
          : () {},
      style: ElevatedButton.styleFrom(
        elevation: widget.elevation ?? 0,
        padding: EdgeInsets.symmetric(
          horizontal: widget.disable != null && widget.disable == true ? 11:  widget.horizontalPadding ?? 10,
          vertical: widget.disable != null && widget.disable == true ? 11 : widget.verticalPadding ?? 10,
        ),
        backgroundColor: widget.backgroundColor ?? AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          side: widget.borderColor != null
              ? BorderSide(
                  color: widget.borderColor!, width: widget.borderWidth ?? 1)
              : const BorderSide(
                  color: Colors.transparent,
                ),
          borderRadius: BorderRadius.circular(
            widget.radius ?? 10,
          ),
        ),
        shadowColor: widget.shadowColor ?? AppColors.lightGray,
      ),
      child: widget.disable != null && widget.disable == false
          ? widget.icon != null ?  Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Icon(widget.icon,color: Colors.white,),
           const SizedBox(
             width: 5,
           ),
            Text(
              widget.text,
              style: widget.textStyle ?? textStyle,
            )
        ],
      ) : Text(
              widget.text,
              style: widget.textStyle ?? textStyle,
            )
          : const CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 1,
            ),
    );
  }
}
