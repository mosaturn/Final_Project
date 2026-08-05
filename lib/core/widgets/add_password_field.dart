import 'package:flutter/material.dart';
import 'app_field.dart';

class AddPasswordField extends StatefulWidget {
  const AddPasswordField({
    super.key,
    required this.controller,
    required this.hint,
    this.validator,
  });

  final TextEditingController controller;
  final String hint;
  final String? Function(String?)? validator;

  @override
  State<AddPasswordField> createState() => _AddPasswordFieldState();
}

class _AddPasswordFieldState extends State<AddPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return AppField(
      controller: widget.controller,
      obscureText: _obscureText,
      hint: widget.hint,
      validator: widget.validator,
      suffixIcon: IconButton(
        onPressed: () => setState(() => _obscureText = !_obscureText),
        icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
      ),
    );
  }
}
