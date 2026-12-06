import '../models/lab_result.dart';

class CsvImporter {
  const CsvImporter._();

  static List<LabResult> parse(String contents) {
    final rows = _parseRows(contents);
    if (rows.isEmpty) {
      throw const FormatException('The CSV file is empty.');
    }

    final header = rows.first
        .map((cell) => cell.trim().replaceFirst('\uFEFF', '').toLowerCase())
        .toList();
    final indexes = <String, int>{
      for (var index = 0; index < header.length; index++) header[index]: index,
    };
    for (final required in ['date', 'marker', 'value']) {
      if (!indexes.containsKey(required)) {
        throw FormatException('CSV is missing the "$required" column.');
      }
    }

    String cell(List<String> row, String name) {
      final index = indexes[name];
      if (index == null || index >= row.length) return '';
      return row[index].trim();
    }

    final results = <LabResult>[];
    for (var rowIndex = 1; rowIndex < rows.length; rowIndex++) {
      final row = rows[rowIndex];
      if (row.every((value) => value.trim().isEmpty)) continue;

      final dateText = cell(row, 'date');
      final marker = cell(row, 'marker');
      final value = cell(row, 'value');

      // Some exports append a disclaimer after the data table.
      if (dateText.isEmpty && marker.isEmpty && value.isEmpty) continue;
      if (dateText.isEmpty || marker.isEmpty || value.isEmpty) {
        throw FormatException(
          'Row ${rowIndex + 1} needs a date, marker, and value.',
        );
      }
      if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(dateText)) {
        throw FormatException(
          'Row ${rowIndex + 1} has an invalid date. Use YYYY-MM-DD.',
        );
      }

      final date = DateTime.tryParse(dateText);
      if (date == null ||
          '${date.year.toString().padLeft(4, '0')}-'
                  '${date.month.toString().padLeft(2, '0')}-'
                  '${date.day.toString().padLeft(2, '0')}' !=
              dateText) {
        throw FormatException(
          'Row ${rowIndex + 1} has an invalid calendar date.',
        );
      }

      results.add(
        LabResult(
          date: date,
          marker: marker,
          value: value,
          unit: cell(row, 'unit'),
          lab: cell(row, 'lab'),
          reference: cell(row, 'reference'),
          notes: cell(row, 'notes'),
        ),
      );
    }

    if (results.isEmpty) {
      throw const FormatException('No result rows were found in the CSV.');
    }
    return results;
  }

  static List<List<String>> _parseRows(String input) {
    final rows = <List<String>>[];
    final row = <String>[];
    final field = StringBuffer();
    var inQuotes = false;
    var afterQuote = false;

    void finishField() {
      row.add(field.toString());
      field.clear();
    }

    void finishRow() {
      finishField();
      rows.add(List<String>.of(row));
      row.clear();
    }

    for (var index = 0; index < input.length; index++) {
      final character = input.codeUnitAt(index);

      if (inQuotes) {
        if (character == 34) {
          if (index + 1 < input.length && input.codeUnitAt(index + 1) == 34) {
            field.write('"');
            index++;
          } else {
            inQuotes = false;
            afterQuote = true;
          }
        } else {
          field.writeCharCode(character);
        }
        continue;
      }

      if (afterQuote) {
        if (character == 44) {
          finishField();
          afterQuote = false;
        } else if (character == 10 || character == 13) {
          if (character == 13 &&
              index + 1 < input.length &&
              input.codeUnitAt(index + 1) == 10) {
            index++;
          }
          finishRow();
          afterQuote = false;
        } else if (character != 32 && character != 9) {
          throw const FormatException('The CSV contains an invalid quote.');
        }
        continue;
      }

      if (character == 34) {
        if (field.isNotEmpty) {
          throw const FormatException('The CSV contains an invalid quote.');
        }
        inQuotes = true;
      } else if (character == 44) {
        finishField();
      } else if (character == 10 || character == 13) {
        if (character == 13 &&
            index + 1 < input.length &&
            input.codeUnitAt(index + 1) == 10) {
          index++;
        }
        finishRow();
      } else {
        field.writeCharCode(character);
      }
    }

    if (inQuotes) {
      throw const FormatException('The CSV contains an unclosed quoted field.');
    }
    if (field.isNotEmpty || row.isNotEmpty || afterQuote) finishRow();
    return rows;
  }
}
