import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/password_multi_validator.dart';
import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/usecases/get_regions_data_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:em_signer_flutter/pages/signup_page/app/providers/signup_page_provider.dart';
import 'package:em_signer_flutter/pages/signup_page/app/view_models/sign_up_page_state.dart';
import 'package:em_signer_flutter/pages/signup_page/app/views/widgets/verify_email_component.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/usecases/create_account_usecase.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/usecases/sign_up_with_google_o_auth_usecase.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/usecases/sign_up_with_microsoft_o_auth_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../commons/utils/services/auth_notifier.dart';
import '../../../home_page/app/providers/home_page_provider.dart';
import '../../../login_page/domain/usecases/sign_in_with_google_o_auth_usecase.dart';
import '../../../login_page/domain/usecases/sign_in_with_microsoft_o_auth_usecase.dart';
import '../../domain/usecases/disposable_email_usecase.dart';

class SignupPageViewmodel extends StateNotifier<SignUpPageState>
    with ResettableNotifier<SignUpPageState> {
  final GetRegionsDataUsecase _getRegionsDataUsecase;
  final CreateAccountUsecase _createAccountUsecase;
  final SignUpWithGoogleOAuthUsecase _signUpWithGoogleOAuthUsecase;
  final SignUpWithMicrosoftOAuthUsecase _signUpWithMicrosoftOAuthUsecase;
  final NotificationService _notificationService;
  final DisposableEmailUsecase _disposableEmailUsecase;
  final SignInWithGoogleOAuthUsecase _signInWithGoogleOAuthUsecase;
  final SignInWithMicrosoftOAuthUsecase _signInWithMicrosoftOAuthUsecase;

  SignupPageViewmodel(
    this._getRegionsDataUsecase,
    this._createAccountUsecase,
    this._signUpWithGoogleOAuthUsecase,
    this._signUpWithMicrosoftOAuthUsecase,
    this._notificationService,
    this._disposableEmailUsecase,
    this._signInWithGoogleOAuthUsecase,
    this._signInWithMicrosoftOAuthUsecase,
  ) : super(SignUpPageState());

  void updateName(String name) {
    state = state.copyWith(
      user: state.user.copyWith(name: name),
    );
  }

  void updateEmail(String email) {
    state = state.copyWith(
      user: state.user.copyWith(email: email),
      emailAlreadyExists: false,
    );
  }

  void updatePassword(String password) {
    state = state.copyWith(
      user: state.user.copyWith(password: password),
    );
  }

  void updateRegion(DataRegionEntity region) {
    state = state.copyWith(
      selectedRegion: region,
    );
  }

  bool isFormValid() {
    return state.user.name!.isNotEmpty &&
        EmailValidator.isValid(state.user.email!) &&
        PasswordMultiValidator.isValid(state.user.password!) &&
        ((state.user.dataRegions!.isNotEmpty && state.selectedRegion != null) ||
            state.user.dataRegions!.isEmpty) &&
        !state.emailAlreadyExists;

    // return state.loginEntity.emailId != null &&
    //   state.loginEntity.emailId!.isNotEmpty &&
    //   (state.loginEntity.selectedRegion != null ||
    //       (state.loginEntity.dataRegions != null &&
    //           state.loginEntity.dataRegions!.isEmpty)) &&
    //   EmailValidator.isValid(state.loginEntity.emailId!);
  }

  Future<bool> checkDispoableEmail(String email) async {
    try {
      state = state.copyWith(
        isLoading: true,
      );

      final response = await _disposableEmailUsecase.call(email);

      // Update state to indicate loading is complete
      state = state.copyWith(isLoading: false);

      // Return true if the email is disposable
      return response.disposable ?? false;
    } catch (e) {
      // Reset loading state
      state = state.copyWith(isLoading: false);

      // Handle error messaging
      String errorMessage;
      if (e is CustomException) {
        errorMessage = e.message;
      } else {
        errorMessage =
            'Error while checking disposable mail. Please try again later.';
      }

      _notificationService.showErrorSnackBar(errorMessage);
      print('Error while checking disposable mail: $e');

      // Return false as default when error occurs
      return false;
    }
  }

  Future<void> fetchDataRegion(
    String? email,
  ) async {
    if (!mounted) return;

    try {
      state = state.copyWith(
        isLoading: true,
        user: state.user.copyWith(email: email),
      );

      final regions = await _getRegionsDataUsecase.call('');

      if (!mounted) return;

      state = state.copyWith(
        user: state.user.copyWith(dataRegions: regions),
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

      _notificationService.showErrorSnackBar(errorMessage);

      print('Error fetching regions: $error');
    }
  }

  Future<void> createAccount(BuildContext context, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);
      String? code;
      if (state.selectedRegion == null) {
        code = '';
      } else {
        code = state.selectedRegion!.APIENDpoint!;
      }

      final response = await _createAccountUsecase.call(
        state.user.name!,
        state.user.email!,
        state.user.password!,
        code,
      );

      if (response.isSuccess) {
        openVerificationBottomSheet(context);

        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pop(context);
          ref.invalidate(signupPageProvider);
          context.replaceNamed('LoginPage');
        });
      } else if (response.messages.first ==
          'Email id exists try with different id') {
        state = state.copyWith(emailAlreadyExists: true);
      } else {
        int duration = 0;
        for (var message in response.messages) {
          Future.delayed(Duration(milliseconds: duration), () {
            if (context.mounted) {
              _notificationService.showErrorSnackBar(message);
            }
          });
          duration += 500;
        }
      }
    } on CustomException catch (e) {
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      _notificationService
          .showErrorSnackBar('An unexpected error occurred. Please try again.');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void openVerificationBottomSheet(BuildContext context) {
    openCustomBottomSheet(
      context: context,
      enableSwipeDownToClose: false,
      enableTapToClose: false,
      child: const VerifyEmailComponent(),
    );
  }

  // void openFreeTrialBottomSheet(BuildContext context) {
  //   openCustomBottomSheet(
  //     context: context,
  //     child: FreeTrialComponent(),
  //   );
  // }

  Future<void> signUpWithGoogle(BuildContext context, WidgetRef ref) async {
    print("signInWithGoogle");
    try {
      state = state.copyWith(isLoading: true);

      final response = await _signUpWithGoogleOAuthUsecase.call();

      if (response.isSuccess) {
        final token =
            await _signInWithGoogleOAuthUsecase.call(response.accessToken!);
        //   state = state.copyWith(
        //   loginEntity: state.loginEntity.copyWith(token: token),
        // );

        print('Token - ${token.response.authToken}');

        ref.read(authProvider.notifier).login();

        // Only reinitialize if it's not the first time
        final homePageVM = ref.read(homePageProvider.notifier);
        if (!homePageVM.isFirstTimeInitialization) {
          await homePageVM.reinitialize(ref);
        }
        // openVerificationBottomSheet(context);

        // Future.delayed(const Duration(seconds: 2), () {
        //   Navigator.pop(context);
        //   context.replaceNamed('LoginPage');
        // });

        // _notificationService.showSuccessSnackBar(response.messages.first);
      } else if (response.messages.first ==
          'Email id exists try with different id') {
        _notificationService
            .showErrorSnackBar('This email alreay exists. Login to continue.');

        context.replaceNamed('LoginPage');
      } else {
        int duration = 0;
        for (var message in response.messages) {
          Future.delayed(Duration(milliseconds: duration), () {
            if (context.mounted) {
              _notificationService.showErrorSnackBar(message);
            }
          });
          duration += 500;
        }
      }
    } on Exception catch (e) {
      _notificationService
          .showErrorSnackBar(e.toString().replaceAll('Exception: ', ''));
    } finally {
      if (mounted) {
        state = state.copyWith(isLoading: false);
      }
    }
  }

  Future<void> signUpWithMicrosoft(BuildContext context, WidgetRef ref) async {
    print("signInWithMicrosoft");
    try {
      state = state.copyWith(isLoading: true);

      final response = await _signUpWithMicrosoftOAuthUsecase.call();

      if (response.isSuccess) {
        final token =
            await _signInWithMicrosoftOAuthUsecase(response.accessToken!);

        print('Token - ${token.response}');

        ref.read(authProvider.notifier).login();

        // Only reinitialize if it's not the first time
        final homePageVM = ref.read(homePageProvider.notifier);
        if (!homePageVM.isFirstTimeInitialization) {
          await homePageVM.reinitialize(ref);
        }

        // openVerificationBottomSheet(context);

        // Future.delayed(const Duration(seconds: 2), () {
        //   Navigator.pop(context);
        //   context.replaceNamed('LoginPage');
        // });

        // _notificationService.showSuccessSnackBar(response.messages.first);
      } else if (response.messages.first ==
          'Email id exists try with different id') {
        _notificationService
            .showErrorSnackBar('This email alreay exists. Login to continue.');

        context.replaceNamed('LoginPage');
      } else {
        int duration = 0;
        for (var message in response.messages) {
          Future.delayed(Duration(milliseconds: duration), () {
            if (context.mounted) {
              _notificationService.showErrorSnackBar(message);
            }
          });
          duration += 500;
        }
      }
    } on Exception catch (e) {
      _notificationService
          .showErrorSnackBar(e.toString().replaceAll('Exception: ', ''));
    } finally {
      if (mounted) {
        state = state.copyWith(isLoading: false);
      }
    }
  }

  @override
  void reset() {
    state = SignUpPageState();
  }
}
