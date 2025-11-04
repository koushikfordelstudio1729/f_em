import 'package:em_signer_flutter/pages/welcome_page/domain/entities/carousel_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WelcomePageCarouselCard extends StatelessWidget {
  final CarouselEntity carousel;

  const WelcomePageCarouselCard({super.key, required this.carousel});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SvgPicture.asset(
              carousel.carouselImageUrl,
              width: 230.0,
            ),
          ),
          const SizedBox(
            height: 44.0,
          ),
          SizedBox(
            width: 330,
            child: Text.rich(
              carousel.textSpan,
              softWrap: true, // Enable text wrapping
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}
