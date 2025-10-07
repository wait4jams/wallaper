import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'detail_page.dart';

class TouristPage extends StatefulWidget {
  const TouristPage({super.key});

  @override
  State<TouristPage> createState() => _TouristPageState();
}

class _TouristPageState extends State<TouristPage> {
  List<String>mTourist=[
    "assets/images/tourist_1.jpg",
    "assets/images/tourist_2.jpeg",
    "assets/images/tourist_3.jpg",
    "assets/images/tourist_4.jpg",
    "assets/images/tourist_5.jpg",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40,),
              Text("Tourist Place",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: "Bold",
              ),),
              SizedBox(height: 20,),
              SizedBox(
                child: GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: mTourist.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,),
                    itemBuilder:(_,index){
                      return GestureDetector(
                        onTap: ()=>Get.to(()=>DetailPage(image: mTourist[index],),transition: Transition.downToUp),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(mTourist[index]),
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
      ) ,
    );
  }
}
