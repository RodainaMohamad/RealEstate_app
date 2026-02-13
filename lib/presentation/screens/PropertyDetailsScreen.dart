import 'package:eqarat/presentation/constants/color.dart';
import 'package:eqarat/presentation/widgets/header.dart';
import 'package:eqarat/presentation/widgets/step1Type.dart';
import 'package:eqarat/presentation/widgets/step2Type.dart';
import 'package:eqarat/presentation/widgets/step3Type.dart';
import 'package:eqarat/presentation/widgets/stepIndicator.dart';
import 'package:flutter/material.dart';

class AddPropertyFlowScreen extends StatefulWidget {
  final String title;
  final String image;

  const AddPropertyFlowScreen({
    super.key,
    required this.title,
    required this.image,
  });

  @override
  State<AddPropertyFlowScreen> createState() =>
      _AddPropertyFlowScreenState();
}

class _AddPropertyFlowScreenState extends State<AddPropertyFlowScreen> {
  final PageController _pageController = PageController();
  int currentStep = 0;

//we use getx to no use setstate , to sum up use getx!!!!!
//improve the performance and use getx more often 

  void nextStep() {
    if (currentStep < 2) {
      setState(() => currentStep++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Header(
            image: widget.image,
            title: widget.title,
          ),

          const SizedBox(height: 16),

          StepIndicator(currentStep),

          const SizedBox(height: 16),

          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                StepOneType(),
                StepTwoDetails(),
                StepThreeReview(),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: nextStep,
          child: Text(
            currentStep == 2 ? "نشر الإعلان" : "التالي",
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}