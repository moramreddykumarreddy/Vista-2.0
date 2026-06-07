import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../config/app_colors.dart';
import '../config/app_typography.dart';
import '../models/models.dart';
import 'utility_widgets.dart';

class AttractionCard extends StatelessWidget {
  final AttractionModel attraction;
  final VoidCallback onTap;
  final bool isHorizontal; // true = grid card, false = list card

  const AttractionCard({
    super.key,
    required this.attraction,
    required this.onTap,
    this.isHorizontal = true,
  });

  Color get _categoryColor {
    switch (attraction.category) {
      case 'park':
        return AppColors.parkColor;
      case 'museum':
        return AppColors.museumColor;
      case 'tourist':
        return AppColors.touristColor;
      default:
        return AppColors.primary;
    }
  }

  String get _categoryLabel {
    switch (attraction.category) {
      case 'park':
        return 'Park';
      case 'museum':
        return 'Museum';
      case 'tourist':
        return 'Tourist';
      case 'heritage':
        return 'Heritage';
      default:
        return 'Place';
    }
  }

  @override
  Widget build(BuildContext context) {
    return isHorizontal ? _buildGridCard(context) : _buildListCard(context);
  }

  Widget _buildGridCard(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: SizedBox(
                height: 130,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppImage(
                      url: attraction.imageUrls.first,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(color: AppColors.border),
                    ),
                    // Category badge
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _categoryColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _categoryLabel,
                          style: AppTypography.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontSize: 9,
                          ),
                        ),
                      ),
                    ),
                    // Open/Closed badge
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: attraction.isOpen ? AppColors.success : AppColors.error,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          attraction.isOpen ? 'Open' : 'Closed',
                          style: AppTypography.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontSize: 9,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    attraction.name,
                    style: AppTypography.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: AppColors.warning, size: 14),
                      const SizedBox(width: 2),
                      Text(
                        attraction.rating.toString(),
                        style: AppTypography.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '(${attraction.reviewCount})',
                        style: AppTypography.textTheme.bodySmall,
                      ),
                      const Spacer(),
                      const Icon(Icons.location_on_outlined, color: AppColors.textLight, size: 12),
                      Text(
                        attraction.distance,
                        style: AppTypography.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListCard(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
              child: SizedBox(
                width: 100,
                height: 90,
                child: AppImage(
                  url: attraction.imageUrls.first,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(color: AppColors.border),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      attraction.name,
                      style: AppTypography.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      attraction.location,
                      style: AppTypography.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: AppColors.warning, size: 13),
                        const SizedBox(width: 2),
                        Text(
                          attraction.rating.toString(),
                          style: AppTypography.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: attraction.isOpen
                                ? AppColors.success.withOpacity(0.1)
                                : AppColors.error.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            attraction.isOpen ? 'Open' : 'Closed',
                            style: AppTypography.textTheme.labelSmall?.copyWith(
                              color: attraction.isOpen ? AppColors.success : AppColors.error,
                              fontSize: 9,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          attraction.distance,
                          style: AppTypography.textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: const Icon(Icons.chevron_right_rounded, color: AppColors.textLight),
            ),
          ],
        ),
      ),
    );
  }
}
