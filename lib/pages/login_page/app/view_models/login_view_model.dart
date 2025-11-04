import 'package:em_signer_flutter/commons/components/biometric_credential/app/provider/biometric_provider.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/info_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/data/models/login_response.dart';
import 'package:em_signer_flutter/commons/data/models/subscriber_idp.dart';
import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/login_authentication_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/login_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/login_response_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/subscriber_idp_entity.dart';
import 'package:em_signer_flutter/commons/environment/global_environment.dart';
import 'package:em_signer_flutter/commons/presenters/providers/data_repository_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/login_page/app/providers/login_page_provider.dart';
import 'package:em_signer_flutter/pages/login_page/app/view_models/login_page_state.dart';
import 'package:em_signer_flutter/pages/login_page/domain/entities/change_password_entity.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/forgot_password_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/login_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/login_with_mobile_otp_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/login_with_otp_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/sign_in_with_google_o_auth_usecase.dart';
import 'package:em_signer_flutter/pages/login_page/domain/usecases/sign_in_with_microsoft_o_auth_usecase.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_settings_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

import '../../../../commons/components/textfield/domain/entities/validation_message_entity.dart';
import '../../../../commons/constants/app_colors.dart';
import '../../../../commons/constants/app_icons.dart';
import '../../../../commons/domain/usecases/get_regions_data_usecase.dart';
import '../../domain/usecases/get_login_modes_usecase.dart';
import '../../domain/usecases/sign_in_with_subscriber_idp_usecase.dart';

class LoginViewModel extends StateNotifier<LoginPageState>
    with ResettableNotifier<LoginPageState> {
  final GetRegionsDataUsecase _getRegionsDataUsecase;
  final LoginUsecase _loginUsecase;
  final LoginWithOtpUsecase _loginWithOtpUsecase;
  final GetSelectedLoginModesUsecase _getSelectedLoginModes;
  final SignInWithGoogleOAuthUsecase _signInWithGoogleOAuthUsecase;
  final SignInWithSubscriberIDPUsecase _signInWithSubscriberIDPUsecase;
  final SignInWithMicrosoftOAuthUsecase _signInWithMicrosoftOAuthUsecase;
  final NotificationService _notificationService;
  final ForgotPasswordUsecase _forgotPasswordUsecase;
  final CentralizedLocalStorageService _centralizedLocalStorageService;
  final LoginWithMobileOtpUsecase _loginWithMobileOTPUsecase;

  LoginViewModel(
    this._getRegionsDataUsecase,
    this._loginUsecase,
    this._getSelectedLoginModes,
    this._signInWithGoogleOAuthUsecase,
    this._signInWithMicrosoftOAuthUsecase,
    this._notificationService,
    this._forgotPasswordUsecase,
    this._signInWithSubscriberIDPUsecase,
    this._loginWithOtpUsecase,
    this._loginWithMobileOTPUsecase,
    this._centralizedLocalStorageService,
  ) : super(LoginPageState());

  void resetLoginPageState() {
    print('Resetting LoginPageState...');
    state = LoginPageState();
    print('LoginPageState reset complete');
  }

  void updateEmail(String email) {
    state = state.copyWith(
      // clear out everything that came from the old email
      loginEntity: LoginEntity(emailId: email),
      isPasswordFieldVisible: false, // hide password section
      isOtpFieldVisible: false, // hide OTP section
    );
  }

  void updatePassword(String password) {
    state = state.copyWith(
      loginEntity: state.loginEntity.copyWith(password: password),
    );
  }

  void updateOffice365AccessToken(String office365AccessToken) {
    state = state.copyWith(
      loginEntity: state.loginEntity.copyWith(
        office365AccessToken: office365AccessToken,
      ),
    );
  }

  void updateGoogleAccessToken(String googleAccessToken) {
    state = state.copyWith(
      loginEntity: state.loginEntity.copyWith(
        googleAccessToken: googleAccessToken,
      ),
    );
  }

  Future<void> updateRegion(DataRegionEntity region) async {
    // Update the state
    state = state.copyWith(
      loginEntity: state.loginEntity.copyWith(selectedRegion: region),
    );

    if (region.APIENDpoint != null) {
      await _centralizedLocalStorageService.saveData(
          'selectedRegion', region.APIENDpoint);
      print('Saved region to storage: ${region.APIENDpoint}');
    }
  }

  void resetForm() {
    state = state.copyWith(
      isPasswordFieldVisible: false,
      loginEntity: state.loginEntity.copyWith(
        emailId: '',
        password: '',
        selectedRegion: null,
      ),
    );
  }

  void resetPassword() {
    state = state.copyWith(
      loginEntity: state.loginEntity.copyWith(
        password: '',
      ),
    );

    print('password - ${state.loginEntity.password}');
  }

  bool isMainFieldValid() {
    if (!GlobalEnvironment.apiBaseUrl
            .contains('https://demoapi.emsigner.com') &&
        state.loginEntity.dataRegions != null &&
        state.loginEntity.dataRegions!.isNotEmpty) {
      return state.loginEntity.emailId != null &&
          state.loginEntity.emailId!.isNotEmpty &&
          EmailValidator.isValid(state.loginEntity.emailId!) &&
          state.loginEntity.selectedRegion != null;
    } else {
      return state.loginEntity.emailId != null &&
          state.loginEntity.emailId!.isNotEmpty &&
          (state.loginEntity.selectedRegion != null ||
              (state.loginEntity.dataRegions != null &&
                  state.loginEntity.dataRegions!.isEmpty)) &&
          EmailValidator.isValid(state.loginEntity.emailId!);
    }
  }

  bool isPasswordValid() {
    return state.loginEntity.password != null &&
        state.loginEntity.password!.isNotEmpty;
  }

  Future<void> fetchDataRegion(
    String email,
    BuildContext context,
  ) async {
    print('Fetching data region for email: $email');
    if (email.isEmpty) {
      print('Email is empty, resetting data regions');
      state = state.copyWith(
        loginEntity: state.loginEntity.copyWith(dataRegions: []),
      );
      return;
    }

    if (!mounted) return;

    try {
      state = state.copyWith(
        isLoading: true,
        loginEntity: state.loginEntity.copyWith(emailId: email),
      );

      print('Fetching regions for email: $email');

      final regions = await _getRegionsDataUsecase.call(email);

      print('***!!! Regions: $regions');

      if (!mounted) return;

      state = state.copyWith(
        loginEntity: state.loginEntity.copyWith(dataRegions: regions),
        isLoading: false,
      );
    } catch (error) {
      if (!mounted) return;

      state = state.copyWith(isLoading: false);

      String errorMessage;
      if (error is CustomException) {
        errorMessage = error.message;
      } else {
        errorMessage = 'Failed to fetch regions. Please try again later.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        ErrorSnackbarWidget(
          message: errorMessage,
          isDismissible: true,
        ).createSnackBar(),
      );

      print('Error fetching regions: $error');
    }
  }

  Future<bool> fetchLoginModes(BuildContext context) async {
    try {
      if (!mounted) return false;
      state = state.copyWith(isLoading: true);
      String? selectedRegion = state.loginEntity.selectedRegion?.code;

      final loginModesEntity = await _getSelectedLoginModes.call(
        state.loginEntity.emailId,
        selectedRegion,
      );

      print('***!!!Login Modes: $loginModesEntity');

      if (!mounted) return false;
      if (loginModesEntity.loginauthentication != null &&
          loginModesEntity.subscriberId != null &&
          loginModesEntity.subscriberId! != "0") {
        if (loginModesEntity.loginauthentication!.isEmpty) {
          LoginAuthenticationEntity loginAuthenticationEntity =
              LoginAuthenticationEntity(
                  loginType: "Username & Password",
                  loginId: 1,
                  subscriberId: int.parse(loginModesEntity.subscriberId!));
          loginModesEntity.loginauthentication!.add(loginAuthenticationEntity);
        }
        state = state.copyWith(
          loginEntity:
              state.loginEntity.copyWith(loginModesEntity: loginModesEntity),
        );
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const InfoSnackbarWidget(
            message: 'You don\'t have an account. Please create an account.',
            isDismissible: true,
          ).createSnackBar(),
        );

        context.replaceNamed('SignUpPage');

        resetLoginPageState();
        return false;
      }
    } catch (error) {
      if (!mounted) return false;

      String errorMessage;
      if (error is CustomException) {
        errorMessage = error.message;
      } else {
        errorMessage =
            'Failed to fetch LoginModes. Please check your conection.';
      }

      if (errorMessage.contains('User not found')) {
        ScaffoldMessenger.of(context).showSnackBar(
          const InfoSnackbarWidget(
            message: 'You don\'t have an account. Please create an account.',
            isDismissible: true,
          ).createSnackBar(),
        );

        resetLoginPageState();
        context.replaceNamed('SignUpPage');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          ErrorSnackbarWidget(
            message: errorMessage,
            isDismissible: true,
          ).createSnackBar(),
        );

        print('Error fetching login modes: $error');
      }
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  openPasswordField() {
    state = state.copyWith(isPasswordFieldVisible: true);
  }

  closePasswordField() {
    state = state.copyWith(isPasswordFieldVisible: false);
  }

  // Add these methods to LoginViewModel

  void updateOtp(String otp) {
    state = state.copyWith(otp: otp);
  }

  Future<bool> validateOtp(BuildContext context, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);

      final loginResponse = await _loginWithOtpUsecase(
        state.loginEntity.emailId!,
        state.otp!,
      );

      // Update state with token
      state = state.copyWith(
        loginEntity: state.loginEntity.copyWith(
          token: loginResponse.response.toEntity(),
          isFirstTimeLogin: !loginResponse.response.isPasswordUpdated,
        ),
      );

      ref.read(authProvider.notifier).login();

      final homePageVM = ref.read(homePageProvider.notifier);
      if (!homePageVM.isFirstTimeInitialization) {
        await homePageVM.reinitialize(ref);
      }

      return true;
    } on CustomException catch (e) {
      _notificationService.showErrorSnackBar(e.message);
      return false;
    } catch (e) {
      _notificationService
          .showErrorSnackBar('Something went wrong. Please try again later.');
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  bool isOtpValid() {
    return state.otp != null && state.otp!.length == 5; // Assuming 6-digit OTP
  }

  Future<void> loginWithMobileOTPUser(
      String? emailId, WidgetRef ref, BuildContext context) async {
    try {
      state = state.copyWith(
        isLoading: true,
        loginEntity: state.loginEntity.copyWith(
          emailId: emailId,
        ),
      );

      final loginWithOTPResponse =
          await _loginWithMobileOTPUsecase.call(emailId!);
      state = state.copyWith(
        isLoading: false,
      );

      if (loginWithOTPResponse.isSuccess &&
          loginWithOTPResponse.messages[0].contains('OTP has been sent')) {
        state = state.copyWith(
          isOtpFieldVisible: true,
          isPasswordFieldVisible: false,
          loginEntity: state.loginEntity.copyWith(
            emailId: emailId,
          ),
        );
        _notificationService
            .showSuccessSnackBar(loginWithOTPResponse.messages[0]);
      } else {
        state = state.copyWith(
          isLoading: false,
        );
        _notificationService
            .showErrorSnackBar(loginWithOTPResponse.messages[0]);
      }
    } catch (e) {
      _notificationService
          .showErrorSnackBar('Something went wrong. Please try again later.');
    }
  }

  Future<bool> loginUser(
    String? emailId,
    String? password,
    String? dataRegion,
    WidgetRef ref,
    BuildContext context,
  ) async {
    try {
      state = state.copyWith(
        isLoading: true,
        loginEntity: state.loginEntity.copyWith(
          loginResponseEntity: LoginResponseEntity(),
        ),
      );

      final LoginResponse loginResponse = await _loginUsecase(
        emailId!,
        password!,
        dataRegion,
      );
      if (loginResponse.messages.isNotEmpty &&
          loginResponse.messages.first.contains("OTP has been sent")) {
        state = state.copyWith(
          isOtpFieldVisible: true,
          isPasswordFieldVisible: false,
          loginEntity: state.loginEntity.copyWith(
            emailId: emailId,
            password: password,
          ),
        );
        _notificationService.showSuccessSnackBar(loginResponse.messages.first);
        return false;
      }

      // First check: Password Update Required
      // This check happens regardless of auth token presence
      if (!loginResponse.response.isPasswordUpdated) {
        state = state.copyWith(
          changePasswordWhileLoginEntity: ChangePasswordEntity(
            emailId: emailId,
            currentPassword: password,
          ),
        );
        // Navigate to change password page
        context.pushNamed('ChangePasswordWhileLogin');
        return false;
      }

      // Second check: Has Auth Token (Normal Login)
      if (loginResponse.response.authToken.isNotEmpty) {
        state = state.copyWith(
          loginEntity: state.loginEntity.copyWith(
            token: loginResponse.response.toEntity(),
            isFirstTimeLogin: !loginResponse.response.isPasswordUpdated,
          ),
        );

        // Complete normal login
        ref.read(authProvider.notifier).login();

        final homePageVM = ref.read(homePageProvider.notifier);
        if (!homePageVM.isFirstTimeInitialization) {
          await homePageVM.reinitialize(ref);
        }

        return true;
      }

      // Third check: OTP Required
      // Only reach here if password is updated but no auth token

      // If we reach here, something went wrong
      throw CustomException(
        message: loginResponse.messages.isNotEmpty
            ? loginResponse.messages.first
            : 'Login failed',
        type: CustomErrorType.generic,
      );
    } on CustomException catch (e) {
      resetPassword();
      _notificationService.showErrorSnackBar(e.message);
      return false;
    } catch (e) {
      resetPassword();
      _notificationService
          .showErrorSnackBar('Something went wrong. Please try again later.');
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // Future<void> logOut(WidgetRef ref) async {
  //   try {
  //     state = state.copyWith(isLoading: true);

  //     await ref.read(authProvider.notifier).logout();

  //     // state = state.copyWith(loginEntity: LoginEntity());
  //   } catch (e) {
  //     print('Error logging out: $e');
  //   } finally {
  //     state = state.copyWith(isLoading: false);
  //   }
  // }

  Future<bool> loginWithOkta(SubscriberIdpEntity? subscriberIdp, WidgetRef ref,
      BuildContext context) async {
    try {
      final FlutterAppAuth appAuth = FlutterAppAuth();

      String clientId = subscriberIdp!.Issuer?.split('.com/')[1] ?? '';
      String discoveryUrl = subscriberIdp!.loginURL!;
      String redirectUrl = 'com.emudhra.emSigner:/callback';
//  String postLogoutRedirectUrl = 'com.emudhra.emSigner:/logout';
      List<String> scopes = <String>['openid', 'profile', 'email'];
      final AuthorizationTokenResponse? result =
          await appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          clientId,
          redirectUrl,
          discoveryUrl: discoveryUrl,
          scopes: scopes,
          promptValues: ['login'],
        ),
      );

      if (result != null) {
        String? subscriberIdpAuthToken = result.accessToken!;
        state = state.copyWith(
          isLoading: true,
          loginEntity: state.loginEntity.copyWith(
            loginResponseEntity: LoginResponseEntity(),
          ),
        );
        final loginResponse =
            await _signInWithSubscriberIDPUsecase.call(subscriberIdpAuthToken);
        state = state.copyWith(
          loginEntity: state.loginEntity,
        );

        ref.read(authProvider.notifier).login();

        final homePageVM = ref.read(homePageProvider.notifier);
        if (!homePageVM.isFirstTimeInitialization) {
          await homePageVM.reinitialize(ref);
        }

        return true;
      } else {
        _notificationService.showErrorSnackBar(
            'Can\'t able to receive the token from Subscriber IDP');
        return false;
      }
    } on CustomException catch (e) {
      print(' Error Occured : ${e.message}');
      resetForm();
      _notificationService.showErrorSnackBar(e.message);
      return false;
    } catch (e) {
      print('Error occured: ${e.toString()}');
      resetForm();
      _notificationService
          .showErrorSnackBar('Something went wrong. Please try again later.');
      return false;
    } finally {
      print('State - $state');
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> loginUserWithGoogleOAuth(
    WidgetRef ref,
    BuildContext context,
  ) async {
    try {
      state = state.copyWith(
        isLoading: true,
        loginEntity: state.loginEntity.copyWith(
          loginResponseEntity: LoginResponseEntity(),
        ),
      );

      final loginResponse = await _signInWithGoogleOAuthUsecase.call('');

      state = state.copyWith(
        loginEntity: state.loginEntity,
      );

      if (loginResponse.messages.isNotEmpty &&
          loginResponse.messages.first.contains("OTP has been sent")) {
        state = state.copyWith(
          isOtpFieldVisible: true,
          isPasswordFieldVisible: false,
          loginEntity: state.loginEntity
              .copyWith(googleAccessToken: loginResponse.googleAccessToken),
        );
        _notificationService.showSuccessSnackBar(loginResponse.messages.first);
        return false;
      }

      ref.read(authProvider.notifier).login();

      // Only reinitialize if it's not the first time
      final homePageVM = ref.read(homePageProvider.notifier);
      if (!homePageVM.isFirstTimeInitialization) {
        await homePageVM.reinitialize(ref);
      }

      return true;
    } on CustomException catch (e) {
      print(' Error Occured : ${e.message}');
      resetForm();
      _notificationService.showErrorSnackBar(e.message);
      return false;
    } catch (e) {
      resetForm();
      _notificationService
          .showErrorSnackBar('Something went wrong. Please try again later.');
      return false;
    } finally {
      print('State - $state');
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> loginUserWithMicrosoftOAuth(
    WidgetRef ref,
    BuildContext context,
  ) async {
    try {
      state = state.copyWith(
        isLoading: true,
        loginEntity: state.loginEntity.copyWith(
          loginResponseEntity: LoginResponseEntity(),
        ),
      );

      final loginResponse = await _signInWithMicrosoftOAuthUsecase.call('');

      if (loginResponse.messages.isNotEmpty &&
          loginResponse.messages.first.contains("OTP has been sent")) {
        state = state.copyWith(
          isOtpFieldVisible: true,
          isPasswordFieldVisible: false,
          loginEntity: state.loginEntity
              .copyWith(googleAccessToken: loginResponse.googleAccessToken),
        );
        _notificationService.showSuccessSnackBar(loginResponse.messages.first);
        return false;
      }

      // state = state.copyWith(
      //   loginEntity: state.loginEntity.copyWith(token: token),
      // );

      ref.read(authProvider.notifier).login();

      final homePageVM = ref.read(homePageProvider.notifier);
      if (!homePageVM.isFirstTimeInitialization) {
        await homePageVM.reinitialize(ref);
      }

      return true;
    } on CustomException catch (e) {
      resetForm();
      _notificationService.showErrorSnackBar(e.message);
      return false;
    } catch (e) {
      resetForm();
      _notificationService
          .showErrorSnackBar('Something went wrong. Please try again later.');
      return false;
    } finally {
      print('State - $state');
      state = state.copyWith(isLoading: false);
    }
  }

  // Changing the password while login

  updateChangePasswordEmail(String emailId) {
    state = state.copyWith(
      changePasswordWhileLoginEntity:
          state.changePasswordWhileLoginEntity != null
              ? state.changePasswordWhileLoginEntity!.copyWith(emailId: emailId)
              : ChangePasswordEntity(emailId: emailId),
    );
  }

  updateChangeNewPassword(String newPassword) {
    state = state.copyWith(
      changePasswordWhileLoginEntity:
          state.changePasswordWhileLoginEntity != null
              ? state.changePasswordWhileLoginEntity!
                  .copyWith(newPassword: newPassword)
              : ChangePasswordEntity(newPassword: newPassword),
    );
  }

  updateChangeCurrentPassword(String currentPassword) {
    state = state.copyWith(
      changePasswordWhileLoginEntity:
          state.changePasswordWhileLoginEntity != null
              ? state.changePasswordWhileLoginEntity!
                  .copyWith(currentPassword: currentPassword)
              : ChangePasswordEntity(currentPassword: currentPassword),
    );
  }

  updateChangeConfirmPassword(String confirmPassword) {
    state = state.copyWith(
      changePasswordWhileLoginEntity:
          state.changePasswordWhileLoginEntity != null
              ? state.changePasswordWhileLoginEntity!
                  .copyWith(confirmPassword: confirmPassword)
              : ChangePasswordEntity(confirmPassword: confirmPassword),
    );
  }

  void isChangePasswordValid(
      ChangePasswordSettingsEntity entity, String password) {
    final List<ValidationMessage> validationMessages = [];
    final bool isEmpty = password.isEmpty;

    // Determine the color based on the state
    Color getColor(bool isValid) {
      if (isEmpty) {
        return AppColors.brandNeutral600;
      } else if (isValid) {
        return AppColors.stateGreen700;
      } else {
        return AppColors.stateRed700;
      }
    }

    // Minimum 5 characters in length
    final minLengthError = password.length < 5;

    validationMessages.add(ValidationMessage(
      'Minimum ${entity.pwdMinCharacters ?? 5} characters in length',
      isEmpty
          ? AppIcons.infoIcon
          : (minLengthError ? AppIcons.closeIcon : AppIcons.checkIcon),
      isValid: !minLengthError && !isEmpty,
      color: getColor(!minLengthError && !isEmpty),
    ));

    // Maximum 15 characters in length
    final maxLengthError = password.length > 15;
    validationMessages.add(ValidationMessage(
      'Maximum ${entity.pwdMaxCharacters ?? 15} characters in length',
      isEmpty
          ? AppIcons.infoIcon
          : (maxLengthError ? AppIcons.closeIcon : AppIcons.checkIcon),
      isValid: !maxLengthError && !isEmpty,
      color: getColor(!maxLengthError && !isEmpty),
    ));

    // At least 1 uppercase charactercase
    //if(state.passwordSettingsEntity?.isPwdUppercase??false)
    bool upperCaseError = false;

    if (entity.isPwdUppercase ?? false) {
      upperCaseError = !RegExp(r'[A-Z]').hasMatch(password);

      validationMessages.add(ValidationMessage(
        'Has atleast 1 upper case character(A-Z)',
        isEmpty
            ? AppIcons.infoIcon
            : (upperCaseError ? AppIcons.closeIcon : AppIcons.checkIcon),
        isValid: !upperCaseError && !isEmpty,
        color: getColor(!upperCaseError && !isEmpty),
      ));
    }
    // At least 1 lowercase character
    bool lowerCaseError = false;
    if (entity.isPwdLowercase ?? false) {
      lowerCaseError = !RegExp(r'[a-z]').hasMatch(password);
      validationMessages.add(ValidationMessage(
        'Has atleast 1 lower case character(A-Z)',
        isEmpty
            ? AppIcons.infoIcon
            : (lowerCaseError ? AppIcons.closeIcon : AppIcons.checkIcon),
        isValid: !lowerCaseError && !isEmpty,
        color: getColor(!lowerCaseError && !isEmpty),
      ));
    }
    // At least 1 number
    bool numberError = false;
    if (entity.isPwdNumbers ?? false) {
      numberError = !RegExp(r'\d').hasMatch(password);

      validationMessages.add(ValidationMessage(
        'Has atleast 1 number [0-9]',
        isEmpty
            ? AppIcons.infoIcon
            : (numberError ? AppIcons.closeIcon : AppIcons.checkIcon),
        isValid: !numberError && !isEmpty,
        color: getColor(!numberError && !isEmpty),
      ));
    }
    // At least 1 symbol
    bool symbolError = false;
    if (entity.isPwdSpecialCharacters ?? false) {
      symbolError = !RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
      validationMessages.add(ValidationMessage(
        'Has atleast 1 symbol',
        isEmpty
            ? AppIcons.infoIcon
            : (symbolError ? AppIcons.closeIcon : AppIcons.checkIcon),
        isValid: !symbolError && !isEmpty,
        color: getColor(!symbolError && !isEmpty),
      ));
    }
  }

  Future<void> forgotPassword(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final response =
          await _forgotPasswordUsecase.call(state.loginEntity.emailId!);

      if (response) {
        state = state.copyWith(isLoading: false);
        _notificationService.showSuccessSnackBar('Email Sent Successfully');
      } else {
        state = state.copyWith(isLoading: false);
        _notificationService.showErrorSnackBar('Something went wrong');
      }
    } catch (e) {
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> tryBiometricAutoLogin(
      WidgetRef ref, BuildContext context) async {
    final biometricViewModel = ref.read(biometricProvider.notifier);
    final biometricState = ref.read(biometricProvider);
    try {
      final isBiometricEnabled =
          biometricState.isEnabled != null && biometricState.isEnabled!;

      if (!isBiometricEnabled) return;

      final storedCredentials = await biometricViewModel.retrieveCredential();
      if (storedCredentials == null) return;

      state = state.copyWith(isLoading: true);

      final loginSuccess = await loginUser(
        storedCredentials.username,
        storedCredentials.password,
        '',
        ref,
        context,
      );

      if (loginSuccess) {
        ref.read(bottomNavProvider).onHomePressed(context);
      }
    } catch (e) {
      print('⚠️ Biometric auto login error: $e');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  @override
  void reset() {
    state = LoginPageState();
  }
}
