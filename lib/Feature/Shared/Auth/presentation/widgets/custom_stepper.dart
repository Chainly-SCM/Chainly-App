

part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class CustomStepper extends StatelessWidget {
  final int currentStep;
  final int totalSteps = 4;

  const CustomStepper({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps, (index) {
        final isCompleted = index < currentStep;
        final isActive = index == currentStep;
        return Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: isCompleted || isActive
                  ? AppColors.primary
                  : Colors.grey.shade300,
              child: Text(
                "${index + 1}",
                style: TextStyle(
                  color: isCompleted || isActive ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (index != totalSteps - 1)
              Container(
                width: 50,
                height: 4,
                color: isCompleted ? AppColors.primary : Colors.grey,
              ),
          ],
        );
      }),
    );
  }
}
