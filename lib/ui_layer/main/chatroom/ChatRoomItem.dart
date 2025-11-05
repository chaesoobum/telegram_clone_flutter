import 'package:flutter/material.dart';

import '../friends/Friend.dart';
import 'ChatRoom.dart';

class ChatRoomItem extends StatelessWidget {
  final ChatRoom chatRoomData;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const ChatRoomItem({
    super.key,
    required this.chatRoomData,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        width: double.infinity,
        // 폭 꽉 차게
        height: 60,
        // 아이템 높이 지정
        padding: const EdgeInsets.symmetric(horizontal: 10),
        alignment: Alignment.centerLeft,
        // 텍스트와 아이콘 왼쪽 정렬
        child: Row(
          children: [
            Image.network(chatRoomData.profileImage, width: 50, height: 50),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    chatRoomData.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'D2Coding',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    chatRoomData.content,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(fontFamily: 'D2Coding'),
                  ),
                ],
              ),
            ),
            Flexible(
              flex: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    chatRoomData.recentChatDate,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  if (chatRoomData.newMessage != null)
                    Text(
                      chatRoomData.newMessage!,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    )
                  else
                    Text(""),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
