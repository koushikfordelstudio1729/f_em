import 'package:em_signer_flutter/commons/components/video_verification/video_recording_flow.dart';
import 'package:em_signer_flutter/pages/are_you_a_partner/app/views/link_your_partner_account_page.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/views/claim_commission_report_page.dart';
import 'package:em_signer_flutter/pages/dsc_menu_and_applications/app/views/dsc_menu_and_applications_page.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_page.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/custom_authentication/app/views/widgets/select_authentication_mode_bottomsheet.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/widgets/sign_from_options_buttomsheet.dart';
import 'package:em_signer_flutter/pages/are_you_a_partner/app/views/link_your_partner_account_page.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_page.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/view/partner_dashboard_page.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/sign_pending_requests_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/profile_details_custom_widget.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Page'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'This is the Test Page',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),

              // Moudle 1
              ElevatedButton(
                onPressed: () {
                  context.push('/kyc-application');
                },
                child: const Text('Go to Active Applications'),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SignPendingRequestsPage(),
                  ),
                ),
                child: const Text('Sign Pending Requests'),
              ),
                            ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DscMenuAndApplicationsPage(),
                  ),
                ),
                child: const Text('DSC Menu and Applications'),
              ),

              // ElevatedButton(
              //   onPressed: () => Navigator.push(
              //     context,
              //     MaterialPageRoute(
              //       builder: (context) => LinkYourPartnerAccountPage(),
              //     ),
              //   ),
              //   child: const Text('Are you a Partner?'),
              // ),
              // ElevatedButton(
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //           builder: (context) =>
              //               const ClaimCommissionReportPage()),
              //     );
              //   },
              //   child: const Text('Go Claim Commission Report Page'),
              // ),
              // const SizedBox(height: 20),
              // ElevatedButton(
              //   onPressed: () {
              //     openCustomBottomSheet(
              //       context: context,
              //       child: SignFromOptionsBottomSheet(
              //         onPKI: () => {
              //           openCustomBottomSheet(
              //             context: context,
              //             child: const SelectAuthenticationModeBottomsheet(),
              //           )
              //         },
              //         onTOTP: () => {},
              //         onSMS: () => {},
              //       ),
              //     );
              //   },
              //   child: const Text('Select Authentication Mode'),
              // ),
            ],
          ),
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     showModalBottomSheet(
      //       context: context,
      //       isScrollControlled: true,
      //       shape: const RoundedRectangleBorder(
      //         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      //       ),
      //       builder: (context) => const ProfileDrawerSheet(), // ✅ Updated
      //     );
      //   },
      //   backgroundColor: Colors.blue,
      //   child: const Icon(Icons.menu),
      // ),
    );
  }
}
