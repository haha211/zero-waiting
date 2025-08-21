import 'package:flutter/material.dart';

const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class MyMealsPage extends StatelessWidget {
  const MyMealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        elevation: 0,
        title: const Text(
          '내가 먹은 식단',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.expand_more,
              color: Colors.black87,
              size: 18,
            ),
            label: const Text(
              '오늘  8월 13일',
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            const Text(
              '오늘 식사한 메뉴에요',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),

            // 이미지 플레이스홀더 카드
            // 이미지 카드 (forkrice.jpg 적용)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/forkrice.jpg',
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
            Center(
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  foregroundColor: Colors.black,
                  textStyle: const TextStyle(
                    fontSize: 18, // ← 글자 크기 업(기존 16)
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
                child: const Text('돼지목살덮밥'),
              ),
            ),
            // 상세보기 버튼: 가운데 정렬 + 글자 크기/두께 업
            Center(
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  foregroundColor: Colors.black,
                  textStyle: const TextStyle(
                    fontSize: 18, // ← 글자 크기 업(기존 16)
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
                child: const Text('상세보기'),
              ),
            ),

            const SizedBox(height: 8),
            const _SectionTitle('통계자료'),
            const SizedBox(height: 10),

            // 오늘 대기시간
            const _BarRow(
              title: '오늘 대기시간',
              valueLabel: '9분 15초',
              progress: 0.9,
              color: _hyundaiBlue,
              trackColor: Color(0xFFE2E8F0),
            ),
            const SizedBox(height: 10),

            // 평균 대기시간
            const _BarRow(
              title: '평균 대기시간',
              valueLabel: '7분 12초',
              progress: 0.72,
              color: Color(0xFFB7D9EE), // 라이트 블루
              trackColor: Color(0xFFEAF3F9),
            ),
            const SizedBox(height: 14),

            // 시간/열량
            const _KVRow(
              leftKey: '입장 시간',
              leftVal: '12시 13분',
              rightKey: '배식 완료 시간',
              rightVal: '12시 22분',
            ),
            const SizedBox(height: 8),
            const _KVRow(leftKey: '열량', leftVal: '998kcal'),

            const SizedBox(height: 26),
            const _SectionTitle('영양소 분포'),
            const SizedBox(height: 16),

            // 도넛 차트 + 범례
            Center(
              child: SizedBox(
                width: 220,
                height: 220,
                child: CustomPaint(
                  painter: _DonutPainter(
                    // g 단위 → 비율
                    values: [100, 40, 10, 0], // 탄/단/지/나트륨(표시만)
                    colors: const [
                      Color(0xFF616161), // 탄(진회색)
                      Color(0xFF9E9E9E), // 단
                      Color(0xFFD6D6D6), // 지
                      Color(0x00000000), // 소금은 도넛엔 미표시
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // 범례
            Wrap(
              spacing: 18,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: const [
                _LegendDot(color: Color(0xFF616161), label: '탄수화물 100g'),
                _LegendDot(color: Color(0xFF9E9E9E), label: '단백질 40g'),
                _LegendDot(color: Color(0xFFD6D6D6), label: '지방 10g'),
                _LegendHollow(label: '나트륨 500mg'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ────────── Sub Widgets ──────────

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
    );
  }
}

class _BarRow extends StatelessWidget {
  final String title;
  final String valueLabel;
  final double progress; // 0~1
  final Color color;
  final Color trackColor;

  const _BarRow({
    required this.title,
    required this.valueLabel,
    required this.progress,
    required this.color,
    required this.trackColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 110,
          child: Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 11,
              color: color,
              backgroundColor: trackColor,
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 72,
          child: Text(
            valueLabel,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}

class _KVRow extends StatelessWidget {
  final String leftKey, leftVal;
  final String? rightKey, rightVal;
  const _KVRow({
    required this.leftKey,
    required this.leftVal,
    this.rightKey,
    this.rightVal,
  });

  @override
  Widget build(BuildContext context) {
    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(leftKey, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(leftVal, style: const TextStyle(fontSize: 15)),
      ],
    );

    final right =
        (rightKey != null && rightVal != null)
            ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rightKey!,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(rightVal!, style: const TextStyle(fontSize: 15)),
              ],
            )
            : const SizedBox();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: left),
        const SizedBox(width: 16),
        Expanded(child: right),
      ],
    );
  }
}

/// 이미지 자리 X선
class _PlaceholderX extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final r = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(16),
    );
    final p =
        Paint()
          ..color = Colors.black26
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1;
    // 테두리는 Container에서 그려짐. 내부 X선만 얇게
    canvas.drawLine(
      const Offset(8, 8),
      Offset(size.width - 8, size.height - 8),
      p,
    );
    canvas.drawLine(Offset(size.width - 8, 8), Offset(8, size.height - 8), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 도넛 페인터(3개 섹션)
class _DonutPainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;
  const _DonutPainter({required this.values, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold<double>(0, (p, e) => p + e);
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = size.width / 2;

    double start = -90; // 12시 방향부터
    for (int i = 0; i < values.length; i++) {
      if (values[i] <= 0) continue;
      final sweep = 360 * (values[i] / total);
      final paint =
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 28
            ..strokeCap = StrokeCap.butt
            ..color = colors[i];
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - 14),
        radians(start),
        radians(sweep),
        false,
        paint,
      );
      start += sweep;
    }
  }

  double radians(double deg) => deg * 3.1415926535 / 180;

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _LegendHollow extends StatelessWidget {
  final String label;
  const _LegendHollow({required this.label});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: Colors.black54),
          ),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}
