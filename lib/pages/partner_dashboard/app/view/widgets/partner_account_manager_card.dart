import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

Widget buildAccountManagerCard({
  required String name,
  required VoidCallback onCallTap,
  required VoidCallback onEmailTap,
  required VoidCallback onWhatsappTap,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.0),
      border: Border.all(color: Colors.indigo.shade200.withOpacity(0.5)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x1C1B4BB9),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left side: text
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Account Manager',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF758295),
                fontWeight: FontWeight.w400,
                height: 1.5,
                fontFamily: 'DM Sans',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ],
        ),

        // Right side: icons
        Row(
          children: [
            _buildIconButton(
              icon: AppIcons.telephoneIcon,
              onTap: onCallTap,
            ),
            _verticalDivider(),
            _buildIconButton(
              icon: AppIcons.mailIcon,
              onTap: onEmailTap,
            ),
            _verticalDivider(),
            _buildIconButton(
              icon:
                  AppIcons.whatsappIcon, 
              onTap: onWhatsappTap,
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _buildIconButton({required String icon, required VoidCallback onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: SvgPicture.asset(
        icon,
        width: 20,
        colorFilter: const ColorFilter.mode(AppColors.brandPrimary600, BlendMode.srcIn),
      ),
    ),
  );
}

Widget _verticalDivider() {
  return Container(
    height: 24,
    width: 1,
    color: Colors.grey.shade300,
    margin: const EdgeInsets.symmetric(horizontal: 20),
  );
}
