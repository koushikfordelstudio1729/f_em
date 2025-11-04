// lib/pages/template_page/app/views/template_page.dart

import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_header_widget.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_folder_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';

class TemplatePage extends ConsumerStatefulWidget {
  final bool? isLinkenvelope;
  final int? linkworklfowId;

  const TemplatePage(
      {super.key, this.isLinkenvelope = false, this.linkworklfowId});

  @override
  ConsumerState<TemplatePage> createState() => _TemplatePageState();
}

class _TemplatePageState extends ConsumerState<TemplatePage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(templatePageProvider.notifier).fetchData(widget.isLinkenvelope!);
    });
  }

  @override
  Widget build(BuildContext context) {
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

    final templatePageState = ref.watch(templatePageProvider);
    // Filter the content based on search if there's a query
    List<TemplateEntity> templates = [];
    List<TemplateFolderEntity> folders = [];

    if (templatePageState.searchQuery.isEmpty ||
        !templatePageState.searchOpened) {
      templates = templatePageState.templates;
      folders = templatePageState.folders;
    } else {
      templates = templatePageState.filteredTemplates;
      folders = templatePageState.filteredTemplateFolders;
    }

    if (templatePageState.isInitializing) {
      return const Scaffold(
        body: BackdropLoader(),
      );
    }

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        ref.invalidate(templatePageProvider);
        ref.invalidate(signatureProvider);
        ref.invalidate(userSignatureProvider);
        // ref.invalidate();
      },
      child: Scaffold(
        backgroundColor: AppColors.brandPrimary100,
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                children: [
                  TemplateHeaderWidget(
                      title: AppLocalizations.of(context)?.templates ??
                          "Templates"),
                  Expanded(
                    child: TemplateBodyWidget(
                      folders: folders,
                      templates: templates,
                      isLinkenvelope: widget.isLinkenvelope,
                      linkworklfowId: widget.linkworklfowId,
                    ),
                  ),
                ],
              ),
              if (templatePageState.isLoading) const BackdropLoader(),
            ],
          ),
        ),
      ),
    );
  }
}
