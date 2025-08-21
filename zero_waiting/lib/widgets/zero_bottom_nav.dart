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

  @override
  Widget build(BuildContext context) {
    final inactive = Colors.grey.shade500;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
        child: SizedBox(
          height: 64, // 🔹 기존 92 → 얇게 줄임
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.black12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (i) {
                final isActive = i == currentIndex;

                // Home만 특별한 동그라미 버튼
                if (i == 2) {
                  return GestureDetector(
                    onTap: () => onTap(i),
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B2B2B),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _hyundaiSky.withOpacity(0.35),
                            blurRadius: 12,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.home_filled,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  );
                }

                // 나머지는 아이콘 + 라벨
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _icons[i],
                        size: 26,
                        color: isActive ? Colors.black : inactive,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _labels[i],
                        style: TextStyle(
                          fontSize: 12,
                          color: isActive ? Colors.black : inactive,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
