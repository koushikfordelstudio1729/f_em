import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/header_widget.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/providers/organization_applicant_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';

class OrganizationApplicantPage extends ConsumerStatefulWidget {
  const OrganizationApplicantPage({super.key});

  @override
  ConsumerState<OrganizationApplicantPage> createState() =>
      _OrganizationApplicantPageState();
}

class _OrganizationApplicantPageState
    extends ConsumerState<OrganizationApplicantPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(organizationApplicantProvider.notifier).initialized();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(organizationApplicantProvider);
    final viewModel = ref.read(organizationApplicantProvider.notifier);
    final currentPage = state.pages[state.currentPage - 1];
    final isConnected = ref.watch(connectivityNotifierProvider);

    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
              context,
              onRetry: () => debugPrint('Retry clicked'),
            );
      });
    }

    return PopScope(
      canPop: state.currentPage == 1,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        final currentStep = ref.read(organizationApplicantProvider).currentPage;

        if (currentStep == 1) {
          Navigator.of(context).pop(true);
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            viewModel.goToPreviousStep();
          });
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                    if (state.currentPage != 3) ...[
                    HeaderWidget(
                      headerText: 'Organisation applicant enrolment',
                      title: currentPage.title,
                      currentStep: state.currentPage,
                      totalSteps: state.totalSteps,
                    ),
                    const SizedBox(height: 8),
                    StepperWidget(
                      progressValue: state.currentPage / state.totalSteps,
                    ),
                    ],
                  Expanded(child: currentPage.widget),
                  const SizedBox(height: 16),
                  const FooterWidget(),
                  const SizedBox(height: 24),
                ],
              ),
              if (state.isLoading) const BackdropLoader(),
            ],
          ),
        ),
      ),
    );
  }
}
