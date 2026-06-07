import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../models/models.dart';
import '../../widgets/event_card.dart';
import '../../widgets/utility_widgets.dart';
import '../../widgets/nav_widgets.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String _selectedCat = 'All';
  final _categories = ['All', 'Cultural', 'Sports', 'Food', 'Heritage', 'National', 'Technology', 'Wellness', 'Festival'];

  List<EventModel> get _filtered {
    if (_selectedCat == 'All') return DummyData.events;
    return DummyData.events.where((e) => e.category == _selectedCat).toList();
  }

  @override
  Widget build(BuildContext context) {
    final featured = DummyData.events.where((e) => e.isFeatured).toList();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Events', showBack: false),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          // Featured
          if (featured.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Text('Featured Events', style: AppTypography.textTheme.headlineSmall),
            ),
            SizedBox(
              height: 220,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: featured.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, i) => EventCard(
                  event: featured[i],
                  onTap: () => Navigator.pushNamed(context, AppRoutes.eventDetail, arguments: featured[i]),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          // Category filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Browse by Category', style: AppTypography.textTheme.headlineSmall),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => _Chip(
                label: _categories[i],
                isSelected: _selectedCat == _categories[i],
                onTap: () => setState(() => _selectedCat = _categories[i]),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // All events list
          if (_filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: EmptyStateWidget(
                icon: Icons.event_busy_rounded,
                title: 'No events in this category',
                message: 'Check back later for upcoming events',
              ),
            )
          else
            ..._filtered.map((e) => _EventListCard(
              event: e,
              onTap: () => Navigator.pushNamed(context, AppRoutes.eventDetail, arguments: e),
            )),
        ],
      ),
    );
  }
}

class _EventListCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback onTap;
  const _EventListCard({required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Row(
          children: [
            // Date strip
            Container(
              width: 60,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(DateFormat('dd').format(event.startDate), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                  Text(DateFormat('MMM').format(event.startDate), style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: AppColors.eventColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                          child: Text(event.category, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.eventColor, fontSize: 9)),
                        ),
                        if (event.isFeatured) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: AppColors.warning.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                            child: Text('Featured', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.warning, fontSize: 9)),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(event.name, style: AppTypography.textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 12, color: AppColors.textLight),
                        const SizedBox(width: 3),
                        Expanded(child: Text(event.venue, style: AppTypography.textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      event.price == 0 ? '🎉 FREE Entry' : '₹${event.price.toStringAsFixed(0)}',
                      style: AppTypography.textTheme.labelMedium?.copyWith(
                        color: event.price == 0 ? AppColors.success : AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.chevron_right_rounded, color: AppColors.textLight),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _Chip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
      ),
      child: Text(
        label,
        style: AppTypography.textTheme.labelMedium?.copyWith(
          color: isSelected ? Colors.white : AppColors.textDark,
        ),
      ),
    ),
  );
}
