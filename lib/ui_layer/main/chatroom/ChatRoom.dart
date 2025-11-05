import 'package:flutter/material.dart';

class ChatRoom {
  final String profileImage; // 프로필 이미지
  final String name;         // 이름
  final String content;      // 마지막 채팅 내용
  final String recentChatDate; // 최근 채팅 일자
  final String? newMessage;  // 안 읽은 새로운 메세지

  ChatRoom({
    required this.profileImage,
    required this.name,
    required this.content,
    required this.recentChatDate,
    this.newMessage,
  });
}