import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/widgets/sign_pending_requests_header.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/widgets/sign_pending_requests_navbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'widgets/sign_pending_request_card.dart';
import 'widgets/sign_pending_requests_filtters.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/sign_pending_requests_provider.dart';

class SignPendingRequestsPage extends ConsumerWidget {
  const SignPendingRequestsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(signPendingRequestsProvider);
    final viewmodel = ref.read(signPendingRequestsProvider.notifier);

    return Scaffold(
      appBar: SignPendingRequestsNavbar(
        onBack: () => context.pushNamed('HomePage'),
      ),
      body: Column(
        children: [
          SignPendingRequestsHeader(
              selectedIndex: 0, onTabChanged: (int index) {}),
          const SizedBox(height: 27),
            const SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SignPendingRequestsFilters(),
            ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: B3Bold(
                text: 'This month',
                color: AppColors.brandNeutral600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          if (state.isLoading)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else
            Expanded(
              child: ListView.builder(
                itemCount: state.requests.length,
                itemBuilder: (context, index) {
                  return SignPendingRequestCard(
                   request: state.requests[index],
                   onTap: () {
                     viewmodel.onTapSignPendingRequest(state.requests[index]);
                   },
                   onEdit: () {
                     viewmodel.onEditSignPendingRequest(state.requests[index]);
                   },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
