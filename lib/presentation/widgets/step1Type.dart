import 'package:eqarat/presentation/widgets/selectCard.dart';
import 'package:flutter/material.dart';

class StepOneType extends StatefulWidget {
  const StepOneType({super.key});

  @override
  State<StepOneType> createState() => _StepOneTypeState();
}

class _StepOneTypeState extends State<StepOneType> {
  int selected = 1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          SelectCard(
            title: "للبيع",
            index: 1,
            isSelected: selected == 1,
            onTap: () => setState(() => selected = 1),
          ),
          const SizedBox(height: 12),
          SelectCard(
            title: "للإيجار",
            index: 2,
            isSelected: selected == 2,
            onTap: () => setState(() => selected = 2),
          ),
        ],
      ),
    );
  }
}
