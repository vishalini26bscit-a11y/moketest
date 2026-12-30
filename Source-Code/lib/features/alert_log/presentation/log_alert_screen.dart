import 'package:flutter/material.dart';

import '../domain/alert_log_entry.dart';

class LogAlertScreen extends StatefulWidget {
  const LogAlertScreen({
    super.key,
    this.onSave,
    this.initialLocation = '',
  });

  /// Callback invoked with the validated [AlertLogEntry] when the user saves.
  final ValueChanged<AlertLogEntry>? onSave;

  /// Optional pre-filled location from active alert or device settings.
  final String initialLocation;

  @override
  State<LogAlertScreen> createState() => _LogAlertScreenState();
}

class _LogAlertScreenState extends State<LogAlertScreen> {
  final _formKey = GlobalKey<FormState>();
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();

  AlertType _selectedType = AlertType.severeThunderstorm;
  AlertSeverity _selectedSeverity = AlertSeverity.warning;
  AlertSource _selectedSource = AlertSource.officialAgency;
  DateTime _selectedTimestamp = DateTime.now();

  @override
  void initState() {
    super.initState();
    _locationController.text = widget.initialLocation;
  }

  @override
  void dispose() {
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Color _severityColor(AlertSeverity severity, ColorScheme scheme) {
    switch (severity) {
      case AlertSeverity.advisory:
        return scheme.primary;
      case AlertSeverity.watch:
        return Colors.amber.shade700;
      case AlertSeverity.warning:
        return Colors.deepOrange.shade700;
      case AlertSeverity.emergency:
        return scheme.error;
    }
  }

  String _formatTimestamp(DateTime dt) {
    final two = (int n) => n.toString().padLeft(2, '0');
    return '${dt.year}-${two(dt.month)}-${two(dt.day)}  ${two(dt.hour)}:${two(dt.minute)}';
  }

  Future<void> _pickTimestamp() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedTimestamp,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedTimestamp),
    );
    if (time == null || !mounted) return;

    setState(() {
      _selectedTimestamp = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void _handleSave() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final entry = AlertLogEntry(
      type: _selectedType,
      severity: _selectedSeverity,
      timestamp: _selectedTimestamp,
      location: _locationController.text.trim(),
      source: _selectedSource,
      notes: _notesController.text.trim(),
    );

    widget.onSave?.call(entry);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Saved to Alert History.'),
        behavior: SnackBarBehavior.floating,
      ),
    );

    _notesController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Log Weather Alert'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Pre-filled from the latest alert. Adjust anything before saving.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Alert Type
                    DropdownButtonFormField<AlertType>(
                      value: _selectedType,
                      decoration: const InputDecoration(
                        labelText: 'Alert Type',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.thunderstorm_outlined),
                      ),
                      items: AlertType.values
                          .map(
                            (type) => DropdownMenuItem(
                              value: type,
                              child: Text(type.label),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedType = value);
                        }
                      },
                    ),
                    const SizedBox(height: 20),

                    // Severity Level
                    Text('Severity Level', style: theme.textTheme.labelLarge),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: AlertSeverity.values.map((severity) {
                        final isSelected = _selectedSeverity == severity;
                        final color = _severityColor(severity, scheme);
                        return ChoiceChip(
                          label: Text(severity.label),
                          selected: isSelected,
                          selectedColor: color.withValues(alpha: 0.2),
                          side: BorderSide(
                            color: isSelected ? color : scheme.outlineVariant,
                          ),
                          labelStyle: TextStyle(
                            color: isSelected ? color : scheme.onSurface,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                          onSelected: (_) =>
                              setState(() => _selectedSeverity = severity),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Timestamp
                    InkWell(
                      onTap: _pickTimestamp,
                      borderRadius: BorderRadius.circular(8),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Timestamp',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.schedule),
                          suffixIcon: Icon(Icons.edit_calendar_outlined),
                        ),
                        child: Text(_formatTimestamp(_selectedTimestamp)),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Location
                    TextFormField(
                      controller: _locationController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Location',
                        hintText: 'Neighborhood, road, or city',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Enter a location so this alert is easy to find later.';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    // Source
                    DropdownButtonFormField<AlertSource>(
                      value: _selectedSource,
                      decoration: const InputDecoration(
                        labelText: 'Source',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.campaign_outlined),
                      ),
                      items: AlertSource.values
                          .map(
                            (source) => DropdownMenuItem(
                              value: source,
                              child: Text(source.label),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedSource = value);
                        }
                      },
                    ),
                    const SizedBox(height: 20),

                    // Personal Notes
                    TextFormField(
                      controller: _notesController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Personal Notes (optional)',
                        hintText:
                            'What are you seeing? (e.g., flooded street, downed branch)',
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Save Button
                    FilledButton.icon(
                      onPressed: _handleSave,
                      icon: const Icon(Icons.bookmark_add_outlined),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text('Save Alert Log'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
