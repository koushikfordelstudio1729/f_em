import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/add_signature_entity.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/selected_signature_list_item.dart';
import 'package:flutter/material.dart';

class SelectedSignaturesList extends StatelessWidget {
  final List<SignatureEntity> signatures;
  final Map<String, double> progressMap;
  final Function(SignatureEntity) onRemoveSignature;
  final bool isInitials;

  const SelectedSignaturesList({
    super.key,
    required this.signatures,
    required this.progressMap,
    required this.onRemoveSignature,
    this.isInitials = false,
  });

  String _getFileType() {
    return isInitials ? 'initials' : 'signature';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...signatures.map((signature) {
          double progress =
              progressMap[signature.id] ?? signature.uploadProgress ?? 0.0;
          return Column(
            children: [
              SelectedSignatureListItem(
                signature: signature,
                progress: progress,
                onRemoveSignature: onRemoveSignature,
                isInitials: isInitials,
                fileType: _getFileType(),
              ),
              const SizedBox(height: 12),
            ],
          );
        }),
      ],
    );
  }
}
