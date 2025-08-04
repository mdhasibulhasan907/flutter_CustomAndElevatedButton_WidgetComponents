import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final TextStyle? textStyle;
  final BoxDecoration? boxDecoration;
  final double? width;
  final double? height;
  final bool isPassword;
  final bool isObscure;
  final VoidCallback? togglePasswordVisibility;
  final Function(String)? onChanged;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const CustomTextField({
    Key? key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.textStyle,
    this.boxDecoration,
    this.width,
    this.height,
    this.isPassword = false,
    this.isObscure = true,
    this.togglePasswordVisibility,
    this.onChanged,
    this.padding,
    this.margin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? 60,
      margin: margin ?? const EdgeInsets.symmetric(vertical: 8), // default margin
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 10), // default padding
      decoration: boxDecoration ??
          BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey),
          ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        style: textStyle,
        obscureText: isPassword ? isObscure : false,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: labelText,
          hintText: hintText,
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(
              isObscure ? Icons.visibility_off : Icons.visibility,
            ),
            onPressed: togglePasswordVisibility,
          )
              : null,
        ),
      ),
    );
  }
}
