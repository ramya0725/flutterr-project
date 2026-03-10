import 'package:flutter/material.dart';

class InstaPost extends StatelessWidget {
  const InstaPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(
                      "https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60"),
                ),
                SizedBox(
                  width: 10,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "username",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    Text(
                      "time",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    )
                  ],
                )
              ],
            ),
            Spacer(),
            Icon(
              Icons.more_vert,
              color: Colors.white,
            )
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Image.network(
            height: 400,
            "https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60"),
        Row(
          children: [
            Row(
              children: [
                Icon(
                  Icons.favorite_outline_outlined,
                  color: Colors.white,
                  size: 30,
                ),
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.message_outlined,
                  color: Colors.white,
                  size: 30,
                ),
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.send_outlined,
                  color: Colors.white,
                  size: 30,
                )
              ],
            ),
            Spacer(),
            Icon(
              Icons.bookmark_outline,
              color: Colors.white,
              size: 30,
            )
          ],
        ),
        SizedBox(
          height: 20,
        )
      ],
    );
  }
}
