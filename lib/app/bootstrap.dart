import '../core/background/workmanager_service.dart';

Future<void> bootstrap() async {
  final workmanagerService = WorkmanagerService();
  await workmanagerService.initialize();
  await workmanagerService.registerHealthSyncTask();
}
