import 'package:carousel_slider/carousel_slider.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SpecialOffer extends StatelessWidget {
  const SpecialOffer({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [Assets.images.specialOffers];
    return CarouselSlider(
      options: CarouselOptions(
        height: 181.h,
        viewportFraction: 1,
        autoPlay: true,
      ),
      items: items
          .map(
            (e) => e.image(
              fit: BoxFit.cover,
            ),
          )
          .toList(),
    );
  }
}
