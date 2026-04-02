enum BioSyncAlertSeverity { caution, warning, critical }

class BioSyncAlert {
  const BioSyncAlert({
    required this.title,
    required this.message,
    required this.severity,
    required this.createdAt,
  });

  final String title;
  final String message;
  final BioSyncAlertSeverity severity;
  final DateTime createdAt;
}
