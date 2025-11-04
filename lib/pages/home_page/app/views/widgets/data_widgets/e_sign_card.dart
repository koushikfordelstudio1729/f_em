import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ESignCard extends StatelessWidget {
  const ESignCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
       context.goNamed('SignPendingRequestsPage');
      },
      borderRadius: BorderRadius.circular(6),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8F1), 
          borderRadius: BorderRadius.circular(6), 
          border: Border.all(color: const Color(0xFFFFE3C7), width: 1), 
          boxShadow: const [
            BoxShadow(
              color: Color(0x1CFAC35D),
              offset: Offset(0, 4),
              blurRadius: 12,
            ),
          ],
        ),
        child: Row(
          children: [
            const Text(
              'eSign',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.accentPurple100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '5 new',
                style: TextStyle(
                  color: AppColors.accentPurple700,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Spacer(),
            SvgPicture.asset(
              AppIcons.rightArrowIcon,
              width: 24,
              height: 24,
            ),
          ],
        ),
      ),
    );
  }
}
