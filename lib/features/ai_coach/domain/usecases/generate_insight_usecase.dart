import '../../../history/domain/entities/health_history.dart';
import '../entities/coach_insight.dart';
import '../entities/health_snapshot.dart';
import '../repositories/ai_coach_repository.dart';

class GenerateInsightUseCase {
  final AiCoachRepository repository;

  GenerateInsightUseCase(this.repository);

  Future<CoachInsight> call(
      HealthSnapshot snapshot,
      List<HealthHistory> history,
      ) =>
      repository.generateInsight(snapshot, history);
}