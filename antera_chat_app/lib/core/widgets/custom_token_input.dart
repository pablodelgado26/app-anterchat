import 'package:flutter/material.dart';
import 'package:antera_chat/core/constants/app_colors.dart';

class CustomTokenInputField extends StatelessWidget {
  final String label;
  final String? hintText;
  final TextEditingController controller;
  final Color? fillColor;
  final bool obscureText;

  const CustomTokenInputField({
    super.key,
    required this.label,
    required this.controller,
    this.fillColor = AppColors.primaryBlue,
    this.obscureText = false,
    this.hintText = "",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.inputLabel,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: 200,
          child: TextField(
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontFamily: "Poppins",
              fontWeight: FontWeight.w500,
              color: Color.fromARGB(255, 154, 154, 154),
            ),
            maxLength: 6,
            buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
            keyboardType: TextInputType.number,
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(
              hintText: hintText,
              filled: true,
              fillColor: AppColors.inputBackground,
              contentPadding: EdgeInsets.zero,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(64),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(64),
                borderSide: BorderSide(color: fillColor!, width: 2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
