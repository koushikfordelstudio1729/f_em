import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StepperWidget extends ConsumerWidget {
  final double progressValue;

  const StepperWidget({
    super.key,
    required this.progressValue,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(docInitiationPageProvider);

    return Container(
      height: 8.0, // Customize the height if needed
      decoration: BoxDecoration(
        color: const Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(0),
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
          // Foreground (progress)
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
