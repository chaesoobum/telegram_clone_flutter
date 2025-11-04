import 'package:flutter/material.dart';
import '../source/color_palette.dart';

class CustomDrawerHeader extends StatelessWidget {
  final String name;
  final String phoneNumber;
  final String imagePath;
  final bool isExpanded;
  final VoidCallback onToggle;

  const CustomDrawerHeader({
    super.key,
    required this.name,
    required this.phoneNumber,
    required this.imagePath,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorPalette.primary,
      padding: const EdgeInsets.only(left: 16, right: 8, top: 40, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start ,
        children: [
          // 프로필 이미지
          CircleAvatar(
            radius: 28,
            backgroundImage: AssetImage(imagePath),
            backgroundColor: Colors.white,
          ),

          const SizedBox(width: 12),

          Row(
            children: [
              // 이름 / 전화번호
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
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
                  turns: isExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(
                    Icons.keyboard_arrow_down,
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
