import 'package:clean_arch/core/theme/app_style.dart';
import 'package:clean_arch/feature/home/data/dataSource/local_anemies.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/home_widgets/anemy_container_list_view_widget.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/home_widgets/anemy_list_view_widget.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/home_widgets/bottom_nav_bar_widget.dart';
import 'package:clean_arch/feature/home/presentation/ui/widgets/home_widgets/character_list_view_widget.dart';
import 'package:flutter/material.dart' hide Characters;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
     List<String>anemyName = ["All","Popular", "Upcoming", "Top Rated", "Trending", "Latest"];
  
  
   List<List<String>> currentList = animeCategories[selectedIndex];

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFDDE2FF),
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
            alignment: Alignment.topRight, // فوق شمال مباشرة
            child: SvgPicture.asset("assets/svgs/top_right_star.svg"),
          ),
          Padding(
            padding:  EdgeInsets.only(left: 5.0.w, top:20.h , bottom:20.h ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50.h,),
               Text("Where Anime Comes Alive" , style: AppStyles.font24Bold.copyWith(color: Color(0xFF18153F))),
                SizedBox(height: 20.h,),
                AnemyContainerListViewWidget( anemyName: anemyName,
                onSelected: (index) => setState(() => selectedIndex = index),
                selectedIndex:selectedIndex , ),
                SizedBox(height: 18.h,),

                AnemyListviewWidget(currentList: currentList),
                SizedBox(height: 12.h,),
                Text("Top Characters" , style: AppStyles.font24Bold.copyWith(color: Color(0xFF000000)),),
                SizedBox(height: 20.h,),
                CharacterListViewWidget()

              
            ],),
          )
          
          
          ],),
        ),
      ),
      bottomNavigationBar:
          const BottomNavigationBarWidget(),
    );
  }

}

