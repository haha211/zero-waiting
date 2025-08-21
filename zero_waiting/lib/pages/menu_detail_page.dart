import 'package:flutter/material.dart';

const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class MenuDetailPage extends StatelessWidget {
  /// 생성자에 직접 값을 넣어도 되고(null이면 route arguments를 사용)
  final String? title;
  final String? lineLabel; // 예: '1 Line'
  final int? waitMin; // 예: 7
  final String? statusLabel; // '혼잡' | '보통' | '원활'
  final String? imagePath; // 에셋 경로

  /// (선택) 구성 리스트/영양정보 커스터마이즈용
  final List<String>? compositionItems;
  final Map<String, String>? nutrition;

  const MenuDetailPage({
    super.key,
    this.title,
    this.lineLabel,
    this.waitMin,
    this.statusLabel,
    this.imagePath,
    this.compositionItems,
    this.nutrition,
  });

  @override
  Widget build(BuildContext context) {
    // 1) named route로 전달된 arguments 우선
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    // 2) 전달되지 않은 값은 생성자 입력 → 마지막으로 디폴트
    final tTitle = (args?['title'] ?? title ?? '메뉴');
    final tLineLabel = (args?['lineLabel'] ?? lineLabel ?? '1 Line');
    final tWaitMin = (args?['waitMin'] ?? waitMin ?? 0) as int;
    final tStatusLabel = (args?['status'] ?? statusLabel ?? '원활') as String;
    final tImagePath =
        (args?['imagePath'] ?? imagePath ?? 'assets/images/forkrice.jpg')
            as String;

    final List<String> items =
        (args?['compositionItems'] ??
                compositionItems ??
                ['메인 메뉴', '국/스프', '김치/피클', '사이드', '음료'])
            .cast<String>();

    final Map<String, String> nutri =
        (args?['nutrition'] ??
                nutrition ??
                {'탄수화물': '142g', '단백질': '40g', '지방': '20g', '칼로리': '959kcal'})
            .cast<String, String>();

    // 혼잡도 색상
    final Color statusColor = switch (tStatusLabel) {
      '혼잡' => const Color(0xFFFF7B92),
      '보통' => const Color(0xFF4CAF50),
      _ => _hyundaiSky, // '원활'
    };

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        title: Text(
          tTitle,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),

      // 🔻 하단 고정 CTA 버튼
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: SizedBox(
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              // NFC 태그 화면으로 이동 (필요시 인자 전달)
              Navigator.pushNamed(
                context,
                '/nfc-select',
                arguments: {
                  'title': tTitle,
                  'lineLabel': tLineLabel,
                  'imagePath': tImagePath,
                },
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 0,
              textStyle: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.2,
              ),
            ),
            child: const Text('선택하기'),
          ),
        ),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          children: [
            // 상단 이미지
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  tImagePath,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (_, __, ___) => Container(
                        color: const Color(0xFFF3F4F6),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.black26,
                          size: 40,
                        ),
                      ),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // 좌/우 타이틀
            Row(
              children: [
                Text(
                  tLineLabel,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Spacer(),
                const Text(
                  '영양정보',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // 좌: 구성 리스트 / 우: 영양정보
            LayoutBuilder(
              builder: (context, c) {
                final twoCols = c.maxWidth >= 360;

                final left = Expanded(
                  child: _InfoCard(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: items.map((e) => _Bullet(e)).toList(),
                    ),
                  ),
                );

                final right = Expanded(
                  child: _InfoCard(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Column(
                      children: [
                        if (nutri.containsKey('탄수화물'))
                          _KV(keyTxt: '탄수화물', valTxt: nutri['탄수화물']!),
                        if (nutri.containsKey('단백질')) ...[
                          const SizedBox(height: 10),
                          _KV(keyTxt: '단백질', valTxt: nutri['단백질']!),
                        ],
                        if (nutri.containsKey('지방')) ...[
                          const SizedBox(height: 10),
                          _KV(keyTxt: '지방', valTxt: nutri['지방']!),
                        ],
                        const Divider(height: 24),
                        _KV(
                          keyTxt: '칼로리',
                          valTxt: nutri['칼로리'] ?? '—',
                          bold: true,
                        ),
                      ],
                    ),
                  ),
                );

                return twoCols
                    ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [left, const SizedBox(width: 12), right],
                    )
                    : Column(
                      children: [left, const SizedBox(height: 12), right],
                    );
              },
            ),
            const SizedBox(height: 28),

            // 실시간 대기 현황 (Cafeteria 값 반영)
            const Text(
              '실시간 대기 현황',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 12),
            _InfoCard(
              color: const Color(0xFFFCFBFE),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Column(
                children: [
                  _KV(keyTxt: '예상 대기시간', valTxt: '${tWaitMin}분'),
                  const SizedBox(height: 10),
                  const _KV(keyTxt: '대기 명수', valTxt: '0명'),
                  const SizedBox(height: 10),
                  _KV(
                    keyTxt: '혼잡도',
                    valTxt: tStatusLabel,
                    valColor: statusColor,
                    bold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80), // ↔︎ 스크롤 시 버튼과 겹치지 않게 하단 여백
          ],
        ),
      ),
    );
  }
}

/// 공통 카드
class _InfoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  const _InfoCard({required this.child, required this.padding, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 1)),
        ],
      ),
      child: child,
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Colors.black87,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}

class _KV extends StatelessWidget {
  final String keyTxt;
  final String valTxt;
  final bool bold;
  final Color? valColor;
  const _KV({
    required this.keyTxt,
    required this.valTxt,
    this.bold = false,
    this.valColor,
  });

  @override
  Widget build(BuildContext context) {
    final vStyle = TextStyle(
      fontSize: 16,
      fontWeight: bold ? FontWeight.w900 : FontWeight.w800,
      color: valColor ?? Colors.black,
    );
    return Row(
      children: [
        Expanded(
          child: Text(
            keyTxt,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
        Text(valTxt, style: vStyle),
      ],
    );
  }
}
