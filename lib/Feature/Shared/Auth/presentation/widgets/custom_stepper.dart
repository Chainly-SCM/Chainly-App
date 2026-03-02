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
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              child: AnimatedScale(
                scale: isActive ? 1.15 : 1.0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: isCompleted || isActive
                      ? AppColors.primary
                      : Colors.grey.shade300,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: isCompleted
                        ? Icon(
                            Icons.check,
                            key: const ValueKey('check'),
                            color: Colors.white,
                            size: 18,
                          )
                        : Text(
                            "${displayIndex + 1}",
                            key: ValueKey(displayIndex),
                            style: TextStyle(
                              color: isCompleted || isActive
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ),
            if (displayIndex != displaySteps - 1)
              Stack(
                children: [
                  Container(
                    width: 50,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    width: isCompleted ? 50 : 0,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
          ],
        );
      }),
    );
  }
}
