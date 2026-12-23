// lib/widge/next_button.dart (or lib/ui/widge/next_button.dart)
import 'package:flutter/material.dart';

class NextButton extends StatelessWidget {
  const NextButton(
    this.label, {
    super.key,
    required this.onTap,
    this.icon,
  });

  final IconData? icon;
  final String label;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(icon ?? Icons.arrow_forward), 
      label: Text(label),
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 22, 88, 163),
        foregroundColor: Colors.white,
        fixedSize: const Size(200, 60),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
      ),
    );
  }
}