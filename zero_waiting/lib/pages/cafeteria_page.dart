// import 'package:flutter/material.dart';

// const _hyundaiBlue = Color(0xFF002C5F);
// const _hyundaiSky = Color(0xFF00A0DF);

// class CafeteriaPage extends StatelessWidget {
//   const CafeteriaPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final daysKo = ['일', '월', '화', '수', '목', '금', '토'];
//     final daysNo = ['10', '11', '12', '13', '14', '15', '16'];
//     final selected = 3; // 수(13일) 선택 상태 하드코딩

//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         centerTitle: true,
//         title: const Text(
//           '현대부트점',
//           style: TextStyle(fontWeight: FontWeight.w800),
//         ),
//       ),
//       body: SafeArea(
//         child: ListView(
//           padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
//           children: [
//             // 날짜 스트립
//             _DateStrip(daysKo: daysKo, daysNo: daysNo, selected: selected),
//             const SizedBox(height: 12),
//             // 메뉴 카드 2열 그리드
//             GridView.count(
//               crossAxisCount: 2,
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               crossAxisSpacing: 14,
//               mainAxisSpacing: 18,
//               childAspectRatio: 0.72,
//               children: const [
//                 _MenuCard(
//                   lineLabel: '1 Line',
//                   title: '알리오올리오',
//                   waitMin: 10,
//                   status: _MenuStatus.crowded,
//                   imagePath: 'assets/images/pasta.jpg',
//                 ),
//                 _MenuCard(
//                   lineLabel: '2 Line',
//                   title: '돼지목살덮밥',
//                   waitMin: 7,
//                   status: _MenuStatus.normal,
//                   imagePath: 'assets/images/forkrice.jpg',
//                 ),
//                 _MenuCard(
//                   lineLabel: '3 Line',
//                   title: '판메밀국수&모듬카츠',
//                   waitMin: 4,
//                   status: _MenuStatus.smooth,
//                   imagePath: 'assets/images/soba_katsu.jpg',
//                 ),
//                 _MenuCard(
//                   lineLabel: '4 Line',
//                   title: '눈꽃치즈떡볶이&꼬치어묵',
//                   waitMin: 7,
//                   status: _MenuStatus.normal,
//                   imagePath: 'assets/images/tteokbokki.jpeg',
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// 날짜 스트립(가운데 선택 강조 + 블루 언더라인)
// class _DateStrip extends StatelessWidget {
//   final List<String> daysKo;
//   final List<String> daysNo;
//   final int selected;
//   const _DateStrip({
//     required this.daysKo,
//     required this.daysNo,
//     required this.selected,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: List.generate(daysKo.length, (i) {
//             final sel = i == selected;
//             return Column(
//               children: [
//                 Text(
//                   daysKo[i],
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: sel ? FontWeight.w800 : FontWeight.w600,
//                     color: sel ? Colors.black : Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   daysNo[i],
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: sel ? _hyundaiBlue : Colors.black54,
//                     fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
//                   ),
//                 ),
//               ],
//             );
//           }),
//         ),
//         const SizedBox(height: 8),
//         // 얇은 블루 라인 + 양끝 화살표 느낌
//         Stack(
//           children: [
//             Container(height: 1, color: const Color(0xFFD8E6F2)),
//             Align(
//               alignment: Alignment.center,
//               child: Container(height: 2, width: 160, color: _hyundaiSky),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// enum _MenuStatus { crowded, normal, smooth }

// class _MenuCard extends StatelessWidget {
//   final String lineLabel;
//   final String title;
//   final int waitMin;
//   final _MenuStatus status;
//   final String imagePath; // ✅ 추가

//   const _MenuCard({
//     required this.lineLabel,
//     required this.title,
//     required this.waitMin,
//     required this.status,
//     required this.imagePath, // ✅ 추가
//   });

//   @override
//   Widget build(BuildContext context) {
//     final statusTuple = switch (status) {
//       _MenuStatus.crowded => ('혼잡', const Color(0xFFFF7B92)),
//       _MenuStatus.normal => ('보통', const Color(0xFF4CAF50)),
//       _MenuStatus.smooth => ('원활', _hyundaiSky),
//     };

//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: Colors.black12),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [
//           BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
//         ],
//       ),
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               lineLabel,
//               style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
//             ),
//             const SizedBox(height: 10),

//             // ✅ 이미지 (에셋)
//             AspectRatio(
//               aspectRatio: 16 / 10,
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.black12),
//                   ),
//                   child: Image.asset(
//                     imagePath,
//                     fit: BoxFit.cover,
//                     errorBuilder:
//                         (_, __, ___) => const Center(
//                           child: Icon(
//                             Icons.image_not_supported_outlined,
//                             color: Colors.black26,
//                             size: 36,
//                           ),
//                         ),
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 10),

//             // 메뉴명
//             Center(
//               child: Text(
//                 title,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 13.5, color: Colors.black87),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             const Spacer(),

//             // 예상 대기시간
//             Row(
//               children: [
//                 const Text(
//                   '예상 대기시간  ',
//                   style: TextStyle(fontSize: 12.5, color: Colors.black87),
//                 ),
//                 Text(
//                   '$waitMin분',
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w900,
//                     color: Colors.black,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),

//             // 배지들
//             Row(
//               children: [
//                 _Badge(
//                   text: statusTuple.$1,
//                   bg: statusTuple.$2.withOpacity(.12),
//                   fg: statusTuple.$2,
//                 ),
//                 const SizedBox(width: 8),
//                 _Badge(
//                   text: '상세보기',
//                   bg: const Color(0xFFF2EEF8),
//                   fg: const Color(0xFF8B7EC8),
//                   onTap: () => Navigator.pushNamed(context, '/menu-detail'),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _Badge extends StatelessWidget {
//   final String text;
//   final Color bg;
//   final Color fg;
//   final VoidCallback? onTap;

//   const _Badge({
//     required this.text,
//     required this.bg,
//     required this.fg,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final child = Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: bg,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: fg,
//           fontWeight: FontWeight.w700,
//           fontSize: 12.5,
//         ),
//       ),
//     );
//     return onTap == null ? child : GestureDetector(onTap: onTap, child: child);
//   }
// }
import 'package:flutter/material.dart';

const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class CafeteriaPage extends StatelessWidget {
  const CafeteriaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final daysKo = ['일', '월', '화', '수', '목', '금', '토'];
    final daysNo = ['10', '11', '12', '13', '14', '15', '16'];
    final selected = 3; // 수(13일) 선택 상태 하드코딩

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          '현대부트점',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: [
            // 날짜 스트립
            _DateStrip(daysKo: daysKo, daysNo: daysNo, selected: selected),
            const SizedBox(height: 12),
            // 메뉴 카드 2열 그리드
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 14,
              mainAxisSpacing: 18,
              childAspectRatio: 0.72,
              children: const [
                _MenuCard(
                  lineLabel: '1 Line',
                  title: '알리오올리오',
                  waitMin: 10,
                  status: _MenuStatus.crowded,
                  imagePath: 'assets/images/pasta.jpg',
                ),
                _MenuCard(
                  lineLabel: '2 Line',
                  title: '돼지목살덮밥',
                  waitMin: 7,
                  status: _MenuStatus.normal,
                  imagePath: 'assets/images/forkrice.jpg',
                ),
                _MenuCard(
                  lineLabel: '3 Line',
                  title: '판메밀국수&모듬카츠',
                  waitMin: 4,
                  status: _MenuStatus.smooth,
                  imagePath: 'assets/images/soba_katsu.jpg',
                ),
                _MenuCard(
                  lineLabel: '4 Line',
                  title: '눈꽃치즈떡볶이&꼬치어묵',
                  waitMin: 7,
                  status: _MenuStatus.normal,
                  imagePath: 'assets/images/tteokbokki.jpeg',
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

/// 날짜 스트립(가운데 선택 강조 + 블루 언더라인)
class _DateStrip extends StatelessWidget {
  final List<String> daysKo;
  final List<String> daysNo;
  final int selected;
  const _DateStrip({
    required this.daysKo,
    required this.daysNo,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(daysKo.length, (i) {
            final sel = i == selected;
            return Column(
              children: [
                Text(
                  daysKo[i],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: sel ? FontWeight.w800 : FontWeight.w600,
                    color: sel ? Colors.black : Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  daysNo[i],
                  style: TextStyle(
                    fontSize: 12,
                    color: sel ? _hyundaiBlue : Colors.black54,
                    fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ],
            );
          }),
        ),
        const SizedBox(height: 8),
        // 얇은 블루 라인 + 양끝 화살표 느낌
        Stack(
          children: [
            Container(height: 1, color: const Color(0xFFD8E6F2)),
            Align(
              alignment: Alignment.center,
              child: Container(height: 2, width: 160, color: _hyundaiSky),
            ),
          ],
        ),
      ],
    );
  }
}

enum _MenuStatus { crowded, normal, smooth }

class _MenuCard extends StatelessWidget {
  final String lineLabel;
  final String title;
  final int waitMin;
  final _MenuStatus status;
  final String imagePath; // ✅ 이미지 경로

  const _MenuCard({
    required this.lineLabel,
    required this.title,
    required this.waitMin,
    required this.status,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final statusTuple = switch (status) {
      _MenuStatus.crowded => ('혼잡', const Color(0xFFFF7B92)),
      _MenuStatus.normal => ('보통', const Color(0xFF4CAF50)),
      _MenuStatus.smooth => ('원활', _hyundaiSky),
    };

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              lineLabel,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),

            // 이미지
            AspectRatio(
              aspectRatio: 16 / 10,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, __, ___) => const Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: Colors.black26,
                            size: 36,
                          ),
                        ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // 메뉴명
            Center(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13.5, color: Colors.black87),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Spacer(),

            // 예상 대기시간
            Row(
              children: [
                const Text(
                  '예상 대기시간  ',
                  style: TextStyle(fontSize: 12.5, color: Colors.black87),
                ),
                Text(
                  '$waitMin분',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // 배지들
            Row(
              children: [
                _Badge(
                  text: statusTuple.$1,
                  bg: statusTuple.$2.withOpacity(.12),
                  fg: statusTuple.$2,
                ),
                const SizedBox(width: 8),
                // ✅ 상세보기: detail로 실제 값 전달
                _Badge(
                  text: '상세보기',
                  bg: const Color(0xFFF2EEF8),
                  fg: const Color(0xFF8B7EC8),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/menu-detail',
                      arguments: {
                        'title': title,
                        'lineLabel': lineLabel,
                        'waitMin': waitMin,
                        'status': statusTuple.$1, // '혼잡' | '보통' | '원활'
                        'imagePath': imagePath,
                        // 선택: 구성/영양 커스텀값을 여기서도 넘길 수 있음
                        // 'compositionItems': [...],
                        // 'nutrition': {'탄수화물':'...', '단백질':'...', '지방':'...', '칼로리':'...'},
                      },
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;
  final VoidCallback? onTap;

  const _Badge({
    required this.text,
    required this.bg,
    required this.fg,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final child = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontWeight: FontWeight.w700,
          fontSize: 12.5,
        ),
      ),
    );
    return onTap == null ? child : GestureDetector(onTap: onTap, child: child);
  }
}
