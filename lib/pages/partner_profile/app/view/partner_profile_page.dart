import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/custom_drawer/custom_drawer.dart';
import 'package:em_signer_flutter/commons/components/custom_navbar/custom_navbar.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:em_signer_flutter/pages/partner_profile/app/providers/partner_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/partner_info_widget.dart';

class PartnerProfilePage extends ConsumerStatefulWidget {
  const PartnerProfilePage({super.key});

  @override
  ConsumerState<PartnerProfilePage> createState() => _PartnerProfilePageState();
}

class _PartnerProfilePageState extends ConsumerState<PartnerProfilePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(partnerProfileProvider.notifier).fetchPartnerProfileData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(partnerProfileProvider);
    if (state.isLoading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: BackdropLoader()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      drawer: const CustomDrawer(selectedSection: DrawerSection.myAccount),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeaderWidget(),
              _buildPageTitle(),
              const PartnerInfoWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageTitle() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(
        top: 18,
        bottom: 0,
        left: 16,
      ),
      child: H3Bold(
        text: 'Partner information',
        color: AppColors.brandNeutral900,
      ),
    );
  }
}
