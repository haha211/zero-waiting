import 'package:flutter/material.dart';
import 'my_wait_time_page.dart';

/// 현대 컬러 팔레트 (Primary/Accent)
const _hyundaiBlue = Color(0xFF002C5F);
const _hyundaiSky = Color(0xFF00A0DF);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final nowMonth = DateTime.now().month;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 상단 인사 + 알림
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          color: Colors.black,
                          height: 1.1,
                        ),
                        children: const [
                          TextSpan(
                            text: 'zero waiting',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                          TextSpan(text: '님\n', style: TextStyle(fontSize: 22)),
                          TextSpan(
                            text: '좋은 아침이에요',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const _BellWithBadge(count: 1),
                ],
              ),
              const SizedBox(height: 8),

              // 내가 기다린시간 보러가기 (더미 링크)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/my-wait'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.black87,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('내가 기다린시간 보러가기'),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14),
                    ],
                  ),
                ),
              ),

              // 원형 대기시간 링 + 문구
              const _WaitRing(
                timeLabel: '5분 34초',
                subText: '이번달은 지난달보다 ',
                diffText: '4분 26초 ',
                tailText: '덜 기다렸어요.',
                value: 0.68,
              ),
              const SizedBox(height: 24),

              // 8월 통계
              _SectionHeader(
                title: '${nowMonth}월 통계',
                actionText: '식사기록 더보기',
                onTap: () => Navigator.pushNamed(context, '/my-meals'),
              ),
              const SizedBox(height: 12),
              const _StatsGrid(
                items: [
                  _StatItem(label: '한식 3회'),
                  _StatItem(label: '양식 4회'),
                  _StatItem(label: '중식 2회'),
                  _StatItem(label: '일식 3회'),
                ],
              ),
              const SizedBox(height: 28),

              // 오늘의 추천메뉴
              _SectionHeader(
                title: '오늘의 추천메뉴',
                actionText: '메뉴 더보기',
                onTap: () => Navigator.pushNamed(context, '/cafeteria'),
              ),
              const SizedBox(height: 12),
              const _MenuRecommendationCard(title: '돼지고기 목살 덮밥'),
              const SizedBox(height: 28),

              // 대기시간 Top3
              _SectionHeader(
                title: '대기시간 Top3',
                actionText: '순위 더보기',
                onTap: () => Navigator.pushNamed(context, '/wait-rank'),
              ),
              const SizedBox(height: 8),
              const _Top3Row(
                first: _TopUser(name: 'zero waiting', time: '13분 50초'),
                second: _TopUser(name: 'second person', time: '12분 50초'),
                third: _TopUser(name: 'hahaha hohoho', time: '11분 30초'),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

/// 상단 종 아이콘 + 빨간 배지
class _BellWithBadge extends StatelessWidget {
  final int count;
  const _BellWithBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none_rounded, size: 28),
          color: Colors.black,
          padding: const EdgeInsets.only(left: 8),
        ),
        if (count > 0)
          Positioned(
            right: 6,
            top: 6,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 2),
                ],
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Center(
                child: Text(
                  count.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// 원형 대기시간 링
class _WaitRing extends StatelessWidget {
  final String timeLabel;
  final String subText;
  final String diffText;
  final String tailText;
  final double value; // 0.0 ~ 1.0

  const _WaitRing({
    required this.timeLabel,
    required this.subText,
    required this.diffText,
    required this.tailText,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SizedBox(
            width: 230,
            height: 230,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 바깥 가는 링
                Container(
                  width: 230,
                  height: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.black.withOpacity(.15),
                      width: 2,
                    ),
                  ),
                ),
                // 진행 링
                SizedBox(
                  width: 210,
                  height: 210,
                  child: CircularProgressIndicator(
                    value: value,
                    strokeWidth: 10,
                    strokeCap: StrokeCap.round,
                    color: _hyundaiBlue,
                    backgroundColor: Colors.black.withOpacity(.08),
                  ),
                ),
                // 중앙 텍스트
                Text(
                  timeLabel,
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(color: Colors.black87, fontSize: 16),
            children: [
              TextSpan(text: subText),
              const TextSpan(
                text: '',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              TextSpan(
                text: diffText,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  color: _hyundaiSky,
                ),
              ),
              TextSpan(text: tailText),
            ],
          ),
        ),
      ],
    );
  }
}

/// 섹션 헤더(좌 타이틀, 우 텍스트 버튼)
class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback? onTap;
  const _SectionHeader({
    required this.title,
    required this.actionText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        const Spacer(),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: Colors.black87,
            padding: EdgeInsets.zero,
          ),
          child: Row(
            children: [
              Text(actionText),
              const SizedBox(width: 4),
              const Icon(Icons.arrow_forward_ios_rounded, size: 14),
            ],
          ),
        ),
      ],
    );
  }
}

/// 2x2 원형 썸네일 + 라벨 그리드
class _StatsGrid extends StatelessWidget {
  final List<_StatItem> items;
  const _StatsGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 110,
        crossAxisSpacing: 14,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (_, i) => items[i],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  const _StatItem({required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black12),
            color: Colors.grey.shade100,
          ),
          child: const Icon(Icons.image_outlined, color: Colors.black26),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.black87)),
      ],
    );
  }
}

/// 추천 메뉴 큰 카드
class _MenuRecommendationCard extends StatelessWidget {
  final String title;
  const _MenuRecommendationCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.image_outlined,
                size: 42,
                color: Colors.black26,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
      ],
    );
  }
}

/// Top3 랭킹
class _Top3Row extends StatelessWidget {
  final _TopUser first;
  final _TopUser second;
  final _TopUser third;
  const _Top3Row({
    required this.first,
    required this.second,
    required this.third,
  });

  @override
  Widget build(BuildContext context) {
    // 중앙 1위 강조
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: _RankCard(rank: 2, user: second)),
        const SizedBox(width: 10),
        Expanded(child: _RankCard(rank: 1, user: first, highlight: true)),
        const SizedBox(width: 10),
        Expanded(child: _RankCard(rank: 3, user: third)),
      ],
    );
  }
}

class _TopUser {
  final String name;
  final String time;
  const _TopUser({required this.name, required this.time});
}

class _RankCard extends StatelessWidget {
  final int rank;
  final _TopUser user;
  final bool highlight;
  const _RankCard({
    required this.rank,
    required this.user,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final medalColor = switch (rank) {
      1 => _hyundaiSky,
      2 => Colors.grey.shade500,
      _ => const Color(0xFFB87333), // 동
    };

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black12),
        color: highlight ? _hyundaiBlue.withOpacity(.04) : Colors.white,
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$rank위',
            style: TextStyle(
              fontSize: highlight ? 18 : 16,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${user.name}님',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            user.time,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          Icon(Icons.emoji_events_rounded, color: medalColor, size: 28),
        ],
      ),
    );
  }
}
