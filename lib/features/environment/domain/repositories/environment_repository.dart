import '../entities/environment_snapshot.dart';

abstract class EnvironmentRepository {
  Future<EnvironmentSnapshot> fetchCurrentEnvironment();

  Future<List<EnvironmentSnapshot>> getRecentEnvironment({int days = 7});
}
