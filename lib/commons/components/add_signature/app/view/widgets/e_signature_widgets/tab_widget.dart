import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/draw_signature_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/sample_signature_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/saved_signatures_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/upload_signature_widget.dart';
import 'package:em_signer_flutter/commons/components/tabbar/app/views/tabbar_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignatureTabContent extends ConsumerWidget {
  final TextEditingController nameController;
  final bool isInitials;

  const SignatureTabContent({
    super.key,
    required this.nameController,
    this.isInitials = false,
  });

  List<String> _getTabs(bool isInitials) {
    return isInitials
        ? const ['Sample Initials', 'Draw', 'Upload']
        : const ['Sample Signatures', 'Draw', 'Upload', 'My Signatures'];
  }

  List<Widget> _getChildren({
    required TextEditingController nameController,
    required String? selectedFontFamily,
    required Function(String) onSignatureSelected,
    required bool isInitials,
  }) {
    final List<Widget> baseChildren = [
      // Sample Signatures/Initials tab
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: SampleSignatureWidget(
          nameController: nameController,
          selectedSignature: selectedFontFamily ?? '',
          onSignatureSelected: onSignatureSelected,
          isInitials: isInitials,
        ),
      ),
      // Draw tab - wrapped with Column to add the SizedBox
      const Column(
        children: [
          Expanded(
            child: DrawSignatureWidget(),
          ),
          // SizedBox(height: 84), // Fixed 84px space at bottom
        ],
      ),
      // Upload tab
      const UploadSignatureWidget(),
    ];

    // Add My Signatures tab if not in initials mode
    if (!isInitials) {
      baseChildren.add(const SavedSignaturesWidget());
    }

    return baseChildren;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signatureState = ref.watch(signatureProvider);
    final signatureViewModel = ref.read(signatureProvider.notifier);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.brandNeutral200),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: CustomTabBar(
            tabs: _getTabs(isInitials),
            onTabChanged: (index) {
              signatureViewModel.handleTabChange(
                index,
                nameController.text,
              );
            },
            //physics: const NeverScrollableScrollPhysics(),
            children: _getChildren(
              nameController: nameController,
              selectedFontFamily: signatureState.activeSignature?.fontFamily,
              onSignatureSelected: (fontFamily) =>
                  signatureViewModel.startTypedSignature(
                nameController.text,
                fontFamily,
              ),
              isInitials: isInitials,
            ),
          ),
        ),
      ),
      
    );
  }
}
