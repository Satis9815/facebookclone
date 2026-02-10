import 'package:facebookclone/models/posts_model.dart';
import 'package:flutter/material.dart';

class Posts extends StatefulWidget {
  const Posts({super.key});

  @override
  State<Posts> createState() => _PostsState();
}

class _PostsState extends State<Posts> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          for (var i = 0; i < postsData.length; i++) ...[
            Row(
              children: [
                IconButton(
                  onPressed: postsData[i].avatarOnPresses,
                  icon: CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(postsData[i].avatarImage),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        postsData[i].name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          Text(postsData[i].time, style: TextStyle(fontSize: 12)),
                          SizedBox(width: 4),
                          Icon(Icons.public, size: 14),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: postsData[i].moreOnPressed,
                  padding: EdgeInsets.all(0.0),
                  icon: Icon(Icons.more_horiz_outlined),
                ),
                IconButton(
                  onPressed: postsData[i].closeOnPresses,
                  padding: EdgeInsets.all(0.0),
                  icon: Icon(Icons.close),
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(
                postsData[i].postTitle,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
            ),
            Image(
              image: NetworkImage(postsData[i].postImage),
              height: 420,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Row(
              children: [
                TextButton.icon(
                  onPressed: postsData[i].likeOnPresses,
                  icon: Icon(Icons.thumb_up, size: 20, color: Colors.grey[700]),
                  label: Text('25', style: TextStyle(color: Colors.grey[700])),
                ),
                TextButton.icon(
                  onPressed: postsData[i].commentOnPressed,
                  icon: Icon(
                    Icons.message_outlined,
                    size: 20,
                    color: Colors.grey[700],
                  ),
                  label: Text('25', style: TextStyle(color: Colors.grey[700])),
                ),
                TextButton.icon(
                  onPressed: postsData[i].shareOnPressed,
                  icon: Icon(
                    Icons.share_outlined,
                    size: 20,
                    color: Colors.grey[700],
                  ),
                  label: Text('25', style: TextStyle(color: Colors.grey[700])),
                ),
              ],
            ),
            Divider(thickness: 1, color: Colors.black26),
          ],
        ],
      ),
    );
  }
}
