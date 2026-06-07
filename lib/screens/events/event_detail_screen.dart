import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../models/models.dart';
import '../../widgets/app_button.dart';

class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final event = ModalRoute.of(context)!.settings.arguments as EventModel;

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 260,
                pinned: true,
                backgroundColor: AppColors.primary,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                  ),
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), borderRadius: BorderRadius.circular(10)),
                    child: IconButton(icon: const Icon(Icons.share_rounded, color: Colors.white, size: 20), onPressed: () {}),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: CachedNetworkImage(
                    imageUrl: event.bannerUrl,
                    fit: BoxFit.cover,
                    color: Colors.black26,
                    colorBlendMode: BlendMode.darken,
                    errorWidget: (_, __, ___) => Container(color: AppColors.primary),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category + Featured
                      Row(
                        children: [
                          _Badge(event.category, AppColors.eventColor),
                          if (event.isFeatured) ...[const SizedBox(width: 8), _Badge('Featured', AppColors.warning)],
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(event.name, style: AppTypography.textTheme.headlineLarge),
                      const SizedBox(height: 16),
                      // Info cards
                      Row(
                        children: [
                          Expanded(child: _InfoCard(Icons.calendar_today_rounded, 'Date', '${DateFormat('dd MMM').format(event.startDate)}${event.startDate != event.endDate ? ' – ${DateFormat('dd MMM').format(event.endDate)}' : ''}')),
                          const SizedBox(width: 12),
                          Expanded(child: _InfoCard(Icons.location_on_rounded, 'Venue', event.venue)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _InfoCard(Icons.attach_money_rounded, 'Entry', event.price == 0 ? 'FREE' : '₹${event.price.toStringAsFixed(0)}')),
                          const SizedBox(width: 12),
                          Expanded(child: _InfoCard(Icons.place_rounded, 'Location', event.location)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Description
                      Text('About this Event', style: AppTypography.textTheme.headlineSmall),
                      const SizedBox(height: 10),
                      Text(event.description, style: AppTypography.textTheme.bodyMedium?.copyWith(height: 1.6, color: AppColors.textLight)),
                      const SizedBox(height: 24),
                      // Schedule
                      Text('Schedule', style: AppTypography.textTheme.headlineSmall),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10)]),
                        child: Column(
                          children: event.schedule.asMap().entries.map((entry) {
                            final i = entry.key;
                            final s = entry.value;
                            return Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 8, height: 8,
                                        decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                                      ),
                                      const SizedBox(width: 12),
                                      SizedBox(
                                        width: 90,
                                        child: Text(s['time']!, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
                                      ),
                                      Expanded(child: Text(s['activity']!, style: AppTypography.textTheme.bodySmall)),
                                    ],
                                  ),
                                ),
                                if (i < event.schedule.length - 1) const Divider(height: 1, indent: 32),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
          // Book CTA
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, -3))],
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Entry Fee', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
                      Text(
                        event.price == 0 ? 'FREE' : '₹${event.price.toStringAsFixed(0)}',
                        style: AppTypography.textTheme.headlineMedium?.copyWith(color: event.price == 0 ? AppColors.success : AppColors.accent, fontSize: 22),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: AppButton(
                      label: event.price == 0 ? 'Register Free' : 'Book Now',
                      onPressed: () {
                        final dummyAttraction = AttractionModel(
                          id: event.id,
                          name: event.name,
                          category: 'event',
                          description: event.description,
                          shortDescription: event.shortDescription,
                          rating: 4.8,
                          reviewCount: 120,
                          distance: '0.0 km',
                          location: event.venue,
                          openTime: '09:00 AM',
                          closeTime: '09:00 PM',
                          isOpen: true,
                          imageUrls: [event.imageUrl],
                          facilities: const ['Parking', 'Restrooms'],
                          ticketPrices: {
                            'adult': event.price,
                            'child': event.price > 0 ? (event.price * 0.5) : 0.0,
                            'senior': event.price > 0 ? (event.price * 0.75) : 0.0,
                          },
                          latitude: 0.0,
                          longitude: 0.0,
                          tags: const ['Event'],
                        );
                        Navigator.pushNamed(
                          context,
                          AppRoutes.bookingFlow,
                          arguments: dummyAttraction,
                        );
                      },
                      suffixIcon: Icons.arrow_forward_rounded,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge(this.label, this.color);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
    decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.3))),
    child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
  );
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoCard(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.primary.withOpacity(0.05),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.primary.withOpacity(0.1)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(height: 6),
        Text(label, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.textLight)),
        Text(value, style: AppTypography.textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    ),
  );
}
