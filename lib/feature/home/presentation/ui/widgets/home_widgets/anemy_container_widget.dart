import 'package:clean_arch/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnemyContainer extends StatefulWidget {
  final String title;
  final int index;
  final Function(int) onTap;
  final bool isSelected;
  const AnemyContainer({required this.title,required this.index,
    super.key, required this.onTap, required this.isSelected,
  });

  @override
  State<AnemyContainer> createState() => _AnemyContainerState();
}


class _AnemyContainerState extends State<AnemyContainer> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
    onTap: () => widget.onTap(widget.index),
      child: Container(
                      decoration: BoxDecoration(
      color:widget.isSelected ?   Color(0xFF5436F8) : Colors.white,
      borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: Padding(
      padding:  EdgeInsets.symmetric(horizontal: 12.0.w,vertical: 2.0.h),
      child: Text(widget.title ,style: widget.isSelected ?  AppStyles.font14Bold.copyWith(color: Colors.white): AppStyles.font14Bold.copyWith(color: Color(0xFF5436F8))),
                      ),
                     ),
    );
  }
}
