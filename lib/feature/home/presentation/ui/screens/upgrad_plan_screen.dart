import 'package:clean_arch/core/theme/app_style.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/upgrade_plan/plan_item_widget.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/upgrade_plan/upgrade_plan_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class UpgradPlanScreen extends StatelessWidget {
  const UpgradPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFD3D6FF),
              Color(0xFFFFFFFF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Stack(children: [
             Align(
            alignment: Alignment.topLeft, // فوق شمال مباشرة
            child: SvgPicture.asset("assets/svgs/top_star.svg"),
          ),
           Align(
            alignment: Alignment.centerRight, // فوق شمال مباشرة
            child: SvgPicture.asset("assets/svgs/center_right_star.svg"),
          ),
         Column(children: [
           UpgradPlanWidget(),
           Image.asset("assets/images/rocket_boy.png",width: 207.w,height:207.h ,),
           SizedBox(height: 24.h,),
           Text("Seamless Anime \nExperience, Ad-Free.",style: AppStyles.font24Bold.copyWith(color: Color(0xFF18153F ), height: 1.1, ),textAlign: TextAlign.center,),
           SizedBox(height: 5.h),
           Text("Enjoy unlimited anime streaming without \ninterruptions.",style: AppStyles.font14Medium.copyWith(color: Color(0xFFAEADB5 ), height: 1.1, ),textAlign: TextAlign.center,),
           SizedBox(height: 24.h,),
          
              PlanItemWidget(
      title: "Annually",
      price: "\$50 USD ",
      per: "/Year",
      description: "Include Family Sharing",
      imagePath: "assets/images/folders.png",
      isSelected: true,
      onTap: () {
        print("Annually selected");
      },
    ),
    SizedBox(height: 16.h),
    PlanItemWidget(
      title: "Monthly",
      price: "\$5 USD ",
      per: "/Month",
      description: "Include Family Sharing",
      imagePath: "assets/images/folders.png",
      isSelected: false,
      onTap: () {
        print("Monthly selected");
      },
    ),
             SizedBox(height: 34.h,),
             Container(
             width: 343.w,
             height: 46.h,
             decoration: BoxDecoration(
               color: Color(0xFF5436F8),
               borderRadius: BorderRadius.circular(20.r),
             ),
             child: Center(child: Text("Continue",style: AppStyles.font16Bold.copyWith(color: Color(0xFFFFFFFF ),),))
             )


           ])

          ]))));
  }
}

