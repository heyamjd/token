import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/health_status_notifier.dart';
import '../widgets/health_trend_chart.dart';
import '../widgets/hyper_local_map_card.dart';
import '../widgets/safety_score_card.dart';
import '../widgets/sleep_environment_card.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(healthStatusProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bio-Sync'),
        actions: [
          IconButton(
            tooltip: 'Refresh data',
            onPressed: () {
              ref.read(healthStatusProvider.notifier).refresh();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(healthStatusProvider.notifier).refresh();
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            if (state.errorMessage != null) ...[
              _ErrorBanner(message: state.errorMessage!),
              const SizedBox(height: 12),
            ],
            if (state.currentAlert != null) ...[
              _AlertBanner(message: state.currentAlert!.message),
              const SizedBox(height: 12),
            ],
            SafetyScoreCard(
              score: state.safetyScore,
              aqi: state.currentEnvironment?.aqi ?? 0,
              humidity: state.currentEnvironment?.humidity ?? 0,
            ),
            const SizedBox(height: 12),
            SleepEnvironmentCard(correlationMessage: state.correlationMessage),
            const SizedBox(height: 12),
            HyperLocalMapCard(snapshot: state.currentEnvironment),
            const SizedBox(height: 12),
            HealthTrendChart(data: state.healthHistory),
            if (state.isLoading) ...[
              const SizedBox(height: 14),
              const Center(child: CircularProgressIndicator()),
            ],
          ],
        ),
      ),
    );
  }
}

class _AlertBanner extends StatelessWidget {
  const _AlertBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFEE2E2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFCA5A5)),
      ),
      child: Row(
        children: [
          const Icon(Icons.health_and_safety, color: Color(0xFFB91C1C)),
          const SizedBox(width: 8),
          Expanded(child: Text(message)),
        ],
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF97316)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Color(0xFF9A3412)),
          const SizedBox(width: 8),
          Expanded(child: Text(message)),
        ],
      ),
    );
  }
}
