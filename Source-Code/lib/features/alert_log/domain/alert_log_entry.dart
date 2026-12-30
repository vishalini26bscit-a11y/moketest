enum AlertType {
  tornado('Tornado'),
  severeThunderstorm('Severe Thunderstorm'),
  flashFlood('Flash Flood'),
  hurricane('Hurricane'),
  winterStorm('Winter Storm'),
  extremeHeat('Extreme Heat');

  const AlertType(this.label);
  final String label;
}

enum AlertSeverity {
  advisory('Info / Advisory'),
  watch('Watch'),
  warning('Warning'),
  emergency('Emergency');

  const AlertSeverity(this.label);
  final String label;
}

enum AlertSource {
  officialAgency('Official Weather Agency'),
  localSiren('Local Alert Siren'),
  radioTv('Radio / TV'),
  communityReport('Community Report'),
  personalObservation('Personal Observation');

  const AlertSource(this.label);
  final String label;
}

class AlertLogEntry {
  const AlertLogEntry({
    required this.type,
    required this.severity,
    required this.timestamp,
    required this.location,
    required this.source,
    this.notes = '',
  });

  final AlertType type;
  final AlertSeverity severity;
  final DateTime timestamp;
  final String location;
  final AlertSource source;
  final String notes;

  Map<String, dynamic> toJson() => {
        'type': type.name,
        'severity': severity.name,
        'timestamp': timestamp.toIso8601String(),
        'location': location,
        'source': source.name,
        'notes': notes,
      };
}
