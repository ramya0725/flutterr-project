import 'package:flutter/material.dart';
import 'package:workshop_2/insta_post.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List images = [
    "assets/images/profile1.jpg",
    "assets/images/profile2.jpg",
    "assets/images/profile3.jpg",
    "assets/images/profile4.jpg",
    "assets/images/profile5.jpg",
    "assets/images/post1.jpg",
    "assets/images/post2.jpg",
    "assets/images/post3.jpg",
    "assets/images/post4.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          centerTitle: true,
          title: Image.asset("assets/logos/instagram-logo.png", height: 140),
          leading: Icon(
            Icons.add,
            color: Colors.white,
            size: 40,
          ),
          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
          actions: [
            Icon(Icons.favorite_outline_outlined,
                color: Colors.white, size: 40),
            SizedBox(
              width: 20,
            ),
            Icon(Icons.message_outlined, color: Colors.white, size: 40),
          ],
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                        color: Colors.white, shape: BoxShape.circle),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(images[index]),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(
                    width: 10,
                  );
                },
              ),
            ),
            SizedBox(
              height: 20,
            ),
            InstaPost(),
          ],
        ),
      ),
    );
  }
}
