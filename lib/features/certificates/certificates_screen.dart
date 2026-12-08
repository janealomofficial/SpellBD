import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/providers.dart';
import '../../domain/models/certificate_model.dart';

// TODO: Phase 8 - Verifiable QR code and cloud verification link

class CertificatesScreen extends ConsumerStatefulWidget {
  const CertificatesScreen({super.key});

  @override
  ConsumerState<CertificatesScreen> createState() => _CertificatesScreenState();
}

class _CertificatesScreenState extends ConsumerState<CertificatesScreen> {
  final GlobalKey _repaintKey = GlobalKey();
  bool _isSharing = false;

  Future<void> _shareCertificate(CertificateModel cert) async {
    setState(() => _isSharing = true);
    try {
      final boundary =
          _repaintKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;

      final pngBytes = byteData.buffer.asUint8List();
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/SpellBD_Certificate_${cert.milestone}.png');
      await file.writeAsBytes(pngBytes);

      final caption =
          'I just earned my ${cert.milestone}-word spelling certificate on SpellBD!\n'
          'আমি SpellBD-তে ${cert.milestone} শব্দের বানান অর্জন সনদ লাভ করেছি! #SpellBD';

      await Share.shareXFiles(
        [XFile(file.path)],
        text: caption,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to share certificate: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSharing = false);
      }
    }
  }

  void _showCertificateDialog(CertificateModel cert) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: isDark ? const Color(0xFF181D2C) : Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RepaintBoundary(
                  key: _repaintKey,
                  child: _buildCertificateWidget(cert),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      style: TextButton.styleFrom(
                        foregroundColor:
                            isDark ? Colors.white70 : const Color(0xFF475569),
                      ),
                      child: const Text(
                        'Close',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed:
                          _isSharing ? null : () => _shareCertificate(cert),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark
                            ? const Color(0xFFA78BFA)
                            : const Color(0xFF141720),
                        foregroundColor: isDark
                            ? const Color(0xFF141720)
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 11,
                        ),
                      ),
                      icon: const Icon(Icons.share_rounded, size: 18),
                      label: Text(
                        _isSharing ? 'Sharing...' : 'Share / শেয়ার',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCertificateWidget(CertificateModel cert) {
    final formattedDate = DateFormat('dd MMMM, yyyy').format(cert.issuedAt);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFDF9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD4AF37), width: 3),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.stars_rounded, color: Color(0xFFD4AF37), size: 28),
              const SizedBox(width: 6),
              Text(
                'SpellBD • বানান একাডেমি',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                  color: Colors.brown.shade800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'CERTIFICATE OF ACHIEVEMENT',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              color: Color(0xFF1B365D),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'সাফল্য সনদপত্র',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'This certificate is proudly presented to',
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            cert.displayName.isNotEmpty ? cert.displayName : 'Learner',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.brown.shade900,
              decoration: TextDecoration.underline,
              decorationColor: const Color(0xFFD4AF37),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'for demonstrating outstanding dedication and mastering ${cert.milestone} unique English spellings.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Date / তারিখ',
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                  Text(
                    formattedDate,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF141720),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Certificate ID',
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                  Text(
                    cert.id,
                    style: const TextStyle(
                      fontSize: 11,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF141720),
                    ),
                  ),
                ],
              ),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.qr_code_2_rounded, size: 36, color: Colors.grey),
                    Text(
                      'Phase 8',
                      style: TextStyle(fontSize: 8, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          Text(
            'Note: This is an achievement record within the SpellBD app and not an official institutional English proficiency certificate.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 9,
              color: Colors.grey.shade500,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalMasteredAsync = ref.watch(totalMasteredCountProvider);
    final certsAsync = ref.watch(certificatesListProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0E121D) : const Color(0xFFF6F7FB),
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(totalMasteredCountProvider);
            ref.invalidate(certificatesListProvider);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 112),
            child: totalMasteredAsync.when(
              data: (masteredCount) {
                return certsAsync.when(
                  data: (issuedCerts) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Branded Header matching Home / Progress / Levels
                        _buildTopHeader(isDark, masteredCount),
                        const SizedBox(height: 18),

                        // Hero Milestone Banner Card (Pastel Gold-Amber Gradient)
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFFFDE68A),
                                Color(0xFFFFBE55),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFFBE55)
                                    .withValues(alpha: 0.25),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.65),
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: const Icon(
                                  Icons.workspace_premium_rounded,
                                  color: Color(0xFFB45309),
                                  size: 32,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Milestone Rewards / অর্জিত লক্ষ্যমাত্রা',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 15.5,
                                        color: Color(0xFF141720),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Master unique words to unlock milestone badges and official certificates of achievement.',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        height: 1.35,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF141720)
                                            .withValues(alpha: 0.78),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Section 1: Milestone Badges (100 & 250 Words)
                        Text(
                          'Milestone Badges / ব্যাজসমূহ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color:
                                isDark ? Colors.white : const Color(0xFF141720),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildBadgeCard(
                                isDark: isDark,
                                title: 'Bronze Speller',
                                milestone: 100,
                                current: masteredCount,
                                icon: Icons.shield_rounded,
                                accentColor: const Color(0xFFD97706),
                                unlockedBg: const Color(0xFFFFE4C4),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: _buildBadgeCard(
                                isDark: isDark,
                                title: 'Silver Speller',
                                milestone: 250,
                                current: masteredCount,
                                icon: Icons.military_tech_rounded,
                                accentColor: const Color(0xFF6366F1),
                                unlockedBg: const Color(0xFFE0E7FF),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 26),

                        // Section 2: Official Certificates (500 & 1000 Words)
                        Text(
                          'Achievement Certificates / অর্জন সনদ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color:
                                isDark ? Colors.white : const Color(0xFF141720),
                          ),
                        ),
                        const SizedBox(height: 12),

                        _buildCertificateCard(
                          isDark: isDark,
                          milestone: 500,
                          title: 'Certificate of Achievement (500 Words)',
                          current: masteredCount,
                          issuedCert: issuedCerts
                              .where((c) => c.milestone == 500)
                              .firstOrNull,
                          pastelBg: const Color(0xFFD8C7FF),
                          accentColor: const Color(0xFF7C3AED),
                        ),

                        const SizedBox(height: 14),

                        _buildCertificateCard(
                          isDark: isDark,
                          milestone: 1000,
                          title: 'Master of Spelling Certificate (1000 Words)',
                          current: masteredCount,
                          issuedCert: issuedCerts
                              .where((c) => c.milestone == 1000)
                              .firstOrNull,
                          pastelBg: const Color(0xFFA6D2FF),
                          accentColor: const Color(0xFF0284C7),
                        ),
                      ],
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Text('Error loading certificates: $e'),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Error: $e'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopHeader(bool isDark, int masteredCount) {
    final textPrimary = isDark ? Colors.white : const Color(0xFF141720);
    final textMuted = isDark ? Colors.white60 : const Color(0xFF64748B);

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFDCD3FF),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.workspace_premium_rounded,
            color: Color(0xFF141720),
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Awards & Certificates',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: textPrimary,
                ),
              ),
              Text(
                'সনদ ও ব্যাজ • SpellBD',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: textMuted,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF181D2C) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : const Color(0xFFE5E7EB),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.stars_rounded,
                size: 16,
                color: Color(0xFFF59E0B),
              ),
              const SizedBox(width: 5),
              Text(
                '$masteredCount',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadgeCard({
    required bool isDark,
    required String title,
    required int milestone,
    required int current,
    required IconData icon,
    required Color accentColor,
    required Color unlockedBg,
  }) {
    final isUnlocked = current >= milestone;
    final progress = (current / milestone).clamp(0.0, 1.0);
    final cardBg = isUnlocked
        ? unlockedBg
        : (isDark ? const Color(0xFF181D2C) : Colors.white);
    final titleColor = isUnlocked
        ? const Color(0xFF141720)
        : (isDark ? Colors.white : const Color(0xFF141720));
    final subColor = isUnlocked
        ? const Color(0xFF065F46)
        : (isDark ? Colors.white60 : const Color(0xFF64748B));

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isUnlocked
              ? accentColor.withValues(alpha: 0.4)
              : (isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : const Color(0xFFE5E7EB)),
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: isUnlocked
                ? Colors.white.withValues(alpha: 0.85)
                : (isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : const Color(0xFFF1F5F9)),
            child: Icon(
              icon,
              color: isUnlocked ? accentColor : Colors.grey.shade400,
              size: 30,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14.5,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            isUnlocked ? 'Unlocked / অর্জিত' : '$current / $milestone Words',
            style: TextStyle(
              fontSize: 12,
              color: subColor,
              fontWeight: isUnlocked ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
          if (!isUnlocked) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: isDark
                    ? Colors.white.withValues(alpha: 0.1)
                    : const Color(0xFFE2E8F0),
                color: accentColor,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCertificateCard({
    required bool isDark,
    required int milestone,
    required String title,
    required int current,
    required CertificateModel? issuedCert,
    required Color pastelBg,
    required Color accentColor,
  }) {
    final isUnlocked = issuedCert != null;
    final progress = (current / milestone).clamp(0.0, 1.0);
    final percent = (progress * 100).toInt();

    final cardBg = isUnlocked
        ? pastelBg
        : (isDark ? const Color(0xFF181D2C) : Colors.white);
    final titleColor = isUnlocked
        ? const Color(0xFF141720)
        : (isDark ? Colors.white : const Color(0xFF141720));
    final subtitleColor = isUnlocked
        ? const Color(0xFF141720).withValues(alpha: 0.78)
        : (isDark ? Colors.white60 : const Color(0xFF64748B));

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isUnlocked
              ? accentColor.withValues(alpha: 0.45)
              : (isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : const Color(0xFFE5E7EB)),
          width: isUnlocked ? 1.5 : 1,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: isUnlocked
                      ? Colors.white.withValues(alpha: 0.85)
                      : (isDark
                          ? Colors.white.withValues(alpha: 0.08)
                          : const Color(0xFFF1F5F9)),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  isUnlocked
                      ? Icons.workspace_premium_rounded
                      : Icons.lock_outline_rounded,
                  color: isUnlocked ? accentColor : Colors.grey.shade400,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      isUnlocked
                          ? 'Issued: ${DateFormat("dd MMM, yyyy").format(issuedCert.issuedAt)} • ${issuedCert.id}'
                          : '$current of $milestone words mastered ($percent%)',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!isUnlocked) ...[
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 7,
                backgroundColor: isDark
                    ? Colors.white.withValues(alpha: 0.1)
                    : const Color(0xFFE2E8F0),
                color: accentColor,
              ),
            ),
          ],
          if (isUnlocked) ...[
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () => _showCertificateDialog(issuedCert),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF141720),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
                icon: const Icon(Icons.remove_red_eye_rounded, size: 18),
                label: const Text(
                  'View & Share Certificate / দেখুন',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
