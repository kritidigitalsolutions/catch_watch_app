import 'package:catch_watch/models/plan_model.dart';
import 'package:catch_watch/models/verification_model.dart';
import 'package:catch_watch/res/app_colors.dart';
import 'package:catch_watch/utils/text_style.dart';
import 'package:catch_watch/view_model/after_login_provider/verification_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class VerifiedStatusScreen extends StatefulWidget {
  const VerifiedStatusScreen({super.key});

  @override
  State<VerifiedStatusScreen> createState() => _VerifiedStatusScreenState();
}

class _VerifiedStatusScreenState extends State<VerifiedStatusScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VerificationProvider>().fetchVerificationStatus();
    });
  }

  String _formatDate(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return 'Active';
    try {
      final dt = DateTime.parse(isoDate);
      return DateFormat('dd MMM yyyy').format(dt);
    } catch (_) {
      return isoDate;
    }
  }

  String _calculateExpiry(VerificationApplication? app, Plan? plan) {
    if (app?.expiresAt != null && app!.expiresAt!.isNotEmpty) {
      return _formatDate(app.expiresAt);
    }
    if (app?.endDate != null && app!.endDate!.isNotEmpty) {
      return _formatDate(app.endDate);
    }
    final String isoDate = app?.updatedAt ?? app?.createdAt ?? '';
    if (isoDate.isEmpty) return 'Active';
    final days = plan?.duration ?? 30;
    try {
      final dt = DateTime.parse(isoDate).add(Duration(days: days));
      return DateFormat('dd MMM yyyy').format(dt);
    } catch (_) {
      return 'Active ($days Days)';
    }
  }

  @override
  Widget build(BuildContext context) {
    final verificationProvider = context.watch<VerificationProvider>();
    final app = verificationProvider.currentApplication;
    final plan = app?.plan;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text('Orange Tick Details', style: text18(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(app, plan),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPlanSummaryCard(app, plan),
                  const SizedBox(height: 28),
                  Text(
                    'Unlocked Verification Benefits',
                    style: text18(fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your Orange Tick provides active creator protection, boosted reach, and direct support.',
                    style: text14(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 20),
                  _buildBenefitsList(),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(dynamic app, dynamic plan) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFF0E8),
            Color(0xFFFFE5D9),
          ],
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.25),
                  blurRadius: 20,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: const Icon(
              Icons.verified_rounded,
              color: AppColors.primary,
              size: 56,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Orange Tick Active',
            style: text24(fontWeight: FontWeight.w900, color: AppColors.primary),
          ),
          const SizedBox(height: 4),
          Text(
            app?.fullName != null && app!.fullName!.isNotEmpty
                ? 'Verified for ${app.fullName}'
                : 'Official Verified User',
            style: text15(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanSummaryCard(dynamic app, dynamic plan) {
    final String startDate = _formatDate(app?.updatedAt ?? app?.createdAt);
    final String expiryDate = _calculateExpiry(app, plan);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                plan?.name ?? 'ORANGE TICK PLAN',
                style: text13(color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.circle, size: 8, color: Colors.green),
                    const SizedBox(width: 6),
                    Text(
                      'ACTIVE',
                      style: text11(color: Colors.green, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white12, height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoTile('Activated On', startDate),
              _infoTile('Expires On', expiryDate),
            ],
          ),
          if (plan?.price != null) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _infoTile('Subscription Price', '₹${plan!.price}'),
                _infoTile('Validity', '${plan.duration ?? 30} Days'),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: text12(color: Colors.white54)),
        const SizedBox(height: 4),
        Text(value, style: text14(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildBenefitsList() {
    final benefits = [
      ('Official Orange Verified Badge', 'Show authenticity with the verified badge across profile, comments, and search.', Icons.verified_user_rounded),
      ('Advanced Account Protection', 'Enhanced security monitoring for your account.', Icons.security_rounded),
      ('Fake Account Monitoring', 'Proactive protection against impersonation.', Icons.gpp_good_rounded),
      ('Priority VIP Support', 'Direct access to specialized customer support team.', Icons.support_agent_rounded),
      ('Higher Search Ranking', 'Appear top in user searches and recommendations.', Icons.trending_up_rounded),
      ('Highlighted Comments', 'Your comments stand out in every discussion.', Icons.mode_comment_rounded),
      ('Exclusive Creator Tools', 'Access to advanced analytics and creator dashboard.', Icons.construction_rounded),
    ];

    return Column(
      children: benefits.map((b) => _benefitItem(b.$3, b.$1, b.$2)).toList(),
    );
  }

  Widget _benefitItem(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: text15(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      ),
                    ),
                    const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 16),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: text13(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
