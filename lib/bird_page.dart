import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'detail_page.dart';

class BirdPage extends StatefulWidget {
  const BirdPage({super.key});

  @override
  State<BirdPage> createState() => _BirdPageState();
}

class _BirdPageState extends State<BirdPage> {
  List<String>mBird=[
    "assets/images/bird_1.avif",
    // "assets/images/bird_2.jpg",
    "assets/images/bird_3.jpg",
    "assets/images/bird_4.jpg",
    "assets/images/bird_5.jpg",
    "assets/images/bird_6.jpg",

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
        Text("Birds",style: TextStyle(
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
              itemCount: mBird.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,),
              itemBuilder:(_,index){
                return GestureDetector(
                  onTap: ()=>Get.to(()=>DetailPage(image: mBird[index],),transition: Transition.downToUp),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: AssetImage(mBird[index]),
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
