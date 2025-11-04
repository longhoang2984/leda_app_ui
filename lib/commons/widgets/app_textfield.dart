import 'package:flutter/material.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.hintText,
    this.focusNode,
    this.isPassword = false,
    this.inputType = TextInputType.text,
    this.suffixIcon,
    this.suffixIconConstraints,
    this.isMultiline = false,
    this.maxLines = 1,
    this.height,
  });

  final TextEditingController? controller;
  final String? hintText;
  final FocusNode? focusNode;
  final bool isPassword;
  final TextInputType inputType;
  final Widget? suffixIcon;
  final BoxConstraints? suffixIconConstraints;
  final bool isMultiline;
  final int maxLines;
  final double? height;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  void initState() {
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    super.initState();
  }

  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height ?? 40,
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        obscureText: widget.isPassword,
        keyboardType: widget.inputType,
        style: TextStyle(
          color: AppColors.white,
          fontFamily: AppFonts.raleway,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        decoration: InputDecoration(
          filled: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 10,
            vertical: widget.isMultiline ? 10 : 0,
          ),
          fillColor: AppColors.white.withValues(alpha: 0.25),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.white),
          ),
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: AppColors.white,
            fontFamily: AppFonts.raleway,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          suffixIcon: widget.suffixIcon,
          suffixIconConstraints: widget.suffixIconConstraints,
        ),
        maxLines: widget.isMultiline ? widget.maxLines : 1,
      ),
    );
  }
}
