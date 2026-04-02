import '../../domain/entities/optimization_plan.dart';
import '../../../environment/domain/entities/environment_snapshot.dart';
import '../../../health_sync/domain/entities/daily_health_data.dart';

abstract class InsightService {
  Future<OptimizationPlan> generatePersonalizedOptimizationPlan({
    required List<DailyHealthData> last7DaysHealth,
    required List<EnvironmentSnapshot> last7DaysEnvironment,
    String? userPrompt,
  });
}
