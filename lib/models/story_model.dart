import 'package:flutter/material.dart';

class StoryModel {
  final VoidCallback onTap;
  final String image;
  final String name;

  StoryModel({required this.onTap, required this.image, required this.name});
}

List storyData = <StoryModel>[
  StoryModel(onTap: (){
    print("Satis Story clicked");
  }, image: 'https://picsum.photos/200', name: 'Satis'),
  StoryModel(onTap: (){
        print("Jhon Doe Story clicked");
  }, image: 'https://picsum.photos/300', name: 'Jhon Doe'),
  StoryModel(onTap: (){
        print("Smith Story clicked");
  }, image: 'https://picsum.photos/400', name: 'Smith'),
  StoryModel(onTap: (){
        print("Jenny Story clicked");
  }, image: 'https://picsum.photos/500', name: 'Jenny'),
  StoryModel(onTap: (){
        print("Emma Story clicked");
  }, image: 'https://picsum.photos/600', name: 'Emma'),
  StoryModel(onTap: (){
        print("Ryan Story clicked");
  }, image: 'https://picsum.photos/700', name: 'Ryan'),
];
