import 'package:flutter/material.dart';
import '../../source/color_palette.dart';
import 'ChatRoom.dart';
import 'ChatRoomItem.dart';

class ChatRoomList extends StatelessWidget {
  final List<ChatRoom> chatRoomListData;

  const ChatRoomList({super.key, required this.chatRoomListData});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      // 내부 리스트의 높이를 내용에 맞게 줄임
      physics: NeverScrollableScrollPhysics(),
      //내부 스크롤 비활화
      itemCount: chatRoomListData.length,
      // 아이템 개수
      itemBuilder: (context, index) {
        return ChatRoomItem(
          chatRoomData: chatRoomListData[index],
          onTap: () {
            print('Clicked ${chatRoomListData[index].name}');
          },
          onLongPress: () {
            print('LongPress ${chatRoomListData[index].name}');
          },
        );
      },
      separatorBuilder: (context, index) {
        return Divider(
          height: 0,
          //여백 높이
          color: ColorPalette.grey,
          // 선 색상
          thickness: 0.5,
          // 선 두께
          indent: 0,
          // 왼쪽 여백
          endIndent: 0, // 오른쪽 여백
        );
      },
    );
  }
}
