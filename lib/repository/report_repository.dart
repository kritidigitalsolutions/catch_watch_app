import 'package:catch_watch/data/network/api_network_service.dart';
import 'package:catch_watch/data/network/base_api_service.dart';
import 'package:catch_watch/models/safety_model.dart';
import 'package:catch_watch/res/appUrl.dart';

class ReportRepository {
  final BaseApiService _apiService = NetworkApiService();

  Future<List<ReportReasonModel>> getReportReasons() async {
    try {
      final response = await _apiService.getApi(AppUrl.reportReasons);
      if (response['reasons'] != null) {
        return (response['reasons'] as List)
            .map((e) => ReportReasonModel.fromJson(e))
            .toList();
      }
      return [];
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> reportReel(String reelId, {required String reason, String? description, bool alsoBlock = false}) async {
    try {
      final data = {
        'reason': reason,
        'description': description ?? '',
        'alsoBlock': alsoBlock,
      };
      return await _apiService.postApi(AppUrl.reportReel(reelId), data);
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> reportComment(String commentId, {required String reason, String? description, bool alsoBlock = false}) async {
    try {
      final data = {
        'reason': reason,
        'description': description ?? '',
        'alsoBlock': alsoBlock,
      };
      return await _apiService.postApi(AppUrl.reportComment(commentId), data);
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> reportUser(String userId, {required String reason, String? description, bool alsoBlock = false}) async {
    try {
      final data = {
        'reason': reason,
        'description': description ?? '',
        'alsoBlock': alsoBlock,
      };
      return await _apiService.postApi(AppUrl.reportUser(userId), data);
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> reportMessage(
    String messageId, {
    required String reason,
    String? description,
    required String reportedText,
    bool alsoBlock = false,
  }) async {
    try {
      final data = {
        'reason': reason,
        'description': description ?? '',
        'reportedText': reportedText,
        'alsoBlock': alsoBlock,
      };
      return await _apiService.postApi(AppUrl.reportMessage(messageId), data);
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> reportConversation(
    String conversationId, {
    required String reason,
    String? description,
    bool alsoBlock = false,
  }) async {
    try {
      final data = {
        'reason': reason,
        'description': description ?? '',
        'alsoBlock': alsoBlock,
      };
      return await _apiService.postApi(AppUrl.reportConversation(conversationId), data);
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> submitGenericReport({
    required String targetType,
    required String targetId,
    required String reason,
    String? description,
    String? reportedText,
    bool alsoBlock = false,
  }) async {
    try {
      final data = {
        'targetType': targetType,
        'targetId': targetId,
        'reason': reason,
        'description': description ?? '',
        'reportedText': reportedText ?? '',
        'alsoBlock': alsoBlock,
      };
      return await _apiService.postApi(AppUrl.reportsGeneric, data);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ReportModel>> getMyReports({int page = 1, int limit = 20}) async {
    try {
      final response = await _apiService.getApi('${AppUrl.myReports}?page=$page&limit=$limit');
      if (response['reports'] != null) {
        return (response['reports'] as List)
            .map((e) => ReportModel.fromJson(e))
            .toList();
      }
      return [];
    } catch (e) {
      rethrow;
    }
  }
}
