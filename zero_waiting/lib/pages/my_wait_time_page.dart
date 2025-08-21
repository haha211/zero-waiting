import 'package:flutter/material.dart';

const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class MyWaitTimePage extends StatelessWidget {
  const MyWaitTimePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 이 페이지는 하단 네비게이션 바 없음
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          '내 대기시간 보기',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: const [
            _PeriodSelector(),
            SizedBox(height: 8),
            _BigTime(),
            SizedBox(height: 18),
            _WeeklyBarChart(),
            Divider(height: 40),
            _SectionTitle('입장/배식 시간'),
            SizedBox(height: 12),
            _InOutCard(),
          ],
        ),
      ),
    );
  }
}

/// 상단 - 주차별 셀렉터(더미)
class _PeriodSelector extends StatelessWidget {
  const _PeriodSelector();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(18),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '주차별',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

/// “이번주 대기 시간 8분 30초”
class _BigTime extends StatelessWidget {
  const _BigTime();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SizedBox(height: 6),
        Text(
          '이번주 대기 시간',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 4),
        _TimeDigits(min: '8', sec: '30'),
        SizedBox(height: 6),
        Text(
          '08.11 - 08.17',
          style: TextStyle(color: Colors.black45, fontSize: 13),
        ),
      ],
    );
  }
}

class _TimeDigits extends StatelessWidget {
  final String min, sec;
  const _TimeDigits({required this.min, required this.sec});

  @override
  Widget build(BuildContext context) {
    const unitStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.w800);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          min,
          style: const TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.w900,
            height: .95,
          ),
        ),
        const SizedBox(width: 4),
        const Text('분', style: unitStyle),
        const SizedBox(width: 10),
        Text(
          sec,
          style: const TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.w900,
            height: .95,
          ),
        ),
        const SizedBox(width: 4),
        const Text('초', style: unitStyle),
      ],
    );
  }
}

/// 주차별 막대 차트(월~금) – 하드코딩 데이터
class _WeeklyBarChart extends StatelessWidget {
  const _WeeklyBarChart();

  @override
  Widget build(BuildContext context) {
    // 분 단위 대기시간(예시)
    // 월 6.2, 화 9.1, 수 5.4, 목 6.8, 금 9.2
    final data = [6.2, 9.1, 5.4, 6.8, 9.2];
    final labels = ['월', '화', '수', '목', '금'];
    final days = ['11', '12', '13', '14', '15'];
    final maxVal = 10.0; // 스케일 고정

    return SizedBox(
      height: 240,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(data.length, (i) {
          final v = data[i];
          final h = (v / maxVal) * 150 + 20; // 최소 높이 보정
          final isFri = i == 4;
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // 상단 주석(금요일 강조)
              if (isFri)
                const Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Text(
                    '9분 10초',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else
                const SizedBox(height: 18),
              // 막대
              Container(
                width: 38,
                height: h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [_hyundaiSky, Color(0xFF8BD0F0)],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                labels[i],
                style: TextStyle(
                  color: isFri ? _hyundaiBlue : Colors.black87,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                days[i],
                style: TextStyle(
                  color: isFri ? _hyundaiBlue : Colors.black54,
                  fontSize: 12,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
    );
  }
}

/// 입장/배식 시간 카드 – 단순 좌표 하드코딩
class _InOutCard extends StatelessWidget {
  const _InOutCard();

  @override
  Widget build(BuildContext context) {
    // y축(시간) 표시용
    final yLabels = [
      '13:00',
      '12:50',
      '12:40',
      '12:30',
      '12:20',
      '12:10',
      '12:00',
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: Border.all(color: const Color(0xFFE6ECF1)),
        borderRadius: BorderRadius.circular(24),
      ),
      height: 280,
      child: Stack(
        children: [
          // y축 라인
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(yLabels.length, (i) {
                return Row(
                  children: [
                    Text(
                      yLabels[i],
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black45,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Divider(color: Color(0xFFE6ECF1), thickness: 1),
                    ),
                  ],
                );
              }),
            ),
          ),

          // X축 라벨(월~금)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _DayLabel('월', '11'),
                _DayLabel('화', '12'),
                _DayLabel('수', '13'),
                _DayLabel('목', '14'),
                _DayLabel('금', '15', highlight: true),
              ],
            ),
          ),

          // 막대(입장/배식) – 단순 위치 하드코딩
          // 월
          _pinBar(
            xFraction: .08,
            top: 140,
            height: 46,
            color: _hyundaiSky.withOpacity(.35),
          ),
          // 화
          _pinBar(
            xFraction: .30,
            top: 156,
            height: 44,
            color: _hyundaiSky.withOpacity(.30),
          ),
          // 수
          _pinBar(
            xFraction: .52,
            top: 120,
            height: 52,
            color: _hyundaiSky.withOpacity(.35),
          ),
          // 목
          _pinBar(
            xFraction: .74,
            top: 88,
            height: 60,
            color: _hyundaiSky.withOpacity(.35),
          ),
          // 금(강조: 두 개의 시각 표시)
          _pinBar(xFraction: .96, top: 152, height: 70, color: _hyundaiBlue),
          // 금요일 시간 배지
          const Positioned(right: 4, top: 92, child: _TimeBadge('12:20')),
          const Positioned(
            right: 4,
            bottom: 40,
            child: _TimeBadge('12:11', dark: true),
          ),
        ],
      ),
    );
  }

  /// xFraction: 0.0~1.0 (왼→오), top/height: px
  static Widget _pinBar({
    required double xFraction,
    required double top,
    required double height,
    required Color color,
  }) {
    return Positioned(
      left: 24 + (xFraction * 280),
      top: top,
      child: Container(
        width: 16,
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class _DayLabel extends StatelessWidget {
  final String d, n;
  final bool highlight;
  const _DayLabel(this.d, this.n, {this.highlight = false});

  @override
  Widget build(BuildContext context) {
    final c1 = highlight ? _hyundaiBlue : Colors.black87;
    final c2 = highlight ? _hyundaiBlue : Colors.black54;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          d,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: c1,
          ),
        ),
        Text(n, style: TextStyle(fontSize: 12, color: c2)),
      ],
    );
  }
}

class _TimeBadge extends StatelessWidget {
  final String text;
  final bool dark; // 진한 파랑 배지
  const _TimeBadge(this.text, {this.dark = false});

  @override
  Widget build(BuildContext context) {
    final bg = dark ? _hyundaiBlue : Colors.black;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
