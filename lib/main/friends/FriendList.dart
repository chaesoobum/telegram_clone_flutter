import 'package:flutter/material.dart';

import '../../source/color_palette.dart';
import 'Friend.dart';
import 'FriendItem.dart';

class FriendList extends StatelessWidget {

  final List<Friend> friendListData;

  const FriendList({ super.key, required this.friendListData});


  @override
  Widget build(BuildContext context) {
    return ListView.builder( shrinkWrap: true,
      // 내부 리스트의 높이를 내용에 맞게 줄임

      physics: NeverScrollableScrollPhysics(),
      //내부 스크롤 비활화

      itemCount: friendListData.length,

      itemBuilder: (context, index) {
        return FriendItem(
          friendData: friendListData[index],
          onTap: () {

          },
          onLongPress: () {

          },
        );
      },
    );
  }

}