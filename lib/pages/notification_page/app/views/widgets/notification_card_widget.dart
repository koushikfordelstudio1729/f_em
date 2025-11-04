import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class NotificationCardWidget extends StatelessWidget {
  final NotificationEntity notification;

  const NotificationCardWidget({
    super.key,
    required this.notification,
  });

  String _getNotificationStatus() {
    switch (notification.notificationId) {
      case 1:
        return "NEW";
      case 2:
        return "COMPLETED";
      case 3:
        return "DECLINED";
      case 4:
        return "RECALLED";
      case 5:
        return "COMMENT";
      case 6:
        return "DELEGATED";
      case 7:
      case 8:
        return "REMINDER";
      case 9:
        return "SHARED";
      default:
        return "";
    }
  }

  String _getNotificationTitle() {
    if (notification.workflowTitle != null) {
      return notification.workflowTitle!;
    }
    if (notification.initiatorName != null &&
        notification.initiatorEmail != null) {
      return "${notification.initiatorName} (${notification.initiatorEmail})";
    }
    return "";
  }

  List<TextSpan> _getNotificationMessage() {
    switch (notification.notificationId) {
      case 1:
        return _boldText(
            "${notification.initiatorName} (${notification.initiatorEmail})",
            " sent an important document for sign/approval");
      case 2:
        return [
          const TextSpan(
              text: "All signers have completed signing the envelope")
        ];
      case 3:
        return _boldText("was declined by ", notification.declinedBy);
      case 4:
        return [
          const TextSpan(text: "Envelope has been recalled by initiator")
        ];
      case 5:
        return _boldText(notification.commentedBy,
            " commented on ${notification.workflowTitle}");
      case 6:
        return _boldText(
            "${notification.deletegatedBy} delegated signing role to ",
            notification.deletegatedTo);
      case 7:
        return [
          const TextSpan(
              text: "The envelope will expire soon. Please take action")
        ];
      case 8:
      case 9:
        return [TextSpan(text: notification.remarks ?? "")];
      default:
        return [TextSpan(text: notification.remarks ?? "")];
    }
  }

  String? _getInitials() {
    String? name;
    if (notification.deletegatedBy?.isNotEmpty == true) {
      name = notification.deletegatedBy;
    } else if (notification.commentedBy?.isNotEmpty == true) {
      name = notification.commentedBy;
    } else if (notification.initiatorName?.isNotEmpty == true) {
      name = notification.initiatorName;
    }

    if (name == null || name.trim().isEmpty) return null;
    final parts = name.trim().split(' ').where((part) => part.isNotEmpty);
    return parts.isEmpty ? null : parts.map((part) => part[0]).join();
  }

  List<TextSpan> _boldText(String? boldPart, String? normalPart) {
    return [
      if (boldPart != null)
        TextSpan(
            text: boldPart,
            style: TextStyles.b3Medium().copyWith(fontWeight: FontWeight.bold)),
      if (normalPart != null)
        TextSpan(text: normalPart, style: TextStyles.b3Medium()),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final status = _getNotificationStatus();
    final title = _getNotificationTitle();
    final message = _getNotificationMessage();
    final initials = _getInitials();

    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(vertical: 7.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  color: AppColors.accentPurple100,
                  borderRadius: BorderRadius.circular(32.0),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: AppColors.accentPurple700,
                    fontWeight: FontWeight.w500,
                    fontSize: 10.0,
                    height: 1.8,
                    fontFamily: 'DM Sans',
                  ),
                ),
              ),
              const Spacer(),
              Text(
                Utils.timeAgo(
                    DateFormat("M/d/yyyy h:mm:ss a").parse(notification.time)),
                style: const TextStyle(
                  color: AppColors.brandNeutral600,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.0,
                  height: 1.4,
                  fontFamily: 'DM Sans',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (initials != null && status != "COMPLETED")
                CircleAvatar(
                  radius: 20.0,
                  backgroundColor: AppColors.accentIndigo200,
                  child: Text(
                    initials,
                    style: const TextStyle(
                      color: AppColors.accentIndigo800,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              if (initials != null) const SizedBox(width: 10.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(children: message),
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        color: AppColors.brandNeutral800,
                        fontSize: 14.0,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    if (status == "REMINDER" || status == "NEW")
                      buildSignButton(context),
                  ],
                ),
              ),
            ],
          ),
          if (notification.comments != null)
            Container(
              margin: const EdgeInsets.only(top: 12.0),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: const EdgeInsets.all(12.0),
              child: Text(
                notification.comments!,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.0,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget buildSignButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          'DocumentSigningPage',
          pathParameters: {'workflowId': notification.workflowId.toString()},
          queryParameters: {'templateId': '1'},
        );
      }, // Handle sign action
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 24.0),
        decoration: BoxDecoration(
          color: AppColors.brandPrimary600,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: B4Medium(
          text: AppLocalizations.of(context)?.sign ?? 'Sign',
          color: AppColors.white,
        ),
      ),
    );
  }
}
