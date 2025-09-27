import 'package:clean_arch/core/theme/app_style.dart';
import 'package:clean_arch/feature/home/data/dataSource/local_anemies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CharacterListViewWidget extends StatelessWidget {
  const CharacterListViewWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 143.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount:characters.length ,
         separatorBuilder: (context,index) => SizedBox(width: 14.h,),
        itemBuilder: (context,index) {
        var item = characters[index];
                     return Column(children: [
                      ClipOval(
        
          child: Image.asset( item[0],width: 92.w, height: 92.h, fit: BoxFit.cover,),
          ),
          SizedBox(height: 6.h,),
        Text(item[1], style: AppStyles.font14Bold.copyWith(color: Color(0xFF18153F))),
    
        Text(item[2], style: AppStyles.font14SimeBold.copyWith(color: Color(0xFFACACAC)))
          
        
        
      ]);
        },));
  }
}

