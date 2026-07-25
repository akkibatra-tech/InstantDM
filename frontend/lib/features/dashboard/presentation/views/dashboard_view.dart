import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Analytics'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.p20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Welcome
              const Text(
                'InstantDM Performance',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Live engagement & conversion tracking',
                style: TextStyle(fontSize: 13, color: AppColors.darkTextSecondary),
              ),
              AppSpacing.gap20,

              // 2x2 Metric KPI Grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.5,
                children: [
                  _buildMetricCard('Total DMs Sent', '1,420', '+18.4%', Icons.send_rounded, AppColors.primary),
                  _buildMetricCard('Leads Captured', '412', '+32.1%', Icons.people_alt_rounded, AppColors.success),
                  _buildMetricCard('Reply Rate', '94.2%', '+2.5%', Icons.reply_all_rounded, Colors.teal),
                  _buildMetricCard('Conversion Rate', '32.4%', '+5.1%', Icons.trending_up_rounded, Colors.orange),
                ],
              ),
              AppSpacing.gap24,

              // Growth Chart (fl_chart)
              const Text('Daily DM & Lead Growth', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              AppSpacing.gap12,
              GlassCard(
                child: Column(
                  children: [
                    SizedBox(
                      height: 180,
                      child: LineChart(
                        LineChartData(
                          gridData: const FlGridData(show: false),
                          titlesData: const FlTitlesData(show: false),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              spots: const [
                                FlSpot(0, 120),
                                FlSpot(1, 180),
                                FlSpot(2, 240),
                                FlSpot(3, 310),
                                FlSpot(4, 290),
                                FlSpot(5, 350),
                                FlSpot(6, 420),
                              ],
                              isCurved: true,
                              color: AppColors.primary,
                              barWidth: 3,
                              belowBarData: BarAreaData(
                                show: true,
                                color: AppColors.primary.withOpacity(0.15),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppSpacing.gap24,

              // Top Keyword Triggers
              const Text('Top Performing Keywords', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              AppSpacing.gap12,
              AppCard(
                child: Column(
                  children: [
                    _buildKeywordRow('FIT', '840 triggers', '36.5% conv'),
                    const Divider(),
                    _buildKeywordRow('DEMO', '420 triggers', '28.1% conv'),
                    const Divider(),
                    _buildKeywordRow('PRICE', '160 triggers', '19.4% conv'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, String change, IconData icon, Color color) {
    return AppCard(
      padding: AppSpacing.p12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: color),
              const Spacer(),
              Text(change, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.success)),
            ],
          ),
          AppSpacing.gap8,
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(fontSize: 11, color: AppColors.darkTextSecondary)),
        ],
      ),
    );
  }

  Widget _buildKeywordRow(String keyword, String triggers, String conv) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(keyword, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
          ),
          AppSpacing.gap12,
          Text(triggers, style: const TextStyle(fontSize: 13, color: AppColors.darkTextSecondary)),
          const Spacer(),
          Text(conv, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.success)),
        ],
      ),
    );
  }
}
