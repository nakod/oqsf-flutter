import 'package:flutter/material.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';

class InputFormWidget extends StatefulWidget {
  const InputFormWidget({
    Key? key,
    this.onSaved,
    this.onValidate,
    this.onChange,
    this.focusNode,
    this.requestFocus,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.textInputAction,
    this.readOnly = false,
    this.textInputType,
    this.initialValue,
    this.isRequired = false,
    this.onTap,
    this.showAxteris = true,
    this.prefix,
    this.filled,
    this.fieldSubmit,
    this.obscureText = false,
    this.showLabel = true,
    this.centerText = TextAlign.start,
    this.fontSize = AppFontSize.small,
    this.enabled = true,
    this.defaultValue = '',
    this.maxLines = 1,
    this.controller,
    this.errorText = '',
  }) : super(key: key);

  final void Function(String? value)? onSaved;
  final void Function(String? value)? fieldSubmit;
  final String? Function(String? value)? onValidate;
  final String? Function(String? value)? onChange;
  final VoidCallback? onTap;
  final String? hintText;
  final FocusNode? focusNode;
  final bool enabled;
  final bool readOnly;
  final bool obscureText;
  final TextEditingController? controller;
  final bool showLabel;
  final FocusNode? requestFocus;
  final TextInputAction? textInputAction;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType? textInputType;
  final String? initialValue;
  final bool isRequired;
  final Widget? prefix;
  final int? maxLines;
  final Color? filled;
  final bool showAxteris;
  final TextAlign centerText;
  final double fontSize;
  final String? defaultValue;
  final String errorText;

  @override
  State<InputFormWidget> createState() => _TextFieldFormState();
}

class _TextFieldFormState extends State<InputFormWidget> {
  bool isError = false;
  late final TextEditingController _internalController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _internalController =
        widget.controller ??
        TextEditingController(text: widget.defaultValue ?? widget.initialValue);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _internalController.dispose(); // ne pas disposer un controller externe
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.showLabel)
          Text.rich(
            textAlign: TextAlign.start,
            style: const TextStyle(color: AppColors.lightGray),
            TextSpan(
              children: [
                TextSpan(
                  text: widget.hintText!,
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: AppColors.blackGray,
                    fontSize: 12,
                    fontFamily: FontFamily.montserrat,
                  ),
                ),
                if (widget.isRequired && widget.showAxteris)
                  TextSpan(
                    text: '*',
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      color: Colors.red,
                      fontFamily: FontFamily.montserrat,
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 10),
        TextFormField(
          controller: _internalController,
          onTap: widget.onTap,
          textAlign: widget.centerText,
          focusNode: widget.focusNode,
          maxLines: widget.maxLines,
          readOnly: widget.readOnly,
          keyboardType: widget.textInputType,
          textInputAction: widget.textInputAction,
          autocorrect: false,
          obscureText: widget.obscureText,
          enabled: widget.enabled,
          textCapitalization: TextCapitalization.sentences,
          style: TextStyle(
            fontFamily: FontFamily.montserrat,
            fontSize: widget.fontSize,
            color: AppColors.blackGray,
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            fillColor: widget.filled ?? Colors.grey.shade50,
            filled: true,
            errorMaxLines: 1,
            errorStyle: const TextStyle(
              color: Colors.transparent,
              fontSize: 0,
              fontFamily: FontFamily.montserrat,
            ),
            prefixIcon: widget.prefix,
            suffixIcon:
                (isError && !widget.readOnly && widget.onValidate != null)
                ? const Icon(Icons.error, color: Colors.red)
                : widget.suffixIcon,
            labelStyle: const TextStyle(
              color: AppColors.blackGray,
              fontFamily: FontFamily.montserrat,
              fontSize: AppFontSize.medium,
            ),
            hintText: widget.hintText,
            hintStyle: const TextStyle(
              color: AppColors.blackGray,
              fontFamily: FontFamily.montserrat,
              fontWeight: FontWeight.w400,
              fontSize: AppFontSize.small,
            ),
            iconColor: Colors.grey,
            suffixIconColor: Colors.grey,
          ),
          onChanged: (String? val) {
            if (val != null && val.isNotEmpty) {
              setState(() {
                isError = false;
              });
            }
            if (widget.onChange != null) {
              widget.onChange!(val);
            }
          },
          onFieldSubmitted: widget.fieldSubmit,
          validator: (String? val) {
            var validate = widget.onValidate!(val);
            if ((val == null || val.isEmpty) &&
                !widget.readOnly &&
                widget.onValidate != null) {
              setState(() {
                isError = true;
              });
              return validate;
            }
            if (widget.onValidate != null && !widget.readOnly) {
              widget.onValidate!(val);
            }
          },
          onSaved: widget.onSaved,
        ),
        if (isError)
          Padding(
            padding: EdgeInsets.only(left: 17),
            child: Text(
              widget.errorText,
              style: TextStyle(
                color: AppColors.red,
                fontFamily: FontFamily.montserrat,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}
