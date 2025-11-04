import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/form_template_cta_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/form_template_header.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FormTemplateInitiationPage extends ConsumerWidget {
  final TemplateEntity template;
  final int? linkworklfowId;

  const FormTemplateInitiationPage(
      {super.key, required this.template, this.linkworklfowId = 0});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    final state = ref.watch(templatePageProvider);
    final currentPage = state.formTemplateFlowState
        .formTemplatePages[state.formTemplateFlowState.currentStep - 1];

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        ref.read(templatePageProvider.notifier).resetTemplateDetails();
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  FormTemplateHeader(
                    title: currentPage.title,
                    totalSteps: state.formTemplateFlowState.totalSteps,
                    currentStep: state.formTemplateFlowState.currentStep,
                  ),
                  const SizedBox(height: 8),
                  StepperWidget(
                    progressValue: (state.formTemplateFlowState.currentStep /
                        state.formTemplateFlowState.totalSteps),
                  ),
                  // Expanded(
                  //   child: SingleChildScrollView(
                  //     child: currentPage.widget,
                  //   ),
                  // ),
                  currentPage.widget,
                  FormTemplateCtaWidget(linkworklfowId: linkworklfowId),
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
