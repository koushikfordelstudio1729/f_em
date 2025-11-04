import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/profile_logout_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CustomDrawer extends StatelessWidget {
  final DrawerSection selectedSection;
  final String? logoAssetPath;
  final VoidCallback? onDashboardTap;
  final VoidCallback? onApplicationsTap;
  final VoidCallback? onClaimCommissionTap;
  final VoidCallback? onPriceListTap;
  final VoidCallback? onReferDSCTap;
  final VoidCallback? onReferEMudhraTap;
  final VoidCallback? onMyAccountTap;

  const CustomDrawer({
    super.key,
    required this.selectedSection,
    this.logoAssetPath,
    this.onDashboardTap,
    this.onApplicationsTap,
    this.onClaimCommissionTap,
    this.onPriceListTap,
    this.onReferDSCTap,
    this.onReferEMudhraTap,
    this.onMyAccountTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 24),
      width: 320,
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 24),
          Row(
            children: [
              Image.asset(
                logoAssetPath ?? AppImages.emudhraLogo,
                height: 40,
                width: 120,
                fit: BoxFit.contain,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: SvgPicture.asset(
                  AppIcons.leftArrowIcon,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.5), BlendMode.srcIn),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Menu',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(height: 1, color: Color(0xFFE5E5E5)),
          const SizedBox(height: 24),
          // Menu items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildMenuItem(
                  context: context,
                  icon: AppIcons.dashBoardIcon,
                  title: 'Dashboard',
                  onTap: onDashboardTap ?? _defaultDashboardAction(context),
                  isHighlighted: selectedSection == DrawerSection.dashboard,
                ),
                _buildMenuItem(
                  context: context,
                  icon: AppIcons.applicationsIcon,
                  title: 'Applications',
                  onTap:
                      onApplicationsTap ?? _defaultApplicationsAction(context),
                  isHighlighted: selectedSection == DrawerSection.applications,
                ),
                _buildMenuItem(
                  context: context,
                  icon: AppIcons.wallet,
                  title: 'Claim commission',
                  onTap: onClaimCommissionTap ??
                      _defaultClaimCommissionAction(context),
                  isHighlighted:
                      selectedSection == DrawerSection.claimCommission,
                ),
                _buildMenuItem(
                  context: context,
                  icon: AppIcons.priceListIcon,
                  title: 'Price list',
                  onTap: onPriceListTap ?? _defaultPriceListAction(context),
                  isHighlighted: selectedSection == DrawerSection.priceList,
                ),
                _buildMenuItem(
                  context: context,
                  icon: AppIcons.shoppingCart,
                  title: 'Refer DSC',
                  onTap: onReferDSCTap ?? _defaultReferDSCAction(context),
                  isHighlighted: selectedSection == DrawerSection.referDSC,
                ),
                _buildMenuItem(
                  context: context,
                  icon: AppIcons.groupsIcon,
                  title: 'Refer eMudhra sign',
                  onTap:
                      onReferEMudhraTap ?? _defaultReferEMudhraAction(context),
                  isHighlighted: selectedSection == DrawerSection.referEMudhra,
                ),
                _buildMenuItem(
                  context: context,
                  icon: AppIcons.accountCircleIcon,
                  title: 'My account',
                  onTap: onMyAccountTap ?? _defaultMyAccountAction(context),
                  isHighlighted: selectedSection == DrawerSection.myAccount,
                ),
                _buildMenuItem(
                    context: context,
                    icon: AppIcons.compareArrows,
                    title: 'Switch to Individual Account',
                    onTap: _defaultSwitchToIndividualAccountAction(context),
                    width: 20,
                    height: 16
                ),
                _buildMenuItem(
                  context: context,
                  icon: AppIcons.doorbackIcon,
                  title: 'Log out',
                  onTap: _defaultLogOutAction(context),
                  textColor: AppColors.stateRed700,
                ),
              ],
            ),
          ),
          const FooterWidget(),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required String icon,
    required String title,
    required VoidCallback onTap,
    int width = 24,
    int height = 24,
    bool isHighlighted = false,
    Color textColor = AppColors.brandNeutral900,
  }) {
    return ListTile(
      leading: SvgPicture.asset(
        icon,
        colorFilter: ColorFilter.mode(
          isHighlighted ? AppColors.brandPrimary600 : textColor,
          BlendMode.srcIn,
        ),
        width: width.toDouble(),
        height: height.toDouble(),
        fit: BoxFit.contain,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: isHighlighted
              ? AppColors.brandPrimary600
              : textColor,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      onTap: onTap,
    );
  }

  // Default actions
  VoidCallback _defaultDashboardAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      context.push('/partner-dashboard-page');
    };
  }

  VoidCallback _defaultApplicationsAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      context.push('/dsc-menu-and-applications');
    };
  }

  VoidCallback _defaultClaimCommissionAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      context.push('/claim-commission-report-page');
    };
  }

  VoidCallback _defaultPriceListAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      context.push('/price-list');
    };
  }

  VoidCallback _defaultReferDSCAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      context.push('/refer-dsc-home');
    };
  }

  VoidCallback _defaultReferEMudhraAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      context.push('/refer-emudhra-page');
    };
  }

  VoidCallback _defaultMyAccountAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      context.push('/partner-profile-page');
    };
  }

  VoidCallback _defaultSwitchToIndividualAccountAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      context.push('/home');
    };
  }

  VoidCallback _defaultLogOutAction(BuildContext context) {
    return () {
      Navigator.of(context).pop();
      openCustomBottomSheet(
          context: context, child: const ProfileLogoutWidget());
    };
  }
}
