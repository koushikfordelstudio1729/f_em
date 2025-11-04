import 'package:em_signer_flutter/pages/home_page/app/views/widgets/empty_widgets/instruction_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/profile_page_header_widget.dart';
import 'package:flutter/widgets.dart';

class ProfileHelpCenterWidget extends StatelessWidget {
  const ProfileHelpCenterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(children: [
      Padding(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: ProfilePageHeaderWidget(heading: 'Help Centre'),
      ),
      InstructionWidget(),
    ]);
  }
}
