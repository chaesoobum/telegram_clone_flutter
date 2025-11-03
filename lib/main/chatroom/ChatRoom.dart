import 'package:flutter/material.dart';

class ChatRoom {
  final String profileImage;
  final String name;
  final String content;
  final String dayOfTheWeek;
  final String? newMessage;

  ChatRoom({
    required this.profileImage,
    required this.name,
    required this.content,
    required this.dayOfTheWeek,
    this.newMessage,
  });
}