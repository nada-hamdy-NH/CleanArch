import 'dart:ui';

import 'package:clean_arch/core/theme/app_style.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/details_widgets/anemy_Container_detail.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/details_widgets/anemy_details.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/details_widgets/watch_tn_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:
      Stack(children: [
          Container(
            width: double.infinity,
            height: 519.h,
           
           child: Transform.scale(
    scale: 1.1, // 👈 1.0 الحجم الطبيعي، زودي الرقم للزووم
    child: Image.asset(
      "assets/images/background.jpg",
      fit: BoxFit.cover,
        alignment: Alignment(0, 0.65),
    ),),
          ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
           width:double.infinity, 
           height: 297.h,
            color: Color(0xFF2C1E51),
            child: SingleChildScrollView(
              child: Column(children: [
                Padding(
                  padding:  EdgeInsets.only(top: 80.0.h,left: 50.0.w,right:50.0.w,bottom: 20.0.h ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
            
                    anemyContainerDetail(title:  "Dark Fantasy"),
                      anemyContainerDetail(title:  "Action"),
                        anemyContainerDetail(title:  "Adventure"),
                  ],),
                ),
                SizedBox(height: 3.h,),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(children: [
                     Container(
                  width: double.infinity,
                  height: 1.h,
                  color: const Color(0xFF747272).withOpacity(0.48),
                ) , 
               
                anemyDetailsRow(),
             
                 Container(
                  width: double.infinity,
                  height: 1.h,
                  color: const Color(0xFF747272).withOpacity(0.48),
                ) , 
                 SizedBox(height: 20.h,),
                 Align
              (
                alignment: Alignment.centerLeft,
                child: Text("Demon Slayer: Kimetsu no Yaiba follows Tanjiro, a kind-hearted boy who becomes a demon slayer after his family is slaughtered and his sister is turned into a demon. Experience breathtaking battles, stunning animation, and an emotional journey of courage and hope.",
                style: AppStyles.font14Medium.copyWith(color: Color(0xFFCBC4C4))))
                  ]),
                ),
                SizedBox(height: 70.h,)
               
              
              ]),
            ) ,
          ),
        ),

        Positioned(
          left: 0,
          right: 0,
         top: height * 0.53,
          child: SvgPicture.asset("assets/svgs/ball.svg" , )
        ),
         Positioned(
         left: 105.w,
          
        
         top: height * 0.55,
          child:Text("DEMON\nSLAYER",style: AppStyles.font48regular.copyWith(color: Colors.black , letterSpacing: 0 ,)
                  )),

        WatchBtnWidget()
                  

      ],)
    );
  }
}

