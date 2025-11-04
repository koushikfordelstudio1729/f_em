import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VideoVerificationPage extends StatelessWidget {
  const VideoVerificationPage({super.key});

  static const List<String> _instructions = [
    'Please ensure the video duration exceeds the minimum requirement of 20s (Individual) and 40s (organisation)',
    'Make sure you are in a well lit area',
    'Position your face properly in the frame',
    'Avoid wearing any kind of accessories',
    'Video should preferably be on plain white background',
    'Ensure your face is visible throughout the recording',
    'Read the highlighted words & make sure to speak clearly',
    'Please keep only original documents for non-aadhaar KYC types and hold with your fingers on the edges and show it at least for 5 seconds',
    'When holding ID and documents, please refer images below:',
  ];

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

Widget _buildBody(BuildContext context) {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildHeaderSection(),
        const SizedBox(height: 24),
        _buildWarningNotice(),
        const SizedBox(height: 24),
        _buildInstructionsList(),
        const SizedBox(height: 24),
        _buildIllustrations(),
        const SizedBox(height: 24),
      ],
    ),
  );
}


  Widget _buildHeaderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(
          text: 'Instruction guide',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        B3Medium(
          text: 'Follow these instructions for video verification:',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 24),
        Center(
          child: _buildInstructionImage(),
        ),
      ],
    );
  }

  Widget _buildInstructionImage() {
    return Container(
      width: 111,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Image.asset(
        AppImages.videoInstructionGuide,
        width: 111,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildWarningNotice() {
    return Padding(
      padding: const EdgeInsets.symmetric(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: ShapeDecoration(
          color: AppColors.brandSecondary50,
          shape: AppBorders.dashedBorder(
            dashWidth: 8.0,
            dashSpace: 6.0,
            strokeWidth: 1.0,
            color: AppColors.brandSecondary300,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: B4Medium(
          text:
              'Only applicant should appear for video verification. Identity theft is a criminal offence & shall be dealt severely by eMudhra Limited',
          color: AppColors.brandNeutral600,
        ),
      ),
    );
  }

  Widget _buildInstructionsList() {
    return Column(
      children: _instructions
          .map((instruction) => _buildInstructionItem(instruction))
          .toList(),
    );
  }

  Widget _buildInstructionItem(String instruction) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            child: SvgPicture.asset(
              AppIcons.checkCircleIcon,
              width: 20,
              height: 20,
              colorFilter: const ColorFilter.mode(
                Color(0xFF34C759),
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildInstructionText(instruction),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionText(String instruction) {
    // Check if this is the instruction that contains "original documents for non-aadhaar KYC types"
    if (instruction.contains('original documents for non-aadhaar KYC types')) {
      return RichText(
        text: TextSpan(
          style: TextStyles.b3Medium(),
          children: [
            const TextSpan(text: 'Please keep only '),
            TextSpan(
              text: 'original documents for non-aadhaar KYC types',
              style: TextStyles.b3Bold(),
            ),
            const TextSpan(
                text:
                    ' and hold with your fingers on the edges and show it at least for 5 seconds'),
          ],
        ),
      );
    }

    // For all other instructions, return regular text
    return B3Medium(
      text: instruction,
    );
  }

  Widget _buildIllustrations() {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const SizedBox(width: 24),
        Expanded(child: _buildIllustration(AppImages.videoInstructionGuideA)),
        const SizedBox(width: 24),
        Expanded(child: _buildIllustration(AppImages.videoInstructionGuideB)),
        const SizedBox(width: 24),
      ],
    );
  }

  Widget _buildIllustration(String imagePath) {
    return Container(
      width: double.infinity,
      height: 158,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Image.asset(
        imagePath,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildFooterMessage() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: B3Regular(
        text: 'Please be mindful that we\'ll record your face & background',
        color: AppColors.brandNeutral600,
        textAlign: TextAlign.center,
      ),
    );
  }
}
