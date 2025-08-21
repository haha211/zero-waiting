import 'package:flutter/material.dart';

const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class NfcSelectPage extends StatelessWidget {
  const NfcSelectPage({super.key});

  @override
  Widget build(BuildContext context) {
    // MenuDetailPage 에서 pushNamed(arguments: {...})로 전달한 값들
    final args = (ModalRoute.of(context)?.settings.arguments ?? {}) as Map;

    final String title = (args['title'] ?? '메뉴') as String;
    final String lineLabel = (args['lineLabel'] ?? '1LINE') as String;
    final int waitMin = (args['waitMin'] ?? 0) as int;
    final String imagePath =
        (args['imagePath'] ?? 'assets/images/forkrice.jpg') as String;
    final String status = (args['status'] ?? '원활') as String;

    // 선택적으로 넘길 수 있는 대기 인원; 없으면 간단 계산(이전 데이터 기반 추정치)
    final int queueCount =
        (args['queueCount'] as int?) ??
        (waitMin * 3 +
            (status == '혼잡'
                ? 8
                : status == '보통'
                ? 4
                : 2));

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          '선택완료',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const SizedBox(height: 8),
            // 이미지 카드
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    border: Border.all(color: Colors.black26),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, __, ___) => const Center(
                          child: Icon(
                            Icons.image_outlined,
                            size: 40,
                            color: Colors.black26,
                          ),
                        ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // 메뉴명
            Center(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(height: 22),

            // 상세 정보 카드
            _InfoBlock(
              children: [
                _KVRow(left: '배식 라인', right: lineLabel.toUpperCase()),
                const Divider(height: 28),
                _KVRow(left: '예상 대기시간', right: '${waitMin}분 00초'),
                const Divider(height: 28),
                _KVRow(left: '대기인원', right: '${queueCount}명'),
              ],
            ),

            const SizedBox(height: 28),

            // 상태 배지 (원활/보통/혼잡)
            Align(
              alignment: Alignment.center,
              child: _StatusChip(status: status),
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
              Navigator.pushReplacementNamed(
                context,
                '/nfc-end',
                arguments: {
                  'title': title,
                  'lineLabel': lineLabel,
                  'waitMin': waitMin,
                  'status': status,
                  'imagePath': imagePath,
                  'queueCount': queueCount,
                },
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              elevation: 0,
              textStyle: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.2,
              ),
            ),
            child: const Text('메뉴 내역 확인'),
          ),
        ),
      ),
    );
  }
}

/// 정보 카드 레이아웃
class _InfoBlock extends StatelessWidget {
  final List<Widget> children;
  const _InfoBlock({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFDFE),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(children: children),
    );
  }
}

/// 좌/우 Key-Value 한 줄
class _KVRow extends StatelessWidget {
  final String left;
  final String right;
  const _KVRow({required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            left,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
        Text(
          right,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }
}

/// 상태 배지 (현대톤)
class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (status) {
      '혼잡' => (
        const Color(0xFFFF7B92).withOpacity(.12),
        const Color(0xFFFF7B92),
      ),
      '보통' => (
        const Color(0xFF4CAF50).withOpacity(.12),
        const Color(0xFF4CAF50),
      ),
      _ => (_hyundaiSky.withOpacity(.12), _hyundaiSky),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: fg.withOpacity(.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: fg),
          const SizedBox(width: 6),
          Text(
            status,
            style: TextStyle(color: fg, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
