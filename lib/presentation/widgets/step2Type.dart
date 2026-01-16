import 'package:eqarat/presentation/widgets/dropdownField.dart';
import 'package:eqarat/presentation/widgets/uploadBox.dart';
import 'package:flutter/material.dart';

class StepTwoDetails extends StatelessWidget {
  const StepTwoDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        UploadBox(),
        const SizedBox(height: 16),
        InputField(label: "المساحة (م²)"),
        const SizedBox(height: 12),
        DropdownField(label: "مميزات الأرض"),
        const SizedBox(height: 12),
        DropdownField(label: "الطبيعة"),
      ],
    );
  }
}
