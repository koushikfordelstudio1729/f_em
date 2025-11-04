import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignPendingRequestsNavbar extends StatelessWidget
    implements PreferredSizeWidget {
  final VoidCallback? onBack;
  final VoidCallback? onPenToolTap;
  final VoidCallback? onSearchTap;

  const SignPendingRequestsNavbar({
    super.key,
    this.onBack,
    this.onPenToolTap,
    this.onSearchTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 12);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 12, left: 8, right: 8),
      decoration: const BoxDecoration(
        color: Color(0xFFE0EFFF), // Light blue background
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.only(left: 19, right: 19, bottom: 19),
          child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
          GestureDetector(
            onTap: onBack ?? () => Navigator.of(context).maybePop(),
            child: SvgPicture.asset(AppIcons.leftArrowIcon, width: 20),
          ),
          const SizedBox(width: 12),
          H3Medium(
            text: "Signing requests",
          ),
              ],
            ),
            Row(
              children: [
          GestureDetector(
            onTap: onPenToolTap,
            child: SvgPicture.asset(
              AppIcons.pentoolIcon,
              width: 20,
              height: 20,
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onSearchTap,
            child: SvgPicture.asset(
              AppIcons.searchIcon,
              width: 20,
              height: 20,
            ),
          ),
              ],
            ),
          ],
        ),
        ),
      )
      );
  }
}
