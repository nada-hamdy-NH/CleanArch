import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavigationBarWidget extends StatefulWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  State<BottomNavigationBarWidget> createState() => _BottomNavigationBarWidgetState();
}
int selectedIndex = 0; 

class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 98.h,
      color: Color(0xFFF9F8FD),
      child: Row(
       mainAxisAlignment:MainAxisAlignment.spaceAround ,
        children: [
           buildNavItem(0, "assets/svgs/home.svg"),
          buildNavItem(1, "assets/svgs/search.svg"),
          buildNavItem(2, "assets/svgs/liprary.svg"),
          buildNavItem(3, "assets/svgs/news.svg"),
        
      ],),
      );
  }
  Widget buildNavItem(int index, String assetPath) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child:isSelected? Container(
        width: 99.w,
        height: 34.h,
       
        decoration: BoxDecoration(
          color:  const Color(0xFF5436F8) ,
          borderRadius: BorderRadius.circular(20.r), // 👈 زوايا دائرية
        ),
        child: Center(
          child: SvgPicture.asset(
            assetPath,
            
            color:  Colors.white, 
          ),
        ),
      ):Center(
        child: SvgPicture.asset(
              assetPath,
              color: Color(0xFFAEADB5),
              fit:BoxFit.cover ,
            
        ),
      )
      
    );
  }
}
