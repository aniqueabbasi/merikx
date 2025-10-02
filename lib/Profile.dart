import 'package:flutter/material.dart';

import 'package:my_app/widget/Images.dart';
import 'package:my_app/widget/Ratingbar.dart';
import 'package:unicons/unicons.dart';






class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
   
  @override
  Widget build(BuildContext context) {
    return 
  
        SafeArea(
          
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,

                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 70),
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(1),
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: const Offset(0, 0),
                          ),
                        ],
                        color: Colors.white,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(28),
                          bottom: Radius.circular(28),
                        ),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 60),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "  Hammad",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.star, color: Colors.amber, size: 24),
                              SizedBox(width: 4),
                              Text(
                                '4.5',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: '60',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: 'k ',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),

                                TextSpan(
                                  text: ' Followers ',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Text(
                            "All Across",
                            style: TextStyle(fontSize: 18),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 5,
                                ),
                                height: 2,
                                width: 80,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      blurRadius: 80,
                                      spreadRadius: -2,
                                      offset: const Offset(0, 0),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 5,
                                ),
                                height: 2,
                                width: 80,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(1),
                                      blurRadius: 80,
                                      spreadRadius: 0,
                                      offset: const Offset(-9, 2),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.all(10.0),
                            child: Text(
                              'Influencer marketing leverages individuals with a significant online following to promote services.',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
                      top: 44,
                      right: -19,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black,
                              blurRadius: 4,
                              offset: Offset(1, 2),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(12),
                        child: const Icon(
                          UniconsLine.edit_alt,
                          size: 20,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    SizedBox(
                      width: 120,
                      height: 120,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 97, 96, 96),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 1,
                                  blurRadius: 15,
                                  offset: const Offset(1, 8),
                                ),
                              ],
                            ),
                            child: const CircleAvatar(
                              radius: 75,
                              backgroundImage: AssetImage(
                                'assets/Images/avatar.jpg',
                              ),
                            ),
                          ),

                          const Positioned(
                            bottom: 5,
                            right: 0,
                            child: CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.white,

                              child: Text(
                                "60%",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 50),

                Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 6,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),

                  child: Center(
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        children: [
                          TextSpan(
                            text: 'Projects Done ',
                            style: TextStyle(fontWeight: FontWeight.w400),
                          ),
                          TextSpan(
                            text: ' 22',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: '   |   ',
                            style: TextStyle(color: Colors.grey),
                          ),
                          TextSpan(
                            text: 'Total Reviews ',
                            style: TextStyle(fontWeight: FontWeight.w400),
                          ),
                          TextSpan(
                            text: ' 60',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomImages(
                      ImagePath: "assets/Images/fb.jpg",
                      text: "10k",
                    ),
                    CustomImages(ImagePath: "assets/Images/t1.jpg", text: "8k"),
                    CustomImages(
                      ImagePath: "assets/Images/images.jpg",
                      text: "15k",
                    ),
                  ],
                ),

                const SizedBox(height: 50),

                const Text(
                  'Ratings & Reviews (12) ',
                  style: TextStyle(fontSize: 25),
                ),
                SizedBox(height: 20),
                const Text('Summary ', style: TextStyle(fontSize: 25)),
                //////////////////////////////////////////////////////////////////
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(9.0),
                      child: Column(
                        children: [
                          Ratingbar(value: 5, percentage: 0.9),
                          Ratingbar(value: 4, percentage: 0.8),
                          Ratingbar(value: 3, percentage: 0.7),
                          Ratingbar(value: 2, percentage: 0.5),
                          Ratingbar(value: 1, percentage: 0.3),
                        ],
                      ),
                    ),

                    SizedBox(width: 50),
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("  4.5", style: TextStyle(fontSize: 40)),
                            SizedBox(width: 10),
                            Icon(Icons.star, color: Colors.amber, size: 40),
                          ],
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "273 Reviews ",
                              style: TextStyle(fontSize: 20),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 20),

                ///
                Container(
                  height: 50,
                  width: 350,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Center(
                    child: Text(
                      'Write a review',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Divider(),

                const Text('Reviews', style: TextStyle(fontSize: 28)),

                Container(
                  width: 350,
                  padding: const EdgeInsets.all(12),

                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Kristin Watson",
                            textAlign: TextAlign.left,
                          ),

                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 24),
                              Icon(Icons.star, color: Colors.amber, size: 24),
                              Icon(Icons.star, color: Colors.amber, size: 24),
                              Icon(Icons.star, color: Colors.amber, size: 24),
                            ],
                          ),
                        ],
                      ),

                      SizedBox(height: 4),
                      Text("So Delicious"),
                      SizedBox(height: 6),
                      Text(
                        "This is  one hundred percent the best lip mask duo ever !!! "
                        "The scent is delicious and it's so smooth from the scrub & mask ~ "
                        "This is perfection~ Smells just like honey  & the packaging is so adorable "
                        "I am so very happy with this product ",
                        style: TextStyle(fontWeight: FontWeight.w300),
                      ),
                      SizedBox(height: 15,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text('Nov 09 ,2022',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),
                          ),
                        ],
                      ),
                                            SizedBox(height: 15,),

                        Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                        Icon(Icons.check,color: Colors.green,),

                          Text('Recommended',
                          style: TextStyle(
                            fontSize: 15,
                            color: Color.fromARGB(255, 80, 198, 84),
                          ),
                          ),
                        ],
                      )
                      


                     
                    ],
                  ),
                ),
                
              ],
            ),
          ),
        ),
      );
    
  }
}
      


