import 'package:clean_arch/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnemyListviewWidget extends StatelessWidget {
  const AnemyListviewWidget({
    super.key,
    required this.currentList,
  });

  final List<List<String>> currentList;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 296.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount:currentList.length ,
         separatorBuilder: (context,index) => SizedBox(width: 14.h,),
        itemBuilder: (context,index) {
        var item = currentList[index];
                     return Column(children: [
        Container(
          width: 184.w,
          height: 245.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            image:  DecorationImage(
              image:AssetImage( item[0]),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(height: 6.h,),
        Text(item[1], style: AppStyles.font14Bold.copyWith(color: Color(0xFF18153F))),
       
        Text(item[2], style: AppStyles.font12Medium.copyWith(color: Color(0xFFA9A9A9))),
      
        SizedBox(height: 6.h,),
    
        
      
      ],);
      }),
    );
  }
}

