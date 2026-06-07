import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../widgets/nav_widgets.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  int? _expandedFaq;

  final _faqs = [
    ('How do I book a ticket?', 'Browse attractions from the home screen or Attractions tab. Tap on any attraction, then click "Book Ticket". Follow the 5-step booking flow to complete your booking.'),
    ('Can I cancel my booking?', 'Tickets are non-refundable once confirmed. However, you may reschedule your visit date by contacting our support team at least 48 hours before the visit.'),
    ('How do I use my QR ticket?', 'Open the VISTA app and go to "My Tickets". Tap on your upcoming ticket to view the QR code. Show this QR to the staff at the attraction entrance for scanning.'),
    ('What is a Unified Pass?', 'A Unified Pass gives you access to multiple attractions over a set period (1 day to 1 year). It\'s ideal for tourists and regular visitors. View passes in the Passes section.'),
    ('Is my payment secure?', 'Yes, all payments are processed with 256-bit SSL encryption. We support UPI, credit/debit cards, net banking, and digital wallets through secure payment gateways.'),
    ('How do I get a refund?', 'Refunds are processed within 5-7 business days for eligible cancellations. Contact our support team via WhatsApp or email with your booking ID.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Help & Support'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Contact options
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Text('How can we help?', style: AppTypography.textTheme.headlineMedium?.copyWith(color: Colors.white)),
                const SizedBox(height: 4),
                Text('Our team is available 9 AM – 6 PM', style: AppTypography.textTheme.bodySmall?.copyWith(color: Colors.white70)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ContactBtn(icon: Icons.phone_rounded, label: 'Call', color: Colors.white, onTap: () {}),
                    _ContactBtn(icon: Icons.chat_rounded, label: 'WhatsApp', color: const Color(0xFF25D366), onTap: () {}),
                    _ContactBtn(icon: Icons.email_rounded, label: 'Email', color: Colors.white, onTap: () {}),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Quick help
          Text('Quick Help', style: AppTypography.textTheme.headlineSmall),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _QuickHelpCard(icon: Icons.video_library_rounded, label: 'Video Tutorials', color: AppColors.primary)),
              const SizedBox(width: 12),
              Expanded(child: _QuickHelpCard(icon: Icons.article_rounded, label: 'User Guide', color: AppColors.museumColor)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _QuickHelpCard(icon: Icons.bug_report_rounded, label: 'Report Bug', color: AppColors.error)),
              const SizedBox(width: 12),
              Expanded(child: _QuickHelpCard(icon: Icons.rate_review_rounded, label: 'Give Feedback', color: AppColors.success)),
            ],
          ),
          const SizedBox(height: 24),
          // FAQ
          Text('Frequently Asked Questions', style: AppTypography.textTheme.headlineSmall),
          const SizedBox(height: 12),
          ..._faqs.asMap().entries.map((entry) {
            final i = entry.key;
            final faq = entry.value;
            final isExpanded = _expandedFaq == i;
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: isExpanded ? AppColors.primary.withOpacity(0.3) : AppColors.border),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
              ),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _expandedFaq = isExpanded ? null : i),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(8)),
                            child: Center(child: Text('Q', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800))),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(faq.$1, style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13))),
                          Icon(isExpanded ? Icons.remove_rounded : Icons.add_rounded, color: AppColors.primary, size: 20),
                        ],
                      ),
                    ),
                  ),
                  if (isExpanded)
                    Container(
                      padding: const EdgeInsets.fromLTRB(54, 0, 14, 14),
                      child: Text(faq.$2, style: AppTypography.textTheme.bodySmall?.copyWith(height: 1.5, color: AppColors.textLight)),
                    ),
                ],
              ),
            );
          }),
          const SizedBox(height: 20),
          // VMRDA info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.divider),
            ),
            child: Column(
              children: [
                Text('VMRDA – Visakhapatnam Metropolitan Region\nDevelopment Authority', style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.textLight), textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Text('support@vmrda.gov.in  ·  1800-XXX-XXXX', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.primary)),
              ],
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _ContactBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ContactBtn({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        Container(
          width: 52, height: 52,
          decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, color: color, size: 26),
        ),
        const SizedBox(height: 6),
        Text(label, style: AppTypography.textTheme.labelSmall?.copyWith(color: Colors.white)),
      ],
    ),
  );
}

class _QuickHelpCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _QuickHelpCard({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: color.withOpacity(0.08),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: color.withOpacity(0.2)),
    ),
    child: Row(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 10),
        Text(label, style: AppTypography.textTheme.labelMedium?.copyWith(color: color)),
      ],
    ),
  );
}
