import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:wallpaper/detail_page.dart';
import 'package:wallpaper/religious_page.dart';
import 'package:wallpaper/river_page.dart';
import 'package:wallpaper/tourist_page.dart';
import 'package:wallpaper/wallpaper_page.dart';

import 'abstrack_page.dart';
import 'animal_page.dart';
import 'bird_page.dart';
import 'nature_page.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  List<Map<String,dynamic>>mCategory=[
    {"imageUrl":"assets/images/abstract_1.jpg",
    "title":"Abstrack",
    },
    {"imageUrl": "assets/images/animal_2.png",
      "title":"Animal",
    },
    {"imageUrl":"assets/images/bird_4.jpg",
      "title":"Bird",
    },
    {"imageUrl":"assets/images/nature_1.jpg",
      "title":"Nature",
    },
    {"imageUrl": "assets/images/religious_3.jpg",
      "title":"Religious",
    },
    {"imageUrl":"assets/images/tourist_5.jpg",
      "title":"Tourist",
    },
    {"imageUrl": "assets/images/wallpaper_4.jpg",
      "title":"Wallpaper",
    },
    {"imageUrl":  "assets/images/river_2.jpg",
"title":"River",
},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 16),
        child: SingleChildScrollView(
          child: Column(
           crossAxisAlignment:  CrossAxisAlignment.start,
            children: [
              SizedBox(height: 25,),
              Text("Category Wise",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: "Bold",
              ),),
              SizedBox(height: 20,),
              SizedBox(
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: mCategory.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,),
                    itemBuilder:(_,index){
                    return GestureDetector(
                      onTap: (){
                        if(mCategory[index]["title"]=="Abstrack"){
                          Get.to(()=>AbstrackPage(),transition: Transition.downToUp);
                        }
                        if(mCategory[index]["title"]=="Animal"){
                          Get.to(()=>AnimalPage(),transition: Transition.downToUp);
                        }
                        if(mCategory[index]["title"]=="Wallpaper"){
                          Get.to(()=>WallpaperPage(),transition: Transition.downToUp);
                        }
                        if(mCategory[index]["title"]=="Tourist"){
                          Get.to(()=>TouristPage(),transition: Transition.downToUp);
                        }
                        if(mCategory[index]["title"]=="Nature"){
                          Get.to(()=>NaturePage(),transition: Transition.downToUp);
                        }
                        if(mCategory[index]["title"]=="Bird"){
                          Get.to(()=>BirdPage(),transition: Transition.downToUp);
                        }
                        if(mCategory[index]["title"]=="Religious"){
                          Get.to(()=>ReligiousPage(),transition: Transition.downToUp);
                        }
                        if(mCategory[index]["title"]=="River"){
                          Get.to(()=>RiverPage(),transition: Transition.downToUp);
                        }
                      },
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: AssetImage(mCategory[index]["imageUrl"]),
                                fit: BoxFit.cover,
                              ),
                            ),

                          ),
                          Positioned(
                            bottom: 0,
                            left: 40,
                            child: Container(
                              height: 40,
                              width: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(12),
                                  topLeft: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                                color: Colors.black.withOpacity(0.5),
                              ),
                              child:  Container(
                                child: Center(
                                  child: Text(mCategory[index]["title"],style: TextStyle(
                                      color: Colors.white,
                                      // backgroundColor: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Bold"
                                  ),),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                    }),
              ),
            ],
          ),
        ),
      )
    );
  }
}
