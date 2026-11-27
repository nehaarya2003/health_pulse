import '../../../history/domain/entities/health_history.dart';
import '../entities/coach_insight.dart';
import '../entities/health_snapshot.dart';

abstract class AiCoachRepository {
  Future<CoachInsight> generateInsight(
      HealthSnapshot snapshot,
      List<HealthHistory> history,
      );
}