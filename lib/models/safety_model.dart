class FollowStatusResponse {
  final bool success;
  final bool isFollowing;
  final String followStatus;
  final bool followsYou;
  final bool isMutual;
  final bool canChat;
  final String chatStatus;
  final int followersCount;
  final int followingCount;

  FollowStatusResponse({
    required this.success,
    required this.isFollowing,
    required this.followStatus,
    required this.followsYou,
    required this.isMutual,
    required this.canChat,
    required this.chatStatus,
    required this.followersCount,
    required this.followingCount,
  });

  factory FollowStatusResponse.fromJson(Map<String, dynamic> json) {
    return FollowStatusResponse(
      success: json['success'] ?? true,
      isFollowing: json['isFollowing'] ?? false,
      followStatus: json['followStatus'] ?? 'none',
      followsYou: json['followsYou'] ?? false,
      isMutual: json['isMutual'] ?? false,
      canChat: json['canChat'] ?? false,
      chatStatus: json['chatStatus'] ?? 'NOT_CONNECTED',
      followersCount: json['followersCount'] ?? 0,
      followingCount: json['followingCount'] ?? 0,
    );
  }
}

class CanChatResponse {
  final bool success;
  final bool canChat;
  final String chatStatus;
  final bool isFollowing;
  final bool followsYou;
  final bool isMutual;
  final String? code;
  final String? reason;
  final String? message;

  CanChatResponse({
    required this.success,
    required this.canChat,
    required this.chatStatus,
    required this.isFollowing,
    required this.followsYou,
    required this.isMutual,
    this.code,
    this.reason,
    this.message,
  });

  factory CanChatResponse.fromJson(Map<String, dynamic> json) {
    return CanChatResponse(
      success: json['success'] ?? false,
      canChat: json['canChat'] ?? false,
      chatStatus: json['chatStatus'] ?? json['reason'] ?? 'NOT_CONNECTED',
      isFollowing: json['isFollowing'] ?? false,
      followsYou: json['followsYou'] ?? false,
      isMutual: json['isMutual'] ?? false,
      code: json['code'],
      reason: json['reason'],
      message: json['message'],
    );
  }
}

class ReportReasonModel {
  final String code;
  final String label;

  ReportReasonModel({
    required this.code,
    required this.label,
  });

  factory ReportReasonModel.fromJson(Map<String, dynamic> json) {
    return ReportReasonModel(
      code: json['code'] ?? '',
      label: json['label'] ?? '',
    );
  }
}

class ReportModel {
  final String? id;
  final String? reporter;
  final String? targetType;
  final String? targetId;
  final String? reportedUser;
  final String? reason;
  final String? description;
  final bool reporterBlockedUser;
  final String? status;
  final String? createdAt;

  ReportModel({
    this.id,
    this.reporter,
    this.targetType,
    this.targetId,
    this.reportedUser,
    this.reason,
    this.description,
    this.reporterBlockedUser = false,
    this.status,
    this.createdAt,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      id: json['_id'] ?? json['id'],
      reporter: json['reporter'] is Map ? json['reporter']['_id'] : json['reporter'],
      targetType: json['targetType'],
      targetId: json['targetId'],
      reportedUser: json['reportedUser'] is Map ? json['reportedUser']['_id'] : json['reportedUser'],
      reason: json['reason'],
      description: json['description'],
      reporterBlockedUser: json['reporterBlockedUser'] ?? false,
      status: json['status'],
      createdAt: json['createdAt'],
    );
  }
}

class BlockStatusResponse {
  final bool success;
  final bool isBlocked;
  final bool isBlockedBy;

  BlockStatusResponse({
    required this.success,
    required this.isBlocked,
    required this.isBlockedBy,
  });

  factory BlockStatusResponse.fromJson(Map<String, dynamic> json) {
    return BlockStatusResponse(
      success: json['success'] ?? true,
      isBlocked: json['isBlocked'] ?? false,
      isBlockedBy: json['isBlockedBy'] ?? false,
    );
  }
}
