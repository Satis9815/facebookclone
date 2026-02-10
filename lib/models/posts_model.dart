import 'package:flutter/material.dart';

class PostsModel {
  final VoidCallback avatarOnPresses;
  final String avatarImage;
  final String name;
  final String time;
  final VoidCallback moreOnPressed;
  final VoidCallback closeOnPresses;
  final String postTitle;
  final String postImage;
  final VoidCallback likeOnPresses;
  final VoidCallback commentOnPressed;
  final VoidCallback shareOnPressed;

  PostsModel({
    required this.avatarOnPresses,
    required this.avatarImage,
    required this.name,
    required this.time,
    required this.moreOnPressed,
    required this.closeOnPresses,
    required this.postTitle,
    required this.postImage,
    required this.likeOnPresses,
    required this.commentOnPressed,
    required this.shareOnPressed,
  });
}

List<PostsModel> postsData = [
  PostsModel(
    avatarOnPresses: () {
      print('Avatar Clicked');
    },
    avatarImage: 'https://picsum.photos/200',
    name: 'Satis Chaudhary',
    time: '14 min',
    moreOnPressed: () {
      print('More Clicked');
    },
    closeOnPresses: () {
      print('Close Clicked');
    },
    postTitle:
        'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour',
    postImage: 'https://picsum.photos/300',
    likeOnPresses: () {
      print('Liked Clicked');
    },
    commentOnPressed: () {
      print('Comment Clicked');
    },
    shareOnPressed: () {
      print('Shared Clicked');
    },
  ),
  PostsModel(
    avatarOnPresses: () {
      print('Avatar Clicked');
    },
    avatarImage: 'https://picsum.photos/400',
    name: 'Jhon Doe',
    time: '20 min',
    moreOnPressed: () {
      print('More Clicked');
    },
    closeOnPresses: () {
      print('Close Clicked');
    },
    postTitle:
        'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour',
    postImage: 'https://picsum.photos/500',
    likeOnPresses: () {
      print('Liked Clicked');
    },
    commentOnPressed: () {
      print('Comment Clicked');
    },
    shareOnPressed: () {
      print('Shared Clicked');
    },
  ),
  PostsModel(
    avatarOnPresses: () {
      print('Avatar Clicked');
    },
    avatarImage: 'https://picsum.photos/600',
    name: 'Smith',
    time: '30 min',
    moreOnPressed: () {
      print('More Clicked');
    },
    closeOnPresses: () {
      print('Close Clicked');
    },
    postTitle:
        'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour',
    postImage: 'https://picsum.photos/700',
    likeOnPresses: () {
      print('Liked Clicked');
    },
    commentOnPressed: () {
      print('Comment Clicked');
    },
    shareOnPressed: () {
      print('Shared Clicked');
    },
  ),
  PostsModel(
    avatarOnPresses: () {
      print('Avatar Clicked');
    },
    avatarImage: 'https://picsum.photos/600',
    name: 'Jenny',
    time: 'just now',
    moreOnPressed: () {
      print('More Clicked');
    },
    closeOnPresses: () {
      print('Close Clicked');
    },
    postTitle:
        'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour',
    postImage: 'https://picsum.photos/700',
    likeOnPresses: () {
      print('Liked Clicked');
    },
    commentOnPressed: () {
      print('Comment Clicked');
    },
    shareOnPressed: () {
      print('Shared Clicked');
    },
  ),
];
