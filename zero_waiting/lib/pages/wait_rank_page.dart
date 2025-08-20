import 'package:flutter/material.dart';

class WaitRankPage extends StatelessWidget {
  const WaitRankPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        title: const Text(
          '대기 시간 순위',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.help_outline_rounded),
          ),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.expand_more,
              size: 18,
              color: Colors.black87,
            ),
            label: const Text(
              '8월 1일  ~  8월 31일',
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
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            const _SectionTitle('이번달 순위'),
            const SizedBox(height: 10),
            _RankCard(
              columns: const ['순위', '닉네임', '평균 대기시간'],
              rows: const [
                _RankRowData(
                  rank: '1등',
                  name: 'ZERO WAITING',
                  time: '13m 50s',
                  bold: true,
                ),
                _RankRowData(
                  rank: '2등',
                  name: 'ONE WAITING',
                  time: '13m 29s',
                  bold: true,
                ),
                _RankRowData(
                  rank: '3등',
                  name: 'TWO WAITING',
                  time: '12m 58s',
                  bold: true,
                ),
              ],
              footerWidget: const _Ellipsis(),
              tailRows: const [
                _RankRowData(rank: '887', name: '887 WAITING', time: '3m 48s'),
                _RankRowData(rank: '888', name: '888 WAITING', time: '2m 48s'),
                _RankRowData(rank: '889', name: '889 WAITING', time: '1m 38s'),
              ],
            ),
            const SizedBox(height: 18),

            const _SectionTitle('나의 순위'),
            const SizedBox(height: 10),
            const _SingleCardRow(
              row: _RankRowData(
                rank: '1등',
                name: 'ZERO WAITING',
                time: '13m 50s',
                bold: true,
              ),
            ),
            const SizedBox(height: 18),

            const _SectionTitle('지난달 순위'),
            const SizedBox(height: 10),
            _RankCard(
              columns: const ['순위', '닉네임', '평균 대기시간'],
              rows: const [
                _RankRowData(
                  rank: '1등',
                  name: 'ZERO WAITING',
                  time: '15m 50s',
                  bold: true,
                ),
                _RankRowData(
                  rank: '2등',
                  name: 'TWO WAITING',
                  time: '14m 20s',
                  bold: true,
                ),
                _RankRowData(
                  rank: '3등',
                  name: 'ONCE WAITING',
                  time: '12m 55s',
                  bold: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ───────── Sub widgets ─────────

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
    );
  }
}

class _Ellipsis extends StatelessWidget {
  const _Ellipsis();

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: 8,
      height: 8,
      margin: const EdgeInsets.symmetric(vertical: 3),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black26,
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(children: [dot, dot, dot]),
    );
  }
}

class _SingleCardRow extends StatelessWidget {
  final _RankRowData row;
  const _SingleCardRow({required this.row});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
        ],
      ),
      child: _RankRow(row: row, dense: true),
    );
  }
}

class _RankCard extends StatelessWidget {
  final List<String> columns; // ['순위','닉네임','평균 대기시간']
  final List<_RankRowData> rows; // 상단 1~3등
  final Widget? footerWidget; // ... 점 3개 등
  final List<_RankRowData>? tailRows; // 하단 몇 개

  const _RankCard({
    required this.columns,
    required this.rows,
    this.footerWidget,
    this.tailRows,
  });

  @override
  Widget build(BuildContext context) {
    final headerStyle = TextStyle(
      fontSize: 13,
      color: Colors.black87.withOpacity(.85),
      fontWeight: FontWeight.w700,
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
        ],
      ),
      child: Column(
        children: [
          // 헤더
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
            child: Row(
              children: [
                SizedBox(
                  width: 56,
                  child: Text(columns[0], style: headerStyle),
                ),
                Expanded(child: Text(columns[1], style: headerStyle)),
                SizedBox(
                  width: 86,
                  child: Text(
                    columns[2],
                    style: headerStyle,
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE6E6E6)),

          // 상단 rows
          ...rows.map((e) => _RankRow(row: e)).toList(),

          if (footerWidget != null) footerWidget!,

          // 하단 rows(있으면)
          ...?tailRows?.map((e) => _RankRow(row: e)).toList(),
        ],
      ),
    );
  }
}

class _RankRowData {
  final String rank;
  final String name;
  final String time;
  final bool bold;

  const _RankRowData({
    required this.rank,
    required this.name,
    required this.time,
    this.bold = false,
  });
}

class _RankRow extends StatelessWidget {
  final _RankRowData row;
  final bool dense;
  const _RankRow({required this.row, this.dense = false});

  @override
  Widget build(BuildContext context) {
    final nameStyle = TextStyle(
      fontSize: dense ? 16 : 18,
      fontWeight: row.bold ? FontWeight.w900 : FontWeight.w700,
      letterSpacing: -0.2,
    );
    final rankStyle = TextStyle(
      fontSize: dense ? 16 : 18,
      fontWeight: FontWeight.w800,
    );
    final timeStyle = TextStyle(
      fontSize: dense ? 15 : 16,
      fontWeight: FontWeight.w800,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      child: Row(
        children: [
          SizedBox(width: 56, child: Text(row.rank, style: rankStyle)),
          Expanded(
            child: Text(
              '${row.name}님',
              style: nameStyle,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(
            width: 86,
            child: Text(row.time, style: timeStyle, textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}
