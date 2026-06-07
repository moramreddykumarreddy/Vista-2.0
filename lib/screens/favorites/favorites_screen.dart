import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../widgets/utility_widgets.dart';
import '../../widgets/nav_widgets.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  // Simulate favorites: first 3 attractions and first 2 events
  final _favAttractions = DummyData.attractions.take(3).toList();
  final _favEvents = DummyData.events.take(2).toList();

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabCtrl,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textLight,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Attractions'),
            Tab(text: 'Events'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          // Attractions
          _favAttractions.isEmpty
              ? const EmptyStateWidget(
                  icon: Icons.favorite_border_rounded,
                  title: 'No saved attractions',
                  message: 'Tap the heart icon on any attraction to save it here',
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 12, bottom: 100),
                  itemCount: _favAttractions.length,
                  itemBuilder: (_, i) {
                    final a = _favAttractions[i];
                    return Dismissible(
                      key: Key(a.id),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) => setState(() => _favAttractions.removeAt(i)),
                      background: Container(
                        alignment: Alignment.centerRight,
                        color: AppColors.error,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete_rounded, color: Colors.white),
                      ),
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, AppRoutes.attractionDetail, arguments: a),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10)],
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
                                child: CachedNetworkImage(imageUrl: a.imageUrls.first, width: 90, height: 80, fit: BoxFit.cover),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(a.name, style: AppTypography.textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                                      Text(a.location, style: AppTypography.textTheme.bodySmall, maxLines: 1),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(Icons.star_rounded, color: AppColors.warning, size: 14),
                                          Text(' ${a.rating} · ${a.distance}', style: AppTypography.textTheme.bodySmall),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(right: 12),
                                child: Icon(Icons.favorite_rounded, color: AppColors.secondary, size: 20),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
          // Events
          _favEvents.isEmpty
              ? const EmptyStateWidget(
                  icon: Icons.event_note_outlined,
                  title: 'No saved events',
                  message: 'Save upcoming events to find them easily here',
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: _favEvents.length,
                  itemBuilder: (_, i) {
                    final e = _favEvents[i];
                    return GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.eventDetail, arguments: e),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10)],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
                              child: CachedNetworkImage(imageUrl: e.imageUrl, width: 90, height: 80, fit: BoxFit.cover),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(e.name, style: AppTypography.textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                                    Text(e.venue, style: AppTypography.textTheme.bodySmall),
                                    const SizedBox(height: 4),
                                    Text(e.price == 0 ? 'FREE' : '₹${e.price.toStringAsFixed(0)}', style: AppTypography.textTheme.labelMedium?.copyWith(color: AppColors.primary)),
                                  ],
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(right: 12),
                              child: Icon(Icons.favorite_rounded, color: AppColors.secondary, size: 20),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }
}
