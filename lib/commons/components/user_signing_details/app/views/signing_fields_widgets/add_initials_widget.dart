import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddInitialsWidget extends ConsumerWidget {
  const AddInitialsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              const InitialsHeader(),
              const SizedBox(height: 10),
              Expanded(
                child: InitialsWidget(
                  onInitialsCreated: (initials) {
                    print(initials);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class InitialsHeader extends StatelessWidget {
  const InitialsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          H3Medium(text: 'Add Initials'),
        ],
      ),
    );
  }
}
