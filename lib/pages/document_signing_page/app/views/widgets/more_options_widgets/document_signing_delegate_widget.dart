import 'dart:async';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/widgets/search_delegates_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'widgets/reason_field.dart';

class DelegateSomeoneWidget extends ConsumerStatefulWidget {
  const DelegateSomeoneWidget({super.key});

  @override
  ConsumerState<DelegateSomeoneWidget> createState() =>
      _DelegateSomeoneWidgetState();
}

class _DelegateSomeoneWidgetState extends ConsumerState<DelegateSomeoneWidget> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  void _openSearchDelegate() {
    final viewModel = ref.read(documentSigningPageProvider.notifier);
    openCustomBottomSheet(
      context: context,
      child: SearchDelegatesWidget(
        onDelegateSelected: (name, email) {
          viewModel.updateDelegateUserName(name);
          viewModel.updateDelegateUserEmail(email);
          nameController.text = name;
          emailController.text = email;
          viewModel.filterUsersForDelegateByEmail('');
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(documentSigningPageProvider.notifier);
    final state = ref.watch(documentSigningPageProvider);

    return Material(
      color: Colors.transparent,
      child: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(16),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    H3Medium(text: 'Delegate to someone else'),
                    const SizedBox(height: 24),

                    // Name Field
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        B3Medium(text: 'Name'),
                        const SizedBox(height: 8),
                        InkWell(
                          onTap: _openSearchDelegate,
                          borderRadius: BorderRadius.circular(8.0),
                          child: TextFormField(
                            controller: nameController,
                            readOnly: true,
                            enabled: false,
                            style: TextStyles.b3Medium(),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.transparent,
                              hintText: 'e.g Jane Doe',
                              hintStyle: TextStyles.b3Medium(
                                color: AppColors.brandNeutral400,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  start: 16.0,
                                  end: 8.0,
                                ),
                                child: SvgPicture.asset(
                                  AppIcons.searchIcon,
                                  width: 18,
                                  height: 18,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.brandNeutral600,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              prefixIconConstraints: const BoxConstraints(
                                minWidth: 42,
                                minHeight: 42,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                  color: AppColors.brandNeutral200,
                                  width: 1.0,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                  color: AppColors.brandNeutral200,
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                  color: AppColors.brandPrimary600,
                                  width: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Email Field
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        B3Medium(text: 'Email ID'),
                        const SizedBox(height: 8),
                        InkWell(
                          onTap: _openSearchDelegate,
                          borderRadius: BorderRadius.circular(8.0),
                          child: TextFormField(
                            controller: emailController,
                            readOnly: true,
                            enabled: false,
                            style: TextStyles.b3Medium(),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.transparent,
                              hintText: 'e.g. name@example.com',
                              hintStyle: TextStyles.b3Medium(
                                color: AppColors.brandNeutral400,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                  color: AppColors.brandNeutral200,
                                  width: 1.0,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                  color: AppColors.brandNeutral200,
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: const BorderSide(
                                  color: AppColors.brandPrimary600,
                                  width: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Reason Field
                    ReasonField(
                      hintText:
                          'Specify the reason for delegating the envelope',
                      isMaximumLimit: true,
                      title: 'Reason of Delegation',
                      onChanged: (value) {
                        viewModel.updateDelegateUserReason(value);
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: 16,
                top: 8,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: SolidButtonWidget(
                  isLoading: state.isLoading,
                  isEnabled: !state.isLoading,
                  label: 'Delegate',
                  onPressed: (state.delegateToSomeoneEntity.name.isNotEmpty &&
                          state.delegateToSomeoneEntity.reason.isNotEmpty &&
                          state.delegateToSomeoneEntity.email.isNotEmpty)
                      ? () async {
                          viewModel.delegateWorkflow(context, ref);
                          Future.delayed(const Duration(seconds: 2));
                        }
                      : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
