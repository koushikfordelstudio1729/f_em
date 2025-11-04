import 'dart:convert';
import 'dart:typed_data';
import 'package:em_signer_flutter/commons/components/kyc_mode_form/kyc_mode_form_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
// import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/enable_t_otp/app/views/enable_t_otp_bottomsheet.dart';

import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_image_picker_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/profile_details_state.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_home_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/profile_details_home_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/profile_logout_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/subscription_details_page.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/drawer_sesction_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/profile_help_center_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';

class ProfileHomeWidget extends ConsumerWidget {
  final ProfileDetailsEntity profileDetailsEntity;
  const ProfileHomeWidget({super.key, required this.profileDetailsEntity});

  Future<void> _launchHelpCenterURL() async {
    final Uri url = Uri.parse('https://support.emsigner.com/');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileDataProvider);
    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.only(
          top: 12.0, start: 16.0, end: 16.0, bottom: 12.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProfileAccontInfo(state),
          const SizedBox(height: 10),
          Column(children: [
            _buildListItems(
                textColor: AppColors.brandNeutral900,
                imageWidget: SvgPicture.asset(
                  AppIcons.profileDrawerPageIcon,
                  width: 24,
                  height: 24,
                  // ignore: deprecated_member_use
                  color: AppColors.brandPrimary600,
                ),
                title: 'Profile details',
                onTap: () {
                  ref.read(selectedCountryProvider.notifier).state =
                      profileDetailsEntity.country ?? '';
                  ref.invalidate(profileDataProvider);
                  ref.invalidate(profieImageProvider);

                  ref.read(profileDataProvider.notifier).updateProfileImage(
                      profileDetailsEntity.profileImage ?? '');
                  Navigator.pop(context);
                  openCustomBottomSheet(
                      context: context,
                      child: const ProfileDetailsHomeWidget(),
                      isFlexible: false);
                }),
            const SizedBox(height: 8),
            Container(
              height: 1,
              width: double.infinity,
              color: const Color(0x33000000),
            ),
            const SizedBox(height: 8),

            /// V1 code commented out
            // if(ref.watch(authProvider).user!.profileDetailsEntity!.isAdmin!)
            // const SizedBox(height: 10),
            // if(ref.watch(authProvider).user!.profileDetailsEntity!.isAdmin!)
            // _buildListItems(
            //     textColor: AppColors.brandNeutral900,
            //     imageWidget: SvgPicture.asset(
            //       AppIcons.downloadIcon,
            //       width: 24,
            //       height: 24,

            //       // ignore: deprecated_member_use
            //       color: AppColors.brandPrimary600,
            //     ),
            //     title: 'Subscription details',
            //     onTap: () {
            //       openCustomBottomSheet(
            //           context: context,
            //           child: const SubscriptionDetailsPage(),
            //           bottomSheetColor: AppColors.brandSecondary50,
            //           enableSwipeDownToClose: false,
            //           enableTapToClose: false);
            //     }),
            /// end of V1 code

            DrawerSectionWidget(
              iconPath: AppIcons.profileDrawerDscIcon,
              label: 'DSC',
              items: {
                'Buy DSC': () {
                  context.pushNamed('SelectDscHomePage');
                },
                'Enable T-OTP': () {
                  openCustomBottomSheet(
                      context: context, child: const EnableTOtpBottomsheet());
                },
                'Kyc Mode': () {
                     final kycModeFormViewModel =
                      ref.read(kycModeFormProvider.notifier);

                  kycModeFormViewModel.setKycData(
                      mobileNumber: '9800881300',
                      email: 'dsfg@dsfgsdf.vom',
                      onEdit: () {
                        context.pop();
                      });
                  context.push('/kyc-mode-form-page');
                },
                'Applications': () {
                  context.pushNamed('KycApplicationPage');
                },
                'Download DSC': () {
                  // TODO: Implement Download DSC action
                },
              },
            ),
            const SizedBox(height: 8),
            Container(
              height: 1,
              width: double.infinity,
              color: const Color(0x33000000),
            ),
            const SizedBox(height: 8),
            DrawerSectionWidget(
              iconPath: AppIcons.profileDrawerSubscriptionIcon,
              label: 'Subscription',
              items: {
                'My subscription': () {
                  openCustomBottomSheet(
                      context: context,
                      child: const SubscriptionDetailsPage(),
                      bottomSheetColor: AppColors.brandSecondary50,
                      enableSwipeDownToClose: false,
                      enableTapToClose: false);
                },
                'Account details': () {
                  // TODO: Implement Account details action
                },
                'Invoice history': () {
                  // TODO: Implement Invoice history action
                },
              },
            ),
            const SizedBox(height: 8),
            Container(
              height: 1,
              width: double.infinity,
              color: const Color(0x33000000),
            ),
            const SizedBox(height: 8),
            _buildListItems(
                textColor: AppColors.brandNeutral900,
                imageWidget: SvgPicture.asset(
                  AppIcons.shareIcon,
                  width: 24,
                  height: 24,
                  // ignore: deprecated_member_use
                  color: AppColors.brandPrimary600,
                ),
                title: 'Account details',
                onTap: () {
                  openCustomBottomSheet(
                      context: context,
                      child: const AccountDetailsHomeWidget(),
                      isFlexible: false);
                }),
            Container(
              height: 1,
              width: double.infinity,
              color: const Color(0x33000000),
            ),
            const SizedBox(height: 10),
            _buildListItems(
                textColor: AppColors.brandNeutral900,
                imageWidget: SvgPicture.asset(
                  AppIcons.signingOrderIcon,
                  width: 24,
                  height: 24,
                  // ignore: deprecated_member_use
                  color: AppColors.brandPrimary600,
                ),
                title: 'Help centre',
                onTap: () {
                  openCustomBottomSheet(
                      context: context, child: const ProfileHelpCenterWidget());
                }),
            Container(
              height: 1,
              width: double.infinity,
              color: const Color(0x33000000),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: ShapeDecoration(
                color: AppColors.brandSecondary50,
                shape: AppBorders.dashedBorder(
                  dashWidth: 8.0,
                  dashSpace: 6.0,
                  strokeWidth: 1.0,
                  color: AppColors.brandSecondary300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.brandNeutral700,
                      ),
                      children: [
                        TextSpan(
                          text: 'Are you a partner? ',
                          style: TextStyle(
                              fontWeight: FontWeight.w600), // Bold part
                        ),
                        TextSpan(
                          text:
                              'Link your account to act as a DSC Partner and earn commission by helping clients apply for DSCs.',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed('LinkYourPartnerAccountPage');
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        B4Bold(
                          text: 'Link account',
                          color: AppColors.brandPrimary600,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 1,
              width: double.infinity,
              color: const Color(0x33000000),
            ),
            const SizedBox(height: 12),
            _buildListItems(
                textColor: AppColors.stateRed700,
                imageWidget: SvgPicture.asset(
                  AppIcons.commentsIcon,
                  width: 24,
                  height: 24,
                  // ignore: deprecated_member_use
                  color: AppColors.stateRed700,
                ),
                title: 'Log out',
                onTap: () {
                  openCustomBottomSheet(
                      context: context, child: const ProfileLogoutWidget());
                })
          ])
        ],
      ),
    );
  }

  Widget _buildProfileAccontInfo(ProfileDetailsState state) {
    Uint8List? imageBytes;
    String? profileImage = state.profileDetailsEntity?.profileImage!;
    if (profileImage!.isNotEmpty) {
      imageBytes = base64Decode(profileImage);
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.accentPurple100,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColors.white,
                  ),
                  child: imageBytes != null
                      ? ClipOval(
                          child: Image.memory(
                            imageBytes,
                            height: 60, // Match the height of the Container
                            width: 60, // Match the width of the Container
                            fit: BoxFit.cover,
                          ),
                        )
                      : Center(
                          child: H1Bold(
                            text: Utils.getInitials(
                                state.profileDetailsEntity!.fullName ?? ''),
                            color: AppColors.accentPurple800,
                          ),
                        ),
                ),
                const SizedBox(
                  width: 14,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          child: H2Medium(
                        text: state.profileDetailsEntity!.fullName ?? '',
                        color: AppColors.brandNeutral900,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      )),
                      H4Regular(
                        text: state.profileDetailsEntity!.emailId ?? '',
                        color: AppColors.brandNeutral600,
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            width: double.infinity,
            height: 36,
            padding: const EdgeInsetsDirectional.only(
                top: 8.0, start: 12.0, end: 12.0, bottom: 8.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.accentPurple200,
              border: Border.all(width: 1, color: AppColors.accentPurple300),
            ),
            child: Row(
              children: [
                // SvgPicture.asset(AppIcons.startopperline),
                const SizedBox(
                  width: 4,
                ),
                Text.rich(
                  TextSpan(
                      text: 'You have ',
                      style: TextStyles.b3Medium()
                          .copyWith(color: AppColors.accentPurple900),
                      children: [
                        TextSpan(
                          text: state.profileDetailsEntity!.planName ?? '',
                          style: TextStyles.b3Bold()
                              .copyWith(color: AppColors.accentPurple900),
                        ),
                        TextSpan(
                          text: ' plan subscription',
                          style: TextStyles.b3Medium()
                              .copyWith(color: AppColors.accentPurple900),
                        ),
                      ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListItems(
      {required Widget imageWidget,
      required String title,
      required Color textColor,
      required VoidCallback onTap}) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(12),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            imageWidget,
            const SizedBox(
              width: 20,
            ),
            Expanded(
              // Replace fixed width container with Expanded
              child: H4Medium(
                text: title,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
