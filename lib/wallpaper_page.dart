import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;

import 'detail_page.dart';

class WallpaperPage extends StatefulWidget {
  const WallpaperPage({super.key});

  @override
  State<WallpaperPage> createState() => _WallpaperPageState();
}

class _WallpaperPageState extends State<WallpaperPage> {
  List<String> mWallpaper=[
    "assets/images/wallpaper_11.jpg",
    "assets/images/wallpaper_12.jpg",
    "assets/images/wallpaper_13.jpg",
    "assets/images/wallpaper_14.jpg",
    "assets/images/wallpaper_1.jpg",
    "assets/images/wallpaper_2.jpg",
    "assets/images/wallpaper_4.jpg",
    "assets/images/wall.jpg",
    "assets/images/wallpaper_5.jpg",
    "assets/images/wallpaper_6.jpg",
    "assets/images/wallpaper_1.jpg",
    "assets/images/wallpaper_2.jpg",
    "assets/images/wallpaper_4.jpg",
    "assets/images/wall.jpg",
    "assets/images/wallpaper_5.jpg",
    "assets/images/wallpaper_7.jpg",
    "assets/images/wallpaper_6.jpg",
    "assets/images/wallpaper_8.jpeg",
    "assets/images/wallpaper_9.jpg",
    "assets/images/wallpaper_10.jpg",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40,),
              Text("Wallpaper",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: "Bold",
              ),),
              SizedBox(height: 15,),
              SizedBox(
                child: GridView.builder(
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: mWallpaper.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,),
                    itemBuilder:(_,index){
                      return GestureDetector(
                        onTap: (){
                          Get.to(()=>DetailPage(image: mWallpaper[index],),transition: Transition.downToUp);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(mWallpaper[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
