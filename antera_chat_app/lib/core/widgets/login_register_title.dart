import 'package:flutter/material.dart';

class LoginRegisterTitle extends StatelessWidget {
  final String text;

  const LoginRegisterTitle({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 26, horizontal: 0),
      child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(
            fontSize: 26,
            fontWeight: FontWeight.w500,
            fontFamily: "Poppins",
          ),
      ),
    );
  }
}