import '../../domain/entities/health_snapshot.dart';

abstract class AiCoachEvent {}

class GenerateInsightEvent extends AiCoachEvent {
  final HealthSnapshot snapshot;
  GenerateInsightEvent(this.snapshot);
}