class AttractionModel {
  final String id;
  final String name;
  final String category; // park, museum, tourist, heritage
  final String description;
  final String shortDescription;
  final double rating;
  final int reviewCount;
  final String distance;
  final String location;
  final String openTime;
  final String closeTime;
  final bool isOpen;
  final List<String> imageUrls;
  final List<String> facilities;
  final Map<String, double> ticketPrices; // adult, child, senior
  final double latitude;
  final double longitude;
  final List<String> tags;

  const AttractionModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.shortDescription,
    required this.rating,
    required this.reviewCount,
    required this.distance,
    required this.location,
    required this.openTime,
    required this.closeTime,
    required this.isOpen,
    required this.imageUrls,
    required this.facilities,
    required this.ticketPrices,
    required this.latitude,
    required this.longitude,
    required this.tags,
  });
}

class EventModel {
  final String id;
  final String name;
  final String description;
  final String shortDescription;
  final String imageUrl;
  final String bannerUrl;
  final DateTime startDate;
  final DateTime endDate;
  final String venue;
  final String location;
  final double price;
  final String category;
  final bool isFeatured;
  final List<Map<String, String>> schedule;

  const EventModel({
    required this.id,
    required this.name,
    required this.description,
    required this.shortDescription,
    required this.imageUrl,
    required this.bannerUrl,
    required this.startDate,
    required this.endDate,
    required this.venue,
    required this.location,
    required this.price,
    required this.category,
    required this.isFeatured,
    required this.schedule,
  });
}

class TicketModel {
  final String id;
  final String bookingId;
  final String attractionName;
  final String attractionImage;
  final DateTime visitDate;
  final String timeSlot;
  final int adultCount;
  final int childCount;
  final int seniorCount;
  final double totalAmount;
  final String status; // upcoming, active, completed, cancelled
  final String qrData;
  final DateTime bookedOn;

  const TicketModel({
    required this.id,
    required this.bookingId,
    required this.attractionName,
    required this.attractionImage,
    required this.visitDate,
    required this.timeSlot,
    required this.adultCount,
    required this.childCount,
    required this.seniorCount,
    required this.totalAmount,
    required this.status,
    required this.qrData,
    required this.bookedOn,
  });
}

class PassModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String validity;
  final List<String> benefits;
  final String color1;
  final String color2;
  final String iconLabel;

  const PassModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.validity,
    required this.benefits,
    required this.color1,
    required this.color2,
    required this.iconLabel,
  });
}

class NotificationModel {
  final String id;
  final String title;
  final String message;
  final String category; // booking, event, offer, alert
  final DateTime timestamp;
  final bool isRead;
  final String? actionRoute;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.category,
    required this.timestamp,
    required this.isRead,
    this.actionRoute,
  });
}

class UserModel {
  final String id;
  final String name;
  final String mobile;
  final String email;
  final String avatarUrl;
  final int totalBookings;
  final int visitedAttractions;

  const UserModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.email,
    required this.avatarUrl,
    required this.totalBookings,
    required this.visitedAttractions,
  });
}
