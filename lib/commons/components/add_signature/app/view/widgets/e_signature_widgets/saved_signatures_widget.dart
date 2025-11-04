import 'dart:convert';

import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SavedSignaturesWidget extends ConsumerWidget {
  const SavedSignaturesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signatureState = ref.watch(signatureProvider);

    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: signatureState.mySignatures.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    H3Medium(
                      text: 'No previous signatures',
                      color: AppColors.brandNeutral700,
                    ),
                  ],
                ),
              )
            : ListView(
                children:
                    List.generate(signatureState.mySignatures.length, (index) {
                  final signature = signatureState.mySignatures[index];
                  final isSelected =
                      signatureState.selectedMySignature == signature;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 32,
                        alignment: Alignment.centerLeft,
                        child: B3Medium(
                          text: 'Signature ${index + 1}',
                          color: AppColors.brandNeutral900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () {
                          // Update the selected signature when tapping anywhere on the container
                          ref
                              .read(signatureProvider.notifier)
                              .updateSelectedMySignature(signature);
                        },
                        child: Container(
                          height: 62,
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.brandPrimary600
                                  : AppColors.brandNeutral400,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 20,
                                width: 20,
                                alignment: Alignment.center,
                                child: Radio(
                                  value:
                                      signature, // Set this to the current signature
                                  groupValue: signatureState
                                      .selectedMySignature, // This is what's selected
                                  activeColor: AppColors.brandPrimary600,
                                  onChanged: (value) {
                                    if (value != null) {
                                      ref
                                          .read(signatureProvider.notifier)
                                          .updateSelectedMySignature(value);
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Container(
                                    height: 32,
                                    alignment: Alignment.centerLeft,
                                    child: Image.memory(
                                      base64Decode(signature),
                                      gaplessPlayback: true,
                                    )),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ));
  }
}
