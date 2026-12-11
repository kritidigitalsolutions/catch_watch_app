import 'dart:convert';

import 'package:catch_watch/res/appUrl.dart';

class ConversationResponse {
  bool? success;
  List<ConversationModel>? data;

  ConversationResponse({this.success, this.data});

  ConversationResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <ConversationModel>[];
      json['data'].forEach((v) {
        data!.add(ConversationModel.fromJson(v));
      });
    }
  }
}

class ConversationModel {
  String? sId;
  PartnerModel? partner;
  MessageModel? lastMessage;
  String? lastMessageAt;
  int? unreadCount;
  bool? isPinned;
  bool? isBlockedByMe;
  bool? isBlockedByPartner;
  bool? isBlocked;
  bool? canChat;
  String? chatStatus;
  bool? isFollowing;
  bool? followsYou;
  bool? isMutual;
  String? createdAt;
  String? updatedAt;

  ConversationModel({
    this.sId,
    this.partner,
    this.lastMessage,
    this.lastMessageAt,
    this.unreadCount,
    this.isPinned,
    this.canChat,
    this.chatStatus,
    this.isFollowing,
    this.followsYou,
    this.isMutual,
    this.createdAt,
    this.updatedAt,
  });

  ConversationModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    partner = json['partner'] != null ? PartnerModel.fromJson(json['partner']) : null;
    lastMessage = json['lastMessage'] != null ? MessageModel.fromJson(json['lastMessage']) : null;
    lastMessageAt = json['lastMessageAt'];
    unreadCount = json['unreadCount'];
    isPinned = json['isPinned'];
    isBlockedByMe = json['isBlockedByMe'];
    isBlockedByPartner = json['isBlockedByPartner'];
    isBlocked = json['isBlocked'];
    canChat = json['canChat'] ?? (isBlocked != true);
    chatStatus = json['chatStatus'];
    isFollowing = json['isFollowing'];
    followsYou = json['followsYou'];
    isMutual = json['isMutual'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
}

class PartnerModel {
  Verification? verification;
  String? sId;
  String? phone;
  String? name;
  String? profileImage;
  String? bio;
  String? role;
  String? username;
  bool? isOnline;
  String? lastSeen;
  dynamic publicKey;
  List<dynamic>? deviceKeys;
  Map<String, dynamic>? e2eeIdentity;
  String? id;

  PartnerModel({
    this.verification,
    this.sId,
    this.phone,
    this.name,
    this.profileImage,
    this.bio,
    this.role,
    this.username,
    this.isOnline,
    this.lastSeen,
    this.publicKey,
    this.deviceKeys,
    this.e2eeIdentity,
    this.id,
  });

  PartnerModel.fromJson(Map<String, dynamic> json) {
    verification = json['verification'] != null ? Verification.fromJson(json['verification']) : null;
    sId = json['_id'];
    phone = json['phone'];
    name = json['name'];
    
    String? fixUrl(String? url) {
      if (url == null || url.isEmpty || url == 'null') return null;
      if (url.startsWith('http')) {
        return url.replaceAll('http://localhost:5000', AppUrl.serverUrl);
      }
      return '${AppUrl.serverUrl}/$url';
    }

    profileImage = fixUrl(json['profileImage']);
    bio = json['bio'];
    role = json['role'];
    username = json['username'];
    isOnline = json['isOnline'];
    lastSeen = json['lastSeen'];
    publicKey = json['publicKey'];
    if (json['e2eeIdentity'] != null && json['e2eeIdentity'] is Map) {
      e2eeIdentity = Map<String, dynamic>.from(json['e2eeIdentity']);
      publicKey ??= e2eeIdentity!['publicKey'];
    }
    if (json['deviceKeys'] != null && json['deviceKeys'] is List) {
      deviceKeys = List<dynamic>.from(json['deviceKeys']);
    }
    id = json['id'];
  }
}

class Verification {
  String? status;
  String? verifiedAt;
  bool? isVerified;
  String? badgeType;

  Verification({this.status, this.verifiedAt, this.isVerified, this.badgeType});

  Verification.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    verifiedAt = json['verifiedAt'];
    isVerified = json['isVerified'];
    badgeType = json['badgeType'];
  }
}

class MessageModel {
  MediaMeta? mediaMeta;
  String? sId;
  String? conversationId;
  Sender? sender;
  dynamic recipient; // Can be Sender object or String ID
  String? messageType;
  String? text;
  String? mediaUrl;
  String? replyTo;
  bool? isForwarded;
  String? status;
  String? deliveredAt;
  bool? isEdited;
  bool? isUnsent;
  List<String>? deletedFor;
  List<ReactionModel>? reactions;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? readAt;
  bool? isPinned;
  bool? isEncrypted;
  String? iv;
  String? senderPublicKey;
  String? recipientPublicKey;
  Map<String, dynamic>? encryptionMeta;

  // E2EE fields
  bool isDecrypted = false;
  String? cipherText;

  MessageModel({
    this.mediaMeta,
    this.sId,
    this.conversationId,
    this.sender,
    this.recipient,
    this.messageType,
    this.text,
    this.mediaUrl,
    this.replyTo,
    this.isForwarded,
    this.status,
    this.deliveredAt,
    this.isEdited,
    this.isUnsent,
    this.deletedFor,
    this.reactions,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.readAt,
    this.isPinned,
    this.isEncrypted,
    this.iv,
    this.senderPublicKey,
    this.recipientPublicKey,
    this.encryptionMeta,
  });

  MessageModel.fromJson(Map<String, dynamic> json) {
    mediaMeta = json['mediaMeta'] != null ? MediaMeta.fromJson(json['mediaMeta']) : null;
    sId = json['_id'];
    
    if (json['conversationId'] != null) {
      if (json['conversationId'] is Map) {
        conversationId = json['conversationId']['_id'] ?? json['conversationId']['id'];
      } else {
        conversationId = json['conversationId'].toString();
      }
    }
    
    if (json['sender'] != null) {
      if (json['sender'] is Map) {
        sender = Sender.fromJson(json['sender']);
      } else {
        sender = Sender(sId: json['sender'].toString(), id: json['sender'].toString());
      }
    }
    
    if (json['recipient'] != null) {
      if (json['recipient'] is Map) {
        recipient = Sender.fromJson(json['recipient']);
      } else {
        recipient = json['recipient'];
      }
    }
    
    messageType = json['messageType']?.toString().toLowerCase();
    if (messageType == 'photo' || messageType == 'img' || messageType == 'picture') {
      messageType = 'image';
    }

    String? fixMediaUrl(String? url) {
      if (url == null || url.isEmpty || url == 'null') return null;
      if (url.startsWith('http')) {
        return url.replaceAll('http://localhost:5000', AppUrl.serverUrl);
      }
      if (url.startsWith('/')) {
        return '${AppUrl.serverUrl}$url';
      }
      return '${AppUrl.serverUrl}/$url';
    }

    mediaUrl = fixMediaUrl(json['mediaUrl'] ?? json['attachment'] ?? json['file'] ?? json['url'] ?? json['media']);

    if ((messageType == null || messageType!.isEmpty) && mediaUrl != null && mediaUrl!.isNotEmpty) {
      messageType = 'image';
    }

    text = json['text'] ?? json['ciphertext'];
    if ((text == null || text!.isEmpty) && json['encryption'] is Map) {
      final enc = json['encryption'] as Map;
      text = enc['ciphertext'];
      if ((text == null || text!.isEmpty) && enc['envelopes'] is List && enc['envelopes'].isNotEmpty) {
        final env = enc['envelopes'][0];
        if (env is Map) {
          text = env['ciphertext'];
        }
      }
    }
    
    if (json['replyTo'] != null) {
      if (json['replyTo'] is Map) {
        replyTo = json['replyTo']['_id'] ?? json['replyTo']['id'];
      } else {
        replyTo = json['replyTo'].toString();
      }
    }
    
    isForwarded = json['isForwarded'];
    status = json['status'];
    deliveredAt = json['deliveredAt'];
    isEdited = json['isEdited'];
    isUnsent = json['isUnsent'];
    deletedFor = json['deletedFor']?.cast<String>();
    if (json['reactions'] != null && json['reactions'] is List) {
      reactions = <ReactionModel>[];
      json['reactions'].forEach((v) {
        if (v is Map<String, dynamic>) {
          reactions!.add(ReactionModel.fromJson(v));
        }
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    readAt = json['readAt'];
    isPinned = json['isPinned'];
    isEncrypted = json['isEncrypted'] == true || json['isEncrypted'] == 'true' || json['isEncrypted'] == 1;
    iv = json['iv'];
    if ((iv == null || iv!.isEmpty) && json['encryption'] != null && json['encryption'] is Map) {
      final enc = json['encryption'] as Map<String, dynamic>;
      iv = enc['iv'];
      if ((iv == null || iv!.isEmpty) && enc['envelopes'] is List && (enc['envelopes'] as List).isNotEmpty) {
        final env = enc['envelopes'][0];
        if (env is Map) {
          iv = env['iv'];
        }
      }
    }
    
    String? serializeKey(dynamic k) {
      if (k == null) return null;
      if (k is String) {
        final trimmed = k.trim();
        return trimmed.isEmpty ? null : trimmed;
      }
      if (k is Map) {
        try {
          return jsonEncode(k);
        } catch (_) {
          return null;
        }
      }
      return null;
    }

    senderPublicKey = serializeKey(json['senderPublicKey']);
    if (senderPublicKey == null && json['sender'] != null && json['sender'] is Map) {
      final senderMap = json['sender'] as Map<String, dynamic>;
      senderPublicKey = serializeKey(senderMap['publicKey']);
    }
    if (senderPublicKey == null && json['encryption'] != null && json['encryption'] is Map) {
      final enc = json['encryption'] as Map<String, dynamic>;
      senderPublicKey = serializeKey(enc['senderPublicKey']);
      if (senderPublicKey == null && enc['envelopes'] is List && (enc['envelopes'] as List).isNotEmpty) {
        final env = enc['envelopes'][0];
        if (env is Map) {
          senderPublicKey = serializeKey(env['senderPublicKey']);
        }
      }
    }

    recipientPublicKey = serializeKey(json['recipientPublicKey']);
    encryptionMeta = json['encryption'] is Map ? Map<String, dynamic>.from(json['encryption']) : null;
    if (encryptionMeta != null) {
      recipientPublicKey ??= serializeKey(encryptionMeta!['recipientPublicKey']);
      if (recipientPublicKey == null && encryptionMeta!['envelopes'] is List && (encryptionMeta!['envelopes'] as List).isNotEmpty) {
        final env = encryptionMeta!['envelopes'][0];
        if (env is Map) {
          recipientPublicKey = serializeKey(env['recipientPublicKey']);
        }
      }
      if (senderPublicKey == null) {
        senderPublicKey = serializeKey(encryptionMeta!['senderPublicKey']);
      }
    }
    if (recipientPublicKey == null && recipient != null) {
      if (recipient is Sender && (recipient as Sender).publicKey != null) {
        recipientPublicKey = serializeKey((recipient as Sender).publicKey);
      } else if (recipient is Map && recipient['publicKey'] != null) {
        recipientPublicKey = serializeKey(recipient['publicKey']);
      }
    }
  }
}

class MediaMeta {
  String? fileName;
  int? fileSize;
  int? duration;
  String? mimeType;

  MediaMeta({this.fileName, this.fileSize, this.duration, this.mimeType});

  MediaMeta.fromJson(Map<String, dynamic> json) {
    fileName = json['fileName'];
    fileSize = json['fileSize'];
    duration = json['duration'];
    mimeType = json['mimeType'];
  }
}

class Sender {
  String? sId;
  String? name;
  String? profileImage;
  String? username;
  dynamic publicKey;
  List<dynamic>? deviceKeys;
  Map<String, dynamic>? e2eeIdentity;
  String? id;

  Sender({
    this.sId,
    this.name,
    this.profileImage,
    this.username,
    this.publicKey,
    this.deviceKeys,
    this.e2eeIdentity,
    this.id,
  });

  Sender.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    
    String? fixUrl(String? url) {
      if (url == null || url.isEmpty || url == 'null') return null;
      if (url.startsWith('http')) {
        return url.replaceAll('http://localhost:5000', AppUrl.serverUrl);
      }
      return '${AppUrl.serverUrl}/$url';
    }

    profileImage = fixUrl(json['profileImage']);
    username = json['username'];
    publicKey = json['publicKey'];
    if (json['e2eeIdentity'] != null && json['e2eeIdentity'] is Map) {
      e2eeIdentity = Map<String, dynamic>.from(json['e2eeIdentity']);
      publicKey ??= e2eeIdentity!['publicKey'];
    }
    if (json['deviceKeys'] != null && json['deviceKeys'] is List) {
      deviceKeys = List<dynamic>.from(json['deviceKeys']);
    }
    id = json['id'];
  }
}

class MessageResponse {
  bool? success;
  List<MessageModel>? data;
  PaginationModel? pagination;

  MessageResponse({this.success, this.data, this.pagination});

  MessageResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <MessageModel>[];
      json['data'].forEach((v) {
        data!.add(MessageModel.fromJson(v));
      });
    }
    pagination = json['pagination'] != null ? PaginationModel.fromJson(json['pagination']) : null;
  }
}

class PaginationModel {
  int? page;
  int? limit;
  int? total;
  int? pages;

  PaginationModel({this.page, this.limit, this.total, this.pages});

  PaginationModel.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
  }
}

class ReactionModel {
  String? userId;
  String? emoji;

  ReactionModel({this.userId, this.emoji});

  ReactionModel.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    if (userId == null && json['user'] != null) {
      if (json['user'] is Map) {
        userId = json['user']['_id'] ?? json['user']['id'];
      } else {
        userId = json['user'].toString();
      }
    }
    emoji = json['emoji'];
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'emoji': emoji,
    };
  }
}

class UserStatus {
  String? userId;
  bool? isOnline;
  String? lastSeen;

  UserStatus({this.userId, this.isOnline, this.lastSeen});

  UserStatus.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    isOnline = json['isOnline'];
    lastSeen = json['lastSeen'];
  }
}
