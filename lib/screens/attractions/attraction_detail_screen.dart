import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../models/models.dart';
import '../../widgets/app_button.dart';
import '../../widgets/utility_widgets.dart';

class AttractionDetailScreen extends StatefulWidget {
  const AttractionDetailScreen({super.key});

  @override
  State<AttractionDetailScreen> createState() => _AttractionDetailScreenState();
}

class _AttractionDetailScreenState extends State<AttractionDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _imageIndex = 0;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final attraction = ModalRoute.of(context)!.settings.arguments as AttractionModel;

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // ─── HERO IMAGE ─────────────────────────────────
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                backgroundColor: AppColors.primary,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                  ),
                ),
                actions: [
                  GestureDetector(
                    onTap: () => setState(() => _isFavorite = !_isFavorite),
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: _isFavorite ? AppColors.secondary : Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.share_rounded, color: Colors.white, size: 22),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      PageView.builder(
                        itemCount: attraction.imageUrls.length,
                        onPageChanged: (i) => setState(() => _imageIndex = i),
                        itemBuilder: (_, i) => AppImage(
                          url: attraction.imageUrls[i],
                          fit: BoxFit.cover,
                        ),
                      ),
                      // Image dots
                      Positioned(
                        bottom: 16, left: 0, right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            attraction.imageUrls.length,
                            (i) => AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: _imageIndex == i ? 20 : 6,
                              height: 6,
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              decoration: BoxDecoration(
                                color: _imageIndex == i ? Colors.white : Colors.white54,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Category + Open badge
                      Positioned(
                        top: 100, left: 16,
                        child: Row(
                          children: [
                            _Badge(label: attraction.category.toUpperCase(), color: AppColors.primary),
                            const SizedBox(width: 8),
                            _Badge(
                              label: attraction.isOpen ? '● OPEN' : '● CLOSED',
                              color: attraction.isOpen ? AppColors.success : AppColors.error,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ─── NAME + RATING ───────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(attraction.name, style: AppTypography.textTheme.headlineLarge),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          RatingBarIndicator(
                            rating: attraction.rating,
                            itemBuilder: (_, __) => const Icon(Icons.star_rounded, color: AppColors.warning),
                            itemCount: 5,
                            itemSize: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${attraction.rating} (${attraction.reviewCount} reviews)',
                            style: AppTypography.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded, size: 16, color: AppColors.secondary),
                          const SizedBox(width: 4),
                          Text(attraction.location, style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.textLight)),
                          const SizedBox(width: 12),
                          const Icon(Icons.directions_walk_rounded, size: 16, color: AppColors.primary),
                          const SizedBox(width: 4),
                          Text(attraction.distance, style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.access_time_rounded, size: 14, color: AppColors.textLight),
                          const SizedBox(width: 4),
                          Text(
                            '${attraction.openTime} – ${attraction.closeTime}',
                            style: AppTypography.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ─── TABS ────────────────────────────────────────
              SliverPersistentHeader(
                pinned: true,
                delegate: _StickyTabBarDelegate(
                  TabBar(
                    controller: _tabController,
                    labelColor: AppColors.primary,
                    unselectedLabelColor: AppColors.textLight,
                    indicatorColor: AppColors.primary,
                    indicatorWeight: 3,
                    labelStyle: AppTypography.textTheme.labelLarge,
                    tabs: const [
                      Tab(text: 'About'),
                      Tab(text: 'Gallery'),
                      Tab(text: 'Facilities'),
                    ],
                  ),
                ),
              ),

              // ─── TAB CONTENT ─────────────────────────────────
              SliverFillRemaining(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // About
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Description', style: AppTypography.textTheme.titleLarge),
                          const SizedBox(height: 10),
                          Text(attraction.description, style: AppTypography.textTheme.bodyMedium?.copyWith(height: 1.6, color: AppColors.textLight)),
                          const SizedBox(height: 20),
                          // Tags
                          Wrap(
                            spacing: 8, runSpacing: 8,
                            children: attraction.tags.map((t) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.primary.withOpacity(0.2)),
                              ),
                              child: Text(t, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.primary)),
                            )).toList(),
                          ),
                          const SizedBox(height: 24),
                          // Map placeholder
                          Text('Location', style: AppTypography.textTheme.titleLarge),
                          const SizedBox(height: 10),
                          Container(
                            height: 160,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: AppColors.border,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  CachedNetworkImage(
                                    imageUrl: 'https://picsum.photos/seed/map${attraction.id}/600/300',
                                    fit: BoxFit.cover,
                                    errorWidget: (_, __, ___) => Container(color: AppColors.border),
                                  ),
                                  const Center(
                                    child: Icon(Icons.location_on_rounded, size: 48, color: AppColors.secondary),
                                  ),
                                  Positioned(
                                    bottom: 12, left: 12,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                      child: Text(attraction.location, style: AppTypography.textTheme.labelSmall),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                    // Gallery
                    GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8,
                      ),
                      itemCount: attraction.imageUrls.length,
                      itemBuilder: (_, i) => ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AppImage(
                          url: attraction.imageUrls[i],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Facilities
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Available Facilities', style: AppTypography.textTheme.titleLarge),
                          const SizedBox(height: 16),
                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 3,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 1.1,
                            children: attraction.facilities.map((f) => _FacilityTile(label: f)).toList(),
                          ),
                          const SizedBox(height: 28),
                          // Ticket prices
                          Text('Ticket Prices', style: AppTypography.textTheme.titleLarge),
                          const SizedBox(height: 16),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
                            ),
                            child: Column(
                              children: attraction.id == 'a021'
                                  ? [
                                      _PriceRow('Adult (Age above 12 years)', attraction.ticketPrices['adult'] ?? 0, false),
                                      const Divider(height: 1, indent: 16, endIndent: 16),
                                      _PriceRow('Child (Age range: 4 to 12 years)', attraction.ticketPrices['child'] ?? 0, false),
                                      const Divider(height: 1, indent: 16, endIndent: 16),
                                      _PriceRow('Infant (Age below 4 years)', attraction.ticketPrices['senior'] ?? 0, true),
                                    ]
                                  : [
                                      _PriceRow('Adult', attraction.ticketPrices['adult'] ?? 0, false),
                                      const Divider(height: 1, indent: 16, endIndent: 16),
                                      _PriceRow('Child (Below 12)', attraction.ticketPrices['child'] ?? 0, false),
                                      const Divider(height: 1, indent: 16, endIndent: 16),
                                      _PriceRow('Senior Citizen', attraction.ticketPrices['senior'] ?? 0, true),
                                    ],
                            ),
                          ),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Sticky bottom book button
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, -4))],
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Starting from', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
                      Text(
                        attraction.ticketPrices['adult'] == 0.0 ? 'FREE' : '₹${attraction.ticketPrices['adult']?.toStringAsFixed(0)}',
                        style: AppTypography.textTheme.headlineMedium?.copyWith(color: AppColors.accent, fontSize: 22),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.bookingFlow, arguments: attraction),
                      icon: const Icon(Icons.confirmation_num_rounded, size: 18),
                      label: const Text('Book Ticket'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        textStyle: AppTypography.textTheme.labelLarge?.copyWith(
                          color: Colors.white, fontWeight: FontWeight.w700,
                        ),
                      ),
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
  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: color.withOpacity(0.85),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
  );
}

class _FacilityTile extends StatelessWidget {
  final String label;
  const _FacilityTile({required this.label});

  IconData get _icon {
    switch (label.toLowerCase()) {
      case 'parking': return Icons.local_parking_rounded;
      case 'cafeteria': return Icons.restaurant_rounded;
      case 'washroom': return Icons.wc_rounded;
      case 'atm': return Icons.atm_rounded;
      case 'first aid': return Icons.local_hospital_rounded;
      case 'water sports': return Icons.surfing_rounded;
      case 'boating': return Icons.directions_boat_rounded;
      case 'ropeway': return Icons.cable_rounded;
      case 'toy train': return Icons.train_rounded;
      case 'guide available': return Icons.person_pin_rounded;
      case 'lion safari': return Icons.pets_rounded;
      default: return Icons.check_circle_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: AppColors.primary.withOpacity(0.06),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.primary.withOpacity(0.1)),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(_icon, color: AppColors.primary, size: 22),
        const SizedBox(height: 4),
        Text(label, style: AppTypography.textTheme.labelSmall?.copyWith(fontSize: 9), textAlign: TextAlign.center, maxLines: 2),
      ],
    ),
  );
}

class _PriceRow extends StatelessWidget {
  final String label;
  final double price;
  final bool isLast;
  const _PriceRow(this.label, this.price, this.isLast);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTypography.textTheme.bodyMedium),
        Text(
          price == 0.0 ? 'FREE' : '₹${price.toStringAsFixed(0)}',
          style: AppTypography.textTheme.titleSmall?.copyWith(
            color: price == 0.0 ? AppColors.success : AppColors.primary,
          ),
        ),
      ],
    ),
  );
}

class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const _StickyTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(context, shrinkOffset, overlapsContent) => Container(
    color: Theme.of(context).scaffoldBackgroundColor,
    child: tabBar,
  );

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}
