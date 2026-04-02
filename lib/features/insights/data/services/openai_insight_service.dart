import 'package:dio/dio.dart';

import '../../../../app/config/app_config.dart';
import '../../../environment/domain/entities/environment_snapshot.dart';
import '../../../health_sync/domain/entities/daily_health_data.dart';
import '../../domain/entities/optimization_plan.dart';
import 'insight_service.dart';

class OpenAiInsightService implements InsightService {
  OpenAiInsightService({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<OptimizationPlan> generatePersonalizedOptimizationPlan({
    required List<DailyHealthData> last7DaysHealth,
    required List<EnvironmentSnapshot> last7DaysEnvironment,
    String? userPrompt,
  }) async {
    if (!AppConfig.hasOpenAiApiKey) {
      return _heuristicPlan(last7DaysHealth, last7DaysEnvironment);
    }

    final prompt = _buildPrompt(
      healthHistory: last7DaysHealth,
      environmentHistory: last7DaysEnvironment,
      userPrompt: userPrompt,
    );

    final response = await _dio.post<Map<String, dynamic>>(
      'https://api.openai.com/v1/chat/completions',
      options: Options(
        headers: {'Authorization': 'Bearer ${AppConfig.openAiApiKey}'},
      ),
      data: {
        'model': 'gpt-4.1-mini',
        'temperature': 0.3,
        'messages': [
          {
            'role': 'system',
            'content':
                'You are a preventive health coach. Return concise, actionable recommendations.',
          },
          {'role': 'user', 'content': prompt},
        ],
      },
    );

    final content = _extractMessageContent(response.data);
    final recommendations = _toRecommendations(content);

    return OptimizationPlan(
      generatedAt: DateTime.now(),
      summary: recommendations.isEmpty
          ? 'Optimization plan generated.'
          : recommendations.first,
      recommendations: recommendations,
    );
  }

  OptimizationPlan _heuristicPlan(
    List<DailyHealthData> health,
    List<EnvironmentSnapshot> environment,
  ) {
    final avgSleep = health.isEmpty
        ? 0.0
        : health.map((e) => e.sleepHours).reduce((a, b) => a + b) /
              health.length;
    final avgAqi = environment.isEmpty
        ? 0.0
        : environment.map((e) => e.aqi).reduce((a, b) => a + b) /
              environment.length;

    return OptimizationPlan(
      generatedAt: DateTime.now(),
      summary: 'Data-driven baseline plan generated locally.',
      recommendations: [
        if (avgAqi > 100)
          'Shift outdoor exercise to low-pollution windows and use a mask when AQI spikes.',
        if (avgSleep < 7)
          'Target a 30-minute earlier bedtime for 5 days this week.',
        'Prioritize hydration and low-intensity cardio on high humidity days.',
      ],
    );
  }

  String _buildPrompt({
    required List<DailyHealthData> healthHistory,
    required List<EnvironmentSnapshot> environmentHistory,
    String? userPrompt,
  }) {
    return '''
Generate a personalized optimization plan for the next 7 days.

Health data (last 7 days):
${healthHistory.map((e) => 'day=${e.day.toIso8601String()}, steps=${e.steps}, sleepHours=${e.sleepHours.toStringAsFixed(2)}, avgHeartRate=${e.averageHeartRate.toStringAsFixed(1)}, restingHeartRate=${e.restingHeartRate.toStringAsFixed(1)}').join('\n')}

Environmental data (last 7 days):
${environmentHistory.map((e) => 'day=${e.observedAt.toIso8601String()}, aqi=${e.aqi}, humidity=${e.humidity.toStringAsFixed(1)}, safetyScore=${e.safetyScore}').join('\n')}

User context:
${userPrompt ?? 'No additional context provided.'}

Return 3 to 5 short recommendations.
''';
  }

  String _extractMessageContent(Map<String, dynamic>? payload) {
    final choices = payload?['choices'];
    if (choices is List && choices.isNotEmpty) {
      final firstChoice = choices.first;
      if (firstChoice is Map<String, dynamic>) {
        final message = firstChoice['message'];
        if (message is Map<String, dynamic>) {
          final content = message['content'];
          if (content is String) {
            return content;
          }
        }
      }
    }

    return '';
  }

  List<String> _toRecommendations(String content) {
    if (content.trim().isEmpty) {
      return const [
        'Maintain your current routine and monitor AQI trends daily.',
      ];
    }

    return content
        .split('\n')
        .map((line) => line.replaceFirst(RegExp(r'^[-*0-9.\s]+'), '').trim())
        .where((line) => line.isNotEmpty)
        .toList(growable: false);
  }
}
