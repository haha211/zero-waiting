import 'package:flutter/material.dart';

const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class NfcEndPage extends StatelessWidget {
  const NfcEndPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments ?? {}) as Map;

    final String title = (args['title'] ?? '메뉴') as String;
    final String lineLabel = (args['lineLabel'] ?? '1LINE') as String;
    final int waitMin = (args['waitMin'] ?? 0) as int;

    // 초 값이 넘어오지 않으면 30초로 보여주기(프리토타입)
    final int waitSec = (args['waitSec'] as int?) ?? 30;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          '배식완료',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            const SizedBox(height: 8),

            // 섹션 타이틀
            const Text(
              '총 대기시간',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),

            // 큰 타이머
            _BigTime(min: waitMin, sec: waitSec),

            const SizedBox(height: 28),

            // 정보 2열
            _InfoTable(
              rows: const [
                ('배식 메뉴', null), // 값은 아래에서 치환
                ('배식 라인', null),
              ],
              values: [title, lineLabel],
            ),

            const SizedBox(height: 48),

            // 메시지
            const Text(
              '즐거운 점심 되세요~',
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),

      // 하단 CTA
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: SizedBox(
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              // 네비게이션 바가 있는 루트(홈 쉘)로 이동 + Meal 탭(index=1) 선택
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/home', // ← 네비게이션 바 포함된 루트 라우트 이름
                (route) => false,
                arguments: {'tab': 1}, // ← Meal 탭 인덱스
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              textStyle: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            child: const Text('내 대기시간 확인하기'),
          ),
        ),
      ),
    );
  }
}

/// 큰 시간 표시(분/초)
class _BigTime extends StatelessWidget {
  final int min;
  final int sec;
  const _BigTime({required this.min, required this.sec});

  @override
  Widget build(BuildContext context) {
    TextStyle numStyle(double s) =>
        TextStyle(fontSize: s, fontWeight: FontWeight.w900, height: 1.0);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text('$min', style: numStyle(96), textAlign: TextAlign.center),
        const SizedBox(width: 6),
        const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Text(
            '분',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 22),
        Text(
          '${sec.toString().padLeft(2, '0')}',
          style: numStyle(96),
          textAlign: TextAlign.center,
        ),
        const SizedBox(width: 6),
        const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Text(
            '초',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}

/// 좌 라벨 / 우 값 2행 테이블
class _InfoTable extends StatelessWidget {
  final List<(String, TextStyle?)> rows; // (label, labelStyle?)
  final List<String> values; // 오른쪽 값
  const _InfoTable({required this.rows, required this.values});

  @override
  Widget build(BuildContext context) {
    final cardsBg = const Color(0xFFFEFDFE);

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 6),
      decoration: BoxDecoration(
        color: cardsBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: List.generate(rows.length, (i) {
          final (label, style) = rows[i];
          final value = values[i];
          return Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style:
                          style ??
                          const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              if (i != rows.length - 1) const Divider(height: 28),
            ],
          );
        }),
      ),
    );
  }
}
