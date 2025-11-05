import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../source/color_palette.dart';
import 'Friend.dart';
import 'FriendItem.dart';

//텔레그램에 있는 회원님의 연락처 리스트
class FriendList extends StatelessWidget {
  final List<Friend> friendListData;

  const FriendList({ super.key, required this.friendListData});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true, // 내부 리스트의 높이를 내용에 맞게 줄임
      physics: NeverScrollableScrollPhysics(), //내부 스크롤 비활화
      itemCount: friendListData.length, // 아이템 개수
      itemBuilder: (context, index) {
        return FriendItem(
          friendData: friendListData[index],
          onTap: () {
            if (kDebugMode) {
              print('Clicked ${friendListData[index].name}');
            }
          },
          onLongPress: () {
            if (kDebugMode) {
              print('LongPress ${friendListData[index].name}');
            }
          },
        );
      },
    );
  }
}