import 'package:clean_arch/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpgradPlanWidget extends StatelessWidget {
  const UpgradPlanWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(top: 60.0.h,bottom: 24.0.h  , left: 20.0.w,right: 24.0.w),
      child: Row(
      
        children: [
         SizedBox(width: 75.w,),
          Text("Upgrade Plan",style: AppStyles.font22Bold.copyWith(color: Color(0xFF18153F))),
          SizedBox(width: 66.w,),
          CircleAvatar(radius: 13.5.r,backgroundColor: Color(0xFFffffff),
          child: Icon(Icons.close,color: Color(0xFF18153F),
          )
          )
             ],)
    );
  }
}