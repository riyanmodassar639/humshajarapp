import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'app_theme.dart';

/// Contact & credits screen ("رابطہ" tab).
/// Mirrors the Poet, Publisher, and Developer details from
/// https://humshajr.netlify.app/rabta with one-tap launch and copy actions.
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _launchUri(BuildContext context, String uriString) async {
    final uri = Uri.parse(uriString);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لنک کھولا نہیں جا سکا')),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لنک کھولا نہیں جا سکا')),
        );
      }
    }
  }

  void _copyText(BuildContext context, String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 2),
        content: Text('$label کاپی ہو گیا'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            const SliverAppBar(
              backgroundColor: AppColors.cream,
              surfaceTintColor: Colors.transparent,
              scrolledUnderElevation: 0,
              elevation: 0,
              pinned: true,
              centerTitle: true,
              title: Text(
                'رابطہ',
                style: TextStyle(
                  fontFamily: kNastaleeqFont,
                  color: AppColors.primary,
                  fontSize: 24,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: Text(
                      'کتاب ”ہم شجر“ کے حصول، شاعر سے رابطے یا ایپ سے متعلق کسی بھی معلومات کے لیے درج ذیل تفصیل استعمال کریں۔',
                      style: TextStyle(
                        fontFamily: kNastaleeqFont,
                        fontSize: 17,
                        height: 1.85,
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 1. Poet Card
                  _ContactSectionCard(
                    roleLabel: 'شاعر',
                    name: 'حارث بلال',
                    subtitle: 'مصنفِ ”ہم شجر“',
                    children: [
                      _ContactActionRow(
                        icon: Icons.phone_outlined,
                        value: '+92 301 2195019',
                        isLtr: true,
                        onTap: () => _launchUri(context, 'tel:+923012195019'),
                        onCopy: () => _copyText(context, '+923012195019', 'فون نمبر'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // 2. Publisher Card
                  _ContactSectionCard(
                    roleLabel: 'ناشر',
                    name: 'کولاج پبلی کیشنز، لاہور',
                    subtitle: 'ادب، سماج اور ہماری نسل',
                    children: [
                      _ContactActionRow(
                        icon: Icons.location_on_outlined,
                        value: 'گراؤنڈ فلور، سوریا پلازہ، نیلا گنبد، نیو انارکلی، لاہور',
                        isLtr: false,
                        onCopy: () => _copyText(
                          context,
                          'Ground Floor Surya Plaza, Neela Gonbad, New Anarkali, Lahore',
                          'پتہ',
                        ),
                      ),
                      const SizedBox(height: 10),
                      _ContactActionRow(
                        icon: Icons.phone_outlined,
                        value: '+92 321 4036980',
                        isLtr: true,
                        onTap: () => _launchUri(context, 'tel:+923214036980'),
                        onCopy: () => _copyText(context, '+923214036980', 'فون نمبر'),
                      ),
                      const SizedBox(height: 10),
                      _ContactActionRow(
                        icon: Icons.mail_outline_rounded,
                        value: 'hammadniazi1984@gmail.com',
                        isLtr: true,
                        onTap: () =>
                            _launchUri(context, 'mailto:hammadniazi1984@gmail.com'),
                        onCopy: () =>
                            _copyText(context, 'hammadniazi1984@gmail.com', 'ای میل'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // 3. Developer Card
                  _ContactSectionCard(
                    roleLabel: 'ایپ و ویب ڈویلپر',
                    name: 'ریان مدثر',
                    subtitle: 'فل اسٹیک ویب و موبائل ایپ ڈویلپر',
                    children: [
                      _ContactActionRow(
                        icon: Icons.phone_outlined,
                        value: '+92 347 0758060',
                        isLtr: true,
                        onTap: () => _launchUri(context, 'tel:+923470758060'),
                        onCopy: () => _copyText(context, '+923470758060', 'فون نمبر'),
                      ),
                      const SizedBox(height: 10),
                      _ContactActionRow(
                        icon: Icons.mail_outline_rounded,
                        value: 'riyanmodassar639@gmail.com',
                        isLtr: true,
                        onTap: () =>
                            _launchUri(context, 'mailto:riyanmodassar639@gmail.com'),
                        onCopy: () =>
                            _copyText(context, 'riyanmodassar639@gmail.com', 'ای میل'),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _LinkPill(
                            icon: Icons.language_rounded,
                            label: 'ویب سائٹ',
                            onTap: () =>
                                _launchUri(context, 'https://humshajr.netlify.app/'),
                          ),
                          _LinkPill(
                            icon: Icons.terminal_rounded,
                            label: 'GitHub',
                            onTap: () =>
                                _launchUri(context, 'https://github.com/riyanmodassar639'),
                          ),
                          _LinkPill(
                            icon: Icons.work_outline_rounded,
                            label: 'Portfolio',
                            onTap: () =>
                                _launchUri(context, 'https://riyanportfolio.site.je/'),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Column(
                    children: [
                      Text(
                        'ہم شجر — حارث بلال',
                        style: TextStyle(
                          fontFamily: kNastaleeqFont,
                          fontSize: 20,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'جملہ حقوق بحق شاعر محفوظ ہیں © 2025',
                        style: TextStyle(
                          fontFamily: kNastaleeqFont,
                          fontSize: 15,
                          color: AppColors.inkSoft,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Developed by Riyan Modassar',
                        textDirection: TextDirection.ltr,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.inkSoft,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactSectionCard extends StatelessWidget {
  final String roleLabel;
  final String name;
  final String subtitle;
  final List<Widget> children;

  const _ContactSectionCard({
    required this.roleLabel,
    required this.name,
    required this.subtitle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              roleLabel,
              style: const TextStyle(
                fontFamily: kNastaleeqFont,
                fontSize: 14,
                height: 1.5,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            name,
            style: const TextStyle(
              fontFamily: kNastaleeqFont,
              fontSize: 26,
              color: AppColors.ink,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              fontFamily: kNastaleeqFont,
              fontSize: 15,
              height: 1.65,
              color: AppColors.inkSoft,
            ),
          ),
          const Divider(height: 26, thickness: 0.8),
          ...children,
        ],
      ),
    );
  }
}

class _ContactActionRow extends StatelessWidget {
  final IconData icon;
  final String value;
  final bool isLtr;
  final VoidCallback? onTap;
  final VoidCallback onCopy;

  const _ContactActionRow({
    required this.icon,
    required this.value,
    required this.isLtr,
    required this.onCopy,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: InkWell(
              onTap: onTap,
              child: Text(
                value,
                textDirection: isLtr ? TextDirection.ltr : TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: isLtr ? null : kNastaleeqFont,
                  fontSize: isLtr ? 14 : 16,
                  fontWeight: isLtr ? FontWeight.w600 : FontWeight.normal,
                  color: onTap != null ? AppColors.primary : AppColors.ink,
                  decoration:
                      onTap != null ? TextDecoration.underline : TextDecoration.none,
                  decorationColor: AppColors.primary.withValues(alpha: 0.4),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            tooltip: 'کاپی کریں',
            visualDensity: VisualDensity.compact,
            onPressed: onCopy,
            icon: const Icon(
              Icons.copy_rounded,
              size: 16,
              color: AppColors.inkSoft,
            ),
          ),
        ],
      ),
    );
  }
}

class _LinkPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _LinkPill({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
