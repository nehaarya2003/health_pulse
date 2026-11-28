import 'package:flutter/foundation.dart';
import '../../../dashboard/domain/entities/health_metric.dart';
import '../../../history/domain/entities/health_history.dart';
import '../../domain/entities/coach_insight.dart';
import '../../domain/entities/health_snapshot.dart';
import '../../domain/repositories/ai_coach_repository.dart';
import '../datasources/gemini_data_source.dart';
import '../datasources/offline_insight_generator.dart';

class AiCoachRepositoryImpl implements AiCoachRepository {
  final GeminiDataSource gemini;
  final OfflineInsightGenerator offline;

  AiCoachRepositoryImpl(this.gemini, this.offline);

  @override
  Future<CoachInsight> generateInsight(
      HealthSnapshot snapshot,
      List<HealthHistory> history,
      ) async {
    final averages = {for (final h in history) h.type: h.average};
    String reason;

    if (gemini.isConfigured) {
      try {
        final text = await gemini.generate(_buildPrompt(snapshot, averages));
        return CoachInsight(
          text: text,
          generatedAt: DateTime.now(),
          source: InsightSource.gemini,
        );
      } catch (e) {
        // Log only the error type, never the message or key
        debugPrint('Gemini failed: ${e.runtimeType}');
        reason = 'Gemini request failed, showing an offline insight.';
      }
    } else {
      reason = 'No Gemini API key set, showing an offline insight.';
    }

    return CoachInsight(
      text: offline.generate(snapshot, averages),
      generatedAt: DateTime.now(),
      source: InsightSource.offline,
      fallbackReason: reason,
    );
  }

  String _buildPrompt(
      HealthSnapshot s,
      Map<MetricType, double> avg,
      ) {
    String a(MetricType t, {int decimals = 0}) =>
        avg[t]?.toStringAsFixed(decimals) ?? 'n/a';

    return '''
Wearable readings (simulated demo data):

Right now:
- Heart rate: ${s.heartRate.toStringAsFixed(0)} bpm
- SpO2: ${s.spo2.toStringAsFixed(0)} %
- HRV: ${s.hrv.toStringAsFixed(0)} ms
- Steps today: ${s.steps.toStringAsFixed(0)}
- Body temperature: ${s.temperature.toStringAsFixed(1)} C

7-day averages:
- Heart rate: ${a(MetricType.heartRate)} bpm
- SpO2: ${a(MetricType.spo2)} %
- HRV: ${a(MetricType.hrv)} ms
- Steps per day: ${a(MetricType.steps)}

Write, in under 90 words:
1. One sentence summarising how the user is doing compared with their week.
2. Three short, practical tips for the rest of today, each starting with "- ".
3. One short line on what to keep an eye on.

Use plain text only, no markdown symbols other than the leading "- ".
Do not diagnose anything. If a value looks concerning, suggest speaking to a doctor.
''';
  }
}