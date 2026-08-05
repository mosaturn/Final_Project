import 'package:flutter/material.dart';

void showAppSnackBar({
  required String msg,
  required BuildContext context,
  bool isError = false,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg),
      backgroundColor: isError ? Colors.red : Colors.green,
    ),
  );
}
