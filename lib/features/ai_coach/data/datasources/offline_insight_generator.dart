import '../../../dashboard/domain/entities/health_metric.dart';
import '../../domain/entities/health_snapshot.dart';

/// Simple rule-based insights used when Gemini is unavailable.
class OfflineInsightGenerator {
  String generate(HealthSnapshot s, Map<MetricType, double> averages) {
    var summary = 'Your vitals look steady right now.';
    final tips = <String>[];

    if (s.heartRate > 100) {
      summary = 'Your heart rate is above the usual resting range.';
      tips.add('Sit down, breathe slowly for a few minutes, then recheck.');
    } else if (s.heartRate > 0 && s.heartRate < 60) {
      summary = 'Your heart rate is on the low side right now.';
      tips.add('If you feel dizzy or unwell, rest and speak to a doctor.');
    }

    if (s.spo2 > 0 && s.spo2 < 95) {
      tips.add('Blood oxygen is a little low. Take a few deep breaths and '
          'recheck. If it stays low, get medical advice.');
    }

    final hrvAvg = averages[MetricType.hrv];
    if (hrvAvg != null && s.hrv > 0 && s.hrv < hrvAvg * 0.85) {
      tips.add('HRV is below your 7-day average. Prioritise rest and an '
          'earlier night.');
    }

    if (s.temperature > 37.5) {
      tips.add('Body temperature is slightly raised. Drink water and rest.');
    }

    if (s.steps < 3000) {
      tips.add('Steps are low so far today. A 10 minute walk would help.');
    }

    // Always give at least a couple of useful tips
    tips.add('Drink water regularly through the day.');
    tips.add('Take short movement breaks if you sit for long periods.');

    final top = tips.take(3).map((t) => '- $t').join('\n');
    return '$summary\n\n$top';
  }
}