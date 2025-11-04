import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/kyc_application_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StepItemWithLine extends StatelessWidget {
  final StepItemEntity step;
  final bool showLine;
  final bool isLast;

  const StepItemWithLine({
    super.key,
    required this.step,
    required this.showLine,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepIndicator(),
          const SizedBox(width: 12),
          _buildStepContent(),
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: step.isCompleted
                ? AppColors.stateGreen200
                : AppColors.brandSecondary200,
          ),
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: step.isCompleted
                  ? AppColors.stateGreen500
                  : AppColors.brandSecondary500,
            ),
          ),
        ),
        if (showLine)
          Container(
            width: 1,
            height: 40,
            color: const Color(0xFF0E9F6E),
            margin: const EdgeInsets.symmetric(vertical: 4),
          ),
      ],
    );
  }

  Widget _buildStepContent() {
    return Expanded(
      child: Container(
        padding: EdgeInsets.only(
          bottom: showLine ? 0 : 12,
          top: 0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStepTitle(),
            const SizedBox(height: 4),
            _buildTimestamp(),
          ],
        ),
      ),
    );
  }

  Widget _buildStepTitle() {
    return Row(
      children: [
        Expanded(
          child: Text(
            step.title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.brandNeutral900,
            ),
          ),
        ),
        if (step.isCompleted)
          SvgPicture.asset(
            AppIcons.checkCircleIcon,
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              AppColors.stateGreen500,
              BlendMode.srcIn,
            ),
          )
        else if (step.isAwaiting)
          const Text(
            'Awaiting',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.brandSecondary500,
              fontWeight: FontWeight.w500,
            ),
          ),
      ],
    );
  }

  Widget _buildTimestamp() {
    return Text(
      step.timestamp,
      style: TextStyle(
        fontSize: 12,
        color: Colors.grey[600],
      ),
    );
  }
}
