import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../components/Divider.dart';
import '../source/color_palette.dart';
import 'CustomDrawerHeader.dart';

class MainSideSheet extends StatefulWidget {
  const MainSideSheet({super.key});

  @override
  State<MainSideSheet> createState() => _MainSideSheetState();
}

class _MainSideSheetState extends State<MainSideSheet>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      // 리스트 뷰 통해서 넣어야 해
      padding: EdgeInsets.zero, // 이 코드 중요하다. 이거 없으면 상단 부분이 짤리게 나옴
      children: [
        CustomDrawerHeader(
          name: '홍 길동',
          phoneNumber: '+82 10-1234-5678',
          profileImage: 'https://i.pravatar.cc/150?img=1',
          isExpanded: _isExpanded,
          onToggle: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
        ),

        AnimatedCrossFade(
          duration: Duration(milliseconds: 350),
          firstChild: SizedBox.shrink(),
          secondChild: Column(
            children: [
              ListTile(
                leading: SizedBox(
                  width: 50,
                  height: 50,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: Image.network(
                        'https://i.pravatar.cc/150?img=1',
                        fit: BoxFit.cover,
                        width: 50,
                        height: 50,
                      ),
                    ),
                  ),
                ),
                title: Text('홍 길동'),
                onTap: () {
                  if (kDebugMode) {
                    print('홍 길동');
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.add ),
                title: Text('계정 추가'),
                onTap: () {
                  if (kDebugMode) {
                    print('계정 추가');
                  }
                },
              ),
            ],
          ),
          crossFadeState: _isExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
        ),

        CustomDivider(),
        // ----------
        // My Profile
        // ----------
        ListTile(
          leading: Icon(Icons.person_pin),
          title: Text('My Profile'),
          onTap: () {
            if (kDebugMode) {
              print('My Profile');
            }
          },
        ),
        CustomDivider(),

        // ----------
        // 그룹 만들기
        // ----------
        ListTile(
          leading: Icon(Icons.group),
          title: Text('그룹 만들기'),
          onTap: () {
            if (kDebugMode) {
              print('그룹 만들기');
            }
          },
        ),

        // ----------
        // 연락처
        // ----------
        ListTile(
          leading: Icon(Icons.person_outline),
          title: Text('연락처'),
          onTap: () {
            if (kDebugMode) {
              print('연락처');
            }
          },
        ),

        // ----------
        // 전화
        // ----------
        ListTile(
          leading: Icon(Icons.phone_outlined),
          title: Text('전화'),
          onTap: () {
            if (kDebugMode) {
              print('전화');
            }
          },
        ),

        // ----------
        // 저장한 메세지
        // ----------
        ListTile(
          leading: Icon(Icons.bookmark_border_outlined),
          title: Text('저장한 메세지'),
          onTap: () {
            if (kDebugMode) {
              print('저장한 메세지');
            }
          },
        ),
        // ----------
        // 설정
        // ----------
        ListTile(
          leading: Icon(Icons.settings),
          title: Text('설정'),
          onTap: () {
            if (kDebugMode) {
              print('설정');
            }
          },
        ),
        CustomDivider(),
        // ----------
        // 친구 초대
        // ----------
        ListTile(
          leading: Icon(Icons.person_add_outlined),
          title: Text('친구 초대'),
          onTap: () {
            if (kDebugMode) {
              print('친구 초대');
            }
          },
        ),
        // ----------
        // 텔레그램 기능 소개
        // ----------
        ListTile(
          leading: Icon(Icons.question_mark_outlined),
          title: Text('텔레그램 기능 소개'),
          onTap: () {
            if (kDebugMode) {
              print('텔레그램 기능 소개');
            }
          },
        ),
      ],
    );
  }
}
