import 'dart:async';

import 'package:em_signer_flutter/commons/components/biometric_credential/app/provider/biometric_provider.dart';
import 'package:em_signer_flutter/commons/components/biometric_credential/app/views/biometric_bottomSheet_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/password_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:em_signer_flutter/pages/login_page/app/providers/login_page_provider.dart';
import 'package:em_signer_flutter/pages/login_page/app/view_models/login_page_state.dart';
import 'package:em_signer_flutter/pages/signup_page/app/views/widgets/data_region_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../commons/utils/services/centralized_local_storage_service.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  final FocusNode _emailFocus = FocusNode();
  Key _passwordFieldKey = UniqueKey();
  String? _previousPassword;
  late CentralizedLocalStorageService _storageService;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _storageService = CentralizedLocalStorageService();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _emailFocus.dispose();
    _animationController.dispose();
    super.dispose();
  }

  bool _hasPasswordAuth(LoginPageState state) =>
      state.loginEntity.loginModesEntity?.loginauthentication
          ?.any((auth) => auth.loginId == 1) ??
      false;

  bool _hasGoogleAuth(LoginPageState state) =>
      state.loginEntity.loginModesEntity?.loginauthentication
          ?.any((auth) => auth.loginId == 4) ??
      false;

  bool _hasSubscriberIDP(LoginPageState state) {
    return state.loginEntity.loginModesEntity?.subscriberIDP?.Issuer != null
        ? true
        : false;
  }

  bool _hasOffice365Auth(LoginPageState state) =>
      state.loginEntity.loginModesEntity?.loginauthentication
          ?.any((auth) => auth.loginId == 2) ??
      false;
  bool _hasOtpAuth(LoginPageState state) =>
      state.loginEntity.loginModesEntity?.loginauthentication
          ?.any((auth) => auth.loginId == 5) ??
      false;

  Widget _buildOtpSection(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginPageProvider);
    final viewModel = ref.read(loginPageProvider.notifier);
    if (!state.isOtpFieldVisible) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: AppLocalizations.of(context)?.enter_otp ?? 'Enter OTP'),
        const SizedBox(height: 8),
        TextField(
          onChanged: viewModel.updateOtp,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: SolidButtonWidget(
            label: AppLocalizations.of(context)?.verify ?? 'Verify',
            onPressed: viewModel.isOtpValid()
                ? () async {
                    final success = await viewModel.validateOtp(context, ref);
                    if (success) {
                      ref.read(bottomNavProvider).onHomePressed(context);
                    }
                  }
                : null,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordSection(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginPageProvider);
    final viewModel = ref.read(loginPageProvider.notifier);
    if (!_hasPasswordAuth(state)) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: AppLocalizations.of(context)?.password ?? 'Password'),
        const SizedBox(height: 8),
        PasswordTextFieldWidget(
          key: _passwordFieldKey,
          initialText: state.loginEntity.password ?? '',
          onTextChanged: viewModel.updatePassword,
          enableValidation: false,
        ),
        const SizedBox(height: 16),
        GestureDetector(
          child: B3Medium(
            text: AppLocalizations.of(context)?.forgot_password ??
                'Forgot password?',
            color: AppColors.brandPrimary600,
          ),
          onTap: () => viewModel.forgotPassword(context),
        ),
        const SizedBox(height: 16),
        if (_hasOtpAuth(state)) ...[
          Center(
            child: GestureDetector(
              child: B1Bold(
                text: 'Login with OTP',
                color: AppColors.brandPrimary600,
                textAlign: TextAlign.center,
              ),
              onTap: () => viewModel.loginWithMobileOTPUser(
                  state.loginEntity.emailId, ref, context),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ],
    );
  }

  Widget _buildSocialAuthSection(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginPageProvider);
    final viewModel = ref.read(loginPageProvider.notifier);
    final hasGoogle = _hasGoogleAuth(state);
    final hasOffice = _hasOffice365Auth(state);
    final hasSubscriberIDP = _hasSubscriberIDP(state);
    final hasOtp = _hasOtpAuth(state);

    // Check if any social auth method is available
    final hasSocialAuth = hasGoogle || hasOffice || hasSubscriberIDP;
    if (!hasSocialAuth) return const SizedBox.shrink();

    return Column(
      children: [
        // Divider with "Or login using" text
        Row(
          children: [
            Expanded(
                child: Container(height: 1, color: AppColors.brandNeutral200)),
            const SizedBox(width: 12),
            B4Bold(
              text: AppLocalizations.of(context)?.or_login_using ??
                  'Or login using',
              color: AppColors.brandNeutral400,
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Container(height: 1, color: AppColors.brandNeutral200)),
          ],
        ),
        const SizedBox(height: 24),

        // Google and Office 365 buttons in a row
        if (hasGoogle || hasOffice)
          Row(
            children: [
              if (hasGoogle)
                Expanded(
                  child: OutlinedButtonWidget(
                    label: AppLocalizations.of(context)?.google ?? 'Google',
                    iconPath: AppIcons.googleIcon,
                    borderColor: AppColors.brandNeutral300,
                    labelColor: AppColors.brandNeutral600,
                    onPressed: () =>
                        viewModel.loginUserWithGoogleOAuth(ref, context),
                  ),
                ),
              if (hasGoogle && hasOffice) const SizedBox(width: 16),
              if (hasOffice)
                Expanded(
                  child: OutlinedButtonWidget(
                    label: AppLocalizations.of(context)?.office_365 ??
                        'Office 365',
                    iconPath: AppIcons.officeIcon,
                    borderColor: AppColors.brandNeutral300,
                    labelColor: AppColors.brandNeutral600,
                    onPressed: () =>
                        viewModel.loginUserWithMicrosoftOAuth(ref, context),
                  ),
                ),
              // If only one button is present, add a dummy expanded widget to maintain layout
              if ((hasGoogle && !hasOffice) || (!hasGoogle && hasOffice))
                const Expanded(child: SizedBox()),
            ],
          ),

        // Subscriber IDP button as a full-width button
        if (hasSubscriberIDP) const SizedBox(height: 16),
        if (hasSubscriberIDP)
          OutlinedButtonWidget(
            label: 'Login with Subscriber IDP',
            borderColor: AppColors.brandNeutral300,
            labelColor: AppColors.brandNeutral600,
            onPressed: () {
              viewModel.loginWithOkta(
                  state.loginEntity.loginModesEntity!.subscriberIDP!,
                  ref,
                  context);
            },
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(loginPageProvider.notifier);
    final state = ref.watch(loginPageProvider);

    final email = state.loginEntity.emailId ?? '';
    final regions = state.loginEntity.dataRegions;
    final selected = state.loginEntity.selectedRegion;
    final isLoading = state.isLoading;

    // 1-region auto-select
    if (!isLoading &&
        regions != null &&
        regions.length == 1 &&
        selected == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        viewModel.updateRegion(regions.first);
      });
    }

    final hasFetchedRegions = regions != null;
    final hasRegions = regions != null && regions.isNotEmpty;
    final canContinue = EmailValidator.isValid(email) &&
        !isLoading &&
        hasFetchedRegions &&
        (!hasRegions || selected != null);

    final isPasswordVisible = state.isPasswordFieldVisible;
    final showMainFields = !isPasswordVisible;

    // reset password field key when password clears
    if (_previousPassword != null &&
        _previousPassword!.isNotEmpty &&
        (state.loginEntity.password?.isEmpty ?? true)) {
      _passwordFieldKey = UniqueKey();
    }
    _previousPassword = state.loginEntity.password;

    // animate password slide
    if (isPasswordVisible) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }

    // OTP takes over entirely
    if (state.isOtpFieldVisible) {
      return _buildOtpSection(context, ref);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showMainFields) ...[
          B3Medium(text: AppLocalizations.of(context)?.email_id ?? 'Email ID'),
          const SizedBox(height: 8),
          EmailTextFieldWidget(
            key: const Key('emailTextField'),
            focusNode: _emailFocus,
            initialText: email,
            onTextChanged: (e) async {
              _debounceTimer?.cancel();
              _debounceTimer =
                  Timer(const Duration(milliseconds: 1000), () async {
                final existing =
                    ref.read(loginPageProvider).loginEntity.dataRegions;

                viewModel.updateEmail(e);
                if (EmailValidator.isValid(e) && existing == null) {
                  await _storageService.saveData('EMAIL', e);
                  await viewModel.fetchDataRegion(e, context);
                }
              });
            },
            onBlurred: (e) async {
              final existing =
                  ref.watch(loginPageProvider).loginEntity.dataRegions;
              _debounceTimer?.cancel();
              if (EmailValidator.isValid(e) && existing == null) {
                await viewModel.fetchDataRegion(e, context);
              }
            },
          ),
          const SizedBox(height: 20),

          // only show drop-down if more than one region
          if (regions != null && regions.length > 1)
            DataRegionField(
              isDisabled: false,
              region: selected ?? DataRegionEntity(),
              regions: regions,
              onRegionSelected: viewModel.updateRegion,
            ),

          const SizedBox(height: 24),
        ],
        if (isPasswordVisible)
          SlideTransition(
            position: _slideAnimation,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: isPasswordVisible ? 1 : 0,
              child: _buildPasswordSection(context, ref),
            ),
          ),
        if (_hasPasswordAuth(state) && isPasswordVisible)
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: AppLocalizations.of(context)?.login ?? 'Login',
              onPressed: viewModel.isPasswordValid()
                  ? () async {
                      final regionCode =
                          state.loginEntity.selectedRegion?.code ?? '';
                      final success = await viewModel.loginUser(
                        email,
                        state.loginEntity.password,
                        regionCode,
                        ref,
                        context,
                      );
                      if (success) {
                        await _handlePostLogin(context, ref);
                      }
                    }
                  : null,
            ),
          ),
        if (showMainFields)
          Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: SolidButtonWidget(
                  label: AppLocalizations.of(context)?.continue_keyword ??
                      'Continue',
                  onPressed: canContinue
                      ? () async {
                          if (await viewModel.fetchLoginModes(context)) {
                            viewModel.openPasswordField();
                          }
                        }
                      : null,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  B3Regular(
                    text: AppLocalizations.of(context)?.dont_have_an_account ??
                        'Don’t have an account? ',
                    color: AppColors.brandNeutral600,
                  ),
                  GestureDetector(
                    onTap: () => context.pushReplacementNamed('SignUpPage'),
                    child: B3Medium(
                      text: AppLocalizations.of(context)?.create_an_account ??
                          'Create an account',
                      color: AppColors.brandPrimary600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        if (isPasswordVisible) ...[
          const SizedBox(height: 24),
          _buildSocialAuthSection(context, ref),
        ],
      ],
    );
  }

  Future<void> _handlePostLogin(BuildContext context, WidgetRef ref) async {
    context.goNamed('HomePage');
    final isEnabled =
        await ref.read(biometricProvider.notifier).checkBiometricEnabled();
    print('Biometric enabled: $isEnabled');
    if (!isEnabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        openCustomBottomSheet(
          context: context,
          child: const BiometricBottomsheetWidget(),
        );
      });
    }
  }
}
