import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'download_certificate_provider.dart';
import 'widgets/download_certificate_header.dart';
import 'widgets/download_certificate_content.dart';
import 'widgets/download_certificate_footer.dart';

class DownloadCertificatePage extends ConsumerStatefulWidget {
  final String? certificateId;

  const DownloadCertificatePage({
    super.key,
    this.certificateId,
  });

  @override
  ConsumerState<DownloadCertificatePage> createState() =>
      _DownloadCertificatePageState();
}

class _DownloadCertificatePageState
    extends ConsumerState<DownloadCertificatePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(downloadCertificateViewmodelProvider.notifier)
          .initializePage(widget.certificateId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(downloadCertificateViewmodelProvider);
    final viewmodel = ref.watch(downloadCertificateViewmodelProvider.notifier);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.brandPrimary100,
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              const HomeHeaderWidget(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      DownloadCertificateHeader(
                        onBackPressed: () => context.pop(),
                      ),
                      const SizedBox(height: 16),
                      DownloadCertificateContent(
                        state: state,
                        viewmodel: viewmodel,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: DownloadCertificateFooter(
                  state: state,
                  onCancelPressed: viewmodel.handleCancel,
                  onDownloadPressed: viewmodel.downloadCertificate,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
