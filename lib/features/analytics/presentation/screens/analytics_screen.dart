import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../l10n/app_localizations.dart';
import '../providers/analytics_provider.dart';
import '../widgets/counter_card.dart';
import '../widgets/metric_list.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analyticsState = ref.watch(analyticsProvider);
    final l10n = AppLocalizations.of(context);

    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(l10n.analytics),
        ),
        child: SafeArea(
          child: _buildContent(context, ref, analyticsState, l10n),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.analytics),
        actions: [
          IconButton(
            icon: const Icon(Icons.date_range),
            onPressed: () {
              // TODO: Show date range picker
            },
          ),
        ],
      ),
      body: _buildContent(context, ref, analyticsState, l10n),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    AnalyticsState state,
    AppLocalizations l10n,
  ) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(state.error!),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(analyticsProvider.notifier).load(),
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(analyticsProvider.notifier).load(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Counters
            Row(
              children: [
                Expanded(
                  child: CounterCard(
                    title: l10n.visits,
                    value: state.counters.visits,
                    icon: Icons.visibility,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CounterCard(
                    title: l10n.visitors,
                    value: state.counters.visitors,
                    icon: Icons.people,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CounterCard(
                    title: l10n.referrers,
                    value: state.counters.referers,
                    icon: Icons.link,
                    color: Theme.of(context).colorScheme.tertiary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Views chart
            Text(
              l10n.overview,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  height: 200,
                  child: state.views.isEmpty
                      ? Center(child: Text(l10n.noData))
                      : LineChart(
                          LineChartData(
                            gridData: FlGridData(
                              show: true,
                              drawVerticalLine: false,
                              horizontalInterval: 1,
                              getDrawingHorizontalLine: (value) => FlLine(
                                color: Theme.of(context)
                                    .colorScheme
                                    .outline
                                    .withValues(alpha: 0.2),
                                strokeWidth: 1,
                              ),
                            ),
                            titlesData: const FlTitlesData(
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              rightTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              topTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                            ),
                            borderData: FlBorderData(show: false),
                            lineBarsData: [
                              LineChartBarData(
                                spots: state.views.asMap().entries.map((e) {
                                  return FlSpot(
                                    e.key.toDouble(),
                                    e.value.visits.toDouble(),
                                  );
                                }).toList(),
                                isCurved: true,
                                color: Theme.of(context).colorScheme.primary,
                                barWidth: 3,
                                isStrokeCapRound: true,
                                dotData: const FlDotData(show: false),
                                belowBarData: BarAreaData(
                                  show: true,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .primary
                                      .withValues(alpha: 0.1),
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Metrics lists
            MetricList(title: l10n.countries, items: state.countries),
            const SizedBox(height: 16),
            MetricList(title: l10n.browsers, items: state.browsers),
            const SizedBox(height: 16),
            MetricList(title: l10n.devices, items: state.devices),
            const SizedBox(height: 16),
            MetricList(title: l10n.referrers, items: state.referrers),
          ],
        ),
      ),
    );
  }
}
