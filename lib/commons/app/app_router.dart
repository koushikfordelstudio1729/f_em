import 'dart:async';

import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/views/buy_dsc_request_page.dart';
import 'package:em_signer_flutter/commons/components/kyc_mode_form/kyc_mode_form_page.dart';
import 'package:em_signer_flutter/commons/components/select_dsc_page/app/view/select_dsc_home.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/presenters/providers/o_auth_provider.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/aadhar_ekyc_offline_xml_page.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/views/aadhaar_ekyc_otp_main_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/all_envelopes_page.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_page.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/kyc_application_page.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_page.dart';
import 'package:em_signer_flutter/pages/are_you_a_partner/app/views/link_your_partner_account_page.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/views/buy_renew_dsc_main_page.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/views/claim_commission_report_page.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/views/device_authentication_page.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/views/download_device_certificate_page.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/doc_initiation_page.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/signing_document_preview_page.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_envelope_details_page.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/optional_settings_page.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/document_signing_page.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_kyc_foreign_individual_page.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/dsc_kyc_foreign_organisation_page.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/dsc_kyc_foreign_organisation_step.dart';
import 'package:em_signer_flutter/pages/dsc_menu_and_applications/app/views/dsc_menu_and_applications_page.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/home_page.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/kyc_enrolment_verify_esign_page.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_download_password_screen.dart';
import 'package:em_signer_flutter/pages/login_page/app/views/login_page.dart';
import 'package:em_signer_flutter/pages/login_page/app/views/widgets/change_password_while_login_page.dart';
import 'package:em_signer_flutter/pages/notification_page/app/views/notification_page.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_page.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/view/partner_dashboard_page.dart';
import 'package:em_signer_flutter/pages/partner_profile/app/view/partner_profile_page.dart';
import 'package:em_signer_flutter/pages/refer_dsc_page/app/view/refer_dsc_home_page.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/views/refer_dsc_partner_portal_page.dart';
import 'package:em_signer_flutter/pages/refer_eMudhra_sign/app/views/refer_eMudhra_sign_page.dart';
import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/views/widgets/refer_emudhra_form.dart';
import 'package:em_signer_flutter/pages/search/app/views/search_page.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/authenticate_for_esign_page.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/sign_pending_requests_page.dart';
import 'package:em_signer_flutter/pages/signup_page/app/views/sign_up_page.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/view/subscription_plan_and_price_page.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/template_page.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/views/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../pages/device_authentication/app/views/otp_verification_page.dart';
import './route_tracker.dart';

// auth_provider.dart

class AppRouter {
  final GoRouter router;

  AppRouter(WidgetRef ref)
      : router = GoRouter(
          navigatorKey: appNavigatorKey,
          observers: [
            NavigatorObserverWrapper(
              onRouteChanged: (previous, current) {
                previousRouteName = previous?.settings.name;
                print(
                    '➡️ Moved from $previousRouteName to ${current.settings.name}');
              },
            ),
          ],
          refreshListenable:
              GoRouterRefreshStream(ref.watch(authProvider.notifier).stream),
          redirect: (context, state) {
            final authState = ref.read(authProvider);
            final isAuthenticated = authState.isLoggedIn;

            final isPublicRoute = state.matchedLocation == '/' ||
                state.matchedLocation == '/login' ||
                state.matchedLocation == '/signup' ||
                state.matchedLocation.contains('change-password-while-login');

            if (!isAuthenticated && !isPublicRoute) {
              return '/';
            }

            if (!isAuthenticated &&
                state.matchedLocation.contains('change-password-while-login')) {
              return null; // Allow access to change password page
            }

            if (isAuthenticated && isPublicRoute) {
              return '/home';
            }

            return null;
          },
          routes: [
            // Public Routes
            GoRoute(
              path: '/',
              name: 'WelcomePage',
              builder: (context, state) => const WelcomePage(),
            ),
            GoRoute(
              path: '/signup',
              name: 'SignUpPage',
              builder: (context, state) => const SignUpPage(),
            ),
            GoRoute(
              path: '/login',
              name: 'LoginPage',
              builder: (context, state) => const LoginPage(),
              routes: [
                GoRoute(
                  path:
                      'change-password-while-login', // This makes the full path '/login/change-password'
                  name: 'ChangePasswordWhileLogin',

                  builder: (context, state) =>
                      const ChangePasswordWhileLoginPage(),
                ),
              ],
            ),

            // Protected Routes (Requires authentication)

            ShellRoute(
              builder: (context, state, child) {
                return ProviderScope(child: Builder(
                  builder: (context) {
                    final authState = ref.read(authProvider);
                    final isAuthenticated = authState.isLoggedIn;

                    if (!isAuthenticated) return const WelcomePage();

                    // if (isBiometricEnabled) {
                    //   Future.delayed(Duration.zero, () {
                    //     final viewModel =
                    //         ref.read(accountDeatilsProvider.notifier);
                    //     viewModel.updateBiometricStatus(context, ref);
                    //   });

                    //   WidgetsBinding.instance.addPostFrameCallback((_) {
                    //     if (!ref.watch(isBiometricAuthenticated)) {
                    //       if (Platform.isAndroid) {
                    //         SystemNavigator.pop();
                    //       } else {
                    //         exit(0); // For iOS & other platforms
                    //       }
                    //     }
                    //   });

                    // if (!ref.read(isBiometricAuthenticated)) {
                    //   if (Platform.isAndroid) {
                    //     SystemNavigator.pop();
                    //   } else {
                    //     exit(0); // For iOS & other platforms
                    //   }
                    // }

                    //}

                    return child;

                    // if (!isAuthenticated) {
                    //   return const WelcomePage();
                    // } else {
                    //   if (isBiometricEnabled) {
                    //     final viewModel =
                    //         ref.read(accountDeatilsProvider.notifier);
                    //     viewModel.updateBiometricStatus(context, ref);

                    //     if (ref.read(isBiometricAuthenticated)) {
                    //       return child;
                    //     } else {
                    //       if (Platform.isAndroid) {
                    //         SystemNavigator.pop();
                    //       } else {
                    //         exit(0); // For iOS & other platforms
                    //       }
                    //     }
                    //   }
                    // }

                    // return child;
                  },
                ));
              },
              routes: [
                GoRoute(
                  path: '/home',
                  name: 'HomePage',
                  builder: (context, state) => const HomePage(),
                ),
                GoRoute(
                  path: '/envelopes',
                  name: 'AllEnvelopesPage',
                  builder: (context, state) => const AllEnvelopesPage(),
                ),
                GoRoute(
                  path: '/docInit',
                  name: 'DocInitPage',
                  builder: (context, state) => const DocInitiationPage(),
                ),
                GoRoute(
                  path: '/notification',
                  name: 'NotificationPage',
                  builder: (context, state) => const NotificationPage(),
                ),
                GoRoute(
                  path: '/template',
                  name: 'TemplatePage',
                  builder: (context, state) => const TemplatePage(),
                ),
                GoRoute(
                  path: '/signing-document-preview',
                  name: 'SigningDocumentPreviewPage',
                  builder: (context, state) =>
                      const SigningDocumentPreviewPage(),
                ),
                GoRoute(
                  path: '/documentSigning/:workflowId',
                  name: 'DocumentSigningPage',
                  builder: (context, state) {
                    final String workflowId =
                        state.pathParameters['workflowId']!;
                    final String templateId =
                        state.uri.queryParameters['templateId']!;
                    return DocumentSigningPage(
                      workflowId: workflowId,
                      templateId: templateId,
                    );
                  },
                ),
                GoRoute(
                  path: '/envelope-details',
                  name: 'EstampingEnvelopeDetailsPage',
                  builder: (context, state) =>
                      const EstampingEnvelopeDetailsPage(),
                ),
                GoRoute(
                  path: '/optional-settings',
                  name: 'OptionalSettingsPage',
                  builder: (context, state) => const OptionalSettingsPage(),
                ),
                GoRoute(
                  path: '/subscriptionPlanAndPricePage/:RequestType',
                  name: 'subscriptionPlanAndPricePage',
                  // builder: (context, state) =>
                  //     const SubscriptionPlanAndPricePage(),
                  builder: (context, state) {
                    final String requestType =
                        state.pathParameters['RequestType']!;
                    return SubscriptionPlanAndPricePage(
                        requestType: requestType);
                  },
                ),
                GoRoute(
                  path: '/search',
                  name: 'SearchPage',
                  builder: (context, state) => const SearchPage(),
                ),

                // V2 Routes
                GoRoute(
                  path: '/select-dsc-home-page',
                  name: 'SelectDscHomePage',
                  builder: (context, state) => const SelectDscHomePage(),
                ),

                GoRoute(
                  path: '/kyc-application',
                  name: 'KycApplicationPage',
                  builder: (context, state) {
                    return const KycApplicationPage();
                  },
                ),

                GoRoute(
                  path: '/download-certificate',
                  name: 'DownloadCertificatePage',
                  builder: (context, state) => const DownloadCertificatePage(),
                ),
                GoRoute(
                  path: '/set-download-password',
                  name: 'SetDownloadPasswordPage',
                  builder: (context, state) => const SetDownloadPasswordPage(),
                ),
                // GoRoute(
                //   path: '/authorized-signatory-organisation',
                //   name: 'AuthorizedSignatoryOrganisationPage',
                //   builder: (context, state) => const OrganizationDetailsPage(),
                // ),
                // GoRoute(
                //   path: '/organisation-home',
                //   name: 'OrganisationHome',
                //   builder: (context, state) => const OrganisationHome(),
                // ),
                GoRoute(
                  path: '/authorized-signatory-enrolment',
                  name: 'AuthorizedSignatoryEnrolment',
                  builder: (context, state) =>
                      const AuthorizedSignatoryEnrolment(),
                ),
                GoRoute(
                  path: '/organization-applicant-page',
                  name: 'OrganizationApplicantPage',
                  builder: (context, state) =>
                      const OrganizationApplicantPage(),
                ),
                GoRoute(
                  path: '/refer-emudhra-sign-form',
                  name: 'ReferEmudhraSignFormPage',
                  builder: (context, state) => const ReferEmudhraForm(),
                ),
                GoRoute(
                  path: '/applicant-enrolment-page',
                  name: 'ApplicantEnrolmentPage',
                  builder: (context, state) =>  const ApplicantEnrolmentPage(),
                ),
                GoRoute(
                  path: '/refer-dsc-home',
                  name: 'ReferDscHomePage',
                  builder: (context, state) => const ReferDscHomePage(),
                ),
                GoRoute(
                  path: '/buy-renew-dsc-home',
                  name: 'RenewDscHomePage',
                  builder: (context, state) => const BuyRenewDscMainPage(),
                ),

                GoRoute(
                  path: '/dsc-for-organisation',
                  name: 'DscForOrganisation',
                  builder: (context, state) => const DscForOrganisation(),
                ),
                GoRoute(
                  path: '/dsc-for-foreign-organisation',
                  name: 'DscForForeignOrganisation',
                  builder: (context, state) =>
                      const DscKycForeignOrganisationPage(),
                ),
                GoRoute(
                  path: '/buy-dsc-request',
                  name: 'BuyDscRequestPage',
                  builder: (context, state) {
                    final buyer =
                        state.extra as BuyerKind? ?? BuyerKind.individual;
                    return BuyDscRequestPage(buyer: buyer);
                  },
                ),
                GoRoute(
                  path: '/kyc-mode-form-page',
                  name: 'KycOptionsPage',
                  builder: (context, state) => const KycModeFormPage(),
                ),
                GoRoute(
                  path: '/aadhaar-ekyc-offline-xml-page',
                  name: 'AadharEkycOfflineXmlPage',
                  builder: (context, state) => const AadharEkycOfflineXmlPage(),
                ),
                GoRoute(
                  path: '/dsc-kyc-foreign-organisation-step',
                  name: 'DscKycForeignOrganisationStep',
                  builder: (context, state) =>
                      const DscKycForeignOrganisationStep(),
                ),
                GoRoute(
                  path: '/aadhaar-ekyc-otp-page',
                  name: 'AadharEkycOtpPage',
                  builder: (context, state) => const AadhaarEkycOtpMainPage(),
                ),
                GoRoute(
                  path: '/partner-profile-page',
                  name: 'PartnerProfilePage',
                  builder: (context, state) => const PartnerProfilePage(),
                ),

                // GoRoute(
                //   path: '/preview',
                //   builder: (ctx, state) {
                //     final videoPath = state.uri.queryParameters['path']!;
                //     return VideoPreviewScreen(videoPath: videoPath);
                //   },
                // ),
                GoRoute(
                  path: '/dsc-kyc-foreign-individual-page',
                  name: 'DscKycForeignIndividualPage',
                  builder: (context, state) =>
                      const DscKycForeignIndividualPage(),
                ),
                GoRoute(
                  path: '/link-your-partner-account',
                  name: 'LinkYourPartnerAccountPage',
                  builder: (context, state) => const LinkYourPartnerAccountPage(),
                ),
                GoRoute(
                  path: '/partner-portal-page',
                  name: 'PartnerPortalPage',
                  builder: (context, state) =>
                      const ReferDscPartnerPortalPage(),
                ),
                GoRoute(
                  path: '/partner-dashboard-page',
                  name: 'PartnerDashboardPage',
                  builder: (context, state) => const PartnerDashboardPage(),
                ),
                GoRoute(
                  path: '/authenticate-for-esign',
                  name: 'AuthenticateForEsignPage',
                  builder: (context, state) => const AuthenticateForEsignPage(),
                ),
                GoRoute(
                  path: '/sign-pending-requests',
                  name: 'SignPendingRequestsPage',
                  builder: (context, state) => const SignPendingRequestsPage(),
                ),

                // @Todo: need to remove this routes as this is done by conditional rendering
                GoRoute(
                  path: '/download-device-certificate-page',
                  name: 'DownloadDeviceCertificatePage',
                  builder: (context, state) => const DownloadDeviceCertificatePage(),
                ),
                GoRoute(
                  path: '/device-authentication-otp-verification-page',
                  name: 'DeviceAuthenticationOtpVerificationPage',
                  builder: (context, state) => const OtpVerificationPage(),
                ),
                GoRoute(
                  path: '/device-authentication',
                  name: 'DeviceAuthentication',
                  builder: (context, state) => const DeviceAuthenticationPage(),
                ),
                // End of Todo

                GoRoute(
                  path: '/dsc-menu-and-applications',
                  name: 'DscMenuAndApplicationsPage',
                  builder: (context, state) => const DscMenuAndApplicationsPage(),
                ),
                GoRoute(
                  path: '/claim-commission-report-page',
                  name: 'ClaimCommissionReportPage',
                  builder: (context, state) => const ClaimCommissionReportPage(),
                ),

                GoRoute(
                  path: '/refer-emudhra-page',
                  name: 'ReferEMudhraSignPage',
                  builder: (context, state) => const ReferEmudhraSignPage(),
                ),

                GoRoute(
                  path: '/kyc-enrolment-verify-esign',
                  name: 'KycEnrolmentVerifyEsignPage',
                  builder: (context, state) =>
                      const KycEnrolmentVerifyEsignPage(),
                ),
                
              ],
            ),
          ],
        );

  // static void checkBiometricAndNavigate(
  //     BuildContext context, WidgetRef ref) async {
  //   if (ref.read(isBiometricEnabledProvider)) {
  //     final viewModel = ref.read(accountDeatilsProvider.notifier);

  //     // Await biometric authentication
  //     await viewModel.updateBiometricStatus(context, ref);

  //     // Read updated authentication status
  //     if (ref.read(isBiometricAuthenticated)) {
  //       const WelcomePage();
  //     } else {
  //       if (Platform.isAndroid) {
  //         SystemNavigator.pop();
  //       } else {
  //         exit(0); // For iOS & other platforms
  //       }
  //     }
  //   }
  // }
}

// Helper class to convert StateNotifier stream to Listenable
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
        );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  // void checkBiometricAndNavigate(BuildContext context, WidgetRef ref) async {
  //   if (ref.read(isBiometricEnabledProvider)) {
  //     final viewModel = ref.read(accountDeatilsProvider.notifier);

  //     // Await biometric authentication
  //     await viewModel.updateBiometricStatus(context, ref);

  //     // Read updated authentication status
  //     if (ref.read(isBiometricAuthenticated)) {
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(builder: (context) => const WelcomePage()),
  //       );
  //     } else {
  //       if (Platform.isAndroid) {
  //         SystemNavigator.pop();
  //       } else {
  //         exit(0); // For iOS & other platforms
  //       }
  //     }
  //   }
  // }
}

// // @Test
// import 'dart:async';

// import 'package:em_signer_flutter/commons/constants/enums.dart';
// import 'package:em_signer_flutter/commons/constants/enums.dart';
// import 'package:em_signer_flutter/commons/presenters/providers/o_auth_provider.dart';
// import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
// import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/aadhar_ekyc_offline_xml_page.dart';
// import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/views/aadhaar_ekyc_otp_main_page.dart';
// import 'package:em_signer_flutter/pages/all_envelopes/app/views/all_envelopes_page.dart';
// import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_page.dart';
// import 'package:em_signer_flutter/pages/applicant_application_page/app/views/kyc_application_page.dart';
// import 'package:em_signer_flutter/pages/are_you_a_partner/app/views/link_your_partner_account_page.dart';
// import 'package:em_signer_flutter/pages/claim_commission/app/views/claim_commission_report_page.dart';
// import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/kyc_enrolment_verify_esign_page.dart';
// import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_download_password_screen.dart';
// import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_page.dart';
// import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_page.dart';
// import 'package:em_signer_flutter/pages/applicant_application_page/app/views/kyc_application_page.dart';
// import 'package:em_signer_flutter/pages/are_you_a_partner/app/views/link_your_partner_account_page.dart';
// import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/kyc_enrolment_verify_esign_page.dart';
// import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_download_password_screen.dart';
// import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_page.dart';
// import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment.dart';
// import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/views/buy_renew_dsc_main_page.dart';
// import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/doc_initiation_page.dart';
// import 'package:em_signer_flutter/pages/document_preview_page/app/views/signing_document_preview_page.dart';
// import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_envelope_details_page.dart';
// import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/optional_settings_page.dart';
// import 'package:em_signer_flutter/pages/document_signing_page/app/views/document_signing_page.dart';
// import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_kyc_foreign_individual_page.dart';
// import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation.dart';
// import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/views/buy_dsc_request_page.dart';
// import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/dsc_kyc_foreign_organisation_page.dart';
// import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/dsc_kyc_foreign_organisation_step.dart';
// import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/buy_dsc_foreign_address_info.dart';
// import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_kyc_foreign_individual_page.dart';
// import 'package:em_signer_flutter/commons/components/kyc_mode_form/kyc_mode_form_page.dart';
// import 'package:em_signer_flutter/pages/home_page/app/views/home_page.dart';
// import 'package:em_signer_flutter/pages/login_page/app/views/login_page.dart';
// import 'package:em_signer_flutter/pages/login_page/app/views/widgets/change_password_while_login_page.dart';
// import 'package:em_signer_flutter/pages/notification_page/app/views/notification_page.dart';
// import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_page.dart';
// import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_page.dart';
// import 'package:em_signer_flutter/pages/partner_dashboard/app/view/partner_dashboard_page.dart';
// import 'package:em_signer_flutter/pages/partner_profile/app/view/partner_profile_page.dart';
// import 'package:em_signer_flutter/pages/refer_dsc_page/app/view/refer_dsc_home_page.dart';
// import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/view/refer_dsc_partner_portal_page.dart';
// import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/views/refer_emudhra_sign_page.dart';
// import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/views/widgets/refer_emudhra_form.dart';
// import 'package:em_signer_flutter/pages/search/app/views/search_page.dart';
// import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/authenticate_for_esign_page.dart';
// import 'package:em_signer_flutter/pages/signup_page/app/views/sign_up_page.dart';
// import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/view/subscription_plan_and_price_page.dart';
// import 'package:em_signer_flutter/pages/template_page/app/views/template_page.dart';
// import 'package:em_signer_flutter/pages/test_page/app/view/test_page.dart';
// import 'package:em_signer_flutter/pages/welcome_page/app/views/welcome_page.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// import './route_tracker.dart';

// class AppRouter {
//   final GoRouter router;

//   AppRouter(WidgetRef ref)
//       : router = GoRouter(
//           navigatorKey: appNavigatorKey,
//           observers: [
//             NavigatorObserverWrapper(
//               onRouteChanged: (previous, current) {
//                 previousRouteName = previous?.settings.name;
//                 print(
//                     '➡️ Moved from $previousRouteName to ${current.settings.name}');
//               },
//             ),
//           ],
//           refreshListenable:
//               GoRouterRefreshStream(ref.watch(authProvider.notifier).stream),
//           redirect: (context, state) {
//             final authState = ref.read(authProvider);
//             final isAuthenticated = authState.isLoggedIn;

//             final isPublicRoute = state.matchedLocation == '/' ||
//                 state.matchedLocation == '/login' ||
//                 state.matchedLocation == '/signup' ||
//                 state.matchedLocation.contains('change-password-while-login') ||
//                 state.matchedLocation == '/kyc-application' ||
//                 state.matchedLocation == '/kyc-enrolment-verify-esign' ||
//                 state.matchedLocation == '/set-download-password' ||
//                 state.matchedLocation == '/organisation-home' ||
//                 state.matchedLocation == '/buy-dsc-request' ||
//                 state.matchedLocation == '/bulk-dsc-request' ||
//                 state.matchedLocation == '/applicant-enrolment-page' ||
//                 state.matchedLocation == '/refer-dsc-home' ||
//                 state.matchedLocation == '/buy-renew-dsc-home' ||
//                 state.matchedLocation == '/kyc-mode-form-page' ||
//                 state.matchedLocation == '/aadhaar-ekyc-otp-page' ||
//                 state.matchedLocation == '/organization-applicant-page' ||
//                 state.matchedLocation == '/organization-applicant-page' ||
//                 state.matchedLocation == '/authorized-signatory-enrolment' ||
//                 state.matchedLocation == '/dsc-for-organisation' ||
//                 state.matchedLocation == '/dsc-for-foreign-organisation' ||
//                 state.matchedLocation ==
//                     '/authorized-signatory-enrolment-DSC-organisation' ||
//                 state.matchedLocation == '/download-certificate' ||
//                 state.matchedLocation == '/link-your-partner-account' ||
//                 state.matchedLocation == '/dsc-kyc-foreign-individual-page' ||
//                 state.matchedLocation == '/download-certificate' ||
//                 state.matchedLocation == '/link-your-partner-account' ||
//                 state.matchedLocation == '/dsc-kyc-foreign-individual-page' ||
//                 state.matchedLocation == '/authorized-signatory-enrolment' ||
//                 state.matchedLocation == '/refer-emudhra-sign' ||
//                 state.matchedLocation == '/refer-emudhra-sign-form' ||
//                 state.matchedLocation == '/partner-profile-page' ||
//                 state.matchedLocation == '/partner-portal-page' ||
//                 state.matchedLocation == '/partner-dashboard-page' ||
//                 state.matchedLocation == '/authenticate-for-esign' ||
//                 state.matchedLocation == '/dsc-kyc-foreign-organisation-step';

//             if (!isAuthenticated && !isPublicRoute) {
//               return '/';
//             }

//             if (!isAuthenticated &&
//                 state.matchedLocation.contains('change-password-while-login')) {
//               return null; // Allow access to change password page
//             }

//             if (isAuthenticated && isPublicRoute) {
//               return '/home';
//             }

//             return null;
//           },
//           routes: [
//             // Public Routes
//             GoRoute(
//               path: '/',
//               name: 'WelcomePage',
//               // builder: (context, state) => const WelcomePage(),
//               builder: (context, state) => const TestPage(),
//             ),
//             GoRoute(
//               path: '/signup',
//               name: 'SignUpPage',
//               builder: (context, state) => const SignUpPage(),
//             ),
//             GoRoute(
//               path: '/login',
//               name: 'LoginPage',
//               builder: (context, state) => const LoginPage(),
//               routes: [
//                 GoRoute(
//                   path: 'change-password-while-login',
//                   name: 'ChangePasswordWhileLogin',
//                   builder: (context, state) =>
//                       const ChangePasswordWhileLoginPage(),
//                 ),
//               ],
//             ),

//             GoRoute(
//               path: '/kyc-application',
//               name: 'KycApplicationPage',
//               builder: (context, state) {
//                 return const KycApplicationPage();
//               },
//             ),

//             GoRoute(
//               path: '/download-certificate',
//               name: 'DownloadCertificatePage',
//               builder: (context, state) => const DownloadCertificatePage(),
//             ),
//             GoRoute(
//               path: '/set-download-password',
//               name: 'SetDownloadPasswordPage',
//               builder: (context, state) => const SetDownloadPasswordPage(),
//             ),
//             // GoRoute(
//             //   path: '/authorized-signatory-organisation',
//             //   name: 'AuthorizedSignatoryOrganisationPage',
//             //   builder: (context, state) => const OrganizationDetailsPage(),
//             // ),
//             // GoRoute(
//             //   path: '/organisation-home',
//             //   name: 'OrganisationHome',
//             //   builder: (context, state) => const OrganisationHome(),
//             // ),
//             GoRoute(
//               path: '/authorized-signatory-enrolment',
//               name: 'AuthorizedSignatoryEnrolment',
//               builder: (context, state) => const AuthorizedSignatoryEnrolment(),
//             ),
//             GoRoute(
//               path: '/organization-applicant-page',
//               name: 'OrganizationApplicantPage',
//               builder: (context, state) => const OrganizationApplicantPage(),
//             ),
//             GoRoute(
//               path: '/refer-emudhra-sign-form',
//               name: 'ReferEmudhraSignFormPage',
//               builder: (context, state) => ReferEmudhraForm(),
//             ),

//             // GoRoute(
//             //   path: '/applicant-enrolment-page',
//             //   name: 'ApplicantEnrolmentPage',
//             //   builder: (context, state) => OtpVerification(),
//             // ),
//             // GoRoute(
//             //   path: '/applicant-enrolment-page',
//             //   name: 'ApplicantEnrolmentPage',
//             //   builder: (context, state) =>  PanVerification(),
//             // ),
//             GoRoute(
//               path: '/refer-dsc-home',
//               name: 'ReferDscHomePage',
//               builder: (context, state) => const ReferDscHomePage(),
//             ),
//             GoRoute(
//               path: '/buy-renew-dsc-home',
//               name: 'RenewDscHomePage',
//               builder: (context, state) => const BuyRenewDscMainPage(),
//             ),

//             GoRoute(
//               path: '/dsc-for-organisation',
//               name: 'DscForOrganisation',
//               builder: (context, state) => const DscForOrganisation(),
//             ),
//             GoRoute(
//               path: '/dsc-for-foreign-organisation',
//               name: 'DscForForeignOrganisation',
//               builder: (context, state) =>
//                   const DscKycForeignOrganisationPage(),
//             ),
//             GoRoute(
//               path: '/buy-dsc-request',
//               name: 'BuyDscRequestPage',
//               builder: (context, state) {
//                 final buyer = state.extra as BuyerKind? ?? BuyerKind.individual;
//                 return BuyDscRequestPage(buyer: buyer);
//               },
//             ),
//             GoRoute(
//               path: '/kyc-mode-form-page',
//               name: 'KycOptionsPage',
//               builder: (context, state) => const KycModeFormPage(),
//             ),
//             GoRoute(
//               path: '/aadhaar-ekyc-offline-xml-page',
//               name: 'AadharEkycOfflineXmlPage',
//               builder: (context, state) => const AadharEkycOfflineXmlPage(),
//             ),
//             GoRoute(
//               path: '/dsc-kyc-foreign-organisation-step',
//               name: 'DscKycForeignOrganisationStep',
//               builder: (context, state) =>
//                   const DscKycForeignOrganisationStep(),
//             ),
//             GoRoute(
//               path: '/aadhaar-ekyc-otp-page',
//               name: 'AadharEkycOtpPage',
//               builder: (context, state) => const AadhaarEkycOtpMainPage(),
//             ),
//             GoRoute(
//               path: '/partner-profile-page',
//               name: 'PartnerProfilePage',
//               builder: (context, state) => const PartnerProfilePage(),
//             ),

//             // GoRoute(
//             //   path: '/preview',
//             //   builder: (ctx, state) {
//             //     final videoPath = state.uri.queryParameters['path']!;
//             //     return VideoPreviewScreen(videoPath: videoPath);
//             //   },
//             // ),
//             GoRoute(
//               path: '/dsc-kyc-foreign-individual-page',
//               name: 'DscKycForeignIndividualPage',
//               builder: (context, state) => const DscKycForeignIndividualPage(),
//             ),
//             GoRoute(
//               path: '/link-your-partner-account',
//               name: 'LinkYourPartnerAccountPage',
//               builder: (context, state) => LinkYourPartnerAccountPage(),
//             ),
//             GoRoute(
//               path: '/partner-portal-page',
//               name: 'PartnerPortalPage',
//               builder: (context, state) => const ReferDscPartnerPortalPage(),
//             ),
//             GoRoute(
//               path: '/partner-dashboard-page',
//               name: 'PartnerDashboardPage',
//               builder: (context, state) => const PartnerDashboardPage(),
//             ),
//             GoRoute(
//               path: '/authenticate-for-esign',
//               name: 'AuthenticateForEsignPage',
//               builder: (context, state) => const AuthenticateForEsignPage(),
//             ),

//             // Protected Routes (Requires authentication)

//             ShellRoute(
//               builder: (context, state, child) {
//                 return ProviderScope(child: Builder(
//                   builder: (context) {
//                     final authState = ref.read(authProvider);
//                     final isAuthenticated = authState.isLoggedIn;

//                     if (!isAuthenticated) return const WelcomePage();

//                     // if (isBiometricEnabled) {
//                     //   Future.delayed(Duration.zero, () {
//                     //     final viewModel =
//                     //         ref.read(accountDeatilsProvider.notifier);
//                     //     viewModel.updateBiometricStatus(context, ref);
//                     //   });

//                     //   WidgetsBinding.instance.addPostFrameCallback((_) {
//                     //     if (!ref.watch(isBiometricAuthenticated)) {
//                     //       if (Platform.isAndroid) {
//                     //         SystemNavigator.pop();
//                     //       } else {
//                     //         exit(0); // For iOS & other platforms
//                     //       }
//                     //     }
//                     //   });

//                     // if (!ref.read(isBiometricAuthenticated)) {
//                     //   if (Platform.isAndroid) {
//                     //     SystemNavigator.pop();
//                     //   } else {
//                     //     exit(0); // For iOS & other platforms
//                     //   }
//                     // }

//                     //}

//                     return child;

//                     // if (!isAuthenticated) {
//                     //   return const WelcomePage();
//                     // } else {
//                     //   if (isBiometricEnabled) {
//                     //     final viewModel =
//                     //         ref.read(accountDeatilsProvider.notifier);
//                     //     viewModel.updateBiometricStatus(context, ref);

//                     //     if (ref.read(isBiometricAuthenticated)) {
//                     //       return child;
//                     //     } else {
//                     //       if (Platform.isAndroid) {
//                     //         SystemNavigator.pop();
//                     //       } else {
//                     //         exit(0); // For iOS & other platforms
//                     //       }
//                     //     }
//                     //   }
//                     // }

//                     // return child;
//                   },
//                 ));
//               },
//               routes: [
//                 GoRoute(
//                   path: '/home',
//                   name: 'HomePage',
//                   builder: (context, state) => const HomePage(),
//                 ),
//                 GoRoute(
//                   path: '/envelopes',
//                   name: 'AllEnvelopesPage',
//                   builder: (context, state) => const AllEnvelopesPage(),
//                 ),
//                 GoRoute(
//                   path: '/docInit',
//                   name: 'DocInitPage',
//                   builder: (context, state) => const DocInitiationPage(),
//                 ),
//                 GoRoute(
//                   path: '/notification',
//                   name: 'NotificationPage',
//                   builder: (context, state) => const NotificationPage(),
//                 ),
//                 GoRoute(
//                   path: '/template',
//                   name: 'TemplatePage',
//                   builder: (context, state) => const TemplatePage(),
//                 ),
//                 GoRoute(
//                   path: '/signing-document-preview',
//                   name: 'SigningDocumentPreviewPage',
//                   builder: (context, state) =>
//                       const SigningDocumentPreviewPage(),
//                 ),
//                 GoRoute(
//                   path: '/documentSigning/:workflowId',
//                   name: 'DocumentSigningPage',
//                   builder: (context, state) {
//                     final String workflowId =
//                         state.pathParameters['workflowId']!;
//                     final String templateId =
//                         state.uri.queryParameters['templateId']!;
//                     return DocumentSigningPage(
//                       workflowId: workflowId,
//                       templateId: templateId,
//                     );
//                   },
//                 ),
//                 GoRoute(
//                   path: '/envelope-details',
//                   name: 'EstampingEnvelopeDetailsPage',
//                   builder: (context, state) =>
//                       const EstampingEnvelopeDetailsPage(),
//                 ),
//                 GoRoute(
//                   path: '/optional-settings',
//                   name: 'OptionalSettingsPage',
//                   builder: (context, state) => const OptionalSettingsPage(),
//                 ),
//                 GoRoute(
//                   path: '/subscriptionPlanAndPricePage/:RequestType',
//                   name: 'subscriptionPlanAndPricePage',
//                   // builder: (context, state) =>
//                   //     const SubscriptionPlanAndPricePage(),
//                   builder: (context, state) {
//                     final String requestType =
//                         state.pathParameters['RequestType']!;
//                     return SubscriptionPlanAndPricePage(
//                         requestType: requestType);
//                   },
//                 ),
//                 GoRoute(
//                   path: '/search',
//                   name: 'SearchPage',
//                   builder: (context, state) => const SearchPage(),
//                 ),
//               ],
//             ),
//           ],
//         );

//   // static void checkBiometricAndNavigate(
//   //     BuildContext context, WidgetRef ref) async {
//   //   if (ref.read(isBiometricEnabledProvider)) {
//   //     final viewModel = ref.read(accountDeatilsProvider.notifier);

//   //     // Await biometric authentication
//   //     await viewModel.updateBiometricStatus(context, ref);

//   //     // Read updated authentication status
//   //     if (ref.read(isBiometricAuthenticated)) {
//   //       const WelcomePage();
//   //     } else {
//   //       if (Platform.isAndroid) {
//   //         SystemNavigator.pop();
//   //       } else {
//   //         exit(0); // For iOS & other platforms
//   //       }
//   //     }
//   //   }
//   // }
// }

// // Helper class to convert StateNotifier stream to Listenable
// class GoRouterRefreshStream extends ChangeNotifier {
//   GoRouterRefreshStream(Stream<dynamic> stream) {
//     notifyListeners();
//     _subscription = stream.asBroadcastStream().listen(
//           (dynamic _) => notifyListeners(),
//         );
//   }

//   late final StreamSubscription<dynamic> _subscription;

//   @override
//   void dispose() {
//     _subscription.cancel();
//     super.dispose();
//   }

//   // void checkBiometricAndNavigate(BuildContext context, WidgetRef ref) async {
//   //   if (ref.read(isBiometricEnabledProvider)) {
//   //     final viewModel = ref.read(accountDeatilsProvider.notifier);

//   //     // Await biometric authentication
//   //     await viewModel.updateBiometricStatus(context, ref);

//   //     // Read updated authentication status
//   //     if (ref.read(isBiometricAuthenticated)) {
//   //       Navigator.pushReplacement(
//   //         context,
//   //         MaterialPageRoute(builder: (context) => const WelcomePage()),
//   //       );
//   //     } else {
//   //       if (Platform.isAndroid) {
//   //         SystemNavigator.pop();
//   //       } else {
//   //         exit(0); // For iOS & other platforms
//   //       }
//   //     }
//   //   }
//   // }
// }
