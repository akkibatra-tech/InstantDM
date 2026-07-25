import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/entities/dashboard_metrics_entity.dart';

final dashboardMetricsProvider = FutureProvider<DashboardMetricsEntity>((ref) async {
  // Simulating responsive metric fetch
  await Future.delayed(const Duration(milliseconds: 400));
  return const DashboardMetricsEntity(
    totalPresentations: 12,
    activeSessions: 2,
    engagementRatePercentage: 84.5,
    aiPromptsRemaining: 95,
  );
});
