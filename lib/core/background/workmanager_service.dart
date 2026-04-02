import 'package:flutter/widgets.dart';
import 'package:health/health.dart';
import 'package:workmanager/workmanager.dart';

import '../../features/health_sync/data/datasources/health_connect_data_source.dart';
import '../../features/health_sync/data/repositories/health_repository_impl.dart';
import '../database/app_database.dart';
import 'background_tasks.dart';

class WorkmanagerService {
  Future<void> initialize() {
    return Workmanager().initialize(callbackDispatcher);
  }

  Future<void> registerHealthSyncTask() {
    return Workmanager().registerPeriodicTask(
      BackgroundTasks.uniqueHealthSyncWorkName,
      BackgroundTasks.healthSync,
      frequency: const Duration(hours: 4),
      initialDelay: const Duration(minutes: 15),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
      constraints: Constraints(
        networkType: NetworkType.connected,
        requiresBatteryNotLow: true,
      ),
    );
  }
}

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();

    final database = AppDatabase();
    final repository = HealthRepositoryImpl(
      dataSource: HealthConnectDataSource(health: Health()),
      database: database,
    );

    try {
      if (task == BackgroundTasks.healthSync) {
        await repository.requestPermissions();
        await repository.syncDay(day: DateTime.now());
      }
      return true;
    } catch (_) {
      return false;
    } finally {
      await database.close();
    }
  });
}
