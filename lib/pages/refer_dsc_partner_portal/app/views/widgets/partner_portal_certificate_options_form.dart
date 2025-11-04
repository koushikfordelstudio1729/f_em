import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/providers/refer_dsc_partner_portal_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class PartnerPortalCertificateOptionsForm extends ConsumerWidget {
  const PartnerPortalCertificateOptionsForm({super.key});

  Widget _buildSection({
    required String title,
    required String? selected,
    required List<String> options,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: title),
        const SizedBox(height: 8.0),
        ...List.generate(options.length, (index) {
          final value = options[index];
          return Column(
            children: [
              InkWell(
                onTap: () => onChanged(value),
                child: Row(
                  children: [
                    Radio<String>(
                      value: value,
                      groupValue: selected,
                      onChanged: (val) => onChanged(val!),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                    B3Medium(text: value),
                  ],
                ),
              ),
              if (index != options.length - 1) const SizedBox(height: 14.0),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildDivider() => Container(
        height: 1,
        margin: const EdgeInsets.symmetric(vertical: 24.0),
        color: Colors.black.withOpacity(0.2),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(referDscPartnerPortalProvider);
    final viewModel = ref.read(referDscPartnerPortalProvider.notifier);

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.indigo.shade200.withOpacity(0.5)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1C1B4BB9),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSection(
            title: "Certificate for",
            selected: state.certificateFor,
            options: viewModel.getCertificateForOptions,
            onChanged: viewModel.setCertificateFor,
          ),
          _buildDivider(),
          _buildSection(
            title: "Certificate type",
            selected: state.certificateType,
            options: viewModel.getCertificateTypeOptions,
            onChanged: viewModel.setCertificateType,
          ),
          _buildDivider(),
          _buildSection(
            title: "Certificate validity",
            selected: state.certificateValidity,
            options: viewModel.getCertificateValidityOptions,
            onChanged: viewModel.setCertificateValidity,
          ),
          _buildDivider(),
          _buildSection(
            title: "Download to",
            selected: state.downloadTo,
            options: viewModel.getDownloadToOptions,
            onChanged: viewModel.setDownloadTo,
          ),
        ],
      ),
    );
  }
}
