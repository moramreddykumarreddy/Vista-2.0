import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../widgets/nav_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;
  String _selectedLang = 'English';

  @override
  Widget build(BuildContext context) {
    final user = DummyData.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Header ──────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.primary,
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    // ── Top bar ────────────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: Row(
                        children: [
                          const Text('My Profile',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20)),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => Navigator.pushNamed(context, AppRoutes.notifications),
                            child: Container(
                              width: 38, height: 38,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.notifications_outlined, color: Colors.white, size: 20),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── Avatar + info ──────────────────────────
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(width: 20),
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(40),
                              child: CachedNetworkImage(
                                imageUrl: user.avatarUrl,
                                width: 76, height: 76, fit: BoxFit.cover,
                                errorWidget: (_, __, ___) => Container(
                                  width: 76, height: 76,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                  child: const Icon(Icons.person, color: Colors.white, size: 40),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0, right: 0,
                              child: Container(
                                width: 24, height: 24,
                                decoration: const BoxDecoration(
                                  color: AppColors.accent,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.edit_rounded, size: 13, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(user.name,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  const Icon(Icons.phone_rounded, color: Colors.white70, size: 13),
                                  const SizedBox(width: 4),
                                  Text(user.mobile,
                                    style: const TextStyle(color: Colors.white70, fontSize: 13)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.accent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text('Gold Member 🏅',
                                  style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // ── Stats row ──────────────────────────────
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withOpacity(0.2)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _StatBox(label: 'Bookings', value: user.totalBookings.toString(), icon: Icons.confirmation_num_rounded),
                          Container(width: 1, height: 40, color: Colors.white24),
                          _StatBox(label: 'Visited', value: user.visitedAttractions.toString(), icon: Icons.explore_rounded),
                          Container(width: 1, height: 40, color: Colors.white24),
                          _StatBox(label: 'Since', value: '2024', icon: Icons.calendar_today_rounded),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),

          // ── Menu sections ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── My Activity ──────────────────────────────
                  _SectionHeader('My Activity'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _ActivityCard(
                          icon: Icons.confirmation_num_rounded,
                          label: 'My Bookings',
                          count: '${user.totalBookings}',
                          color: AppColors.primary,
                          onTap: () => Navigator.pushNamed(context, AppRoutes.tickets),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActivityCard(
                          icon: Icons.card_membership_rounded,
                          label: 'My Passes',
                          count: '2',
                          color: AppColors.secondary,
                          onTap: () => Navigator.pushNamed(context, AppRoutes.passes),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActivityCard(
                          icon: Icons.favorite_rounded,
                          label: 'Favorites',
                          count: '${user.visitedAttractions}',
                          color: const Color(0xFFEC407A),
                          onTap: () => Navigator.pushNamed(context, AppRoutes.favorites),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── Preferences ──────────────────────────────
                  _SectionHeader('Preferences'),
                  const SizedBox(height: 10),
                  _MenuCard(children: [
                    _DropdownTile(
                      icon: Icons.language_rounded,
                      iconColor: AppColors.primary,
                      label: 'Language',
                      selectedValue: _selectedLang,
                      items: const ['English', 'Telugu', 'Hindi'],
                      onChanged: (v) => setState(() => _selectedLang = v!),
                    ),
                    const Divider(height: 1, indent: 56),
                    _SwitchTile(
                      icon: Icons.dark_mode_rounded,
                      iconColor: const Color(0xFF5C6BC0),
                      label: 'Dark Mode',
                      value: _darkMode,
                      onChanged: (v) => setState(() => _darkMode = v),
                    ),
                  ]),

                  const SizedBox(height: 20),

                  // ── Support ───────────────────────────────────
                  _SectionHeader('Support'),
                  const SizedBox(height: 10),
                  _MenuCard(children: [
                    _ArrowTile(icon: Icons.help_rounded, iconColor: AppColors.info, label: 'Help & Support',
                      onTap: () => Navigator.pushNamed(context, AppRoutes.support)),
                    const Divider(height: 1, indent: 56),
                    _ArrowTile(icon: Icons.star_rate_rounded, iconColor: const Color(0xFFFF8F00), label: 'Rate the App', onTap: () {}),
                    const Divider(height: 1, indent: 56),
                    _ArrowTile(icon: Icons.feedback_rounded, iconColor: AppColors.success, label: 'Send Feedback',
                      onTap: () => Navigator.pushNamed(context, AppRoutes.feedback)),
                    const Divider(height: 1, indent: 56),
                    _ArrowTile(icon: Icons.privacy_tip_rounded, iconColor: AppColors.textLight, label: 'Privacy Policy', onTap: () {}),
                  ]),

                  const SizedBox(height: 20),

                  // ── Logout ────────────────────────────────────
                  GestureDetector(
                    onTap: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.error.withOpacity(0.2)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.logout_rounded, color: AppColors.error, size: 20),
                          const SizedBox(width: 10),
                          Text('Logout', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700, fontSize: 15)),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Center(
                    child: Text('VISTA v1.0.0 · VMRDA',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Helper widgets ──────────────────────────────────────────────────────────

class _StatBox extends StatelessWidget {
  final String label, value;
  final IconData icon;
  const _StatBox({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Icon(icon, color: Colors.white70, size: 16),
      const SizedBox(height: 4),
      Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
      Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
    ],
  );
}

class _ActivityCard extends StatelessWidget {
  final IconData icon;
  final String label, count;
  final Color color;
  final VoidCallback onTap;
  const _ActivityCard({required this.icon, required this.label, required this.count, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
      ),
      child: Column(
        children: [
          Container(width: 42, height: 42,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 20)),
          const SizedBox(height: 8),
          Text(count, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 18)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF607D6B)), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    ),
  );
}

class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(width: 4, height: 16, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 8),
      Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A2E24), letterSpacing: 0.5)),
    ],
  );
}

class _MenuCard extends StatelessWidget {
  final List<Widget> children;
  const _MenuCard({required this.children});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
    ),
    child: Column(children: children),
  );
}

class _ArrowTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;
  const _ArrowTile({required this.icon, required this.iconColor, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => ListTile(
    onTap: onTap,
    leading: Container(width: 38, height: 38,
      decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Icon(icon, color: iconColor, size: 20)),
    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
    trailing: Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
  );
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _SwitchTile({required this.icon, required this.iconColor, required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Container(width: 38, height: 38,
      decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Icon(icon, color: iconColor, size: 20)),
    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
    trailing: Switch(value: value, activeColor: AppColors.primary, onChanged: onChanged),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
  );
}

class _DropdownTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String selectedValue;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  const _DropdownTile({required this.icon, required this.iconColor, required this.label,
    required this.selectedValue, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Container(width: 38, height: 38,
      decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Icon(icon, color: iconColor, size: 20)),
    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
    trailing: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: selectedValue,
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13),
        items: items.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
        onChanged: onChanged,
      ),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
  );
}
