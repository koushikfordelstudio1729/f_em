// lib/pages/template_page/app/views/widgets/template_body_widget.dart

import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/empty_template_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/template_folders_list_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/templates_list_widget.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_folder_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemplateBodyWidget extends ConsumerWidget {
  final List<TemplateFolderEntity> folders;
  final List<TemplateEntity> templates;
  final bool? isLinkenvelope;
  final int? linkworklfowId;

  const TemplateBodyWidget({
    super.key,
    this.folders = const [],
    this.templates = const [],
    this.isLinkenvelope,
    this.linkworklfowId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(templatePageProvider);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: folders.isNotEmpty || templates.isNotEmpty
          ? SingleChildScrollView(
              child: Column(
                children: [
                  if (folders.isNotEmpty)
                    TemplateFoldersListWidget(
                      folders: folders,
                      showHeader: templates.isNotEmpty,
                      linkworklfowId: linkworklfowId,
                    ),
                  if (templates.isNotEmpty)
                    TemplatesListWidget(
                      templates: templates,
                      showHeader: folders.isNotEmpty,
                      linkworklfowId: linkworklfowId,
                    ),
                ],
              ),
            )
          : const EmptyTemplateWidget(),
    );
  }
}
