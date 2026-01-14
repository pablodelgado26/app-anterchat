import 'package:flutter/material.dart';
import 'package:antera_chat/core/constants/app_colors.dart';

class CustomInputField extends StatefulWidget {
  final String label;
  final String? hintText;
  final TextEditingController controller;
  final Color? fillColor;
  final bool obscureText;
  final Function(String)? onChanged;

  const CustomInputField({
    super.key,
    required this.label,
    this.hintText = "",
    required this.controller,
    this.fillColor = AppColors.primaryBlue,
    this.obscureText = false,
    this.onChanged,
  });

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  bool isObscured = false;

  @override
  void initState() {
    super.initState();
    isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.inputLabel,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          obscureText: isObscured,
          onChanged: (value) {
            if (widget.onChanged != null) {
             widget.onChanged!(value);
            }
          },
          decoration: InputDecoration(
            hintText: widget.hintText,
            filled: true,
            fillColor: AppColors.inputBackground,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(32),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(32),
              borderSide: BorderSide(color: widget.fillColor!, width: 2),
            ),
            suffixIcon: widget.obscureText
              ? GestureDetector(
                onTap: () {
                  setState(() {
                    isObscured = !isObscured;
                  });
                },
                child: Icon(
                  isObscured? Icons.visibility_off : Icons.visibility,
                  color: isObscured ? Colors.grey : widget.fillColor,
                ),
            ) : null,
          ),
        ),
      ],
    );
  }
}
