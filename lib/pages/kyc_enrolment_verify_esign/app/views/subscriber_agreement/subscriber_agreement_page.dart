import 'package:em_signer_flutter/commons/components/custom_navbar/custom_navbar.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'subscriber_agreement_provider.dart';
import 'widgets/subscriber_agreement_header.dart';
import 'widgets/subscriber_agreement_content.dart';
import 'widgets/subscriber_agreement_footer.dart';

class SubscriberAgreementPage extends ConsumerStatefulWidget {
  const SubscriberAgreementPage({super.key});

  @override
  ConsumerState<SubscriberAgreementPage> createState() =>
      _SubscriberAgreementPageState();
}

class _SubscriberAgreementPageState
    extends ConsumerState<SubscriberAgreementPage> {
  final ValueNotifier<bool> scrollEnabled = ValueNotifier(true);
  bool showFullText = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(subscriberAgreementViewmodelProvider);
    final subscriberNotifier =
        ref.read(subscriberAgreementViewmodelProvider.notifier);

    Future.microtask(() {
      if (state.agreements == null && !state.isLoading) {
        subscriberNotifier.fetchAgreements();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomNavbar(
                logoAssetPath: AppImages.emudhraLogo,
                bellSvgAssetPath: AppIcons.notificationIcon,
                searchSvgAssetPath: AppIcons.searchIcon,
                avatarLabel: 'AB',
                onMenuTap: () {},
                onNotificationTap: () {},
                onSearchTap: () {},
                onAvatarTap: () {},
              ),
              SubscriberAgreementHeader(
                onBackPressed: subscriberNotifier.handleBack,
              ),
              Expanded(
                child: SubscriberAgreementContent(
                  scrollEnabled: scrollEnabled,
                ),
              ),
              const SubscriberAgreementFooter(
              ),
            ],
          ),
        ),
      ),
    );
  }
}
