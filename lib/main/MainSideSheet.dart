import 'package:flutter/material.dart';

import '../source/color_palette.dart';

class MainSideSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
        // 리스트 뷰 통해서 넣어야 해
        padding: EdgeInsets.zero, // 이 코드 중요하다. 이거 없으면 상단 부분이 짤리게 나옴
        children: [
          UserAccountsDrawerHeader(
            // Drawer의 헤더쪽에 넣을 코드
            currentAccountPicture: CircleAvatar(
              // 헤더에 넣어줄 이미지
              backgroundImage: AssetImage('assets/bbanto.png'),
              backgroundColor: Colors.white,
            ),
            accountName: Text('bbanto'),
            // @require 로 필수 : 이름
            accountEmail: Text('testEmail@test.com'),
            // @require 로 필수 : 이메일
            onDetailsPressed: () {
              print('Header is clicked');
            },
            decoration: BoxDecoration(
              // 데코레이션이라고 해서 박스를 꾸미기
              color: ColorPalette.primary,
            ),
          ),
        ],
      );

  }
}
