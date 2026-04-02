class OptimizationPlan {
  const OptimizationPlan({
    required this.generatedAt,
    required this.summary,
    required this.recommendations,
  });

  final DateTime generatedAt;
  final String summary;
  final List<String> recommendations;
}
