import 'package:flutter/material.dart';

/// 현대 컬러
const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class ZeroBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const ZeroBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _labels = ['Menu', 'Meal', 'Home', 'Rank', 'My Page'];
  static const _icons = [
    Icons.restaurant_rounded,
    Icons.assignment_outlined,
    Icons.home_filled,
    Icons.show_chart_outlined,
    Icons.person_outline,
  ];

  Alignment _alignFor(int index) {
    // -1.0, -0.5, 0, 0.5, 1.0
    const positions = [-1.0, -0.5, 0.0, 0.5, 1.0];
    return Alignment(positions[index], 0);
  }

  @override
  Widget build(BuildContext context) {
    final inactive = Colors.grey.shade500;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
        child: SizedBox(
          height: 92,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: Colors.black12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    // 아이콘 + 라벨 Row (비활성 회색, 활성 항목은 숨김)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(5, (i) {
                        final hidden = i == currentIndex;
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => onTap(i),
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 120),
                            opacity: hidden ? 0.0 : 1.0,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(_icons[i], size: 28, color: inactive),
                                  const SizedBox(height: 6),
                                  Text(
                                    _labels[i],
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: inactive,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),

                    // 활성 원형 버튼(중앙/혹은 해당 위치) + Glow
                    AnimatedAlign(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: _alignFor(currentIndex),
                      child: GestureDetector(
                        onTap: () => onTap(currentIndex),
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2B2B2B),
                            shape: BoxShape.circle,
                            boxShadow: [
                              // 옅은 블루 글로우
                              BoxShadow(
                                color: _hyundaiSky.withOpacity(0.35),
                                blurRadius: 16,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              _labels[currentIndex],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
