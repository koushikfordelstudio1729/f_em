import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/views/pdf_viewer_from_base64_new.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/authenticate_for_esign_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SignedDocumentPreviewScreen extends ConsumerStatefulWidget {
  const SignedDocumentPreviewScreen({super.key});

  @override
  ConsumerState<SignedDocumentPreviewScreen> createState() =>
      _SignedDocumentPreviewScreenState();
}

class _SignedDocumentPreviewScreenState
    extends ConsumerState<SignedDocumentPreviewScreen> {
  final scrollEnabled = ValueNotifier<bool>(true);

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authenticateForEsignProvider);
    final viewmodel = ref.read(authenticateForEsignProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFFF1F1F1),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: viewmodel.handleBack,
                          child: SvgPicture.asset(
                            AppIcons.leftArrowIcon,
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Signed document preview',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    if (state.signedDocuments.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                            Expanded(
                            child: Text(
                              'Certificate: ${state.certificateId}',
                              style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            ),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.brandPrimary50,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  '${1}/${state.signedDocuments.length}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                    color: AppColors.brandPrimary700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              GestureDetector(
                                onTap: viewmodel.handlePageDown,
                                child: SvgPicture.asset(
                                  AppIcons.downArrowIcon,
                                  width: 16,
                                  height: 16,
                                ),
                              ),
                              const SizedBox(width: 16),
                              GestureDetector(
                                onTap: viewmodel.handleDelete,
                                child: SvgPicture.asset(
                                  AppIcons.deleteIcon,
                                  width: 20,
                                  height: 20,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.stateRed700,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              GestureDetector(
                                onTap: viewmodel.handleMerge,
                                child: SvgPicture.asset(
                                  AppIcons.mergeIcon,
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    if (state.signedDocuments.isEmpty)
                      const Text(
                        'No signed documents available.',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.brandNeutral600,
                        ),
                      ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
              Expanded(
                child: PdfViewerFromBase64New(
                  base64Strings: state.signedDocuments,
                  scrollEnabled: scrollEnabled,
                ),
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: SolidButtonWidget(
                            label: 'Done',
                            onPressed: viewmodel.handleDocPreviewDone,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const FooterWidget(),
                    const SizedBox(height: 10),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
