class AppUrl {
  // static const String serverUrl = 'http://192.168.1.34:5000';
  static const String serverUrl = 'https://api.catchandwatch.com';
  // static const String serverUrl = 'https://catch-watch.vercel.app';
  static const String baseUrl = '$serverUrl/api';

  // Auth Endpoints
  static const String sendOtp = '$baseUrl/auth/send-otp';
  static const String verifyOtp = '$baseUrl/auth/verify-otp';
  static const String completeProfile = '$baseUrl/user/complete-profile';
  static const String getProfile = '$baseUrl/user/profile';
  static String getOtherProfileDetails(String username) => '$baseUrl/user/profile-details/$username';
  static String getOtherProfileStats(String userId) => '$baseUrl/user/profile-stats/$userId';
  static const String updateProfile = '$baseUrl/user/update-profile';
  static const String getLegal = '$baseUrl/legal';
  static const String getHelp = '$baseUrl/help';
  static const String watchlist = '$baseUrl/watchlist';
  static const String addToWatchlist = '$baseUrl/watchlist';

  /// plans & subscriptions
  static const String getPlans = '$baseUrl/plan';
  static const String getBluetickPlans = '$baseUrl/plan/bluetick';
  static const String subscribe = '$baseUrl/subscription/subscribe';
  static const String cancelSubscription = '$baseUrl/subscription/cancel';
  static const String subscriptionStatus = '$baseUrl/subscription/status';
  
  /// verification
  static const String applyVerification = '$baseUrl/verification/apply';
  static const String verificationStatus = '$baseUrl/verification/status';
  static const String cancelVerification = '$baseUrl/verification/cancel';
  static const String updateVerification = '$baseUrl/verification/update';
  static const String getContent = '$baseUrl/content';
  static const String getCategories = '$baseUrl/categories';
  static const String getMovies = '$baseUrl/movies';
  static const String getTvShows = '$baseUrl/tv-shows';
  static const String getShortFilms = '$baseUrl/short-films';
  static String getTvShowEpisodes(String tvShowId) => '$baseUrl/tv-shows-episodes/$tvShowId';

  /// reels
  static const String uploadReel = '$baseUrl/reels/upload';
  static const String reelsFeed = '$baseUrl/reels/feed';
  static String reelById(String id) => '$baseUrl/reels/$id';
  static String deleteReel(String id) => '$baseUrl/reels/$id';
  static String viewReel(String id) => '$baseUrl/reels/$id/view';
  static String shareReel(String id) => '$baseUrl/reels/$id/share';
  static String saveReel(String id) => '$baseUrl/reels/$id/save';
  static String unsaveReel(String id) => '$baseUrl/reels/$id/unsave';
  static String reelCommentCount(String id) => '$baseUrl/reels/$id/comment-count';
  static const String myReels = '$baseUrl/reels/my-reels';
  static String getUserReels(String userId) => '$baseUrl/reels/user/$userId';
  static const String searchReels = '$baseUrl/reels/search';
  // user profile and interaction
  static String searchUser(String query) => '$baseUrl/user/search?q=$query';
  static String toggleFollow(String userId) => '$baseUrl/user/toggle-follow/$userId';
  static String followUser(String userId) => '$baseUrl/user/follow/$userId';
  static String unfollowUser(String userId) => '$baseUrl/user/unfollow/$userId';
  static String getFollowStatus(String userId) => '$baseUrl/user/follow-status/$userId';
  static String getFollowers(String userId) => '$baseUrl/user/followers/$userId';
  static String getFollowing(String userId) => '$baseUrl/user/following/$userId';
  static String interactionStats(String contentId) => '$baseUrl/interaction/stats/$contentId';
  static String toggleDislike(String contentId) => '$baseUrl/interaction/toggle/dislike/$contentId';
  static String toggleLike(String contentId) => '$baseUrl/interaction/toggle/like/$contentId';
  static String toggleBookmark(String contentId) => '$baseUrl/interaction/toggle/bookmark/$contentId';
  static const String getBookmarks = '$baseUrl/interaction/bookmarks';

  /// comments
  static String reelComments(String reelId) => '$baseUrl/comments/$reelId';
  static String deleteComment(String commentId) => '$baseUrl/comments/$commentId';
  static String pinComment(String commentId) => '$baseUrl/comments/pin/$commentId';
  /// fcm
  static const String updateFcmToken = '$baseUrl/user/fcm-token';
  /// notifications
  static const String getNotifications = '$baseUrl/notifications';
  static String markNotificationRead(String id) => '$baseUrl/notifications/$id/read';
  static const String markAllNotificationsRead = '$baseUrl/notifications/read-all';
  static String deleteNotification(String id) => '$baseUrl/notifications/$id';
  static const String deleteAllNotifications = '$baseUrl/notifications';
  /// payment
  static const String createOrder = '$baseUrl/payment/create-order';
  static const String verifyPayment = '$baseUrl/payment/verify';

  /// ads
  static const String adEvent = '$baseUrl/ads/event';

  /// chat
  static const String getConversations = '$baseUrl/chat/conversations';
  static const String createConversation = '$baseUrl/chat/conversations';
  static String markMessageRead(String conversationId) => '$baseUrl/chat/conversations/$conversationId/read';
  static String pinConversation(String conversationId) => '$baseUrl/chat/conversations/$conversationId/pin';
  static String clearChat(String conversationId) => '$baseUrl/chat/conversations/$conversationId';
  static String getMessages(String conversationId) => '$baseUrl/chat/conversations/$conversationId/messages';
  static const String sendMessage = '$baseUrl/chat/messages';
  static const String uploadChatAttachment = '$baseUrl/chat/messages/upload';
  static String editMessage(String messageId) => '$baseUrl/chat/messages/$messageId';
  static String unsendMessage(String messageId) => '$baseUrl/chat/messages/$messageId/unsend';
  static String deleteMessage(String messageId) => '$baseUrl/chat/messages/$messageId';
  static String reactToMessage(String messageId) => '$baseUrl/chat/messages/$messageId/react';
  static String pinMessage(String messageId) => '$baseUrl/chat/messages/$messageId/pin';
  static const String searchMessages = '$baseUrl/chat/messages/search';
  static const String searchChatUsers = '$baseUrl/chat/users/search';
  static String getChatUserStatus(String userId) => '$baseUrl/chat/users/$userId/status';
  static String canChat(String userId) => '$baseUrl/chat/can-chat/$userId';
  static String blockUser(String userId) => '$baseUrl/user/block/$userId';
  static String unblockUser(String userId) => '$baseUrl/user/unblock/$userId';
  static String blockChatUser(String userId) => '$baseUrl/user/block/$userId';
  static String unblockChatUser(String userId) => '$baseUrl/user/unblock/$userId';
  static const String getBlockedUsers = '$baseUrl/user/blocked-users';
  static String getBlockStatus(String userId) => '$baseUrl/user/block-status/$userId';
  static String removeFollower(String userId) => '$baseUrl/user/followers/$userId';
  static String getPinnedMessages(String conversationId) => '$baseUrl/chat/conversations/$conversationId/pinned-messages';
  static const String updateChatFcmToken = '$baseUrl/chat/fcm-token';
  static const String getAgoraToken = '$baseUrl/chat/agora-token';

  // E2EE Keys
  static const String savePublicKey = '$baseUrl/chat/keys';
  static String getUserPublicKey(String userId) => '$baseUrl/chat/keys/$userId';
  static const String getE2EEBackup = '$baseUrl/chat/keys/backup';
  static const String registerE2EEIdentity = '$baseUrl/chat/keys/identity';

  /// Reports (UGC Moderation & Safety)
  static const String reportReasons = '$baseUrl/reports/reasons';
  static String reportReel(String reelId) => '$baseUrl/reports/reel/$reelId';
  static String reportComment(String commentId) => '$baseUrl/reports/comment/$commentId';
  static String reportUser(String userId) => '$baseUrl/reports/user/$userId';
  static String reportMessage(String messageId) => '$baseUrl/reports/message/$messageId';
  static String reportConversation(String conversationId) => '$baseUrl/reports/conversation/$conversationId';
  static const String reportsGeneric = '$baseUrl/reports';
  static const String myReports = '$baseUrl/reports/my-reports';


  /// calls
  static const String startCall = '$baseUrl/calls';
  static const String getCallHistory = '$baseUrl/calls/history';
  static String getCallDetails(String callId) => '$baseUrl/calls/$callId';
  static String acceptCall(String callId) => '$baseUrl/calls/$callId/accept';
  static String rejectCall(String callId) => '$baseUrl/calls/$callId/reject';
  static String busyCall(String callId) => '$baseUrl/calls/$callId/busy';
  static String cancelCall(String callId) => '$baseUrl/calls/$callId/cancel';
  static String missedCall(String callId) => '$baseUrl/calls/$callId/missed';
  static String endCall(String callId) => '$baseUrl/calls/$callId/end';
  static String getCallToken(String callId) => '$baseUrl/calls/$callId/token';

  /// creator & wallet
  static const String creatorDashboard = '$baseUrl/creator/dashboard';
  static const String creatorLeaderboard = '$baseUrl/creator/leaderboard';
  static const String creatorWallet = '$baseUrl/creator/wallet';
  static const String creatorRedeem = '$baseUrl/creator/redeem';
  static const String creatorRedeemHistory = '$baseUrl/creator/redeem/history';
  static const String creatorPoints = '$baseUrl/creator/points';
  static const String creatorPointHistory = '$baseUrl/creator/point-history';

  /// vip support
  static const String vipAccessCheck = '$baseUrl/support/vip/access-check';
  static const String vipTickets = '$baseUrl/support/vip';
  static String vipTicketDetail(String ticketId) => '$baseUrl/support/vip/$ticketId';
  static String vipReplyTicket(String ticketId) => '$baseUrl/support/vip/reply/$ticketId';

  /// Live Cricket APIs
  static const String liveMatches = '$baseUrl/live-matches';
  static const String featuredLiveMatch = '$baseUrl/live-matches/featured';
  static const String liveNowMatches = '$baseUrl/live-matches/live-now';
  static const String upcomingMatches = '$baseUrl/live-matches/upcoming';
  static const String completedMatches = '$baseUrl/live-matches/completed';
  static String matchDetails(String matchId) => '$baseUrl/live-matches/$matchId';
  static String matchViewHeartbeat(String matchId) => '$baseUrl/live-matches/$matchId/view';
  static String matchLiveActivity(String matchId) => '$baseUrl/live-matches/$matchId/live-activity';
  static String matchScorecard(String matchId) => '$baseUrl/live-matches/$matchId/scorecard';
  static String matchCommentary(String matchId) => '$baseUrl/live-matches/$matchId/commentary';
  static String matchSquads(String matchId) => '$baseUrl/live-matches/$matchId/squads';

  /// Live Shows APIs (CatchWatch Live Shows & Live Streaming)
  static const String liveShows = '$baseUrl/live-shows';
  static const String featuredLiveShow = '$baseUrl/live-shows/featured';
  static String liveShowDetails(String showId) => '$baseUrl/live-shows/$showId';
  static String liveShowViewHeartbeat(String showId) => '$baseUrl/live-shows/$showId/view';
}
