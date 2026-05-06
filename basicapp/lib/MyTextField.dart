import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({super.key, required this.hintText, this.isPasswordField, this.controller});

  final String hintText;
  final bool? isPasswordField;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        obscureText: isPasswordField ?? false,
        controller: controller,

        decoration: InputDecoration(
          hintText: hintText,
          // hintText: "Enter your email",
          // helperText: "jfksdjfksdjkfds"
          // labelText: "jfasdkjfksdjf",
          // errorText: "jfdsakjfkdsjfkjsd"
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
