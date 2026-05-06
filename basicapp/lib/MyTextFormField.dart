import 'package:flutter/material.dart';

class MyTextFormField extends StatelessWidget {
  const MyTextFormField({
    super.key,
    required this.hintText,
    this.isPasswordField,
    this.validationFunction,
    this.controller, this.error,
  });

  final String hintText;
  final bool? isPasswordField;
  final String? Function(String?)? validationFunction;
  final TextEditingController? controller;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        validator: validationFunction,
        obscureText: isPasswordField ?? false,
        controller: controller,
        decoration: InputDecoration(
          errorText: error,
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
