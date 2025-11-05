import 'package:flutter/material.dart';
import '../source/color_palette.dart';
import 'MainSideSheet.dart';
import 'chatroom/ChatRoom.dart';
import 'package:flutter/material.dart';

import 'chatroom/ChatRoomList.dart';
import 'friends/Friend.dart';
import 'friends/FriendList.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final List<Friend> dummyFriend = [
    Friend(
      profileImage: 'https://i.pravatar.cc/150?img=1',
      name: '홍길동',
      lastAccessed: '11월 1일 오후 4:14까지 접속함',
    ),
    Friend(
      profileImage: 'https://i.pravatar.cc/150?img=1',
      name: '홍길동',
      lastAccessed: '11월 1일 오후 4:14까지 접속함',
    ),
  ];

  final List<ChatRoom> dummyChatRooms = [
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=1',
      name: '홍길동',
      content: '안녕하세요! 오늘 점심 뭐 먹을래요?',
      recentChatDate: '월',
      newMessage: '2',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=2',
      name: '이순신',
      content: '회의 준비 다 됐나요?',
      recentChatDate: '화',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=3',
      name: '신사임당',
      content: '사진 보냈어요 📸',
      recentChatDate: '수',
      newMessage: '1',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=1',
      name: '홍길동',
      content: '안녕하세요! 오늘 점심 뭐 먹을래요?',
      recentChatDate: '월',
      newMessage: '2',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=2',
      name: '이순신',
      content: '회의 준비 다 됐나요?',
      recentChatDate: '화',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=3',
      name: '신사임당',
      content: '사진 보냈어요 📸',
      recentChatDate: '수',
      newMessage: '1',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=1',
      name: '홍길동',
      content: '안녕하세요! 오늘 점심 뭐 먹을래요?',
      recentChatDate: '월',
      newMessage: '2',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=2',
      name: '이순신',
      content: '회의 준비 다 됐나요?',
      recentChatDate: '화',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=3',
      name: '신사임당',
      content: '사진 보냈어요 📸',
      recentChatDate: '수',
      newMessage: '1',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=1',
      name: '홍길동',
      content: '안녕하세요! 오늘 점심 뭐 먹을래요?',
      recentChatDate: '월',
      newMessage: '2',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=2',
      name: '이순신',
      content: '회의 준비 다 됐나요?',
      recentChatDate: '화',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=3',
      name: '신사임당',
      content: '사진 보냈어요 📸',
      recentChatDate: '수',
      newMessage: '1',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=1',
      name: '홍길동',
      content: '안녕하세요! 오늘 점심 뭐 먹을래요?',
      recentChatDate: '월',
      newMessage: '2',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=2',
      name: '이순신',
      content: '회의 준비 다 됐나요?',
      recentChatDate: '화',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=3',
      name: '신사임당',
      content: '사진 보냈어요 📸',
      recentChatDate: '수',
      newMessage: '1',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=1',
      name: '홍길동',
      content: '안녕하세요! 오늘 점심 뭐 먹을래요?',
      recentChatDate: '월',
      newMessage: '2',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=2',
      name: '이순신',
      content: '회의 준비 다 됐나요?',
      recentChatDate: '화',
    ),
    ChatRoom(
      profileImage: 'https://i.pravatar.cc/150?img=3',
      name: '신사임당',
      content: '사진 보냈어요 📸',
      recentChatDate: '수',
      newMessage: '1',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        drawerEdgeDragWidth: MediaQuery.of(context).size.width,
        appBar: AppBar(
          elevation: 0.0,
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.dehaze, color: ColorPalette.white),
              onPressed: () {
                Scaffold.of(context).openDrawer(); // 이제 정상 작동
              },
            ),
          ),
          title: Text(
            '텔레그램 따라하기',
            style: TextStyle(fontFamily: 'D2Coding', color: ColorPalette.white),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.search, color: ColorPalette.white),
              onPressed: () {},
            ),
          ],
          backgroundColor: ColorPalette.appbar,
        ), //appbar
        body: ListView(
          children: [
            ChatRoomList(chatRoomListData: dummyChatRooms),
            Container(height: 10, color: ColorPalette.lightGrey),
            FriendList(friendListData: dummyFriend),
          ],
        ),
          drawer: Drawer(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.zero, // 모서리 반지름 0 → 직각
            ),
            child: MainSideSheet(),
          ),
      ),
    );
  }
}
