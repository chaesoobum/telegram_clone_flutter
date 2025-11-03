import 'package:flutter/material.dart';

import '../friends/Friend.dart';

class FriendItem extends StatelessWidget {
  final Friend friendData;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const FriendItem({
    super.key,
    required this.friendData,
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
            Image.network(friendData.profileImage, width: 50, height: 50),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    friendData.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'D2Coding',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    friendData.lastAccessed,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'D2Coding',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
