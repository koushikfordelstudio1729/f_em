import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/provider/subscription_plan_and_price_provider.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/subscription_plan_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SubscriptionPlanAndPriceDataWidget extends ConsumerWidget {
  const SubscriptionPlanAndPriceDataWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriptionPlanAndPriceProvider);
    final viewModel = ref.read(subscriptionPlanAndPriceProvider.notifier);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      color: Colors.white,
      child: Column(
        children: state.subsciptionPlanAndPriceDetails!.entries.map((item) {
          return Column(
            children: [
              GestureDetector(
                onTap: () {
                  viewModel.updateExpansion(item.value.name ?? '', item.value.price ?? '');
                  viewModel.updatePlanSelectionStatus(
                      price: item.value.price?.replaceAll('.0', '') ?? '',
                      planName: item.value.name ?? '');
                },
                child: _buildCard(ref, item),
              ),
              const SizedBox(height: 13.0), // Add spacing between cards
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCard(
      WidgetRef ref, MapEntry<String, SubscriptionPlanAndPriceEntity> item) {
    final viewModel = ref.read(subscriptionPlanAndPriceProvider.notifier);
    String? amount = item.value.price?.replaceAll('.0', '');
    String? discount = item.value.planDiscount;
    String? vasPrice = item.value.vasPrice;
    List<String>? planDetails = item.value.planDetails;
    return Card(
        color: viewModel.getColor(item.value.name ?? ''),
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(10), // Optional: For rounded corners
          side: BorderSide(
            color: viewModel.getPlanSelectionStatus(item.value.name ?? '')
                ? viewModel.getBorderColor(item.value.name ?? '')
                : viewModel.getColor(item.value.name ?? ''), // Border color
            width: 2, // Border width
          ),
        ),
        
            child: Container(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 106,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    H4Regular(
                      text: item.value.name ?? '',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text.rich(
                      TextSpan(
                          text: int.parse(amount!) > 100 ? '₹$amount' : '\$$amount',
                          style: TextStyles.h1Bold().copyWith(
                              color: viewModel
                                  .getBorderColor(item.value.name ?? '')),
                          children: [
                            TextSpan(
                              text: '/month',
                              style: TextStyles.b3Regular()
                                  .copyWith(color: AppColors.brandNeutral500),
                            )
                          ]),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    B4Medium(
                      text: '• $discount% discount when billed annually',
                      color: AppColors.brandNeutral800,
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    B4Medium(
                      text: '• ₹$vasPrice per eSign',
                      color: AppColors.brandNeutral800,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              
              ExpansionTile(
                  collapsedBackgroundColor: AppColors.brandSecondary50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                   //tilePadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                   tilePadding: EdgeInsets.zero, // Remove default padding
                  childrenPadding: EdgeInsets.zero, // Reduced vertical padding
                  backgroundColor: AppColors.brandSecondary50,
                  collapsedShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  trailing: Padding(
                    padding: const EdgeInsets.only(
                        right: 16.0), // Adjust padding here
                    child:  SvgPicture.asset(AppIcons.downArrowIcon),
                  ),
                  title: Container(
                    padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: B3Medium(
                      text: "Features ",
                    ),
                  ),
                  onExpansionChanged: (value) {
                  
                    viewModel.updateExpansion(item.value.name ?? '', item.value.price ?? '');
                    viewModel.updatePlanSelectionStatus(
                        price: amount ?? '', planName: item.value.name ?? '');
                  },
                  children: viewModel.getExpansionStatus(item.value.name ?? '')
                      ? planDetails!.map(
                          (detail) {
                            return _buildFeatureList(detail);
                          },
                        ).toList()
                      : []),
            ],
          ),
        ));
  }

  Widget _buildFeatureList(String value) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 12, 12, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            AppIcons.checkCircleIcon,
            width: 16,
            height: 16,
            color: AppColors.stateGreen700,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(child: 
          B4Regular(
            text: value,
            color: AppColors.brandNeutral900,
             overflow: TextOverflow.visible,
             softWrap: true,
          ))
        ],
      ),
    );
  }
}
