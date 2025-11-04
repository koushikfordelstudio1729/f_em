import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/domain/entities/sign_pending_request_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class SignPendingRequestCard extends StatelessWidget {
  final SignPendingRequestEntity request;
  final VoidCallback onTap;
  final VoidCallback onEdit;

  const SignPendingRequestCard({
    super.key,
    required this.request,
    required this.onTap,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('MMM dd, yyyy, HH:mm:ss');
    return InkWell(
      onTap: onTap,
      child: Card(
      color: AppColors.brandNeutral100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
        child: Stack(
            children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              // Left icon (ink pen)
              SvgPicture.asset(
                AppIcons.inkPenIcon,
                width: 20,
                height: 20,
              ),
              const SizedBox(width: 8),
              // Main content
              Expanded(
                child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  B3Bold(
                  text: request.title,
                  color: AppColors.brandNeutral900,
                  ),
                  const SizedBox(height: 4),
                  Text(
                  "By ${request.author} on ${formatter.format(request.timestamp)}",
                  style: const TextStyle(color: AppColors.brandNeutral500),
                  ),
                  const SizedBox(height: 2),
                  Text(
                  "TXN ID: ${request.txnId}",
                  style: const TextStyle(color: AppColors.brandNeutral500),
                  ),
                  const SizedBox(height: 8),
                  Row(
                  children: [
                    const Text(
                    "Status: ",
                    style: TextStyle(
                      color: AppColors.brandNeutral500,
                    ),
                    ),
                    Container(
                    width: 63,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.brandSecondary200,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    padding: const EdgeInsets.fromLTRB(8, 1.5, 8, 1.5),
                    alignment: Alignment.center,
                    child: B4Medium(
                      text: request.status,
                      color: AppColors.brandSecondary800,
                    ),
                    ),
                  ],
                  ),
                ],
                ),
              ),
              ],
            ),
            // Top-right three dots icon with onEdit callback
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
              onTap: onEdit,
              child: SvgPicture.asset(
                AppIcons.threeDotsIcon,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(AppColors.brandNeutral400, BlendMode.srcIn),
              ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
