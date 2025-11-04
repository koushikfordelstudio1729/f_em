import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/search/app/providers/search_page_provider.dart';
import 'package:em_signer_flutter/pages/search/app/views/widgets/no_matching_result_screen.dart';
import 'package:em_signer_flutter/pages/search/app/views/widgets/results_screen.dart';
import 'package:em_signer_flutter/pages/search/app/views/widgets/search_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';

class SearchPage extends ConsumerWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch connectivity state
    final isConnected = ref.watch(connectivityNotifierProvider);

    // Respond to connectivity changes
    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
          context,
          onRetry: () {
            print('Retrying connection...');
          },
        );
      });
    }

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    final searchPageState = ref.watch(searchPageProvider);
    final hasResult = searchPageState.filteredEnvelopes.isNotEmpty;

    final child = searchPageState.searchQuery.isNotEmpty
        ? hasResult
            ? const ResultsScreen()
            : const NoMatchingResultScreen()
        : null;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          ref.read(searchPageProvider.notifier).reset();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.brandPrimary100,
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                children: [
                  const SearchHeader(),
                  Expanded(
                    child: Container(
                      width: double.maxFinite,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                      ),
                      child: child,
                    ),
                  ),
                ],
              ),
              if (searchPageState.isLoading) const BackdropLoader(),
            ],
          ),
        ),
      ),
    );
  }
}
