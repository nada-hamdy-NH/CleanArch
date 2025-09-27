import 'package:clean_arch/feature/home/presentation/ui/widgets/details_widgets/shared_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WatchAndPreviewBtn extends StatelessWidget {
  const WatchAndPreviewBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(color:Color(0xff8D8998) ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: SharedBtn(
                text: 'Watch Now',
                icon: Icons.play_arrow,
                onPressed: () {},
                backgroundColor: Color(0xff8D8998).withValues(alpha: .70),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: SharedBtn(
                text: 'Preview',
                icon: Icons.remove_red_eye,
                onPressed: () {},
                backgroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}