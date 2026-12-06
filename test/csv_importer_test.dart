import 'package:flutter_test/flutter_test.dart';
import 'package:wellnote/services/csv_importer.dart';

void main() {
  group('CsvImporter.parse', () {
    test('reads UTF-8 header, quoted commas, and skips trailing disclaimer', () {
      const csv =
          '\uFEFFdate,marker,value,unit,lab,reference,notes\r\n'
          '2026-08-01,TFGe,66,"ml/min/1,73 m2",Clinic,">= 60",Copied from report\r\n'
          '2026-11-26,Urina - Nitritos,Negativo,,Clinic,,Copied from report\r\n'
          ',,,,,,"For information only, ask a professional."\r\n';

      final results = CsvImporter.parse(csv);

      expect(results, hasLength(2));
      expect(results.first.marker, 'TFGe');
      expect(results.first.unit, 'ml/min/1,73 m2');
      expect(results.first.reference, '>= 60');
      expect(results.last.value, 'Negativo');
      expect(results.last.unit, isEmpty);
    });

    test('keeps multiline and escaped quotes inside quoted fields', () {
      const csv =
          'date,marker,value,unit,lab,reference,notes\n'
          '2026-01-02,Test,1,unit,Lab,,"line one\nline ""two"""\n';

      final result = CsvImporter.parse(csv).single;

      expect(result.notes, 'line one\nline "two"');
    });

    test('rejects rows with invalid dates or missing required values', () {
      expect(
        () => CsvImporter.parse('date,marker,value\n2026-02-30,Test,1\n'),
        throwsFormatException,
      );
      expect(
        () => CsvImporter.parse('date,marker,value\n2026-02-01,Test,\n'),
        throwsFormatException,
      );
    });

    test('requires the expected result columns', () {
      expect(
        () => CsvImporter.parse('test,result\nHbA1c,6.1\n'),
        throwsFormatException,
      );
    });
  });
}
