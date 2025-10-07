import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'detail_page.dart';

class ReligiousPage extends StatefulWidget {
  const ReligiousPage({super.key});

  @override
  State<ReligiousPage> createState() => _ReligiousPageState();
}

class _ReligiousPageState extends State<ReligiousPage> {
  List<String>mReligious=[
    "assets/images/religious_1.jpg",
    "assets/images/religious_2.jpg",
    "assets/images/religious_3.jpg",
    "assets/images/religious_4.jpg",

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
              Text("Religious Places",style: TextStyle(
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
                    itemCount: mReligious.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,),
                    itemBuilder:(_,index){
                      return GestureDetector(
                        onTap: ()=>Get.to(()=>DetailPage(image: mReligious[index],),transition: Transition.downToUp),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(mReligious[index]),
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
