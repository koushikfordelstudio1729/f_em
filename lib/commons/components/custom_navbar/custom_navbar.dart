import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

@Deprecated('CustomNavbar is deprecated and will be removed in future releases.')
class CustomNavbar extends StatelessWidget {
  final VoidCallback? onMenuTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onSearchTap;
  final VoidCallback? onAvatarTap;
  final String logoAssetPath;
  final String bellSvgAssetPath;
  final String searchSvgAssetPath;
  final String avatarLabel;

  const CustomNavbar({
    super.key,
    this.onMenuTap,
    this.onNotificationTap,
    this.onSearchTap,
    this.onAvatarTap,
    required this.logoAssetPath,
    required this.bellSvgAssetPath,
    required this.searchSvgAssetPath,
    required this.avatarLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.brandPrimary100,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black87),
            onPressed: onMenuTap,
          ),
          Image.asset(
            logoAssetPath,
            height: 30,
          ),
          const Spacer(),
          Stack(
            children: [
              IconButton(
                icon: SvgPicture.asset(
                  bellSvgAssetPath,
                  height: 22,
                  width: 22,
                ),
                onPressed: onNotificationTap,
              ),
              Positioned(
                top: 12,
                right: 15,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.brandSecondary500,
                    shape: BoxShape.circle,
                  ),
                ),
              )
            ],
          ),
          IconButton(
            icon: SvgPicture.asset(
              searchSvgAssetPath,
              height: 22,
              width: 22,
            ),
            onPressed: onSearchTap,
          ),
          GestureDetector(
            onTap: onAvatarTap,
            child: CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFFD8D7FB),
              child: Text(
                avatarLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4746B3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
