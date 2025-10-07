import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'category_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String>mWallpaper=[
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
  List<String>mNewWallpaper=[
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
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xffe5e5e5),
                        borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none
                      ),
                      hintText: "Find wallpapers",
                      suffixIcon: Icon(Icons.search),
                    ),
                  ),
                ),SizedBox(height: 20,),
                Text("Best of the month",style: TextStyle(
                  fontSize: 18,
                  fontFamily: "Bold",
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),),
                SizedBox(height: 10,),
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: ListView.builder(
                      // shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: mWallpaper.length,
                      itemBuilder:(_,index){
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: GestureDetector(
                        onTap: ()=>Get.to(()=>DetailPage(image:mWallpaper[index]),transition: Transition.rightToLeftWithFade),
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          // height: 200,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(mWallpaper[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 20,),
                Text("The color tone",style: TextStyle(
                  fontSize: 18,
                  fontFamily: "Bold",
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),),
                SizedBox(height: 10,),
                SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: ListView.builder(
                    shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: Colors.primaries.length,
                      itemBuilder:(context,index){
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 2),
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.primaries[index]
                      ),
                    );
                  }),
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Newest wallpapers",style: TextStyle(
                      fontSize: 18,
                      fontFamily: "Bold",
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),),
                    OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.black),
                        ),
                        onPressed: (){
                          Get.to(()=>CategoryPage(),transition: Transition.leftToRight);
                        }, child:Text("View all",style: TextStyle(
                      fontSize: 16,
                      fontFamily: "Bold",
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),))
                  ],
                ),SizedBox(
                  height: 10,
                ),
                SizedBox(
                  child: GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.5
                      ),
                      itemCount: mNewWallpaper.length,
                      itemBuilder:(_,index){
                    return GestureDetector(
                      onTap: ()=>Get.to(()=>DetailPage(image:mNewWallpaper[index]),transition: Transition.downToUp),
                      child: Container(
                        // height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            image: AssetImage(mNewWallpaper[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                      }),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
