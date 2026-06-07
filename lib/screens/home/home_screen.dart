import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../models/models.dart';
import '../../widgets/utility_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bannerIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = DummyData.currentUser;
    final attractions = DummyData.attractions;
    
    // Display only the 2 featured options as requested
    final featuredAttractions = attractions.where((a) => 
      a.name.contains('Rushikonda Beach') || a.name.contains('Zoological Park')
    ).toList();
    
    // Display all dummy events on the home screen
    final upcomingEvents = DummyData.events;

    // Banners / Featured Events (first event is Visakha Utsav 2025)
    final featuredEvents = DummyData.events.where((e) => e.isFeatured).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F3EB), // Cream background as in reference
      body: RefreshIndicator(
        onRefresh: () async => await Future.delayed(const Duration(seconds: 1)),
        color: const Color(0xFF2E5120),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Rectangular Dark Green Header
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFF13261B), // Dark Forest Green
                ),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24), // Standard bottom padding
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Greeting + Top buttons
                        Row(
                          children: [
                            // Name and Greeting text
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Hi, ${user.name}',
                                    style: const TextStyle(
                                      color: Color(0xFF81C784), // Light green
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  const Text(
                                    'Welcome To VISTA',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Language
                            _LanguageDropdown(),
                            const SizedBox(width: 8),
                            // Notification Bell
                            GestureDetector(
                              onTap: () => Navigator.pushNamed(context, AppRoutes.notifications),
                              child: Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.notifications_none_rounded,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24), // Spacing to Quick Actions

              // ─── QUICK ACTIONS ───────────────────────────────────
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF13261B),
                    letterSpacing: -0.3,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildQuickActionItem(
                      context: context,
                      label: 'Book Ticket',
                      icon: Icons.confirmation_num_rounded,
                      bgColor: const Color(0xFFE8F5E9),
                      iconColor: const Color(0xFF2E7D32),
                      route: AppRoutes.attractions,
                    ),
                    _buildQuickActionItem(
                      context: context,
                      label: 'Unified Pass',
                      icon: Icons.card_membership_rounded,
                      bgColor: const Color(0xFFE3F2FD),
                      iconColor: const Color(0xFF1565C0),
                      route: AppRoutes.passes,
                    ),
                    _buildQuickActionItem(
                      context: context,
                      label: 'My Tickets',
                      icon: Icons.qr_code_2_rounded,
                      bgColor: const Color(0xFFFFF8E1),
                      iconColor: const Color(0xFFF57F17),
                      route: AppRoutes.tickets,
                    ),
                    _buildQuickActionItem(
                      context: context,
                      label: 'Events',
                      icon: Icons.celebration_rounded,
                      bgColor: const Color(0xFFFFEBEE),
                      iconColor: const Color(0xFFC62828),
                      route: AppRoutes.events,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // ─── UPCOMING EVENTS ─────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Upcoming Events',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF13261B),
                        letterSpacing: -0.3,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.events),
                      child: const Text(
                        'See All',
                        style: TextStyle(
                          color: Color(0xFF7A5C3E), // Brownish-orange/green see all color
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 215,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: upcomingEvents.length,
                  itemBuilder: (context, index) {
                    final event = upcomingEvents[index];
                    return _buildUpcomingEventCard(context, event);
                  },
                ),
              ),
              const SizedBox(height: 28),

              // ─── FEATURED ATTRACTIONS ────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Featured Attractions',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF13261B),
                        letterSpacing: -0.3,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.attractions),
                      child: const Text(
                        'See All',
                        style: TextStyle(
                          color: Color(0xFF7A5C3E),
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // List view vertical items
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: featuredAttractions.map((attraction) => 
                    _buildFeaturedAttractionCard(context, attraction)
                  ).toList(),
                ),
              ),

              // Bottom padding
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // Helper to build featured slide cards
  Widget _buildFeaturedCard(BuildContext context, EventModel event) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.eventDetail, arguments: event),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF2E5120), // Olive Green
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2E5120).withOpacity(0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              // Stylized layout
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
                child: Row(
                  children: [
                    // Text section
                    Expanded(
                      flex: 60,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFD4EED1), // Light mint green
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'FEATURED EVENT',
                              style: TextStyle(
                                color: Color(0xFF2E5120),
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            event.name,
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              height: 1.2,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Dec 20–22 · ${event.venue}',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          // Register button
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white.withOpacity(0.4), width: 1.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Register Free',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Right Event Image
                    Expanded(
                      flex: 40,
                      child: Center(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: AppImage(
                              url: event.imageUrl,
                              width: 95,
                              height: 95,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Quick Action build item helper
  Widget _buildQuickActionItem({
    required BuildContext context,
    required String label,
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
    required String route,
  }) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF4A4A4A),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Upcoming Event Card build item helper
  Widget _buildUpcomingEventCard(BuildContext context, EventModel event) {
    Color labelBgColor;
    Color labelTextColor;
    Color cardBgColor;
    IconData cardIcon;
    Color iconColor;

    switch (event.category) {
      case 'Nature':
      case 'Wellness':
      case 'Sports':
        labelBgColor = const Color(0xFFE8F5E9);
        labelTextColor = const Color(0xFF2E7D32);
        cardBgColor = const Color(0xFFE2F3E2);
        cardIcon = event.category == 'Sports' ? Icons.directions_run_outlined : Icons.spa_outlined;
        iconColor = const Color(0xFF2E5E3A);
        break;
      case 'Music':
      case 'Cultural':
      case 'Festival':
        labelBgColor = const Color(0xFFFFEBEE);
        labelTextColor = const Color(0xFFC62828);
        cardBgColor = const Color(0xFFFDE8E8);
        cardIcon = Icons.celebration_outlined;
        iconColor = const Color(0xFFC62828);
        break;
      case 'Food & Culture':
      case 'Food':
        labelBgColor = const Color(0xFFFFF3E0);
        labelTextColor = const Color(0xFFF57C00);
        cardBgColor = const Color(0xFFFFF1D6);
        cardIcon = Icons.restaurant_outlined;
        iconColor = const Color(0xFF8C6B23);
        break;
      case 'National':
      case 'Heritage':
        labelBgColor = const Color(0xFFE3F2FD);
        labelTextColor = const Color(0xFF1565C0);
        cardBgColor = const Color(0xFFE2EDF8);
        cardIcon = Icons.account_balance_outlined;
        iconColor = const Color(0xFF1D4F8A);
        break;
      case 'Technology':
      default:
        labelBgColor = const Color(0xFFE0F7FA);
        labelTextColor = const Color(0xFF006064);
        cardBgColor = const Color(0xFFE0F2F1);
        cardIcon = Icons.devices_outlined;
        iconColor = const Color(0xFF004D40);
        break;
    }

    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.eventDetail, arguments: event),
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(right: 12, bottom: 8, top: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Half Image
            SizedBox(
              height: 100,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: AppImage(
                  url: event.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Bottom Half Text Section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: labelBgColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        event.category,
                        style: TextStyle(
                          color: labelTextColor,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Title
                    Text(
                      event.name,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF13261B),
                        height: 1.1,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    // Date
                    Builder(
                      builder: (context) {
                        const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
                        final monthStr = event.startDate.month >= 1 && event.startDate.month <= 12 
                            ? months[event.startDate.month - 1] 
                            : 'Dec';
                        final hourVal = event.startDate.hour;
                        final hourStr = hourVal == 0 
                            ? 'All Day' 
                            : '${hourVal > 12 ? hourVal - 12 : (hourVal == 0 ? 12 : hourVal)} ${hourVal >= 12 ? "PM" : "AM"}';
                        return Text(
                          '$monthStr ${event.startDate.day} · $hourStr',
                          style: const TextStyle(
                            fontSize: 9.5,
                            color: Color(0xFF8BA595),
                            fontWeight: FontWeight.w500,
                          ),
                        );
                      }
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Featured Attraction Card build item helper
  Widget _buildFeaturedAttractionCard(BuildContext context, AttractionModel attraction) {
    Color cardBgColor;
    IconData cardIcon;
    Color iconColor;
    String subTitle;

    final lowerName = attraction.name.toLowerCase();
    final lowerCat = attraction.category.toLowerCase();

    if (lowerName.contains('beach') || lowerName.contains('water sports') || lowerName.contains('sea')) {
      cardBgColor = const Color(0xFFE3F2FD); // Soft Blue
      cardIcon = Icons.beach_access_outlined;
      iconColor = const Color(0xFF1D4F8A);
      subTitle = 'Beach · Coastal';
    } else if (lowerName.contains('zoo') || lowerName.contains('zoological') || lowerName.contains('sanctuary') || lowerName.contains('wildlife') || lowerName.contains('aquarium')) {
      cardBgColor = const Color(0xFFE2EDF8); // Soft Slate Blue
      cardIcon = Icons.pets_outlined;
      iconColor = const Color(0xFF1D4F8A);
      subTitle = 'Wildlife · Nature';
    } else if (lowerName.contains('park') || lowerCat == 'park') {
      cardBgColor = const Color(0xFFE2F3E2); // Soft Green
      cardIcon = Icons.forest_outlined;
      iconColor = const Color(0xFF2E5E3A);
      subTitle = 'Park · Nature';
    } else if (lowerName.contains('museum') || lowerCat == 'museum') {
      cardBgColor = const Color(0xFFFFF1D6); // Soft Orange
      cardIcon = Icons.museum_outlined;
      iconColor = const Color(0xFF8C6B23);
      subTitle = 'Museum · Exhibition';
    } else if (lowerName.contains('temple') || lowerName.contains('church') || lowerCat == 'heritage' || lowerName.contains('caves') || lowerName.contains('cave')) {
      cardBgColor = const Color(0xFFFDE8E8); // Soft Pink/Red
      cardIcon = Icons.account_balance_outlined;
      iconColor = const Color(0xFFC62828);
      subTitle = 'Heritage · Landmark';
    } else {
      cardBgColor = const Color(0xFFFFF1D6); // Soft Orange
      cardIcon = Icons.map_outlined;
      iconColor = const Color(0xFF8C6B23);
      subTitle = 'Tourist · Landmark';
    }

    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.attractionDetail, arguments: attraction),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Left Image
            SizedBox(
              width: 90,
              height: 90,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AppImage(
                  url: attraction.imageUrls.isNotEmpty ? attraction.imageUrls[0] : '',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Right Text Block
            Expanded(
              child: SizedBox(
                height: 90,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + Open status badge row
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            attraction.name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF13261B),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Status Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: attraction.isOpen
                                ? const Color(0xFFE8F5E9)
                                : const Color(0xFFFFEBEE),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            attraction.isOpen ? 'Open' : 'Closed',
                            style: TextStyle(
                              color: attraction.isOpen
                                  ? const Color(0xFF2E7D32)
                                  : const Color(0xFFC62828),
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Subtitle
                    Text(
                      subTitle,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF8BA595),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    // Rating + Distance Row
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Colors.orange, size: 14),
                        const SizedBox(width: 2),
                        Text(
                          attraction.rating.toString(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF13261B),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '· ${attraction.distance.replaceAll(' km', '')} km away',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF8BA595),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageDropdown extends StatefulWidget {
  @override
  State<_LanguageDropdown> createState() => _LanguageDropdownState();
}

class _LanguageDropdownState extends State<_LanguageDropdown> {
  String _selected = 'EN';

  static const _languages = [
    ('EN', 'English'),
    ('తె', 'Telugu'),
    ('हि', 'Hindi'),
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) => _showMenu(context, details.globalPosition),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: Icon(
            Icons.translate_rounded,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }

  void _showMenu(BuildContext context, Offset position) async {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final result = await showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(
        Rect.fromLTWH(position.dx, position.dy, 0, 0),
        Rect.fromLTWH(0, 0, overlay.size.width, overlay.size.height),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 8,
      items: _languages.map((lang) => PopupMenuItem<String>(
        value: lang.$1,
        child: Row(
          children: [
            Text(lang.$1, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            const SizedBox(width: 10),
            Text(lang.$2, style: const TextStyle(fontSize: 14)),
            if (_selected == lang.$1) ...{
              const Spacer(),
              const Icon(Icons.check_rounded, size: 16, color: Color(0xFFF57C00)),
            },
          ],
        ),
      )).toList(),
    );
    if (result != null) {
      setState(() => _selected = result);
    }
  }
}
