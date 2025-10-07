import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'detail_page.dart';

class AbstrackPage extends StatefulWidget {
  const AbstrackPage({super.key});

  @override
  State<AbstrackPage> createState() => _AbstrackPageState();
}

class _AbstrackPageState extends State<AbstrackPage> {
  List<String>mAbstrack=[
    "assets/images/abstract_1.jpg",
    "assets/images/abstract_2.jpg",
    "assets/images/abstract_3.jpg",
    "assets/images/abstract_4.jpg",
    "assets/images/abstrat_5.jpg",
    "assets/images/abstract_6.jpg",

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40,),
              Text("Abstrack",style: TextStyle(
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
                    itemCount: mAbstrack.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,),
                    itemBuilder:(_,index){
                  return GestureDetector(
                    onTap: ()=>Get.to(()=>DetailPage(image: mAbstrack[index],),transition: Transition.downToUp),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: AssetImage(mAbstrack[index]),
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
