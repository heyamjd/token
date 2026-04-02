import '../entities/environment_snapshot.dart';
import '../repositories/environment_repository.dart';

class GetEnvironmentSnapshotUseCase {
  GetEnvironmentSnapshotUseCase(this._repository);

  final EnvironmentRepository _repository;

  Future<EnvironmentSnapshot> call() {
    return _repository.fetchCurrentEnvironment();
  }
}
