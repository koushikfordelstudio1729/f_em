import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_details_card.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/providers/applicant_enrolment_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApplicantEnrolmentInfoBottomSheet extends ConsumerWidget {
  const ApplicantEnrolmentInfoBottomSheet({super.key});

  String _maskField(String value, {int visibleStart = 2, int visibleEnd = 2}) {
    if (value.length <= visibleStart + visibleEnd) return value;

    final start = value.substring(0, visibleStart);
    final end = value.substring(value.length - visibleEnd);
    final middle = '*' * (value.length - visibleStart - visibleEnd);

    return '$start$middle$end';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(applicantEnrolmentProvider);

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CustomInfoCard(
            items: [
              InfoItem(
                label: "Name",
                value:
                    state.fullName.isNotEmpty ? state.fullName : "Not provided",
              ),
              InfoItem(
                label: "Email",
                value:
                    state.emailId.isNotEmpty ? state.emailId : "Not provided",
              ),
              InfoItem(
                label: "Mobile",
                value: state.mobileNumber.isNotEmpty
                    ? state.mobileNumber
                    : "Not provided",
              ),
            ],
          ),
          const SizedBox(height: 10),
          CustomDetailsCard(
            items: [
              const InfoItem(
                label: "Product name",
                value: "eSign Digital Certificate",
              ),
              const InfoItem(
                label: "Application ID",
                value: "DSC-APR25–6732",
              ),
              InfoItem(
                label: "Organisation name",
                value: state.organizationDepartment.isNotEmpty
                    ? state.organizationDepartment
                    : "Not provided",
              ),
              InfoItem(
                label: "Organisation unit",
                value: state.organizationDepartment.isNotEmpty
                    ? state.organizationDepartment
                    : "Not provided",
              ),
              InfoItem(
                label: "PAN",
                value: state.pan.isNotEmpty ? state.pan : "Not provided",
              ),
              InfoItem(
                label: "Date of birth",
                value: state.dateOfBirth.isNotEmpty
                    ? _maskField(state.dateOfBirth,
                        visibleStart: 2, visibleEnd: 4)
                    : "Not provided",
              ),
              InfoItem(
                label: "Employee ID",
                value: state.employeeId.isNotEmpty
                    ? _maskField(state.employeeId,
                        visibleStart: 2, visibleEnd: 2)
                    : "Not provided",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
