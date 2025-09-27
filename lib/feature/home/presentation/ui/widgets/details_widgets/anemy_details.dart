import 'package:clean_arch/feature/home/presentation/ui/widgets/details_widgets/anemy_sub_detail.dart';
import 'package:flutter/material.dart';

Widget anemyDetailsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        anemyupDetails(
          svgUrl: 'assets/svgs/eye.svg',
          data: '2.3M views',
        ),
        anemyupDetails(
          svgUrl: 'assets/svgs/Hand.svg',
          data: '2K clap',
        ),
        anemyupDetails(
          svgUrl: 'assets/svgs/mask.svg',
          data: '4 Seasons',
        ),
      ],
    );
  }