import 'dart:async';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/password_textfield_multi_validation_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/environment/global_environment.dart';
import 'package:em_signer_flutter/pages/signup_page/app/providers/signup_page_provider.dart';
import 'package:em_signer_flutter/pages/signup_page/app/views/widgets/data_region_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../commons/utils/services/centralized_local_storage_service.dart';

class CreateAccountForm extends ConsumerStatefulWidget {
  const CreateAccountForm({super.key});

  @override
  ConsumerState<CreateAccountForm> createState() => _CreateAccountFormState();
}

class _CreateAccountFormState extends ConsumerState<CreateAccountForm> {
  Timer? _debounce;
  late CentralizedLocalStorageService _storageService;

  @override
  void initState() {
    super.initState();
    _storageService = CentralizedLocalStorageService();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(signupPageProvider.notifier);
    final state = ref.watch(signupPageProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(
              text: AppLocalizations.of(context)?.name ??
                  'Name', // Localized text
            ),
            const SizedBox(height: 8),
            AlphabeticTextfieldWidget(
              initialText: state.user.name ?? '',
              hintText: AppLocalizations.of(context)?.user_name_ex ??
                  'e.g. John Doe', // Localized hint
              onTextChanged: (name) {
                viewModel.updateName(name);
              },
            ),
          ],
        ),
        const SizedBox(height: 20.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(
              text: AppLocalizations.of(context)?.email_id ??
                  'Email ID', // Localized text
            ),
            const SizedBox(height: 8),
            EmailTextFieldWidget(
              initialText: state.user.email ?? '',
              hasError: state.emailAlreadyExists,
              onTextChanged: (email) {
                viewModel.updateEmail(email);
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(const Duration(milliseconds: 500), () async {
                  if (EmailValidator.isValid(email) &&
                      state.user.dataRegions == null) {
                    // viewModel.updateEmail(email);

                    viewModel.fetchDataRegion(email);
                  }
                });
              },
            ),
            if (state.emailAlreadyExists)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    AppIcons.infoIcon,
                    height: 16.0,
                    width: 16.0,
                    colorFilter: const ColorFilter.mode(
                      AppColors.stateRed600,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 4.0),
                  Flexible(
                    child: B4Medium(
                      text: AppLocalizations.of(context)
                              ?.email_already_registered ??
                          'This email has already been registered', // Localized error
                      color: AppColors.stateRed600,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: 20.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(
              text: AppLocalizations.of(context)?.password ??
                  'Password', // Localized text
            ),
            const SizedBox(height: 8),
            PasswordTextFieldMultiValidationWidget(
              initialText: state.user.password ?? '',
              onTextChanged: (password) {
                viewModel.updatePassword(password);
              },
            ),
          ],
        ),
        const SizedBox(height: 20.0),
        if (state.user.dataRegions != null &&
            state.user.dataRegions!.isNotEmpty &&
            state.user.dataRegions!.length > 1)
          DataRegionField(
            isDisabled: state.user.dataRegions == null,
            region: state.selectedRegion ?? DataRegionEntity(),
            regions: state.user.dataRegions ?? [],
            onRegionSelected: (region) {
              print('Selected Region is  ${region.APIENDpoint}');
              _storageService.saveData(
                  'selectedRegion',
                  region.APIENDpoint!
                      .substring(0, region.APIENDpoint!.length - 1));
              viewModel.updateRegion(region);
            },
          ),
        const SizedBox(height: 24.0),
        SizedBox(
          width: double.infinity,
          child: SolidButtonWidget(
            label: AppLocalizations.of(context)?.create_an_account ??
                'Create an account', // Localized button label
            onPressed: viewModel.isFormValid()
                ? () async {
                    bool isinValid = await viewModel.checkDispoableEmail(
                        ref.read(signupPageProvider).user.email!);
                    // String api_end_points = GlobalEnvironment.apiBaseUrl;

                    if (isinValid) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const ErrorSnackbarWidget(
                                  message:
                                      'We currently only allow corporate email addresses for registration')
                              .createSnackBar());
                    } else {
                      viewModel.createAccount(context, ref);
                    }
                    //   if(isinValid){
                    //     ScaffoldMessenger.of(context).showSnackBar(const ErrorSnackbarWidget(message: 'We are currently only allow corporate email addresses for registration').createSnackBar());
                    // }else{
                    //   viewModel.createAccount(context, ref);
                    // }
                  }
                : null,
          ),
        ),
      ],
    );
  }
}
