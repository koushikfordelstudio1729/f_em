// lib/pages/template_page/app/views/template_page.dart

import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_header_widget.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_folder_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemplateFolderPage extends ConsumerWidget {
  final TemplateFolderEntity folder;

  const TemplateFolderPage({super.key, required this.folder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    final templatePageState = ref.watch(templatePageProvider);
    final query = templatePageState.searchQuery.toLowerCase();

    // Filter the content based on search if there's a query
    List<TemplateEntity> templates = [];
    List<TemplateFolderEntity> folders = [];

    for (var item in folder.children) {
      if (item.isFolder) {
        folders.add(item as TemplateFolderEntity);
      } else {
        templates.add(item as TemplateEntity);
      }
    }

    if (templatePageState.searchOpened && query.isNotEmpty) {
      // Filter templates
      templates = templates
          .where((template) => template.name.toLowerCase().contains(query))
          .toList();

      // Filter folders and their contents
      folders = folders.where((folder) {
        // Include folder if its name matches
        if (folder.name.toLowerCase().contains(query)) {
          return true;
        }

        // Check folder's children
        bool hasMatchingChildren = false;
        for (var child in folder.children) {
          if (child is TemplateEntity) {
            if (child.name.toLowerCase().contains(query)) {
              hasMatchingChildren = true;
              break;
            }
          } else if (child is TemplateFolderEntity) {
            if (child.name.toLowerCase().contains(query)) {
              hasMatchingChildren = true;
              break;
            }
          }
        }
        return hasMatchingChildren;
      }).toList();
    }

    // Debug prints
    print('Search Query: $query');
    print('Search Opened: ${templatePageState.searchOpened}');
    print('Filtered Templates Count: ${templates.length}');
    print('Filtered Folders Count: ${folders.length}');

    return Scaffold(
      backgroundColor: const Color(0xFFE0EFFF),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                TemplateHeaderWidget(
                  title: folder.name,
                ),
                Expanded(
                  child: TemplateBodyWidget(
                    templates: templates,
                    folders: folders,
                  ),
                ),
              ],
            ),
            if (templatePageState.isLoading) const BackdropLoader(),
          ],
        ),
      ),
    );
  }
}
