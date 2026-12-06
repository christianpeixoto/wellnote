import 'package:flutter_test/flutter_test.dart';
import 'package:wellnote/models/lab_result.dart';
import 'package:wellnote/services/visit_summary_pdf.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'generates a PDF with Chinese and accented health information',
    () async {
      final pdf = VisitSummaryPdf(
        title: '健康摘要',
        profile: '档案：José',
        preparedDate: '2026年12月5日',
        resultHeaders: const ['日期', '数值', '单位', '实验室', '参考范围', '备注'],
        chartCaption: '数值结果 · 相同单位',
        disclaimer: '请与原始报告核对。',
        results: [
          LabResult(
            date: DateTime(2025, 12, 1),
            marker: ' 血糖 ',
            value: '88',
            unit: 'mg/dL',
          ),
          LabResult(
            date: DateTime(2026, 12, 1),
            marker: '糖化血红蛋白',
            value: '5.4',
            unit: '%',
          ),
          LabResult(
            date: DateTime(2026, 12, 2),
            marker: '血糖',
            value: '92',
            unit: 'mg/dL',
            notes: 'Revisión médica <ok>',
          ),
        ],
        formatDate: (date) => '${date.year}/${date.month}/${date.day}',
      );

      expect(pdf.examGroups.map((group) => group.name), ['血糖', '糖化血红蛋白']);
      expect(pdf.examGroups.first.results.map((result) => result.date), [
        DateTime(2026, 12, 2),
        DateTime(2025, 12, 1),
      ]);
      expect(pdf.examGroups.first.chartResults.map((result) => result.date), [
        DateTime(2025, 12, 1),
        DateTime(2026, 12, 2),
      ]);
      expect(pdf.examGroups.last.chartResults, isEmpty);
      expect(
        VisitSummaryExamGroup(
          name: 'Creatinine',
          results: [
            LabResult(
              date: DateTime(2026, 12, 1),
              marker: 'Creatinine',
              value: '1.0',
              unit: 'mg/dL',
            ),
            LabResult(
              date: DateTime(2026, 12, 2),
              marker: 'Creatinine',
              value: '88',
              unit: 'µmol/L',
            ),
          ],
        ).chartResults,
        isEmpty,
      );

      final bytes = await pdf.generate();

      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
      expect(bytes.length, greaterThan(1000));
    },
  );
}
