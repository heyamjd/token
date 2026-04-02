import '../entities/daily_health_data.dart';
import '../repositories/health_repository.dart';

class FetchDailyHealthDataUseCase {
  FetchDailyHealthDataUseCase(this._repository);

  final HealthRepository _repository;

  Future<DailyHealthData> call(DateTime day) {
    return _repository.fetchDailyHealthData(day: day);
  }
}
