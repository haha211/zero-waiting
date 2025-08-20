import 'package:flutter/material.dart';

const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class MenuDetailPage extends StatelessWidget {
  final String title;
  const MenuDetailPage({super.key, this.title = '돼지목살덮밥'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          children: [
            // 이미지 플레이스홀더
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.black26, width: 1.2),
                ),
                child: const Center(
                  child: Icon(
                    Icons.image_outlined,
                    color: Colors.black26,
                    size: 40,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // "1 LINE   영양정보" 타이틀 줄
            Row(
              children: const [
                Text(
                  '1LINE',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
                Spacer(),
                Text(
                  '영양정보',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // 좌: 구성 리스트 / 우: 영양정보 카드
            LayoutBuilder(
              builder: (context, c) {
                final twoCols = c.maxWidth >= 360;
                final children = [
                  Expanded(
                    child: _InfoCard(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          _Bullet('돼지목살덮밥'),
                          _Bullet('된장국'),
                          _Bullet('배추김치'),
                          _Bullet('미니돈까스'),
                          _Bullet('유기농 사과주스'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _InfoCard(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      child: Column(
                        children: const [
                          _KV(keyTxt: '탄수화물', valTxt: '142g'),
                          SizedBox(height: 10),
                          _KV(keyTxt: '단백질', valTxt: '40g'),
                          SizedBox(height: 10),
                          _KV(keyTxt: '지방', valTxt: '20g'),
                          Divider(height: 24),
                          _KV(keyTxt: '칼로리', valTxt: '959kcal', bold: true),
                        ],
                      ),
                    ),
                  ),
                ];

                return twoCols
                    ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: children,
                    )
                    : Column(
                      children: [
                        children[0],
                        const SizedBox(height: 12),
                        children[2],
                      ],
                    );
              },
            ),
            const SizedBox(height: 28),

            // 실시간 대기 현황
            const Text(
              '실시간 대기 현황',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 12),
            _InfoCard(
              color: const Color(0xFFFCFBFE),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Column(
                children: const [
                  _KV(keyTxt: '예상 대기시간', valTxt: '0분'),
                  SizedBox(height: 10),
                  _KV(keyTxt: '대기 명수', valTxt: '0명'),
                  SizedBox(height: 10),
                  _KV(
                    keyTxt: '혼잡도',
                    valTxt: '원활',
                    valColor: _hyundaiSky,
                    bold: true,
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

/// 리스트 불릿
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

/// 좌우 Key-Value 한 줄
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
