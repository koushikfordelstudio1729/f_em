import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class ProfileDrawerSheet extends StatelessWidget {
  const ProfileDrawerSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top handle
                Center(
                  child: Container(
                    width: 80,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFC5C5C5),
                      borderRadius: BorderRadius.circular(80),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // User Info Card 
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.accentPurple100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.white,
                            child: H1Bold(
                              text: 'JD',
                              color: AppColors.accentPurple800,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                H2Medium(text: 'John Doe'),
                                H4Regular(
                                  text: 'johndoe@gmail.com',
                                  color: AppColors.brandNeutral600,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Expanded full-width subscription label
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.accentPurple200,
                          border: Border.all(color: AppColors.accentPurple300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AppIcons
                                  .profileDrawerProfessionalIcon, // your final approved purple info icon
                              width: 16,
                              height: 16,
                              colorFilter: const ColorFilter.mode(
                                AppColors.accentPurple900,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text.rich(
                              TextSpan(
                                text: 'You are subscribed to ',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.accentPurple900,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Professional',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.accentPurple900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),



                const SizedBox(height: 34),

                _DrawerItem(
                  iconPath: AppIcons.profileDrawerPageIcon,
                  label: 'Profile details',
                  onTap: () {},
                ),

                Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(vertical: 24.0),
                  color: Colors.black.withOpacity(0.2),
                ),

                const _DrawerSection(
                  iconPath: AppIcons.profileDrawerDscIcon,
                  label: 'DSC',
                  items: [
                    'Buy DSC',
                    'Enable T-OTP',
                    'Change PIN',
                    'Applications',
                    'Download DSC',
                  ],
                ),

                Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(vertical: 24.0),
                  color: Colors.black.withOpacity(0.2),
                ),

                const _DrawerSection(
                  iconPath: AppIcons.profileDrawerSubscriptionIcon,
                  label: 'Subscription',
                  items: [
                    'My subscription',
                    'Account details',
                    'Invoice history',
                  ],
                ),

                const SizedBox(height: 12),
                Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(vertical: 24.0),
                  color: Colors.black.withOpacity(0.2),
                ),
                const SizedBox(height: 12),

                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF7F3),
                    border: Border.all(
                      color: const Color(0xFFFFD2B3),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      B4Regular(
                        text:
                            'Are you a partner? Link your account to act as a DSC Partner and earn commission by helping clients apply for DSCs.',
                        color: AppColors.brandNeutral700,
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/are-you-a-partner',
                          );
                        },
                        child: B4Bold(
                          text: 'Link account',
                          color: AppColors.brandPrimary600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.iconPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          SvgPicture.asset(iconPath, width: 20, height: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'DM Sans',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: AppColors.brandNeutral900, // or your default text color
            ),
          ),
        ],
      ),
    );
  }
}


class _DrawerSection extends StatefulWidget {
  final String iconPath;
  final String label;
  final List<String> items;

  const _DrawerSection({
    required this.iconPath,
    required this.label,
    required this.items,
  });

  @override
  State<_DrawerSection> createState() => _DrawerSectionState();
}

class _DrawerSectionState extends State<_DrawerSection> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // added for consistency
      children: [
        GestureDetector(
          onTap: () => setState(() => _isExpanded = !_isExpanded),
          child: Row(
            children: [
              SvgPicture.asset(widget.iconPath, width: 20, height: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.label,
                  style: const TextStyle(
                    fontFamily: 'DM Sans',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: AppColors.brandNeutral900,
                  ),
                ),
              ),
              Icon(
                _isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: AppColors.brandNeutral600,
              ),
            ],
          ),
        ),
        if (_isExpanded)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.items
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(left: 32, top: 27),
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontFamily: 'DM Sans',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: AppColors.brandNeutral800,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }
}
