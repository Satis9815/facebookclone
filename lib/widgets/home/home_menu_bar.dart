import 'package:flutter/material.dart';

class HomeMenuBar extends StatelessWidget {
  const HomeMenuBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextButton(
          onPressed: () {},
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.textsms_outlined,
                  size: 28,
                  color: Colors.blue,
                ),
              ),
              Text(
                'Text',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Container(height: 28, child: VerticalDivider(color: Colors.black26)),
        TextButton(
          onPressed: () {},
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.video_call_outlined,
                  size: 28,
                  color: Colors.redAccent,
                ),
              ),
              Text(
                'Live video',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Container(height: 28, child: VerticalDivider(color: Colors.black26)),
        TextButton(
          onPressed: () {},
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.location_on_outlined,
                  size: 28,
                  color: Colors.redAccent,
                ),
              ),
              Text(
                'Text',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
   
      ],
    );
  }
}
