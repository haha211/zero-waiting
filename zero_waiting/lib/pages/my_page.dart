import 'package:flutter/material.dart';

const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  // 설정 스위치 (더미)
  bool pushNotice = true;
  bool pushCongestion = true;
  bool autoLogin = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: const Text(
          '마이페이지',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // ── 프로필 카드 ────────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 12, 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  // 아바타(단색)
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person, color: Colors.black87),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'ZERO WAITING 님',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.black54,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    child: const Text('회원정보 수정'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // ── 빠른 작업 ────────────────────────────────────────────────
            const _SectionTitle('빠른 작업'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _QuickChip(
                  icon: Icons.access_time_rounded,
                  label: '내 대기시간',
                  onTap: () => Navigator.pushNamed(context, '/my-wait'),
                ),
                _QuickChip(
                  icon: Icons.restaurant_menu_rounded,
                  label: '메뉴 조회',
                  onTap: () => Navigator.pushNamed(context, '/cafeteria'),
                ),
                _QuickChip(
                  icon: Icons.fastfood_rounded,
                  label: '식단 기록',
                  onTap: () => Navigator.pushNamed(context, '/my-meals'),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // ── 메뉴 이용 내역(요약) ──────────────────────────────────────
            const _SectionTitle('메뉴 이용 내역'),
            const SizedBox(height: 10),
            _SectionCard(
              child: Column(
                children: const [
                  _HistoryTile(
                    date: '8/13',
                    title: '돼지목살덮밥',
                    wait: '7분',
                    imagePath: 'assets/images/forkrice.jpg',
                  ),
                  Divider(height: 1),
                  _HistoryTile(
                    date: '8/12',
                    title: '알리오올리오',
                    wait: '10분',
                    imagePath: 'assets/images/pasta.jpg',
                  ),
                  Divider(height: 1),
                  _HistoryTile(
                    date: '8/11',
                    title: '판메밀국수&모듬카츠',
                    wait: '4분',
                    imagePath: 'assets/images/soba_katsu.jpg',
                  ),
                ],
              ),
              footer: _MoreButton(text: '전체 보기', onTap: () {}),
            ),
            const SizedBox(height: 22),

            // ── 즐겨찾기 메뉴 ────────────────────────────────────────────
            const _SectionTitle('즐겨찾기 메뉴'),
            const SizedBox(height: 10),
            _SectionCard(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  _Tag('돼지목살덮밥'),
                  _Tag('알리오올리오'),
                  _Tag('판메밀국수'),
                  _Tag('샐러드바'),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // ── 알림 및 설정 ────────────────────────────────────────────
            // const _SectionTitle('알림 및 설정'),
            // const SizedBox(height: 10),
            // _SectionCard(
            //   child: Column(
            //     children: [
            //       _SettingSwitch(
            //         title: '공지/이벤트 알림',
            //         value: pushNotice,
            //         onChanged: (v) => setState(() => pushNotice = v),
            //       ),
            //       const Divider(height: 1),
            //       _SettingSwitch(
            //         title: '혼잡도 푸시 알림',
            //         subtitle: '점심 시간 혼잡/원활 알림 받기',
            //         value: pushCongestion,
            //         onChanged: (v) => setState(() => pushCongestion = v),
            //       ),
            //       const Divider(height: 1),
            //       _SettingSwitch(
            //         title: '자동 로그인',
            //         value: autoLogin,
            //         onChanged: (v) => setState(() => autoLogin = v),
            //       ),
            //       const Divider(height: 1),
            //       _SettingSwitch(
            //         title: '다크 모드',
            //         value: darkMode,
            //         onChanged: (v) => setState(() => darkMode = v),
            //       ),
            //     ],
            //   ),
            // ),
            // const SizedBox(height: 22),

            // ── 고객지원 ────────────────────────────────────────────────
            const _SectionTitle('고객지원'),
            const SizedBox(height: 10),
            _SectionCard(
              child: Column(
                children: [
                  _PlainTile(
                    icon: Icons.help_center_outlined,
                    title: '자주 묻는 질문(FAQ)',
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  _PlainTile(
                    icon: Icons.chat_bubble_outline_rounded,
                    title: '1:1 문의하기',
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  _PlainTile(
                    icon: Icons.description_outlined,
                    title: '이용약관',
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  _PlainTile(
                    icon: Icons.privacy_tip_outlined,
                    title: '개인정보 처리방침',
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // ── 계정 관리 ────────────────────────────────────────────────
            const _SectionTitle('계정 관리'),
            const SizedBox(height: 10),
            _SectionCard(
              child: Column(
                children: [
                  _PlainTile(
                    icon: Icons.lock_reset_rounded,
                    title: '비밀번호 변경',
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  _PlainTile(
                    icon: Icons.logout_rounded,
                    title: '로그아웃',
                    onTap:
                        () => Navigator.pushReplacementNamed(context, '/login'),
                  ),
                  const Divider(height: 1),
                  _PlainTile(
                    icon: Icons.delete_forever_rounded,
                    title: '회원 탈퇴',
                    danger: true,
                    onTap: () {},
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

/// ───────────── Sub Widgets ─────────────

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
    );
  }
}

class _QuickChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFF6F7F9),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE8EBF0)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: _hyundaiBlue),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  final Widget? footer;
  const _SectionCard({required this.child, this.footer});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
        ],
      ),
      child: Column(
        children: [
          Padding(padding: const EdgeInsets.all(12), child: child),
          if (footer != null) ...[
            const Divider(height: 1),
            Padding(padding: const EdgeInsets.all(8), child: footer!),
          ],
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final String date;
  final String title;
  final String wait;
  final String imagePath; // ✅ 추가

  const _HistoryTile({
    required this.date,
    required this.title,
    required this.wait,
    required this.imagePath, // ✅ 추가
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          imagePath,
          width: 36,
          height: 36,
          fit: BoxFit.cover,
          errorBuilder:
              (_, __, ___) => Container(
                width: 36,
                height: 36,
                color: Colors.grey.shade200,
                child: const Icon(Icons.image_outlined, color: Colors.black26),
              ),
        ),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(date),
      trailing: Text(wait, style: const TextStyle(fontWeight: FontWeight.w800)),
      onTap: () {
        // 상세 페이지 이동 가능
      },
    );
  }
}

class _MoreButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _MoreButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      icon: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 14,
        color: Colors.black87,
      ),
      label: Text(
        text,
        style: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.w700,
        ),
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  const _Tag(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE8EBF0)),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
    );
  }
}

class _SettingSwitch extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingSwitch({
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle:
          subtitle == null
              ? null
              : Text(subtitle!, style: const TextStyle(color: Colors.black54)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: _hyundaiSky,
      ),
      onTap: () => onChanged(!value),
    );
  }
}

class _PlainTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool danger;
  const _PlainTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = danger ? const Color(0xFFD32F2F) : Colors.black87;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w700, color: color),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
