import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../data/dummy_data.dart';
import '../../models/models.dart';
import '../../widgets/utility_widgets.dart';
import '../../widgets/nav_widgets.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _selectedCat = 'All';
  final _categories = ['All', 'Bookings', 'Events', 'Offers', 'Alerts'];

  List<NotificationModel> get _filtered {
    if (_selectedCat == 'All') return DummyData.notifications;
    return DummyData.notifications.where((n) {
      switch (_selectedCat) {
        case 'Bookings': return n.category == 'booking';
        case 'Events': return n.category == 'event';
        case 'Offers': return n.category == 'offer';
        case 'Alerts': return n.category == 'alert';
        default: return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Notifications',
        showBack: true,
        actions: [
          TextButton(
            onPressed: () => setState(() {}),
            child: const Text(
              'Mark all read',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final sel = _selectedCat == _categories[i];
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCat = _categories[i]),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: sel ? AppColors.primary : AppColors.border.withOpacity(0.4),
                        ),
                        boxShadow: [
                          if (!sel)
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          _categories[i],
                          style: TextStyle(
                            color: sel ? Colors.white : AppColors.textDark,
                            fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // ── Notification list ─────────────────────────────────
          Expanded(
            child: _filtered.isEmpty
                ? const EmptyStateWidget(
                    icon: Icons.notifications_off_rounded,
                    title: 'No notifications',
                    message: 'You\'re all caught up!')
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: _filtered.length,
                    itemBuilder: (_, i) => _NotifCard(notif: _filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _NotifCard extends StatelessWidget {
  final NotificationModel notif;
  const _NotifCard({required this.notif});

  Color get _catColor {
    switch (notif.category) {
      case 'booking': return AppColors.primary;
      case 'event': return AppColors.eventColor;
      case 'offer': return AppColors.success;
      case 'alert': return AppColors.warning;
      default: return AppColors.textLight;
    }
  }

  IconData get _catIcon {
    switch (notif.category) {
      case 'booking': return Icons.confirmation_num_rounded;
      case 'event': return Icons.festival_rounded;
      case 'offer': return Icons.local_offer_rounded;
      case 'alert': return Icons.warning_amber_rounded;
      default: return Icons.notifications_rounded;
    }
  }

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('dd MMM').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
        border: notif.isRead ? null : Border(left: BorderSide(color: _catColor, width: 4)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: _catColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_catIcon, color: _catColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(notif.title,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF1A2E24))),
                      ),
                      Text(_timeAgo(notif.timestamp),
                        style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(notif.message,
                    style: const TextStyle(color: Color(0xFF607D6B), fontSize: 13, height: 1.4),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                  if (!notif.isRead) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: _catColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text('New',
                            style: TextStyle(color: _catColor, fontSize: 10, fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
