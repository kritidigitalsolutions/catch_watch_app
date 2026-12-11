import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:catch_watch/res/app_colors.dart';
import 'package:catch_watch/view_model/after_login_provider/report_provider.dart';

class ReportBottomSheet extends StatefulWidget {
  final String targetType;
  final String targetId;
  final String? reportedText;
  final String? title;

  const ReportBottomSheet({
    super.key,
    required this.targetType,
    required this.targetId,
    this.reportedText,
    this.title,
  });

  static Future<void> show(
    BuildContext context, {
    required String targetType,
    required String targetId,
    String? reportedText,
    String? title,
  }) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ReportBottomSheet(
        targetType: targetType,
        targetId: targetId,
        reportedText: reportedText,
        title: title,
      ),
    );
  }

  @override
  State<ReportBottomSheet> createState() => _ReportBottomSheetState();
}

class _ReportBottomSheetState extends State<ReportBottomSheet> {
  String? _selectedReason;
  final TextEditingController _descriptionController = TextEditingController();
  bool _alsoBlock = false;

  final List<Map<String, String>> _defaultReasons = const [
    {'code': 'SPAM', 'label': 'Spam or scam'},
    {'code': 'INAPPROPRIATE_CONTENT', 'label': 'Inappropriate content'},
    {'code': 'HARASSMENT', 'label': 'Harassment or bullying'},
    {'code': 'HATE_SPEECH', 'label': 'Hate speech'},
    {'code': 'NUDITY_OR_SEXUAL', 'label': 'Nudity or sexual content'},
    {'code': 'VIOLENCE', 'label': 'Violence or dangerous content'},
    {'code': 'COPYRIGHT_VIOLATION', 'label': 'Copyright violation'},
    {'code': 'SCAM_OR_FRAUD', 'label': 'Scam or fraud'},
    {'code': 'OTHER', 'label': 'Other'},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ReportProvider>().fetchReasons();
    });
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reportProvider = context.watch<ReportProvider>();
    final reasons = reportProvider.reasons.isNotEmpty
        ? reportProvider.reasons.map((e) => {'code': e.code, 'label': e.label}).toList()
        : _defaultReasons;

    final String displayTitle = widget.title ?? 'Report ${widget.targetType.toUpperCase()}';

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    displayTitle,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white70),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Why are you reporting this content?',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 16),
              ...reasons.map((reason) {
                final isSelected = _selectedReason == reason['code'];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary.withOpacity(0.15) : Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : Colors.white10,
                    ),
                  ),
                  child: ListTile(
                    dense: true,
                    title: Text(
                      reason['label']!,
                      style: TextStyle(
                        color: isSelected ? AppColors.primary : Colors.white,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle, color: AppColors.primary)
                        : const Icon(Icons.circle_outlined, color: Colors.white30),
                    onTap: () {
                      setState(() {
                        _selectedReason = reason['code'];
                      });
                    },
                  ),
                );
              }),
              const SizedBox(height: 16),
              TextField(
                controller: _descriptionController,
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Additional details (optional)...',
                  hintStyle: const TextStyle(color: Colors.white38),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _alsoBlock,
                activeColor: AppColors.primary,
                title: const Text(
                  'Also block this user',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                subtitle: const Text(
                  'Unfollows and hides future messages & content',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
                onChanged: (val) {
                  setState(() {
                    _alsoBlock = val ?? false;
                  });
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedReason != null ? AppColors.primary : Colors.white24,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: (_selectedReason == null || reportProvider.isLoading)
                      ? null
                      : () async {
                          final success = await reportProvider.submitReport(
                            targetType: widget.targetType,
                            targetId: widget.targetId,
                            reason: _selectedReason!,
                            description: _descriptionController.text.trim(),
                            reportedText: widget.reportedText,
                            alsoBlock: _alsoBlock,
                          );

                          if (context.mounted) {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  success
                                      ? 'Report submitted. Thank you for keeping CatchWatch safe.'
                                      : reportProvider.errorMessage ?? 'Submitted report.',
                                ),
                                backgroundColor: success ? Colors.green : Colors.red,
                              ),
                            );
                          }
                        },
                  child: reportProvider.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Text(
                          'Submit Report',
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
