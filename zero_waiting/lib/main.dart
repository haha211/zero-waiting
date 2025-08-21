import 'package:flutter/material.dart';
import 'package:zero_waiting/pages/home_page.dart';
import 'pages/splash_page.dart';
import 'pages/login_page.dart';
import 'pages/wait_rank_page.dart';
import 'pages/cafeteria_page.dart';
import 'pages/my_meals_page.dart';
import 'pages/my_page.dart';
import 'pages/my_wait_time_page.dart';
import 'pages/menu_detail_page.dart';
import 'pages/nfc_select_page.dart';
import 'pages/nfc_end_page.dart';
import 'widgets/zero_bottom_nav.dart';

void main() => runApp(const ZeroWaitingApp());

class ZeroWaitingApp extends StatelessWidget {
  const ZeroWaitingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zero Waiting',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.black,
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashPage(),
        '/login': (_) => const LoginPage(),
        '/home': (_) => const Shell(),
        '/my-wait': (_) => const MyWaitTimePage(),
        '/cafeteria': (_) => const CafeteriaPage(),
        '/my-meals': (_) => const MyMealsPage(),
        // '/mypage'      : (_) => const MyPage(),
        '/menu-detail': (_) => const MenuDetailPage(),
        // '/select-done' : (_) => const SelectDonePage(),
        '/wait-rank': (_) => const WaitRankPage(),
        '/nfc-select': (_) => const NfcSelectPage(), // ← NFC 태그/선택 화면
        '/nfc-end': (context) => const NfcEndPage(),
      },
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 2; // 기본 Home
  final pages = const [
    CafeteriaPage(), // Menu
    MyMealsPage(), // Meal (임시로 식단 페이지 매핑)
    HomePage(), // Home
    WaitRankPage(), // Rank 자리에 임시 매핑 가능 (원하는 페이지로 교체)
    MyPage(), // My Page
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      // 기본 NavigationBar 대신 커스텀 하단바 사용
      bottomNavigationBar: ZeroBottomNav(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
      ),
    );
  }
}
