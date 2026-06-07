import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../models/models.dart';
import '../../widgets/attraction_card.dart';
import '../../widgets/utility_widgets.dart';
import '../../widgets/nav_widgets.dart';

class AttractionsScreen extends StatefulWidget {
  const AttractionsScreen({super.key});

  @override
  State<AttractionsScreen> createState() => _AttractionsScreenState();
}

class _AttractionsScreenState extends State<AttractionsScreen> {
  String _selectedFilter = 'All';
  bool _isGrid = false;
  final _searchCtrl = TextEditingController();
  String _query = '';

  final filters = ['All', 'Parks', 'Museums', 'Tourist', 'Heritage'];

  List<AttractionModel> get _filtered {
    var list = DummyData.attractions;
    if (_selectedFilter != 'All') {
      final cat = _selectedFilter.toLowerCase().replaceAll('s', '');
      list = list.where((a) => a.category == cat || a.category.startsWith(cat)).toList();
    }
    if (_query.isNotEmpty) {
      list = list.where((a) => a.name.toLowerCase().contains(_query.toLowerCase())).toList();
    }
    return list;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Attractions',
        showBack: false,
        actions: [
          IconButton(
            icon: Icon(_isGrid ? Icons.view_list_rounded : Icons.grid_view_rounded),
            onPressed: () => setState(() => _isGrid = !_isGrid),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: SearchBarWidget(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          // Filters
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => _FilterChip(
                label: filters[i],
                isSelected: _selectedFilter == filters[i],
                onTap: () => setState(() => _selectedFilter = filters[i]),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                Text(
                  '${_filtered.length} attractions found',
                  style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight),
                ),
              ],
            ),
          ),
          // List / Grid
          Expanded(
            child: _filtered.isEmpty
                ? const EmptyStateWidget(
                    icon: Icons.search_off_rounded,
                    title: 'No attractions found',
                    message: 'Try adjusting your search or filters',
                  )
                : _isGrid
                    ? GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.7,
                        ),
                        itemCount: _filtered.length,
                        itemBuilder: (_, i) => AttractionCard(
                          attraction: _filtered[i],
                          onTap: () => Navigator.pushNamed(context, AppRoutes.attractionDetail, arguments: _filtered[i]),
                          isHorizontal: true,
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 100),
                        itemCount: _filtered.length,
                        itemBuilder: (_, i) => AttractionCard(
                          attraction: _filtered[i],
                          onTap: () => Navigator.pushNamed(context, AppRoutes.attractionDetail, arguments: _filtered[i]),
                          isHorizontal: false,
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3))]
              : null,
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
}
