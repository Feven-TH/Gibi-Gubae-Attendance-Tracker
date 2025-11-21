import 'package:flutter/material.dart';
import '../domain/models/summary.dart';
import '../services/summary_service.dart';

class SummaryProvider extends ChangeNotifier {
  final SummaryService _summaryService;

  List<Summary> _summaries = [];
  List<Summary> get summaries => _summaries;

  Summary? _selectedSummary;
  Summary? get selectedSummary => _selectedSummary;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  SummaryProvider(this._summaryService);

  void loadAllSummaries() async{
  _isLoading = true;
  notifyListeners();

  _summaries = _summaryService.summaryRepo.getAllSummaries();

  _isLoading = false;
  notifyListeners();
}


  // Generate and save daily summary
  Future<void> generateDailySummary(DateTime date) async {
    _isLoading = true;
    notifyListeners();

    final summary = await _summaryService.generateDailySummary(date);
    _selectedSummary = summary;

    loadAllSummaries();
    _isLoading = false;
    notifyListeners();
  }

  // Select a summary for viewing
  void selectSummary(Summary summary) {
    _selectedSummary = summary;
    notifyListeners();
  }

  // Get attendance percentage from a summary
  double getAttendancePercentage(Summary summary) {
    return _summaryService.getAttendancePercentage(summary);
  }
}
