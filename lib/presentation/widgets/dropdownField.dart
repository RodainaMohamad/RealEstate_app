import 'package:flutter/material.dart';

class DropdownField extends StatelessWidget {
  final String label;

  const DropdownField({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      items: const [
        DropdownMenuItem(value: "1", child: Text("خيار 1")),
        DropdownMenuItem(value: "2", child: Text("خيار 2")),
      ],
      onChanged: (value) {},
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
