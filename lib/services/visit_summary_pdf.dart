import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/lab_result.dart';

class VisitSummaryExamGroup {
  const VisitSummaryExamGroup({required this.name, required this.results});

  final String name;
  final List<LabResult> results;

  List<LabResult> get chartResults {
    final points = results.where((result) {
      final value = result.numericValue;
      return value != null && value.isFinite;
    }).toList();
    if (points.length < 2) return const [];

    final units = points
        .map((result) => result.unit.trim().toLowerCase())
        .toSet();
    if (units.length != 1) return const [];

    points.sort((a, b) => a.date.compareTo(b.date));
    return List.unmodifiable(points);
  }

  String get chartUnit => chartResults.isEmpty ? '' : chartResults.first.unit;
}

class VisitSummaryPdf {
  const VisitSummaryPdf({
    required this.title,
    required this.profile,
    required this.preparedDate,
    required this.resultHeaders,
    required this.chartCaption,
    required this.disclaimer,
    required this.results,
    required this.formatDate,
  });

  final String title;
  final String profile;
  final String preparedDate;
  final List<String> resultHeaders;
  final String chartCaption;
  final String disclaimer;
  final List<LabResult> results;
  final String Function(DateTime date) formatDate;

  List<VisitSummaryExamGroup> get examGroups {
    final grouped = <String, List<LabResult>>{};
    for (final result in results) {
      final key = result.marker.trim().toLowerCase();
      grouped.putIfAbsent(key, () => []).add(result);
    }

    final groups =
        grouped.values.map((examResults) {
          final ordered = List<LabResult>.of(examResults)
            ..sort((a, b) => b.date.compareTo(a.date));
          return VisitSummaryExamGroup(
            name: ordered.first.marker.trim(),
            results: List.unmodifiable(ordered),
          );
        }).toList()..sort((a, b) {
          final newestFirst = b.results.first.date.compareTo(
            a.results.first.date,
          );
          return newestFirst != 0
              ? newestFirst
              : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        });

    return groups;
  }

  Future<Uint8List> generate() async {
    final fontData = await rootBundle.load(
      'assets/fonts/NotoSansSC-Regular.ttf',
    );
    final font = pw.Font.ttf(fontData);
    final document = pw.Document(
      theme: pw.ThemeData.withFont(
        base: font,
        bold: font,
        italic: font,
        boldItalic: font,
      ),
    );

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        maxPages: 1000,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          pw.Text(title, style: pw.TextStyle(fontSize: 20)),
          pw.SizedBox(height: 8),
          pw.Text(profile, style: pw.TextStyle(fontSize: 10)),
          pw.Text(preparedDate, style: pw.TextStyle(fontSize: 10)),
          pw.SizedBox(height: 12),
          ...examGroups.expand(_buildExamGroup),
          pw.SizedBox(height: 12),
          pw.Text(disclaimer, style: pw.TextStyle(fontSize: 9)),
        ],
      ),
    );

    return document.save();
  }

  List<pw.Widget> _buildExamGroup(VisitSummaryExamGroup group) {
    final chartResults = group.chartResults;
    final unit = group.chartUnit.trim();
    return [
      pw.Text(group.name, style: pw.TextStyle(fontSize: 14)),
      pw.SizedBox(height: 4),
      pw.TableHelper.fromTextArray(
        headers: resultHeaders,
        data: group.results
            .map(
              (result) => [
                formatDate(result.date),
                result.value,
                result.unit,
                result.lab,
                result.reference,
                result.notes,
              ],
            )
            .toList(),
        headerStyle: pw.TextStyle(fontSize: 8),
        cellStyle: pw.TextStyle(fontSize: 8),
        cellPadding: const pw.EdgeInsets.all(5),
        headerDecoration: const pw.BoxDecoration(
          color: PdfColor.fromInt(0xffe7ece8),
        ),
        border: pw.TableBorder.all(
          color: const PdfColor.fromInt(0xffaeb8b1),
          width: 0.5,
        ),
        columnWidths: {
          0: const pw.FlexColumnWidth(0.9),
          1: const pw.FlexColumnWidth(0.7),
          2: const pw.FlexColumnWidth(0.8),
          3: const pw.FlexColumnWidth(1.2),
          4: const pw.FlexColumnWidth(1.5),
          5: const pw.FlexColumnWidth(1.5),
        },
      ),
      if (chartResults.length > 1) ...[
        pw.SizedBox(height: 8),
        pw.Text(
          unit.isEmpty ? chartCaption : '$chartCaption · $unit',
          style: pw.TextStyle(fontSize: 8),
        ),
        pw.SizedBox(height: 4),
        _buildChart(chartResults),
      ],
      pw.SizedBox(height: 12),
    ];
  }

  pw.Widget _buildChart(List<LabResult> points) {
    final values = points.map((point) => point.numericValue!).toList();
    var minValue = values.reduce(math.min);
    var maxValue = values.reduce(math.max);
    var spread = maxValue - minValue;
    if (spread == 0) spread = math.max(minValue.abs() * 0.2, 1);
    minValue -= spread * 0.15;
    maxValue += spread * 0.15;
    final yAxisValues = List<double>.generate(
      4,
      (index) => minValue + index * (maxValue - minValue) / 3,
    );

    return pw.SizedBox(
      height: 118,
      child: pw.Chart(
        grid: pw.CartesianGrid(
          xAxis: pw.FixedAxis<int>(
            [0, points.length - 1],
            format: (value) => formatDate(
              points[value.toInt() == 0 ? 0 : points.length - 1].date,
            ),
            textStyle: pw.TextStyle(fontSize: 7),
          ),
          yAxis: pw.FixedAxis<double>(
            yAxisValues,
            format: (value) => _shortNumber(value.toDouble()),
            divisions: true,
            textStyle: pw.TextStyle(fontSize: 7),
          ),
        ),
        datasets: [
          pw.LineDataSet<pw.PointChartValue>(
            data: [
              for (var index = 0; index < points.length; index++)
                pw.PointChartValue(index.toDouble(), values[index]),
            ],
            color: const PdfColor.fromInt(0xff397a67),
            pointColor: const PdfColor.fromInt(0xff397a67),
            pointSize: 3,
            lineWidth: 1.5,
          ),
        ],
      ),
    );
  }

  String _shortNumber(double value) {
    if (value.abs() >= 1000 || (value != 0 && value.abs() < 0.01)) {
      return value.toStringAsPrecision(2);
    }
    return value.toStringAsPrecision(3).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
