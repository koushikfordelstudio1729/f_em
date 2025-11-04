import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter_svg/svg.dart';

class RadioButtonCheckboxWidget extends StatelessWidget {
  final List<String> options;
  final String? selectedOption;
  final ValueChanged<String> onApply;

  const RadioButtonCheckboxWidget({
    Key? key,
    required this.options,
    this.selectedOption,
    required this.onApply,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String? currentSelection = selectedOption;

    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 5.0),
                child: H3Medium(
                  text: 'Select radio',
                  color: AppColors.brandNeutral900,
                ),
              ),
              const SizedBox(height: 10),
              Column(
                children: options.map((option) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      listTileTheme: const ListTileThemeData(
                        horizontalTitleGap: 0,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    child: ListTile(
                      leading: SvgPicture.asset(
                        currentSelection == option
                            ? AppIcons.radioButtonCheckedBlueIcon
                            : AppIcons.radioUncheckedIconNew,
                        // Adjust size as needed
                      ),
                      title: B3Medium(
                        text: option,
                        color: AppColors.brandNeutral900,
                      ),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      visualDensity:
                          const VisualDensity(horizontal: 3, vertical: -3),
                      onTap: () {
                        setState(() {
                          currentSelection = option;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: SolidButtonWidget(
                  label: 'Apply',
                  onPressed: currentSelection != null
                      ? () {
                          onApply(currentSelection!);
                          Navigator.pop(context);
                        }
                      : null,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
