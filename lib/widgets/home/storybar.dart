import 'package:facebookclone/models/story_model.dart';
import 'package:flutter/material.dart';

class Storybar extends StatelessWidget {
  const Storybar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Wrap(
          spacing: 10,
          children: [
            Container(
              height: 255,
              width: 150,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  GestureDetector(
                    onTap: () => print('Create Story Clicked'),
                    child: Column(
                      children: [
                        Container(
                          height: 170,
                          width: 150,
                          margin: EdgeInsets.only(bottom: 50.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                            child: Image(
                              image: NetworkImage('https://picsum.photos/300'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(
                          'Create Story',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 60.0,
                    left: 50.0,
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.add_circle, color: Colors.blue),
                      iconSize: 32.0,
                    ),
                  ),
                ],
              ),
            ),

            for (var i = 0; i < storyData.length; i++) ...[
              GestureDetector(
                onTap: storyData[i].onTap,
                child: Container(
                  height: 255,
                  width: 150,
                  decoration: BoxDecoration(
                    // border: Border.all(color: Colors.blue, width: 2),
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: NetworkImage(storyData[i].image),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    
                    children: [
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue,
                          ),
                          child: CircleAvatar(
                            radius: 18,
                            backgroundImage: NetworkImage(
                              storyData[i].image,
                            ),
                          ),
                        ),
                      ),
                
                      Positioned(
                        bottom: 10,
                        left: 10,
                        right: 10,
                        child: Text(
                          storyData[i].name,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            shadows: [Shadow(blurRadius: 5, color: Colors.black)],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
