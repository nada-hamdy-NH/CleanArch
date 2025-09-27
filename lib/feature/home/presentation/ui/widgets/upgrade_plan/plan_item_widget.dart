import 'package:clean_arch/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlanItemWidget extends StatelessWidget {
  final String title;        // Annually, Monthly...
  final String price;        // $5 USD
  final String per;          // /Month, /Year
  final String description;  // Include Family Sharing
  final String imagePath;    // أي صورة
  final bool isSelected;     // حالة التحديد
  final VoidCallback onTap;  // الضغط على الكونتينر

  const PlanItemWidget({
    super.key,
    required this.title,
    required this.price,
    required this.per,
    required this.description,
    required this.imagePath,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 342.w,
        height: 104.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: isSelected
              ? Border.all(color: const Color(0xFF5436F8), width: 2)
              : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                imagePath,
                width: 108.w,
                height: 108.h,
              ),
              SizedBox(width: 8.w),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppStyles.font16Bold.copyWith(
                      color: const Color(0xFF18153F),
                      height: 1.1,
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: price,
                          style: AppStyles.font14Bold.copyWith(
                            color: const Color(0xFF18153F),
                            height: 1.7,
                          ),
                        ),
                        TextSpan(
                          text: per,
                          style: AppStyles.font14Bold.copyWith(
                            color: const Color(0xFFA49AD8),
                            height: 1.7,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    description,
                    style: AppStyles.font12Bold.copyWith(
                      color: const Color(0xFFA49AD8),
                      height: 1.7,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  width: 22.w,
                  height: 22.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF5436F8)
                          : const Color(0xFF18153F),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
