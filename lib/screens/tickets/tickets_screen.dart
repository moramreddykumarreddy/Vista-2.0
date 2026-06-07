import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../models/models.dart';
import '../../widgets/ticket_card.dart';
import '../../widgets/utility_widgets.dart';
import '../../widgets/nav_widgets.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({super.key});

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  static const _tabs = [
    ('Upcoming', Icons.schedule_rounded, AppColors.primary),
    ('Active',   Icons.qr_code_rounded,  AppColors.success),
    ('Done',     Icons.check_circle_rounded, Color(0xFF607D6B)),
    ('Cancelled',Icons.cancel_rounded,   AppColors.error),
  ];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: _tabs.length, vsync: this);
    _tabCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  List<TicketModel> _byStatus(String status) =>
      DummyData.tickets.where((t) => t.status == status).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'My Tickets',
        showBack: false,
        actions: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.primary.withOpacity(0.2)),
              ),
              child: Text(
                '${DummyData.tickets.length} Total',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Custom tab row ──────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_tabs.length, (i) {
                  final isActive = _tabCtrl.index == i;
                  final tab = _tabs[i];
                  return GestureDetector(
                    onTap: () => _tabCtrl.animateTo(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isActive ? AppColors.primary : AppColors.border.withOpacity(0.4),
                        ),
                        boxShadow: [
                          if (!isActive)
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            tab.$2,
                            size: 14,
                            color: isActive ? Colors.white : tab.$3,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            tab.$1,
                            style: TextStyle(
                              color: isActive ? Colors.white : AppColors.textDark,
                              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),

          // ── Tab content ──────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tabCtrl,
              children: [
                _TicketList(tickets: _byStatus('upcoming'), emptyMessage: 'No upcoming bookings.\nBook a ticket to get started!'),
                _TicketList(tickets: _byStatus('active'), emptyMessage: 'No active tickets right now.'),
                _TicketList(tickets: _byStatus('completed'), emptyMessage: 'No completed visits yet.'),
                _TicketList(tickets: _byStatus('cancelled'), emptyMessage: 'No cancelled bookings.'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketList extends StatelessWidget {
  final List<TicketModel> tickets;
  final String emptyMessage;
  const _TicketList({required this.tickets, required this.emptyMessage});

  @override
  Widget build(BuildContext context) {
    if (tickets.isEmpty) {
      return EmptyStateWidget(
        icon: Icons.confirmation_num_outlined,
        title: 'No Tickets',
        message: emptyMessage,
        ctaLabel: 'Book Now',
        onCta: () => Navigator.pushNamed(context, AppRoutes.attractions),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: tickets.length,
      itemBuilder: (_, i) => TicketCard(
        ticket: tickets[i],
        onTap: () => Navigator.pushNamed(context, AppRoutes.qrDetail, arguments: tickets[i]),
      ),
    );
  }
}
