import 'package:flutter/material.dart';

import '../../utilies/app_colors.dart';

class LabelWithTextField extends StatefulWidget {
  final String label;
  final String hintText;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final bool obscureText;

  const LabelWithTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.prefixIcon,
    this.controller,
    this.suffixIcon,
     this.obscureText = false,
  });

  @override
  State<LabelWithTextField> createState() => _LabelWithTextFieldState();
}

class _LabelWithTextFieldState extends State<LabelWithTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8.0),
        TextFormField(
          obscureText: widget.obscureText ,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter ${widget.label}';
            }
            return null;
          },
          controller: widget.controller,
          decoration: InputDecoration(
            suffixIcon: widget.suffixIcon,
            suffixIconColor: AppColors.grey,
            prefixIcon: widget.prefixIcon,
            hintText: widget.hintText,
            filled: true,
            fillColor: AppColors.grey4,
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: AppColors.red),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
