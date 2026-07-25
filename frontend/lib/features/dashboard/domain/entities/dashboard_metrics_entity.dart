class DashboardMetricsEntity {
  final int totalPresentations;
  final int activeSessions;
  final double engagementRatePercentage;
  final int aiPromptsRemaining;

  const DashboardMetricsEntity({
    required this.totalPresentations,
    required this.activeSessions,
    required this.engagementRatePercentage,
    required this.aiPromptsRemaining,
  });
}
