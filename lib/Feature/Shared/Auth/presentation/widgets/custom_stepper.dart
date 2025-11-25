part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class CustomStepper extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final bool showRoleStep;

  const CustomStepper({
    super.key,
    required this.currentStep,
    this.totalSteps = 4,
    this.showRoleStep = true,
  });

  @override
  Widget build(BuildContext context) {
    final displaySteps = showRoleStep ? totalSteps : (totalSteps - 1);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(displaySteps, (displayIndex) {
        // map displayed index to original flow index
        final originalIndex = showRoleStep ? displayIndex : displayIndex + 1;
        final isCompleted = originalIndex < currentStep;
        final isActive = originalIndex == currentStep;

        return Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: isCompleted || isActive
                  ? AppColors.primary
                  : Colors.grey.shade300,
              child: Text(
                "${displayIndex + 1}",
                style: TextStyle(
                  color: isCompleted || isActive ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (displayIndex != displaySteps - 1)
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
