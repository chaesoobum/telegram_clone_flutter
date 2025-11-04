import 'package:flutter/material.dart';
import '../source/color_palette.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 0,                // 여백 높이
      color: ColorPalette.grey, // 선 색상
      thickness: 0.5,           // 선 두께
      indent: 0,                 // 왼쪽 여백
      endIndent: 0,             // 오른쪽 여백
    );
  }
}
