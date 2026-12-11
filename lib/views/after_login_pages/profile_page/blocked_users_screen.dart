import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:catch_watch/models/user_model.dart';
import 'package:catch_watch/repository/interaction_repository.dart';
import 'package:catch_watch/res/app_colors.dart';
import 'package:catch_watch/utils/text_style.dart';
import 'package:catch_watch/view_model/after_login_provider/chat_provider.dart';
import 'package:catch_watch/views/after_login_pages/profile_page/user_profile_screen.dart';

class BlockedUsersScreen extends StatefulWidget {
  const BlockedUsersScreen({super.key});

  @override
  State<BlockedUsersScreen> createState() => _BlockedUsersScreenState();
}

class _BlockedUsersScreenState extends State<BlockedUsersScreen> {
  final InteractionRepository _repository = InteractionRepository();
  List<UserModel> _blockedUsers = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchBlockedUsers();
  }

  Future<void> _fetchBlockedUsers() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await _repository.getBlockedUsers();
      if (response['success'] == true && response['blockedUsers'] != null) {
        final List list = response['blockedUsers'];
        setState(() {
          _blockedUsers = list.map((e) => UserModel.fromJson(e)).toList();
        });
      } else {
        setState(() {
          _blockedUsers = [];
        });
      }
    } catch (e) {
      setState(() {
        _error = e.toString().replaceAll('Exception: ', '');
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _unblockUser(UserModel user) async {
    if (user.id == null) return;
    try {
      final response = await _repository.unblockUser(user.id!);
      if (response['success'] == true) {
        if (mounted) {
          context.read<ChatProvider>().unblockUser(user.id!);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Unblocked ${user.name ?? "user"}'),
              backgroundColor: Colors.green,
            ),
          );
        }
        _fetchBlockedUsers();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to unblock: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text('Blocked Users', style: text18(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error!, style: text14(color: AppColors.error)),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _fetchBlockedUsers,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : _blockedUsers.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.block, size: 64, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text('No blocked users', style: text16(fontWeight: FontWeight.bold, color: Colors.grey[700] ?? Colors.grey)),
                          const SizedBox(height: 8),
                          Text('Users you block will appear here.', style: text13(color: Colors.grey[500] ?? Colors.grey)),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      itemCount: _blockedUsers.length,
                      separatorBuilder: (_, __) => const Divider(height: 1, color: AppColors.grey200),
                      itemBuilder: (context, index) {
                        final user = _blockedUsers[index];
                        final String image = user.profileImage ?? '';
                        final String name = user.name ?? 'User';
                        final String username = user.username?.startsWith('@') == true
                            ? user.username!
                            : '@${user.username ?? ''}';

                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                          onTap: () {
                            if (user.username != null && user.username!.isNotEmpty) {
                              final String cleanUsername = user.username!.replaceAll('@', '');
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => UserProfileScreen(username: cleanUsername),
                                ),
                              ).then((_) {
                                _fetchBlockedUsers();
                              });
                            }
                          },
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundImage: image.isNotEmpty ? NetworkImage(image) : null,
                            child: image.isEmpty ? const Icon(Icons.person, color: Colors.grey) : null,
                          ),
                          title: Text(name, style: text15(fontWeight: FontWeight.bold)),
                          subtitle: Text(username, style: text13(color: AppColors.textSecondary)),
                          trailing: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              side: const BorderSide(color: AppColors.primary),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                            onPressed: () => _unblockUser(user),
                            child: const Text('Unblock'),
                          ),
                        );
                      },
                    ),
    );
  }
}
