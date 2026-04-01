import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: ListView(
          children: [
            Stack(
              children: [
                Image.asset(
                  "lib/assets/elevation.webp",
                  fit: BoxFit.cover, // garde la taille de l'image
                  width: double.infinity,
                ),
            
                // Dégradé en bas
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 150,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black,
                        ],
                      ),
                    ),
                  ),
                ),
            
                // Row des boutons
                Positioned(
                  bottom: 75, // un peu au-dessus du dégradé
                  left: 15,
                  child: Row(
                    children: [
                      // My List
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add, color: Colors.white, size: 40),
                          SizedBox(height: 5),
                          Text("My List", style: TextStyle(color: Colors.white)),
                        ],
                      ),
            
                      SizedBox(width: 80),
            
                      // Play bouton avec texte
                      Container(
                        padding: EdgeInsets.only(left: 5, right: 10),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(20)
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.play_arrow, color: Colors.white,),
                            SizedBox(width: 8),
                            Text("Play", style: TextStyle(color: Colors.white, fontSize: 20)),
                          ],
                        ),
                      ),
                      SizedBox(width: 80,),
                      Column(
                        children: [
                          Icon(Icons.info, color: Colors.white, size: 40,),
                          Text("Info", style: TextStyle(color: Colors.white),)
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Popular Movies", style: TextStyle(color: Colors.white)),
                  Text("See All", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            // SizedBox(height: 10,),

            Container(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  SizedBox(width: 20),
                  Image.asset("lib/assets/elevation.webp"),
                  SizedBox(width: 10),
                  Image.asset("lib/assets/b_avatar.webp"),
                  SizedBox(width: 10),
                  Image.asset("lib/assets/b_drhouse.webp"),
                  SizedBox(width: 10),
                  Image.asset("lib/assets/b_greenland.webp"),
                  SizedBox(width: 10),
                  Image.asset("lib/assets/b_mentalist.webp"),
                  SizedBox(width: 20),
                ],
              ),
            ),
            SizedBox(height: 20,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Popular Movies", style: TextStyle(color: Colors.white)),
                  Text("See All", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            // SizedBox(height: 20,),
            Container(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  SizedBox(width: 20),
                  Image.asset("lib/assets/elevation.webp"),
                  SizedBox(width: 10),
                  Image.asset("lib/assets/b_avatar.webp"),
                  SizedBox(width: 10),
                  Image.asset("lib/assets/b_drhouse.webp"),
                  SizedBox(width: 10),
                  Image.asset("lib/assets/b_greenland.webp"),
                  SizedBox(width: 10),
                  Image.asset("lib/assets/b_mentalist.webp"),
                  SizedBox(width: 20),
                ],
              ),
            )



            // Column(
            //   children: [
            //     Row(
            //       children: [
            //         Padding(padding: EdgeInsets.only(left: 20,)),
            //         Text("Popular Movies", style: TextStyle(color: Colors.white),),
            //         SizedBox(width: 210,),
            //         Text("See All", style: TextStyle(fontWeight: FontWeight.bold, color:  Colors.amber,),)
            //       ],
            //     ),
            //     Row(
            //       children: [
            //         Expanded(child: ListView(
            //           children: [
            //             Image.asset("lib/assets/b_avatar.webp"),
            //           ],
            //         ))
            //       ],
            //     )
            //   ],
            // ),

          ],
        ),
      ),
    );
  }
}