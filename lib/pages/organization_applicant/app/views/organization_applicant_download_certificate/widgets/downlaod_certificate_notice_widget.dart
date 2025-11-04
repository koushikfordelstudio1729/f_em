import 'dart:ffi';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DownloadCertificateNoticeWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final VoidCallback onBack;

  const DownloadCertificateNoticeWidget({super.key, required this.onPressed, required this.onBack});

  static const List<String> _instructions = [
    'Before you proceed to download, please insert the USB token in which you want to download the certificate.',
    'Install the token drivers by clicking: Click Here (if the drivers are not installed in your computer)',
    'Now proceed to enter the digital certificate application number and password sent by us to your mobile number registered with us. (please see right side of this page)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: _buildHeader(context),
                ),
              ),
              Expanded(child: _buildBody()),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: SolidButtonWidget(
          onPressed: onPressed,
          label: 'I understand',
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onBack,
          child: SvgPicture.asset(
            AppIcons.leftArrowIcon,
            width: 24.0,
            height: 24.0,
            colorFilter: const ColorFilter.mode(
              AppColors.brandNeutral900,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(height: 16),
        H1Medium(text: "Notice"),
      ],
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B1Medium(
            text: 'Compatibility:',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 24),
          ..._instructions.map((text) => _buildChecklistItem(text)).toList(),
          const SizedBox(height: 20),
          _buildImportantNoteBox(),
        ],
      ),
    );
  }

  Widget _buildChecklistItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            AppIcons.checkCircleIcon,
            width: 20,
            height: 20,
            colorFilter:
                const ColorFilter.mode(Color(0xFF34C759), BlendMode.srcIn),
          ),
          const SizedBox(width: 12),
          Expanded(child: B3Medium(text: text)),
        ],
      ),
    );
  }

  Widget _buildImportantNoteBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: const Color(0xFFFFF6F0),
        shape: AppBorders.dashedBorder(
          dashWidth: 8.0,
          dashSpace: 6.0,
          strokeWidth: 1.0,
          color: const Color(0xFFFFA726),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B3Bold(
            text: 'Important note',
            color: const Color(0xFF131313),
          ),
          const SizedBox(height: 4),
          _buildBulletPoint('1. For Digital Signature certificates:'),
          _buildSubBulletWithHeader('a.',
              'Class 2 and Class 3 Digital Signature Certificates download is allowed in USB Crypto token Only'),
          _buildSubBulletWithHeader('b.',
              'Do no close the browser or remove the token till the certificate is downloaded'),
          const SizedBox(height: 12),
          _buildBulletPoint('2. For Document Signer certificates:'),
          _buildSubBulletWithHeader('a.',
              'Please do not insert any USB crypto token in the computer during download'),
          _buildSubBulletWithHeader('b.',
              'After download, the certificate will be available in the browser as per the path: Tools > Internet options > Content > Certificates > Personal'),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: B4Medium(
        text: text,
        color: AppColors.brandNeutral600,
      ),
    );
  }

  Widget _buildSubBulletWithHeader(String header, String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B4Medium(
            text: header,
            color: AppColors.brandNeutral600,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: B4Regular(
              text: text,
              color: AppColors.brandNeutral600,
              maxLines: null,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}
