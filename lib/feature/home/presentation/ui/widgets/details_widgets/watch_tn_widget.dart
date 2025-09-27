import 'package:clean_arch/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WatchBtnWidget extends StatelessWidget {
  const WatchBtnWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
                bottom: 0,
                 left: 0,
                  right: 0,
                child: Container(
                 width:376.w ,
                  height: 95.h,
                  color: Color(0xFF16103C),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                     
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 163.w,
                          height: 44.h,
                          decoration: BoxDecoration(
                             color:  const Color(0xFF8D8998).withOpacity(0.40) ,
                             borderRadius: BorderRadius.circular(37.r), 
                              ),
                          child: Center(
                            child: 
                            Text("preview",style: AppStyles.font15semiBold.copyWith(color: Colors.white),
                          )
                          ),
                          ),
                          SizedBox(width: 20.w,),
                           Container(
                          width: 163.w,
                          height: 44.h,
                          decoration: BoxDecoration(
                             color:  const Color(0xFF6758FE) ,
                             borderRadius: BorderRadius.circular(37.r), 
                              ),
                          child: Center(
                            child: 
                            Text("Watch Now",style: AppStyles.font14Bold.copyWith(color: Colors.white),
                          )
                          ),
                          ),
                          
                      ],),
                  )
                  
                  ),
              );
  }
}

