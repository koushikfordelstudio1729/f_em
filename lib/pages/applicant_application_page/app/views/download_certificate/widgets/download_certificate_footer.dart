import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_state.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/widgets/kyc_application_coustom_buttomSheet.dart';
import 'package:flutter/material.dart';

class DownloadCertificateFooter extends StatelessWidget {
  final DownloadCertificateState state;
  final VoidCallback onCancelPressed;
  final VoidCallback onDownloadPressed;

  const DownloadCertificateFooter({
    super.key,
    required this.state,
    required this.onCancelPressed,
    required this.onDownloadPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: "Cancel",
                  onPressed: onCancelPressed,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  isEnabled: state.canDownload,
                  label: state.isDownloading ? "Downloading..." : "Download",
                  onPressed: state.canDownload
                      ? () => _showDownloadSuccessBottomSheet(context)
                      : null,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const FooterWidget(),
        const SizedBox(height: 12),
      ],
    );
  }

  void _showDownloadSuccessBottomSheet(BuildContext context) {
    openCustomBottomSheet(
      context: context,
      child: KycApplicationCoustomButtomsheet(
        imageAsset: AppImages.iconParkSuccess,
        title: 'DSC certificate downloaded\nsuccessfully on this mobile!',
        buttonLabel: 'Okay',
        onButtonPressed: () {
          Navigator.pop(context); // Close bottom sheet
          onDownloadPressed(); // Call the actual download logic
        },
      ),
    );
  }
}
