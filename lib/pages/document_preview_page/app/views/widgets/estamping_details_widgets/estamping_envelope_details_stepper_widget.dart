import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EstampingEnvelopeDetailsStepperWidget extends ConsumerWidget {
  const EstampingEnvelopeDetailsStepperWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(globalEnvelopeProvider);

    // Calculate the progress value between 0 and 1
    double progressValue = state.estampingDetailsTotalSteps > 0
        ? state.estampingDetailsCurrentStep / state.estampingDetailsTotalSteps
        : 0.0;

    return Container(
      height: 8.0, // Customize the height if needed
      decoration: BoxDecoration(
        color: const Color(0xFFD9D9D9), // Background color
        borderRadius: BorderRadius.circular(0), // No border radius
      ),
      child: Stack(
        children: [
          // Background
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFD9D9D9), // Background color
              borderRadius: BorderRadius.circular(0), // No border radius
            ),
          ),
          // Foreground (progress bar)
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(0),
              right: Radius.circular(12),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  width: constraints.maxWidth * progressValue,
                  color: AppColors.accentPurple400,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
