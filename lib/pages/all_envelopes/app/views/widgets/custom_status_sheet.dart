import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/custom_list_statuses_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../commons/constants/app_colors.dart';
import '../../../../../commons/constants/app_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class CustomStatusSheet extends ConsumerStatefulWidget {
  List<CustomEntity> cusomentities;
  Function(CustomEntity) onStatusSelected;
  
  CustomStatusSheet({
    Key? key,
    required this.cusomentities,
    required this.onStatusSelected,
    
  }) : super(key: key);

  @override
  _CustomStatusSheetState createState() => _CustomStatusSheetState();

}
class _CustomStatusSheetState extends ConsumerState<CustomStatusSheet>{
  CustomEntity? selectedStatus;

  @override
  void dispose(){
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:
            const EdgeInsetsDirectional.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),  

        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Bold(
              text: AppLocalizations.of(context)!.select_status ?? 'Select Status',
            ),
            const SizedBox(
              height: 16,
            ),
            GestureDetector(
              onTap: _showStatusList,
              child: Container(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.brandNeutral200),
                  borderRadius: BorderRadius.circular(8)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    B3Medium(text: selectedStatus != null ? selectedStatus!.description!: AppLocalizations.of(context)!.select_status ?? 'Select status'),
                    SvgPicture.asset(AppIcons.downArrowIcon),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16,),
             
            SolidButtonWidget(label: AppLocalizations.of(context)!.apply ?? 'Apply', onPressed: selectedStatus != null ? (){
              widget.onStatusSelected(selectedStatus!);
              // Navigator.pop(context);
            }: null,
            
            ),
        ],
      ),
    );
  }

  void _showStatusList() {
    showModalBottomSheet(context: context, builder: (context) => Container(
      padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
          B3Medium(text:
              AppLocalizations.of(context)!.choose_custom_status ?? 'Choose custom status',
            ),
            const SizedBox(height: 16),
            ...widget.cusomentities.map((status) => 
              InkWell(
                onTap: () {
                  setState(() => selectedStatus = status);
                  Navigator.pop(context);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      Icon(
                        Icons.note_alt_outlined,
                        color: Colors.blue[700],
                      ),
                      const SizedBox(width: 12),
                      B3Medium(text: status.description!),
                      
                    ],
                  ),
                ),
              ),
            ).toList(),
          ],
        ),
      ),
    );
  }
}
