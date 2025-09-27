import 'package:clean_arch/feature/home/presentation/ui/widgets/home_widgets/anemy_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnemyContainerListViewWidget extends StatefulWidget {
 final  List<String> anemyName;
   int selectedIndex  ; 
   final Function(int) onSelected;
   AnemyContainerListViewWidget({super.key, required this.anemyName, required this.selectedIndex, required this.onSelected});

  @override
  State<AnemyContainerListViewWidget> createState() => _AnemyContainerListViewWidgetState();
}
 
class _AnemyContainerListViewWidgetState extends State<AnemyContainerListViewWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox (
          height: 28.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: widget.anemyName.length,
            separatorBuilder: (context, index) => SizedBox(width: 8),
            itemBuilder: (context, index) {
              return AnemyContainer(
                title:widget.anemyName[index],
                index: index,
                isSelected: widget.selectedIndex == index,
                onTap: (i) {
                  
                  widget.onSelected(i);
                
                 
                },
              );
            },
          ),
        );



  }
}