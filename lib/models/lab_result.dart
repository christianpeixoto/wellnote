class LabResult {
  const LabResult({
    required this.date,
    required this.marker,
    required this.value,
    this.unit = '',
    this.lab = '',
    this.reference = '',
    this.notes = '',
  });

  final DateTime date;
  final String marker;
  final String value;
  final String unit;
  final String lab;
  final String reference;
  final String notes;

  String get dateKey {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  double? get numericValue =>
      double.tryParse(value.trim().replaceAll(',', '.'));

  String get identityKey =>
      [dateKey, marker, value, unit, lab, reference].join('\u001f');

  Map<String, Object?> toJson() => {
    'date': dateKey,
    'marker': marker,
    'value': value,
    'unit': unit,
    'lab': lab,
    'reference': reference,
    'notes': notes,
  };

  factory LabResult.fromJson(Map<String, Object?> json) {
    final dateText = json['date'] as String?;
    final marker = json['marker'] as String?;
    final value = json['value'] as String?;
    if (dateText == null || marker == null || value == null) {
      throw const FormatException('A saved result is missing required fields.');
    }

    final date = DateTime.tryParse(dateText);
    if (date == null) {
      throw const FormatException('A saved result has an invalid date.');
    }

    return LabResult(
      date: DateTime(date.year, date.month, date.day),
      marker: marker,
      value: value,
      unit: json['unit'] as String? ?? '',
      lab: json['lab'] as String? ?? '',
      reference: json['reference'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
    );
  }
}
