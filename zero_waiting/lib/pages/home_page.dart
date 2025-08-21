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
                  _StatItem(
                    label: '한식 3회',
                    asset: 'assets/images/koreafood.jpg',
                  ),
                  _StatItem(
                    label: '양식 4회',
                    asset: 'assets/images/italyfood.jpg',
                  ),
                  _StatItem(
                    label: '중식 2회',
                    asset: 'assets/images/chinafood.jpg',
                  ),
                  _StatItem(
                    label: '일식 3회',
                    asset: 'assets/images/japanfood.jpg',
                  ),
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
              const _MenuRecommendationCard(
                title: '돼지고기 목살 덮밥',
                asset: 'assets/images/forkrice.jpg',
              ),

              const SizedBox(height: 28),

              // 대기시간 Top3
              _SectionHeader(
                title: '대기시간 Top3',
                actionText: '순위 더보기',
                onTap: () => Navigator.pushNamed(context, '/wait-rank'),
              ),
              const SizedBox(height: 8),
              const _Top3Podium(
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

// ── 기존 _StatItem 대체 ─────────────────────────────────────────────
class _StatItem extends StatelessWidget {
  final String label;
  final String asset; // ← 에셋 경로 추가

  const _StatItem({required this.label, required this.asset});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 동그란 썸네일
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black12),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            asset,
            fit: BoxFit.cover,
            errorBuilder:
                (_, __, ___) => const Icon(
                  Icons.image_not_supported_outlined,
                  color: Colors.black26,
                  size: 28,
                ),
          ),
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
  final String asset; // ← 이미지 경로 추가

  const _MenuRecommendationCard({
    required this.title,
    required this.asset,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 이미지 상단 영역
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              asset,
              fit: BoxFit.cover,
              height: 190,
              width: double.infinity,
            ),
          ),
          // 제목 텍스트
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

// 현대 컬러 (이미 상단에 있다면 중복 선언 생략)

class _Top3Podium extends StatelessWidget {
  final _TopUser first;
  final _TopUser second;
  final _TopUser third;
  const _Top3Podium({
    required this.first,
    required this.second,
    required this.third,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2위
          Expanded(
            child: _PodiumTile(
              rank: 2,
              barHeight: 68,
              name: second.name,
              time: second.time,
              gradient: const LinearGradient(
                colors: [Color(0xFFC0C6CF), Color(0xFFE3E6EB)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          const SizedBox(width: 8),
          // 1위 (가운데/가장 큼)
          Expanded(
            child: _PodiumTile(
              rank: 1,
              barHeight: 92,
              name: first.name,
              time: first.time,
              highlight: true,
              gradient: const LinearGradient(
                colors: [_hyundaiBlue, _hyundaiSky],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          const SizedBox(width: 8),
          // 3위
          Expanded(
            child: _PodiumTile(
              rank: 3,
              barHeight: 56,
              name: third.name,
              time: third.time,
              gradient: const LinearGradient(
                colors: [Color(0xFFC88B4A), Color(0xFFEBC6A0)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PodiumTile extends StatelessWidget {
  final int rank;
  final double barHeight; // 포디움 바 높이
  final String name;
  final String time;
  final bool highlight;
  final Gradient gradient;

  const _PodiumTile({
    required this.rank,
    required this.barHeight,
    required this.name,
    required this.time,
    required this.gradient,
    this.highlight = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final medalIcon = switch (rank) {
      1 => Icons.emoji_events_rounded,
      2 => Icons.emoji_events_rounded,
      _ => Icons.emoji_events_rounded,
    };
    final medalColor = switch (rank) {
      1 => _hyundaiSky,
      2 => Colors.grey.shade600,
      _ => const Color(0xFFB87333),
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 메달 & 크라운(1위에만)
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Icon(medalIcon, color: medalColor, size: highlight ? 28 : 24),
            if (highlight)
              const Positioned(
                top: -10,
                child: Icon(
                  Icons.workspace_premium_rounded,
                  size: 20,
                  color: _hyundaiSky,
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        // 이름
        Text(
          '$rank위',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: highlight ? 16 : 15,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '$name님',
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: highlight ? 14 : 13,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          time,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),

        // 포디움 바(그라디언트)
        Container(
          width: double.infinity,
          height: barHeight,
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              if (highlight)
                BoxShadow(
                  color: _hyundaiSky.withOpacity(.35),
                  blurRadius: 10,
                  spreadRadius: 1,
                  offset: const Offset(0, 2),
                ),
            ],
          ),
        ),

        // 하단 라벨 배지
        const SizedBox(height: 8),
        _ChipLabel(
          text: rank == 1 ? 'BEST' : (rank == 2 ? 'SILVER' : 'BRONZE'),
          color: medalColor,
        ),
      ],
    );
  }
}

class _ChipLabel extends StatelessWidget {
  final String text;
  final Color color;
  const _ChipLabel({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withOpacity(.22)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w800,
          fontSize: 11.5,
          letterSpacing: .2,
        ),
      ),
    );
  }
}

/// 기존과 동일
class _TopUser {
  final String name;
  final String time;
  const _TopUser({required this.name, required this.time});
}
