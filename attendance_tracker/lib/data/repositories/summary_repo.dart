import 'package:hive/hive.dart';
import '../../domain/models/summary.dart';

class SummaryRepo {
  Box<Summary> get _summaryBox => Hive.box<Summary>('summaries');

  // Save or update summary for a given day
  Future<void> saveSummary(Summary summary) async {
    await _summaryBox.put(summary.date.toIso8601String(), summary);
  }

  // Get a summary by date
  Summary? getSummaryByDate(DateTime date) {
    return _summaryBox.get(date.toIso8601String());
  }

  // Get all summaries
  List<Summary> getAllSummaries() {
    return _summaryBox.values.toList();
  }

  // Delete a summary (optional)
  Future<void> deleteSummary(DateTime date) async {
    await _summaryBox.delete(date.toIso8601String());
  }
}
