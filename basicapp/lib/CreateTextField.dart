import 'package:flutter/material.dart';

class CreateTextField extends StatelessWidget {
  const CreateTextField({super.key, this.inputController, this.labelText});
  final TextEditingController? inputController;
  final String? labelText;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: inputController,
        decoration: InputDecoration(
          labelText: labelText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ), // InputDecoration
      ), // TextField
    ); // Padding
  }
}
