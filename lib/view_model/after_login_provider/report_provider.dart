import 'package:flutter/material.dart';
import 'package:catch_watch/models/safety_model.dart';
import 'package:catch_watch/repository/report_repository.dart';

class ReportProvider extends ChangeNotifier {
  final ReportRepository _reportRepository = ReportRepository();

  List<ReportReasonModel> _reasons = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ReportReasonModel> get reasons => _reasons;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchReasons() async {
    if (_reasons.isNotEmpty) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _reasons = await _reportRepository.getReportReasons();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> submitReport({
    required String targetType,
    required String targetId,
    required String reason,
    String? description,
    String? reportedText,
    bool alsoBlock = false,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      dynamic response;
      switch (targetType) {
        case 'reel':
          response = await _reportRepository.reportReel(
            targetId,
            reason: reason,
            description: description,
            alsoBlock: alsoBlock,
          );
          break;
        case 'comment':
          response = await _reportRepository.reportComment(
            targetId,
            reason: reason,
            description: description,
            alsoBlock: alsoBlock,
          );
          break;
        case 'user':
          response = await _reportRepository.reportUser(
            targetId,
            reason: reason,
            description: description,
            alsoBlock: alsoBlock,
          );
          break;
        case 'message':
          response = await _reportRepository.reportMessage(
            targetId,
            reason: reason,
            description: description,
            reportedText: reportedText ?? '',
            alsoBlock: alsoBlock,
          );
          break;
        case 'conversation':
          response = await _reportRepository.reportConversation(
            targetId,
            reason: reason,
            description: description,
            alsoBlock: alsoBlock,
          );
          break;
        default:
          response = await _reportRepository.submitGenericReport(
            targetType: targetType,
            targetId: targetId,
            reason: reason,
            description: description,
            reportedText: reportedText,
            alsoBlock: alsoBlock,
          );
      }
      return response['success'] == true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
