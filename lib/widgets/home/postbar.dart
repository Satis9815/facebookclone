import 'package:flutter/material.dart';

class Postbar extends StatelessWidget {
  const Postbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          onPressed: () {},

          icon: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage('https://picsum.photos/500'),
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'Whats\'s on your mid, Satis',
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Container(height: 40, child: VerticalDivider(color: Colors.black26)),
        Column(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.photo_album_outlined),
            ),
            Text('Photo'),
          ],
        ),
     
      ],
    );
  }
}
