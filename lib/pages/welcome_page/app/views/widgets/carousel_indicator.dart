import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/entities/carousel_entity.dart';
import 'package:flutter/material.dart';

class CarouselIndicator extends StatelessWidget {
  final int currentIndex;
  final List<CarouselEntity> carousels;

  const CarouselIndicator({
    super.key,
    required this.carousels,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      padding: const EdgeInsetsDirectional.all(4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: List.generate(carousels.length, (index) {
          return Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 800),
                curve: Curves.fastOutSlowIn,
                width: currentIndex == index ? 32.0 : 8.0,
                height: 6.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.0),
                  color: AppColors.brandSecondary200,
                ),
                child: currentIndex == index
                    ? Align(
                        alignment: Alignment.centerLeft,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 800),
                          curve: Curves.fastOutSlowIn,
                          width: 12.0,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(2.0),
                              bottomLeft: Radius.circular(2.0),
                            ),
                            color: AppColors.brandSecondary500,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              if (index != carousels.length - 1) const SizedBox(width: 4.0),
            ],
          );
        }),
      ),
    );
  }
}
