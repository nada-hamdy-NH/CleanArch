import 'package:clean_arch/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class anemyContainerDetail extends StatelessWidget {
 final  String title;
  const anemyContainerDetail({
    required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
    
      decoration: BoxDecoration(
         color:  const Color(0xFFD9D9D9).withOpacity(0.24) ,
         borderRadius: BorderRadius.circular(17.r),
         boxShadow:  [
           BoxShadow(
             color: const Color(0xFF000000).withOpacity(0.25),
             blurRadius: 4.r,
             offset: const Offset(0, 4),
           ),
         ]
          ),
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.0.w,vertical: 8.0.h),
        child: Text(title,style: AppStyles.font11Medium.copyWith(color: Colors.white),
              ),
      ),
      );
  }
}