import 'package:clean_arch/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

Widget anemyupDetails({required String svgUrl, required String data}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(svgUrl, width: 16.w, height: 16.h),
        SizedBox(width: 6.w),
        Text(
          data,
          style: AppStyles.font13Medium.copyWith(
            color: const Color.fromARGB(255, 161, 156, 156),
          ),
        ),
      ],
    ),
  );
}