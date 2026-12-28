import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'appstore.dart';
import 'extras.dart';
import 'main.dart';

/// APNA ASLI DATA YAHAN BHARO, tabhi saal-wise graph dikhega.
/// Format: ('2023', 12), ('2024', 30),
const appsPerYear = <(String, int)>[];

const _colors = [Color(0xFF6C63FF), Color(0xFF06B6D4), Color(0xFFF59E0B), Color(0xFF10B981), Color(0xFFEC4899), Color(0xFF8B5CF6), Color(0xFF94A3B8)];

class InsightsSection extends StatefulWidget {
  const InsightsSection({super.key});
  @override
  State<InsightsSection> createState() => _InsightsState();
}

class _InsightsState extends State<InsightsSection> {
  int touched = -1;

  Widget _card(String title, String sub, Widget child) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: deco(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: t(18, w: FontWeight.w800)),
          Text(sub, style: t(13, c: C.muted)),
          const SizedBox(height: 20),
          child,
        ]),
      );

  Widget _bars(List<(String, double, String)> data) => SizedBox(
        height: 220,
        child: BarChart(BarChartData(
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            leftTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 44,
                getTitlesWidget: (v, meta) => Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('${data[v.toInt()].$1}\n${data[v.toInt()].$3}', textAlign: TextAlign.center, style: t(11, w: FontWeight.w700, h: 1.3)),
                ),
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < data.length; i++)
              BarChartGroupData(x: i, barRods: [BarChartRodData(toY: data[i].$2, width: 28, color: _colors[i % _colors.length], borderRadius: BorderRadius.circular(8))]),
          ],
        )),
      );

  Widget _pie() {
    final count = <String, int>{};
    for (final a in allApps) {
      count.update(catOf(a), (v) => v + 1, ifAbsent: () => 1);
    }
    final items = count.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final sel = touched >= 0 && touched < items.length ? items[touched] : null;
    return Column(children: [
      SizedBox(
        height: 240,
        child: Stack(alignment: Alignment.center, children: [
          PieChart(PieChartData(
            centerSpaceRadius: 66,
            sectionsSpace: 3,
            pieTouchData: PieTouchData(touchCallback: (event, res) {
              final i = res?.touchedSection?.touchedSectionIndex ?? -1;
              if (i >= 0 && i != touched) setState(() => touched = i);
            }),
            sections: [
              for (var i = 0; i < items.length; i++)
                PieChartSectionData(value: items[i].value.toDouble(), color: _colors[i % _colors.length], radius: touched == i ? 48 : 38, showTitle: false),
            ],
          )),
          IgnorePointer(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('${sel?.value ?? allApps.length}', style: t(30, w: FontWeight.w900)),
              Text(sel?.key ?? 'projects', style: t(12, c: C.muted)),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      Wrap(spacing: 14, runSpacing: 8, alignment: WrapAlignment.center, children: [
        for (var i = 0; i < items.length; i++)
          InkWell(
            onTap: () => setState(() => touched = i),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.circle, size: 10, color: _colors[i % _colors.length]),
              const SizedBox(width: 6),
              Text('${items[i].key} (${items[i].value})', style: t(12.5, w: FontWeight.w600)),
            ]),
          ),
      ]),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final m = isMobile(context);
    final domain = _card('Projects by domain', 'Tap a slice to see the count', _pie());
    final side = Column(children: [
      _card('Experience', 'Years by technology',
          _bars(const [('Flutter', 4.7, '4.7+ yrs'), ('Android', 3, '3+ yrs'), ('React Native', 2, '2+ yrs')])),
      _card('Store releases', 'Apps listed on this site',
          _bars([('Google Play', playApps.length.toDouble(), '${playApps.length}'), ('App Store', appStoreApps.length.toDouble(), '${appStoreApps.length}')])),
    ]);
    return Padding(
      padding: EdgeInsets.only(top: m ? 44 : 80),
      child: Column(children: [
        SectionTitle('Insights'), // ignore: prefer_const_constructors
        const SizedBox(height: 12),
        if (appsPerYear.isNotEmpty)
          _card('Year by year', 'Apps delivered each year', _bars([for (final y in appsPerYear) (y.$1, y.$2.toDouble(), '${y.$2}')])),
        if (m) ...[domain, side]
        else Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: domain),
          const SizedBox(width: 16),
          Expanded(child: side),
        ]),
      ]),
    );
  }
}
