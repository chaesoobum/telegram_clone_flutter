import 'package:flutter/material.dart';
import '../source/color_palette.dart';

class CustomDrawerHeader extends StatelessWidget {
  final String name;
  final String phoneNumber;
  final String profileImage;
  final bool isExpanded;
  final VoidCallback onToggle;

  const CustomDrawerHeader({
    super.key,
    required this.name,
    required this.phoneNumber,
    required this.profileImage,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return
      Container(
      color: ColorPalette.primary,
      padding: const EdgeInsets.only(left: 10, right: 10, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, //수평 시작 정렬
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top), // 앱 상단바 높이 만큼 내리기


          SizedBox( // 프로필 이미지
            width: 50, //폭 50
            height: 50, //높이 50
            child: CircleAvatar( // 원형 프로필 이미지
              backgroundColor: Colors.white,
              child: ClipOval(
                child: Image.network(
                  profileImage,
                  fit: BoxFit.cover,
                  width: 50,
                  height: 50,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          Row(
            children: [
              // 이름 / 전화번호
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, //수평 시작 정렬
                  mainAxisAlignment: MainAxisAlignment.center,  //수직 중앙 정렬
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      phoneNumber,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // 펼치기 / 접기 버튼
              IconButton(
                icon: AnimatedRotation(
                  turns: isExpanded ? 0.5 : 0, // 펼처져 있는 상태에 따라 턴
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(
                    Icons.arrow_drop_down_sharp,
                    color: Colors.white,
                  ),
                ),
                onPressed: onToggle,
              ),
            ],
          ),

        ],
      ),
    );
  }
}
