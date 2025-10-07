import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'detail_page.dart';

class AnimalPage extends StatefulWidget {
  const AnimalPage({super.key});

  @override
  State<AnimalPage> createState() => _AnimalPageState();
}

class _AnimalPageState extends State<AnimalPage> {
  List<String>mAnimal=[
    "assets/images/animal_1.jpg",
    "assets/images/animal_2.png",
    "assets/images/animal_3.jpg",
    "assets/images/animal_4.avif",
    // "assets/images/abstrat_5.jpg",
    // "assets/images/abstract_6.jpg",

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
              Text("Animals",style: TextStyle(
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
                    itemCount: mAnimal.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,),
                    itemBuilder:(_,index){
                      return GestureDetector(
                        onTap: ()=>Get.to(()=>DetailPage(image: mAnimal[index],),transition: Transition.downToUp),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(mAnimal[index]),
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
